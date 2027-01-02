# Konzept: Datenschutz nach Vorgaben des Kantons Zürich (0.4.0, #78)

Stand: 20.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 25.11.2026 (Chat, Entscheide DZ1–DZ5); DZ6 **BESCHLOSSEN** 18.12.2026 (#265), bestätigt 02.01.2027 (#22, Frage 21b); DZ7–DZ10 **BESCHLOSSEN** 18.12.2026, Einarbeitung im Test (#229);
die Teilfragen dazu sind am 02.01.2027 beantwortet (#544). Keine Rechtsberatung.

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
- bestätigt 02.01.2027 (#22, Frage 8): Die AGB gelten für Gemeinden und Schulgemeinden unverändert.

### 3a. Halt auf Sicherheitsprotokollen im Vertrag (DZ6, BESCHLOSSEN 18.12.2026 – #265)

**Anlass:** Ein Halt verlängert die Aufbewahrung ausgewählter Einträge des Sicherheitsprotokolls über die Frist hinaus
(DB-Standard A7a Regel 8, DB-E25; KONZEPT-ROLLEN §8a). Nach der Recherche vom 18.12.2026 regeln IDG, IDV und IVSV einen
solchen Halt nicht ausdrücklich.
Die Schule bleibt verantwortlich, die Plattform bearbeitet im Auftrag. Der Halt auf dem Protokoll der Plattform (Ident)
liegt beim Betrieb (HI11); ohne Regel im Vertrag fehlt dafür nach heutiger Einschätzung die Weisung der Schule; das prüft jede Schule mit dem Vertrag.

Geprüft durch den `privacy-reviewer` am 18.12.2026: «unbedenklich mit Auflagen» (als Vorschlag, keine Rechtsauskunft);
die Auflagen 1–10 sind eingearbeitet.

**Entscheid der Projektverantwortung vom 18.12.2026:** Die Plattform darf einen Halt aus eigenem Anlass nur bei einem
Sicherheitsvorfall der Plattform und bei verbindlicher Anordnung einer Behörde setzen, mit Meldung an die Schule (HV6–HV8).
Jede Schule prüft die Grundlage mit dem Vertrag.

**Klausel (BESCHLOSSEN 02.01.2027, Kachel «Ja, Klausel im Vertrag», #22, Frage 21b):** Die Vorlage erhält den [Teil E](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md) mit der Klausel HV1–HV15 und den
möglichen Grundlagen. Die Klausel ändert weder Technik noch Fristen der Standards; sie übernimmt sie in den Vertrag.

| Punkt | Festlegung | Klausel | Status |
| --- | --- | --- | --- |
| Ort der Regel | Teil E der Vorlage zum Bearbeiten im Auftrag, kein eigenes Nutzungsreglement; die AGB des Kantons gehen vor | Teil A, E | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |
| Anlässe | abschliessend: Sicherheitsvorfall, Gesuch der betroffenen Person, Verfahren bzw. behördliche Anordnung; kein Halt auf Vorrat | HV3 | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |
| Wer verlangt | im Modul die berechtigten Personen der Schule selbst; auf dem Protokoll der Plattform die Kontaktstelle der Schule schriftlich über den Betrieb | HV4, HV5 | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |
| Eigener Anlass der Plattform | nur bei einem Sicherheitsvorfall der Plattform und bei verbindlicher Anordnung einer Behörde; die Klausel ist die Weisung im Voraus; die Schule kann die Aufhebung verlangen | HV2, HV6, HV8 | Im Test (entschieden 18.12.2026) |
| Benachrichtigung der Schule | schriftlich, unverzüglich, spätestens innert 5 Arbeitstagen (Wert je Vertrag), ohne Namen; auch bei Verschieben und Aufheben; an das Schulpräsidium, wenn die Kontaktstelle betroffen ist; Aufschub nur bei behördlichem Verbot | HV7 | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |
| Fristen | Höchstdauer 5 Jahre je Halt, Überprüfung mindestens jährlich; Einträge zum Halt bis zu dessen Ende und danach 12 Monate | HV9, HV10 | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |
| Zweckbindung, Zugriff, Sicherungen | Verwendung nur für den Anlass, auch bei Kopien; keine neue Einsicht, keine Bekanntgabe durch die Plattform; ein Halt wirkt nicht auf Sicherungen und die Kopie im Protokollspeicher | HV11, HV13 | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |
| Rechte der Person, Nachweis, Vertragsende | Über ein Löschgesuch während eines Halts entscheidet die Schule; Liste der Halte für die Schule ohne Namen; beim Ende Übergabe der Einträge der eigenen Organisation, dann Löschung | HV12, HV14, HV15 | Beschlossen 02.01.2027; Im Test bis zum ersten Vertrag |

- Die Klausel ist intern geprüft, nicht rechtlich begutachtet (§7). Jede Schule prüft die Grundlage der längeren Aufbewahrung, bevor sie
  den Vertrag unterschreibt; das gilt für die Spalte «Prüfen» in Teil E. Status: Im Test.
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
  MarKusSX-Operation #519. Dauert eine Störung durch einen Angriff länger, informiert der Betrieb die Schulen innert
  1 Stunde nach dem Erkennen, danach mindestens einmal je Arbeitstag und am Ende (beschlossen 02.01.2027).
  Status: 🟢 Erledigt (MarKusSX-Operation #519)
- **Cloudflare, Stand 17.12.2026 (#185):** Cloudflare gilt als datenschutzkonform (Entscheid Projektverantwortliche:r); die
  Klärung dazu wird nicht mehr als offener Punkt geführt und später erneut geprüft, geprüft am 02.01.2027 (#22, Frage 10). DZ3 ist an den Betrieb angeglichen: zusätzlich zu öffentlichen Inhalten sind Tunnel und Access vor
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
- bestätigt 02.01.2027 (#22, Frage 5): Das zuständige Archiv (Gemeindearchiv bzw. Staatsarchiv) nennt jede Schule.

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
mit den Auslegungen vom 20.12.2026 (#232). Geprüft nach §7 (#22).

| Nr. | Regel | Status |
| --- | --- | --- |
| DZ7 | **Datenschutzprüfung, gestuft:** In allen Modulen wird nach IDG ZH geprüft, sobald eine Änderung Personendaten, Anmeldung, Rechte, Exporte, Schnittstellen oder externe Dienste berührt. Ab Personendaten führt das Modul ein Auflagen-Register. Ab der Datenklasse «besonders schützenswert» gilt die Beta-Regel: Einwände aus der Prüfung werden vor dem Echtbetrieb erneut aufgenommen. Rolle und Vorlage des Registers kommen aus dem Blueprint. | Im Test |
| DZ8 | **Folgenabschätzung als fester Schritt:** Zwei Auslöser gelten nebeneinander: das Modul bearbeitet Felder der Klasse «besonders schützenswert» (technische Geheimnisse allein zählen nicht), oder das Modul macht Personendaten online für viele Personen zugänglich (DB B10). Die höchste Stufe steht als Pflichtfeld im Steckbrief (KONZEPT-MODULVORLAGE MV5). Ohne Auslöser entfällt der Schritt im Ablauf des Moduls; das Modul hält die Einschätzung in seiner `docs/DATENSCHUTZ.md` fest. Die Pflichten der Schule nach § 10 IDG (z. B. bei Cloud, KI oder einer neuen Bekanntgabe) bleiben davon unberührt; bestätigt 02.01.2027 (#22, Frage 12). | Im Test |
| DZ9 | **Administration und Protokolle:** Übersicht nur mit Zahlen, keine Rohprotokolle, Personendaten in aufbereiteten Protokollen nur mit eigenem Recht, Sicherungen nur als Liste (KONZEPT-MODULVORLAGE MV2–MV4). | Im Test |
| DZ10 | **Glossary-Einbindung in Produktion** erst, wenn die Betreiberin genannt und die Datenschutzerklärung des Moduls nachgeführt ist (KONZEPT-MODULVORLAGE MV6). | Im Test |

## 6b. AHV-Nummer: eine Regel für alle Module (DZ11, BESCHLOSSEN 02.01.2027)

Diese Regel gilt abschliessend für alle Module. Wo ein anderes Konzept oder ein Modul etwas anderes sagt, geht sie vor. Grundlage
sind Art. 153c bis 153i AHVG (Bildungsinstitutionen dürfen die Nummer für ihre gesetzlichen Aufgaben systematisch verwenden) und
§ 3b des Volksschulgesetzes (Bekanntgabe beim Schulwechsel). Das ist die Auslegung des Projekts, keine Rechtsauskunft (§7).

| Nr. | Regel | Status |
| --- | --- | --- |
| AH1 | **Wer und wofür.** Nur die Registry führt die AHV-Nummer, nur für die Schulstatistik, die Übergabe an die Schulverwaltungssoftware (CMI, Escola) und die vorgeschriebene Prüfung der Nummer (AH6). Connectors reicht sie für diese Zwecke durch und speichert sie nicht. Alle anderen Module führen sie nie, auch nicht als Hashwert; ein weiteres Modul oder ein weiterer Zweck braucht einen eigenen Entscheid hier | Im Test |
| AH2 | **Übertritt.** Sie geht ohne Einwilligung an die aufnehmende Schule, ausser eine Sperre deckt sie (DB B2b SV7; Art. 153g AHVG). Als Sperre zählt nur eine Auskunftssperre (DB B2b SV2), die die Schulverwaltung für Lernende beim Kind in der Registry setzt; eine Adresssperre oder ein Kontaktschutz deckt die Nummer nicht. Solange die Registry keine Auskunftssperre führt, gilt dort vorläufig die Einschränkung der ganzen Verwendung (DB B13 EB1 bis EB8); eine nur strittige Angabe (BV1 bis BV7) ist keine Sperre. Vor echten Daten führt sie die Auskunftssperre. Die Erziehungsberechtigten werden über die Weitergabe informiert | Im Test |
| AH3 | **Sicht.** Dauerhaft sieht sie nur die Schulverwaltung für Lernende (Sekretariat) mit eigenem Recht `*_sensitive`. Die liefernde Schulgemeinde sieht ihre eigene Liste bis zum Abschluss der Lieferung (DB RS12). Jede Anzeige steht im Protokoll, ohne den Wert | Im Test |
| AH4 | **Kontrolle durch Klassenlehrperson und Erziehungsberechtigte.** Beide müssen die Nummer kontrollieren und tragen eine fehlende nach. Die Klassenlehrperson sieht sie dafür im Formular der eigenen Klasse, je Kind, nie als Liste, Suche oder Export, nur bis zum Abschluss der Klasse, mit Eintrag im Protokoll; im Zugang ohne Konto zusätzlich nach KONZEPT-IDENT UT9. Über eine Zuweisung aus Ident ist sie nicht sichtbar; dafür dient der Link (KONZEPT-IDENT UT14). Die Erziehungsberechtigten kontrollieren sie auf dem Übergabedokument (AH7, AH8). Im Elternzugang ist sie auf keinem Weg sichtbar (KONZEPT-ROLLEN RO21 c, Core-Konzept E44); eine fehlende tragen sie dort ohne spätere Anzeige nach. Eine vorhandene Nummer ändern beide nicht selbst: Sie melden eine Abweichung, das Sekretariat berichtigt sie. Die Prüfziffer wird beim Erfassen kontrolliert. Eine gesperrte Nummer erscheint wie nicht erfasst; ein Nachtrag überschreibt sie nie, die Antwort ist immer gleich, und nur das Sekretariat erfährt davon und von einer möglichen Dublette | Offen (EduKSX-Registry #1081) |
| AH5 | **Schutz.** Sie wird überall wie «besonders schützenswert» geführt (DB B2a SE1): verschlüsselt, Recht mit zweiter Person, Folgenabschätzung. Sie ist nie Suchbegriff, Schlüssel oder Merkmal für einen Abgleich; ausgenommen sind die Prüfung nach AH6 und der Hinweis auf eine Dublette an das Sekretariat | Im Test |
| AH6 | **Ausgabe.** Erlaubt sind nur die Dateien für CMI und Escola, die Schulstatistik, die Liste der liefernden Schulgemeinde und die Auskunft an die betroffene Person, dazu die vorgeschriebene Prüfung durch die Zentrale Ausgleichsstelle (Art. 134quinquies AHVV); je Datei mit eigenem Exportrecht und frischem zweitem Faktor. Andere Dateien, auch die Excel-Datei der Lernendenliste beim Sekretariat, enthalten sie nicht | Im Test |
| AH7 | **Druck.** Erlaubt ist der Druck auf dem Übergabedokument des einzelnen Kindes (in der Registry das Blatt «Personaldaten»), damit Klassenlehrperson und Erziehungsberechtigte die Richtigkeit mit ihrer Unterschrift bestätigen, auf Papier oder digital nach AH8 (Kachel «Papier und Deepsign», 02.01.2027). Ein Blatt je Kind, kein Sammeldruck, Abruf mit Eintrag im Protokoll; der Server speichert das gedruckte Blatt nicht. Deckt eine Sperre die Nummer, fehlt sie ohne Hinweis. In jeder gespeicherten Kopie des unterschriebenen Dokuments ist die Nummer für alle ausser dem Sekretariat abgedeckt, sonst öffnet die Kopie nur das Sekretariat. Jeder andere Druck ist ausgeschlossen | Offen (EduKSX-Registry #1081) |
| AH8 | **Digitale Unterschrift (Antwort vom 02.01.2027).** Die Nummer steht auch auf dem Übergabedokument, das über den externen Unterschriftsdienst (Deepsign) unterschrieben wird. Bedingungen: Vertrag über das Bearbeiten im Auftrag, Datenort Schweiz samt Unterauftragnehmern, Folgenabschätzung; verschlüsselte Übertragung (Art. 153d AHVG); nur an Erziehungsberechtigte und Klassenlehrperson des Kindes; zweiter Faktor vor dem ersten Anzeigen; keine Nummer in Einladung, Titel und Dateiname, das Dokument nie als Anhang; Löschung beim Dienst nach jedem Ende des Auftrags (DB RS10 c, KONZEPT-IDENT UT9 p und q sinngemäss). Fehlt eine Bedingung, wird das Dokument auf Papier unterschrieben. **Nie** steht die Nummer in E-Mails, an KI, in Protokollen, Fehlermeldungen, Ereignissen und Adressen | Offen (EduKSX-Registry #1081) |
| AH9 | **Löschen.** Drei Monate nach dem Stichtag des Übertritts, bei «nicht eintretend» sofort. Der gelieferte Stand der Schulgemeinde bleibt bis zum Abschluss der Lieferung (DB RS12). Die Frist gilt auch für gespeicherte Kopien; Blätter und Exportdateien vernichtet die Schule nach Gebrauch, Sicherungen folgen DB B3 | Im Test |
| AH10 | **Pflichten der Schule.** Vor dem Einschalten bestätigt die Schule, dass sie die Verwendung der Zentralen Ausgleichsstelle gemeldet hat (oder eine Sammelmeldung des Kantons gilt), eine zuständige Person bezeichnet ist die Berechtigten geschult sind, das Vorgehen bei missbräuchlichem Zugriff festgelegt ist und wer die Nummern periodisch prüfen lässt (Art. 153d und 153f AHVG, Art. 134ter AHVV). Ohne Bestätigung bleibt das Feld ausgeschaltet | Offen (EduKSX-Registry #1081) |

**Restrisiko, angenommen:** Mehr Personen sehen die Nummer, und Papier und Unterschriftsdienst liegen ausserhalb des Moduls. Die
Kontrolle der Richtigkeit ist die Aufgabe im Übertritt, die das begründet; die Folgenabschätzung hält das fest.

**Offen bei der Schule:** ob der Kanton die Meldung für die Schulen übernimmt. Eine Aussage der Datenschutzbeauftragten zur
AHV-Nummer an Schulen ist nicht bekannt; das kantonale Recht nennt ausdrücklich nur die Bildungsdirektion (§ 6a BiG).

## 7. Prüfung der Regeln (#22)

**BESCHLOSSEN 02.01.2027 (Kachel «Ich prüfe abschliessend», abweichend von der Empfehlung):** Die Regeln zum Datenschutz
(API C9, DB B3, diese Zuordnung, die Vorlage und die Fragen im [Prüfauftrag](PRUEFAUFTRAG-DATENSCHUTZ.md)) prüft
Projektverantwortliche:r als Datenschutzverantwortliche:r von EduKSX abschliessend. Eine externe Fachperson ist keine
Voraussetzung mehr. Wo Konzepte und Vorlagen für #22 eine «Fachperson» nennen, ist seither diese Prüfung gemeint; die Teilfragen dazu stehen mit den Antworten im Prüfauftrag §5 (#544). **Angaben je Schule (Kachel 02.01.2027, #544):** EduKSX liefert Vorlagen für Rechtsgrundlage, Datenschutzerklärung und Hinweise; jede Schule ergänzt sie und gibt sie frei. Ohne diese Freigabe gibt es keine echten Daten.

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
| DZ6 | Halt auf Sicherheitsprotokollen: Grundlage im Vertrag | Klausel im Vertrag (Teil E) / eigenes Nutzungsreglement / keine Regel | Vorschlag: Klausel HV1–HV15 in Teil E der Vorlage (§3a); Halt aus eigenem Anlass der Plattform nur bei Sicherheitsvorfall und behördlicher Anordnung, mit Meldung an die Schule | BESCHLOSSEN 18.12.2026 (#265); bestätigt 02.01.2027 (#22, Frage 21b) |
| DZ7 | Datenschutzprüfung in den Modulen | immer voll / gestuft / je Modul | gestuft: Prüfung in allen Modulen, Auflagen-Register ab Personendaten, Beta-Regel ab «besonders schützenswert» (§6a) | BESCHLOSSEN 18.12.2026 (#137); Einarbeitung **Im Test** (#229) |
| DZ8 | Auslöser der Folgenabschätzung | nur die Datenklasse / nur DB B10 / beide | beide Auslöser nebeneinander; Datenklasse als Pflichtfeld im Steckbrief (§6a) | BESCHLOSSEN 18.12.2026 (#136) und 20.12.2026 (#232 Punkt 6); **Im Test** |
| DZ9 | Protokolle auf Admin-Seiten | alles mit Personenbezug weg / nur ungefilterte Logs weg / zusätzlich Recht für Personendaten | nur ungefilterte Logs sind Rohprotokolle; Felder mit Personendaten nur mit eigenem Recht (§6a) | BESCHLOSSEN 18.12.2026 (#133) und 20.12.2026 (#232 Punkt 5); **Im Test** |
| DZ10 | Glossary-Einbindung in Produktion | sofort / nach den Auflagen | erst nach den Auflagen (§6a) | BESCHLOSSEN 18.12.2026 (#138); **Im Test** |
| DZ11 | AHV-Nummer | je Modul / eine Regel für alle | eine Regel für alle Module (§6b): nur die Registry führt sie; Übertritt ohne Einwilligung; Klassenlehrperson und Erziehungsberechtigte kontrollieren sie, auf dem Übergabedokument, gedruckt oder digital unterschrieben | BESCHLOSSEN 02.01.2027 (Antwort zur Kachel, mit Anpassung zu Sicht und Druck) |

## 9. Quellen

- MBA Kanton Zürich: Informationsklassifizierung (IKT-Grundversorgung Sek II)
- DSB Kanton Zürich: Leitfaden Bearbeiten im Auftrag; Merkblatt Cloud Computing; Merkblatt Nutzung der
  Cloud-Produkte von US-Unternehmen; Leitfaden Verschlüsselung der Daten im Rahmen der Auslagerung; Leitfaden
  Informationssicherheit in Volksschulen
- Regierungsrat Kanton Zürich: AGB Datenbearbeitung durch Dritte (24.06.2015)
- Staatsarchiv Kanton Zürich: Leitfaden Informationsverwaltung und Archivierung für Gemeinden
- AHVG Art. 153c bis 153i (Stand 01.01.2027), AHVV Art. 134ter; Volksschulgesetz § 3b; Bildungsgesetz § 6a; Handbuch der Bildungsstatistik 2026

## 10. Verlauf

- 25.11.2026: Konzept angelegt (#78), DZ1–DZ5 im Chat entschieden.
- 18.12.2026: DZ6 entschieden – Halt aus eigenem Anlass der Plattform nur bei Sicherheitsvorfall und behördlicher Anordnung, mit Meldung.
- 18.12.2026: §3a und DZ6 – Vorschlag für die Klausel zum Halt auf Sicherheitsprotokollen im Vertrag (Vorlage Teil E, #265).
- 20.12.2026: §6a mit DZ7–DZ10 – Regeln für jedes Modul aus den Prüfpunkten #133, #136, #137, #138 und den Auslegungen aus #232 (#229).
- 02.01.2027: §6b und DZ11 – AHV-Nummer, eine Regel für alle Module.
