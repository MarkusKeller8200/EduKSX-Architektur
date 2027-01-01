# Konzept: Vorlage für neue Module (#28)

Stand: 20.12.2026 (Meilenstein 0.2.0; §4.7 mit #294) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** – abgenommen am 13.11.2026 (#28); Befehl und
Prüfprofil bestehen, Probe-Modul am 28.12.2026 erzeugt (§4.4a, #37)

Ein neues Modul soll nicht bei null beginnen und vom ersten Commit an die [Prüfliste der Plattform](KONZEPT-PLATTFORM.md)
§6, den [DB-Standard](KONZEPT-DB-GUIDELINE.md) und den [API-Standard](KONZEPT-API-GUIDELINE.md) (Stufe 1 «Kern»)
erfüllen. Bausteine aus [Core](KONZEPT-CORE.md), Schemas aus [spec/](../spec/README.md).

**Verbindlichkeit:** Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md).

## 1. Ziel

Mit einem Befehl entsteht ein Modul-Repository, das baut, getestet wird, den Konformitätstest besteht und im
Modulregister eingetragen ist – ohne Fachcode.

**Nichtziele:**
- keine Fachlogik, keine Beispieldaten ausser erfundenen Testdaten
- keine eigene Kopie von Workflows oder Regeln, die der my-github-blueprint bereits liefert (AGENTS.md)
- keine Oberflächen-Komponenten in der Vorlage selbst – sie kommen aus `@eduksx/ui` ([Design](KONZEPT-DESIGN.md))

## 2. Ablauf «neues Modul anlegen»

1. **Schlüssel vergeben:** Pull Request in diesem Repo, Eintrag im [Modulregister](REGISTER-MODULE.md) mit Status
   `geplant` (englisch, `[a-z][a-z0-9]{1,15}`, unveränderlich).
2. **Repo anlegen** (Projektverantwortliche:r): `EduKSX-<Name>`, leer.
3. **Blueprint anwenden:** `python3 ../my-github-blueprint/.github/blueprint/start.py --ziel .` (Steckbrief
   `docs/PROJEKTSTART.md`), danach `apply.py --ziel . --probelauf` und ohne `--probelauf`. Neu dazu kommt ein Profil
   `eduksx-modul` (M1, muss im Blueprint noch entstehen), das Modulschlüssel, Betriebsart (`central`/`isolated`) und
   höchste Datenklasse abfragt.
4. **Laravel-Gerüst:** `composer create-project laravel/laravel .`, dann `composer require eduksx/core` und
   `php artisan eduksx:module-init` (aus Core, siehe 4.2) – legt die Dateien aus 4.1 an.
5. **Dependabot einrichten**, sobald `composer.json` und `package.json` bestehen: in `.github/blueprint.toml` unter `[dependabot]` die
   Ökosysteme `github-actions`, `composer`, `npm` und `docker` nennen und `eigene_pakete = ["eduksx/core"]` setzen, dann `apply.py`
   erneut ausführen. Ein Ökosystem ohne passende Datei trägt der Blueprint nicht ein. Kontrolle: `.github/dependabot.yml` nennt alle
   vier. Neue Core-Versionen kommen so als eigener Pull Request ohne Wartezeit, nie mit automatischem Merge.
6. **Vertrag zuerst:** `openapi/<modul>-v1.json` ergänzen (API D3), erst dann Routen.
7. **Prüfen:** `composer test` (inkl. Konformitätstest) und CI grün; Steckbrief besteht
   [module-manifest.schema.json](../spec/v1/module-manifest.schema.json).
8. **Datenschutz:** Verzeichnis der Bearbeitungen und – falls nötig – Folgenabschätzung aus den Vorlagen (4.3) ausfüllen.
9. **Register nachführen:** Status `aktiv`, Repo eintragen (Pull Request hier).
10. **Core-Liste:** Modul in EduKSX-Core in `.github/module.json` und `site/module.html` eintragen (Issue mit `triage` dort). Damit steht es
    in der Versionsübersicht; `"nachtlauf": true` nimmt es auch in den Nachtlauf des Core auf.
11. **Anschluss an Ident**, nur für den Betrieb mit zentraler Anmeldung: Modul im Betreiberbereich «Module der Plattform» erfassen,
    Schlüssel ausstellen, im Modul eintragen, dann einschalten (EduKSX-Ident `docs/BETRIEB.md`, «Modul anschliessen»). Eigenständige
    Module brauchen diesen Schritt nicht.

## 3. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
|---|---|---|---|---|
| M1 | Wo liegt die Vorlage? | eigenes Template-Repo / Profil im my-github-blueprint + Befehl in Core | **Profil `eduksx-modul` im my-github-blueprint** (Ablauf, CI, Repo-Regeln) **plus** `php artisan eduksx:module-init` in Core (Laravel-Teile); kein drittes Template-Repo, das veraltet | BESCHLOSSEN 13.11.2026 |
| M2 | Datenschutz-Vorlagen | im Blueprint / hier | hier unter `docs/vorlagen/` (plattformweit gleich), das Profil kopiert sie ins Modul | BESCHLOSSEN 13.11.2026 |
| M3 | Erster Stand des Konformitätstests | alle Stufen / Stufe 1 | Stufe 1 «Kern» Pflicht, Stufe 2 als Warnung bis vor dem ersten produktiven Release | BESCHLOSSEN 13.11.2026 |
| M4 | Datenbank im neuen Modul | SQLite / PostgreSQL | SQLite für Entwicklung und kleine isolierte Instanzen, Tests in der CI gegen **beide** (DB C1); `central` startet mit PostgreSQL | BESCHLOSSEN 13.11.2026 |
| M5 | Probe-Modul für den Test der Vorlage | eigenes Repo / temporär in der CI | temporär: ein Workflow im Blueprint erzeugt `probe` und lässt dessen Tests laufen; kein dauerhaftes Repo | BESCHLOSSEN 13.11.2026 |

## 4. Umsetzung

### 4.1 Inhalt eines neuen Moduls

| Datei / Bereich | Inhalt | Regel |
|---|---|---|
| `.github/` | aus dem Blueprint: Issues mit Freigabe, Labels, Meilensteine, `pruefungen`, Release, Dependabot, CodeQL | Plattform §6 «Ablauf» |
| `config/eduksx.php` | `module` = Schlüssel, Betriebsart, Datenklasse, Standards (`db`, `api`) | API G2, DB E5 |
| `routes/api.php` | nur `/api/v1/…`; Gruppe mit Core-Middleware (`request_id`, Kopfzeilen, Abruflimit) | API A1, C5–C7 |
| `openapi/<modul>-v1.json` | Grundgerüst OpenAPI 3.1 mit `info.x-eduksx-module`, Lizenz, `Problem`, Sicherheitsschema | API D3 |
| `/.well-known/eduksx-module.json` | aus `config/eduksx.php` erzeugt | S5, [Schema](../spec/v1/module-manifest.schema.json) |
| `/up`, `/health` | Laravel-Health plus Core-Prüfungen | S5, [Schema](../spec/v1/health.schema.json) |
| `database/migrations` | erste Migration mit `StrictSchema`, Schema = Modulschlüssel | DB A4, E2 |
| `app/Data/Purposes.php` | Zweck, Rechtsgrundlage, Geltungsbereich, Löschfrist je Tabelle | DB B9 |
| `tests/` | Konformitätstest (Core), Mandantentest mit zwei Organisationen (DB B1 Regel 5), Export «alle Daten einer Person» (DB B8) als Gerüst | DB C3, API D7 |
| Seite `/sitemap` | Baustein `Sitemap` aus `@eduksx/ui` (`EDX-UI:sitemap`), Daten aus den Menüdaten des Moduls (`NavGroup[]`) plus Liste der Seiten ohne Menüpunkt; Link im Benutzermenü der Seitenleiste («Sitemap», zwischen «Hilfe» und «Abmelden») | neu: Sitemap S1–S4 |
| `/sitemap.xml`, `/robots.txt` | nur öffentliche Seiten (ohne Anmeldung, ohne Token, ohne Parameter); absolute Adressen aus `APP_URL`; `robots.txt` nennt `Sitemap: <APP_URL>/sitemap.xml` | neu: Sitemap S5–S6 |
| `tests/` | Vollständigkeitstest: jede GET-Route, die eine Seite zeigt, steht in der Sitemap oder in einer begründeten Ausnahmeliste | neu: Sitemap S7 |
| `.spectral.yaml` | erweitert den Regelsatz `eduksx` aus Core | API D3 |
| `Dockerfile` | aus dem Blueprint; Rollen web/worker/scheduler | Plattform §6 «Betrieb» |
| `docs/DATENSCHUTZ-VERZEICHNIS.md`, `docs/DATENSCHUTZ-FOLGENABSCHAETZUNG.md` | aus `docs/vorlagen/` | DB B9, B10; API C9 |
| `docs/NACHWEIS-ISMS.md` | Nachweis für das ISMS der Schule, aus `docs/vorlagen/AUFTRAGSBEARBEITUNG-ZH.md` Teil D | KONZEPT-DATENSCHUTZ-ZH §6 |
| `docs/third-party.json` | Laravel, `eduksx/core` mit Lizenz | AGENTS.md |
| `composer.json` | `php` ≥ Mindestversion, Skript `ci:check` (Stil, Analyse, Typen, Tests auf SQLite und PostgreSQL, Spectral); axe-core und Tests im Browser im Endtest (KONZEPT-QUALITAET §4a) | [KONZEPT-STACK.md](KONZEPT-STACK.md) §3, §5 |
| `package.json`, CI | Inertia, React, TypeScript, Tailwind, `@eduksx/ui`; Node nach Mindestversion | KONZEPT-STACK §2, §3 |

### 4.2 Teil in `eduksx/core`

`php artisan eduksx:module-init` schreibt nur Dateien, die es noch nicht gibt, und meldet Abweichungen bei
bestehenden (wiederholbar). Er ist im Core gebaut (EduKSX-Core #63). Was er heute nicht anlegt, steht in §4.4a.

### 4.3 Datenschutz-Vorlagen

- [Verzeichnis der Bearbeitungen](vorlagen/DATENSCHUTZ-VERZEICHNIS.md) – je Modul, aus DB B9 und API C9 befüllt
- [Datenschutz-Folgenabschätzung](vorlagen/DATENSCHUTZ-FOLGENABSCHAETZUNG.md) – Pflicht nach DB B10 bei Datenklasse
  «besonders schützenswert» oder Online-Zugang für viele Personen; bei Kunden im Kanton Zürich gilt zusätzlich die
  Vorlage des Kantons

Die Vorlagen sind Arbeitshilfen, keine Rechtsberatung; die Prüfung durch eine Fachperson bleibt (#22).

### 4.4 Tests der Vorlage

- Workflow im Blueprint (M5): Probe-Modul erzeugen, `composer test`, Konformitätstest, Steckbrief gegen das Schema.
- Dieses Repo prüft nur, dass die Vorlagen und Verweise vorhanden sind (`tests/`).

### 4.4a Probe-Modul vom 28.12.2026 (#37)

Von Hand erzeugt nach §2 Schritt 4 (Laravel 13, PHP 8.5, SQLite, `eduksx/core` vom Stand `main`), danach gelöscht. Nicht dabei:
Dateien aus dem Blueprint, Oberfläche, PostgreSQL und ein Lauf in GitHub Actions.

| Prüfung | Ergebnis | Status |
| --- | --- | --- |
| Prüfprofil `eduksx-modul` im my-github-blueprint | vorhanden; «Konformität prüfen» verlangt damit Sitemap und Pflichtseiten | Erledigt 🟢 |
| `eduksx:module-init` | legt 7 Dateien und 4 Skripte an, zweiter Lauf ändert nichts | Erledigt 🟢 |
| Konformitätstest direkt danach | **6 von 10 Prüfungen scheitern**: Laravel und Vorlage passen noch nicht ohne Handarbeit zusammen (Liste unten) | Erledigt 🟢 |
| Konformitätstest nach den Ergänzungen | grün, 2 Prüfungen übersprungen, weil der Core ohne Angabe vom DB-Standard 1.2.1 ausgeht; PHPStan Stufe 8 und Pint ohne Befund | Erledigt 🟢 |
| Steckbrief gegen `spec/v1/module-manifest.schema.json` | gültig | Erledigt 🟢 |
| Nachtrag 31.12.2026 (#502): derselbe Test an einem frischen Laravel-13-Projekt mit `eduksx/core` 0.15.0 | direkt nach dem Befehl grün (EduKSX-Core #567, PR #599) | Erledigt 🟢 |
| Dauerhafter Lauf in der CI (M5) | fehlt; Folge-Issue im my-github-blueprint | Offen (Arbeit im my-github-blueprint) |

Beim Probe-Modul von Hand nötig, **seit `eduksx/core` 0.15.0 vom Befehl erledigt** (EduKSX-Core #567, nachgeführt mit #502):
`Problem::register()` in `bootstrap/app.php`, `UseEduksxFormat` am Kanal `stack`, `StrictSchema::harden('users')`, Datenklassen der
Tabelle `users`, `classification` samt Standards im Steckbrief und eine erste Rollen-Rechte-Matrix.

- **Neues Laravel-Projekt:** Der Konformitätstest ist direkt nach `eduksx:module-init` grün.
- **Bestehendes Modul:** Die Tabelle `users` bleibt unberührt; was offen ist, nennt der Befehl.
- **Weiterhin von Hand:** eigene Rechte und Rollen in `config/eduksx.php` festlegen, danach `eduksx:rollen-rechte` und
  `composer ci:check` ausführen. Der Befehl nennt diese Schritte.

### 4.5 Sitemap

Status: **BESCHLOSSEN** am 18.12.2026 (Freigabe Projektverantwortliche:r, #177). Den Baustein
liefert EduKSX-UI (EduKSX-UI#206).

- **S1 Pflicht:** Jedes Modul mit Oberfläche hat die Seite `/sitemap`. Ausgenommen sind Module ohne eigene Oberfläche (reine Dienste, z. B. Core).
- **S2 Aus den Menüdaten, nicht von Hand:** Die Sitemap wird aus denselben Daten gebaut wie die Seitenleiste (`NavGroup[]`). Von Hand gepflegt wird nur die Liste der Seiten **ohne** eigenen Menüpunkt (Detailseiten, Abläufe, Links aus Mails), direkt neben den Menüdaten im selben Ordner, mit dem Menüpunkt, unter dem sie liegen, und dem Weg dorthin (`über Seite`, `Ablauf`, `Mail/Brief`).
- **S3 Rechte:** Die Sitemap zeigt einer Person nur Seiten, die sie mit ihren Rechten öffnen darf. Massgebend ist dasselbe Recht wie im Menü bzw. auf der Route; geprüft wird das Recht, nie der Rollenname. Seiten unter einem Menüpunkt erben dessen Sichtbarkeit; hat eine Unterseite ein strengeres Recht, trägt sie es selbst. Öffentliche Seiten sehen alle. Bereiche mit Zugang ohne Konto (z. B. Link mit Code) erscheinen nur bei Rollen, die diese Personen betreuen; das Modul nennt die Wahl in seinem Konzept.
- **S4 Darstellung:** Seiten mit Menüpunkt sind Links. Seiten mit Platzhalter in der Adresse (z. B. `{id}`) sind kein Link, sondern Text mit Kennzeichen «ohne Menüpunkt» und dem Weg dorthin. Keine Personendaten, keine Zahlen aus dem Betrieb.
- **S5 `sitemap.xml` nur öffentlich:** Nur Seiten, die ohne Anmeldung und ohne Token lesbar sind (Startseite, Info-, Hilfe- und Rechtsseiten). Nie: angemeldete Seiten, Seiten mit Token oder Code (Eltern- oder Lehrpersonenzugang), Anmeldung, Demo, Adressen mit Parametern, Downloads. Grund: Suchmaschinen können angemeldete Seiten ohnehin nicht lesen; deren Adressen zu veröffentlichen würde nur Aufbau und Zugänge der Anwendung verraten (Informationssicherheit, IDG ZH).
- **S6 Nur Produktion wird indexiert:** In den Umgebungen «entwicklung» und «test» liefert `robots.txt` `Disallow: /`, alle Antworten tragen `X-Robots-Tag: noindex, nofollow`, und `sitemap.xml` antwortet 404. Nur «produktion» erlaubt das Indexieren der öffentlichen Seiten. Mandantenfähig: die Adressen kommen aus `APP_URL` der Instanz, nie fest im Code.
- **S7 Vollständigkeit wird geprüft:** Ein Test im Modul geht alle GET-Routen durch und verlangt, dass jede Seiten-Route in der Sitemap steht oder in einer Ausnahmeliste mit Grund (Weiterleitung, Download, JSON). Eine neue Seite ohne Eintrag lässt die CI scheitern.

### 4.6 Pflichtregeln aus den Prüfpunkten (MV1–MV7)

Status: **BESCHLOSSEN** am 18.12.2026 (Kacheln zu #132, #133, #136, #138, #139, festgehalten in
[ENTSCHEIDE-PRUEFPUNKTE-2026-12.md](ENTSCHEIDE-PRUEFPUNKTE-2026-12.md)), Auslegungen vom 20.12.2026 (#232). Die Regeln
gelten für jedes Modul, auch für eigenständige Module ohne Ident, Connect oder Leitstand. Abweichungen dokumentiert das
Modul mit Begründung.

| Nr. | Regel | Herkunft | Status |
| --- | --- | --- | --- |
| MV1 | **Administration getrennt:** Die Administration liegt unter `/admin`, mit Anmeldung, zweitem Faktor und dem Recht `administration.access`; der Fachprozess hat einen eigenen Pfad. Das Recht steht im Manifest (KONZEPT-ROLLEN RO17) und gilt als privilegiert (KONZEPT-ANMELDUNG §3). | #132, #232 Punkt 7 | Im Test |
| MV2 | **Übersicht nur mit Zahlen:** Die Übersicht der Administration zeigt Zahlen, keine Namen. | #133 | Im Test |
| MV3 | **Keine Rohprotokolle:** Entwickler- und Systemseiten zeigen keine Rohprotokolle. Ein Rohprotokoll ist ein ungefiltertes Log (Anwendung, Server, Warteschlange) oder die ungefilterte Ansicht einer Protokolltabelle. Aufbereitete Protokolle bleiben erlaubt: Mail-Protokoll, Verlauf der Updates, letzte Änderungen der Einstellungen. Aufbereitet heisst: feste Feldliste, Filter und genannter Zweck. Felder mit Personendaten darin (z. B. die Empfängeradresse) zeigt nur ein eigenes Recht, das nicht in `administration.access` enthalten ist; ohne das Recht liefert auch die Schnittstelle sie nicht. Für die Empfängeradresse im Mail-Protokoll heisst es `mail_recipients.read`. Für besonders schützenswerte Felder gilt das Leseprotokoll nach DB B11. | #133, #232 Punkt 5; EduKSX-Core #390 | Im Test |
| MV4 | **Sicherungen nur als Liste:** Die Oberfläche zeigt Sicherungen als Liste, ohne Download und ohne Wiederherstellen. Einzige Ausnahme ist der Download, den der Betrieb nach [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md) SI10 für den Umzug einer Instanz einschaltet, mit den dort genannten Bedingungen. | #133 | Im Test |
| MV5 | **Datenklasse im Steckbrief:** Das Feld `classification` (höchste Stufe des Moduls, KONZEPT-DATENSCHUTZ-ZH §2) ist Pflicht. Bearbeitet das Modul Felder der Klasse «besonders schützenswert» (DB B2), ist die Folgenabschätzung bzw. Vorabkontrolle ein fester Schritt vor dem Echtbetrieb; daneben gilt der zweite Auslöser aus DB B10 (KONZEPT-DATENSCHUTZ-ZH DZ8). Technische Geheimnisse (Passwort-Hash, Token) lösen den Schritt allein nicht aus, obwohl auch sie zur Stufe «vertraulich» zählen. OFFEN: `classification` unterscheidet die beiden Fälle nicht; ob der Steckbrief dafür ein eigenes Feld braucht, wird mit der nächsten Schemaversion entschieden. Das Schema `module-manifest` verlangt `classification` ab der nächsten Schemaversion; bis dahin prüft es der Konformitätstest. | #136, #232 Punkt 6 | Core 🟢 Erledigt (EduKSX-Core #62, 0.6.0); eigenes Feld im Steckbrief Offen |
| MV6 | **Glossary-Einbindung:** eine Zeile, feste Version mit SRI, `async`, Herkunft nur aus einer festen Liste. In Produktion erst, wenn die Auflagen des Datenschutzes erfüllt sind (Betreiberin genannt, Datenschutzerklärung nachgeführt). | #138 | Im Test |
| MV7 | **Lizenzübersicht:** `docs/LIZENZEN.md` und `docs/third-party.json` mit dem Feld `vermarkten` (`frei`, `bedingungen`, `klaeren`); die Mechanik kommt aus dem Blueprint. | #139 | Im Test |

### 4.7 Pflichtseiten eines Moduls (MV8)

Status: **BESCHLOSSEN** am 20.12.2026 (Kacheln und Antwort von Projektverantwortliche:r zum Vorschlag «Regeln für
Versionen, Issues, Threads und Module», #294). Der Ort der Links gilt **vorerst** und kann später neu entschieden
werden. MV8-O1 (Testoberflächen) ist seit dem 20.12.2026 entschieden.

**MV8:** Jedes Modul mit eigener Weboberfläche bietet die Seiten und Angaben W1 bis W13 an und verlinkt sie in der
Fusszeile jeder Seite. Der Beschluss vom 07.12.2026 mit sechs Pflichtlinks (EduKSX-UI `docs/GUIDELINE.md` §4.1,
EduKSX-UI#123) wird damit erweitert; die sechs bisherigen Links bleiben Pflicht.

**Geltung:**

- Massgebend ist dieselbe Abgrenzung wie bei der Sitemap (S1): Module ohne eigene Oberfläche sind ausgenommen. Das
  sind heute Core, Ident, Connectors-Client und die Bibliothek EduKSX-UI.
- Die Regel gilt auch für eigenständige Module ohne Ident, Connect oder Leitstand.
- Fehlt ein Punkt, vermerkt das Modul die Abweichung mit Begründung (wie bei MV1–MV7 und im Abweichungsregister nach
  EduKSX-UI `docs/KONZEPT-MARKE.md` §8). Geprüft wird das vor jedem Meilenstein.

| Nr. | Pflicht | Was verlangt ist | Entscheid | Status |
| --- | --- | --- | --- | --- |
| W1 | **Version** | Seite in der Anwendung mit Versionshinweisen in Einfacher Sprache je Version («Das ist neu»). Die vollständigen Release Notes (`CHANGELOG.md`) sind wahlweise auf derselben Seite oder verlinkt. Der Link in der Fusszeile zeigt die laufende Versionsnummer. Ein Link allein auf `CHANGELOG.md` bei GitHub genügt nicht. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0; EduKSX-Connectors #299, 0.2.0) |
| W2 | **API-Beschreibung** | Link auf `/api/docs` nach [API-Standard](KONZEPT-API-GUIDELINE.md) D4 (dort schon Pflicht, API-E16; Übergang ohne freigeschaltete Operation: D4). Die Beschreibung nennt auch die Lizenz der Daten. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W3 | **Entwicklerhinweise** | Öffentliche Seite für Personen, die das Modul anbinden oder weiterentwickeln: Aufbau, Einstieg, Verweise auf Quellcode und API. Keine Geheimnisse, keine internen Adressen, keine Personendaten. Die Entwicklerseite der Administration (MV3) ersetzt sie nicht. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W4 | **KI-Hinweise** | Seite, die erklärt, wie sich das Modul und seine Daten mit KI-Werkzeugen nutzen lassen und welche Daten nicht in einen KI-Dienst gehören (keine Personendaten). Vorbild: «Mit KI recherchieren» im Glossary. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W5 | **Hilfe** | Hilfe in Einfacher Sprache mit Bildschirmfotos und Links auf die beschriebenen Seiten. Bildschirmfotos zeigen nur erfundene Daten (AGENTS.md). Nach Rolle gegliedert ([Plattform](KONZEPT-PLATTFORM.md) §6). | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W6 | **Datenschutzhinweise** | Eigene Seite mit der Datenschutzerklärung der Instanz, aktuell zur laufenden Version. Ein Link auf Arbeitsdokumente im Repository genügt nicht. Geändert wird sie im selben Pull Request wie die Funktion, die eine Bearbeitung ändert (siehe auch MV6, DZ10). | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0; EduKSX-Connectors #299, 0.2.0) |
| W7 | **Rechtliches** | Eigene Seite mit Nutzungsbedingungen und Lizenzangaben, aktuell zur laufenden Version. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W8 | **Impressum** | Eigene Seite, nicht nur ein Abschnitt unter «Rechtliches». Die Angaben zur Betreiberin (Name, Anschrift, Kontakt, Kontakt für den Datenschutz) werden in der Administration der Instanz gepflegt, nie fest im Code. Fehlen sie, zeigt die Seite einen Hinweis statt leerer Felder. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0; EduKSX-Connectors #299, 0.2.0) |
| W9 | **Quellcode mit Lizenz** | Link auf den Quellcode der laufenden Version (Tag) mit dem Namen der Lizenz im Linktext, z. B. «Quellcode (AGPL-3.0)» (AGPL-3.0 §13). | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0; EduKSX-Connectors #299, 0.2.0) |
| W10 | **Datenlizenz** | Es gibt keine allgemeine Datenlizenz für die Plattform. Jedes Modul legt die Lizenz seiner Daten selbst fest und zeigt sie sichtbar an (Fusszeile und «Rechtliches»). Gibt ein Modul keine Daten zur Weiternutzung frei, sagt es das ebenso sichtbar. Der Entscheid je Modul steht im Konzept des Moduls. | BESCHLOSSEN 20.12.2026 (Kachel, K6) | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W11 | **GitHub Pages** | Link auf die Übersichtsseite des Repositorys. Die Adresse ist eine Einstellung der Instanz. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W12 | **Ko-fi** | Link auf die Sponsorseite `https://ko-fi.com/markussxch` ([UNTERSTUETZEN.md](UNTERSTUETZEN.md)). Nur ein einfacher Link: kein eingebetteter Knopf, kein Skript und kein Bild von einem fremden Server. Die Adresse ist eine Einstellung der Instanz. | BESCHLOSSEN 20.12.2026 (Antwort im Chat, K5) | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0) |
| W13 | **Fehler melden** | Link auf das Issue-Formular des Moduls (bleibt Pflicht, Entscheid vom 07.12.2026). Die Adresse ist eine Einstellung der Instanz. | BESCHLOSSEN 20.12.2026 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0; EduKSX-Glossary #767, 0.25.0; EduKSX-Connectors #299, 0.2.0) |

**Ort der Links (K5, BESCHLOSSEN 20.12.2026, vorerst):**

- Alle Punkte W1 bis W13 stehen als Links in der Fusszeile, wie heute im Glossary; neu dazu kommt Ko-fi.
- Auf dem Handy ist die Fusszeile eingeklappt (Kurzversion und Ausklapp-Knopf), ab Tablet immer ausgeklappt.
- Texte, Reihenfolge und Baustein (`AppFooter`) legt EduKSX-UI `docs/GUIDELINE.md` §4.1 fest. Die Nachführung dort
  läuft über EduKSX-UI#236. Bis dahin gilt die Reihenfolge des Glossary.
- Modulspezifische Links (im Glossary «Administration» und «Text prüfen») bleiben zusätzlich erlaubt.

**Datenlizenz (K6, BESCHLOSSEN 20.12.2026):** Bestehende Festlegungen bleiben: Glossary CC BY 4.0
([Plattform](KONZEPT-PLATTFORM.md) S8). Für die anderen Module ist die Datenlizenz noch nicht festgelegt.

**Gemeinsame Regeln:**

- **Einfache Sprache** heisst hier: kurze Sätze, eine Aussage je Satz, bekannte Wörter, Fachwörter erklärt, keine
  internen Nummern von Entscheiden oder Issues im Text. Gemeint ist nicht die geprüfte «Leichte Sprache».
- **Externe Ziele** (Quellcode, Datenlizenz, GitHub Pages, Ko-fi, Fehler melden) sind einfache Links, die in einem
  neuen Tab öffnen. Die Anwendung lädt dafür nichts von fremden Servern; es fliessen keine Daten ab, solange niemand
  klickt (Datenminimierung, IDG ZH).
- **Adressen aus Einstellungen:** Ist eine Adresse leer, entfällt der Link. Das Modul vermerkt das als Abweichung.
  Wer das Modul selbst betreibt, kann so die Links auf GitHub Pages und Ko-fi ausblenden.
- **Öffentlich lesbar:** Die Seiten W1 bis W8 sind ohne Anmeldung lesbar und stehen in `sitemap.xml` (S5).
- **Aktuell halten:** Versionshinweise, Hilfe, Datenschutzhinweise und Rechtliches werden vor jedem Release geprüft
  und nachgeführt. Die Abhakliste dafür kommt über den Blueprint (my-github-blueprint#210, #211).
- **Pfade (Empfehlung, keine Pflicht):** `/versionen`, `/api/docs`, `/entwickler`, `/hilfe`, `/datenschutz`,
  `/rechtliches`, `/impressum`. Bestehende Pfade müssen nicht umziehen.

**Testoberflächen (MV8-O1, BESCHLOSSEN 20.12.2026, Kachel):** Für Oberflächen, die nur Entwickler:innen zum Testen
dienen (heute die Testplattform in EduKSX-Connectors), gilt MV8 verkürzt. Pflicht sind dort fünf Links in der
Fusszeile: Version (W1, ein Link auf die Release Notes genügt), Datenschutzhinweise (W6), Impressum (W8), Quellcode
mit Lizenz (W9) und Fehler melden (W13). Die gemeinsamen Regeln gelten auch hier. Die übrigen Punkte sind freiwillig.

| Nr. | Frage | Optionen | Entscheid | Status |
| --- | --- | --- | --- | --- |
| MV8-O1 | Gilt MV8 für Oberflächen, die nur Entwickler:innen zum Testen dienen? | voll / verkürzt / gar nicht | **verkürzt** (fünf Links): Die Testplattform ist kein Modul für Schulen, läuft aber auf einem öffentlich erreichbaren Server | BESCHLOSSEN 20.12.2026, Im Test |

**Stand der Module am 20.12.2026** (aus dem Quellcode gelesen, laufende Instanzen nicht geprüft):

| Modul | Erfüllt | Fehlt oder nur teilweise | Folge-Issue | Status |
| --- | --- | --- | --- | --- |
| Glossary | W1–W11, W13 | W12 Ko-fi; eigene Fusszeile statt `AppFooter` | EduKSX-Glossary#767 | 🟢 Erledigt (EduKSX-Glossary #767, 0.25.0) |
| Registry | W7, W9, W13 | W1 (nur Link auf `CHANGELOG.md`), W2 (nur JSON), W3 (nur Administration), W4, W5 (ohne Bildschirmfotos), W6 (keine eigene Seite), W8 (nur Abschnitt, Teil fest im Code), W10, W11, W12 | EduKSX-Registry#397 | 🟢 Erledigt (EduKSX-Registry #397, 0.7.0) |
| Connectors (Testplattform) | – | die fünf Links nach MV8-O1 (W1, W6, W8, W9, W13) | EduKSX-Connectors#299 | 🟢 Erledigt (EduKSX-Connectors #299, 0.2.0) |
| Core, Ident, Connectors-Client, UI | ausgenommen (keine eigene Oberfläche) | – | – | Erledigt 🟢 |

## 5. Issues

| Issue | Inhalt | Status |
|---|---|---|
| #28 | Dieses Konzept und die Datenschutz-Vorlagen | `_3 Beta-Test` |
| #37 (0.3.0) | Profil `eduksx-modul` im my-github-blueprint und Probe-Modul (M1, M5) | Probe von Hand bestanden (§4.4a), Lauf in der CI Offen (Arbeit im my-github-blueprint) |
| EduKSX-Core #63 | Befehl `eduksx:module-init` (4.2) | gebaut |
| #294 | Pflichtseiten eines Moduls (§4.7, MV8) | 🟢 Erledigt (#294, Architektur 0.6.0) |
| #515 | Registrierung neuer Module vollständig beschreiben (§2) | Im Test |

## 6. Verlauf

- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
- 01.01.2027: §2 um Dependabot, Core-Liste und Anschluss an Ident ergänzt, feste Core-Version entfernt (#515).
- 31.12.2026: §4.4a nach `eduksx/core` 0.15.0 nachgeführt: Konformitätstest ohne Handarbeit grün (#502).
- 28.12.2026: Probe-Modul von Hand erzeugt, Lücken des Befehls festgehalten (§4.4a, #37).
- 20.12.2026: MV8-O1 entschieden: Testoberflächen verkürzt mit fünf Links (#294).
- 20.12.2026: §4.7 mit MV8 «Pflichtseiten eines Moduls» (W1–W13), Ort der Links (Fusszeile, vorerst) und Regel zur Datenlizenz (#294).
- 20.12.2026: §4.6 mit den Pflichtregeln MV1–MV7 aus den Prüfpunkten #132, #133, #136, #138, #139 und den Auslegungen aus #232 (#229).
- 18.12.2026: Sitemap-Regel S1–S7 als §4.5 aufgenommen, Status BESCHLOSSEN (#177).
- 25.11.2026: Stack, Mindestversionen und `ci:check` aus [KONZEPT-STACK.md](KONZEPT-STACK.md) aufgenommen (#79).
- 13.11.2026: Abgenommen, M1–M5 beschlossen; Probe-Modul nach #37 abgespalten.
- 13.11.2026: Konzept angelegt mit Ablauf, Inhalt und Datenschutz-Vorlagen.
