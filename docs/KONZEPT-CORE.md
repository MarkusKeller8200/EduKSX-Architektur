# Konzept: Gemeinsame Bibliothek `eduksx/core` (#27)

Stand: 13.11.2026 (Meilenstein 0.2.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** – abgenommen am
13.11.2026 (#27); umgesetzt wird erst nach Freigabe des Folge-Issues im Repo EduKSX-Core.

Konkretisiert [Plattform 4.3](KONZEPT-PLATTFORM.md), [DB-Standard](KONZEPT-DB-GUIDELINE.md) (E5, DB-E12) und
[API-Standard G3](KONZEPT-API-GUIDELINE.md). Modulschlüssel `core` laut [Modulregister](REGISTER-MODULE.md).

**Verbindlichkeit:** Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md). Umgesetzt wird erst, was als Issue mit
`_1 bereit` freigegeben ist.

## 1. Ziel

Was jedes Modul gleich macht, baut kein Modul selbst. `eduksx/core` bündelt diese Bausteine als PHP-Paket, damit
Glossary, Intranet und alle weiteren Module dieselben Regeln mit demselben Code einhalten und die Konformitätstests
der Standards überhaupt laufen können.

Grundsatz (API G3, BESCHLOSSEN): **nichts auf Vorrat.** Ein Baustein kommt erst in Core, wenn mindestens ein Modul ihn
braucht und er im Glossary oder Intranet schon erprobt ist. Core 0.1 wird **herausgelöst, nicht neu erfunden**.

**Nichtziele:**
- kein Dienst, keine eigene Datenbank, keine eigene Oberfläche (Plattform 4.3, DB-E12). Präzisiert 18.12.2026
  (BESCHLOSSEN, #246): Core liefert Standardtabellen im Schema des Moduls (C1) und einzelne Seiten der Verwaltung, die
  das Modul einschaltet und in seine Oberfläche einbindet (z. B. Mail, Rechteverwaltung, Sicherungen); eine eigene
  Anwendung oder Navigation liefert Core nicht. Welche Seiten das sind: [KONZEPT-ADMINSEITEN.md](KONZEPT-ADMINSEITEN.md) (#499)
- keine Stammdaten von Personen oder Organisationen (gehören Ident)
- kein Fachcode eines Moduls; keine Konfiguration einzelner Kunden

## 2. Ablauf

So arbeitet ein Modul mit Core:

1. `composer require eduksx/core` – der Service-Provider registriert sich selbst (Laravel Package Discovery).
2. Das Modul setzt seinen Schlüssel aus dem Register: `EDUKSX_MODULE=glossary`. Daraus leitet Core Präfixe für
   Fehlertypen, Tokens, Ereignisse und MCP-Werkzeuge ab.
3. Migrationen nutzen die Helfer (`StrictSchema`), Controller die Antwort-Bausteine (Fehler, Cursor, ETag).
4. In der CI läuft der Konformitätstest aus Core (Trait `EduKSX\Core\Testing\AssertsConformance` in einem Test des Moduls) und der Spectral-Regelsatz
   gegen die OpenAPI-Beschreibung des Moduls.
5. Ein neues Core-Release wird per Dependabot vorgeschlagen; Minor-Versionen sind abwärtskompatibel (SemVer).

## 3. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
|---|---|---|---|---|
| C1 | Bibliothek oder Dienst? | Bibliothek / Dienst | Bibliothek mit Standardtabellen je Modul-Schema | BESCHLOSSEN 13.11.2026 (DB-E12) |
| C2 | Wo entsteht Core? | eigenes Repo / im Glossary | eigenes Repo **EduKSX-Core** | BESCHLOSSEN 13.11.2026 |
| C3 | Lizenz | MIT / intern / AGPL | **MIT** (Bibliotheken MIT, Module AGPL – Plattform §9.7) | BESCHLOSSEN 13.11.2026 |
| C4 | Unterstützte Versionen 0.1 | nur aktuell / auch ältere | **PHP 8.4, Laravel 13** | BESCHLOSSEN 13.11.2026 |
| C5 | Verteilung | Packagist / GitHub als Composer-Repository | Packagist (öffentlich, MIT; kein Token in den Modulen nötig) | BESCHLOSSEN 13.11.2026 |
| C6 | Namensraum | `EduKSX\Core\…` / `Eduksx\Core\…` | `EduKSX\Core\…`, Paket `eduksx/core` | BESCHLOSSEN 13.11.2026 |
| C7 | Standardtabellen (Personenreferenz, Organisationen, Mitgliedschaften) | in 0.1 / mit Ident in 0.2 | **mit Ident (Core 0.3)**, wie Fahrplan 4.1a – ihre Spalten (`issuer`, `subject`, `platform_id`) hängen vom PoC #36 ab | BESCHLOSSEN 13.11.2026, angeglichen 22.11.2026 (W4) |
| C8 | Module, die Core-Tabellen schon haben (Glossary) | neu anlegen / übernehmen | Übernahme-Migration prüft Spalten, Typen und CHECKs und passt nur Abweichungen an | BESCHLOSSEN 13.11.2026 |
| C9 | Bindung an die Standards | lose / fest | Core erklärt in `composer.json` (`extra.eduksx.standards`) die Versionen, die es umsetzt (0.1: DB 1.2.1, API 1.1.1); neue Standard-Version → neue Core-Minor | BESCHLOSSEN 13.11.2026 |
| C10 | Gemeinsame Oberfläche (npm-Paket mit React-Komponenten) | jetzt / später | eigenes Paket `@eduksx/ui` im **eigenen Repo EduKSX-UI**; Bedingung «zweites Modul mit React» ist erfüllt (Glossary, Intranet) → Start mit 0.4.0 nach [KONZEPT-DESIGN.md](KONZEPT-DESIGN.md) | BESCHLOSSEN 13.11.2026, präzisiert 22.11.2026 (#75) |
| C11 | Schemas der Plattform-Schnittstellen (S1, S4–S6) | in Core / im Architektur-Repo | Quelle ist `spec/` in EduKSX-Architektur ([spec/README.md](../spec/README.md)); Core übernimmt die Dateien je Release unverändert und prüft Module dagegen | BESCHLOSSEN 13.11.2026 (#3) |
| C12 | Baustein für KI-Aufrufe (4.3a) | alle vier Teile / nur Abruf und Filter / je Modul eigener Code | **alle vier Teile als Zusatz**, nicht als Teil des Kerns; EduKSX-AI übernimmt nur den sicheren Abruf | BESCHLOSSEN 29.12.2026 (Chat, #490) |

## 4. Umsetzung

### 4.1 Umfang Core 0.1

Reihenfolge nach API G3 (Basis → Listen → Prüfungen). Quelle = heutiger Ort im Glossary.

| Gruppe | Baustein | Quelle im Glossary | Regel |
|---|---|---|---|
| HTTP-Basis | Fehler als `application/problem+json`, Typ-URL mit Modulschlüssel | `bootstrap/app.php` (Fehlerbehandlung) | API A6 |
| | `X-Request-Id` annehmen oder erzeugen, in Antwort und Protokoll | neu (heute nur gelesen in `app/Data/DataChanges.php`) | API C7 |
| | Sicherheitskopfzeilen | `app/Http/Middleware/SecurityHeaders.php` | API C6, Plattform §6 |
| | Abruflimit `api` (Standard 120/Min., konfigurierbar) | `app/Providers/AppServiceProvider.php` | API C5 |
| | CORS-Voreinstellung für öffentliche Lese-APIs | `config/cors.php` | API C6 |
| DB-Basis | `StrictSchema` (STRICT, CHECK, Fremdschlüssel; SQLite und PostgreSQL) | `app/Database/StrictSchema.php` | DB A4, A6 |
| | Trait für `lock_version` (optimistisches Sperren) | Modelle `Term`, `Category`, `Organization` | DB A6, API B2 |
| Listen | Cursor-Pagination (`next_cursor`, `has_more`) | `GlossaryApiController` (Feed `changes`) | API A5 |
| | Starker ETag mit `If-None-Match`/`If-Match`, 304/412 | `GlossaryApiController` | API B2, B5 |
| Prüfungen | Spectral-Regelsatz `eduksx` (zuerst als Warnung) | neu | API D3 |
| | Konformitätstest: Tabellen- und Spaltennamen englisch, STRICT/CHECK, Index auf Fremdschlüsseln, Präfixe mit Modulschlüssel | neu | DB E5, API D8 |

**Nicht in 0.1** (kommt, sobald ein Modul es braucht): siehe Fahrplan 4.1a; ausserdem Anonymisierung, Export,
Idempotenz-Speicher, HTTP-Client mit SSRF-Schutz, Werkzeug SQLite → PostgreSQL (DB E6).

### 4.1a Fahrplan nach 0.1 (BESCHLOSSEN 13.11.2026)

Core 0.1.0 ist veröffentlicht (Repo EduKSX-Core). Weiter ohne auf Ident zu warten:

| Version | Bausteine | Abnehmer | Grundlage |
|---|---|---|---|
| **0.2** | Steckbrief `/.well-known/eduksx-module.json` und `/health` aus `config/eduksx.php` | Glossary #189 | S5, [module-manifest](../spec/v1/module-manifest.schema.json), [health](../spec/v1/health.schema.json) |
| | Empfang von S4-Ereignissen: Signatur `t=…,v1=…` prüfen (300 s, konstante Zeit, mehrere `v1`), Idempotenz über Ereignis-ID, Weitergabe als Laravel-Event | Glossary #187 | S4, SP6, [event](../spec/v1/event.schema.json) |
| | Historie `data_changes` mit Datenklassen (heute im Glossary `app/Data/DataChanges.php`, `DataClasses.php`) | Glossary | DB A7, B2 |
| | Schemas aus `spec/` unverändert ausliefern; Konformitätstest prüft den Steckbrief | alle Module | C11 |
| **0.3** (nach PoC #36) | OIDC-Client und Abmelden, JWT-/Scope-Prüfung (S2), Standardtabellen (C7) | Glossary #185, #186, #188 | S1, S2, Ident |
| später | RLS-Baustein (beschlossen am 28.12.2026, #34, Muster in `poc/rls/`), DPoP-Prüfung (sobald Ident DPoP anbietet, #35) | zentrale Module | DB-E5, API C1 |
| nach Freigabe der Issues | Baustein «Datensicherung» nach [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md): Liste, verschlüsselter Dump, Wiederherstellen per Befehl, Download mit zweitem Faktor; je Modul einstellbar (Quelle: Glossary; Auftrag 18.12.2026) | Glossary, Registry | DB B3, C2 |
| nächste Minor | Baustein «Anmeldung» nach [KONZEPT-ANMELDUNG.md](KONZEPT-ANMELDUNG.md): lokale Konten, TOTP, Passkeys, Notfallkonten, Modusschalter, OIDC für Ident/Entra/Google (Quelle: Glossary) | alle Module | Plattform S1 (geändert 22.11.2026) |
| **0.20** | Baustein «KI-Aufrufe» nach 4.3a: sicherer Abruf (eigener Bereich `Fetch`), Filter für Personenangaben, Modellaufruf, Umgang mit fremdem Text (Quelle: Glossary, Codex, EduKSX-AI) | Glossary, danach Codex; EduKSX-AI nur den Abruf | API G3, KW11 |

### 4.2 Herauslöse-Plan

1. **Repo anlegen** (Projektverantwortliche:r): `EduKSX-Core`, MIT, mit my-github-blueprint (CI, Releases, Dependabot).
2. **Bausteine übernehmen:** Code aus dem Glossary mit seinen Tests nach `EduKSX\Core\…`; Glossary-Bezüge entfernen,
   Modulschlüssel aus der Konfiguration. Tests laufen gegen SQLite **und** PostgreSQL.
3. **Core 0.1.0 veröffentlichen** (nach Freigabe).
4. **Glossary stellt um** (Issue im Glossary, verknüpft mit Glossary #193): eigene Klassen durch Core ersetzen,
   Verhalten unverändert (gleiche API-Antworten, bestehende Tests grün).
5. **Intranet stellt um** (zweiter Abnehmer): `problem+json` statt `{"message": …}` und Cursor statt `limit/offset`
   (Abweichungen laut API-Standard). Was das Intranet anders braucht, fliesst als Verbesserung in Core zurück.

Erst wenn beide Module Core 0.1 nutzen, gilt ein Baustein als bewährt; Ausnahmen nur über das Ausnahmeregister (API D8).

### 4.3 Sicherheit und Datenschutz

- Core verarbeitet keine Personendaten selbst; Protokolle maskieren nach Datenklasse (API C7). Ausnahme seit
  18.12.2026 (#270): Die Bausteine der Anmeldung führen eigene Tabellen mit Personendaten (Passkeys, offene
  Einladungen und Registrierungen) nach [KONZEPT-ANMELDUNG.md](KONZEPT-ANMELDUNG.md) §3a und §3b.
- Abhängigkeiten von Core sind minimal (nur Laravel); jede neue Abhängigkeit mit Lizenz- und Pflegeprüfung.
- Geprüft am 18.12.2026 (#270, Entscheid AN7 in [KONZEPT-ANMELDUNG.md](KONZEPT-ANMELDUNG.md)): Für Passkeys nutzt Core
  `web-auth/webauthn-lib` (MIT, ab 5.3.18, aktiv gepflegt, alle bekannten Sicherheitsmeldungen ab dieser Version behoben)
  als **optionale** Abhängigkeit: nur Module, die Passkeys einschalten, installieren sie. Sie zieht rund 30 Pakete nach;
  darum bleibt sie hinter einer eigenen Schnittstelle des Core, ohne Attestation und ohne Netzwerkzugriff. Verworfen:
  `lbuchs/webauthn` (seit Juli 2024 kein Release), `laravel/passkeys` und `spatie/laravel-passkeys` (binden an ein
  eigenes Kontomodell), `laragear/webauthn` (archiviert). Vor dem Bau zu belegen: Lauf unter PHP 8.5. Status: 🟢 Erledigt (EduKSX-Core #351, 0.9.0).
- Sicherheitslücken in Core betreffen alle Module: eigenes `SECURITY.md`, Patch-Releases ohne Wartezeit.
- **Text aus PDF:** Der Core liest Text aus PDF (EduKSX-Core #650, 0.22.0). Die Texterkennung für eingescannte PDF ist ab Werk aus und läuft
  nur auf dem eigenen Server; Bilder der Seiten liegen nie auf der Platte, das Protokoll nennt keine Inhalte. 🟢 Erledigt (EduKSX-Core #687,
  0.23.0).

### 4.3a Baustein «KI-Aufrufe» (BESCHLOSSEN 29.12.2026, C12, #490)

Glossary und Codex rufen KI-Modelle heute mit je eigenem Code auf; der Filter für Personenangaben ist in beiden gleich.
Core übernimmt die gemeinsame Technik, herausgelöst aus dem bestehenden Code:

| Teil | Aufgabe | Quelle | Regel |
|---|---|---|---|
| Sicherer Abruf | nur öffentliche Adressen, geprüft auch nach jeder Weiterleitung; Grenzen für Grösse und Zeit; interne Hosts nur über eine ausdrückliche Liste | EduKSX-AI `UrlGuard`, Core `SmtpHost` | API G3 |
| Filter für Personenangaben | E-Mail, Telefon, AHV-Nummer, Anrede oder Funktion mit Name; ein Hinweis, keine Garantie | Glossary `PersonalHints`, Codex `Personenangaben` | KW11 g |
| Modellaufruf | Claude und OpenAI-kompatible Anbieter, festes Antwortformat, einheitliche Fehler, Grenze je Aufruf | Codex `Anbieter`, Glossary `AiResearcher` | KW11 b, c, f |
| Fremder Text | Abgrenzung im Prompt, Prüfung wörtlicher Zitate gegen die Quelle | Glossary `AiResearcher`, `AiAnswer` | KW11 a, c, d |

- **Stand im Core (01.01.2027, #519):** gebaut in 0.20.0, Status Im Test. Der sichere Abruf ist ein eigener Bereich `Fetch`
  (`Fetch\SafeFetch`, EduKSX-Core #652), den auch Module ohne KI nutzen, z. B. Ident. Filter, Modellaufruf und fremder Text
  liegen im Bereich `Ai` (EduKSX-Core #576).
- **Zusatz:** Ohne Einrichtung im Modul geschieht nichts; keine Routen, Tabellen oder Zeitpläne.
- **Abhängigkeit:** `anthropic-ai/sdk` ist optional wie das Paket für Passkeys. Lizenz und Pflege geprüft am 01.01.2027: Apache-2.0, regelmässige Releases (EduKSX-Core #576).
- **Schlüssel und Protokoll:** Core speichert keine Schlüssel, das Modul übergibt sie je Aufruf. Prompts, Antworten und
  Schlüssel stehen nie im Protokoll (KW11 h).
- **Treffer im Filter** (VORSCHLAG 31.12.2026, mit dem Merge bestätigt): Der Aufruf unterbleibt; das Modul kann das nicht
  abschalten. Ohne Treffer bleibt das Modul verantwortlich. Fehlertexte des Anbieters werden nicht protokolliert, weil sie
  den Prompt enthalten können. Ohne die Angaben nach KW17 lässt sich kein Anbieter einschalten.
- **Im Modul bleiben:** Prompts, Antwortschema, Auswahl der Daten, Moderation und Kennzeichnung (KW11 e), Grenzen je Lauf.
- **EduKSX-AI** behält Gateway, Schutzstufen und Auswahl der Anbieter (Ausnahme `ai`, API D8).
- **Nicht entschieden:** welche Anbieter ein Modul zulassen darf. Das regeln KW17 und die Entscheide je Modul.

### 4.4 Tests

- Einheitstests je Baustein; Konformitätstest an einem Beispielmodul in Core selbst.
- Matrix PHP 8.4 × SQLite/PostgreSQL in der CI.
- Glossary und Intranet behalten ihre API-Tests; sie belegen, dass die Umstellung nichts verändert.

## 5. Issues

| Issue | Inhalt | Status |
|---|---|---|
| #27 | Dieses Konzept | abgenommen 13.11.2026 |
| EduKSX-Core #2–#6, #11 | Grundgerüst und Bausteine 0.1 nach 4.1/4.2 | veröffentlicht als 0.1.0 und 0.1.1 |
| EduKSX-Core #13–#16 | Fahrplan 0.2 (4.1a) | umgesetzt in EduKSX-Core PR #18, veröffentlicht als 0.2.0 |
| #490 | Entscheid C12, Baustein «KI-Aufrufe» | beschlossen 29.12.2026 |
| EduKSX-Core #576 | Baustein «KI-Aufrufe» umsetzen | Im Test (EduKSX-Core #576 und #652, 0.20.0) |
| Glossary #957, Codex #117, EduKSX-AI #50 | Baustein übernehmen | `triage` |
| Glossary #193 | Bausteine abgrenzen – wird zur Umstellung auf Core 0.1 | `triage` |

## 6. Verlauf

- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
- 01.01.2027: Stand von 4.1 und 4.3a an Core 0.20.0 angeglichen: sicherer Abruf als eigener Bereich `Fetch`, Lizenz und Pflege von `anthropic-ai/sdk` geprüft; Regeln unverändert (#519).
- 01.01.2027: Feste Core-Version im Einbindungs-Befehl entfernt (#515).
- 29.12.2026: C12 und 4.3a, Baustein «KI-Aufrufe» als Zusatz (#490, beschlossen im Chat).
- 18.12.2026: Baustein «Datensicherung» im Fahrplan (4.1a), Nichtziel «keine eigene Oberfläche» präzisiert (#246,
  beschlossen).
- 13.11.2026: Abgenommen; C5–C10 im Chat beschlossen, C11 (Schemas in `spec/`) aus #3 beschlossen.
- 13.11.2026: Entwurf angelegt; C1–C4 im Chat entschieden.
