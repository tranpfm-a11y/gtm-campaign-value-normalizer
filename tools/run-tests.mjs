// Local check for template.tpl (Node 18+). Not part of the gallery submission logic.
// Runs the ___TESTS___ scenarios against the sandboxed code with small stand-ins for
// the GTM sandbox APIs used here (makeString, getType, decodeUriComponent).
// The authoritative run is still "Run Tests" in the Tag Manager template editor.
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';
import { dirname, join } from 'node:path';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const tpl = readFileSync(join(root, 'template.tpl'), 'utf8');

function section(name) {
  const re = new RegExp('___' + name + '___\\n([\\s\\S]*?)(?=\\n___[A-Z_]+___|$)');
  const m = tpl.match(re);
  if (!m) throw new Error('Section missing: ' + name);
  return m[1].trim();
}

// JSON sections must parse
const info = JSON.parse(section('INFO'));
const params = JSON.parse(section('TEMPLATE_PARAMETERS'));
if (tpl.includes('___WEB_PERMISSIONS___')) JSON.parse(section('WEB_PERMISSIONS')); // Editor-Export ohne Berechtigungen laesst den Abschnitt weg
if (!Array.isArray(info.categories) || info.categories.length < 1 || info.categories.length > 3) {
  throw new Error('INFO.categories must have 1-3 entries');
}

const code = section('SANDBOXED_JS_FOR_WEB_TEMPLATE');
const testsText = section('TESTS');

// Minimal parser for the ___TESTS___ YAML written in this file (block scalars |-).
function parseTests(text) {
  const lines = text.split('\n');
  const scenarios = [];
  let setup = '';
  let i = 0;
  const readBlock = (indent) => {
    const out = [];
    while (i < lines.length && (lines[i].startsWith(' '.repeat(indent)) || lines[i].trim() === '')) {
      out.push(lines[i].slice(indent));
      i++;
    }
    return out.join('\n');
  };
  while (i < lines.length) {
    const line = lines[i];
    let m;
    if ((m = line.match(/^- name: (.*)$/))) {
      scenarios.push({ name: m[1], code: '' });
      i++;
    } else if (line.match(/^  code: \|-$/)) {
      i++;
      scenarios[scenarios.length - 1].code = readBlock(4);
    } else if (line.match(/^setup: \|-$/)) {
      i++;
      setup = readBlock(2);
    } else {
      i++;
    }
  }
  return { scenarios, setup };
}

const sandbox = {
  makeString: (v) => (v === undefined ? 'undefined' : v === null ? 'null' : String(v)),
  getType: (v) => (v === null ? 'null' : Array.isArray(v) ? 'array' : typeof v),
  decodeUriComponent: (v) => {
    try { return decodeURIComponent(v); } catch (e) { return undefined; }
  },
};
const requireStub = (name) => {
  if (!(name in sandbox)) throw new Error('API not stubbed: ' + name);
  return sandbox[name];
};
const templateFn = new Function('data', 'require', code);

function assertThat(actual) {
  return {
    isEqualTo(expected) {
      if (actual !== expected) throw new Error(`expected ${JSON.stringify(expected)}, got ${JSON.stringify(actual)}`);
    },
    isUndefined() {
      if (actual !== undefined) throw new Error(`expected undefined, got ${JSON.stringify(actual)}`);
    },
  };
}

const { scenarios, setup } = parseTests(testsText);
let failed = 0;
for (const s of scenarios) {
  const runCodeExact = (data) => templateFn(Object.assign({}, data), requireStub);
  try {
    new Function('runCode', 'assertThat', setup + '\n' + s.code)(runCodeExact, assertThat);
    console.log('ok   ' + s.name);
  } catch (e) {
    failed++;
    console.log('FAIL ' + s.name + ': ' + e.message);
  }
}
console.log(`\n${scenarios.length - failed}/${scenarios.length} scenarios passed, ${params.length} top-level parameters, permissions: none`);
process.exit(failed ? 1 : 0);
