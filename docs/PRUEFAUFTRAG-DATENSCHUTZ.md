# Prüfauftrag: Datenschutzregeln rechtlich gegenlesen (#22)

Stand: 02.01.2027 · Status: **In Arbeit** – Projektverantwortliche:r prüft die Fragen seit dem 02.01.2027 selbst und abschliessend
([KONZEPT-DATENSCHUTZ-ZH.md](KONZEPT-DATENSCHUTZ-ZH.md) §7). «Bestätigt» heisst intern geprüft, nicht rechtlich begutachtet.

Dieses Dokument ist die Unterlage für die Prüfung der Datenschutzregeln. Es sammelt alle Punkte, die in den Konzepten mit
«ZU PRÜFEN (#22)» markiert sind, damit sie in einem Durchgang gelesen werden können. Geprüft wird vor dem ersten
produktiven Release eines Moduls mit Personendaten, zusammen mit den Löschfristen im Glossary (EduKSX-Glossary #278).

## 1. Unterlagen

- [API-Standard C9](KONZEPT-API-GUIDELINE.md) (Datenschutz nach DSGVO und IDG) und C4 (Datenklassen)
- [DB-Standard](KONZEPT-DB-GUIDELINE.md) B2, B2a, B2b, B3, B7 bis B14 (B13 mit EB1–EB8)
- [KONZEPT-DATENSCHUTZ-ZH.md](KONZEPT-DATENSCHUTZ-ZH.md) und die Vorlage
  [AUFTRAGSBEARBEITUNG-ZH.md](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md), darin Teil E (Halt auf Sicherheitsprotokollen)
- [KONZEPT-ROLLEN.md](KONZEPT-ROLLEN.md) §7 (Minderjährige), §8a HI6 und §8c (zweite Person an kleinen Schulen), §8d (Protokoll der Plattform)
- KONZEPT-IDENT, KONZEPT-ANMELDUNG, KONZEPT-CONNECT, KONZEPT-PROTOKOLLIERUNG, KONZEPT-BESTANDSABGLEICH und MODULE-UEBERSICHT, soweit
  die Fragen darauf verweisen

## 2. Fragen

| Nr. | Frage | Fundstelle | Vorschlag im Konzept | Rückmeldung | Status |
| --- | --- | --- | --- | --- | --- |
| 1 | Setzen die Regeln zu Zweck, Datenklassen, Verzeichnis, Auskunft (`/me/data-export`), Löschung, Datenort und Folgenabschätzung IDG (Kanton Zürich), DSG und DSGVO richtig um? | API C9 | wie beschrieben | bestätigt, Datenort aber **nur Schweiz** statt Schweiz oder EU; C9 nachgeführt (02.01.2027) | 🟢 Erledigt |
| 2 | Frist der API-Protokolle | API C9 | 90 Tage | bestätigt (Kachel 02.01.2027) | 🟢 Erledigt |
| 3 | Frist der Datenexporte (Download der Auskunft) | API C9 | 7 Tage | bestätigt (Kachel 02.01.2027) | 🟢 Erledigt |
| 4 | Aufbewahrung der Historie, des Sicherheitsprotokolls und der Prüfpunkte | DB B9, DB-E15 | solange das Objekt besteht, 1 Jahr, 10 Jahre | bestätigt (Kachel 02.01.2027) | 🟢 Erledigt |
| 5 | Löschen, Wiederherstellungsfrist und «anbieten, dann löschen»: Fristen und zuständiges Archiv je Unterlagenart | DB B3, DATENSCHUTZ-ZH §5 | Erinnerung nach 90 Tagen, nie stillschweigend löschen | bestätigt (Kachel 02.01.2027); das zuständige Archiv nennt jede Schule | 🟢 Erledigt |
| 6 | Zuordnung der Datenklassen zu den Stufen des Kantons | DATENSCHUTZ-ZH §2 (DZ1) | personenbezogen = intern, besonders schützenswert = vertraulich | bestätigt (Kachel 02.01.2027) | 🟢 Erledigt |
| 7 | Grenzfälle mit Merkmal «erhöhter Schutz»: Sind AHV-Nummer, Sperrvermerke, Sorge- und Auskunftsrecht, Nationalität und Heimatort, Sprachen und Dolmetschbedarf, Freitext-Notizen richtig als «personenbezogen» eingestuft, oder sind einzelne besondere Personendaten nach § 3 Abs. 4 IDG? | DB B2a (#129) | personenbezogen mit Merkmal | bestätigt (Kachel 02.01.2027); die Aufenthaltsbewilligung klärt Frage 33 | 🟢 Erledigt |
| 8 | Gelten die AGB «Datenbearbeitung durch Dritte» für Gemeinden und Schulgemeinden unverändert? | DATENSCHUTZ-ZH §3 (DZ2) | unverändert übernehmen | bestätigt (Kachel 02.01.2027) | 🟢 Erledigt |
| 9 | Verschlüsselung der Ablage und Trennung der Schlüssel vom Anbieter: Abgleich mit dem Leitfaden der DSB | DATENSCHUTZ-ZH §4, DB C2 | nach DB C2 | abgeglichen; Vorlage um Schlüsselklausel und Risikobeurteilung ergänzt, Berufsgeheimnis ausgeschlossen (Kachel 02.01.2027) | 🟢 Erledigt |
| 10 | Cloudflare vor Verwaltungsoberflächen des Betriebs | DATENSCHUTZ-ZH §4 (DZ3) | zulässig, keine Daten der Module | bestätigt; die Ausnahme bei einem Angriff gilt nur noch für Seiten ohne Anmeldung und ohne Personendaten (Kacheln 02.01.2027; MarKusSX-Operation #519) | 🟢 Erledigt |
| 11 | Minderjährige: Altersgrenzen und Ende der Einsicht der Eltern | KONZEPT-ROLLEN §7 (RO4) | wie beschrieben | Ende mit 18; vorher sperrt die Schule auf Wunsch der jugendlichen Person einzelne Angaben (Kachel 02.01.2027) | 🟢 Erledigt |
| 12 | Datenschutz-Folgenabschätzung und Vorabkontrolle: Reicht die Einschätzung je Modul, und wer reicht ein? | DB B10, [DATENSCHUTZ.md](DATENSCHUTZ.md) (#169) | DSFA je Modul, Einreichen durch das öffentliche Organ | bestätigt: EduKSX bereitet je Modul vor, die Schule ergänzt und reicht ein (Kachel 02.01.2027) | 🟢 Erledigt |
| 13 | Löschfristen im Glossary | EduKSX-Glossary #278 | siehe dort | bereits entschieden am 03.12.2026: Fristen im Löschkonzept des Glossary festgelegt, keine externe Prüfung (EduKSX-Glossary #278, #576) | 🟢 Erledigt |
| 14 | Baustein «Datensicherung» im Core: Erweitert er die Vorabkontrolle? Genügen 30 Tage Verbleib gelöschter Daten in Einzelsnapshots? Meldepflicht nach IDG bei abhandengekommener Datei oder Schlüssel | [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md) SI14, §4.3 (#246) | 30 Tage; Nachtrag der Folgenabschätzung je Modul | – | Offen |
| 15 | Sperrvermerke: Genügt es, gesperrte Angaben für alle ohne eigenes Recht zu unterdrücken und nur einen neutralen Hinweis zu zeigen? Ist der Schnitt der Rechte nach Zweck (Identifikator, Sorge und Auskunft, Abholung, Verständigung, Herkunft, gesperrte Angaben, Sperrvermerke, Notizen) angemessen? Darf die Tatsache einer Einschränkung für alle mit Recht auf die Person erkennbar sein? | DB B2b Ziffer 1 und 2 (#247) | unterdrücken mit neutralem Hinweis, Tatsache erkennbar, Art und Gegenpartei nicht; Schnitt nach Zweck verbindlich | – | Offen |
| 16 | Auskunft und Sperrvermerke: Darf die automatische Auskunft Sperrvermerke zum Schutz Dritter und die gedeckten Angaben ohne Mitteilung im Einzelfall weglassen, wenn jede Auskunft denselben festen Hinweis trägt? Wie verhält sich das zur Begründungspflicht bei eingeschränktem Zugang nach IDG, und wer entscheidet im Einzelfall? | DB B2b Ziffer 3, DB B8 (#247) | automatisch filtern, fester Satz, Einzelfall beim öffentlichen Organ | – | Offen |
| 17 | Eingeschränkte Bearbeitung: Verlangt das IDG ein vollständiges Ausblenden, oder genügt ein Bestreitungsvermerk an der strittigen Angabe? Ist das Ausblenden mit der Aufgabe der Schule vereinbar (Unterricht, Notfallkontakt)? Dürfen Löschfristen während eines strittigen Verfahrens weiterlaufen? Zu DB-E38 (#417, entschieden am 24.12.2026): (1) Darf die Löschung warten, solange die Bearbeitung eingeschränkt ist, obwohl die Frist abgelaufen ist, oder braucht das Behalten über die Frist hinaus immer einen Halt bzw. eine eigene Grundlage? (2) Ist eine Nachfrist von 30 Tagen nach dem Ende der Einschränkung verhältnismässig? (3) Genügt ein Datum der Überprüfung von höchstens einem Jahr mit bestätigter Verlängerung, oder braucht es eine feste Höchstdauer? (4) Gilt dasselbe für Einschränkungen, die das Modul selbst setzt (ruhende und inaktive Konten), oder nur für jene auf Verlangen der Person? (5) Muss die Person erfahren, dass ihre Daten nur noch wegen der Einschränkung bestehen? (6) Geht das Löschgesuch der Person einer Einschränkung vor, die nicht sie verlangt hat? (7) Sind erneute Einschränkung und mehrfache Verlängerung nach Fristablauf zulässig, und braucht es eine Höchstdauer? (8) Wie verhält sich die Anbietepflicht ans Archiv zur Einschränkung? (9) Gilt ein Halt auch für Fachdaten ausserhalb des Protokolls? | DB B13 EB1–EB8 (#253), DB-E38 (#417) | Anzeigename bleibt, übrige Angaben ausgeblendet, offener Hinweis; Fristen laufen weiter, ausser ein Halt gilt. Seit 24.12.2026 (#417): Frist läuft weiter, Löschung wartet bis zum Ende der Einschränkung, Nachfrist 30 Tage, Datum der Überprüfung Pflicht | – | Offen |
| 18 | Eingeschränkte Bearbeitung, Reihenfolge der Prüfung: Darf eine Person, die den Eintrag nicht sehen darf, an der Antwort auf einen Schreibversuch erkennen, dass die Bearbeitung eingeschränkt ist? Darf ein Konto, das den Eintrag nur schreiben, aber nicht sehen darf (Import, Servicekonto), den Zustand an der Antwort erkennen? | DB B13 EB7, DB-E30, DB-E31 (EduKSX-Core #330, #346) | ohne Lese- und Schreibrecht nein: Mandant und Leserecht zuerst, die Antwort ist dieselbe wie ohne Einschränkung. Nur mit Schreibrecht ja (entschieden am 18.12.2026, Kachel): Das Konto erkennt den Zustand ohnehin am gescheiterten Schreibzugriff; die Antwort nennt nur Code und gesendete ID | – | Offen |
| 19 | Eingeschränkte Bearbeitung, Protokoll: Sind 5 Jahre für die Einträge zu Setzen, Überprüfen, Antrag, Bestätigung, Ablehnung des Antrags, Verfall und Einsicht angemessen (Kategorie «Besonders schützenswerte Daten und Bekanntgaben», DB B9) und 12 Monate für abgewiesene Versuche und Erinnerungen? Darf die Geschäftsnummer in diesen Einträgen bis zum Fristende bleiben, nachdem der Datensatz gelöscht ist (sie bleibt über das Dossier personenbeziehbar)? Ist es angemessen, abgewiesene Schreibversuche auf einen eingeschränkten Eintrag zu protokollieren (Konto, Ressource, Datensatz-Referenz, ohne Nutzdaten), und soll die betroffene Person erfahren, wer es versucht hat? | DB B9, DB B13 EB8, DB-E32, DB-E33; Core-Konzept E84 g, F87 d (EduKSX-Core #330, #346) | gestuft, entschieden am 18.12.2026 (Kachel): 5 Jahre bzw. 12 Monate; der Eintrag zum Entfernen beim Löschen nennt nur die Einschränkung und die Ressource, nicht den Datensatz. Entschieden am 18.12.2026 (Kachel, EduKSX-Core #346): Beim Löschen des Datensatzes wird seine Referenz in allen Einträgen geleert, die Geschäftsnummer bleibt bis zum Fristende; abgewiesene Schreibversuche protokolliert der Core einheitlich, 12 Monate, ohne Nutzdaten, nicht zur Auswertung von Verhalten oder Leistung | – | Offen |
| 20 | Eingeschränkte Bearbeitung, kleine Schulen: Genügt die Bestätigung der Aufhebung durch das Schulpräsidium, wenn keine zweite Person das Recht hat, und darf Ident dem Modul dafür die Besetzung als Stufe (keine, eine, mehrere Personen) ohne Kennungen melden? Zusammen mit dem Halt (HI6) | KONZEPT-ROLLEN §8a HI6, §8c (RO15); Core-Konzept E84 h | nur das Schulpräsidium, ohne Einsicht in Datensatz und Inhalt | – | Offen |
| 21 | Sicherheitsprotokoll der Plattform: Auf welche Aufgabe und Grundlage stützt sich das Lesen schulübergreifender Einträge durch den Betreiber (Bearbeiten im Auftrag), und was muss der Vertrag regeln? Genügt eine Karenz von 12 Monaten nach dem Ende der Betriebsrolle? Müssen Schulen informiert werden, wenn Konten ihrer Angehörigen nach einem Vorfall gesichtet werden? Ist die Auskunft zu zweit bei Betreibern ohne dritte Person vertretbar? | KONZEPT-ROLLEN §8d (RO16), EduKSX-Core #333 | eigene Rolle, nie zusammen mit der Betriebsrolle, Karenz 12 Monate; kein produktives Lesen vor der Klärung | – | Offen |
| 21b | Halt auf Sicherheitsprotokollen: Tragen § 5, § 7, § 8, § 9 und § 20 f. IDG, § 13 IVSV und das Verfahrensrecht eine Aufbewahrung über die Frist hinaus (höchstens 5 Jahre je Halt, Einträge zum Halt bis zu dessen Ende und danach 12 Monate)? Genügt dafür eine Klausel im Vertrag über das Bearbeiten im Auftrag, oder braucht die Schule eine eigene Grundlage (Reglement)? Darf die Plattform als Auftragsbearbeiterin aus eigenem Anlass halten, wenn die Klausel das als Weisung im Voraus vorsieht und sie die Schule benachrichtigt? Ist die Schule für das Protokoll der Plattform (Betreiberbefehle) überhaupt verantwortlich? Braucht es eine Obergrenze je Geschäftsfall (mehrere Halte nacheinander)? Verlangt die längere Aufbewahrung einen Nachtrag der Folgenabschätzung bzw. der Vorabkontrolle (§ 10 IDG)? Genügt die Geheimhaltungspflicht des Betriebspersonals? Dazu die Punkte der Spalte «Fachperson» in Teil E (HV2–HV12, HV14, HV15), darunter die Meldung, wenn die Kontaktstelle betroffen ist, und die Berichtigung im unveränderbaren Protokoll | DATENSCHUTZ-ZH §3a (DZ6), Vorlage Teil E, DB A7a Regel 8, KONZEPT-ROLLEN §8a HI11 (#265) | Klausel HV1–HV15; eigener Anlass nur bei Sicherheitsvorfall der Plattform und behördlicher Anordnung | – | Offen |
| 22 | Geschützte Werte: Sind die Vorlage der Rollen je Feld, der Zweck aus dem Vorgang, der Inhalt des Protokolls und die Fristen angemessen? Genügt es, dass zusätzlich die zuständige Stelle jeder Schule die Regel vor dem Einsatz mit echten Daten prüft? | KONZEPT-ROLLEN §5 GW1 bis GW6, KONZEPT-PROTOKOLLIERUNG §3a (#461) | 12 Monate bei erhöhtem Schutz, 5 Jahre bei besonders schützenswerten Daten | – | Offen |
| 23 | Übertritt: Rechtsgrundlage der Weitergabe zwischen abgebender und aufnehmender Schule, Auftragsverhältnis, Bekanntgabe von Personaldaten an Ident, Frist von 12 Monaten in Ident | KONZEPT-IDENT UT11, UT13 | wie beschrieben | – | Offen |
| 24 | Zugang ohne Konto für abgebende Lehrpersonen mit besonders schützenswerten Angaben: Ist die enge Ausnahme verhältnismässig? | KONZEPT-IDENT UT9 (#486) | zweiter Kanal für den Code, zweite Person, höchstens 90 Tage | – | Offen |
| 25 | Elternzugang ohne Brief mit voller Sicht: Genügt der Einmalcode an die bestätigte Adresse, und was muss die Folgenabschätzung dazu sagen? | KONZEPT-ROLLEN RO21 c (#484) | nur auf Wunsch, Vorgabe aus, Auflagen 89 bis 96 | – | Offen |
| 26 | Portal: Rechtsgrundlage, Fristen je Datenart, Folgenabschätzung und Vorabkontrolle für Noten, Prüfungsresultate, Journal und Absenzen | MODULE-UEBERSICHT §3 (#480), Auflagen 104 und 105 | keine echten Daten vor der Klärung | – | Offen |
| 27 | Modulzuweisungen und Übergabe lokaler Rollen: Aufgabe und Rechtsgrundlage der Schule, Befristung und Merker | KONZEPT-ROLLEN VM6, VM16, UE7, UE12, UE13 | höchstens 12 Monate | – | Offen |
| 28 | Wechsel zwischen lokaler Anmeldung und Ident: Genügen die Fristen für ruhende Rollen? | KONZEPT-ROLLEN §8h (MX) | 30 Tage, 12 Monate, 7 Tage | – | Offen |
| 29 | Konten ausserhalb von Edulog: Ausschluss der Lernenden, Schlüssel-Hash nach einer Ablehnung | KONZEPT-IDENT ZK6, ZK20 | Ausschluss durch die Schule, 30 Tage | – | Offen |
| 30 | Selbstregistrierung: Rechtsgrundlage je Schule | KONZEPT-ANMELDUNG RG11 | wie beschrieben | – | Offen |
| 31 | Passkeys: Lernende ohne Einwilligung der Eltern, Mitarbeitende ohne Zwang zum privaten Gerät | KONZEPT-ANMELDUNG PL8, PP5 | wie beschrieben | – | Offen |
| 32 | Connect: Fristen für abgelöste Kennungen, beendete Zuordnungen und unbestätigte Vorschläge | KONZEPT-CONNECT | Dauer noch offen | – | Offen |
| 33 | Angaben zu Herkunft, Sprache und Aufenthalt, Formular im Übertritt | DB B2a, RS7, RS10, DB-E35 bis DB-E37 | nach Zweck getrennt, Aufenthalt wie besonders schützenswert | – | Offen |
| 34 | Bestandsabgleich: Wie verhalten sich die Sperre, das absichtlich offen gelassene Konto und eine verlangte Löschung zueinander? | KONZEPT-BESTANDSABGLEICH BA20 und Abschnitt zur Löschung | wie beschrieben | – | Offen |
| 35 | Gesperrte und ruhende Konten: Sind die Fristen und das Öffnen angemessen? | KONZEPT-ANMELDUNG VK4, KONZEPT-ROLLEN GR8, GR11, PE8 | wie beschrieben | – | Offen |
| 36 | Mailprotokoll: Sind 90 Tage für die maskierte Adresse, den Zeitpunkt und den Status angemessen? | KONZEPT-ADMINSEITEN E3-3 | 90 Tage | – | Offen |
| 37 | Rückseite mit Fördermassnahmen ohne Konto: Zweck und Rechtsgrundlage der Unterschrift, Druck durch die abgebende Lehrperson, Sicht unter Lehrpersonen derselben Klasse, Bearbeitung des Papiers durch das Sekretariat, Archivpflicht | KONZEPT-IDENT UT9, Nachtrag vom 02.01.2027 | unter Bedingungen zulässig | – | Offen |
| 38 | Rückseite ohne Konto: digitale Unterschrift über einen externen Dienst und Unterschrift vor Ort; Vertrag, Datenstandort, Kopien bei den Unterzeichnenden, Laufzeit, Rechtswirkung, Folgenabschätzung | KONZEPT-IDENT UT9 n bis q, Kachel vom 02.01.2027 | unter Bedingungen zulässig, bis dahin gesperrt | – | Offen |

## 3. Ablauf

| Schritt | Wer | Status |
| --- | --- | --- |
| Prüfende Stelle bestimmen | Projektverantwortliche:r, entschieden am 02.01.2027 | 🟢 Erledigt |
| Fragen einzeln vorlegen und beantworten | Agent und Projektverantwortliche:r | In Arbeit |
| Rückmeldungen in der Spalte «Rückmeldung» festhalten, ohne Namen und ohne Personendaten | Projektverantwortliche:r bzw. Agent | Offen |
| Standards nachführen (je Änderung ein Issue `konzept-anpassung`) | Agent nach Freigabe | Offen |
| Vermerk «ZU PRÜFEN (#22)» in den Konzepten entfernen | Agent nach Freigabe | Offen |

Dringend vor der ersten echten Schule sind die Fragen 1, 5, 7, 8, 12, 21, 21b, 22 bis 25 und 31; mit Selbstregistrierung auch 30.

## 4. Verlauf

- 02.01.2027: Prüfung durch Projektverantwortliche:r statt durch eine Fachperson (Kachel, #22); Text für die Anfrage entfernt. Fragen 1 bis 13 beantwortet; Frage 1 mit Änderung: Datenort nur Schweiz.
- 02.01.2027: Fragen 36 (Mailprotokoll) und 37 (Rückseite ohne Konto) ergänzt.
- 01.01.2027: Fragen 22 bis 35 aus den Konzepten seit dem 18.12.2026 ergänzt, Text für die Anfrage.
- 18.12.2026: Fragen 18 und 19 ergänzt: Konto nur mit Schreibrecht (DB-E31), Datensatz-Referenz nach dem Löschen
  (DB-E32), Protokoll des abgewiesenen Schreibversuchs (DB-E33); EduKSX-Core #346.
- 18.12.2026: Frage 21 zum Sicherheitsprotokoll der Plattform ergänzt (EduKSX-Core #333).
- 18.12.2026: Frage 21 zum Halt auf Sicherheitsprotokollen im Vertrag ergänzt (#265).
- 18.12.2026: Fragen 18 bis 20 zur eingeschränkten Bearbeitung ergänzt (EduKSX-Core #330).
- 18.12.2026: Frage 14 zum Baustein «Datensicherung» ergänzt (#246).
- 18.12.2026: Angelegt (#22); Fragen aus den Konzepten zusammengetragen, Grenzfälle aus #129 ergänzt.
