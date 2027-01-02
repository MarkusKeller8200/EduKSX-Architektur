# Datenschutz – EduKSX-Architektur

Arbeitsgrundlage für den Datenschutz in diesem Projekt (aus der Start-Checkliste des GitHub-Blueprints). Sie hält
fest, was zu klären ist – sie ist **keine Aussage, dass das Projekt datenschutzkonform ist**. Jeder Punkt startet mit
Status **OFFEN** und wird erst nach Klärung durch Projektverantwortliche:r auf **BESCHLOSSEN** gesetzt (mit Datum und
Quelle bzw. Entscheid).

| Grundlage         | Wert                     |
| ----------------- | ------------------------ |
| Daten             | besonders schützenswert  |
| Schutzbedarf      | vertraulich              |
| Anwendbares Recht | IDG (Kanton Zürich), DSG |

Werte ändern: `[datenschutz]` in `.github/blueprint.toml`.

> **DSFA bzw. Vorabkontrolle (#169):** Für dieses Repository ist weder eine DSFA noch eine Vorabkontrolle nötig, weil es
> keine Personendaten bearbeitet. Die Pflicht entsteht je Modul beim öffentlichen Organ, das es einsetzt. Begründung unter
> [Entscheide](#entscheide); bestätigt durch Projektverantwortliche:r am 18.12.2026.

## Geltung der Abschnitte 1 bis 6

Dieses Repository bearbeitet selbst **keine Personendaten** (siehe oben, #169). Die Abschnitte 1 bis 6 beschreiben die
**Plattform**, für die es die Regeln setzt. Massgebend ist die genannte Fundstelle. «BESCHLOSSEN» heisst: Die Regel ist
beschlossen; ob ein Modul sie umsetzt, steht in [STAND-DER-UMSETZUNG.md](STAND-DER-UMSETZUNG.md). Verantwortlich je
Einsatz ist das öffentliche Organ, der Betrieb bearbeitet im Auftrag (DZ2, DB B7).

## 1. Datenfluss

**Status: In Arbeit** (Übersicht aus den Konzepten, 01.01.2027, #522). Offen: Rechtsgrundlage je Schule (nennt die Schule mit der Vorlage, #544), Verträge mit Edulog, Fremdsystemen und Mailversand vor dem Einschalten.

| Quelle | Verarbeitung | Ablage | Empfänger | Fundstelle | Status |
| --- | --- | --- | --- | --- | --- |
| Person selbst, Schulverwaltung, Anmeldeanbieter | Anmeldung und Konten | lokal je Modul; optional Ident mit Identität, Mitgliedschaften und Rollen, nie Fachinhalte | Module (pseudonyme Kennung, Organisation, Rollen; beim Anlegen und, nach FA9, beim Nachführen eines Kontos zusätzlich Name und, wo nötig, bestätigte E-Mail-Adresse, FA8, GR6) | AN1; [KONZEPT-IDENT.md](KONZEPT-IDENT.md) | BESCHLOSSEN |
| Edulog | Anmeldung und Rollenvorschlag | Ident | Organisations-Admin bestätigt | I6, I7 | BESCHLOSSEN; Vertrag ZU PRÜFEN |
| Schule | Fachdaten je Zweck, Rechtsgrundlage je Tabelle | eigene Datenbank bzw. eigenes Schema je Modul | Berechtigte der Organisation | DB B5, B9 | BESCHLOSSEN |
| Module | Austausch zwischen Modulen nur über APIs; Ereignisse nur mit Kennungen | beim führenden Modul | Module mit Scope | DB B5, API C9, Plattform S4 | BESCHLOSSEN |
| Fremdsysteme der Schule | Abgleich über Connectors und `connect` | Modul bzw. Fremdsystem | Schule | CONNECT §5b, Plattform §4.2 | BESCHLOSSEN; Rechtsgrundlage und Verträge ZU PRÜFEN |
| Module und Ident | Mailversand | Warteschlange verschlüsselt | Empfängerin oder Empfänger | EL12, RG7 | BESCHLOSSEN; Versand aus Ident ZU PRÜFEN |
| Betrieb | prod und test in der Schweiz; dev nur mit erfundenen oder anonymisierten Daten; keine Moduldaten bei Cloudflare und GitHub | siehe Abschnitte 4 und 5 | Betrieb im Auftrag | DZ3, DB B12 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Fragen 1 und 10) |

## 2. Aufbewahrung und Löschung

**Status: In Arbeit** (Übersicht aus den Konzepten, 01.01.2027, #522). Fristen bestätigt 02.01.2027 (#22, Frage 5); das Archiv nennt jede Schule.

| Datenart | Frist | Löschung und Nachweis | Fundstelle | Status |
| --- | --- | --- | --- | --- |
| Fachdaten | je Tabelle im Modul festgelegt; Papierkorb ab Werk 30 Tage, auf Verlangen sofort | Löschregister ausserhalb der Datenbank | DB B3, B9 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 5) |
| Unterlagen mit Archivpflicht | nach Fristablauf zuerst Archivangebot | erst nach Antwort der Schule löschen | DZ4 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 5) |
| Fachliche Historie | solange das Objekt besteht | mit der endgültigen Löschung | DB B9 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 4) |
| Sicherheitsprotokoll | 1 Jahr, Rechteverwaltung und besonders schützenswerte Daten bis 5 Jahre; Halt verlängert | leere Hülle, Eintrag je Löschlauf | DB A7a, B9 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 4) |
| Anzeige geschützter Werte | 12 Monate bzw. 5 Jahre | wie Sicherheitsprotokoll | [PROTOKOLLIERUNG §3a](KONZEPT-PROTOKOLLIERUNG.md) | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 22) |
| Anwendungs-, Job- und Zugriffsprotokoll | höchstens 30 bzw. 90 Tage | Protokollspeicher des Betriebs | [PROTOKOLLIERUNG §3](KONZEPT-PROTOKOLLIERUNG.md) | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 2) |
| Datenexporte der Auskunft | Download höchstens 7 Tage | selbsttätig | API C9 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 3) |
| Auskunft durch die Administration | keine Ablage auf dem Server | Übertragung beim Abruf | [ADMINSEITEN](KONZEPT-ADMINSEITEN.md) E4-4 | BESCHLOSSEN |
| Mailprotokoll | 90 Tage ab Versand | täglicher Löschlauf; maskierte Adresse, ohne Inhalt und Betreff | [ADMINSEITEN](KONZEPT-ADMINSEITEN.md) E3-3 | BESCHLOSSEN; Frist bestätigt 02.01.2027 (#22, Frage 36) |
| Ausgetretene und gelöschte Konten | Sperre oder Löschung nach Ereignis aus Ident bzw. Bestandsabgleich | Bestätigung im Sicherheitsprotokoll | API C9, [BESTANDSABGLEICH](KONZEPT-BESTANDSABGLEICH.md) | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 34) |
| Testdaten | nur erfunden oder anonymisiert | Dump ohne Anonymisierung wird auf dev und test abgewiesen | DB B12 | BESCHLOSSEN |

