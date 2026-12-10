# Campaign Value Normalizer (Google Tag Manager)

Variablenvorlage für den Web-Container von Google Tag Manager. Sie bereinigt einen einzelnen Kampagnenwert, zum Beispiel `utm_source` oder `utm_medium`, bevor er an Google Analytics, Matomo, ein CRM oder ein verstecktes Formularfeld geht.

Autor: Nam Tran, Google Ads und Tracking, München, https://nam-tran.de

Hilfe bei Einrichtung oder Prüfung deines Trackings: [Tracking-Beratung](https://nam-tran.de/tracking-beratung/).

English summary below.

## Wofür

Google Analytics unterscheidet bei Kampagnenwerten Groß- und Kleinschreibung: `utm_source=google` und `utm_source=Google` sind zwei verschiedene Werte, Google empfiehlt Kleinbuchstaben (Google-Analytics-Hilfe "Tools zur URL-Erstellung: Kampagnendaten mithilfe benutzerdefinierter URLs erfassen", https://support.google.com/analytics/answer/10917952?hl=de, abgerufen 19.11.2026). Ein Team, das "Facebook", "facebook", "fb" und "m.facebook.com" mischt, bekommt dafür vier Zeilen im Bericht.

Die Vorlage ändert keine Links. Sie bereinigt den Wert beim Auslesen:

1. URL-Kodierung auflösen (`%20`, `%C3%BC`, `+` als Leerzeichen), kaputte Kodierung bleibt unverändert
2. Leerzeichen am Rand entfernen, Leerzeichen innen beibehalten, zusammenfassen oder durch `_` bzw. `-` ersetzen
3. Kleinbuchstaben (abschaltbar)
4. Aliase: eigene Tabelle (zum Beispiel `ppc` zu `cpc`, `newsletter_de` zu `newsletter`) und auf Wunsch eingebaute Aliase für Hostnamen und Kurzformen bekannter Plattformen
5. Prüfung gegen eine Liste erlaubter Werte, mit Wahl: Wert trotzdem zurückgeben, Ersatzwert oder `undefined`
6. Ausgabe: bereinigter Wert oder ein Prüfstatus (`ok`, `changed`, `alias`, `invalid`, `empty`)

Die Vorlage braucht keine Berechtigungen: kein Netzwerk, keine Cookies, kein Zugriff auf die Seite. Sie verarbeitet nur den Wert, den du ihr gibst.

## Einrichtung

1. Vorlage aus der Community-Vorlagengalerie hinzufügen (Variablen > Neu > Variablenkonfiguration > In der Community-Vorlagengalerie suchen > "Campaign Value Normalizer").
2. Eingabe-Variable anlegen, zum Beispiel eine integrierte Variable vom Typ "URL", Komponententyp "Abfrage", Schlüssel `utm_source`. Wenn du Kampagnenwerte schon mit einer anderen Vorlage in einem Cookie speicherst, nimm diesen Cookie als Eingabe.
3. Neue Variable mit dieser Vorlage anlegen und die Eingabe-Variable in "Input value" eintragen.
4. Die bereinigte Variable dort verwenden, wo der Wert weitergegeben wird, zum Beispiel als Ereignisparameter oder als Wert für ein verstecktes Formularfeld.
5. Im Vorschaumodus mit Test-URLs prüfen, zum Beispiel `?utm_source=M.Facebook.com&utm_medium=Paid%20Social`.

Für eine Prüfung im Bericht: eine zweite Variable mit derselben Eingabe und "Return: check status" anlegen und als eigenen Parameter senden. So siehst du, wie oft Werte ungültig waren.

Wichtig: Die Vorlage korrigiert, was ankommt. Sauberer ist es, Links von Anfang an einheitlich zu bauen und die Werte im Konto einheitlich zu pflegen.

## Eingebaute Aliase

Nur aktiv, wenn "Use built-in source aliases" angehakt ist. Eigene Aliase haben Vorrang. Die Liste ist eine redaktionelle Zuordnung von Hostnamen und gängigen Kurzformen, keine Vorgabe von Google oder den Plattformen.

| Schreibweise | wird zu |
|---|---|
| fb, facebook.com, www.facebook.com, m.facebook.com, l.facebook.com, lm.facebook.com | facebook |
| ig, instagram.com, www.instagram.com, l.instagram.com | instagram |
| linkedin.com, www.linkedin.com, lnkd.in | linkedin |
| youtube.com, www.youtube.com, m.youtube.com, youtu.be | youtube |
| tiktok.com, www.tiktok.com | tiktok |
| google.com, www.google.com | google |
| bing.com, www.bing.com | bing |

## Tests

`template.tpl` enthält 17 Testszenarien. Im Vorlageneditor unter "Tests" mit "Run Tests" ausführen. Zusätzlich gibt es eine lokale Prüfung mit Node 18 oder neuer:

```
node tools/run-tests.mjs
```

Sie prüft, ob die JSON-Abschnitte lesbar sind, und führt die Szenarien mit einfachen Nachbildungen der Sandbox-Funktionen `makeString`, `getType` und `decodeUriComponent` aus. Maßgeblich bleibt der Lauf im Tag Manager.

## Lizenz

Apache License 2.0, siehe `LICENSE`.

---

## English summary

Web container variable template that cleans one campaign value (for example `utm_source` or `utm_medium`): URL decoding, trimming, space handling, lowercase, own alias table plus optional built-in aliases for common platform hostnames, and a check against a list of allowed values. It returns the cleaned value or a check status (`ok`, `changed`, `alias`, `invalid`, `empty`). No permissions required.

Google Analytics treats campaign values as case sensitive (`google` and `Google` are different values), see https://support.google.com/analytics/answer/10917952.

## Autor

Nam Tran, Freelancer für Google Ads und Tracking in München.

- Website: [nam-tran.de](https://nam-tran.de/)
- LinkedIn: [Nam Tran](https://www.linkedin.com/in/namtranmuenchen/)
- Hilfe bei Einrichtung oder Prüfung deines Trackings: [Tracking-Beratung](https://nam-tran.de/tracking-beratung/)
- Fragen zur Vorlage: [GitHub Issues](https://github.com/tranpfm-a11y/gtm-campaign-value-normalizer/issues)

## Author

Nam Tran, freelance Google Ads and tracking consultant in Munich, Germany. Website: [nam-tran.de](https://nam-tran.de/). Help with your tracking setup (in German): [Tracking consulting](https://nam-tran.de/tracking-beratung/).
