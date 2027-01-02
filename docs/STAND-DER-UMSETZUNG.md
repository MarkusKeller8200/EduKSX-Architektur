# Stand der Umsetzung

**Stand:** 01.01.2027 (#522, Ident #524). Diese Seite sagt je Konzept in wenigen Zeilen, was davon in den Modul-Repos umgesetzt ist.
Sie ersetzt verstreute Nachträge in den Konzepten: Ein Konzept beschreibt, was gilt; hier steht, wie weit die Umsetzung ist.

**Massgebend** bleibt das jeweilige Repo (`CHANGELOG.md`, `docs/PROJEKTSTAND.md`). Weicht diese Seite davon ab, gilt das
Repo und die Seite wird nachgeführt. «Veröffentlicht» heisst: als Version getaggt; «gemergt» heisst: auf `main`, noch ohne
Version.

**Status je Zeile:** Offen (noch nichts umgesetzt), In Arbeit (teilweise umgesetzt), Im Test (umgesetzt, Prüfung oder
Veröffentlichung steht aus), 🟢 Erledigt (umgesetzt und veröffentlicht).

**Nicht geprüft:** EduKSX-Suite und das Repository my-github-blueprint waren nicht erreichbar. Angaben zu
ihnen sind so bezeichnet. Laufende Instanzen wurden nicht geprüft.

## 1. Veröffentlichte Versionen

| Repo | Version | Bemerkung | Status |
| --- | --- | --- | --- |
| EduKSX-Core (`eduksx/core`) | 0.20.0 | weitere Bausteine sind gemergt, noch ohne Version | 🟢 Erledigt |
| EduKSX-UI (`@eduksx/ui`) | 0.20.0 | auf GitHub veröffentlicht, auf npm am 02.01.2027 noch 0.19.0; Registry und Glossary binden `^0.18.0` ein | 🟢 Erledigt |
| EduKSX-Ident | 0.4.0 | Brücke zu Zitadel; 0.5.0-beta.2 für test. Ausrollen erst nach den Belegen in EduKSX-Ident #218 | 🟢 Erledigt |
| EduKSX-Glossary | 0.25.0 | `eduksx/core` 0.13.0, `@eduksx/ui` `^0.18.0` | 🟢 Erledigt |
| EduKSX-Registry | 0.10.0 | `eduksx/core` 0.13.0, `@eduksx/ui` `^0.18.0` | 🟢 Erledigt |
| EduKSX-Connectors | 0.2.0 | Python/FastAPI, kein Modulschlüssel; weitere Änderungen gemergt | 🟢 Erledigt |
| EduKSX-Suite | nicht geprüft | Installer und Update-Dienst | Offen |
| MarKusSX-Operation | 0.5.0 | Quelle für alles zum Betrieb | 🟢 Erledigt |
| my-github-blueprint | 0.17.0 in den geprüften Repos | Core, UI, Registry, Glossary, Connectors, Operation und Architektur (`.github/blueprint/VERSION`) | 🟢 Erledigt |

**Lücke:** Registry und Glossary stehen auf `eduksx/core` 0.13.0. Was der Core seit 0.14.0 liefert, ist dort noch nicht
übernommen.

## 2. Plattform: Schnittstellen S1–S8

Konzept: [KONZEPT-PLATTFORM.md](KONZEPT-PLATTFORM.md).

| Schnittstelle | Stand | Status |
| --- | --- | --- |
| S1 Anmeldung (OIDC) | Core: Anmeldung über OIDC mit Prüfung über JWKS und Abmeldung vom Anbieter (ab 0.9.0). Glossary und Registry: Anmeldung und Rollen aus Ident als Schalter, ab Werk aus | In Arbeit |
| S2 Dienst-Token | Core: Servicekonten mit eigenen Tokens (ab 0.5.0). Glossary nimmt Dienst-Token aus Ident an. Registry: nicht belegt | In Arbeit |
| S3 Konten in isolierte Instanzen | Anlage beim ersten Login über Ident im Glossary gebaut; SCIM zurückgestellt ([Plan](PLAN-S3-S6-S7-2026-12.md) §1) | In Arbeit |
| S4 Ereignisse | Core: Empfang (0.2.0) und Senden (0.19.0). Glossary verarbeitet Ereignisse aus Ident. Versand aus Ident gebaut (0.4.0) | In Arbeit |
| S5 Steckbrief, `/health`, `/metrics` | im Core veröffentlicht; Registry und Glossary liefern den Steckbrief | 🟢 Erledigt |
| S6 Heartbeat und Aufträge | im Core kein Baustein; Glossary hat einen eigenen Update-Dienst ([Plan](PLAN-S3-S6-S7-2026-12.md) §2) | Offen |
| S7 Modulwechsel und Navigation | Core: Modulliste für die Kopfzeile, Stufen 1 und 2 (0.15.0). Module noch ohne diesen Stand | In Arbeit |
| S8 Daten-APIs | je Modul: Registry und Glossary mit OpenAPI-Vertrag; Ident mit OpenAPI-Vertrag (0.2.0) | In Arbeit |

**Betrieb:** Server, Werkzeuge, Zugang, Sicherung und Überwachung beschreibt nur MarKusSX-Operation
(`docs/KONZEPT-PLATTFORM.md` und `docs/PROJEKTSTAND.md` dort). Dieses Repo nennt Anforderungen, keine Werkzeuge
(Plattform §7.3a).

## 3. Übrige Konzepte

«Core» nennt die Version, ab der ein Baustein veröffentlicht ist. Für die Module gilt die Lücke aus §1.

| Konzept | Stand | Status |
| --- | --- | --- |
| [Core](KONZEPT-CORE.md) | veröffentlicht bis 0.20.0, darunter HTTP-Basis, Anmeldung, Rechte, Protokolle, Datensicherung, Löschregister (0.9.0), Trennung der Organisationen (0.15.0), Seiten für Administration (0.16.0), Testmatrix (0.17.0), sicherer Abruf und KI-Aufrufe (0.20.0) | In Arbeit |
| [Ident](KONZEPT-IDENT.md) | Rollen, Dienste, Freigabe und Überprüfung gebaut (0.4.0). Portal und Einladungen gebaut, ab Werk aus, Beleg offen (EduKSX-Ident #191). Übertritt und Rollen im Modul in 0.5.0-beta.2. Schulkonten von Google und Microsoft und der Anschluss an Edulog sind offen (#36) | In Arbeit |
| [Anmeldung](KONZEPT-ANMELDUNG.md) | Core: lokale Anmeldung, Passkeys und Notfallkonten (0.9.0), Rückweg bei dauerhaftem Ausfall von Ident (0.17.0). Module: Ident wahlweise, ab Werk aus | In Arbeit |
| [Rollen](KONZEPT-ROLLEN.md) | Rollenmodell im Core (ab 0.9.0; massgebend ist `docs/KONZEPT-ROLLEN.md` dort). Registry: übernommen hinter dem Schalter `REGISTRY_ACCESS_CORE`, ab Werk aus (0.6.0). Glossary: Benutzerverwaltung nach den Regeln des Core | In Arbeit |
| [Bestandsabgleich](KONZEPT-BESTANDSABGLEICH.md) | Core (0.11.0) und Registry gebaut; Gegenseite in Ident gebaut (0.4.0) | Im Test |
| [Administrationsseiten](KONZEPT-ADMINSEITEN.md) | Core (0.16.0) und UI (0.19.0) gebaut; Übernahme in den Modulen offen | In Arbeit |
| [Protokollierung](KONZEPT-PROTOKOLLIERUNG.md) | Core: Protokolle, Maskierung, befristetes Debug, Sicherheits- und Mail-Protokoll; Anzeige geschützter Werte (0.16.0), in den Modulen offen | In Arbeit |
| [Datenschutz Kanton Zürich](KONZEPT-DATENSCHUTZ-ZH.md) | Core: Codelisten, Pflichtspalten, Archivangebot. Regeln intern geprüft (#22), Teilfragen beantwortet (#544) | In Arbeit |
| [DB-Standard](KONZEPT-DB-GUIDELINE.md) | Core, Registry und Glossary prüfen in der CI gegen PostgreSQL 18. Row-Level Security im Core (0.15.0), in den Modulen offen | In Arbeit |
| [Datensicherung](KONZEPT-DATENSICHERUNG.md) | Baustein im Core (0.9.0), in Registry und Glossary eingebunden. Wiederherstellungstests: Betrieb | Im Test |
| [API-Standard](KONZEPT-API-GUIDELINE.md) | OpenAPI-Vertrag in Registry und Glossary; Regelsatz und Konformitätstest im Core. Externer Penetrationstest offen (#285) | In Arbeit |
| [Design](KONZEPT-DESIGN.md) | `@eduksx/ui` 0.20.0 veröffentlicht (npm am 02.01.2027 noch 0.19.0), Module auf `^0.18.0` | In Arbeit |
| [Stack](KONZEPT-STACK.md) | Core, Registry und Glossary: PHP 8.5 und Laravel 13; Registry und Glossary: Node 26, PostgreSQL 18 in der CI. Connectors: Python 3.12 und 3.13. Ident: PHP 8.5 und Laravel 13 | In Arbeit |
| [Qualität](KONZEPT-QUALITAET.md) | `composer ci:check` in Core, Registry und Glossary. Endtest in Glossary und Registry gebaut. Testmatrix je Route (Core 0.17.0) in den Modulen offen | In Arbeit |
| [Modulvorlage](KONZEPT-MODULVORLAGE.md) | Grundgerüst als Befehl `eduksx:module-init` im Core; Probe-Modul abgeschlossen (#37) | 🟢 Erledigt |
| [KI-Werkzeuge](KONZEPT-KI-WERKZEUGE.md) | Baustein «KI-Aufrufe» im Core (0.20.0), in keinem der geprüften Module eingebunden; Angaben je Anbieter offen (KW17) | In Arbeit |
| [Leitstand](KONZEPT-LEITSTAND.md) | kein Modul `ops`; Operation zeigt den Zustand der Server im Operation Center | Offen |
| [Selbst-Hosting](KONZEPT-SELBSTHOSTING.md) | Glossary bringt einen eigenen Update-Dienst mit. EduKSX-Suite: nicht geprüft | In Arbeit |
| [Plugins](KONZEPT-PLUGINS.md) | Glossary: Steckbrief mit `ui`. Einheitliche Suche und Kacheln im Intranet: nicht belegt | In Arbeit |
| [Notfall](KONZEPT-NOTFALL.md) | Löschregister im Core (0.9.0); Operation: Notfallplan (0.5.0). Übungen offen (Operation #85, #448) | In Arbeit |

## 4. Pflege

- Nachgeführt wird diese Seite, wenn ein Modul eine Version veröffentlicht oder ein Konzept beschlossen wird.
- Neue Nachträge zum Umsetzungsstand kommen hierher, nicht in die Konzepte. Bestehende Nachträge in den Konzepten bleiben
  als Verlauf stehen.
