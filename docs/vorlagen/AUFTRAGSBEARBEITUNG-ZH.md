# Vorlage: Bearbeiten im Auftrag für Schulen im Kanton Zürich

Vorlage nach [KONZEPT-DATENSCHUTZ-ZH.md](../KONZEPT-DATENSCHUTZ-ZH.md) §3 und §6 (#78). Arbeitshilfe, keine
Rechtsberatung; intern geprüft am 02.01.2027 (#22), nicht rechtlich begutachtet. Felder in `[eckigen Klammern]` je Kunde
ausfüllen.

## Teil A · Vereinbarung

**Grundlage:** Es gelten die «Allgemeinen datenschutzrechtlichen Geschäftsbedingungen bei der Datenbearbeitung durch
Dritte» des Regierungsrats des Kantons Zürich (AGB Datenbearbeitung durch Dritte) in der jeweils gültigen Fassung.
Diese Vereinbarung ergänzt sie; bei Widerspruch gehen die AGB vor.

| Punkt | Angabe |
| --- | --- |
| Auftraggeberin (öffentliches Organ) | [Schule, Adresse, verantwortliche Stelle] |
| Auftragnehmerin | [Betreiberin EduKSX, Adresse, Kontakt Datenschutz] |
| Module | [z. B. Intranet, Glossary] |
| Betriebsart je Modul | [zentral / isoliert / selbst gehostet] (Plattform 4.2) |
| Höchste Stufe je Modul | [öffentlich / intern / vertraulich] (KONZEPT-DATENSCHUTZ-ZH §2) |
| Kategorien betroffener Personen | [Lehrpersonen, Mitarbeitende, Schülerinnen und Schüler, Eltern …] |
| Zweck und Rechtsgrundlage | aus dem Verzeichnis der Bearbeitungen je Modul ([DATENSCHUTZ-VERZEICHNIS.md](DATENSCHUTZ-VERZEICHNIS.md)) |
| Datenort | Schweiz (Infomaniak), auch für Sicherungen, Protokolle und alle Unterauftragnehmer; Fernzugriff aus dem Ausland: [keiner / Angabe]; keine Personendaten über Cloudflare oder in dev (KONZEPT-DATENSCHUTZ-ZH §4) |
| Unterauftragnehmer | [Infomaniak … – nur mit Zustimmung der Auftraggeberin ändern] |
| Schlüssel der Verschlüsselung | Die Schlüssel liegen bei der Auftragnehmerin, getrennt vom Hoster. Der laufende Betrieb (Anwendung, Sicherung) nutzt sie im Rahmen dieses Auftrags. **Darüber hinaus setzt die Auftragnehmerin einen Schlüssel nur auf ausdrückliche Anfrage und mit ausdrücklicher Einwilligung der Auftraggeberin ein, um auf Daten zuzugreifen**, und nur soweit es für die Aufgabe unabdingbar ist; jeder solche Zugriff wird festgehalten. Die Auftraggeberin beurteilt das Risiko in Teil C |
| Sicherheitsprotokoll der Plattform | Einträge ohne Zuordnung zu einer Schule liest nur eine eigene Rolle der Auftragnehmerin, nie wer den Betrieb führt oder in den letzten 12 Monaten führte, und nur für Vorfälle, Auskunft und Nachweis (KONZEPT-ROLLEN §8d). Werden nach einem Vorfall Einträge zu Konten der Auftraggeberin gesichtet, wird sie informiert, ohne Namen |
| Berufsgeheimnis | Daten unter einem Berufsgeheimnis (Art. 321 StGB, z. B. Schulärztin, Schulpsychologie) sind **ausgeschlossen**, bis ein eigener Entscheid vorliegt |
| Sicherung und Wiederherstellung | RPO/RTO nach DB-Standard C2; monatlicher Restore-Test mit Protokoll |
| Fristen, Löschung, Archiv | Fristen je Tabelle (DB B9); «anbieten, dann löschen» mit Export PDF/A + CSV (DB B3) |
| Meldung von Verletzungen | Die Auftragnehmerin meldet sofort, spätestens innert 24 Stunden ab Kenntnis, auch bei Verdacht und am Wochenende, an [Funktion, Kontakt]. Die Auftraggeberin meldet der Datenschutzbeauftragten (§ 12a IDG) und prüft die Information der betroffenen Personen (DB B13) |
| Handlungen auf Auftrag der Auftraggeberin | Zweite Person beim Verknüpfen eines Kontos (KONZEPT-ANMELDUNG VK4 g) und Eintragen von Rollen (KONZEPT-ROLLEN VM22 j), nur auf schriftlichen Auftrag; berechtigte Personen: [Funktionen] |
| Eigene Dienste der Auftraggeberin | [Dienst, z. B. Microsoft oder Google]: Die Auftraggeberin bestätigt vor dem Einschalten, dass sie Vertrag und Risiko geprüft hat, am [Datum] |
| Auskunft und Export | Export «alle Daten einer Person» (DB B8, API C9) |
| Halt auf Sicherheitsprotokollen | nach Teil E; Kontaktstelle der Auftraggeberin für Verlangen und Meldungen: [Funktion, Adresse] |
| Ende der Zusammenarbeit | vollständiger Export, danach Löschung mit Bestätigung |
| Unterschriften | [Ort, Datum, Unterschrift beider Parteien; Genehmigung der vorgesetzten Stelle, falls nötig] |

## Teil B · Abgleich mit dem Leitfaden «Bearbeiten im Auftrag» der DSB

Je Punkt aus **Anhang 2** (Informationssicherheitsmassnahmen) und **Anhang 3** (Kriterien für die Vertragsprüfung)
des Leitfadens eine Zeile: wie EduKSX ihn erfüllt und wo der Nachweis steht. Die Punkte werden aus der jeweils gültigen
Fassung des Leitfadens übernommen (nicht hier abgeschrieben, damit die Vorlage nicht veraltet).

| Leitfaden (Anhang, Punkt) | Umsetzung in EduKSX | Nachweis | Offen |
| --- | --- | --- | --- |
| [Anhang 2, …] | z. B. Mandantentrennung `organization_id` (DB B1), Verschlüsselung (DB C2), ASVS L2 (API C10) | [Konzept, Testprotokoll] | |
| [Anhang 3, …] | z. B. Unterauftragnehmer, Datenort, Löschung (Teil A) | [Abschnitt] | |

## Teil C · Risikoanalyse je Anbieter (Merkblatt Cloud Computing)

| Anbieter | Daten | Risiken | Massnahmen | Restrisiko akzeptiert von |
| --- | --- | --- | --- | --- |
| Infomaniak | Fachdaten, Sicherungen | [z. B. Zugriff des Anbieters, Ausfall] | [Verschlüsselung, Schlüssel getrennt, Sicherung an zweitem Ort] | [Stelle, Datum] |

**Schlüssel bei der Auftragnehmerin** (Merkblatt «Verschlüsselung der Daten im Rahmen der Auslagerung» der DSB, V 2.3): Die Auftraggeberin
beurteilt, ob sie die Schlüssel selbst verwalten muss. Kriterien:

| Kriterium | Beurteilung der Auftraggeberin |
| --- | --- |
| Anzahl betroffener Personen | [ ] |
| Komplexität der Infrastruktur | [ ] |
| Risiko einer Persönlichkeitsverletzung nach Art der Informationen | [ ] |
| Ort der Datenbearbeitung | Schweiz; [ ] |
| Umfang der Kontrollen durch die Auftraggeberin | [ ] |
| Umfang der Sicherheitsmassnahmen der Auftragnehmerin | [ ] |
| Aktuelle Risikolage | [ ] |
| **Ergebnis** | [Schlüssel bei der Auftragnehmerin mit Klausel nach Teil A genügt / genügt nicht: kein Einsatz ohne eigene Lösung] |

## Teil D · Nachweis ISMS je Modul

Für das ISMS der Schule (Leitfaden Informationssicherheit in Volksschulen). Je Modul als `docs/NACHWEIS-ISMS.md`.

| Anforderung | Erfüllt durch das Modul | Erfüllt durch den Betrieb | Aufgabe der Schule |
| --- | --- | --- | --- |
| Zugriffsschutz | Rollen und Rechte, MFA für privilegierte Rollen | Härtung, Zugriff nur über VPN | Rollen zuweisen, Austritte melden |
| Protokollierung | Sicherheitsprotokoll, Lesezugriffe (DB B11) | Aufbewahrung, Auswertung | Kontrolle der Protokolle |
| Datensicherung | Export, Löschregister | Sicherung, Restore-Test | – |
| [weitere] | | | |

## Teil E · Halt auf Sicherheitsprotokollen

Vorschlag nach [KONZEPT-DATENSCHUTZ-ZH.md](../KONZEPT-DATENSCHUTZ-ZH.md) §3a (DZ6, entschieden am 18.12.2026, #265). Als Klausel beschlossen am 02.01.2027 (#22,
[Prüfauftrag](../PRUEFAUFTRAG-DATENSCHUTZ.md) Frage 21b). **Status: Im Test**, bis der erste Vertrag geschlossen ist. Keine
Rechtsberatung.

Ein **Halt** nimmt eine benannte Auswahl von Einträgen eines Sicherheitsprotokolls von der fristgerechten Löschung aus,
solange ein Sicherheitsvorfall, ein Gesuch oder ein Verfahren läuft (DB-Standard A7a Regel 8; Höchstdauer, Überprüfung
und die Arten `incident`, `request`, `proceeding` nach dem Core-Konzept `docs/KONZEPT-ROLLEN.md`, E76). Nach der Recherche
vom 18.12.2026 regeln IDG, IDV und IVSV einen solchen Halt nicht ausdrücklich; darum hält die Vereinbarung fest, wann er zulässig ist, wie lange er dauert und
wer wen benachrichtigt. Es gibt zwei Protokolle:

- **Protokoll eines Moduls:** Den Halt beantragen und bestätigen berechtigte Personen der Auftraggeberin im Modul
  selbst (KONZEPT-ROLLEN §8a).
- **Protokoll der Plattform (Ident):** Den Halt setzt der Betrieb der Auftragnehmerin (KONZEPT-ROLLEN §8a, HI11).

### E.1 Klausel

Die Spalte «Prüfen» nennt, was die Schule vor der Unterschrift prüft oder prüfen lässt. Werte in `[eckigen Klammern]`
legen die Parteien fest.

| Nr. | Gegenstand | Regelung | Prüfen | Status |
| --- | --- | --- | --- | --- |
| HV1 | Begriff | Ein Halt nimmt eine benannte Auswahl von Einträgen eines Sicherheitsprotokolls von der Löschung nach Ablauf der Frist aus. Er ändert keinen Eintrag und erweitert keine Zugriffsrechte. Einen Halt über alle Einträge der Auftraggeberin gibt es nicht | – | Klausel beschlossen; Grundlage prüft die Schule |
| HV2 | Verantwortung | Die Auftraggeberin bleibt für die Einträge verantwortlich (§ 6 IDG). Die Auftragnehmerin setzt, verschiebt und hebt einen Halt nur nach diesem Teil auf. Für die Fälle nach HV6 gilt dieser Teil als im Voraus erteilte Weisung der Auftraggeberin | Genügt eine Weisung im Voraus für HV6, oder braucht es eine Weisung im Einzelfall? Ist die Auftraggeberin für das Protokoll der Plattform (Betreiberbefehle) überhaupt verantwortlich, oder ist die Auftragnehmerin für Teile davon selbst verantwortlich? | Klausel beschlossen; Grundlage prüft die Schule |
| HV3 | Anlässe (abschliessend) | a) **Sicherheitsvorfall** (`incident`): ein vermuteter oder festgestellter Vorfall der Informationssicherheit oder eine Verletzung des Datenschutzes, zu dessen Abklärung die Einträge nötig sind. b) **Gesuch** (`request`): ein hängiges Gesuch einer betroffenen Person um Zugang zu den eigenen Personendaten (Auskunftsgesuch nach DB-Standard A7a Regel 8), bis es rechtskräftig erledigt ist; als Erweiterung gegenüber Regel 8 vorgeschlagen: auch ein Gesuch um Berichtigung oder wegen widerrechtlicher Bearbeitung. c) **Verfahren** (`proceeding`): ein hängiges oder konkret angekündigtes straf-, zivil-, verwaltungs- oder aufsichtsrechtliches Verfahren oder die verbindliche Anordnung einer Behörde oder eines Gerichts. Einen Halt auf Vorrat gibt es nicht; ein Halt dient nie der Kontrolle von Leistung oder Verhalten | Tragen § 5, § 7, § 8 und § 20 f. IDG und das Verfahrensrecht diese drei Anlässe (E.2)? Fehlt ein Anlass, ist einer zu weit (Erweiterung in b)? | Klausel beschlossen; Grundlage prüft die Schule |
| HV4 | Halt auf dem Protokoll eines Moduls | Antrag und Bestätigung erfolgen im Modul durch zwei berechtigte Personen der Auftraggeberin; fehlt die zweite Person, bestätigt das Schulpräsidium, ohne Einsicht in die Einträge (KONZEPT-ROLLEN §8a, HI6). Die Auftragnehmerin stellt die Funktion bereit. Sie nimmt keine Einsicht in Anlass und Auswahl und setzt dort keinen Halt (HI2, HI10) | Bestätigung durch das Schulpräsidium (HI6, mit Core E84 h) | Klausel beschlossen; Grundlage prüft die Schule |
| HV5 | Halt auf dem Protokoll der Plattform auf Verlangen | Die Kontaktstelle der Auftraggeberin (Teil A) verlangt den Halt schriftlich und nennt Anlass, eigene Geschäftsnummer (ohne Personendaten), verantwortliche Person, Auswahl und Datum der Überprüfung. Die Auftragnehmerin setzt ihn innert `[2 Arbeitstagen]`. Zwei Personen des Betriebs handeln (Antrag und Bestätigung); wer von der Auswahl erfasst ist, wirkt nicht mit. Die Auswahl bleibt auf die Organisation der Auftraggeberin begrenzt. Die Auftragnehmerin bestätigt das Setzen und meldet Überprüfung und Ende wie in HV7 | Form des Verlangens (schriftlich, wer zeichnet) | Klausel beschlossen; Grundlage prüft die Schule |
| HV6 | Halt aus eigenem Anlass der Auftragnehmerin | Nur auf dem Protokoll der Plattform und nur in zwei Fällen: bei einem Sicherheitsvorfall der Plattform, soweit Einträge der Auftraggeberin zu dessen Abklärung nötig sind (HV3 a), und soweit eine Behörde oder ein Gericht die Auftragnehmerin verbindlich verpflichtet (HV3 c). Ein Halt zur Wahrung anderer eigener Interessen der Auftragnehmerin ist ausgeschlossen. HV5 Sätze 3 und 4 gelten (zwei Personen des Betriebs, keine Mitwirkung Erfasster, Begrenzung auf die Organisation) | Darf die Auftragnehmerin als Auftragsbearbeiterin überhaupt aus eigenem Anlass halten? Ist ein Halt zur Abwehr von Ansprüchen gegen sie zulässig und nötig? | Klausel beschlossen; Grundlage prüft die Schule |
| HV7 | Benachrichtigung der Auftraggeberin | Setzt die Auftragnehmerin einen Halt nach HV6, meldet sie das der Kontaktstelle schriftlich, unverzüglich und spätestens innert `[5 Arbeitstagen]`: Geschäftsnummer, Anlass, Art und Zeitraum der Auswahl, Datum des Setzens, Datum der Überprüfung und spätestes Ende. Ebenso meldet sie jedes Verschieben der Überprüfung und die Aufhebung. Die Meldung enthält keine Namen; die Geschäftsnummer enthält keine Personendaten. Namen aus der Auswahl erhält die Auftraggeberin nur auf schriftliches, begründetes Verlangen und über einen gesicherten Kanal. Ist die Kontaktstelle selbst von der Auswahl erfasst, geht die Meldung an das Schulpräsidium. Die Meldung ist im Geschäftsfall festgehalten. Sie unterbleibt nur, soweit und solange eine Behörde sie untersagt, und wird danach nachgeholt | Frist und Inhalt der Meldung; Verhältnis zur Meldung von Verletzungen (DB B13); Aufschub bei behördlichem Verbot (StPO); Empfänger, wenn die Kontaktstelle betroffen ist | Klausel beschlossen; Grundlage prüft die Schule |
| HV8 | Weisung der Auftraggeberin | Die Auftraggeberin kann jederzeit schriftlich verlangen, dass ein Halt nach HV6 aufgehoben oder enger gefasst wird. Die Auftragnehmerin folgt innert `[5 Arbeitstagen]`, ausser eine Behörde oder ein Gericht verpflichtet sie verbindlich; das teilt sie der Auftraggeberin mit, soweit es zulässig ist | Vorrang einer behördlichen Anordnung vor der Weisung | Klausel beschlossen; Grundlage prüft die Schule |
| HV9 | Dauer und Überprüfung | Ein Halt endet ausdrücklich, sobald der Anlass wegfällt, spätestens **5 Jahre** nach dem Setzen (Höchstdauer je Halt, Core-Konzept E76). Er trägt ein Datum der Überprüfung; überprüft wird mindestens jährlich. Eine überfällige Überprüfung wird gemeldet: im Modul den berechtigten Personen der Auftraggeberin, auf der Plattform dem Betrieb, der sie der Kontaktstelle weitermeldet. Nach dem Ende gilt wieder die ordentliche Frist: Einträge, deren Frist abgelaufen ist, löscht der nächste ordentliche Löschlauf | Höchstdauer 5 Jahre und Verhältnis zur Höchstfrist von zehn Jahren (§ 5 Abs. 2 IDG); ist ein neuer Halt für denselben Geschäftsfall zulässig, und braucht es eine Obergrenze je Geschäftsfall? | Klausel beschlossen; Grundlage prüft die Schule |
| HV10 | Einträge zum Halt selbst | Die Einträge zu einem Halt (Antrag, Bestätigung, Setzen, Verschieben, Meldung, Aufheben) bleiben, solange der Halt läuft, und danach **12 Monate**. Einträge zu abgelehnten, zurückgezogenen oder verfallenen Anträgen folgen der Grundfrist des Sicherheitsprotokolls (DB-Standard A7a Regel 8, B9) | Frist von 12 Monaten nach dem Ende | Klausel beschlossen; Grundlage prüft die Schule |
| HV11 | Zweckbindung und Zugriff | Gehaltene Einträge werden nur für den Anlass des Halts verwendet (§ 9 IDG). Das gilt auch für Kopien (HV13). Der Halt gibt niemandem Einsicht, der sie nicht ohnehin hat: im Modul nach den Rechten der Auftraggeberin, auf der Plattform nur der Betrieb. Die Auftragnehmerin gibt gehaltene Einträge nicht an Dritte bekannt; Begehren von Behörden leitet sie an die Auftraggeberin weiter, soweit das Recht es zulässt | Herausgabe an Behörden und Rolle der Auftragnehmerin dabei | Klausel beschlossen; Grundlage prüft die Schule |
| HV12 | Rechte der betroffenen Person | Die Auskunft bleibt unverändert. Berichtigt wird nicht am Eintrag (Einträge sind unveränderbar, DB-Standard A7a Regel 5), sondern durch einen Vermerk bei der Auftraggeberin. Die Löschung eines Kontos auf Gesuch wirkt nach DB-Standard A7a Regel 7 auch auf gehaltene Einträge; über ein Löschgesuch während eines Halts entscheidet die Auftraggeberin, die Auftragnehmerin löscht nur auf deren Weisung. Über die Protokollierung und die mögliche längere Aufbewahrung informiert die Auftraggeberin; die Auftragnehmerin stellt dafür einen Mustertext bereit | Darf die Löschung auf Gesuch einen laufenden Halt durchbrechen (vgl. HI8)? Berichtigung im unveränderbaren Protokoll; Informationspflicht der Schule | Klausel beschlossen; Grundlage prüft die Schule |
| HV13 | Sicherungen und Kopien | Ein Halt wirkt nicht auf Sicherungen und nicht auf die Kopie im Protokollspeicher; diese folgen ihrer eigenen Frist `[Dauer]` (DB-Standard A7a Regel 9). Beim Zurückspielen in ein laufendes System bleiben Protokoll und Halte aus dem laufenden System (DB-Standard C2). Die Zweckbindung nach HV11 gilt auch für Kopien | – | Klausel beschlossen; Grundlage prüft die Schule |
| HV14 | Nachweis | Die Auftragnehmerin gibt der Auftraggeberin auf Verlangen, mindestens `[jährlich]`, eine Liste der laufenden Halte auf dem Protokoll der Plattform, die ihre Organisation betreffen: Geschäftsnummer, Anlass, Art und Zeitraum der Auswahl (ohne Namen), Datum des Setzens, Datum der Überprüfung, spätestes Ende, dazu die seit der letzten Liste beendeten Halte | Umfang der Liste | Klausel beschlossen; Grundlage prüft die Schule |
| HV15 | Ende der Zusammenarbeit | Laufen beim Ende der Zusammenarbeit noch Halte, übergibt die Auftragnehmerin der Auftraggeberin die gehaltenen Einträge und die Einträge zum Halt, soweit sie die Organisation der Auftraggeberin betreffen, über einen gesicherten Kanal, hebt die Halte auf und löscht wie die übrigen Daten (Teil A), ausser eine Behörde oder ein Gericht verpflichtet sie verbindlich zur weiteren Aufbewahrung. Die Löschbestätigung nennt die Kopien und Sicherungen und deren Frist (HV13) | Vereinbar mit den Bestimmungen der AGB zu Rückgabe und Löschung? Die AGB gehen vor (Teil A). Darf die Auftraggeberin Einträge des Protokolls der Plattform erhalten (sie können Kennungen des Betriebspersonals enthalten)? | Klausel beschlossen; Grundlage prüft die Schule |

