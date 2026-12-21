# Entscheide zu den Prüfpunkten aus der Registry (#132–#140)

Stand: 20.12.2026 (Meilenstein 0.6.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** am 18.12.2026 (Kacheln im Projektchat)

Die Registry hat als zweites öffentliches Modul neun Vorschläge eingebracht, die nicht exakt so im Glossary umgesetzt sind. Jeder Punkt wurde einzeln geprüft. Die Regeln gelten als Entscheidungsgrundlage; die Einarbeitung in die Konzepte und die Anpassung der Module sind je Punkt mit Status geführt. Grundsatz bleibt: Module sind eigenständig und setzen keine EduKSX-Plattform (Ident, Connect, Leitstand) voraus.

| Issue | Entscheid | Wo einzuarbeiten | Folgearbeit | Status |
| --- | --- | --- | --- | --- |
| #132 | **Übernehmen.** Administration unter `/admin` mit Anmeldung, 2FA und Recht `administration.access` (Schema `<ressource>.<aktion>`); Fachprozess unter eigenem Pfad. | KONZEPT-ROLLEN, KONZEPT-MODULVORLAGE §4.1 | Glossary umgestellt (EduKSX-Glossary #723) | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-MODULVORLAGE MV1, KONZEPT-ROLLEN RO17 (#229) |
| #133 | **Pflicht für alle Module.** Übersicht der Administration nur mit Zahlen ohne Namen; keine Rohprotokolle auf Entwickler- und Systemseiten; Sicherungen nur als Liste, ohne Download und Restore in der Oberfläche. Abweichungen (z. B. Glossary-Papierkorb) werden begründet dokumentiert. | KONZEPT-DATENSCHUTZ-ZH, KONZEPT-MODULVORLAGE | Glossary: Admin-Seiten prüfen, Ausnahme begründen | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-MODULVORLAGE MV2–MV4, KONZEPT-DATENSCHUTZ-ZH DZ9 (#229) |
| #134 | **Pflicht bei Personendaten.** Fremdsysteme mit Personendaten nur über EduKSX-Connectors; erlaubt bleiben Aufrufe ohne Personendaten (Glossary-KI-Aufruf) und befristete Webhooks direkt ans Modul. Das Modul `sign` wird ein Oberflächenmodul, das Deepsign über Connectors (`apis/deepsign`) nutzt. | KONZEPT-PLATTFORM, REGISTER-MODULE, MODULE-UEBERSICHT | Modulkarte `sign` nachführen | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-PLATTFORM 4.2, Modulkarte `sign` (#229) |
| #135 | **Allgemeine Regel.** Ein eigenständiges Modul darf Stammdaten befristet selbst führen, bis Connect produktiv ist; jede Tabelle trägt `platform_id` für den späteren Wechsel. Passt zu #183. | KONZEPT-PLATTFORM, KONZEPT-DB-GUIDELINE | – | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-PLATTFORM 4.2, DB E3 (#229) |
| #136 | **Beides.** Datenklasse ist Pflichtfeld im Steckbrief; ab «besonders schützenswert» ist DSFA bzw. Vorabkontrolle ein fester Schritt vor dem Echtbetrieb (DB B10). | KONZEPT-MODULVORLAGE, spec (Steckbrief), KONZEPT-DATENSCHUTZ-ZH | Glossary: DSFA-Schritt nur, wenn die Klasse es verlangt | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-MODULVORLAGE MV5, KONZEPT-DATENSCHUTZ-ZH DZ8, DB B10 (#229) |
| #137 | **Gestuft.** Datenschutzprüfung nach IDG ZH bei Personendaten, Anmeldung, Rechten, Exporten, Schnittstellen und externen Diensten in allen Modulen; Auflagen-Register ab Personendaten; Beta-Regel (Einwände vor Echtbetrieb erneut aufnehmen) ab «besonders schützenswert». Vorlage über den Blueprint. | KONZEPT-DATENSCHUTZ-ZH, GITHUB-ABLAUF | Blueprint: Rolle und Register-Vorlage; Glossary übernimmt | 🟢 Erledigt: eingearbeitet am 20.12.2026 in KONZEPT-DATENSCHUTZ-ZH DZ7 (#229); Rolle und Vorlage des Registers liefert der Blueprint seit 0.15.0 (20.12.2026), Glossary und Registry führen beides |
| #138 | **Regel für alle Module.** Glossary-Einbindung mit einer Zeile: feste Version mit SRI, `async`, Herkunft nur aus fester Liste; in Produktion erst nach den Datenschutz-Auflagen (Betreiberin, Datenschutzerklärung). | KONZEPT-MODULVORLAGE, KONZEPT-DATENSCHUTZ-ZH | – | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-MODULVORLAGE MV6, KONZEPT-DATENSCHUTZ-ZH DZ10 (#229) |
| #139 | **Pflicht für alle Repos.** `docs/LIZENZEN.md` und `docs/third-party.json` mit Feld `vermarkten` (Werte `frei` / `bedingungen` / `klaeren`), über den Blueprint. Die Wertliste im Blueprint (`third_party.py`) wird angeglichen. | GITHUB-ABLAUF, KONZEPT-MODULVORLAGE | Blueprint: Wertliste angleichen; Glossary mit nächstem Blueprint-Update | 🟢 Erledigt: eingearbeitet am 20.12.2026 in KONZEPT-MODULVORLAGE MV7 (#229); die Wertliste im Blueprint ist seit 0.15.0 angeglichen. Reste als eigene Issues: `docs/GITHUB-ABLAUF.md` nennt hier noch «ja, nein, prüfen» (my-github-blueprint #217), alte Werte in der Liste des Glossary (EduKSX-Glossary #773) |
| #140 | **Übernehmen.** Stufen der Anmeldung: lokales Login mit TOTP-Pflicht; vor dem Echtbetrieb OIDC mit dem Mandanten der Schule (Entra ID) und MFA; Ident als weiterer Anbieter. Eigenständige Module laufen ohne Ident. | KONZEPT-ANMELDUNG | – | Im Test: eingearbeitet am 20.12.2026 in KONZEPT-ANMELDUNG AN12 (#229) |

## Auslegungen vom 20.12.2026 (#232)

Sieben Fragen aus den Plänen des Glossary, entschieden per Kachel am 18.12.2026 (Punkt 2) und am 20.12.2026.

| Punkt | Entscheid | Wo eingearbeitet | Folge-Issue | Status |
| --- | --- | --- | --- | --- |
| 1 | Für Einträge der Rollenverwaltung gelten die Fristen je Kategorie nach Core-Konzept E40 und DB B9; der Entscheid «1 Jahr» vom 03.12.2026 ist abgelöst. | KONZEPT-ROLLEN RO20 | EduKSX-Glossary #764 | Im Test |
| 2 | Die Redaktion des Glossary folgt E41 ohne Abstriche; die leichte Stufe gilt nur für die Moderation. | KONZEPT-ROLLEN RO13 (§8b) | EduKSX-Core #326, EduKSX-Glossary #682 | Erledigt 🟢 |
| 3 | Eine Modulrolle darf Technik und Rechteverwaltung bündeln; der Core prüft, dass sie keine Fachrechte trägt. | KONZEPT-ROLLEN RO18 | EduKSX-Core #389 | Im Test |
| 4 | «Admin der Organisation» wird ein Recht im Manifest. | KONZEPT-ROLLEN RO19 | EduKSX-Glossary #765 | Im Test |
| 5 | «Rohprotokoll» meint nur ungefilterte Logs; Felder mit Personendaten in aufbereiteten Protokollen zeigt nur ein eigenes Recht. | KONZEPT-MODULVORLAGE MV3, KONZEPT-DATENSCHUTZ-ZH DZ9 | EduKSX-Core #390, EduKSX-Glossary #766 | Im Test |
| 6 | #136 ergänzt DB B10: beide Auslöser gelten; die Datenklasse ist Pflichtfeld im Steckbrief. | KONZEPT-MODULVORLAGE MV5, KONZEPT-DATENSCHUTZ-ZH DZ8, DB B10 | – | Im Test |
| 7 | `administration.access` ist ein Recht im Manifest, der Name bleibt; Ressource und Funktionsbereich sind getrennte Namensräume. | KONZEPT-ROLLEN RO17 | – | Im Test |

## Verlauf

- 18.12.2026: Entscheide #132–#140 per Kachel gefasst (Empfehlung jeweils übernommen); Dokument angelegt.
- 20.12.2026: Entscheide #132–#140 in die Konzepte eingearbeitet (#229); Auslegungen aus #232 ergänzt.
- 21.12.2026: #137 und #139 erledigt (Blueprint 0.15.0); Reste in my-github-blueprint #217 und EduKSX-Glossary #773.
