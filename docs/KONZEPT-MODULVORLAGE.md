# Konzept: Vorlage für neue Module (#28)

Stand: 20.12.2026 (Meilenstein 0.2.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** – abgenommen am 13.11.2026 (#28); Blueprint-Profil und
Probe-Modul folgen mit #37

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
4. **Laravel-Gerüst:** `composer create-project laravel/laravel .`, dann `composer require eduksx/core:^0.1` und
   `php artisan eduksx:module-init` (aus Core, siehe 4.2) – legt die Dateien aus 4.1 an.
5. **Vertrag zuerst:** `openapi/<modul>-v1.json` ergänzen (API D3), erst dann Routen.
6. **Prüfen:** `composer test` (inkl. Konformitätstest) und CI grün; Steckbrief besteht
   [module-manifest.schema.json](../spec/v1/module-manifest.schema.json).
7. **Datenschutz:** Verzeichnis der Bearbeitungen und – falls nötig – Folgenabschätzung aus den Vorlagen (4.3) ausfüllen.
8. **Register nachführen:** Status `aktiv`, Repo eintragen (Pull Request hier).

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
bestehenden (wiederholbar). Er kommt in Core erst, wenn das erste neue Modul ihn braucht (Core: «nichts auf Vorrat») –
voraussichtlich mit `codex` oder `timetable`; bis dahin gilt dieser Abschnitt als Checkliste.

### 4.3 Datenschutz-Vorlagen

- [Verzeichnis der Bearbeitungen](vorlagen/DATENSCHUTZ-VERZEICHNIS.md) – je Modul, aus DB B9 und API C9 befüllt
- [Datenschutz-Folgenabschätzung](vorlagen/DATENSCHUTZ-FOLGENABSCHAETZUNG.md) – Pflicht nach DB B10 bei Datenklasse
  «besonders schützenswert» oder Online-Zugang für viele Personen; bei Kunden im Kanton Zürich gilt zusätzlich die
  Vorlage des Kantons

Die Vorlagen sind Arbeitshilfen, keine Rechtsberatung; die Prüfung durch eine Fachperson bleibt (#22).

### 4.4 Tests der Vorlage

- Workflow im Blueprint (M5): Probe-Modul erzeugen, `composer test`, Konformitätstest, Steckbrief gegen das Schema.
- Dieses Repo prüft nur, dass die Vorlagen und Verweise vorhanden sind (`tests/`).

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
| MV3 | **Keine Rohprotokolle:** Entwickler- und Systemseiten zeigen keine Rohprotokolle. Ein Rohprotokoll ist ein ungefiltertes Log (Anwendung, Server, Warteschlange) oder die ungefilterte Ansicht einer Protokolltabelle. Aufbereitete Protokolle bleiben erlaubt: Mail-Protokoll, Verlauf der Updates, letzte Änderungen der Einstellungen. Aufbereitet heisst: feste Feldliste, Filter und genannter Zweck. Felder mit Personendaten darin (z. B. die Empfängeradresse) zeigt nur ein eigenes Recht, das nicht in `administration.access` enthalten ist; ohne das Recht liefert auch die Schnittstelle sie nicht. Für besonders schützenswerte Felder gilt das Leseprotokoll nach DB B11. | #133, #232 Punkt 5; EduKSX-Core #390 | Im Test |
| MV4 | **Sicherungen nur als Liste:** Die Oberfläche zeigt Sicherungen als Liste, ohne Download und ohne Wiederherstellen. Einzige Ausnahme ist der Download, den der Betrieb nach [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md) SI10 für den Umzug einer Instanz einschaltet, mit den dort genannten Bedingungen. | #133 | Im Test |
| MV5 | **Datenklasse im Steckbrief:** Das Feld `classification` (höchste Stufe des Moduls, KONZEPT-DATENSCHUTZ-ZH §2) ist Pflicht. Bearbeitet das Modul Felder der Klasse «besonders schützenswert» (DB B2), ist die Folgenabschätzung bzw. Vorabkontrolle ein fester Schritt vor dem Echtbetrieb; daneben gilt der zweite Auslöser aus DB B10 (KONZEPT-DATENSCHUTZ-ZH DZ8). Technische Geheimnisse (Passwort-Hash, Token) lösen den Schritt allein nicht aus, obwohl auch sie zur Stufe «vertraulich» zählen. OFFEN: `classification` unterscheidet die beiden Fälle nicht; ob der Steckbrief dafür ein eigenes Feld braucht, wird mit der nächsten Schemaversion entschieden. Das Schema `module-manifest` verlangt `classification` ab der nächsten Schemaversion; bis dahin prüft es der Konformitätstest. | #136, #232 Punkt 6 | Im Test |
| MV6 | **Glossary-Einbindung:** eine Zeile, feste Version mit SRI, `async`, Herkunft nur aus einer festen Liste. In Produktion erst, wenn die Auflagen des Datenschutzes erfüllt sind (Betreiberin genannt, Datenschutzerklärung nachgeführt). | #138 | Im Test |
| MV7 | **Lizenzübersicht:** `docs/LIZENZEN.md` und `docs/third-party.json` mit dem Feld `vermarkten` (`frei`, `bedingungen`, `klaeren`); die Mechanik kommt aus dem Blueprint. | #139 | Im Test |

## 5. Issues

| Issue | Inhalt | Status |
|---|---|---|
| #28 | Dieses Konzept und die Datenschutz-Vorlagen | `_3 Beta-Test` |
| #37 (0.3.0) | Profil `eduksx-modul` im my-github-blueprint und Probe-Modul (M1, M5) | `triage` |
| (folgt, EduKSX-Core) | Befehl `eduksx:module-init` (4.2) | mit dem ersten neuen Modul |

## 6. Verlauf

- 20.12.2026: §4.6 mit den Pflichtregeln MV1–MV7 aus den Prüfpunkten #132, #133, #136, #138, #139 und den Auslegungen aus #232 (#229).
- 18.12.2026: Sitemap-Regel S1–S7 als §4.5 aufgenommen, Status BESCHLOSSEN (#177).
- 25.11.2026: Stack, Mindestversionen und `ci:check` aus [KONZEPT-STACK.md](KONZEPT-STACK.md) aufgenommen (#79).
- 13.11.2026: Abgenommen, M1–M5 beschlossen; Probe-Modul nach #37 abgespalten.
- 13.11.2026: Konzept angelegt mit Ablauf, Inhalt und Datenschutz-Vorlagen.