### E.2 Mögliche Grundlagen (Recherche vom 18.12.2026, keine Rechtsauskunft)

Die Fundstellen sind Hinweise für die Prüfung durch die Schule. Sie beziehen sich auf das IDG in der geltenden Fassung
(Nachtrag 125, Stand 1.7.2024; Paragrafen abgeglichen am 02.01.2027, #544). Ob die Totalrevision des IDG Paragrafen oder Inhalt ändert, wird nach
ihrem Inkrafttreten geprüft (#234).

| Grundlage | Hinweis | Status |
| --- | --- | --- |
| § 5 IDG, § 8 Abs. 1 Archivgesetz | Informationen werden so verwaltet, dass das Handeln nachvollziehbar bleibt und Rechenschaft möglich ist; nicht mehr benötigte Informationen höchstens zehn Jahre | Offen |
| § 6 IDG, § 25 IDV, Leitfaden «Bearbeiten im Auftrag» der DSB | Bearbeiten im Auftrag, schriftlicher Vertrag, Verantwortung bleibt beim öffentlichen Organ | Offen |
| § 7 IDG, § 13 lit. d und e IVSV | Schutzziele Zurechenbarkeit und Nachvollziehbarkeit; Protokollierung und Überwachung von Zugriffen und Änderungen als Massnahme. Eine Frist für Protokolle nennt die IVSV nicht | Offen |
| § 8 IDG | Geeignet und erforderlich für eine gesetzliche Aufgabe; belegt im Einzelfall durch Geschäftsnummer, Anlass und Überprüfung | Offen |
| § 9 IDG | Zweckbindung: keine andere Verwendung der gehaltenen Einträge | Offen |
| § 20 f. IDG | Zugang zu den eigenen Personendaten, Berichtigung; in hängigen Verfahren gilt das Verfahrensrecht (Anlass `request`) | Offen |
| Verfahrensrecht (Anlass `proceeding`) | Editions- und Aufbewahrungspflichten, z. B. nach StPO und ZPO, zu prüfen. Vorbild für die Formulierung: Datenschutzverordnung der Stadt Zürich (AS 236.100) Art. 9quater Abs. 3; die Bestimmung betrifft Aufzeichnungen und Protokolldateien der Videoüberwachung und gilt nur für die Stadt Zürich | Offen |