- Bestandsabgleich (#245, [KONZEPT-BESTANDSABGLEICH.md](KONZEPT-BESTANDSABGLEICH.md)): Höchstfrist für angehaltene
  Läufe (7 Tage), Zuständigkeit für Freigabe und Verwerfen (Betrieb nach Rücksprache, BA16) und das Restrisiko der
  Abfrage mit dem Dienst-Token (getragen) sind am 18.12.2026 entschieden. Nachtrag der Folgenabschätzung je Modul und
  Datenschutzprüfung vor dem Echtbetrieb: OFFEN.

## 3. Zugriffskonzept

**Status: In Arbeit** (Übersicht aus den Konzepten, 01.01.2027, #522). Offen: die Einzelpunkte unter der Tabelle.

| Bereich | Regel | Fundstelle | Status |
| --- | --- | --- | --- |
| Rollen und Rechte | Rechte je Ressource und Aktion; Standardrollen je Modul; Geltungsbereiche und Feldgruppen | [KONZEPT-ROLLEN.md](KONZEPT-ROLLEN.md) RO1 bis RO3 | BESCHLOSSEN |
| Mandantentrennung | Trennung je Organisation; in PostgreSQL zusätzlich Row-Level Security | DB B1, DB-E5 | BESCHLOSSEN |
| Felder mit erhöhtem Schutz | eigenes Recht, zweiter Faktor; in Export, Suche und Schnittstellen standardmässig nicht | DB B2a, B2b | BESCHLOSSEN |
| Anmeldung | lokal als Vorgabe, Ident optional; Passkey-Pflicht für Erwachsene | AN1, AN13 | BESCHLOSSEN |
| Administration | Zugang als Recht im Manifest; Rang regelt Sperren und Zurücksetzen | RO17, AN20 | BESCHLOSSEN |
| Notfall und Ausfall | zwei Notfallkonten; bei Ausfall von Ident kein zweiter Anmeldeweg | AN8, AN23 | BESCHLOSSEN |
| Dienste | Scopes statt Rollen | RO26, API C2 | BESCHLOSSEN |
| Protokollierung der Zugriffe | Änderungen immer; Lesen bei besonders schützenswerten Feldern | DB A7, B11 | BESCHLOSSEN |

- Sperrvermerke: Die Tatsache einer Einschränkung ist für Mitarbeitende mit Recht auf die Person erkennbar, Art und
  Gegenpartei nicht (DB-Standard B2b SV4, #247). Restrisiko akzeptiert am 18.12.2026 (Kachel). Status: BESCHLOSSEN.
- Eingeschränkte Bearbeitung (DB-Standard B13, #253): Umfang, Rechtsgrundlage und Verhältnis zur Aufgabenerfüllung
  bestätigt 02.01.2027 (#22, Frage 17). Status: OFFEN.
- Eingeschränkte Bearbeitung und Löschfristen (DB B13 EB6, DB-E38, entschieden am 24.12.2026, #417): Die Frist läuft weiter, die
  Löschung wartet bis zum Ende der Einschränkung, danach 30 Tage Nachfrist. Restrisiko: Daten bleiben über die Frist
  hinaus bestehen; dagegen wirken das Pflichtdatum der Überprüfung (höchstens ein Jahr, nach Fristablauf 90 Tage) und die
  Verlängerung mit zweiter Person. Höchstdauer: 5 Jahre nach Ablauf der Frist (beantwortet 02.01.2027 (#544)). Ob das Zurückspielen einer Sicherung den Stand der
  Einschränkung zurücksetzt, ist ungeklärt. Status: OFFEN.
- Antworten vom 02.01.2027 mit Restrisiko (#544): Zurücksetzen im Übertritt (ANMELDUNG PP17), Notfallzugriff auf Listen (DB RS12),
  Dauer der eingeschränkten Bearbeitung (EB6), Rollen durch den Betrieb (ROLLEN VM22 j), Push ins Ausland (PLATTFORM) und Karte von
  swisstopo (PLATTFORM, #548: IP-Adresse und Kartenausschnitt, erst nach einem Klick). Nachtrag der Folgenabschätzung je Modul vor dem
  Echtbetrieb. Status: OFFEN.
- Eingeschränkte Bearbeitung, Konto nur mit Schreibrecht (DB B13 EB7, DB-E31, EduKSX-Core #346): Es erkennt die
  Einschränkung am abgewiesenen Schreibzugriff (Restrisiko: Ablesen an gesendeten IDs; Gegenmittel Protokoll und
  Abruflimits). Entschieden am 18.12.2026 (Kachel); ZU PRÜFEN (Prüfauftrag Frage 18). Status: OFFEN.
- Eingeschränkte Bearbeitung, Protokoll (DB B13 EB8, DB-E32 und DB-E33): Datensatz-Referenz wird beim Löschen geleert
  (Verweis mit Salz nach DB A7a Regel 10, DB-E34, EduKSX-Core #372); abgewiesene Schreibversuche protokolliert der Core,
  nicht zur Auswertung von Verhalten oder Leistung (EduKSX-Core #373). ZU PRÜFEN (Prüfauftrag Frage 19). Status: OFFEN.
- Konten Dritter im Ident der Schule (KONZEPT-ROLLEN §8h MX19, #329): Grundlage, die Konten der Primarschulgemeinden im
  Ident der Schule zu führen, ZU PRÜFEN. Status: OFFEN.
- Abgleich von `connect` mit Fremdsystemen (KONZEPT-CONNECT §5b, #43): Rechtsgrundlage, Verträge, Auslandzugriff und Löschung im
  Zielsystem ZU PRÜFEN. Dazu Fristen für beendete und unbestätigte Zuordnungen und für das Rückgängigmachen einer Zusammenführung
  (Prüfung mit #22). Status: OFFEN.
- Portal der Schule und Einladungen (KONZEPT-IDENT §3b, I17, #345): Zweck und Grundlage, Rolle `admin` nur mit
  zweiter Person, Fristen des Protokolls, Rolle des Betriebs, Auskunft bis Etappe 4; Nachtrag der Folgenabschätzung von
  Ident, Vorabkontrolle ZU PRÜFEN. Status: OFFEN.
- Konten aus Entra ID und Google (KONZEPT-IDENT §3c, I18, #242): Ausschluss Lernender nur organisatorisch
  (#22), Nachweis des Mandanten, Austritt und Befristung, Löschfrist ohne Zugehörigkeit. Status: OFFEN.
- Anfrage über den Mandanten (KONZEPT-IDENT ZK13–ZK22, #242): Ausschluss Lernender im geteilten Mandanten, Angaben
  unbestätigter Personen (14 Tage), Vermerk nach Ablehnung 30 Tage, Rechtsgrundlage der Anfrage nennt die Schule (wie RG11), Nachtrag der Folgenabschätzung von Ident; Vorabkontrolle klärt die Schule (#22, Frage 12). Status: OFFEN.
- Abgleich mit einer Personalgruppe und Sammeleinladung (KONZEPT-IDENT AG1–AG15, SL1–SL5, #242): Angaben aller
  Mitarbeitenden der Gruppe auch ohne Anmeldung (Vormerkung), Lieferung durch den Mandanten der Schule, falsch gepflegte
  Gruppe, Massenaustritte, Rechtsgrundlage je Schule; Frist und Umfang der Vormerkung, Information der Mitarbeitenden vor
  dem Einschalten, Vertrag zwischen Schule und Betrieb für die Lieferung; Nachtrag der Folgenabschätzung von Ident; Vorabkontrolle klärt die Schule (#22, Frage 12). Status: OFFEN.
- Notfallkonto bei gestörtem Sicherheitsprotokoll (KONZEPT-ANMELDUNG NK4, #448): Notiz von Hand beim Betrieb, 1 Jahr.
  Einsicht nur zu zweit, Information der Schule innert 1 Arbeitstag, doppelter Ausfall gilt als Vorfall.
  Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung); technisches Erkennen des doppelten Ausfalls
  🟢 Erledigt (EduKSX-Core #549, 0.15.0).
- Gestaltung der Anmeldeseite je Schule (KONZEPT-IDENT §3a, I16, #343): Zugehörigkeit nicht ableitbar (GS3), Logo ohne
  Metadaten, Protokoll der Einstellungen; Erprobung ZU PRÜFEN. Status: OFFEN.
- ID-Token für das Abmelden (KONZEPT-ANMELDUNG §4c, AN18, #340): Rohtoken mit Angaben zu Person, Organisation und Rollen,
  verschlüsselt je Sitzung, höchstens 12 Stunden; geht beim Abmelden mit Vorrang von Server zu Server an den Anbieter,
  sonst über den Browser (dann Restrisiko Endgerät); Sitzungsdaten in der Datensicherung ZU PRÜFEN. Status: OFFEN.
- `access.overview_roles` (#386) liegt ausserhalb des freigegebenen Stands der Rechte; Restrisiko: Anzeige neuer
  Rollenbezeichnungen nach einem Update. Status: Restrisiko für das Konzept angenommen 01.01.2027 (Kachel, #523); je Einsatz entscheidet das öffentliche
  Organ in der Folgenabschätzung, bestätigt 02.01.2027 (#22, Frage 12).
- Rechteübersicht der Person (KONZEPT-ROLLEN §8l, RO29, #384): eigene Rollen samt ruhenden als Auskunft, ausgegraut nur
  gekennzeichnete Rollen und nur für Mitarbeitende, abschliessende Gründe ohne Sperre und Halt, Abruf nur aus der
  Sitzung, Kontaktangabe der Stelle als neuer Datenbestand. Restrisiko Kontoübernahme in die Folgenabschätzung je Modul.
  Status: Restrisiko für das Konzept angenommen 01.01.2027 (Kachel, #523); je Einsatz entscheidet das öffentliche
  Organ in der Folgenabschätzung, bestätigt 02.01.2027 (#22, Frage 12).
- Rollen im Modul vergeben, in Ident gespeichert (KONZEPT-ROLLEN §8m, RO30, #389): neuer Bestand Modulzuweisung und
  Aussetzung in Ident; Abruf der Rollen anderer Konten durch das Modul nur im Durchlauf; Bestätigung bei Ident; zweite
  Person und Sichtung durch eine unabhängige Stelle; Grenzen, Dauer und neutrale Gründe des Aussetzens. Zu klären:
  Rechtsgrundlage der Schule, Anhörung vor einer Aussetzung, Rollen mit besonders schützenswerten Daten, Vorabkontrolle,
  Mailversand aus Ident (#22). Nachtrag der Folgenabschätzungen von Ident und je Modul. Status: OFFEN.
- Falsche Verknüpfung (KONZEPT-ANMELDUNG VK4 d, #382): Hatte eine Person Zugriff auf ein fremdes Konto, prüft die Schule,
  ob das ein meldepflichtiger Vorfall ist und wie die betroffene Person informiert wird. Meldeweg beantwortet 02.01.2027 (#544), NK4. Status: OFFEN.
- Wecken im Bestandsabgleich und Verknüpfen nach der Freigabe (KONZEPT-BESTANDSABGLEICH §4.2, KONZEPT-ANMELDUNG VK4 a–c,
  KONZEPT-ROLLEN GR11, #380): Zu klären sind das Vier-Augen-Prinzip bei der Bestätigung durch die Kontoverwaltung (auch
  bei nur einer berechtigten Person), der Verbleib des bisherigen Kontos bei freigegebenem neuem Konto, das Wecken in
  Modulen mit besonders schützenswerten Daten sowie die Fristen (90 Tage, 12 Monate). Status: OFFEN.
- Konten aus Ident in Modulen ohne Zugangsrolle (KONZEPT-ROLLEN GR11, KONZEPT-ANMELDUNG VK4, VK14, #375–#377): Zu klären
  sind Rechtsgrundlage und Zweck der Schule am Konto, die Aufbewahrung gesperrter Konten (Höchstfrist 90 Tage, Ergebnis
  der Prüfung, Archiv), die Frist des Verweises an der Sperre je Identität (12 Monate) und seine Aufnahme in die Auskunft,
  die Zulässigkeit von «Behalten» bei verlangter Löschung sowie die Bedingung, unter der Ident Name und Adresse liefert.
  Status: OFFEN.
- Klärungen aus Ident (#373): Vermerk nach VK13 setzen mit zweiter Person, entfernen allein; Antrag durch Begünstigte,
  Bestätigung nie; zweite Person bei neuer Kennzeichnung «fachlich». Aufbewahrungsfrist der Protokolleinträge mit beiden
  Personen ZU PRÜFEN. Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung); Frist ZU PRÜFEN.
- Anwendungen ohne Eintrag im Modulverzeichnis (KONZEPT-ANMELDUNG OA10, #371): kein Token, Liste der Anwendungen des
  Anmeldedienstes mit zweiter Person, Meldung an den Betrieb ohne Kennungen von Personen; Übergang nur auf test mit erfundenen Konten; vor dem Abweisen
  der Beleg nach PP16 (#392). Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung); Beleg OFFEN.
- Im Modul ausgesetzte Rollen im Token (KONZEPT-ROLLEN VM21, #391): Das Feld `eduksx_roles.suspended` zeigt dem Modul,
  dass und bis wann eine Rolle einer Person ruht; Zweck ist allein die Anzeige für die betroffene Person. Zu klären:
  Aufnahme in die Folgenabschätzung von Ident und der Module. Signal und Geltungsbereich sind seit dem 28.12.2026
  bestätigt (VM22 a, d), rechtlich nicht beurteilt (#22). Status: OFFEN.
- Herkunftsabfrage für Modulzuweisungen (KONZEPT-ROLLEN VM23, #414): Zweck, Protokollierung und Verhalten bei
  einer Aussetzung in die Folgenabschätzung (VM16) aufnehmen. Status: OFFEN.
- Zugang nach dem Lösen (KONZEPT-ANMELDUNG VK4 e bis h, #407): Zu klären sind das Entfernen eines Anmeldemittels
  durch die Kontoverwaltung und die zweite Person aus dem Betrieb (beide beantwortet 02.01.2027 (#544), Umsetzung Offen) sowie die Aufbewahrung der Angabe zur Bestätigung des Bestandsabgleichs (#22). Status: OFFEN.
- Festlegungen aus dem Bau der Vergabe im Modul (KONZEPT-ROLLEN VM22, #406): Spur für die Fristen (f), Zeitpunkt der
  letzten Lieferung (k), Userinfo (l) und Aufträge an den Betrieb (j) in Verzeichnis und Folgenabschätzung von Ident
  aufnehmen; die Festlegungen sind seit dem 28.12.2026 bestätigt, rechtlich aber nicht beurteilt (#22). Restrisiko Userinfo (#410): Wer das Zugriffstoken eines Moduls
  erlangt, liest Rolle, Beginn und Ende ausgesetzter Rollen. Projektverantwortliche:r hat das am 28.12.2026 angenommen; das
  Aussetzen bleibt aus, bis es auf test belegt ist; für echte Daten gilt zusätzlich VM16. Sichtung (VM13, #482): Die zweite Person, die bestätigt hat, darf
  auch sichten; dass dann unter Umständen nur zwei Personen einen Schritt sehen, gehört in die Folgenabschätzung.
  Status: OFFEN.
- Vergabe im Modul ohne Schule beim Konto (KONZEPT-ROLLEN VM8, VM19, VM22 e, #481): seit dem 31.12.2026
  ausgeschlossen, damit kein Modul die Schule je Konto ableiten kann. Zu klären: Verhältnis zur Übergabe lokaler Rollen
  (UE5, #496): Seit dem 31.12.2026 entschieden, dass dabei keine Modulzuweisung entsteht; die Übergabe ist in diesen Modulen ganz
  ausgeschlossen (UE5, #506). Offen ist nur die Umsetzung in Ident (EduKSX-Ident #246). Status: BESCHLOSSEN 31.12.2026.
- Öffnen ohne erkennbare Funktion im Bestandsabgleich (KONZEPT-ROLLEN GR11, KONZEPT-BESTANDSABGLEICH §4.2, #388): Zu
  klären waren die Frist von 90 Tagen (bestätigt 02.01.2027 (#544)) und die Gesamtdauer aus Ruhen, Öffnen und Prüfung, die erneute Sperre nach Ablauf,
  die Behandlung des offenen Kontos bis zur ersten angenommenen Anmeldung sowie Protokoll, Mitteilung und Auskunft zum
  Datum am Konto (#22). Status: OFFEN.
- Öffnen von Hand nach abgelaufener Frist (KONZEPT-ROLLEN GR11, #397): Zu klären sind die Gesamtdauer ohne
  Obergrenze, Grund oder zweite Person ab der dritten Öffnung (beantwortet 02.01.2027 (#544), Umsetzung Offen), das Verhältnis zu den 12 Monaten ohne Anmeldung, das
  Öffnen bei gelöster Verknüpfung sowie die Aufbewahrung der Protokolleinträge (#22). Nach Ablauf der 12 Monate gibt
  es je Konto nur ein Öffnen mit 90 Tagen (#399), dazu eines nach Prüfung (#401); zu klären ist, ob eine Wartezeit des Moduls das Ende der 12 Monate
  verschieben darf. Status: OFFEN.
- Randfälle beim Öffnen gesperrter Konten (KONZEPT-ROLLEN GR11, #401): Zu klären sind die Zahl der Öffnungen am Konto
  und ihr Zweck, das weitere Öffnen nach Prüfung mit zweiter Person, das Öffnen nach «Behalten» bei verlangter
  Löschung sowie die Höchstdauer des Ruhens bei Ausfall von Ident, vorläufig 30 Tage (#22). Merkmal (zwei Stufen)
  und Zahl bleiben bis zur nächsten angenommenen Anmeldung oder zur Löschung des Kontos, auch nach «Behalten»
  (#403), längstens 12 Monate nach dem Ende der Zuordnung (#422); Höchstdauer bei behaltenen Konten beantwortet 02.01.2027 (#544); zu klären sind Sicherungen. Status: OFFEN.
- Konto nur für den Halt, Angaben nach dem Ende der Zuordnung (KONZEPT-ROLLEN GR11, #422): Zu klären sind, ob und wie
  lange eine Person, die nur den Halt bedient, ein Konto behalten darf, und die Dauer von 12 Monaten für Zahl, Merkmal
  und Ruhetage nach dem Ende der Zuordnung, die Wirkung der Anmeldung nur für den Halt auf Frist, Zahl und Merkmal
  sowie die Einsicht der Seiten zum Halt in Protokolle mit Personenbezug (#22). Status: OFFEN.
- Rückweg bei stehendem Ident (KONZEPT-ANMELDUNG PP16, OA10, #392): Der Notzugang zur Verwaltung des Anmeldedienstes
  wird erst im Notfall eingerichtet, zu zweit, zweckgebunden und befristet, und danach entfernt. Schriftlicher Auftrag mit
  zwei Namen, Ende nach 24 Stunden, Meldung an zwei Adressen, Information der Schulen innert 1 Arbeitstag: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung).
  Zu klären: Durchsetzbarkeit von «nicht allein», Protokollierung durch den Dienst, Sperre bei gelöster Prüfung, von den
  Handelnden unabhängige Meldung, selbsttätiges Ende nach 24 Stunden, Meldepflicht (#22). Status: OFFEN.
- Übertritt Fall B, Klärungen (KONZEPT-IDENT UT16, #443): Beenden einzelner Zuweisungen durch die Registry mit
  Dienst-Token (nur beendend); Frist des Protokolls dazu bestätigt 02.01.2027 (#22, Frage 4). Status: BESCHLOSSEN 25.12.2026, Umsetzung offen.
- Zuweisungen im Übertritt zu Ident (KONZEPT-IDENT UT14, IA13, #439): Ident erhält je Zuweisung Konto, Rolle,
  Geltungsbereich und Enddatum, für Personen anderer Gemeinden nur über einen Einlösecode, den sie selbst einlösen;
  keine Adresse. Bei Personen mit Konto erfährt Ident die abgebende Organisation (für Fall C ZU PRÜFEN). Die
  aufnehmende Schulverwaltung erfährt durch das Einlösen, dass eine externe Person ein Konto hat (bewusste Ausnahme zu
  EL10, nur durch Handlung der Person). Status: BESCHLOSSEN 24.12.2026, Umsetzung offen.
- Bestandsabgleich im Übertritt (KONZEPT-BESTANDSABGLEICH BA18, #436): Die Abfrage erfasst neu auch Personen anderer
  Gemeinden mit einer Zuweisung im Übertritt; die Antwort nennt weiterhin nur den Status. Status: BESCHLOSSEN 24.12.2026, Umsetzung offen.
- Anmeldung im Übertritt ohne Zugehörigkeit (KONZEPT-IDENT UT12, #427): Wirkung von Sperre und Austritt bei der
  abgebenden Gemeinde, Status im Bestandsabgleich, Löschung des Kontos in der Registry; die Rechtsgrundlage der
  Bekanntgabe der Personaldaten hält die Folgenabschätzung des Übertritts fest (UT13). Status: OFFEN.
- Wiederöffnen eines abgeschlossenen Übertritts (KONZEPT-IDENT UT8, Nachtrag, #432): gilt nur für Korrekturen in der
  Registry, verlängert keine Frist; Grund aus fester Liste und selbsttätiges Schliessen nach 30 Tagen sind
  festgelegt (Kachel 24.12.2026, #432).
  Status: OFFEN.
- Schemas zur Übergabe und zum Übertritt (KONZEPT-IDENT IA11, IA12, #427, #430): Ident hält übergebene Subjekte und
  Rollen vor der Bestätigung höchstens 10 Minuten vor; zu klären sind die Zulässigkeit dieses Vorhaltens, die Fristen
  der Protokolle und die Sichtbarkeit von `transition_case` (#22). Status: OFFEN.
- Übergabe lokal geführter Rollen an Ident (KONZEPT-ROLLEN §8n, UE1 bis UE13, #428): Vorschläge ohne Namen und
  Adressen, nur für verknüpfte Konten; Aufbewahrung bestätigter Vorschläge 5 Jahre (#544); zu klären sind die Abbildung der
  Geltungsbereiche, die Zweckänderung ruhender Zuweisungen (MX6), der Merker abgelehnter Vorschläge und die
  Voraussetzungen wie VM16 (#22). Status: OFFEN.
- Übertritt zwischen Registry und Ident (KONZEPT-IDENT §3d, UT1 bis UT13, #409): Ident erhält nur Kennungen und
  Zustand; die Kennung im Fall C ist ein Pseudonym. Zu klären sind Folgenabschätzung, Auftragsverhältnis,
  Rechtsgrundlage der Weitergabe, Personaldaten der abgebenden Gemeinde, Aufbewahrung der Kennungen in Protokollen (12 Monate, #544)
  und das Restrisiko im Fall C (#22). Status: OFFEN.
- Übertrittsformular und AHV-Nummer (DB-Standard B2b RS10, RS11, DB-E37, #368): Nationalität nur im Dokument, eigener
  Kreis der Lesenden mit Protokoll je Kind, externer Unterschriftsdienst nur für Unterschreibende mit Löschung; AHV-Nummer
  nach KONZEPT-DATENSCHUTZ-ZH §6b: Klassenlehrperson und Erziehungsberechtigte kontrollieren sie. Erforderlichkeit der Nationalität, Vorbelegung aus dem Bestand und Vertrag
  mit dem Unterschriftsdienst (Anbieter, Standort) nach KONZEPT-DATENSCHUTZ-ZH §6b AH8. Status: OFFEN.
- Übertritt, notwendige Fördermassnahmen ohne Einwilligung (KONZEPT-IDENT UT13): Feldliste genehmigen; Folgenabschätzung und
  Prüfung der Vorabkontrolle decken die Weitergabe ab. Status: OFFEN (EduKSX-Registry #1081).
- AHV-Nummer (KONZEPT-DATENSCHUTZ-ZH §6b, DZ11): Ausnahmen zu UT9 und E44, Prüfung durch die Zentrale Ausgleichsstelle, Sperren, Papier, Kopien und
  Unterschriftsdienst. Status: OFFEN (EduKSX-Registry #1081).
- Klärungen aus Ident (#369): Profilangaben nur über Abweisung steuerbar, E-Mail-Adresse nach VK13 mit eigenem Vermerk
  (zweite Person, bei fester Organisation Zustimmung der Schule),
  Token «nur Anmeldung» ohne Organisation, neue Plattformrechte mit zweiter Person. Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung).
- MX22 präzisiert (#366): Eine Sperre des Kontos setzt `valid_from` nicht neu; eine spätere Zuordnung mit Freigaberecht
  wirkt ohne neue Wartefrist nur, weil eine zweite Person sie bestätigt (Core-Konzept R15). Frist nach dem Zurücksetzen
  von Anmeldemitteln ZU PRÜFEN. Status: OFFEN.
- Nachträge vom 23.12.2026 (#352, #361, #362, #363): Vermerk «Wahl entfallen» ohne Organisation und Grund, eng begrenzte
  Ausnahme «nur Anmeldung», Prüfung der Organisation bei jeder Erneuerung (KONZEPT-ANMELDUNG OA4 bis OA7); Name und Adresse
  erst in einer zweiten Anfrage nach bestätigtem Hinweis (FA8); Bestandsabgleich je Konto ohne Organisation
  (KONZEPT-BESTANDSABGLEICH BA17); 5 Jahre für Rolleneinträge der Notfallkonten (NK6). Datenschutz geprüft, Auflagen
  eingearbeitet; verlangte Löschung geht vor (#22, Frage 34). Status: OFFEN.
- Nachführen geänderter Namen und Adressen aus Ident (KONZEPT-ANMELDUNG FA9, beschlossen 02.01.2027, #527): Abruf nur durch die angemeldete Person, nach
  einem Ereignis ohne Werte oder auf ihr Verlangen. Schutz der Adresse für die Wiederherstellung, Herkunft je Angabe, Wartefristen und Hinweis an
  bestehende Konten; Fristen bestätigt 02.01.2027 (#544). Status: OFFEN (EduKSX-Core #686).
- Freigegebener Stand der Rechte aus Ident (KONZEPT-ROLLEN §8k, RO28, FS1 bis FS11, #359): nur Schlüssel und Fingerabdrücke,
  keine Personendaten; Notfallkonten folgen dem lokalen Stand, Übergangsrechte brauchen beide Stände, kein Rückfall auf eine
  ältere Version; Einsatz ausserhalb von test erst, wenn jedes angeschlossene Modul den Stand verlangt. Ob ein Nachtrag zur
  Folgenabschätzung von Ident nötig ist, klärt die Datenschutzprüfung vor dem Echtbetrieb. Status: OFFEN.
- Nachträge zu verknüpften Konten (KONZEPT-ROLLEN AI10, MX21, MX22; KONZEPT-ANMELDUNG VK14; #356, #357): Organisation im
  Protokoll nur, wo eindeutig; keine Meldungen und Sitzungen über Ident ohne eingetragene Adresse; `valid_from` im Token nur
  für die Wartefrist, auf 30 Tage begrenzt, ohne Speicherung; Lösen als Folge nur mit Absicherung nach VK6. Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung).
- Angaben zu Herkunft und Sprache von Lernenden (DB-Standard B2b RS7 bis RS9, DB-E36, #355): Schnitt nach Zweck, Import mit
  Schreibrecht je Feldgruppe, Erfassung der liefernden Stelle als befristete Sicht. Aufenthaltsbewilligung: Aufgabe und
  gesetzliche Grundlage je Schule, Einstufung wie besonders schützenswert (bestätigt 02.01.2027, #22, Frage 33), Folgenabschätzung. Status: OFFEN.
- Bezeichnung des Ident-Kontos beim Verknüpfen (KONZEPT-ANMELDUNG §4a, VK13, EduKSX-Core #455): bestätigte E-Mail-Adresse,
  nur für diesen Vorgang, höchstens 10 Minuten in der Sitzung, nie gespeichert oder protokolliert; ab Werk aus. Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung).
- Zugangsrolle eines Moduls (KONZEPT-ROLLEN §8j, RO27, EduKSX-Glossary #185, #186): Konto im Modul für Mitarbeitende bei der
  ersten Anmeldung über Ident, abschliessende Feldliste, Hinweis vor dem Anlegen, Freigabe und Information durch die
  Schule, Sperre und Löschung nach dem Bestandsabgleich. Ausschluss Lernender bei mehreren Personengruppen, Berufslernende
  und Fristen: beantwortet 02.01.2027 (#544). Status: OFFEN.
- Aktive Organisation in Ident (KONZEPT-ANMELDUNG §4b, AN17, OA3, OA7, OA9, #335): Wahl der Person je Installation, nur von
  ihr änderbar, protokolliert, gelöscht mit Zuweisung, Konto, Austritt der Schule oder Ende der Installation; Anzeige der
  Organisation im Modul. `eduksx_orgs` nennt seit dem 23.12.2026 nur die Organisation des Tokens (#352). Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung).
- Verknüpfung je Konto und Aussteller (KONZEPT-ANMELDUNG §4a, AN16, #336): Protokollfelder, neue Verknüpfung nach dem
  Lösen, Rolle der Kontoverwaltung, Ruhen und Auskunft zu nicht zuordenbaren Einträgen nach den Auflagen der Prüfung.
  Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung); Frist der Klärung (VK9) ZU PRÜFEN.
- Lokale Zuweisungen neben Ident (KONZEPT-ROLLEN §8h, RO25, #325): Wiederherstellung, Übergangsfrist, Notfallkonten
  und privilegierte Externe nach den Auflagen der Prüfung vom 22.12.2026; Restrisiko zweier Konten einer Person in
  der Folgenabschätzung je Modul. Fristen ZU PRÜFEN. Status: OFFEN.
- Passkey-Pflicht (KONZEPT-ANMELDUNG §3d, AN13, #283): Zurücksetzen ohne Passwort, Ausnahmen ohne gespeicherten Grund,
  synchronisierte Passkeys und Schlüssel für Personen ohne privates Gerät. Nachtrag der Folgenabschätzung je Modul;
  Vorabkontrolle ZU PRÜFEN. Status: OFFEN.
- Merkmal `eduksx_passkey_required` im Token von Ident (KONZEPT-ANMELDUNG §3d, PM1 bis PM8, #309): Zweck ist
  nur die Prüfung bei der Anmeldung und bei der erneuten Bestätigung. `false` kann auf eine Ausnahme schliessen lassen
  (PP7, möglicher Bezug zur Gesundheit); deshalb kein Grund im Token, kein Speichern, kein Protokoll, keine Auswertung.
  Restrisiken: Modul ohne eingeschaltete Durchsetzung (PM6), Rückschluss auf eine Ausnahme. Zweiter Faktor bei Ausnahme (PM4):
  OFFEN (EduKSX-Ident #118); Vorabkontrolle ZU PRÜFEN. Status: Restrisiko für das Konzept angenommen 01.01.2027 (Kachel, #523); je Einsatz entscheidet das öffentliche
  Organ in der Folgenabschätzung, bestätigt 02.01.2027 (#22, Frage 12).
- Stand der Durchsetzung im Steckbrief (KONZEPT-ANMELDUNG §3d, PD1 bis PD12, #311): Angabe über das Modul,
  keine Personendaten. Ident liefert das Merkmal danach nur noch an Module, die es verlangen (PD6, Datenminimierung),
  und zeigt der Schule, wo die Pflicht nicht wirkt (PD5). Restrisiken für die Folgenabschätzung: öffentliche Liste von
  Instanzen ohne Durchsetzung (PD10); ungeprüfte Selbstauskunft (PD8); Lieferung im Zweifel (PD7); bis zur Klärung in
  EduKSX-Ident #118 erhalten weiter alle Module das Merkmal (PD6). Ob ein Nachtrag zur Vorabkontrolle nötig ist:
  ZU PRÜFEN. Status: OFFEN.
- Interner Connector-Server mit Sitzung einer Person (KONZEPT-PLATTFORM §4.2 CP1 bis CP7, #483): Passwort des Fremdsystems im Durchlauf,
  Sitzung im Arbeitsspeicher, Kopien im Modul ohne die Rechte des Fremdsystems. Zu klären: Rechtsgrundlage der Übernahme,
  Nutzungsbedingungen der Fremdsysteme, Nachtrag der Folgenabschätzung von Connectors und Registry (#22). Status: OFFEN.
- Prüfweg beim Zurücksetzen geschützter Konten (KONZEPT-ANMELDUNG ZF11, #287, beschlossen 31.12.2026): im Protokoll nur «persönlich» oder «Rückruf», keine Nummer; Rückruf
  nur auf eine schon bekannte Nummer. Restrisiko: Bei gewöhnlichen Konten (Rang 1) genügt der Link an die bisherige Adresse.
  Status: Restrisiko für das Konzept angenommen 01.01.2027 (Kachel, #523); je Einsatz entscheidet das öffentliche
  Organ in der Folgenabschätzung, bestätigt 02.01.2027 (#22, Frage 12).
- Ausfall von Ident (KONZEPT-ANMELDUNG §2a, #281): kein Rückfall mit gespeicherten Rollen, damit Sperren wirksam bleiben.
  Status: BESCHLOSSEN 01.01.2027 (Kachel, #523, ohne rechtliche Beurteilung).
- Anmeldungen über Ident im Protokoll der Schule (KONZEPT-ROLLEN §8g, RO24, #322): Verhaltenskontrolle, Information
  der Personen mit Konto, Auskunft aus zwei Protokollen, Einträge einer gelöschten Organisation: beantwortet 02.01.2027 (#544).
  Status: OFFEN.

- Passkey-Pflicht für Lernende (KONZEPT-ANMELDUNG §3e, #300, Vorschlag): Zurücksetzen durch die Lehrperson,
  Anbieter der Geräte, Stellung der Eltern. Folgenabschätzung je Modul; Vorabkontrolle ZU PRÜFEN. Status: Offen.
- Übertritt, Nachträge vom 31.12.2026 (KONZEPT-IDENT UT9, UT12, UT17; KONZEPT-ROLLEN RO21 c; DB-Standard RS12; #484 bis #486, #495):
  besonders schützenswerte Angaben ohne Konto, Elternzugang mit einem Faktor, Listen und Excel-Dateien der liefernden Stelle. Rechtsgrundlage,
  Folgenabschätzung, Information nach #544 (T14); Dateien nur auf der Ablage der Schule, nach dem Abschluss löschen. Status: OFFEN.
- Druck der Rückseite im Zugang ohne Konto (KONZEPT-IDENT UT9, Nachtrag 02.01.2027): besonders schützenswerte Angaben auf Papier. Das Sekretariat
  der aufnehmenden Schule bearbeitet das Blatt. Dieser Kreis und die Sicht unter Lehrpersonen derselben Klasse: bestätigt 02.01.2027 (#22, Frage 37, EduKSX-Registry #1044), Restrisiko angenommen. Zweck und Rechtsgrundlage der Unterschrift offen (Auflage 185), eine Archivpflicht klärt die Schule. Folgenabschätzung zum Papierweg vor echten Daten. Status: OFFEN.
- Unterschrift der Rückseite im Zugang ohne Konto, digital und vor Ort (KONZEPT-IDENT UT9 n bis q, #538): besonders schützenswerte Angaben bei einem
  externen Dienst. Vertrag, Datenort Schweiz, Rechtswirkung und Folgenabschätzung sind nachzuweisen, bis dahin gesperrt (bestätigt 02.01.2027, #22, Frage 38). Nachtrag 02.01.2027
  (EduKSX-Registry #1044): Vor Ort dürfen höchstens zwei bezeichnete Lehrpersonen je Klasse unterschreiben lassen, je mit eigenem Zugang und
  eigener Freigabe; bei Kontaktschutz, Zustellsperre oder «kein Elternzugang» bleibt nur das Papier. Die Folgenabschätzung umfasst beides,
  auch den möglichen Rückschluss auf einen Schutz. Digitaler Weg im Team-Teaching offen (EduKSX-Registry #1099). Status: OFFEN.
- Liste der wählbaren Schulgemeinden (KONZEPT-IDENT IA17, #532): nur Name und Kennung zustimmender Schulgemeinden, keine Personendaten.
  Frist des Protokolls und Weitergabe zwischen den Schulen bestätigt 02.01.2027 (#22, Fragen 4 und 23). Status: OFFEN.

- Übertritt, Einwilligung (KONZEPT-IDENT UT9, UT13, #22): Sperre der weiteren Angaben bis zur Einwilligung, Löschung bei Nein oder Widerruf,
  Nachweis, Verhältnis zur Unterschrift (EduKSX-Registry #1081). Status: OFFEN.
- **Portal (#480, 31.12.2026):** führt vorerst Noten, Prüfungsresultate, Journal und Absenzen. Rechtsgrundlage, Fristen, Folgenabschätzung
  und Vorabkontrolle vor echten Daten. Status: OFFEN.
- **Anmeldung ohne Ident (#513) und Rückschlüsse auf Konten (#353):** Restrisiko in die Folgenabschätzung aufnehmen. Status: OFFEN.

## 4. Drittanbieter und KI-Dienste

**Status: In Arbeit** (Übersicht aus den Konzepten, 01.01.2027, #522). Offen: Verträge und Angaben je Anbieter vor dem Einschalten.

| Dienst | Personendaten | Bedingung | Fundstelle | Status |
| --- | --- | --- | --- | --- |
| Hosting, DNS, Code-Plattform | nur beim Hosting von prod und test | Anbietertabelle; neue Anbieter nur mit Eintrag und Risikoanalyse | [DATENSCHUTZ-ZH §4](KONZEPT-DATENSCHUTZ-ZH.md) (DZ3) | BESCHLOSSEN |
| Bearbeiten im Auftrag | ja | schriftlicher Vertrag mit AGB des Kantons und Vorlage; Ablage beim Vertrag je Schule | DZ2, [Vorlage](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md) | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 8) |
| KI-Werkzeuge der Entwicklung | keine echten Daten und keine Geheimnisse | Vertrag, Standort, Trainingsausschluss, Löschung festhalten | KW16, KW17 | BESCHLOSSEN; Angaben je Anbieter Offen |
| KI-Aufrufe der Module | Treffer im Filter verhindert den Aufruf; kein Nachweis der Vollständigkeit | Anbieter nur mit Angaben nach KW17, Entscheid je Modul | CORE 4.3a, KW11 | Technik BESCHLOSSEN; Anbieter und Vertrag je Modul Offen (KW17) |
| Anmeldung über Entra ID und Google | Kennung, Mandant, Name, E-Mail, Sprache | eigene Datenschutzprüfung vor Etappe 3 | ZK5, ZK11 | Offen |

- KI-Werkzeuge in der Entwicklung (KONZEPT-KI-WERKZEUGE KW17, #286): Anbieter, Vertrag, Datenstandort, Ausschluss des
  Trainings und Aufbewahrung der Agenten-Sitzungen sind festzuhalten. Status: Offen (ZU PRÜFEN).
- Baustein «KI-Aufrufe» (KONZEPT-CORE C12, #490): Restrisiko unerkannter Personenangaben.
  Status: Restrisiko für das Konzept angenommen 01.01.2027 (Kachel, #523); je Einsatz entscheidet das öffentliche
  Organ in der Folgenabschätzung, bestätigt 02.01.2027 (#22, Frage 12); Anbieter je Modul OFFEN.
- Mailversand aus Ident (KONZEPT-IDENT EL12) sowie Entra ID und Google als Anmeldewege (ZK5, ZK11): Vertrag, Standort,
  gelieferte Angaben. Status: OFFEN.

## 5. Backups und Wiederherstellung

**Status: In Arbeit** (Übersicht aus den Konzepten, 01.01.2027, #522). Meldepflicht geklärt (§ 12a IDG; Betrieb an Schule innert 24 Stunden, Kachel 02.01.2027, #544). Offen: Vorabkontrolle je Schule. Nachweis der Wiederherstellungstests beim Betrieb.

| Punkt | Regel | Fundstelle | Status |
| --- | --- | --- | --- |
| Laufende Sicherung | Wiederherstellung auf einen wählbaren Zeitpunkt; Ziele für RPO und RTO je Dienstart | DB C2 | BESCHLOSSEN |
| Einzelsnapshot | vor Update, Migration und grossem Import; auf dem Server höchstens 30 Tage | DB C2, SI14 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 14) |
| Verschlüsselung | immer; Schlüssel getrennt vom System und von der Sicherung | DB C2, SI3, SI4 | BESCHLOSSEN |
| Prüfung | Wiederherstellung monatlich auf einer Kopie, mit Prüfprotokoll | DB C2 | BESCHLOSSEN |
| Zurückspielen | Löschregister und Fristen vor der ersten Anfrage; Sicherheitsprotokoll, Halte und Sperrstand gehen nie zurück | DB B3, C2, SI15 | BESCHLOSSEN |
| Heruntergeladene Kopien | Download ab Werk aus; Frist höchstens 30 Tage mit Vernichtungsnachweis | SI10, SI20 | BESCHLOSSEN |

- Baustein «Datensicherung» im Core (#246, [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md)): Zweck des
  Downloads, Schlüsselhalter, Fristen und Regel für heruntergeladene Kopien sind am 18.12.2026 entschieden (SI4, SI10,
  SI14, SI20).
  Nachtrag der Folgenabschätzung je Modul vor dem Produktivbetrieb; Vorabkontrolle reicht die Schule ein
  ([PRUEFAUFTRAG-DATENSCHUTZ.md](PRUEFAUFTRAG-DATENSCHUTZ.md) Fragen 12 und 14). Status: OFFEN.

## 6. Rechte der betroffenen Personen

**Status: In Arbeit** (Übersicht aus den Konzepten, 01.01.2027, #522). Auskunft bei Sperrvermerken bestätigt 02.01.2027 (#22, Frage 16). Offen: Texte der Information (Vorlage von EduKSX, Freigabe je Schule, #544).

| Recht | Ablauf | Zuständig | Fundstelle | Status |
| --- | --- | --- | --- | --- |
| Auskunft und Herausgabe | «alle Daten einer Person», selbst oder auf Anfrage über die Administration; jeder Aufruf protokolliert | öffentliches Organ; das Modul liefert den Export | DB B8, API C9 | BESCHLOSSEN |
| Sperren zum Schutz Dritter | nicht in der automatischen Auskunft, Einzelfall durch die Verwaltung | Verwaltung der Schule | DB B2b Ziffer 3 (AS1 bis AS6) | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 16) |
| Berichtigung | Änderung mit Historie | berechtigte Rolle im Modul | DB B8 | BESCHLOSSEN |
| Löschung | sofort, wo das Datenschutzrecht es verlangt; Löschregister | öffentliches Organ | DB B3 | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 5) |
| Einschränkung der Bearbeitung | Angaben bleiben gespeichert, werden nicht angezeigt oder geändert | Stelle mit dem Recht dazu | DB B13 (EB1 bis EB8; einzelne strittige Angaben bleiben sichtbar und werden markiert, BV1 bis BV7) | BESCHLOSSEN; bestätigt 02.01.2027 (#22, Frage 17), Höchstdauer 5 Jahre (#544) |
| Information | Datenschutzerklärung bzw. Hinweis je Modul vor dem Echtbetrieb | öffentliches Organ mit Angaben des Moduls | MV6, DZ10 | BESCHLOSSEN 01.01.2027 (Kachel, #523), alle Module; Vorlage von EduKSX, die Schule ergänzt und gibt frei (Kachel 02.01.2027, #544) |

## Entscheide

| Datum | Punkt | Entscheid | Quelle | Status |
| ----- | ----- | --------- | ------ | ------ |
| 2026-12-18 | DSFA bzw. Vorabkontrolle (#169) | Für EduKSX-Architektur **nicht nötig**: Das Repository enthält Konzepte, Schemas und erfundene Beispiele, keine Personendaten. Die DSFA entsteht **je Modul** (DB-Standard B10, API C9); einreichen muss das öffentliche Organ, das ein Modul einsetzt. | IDG ZH § 10, IDV § 24; Merkblatt «Vorabkontrolle» der Datenschutzbeauftragten des Kantons Zürich; DB-Standard B10; Entscheid Projektverantwortliche:r 18.12.2026 (Kachel) | 🟢 Erledigt (#169, #299) |

### Bestätigung zu #299 (31.12.2026)

#299 fragt dasselbe wie #169. Der Entscheid vom 18.12.2026 gilt weiter: Für dieses Repository braucht es weder eine DSFA noch eine
Vorabkontrolle, darum ist nichts einzureichen und kein Termin zu vereinbaren. Seither kamen Prototypen (`poc/`) dazu; auch sie
arbeiten nur mit erfundenen Daten. Neu zu prüfen, sobald hier Personendaten bearbeitet würden oder das revidierte IDG in Kraft
tritt (#234). Die Pflicht je Modul bleibt: Kein Modul geht ohne eigene Folgenabschätzung in den Echtbetrieb. Status: Im Test.

### DSFA bzw. Vorabkontrolle (#169)

Einschätzung als Arbeitshilfe, keine Rechtsberatung; geprüft mit dem [Prüfauftrag Datenschutz](PRUEFAUFTRAG-DATENSCHUTZ.md) (Frage 12, #22).

| Punkt | Inhalt | Status |
| --- | --- | --- |
| Rechtsgrundlage | Birgt eine Bearbeitung besondere Risiken für die Grundrechte der Betroffenen, legt das öffentliche Organ sie vorab der bzw. dem Datenschutzbeauftragten zur Vorabkontrolle vor (§ 10 IDG, § 24 IDV). Ob besondere Risiken bestehen, zeigt die DSFA. Die Totalrevision des IDG ist in Arbeit; die Paragrafen sind beim Inkrafttreten neu zu prüfen | Im Test |
| Dieses Repository | bearbeitet keine Personendaten: nur Konzepte, Schemas und erfundene Beispiele (Nichtziel «keine Kundendaten», AGENTS.md); die Tests prüfen Dokumente auf mögliche Geheimnisse. Damit gibt es hier keine Bearbeitung, die einer DSFA oder Vorabkontrolle unterliegt | Im Test |
| Grundlage oben («besonders schützenswert», «vertraulich») | beschreibt die Plattform, für die das Repository die Regeln setzt, nicht Daten im Repository. Der Wert bleibt, damit die strengen Regeln des Blueprints gelten (nur erfundene Testdaten) | Im Test |
| Wo die Pflicht entsteht | je Modul: Ein Modul mit Daten der Klasse «besonders schützenswert» oder mit Personendaten online für viele Personen geht erst mit DSFA produktiv (DB-Standard B10); die DSFA liegt im Repository des Moduls. Gleiche Issues laufen in Ident (#42, erledigt mit Folge-Issue #68), Registry, Glossary, Connectors und Core | Im Test |
| Wer einreicht | das öffentliche Organ, das ein Modul einsetzt (Schule bzw. Schulgemeinde), nicht das Projekt; frühzeitig, spätestens vor dem Produktivbetrieb | Im Test |
| Einreichen bzw. Termin für dieses Repository | entfällt | Erledigt 🟢 |
