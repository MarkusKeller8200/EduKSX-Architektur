# Entscheide zu den Prüfpunkten aus der Registry (#132–#140)

Stand: 18.12.2026 (Meilenstein 0.6.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** am 18.12.2026 (Kacheln im Projektchat)

Die Registry hat als zweites öffentliches Modul neun Vorschläge eingebracht, die nicht exakt so im Glossary umgesetzt sind. Jeder Punkt wurde einzeln geprüft. Die Regeln gelten als Entscheidungsgrundlage; die Einarbeitung in die Konzepte und die Anpassung der Module sind je Punkt mit Status geführt. Grundsatz bleibt: Module sind eigenständig und setzen keine EduKSX-Plattform (Ident, Connect, Leitstand) voraus.

| Issue | Entscheid | Wo einzuarbeiten | Folgearbeit | Status |
| --- | --- | --- | --- | --- |
| #132 | **Übernehmen.** Administration unter `/admin` mit Anmeldung, 2FA und Recht `administration.access` (Schema `<ressource>.<aktion>`); Fachprozess unter eigenem Pfad. | KONZEPT-ROLLEN, KONZEPT-MODULVORLAGE §4.1 | Glossary auf `administration.access` angleichen (bisher `administer`) | Offen |
| #133 | **Pflicht für alle Module.** Übersicht der Administration nur mit Zahlen ohne Namen; keine Rohprotokolle auf Entwickler- und Systemseiten; Sicherungen nur als Liste, ohne Download und Restore in der Oberfläche. Abweichungen (z. B. Glossary-Papierkorb) werden begründet dokumentiert. | KONZEPT-DATENSCHUTZ-ZH, KONZEPT-MODULVORLAGE | Glossary: Admin-Seiten prüfen, Ausnahme begründen | Offen |
| #134 | **Pflicht bei Personendaten.** Fremdsysteme mit Personendaten nur über EduKSX-Connectors; erlaubt bleiben Aufrufe ohne Personendaten (Glossary-KI-Aufruf) und befristete Webhooks direkt ans Modul. Das Modul `sign` wird ein Oberflächenmodul, das Deepsign über Connectors (`apis/deepsign`) nutzt. | KONZEPT-PLATTFORM, REGISTER-MODULE, MODULE-UEBERSICHT | Modulkarte `sign` nachführen | Offen |
| #135 | **Allgemeine Regel.** Ein eigenständiges Modul darf Stammdaten befristet selbst führen, bis Connect produktiv ist; jede Tabelle trägt `platform_id` für den späteren Wechsel. Passt zu #183. | KONZEPT-PLATTFORM, KONZEPT-DB-GUIDELINE | – | Offen |
| #136 | **Beides.** Datenklasse ist Pflichtfeld im Steckbrief; ab «besonders schützenswert» ist DSFA bzw. Vorabkontrolle ein fester Schritt vor dem Echtbetrieb (DB B10). | KONZEPT-MODULVORLAGE, spec (Steckbrief), KONZEPT-DATENSCHUTZ-ZH | Glossary: DSFA-Schritt nur, wenn die Klasse es verlangt | Offen |
| #137 | **Gestuft.** Datenschutzprüfung nach IDG ZH bei Personendaten, Anmeldung, Rechten, Exporten, Schnittstellen und externen Diensten in allen Modulen; Auflagen-Register ab Personendaten; Beta-Regel (Einwände vor Echtbetrieb erneut aufnehmen) ab «besonders schützenswert». Vorlage über den Blueprint. | KONZEPT-DATENSCHUTZ-ZH, GITHUB-ABLAUF | Blueprint: Rolle und Register-Vorlage; Glossary übernimmt | Offen |
| #138 | **Regel für alle Module.** Glossary-Einbindung mit einer Zeile: feste Version mit SRI, `async`, Herkunft nur aus fester Liste; in Produktion erst nach den Datenschutz-Auflagen (Betreiberin, Datenschutzerklärung). | KONZEPT-MODULVORLAGE, KONZEPT-DATENSCHUTZ-ZH | – | Offen |
| #139 | **Pflicht für alle Repos.** `docs/LIZENZEN.md` und `docs/third-party.json` mit Feld `vermarkten` (Werte `frei` / `bedingungen` / `klaeren`), über den Blueprint. Die Wertliste im Blueprint (`third_party.py`) wird angeglichen. | GITHUB-ABLAUF, KONZEPT-MODULVORLAGE | Blueprint: Wertliste angleichen; Glossary mit nächstem Blueprint-Update | Offen |
| #140 | **Übernehmen.** Stufen der Anmeldung: lokales Login mit TOTP-Pflicht; vor dem Echtbetrieb OIDC mit dem Mandanten der Schule (Entra ID) und MFA; Ident als weiterer Anbieter. Eigenständige Module laufen ohne Ident. | KONZEPT-ANMELDUNG | – | Offen |

## Verlauf

- 18.12.2026: Entscheide #132–#140 per Kachel gefasst (Empfehlung jeweils übernommen); Dokument angelegt.
