# Stand der Umsetzung

**Stand:** 17.12.2026 (#185). Diese Seite sagt je Konzept in wenigen Zeilen, was davon in den Modul-Repos umgesetzt ist.
Sie ersetzt verstreute Nachträge in den Konzepten: Ein Konzept beschreibt, was gilt; hier steht, wie weit die Umsetzung ist.

**Massgebend** bleibt das jeweilige Repo (`CHANGELOG.md`, `docs/PROJEKTSTAND.md`). Weicht diese Seite davon ab, gilt das
Repo und die Seite wird nachgeführt. «Veröffentlicht» heisst: als Version getaggt; «gemergt» heisst: auf `main`, noch ohne
Version.

**Status je Zeile:** Offen (noch nichts umgesetzt), In Arbeit (teilweise umgesetzt), Im Test (umgesetzt, Prüfung oder
Veröffentlichung steht aus), 🟢 Erledigt (umgesetzt und veröffentlicht).

## 1. Veröffentlichte Versionen

| Repo | Version | Bemerkung | Status |
| --- | --- | --- | --- |
| EduKSX-Core (`eduksx/core`) | 0.8.0 | Registry, Glossary und Ident binden `^0.8` ein | 🟢 Erledigt |
| EduKSX-UI (`@eduksx/ui`) | 0.13.0 | in Registry und Glossary eingebunden | 🟢 Erledigt |
| EduKSX-Ident | 0.1.0 | Brücke zu Zitadel; aktives Vorhaben, siehe §3 | 🟢 Erledigt |
| EduKSX-Glossary | 0.23.0-beta.2 | Vorabversion | Im Test |
| EduKSX-Registry | 0.4.0 | Start im Januar 2027 | 🟢 Erledigt |
| EduKSX-Connectors | 0.1.0 | Python/FastAPI, kein Modulschlüssel | 🟢 Erledigt |
| MarKusSX-Operation | 0.3.0 | Quelle für alles zum Betrieb | 🟢 Erledigt |
| my-github-blueprint | 0.13.0 | Stand in den Repos unterschiedlich (0.10.0 bis 0.13.0) | In Arbeit |

Dieselben Versionen stehen in [REGISTER-MODULE.md](REGISTER-MODULE.md) und [MODULE-UEBERSICHT.md](MODULE-UEBERSICHT.md).

## 2. Plattform: Schnittstellen S1–S8

Konzept: [KONZEPT-PLATTFORM.md](KONZEPT-PLATTFORM.md).

| Schnittstelle | Stand | Status |
| --- | --- | --- |
| S1 Anmeldung (OIDC) | Ident liefert die Claims `eduksx_orgs` und `eduksx_roles`; OIDC-Client und JWT-Prüfung im Core fehlen | In Arbeit |
| S2 Dienst-Token | Servicekonten mit modul-eigenen Tokens veröffentlicht (Core 0.5.0); Token-Wechsel gemergt (Core #163); JWT über JWKS folgt mit Ident | In Arbeit |
| S3 Konten in isolierte Instanzen | nichts umgesetzt; [Plan](PLAN-S3-S6-S7-2026-12.md) §1: Anlage beim ersten Login, SCIM zurückgestellt | Offen |
| S4 Ereignisse | Empfang, Signatur und CloudEvent veröffentlicht (Core 0.2.0); Absender-Pflicht gemergt (Core #158); Versand aus Ident gebaut (Stand 28.12.2026) | In Arbeit |
| S5 Steckbrief, `/health`, `/metrics` | Steckbrief und `/health` veröffentlicht (Core 0.2.0); `/metrics` gemergt (Core #161) | Im Test |
| S6 Heartbeat und Aufträge | nur Schema in `spec/`; Glossary hat einen eigenen Update-Dienst; [Plan](PLAN-S3-S6-S7-2026-12.md) §2 | Offen |
| S7 Modulwechsel und Navigation | nichts umgesetzt; [Plan](PLAN-S3-S6-S7-2026-12.md) §3 | Offen |
| S8 Daten-APIs | je Modul: Glossary, Registry und Ident mit OpenAPI-Vertrag; kein gemeinsamer Baustein im Core | In Arbeit |

**Betrieb:** Server, Werkzeuge, Zugang, Sicherung und Überwachung beschreibt nur MarKusSX-Operation
(`docs/KONZEPT-PLATTFORM.md` und `docs/PROJEKTSTAND.md` dort). Dieses Repo nennt Anforderungen, keine Werkzeuge
(Plattform §7.3a).

## 3. Übrige Konzepte

| Konzept | Stand | Status |
| --- | --- | --- |
| [Core](KONZEPT-CORE.md) | veröffentlicht bis 0.8.0 (HTTP-Basis, Listen, Historie, E-Mail-Versand, Servicekonten, Protokolle). Offen ist der Teil nach dem PoC: OIDC-Client, JWT-Prüfung, Standardtabellen | In Arbeit |
| [Ident](KONZEPT-IDENT.md) | **Aktives Vorhaben, wird hochgezogen** (Entscheid 17.12.2026). Brücke 0.1.0 veröffentlicht (Organisationen, Konten, Claims, Aktionen für Zitadel). PoC #36: P2–P5, P7–P9 bestanden bzw. festgehalten; Admin-MFA (P1) auf test erzwungen; offen echter Edulog-Anschluss (P10). Zitadel bleibt, mit Auflagen Z1–Z6 ([Vergleich](VERGLEICH-IDENT-2026-12.md), Entscheid 17.12.2026) | In Arbeit |
| [Anmeldung](KONZEPT-ANMELDUNG.md) | Stufe 1 im Core veröffentlicht (TOTP, Wiederherstellungscodes, Passwortregeln, Sitzung: 0.4.0; Step-up: 0.5.0). Glossary und Registry melden noch selbst an; Umstellung auf Ident offen | In Arbeit |
| [Rollen](KONZEPT-ROLLEN.md) | Massgebend ist das Rollenkonzept im Core (`docs/KONZEPT-ROLLEN.md` dort, Version 1.6, #195). Umgesetzt ist das alte Modell (Core 0.4.0); vom neuen Konzept noch kein Code (Etappe 2a: Core #148) | Offen |
| [Protokollierung](KONZEPT-PROTOKOLLIERUNG.md) | Core: JSON-Protokolle, Maskierung, `traceparent`, befristetes Debug (0.3.0), Sicherheits- und Mail-Protokoll. Ablage der Protokolle im Betrieb: siehe Operation | 🟢 Erledigt |
| [Datenschutz Kanton Zürich](KONZEPT-DATENSCHUTZ-ZH.md) | Core: Codelisten, Pflichtspalten, Archivangebot «anbieten, dann löschen» (0.6.0). Prüfung durch eine Fachperson offen (#22). Cloudflare: gilt als datenschutzkonform, erneute Prüfung später; DZ3 an den Betrieb angeglichen (§4 dort) | In Arbeit |
| [DB-Standard](KONZEPT-DB-GUIDELINE.md) | Core und Registry prüfen in der CI gegen PostgreSQL 18. Registry: PostgreSQL für den Betrieb gemergt (Registry #333), Umzug von SQLite als Befehl (Registry #368). Glossary bleibt auf SQLite (ST7). Wiederherstellung auf einen Zeitpunkt: Operation #173 | In Arbeit |
| [API-Standard](KONZEPT-API-GUIDELINE.md) | OpenAPI-Vertrag in Glossary, Registry und Ident; Regelsatz und Konformitätstest im Core. Connectors: Vertrag als Schema (`spec/v1/connector.schema.json`, #188), Angleichung der Pfade offen (Connectors #250) | In Arbeit |
| [Design](KONZEPT-DESIGN.md) | `@eduksx/ui` 0.13.0 in Registry und Glossary. axe-core läuft im Endtest (QZ5) | In Arbeit |
| [Stack](KONZEPT-STACK.md) | Core, Ident, Registry und Glossary auf PHP 8.5 und Laravel 13 (ST2). Connectors: Python ab 3.12 (Ausnahmeregister API D8). Node 26 und PostgreSQL 18 je Modul hier nicht geprüft (#83) | In Arbeit |
| [Qualität](KONZEPT-QUALITAET.md) | `composer ci:check` in Core, Ident, Registry und Glossary (PHPStan Stufe 8, Abdeckung 80 %). Prüfstufen QZ5 beschlossen (#193); Endtest im Browser je Modul und Messung im Betrieb offen | In Arbeit |
| [Modulvorlage](KONZEPT-MODULVORLAGE.md) | Grundgerüst als Befehl `eduksx:module-init` im Core. Blueprint in den Repos unterschiedlich weit; Probe-Modul von Hand bestanden, Lauf in der CI offen (#37) | In Arbeit |
| [Leitstand](KONZEPT-LEITSTAND.md) | kein Modul `ops`; die Lagekarte in Operation deckt den Zustand der Server ab | Offen |
| [Selbst-Hosting](KONZEPT-SELBSTHOSTING.md) | Glossary bringt einen eigenen Update-Dienst mit Rücksprung und Sicherung ausser Haus mit; EduKSX-Suite: Installer, Update-Dienst und VM-Vorlage gebaut, Probe in der CI grün; Laienprobe und Update zwischen echten Versionen offen (#51) | In Arbeit |
| [Plugins](KONZEPT-PLUGINS.md) | Glossary: Steckbrief mit `ui` und Web-Komponenten gebaut; einheitliche Suche (P10), Kacheln und gemeinsame Suche im Intranet offen | In Arbeit |
| [Notfall](KONZEPT-NOTFALL.md) | Operation: Notfall-Export der Geheimnisse; Notfallübung geplant (Operation #85). Löschregister mit eigener Ablage nicht umgesetzt | In Arbeit |

## 4. Pflege

- Nachgeführt wird diese Seite, wenn ein Modul eine Version veröffentlicht oder ein Konzept beschlossen wird.
- Neue Nachträge zum Umsetzungsstand kommen hierher, nicht in die Konzepte. Bestehende Nachträge in den Konzepten bleiben
  als Verlauf stehen.
