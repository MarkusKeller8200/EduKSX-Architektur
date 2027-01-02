# Konzept: DB-Standard der EduKSX-Plattform (#9, #11, #20)

Stand: 20.12.2026 (Version 1.6) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** – Version 1.5 beschlossen am 25.11.2026
(Version 1.4 am 22.11.2026, Version 1.3 am 20.11.2026, Version 1.2 am 13.11.2026, Version 1.0 und 1.1 am 12.11.2026).
**Version 1.6 ist im Test** (#128, #129): Die Richtung ist seit 28.11.2026 beschlossen (W3, W4, W5 in
[ENTWURF-DATENMODELL.md](ENTWURF-DATENMODELL.md) §6); die Ausgestaltung in B2, B11 und E4 ist **EMPFOHLEN**, bis sie
abgenommen ist. Entschieden am 18.12.2026: Schema der Referenzlisten (E4a) und Recht für das Merkmal (B2a).
**Nachtrag A7a ist im Test** (#238): Löschung im verketteten Protokoll als leere Hülle, Fristen des
Sicherheitsprotokolls je Kategorie (DB-E15 neu gefasst, DB-E23).
**Nachtrag zu A7a Regel 8 ist im Test** (#250): Die Einträge zu einem Halt bleiben bis zu dessen Ende und danach 12 Monate (DB-E25).
**Nachtrag A7a Regel 10 ist im Test** (EduKSX-Core #372): Eine einzelne Angabe wird über einen Verweis mit Salz geleert, die Kette bleibt prüfbar (DB-E34), entschieden am 19.12.2026.
**Nachtrag B2b ist im Test** (#247): Sperrvermerke wirken auch ohne Recht (DB-E26); Schnitt der Rechte nach Zweck (DB-E27) und
Auskunft bei Sperrvermerken (DB-E28): beide entschieden am 18.12.2026; Auskunft bestätigt 02.01.2027 (#22, Frage 16).
**Nachtrag B13 ist im Test** (#253): Anzeige und Kennzeichen bei eingeschränkter Bearbeitung (DB-E29), entschieden am 18.12.2026.
**Nachtrag C2 ist beschlossen** (18.12.2026, #246): Dump aus der Anwendung und Zurückspielen in ein laufendes System (DB-E24).

Verbindlicher Datenbank-Standard für **alle** EduKSX-Module (Glossary, Rechtssammlung, Intranet, Stundenplan …) – für
Menschen und KI-Agenten. Er enthält nur Regeln, die für jedes Modul gelten. Fachliche Tabellen, Befehle und
modulspezifische Entscheide stehen im Datenmodell des jeweiligen Moduls, das auf diesen Standard verweist (für das
Glossary: `docs/KONZEPT-DB-GUIDELINE.md` im Repo EduKSX-Glossary).

**Verbindlichkeit** (Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md)): Alle Regeln sind **BESCHLOSSEN**
(12.11.2026 bzw. – für Teil E und B7–B14 – 13.11.2026), ausser sie sind ausdrücklich als **ZU PRÜFEN** gekennzeichnet.

Der Standard ist in fünf Teile gegliedert:

| Teil | Inhalt |
| --- | --- |
| [A · Grundregeln](#a--grundregeln) | Namen, Normalisierung, Schlüssel, Typen, Migrationen, Transaktionen, Sperren, Historie |
| [B · Sicherheit und Datenschutz](#b--sicherheit-und-datenschutz) | Geltungsbereiche und Mandanten, Datenklassen, Löschen und Löschregister, Identitäten, Datenbankzugänge, Rechtsrahmen, Betroffenenrechte, Zweck, Folgenabschätzung, Zugriffsprotokoll, Testdaten |
| [C · Betrieb](#c--betrieb) | Plattform SQLite/PostgreSQL, Sicherung und Wiederherstellung, RPO/RTO, Tests |
| [D · Sprachen](#d--sprachen) | Mehrsprachigkeit, Datum und Zeit, Sortierung und Suche |
| [E · Modularität und Zusammenführbarkeit](#e--modularität-und-zusammenführbarkeit) | Modulschlüssel, Schema je Modul, Plattform-IDs, Versionsbindung, Konformitätstests, Zusammenlegen |

## Grundsätze

1. **Technik englisch, Anzeige deutsch** – übersetzt wird nur über Labels im Code, nie in der Datenbank. Jeder englische
   Name hat im Datenmodell eine deutsche Beschreibung (A8). BESCHLOSSEN
2. **Kein Datenverlust** – jede Änderung überführt bestehende Daten, zählt vorher und nachher und bricht bei Abweichung
   ab. BESCHLOSSEN
3. **Öffentlich, Organisation und persönlich strikt getrennt** – technisch, nicht nur per Konvention. BESCHLOSSEN
4. **Nachvollziehbar** – jede Datenänderung ist mit wer, wann, was belegt. BESCHLOSSEN
5. **Ein fachliches Modell, datenbankspezifische Umsetzung erlaubt** – SQLite und PostgreSQL werden beide geprüft.
   BESCHLOSSEN
6. **Konzept vor Code** – Schemaänderungen, die vom Standard abweichen, kommen zuerst als Konzept-PR zur Abnahme.
   BESCHLOSSEN
7. **Eigenständig, aber zusammenführbar** – jedes Modul läuft mit eigener Datenbank in eigenem Repo; Namen und
   Schlüssel sind so gewählt, dass Datenbanken später ohne Konflikte zusammengelegt werden können (Teil E).
   BESCHLOSSEN 13.11.2026
8. **Strengstes Datenschutzrecht** – umgesetzt wird jeweils die strengste Regel aus IDG, DSG und DSGVO (B7).
   BESCHLOSSEN 13.11.2026

---

## A · Grundregeln

### A1 Namen (BESCHLOSSEN)

Alle Namen in der Datenbank sind englisch und `snake_case`.

| Regel | Element | Muster | Richtig | Falsch |
| --- | --- | --- | --- | --- |
| N1 | Sprache | englisch, `snake_case` | `short_description` | `kurzbeschreibung`, `shortDescription` |
| N2 | Tabelle | Plural | `documents`, `proposals` | `document` |
| N2 | Verknüpfung | `<besitzer_singular>_<ziel_plural>` | `document_categories`, `user_roles` | `categories_documents` |
| N2 | Protokoll | `<objekt>_audit` (unveränderlich), `<objekt>_events` (Verlauf) | `user_audit`, `proposal_events` | `user_audits` |
| N3 | Primärschlüssel | immer `id` | `id` | `document_id` als PK |
| N4 | Fremdschlüssel | `<ziel>_id` bzw. `<rolle>_id` | `responsible_user_id` | `responsible` |
| N4 | handelnde Person | `<verb>_by_id` | `approved_by_id` | `approved_by` |
| N6 | Zeitpunkt | `<x>_at` | `published_at` | `published` |
| N6 | Datum | `<x>_on` | `retrieved_on` | `retrieved_at` für ein Datum |
| N6 | Zeitraum | `valid_from` / `valid_until` | `valid_from` | `start_date` |
| N7 | Ja/Nein | `is_<x>` / `has_<x>`, nie verneint | `is_active` | `is_not_hidden` |
| N8 | Status / Art | `status` bzw. `<x>_type` | `relation_type` | `kind`, `typ` |
| N9 | Übersetzung | `<objekt>_translations` mit `locale` | `document_translations` | `documents_fr` |
| N10 | Abweichung | `<feld>_override` in `*_overrides` | `name_override` | `own_name` |
| N11 | Index | Laravel-Standard `<tabelle>_<spalten>_index` / `_unique` / `_foreign` | `document_categories_category_id_index` | `idx_cat` |
| N12 | JSON-Spalte | sprechender Name für Abbild/Liste | `snapshot`, `changes`, `details`, `scopes` | `data`, `json` |
| N13 | Mandant | `organization_id` | `organization_id` | `tenant`, `school_id` |

Darum herum: Klassen, Methoden, Variablen englisch; Werte von Status und Arten englisch `snake_case` – identisch in
Datenbank, API und Maschinen-Exporten; Routen der Website deutsch, der API englisch; Excel- und PDF-Spalten deutsch.

### A2 Normalisierung (BESCHLOSSEN)

Standard ist die **dritte Normalform**: Jede Information steht an genau einer Stelle.

1. **Eine Information, eine Stelle:** Jede Spalte hängt vollständig und nur vom Schlüssel ihrer Tabelle ab.
2. **Keine Listen in einem Feld:** keine kommagetrennten Werte, keine wiederholten Spalten (`alias_1`, `alias_2`).
   Mehrfachwerte bekommen eine eigene Tabelle, n:m-Bezüge eine Verknüpfungstabelle.
3. **Abgeleitete Werte werden berechnet, nicht gespeichert** (Summen, Zähler, Anzeigetexte).
4. **Auswahlwerte:** feste, vom Code bestimmte Werte als Enum mit CHECK-Regel; Werte, die eine Redaktion pflegt, als
   eigene Stammdatentabelle mit Übersetzungen.
5. **Gemeinsam, Organisation und persönlich getrennt:** Abweichungen je Organisation oder Person nie in der
   Haupttabelle, sondern in `*_overrides` (N10).
6. **Sprachen getrennt:** Übersetzungen nur in `*_translations` (D1), nie als Sprachspalten.
7. **Doppelte Speicherung nur als Ausnahme:** für unveränderliche Abbilder, Historie, Namen als Text für die
   Pseudonymisierung – für Performance nur mit Messung. Jedes Modul führt eine **Ausnahmetabelle** (Wo, was doppelt,
   Grund, wie aktuell gehalten) in seinem Datenmodell. Eine Ausnahme ohne Eintrag ist ein Fehler im Review.

### A3 Schlüssel, Fremdschlüssel, Indizes

**Primärschlüssel (BESCHLOSSEN):** Fachobjekte und Konten (sichtbar in API, Sync, Links) haben UUID v7, Protokolle,
Ereignisse und reine Hilfstabellen eine fortlaufende Zahl. Öffentliche Kurzcodes (Permalinks) sind zusätzlich eindeutig,
ersetzen aber nie die `id`. Dass UUID v7 den Erstellungszeitpunkt erkennen lässt, ist bewusst in Kauf genommen
(Entscheid 12.11.2026). Alles, was später über Modulgrenzen zusammengeführt werden kann (Historie, Löschregister,
Ereignisse für den Leitstand), trägt zusätzlich eine UUID (`event_id`); fortlaufende Zahlen gelten nur innerhalb
eines Moduls (E4, BESCHLOSSEN 13.11.2026).

**Fremdschlüssel (BESCHLOSSEN):**

| Fall | Constraint | `ON DELETE` |
| --- | --- | --- |
| Normaler Bezug | ja | passend zum Fachfall (`cascade` bei abhängigen Daten) |
| Optionaler Bezug auf Person | ja | `set null` |
| Verweis muss das Löschen einer Person oder Organisation überleben (Journal, Audit, Ereignisse) | nein, nur Index | – |

Wo der Bezug ohne Constraint bleibt, wird die Person zusätzlich als Text gespeichert (`actor_label`), damit der Eintrag
nach der Pseudonymisierung lesbar bleibt.

**Zugehörigkeit absichern (BESCHLOSSEN):** Zeigt ein Verweis auf einen Datensatz, der zum **selben** übergeordneten Objekt
gehören muss (z. B. «veröffentlichte Revision» eines Dokuments, Kind einer Organisation), wird das mit einem
zusammengesetzten Fremdschlüssel gesichert – `(document_id, published_revision_id)` → `revisions(document_id, id)` mit
UNIQUE auf `revisions(document_id, id)`. Wo das nicht geht, prüft der Service und ein Test.

**Indizes:** jede Fremdschlüssel-Spalte ist indexiert, auch ohne Constraint (SQLite und PostgreSQL legen keinen von
selbst an) – BESCHLOSSEN. Weitere Indizes nur, wenn eine konkrete, häufige Abfrage sie braucht (mit `EXPLAIN` belegt);
ungenutzte werden entfernt – BESCHLOSSEN.

### A3a Pflichtspalten je Tabellenart (BESCHLOSSEN 22.11.2026, DB-E14)

Fasst zusammen, was A3, A6, A7, B1 und B3 verlangen. Der Konformitätstest (E5) prüft die Pflichtspalten.

| Tabellenart | Pflichtspalten |
| --- | --- |
| Hauptobjekt (Fachdaten) | `id` (UUID v7), `created_at`, `created_by_id`, `updated_at`, `updated_by_id`, `lock_version` (wenn änderbar); im Papierkorb (B3) zusätzlich `deleted_at`, `deleted_by_id` |
| … Geltungsbereich Organisation | zusätzlich `organization_id` NOT NULL (B1) |
| … Geltungsbereich persönlich | zusätzlich `user_id` NOT NULL; `organization_id`, wenn an eine Organisation gebunden |
| Verknüpfung | `id` (fortlaufende Zahl), beide Fremdschlüssel mit UNIQUE über das Paar, `created_at`, `created_by_id` |
| Übersetzung `<objekt>_translations` | `id`, `<objekt>_id`, `locale`, übersetzte Felder, `translation_status`, `reviewed_by_id`, `reviewed_at`, `created_at`, `updated_at`; UNIQUE (`<objekt>_id`, `locale`) (D1) |
| Protokoll, Historie, Ereignis | `id` (fortlaufende Zahl), `event_id` (UUID), `occurred_at`; **nie** `updated_at` (unveränderlich, A7) |
| Hilfstabelle (Cache, Warteschlange, Laravel-intern) | nach Laravel; keine Fachdaten |

### A4 Datentypen, Enums, CHECK-Regeln (BESCHLOSSEN)

| Inhalt | Laravel | SQLite (STRICT) | PostgreSQL | Grenze |
| --- | --- | --- | --- | --- |
| Kurzer Text | `string` | `TEXT` | `text` | Länge über Validierung + CHECK |
| Langer Text | `text` | `TEXT` | `text` | – |
| Zeitpunkt | `timestampTz` | `TEXT` (ISO 8601, UTC) | `timestamptz` | Spalte `_at` |
| Datum | `date` | `TEXT` (ISO 8601) | `date` | Spalte `_on` |
| Ja/Nein | `boolean` | `INTEGER` | `boolean` | 0/1 |
| UUID | `uuid` | `TEXT` | `uuid` | 36 Zeichen |
| Zähler | `integer` | `INTEGER` | `integer`/`bigint` | nie `float` |
| Geldbetrag | `integer` (Rappen) | `INTEGER` | `bigint` | nie `float` |

- **Enums:** jedes Status- oder Art-Feld ist ein PHP-Backed-Enum mit deutschem Label, in der Datenbank als Text, **ab
  Beginn auf beiden Datenbanken mit CHECK-Regel**. Neue Werte brauchen eine Migration, die die Regel erweitert.
- **SQLite `STRICT`:** neue Tabellen werden strikt angelegt. STRICT kennt nur `INTEGER`, `REAL`, `TEXT`, `BLOB`, `ANY`;
  ein gemeinsamer Migrations-Helfer (in `eduksx/core`) bildet die Laravel-Typen darauf ab.
- **CHECK-Regeln** für Enums, Ja/Nein, Längen und Zeiträume gehören in die erste Migration der Tabelle (SQLite kann sie
  nachträglich nur mit Neuaufbau setzen).
- **JSON** nur für Abbilder, Protokolle und Listen ohne eigene Abfrage; sobald gefiltert oder verknüpft wird, wird der
  Wert eine Spalte.

### A5 Migrationen

- **Erweitern – umstellen – aufräumen** über zwei Versionen: in Version n nichts entfernen oder umbenennen, was Version
  n−1 noch liest. Ein Test pro Modul prüft das; bewusste Ausnahmen tragen den Vermerk
  `abwaertskompatibel: <Grund>`. BESCHLOSSEN
- **Ausnahme vor dem ersten produktiven Release (BESCHLOSSEN):** Solange ein Modul nie produktiv ausgeliefert war, darf es
  seine Migrationen einmal zu einem bereinigten Anfangsstand zusammenfassen und direkt umbenennen – nur mit Vermerk und
  Überführung der bestehenden Test-/dev-Daten. Danach gilt die Regel ohne Ausnahme.
- Pflichtteile jeder Migration: Sicherung und Probelauf auf einer Kopie; Datenüberführung zählt vorher/nachher und bricht
  bei Abweichung ab; entfallende Daten werden archiviert (siehe B3, Archiv); `down()` stellt Struktur und Daten wieder
  her, soweit möglich; keine Modellklassen in Migrationen; Daten in Blöcken (`chunkById`); ein Test je Migration.
  BESCHLOSSEN
- **Datenbankspezifisch erlaubt (BESCHLOSSEN):** Das fachliche Modell ist eines; die Umsetzung darf je Datenbank abweichen
  (z. B. STRICT nur SQLite, `uuid`/`timestamptz`/RLS nur PostgreSQL). Abweichungen stehen gebündelt im Helfer bzw. in
  einer Weiche `if ($driver === 'pgsql')` mit Kommentar – nicht verstreut.

### A6 Transaktionen und konkurrierende Speicherung (BESCHLOSSEN)

- Alles, was zusammengehört, läuft in **einer** Transaktion; bei einem Fehler wird die **gesamte** Transaktion
  zurückgerollt. Seiteneffekte (Mails, Webhooks, Dateien, Jobs) erst nach dem Commit (`afterCommit`).
- **Obergrenzen:** eine Transaktion bleibt unter rund **5 Sekunden** bzw. **10 000 geänderten Zeilen**. Was grösser ist,
  läuft über Staging-Tabellen (prüfen, dann in einer Transaktion übernehmen) oder in Blöcken mit eigenem
  Fortschrittsprotokoll, das sich fortsetzen oder vollständig zurücknehmen lässt. BESCHLOSSEN
- **Optimistisches Sperren:** änderbare Fachtabellen haben `lock_version`; gespeichert wird mit
  `WHERE id = ? AND lock_version = ?`; 0 getroffene Zeilen ergibt Konflikt (HTTP 409), nichts wird überschrieben.
  Umsetzung als kleines Trait in `eduksx/core`, kein Fremdpaket.
- Zähler atomar in der Datenbank (`increment()`), Eindeutigkeit über UNIQUE-Index, nicht über vorherige Abfrage.
- SQLite: WAL, `busy_timeout` 5000 ms, kurze Schreibtransaktionen; bei `database is locked` den ganzen Ablauf
  wiederholen.

### A7 Änderungshistorie (BESCHLOSSEN)

Jede Datenänderung – Anlegen, Ändern, Löschen, Wiederherstellen – wird mit wer, wann, was festgehalten, in **derselben
Transaktion** wie die Änderung. Module mit eigenem Revisionssystem nutzen dieses; alle anderen Tabellen schreiben in eine
zentrale Tabelle `data_changes`.

| Spalte | Inhalt | Stufe |
| --- | --- | --- |
| `id` | fortlaufende Zahl | BESCHLOSSEN |
| `event_id` | UUID, eindeutig auch über Module und Exporte hinweg | BESCHLOSSEN |
| `subject_type`, `subject_id` | Tabelle und `id` des Datensatzes (ohne Constraint, mit Index) | BESCHLOSSEN |
| `organization_id` | Mandant des Datensatzes, leer bei globalen Daten | BESCHLOSSEN |
| `action` | `created`, `updated`, `deleted`, `restored` | BESCHLOSSEN |
| `changes` | Feld → `{old, new}` nach den Regeln der Datenklasse (B2) | BESCHLOSSEN, angepasst |
| `actor_type`, `actor_id`, `actor_label` | wer | BESCHLOSSEN |
| `source` | `web`, `api`, `import`, `mcp`, `job`, `system`, `migration`, `restore` (seit 1.4) | BESCHLOSSEN |
| `transaction_id` | gemeinsame Kennung aller Einträge einer Transaktion | BESCHLOSSEN |
| `request_id` | Anfrage-ID aus dem Protokoll | BESCHLOSSEN |
| `schema_version` | Stand des Schemas, um alte Einträge richtig zu lesen | BESCHLOSSEN |
| `occurred_at` | wann, UTC | BESCHLOSSEN |

- **Erfassung:** über ein Trait im Modell **und** verbindlich über die Service-Schicht. Schreibende Zugriffe am Service
  vorbei (`DB::table()->update()`, Migrationen, Importe) schreiben die Historie selbst oder einen Sammeleintrag mit
  Anzahl. Ein Test pro Modul sucht nach Schreibzugriffen ausserhalb der Services. BESCHLOSSEN
- **Trigger** nur, wenn ein Weg am Code vorbei anders nicht abzusichern ist – dann für beide Datenbanken, dokumentiert,
  getestet und gepflegt. BESCHLOSSEN
- **Manipulationsschutz:** Einträge sind unveränderlich (keine Updates ausser Pseudonymisierung). Für das
  **Sicherheitsprotokoll** (Rollen, Rechte, Anmeldungen, Löschungen) zusätzlich eine Hash-Verkettung, deren Prüfpunkte
  täglich ausserhalb der Datenbank abgelegt werden (Protokollierung im Leitstand). Für fachliche Historie keine
  Hash-Verkettung. BESCHLOSSEN

### A7a Löschung im verketteten Protokoll (Im Test, #238, DB-E23)

Entscheid der Projektverantwortung vom 18.12.2026 (EduKSX-Core #188): Das Sicherheitsprotokoll bleibt **eine** Kette.
Die Löschung nach Fristablauf (B9) und auf Gesuch (B3, B8) darf die Prüfbarkeit der Kette nicht aufheben, und die
Verkettung darf die Löschung nicht verhindern.

| Nr. | Regel | Status |
| --- | --- | --- |
| 1 | **Leere Hülle:** Ein Eintrag, dessen Frist abgelaufen ist, wird nicht entfernt, sondern geleert. Stehen bleiben nur `id`, der Hash des Eintrags, der Hash des Vorgängers, die Version des Hash-Verfahrens und die Löschmarke `erased_at` (Zeitpunkt der Löschung, UTC). Alle übrigen Spalten werden auf leer gesetzt, auch `event_id`, `occurred_at`, Organisation, Akteur, Ziel, Aktion und Angaben | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 2 | **Hülle ist kein Personendatum:** Aus der Hülle lässt sich weder die Person noch der Vorgang ableiten. Der Hash wird darum über Felder gebildet, die sich nicht mit vertretbarem Aufwand erraten lassen (er enthält `event_id` und den Hash des Vorgängers); ein Protokoll, das das nicht erfüllt, braucht ein zufälliges Salz je Eintrag, das mit dem Inhalt gelöscht wird | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 3 | **Prüfung:** Die Prüfung der Kette nimmt eine Hülle als gültig an, wenn ihr gespeicherter Hash zum Verweis des Nachfolgers passt. Der Inhalt einer Hülle wird nicht nachgerechnet. Ein Eintrag mit Löschmarke und Inhalt oder ohne Löschmarke und ohne Inhalt gilt als Fehler. Die Prüfung meldet die Anzahl der Hüllen | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 4 | **Anfang der Kette:** Hüllen am Anfang der Kette (vor dem ältesten Eintrag mit Inhalt) werden ganz entfernt. Die Prüfung beginnt beim ältesten verbliebenen Eintrag; dessen Verweis auf den entfernten Vorgänger ist gültig. Hüllen mitten in der Kette bleiben, bis sie am Anfang stehen | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 5 | **Einzige erlaubte Änderung:** Das Leeren ist neben der Pseudonymisierung (A7) die einzige Änderung an einem Protokolleintrag. Es geschieht nur durch den Löschlauf oder durch die Löschung auf Gesuch, nie von Hand, und nur in eine Richtung: Eine Hülle erhält nie wieder Inhalt | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 6 | **Nachweis:** Jeder Löschlauf schreibt einen eigenen Eintrag in dieselbe Kette: Zeitpunkt, Anzahl geleerter Einträge je Kategorie und Anzahl entfernter Hüllen, ohne `id` oder `event_id` der betroffenen Einträge und ohne Personendaten | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 7 | **Löschung auf Gesuch:** Wird ein Konto gelöscht, werden Akteur und Ziel in den Einträgen geleert (Pseudonymisierung nach A7). Einträge, in deren freien Angaben das Konto noch steht, werden zur Hülle, auch wenn ihre Frist noch läuft | Im Test |
| 8 | **Halt:** Läuft ein Sicherheitsvorfall, ein Auskunftsgesuch oder ein Verfahren, nimmt ein Halt eine benannte Auswahl von Einträgen von der Löschung aus. Ein Halt trägt eine Geschäftsnummer, eine verantwortliche Person und ein Datum der Überprüfung; er wird im Protokoll vermerkt und endet ausdrücklich. Einen Halt für eine ganze Organisation gibt es nicht. Die Einträge zu einem Halt (Antrag, Bestätigung, Setzen, Verschieben, Meldung, Aufheben) bleiben, solange der Halt läuft, und danach 12 Monate; ihre Frist beginnt mit dem Ende des Halts (Aufhebung oder Höchstdauer). Einträge zu abgelehnten, zurückgezogenen oder verfallenen Anträgen ohne Halt folgen der Grundfrist. Die Löschung auf Gesuch (Regel 7) bleibt unberührt (DB-E25, #250) | 🟢 Erledigt (EduKSX-Core #188, 0.9.0) |
| 9 | **Prüfpunkte und Kopien:** Die Prüfpunkte ausserhalb der Datenbank enthalten keine Personendaten und bleiben gültig (B9). Die Kopie im Protokollspeicher und die Sicherungen folgen ihrer eigenen Frist (KONZEPT-PROTOKOLLIERUNG §3, C2); nach einer Wiederherstellung holt der Löschlauf das Leeren nach, bevor das Protokoll wieder gelesen werden kann. Beim Zurückspielen in ein laufendes System werden Protokoll und Halte nicht überschrieben (C2, #246) | Im Test |
| 10 | **Leerbare Angabe (Verweis mit Salz, DB-E34):** Muss eine einzelne Angabe vor dem Fristende aus einem Eintrag verschwinden, während der übrige Eintrag bleibt (heute nur die Datensatz-Referenz der eingeschränkten Bearbeitung, B13 EB8, DB-E32; künftig auch die Kennungen eines Übertritts, KONZEPT-IDENT UT11, und der Grund einer Aussetzung, KONZEPT-ROLLEN VM14), steht sie nicht im verketteten Inhalt. (a) In der Kette steht nur ihr Verweis `HMAC-SHA256(Salz, Name \| Wert)`; das Salz ist zufällig (mindestens 128 Bit) und gilt nur für diesen Eintrag. Wert und Salz liegen in einer eigenen Spalte ausserhalb des Hashs. (b) **Leeren** heisst: Wert und Salz werden leer gesetzt, der Verweis bleibt. Ohne Salz lässt er sich nicht nachrechnen, auch nicht mit einer bekannten Kennung aus einem anderen Protokoll. (c) **Prüfung:** Steht der Wert noch da, muss der Verweis zu Salz und Wert passen, sonst gilt der Eintrag als verändert; ist er geleert, wird der Verweis nicht nachgerechnet. Wert ohne Salz oder Salz ohne Wert ist ein Fehler. Die Prüfung meldet die Anzahl geleerter Angaben, damit sie sich wie die Anzahl der Hüllen mit der Summe aus den Nachweisen (e) abgleichen lässt. Das Salz stammt aus einem kryptografisch sicheren Zufallsgenerator, der Wert wird vor dem HMAC einheitlich geschrieben (UUID in Kleinbuchstaben). Die Hülle (Regel 1) leert Wert und Salz mit. (d) Geleert wird nur durch den Löschlauf bzw. die Löschung des Datensatzes, nie von Hand und nur in eine Richtung (Regel 5); ein Halt geht vor, geleert wird nach seinem Ende (Regel 8). (e) Der Lauf schreibt einen Nachweis mit der Anzahl, ohne Datensatz (Regel 6). (f) Nach einer Wiederherstellung holt der Löschlauf das Leeren aus dem Löschregister (B3) nach, bevor das Protokoll gelesen werden kann (Regel 9); Fehlt dafür der Eintrag im Löschregister, bleibt das Protokoll ungelesen, bis der Fall geklärt ist. Sicherungen, erstellte Exporte, alte Zeilenversionen, Write-Ahead-Log und Replikate folgen ihrer eigenen Frist (C2); erst danach ist die Angabe physisch gelöscht. Andere Verweise, über die sich der Eintrag wieder mit dem Datensatz verbinden liesse (z. B. die ID der Einschränkung in der Historie), werden mit derselben Löschung entfernt. (g) Gesucht wird über den Wert in der eigenen Spalte, nie über den Verweis. (h) Einträge aus der Zeit vor diesem Nachtrag, die die Angabe im verketteten Inhalt tragen, werden beim Leeren zur Hülle (Regel 1); produktiv gibt es solche Einträge noch nicht. Der Pseudonym-Verweis auf Akteur und Ziel (A7) ist davon nicht berührt | 🟢 Erledigt (EduKSX-Core #372, 0.10.0) |

Die Regeln gelten für jedes verkettete Protokoll der Plattform. Die fachliche Historie (`data_changes`) ist nicht
verkettet; dort wird nach B9 gelöscht.

### A8 Deutsche Beschreibungen (BESCHLOSSEN 20.11.2026, DB-E13)

Namen bleiben englisch (A1). Damit Fachleute, Datenschutz und Betrieb das Modell ohne Übersetzung lesen können, trägt
**jeder englische Name eine deutsche Beschreibung** – im Datenmodell des Moduls, verbindlich für alle EduKSX-Projekte
(Module und Prototypen).

| Element | Pflichtangaben (deutsch) | Beispiel |
| --- | --- | --- |
| **Tabelle** | Kurzbeschreibung (was eine Zeile ist), Geltungsbereich (B1), Herkunft bzw. Verwendung | `classes` – «Klasse eines Schuljahrs» · Organisation · erfasst in «Klassen», Grundlage für VZE und Lektionen |
| **Spalte** | deutscher Begriff (wie in Oberfläche und Excel), Herkunft bzw. Verwendung, Datenklasse (B2) | `student_count` – «Schülerzahl» · Eingabe in «Klassen», für Klassengrösse und VZE · intern |
| **Status- und Art-Wert** | deutsches Label je Wert (dasselbe wie im PHP-Enum, A4) | `status` = `submitted` → «eingereicht» |

- **Begriff:** das Wort, das Benutzerinnen und Benutzer sehen (Feldname in der Maske, Spalte in Excel/PDF), in
  Schweizer Schreibweise. Für Status und Arten ist es das Label des Enums.
- **Herkunft bzw. Verwendung:** woher der Wert stammt (Eingabe in welcher Ansicht, Import, anderes Modul,
  Rechtsgrundlage, berechnet aus …) oder wofür er gebraucht wird. Mindestens eines von beiden; gilt es für alle
  Spalten einer Tabelle gleich, genügt die Angabe bei der Tabelle.
- **Standardspalten** (`id`, `organization_id`, `created_at`, `created_by_id`, `updated_at`, `updated_by_id`,
  `lock_version`, `deleted_at`, `deleted_by_id`, `event_id`) haben feste Beschreibungen aus `eduksx/core` und werden im
  Modul nicht wiederholt. Fremdschlüssel nennen das Ziel («Verweis auf …»), der Begriff steht trotzdem.
- **Form:** Die Beschreibungen stehen im Datenmodell des Moduls (Tabelle «Spalte | Typ | Deutsch | Herkunft/Verwendung |
  Datenklasse», handgeschrieben oder aus dem Schema erzeugt). In PostgreSQL schreibt der Migrations-Helfer sie
  zusätzlich als `COMMENT ON TABLE/COLUMN` im Format «Begriff – Herkunft/Verwendung»; SQLite hat keine Kommentare.
- **Gleiche Texte in der API:** Felder der API, die einer Spalte entsprechen, übernehmen Begriff und Beschreibung
  unverändert (API A8). Es gibt nur eine Quelle je Begriff.
- Keine Entscheidnummern und keine echten Personen- oder Organisationsnamen in Beschreibungen; Freitext kurz (eine
  Zeile).
- Der Konformitätstest (E5) prüft, dass jede Tabelle, Spalte und jeder Enum-Wert eine deutsche Beschreibung hat.

---

## B · Sicherheit und Datenschutz

### B1 Geltungsbereiche und Mandantentrennung (BESCHLOSSEN)

Jede Tabelle hat genau einen Geltungsbereich; er steht im Datenmodell des Moduls.

| Geltungsbereich | Beispiel | Mandantenspalte | Regel |
| --- | --- | --- | --- |
| **Global** | öffentliche Glossary-Begriffe, Rechtstexte | keine | gehört keiner Organisation; Änderungen nur über die Redaktion |
| **Organisation** | eigene Bezeichnungen einer Schule, Mitglieder | `organization_id` NOT NULL | sieht und ändert nur die eigene Organisation |
| **Persönlich** | persönliche Anpassungen, Einstellungen | `user_id` NOT NULL, `organization_id` falls an eine Organisation gebunden | sieht nur die Person selbst |

Technische Absicherung in **zentralen** Diensten (eine Datenbank für viele Organisationen):

1. **Jede** Abfrage auf Tabellen «Organisation» ist auf den Mandanten eingeschränkt – über einen globalen Scope im
   Modell, der ohne gesetzten Mandantenkontext eine Exception wirft (statt alles zu liefern).
2. Der Mandantenkontext wird auch in **Jobs, Befehlen, Importen und Administrationsabfragen** ausdrücklich gesetzt; Jobs
   tragen die `organization_id` in ihrer Nutzlast. Mandantenübergreifende Abfragen (Plattform-Administration) laufen
   über einen eigenen, protokollierten Weg.
3. **Kinder einer Organisation** verweisen über zusammengesetzte Fremdschlüssel `(organization_id, parent_id)`, damit
   ein Datensatz nie an ein Objekt einer anderen Organisation gehängt werden kann.
4. **PostgreSQL Row-Level Security** als zweite Schicht auf allen Tabellen «Organisation»: die Anwendung setzt je Anfrage
   in derselben Transaktion `SET LOCAL app.organization_id` (bzw. `set_config(…, true)`), nie je Sitzung; die Richtlinie lässt
   nur passende Zeilen zu und gilt mit `FORCE` auch für die Eigentümerin. **Pflicht** für zentrale Dienste mit Daten der Stufe
   «vertraulich» oder höher, für die übrigen zentralen Dienste empfohlen. Prototyp bestanden am 28.12.2026
   ([Prüfauftrag RLS](PRUEFAUFTRAG-RLS.md) §3.1). BESCHLOSSEN 28.12.2026 (Kachel), DB-E5, #34.
5. Ein Test je Modul legt zwei Organisationen an und prüft, dass keine Abfrage, kein Export und kein Job Daten der
   anderen liefert.

**Isolierte** Instanzen (eigene Datenbank je Kunde) brauchen die Regeln 1–4 nicht für die Trennung, führen die Spalte
`organization_id` aber **ebenfalls in jeder Tabelle «Organisation»** – sonst liessen sich die Daten verschiedener
Organisationen nach einem Zusammenlegen nicht mehr trennen (E3, BESCHLOSSEN 13.11.2026).

Ob persönliche Anpassungen organisationsübergreifend gelten oder je Organisation verschieden sein dürfen, entscheidet
jedes Modul und hält es im Datenmodell fest.

### B2 Datenklassen je Feld (BESCHLOSSEN)

Jede Spalte bekommt im Datenmodell des Moduls eine Datenklasse; daraus folgen Historie, Export und Löschung.

| Klasse | Beispiele | In der Historie (`changes`) | Beim Löschen der Person | Stufe Kanton ZH |
| --- | --- | --- | --- | --- |
| **öffentlich** | Begriff, Beschreibung | alter und neuer Wert | bleibt | öffentlich |
| **intern** | Status, Notiz der Redaktion | alter und neuer Wert | bleibt | intern |
| **personenbezogen** | Name, E-Mail, Anzeigename, Freitext einer Person | nur `"changed"`, kein Wert | Bezug pseudonymisieren | intern |
| **besonders schützenswert** | Gesundheit, Massnahmen, Beurteilungen | nur `"changed"`, nie ein Wert | sofort löschen | vertraulich |
| **geheim** | Passwort-Hash, Token, 2FA-Geheimnis | nur `"changed"` | löschen | vertraulich |

Die letzte Spalte ist die Zuordnung zu den vier Stufen des Kantons Zürich ([KONZEPT-DATENSCHUTZ-ZH.md](KONZEPT-DATENSCHUTZ-ZH.md)
§2, DB-E19); die Stufe «geheim» des Kantons wird in EduKSX nicht bearbeitet.

Damit enthält die Historie keine Personendaten mehr, die beim Löschen gesucht werden müssten – auch nicht der «letzte
Stand» bei `deleted`. Abbilder (Revisionen, Snapshots als JSON) enthalten nur Felder der Klassen öffentlich und intern.

#### B2a Merkmal «erhöhter Schutz» (Richtung BESCHLOSSEN 28.11.2026, W4 und W5; DB-E21, DB-E22; #129)

B2 behält fünf Klassen. Ein Feld der Klasse **personenbezogen** kann zusätzlich das Merkmal **«erhöhter Schutz»** tragen.
Es ist für Angaben gedacht, die keine besonderen Personendaten nach § 3 Abs. 4 IDG sind, deren Bekanntwerden eine Person
aber besonders treffen kann. Die Stufe des Kantons bleibt «intern» (DB-E19).

| Grenzfall | Warum erhöhter Schutz | Status |
| --- | --- | --- |
| AHV-Nummer | eindeutiger Personenidentifikator über alle Behörden; überall wie «besonders schützenswert» geführt (KONZEPT-DATENSCHUTZ-ZH §6b) | Im Test |
| Sperrvermerke (Auskunfts- und Adresssperre) | Schutz vor einer bestimmten Person | Im Test |
| Sorge- und Auskunftsrecht, «wohnt bei», «abholberechtigt» | Familienverhältnisse, Folgen bei falscher Auskunft | Im Test |
| Nationalität, Heimatort, Herkunftsland | lässt auf Herkunft schliessen | Im Test |
| Sprachen (Erstsprache, Umgangssprache), Dolmetschbedarf | lässt auf Herkunft schliessen | Im Test |
| Aufenthaltsbewilligung | sagt mehr aus als die Herkunft (Aufenthaltsstatus); wie «besonders schützenswert» geführt (DB-E35, RS7) | bestätigt 02.01.2027 (#22, Frage 33) |
| Freitext-Notizen zur Person | kann heikle Inhalte aufnehmen | Im Test |

Die Einstufung der Grenzfälle ist bestätigt (02.01.2027, #22,
[PRUEFAUFTRAG-DATENSCHUTZ.md](PRUEFAUFTRAG-DATENSCHUTZ.md) Frage 7). Stuft eine spätere Prüfung einen Grenzfall als besondere Personendaten
ein, wechselt das Feld in die Klasse «besonders schützenswert». Im Datenmodell steht das Merkmal an der Spalte
(«Datenklasse: personenbezogen, erhöhter Schutz»), in der API am Feld (`x-eduksx-protected: true`, API C4).

**Strenger einstufen (DB-E35, BESCHLOSSEN 22.12.2026, Kachel; #332).** Ein Modul darf einen Grenzfall dieser Liste als
«besonders schützenswert» führen statt als «personenbezogen» mit Merkmal. Schwächer als diese Liste stuft kein Modul ein.

| Nr. | Regel | Status |
| --- | --- | --- |
| SE1 | **Die Klasse gilt ganz.** Für das Feld gelten alle Folgen der Spalte «besonders schützenswert» in der Tabelle unten: sofort löschen statt pseudonymisieren, verschlüsselte Ablage, Recht `*_sensitive` mit Vergabe durch eine zweite Person, Protokoll der Lesezugriffe, Folgenabschätzung immer, Stufe des Kantons «vertraulich» (DZ1); dazu API C4 (nur eigene, ausdrücklich beschlossene Endpunkte). Mischformen gibt es nicht. Das Feld erhält ein eigenes Recht `*_sensitive` nach Zweck (B2b Ziffer 2, RS1 und RS2), nie gemeinsam mit besonderen Personendaten. Ausgenommen sind Sperrvermerke; für sie gilt B2b. Das Erfassen ohne spätere Anzeige nach RS9 und RS11 ist kein Lesezugriff und braucht das Recht nicht. Ausgenommen ist auch die Anzeige der AHV-Nummer für die Klassenlehrperson nach KONZEPT-DATENSCHUTZ-ZH §6b AH4, je Kind und mit Protokoll | Offen, Auslöser: ein Modul stuft ein Feld strenger ein |
| SE2 | **Begründung.** Das Modul begründet die Abweichung an der Spalte im Datenmodell und im Steckbrief. Die Begründung nennt auch den Preis: Die Einträge zu Zugriffen bleiben länger (Rollenkonzept im Core, E40: 5 Jahre statt 12 Monate). Das gehört in die Folgenabschätzung des Moduls | Offen, Auslöser: ein Modul stuft ein Feld strenger ein |
| SE3 | **Keine Aussage über das Recht.** Die strengere Klasse ist eine Schutzmassnahme des Moduls. Sie sagt nicht, dass die Angabe zu den besonderen Personendaten nach § 3 Abs. 4 IDG gehört; das entscheidet die Prüfung nach KONZEPT-DATENSCHUTZ-ZH §7 | Offen, Auslöser: ein Modul stuft ein Feld strenger ein |
| SE4 | **Weitergabe.** Gibt das Modul das Feld über eine Schnittstelle weiter, nennt der Vertrag seine Einstufung. Der Empfänger stuft nie tiefer ein als diese Liste; ob er die strengere Klasse übernimmt, entscheidet er selbst | Offen, Auslöser: ein Modul stuft ein Feld strenger ein |
| SE5 | **Erste Anwendung.** Die Registry führt die AHV-Nummer als «besonders schützenswert» (EduKSX-Registry #322). Eine Herabstufung würde den Schutz bestehender Daten senken | 🟢 Erledigt (EduKSX-Registry #322, 0.6.0) |

**Folgen** – beschlossene Regeln werden nicht wiederholt, nur zugeordnet:

| Folge | personenbezogen | personenbezogen mit Merkmal | besonders schützenswert |
| --- | --- | --- | --- |
| Historie (`changes`) | nur `"changed"` | nur `"changed"` | nur `"changed"` |
| Beim Löschen der Person | Bezug pseudonymisieren | Bezug pseudonymisieren | sofort löschen |
| Verschlüsselte Ablage (B6) | nein | nein; die AHV-Nummer ja (KONZEPT-DATENSCHUTZ-ZH §6b) | ja |
| Recht zum Lesen und Ändern | Recht auf die Person | eigene Feldgruppe `<ressource>.read_protected` bzw. `write_protected`, zweiter Faktor Pflicht (BESCHLOSSEN 18.12.2026, KONZEPT-ROLLEN §5) | `<ressource>.read_sensitive` bzw. `write_sensitive` (RO3) |
| Protokoll der Lesezugriffe (B11) | nein | ja (EMPFOHLEN) | ja |
| Export, Suche, Schnittstellen | nach Positivliste (API C4) | **standardmässig nicht** (DB-E22) | **standardmässig nicht** (DB-E22) |
| Folgenabschätzung (B10) | wenn online für viele Personen | wie personenbezogen | immer |
| Kopien für Entwicklung und Test (B12) | anonymisiert | anonymisiert | anonymisiert |

**Standardmässig nicht in Export, Suche und Schnittstellen (DB-E22, W5).** Für Felder mit dem Merkmal und für Felder der
Klasse «besonders schützenswert» gilt:

- **Export:** Listen- und Tabellenexporte (CSV, Excel, PDF, Druck) enthalten diese Felder nicht. Wer sie braucht, wählt
  sie ausdrücklich an, hat das Recht dazu und bestätigt mit frischem zweitem Faktor (KONZEPT-ANMELDUNG §3 «Heikle
  Aktionen»); das Sicherheitsprotokoll hält fest, wer welche Felder für wie viele Personen exportiert hat.
- **Suche:** Die Felder stehen in keiner Suchspalte (D3), keinem Volltextindex und nicht in der Befehlssuche. Erlaubt ist
  nur der genaue Treffer über eine eigene Operation mit Recht (nie über die AHV-Nummer, KONZEPT-DATENSCHUTZ-ZH §6b AH5), mit Eintrag im
  Protokoll; Teiltreffer und Vorschlagslisten gibt es nicht.
- **Schnittstellen:** Die Felder fehlen in Standardantworten und Ereignissen. Eine Antwort liefert sie nur auf
  ausdrückliche Anfrage (`?fields=`) und mit Recht (API C4). Im Abgleich mit anderen Modulen und mit Fremdsystemen ist
  jedes solche Feld je Schnittstelle einzeln freizugeben; die Vorgabe ist «aus». Über MCP gehen sie nie an externe
  KI-Anbieter.
- **Ausnahmen:** Die Auskunft an die betroffene Person (B8, «alle Daten einer Person») enthält alles über die Person
  selbst; für Sperrvermerke zum Schutz Dritter gilt B2b Ziffer 3. Sicherungen (C2) und das Archivangebot (B3) folgen
  ihren eigenen Regeln.
- Ein Test füllt die Felder mit erkennbaren Werten und prüft, dass sie in keinem Standardexport, keinem Suchtreffer und
  keiner Standardantwort erscheinen (Ergänzung zum Test in API C4).

#### B2b Sperrvermerke: Wirkung ohne Recht, Schnitt der Rechte nach Zweck, Auskunft (Im Test, #247; DB-E26 bis DB-E28)

Anlass ist die Datenschutzprüfung zur Feldgruppe «erhöhter Schutz» im Rollenkonzept des Core (EduKSX-Core #211,
Version 1.22, E77 q und r). Die drei Ziffern sind Vorgaben an die Module, nicht an das Berechtigungsmanifest.

**1. Wirkung und Einsicht sind getrennt (DB-E26).** Ein Sperrvermerk trägt das Merkmal (B2a): Seine Einzelheiten (Art,
gegenüber wem, Zeitraum) sieht nur, wer das Recht `read_protected` dafür hat. Die Sperre **wirkt** aber unabhängig vom
Recht der handelnden Person.

| Nr. | Regel | Status |
| --- | --- | --- |
| SV1 | **Durchsetzung auf dem Server.** Das Modul, das die Angaben führt oder als Auszug hält, wendet die Sperre bei jeder Lieferung an: Antwort, Liste, Suche, Sortierung, Filter, Export, Druck, Serienbrief, Ereignis, Abgleich. Ausblenden in der Oberfläche allein genügt nicht | Im Test |
| SV2 | **Deckung.** Der Katalog der Sperrarten legt je Art zwei Umfänge fest: was intern unterdrückt wird (SV3) und was nicht weitergegeben wird (SV7, SV8). Adresssperre: Adressen und Angaben, aus denen sich der Aufenthalt ergibt, auch «wohnt bei». Auskunftssperre: intern wie die Adresssperre, in der Weitergabe alle Angaben zur Person. Der Katalog liegt vor dem ersten produktiven Einsatz vor; bis dahin deckt jede Sperre alle Adressen und Kommunikationswege des Kontakts | Im Test; Katalog Offen, Auslöser: Bau von `connect` |
| SV3 | **Ohne Recht keine gedeckte Angabe.** Wer das Recht nicht hat, erhält die gedeckten Angaben nicht: weder angezeigt noch über Suche, Sortierung, Filter oder Zähler. Das gilt auch für Mitarbeitende mit dem Recht auf die Person, weil sie sonst gutgläubig Auskunft geben könnten | Im Test |
| SV4 | **Neutraler Hinweis.** An der Stelle der Angabe steht in der Bearbeitungsansicht ein Hinweis, der weder Grund noch Art noch Gegenpartei nennt. Zusätzlich zeigt die Personenansicht allen, die das Recht auf die Person haben: «Auskünfte an Dritte nur über die zuständige Stelle». So gilt die Angabe nicht als fehlend, wird nicht neu erfasst, und niemand gibt mündlich Auskunft. Die **Tatsache** einer Einschränkung ist damit für alle mit Recht auf die Person erkennbar; das ist eine ausdrückliche Ausnahme zu DB-E22 und zum Rollenkonzept im Core (E77 m). Art, Gegenpartei und Zeitraum bleiben dem Recht vorbehalten. In der API: API C4 (`meta.withheld`) | Im Test; Erkennbarkeit entschieden 18.12.2026 (Kachel) |
| SV5 | **Schreiben.** Ohne das Recht `write_protected` lassen sich gedeckte Angaben weder ändern noch überschreiben noch neu erfassen. Die Antwort ist dieselbe wie bei fehlendem Recht, damit sich aus ihr nicht ablesen lässt, ob eine Angabe vorhanden ist. Dublettenprüfung und eingehender Abgleich sprechen nicht auf gedeckte Angaben an; in Fremdsystemen gilt ein nicht geliefertes Feld nie als gelöscht | Im Test |
| SV6 | **Mit Recht.** Auch wer das Recht hat, erhält gedeckte Angaben und Vermerk nur auf ausdrückliche Anfrage (DB-E22, API C4), deutlich gekennzeichnet («Sperre – nicht weitergeben», bei einer Sperre gegenüber einer bestimmten Person mit deren Namen). Je Anfrage entsteht ein Eintrag im Protokoll der Lesezugriffe (B11) | Im Test |
| SV7 | **Weitergabe.** In Ausgaben, die für andere bestimmt sind (Listen, Exporte, Druck, Serienbriefe mit Angaben weiterer Personen, Schnittstellen, Portale für Eltern und Lernende), fehlen gedeckte Angaben immer, auch wenn die auslösende Person das Recht hat. Die Angabe erscheint dort wie nicht erfasst, ohne Hinweis. Eine Ausnahme gibt es nur ausdrücklich nach DB-E22 (anwählen, Recht, Angabe des Zwecks, frischer zweiter Faktor, Eintrag im Sicherheitsprotokoll); die Ausgabe trägt dann den Vermerk sichtbar | Im Test |
| SV8 | **Sperre gegenüber einer bestimmten Person.** Sie wirkt überall, wo diese Person Empfängerin ist: Portal, Benachrichtigung, Brief, Auskunft (Ziffer 3). Dort fehlt die Angabe ohne Hinweis. Gegenüber Mitarbeitenden ohne Recht gilt SV3 | Im Test |
| SV9 | **Zustellung an die geschützte Person bleibt möglich.** Elektronische Benachrichtigungen nutzen die Adresse, ohne sie der auslösenden Person zu zeigen; Mehrfachempfänger sind nie gegenseitig sichtbar. Druck und Kuvertierung von Briefen an eine gedeckte Adresse übernimmt nur die Stelle mit dem Recht. Versandprotokolle, Rückläufer und Gesendet-Ablagen zeigen die Adresse nicht. Sammelausgaben mit sichtbaren Adressen (Etikettenbogen, Adressliste) fallen unter SV7 | Im Test |
| SV10 | **Auszug in anderen Modulen** (KONZEPT-CONNECT §5). Der Ja/Nein-Hinweis sagt nur, dass für den Kontakt Sperren bestehen, nicht welche und gegenüber wem. Bei «Ja» entfernt das Modul die Adressen und Kommunikationswege des Kontakts aus Auszug, Suchindex, Zwischenspeicher und Versandwarteschlange; `connect` liefert sie im Abgleich nicht mehr (API C4), die Zustellung nach SV9 läuft über `connect`. Ob eine bestimmte Empfängerin eine Angabe erhalten darf, fragt das Modul im Einzelfall bei `connect` ab. Diese Einzelabfrage steht nur Servicekonten offen, nur für eine konkrete Lieferung und mit Abruflimit; die Antwort lautet «erlaubt» oder «nicht erlaubt» und wird der auslösenden Person nicht angezeigt. Ist der Auszug älter als die Frist des Abgleichs (API B6) oder fehlt der Hinweis, gilt der Kontakt als gesperrt | Im Test; Frist und Operation Offen, Auslöser: Bau von `connect` |
| SV11 | **Beginn und Ende.** Eine Sperre wirkt in `connect` mit dem Speichern, ab `valid_from` oder, wenn es fehlt oder in der Vergangenheit liegt, sofort. `connect` meldet die Änderung als Ereignis (nur IDs), die Module ziehen den Hinweis vorrangig nach. Ausgaben nach SV7 und SV8 prüfen den Hinweis unmittelbar vor der Lieferung bei `connect`; ist `connect` nicht erreichbar, gilt der Kontakt als gesperrt. Das Ende durch `valid_until` wird der zuständigen Stelle vorab gemeldet; die Historie hält nur `"changed"` fest (B2) | Im Test |
| SV12 | **Notfall.** Ohne Recht gibt es gedeckte Angaben nur über den Notfallzugriff nach dem Rollenkonzept im Core (für Rechte mit erhöhtem Schutz wie für besonders schützenswerte Daten, Entscheid 18.12.2026 zu EduKSX-Core #195), mit Begründung, Befristung und Protokoll. Er ist auch mobil ohne Umweg erreichbar und zeigt die Angabe mit dem Vermerk «nicht weitergeben» | Im Test |
| SV13 | **Protokoll.** Das Unterdrücken in einer Standardantwort erzeugt keinen Eintrag, weil nichts geliefert wird. Protokolliert werden die Einsicht mit Recht (B11), abgelehnte ausdrückliche Anfragen und Schreibversuche (Rollenkonzept im Core, E77 k), die Ausnahme nach SV7, die Einzelabfrage nach SV10 (wer, wann, welcher Kontakt, Empfängerin, Ergebnis; ohne Art und Grund der Sperre) und jede Änderung an einem Sperrvermerk. Einträge zur Einzelabfrage tragen selbst das Merkmal, auch im Export des Sicherheitsprotokolls | Im Test |
| SV14 | **Test.** Ein Konformitätstest legt einen Kontakt mit einer allgemeinen Sperre und einen mit einer Sperre gegenüber einer bestimmten Person an, füllt die gedeckten Angaben mit erkennbaren Werten und prüft für eine handelnde Person ohne Recht: Die Werte erscheinen in keiner Antwort, Liste, Suche, Sortierung, keinem Export, keinem Ereignis und keinem Auszug eines anderen Moduls; der Hinweis nennt weder Art noch Gegenpartei; Schreibversuche antworten wie bei fehlendem Recht | Im Test |

Restrisiko (akzeptiert am 18.12.2026, Kachel «Tatsache erkennbar, Details nicht»; [DATENSCHUTZ.md](DATENSCHUTZ.md) §3): Wer das Recht auf die Person hat, erkennt, dass für
diesen Kontakt eine Einschränkung besteht, nicht aber welche und gegenüber wem. Das ist nötig, weil eine still fehlende
Angabe zu Doppelerfassung führt und weil eine Auskunftssperre sonst mündlich nicht wirkt. Verworfen ist die Variante
«Angabe mit Warnhinweis für alle, die das Recht auf die Person haben»: Sie würde auch die gesperrte Angabe selbst allen
zeigen und dem Merkmal (B2a) widersprechen. Was bei eingeschränkter Bearbeitung angezeigt wird, steht in B13 (EB1–EB8, #253).

**2. Schnitt der Rechte nach Zweck (DB-E27; BESCHLOSSEN 18.12.2026, Kachel «Verbindlich nach Zweck»).** Ein Recht je Ressource würde alle Felder mit
dem Merkmal bündeln: Wer die Abholberechtigung sehen muss, sähe auch AHV-Nummer und Herkunft. Massstab ist der Zweck je
Tabelle (B9).

| Nr. | Regel | Status |
| --- | --- | --- |
| RS1 | **Ein Recht, ein Zweck.** Ein Recht `<ressource>.read_protected` bzw. `write_protected` deckt nur Felder, die demselben Zweck dienen und die dieselben Rollen brauchen. Felder mit dem Merkmal für verschiedene Zwecke liegen in verschiedenen Ressourcen, je mit eigenem Recht | Im Test |
| RS2 | **Prüffrage im Steckbrief.** Das Modul nennt je Recht `*_protected` in einem Satz den Zweck, die Felder und die Modulrollen, die es ab Werk erhalten. Braucht nicht jede dieser Rollen jedes dieser Felder, wird die Ressource geteilt | Im Test |
| RS3 | **Kein Umbau im Core.** Die Schlüsselform und die Eigenschaft `elevated` bleiben (Rollenkonzept im Core, E77 a und b). Der Schnitt entsteht allein durch die Wahl der Ressourcen im Manifest des Moduls | Im Test |
| RS4 | **Rollen bündeln, Rechte nicht.** Eine Modulrolle kann mehrere dieser Rechte enthalten; jedes steht ausdrücklich in der Rolle (E77 e). Eine Delegation, etwa an eine Stellvertretung, umfasst nur die einzeln gewählten Rechte, befristet und mit zweiter Person (E77 f). Rechte zum Export solcher Felder (E77 d) sind gleich geschnitten; Zusatzfelder der Schule mit dem Merkmal werden bei der Definition einer Zweckgruppe zugeordnet | Im Test |
| RS5 | **Gruppen, nicht Einzelfelder.** Geschnitten wird nach Zweck, nicht je Feld, damit die Rechte-Matrix bedienbar bleibt | Im Test |
| RS6 | **Geltung.** Die Regel gilt für jede Ressource, die neu Felder mit dem Merkmal erhält. Stand heute sehen `connect` (KONZEPT-CONNECT §4) und die Registry (RS7 bis RS12) solche Felder vor | Im Test |
| RS7 | **Angaben zu Herkunft und Sprache von Lernenden (DB-E36).** Verbindlich drei Zweckgruppen, je mit eigenem Recht: «Verständigung» (Erstsprache, Umgangssprache, Dolmetschbedarf) für Klassenlehrperson und Schulverwaltung für Lernende; «Herkunft» (Nationalität, Heimatort, Herkunftsland) nur für die Schulverwaltung für Lernende (KONZEPT-ROLLEN MX20); «Aufenthalt» (Aufenthaltsbewilligung) nur für die Schulverwaltung für Lernende, geführt wie «besonders schützenswert» (SE1) und nur, wenn die Schule eine Aufgabe benennt, die das Feld verlangt, sonst wird es nicht erfasst: Das Feld ist ab Werk ausgeschaltet, Aufgabe und Rechtsgrundlage stehen im Steckbrief, eingeschaltet wird mit zweiter Person. Die Klassenlehrperson sieht die Verständigung nur für die eigene Klasse. Ein gemeinsames Recht für «erweiterte Personalien» gibt es nicht. Wer nur die Verständigung braucht, sieht Herkunft und Aufenthalt nicht, auch nicht in Listen, Suche, Sortierung, Filtern, Druck, Serienbriefen, Exporten, Ereignissen, Abgleich und Auswertungen (wie SV1) | 🟢 Erledigt (EduKSX-Registry #322, 0.6.0) |
| RS8 | **Import (DB-E36).** Ein allgemeines Recht zum Importieren öffnet keine Felder mit erhöhtem Schutz. Der Import prüft je Feldgruppe das Schreibrecht der handelnden Person (`write_protected` bzw. `*_sensitive`). Fehlt es, weist er die Spalten dieser Gruppe ab und nennt sie, ohne die Werte zu zeigen oder zu speichern; die übrigen Spalten laufen weiter. Das gilt auch für Vorschau, Prüf- und Fehlermeldungen, Fehlerdatei und Zwischenablage; die hochgeladene Datei wird nach dem Lauf gelöscht. Bestehende Werte zeigt die Vorschau nur mit Leserecht. Abgewiesene oder leere Spalten überschreiben nichts, und der Abgleich von Dubletten nutzt keine Felder ohne Recht. Im Protokoll steht, wer Felder welcher Gruppe geschrieben hat und welche Gruppen abgewiesen wurden, ohne die Werte. Dasselbe gilt für jede Sammelerfassung und jede Schnittstelle, die schreibt; bei Schnittstellen gilt das Recht des technischen Kontos | 🟢 Erledigt (EduKSX-Registry #322, 0.6.0) |
| RS9 | **Erfassung durch die liefernde Stelle (DB-E36).** Begründete Ausnahme als zustandsgebundene Sicht, kein Recht nach RS1 und nicht delegierbar (RS4): Eine Stelle, die Angaben zu Lernenden liefert (in der Registry die Primarverwaltung), sieht in der Erfassung die Felder mit erhöhtem Schutz, die sie in dieser Lieferung selbst erfasst hat, und nur bis die Lieferung abgeschlossen oder übernommen ist, längstens bis zu einer im Steckbrief festgelegten Frist; danach schliesst die Lieferung selbsttätig, und die Stelle sieht die Felder nicht mehr. Die Sicht haben nur Personen der liefernden Stelle mit Erfassungsrecht, ohne Druck, Suche oder Liste über diese Felder. Felder, die wie «besonders schützenswert» geführt sind (SE1, etwa AHV-Nummer und Aufenthaltsbewilligung), zeigt die Maske nach dem Speichern nicht mehr an; sonst gälte das Protokoll der Lesezugriffe nach SE1. Ausnahme für Listen je Schulgemeinde: RS12. Sie sieht nie, was die übernehmende Schule ergänzt oder geändert hat, nie Kinder anderer Lieferungen und nie Angaben, die von einer Sperre gedeckt sind (SV1). Protokolliert wird die Lieferung (wer, wann, Anzahl), nicht jeder Blick in die eigene Maske; ein Export aus der Maske ist nicht Teil der Ausnahme. Die Ausnahme steht mit Zweck, Feldern und Frist im Steckbrief (RS2) | 🟢 Erledigt (EduKSX-Registry #322, 0.6.0) |
| RS10 | **Formular als Dokument (DB-E37).** Begründete Ausnahme von RS7 für ein Formular, das als Ganzes ausgefüllt, unterschrieben und weitergegeben wird (in der Registry das Übertrittsformular mit Nationalität und Erstsprache). Sie ist an das Dokument gebunden, kein Recht nach RS1 und nicht delegierbar (RS4): Zweck, Felder, Kreis der Lesenden und Fristen stehen im Steckbrief (RS2); ausserhalb des Formulars gilt RS7 unverändert, auch in Listen, Suche, Sortierung, Filtern, Druck, Serienbriefen, Exporten, Ereignissen, Abgleich und Auswertungen. Befreit ist nur die Gruppe «Herkunft» mit den im Steckbrief genannten Feldern; alle anderen Felder des Formulars folgen ihren Rechten. Die Schule nennt im Steckbrief die Aufgabe, für die das Formular die Angabe braucht. Felder der Gruppe «Aufenthalt» und Felder, die wie «besonders schützenswert» geführt sind (SE1), gehören nie in ein solches Formular; einzige Ausnahme ist die AHV-Nummer, im Formular nach KONZEPT-DATENSCHUTZ-ZH §6b AH4 und auf dem Übergabedokument nach AH7 und AH8. Die Rückseite mit Fördermassnahmen ist ein eigenes Dokument nach KONZEPT-IDENT UT9 und UT13, mit eigenen Rechten nach SE1. (a) *Ausfüllen:* Die Klassenlehrperson sieht und erfasst die Felder nur im Formular der eigenen Klasse, je Kind und nie als Liste der Klasse, und nur bis zum Abschluss der Klasse, längstens bis zu einer Frist im Steckbrief; danach sieht sie sie nicht mehr. Gedruckt wird je Kind, nicht gesammelt. Das Formular darf den Wert aus dem Bestand vorbelegen, schreibt ihn aber nie selbst zurück: Die Klassenlehrperson prüft ihn und meldet Abweichungen, in den Bestand übernimmt ihn nur das Sekretariat (Kachel 02.01.2027, #544). (b) *Unterschriebene Originale, Scans und Kopien:* Sie öffnet nur, wer das Formular für die eigene Aufgabe braucht (in der Registry Schulleitung, sonderpädagogische Fachstelle für die Kinder, für die sie zuständig ist, und Schulverwaltung für Lernende), je Kind, mit Eintrag im Protokoll (wer, wann, welches Kind, ohne die Werte); die AHV-Nummer sieht dabei nur das Sekretariat (KONZEPT-DATENSCHUTZ-ZH §6b AH7); daraus folgt kein allgemeines Recht auf die Gruppe «Herkunft». Aufbewahrung und Löschung der Originale und Scans, auch in der Datensicherung, und der Empfänger einer Weitergabe stehen im Steckbrief. Kopien ausserhalb des Moduls sind nicht Teil der Ausnahme. (c) *Unterschrift über einen externen Dienst:* Das Dokument geht nur an die Personen, die es unterschreiben; der Weg ist nur eingeschaltet, wenn Anbieter, Datenstandort, Unterauftragnehmer und der Vertrag über das Bearbeiten im Auftrag im Steckbrief stehen, und das Dokument wird dort nach Abschluss gelöscht, bei Abbruch oder Ablauf ebenso, auch in einem Prüfprotokoll des Dienstes, soweit es Inhalte trägt. (d) Eine Sperre nach SV1 geht der Ausnahme vor; an Unterschreibende, vor denen eine Sperre schützt, geht kein Versand. Die Nationalität ist im Formular nötig, weil die aufnehmende Schule sie braucht (KONZEPT-IDENT UT13; #22, Fragen 23 und 33) | 🟢 Erledigt (EduKSX-Registry #322, 0.6.0); Vorbelegen und Übernahme Offen (EduKSX-Registry #1095); Anpassung AHV-Nummer Offen (EduKSX-Registry #1081) |
| RS11 | **Nachtragen eines streng geführten Felds (DB-E37).** Gilt nicht mehr für die AHV-Nummer; für sie gilt KONZEPT-DATENSCHUTZ-ZH §6b AH4 (02.01.2027). Fehlt bei einem Kind ein Feld, das wie «besonders schützenswert» geführt ist (SE1), darf die Klassenlehrperson es für die eigene Klasse nachtragen, ohne ein Recht `*_sensitive` zu erhalten: Sie sieht nur, ob das Feld leer ist, erfasst den Wert und sieht ihn nach dem Speichern nicht mehr, wie die liefernde Stelle nach RS9. Einen vorhandenen Wert sieht, ändert und überschreibt sie nicht; eine Korrektur verlangt sie bei der Schulverwaltung für Lernende. Die Prüfung der Eingabe meldet nur «gültig» oder «ungültig» und nie, ob der Wert schon bei einem anderen Kind steht. Im Protokoll steht, wer das Feld für welches Kind wann geschrieben hat, ohne den Wert. Sie ist nicht delegierbar und gilt nur je Kind, nie über Import oder Sammelerfassung (RS8); der Wert läuft über einen eigenen Endpunkt (API C4), dessen Antwort ihn nicht enthält, und steht nie in Protokoll, Fehlermeldung, Ereignis oder Entwurf. Eine mögliche Dublette meldet das Modul nur der Schulverwaltung für Lernende. Die Ausnahme steht mit Zweck und Feld im Steckbrief (RS2) und endet mit dem Abschluss der Klasse | 🟢 Erledigt (EduKSX-Registry #322, 0.6.0); Anpassung AHV-Nummer Offen (EduKSX-Registry #1081) |
| RS12 | **Listen je Schulgemeinde bis zum Abschluss der Lieferung (BESCHLOSSEN 31.12.2026, Kachel «Nur den gelieferten Stand», #495; dazu die Entscheide zu EduKSX-Registry #1029 und #1031; Ausgestaltung im Test).** Begründete Ausnahme von RS9, damit die liefernde Stelle ihre Lieferung vollständig prüfen kann. (a) *Kreis:* die Schulverwaltung der liefernden Schulgemeinde, nur für die Lernenden der eigenen Schulgemeinde. Bei der übernehmenden Schule sehen Sekretariat und Administration dieselbe Liste; für sie endet die Liste mit dem Abschluss der Einschulung, technische Konten erhalten sie nie. Die AHV-Nummer sieht dabei bei der übernehmenden Schule nur das Sekretariat (KONZEPT-DATENSCHUTZ-ZH §6b AH3). (b) *Umfang:* Die liefernde Stelle sieht alle Angaben ihrer Lieferung, auch von anderen Personen der eigenen Schulgemeinde erfasste, in Liste, Suche und Export. Nie sieht sie, was die übernehmende Schule ergänzt oder geändert hat, Kinder anderer Lieferungen oder Angaben unter einer Sperre (SV1). Damit sie davon auch indirekt nichts erfährt, zeigt die Liste bis zum Abschluss den gelieferten Stand, getrennt und verschlüsselt gehalten und mit dem Abschluss gelöscht; Änderungen, «nicht eintretend» und Sperren sind weder an Hinweisen, Lücken und Zählern noch in der Datei erkennbar. Eine gesperrte Angabe erscheint wie nicht erfasst (SV7); wer sie selbst geliefert hat, kann das bemerken, dieses Restrisiko steht in der Folgenabschätzung. Wird ein Kind gelöscht, wird auch sein gelieferter Stand gelöscht. (c) *Dauer:* nur bis zum Abschluss der Lieferung, längstens bis zur Frist im Steckbrief; danach gilt RS9 in Anzeige und Export. Öffnet die übernehmende Schule die Lieferung wieder, gilt die Ausnahme bis zum erneuten Abschluss, aber nur für das, was danach erfasst oder importiert wird. (d) *Felder nach SE1 und besondere Personendaten:* verdeckt, bis die Person sie mit einem Knopf anfordert und sich mit dem zweiten Faktor oder Passkey neu bestätigt; die Anmeldung zählt nicht. Die Bestätigung gilt nur für diesen Zweck und höchstens 10 Minuten. SE1 gilt weiter: eigenes Recht `*_sensitive`, Vergabe durch eine zweite Person, Protokoll. Für die liefernde Stelle vergibt die aufnehmende Schule das Recht nur in der Registry, an ein Konto mit zweitem Faktor; über Ident bleibt es ausgeschlossen (KONZEPT-IDENT UT14), bis ein eigener Beschluss vorliegt. Der Core führt dafür die Zusatzrolle `transition.delivery_reviewer` («Prüfung der eigenen Lieferung»): nur neben einer eigenen Zuweisung der abgebenden Schulverwaltung, auf Antrag mit zweiter Person, und sie endet mit dieser Zuweisung (🟢 Erledigt, EduKSX-Core #698, 0.23.0). Der Notfallzugriff darf diese Liste nur zu zweit öffnen, mit Begründung, Befristung und Eintrag im Protokoll (Kachel 02.01.2027, #544, abweichend von der Empfehlung). Beide Personen bestätigen mit frischem zweitem Faktor; es gibt nur die Anzeige, keinen Export und keinen Druck, die AHV-Nummer bleibt ausgeblendet (KONZEPT-DATENSCHUTZ-ZH AH3), und gesperrte Angaben erscheinen wie nicht erfasst (SV7). Umsetzung Offen (EduKSX-Core #735). Für einen einzelnen Notfall ist das einzelne Kind der richtige Weg. Restrisiko: Viele Kinder werden auf einmal sichtbar. (e) *Export:* als Excel-Datei, mit eigenem Exportrecht und eigener Bestätigung je Datei; Felder nach SE1, besondere Personendaten und Felder nach RS7 sind nur nach ausdrücklicher Wahl enthalten. Die Seite weist vor dem Download darauf hin, dass die Datei ausserhalb des Moduls nicht mehr geschützt ist, nur auf der Ablage der Schule liegen darf, nie privat, und nach dem Abschluss der Lieferung zu löschen ist (Kachel 02.01.2027, #544). Kontrollieren lässt sich das nicht; dieses Restrisiko steht in der Folgenabschätzung. (f) *Protokoll:* jeder Abruf und jeder Export mit Person, Zeit, Schulgemeinde, Lieferung, Anzahl und Feldgruppen, sodass sich betroffene Kinder bestimmen lassen, ohne Namen und Werte; ohne Eintrag wird nichts ausgegeben. (g) *Voraussetzung:* Einsatz mit echten Daten erst nach geklärter Rechtsgrundlage, Folgenabschätzung, Prüfung der Vorabkontrolle und Information von Eltern und handelnden Personen (#22). Die Ausnahme steht mit Zweck, Feldern und Frist im Steckbrief (RS2) und gilt für keine anderen Listen. Als Muster für andere Module wird die Bestätigung nach (d) erst beschrieben, wenn ein zweites Modul sie braucht | Im Test |

Vorschlag für die Zweckgruppen in `connect` (Namen der Ressourcen werden mit dem Bau von `connect` festgelegt; die letzte Spalte ist ein Beispiel,
keine Zuweisung ab Werk). Die Gruppen selbst bleiben bis dahin ein Vorschlag:

| Zweckgruppe | Felder (B2a) | Wer sie typischerweise braucht | Status |
| --- | --- | --- | --- |
| Identifikator | AHV-Nummer | Schulverwaltung, nur in der Registry (KONZEPT-DATENSCHUTZ-ZH §6b) | Im Test |
| Sorge und Auskunft | Sorge- und Auskunftsrecht, «wohnt bei» | Klassenlehrperson, Schulverwaltung | Offen, Auslöser: Bau von `connect` |
| Abholung | «abholberechtigt» | Klassenlehrperson, Stellvertretung, Betreuung | Offen, Auslöser: Bau von `connect` |
| Verständigung | Sprachen (Erstsprache, Umgangssprache), Dolmetschbedarf | Klassenlehrperson, Schulverwaltung | Offen, Auslöser: Bau von `connect` |
| Herkunft | Nationalität, Heimatort, Herkunftsland | Schulverwaltung | Offen, Auslöser: Bau von `connect` |
| Aufenthalt | Aufenthaltsbewilligung | Schulverwaltung; nur mit benannter Aufgabe (RS7) | Offen, Auslöser: Bau von `connect` |
| Gesperrte Angaben | von einer Sperre gedeckte Adressen und Kommunikationswege (Ziffer 1) | Schulverwaltung, Klassenlehrperson | Offen, Auslöser: Bau von `connect` |
| Sperrvermerke | Einzelheiten der Sperre: Art, Gegenpartei, Zeitraum (Ziffer 1) | Schulverwaltung, Schulleitung | Offen, Auslöser: Bau von `connect` |
| Notizen | entfällt: keine freien Notizen in `connect` (KONZEPT-CONNECT §7, 28.12.2026) | – | Im Test |

| Variante | Vorteil | Nachteil |
| --- | --- | --- |
| Kein Schnitt: ein Recht je Ressource | wenige Rechte | Stellvertretung und Betreuung erhalten Identifikator und Herkunft mit; widerspricht der Datenminimierung |
| Schnitt als Empfehlung, das Modul entscheidet | flexibel | uneinheitlich, bei der Prüfung nicht einforderbar |
| **Schnitt nach Zweck verbindlich (gewählt)** | jede Rolle erhält nur, was ihr Zweck verlangt; im Steckbrief prüfbar | mehr Rechte in der Matrix; gemildert durch Rollen (RS4) und Gruppen (RS5) |

**3. Auskunft an Betroffene und Sperrvermerke (DB-E28; Entscheid 18.12.2026, Kachel: Regel gilt jetzt, bestätigt 02.01.2027, #22, Frage 16).** B8 liefert «alle Daten einer
Person». Ein Sperrvermerk, der eine Person vor einer bestimmten anderen schützt, verweist auf diese andere Person. Die
Auskunft an sie darf weder die Sperre noch die geschützten Angaben offenlegen.

| Nr. | Regel | Status |
| --- | --- | --- |
| AS1 | **Eigene Sperren gehören zur Auskunft.** Sperrvermerke, die die anfragende Person schützen, sind ihre Daten und stehen in der Auskunft | Core 🟢 Erledigt (EduKSX-Core #658, 0.21.0); eigene Sperrvermerke meldet das Modul als Abschnitt: Offen, Auslöser: ein Modul führt Sperrvermerke |
| AS2 | **Sperren zum Schutz Dritter nicht.** Sperrvermerke, die eine andere Person vor der anfragenden Person schützen, und die davon gedeckten Angaben stehen nicht in der automatischen Auskunft («Meine Daten», `/me/data-export`), auch nicht als Verweis, Zähler oder erkennbare Lücke. Das gilt für die Auskunft jedes Moduls, auch für Auszug, Historie, Beziehungszeilen und Protokolle; ein Modul, das nur den Ja/Nein-Hinweis kennt, lässt solche Angaben generell weg oder fragt nach SV10 ab | Core 🟢 Erledigt (EduKSX-Core #658, 0.21.0); gedeckte Zeilen und Protokollschritte meldet das Modul, mit eigenem Test nach AS6: Offen, Auslöser: ein Modul führt Sperrvermerke. Der Konformitätstest erkennt eine fehlende Meldung nicht |
| AS3 | **Fester Satz in jeder Auskunft.** Jede automatische Auskunft trägt denselben Hinweis, unabhängig davon, ob etwas zurückgehalten wurde: Sie enthält keine Angaben über andere Personen, deren Bekanntgabe eingeschränkt sein kann; über weitergehende Auskunft entscheidet die zuständige Stelle auf Gesuch | 🟢 Erledigt (EduKSX-Core #658, 0.21.0) |
| AS4 | **Einzelfall bei der Verwaltung.** Der Export für die Administration (B8, Anfrage per Brief) trennt zwei Teile: «zur Herausgabe» und «zurückgehalten». Den zweiten sieht nur, wer das Recht `read_protected` für Sperrvermerke hat. Jeder Verwaltungsexport trägt den Vermerk «vor Herausgabe Prüfung durch die Stelle mit dem Recht», auch wenn nichts zurückgehalten ist, damit niemand unwissentlich Vollständigkeit bestätigt. Über die Herausgabe entscheidet das öffentliche Organ im Einzelfall nach Abwägung der Interessen, nicht die Software; Entscheid und Export stehen im Sicherheitsprotokoll | Core 🟢 Erledigt für Trennung, Vermerk und Protokoll des Exports (EduKSX-Core #658, 0.21.0); Protokoll des Entscheids über die Herausgabe Offen (EduKSX-Core #681) |
| AS5 | **Vertretung.** Verlangt ein Elternteil Auskunft für ein Kind und besteht eine Sperre gegenüber diesem Elternteil, gilt AS2 für die Daten des Kindes; die vollständige Auskunft läuft über die Verwaltung (AS4) | Offen, Auslöser: ein Modul gibt Auskunft über ein Kind an Eltern (bleibt im Modul) |
| AS6 | **Test.** Der Test zu B8 legt zusätzlich eine Sperre gegenüber der anfragenden Person an und prüft, dass die automatische Auskunft weder den Vermerk noch die gedeckten Angaben enthält und sich nicht von einer Auskunft ohne Sperre unterscheiden lässt | Core 🟢 Erledigt (EduKSX-Core #658, 0.21.0); Test im Modul Offen, Auslöser wie AS2 |

Ob das Zurückhalten ohne Mitteilung im Einzelfall mit dem Auskunftsrecht und der Begründungspflicht nach IDG vereinbar
ist, ob ein Vermerk «gegenüber X» auch Personendaten von X ist und wer bei AS5 für das Kind entscheidet, sieht die
Fachperson Datenschutz ([PRUEFAUFTRAG-DATENSCHUTZ.md](PRUEFAUFTRAG-DATENSCHUTZ.md) Frage 16).

### B3 Löschen, Wiederherstellungsfrist und Löschregister

**Papierkorb (BESCHLOSSEN 12.11.2026, Geltung präzisiert in 1.1):** Hauptobjekte der Fachdaten und
Organisationsdaten werden zuerst vorläufig gelöscht (`deleted_at`, `deleted_by_id`) und nach einer Frist endgültig.
**Nicht** im Papierkorb: Verknüpfungs-, Hilfs- und Protokolltabellen – sie folgen ihrem Hauptobjekt. Die Frist
beträgt 30 Tage; ändern kann sie nur der Betrieb in der Umgebung (BESCHLOSSEN 02.01.2027, Kachel, #520; bisher Super-Admins). Gelöschtes
sieht, wer das Recht für die Art hat; Wiederherstellen darf nur die Administration, mit eigenem Recht und nur, was sie auch ansehen darf (BESCHLOSSEN
02.01.2027, Kachel, KONZEPT-ADMINSEITEN E4-8).

Stand im Core: 🟢 Erledigt (EduKSX-Core #657, 0.21.0) für Liste, Wiederherstellen und Löschen nach Frist (`Trash\Trash`, 30 Tage). Endgültig
gelöscht wird erst, wenn das Modul den Löschlauf einschaltet (`eduksx.retention.enabled`); den Eintrag im Löschregister schreibt das Modul.
Die Frist steht in `EDUKSX_TRASH_DAYS`. Getrennte Rechte für Ansehen und Wiederherstellen: Offen (EduKSX-Core #681).

**Konten (BESCHLOSSEN 12.11.2026):** ebenfalls zuerst vorläufig gelöscht (Anmeldung gesperrt, Sitzungen und Tokens
beendet), Wiederherstellung während der Frist durch Super-Admins. **Ausnahme:** Verlangt eine Person die sofortige
Löschung nach Datenschutzrecht, wird sofort gelöscht. Fristen rechtlich prüfen (ZU PRÜFEN).

**Löschregister (BESCHLOSSEN):** Ein Zurückspielen einer Sicherung darf gelöschte Personen nicht wiederbeleben.

1. Jede endgültige Löschung von Personendaten wird zusätzlich in ein **Löschregister ausserhalb der Datenbank**
   geschrieben: nur Art, `id`, Zeitpunkt und Grund – keine Personendaten.
2. Ablage nur anhängend (append-only), verschlüsselt, mit eigener Aufbewahrung, getrennt von den Datenbanksicherungen
   (z. B. eigener Objektspeicher-Bucket mit Objektsperre).
3. Nach jeder Wiederherstellung wendet der Dienst das Register **vor dem Start** automatisch an; erst danach nimmt er
   Anfragen an. Ohne erreichbares Register startet er nicht; einziger Ausweg ist der protokollierte Notfallweg N3 nach
   [KONZEPT-NOTFALL.md](KONZEPT-NOTFALL.md) (neues Register ab Stichtag, ältere Sicherungen gesperrt; 22.11.2026).
4. Ein Test spielt eine ältere Sicherung zurück und prüft, dass danach keine registrierten Personendaten mehr vorhanden
   sind – in Tabellen, Historie, Archiven und Suchindex.

**Überall löschen:** Löschpflichtige Daten werden auch aus Archiven, Exporten, Staging-Tabellen, Caches und
Suchindizes entfernt. In Sicherungen bleiben sie bis zu deren Ablauf, unbenutzt; das Register verhindert ihre Rückkehr.

**Archive (BESCHLOSSEN):** Archivierte Daten (z. B. bei Migrationen entfallende Werte) tragen ihre Datenklasse, eine Frist
und werden verschlüsselt abgelegt; personenbezogene Werte nur, wenn nötig und mit Löschregel.

**Anbieten, dann löschen (BESCHLOSSEN 25.11.2026, DB-E20):** Module mit Geschäftsunterlagen öffentlicher Organe
(Codex, Intranet, Sign, Staffing; weitere nach Steckbrief) löschen nach Ablauf der Frist nicht direkt, sondern legen
zuerst ein **Archivangebot** an: Export als PDF/A plus CSV (UTF-8, Spalten nach A8) mit Prüfsummen. Gelöscht wird erst,
wenn die Schule «übernommen» oder «nicht archivwürdig» bestätigt; ohne Antwort erinnert das Modul, es löscht nie
stillschweigend. Einzelheiten: [KONZEPT-DATENSCHUTZ-ZH.md](KONZEPT-DATENSCHUTZ-ZH.md) §5. Fristen bestätigt 02.01.2027 (#22, Frage 5).

### B4 Identitäten und Rechte (BESCHLOSSEN)

- **Plattformidentität** kommt aus EduKSX-Ident (OIDC). Ein Modul speichert sie als `issuer` + `subject` (zusammen
  eindeutig) – nie die E-Mail als Schlüssel, nie `subject` allein.
- **Lokale Benutzerreferenz:** Das Modul hält nur, was es tatsächlich braucht (Anzeigename, Sprache, Zeitpunkt der
  letzten Anmeldung als Datum); alles andere liest es aus Ident.
- **Rollen und Rechte gelten je Modul und Organisation:** Zuordnung mit `(user_id, organization_id, role)` im Modul;
  Admin im Glossary ist nicht Admin in der Rechtssammlung. Geprüft wird auf Rechte, nicht auf Rollennamen.
  Standardrollen, Namensschema, Geltungsbereiche, Befristung und Stellvertretung: [KONZEPT-ROLLEN.md](KONZEPT-ROLLEN.md).
- **Super-Admin** ist eine Plattformrolle aus Ident mit zweitem Faktor; welche Rechte sie im Modul gibt, legt das Modul
  fest. Bis ein Modul an Ident angeschlossen ist, übernimmt seine höchste geschützte Rolle diese Aufgabe (im Glossary:
  Developer). BESCHLOSSEN 12.11.2026
- **Servicekonten** sind eigene Identitäten (Client-Credentials), nie Benutzerkonten.

### B5 Datenbankzugänge (BESCHLOSSEN, PostgreSQL)

| Zugang | Rechte | Verwendet von |
| --- | --- | --- |
| `<modul>_runtime` | Lesen/Schreiben auf Tabellen, keine DDL, unterliegt RLS | Anwendung, Jobs |
| `<modul>_migrate` | DDL und Daten, nicht Besitzer anderer Module; Daten in Tabellen mit RLS nur über `_platform` (sonst ändert `FORCE` still 0 Zeilen) | Migrationen beim Update |
| `<modul>_readonly` | nur Lesen, unterliegt RLS | Auswertungen, Support |
| `<modul>_platform` | mit `BYPASSRLS`, nur wo RLS gilt; **getrennte Zugänge je Zweck**: Sicherung nur lesend, Migration nur während des Updates, Plattform-Administration protokolliert (B1 Regel 2). BESCHLOSSEN 28.12.2026 (Kachel), #34 | Sicherung, Datenmigrationen, Plattform-Administration über mehrere Organisationen. Die Zugangsdaten stehen nie in der Umgebung der Anwendung im Alltag |

Jedes Modul hat eine eigene Datenbank bzw. ein eigenes Schema; kein Modul liest Tabellen eines anderen (Austausch nur
über APIs). Für SQLite entfällt dieser Abschnitt – die Datei ist nur für den Dienst lesbar.

### B6 Geheimnisse und Verschlüsselung (BESCHLOSSEN)

Tokens nur gehasht, 2FA-Geheimnisse und Zugangsdaten verschlüsselt (Laravel-Cast `encrypted`); Felder der Klasse
«besonders schützenswert» zusätzlich verschlüsselt gespeichert (BESCHLOSSEN).

### B7 Rechtsrahmen (BESCHLOSSEN 13.11.2026)

| Recht | Gilt für | Bedeutung für die Datenbank |
| --- | --- | --- |
| **IDG Kanton Zürich** | Schulen, Schulgemeinden und Gemeinden als öffentliche Organe (Verantwortliche) | Folgenabschätzung, Vorabkontrolle bei besonderen Risiken, Informationssicherheit, Bekanntgabe nur mit Grundlage |
| **DSG (Schweiz)** | Betreiberin der Plattform, private Kunden | Verzeichnis der Bearbeitungstätigkeiten, Auskunft, Datenherausgabe, Meldung von Verletzungen |
| **DSGVO** | nur bei Bezug zur EU (Niederlassung oder Angebot an Personen in der EU) | Meldung innerhalb von 72 Stunden, Recht auf Einschränkung |

Umgesetzt wird jeweils die **strengste** Regel; so ist ein Modul ohne Umbau für alle drei geeignet. Die Plattform
bearbeitet Daten der Schulen im Auftrag – der Auftragsbearbeitungsvertrag regelt Zweck, Ort (Schweiz) und Löschung.
Dieser Standard ist keine Rechtsberatung; Fristen und Folgenabschätzungen prüft KONZEPT-DATENSCHUTZ-ZH §7.

### B8 Auskunft und Datenherausgabe (BESCHLOSSEN 13.11.2026)

- Jedes Modul bietet die Funktion **«alle Daten einer Person»**: Sie findet über den Personenbezug und die Datenklassen
  (B2) alle Zeilen in allen Tabellen – auch Historie, Vorschläge, Archive – und exportiert sie maschinenlesbar (JSON,
  Felder englisch, Labels deutsch) für Auskunft und Datenherausgabe.
- Der Export ist für die Person selbst («Meine Daten») und für die Administration (Anfrage per Brief) verfügbar; jeder
  Aufruf steht im Sicherheitsprotokoll.
- Berichtigung ändert die Daten mit Historie; die Historie enthält personenbezogene Werte ohnehin nicht (B2).
- Ein Test legt Daten einer Person in jeder Tabelle an und prüft, dass der Export alles und nichts von anderen enthält.
- Stand im Core: 🟢 Erledigt (EduKSX-Core #658, 0.21.0): `Disclosure\PersonalData` für die Person und die Administration, Konformitätstest
  `assertPersonalDataComplete()`. Das Modul meldet seine Tabellen; weitere Datensätze und Auskünfte über ein Kind bleiben im Modul.
- **Sperrvermerke (Entscheid 18.12.2026, bestätigt 02.01.2027, #22, Frage 16; #247):** Sperrvermerke zum Schutz Dritter und die davon gedeckten Angaben
  stehen nicht in der automatischen Auskunft; über die Herausgabe entscheidet die Verwaltung im Einzelfall (B2b
  Ziffer 3, DB-E28).

### B9 Zweck und Rechtsgrundlage je Tabelle (BESCHLOSSEN 13.11.2026)

Neben der Datenklasse je Spalte (B2) hält jedes Modul im Code je Tabelle **Zweck**, **Rechtsgrundlage** bzw.
Auftrag, **Geltungsbereich** (B1) und **Löschfrist** fest. Daraus wird das Verzeichnis der Bearbeitungen des Moduls
erzeugt (Plattformkonzept, Prüfliste); ein Test schlägt fehl, wenn eine Tabelle diese Angaben nicht hat. Eine neue
Tabelle ohne Zweck wird nicht gemergt.

**Vorgabe für Historie und Protokolle (BESCHLOSSEN 22.11.2026, DB-E15):**

| Tabelle | Frist |
| --- | --- |
| fachliche Historie (`data_changes`, Revisionen) | solange das Objekt besteht; mit dessen **endgültiger** Löschung (nach dem Papierkorb, B3) werden seine Einträge gelöscht |
| Sicherheitsprotokoll (A7) | 1 Jahr als Grundfrist; Einträge zur Rollen- und Rechteverwaltung nach den Kategorien des Rollenkonzepts (E40, EduKSX-Core `docs/KONZEPT-ROLLEN.md`), höchstens 5 Jahre. Einträge zu einem Halt: bis zu dessen Ende und danach 12 Monate (A7a Regel 8, DB-E25; **Im Test**, #250). Gelöscht wird als leere Hülle (A7a). **Im Test** (#238) |
| Prüfpunkte der Hash-Kette (ausserhalb der Datenbank) | 10 Jahre (enthalten keine Personendaten) |
| Einzelsnapshots des Bausteins «Datensicherung» (C2) | Datei für den Download bis zum Versand, sonst höchstens 24 Stunden (als Auftrag erstellt: 1 Stunde); Snapshots auf dem Server höchstens 30 Tage; Manifest einer gelöschten Sicherung 1 Jahr (ohne Personendaten). BESCHLOSSEN 18.12.2026 (#246, SI14); bestätigt 02.01.2027 (#22, Frage 14) |

**Einzelner Eintrag mit längerer Frist (BESCHLOSSEN 28.12.2026, Kachel, #449; Offen):** Der Eintrag zum Lösen einer Verknüpfung durch den
Bestandsabgleich bleibt bis zum Ende der Sperre, höchstens 5 Jahre, auch wenn ein Modul sein Sicherheitsprotokoll kürzer führt
([KONZEPT-ANMELDUNG §4a VK4](KONZEPT-ANMELDUNG.md)).

Ein Modul darf begründet länger aufbewahren (z. B. Archivpflicht, #78) – mit Eintrag in B9 und im Verzeichnis der
Bearbeitungen.

**Fristen des Sicherheitsprotokolls je Kategorie (Im Test, #238):** Version 1.4 nannte für das Sicherheitsprotokoll eine
einzige Frist von einem Jahr; das Rollenkonzept (E40) verlangt für Vorgänge der Rechteverwaltung bis 5 Jahre. Es gilt:

| Kategorie (Rollenkonzept E40) | Vorgabe ab Werk | Frist läuft ab |
| --- | --- | --- |
| Zugriffsentscheidungen und Sicherheitsereignisse, übrige Einträge (Anmeldung, Debug, Systemereignisse) | 1 Jahr | Ereignis |
| Rollenverwaltung und Zuordnungen; Freigaben und Delegation | 5 Jahre | Eintrag, der das Ende festhält (Entzug, Ablauf, Ablösung); fehlt er, ab Ereignis |
| Besonders schützenswerte Daten und Bekanntgaben; Notfallzugriff | 5 Jahre | Ereignis |

Die Werte sind Vorgaben ab Werk und keine Rechtsauskunft; die Organisation passt sie vor dem Produktivbetrieb an ihre
Vorschriften an (bestätigt 02.01.2027, #22, Frage 4). Jede Kategorie und ihre Frist steht im Verzeichnis der
Bearbeitungen des Moduls. Ein Eintrag ohne Kategorie fällt unter die Grundfrist von einem Jahr.

### B10 Folgenabschätzung und Vorabkontrolle (BESCHLOSSEN 13.11.2026)

- Ein Modul, das Daten der Klasse **besonders schützenswert** bearbeitet oder Personendaten online für viele Personen
  zugänglich macht, geht erst produktiv, wenn eine **Datenschutz-Folgenabschätzung** vorliegt – für Kunden im Kanton
  Zürich nach der Vorlage des Kantons; bei besonderen Risiken legt der Kunde das Vorhaben der Datenschutzbeauftragten
  zur **Vorabkontrolle** vor.
- Die Folgenabschätzung liegt im Repo des Moduls und wird bei jeder neuen Datenklasse «besonders schützenswert» oder
  neuen Bekanntgabe nachgeführt.
- **Nachtrag 20.12.2026 (#136, #232 Punkt 6; Im Test):** Beide Auslöser gelten nebeneinander. Die höchste Datenklasse
  des Moduls steht als Pflichtfeld `classification` im Steckbrief (KONZEPT-MODULVORLAGE MV5); sie ersetzt den Auslöser
  «online für viele Personen» nicht. Ohne Auslöser entfällt der Schritt im Ablauf des Moduls; die Pflichten der
  Schule nach § 10 IDG bleiben (KONZEPT-DATENSCHUTZ-ZH DZ8).

### B11 Protokoll der Lesezugriffe (BESCHLOSSEN 13.11.2026)

Zugriffe auf Felder der Klasse **besonders schützenswert** werden auch beim **Lesen** protokolliert (wer, wann,
welcher Datensatz, welcher Zweck; nicht der Inhalt) – im Sicherheitsprotokoll (A7) mit Aufbewahrung nach Löschkonzept.
Für die übrigen Klassen genügt das Protokoll der Änderungen.

**Merkmal «erhöhter Schutz» (EMPFOHLEN, #129):** Auch das Lesen von Feldern mit dem Merkmal (B2a) wird protokolliert.
Weil diese Felder nur auf ausdrückliche Anfrage geliefert werden (DB-E22), entsteht je Anfrage ein Eintrag mit den
betroffenen Datensätzen, nicht je Feld.

### B12 Kopien für Entwicklung und Test (BESCHLOSSEN 13.11.2026)

Produktive Daten kommen nur **anonymisiert** nach dev oder test: ein Befehl je Modul ersetzt alle Felder der Klassen
personenbezogen, besonders schützenswert und geheim, erhält aber Schlüssel, Bezüge und Mengen. Ein nicht
anonymisierter Dump wird auf dev und test beim Einspielen abgewiesen. Testdaten in Repos, Issues und Bildschirmfotos
sind immer erfunden.

### B13 Einschränkung der Bearbeitung und Verletzungen (BESCHLOSSEN 13.11.2026)

- Konten haben ein Merkmal `is_processing_restricted`: Die Daten bleiben gespeichert, werden aber nicht mehr angezeigt,
  exportiert oder geändert (z. B. wenn die Person die Verwendung ihrer Daten insgesamt bestreitet; eine einzelne strittige Angabe wird nur markiert, BV1).
- **Anzeige und Kennzeichen (BESCHLOSSEN 18.12.2026, Kachel «Eigener offener Hinweis»; #253, DB-E29):** Was Oberfläche und API bei eingeschränkter
  Bearbeitung zeigen:

  | Nr. | Regel | Status |
  | --- | --- | --- |
  | EB1 | **Auffindbar bleiben.** Anzeigename und Personengruppe bleiben für alle mit Recht auf die Person sichtbar, damit der Eintrag gefunden und die Einschränkung aufgehoben werden kann. Alle übrigen Angaben werden nicht geliefert | Im Test |
  | EB2 | **Eigener, offener Hinweis.** Die Personenansicht zeigt «Bearbeitung eingeschränkt – Angaben werden zurzeit nicht angezeigt und können nicht geändert werden. Auskünfte an Dritte nur über die zuständige Stelle; Rückfragen ebenfalls dort». Der Hinweis nennt den Zustand, aber weder Grund noch Anlass. Anders als bei Sperrvermerken (B2b SV4) ist der Zustand selbst nicht geheim: Er schützt die Person vor weiterer Bearbeitung, nicht vor einer bestimmten anderen Person | Im Test |
  | EB3 | **Kennzeichen in der API.** Die Antwort trägt `meta.processing_restricted: true`; die nicht gelieferten Felder stehen in `meta.withheld` (API C4). Schreibzugriffe antworten mit `403` und dem Problemcode `processing_restricted` (snake_case wie alle Codes, API A6; EduKSX-Core #346) | Im Test |
  | EB4 | **Listen, Suche, Export.** In Listen erscheint der Eintrag mit Anzeigename und Kennzeichen. Gefunden wird er nur über den Anzeigenamen; Sortierung, Filter, Zähler und Druck sprechen nicht auf die übrigen Angaben an. In Serienbriefen und Versänden fehlt die Person. Exporte, Ereignisse und der Abgleich enthalten ausser der ID und dem Kennzeichen nichts; das Kennzeichen geht nur an Systeme, die den Eintrag bereits führen. Module und Fremdsysteme entfernen vorhandene Angaben aus Auszug, Suchindex, Zwischenspeicher und Versandwarteschlange (wie B2b SV10) und werten den Eintrag nicht als gelöscht | Im Test |
  | EB5 | **Wer weiterhin alles sieht.** Nur die Stelle, die die Einschränkung setzt und aufhebt, nur für diesen Zweck und nur auf ausdrückliche Anfrage, mit Eintrag im Protokoll der Lesezugriffe (B11). Von Sperren gedeckte Angaben sieht auch sie nur mit dem Recht nach B2b. Für den Notfall gilt der Notfallzugriff wie in B2b SV12. Welches Recht das Setzen und Aufheben erlaubt, legt das Rollenkonzept im Core fest (Issue dort mit `triage`) | Im Test |
  | EB6 | **Rechte der Person.** Die Auskunft an die betroffene Person bleibt im Umfang von B8 unverändert; B2b Ziffer 3 gilt weiter. Löschfristen laufen weiter (B3), ausser ein Halt gilt (A7a Regel 8). Jede Einschränkung trägt ein Datum zur Überprüfung, damit keine unbefristet stehen bleibt. **Entschieden am 24.12.2026 (Kachel «Weg A, mergen», DB-E38, #417):** (a) Die Frist selbst läuft während der Einschränkung weiter; sie wird weder angehalten noch verlängert. (b) Die Löschung wird während der Einschränkung nicht ausgeführt, auch nicht bei einem zum Löschen vorgemerkten Konto: Die Einschränkung sichert den Stand, solange etwas strittig ist, und eine Löschung liesse sich nicht rückgängig machen. Das gilt nur für Einschränkungen mit Geschäftsnummer, die die zuständige Stelle auf Verlangen der Person oder wegen eines strittigen Verfahrens setzt; setzt ein Modul das Merkmal von sich aus (ruhendes oder inaktives Konto), schiebt das die Löschung nicht auf. Die Daten bleiben in dieser Zeit nach EB1 bis EB5 ausgeblendet; ein Halt geht weiter vor (ob und wie ein Halt für Fachdaten ausserhalb des Protokolls gilt, regelt A7a Regel 8 nicht und ist mit zu klären). (c) Endet die Einschränkung und ist die Frist abgelaufen, folgt eine einmalige Nachfrist von 30 Tagen, danach löscht der nächste Lauf. Die Nachfrist dient allein dazu, dass die Person und die zuständige Stelle den Ausgang umsetzen können (berichtigen, herausgeben, wiederherstellen); sie tritt an die Stelle der Wiederherstellungsfrist nach B3, nicht dazu, wird nicht verlängert und beginnt bei einer erneuten Einschränkung nicht neu: Eine erneute Einschränkung nach Fristablauf braucht eine neue Geschäftsnummer, der Rest der Nachfrist ruht so lange und läuft danach ab. Ein Angebot ans Archiv (B3) wird erst nach dem Ende der Einschränkung angelegt. Die Person erhält eine Mitteilung mit dem Datum der Löschung, wo das Modul eine bestätigte Adresse führt. Ist die Frist am Ende noch nicht abgelaufen, läuft sie unverändert zu Ende. (d) Das Datum zur Überprüfung ist Pflicht: Ohne Datum wird das Setzen abgewiesen, es liegt in der Zukunft und höchstens ein Jahr voraus. Am Datum legt das Modul die Einschränkung der Stelle vor, die sie setzt und aufhebt; sie hebt auf oder setzt mit kurzer Begründung aus einer festen Liste ein neues Datum. Von selbst endet die Einschränkung nur nach (e), sonst nie, weil sie die Person schützt. Bleibt der Entscheid 30 Tage aus, geht die Meldung an die nächsthöhere Stelle der Organisation; sie nennt nur Geschäftsnummer und Fälligkeit und öffnet keinen Einblick in die Daten (EB5). Überprüfung, Verlängerung, Bestätigung, Meldung und Beginn der Nachfrist stehen im Sicherheitsprotokoll wie Setzen und Aufheben (EB8), ohne Freitext. (e) Ist die Löschfrist abgelaufen und die Einschränkung besteht noch, zeigt das Modul der Stelle bei jeder Überprüfung an, dass die Daten nur noch wegen der Einschränkung bestehen; nach Ablauf der Frist liegt die nächste Überprüfung höchstens 90 Tage voraus, und jede Verlängerung bestätigt eine zweite Person; an kleinen Organisationen ist das das Schulpräsidium, ohne die Daten zu sehen (Kachel 02.01.2027, #544). Nach Ablauf der Löschfrist bleiben die Daten wegen der Einschränkung **höchstens 5 Jahre** (Kachel 02.01.2027, #544); damit endet die Einschränkung (Ausnahme zu (d)), und das Modul löscht. Person und Stelle werden mindestens 60 Tage vorher informiert; verlangt B3 ein Angebot ans Archiv, entsteht es vor der Löschung (Ausnahme zu (c)). **Hängiges Verfahren (Kachel 02.01.2027, #544):** Dann löscht das Modul nicht. Die Daten bleiben ausgeblendet, und die Stelle entscheidet alle 90 Tage zu zweit neu, mit der Geschäftsnummer des Verfahrens; endet es, gilt (c). (f) Verlangt die Person selbst die Löschung, hebt die Stelle die Einschränkung zuerst auf; die Nachfrist nach (c) entfällt dann, wenn die Person es verlangt. Aufhebung und Löschung folgen innert 10 Arbeitstagen; schliesst ein laufendes Verfahren die Löschung aus, erhält die Person eine begründete Mitteilung. (g) Bestehende Einschränkungen ohne Datum erhalten beim Einführen eines von höchstens 90 Tagen | Im Test; Löschfristen Core 🟢 Erledigt (EduKSX-Core #523, 0.16.0), Module **Offen** (DB-E38, #417); bestätigt 02.01.2027 (#22, Frage 17): Löschung wartet, jährliche Überprüfung; Höchstdauer und kleine Organisationen BESCHLOSSEN 02.01.2027 (Kacheln, #544), Umsetzung Offen (EduKSX-Core #737) |
  | EB7 | **Reihenfolge der Prüfung und Zusammentreffen mit einer Sperre (B2b).** Präzisiert am 18.12.2026 (DB-E30, Kachel «Mandant und Leserecht zuerst», EduKSX-Core #330): Zuerst werden Anmeldung, Mandant und das Leserecht auf den Eintrag geprüft. Wer den Eintrag weder sehen noch schreiben darf, erhält auf Lese- und Schreibzugriffe genau die Antwort, die er ohne Einschränkung erhielte (API C2 und C3: fremde Organisation `404`, sonst `404` bzw. `403`). Die Antwort `processing_restricted` erhält, wer den Eintrag sehen oder schreiben darf (DB-E31, Kachel «processing_restricted wie heute» vom 18.12.2026, EduKSX-Core #346): wer Anzeigename und Hinweis nach EB1 und EB2 ohnehin sieht, und wer nur das Schreibrecht hat (Import, Servicekonto). Ein solches Konto erkennt die Einschränkung schon daran, dass ein sonst erlaubter Schreibzugriff scheitert; die Antwort nennt nur den Code und die gesendete ID, weder Geschäftsnummer noch Grund. Restrisiko: Ein Konto nur mit Schreibrecht kann an gesendeten IDs ablesen, welche Einträge eingeschränkt sind; dagegen wirken das Protokoll der abgewiesenen Versuche (EB8, DB-E33) und die Abruflimits (API C5). Danach wird die Einschränkung geprüft, vor Sperre und Schreibrecht und vor Validierung (`422`), `If-Match` (`412`) und Eindeutigkeit (`409`). Ein Schreibzugriff auf einen eingeschränkten Eintrag wird nie ausgeführt, auch nicht nur mit Schreibrecht. Bei abhängigen Einträgen und Sammelaufrufen zählt das Recht auf den eingeschränkten Eintrag, je Element. Der Konformitätstest (EB8) prüft den Fall «ohne Lese- und Schreibrecht» mit und ohne Einschränkung (Status, Inhalt und Kopfzeilen wie `ETag` und `Location`), den Fall «nur Schreibrecht» und einen Sammelaufruf je Element. Hinweis, `meta` und Schreibantwort sind mit und ohne Sperre identisch, damit sich aus dem Muster nichts ablesen lässt. Die Aufhebung der Einschränkung legt gedeckte Angaben nicht frei | Reihenfolge und Konformitätstest: Core 🟢 Erledigt (EduKSX-Core #338, #346, 0.10.0) |
  | EB8 | **Protokoll und Test.** Setzen und Aufheben stehen im Sicherheitsprotokoll (wer, wann, Geschäftsnummer; ohne Grund im Klartext). Ein Konformitätstest setzt das Merkmal, füllt die Felder mit erkennbaren Werten und prüft, dass ausser Anzeigename und Personengruppe nichts in Antwort, Liste, Suche, Sortierung, Filter, Zähler, Druck, Serienbrief, Export, Ereignis und im Auszug eines anderen Moduls erscheint; ein zweiter Fall mit Einschränkung und Sperre liefert dieselbe Antwort. **Abgewiesene Schreibversuche (DB-E33, Kachel vom 18.12.2026, EduKSX-Core #346):** Der Baustein im Core protokolliert jeden mit `processing_restricted` abgewiesenen Schreibversuch einheitlich als `access.processing.write_refused` (12 Monate): Konto, Ressource, Datensatz-Referenz, ID der Einschränkung, Name des Rechts; keine Nutzdaten, kein Freitext. Der Eintrag entsteht nur, wenn tatsächlich abgewiesen wird, nie für Konten ohne Lese- und Schreibrecht; ein Sammelaufruf erzeugt einen Eintrag mit der Anzahl der abgewiesenen Elemente, wiederholte gleiche Versuche werden zusammengefasst. Module protokollieren den Versuch nicht zusätzlich. Die Einträge dienen dem Nachweis, dass die Einschränkung gewirkt hat, nicht der Auswertung von Verhalten oder Leistung der Mitarbeitenden. **Nach dem Löschen des Datensatzes (DB-E32, Kachel vom 18.12.2026):** Seine Referenz wird in allen `access.processing.*`-Einträgen geleert, auch in jenen früher aufgehobener Einschränkungen und abgewiesener Versuche; Geschäftsnummer, wer und wann bleiben bis zum Fristende. Die Prüfbarkeit der Kette bleibt gewahrt (A7a), ein Halt geht vor (A7a Regel 8); Sicherungen und bereits erstellte Exporte folgen ihren eigenen Fristen (C2), nach einer Wiederherstellung wird das Leeren nachgeholt (wie A7a Regel 9). Wie die einzelne Angabe im verketteten Eintrag geleert wird, regelt A7a Regel 10 (Verweis mit Salz, DB-E34, entschieden am 19.12.2026) | Im Test; abgewiesene Schreibversuche 🟢 Erledigt (EduKSX-Core #373, 0.10.0); Leeren der Referenz 🟢 Erledigt (EduKSX-Core #372, 0.10.0); beides bestätigt 02.01.2027 (#22, Frage 19) |

  Alternative: dasselbe neutrale Kennzeichen wie bei Sperrvermerken, ohne `meta.processing_restricted`. Das würde den
  Zustand verbergen, Mitarbeitende wüssten aber nicht, warum sie nichts ändern können, und eine Sperre bliebe trotzdem am
  Muster der fehlenden Felder erkennbar. Deshalb verworfen.

- **Zwei Stufen (BESCHLOSSEN 02.01.2027, Kacheln «Nur Strittiges markieren» und «Dann alles ausblenden»; #22, DB-E39):** EB1 bis EB8 gelten
  nur noch, wenn die Person die Verwendung ihrer Daten insgesamt bestreitet. Ist nur eine einzelne Angabe strittig, bleibt alles
  sichtbar und die Angabe trägt einen Bestreitungsvermerk. Beschlossen ist die Aufteilung; die Einzelheiten BV2 bis BV7 sind ein
  Vorschlag und gelten mit dem Merge:

  | Nr. | Regel | Status |
  | --- | --- | --- |
  | BV1 | **Wann welche Stufe.** Richtigkeit einer Angabe bestritten: Vermerk. Verwendung insgesamt bestritten: Ausblenden nach EB1 bis EB8. Die zuständige Stelle (EB5) setzt beides, mit Geschäftsnummer | Offen (EduKSX-Core #709) |
  | BV2 | **Anzeige.** Die Angabe bleibt für alle mit Recht darauf sichtbar, mit dem Hinweis «Bestritten – wird geklärt». Grund und Anlass nennt er nicht | Offen (EduKSX-Core #709) |
  | BV3 | **Ändern.** Die bestrittene Angabe ändert bis zum Entscheid nur die zuständige Stelle; alle anderen Felder bleiben änderbar | Offen (EduKSX-Core #709) |
  | BV4 | **Weitergabe.** Der Vermerk geht in API, Export, Abgleich und Druck mit (`meta.disputed`, Liste der Feldnamen). Kann eine Ausgabe ihn nicht zeigen, fehlt die Angabe dort; der Empfänger wertet sie nicht als gelöscht | Offen (EduKSX-Core #709) |
  | BV5 | **Dauer und Löschen.** Datum der Überprüfung und wartende Löschung wie EB6. Läuft die Löschfrist ab, während die Angabe noch bestritten ist, wird der ganze Datensatz ausgeblendet und ist nur noch für die zuständige Stelle sichtbar (Kachel «Ab dann ganz ausblenden», 02.01.2027). Das endet nur mit der ganzen Aufhebung; danach gilt die übliche Nachfrist nach EB6 | Offen (EduKSX-Core #709) |
  | BV6 | **Sperre und Protokoll.** Eine Sperre (B2b) geht vor: Wer die Angabe nicht sehen darf, sieht auch den Vermerk nicht, und auch ein Schreibversuch verrät ihn nicht. Der Wechsel zur strengeren Stufe gilt sofort, der zur milderen nur mit zweiter Person. Setzen, Aufheben und Wechsel der Stufe stehen im Protokoll wie EB8 | Offen (EduKSX-Core #709) |
  | BV7 | **Test.** Der Konformitätstest prüft beide Stufen, den Wechsel und eine Ausgabe ohne Platz für den Vermerk | Offen (EduKSX-Core #709) |

  Restrisiko: Die strittige Angabe bleibt bis zum Entscheid in Gebrauch. Bis zum Umbau blendet der Core bei jeder Einschränkung aus;
  das ist strenger und zulässig.

  Offen bleibt auch, ob Anmeldung und «Meine
  Daten» für die betroffene Person während der Einschränkung weiter funktionieren.
- Bei einer **Datenschutzverletzung** muss sich rasch bestimmen lassen, wer betroffen ist: über Datenklassen, Zweck je
  Tabelle (B9) und Protokolle. Der Betrieb meldet der Schule sofort, spätestens innert 24
  Stunden ab Kenntnis, auch bei Verdacht (Kachel 02.01.2027, #544). Die Schule meldet der Datenschutzbeauftragten unverzüglich, wenn
  Grundrechte gefährdet sind, und prüft die Information der betroffenen Personen (§ 12a IDG). Wo DSG oder DSGVO gelten, zusätzlich
  nach jenem Recht (DSG: bei voraussichtlich hohem Risiko; DSGVO: innerhalb von 72 Stunden) – Ablauf im Betriebskonzept.

### B14 Zusammenlegen als neue Bearbeitung (BESCHLOSSEN 13.11.2026)

- Module **desselben Kunden** zusammenzulegen ist eine neue Bearbeitung: Vorher wird geprüft, ob die Zwecke vereinbar
  sind; Verzeichnis und Datenschutzerklärung werden nachgeführt.
- **Isolierte Instanzen verschiedener Kunden** werden nur mit Zustimmung bzw. Vertrag jedes Kunden in einen zentralen
  Dienst überführt; danach gilt die Mandantentrennung (B1).
- Fristen, Löschregister und Einschränkungen der Herkunft gelten nach dem Zusammenlegen unverändert weiter.

---

## C · Betrieb

### C1 SQLite und PostgreSQL (BESCHLOSSEN)

| Thema | SQLite (isolierte, kleine Instanzen; Glossary bis zum Wechsel) | PostgreSQL (zentrale Dienste) |
| --- | --- | --- |
| Einstellungen | WAL, `busy_timeout` 5000 ms, `foreign_keys` an, STRICT | Verbindungspool, Lesekopien, RLS |
| Schreiben | ein Schreiber zur Zeit, kurze Transaktionen | parallel, Sperren auf Zeilenebene |
| Typen | `TEXT`/`INTEGER` über Helfer | `uuid`, `timestamptz`, `text`, `jsonb` |
| Sicherung | Litestream + `VACUUM INTO` | Base Backup + WAL-Archivierung (PITR), `pg_dump` nur für logische Exporte |

**Prototypen (BESCHLOSSEN 12.11.2026):** Für Prototypen ist Speicherung in JSON-Dateien erlaubt. Auch dann gelten
Namen, Mehrsprachigkeit und Historie dieses Standards; Schreibzugriffe sind gesperrt (Datei-Lock) und atomar (temporäre
Datei, dann umbenennen); der Zugriff läuft über ein Repository, damit der Wechsel auf die Datenbank nur diese Schicht
betrifft. Vor dem produktiven Einsatz wird auf eine Datenbank umgestellt.

**Beide Datenbanken in der CI ab sofort:** Jedes Modul, das PostgreSQL unterstützen soll, lässt seine Tests und alle
Migrationen in der CI gegen SQLite **und** PostgreSQL laufen – nicht erst beim Wechsel.

### C2 Sicherung und Wiederherstellung

| Regel | Umsetzung | Stufe |
| --- | --- | --- |
| Laufend | SQLite: Litestream in einen S3-kompatiblen Speicher (z. B. Swiss Backup). PostgreSQL: Base Backup + WAL-Archivierung (z. B. WAL-G oder pgBackRest nach S3; Werkzeug legt der Betrieb fest) | BESCHLOSSEN |
| Zeitpunkt wählbar | Wiederherstellung auf jeden Zeitpunkt der Aufbewahrung (PITR) – `pg_dump` allein genügt dafür nicht | BESCHLOSSEN |
| Einzelsnapshot | vor jedem Update, jeder Migration, grossen Importen; Dateiname mit Zeitstempel und Version; Prüfsumme und Zeilen je Tabelle | BESCHLOSSEN |
| Dump aus der Anwendung | Der Baustein «Datensicherung» von `eduksx/core` ([KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md)) erstellt den Einzelsnapshot: Tabellen als JSONL aus **einem** konsistenten Schnappschuss (PostgreSQL: eine Lesetransaktion; SQLite: Kopie mit `VACUUM INTO`), Manifest ohne Personendaten, verschlüsselt mit einem öffentlichen Schlüssel, dessen privater Teil nicht dauerhaft auf dem Server liegt. Er ersetzt die laufende Sicherung nicht | BESCHLOSSEN 18.12.2026 (#246, DB-E24) |
| Verschlüsselt | alle Sicherungen verschlüsselt; Schlüssel getrennt vom gesicherten System und von der Sicherung aufbewahrt (Geheimnisspeicher), Notfallkopie offline | BESCHLOSSEN |
| Getestet | Wiederherstellung **monatlich automatisch** auf einer Kopie, Dauer messen und mit RTO vergleichen; Prüfprotokoll (Zeitpunkt, Sicherung, Dauer, Ergebnis, Zeilen je Tabelle) – bei uns sichtbar in Operation bzw. Leitstand, beim Selbst-Hosting auf der Seite «System»; nicht Teil von `/health` | BESCHLOSSEN, präzisiert 22.11.2026 |
| Dateien | Objektversionierung im Object Storage **und** restic-Snapshot direkt nach der DB-Sicherung mit gemeinsamem Zeitstempel; beim Zurückspielen gilt die Dateiversion zum Zeitpunkt der Datenbank | BESCHLOSSEN 22.11.2026 |
| Eine Organisation | **zentrale Module:** Wiederherstellung einer einzelnen Organisation – Sicherung in eine temporäre Datenbank, Export der Organisation (Mandantenscope B1), Einspielen ins produktive System mit Konfliktprüfung (`lock_version`), Historie mit `source = restore`, Löschregister angewendet; Test je Modul (C3) | BESCHLOSSEN 22.11.2026 |
| Nach dem Zurückspielen | Migrationen, Löschregister (B3), Löschfristen – erst dann Anfragen annehmen | BESCHLOSSEN |
| Zurückspielen in ein laufendes System | Sicherheitsprotokoll, Halte (A7a) und Sperrstand der Zugriffe kommen **nicht** aus der Sicherung, sondern bleiben aus dem laufenden System; der Sperrstand wird danach mit Ident abgeglichen. In der ersten Stufe nur bei gleichem Migrationsstand (SI17); ohne Löschregister kein Zurückspielen | BESCHLOSSEN 18.12.2026 (#246, DB-E24) |

**RPO und RTO (BESCHLOSSEN 12.11.2026):** verbindliche Ziele je Dienstart:

| Dienstart | RPO (höchster Datenverlust) | RTO (höchste Ausfallzeit) |
| --- | --- | --- |
| zentral (Glossary, Rechtssammlung) | 1 Minute | 4 Stunden |
| isoliert (Intranet, Stundenplan) | 15 Minuten | 1 Arbeitstag |
| Ident | 1 Minute | 1 Stunde |

Die Werte bleiben (Entscheid 22.11.2026, #74): Für PostgreSQL braucht es dafür WAL-Archivierung im Betrieb
(MarKusSX-Operation #27, Folge #83); bis dahin gelten sie als nicht erfüllt (Plattform §7.3a). Beim Selbst-Hosting
sind sie Empfehlung (SH-E7).

### C3 Tests (BESCHLOSSEN, ergänzt)

Jedes Modul hat mindestens: Migrationstest je Migration (Daten vorher, nachher prüfen); Abwärtskompatibilität der
Migrationen; Schemaprüfung (STRICT, CHECK, `integrity_check`, `foreign_key_check`); Veröffentlichungsgrenze (nichts
Privates in öffentlichen Ausgaben); **Mandantentrennung** mit zwei Organisationen (B1); Papierkorb und Fristen;
**Löschung nach Wiederherstellung** mit Löschregister (B3); Historie für alle vier Aktionen; Rollback einer
mehrteiligen Änderung. Seit 1.2 zusätzlich: **Auskunft/Export** einer Person (B8), **Zweck je Tabelle** (B9),
**Anonymisierung** (B12) und die **Konformitätstests** aus `eduksx/core` (E5). Seit 1.4 zusätzlich für zentrale Module:
**Wiederherstellung einer Organisation** (C2).

---

## D · Sprachen

### D1 Mehrsprachigkeit (BESCHLOSSEN 12.11.2026, präzisiert)

| Art des Textes | Umsetzung |
| --- | --- |
| **Fachliche Inhalte** (Bezeichnungen, Beschreibungen, Stammdaten) | **immer** mehrsprachig ab Start: Grundsprache in der Haupttabelle, **nur die übrigen Sprachen** in `<objekt>_translations` (`locale` = `fr`, `it`, `en`; eindeutig je Objekt und Sprache). Die Grundsprache steht nie zusätzlich in der Übersetzungstabelle. |
| **Technische Texte** (Oberfläche, Labels von Enums, Fehlermeldungen) | Übersetzungsdateien im Code (Laravel `lang/`, Frontend-i18n), nie in der Datenbank |
| **Persönliche Daten und Freitexte einer Person** (persönliche Anpassungen, Notizen, Kommentare) | **keine** Übersetzung – gespeichert in der Sprache, in der sie erfasst wurden |

Fehlt eine Übersetzung, gilt die Grundsprache (`de`). Sprachcodes nach ISO 639-1.

**Präzisiert 22.11.2026 (DB-E16):**

- **Sprachen der Plattform:** `de` (Grundsprache, immer Pflicht), `fr`, `it`, `en`. Jedes Modul nennt seine Sprachen im
  Steckbrief (`locales`, S5).
- **Übersetzbare Felder** sind alle fachlichen Texte: Bezeichnung, **Abkürzung**, Langform, Kurzbeschreibung,
  Erklärungstext. Gibt es in einer Sprache keine eigene Abkürzung oder Langform, bleibt das Feld in der Übersetzung leer;
  angezeigt wird die Grundsprache **mit Sprachkennzeichnung** (HTML `lang`, in der API `<feld>_locale`, API A4).
- **Übersetzungsstatus** je Übersetzung: `machine` (maschinell), `draft` (Entwurf), `reviewed` (geprüft, mit
  `reviewed_by_id`, `reviewed_at`). Maschinelle Übersetzungen dürfen öffentlich erscheinen, aber **nur mit dem Hinweis
  «maschinell übersetzt»**, bis sie geprüft sind. Eine Änderung der Grundsprache setzt geprüfte Übersetzungen auf `draft`
  zurück.
- **Oberflächensprache:** Wahl der Person (Profil bzw. Claim `locale`), sonst Vorgabe der Organisation, sonst `de`.

### D2 Datum und Uhrzeit (BESCHLOSSEN 12.11.2026)

Anzeige für Menschen: Datum `DD.MM.YYYY`, Uhrzeit `HH:MM:SS` (24 Stunden), Zeitzone Europe/Zurich. Gespeichert und in
Maschinenformaten: ISO 8601 in UTC. Formatiert wird an einer Stelle im Code, nie in der Abfrage.

### D3 Sortierung, Suche, Unicode (BESCHLOSSEN)

- Texte werden beim Speichern in **Unicode NFC** normalisiert.
- Für die Suche führt jede durchsuchte Tabelle eine normalisierte Suchspalte (klein, NFC, ohne Akzente – «Ecole» findet
  «École»); gesucht wird nur darin.
- Sortierung für Menschen nach Schweizer Regeln: PostgreSQL mit ICU-Kollation `de-CH-x-icu` (bzw. `fr-CH`, `it-CH` je
  Sprache); SQLite sortiert in der Anwendung (PHP `Collator`), weil es keine passende Kollation mitbringt.
- Volltextsuche über die Datenbank (PostgreSQL `tsvector` je Sprache) oder einen Suchdienst; Suchindizes zählen zu den
  Orten, aus denen gelöscht werden muss (B3).

---

## E · Modularität und Zusammenführbarkeit

Datenbanken werden je Modul in eigenen Repos entwickelt und laufen eigenständig. Damit sie später ohne Konflikte
zusammengelegt werden können, gelten diese Regeln (alle BESCHLOSSEN 13.11.2026).

### E1 Modulschlüssel

Jedes Modul hat einen festen, kurzen **Modulschlüssel** (Kleinbuchstaben, ohne Bindestrich), vergeben in der Tabelle
unten und nie geändert. Er benennt Schema, Datenbankzugänge (B5), Einträge im Löschregister und Ereignisse.

Die Schlüssel stehen im [Modulregister](REGISTER-MODULE.md); es gilt für DB- und API-Standard gemeinsam.
Schlüssel sind englisch (A1) und unabhängig vom Marketingnamen des Moduls.

### E2 Schema je Modul

- Auf PostgreSQL liegen alle Tabellen eines Moduls in einem **eigenen Schema mit dem Modulschlüssel** (`glossary.terms`,
  `intranet.users`), auch wenn das Modul allein in seiner Datenbank läuft. Laravel-Tabellen (`migrations`, `jobs`,
  `cache`, `sessions` …) liegen im selben Schema.
- Tabellennamen bekommen **keine Präfixe**; gleiche Namen in verschiedenen Modulen (`users`, `settings`) sind erlaubt,
  weil sie durch das Schema getrennt sind.
- SQLite kennt keine Schemas: Die Datei heisst `<modulschlüssel>.sqlite`; beim Überführen nach PostgreSQL wird sie in
  das Schema des Moduls geladen.
- Kein Modul greift auf das Schema eines anderen zu, auch nicht nach dem Zusammenlegen (Austausch nur über APIs).

### E3 Plattform-IDs für Organisationen und Personen

- **Organisationen** tragen die ID aus EduKSX-Ident. Bis ein Modul an Ident angeschlossen ist, erzeugt es eine UUID v7
  und führt die Spalte `platform_id` (UUID, eindeutig, leer erlaubt), die später mit der ID aus Ident befüllt wird.
- **Personen** werden über Modulgrenzen nur mit `issuer` + `subject` (B4) bzw. `platform_id` referenziert, nie mit der
  lokalen `users.id`. Die `platform_id` einer Person kommt nicht aus Ident, sondern aus dem Modul, das sie zuerst als Stammdaten
  erfasst (KONZEPT-CONNECT K4, BESCHLOSSEN 28.12.2026 (Kachel), #43).
- `organization_id` steht in jeder Tabelle «Organisation», auch in isolierten Instanzen (B1).
- **Befristet selbst geführte Stammdaten (BESCHLOSSEN 18.12.2026, #135; Im Test):** Führt ein eigenständiges Modul
  Stammdaten selbst, bis `connect` produktiv ist, trägt jede dieser Tabellen `platform_id` (KONZEPT-PLATTFORM 4.2).

### E4 Schlüssel, die das Zusammenlegen überstehen

UUID v7 für Fachobjekte (A3) und `event_id` für alles Modulübergreifende; fortlaufende Zahlen nur modulintern. Enum-Werte,
Rollen und Einstellungen gelten je Modul und werden beim Zusammenlegen nicht vermischt. Gemeinsame Stammdaten (z. B.
Sprachen, Schulstufen) werden nicht in mehreren Modulen gepflegt, sondern – wenn nötig – als Plattformdienst angeboten.

**Wo sie leben (DB-E17, Fassung 18.12.2026; ersetzt die Fassung vom 22.11.2026 nach dem Entscheid W3 vom 28.11.2026,
#128):** Gemeinsame Daten gibt es in drei Arten (Datenarten nach [ENTWURF-DATENMODELL.md](ENTWURF-DATENMODELL.md) §3).

| Art | Inhalt | Wo | Status |
| --- | --- | --- | --- |
| **Referenzlisten** | Länder, Kantone, Gemeinden, Ortschaften mit PLZ, Sprachen | **Tabellen** nach E4a, aktualisiert über den Update-Dienst der Suite | Im Test |
| **Systemkatalog** | Werte, an denen Programmlogik hängt: Schulstufen und Zyklen (Werte wie Edulog `EdulogPersonLevel`, `EdulogPersonCycle`), Personengruppen, Beziehungsarten | Enums im Code (A4); in `eduksx/core`, wenn mehrere Module sie brauchen; deutsche Labels nach A8 | Erledigt 🟢 (unverändert) |
| **Stammdaten einer Organisation** | Schulhäuser, Klassen, Fächer, Zuordnung von Personen | führt `connect` und bietet sie über seine API an; andere Module halten nur Verweise (`platform_id`, E3). Bis `connect` so weit ist, führt `registry` sie selbst (#183, #43) | Erledigt 🟢 (unverändert) |

#### E4a Referenzlisten als Tabellen (Richtung BESCHLOSSEN 28.11.2026, W3; Ausgestaltung EMPFOHLEN, #128)

**Aufbau jeder Liste**

| Spalte | Bedeutung |
| --- | --- |
| `id` | Schlüssel im Modul (A3) |
| amtlicher Code (`iso_code`, `bfs_number`, `code`) | stabiler Schlüssel der Quelle; eindeutig; eigene Einträge tragen einen Code mit Präfix `x-`, damit er nie mit einem späteren amtlichen Code zusammenfällt |
| `name` | Bezeichnung; Übersetzungen nach D1 |
| `entry_source` | `delivered` (mitgeliefert) oder `own` (eigener Eintrag der Schule) |
| `is_active` | Vorgabe der Lieferung bzw. Zustand des eigenen Eintrags |
| `valid_from`, `valid_until` | Gültigkeit; leer = offen |
| `successor_id` | Nachfolger, z. B. nach einer Gemeindefusion |

Der Stand je Liste (Quelle, Version, Datum der Quelle, Zeitpunkt der Übernahme) steht in `reference_releases`.

**Regeln**

- **Mitgelieferte Einträge sind schreibgeschützt.** Die Schule ändert weder Code noch Bezeichnung; sie kann sie nur
  aktivieren oder deaktivieren.
- **Eigene Einträge** legt die Schule an (Recht `reference.write`), z. B. einen Ort im Ausland. Ein Update überschreibt
  oder löscht sie nie. Liefert die Quelle später einen Eintrag gleicher Bedeutung, schlägt das Update vor, den eigenen
  Eintrag mit `successor_id` auf den amtlichen zu verweisen; die Schule entscheidet.
- **Gelöscht wird nichts.** Ein aufgehobener Eintrag erhält `valid_until` und, wo es einen gibt, den Nachfolger.
  Verweise bleiben gültig und lesbar; Auswahllisten zeigen nur aktive und am Stichtag gültige Einträge.
- **Aktivierung je Organisation:** Mitgelieferte Einträge sind global (Geltungsbereich «global», B1, ohne
  `organization_id`). Eigene Einträge tragen `organization_id`. Ob eine Organisation einen Eintrag ein- oder
  ausgeschaltet hat, steht in `reference_entry_states` (`organization_id`, `list_key`, `entry_id`, `is_active`); ohne
  Zeile gilt die Vorgabe des Eintrags. So sieht in einem zentral betriebenen Modul jede Organisation die mitgelieferten
  und nur ihre eigenen Einträge.
- **Schema (E2) – BESCHLOSSEN 18.12.2026 (Kachel, #128):** `eduksx/core` liefert die Migrationen und das Datenpaket (wie die
  Standardtabellen nach DB-E12). Jedes Modul, das eine Liste braucht, installiert sie im eigenen Schema und nennt sie
  im Steckbrief; ein gemeinsames Schema gibt es nicht (E2 bleibt). Läuft `connect`, pflegt die Schule eigene Einträge
  und Aktivierung dort, und `connect` verteilt sie im Abgleich (API B6) an die anderen Module; ohne `connect` pflegt
  sie das Modul selbst (heute `registry`).
- **Update-Weg:** [KONZEPT-SELBSTHOSTING.md](KONZEPT-SELBSTHOSTING.md) §4.2a.

**Quellen und Nutzungsbedingungen** (Stand 28.12.2026; eingetragen in [third-party.json](third-party.json))

| Liste | Quelle | Nutzungsbedingungen | Status |
| --- | --- | --- | --- |
| Gemeinden, Kantone | Bundesamt für Statistik: Amtliches Gemeindeverzeichnis der Schweiz (historisiert, mit Fusionen) | «Freie Nutzung. Quellenangabe ist Pflicht.» Kommerzielle Nutzung erlaubt ([Nutzungsbedingungen BFS](https://www.bfs.admin.ch/de/nutzungsbedingungen), gelesen 18.12.2026) | Erledigt 🟢 |
| Ortschaften mit PLZ | swisstopo: Amtliches Ortschaftenverzeichnis mit Postleitzahl und Perimeter (monatlich) | Offene Daten nach den [Bedingungen von swisstopo](https://www.swisstopo.admin.ch/ogd-conditions) (gelesen 28.12.2026): nutzen, verbreiten und anreichern erlaubt, auch kommerziell; Quellenangabe Pflicht («Bundesamt für Landestopografie swisstopo» oder «©swisstopo»). Eine Bewilligung braucht es nicht. Auch der Datensatz auf opendata.swiss nennt heute nur die Quellenangabe (Berichtigung zum Stand 18.12.2026, #231) | 🟢 Erledigt (#231) |
| Länder, Staatsangehörigkeit | Bundesamt für Statistik: Staaten- und Gebietsverzeichnis (BFS-Ländercode, für die Bildungsstatistik nötig), mit ISO-3166-Code | am Datensatz bestätigt: [«Verzeichnis der Staaten und Gebiete»](https://statistik.admin.ch/en/asset/28066346), OPEN-BY, freie Nutzung, Quellenangabe Pflicht (gelesen 28.12.2026, #231) | 🟢 Erledigt (#231) |
| Sprachen | Codes **und** Bezeichnungen aus Unicode CLDR (Codes nach ISO 639) | [Unicode License v3](https://spdx.org/licenses/Unicode-3.0) (gelesen 28.12.2026, #231): freie Nutzung, auch kommerziell; Copyright- und Lizenzhinweis liegen bei, der Name Unicode dient nicht der Werbung. Für die Liste ISO 639 selbst liess sich keine ausdrückliche Lizenz belegen; darum liefern wir sie nicht aus, sondern die Codes aus CLDR | 🟢 Erledigt (#231) |

Die Quellenangabe erscheint in der Anwendung (Seite «Über» bzw. Lizenzen) und in `reference_releases`.

**Ausnahme `registry` (BESCHLOSSEN 06.12.2026, #127, #151):** Die Zuteilung der Lernenden zu Klassen und die Lehrperson der
Klasse führt `registry` in eigenen Tabellen, mit Verweisen auf Personen und Klassen aus `connect`. Klassen und Schulhäuser
selbst bleiben bei `connect`; ein Abgleich der Zuteilungen über `connect` ist möglich. Seit 17.12.2026 (#183) führt
`registry` auch Klassen und Schulhäuser vorerst selbst; wann `connect` sie übernimmt, sagt KONZEPT-CONNECT K7 (#43)
([KONZEPT-CONNECT.md](KONZEPT-CONNECT.md)).

### E5 Versionsbindung und Konformitätstests

- Jedes Modul nennt in seinem Datenmodell, nach welcher **Version dieses Standards** es arbeitet (z. B. «DB-Standard
  1.2»). Eine neue Version gilt für ein Modul erst, wenn es sie übernommen hat; die Übernahme ist ein Issue im Modul.
- Die prüfbaren Regeln stehen als **Konformitätstests** in `eduksx/core` und laufen in der CI jedes Moduls: Namen,
  STRICT und CHECK, Index auf Fremdschlüsseln, Datenklasse und Zweck je Spalte bzw. Tabelle, deutsche Beschreibung je
  Tabelle, Spalte und Enum-Wert (A8), Schema = Modulschlüssel,
  `organization_id` in Tabellen «Organisation».
- Hilfen (Migrations-Helfer, Traits für Sperren und Historie, Anonymisierung, Export) liegen ebenfalls in
  `eduksx/core`, nicht kopiert in den Modulen.

### E6 Zusammenlegen üben

- `eduksx/core` enthält ein Werkzeug, das eine SQLite-Datenbank eines Moduls in das Schema des Moduls in PostgreSQL
  überführt (Zählung je Tabelle vorher/nachher, Prüfsummen).
- Ein CI-Test der Plattform lädt die Testdatenbanken mindestens zweier Module in **eine** PostgreSQL-Datenbank und
  prüft: keine Namenskonflikte, alle Fremdschlüssel gültig, Mandantentrennung intakt, Löschregister anwendbar.
- Vor einem echten Zusammenlegen gilt zusätzlich B14.

---

## Checkliste für Pull Requests mit DB-Änderung

- [ ] Standard deckt die Änderung ab – sonst zuerst Konzept-PR
- [ ] Namen nach A1, dritte Normalform nach A2, Ausnahme in der Ausnahmetabelle des Moduls
- [ ] Deutsche Beschreibung für jede neue Tabelle, Spalte und jeden Enum-Wert (A8); API-Texte gleich
- [ ] Geltungsbereich der Tabelle (global / Organisation / persönlich) und Datenklasse jeder Spalte im Datenmodell
- [ ] Mandantenscope und zusammengesetzte Fremdschlüssel bei Tabellen «Organisation»; Test mit zwei Organisationen
- [ ] Primärschlüssel, Fremdschlüssel mit Index, Zugehörigkeit gesichert (A3)
- [ ] SQLite STRICT, CHECK-Regeln in der ersten Migration, Typen nach A4
- [ ] Migration abwärtskompatibel, zählt vorher/nachher, Test vorhanden; läuft in der CI auf SQLite und PostgreSQL
- [ ] Transaktion vollständig zurückrollbar, Obergrenzen beachtet; optimistisches Sperren
- [ ] Historie für alle Aktionen, `changes` nach Datenklasse, in derselben Transaktion
- [ ] Löschen: Papierkorb nur für Hauptobjekte, Löschregister, alle Orte (Archiv, Export, Suchindex)
- [ ] Pflichtspalten nach Tabellenart (A3a)
- [ ] Fachtexte mit Übersetzungstabelle (ohne Grundsprache) und `translation_status`, persönliche Texte ohne; Sprachen im Steckbrief (D1)
- [ ] Frist für Historie und Protokolle nach B9-Vorgabe oder begründet abweichend
- [ ] Anzeige `DD.MM.YYYY` / `HH:MM:SS`, Speicherung ISO 8601 UTC; Suchspalte normalisiert
- [ ] Sicherung vor der Migration, Wiederherstellung geprüft
- [ ] Tabelle im Schema des Moduls; Zweck, Rechtsgrundlage, Geltungsbereich und Löschfrist im Code (B9, E2)
- [ ] Personenbezug für Auskunft/Export erfasst (B8); Felder «besonders schützenswert» mit Lese-Protokoll (B11)
- [ ] Merkmal «erhöhter Schutz» geprüft (B2a); solche Felder und «besonders schützenswert» nicht in Standardexport, Suche und Standardantwort (DB-E22)
- [ ] Sperrvermerke wirken ohne Recht (B2b SV1–SV14); Rechte `*_protected` je Zweck geschnitten (B2b RS1–RS12)
- [ ] Referenzlisten als Tabellen nach E4a; mitgelieferte Einträge schreibgeschützt, nichts gelöscht
- [ ] Anonymisierung deckt neue personenbezogene Felder ab (B12)
- [ ] Modulübergreifende Bezüge nur über Plattform-IDs (E3); Konformitätstests aus `eduksx/core` grün (E5)

## Entscheide

| Nr. | Frage | Entscheid | Status |
| --- | --- | --- | --- |
| DB-E1 | Aufteilung in Plattform-Standard und Modul-Datenmodell | Standard hier, Fachliches im Modul | BESCHLOSSEN 12.11.2026 |
| DB-E2 | Mehrsprachigkeit für persönliche Daten | nein | BESCHLOSSEN 12.11.2026 |
| DB-E3 | UUID v7 trotz erkennbarem Erstellungszeitpunkt | ja | BESCHLOSSEN 12.11.2026 |
| DB-E4 | RPO/RTO je Dienstart | Werte in C2 | BESCHLOSSEN 12.11.2026 |
| DB-E5 | Row-Level Security in PostgreSQL | als zweite Schicht vorgesehen; Prototyp mit PostgreSQL, Laravel und Verbindungspool (Entscheid 12.11.2026, #13); Prototyp bestanden am 28.12.2026: [Prüfauftrag RLS](PRUEFAUFTRAG-RLS.md). Pflicht für zentrale Dienste ab «vertraulich» (B1 Regel 4), Bausteine im Core | BESCHLOSSEN 28.12.2026 (Kachel), #34 |
| DB-E6 | Super-Admin als Plattformrolle aus Ident | ja; bis zum Anschluss an Ident die höchste geschützte Rolle des Moduls | BESCHLOSSEN 12.11.2026 |
| DB-E7 | Hash-Verkettung nur für das Sicherheitsprotokoll | ja, A7 | BESCHLOSSEN 12.11.2026 |
| DB-E8 | Neue Regeln aus dem Architekturreview (Version 1.1) | alle übernommen, RLS zu prüfen | BESCHLOSSEN 12.11.2026 |
| DB-E9 | Module eigenständig in eigenen Repos, später zusammenlegbar | Teil E: Modulschlüssel, Schema je Modul, Plattform-IDs, Versionsbindung, Konformitätstests | BESCHLOSSEN 13.11.2026 |
| DB-E10 | Datenschutz nach IDG, DSG und DSGVO | strengste Regel; B7–B14 | BESCHLOSSEN 13.11.2026 |
| DB-E11 | Modulschlüssel englisch, ein gemeinsames Register | [REGISTER-MODULE.md](REGISTER-MODULE.md); `recht` → `codex`, `stundenplan` → `timetable`, `leitstand` → `ops` | BESCHLOSSEN 13.11.2026 |
| DB-E13 | Deutsche Beschreibungen zu englischen Namen | je Tabelle Kurzbeschreibung, Geltungsbereich, Herkunft/Verwendung; je Spalte Begriff, Herkunft/Verwendung, Datenklasse; je Enum-Wert Label (A8); gleiche Texte in der API | BESCHLOSSEN 20.11.2026 |
| DB-E12 | Gemeinsame Tabellen über `eduksx/core` | Core liefert Migrationen für Standardtabellen (z. B. lokale Personenreferenz, Organisationen, Mitgliedschaften, `data_changes`, Einstellungen); jedes Modul installiert sie im eigenen Schema (E2); Stammdaten von Personen und Organisationen führt Ident | BESCHLOSSEN 13.11.2026 |
| DB-E14 | Pflichtspalten je Tabellenart | Tabelle A3a, geprüft im Konformitätstest | BESCHLOSSEN 22.11.2026 (#73) |
| DB-E15 | Frist der Historie und Protokolle | fachliche Historie solange das Objekt besteht, Sicherheitsprotokoll 1 Jahr als Grundfrist und je Kategorie bis 5 Jahre (B9), Prüfpunkte 10 Jahre | BESCHLOSSEN 22.11.2026 (#73); Fristen je Kategorie **Im Test** (#238) |
| DB-E16 | Mehrsprachigkeit präzisiert | Sprachen de/fr/it/en, Abkürzungen übersetzbar, Sprachkennzeichnung beim Rückfall, `translation_status`, maschinell nur mit Hinweis, Oberflächensprache Person → Organisation → `de` (D1) | BESCHLOSSEN 22.11.2026 (#73) |
| DB-E18 | Sicherung präzisiert | RPO/RTO bleiben, PITR für PostgreSQL im Betrieb; Restore-Test monatlich automatisch mit Prüfprotokoll; Dateien mit Versionierung + restic; Wiederherstellung je Organisation Pflicht für zentrale Module (C2) | BESCHLOSSEN 22.11.2026 (#74) |
| DB-E19 | Zuordnung der Datenklassen zum Kanton Zürich | Spalte in B2 nach KONZEPT-DATENSCHUTZ-ZH DZ1 | BESCHLOSSEN 25.11.2026 (#78) |
| DB-E20 | Archiv vor dem Löschen | «anbieten, dann löschen», Export PDF/A + CSV (B3) | BESCHLOSSEN 25.11.2026 (#78) |
| DB-E17 | Gemeinsame Stammdaten | Referenzlisten als Tabellen mit Herkunft, Aktivierung, Gültigkeit und Nachfolger, aktualisiert über den Update-Dienst (E4a); Systemkatalog als Enums im Code; Stammdaten der Organisation in `connect` (E4); Klassenzuteilung und Lehrperson der Klasse in `registry` | BESCHLOSSEN 22.11.2026 (#73), ergänzt 06.12.2026 (#151); Referenzlisten als Tabellen: Richtung BESCHLOSSEN 28.11.2026 (W3), Ausgestaltung **Im Test** (#128); Schema BESCHLOSSEN 18.12.2026: Core liefert, je Modul im eigenen Schema |
| DB-E23 | Löschung im verketteten Protokoll | eine Kette; abgelaufene Einträge werden zur leeren Hülle (Hash und Löschmarke bleiben), Hüllen am Anfang der Kette werden entfernt, Halt nur auf einer Auswahl mit Geschäftsnummer (A7a) | Richtung BESCHLOSSEN 18.12.2026 (EduKSX-Core #188); Ausgestaltung **Im Test** (#238) |
| DB-E25 | Frist der Einträge zu einem Halt | Grundfrist ab Ereignis / fest 5 Jahre / bis zum Ende des Halts und danach 12 Monate | bis zum Ende des Halts und danach 12 Monate (A7a Regel 8, B9) | Richtung BESCHLOSSEN 18.12.2026 (EduKSX-Core #188, #250); Ausgestaltung **Im Test** |
| DB-E24 | Dump aus der Anwendung und Zurückspielen | Einzelsnapshot durch den Baustein «Datensicherung» im Core; Schlüssel getrennt vom Server; Protokoll, Halte und Sperrstand gehen beim Zurückspielen nie zurück (C2, [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md)) | BESCHLOSSEN 18.12.2026 (#246) |
| DB-E21 | Merkmal «erhöhter Schutz» | Merkmal zur Klasse «personenbezogen», B2 behält fünf Klassen (B2a) | Richtung BESCHLOSSEN 28.11.2026 (W4); Ausgestaltung **Im Test** (#129); Recht `*_protected` mit Pflicht zum zweiten Faktor BESCHLOSSEN 18.12.2026 |
| DB-E22 | Heikle Felder in Export, Suche, Schnittstellen | Felder mit Merkmal und «besonders schützenswert» standardmässig nicht enthalten; nur ausdrücklich, mit Recht und Protokoll (B2a) | Richtung BESCHLOSSEN 28.11.2026 (W5); Ausgestaltung **Im Test** (#129) |
| DB-E26 | Wirkung von Sperrvermerken ohne Recht | Wirkung und Einsicht getrennt: gedeckte Angaben ohne Recht unterdrückt, neutraler Hinweis, Durchsetzung auf dem Server; die Tatsache einer Einschränkung ist erkennbar, Art und Gegenpartei nicht (B2b Ziffer 1) | Erkennbarkeit BESCHLOSSEN 18.12.2026 (Kachel); Ausgestaltung **Im Test** (#247) |
| DB-E27 | Schnitt der Rechte `*_protected` | verbindlich nach Zweck, ohne Umbau im Core (B2b Ziffer 2) | BESCHLOSSEN 18.12.2026 (Kachel); Ausgestaltung **Im Test** (#247) |
| DB-E28 | Auskunft an Betroffene und Sperrvermerke | EMPFOHLEN: automatische Auskunft ohne Sperren zum Schutz Dritter, fester Satz, Einzelfall bei der Verwaltung (B2b Ziffer 3) | Entschieden 18.12.2026 (Kachel): Regel gilt; Core 🟢 Erledigt (EduKSX-Core #658, 0.21.0), bestätigt 02.01.2027 (#22, Frage 16; #247) |
| DB-E29 | Anzeige bei eingeschränkter Bearbeitung | Anzeigename bleibt, eigener offener Hinweis, `meta.processing_restricted` (B13 EB1–EB8) | BESCHLOSSEN 18.12.2026 (Kachel); Ausgestaltung **Im Test** (#253) |
| DB-E30 | Reihenfolge der Prüfung bei eingeschränkter Bearbeitung | Mandant und Leserecht auf den Eintrag zuerst, dann die Einschränkung, dann Sperre und Schreibrecht (B13 EB7); verworfen: unverändert vor jedem Recht / nur der Mandant zuerst | BESCHLOSSEN 18.12.2026 (Kachel, EduKSX-Core #330); bestätigt 02.01.2027 (#22, Frage 18); Umsetzung **Im Test** (EduKSX-Core #338) |
| DB-E31 | Antwort für Konten nur mit Schreibrecht bei eingeschränkter Bearbeitung | `processing_restricted` erhält, wer den Eintrag sehen oder schreiben darf; nur wer weder noch darf, erhält die Antwort wie ohne Einschränkung (B13 EB7); verworfen: nur mit eigenem Recht / immer neutrales `403` | BESCHLOSSEN 18.12.2026 (Kachel, EduKSX-Core #346); bestätigt 02.01.2027 (#22, Frage 18); Umsetzung **Im Test** (EduKSX-Core #338, #346) |
| DB-E32 | Datensatz-Referenz im Protokoll der eingeschränkten Bearbeitung nach dem Löschen | Referenz wird beim Löschen des Datensatzes geleert, Geschäftsnummer bleibt bis zum Fristende (B13 EB8); verworfen: belassen / auch die Geschäftsnummer leeren | BESCHLOSSEN 18.12.2026 (Kachel, EduKSX-Core #346); bestätigt 02.01.2027 (#22, Frage 19); Umsetzung 🟢 Erledigt (EduKSX-Core #372, 0.10.0) |
| DB-E33 | Protokoll des abgewiesenen Schreibversuchs bei eingeschränkter Bearbeitung | Der Core protokolliert einheitlich `access.processing.write_refused`, 12 Monate, ohne Nutzdaten, je Sammelaufruf ein Eintrag (B13 EB8); verworfen: nicht protokollieren / Sache des Moduls | BESCHLOSSEN 18.12.2026 (Kachel, EduKSX-Core #346); bestätigt 02.01.2027 (#22, Frage 19); Umsetzung 🟢 Erledigt (EduKSX-Core #373, 0.10.0) |
| DB-E34 | Leeren einer einzelnen Angabe im verketteten Protokoll | Verweis mit Salz: im Hash nur `HMAC(Salz, Name \| Wert)`, Wert und Salz ausserhalb, beim Leeren beide leer (A7a Regel 10); verworfen: ungesalzener Verweis wie bei Akteur und Ziel (mit bekannter Kennung nachrechenbar) / ganzer Eintrag zur Hülle (Geschäftsnummer, wer und wann gingen verloren, widerspricht DB-E32) | BESCHLOSSEN 19.12.2026 (Kachel, EduKSX-Core #372); Ausgestaltung **Im Test**; Umsetzung 🟢 Erledigt (EduKSX-Core #372, 0.10.0) |
| DB-E35 | Strenger einstufen als B2a | erlaubt: Ein Modul darf einen Grenzfall als «besonders schützenswert» führen, mit allen Folgen der Klasse und Begründung im Steckbrief (B2a, SE1 bis SE5) | BESCHLOSSEN 22.12.2026 (Kachel, #332); bestätigt 02.01.2027 (#22, Frage 33) |
| DB-E36 | Angaben zu Herkunft und Sprache von Lernenden: Schnitt, Import, Erfassung | **Nach Zweck aufteilen** (verworfen: wie heute ein Paket «erweiterte Personalien»): Verständigung für Klassenlehrperson und Schulverwaltung, Herkunft nur für die Schulverwaltung, Aufenthalt streng; der Import prüft die Schreibrechte je Feldgruppe; die liefernde Stelle sieht in der Erfassung nur selbst Erfasstes, bis die Lieferung abgeschlossen ist (B2b RS7 bis RS9) | BESCHLOSSEN 23.12.2026 (Kachel, #355, Anlass EduKSX-Registry #322); Aufenthaltsbewilligung bestätigt 02.01.2027 (#22, Frage 33); Ausgestaltung **Im Test** |
| DB-E37 | Formular mit Angaben der Gruppe «Herkunft»; Nachtragen der AHV-Nummer | Nationalität aus dem Formular nehmen / **begründete Ausnahme für das Formular als Dokument** | Die Nationalität bleibt im Übertrittsformular (Entscheid gegen die Empfehlung, Kachel zu EduKSX-Registry #322); die Ausnahme gilt nur für das Dokument, mit eigenem Kreis der Lesenden und Protokoll je Kind (B2b RS10). Die Klassenlehrperson trägt eine fehlende AHV-Nummer nach und sieht sie nach dem Speichern nicht mehr (RS11); für die AHV-Nummer abgelöst am 02.01.2027 durch KONZEPT-DATENSCHUTZ-ZH §6b AH4 | BESCHLOSSEN 23.12.2026 (Kachel, #368); Erforderlichkeit der Nationalität bestätigt 02.01.2027 (#22); Ausgestaltung **Im Test** |
| DB-E38 | Löschfristen bei eingeschränkter Bearbeitung (B13 EB6) | **Weg A: Frist läuft weiter, Löschung wartet, Nachfrist 30 Tage, Datum der Überprüfung Pflicht** / Weg B: wie bisher im Text, gelöscht wird auch bei Einschränkung, behalten nur mit Halt | Weg A schützt vor einer Löschung, die sich nicht rückgängig machen lässt, solange etwas strittig ist; die Pflicht zum Datum und die Bestätigung bei jeder Verlängerung verhindern, dass Daten unbefristet bleiben. Weg B ist einfacher und kürzer in der Aufbewahrung, nimmt der Person aber das Mittel der Einschränkung genau dann, wenn die Frist endet | BESCHLOSSEN 24.12.2026 (Kachel «Weg A, mergen», #417); bestätigt 02.01.2027 (#22, Frage 17); Umsetzung **Im Test** (EduKSX-Core #523) |
| DB-E39 | Zwei Stufen der Einschränkung (B13 BV1–BV7) | **einzelne Angabe strittig: nur markieren; Verwendung insgesamt bestritten: ausblenden** / immer ausblenden / immer nur markieren / freie Wahl der Schule | Die Schule kann weiterarbeiten, schwere Fälle bleiben geschützt | BESCHLOSSEN 02.01.2027 (Kacheln, #22); Umsetzung Offen (EduKSX-Core #709) |

Entscheide heissen ab 1.2.1 `DB-E<n>`, damit sie nicht mit den Abschnitten E1–E6 und den Entscheiden des API-Standards
(`API-E<n>`) verwechselt werden.

## Verlauf

- 12.11.2026: Version 1.0 (DB-Entwickler-Guideline, aus dem Glossary) abgenommen (#9).
- 12.11.2026: Version 1.1 nach Architekturreview abgenommen: Aufteilung Plattform/Modul, Mandantentrennung, Datenklassen,
  Löschregister, Identitäten, Datenbankzugänge, PITR/RPO/RTO, Sprachregeln (#11).
- 13.11.2026: Version 1.2 abgenommen – Teil E (Modularität und Zusammenführbarkeit) und B7–B14 (Rechtsrahmen, Auskunft,
  Zweck je Tabelle, Folgenabschätzung, Lesezugriffe, anonymisierte Kopien, Einschränkung, Zusammenlegen) (#20).
- 13.11.2026: Version 1.2.1 redaktionell – Modulschlüssel ins gemeinsame [Modulregister](REGISTER-MODULE.md) verschoben
  und englisch (DB-E11), Entscheide als `DB-E<n>` nummeriert, Core-Tabellen festgehalten (DB-E12).
- 20.11.2026: Version 1.3 abgenommen – A8 deutsche Beschreibungen zu englischen Namen (DB-E13), verbindlich für alle
  EduKSX-Projekte (#65).
- 22.11.2026: Version 1.4 beschlossen – Pflichtspalten (A3a, DB-E14), Fristen der Historie (B9, DB-E15),
  Mehrsprachigkeit präzisiert (D1, DB-E16), gemeinsame Stammdaten (E4, DB-E17) (#73); Sicherung präzisiert (C2, DB-E18, #74).
- 25.11.2026: Version 1.5 beschlossen – Zuordnung der Datenklassen zu den Stufen des Kantons Zürich (B2, DB-E19) und
  «anbieten, dann löschen» (B3, DB-E20) (#78).
- 18.12.2026: Version 1.6 im Test – Merkmal «erhöhter Schutz» und Ausschluss heikler Felder aus Export, Suche und
  Schnittstellen (B2a, B11, DB-E21, DB-E22, #129); Referenzlisten als Tabellen mit Update-Dienst und eigenen Einträgen
  (E4, E4a, DB-E17 neu gefasst, #128). Richtung beschlossen am 28.11.2026 (W3–W5); Abnahme offen.
- 18.12.2026: Entschieden – Referenzlisten liefert `eduksx/core`, jedes Modul installiert sie im eigenen Schema (#128);
  Felder mit Merkmal «erhöhter Schutz» brauchen das eigene Recht `*_protected`, zweiter Faktor Pflicht (#129).
- 18.12.2026: Nachtrag A7a im Test – Löschung im verketteten Protokoll als leere Hülle (DB-E23), Fristen des
  Sicherheitsprotokolls je Kategorie (B9, DB-E15 neu gefasst), abgestimmt auf das Rollenkonzept E40 (#238,
  EduKSX-Core #188).
- 18.12.2026: Nachtrag zu A7a Regel 8 im Test – Einträge zu einem Halt bleiben bis zu dessen Ende und danach
  12 Monate (DB-E25, B9; #250, EduKSX-Core #188).
- 18.12.2026: Nachtrag C2 beschlossen – Dump aus der Anwendung durch den Baustein «Datensicherung» im Core, Zurückspielen
  in ein laufendes System ohne Rückschritt bei Protokoll, Halten und Sperrstand (DB-E24), Fristen der Einzelsnapshots in
  B9 beschlossen (#246, EduKSX-Core #94).
- 18.12.2026: Nachtrag B2b im Test – Sperrvermerke wirken auch ohne Recht (DB-E26); Schnitt der Rechte nach Zweck
  (DB-E27) und Auskunft bei Sperrvermerken (DB-E28) am 18.12.2026 per Kachel entschieden, Auskunft ZU PRÜFEN (#22)
  (#247, EduKSX-Core #211).
- 18.12.2026: Nachtrag B13 – Anzeige und Kennzeichen bei eingeschränkter Bearbeitung (EB1–EB8, DB-E29), entschieden
  per Kachel, im Test (#253).
- 18.12.2026: B13 EB7 – Reihenfolge der Prüfung präzisiert (DB-E30, EduKSX-Core #330), entschieden per Kachel; Umsetzung offen.
- 18.12.2026: B13 EB3, EB7, EB8 – Widerspruch zum Konto nur mit Schreibrecht bereinigt (DB-E31), Problemcode
  `processing_restricted` in snake_case, Datensatz-Referenz nach dem Löschen (DB-E32) und Protokoll des abgewiesenen
  Schreibversuchs (DB-E33); entschieden per Kachel (EduKSX-Core #346).
- 19.12.2026: Nachtrag A7a Regel 10 im Test – eine einzelne Angabe im verketteten Protokoll wird über einen Verweis mit
  Salz geleert (DB-E34), entschieden per Kachel; B13 EB8 verweist darauf (EduKSX-Core #372).
- 20.12.2026: B10 – beide Auslöser der Folgenabschätzung gelten nebeneinander, Datenklasse als Pflichtfeld im
  Steckbrief (#136, #232); E3 – `platform_id` für befristet selbst geführte Stammdaten (#135, #229).
- 22.12.2026: B2a – ein Modul darf einen Grenzfall strenger einstufen; die Klasse gilt dann ganz (DB-E35, SE1 bis SE5,
  entschieden per Kachel, #332; Anlass AHV-Nummer in der Registry).
- 23.12.2026: B2b RS7 bis RS9 – Angaben zu Herkunft und Sprache von Lernenden nach Zweck geschnitten, Import prüft
  Schreibrechte je Feldgruppe, Erfassung der liefernden Stelle als begründete Ausnahme (DB-E36, Kachel, #355).
- 23.12.2026: B2b RS10 und RS11 – Ausnahme für das Übertrittsformular als Dokument, Nachtragen der AHV-Nummer durch die
  Klassenlehrperson ohne Anzeige nach dem Speichern (DB-E37, Kachel, #368).
- 24.12.2026: B13 EB6 – Löschfristen bei eingeschränkter Bearbeitung (DB-E38, Kachel, #417): Frist läuft weiter,
  Löschung wartet, Nachfrist, Datum der Überprüfung Pflicht.
- 28.12.2026: DB-E5, B1 Regel 4 und B5 nach dem Prototyp zu Row-Level Security (beschlossen per Kachel, #34); E4a: Nutzungsbedingungen von
  swisstopo, BFS und Unicode CLDR an der Quelle geprüft (#231).
- 31.12.2026: B2b RS12 (beschlossen per Kachel, #495) – Ausnahme von RS9 für Listen je Schulgemeinde bis zum Abschluss der Lieferung.
- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
- 02.01.2027: B13 – zwei Stufen der Einschränkung: strittige Angabe nur markieren, sonst ausblenden (BV1–BV7, DB-E39, beschlossen per Kachel, #22); nach Ablauf der Löschfrist ganz ausblenden (BV5, Kachel, EduKSX-Core #709).
- 02.01.2027: B2a, B2b RS10 bis RS12, DB-E22 – AHV-Nummer nach KONZEPT-DATENSCHUTZ-ZH §6b (#22).
- 02.01.2027: Stand von B3, B8 und B2b AS1 bis AS6 nach EduKSX-Core 0.21.0 nachgeführt (#520). B3: Die Frist des Papierkorbs ändert nur
  der Betrieb, nicht mehr Super-Admins (Kachel, #520).
