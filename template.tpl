___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Campaign Value Normalizer",
  "categories": [
    "UTILITY",
    "ANALYTICS",
    "ATTRIBUTION"
  ],
  "description": "Cleans one campaign value (utm_source, utm_medium): decodes, trims, lowercases, unifies spaces, maps aliases like fb to facebook and checks allowed values.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "inputValue",
    "displayName": "Input value",
    "simpleValueType": true,
    "alwaysInSummary": true,
    "valueHint": "{{URL - utm_source}}",
    "help": "The value to clean, usually a URL variable (component type Query, key utm_source), a cookie or a Data Layer variable that holds a stored campaign value. One value per variable."
  },
  {
    "type": "GROUP",
    "name": "cleaningGroup",
    "displayName": "Cleaning",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "decode",
        "checkboxText": "Decode URL encoding (%20, %C3%BC) and treat \"+\" as a space",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Useful when the input comes from a raw query string or a cookie. If decoding fails (broken % sequence), the value is kept as it is."
      },
      {
        "type": "CHECKBOX",
        "name": "trim",
        "checkboxText": "Remove spaces at the start and end",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "SELECT",
        "name": "spaceMode",
        "displayName": "Spaces inside the value",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "keep",
            "displayValue": "Keep as they are"
          },
          {
            "value": "single",
            "displayValue": "Collapse to one space"
          },
          {
            "value": "underscore",
            "displayValue": "Replace with _ (paid social -\u003e paid_social)"
          },
          {
            "value": "hyphen",
            "displayValue": "Replace with - (summer sale -\u003e summer-sale)"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "keep"
      },
      {
        "type": "CHECKBOX",
        "name": "lowercase",
        "checkboxText": "Convert to lowercase",
        "simpleValueType": true,
        "defaultValue": true,
        "help": "Campaign values are case sensitive in Google Analytics: \"Google\" and \"google\" are reported as two different values."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "aliasGroup",
    "displayName": "Aliases",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "usePresetAliases",
        "checkboxText": "Use built-in source aliases (hostnames and short forms of common platforms)",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Maps e.g. fb, facebook.com, m.facebook.com, l.facebook.com to facebook; ig, instagram.com to instagram; lnkd.in, linkedin.com to linkedin; youtu.be, youtube.com to youtube; tiktok.com to tiktok; google.com to google; bing.com to bing. See the README for the full list. Your own aliases below win over the built-in ones."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "aliasTable",
        "displayName": "Own aliases",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Spelling (case is ignored)",
            "name": "from",
            "type": "TEXT"
          },
          {
            "defaultValue": "",
            "displayName": "Replace with",
            "name": "to",
            "type": "TEXT"
          }
        ],
        "newRowButtonText": "Add alias",
        "help": "Compared after cleaning, case-insensitive. Example: newsletter_de -\u003e newsletter, ppc -\u003e cpc."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "validationGroup",
    "displayName": "Allowed values",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "TEXT",
        "name": "allowedValues",
        "displayName": "Allowed values (comma separated, leave empty to allow everything)",
        "simpleValueType": true,
        "valueHint": "cpc, paid_social, email, display, referral",
        "help": "Checked after cleaning and aliases, case-insensitive."
      },
      {
        "type": "SELECT",
        "name": "invalidBehavior",
        "displayName": "If the value is not allowed",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "keep",
            "displayValue": "Return the cleaned value anyway"
          },
          {
            "value": "fallback",
            "displayValue": "Return a fallback value"
          },
          {
            "value": "undefined",
            "displayValue": "Return undefined"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "keep",
        "enablingConditions": [
          {
            "paramName": "allowedValues",
            "paramValue": "",
            "type": "NOT_EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "invalidValue",
        "displayName": "Fallback value",
        "simpleValueType": true,
        "defaultValue": "(invalid)",
        "enablingConditions": [
          {
            "paramName": "invalidBehavior",
            "paramValue": "fallback",
            "type": "EQUALS"
          }
        ]
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "outputGroup",
    "displayName": "Output",
    "groupStyle": "NO_ZIPPY",
    "subParams": [
      {
        "type": "SELECT",
        "name": "emptyBehavior",
        "displayName": "If the input is empty",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "undefined",
            "displayValue": "Return undefined (the parameter is not sent)"
          },
          {
            "value": "fallback",
            "displayValue": "Return a fallback value"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "undefined"
      },
      {
        "type": "TEXT",
        "name": "emptyValue",
        "displayName": "Fallback value for empty input",
        "simpleValueType": true,
        "defaultValue": "(not set)",
        "enablingConditions": [
          {
            "paramName": "emptyBehavior",
            "paramValue": "fallback",
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "SELECT",
        "name": "outputType",
        "displayName": "Return",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "value",
            "displayValue": "The cleaned value"
          },
          {
            "value": "status",
            "displayValue": "A check status: ok, changed, alias, invalid or empty"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "value",
        "help": "Use a second variable with \"check status\" to send the result as an event parameter or to block tags when a value is invalid."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const makeString = require('makeString');
const getType = require('getType');
const decodeUriComponent = require('decodeUriComponent');

const WHITESPACE = ' \t\n\r ';

// Hostnames and short forms of common platforms. Keys are lowercase.
const PRESET_ALIASES = {
  'fb': 'facebook',
  'facebook.com': 'facebook',
  'www.facebook.com': 'facebook',
  'm.facebook.com': 'facebook',
  'l.facebook.com': 'facebook',
  'lm.facebook.com': 'facebook',
  'ig': 'instagram',
  'instagram.com': 'instagram',
  'www.instagram.com': 'instagram',
  'l.instagram.com': 'instagram',
  'linkedin.com': 'linkedin',
  'www.linkedin.com': 'linkedin',
  'lnkd.in': 'linkedin',
  'youtube.com': 'youtube',
  'www.youtube.com': 'youtube',
  'm.youtube.com': 'youtube',
  'youtu.be': 'youtube',
  'tiktok.com': 'tiktok',
  'www.tiktok.com': 'tiktok',
  'google.com': 'google',
  'www.google.com': 'google',
  'bing.com': 'bing',
  'www.bing.com': 'bing'
};

function isWhitespace(ch) {
  return WHITESPACE.indexOf(ch) !== -1;
}

function trimValue(text) {
  let start = 0;
  let end = text.length;
  while (start < end && isWhitespace(text.charAt(start))) {
    start++;
  }
  while (end > start && isWhitespace(text.charAt(end - 1))) {
    end--;
  }
  return text.substring(start, end);
}

function replaceWhitespace(text, separator) {
  let result = '';
  let inWhitespace = false;
  for (let i = 0; i < text.length; i++) {
    const ch = text.charAt(i);
    if (isWhitespace(ch)) {
      if (!inWhitespace) {
        result = result + separator;
        inWhitespace = true;
      }
    } else {
      result = result + ch;
      inWhitespace = false;
    }
  }
  return result;
}

function key(text) {
  return trimValue(makeString(text)).toLowerCase();
}

function finish(value, status) {
  return data.outputType === 'status' ? status : value;
}

// 1. Empty input
const raw = data.inputValue;
const rawType = getType(raw);
if (rawType === 'undefined' || rawType === 'null' || key(raw) === '') {
  const emptyResult = data.emptyBehavior === 'fallback' ? data.emptyValue : undefined;
  return finish(emptyResult, 'empty');
}

const original = makeString(raw);
let value = original;
let status = 'ok';

// 2. Decode
if (data.decode) {
  const decoded = decodeUriComponent(value.split('+').join(' '));
  if (getType(decoded) === 'string') {
    value = decoded;
  }
}

// 3. Trim and spaces
if (data.trim) {
  value = trimValue(value);
}
if (data.spaceMode === 'single') {
  value = replaceWhitespace(value, ' ');
} else if (data.spaceMode === 'underscore') {
  value = replaceWhitespace(value, '_');
} else if (data.spaceMode === 'hyphen') {
  value = replaceWhitespace(value, '-');
}

// 4. Lowercase
if (data.lowercase) {
  value = value.toLowerCase();
}

if (value === '') {
  const emptyAfterCleaning = data.emptyBehavior === 'fallback' ? data.emptyValue : undefined;
  return finish(emptyAfterCleaning, 'empty');
}

if (value !== original) {
  status = 'changed';
}

// 5. Aliases (own aliases win over built-in ones)
const lookup = key(value);
let aliasTarget;
const ownAliases = getType(data.aliasTable) === 'array' ? data.aliasTable : [];
for (let i = 0; i < ownAliases.length; i++) {
  const row = ownAliases[i];
  if (row && key(row.from) !== '' && key(row.from) === lookup) {
    aliasTarget = trimValue(makeString(row.to));
    break;
  }
}
if (aliasTarget === undefined && data.usePresetAliases && PRESET_ALIASES[lookup]) {
  aliasTarget = PRESET_ALIASES[lookup];
}
if (aliasTarget !== undefined && aliasTarget !== '') {
  if (aliasTarget !== value) {
    status = 'alias';
  }
  value = aliasTarget;
}

// 6. Allowed values
const allowedText = data.allowedValues ? makeString(data.allowedValues) : '';
if (key(allowedText) !== '') {
  const allowed = [];
  allowedText.split(',').forEach(function(item) {
    const k = key(item);
    if (k !== '') {
      allowed.push(k);
    }
  });
  if (allowed.indexOf(key(value)) === -1) {
    if (data.invalidBehavior === 'fallback') {
      return finish(data.invalidValue, 'invalid');
    }
    if (data.invalidBehavior === 'undefined') {
      return finish(undefined, 'invalid');
    }
    return finish(value, 'invalid');
  }
}

return finish(value, status);


___TESTS___

scenarios:
- name: Lowercases and trims a source
  code: |-
    mockData.inputValue = '  Facebook ';
    assertThat(runCode(mockData)).isEqualTo('facebook');
- name: Decodes plus and percent encoding before cleaning
  code: |-
    mockData.inputValue = 'Summer+Sale%20M%C3%BCnchen';
    mockData.spaceMode = 'hyphen';
    assertThat(runCode(mockData)).isEqualTo('summer-sale-münchen');
- name: Broken percent encoding keeps the value
  code: |-
    mockData.inputValue = 'Rabatt%ZZ';
    assertThat(runCode(mockData)).isEqualTo('rabatt%zz');
- name: Collapses inner spaces to underscore
  code: |-
    mockData.inputValue = 'Paid   Social';
    mockData.spaceMode = 'underscore';
    assertThat(runCode(mockData)).isEqualTo('paid_social');
- name: Keeps case when lowercase is off
  code: |-
    mockData.inputValue = 'Newsletter';
    mockData.lowercase = false;
    assertThat(runCode(mockData)).isEqualTo('Newsletter');
- name: Built-in aliases map hostnames and short forms
  code: |-
    mockData.usePresetAliases = true;
    const cases = [
      ['fb', 'facebook'],
      ['M.Facebook.com', 'facebook'],
      ['l.instagram.com', 'instagram'],
      ['lnkd.in', 'linkedin'],
      ['youtu.be', 'youtube'],
      ['www.tiktok.com', 'tiktok']
    ];
    cases.forEach(function(testCase) {
      mockData.inputValue = testCase[0];
      assertThat(runCode(mockData)).isEqualTo(testCase[1]);
    });
- name: Built-in aliases are off by default
  code: |-
    mockData.inputValue = 'fb';
    assertThat(runCode(mockData)).isEqualTo('fb');
- name: Own aliases win over built-in aliases
  code: |-
    mockData.usePresetAliases = true;
    mockData.aliasTable = [{from: 'FB', to: 'meta'}, {from: 'ppc', to: 'cpc'}];
    mockData.inputValue = 'fb';
    assertThat(runCode(mockData)).isEqualTo('meta');
    mockData.inputValue = 'PPC';
    assertThat(runCode(mockData)).isEqualTo('cpc');
- name: Allowed value passes
  code: |-
    mockData.allowedValues = 'cpc, paid_social, email';
    mockData.inputValue = 'CPC';
    assertThat(runCode(mockData)).isEqualTo('cpc');
- name: Invalid value returns fallback
  code: |-
    mockData.allowedValues = 'cpc, paid_social, email';
    mockData.invalidBehavior = 'fallback';
    mockData.inputValue = 'social-paid';
    assertThat(runCode(mockData)).isEqualTo('(invalid)');
- name: Invalid value can return undefined
  code: |-
    mockData.allowedValues = 'cpc,email';
    mockData.invalidBehavior = 'undefined';
    mockData.inputValue = 'banner';
    assertThat(runCode(mockData)).isUndefined();
- name: Invalid value is kept by default
  code: |-
    mockData.allowedValues = 'cpc,email';
    mockData.inputValue = 'Banner';
    assertThat(runCode(mockData)).isEqualTo('banner');
- name: Alias is applied before the allowed check
  code: |-
    mockData.allowedValues = 'cpc';
    mockData.aliasTable = [{from: 'ppc', to: 'cpc'}];
    mockData.invalidBehavior = 'fallback';
    mockData.inputValue = 'ppc';
    assertThat(runCode(mockData)).isEqualTo('cpc');
- name: Empty input returns undefined
  code: |-
    mockData.inputValue = undefined;
    assertThat(runCode(mockData)).isUndefined();
    mockData.inputValue = '   ';
    assertThat(runCode(mockData)).isUndefined();
- name: Empty input can return a fallback
  code: |-
    mockData.inputValue = '';
    mockData.emptyBehavior = 'fallback';
    assertThat(runCode(mockData)).isEqualTo('(not set)');
- name: Status output
  code: |-
    mockData.outputType = 'status';
    mockData.inputValue = 'google';
    assertThat(runCode(mockData)).isEqualTo('ok');
    mockData.inputValue = 'Google';
    assertThat(runCode(mockData)).isEqualTo('changed');
    mockData.usePresetAliases = true;
    mockData.inputValue = 'fb';
    assertThat(runCode(mockData)).isEqualTo('alias');
    mockData.allowedValues = 'google';
    mockData.inputValue = 'bing';
    assertThat(runCode(mockData)).isEqualTo('invalid');
    mockData.inputValue = '';
    assertThat(runCode(mockData)).isEqualTo('empty');
- name: Numbers are converted to text
  code: |-
    mockData.inputValue = 2026;
    assertThat(runCode(mockData)).isEqualTo('2026');
setup: |-
  const mockData = {
    inputValue: '',
    decode: true,
    trim: true,
    spaceMode: 'keep',
    lowercase: true,
    usePresetAliases: false,
    aliasTable: [],
    allowedValues: '',
    invalidBehavior: 'keep',
    invalidValue: '(invalid)',
    emptyBehavior: 'undefined',
    emptyValue: '(not set)',
    outputType: 'value'
  };


___NOTES___

Created by Nam Tran (https://nam-tran.de). Version 1.0.0, initial release.


