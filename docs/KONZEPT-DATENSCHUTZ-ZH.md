# Konzept: Datenschutz nach Vorgaben des Kantons Zürich (0.4.0, #78)

Stand: 20.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 25.11.2026 (Chat, Entscheide DZ1–DZ5); DZ6 **BESCHLOSSEN** 18.12.2026 (#265), ZU PRÜFEN (#22); DZ7–DZ10 **BESCHLOSSEN** 18.12.2026, Einarbeitung im Test (#229);
Punkte mit **ZU PRÜFEN** klärt die Fachperson (#22). Keine Rechtsberatung.

Ergänzt den [DB-Standard](KONZEPT-DB-GUIDELINE.md) (B2, B3, B7–B14), den [API-Standard](KONZEPT-API-GUIDELINE.md)
(C9) und die Vorlagen in [docs/vorlagen/](vorlagen/). Grundlage: [Lückenanalyse](LUECKENANALYSE-0.4.0.md) 2.9 und
Widerspruch W1 der [Gesamtprüfung](GESAMTPRUEFUNG-0.4.0.md). Verbindlichkeit: Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md).

## 1. Ziel

Eine Schule im Kanton Zürich kann EduKSX einsetzen, ohne die Vorgaben der Datenschutzbeauftragten (DSB) und des
Kantons selbst übersetzen zu müssen: gleiche Klassifizierung, fertige Vertragsunterlagen, geklärte Anbieter, Regel für
das Archiv und ein Nachweis je Modul für ihr ISMS.

**Nichtziele:**
- keine Rechtsberatung; die Unterlagen sind Arbeitshilfen
- keine Informationen der Stufe «geheim» des Kantons in EduKSX
- kein eigenes Archivsystem (das Archiv bleibt bei Gemeinde bzw. Staatsarchiv)

## 2. Klassifizierung (BESCHLOSSEN, DZ1 – löst W1)

Der Kanton unterscheidet **öffentlich, intern, vertraulich, geheim**. Nach der Informationsklassifizierung des
Mittelschul- und Berufsbildungsamts (MBA) gelten Personendaten als «intern» (§ 3 Abs. 3 IDG) und besondere
Personendaten als «vertraulich» (§ 3 Abs. 4 IDG). Die Datenklassen des DB-Standards (B2, je Feld) bleiben; diese
Tabelle ist die **einzige** Zuordnung:

| Datenklasse DB B2 (je Feld) | Stufe Kanton Zürich | Hinweis |
| --- | --- | --- |
| öffentlich | **öffentlich** | |
| intern | **intern** | |
| personenbezogen | **intern** | Personendaten, § 3 Abs. 3 IDG |
| besonders schützenswert | **vertraulich** | besondere Personendaten, § 3 Abs. 4 IDG; ferner Felder, die ein Modul nach DB-E35 strenger einstuft (keine rechtliche Einstufung) |
| geheim (Passwort-Hash, Token, 2FA-Geheimnis) | **vertraulich** | technische Geheimnisse; die Stufe «geheim» des Kantons wird in EduKSX nicht bearbeitet |

- **Je Modul** gilt die höchste Stufe seiner Felder; sie steht im Steckbrief (S5) und bestimmt die Betriebsart
  (Plattform §6, 4.2): «vertraulich» → isoliert oder zentral nur mit Folgenabschätzung (DB B10).
- Plattform §6 nennt nur noch diese vier Stufen und verweist hierher.
- **EduKSX-AI** führt vier eigene Schutzstufen je Unterhaltung (Entscheid 24.12.2026, EduKSX-AI AI4, #421; Zuordnung in
  EduKSX-AI `docs/KONZEPT-AI.md` §2). Vorsicht beim Namen: «vertraulich» heisst dort Personendaten, beim Kanton «intern»;
  «besonders schützenswert» entspricht «vertraulich» des Kantons. EduKSX-AI ist damit strenger. Für alle anderen
  Module gilt nur die Tabelle oben.

## 3. Bearbeiten im Auftrag (BESCHLOSSEN, DZ2)

Betreibt EduKSX ein Modul für eine Schule, ist das ein **Bearbeiten im Auftrag** (§ 6 IDG, § 25 IDV); nach § 25 IDV
braucht es dafür einen **schriftlichen Vertrag**.

- Grundlage sind die **«Allgemeinen datenschutzrechtlichen Geschäftsbedingungen bei der Datenbearbeitung durch
  Dritte»** des Regierungsrats (AGB Datenbearbeitung durch Dritte); EduKSX übernimmt sie unverändert.
- Die Vorlage [vorlagen/AUFTRAGSBEARBEITUNG-ZH.md](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md) ergänzt nur, was je Modul und
  Kunde verschieden ist: Module, Datenklassen und Stufen, Betriebsart, Standort, Unterauftragnehmer, Fristen,
  Sicherung, Meldewege.
- Sie enthält den **Abgleich mit den Checklisten** des DSB-Leitfadens «Bearbeiten im Auftrag» (Anhang 2
  «Informationssicherheitsmassnahmen», Anhang 3 «Kriterien für die Vertragsprüfung»), damit die Schule ihn nicht selbst
  erarbeiten muss.
- ZU PRÜFEN (#22): ob die AGB für Gemeinden und Schulgemeinden unverändert gelten oder eine Gemeindefassung nötig ist.

### 3a. Halt auf Sicherheitsprotokollen im Vertrag (DZ6, BESCHLOSSEN 18.12.2026 – #265)

**Anlass:** Ein Halt verlängert die Aufbewahrung ausgewählter Einträge des Sicherheitsprotokolls über die Frist hinaus
(DB-Standard A7a Regel 8, DB-E25; KONZEPT-ROLLEN §8a). Nach der Recherche vom 18.12.2026 regeln IDG, IDV und IVSV einen
solchen Halt nicht ausdrücklich.
Die Schule bleibt verantwortlich, die Plattform bearbeitet im Auftrag. Der Halt auf dem Protokoll der Plattform (Ident)
liegt beim Betrieb (HI11); ohne Regel im Vertrag fehlt dafür nach heutiger Einschätzung die Weisung der Schule (ZU PRÜFEN).

Geprüft durch den `privacy-reviewer` am 18.12.2026: «unbedenklich mit Auflagen» (als Vorschlag, keine Rechtsauskunft);
die Auflagen 1–10 sind eingearbeitet.

**Entscheid der Projektverantwortung vom 18.12.2026:** Die Plattform darf einen Halt aus eigenem Anlass nur bei einem
Sicherheitsvorfall der Plattform und bei verbindlicher Anordnung einer Behörde setzen, mit Meldung an die Schule (HV6–HV8).
Die rechtliche Beurteilung durch die Fachperson bleibt offen.

**Vorschlag:** Die Vorlage erhält den [Teil E](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md) mit der Klausel HV1–HV15 und den
möglichen Grundlagen. Die Klausel ändert weder Technik noch Fristen der Standards; sie übernimmt sie in den Vertrag.

| Punkt | Festlegung | Klausel | Status |
| --- | --- | --- | --- |
| Ort der Regel | Teil E der Vorlage zum Bearbeiten im Auftrag, kein eigenes Nutzungsreglement; die AGB des Kantons gehen vor | Teil A, E | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |
| Anlässe | abschliessend: Sicherheitsvorfall, Gesuch der betroffenen Person, Verfahren bzw. behördliche Anordnung; kein Halt auf Vorrat | HV3 | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |
| Wer verlangt | im Modul die berechtigten Personen der Schule selbst; auf dem Protokoll der Plattform die Kontaktstelle der Schule schriftlich über den Betrieb | HV4, HV5 | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |
| Eigener Anlass der Plattform | nur bei einem Sicherheitsvorfall der Plattform und bei verbindlicher Anordnung einer Behörde; die Klausel ist die Weisung im Voraus; die Schule kann die Aufhebung verlangen | HV2, HV6, HV8 | Im Test (entschieden 18.12.2026; Fachperson offen) |
| Benachrichtigung der Schule | schriftlich, unverzüglich, spätestens innert 5 Arbeitstagen (Wert je Vertrag), ohne Namen; auch bei Verschieben und Aufheben; an das Schulpräsidium, wenn die Kontaktstelle betroffen ist; Aufschub nur bei behördlichem Verbot | HV7 | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |
| Fristen | Höchstdauer 5 Jahre je Halt, Überprüfung mindestens jährlich; Einträge zum Halt bis zu dessen Ende und danach 12 Monate | HV9, HV10 | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |
| Zweckbindung, Zugriff, Sicherungen | Verwendung nur für den Anlass, auch bei Kopien; keine neue Einsicht, keine Bekanntgabe durch die Plattform; ein Halt wirkt nicht auf Sicherungen und die Kopie im Protokollspeicher | HV11, HV13 | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |
| Rechte der Person, Nachweis, Vertragsende | Über ein Löschgesuch während eines Halts entscheidet die Schule; Liste der Halte für die Schule ohne Namen; beim Ende Übergabe der Einträge der eigenen Organisation, dann Löschung | HV12, HV14, HV15 | Offen; ZU PRÜFEN (#22), Auslöser: vor Abschluss des ersten Vertrags mit einer Schule |

- ZU PRÜFEN (#22, [Prüfauftrag](PRUEFAUFTRAG-DATENSCHUTZ.md) Frage 21): die Grundlage der längeren Aufbewahrung und die
  Spalte «Fachperson» in Teil E. Bis dahin bleibt jeder Punkt «Offen»; ein Vertrag mit einer Schule wird erst nach
  dieser Prüfung geschlossen (§7). Status: ZU PRÜFEN (#22).
- Verweise aus den Modulen: Folgenabschätzung und `docs/DATENSCHUTZ.md` von Ident (EduKSX-Ident #96, I7 und I8) und der
  Module mit dem Baustein des Core verweisen auf Teil E; die längere Aufbewahrung gehört in die Folgenabschätzung je Modul.
  Status: Ident 🟢 Erledigt (EduKSX-Ident #96, 0.4.0); Module Offen, Auslöser: Folgenabschätzung je Modul vor echten Daten.

## 4. Anbieter und Cloud (BESCHLOSSEN, DZ3)

Nach dem Merkblatt Cloud Computing der DSB ist auch die Nutzung von Cloud-Diensten ein Bearbeiten im Auftrag.

| Anbieter | Zweck | Personendaten | Regel |
| --- | --- | --- | --- |
| **Infomaniak** (Schweiz) | test und prod, Sicherungen | ja | Risikoanalyse nach Merkblatt Cloud Computing in der Vorlage; Datenort Schweiz |
| **Hostinger** | dev | **nein** | nur erfundene bzw. anonymisierte Daten (DB B12) |
| **Cloudflare** (US-Unternehmen) | DNS, öffentliche Seiten; Tunnel und Access vor Verwaltungsoberflächen des Betriebs | **nein** (Daten der Module) | **öffentliche Inhalte** (z. B. Glossary, Codex, GitHub Pages) **und Zugangsschutz vor Verwaltungsoberflächen** des Betriebs (MarKusSX-Operation E31); Personendaten der Module laufen nie über Cloudflare – damit entfällt die Frage CLOUD Act für diese Daten |
| GitHub (US-Unternehmen) | Quellcode, Issues | nein | keine echten Daten in Issues, Commits oder Bildschirmfotos (AGENTS.md) |

- **Datenort:** echte Personendaten der Module nur in der Schweiz (API C9, BESCHLOSSEN 02.01.2027, #22).
- Neue Anbieter nur mit Eintrag in dieser Tabelle und, wenn Personendaten betroffen sind, mit Risikoanalyse.
- **Verschlüsselung:** besonders schützenswerte Daten und alle Sicherungen verschlüsselt, Schlüssel getrennt vom Hoster (DB B6, C2).
  Abgeglichen am 02.01.2027 mit dem Merkblatt «Verschlüsselung der Daten im Rahmen der Auslagerung» der DSB (V 2.3, #22). BESCHLOSSEN
  02.01.2027 (Kachel «Ja, beides ergänzen»): Die Schlüssel liegen bei EduKSX, nicht bei der Schule; darum beurteilt die Schule das
  Risiko (Vorlage Teil C), und EduKSX greift mit dem Schlüssel ausserhalb des laufenden Betriebs nur auf Anfrage und mit
  Einwilligung der Schule auf Daten zu (Vorlage Teil A). Status: Im Test
- **Berufsgeheimnis:** Daten unter einem Berufsgeheimnis (Art. 321 StGB, z. B. Schulärztin, Schulpsychologie) kommen in kein Modul, bis
  ein eigener Entscheid vorliegt (BESCHLOSSEN 02.01.2027, gleiche Kachel). Auslöser: eine Schule will solche Daten führen. Status: Im Test
- Prüfliste Plattform §6: Modul nennt seine Anbieter; ein Modul mit Personendaten hinter Cloudflare besteht nicht (Proxy, Tunnel
  oder Access; reines DNS ohne Proxy ist erlaubt). **Auch bei einem Angriff gibt es keine Ausnahme** (BESCHLOSSEN 02.01.2027,
  Kachel «Nur für Seiten ohne Daten», #22): Umgeleitet werden dürfen nur Seiten ohne Anmeldung und ohne Personendaten. Der
  befristete Einzelfallentscheid für prod in MarKusSX-Operation (E40) entfällt für alle anderen Module; Nachführung in
  MarKusSX-Operation #519. Status: Offen
- **Cloudflare, Stand 17.12.2026 (#185):** Cloudflare gilt als datenschutzkonform (Entscheid Projektverantwortliche:r); die
  Klärung dazu wird nicht mehr als offener Punkt geführt und später erneut geprüft, spätestens mit der Prüfung durch eine
  Fachperson (#22). DZ3 ist an den Betrieb angeglichen: zusätzlich zu öffentlichen Inhalten sind Tunnel und Access vor
  Verwaltungsoberflächen erlaubt (MarKusSX-Operation E31); Daten der Module bleiben ausgeschlossen. **Status: Erledigt** 🟢

## 5. Archivierung (BESCHLOSSEN, DZ4)

Öffentliche Organe bieten Unterlagen vor dem Vernichten dem zuständigen Archiv an. Neue Regel im DB-Standard B3:

1. **Anbieten, dann löschen:** Module mit Geschäftsunterlagen (Codex, Intranet, Sign, Staffing; weitere nach Steckbrief)
   löschen nach Ablauf der Frist nicht direkt, sondern legen die betroffenen Unterlagen zuerst als **Archivangebot** an.
2. Das Archivangebot ist ein **Export als PDF/A** (Dokumente, Ansichten) **plus CSV** (Metadaten und Tabellen, UTF-8,
   Spalten mit deutscher Beschreibung nach DB A8), mit Prüfsummen und einem Verzeichnis.
3. Die Schule bestätigt «übernommen» oder «nicht archivwürdig»; erst dann wird gelöscht (Eintrag im Löschregister).
   Ohne Antwort nach einer Frist [90 Tage] erinnert das Modul; es löscht nie stillschweigend.
4. Ein Format nach eCH-0160 (Ablieferungspaket) folgt, wenn ein Archiv es verlangt.
- ZU PRÜFEN (#22): Fristen und Zuständigkeit (Gemeindearchiv bzw. Staatsarchiv) je Unterlagenart.

Öffentliche Sitemap (Modulvorlage §4.5, S5, BESCHLOSSEN 18.12.2026, #177): `sitemap.xml` enthält nur Seiten, die ohne
Anmeldung und ohne Token lesbar sind; Adressen angemeldeter Bereiche oder Zugänge mit Code werden nie veröffentlicht.

## 6. Nachweis für das ISMS der Schule (BESCHLOSSEN, DZ5)

Schulen im Kanton Zürich führen ein ISMS (Leitfaden Informationssicherheit in Volksschulen). Jedes Modul liefert dazu
einen **Nachweis**: welche Anforderungen das Modul erfüllt, welche beim Betrieb (EduKSX bzw. Kunde) liegen und welche
die Schule selbst erfüllen muss. Vorlage: Abschnitt «Nachweis ISMS» in
[vorlagen/AUFTRAGSBEARBEITUNG-ZH.md](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md); je Modul als `docs/NACHWEIS-ISMS.md`
(Modulvorlage).

## 6a. Regeln für jedes Modul (DZ7–DZ10, BESCHLOSSEN 18.12.2026 – #133, #136, #137, #138)

Entscheide aus den Prüfpunkten der Registry ([ENTSCHEIDE-PRUEFPUNKTE-2026-12.md](ENTSCHEIDE-PRUEFPUNKTE-2026-12.md)),
mit den Auslegungen vom 20.12.2026 (#232). Die rechtliche Beurteilung bleibt bei der Fachperson (#22).

| Nr. | Regel | Status |
| --- | --- | --- |
| DZ7 | **Datenschutzprüfung, gestuft:** In allen Modulen wird nach IDG ZH geprüft, sobald eine Änderung Personendaten, Anmeldung, Rechte, Exporte, Schnittstellen oder externe Dienste berührt. Ab Personendaten führt das Modul ein Auflagen-Register. Ab der Datenklasse «besonders schützenswert» gilt die Beta-Regel: Einwände aus der Prüfung werden vor dem Echtbetrieb erneut aufgenommen. Rolle und Vorlage des Registers kommen aus dem Blueprint. | Im Test |
| DZ8 | **Folgenabschätzung als fester Schritt:** Zwei Auslöser gelten nebeneinander: das Modul bearbeitet Felder der Klasse «besonders schützenswert» (technische Geheimnisse allein zählen nicht), oder das Modul macht Personendaten online für viele Personen zugänglich (DB B10). Die höchste Stufe steht als Pflichtfeld im Steckbrief (KONZEPT-MODULVORLAGE MV5). Ohne Auslöser entfällt der Schritt im Ablauf des Moduls; das Modul hält die Einschätzung in seiner `docs/DATENSCHUTZ.md` fest. Die Pflichten der Schule nach § 10 IDG (z. B. bei Cloud, KI oder einer neuen Bekanntgabe) bleiben davon unberührt; ZU PRÜFEN (#22). | Im Test |
| DZ9 | **Administration und Protokolle:** Übersicht nur mit Zahlen, keine Rohprotokolle, Personendaten in aufbereiteten Protokollen nur mit eigenem Recht, Sicherungen nur als Liste (KONZEPT-MODULVORLAGE MV2–MV4). | Im Test |
| DZ10 | **Glossary-Einbindung in Produktion** erst, wenn die Betreiberin genannt und die Datenschutzerklärung des Moduls nachgeführt ist (KONZEPT-MODULVORLAGE MV6). | Im Test |

## 7. Prüfung der Regeln (#22)

**BESCHLOSSEN 02.01.2027 (Kachel «Ich prüfe abschliessend», abweichend von der Empfehlung):** Die Regeln zum Datenschutz
(API C9, DB B3, diese Zuordnung, die Vorlage und die Fragen im [Prüfauftrag](PRUEFAUFTRAG-DATENSCHUTZ.md)) prüft
Projektverantwortliche:r als Datenschutzverantwortliche:r von EduKSX abschliessend. Eine externe Fachperson ist keine
Voraussetzung mehr. Wo Konzepte und Vorlagen für #22 eine «Fachperson» nennen, ist seither diese Prüfung gemeint; «ZU PRÜFEN (#22)»
gilt je Punkt, bis die zugehörige Frage beantwortet ist.

- **Restrisiko, angenommen:** Wer die Regeln beschlossen hat, prüft sie auch. Ein unabhängiges rechtliches Urteil liegt nicht vor, und
  das steht so in jeder Unterlage an eine Schule.
- **Unverändert:** Jede Schule bleibt für ihre Bearbeitungen verantwortlich und prüft selbst (KONZEPT-ROLLEN GW6). Folgenabschätzung
  und Vorabkontrolle durch die Datenschutzbeauftragte des Kantons (§ 10 IDG, § 24 IDV) entfallen nicht.

## 8. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
| --- | --- | --- | --- | --- |
| DZ1 | Zuordnung DB B2 → Stufen des Kantons | nach MBA / strenger / B2 ersetzen | nach MBA: personenbezogen → intern, besonders schützenswert und Geheimnisse → vertraulich; «geheim» nicht in EduKSX | BESCHLOSSEN 25.11.2026 |
| DZ2 | Grundlage Vertrag | AGB des Kantons / eigener Vertrag | AGB Datenbearbeitung durch Dritte + Vorlage mit Checklisten-Abgleich | BESCHLOSSEN 25.11.2026 |
| DZ3 | Cloudflare | nur öffentliche Inhalte / mit Risikoanalyse / gar nicht | öffentliche Inhalte und Zugangsschutz (Tunnel, Access) vor Verwaltungsoberflächen des Betriebs; keine Personendaten der Module | BESCHLOSSEN 25.11.2026, angeglichen an Operation E31 am 17.12.2026 (#185) |
| DZ4 | Format Archivexport | eCH-0160 / PDF/A + CSV / offen | PDF/A + CSV; eCH-0160 bei Bedarf | BESCHLOSSEN 25.11.2026 |
| DZ5 | Nachweis für das ISMS | je Modul | `docs/NACHWEIS-ISMS.md` je Modul nach Vorlage | BESCHLOSSEN 25.11.2026 |
| DZ6 | Halt auf Sicherheitsprotokollen: Grundlage im Vertrag | Klausel im Vertrag (Teil E) / eigenes Nutzungsreglement / keine Regel | Vorschlag: Klausel HV1–HV15 in Teil E der Vorlage (§3a); Halt aus eigenem Anlass der Plattform nur bei Sicherheitsvorfall und behördlicher Anordnung, mit Meldung an die Schule | BESCHLOSSEN 18.12.2026 (#265); ZU PRÜFEN (#22) |
| DZ7 | Datenschutzprüfung in den Modulen | immer voll / gestuft / je Modul | gestuft: Prüfung in allen Modulen, Auflagen-Register ab Personendaten, Beta-Regel ab «besonders schützenswert» (§6a) | BESCHLOSSEN 18.12.2026 (#137); Einarbeitung **Im Test** (#229) |
| DZ8 | Auslöser der Folgenabschätzung | nur die Datenklasse / nur DB B10 / beide | beide Auslöser nebeneinander; Datenklasse als Pflichtfeld im Steckbrief (§6a) | BESCHLOSSEN 18.12.2026 (#136) und 20.12.2026 (#232 Punkt 6); **Im Test** |
| DZ9 | Protokolle auf Admin-Seiten | alles mit Personenbezug weg / nur ungefilterte Logs weg / zusätzlich Recht für Personendaten | nur ungefilterte Logs sind Rohprotokolle; Felder mit Personendaten nur mit eigenem Recht (§6a) | BESCHLOSSEN 18.12.2026 (#133) und 20.12.2026 (#232 Punkt 5); **Im Test** |
| DZ10 | Glossary-Einbindung in Produktion | sofort / nach den Auflagen | erst nach den Auflagen (§6a) | BESCHLOSSEN 18.12.2026 (#138); **Im Test** |

## 9. Quellen

- MBA Kanton Zürich: Informationsklassifizierung (IKT-Grundversorgung Sek II)
- DSB Kanton Zürich: Leitfaden Bearbeiten im Auftrag; Merkblatt Cloud Computing; Merkblatt Nutzung der
  Cloud-Produkte von US-Unternehmen; Leitfaden Verschlüsselung der Daten im Rahmen der Auslagerung; Leitfaden
  Informationssicherheit in Volksschulen
- Regierungsrat Kanton Zürich: AGB Datenbearbeitung durch Dritte (24.06.2015)
- Staatsarchiv Kanton Zürich: Leitfaden Informationsverwaltung und Archivierung für Gemeinden

## 10. Verlauf

- 25.11.2026: Konzept angelegt (#78), DZ1–DZ5 im Chat entschieden.
- 18.12.2026: DZ6 entschieden – Halt aus eigenem Anlass der Plattform nur bei Sicherheitsvorfall und behördlicher Anordnung, mit Meldung.
- 18.12.2026: §3a und DZ6 – Vorschlag für die Klausel zum Halt auf Sicherheitsprotokollen im Vertrag (Vorlage Teil E, #265).
- 20.12.2026: §6a mit DZ7–DZ10 – Regeln für jedes Modul aus den Prüfpunkten #133, #136, #137, #138 und den Auslegungen aus #232 (#229).
