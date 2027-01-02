# Übergabe an einen neuen Chat – EduKSX-Architektur

Stand: **02.01.2027** – Release 0.13.0 «Prüfungen vor echten Daten»; nächste Version «0.14.0 – Edulog und externer Sicherheitstest» (Nachtrag 84).
[PROJEKTSTAND.md](PROJEKTSTAND.md) (aktuell), [PROJEKTSTAND-ARCHIV.md](PROJEKTSTAND-ARCHIV.md) (Verlauf), Konzepte in
`docs/KONZEPT-*.md`. Bei jeder Übergabe nachführen, spätestens wenn in einem Chat oder Thread alles erledigt ist –
danach wird er geschlossen.

## Start nächster Chat

1. 0.14.0: #544 und #548 sind beantwortet und eingetragen (Nachtrag 83), die Folge-Issues in den Modulen warten auf Freigabe; #36, #234, #285, #353 und #541 warten auf Dritte oder auf eine Erprobung (Nachtrag 82).
   Reine Nachführungen der Konzepte an eine neue Version von EduKSX-Core starten ohne eigene Freigabe (Kachel 02.01.2027, #549); Mergen und Schliessen weiterhin je Kachel.
2. Statusregel beachten: KONZEPT-QUALITAET, Abschnitt «Statusregel für Konzepte».
3. Jeder offene Punkt nennt ein Issue oder einen Auslöser. EduKSX-Suite und my-github-blueprint waren nicht lesbar.
4. Nachträge bis 77 und die Entscheide bis 13.11.2026 stehen in [PROJEKTSTAND-ARCHIV.md](PROJEKTSTAND-ARCHIV.md).

## Nachtrag 02.01.2027 (84): Beilage vor Ort unterschreiben

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT9, Unterschrift vor Ort | Drei Entscheide von Projektverantwortliche:r nachgetragen: Im Team-Teaching dürfen beide Lehrpersonen unterschreiben lassen; die Unterschrift einer der beiden genügt; bei geschützten Kontakten nur Papier. Datenschutzprüfung P29 (Auflagen 254 bis 258), eingearbeitet, nicht erneut geprüft | Bau in EduKSX-Registry #1044; digitaler Weg in EduKSX-Registry #1099 (`triage`) | Im Test |

## Nachtrag 02.01.2027 (83): Teilfragen zum Datenschutz und Karte

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #544 Teilfragen T1 bis T18 | Einzeln per Kachel am 02.01.2027 beantwortet und eingetragen ([PRUEFAUFTRAG](PRUEFAUFTRAG-DATENSCHUTZ.md) §5). Abweichend von der Empfehlung: T5 (E-Mail der anderen Schule genügt), T10 (Betrieb trägt Rollen auf schriftlichen Auftrag ein), T18 (Notfallzugriff auf die Liste zu zweit). Datenschutzprüfung P28 «unbedenklich mit Auflagen» (234 bis 253), eingearbeitet, nicht erneut geprüft | Wortlaut der IDV lesen (mit #234); § 19 IDG für Push vor dem Echtbetrieb | Im Test |
| #548 Karte von swisstopo | Anzeigen von Orten der Schule erlaubt, erst nach einem Klick, für alle mit Zugriff auf die Seite (drei Kacheln 02.01.2027) | Übernahme des Bausteins in den Modulen (EduKSX-UI #500) | Im Test |
| Folge-Issues (`triage`) | EduKSX-Core #732 bis #737, EduKSX-Ident #272 und #273, EduKSX-Registry #1095, MarKusSX-Operation #532 | Freigabe je Issue; EduKSX-Time (Push) und EduKSX-Codex (Karte) dem Koordinator gemeldet | Offen |

## Nachtrag 02.01.2027 (82): Release 0.13.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.13.0 «Prüfungen vor echten Daten» | Freigegeben per Kachel am 02.01.2027 («Ja, veröffentlichen und verschieben») | – | 🟢 Erledigt |
| #543, #549 | Konzepte nach EduKSX-Core 0.22.0 und 0.23.0 nachgeführt (PR 546 und 550), geschlossen per Kachel | – | 🟢 Erledigt |
| #353 Anmeldeseite von Ident | Per Kachel nach 0.14.0 verschoben | Erprobung in EduKSX-Ident #247 | Offen |
| #234 Revidiertes IDG | Per Kachel nach 0.14.0 verschoben | Inkrafttreten, voraussichtlich Mitte 2027 | Offen |
| #36, #285, #541, #544 | Liegen in 0.14.0 | Edulog; Offerten für den Sicherheitstest; Prüfung durch die erste Schule; #544 siehe Nachtrag 83 | Offen |
| Umsetzung der Entscheide in den Modulen | – | EduKSX-Core #709, EduKSX-Registry #1081 | In Arbeit |

## Nachtrag 02.01.2027 (81): 0.13.0, Issues ohne Dritte

Auftrag von Projektverantwortliche:r am 02.01.2027: alle Issues freigeben und ausführen, die keine Dritten brauchen.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #520 Papierkorb und Auskunft | Stand von B3, B8, B2b AS1 bis AS6, A7, A9 und PR6 nach EduKSX-Core 0.21.0 nachgeführt | – ; Kachel vom 02.01.2027: Die Frist des Papierkorbs ändert nur der Betrieb | 🟢 Erledigt (Issue geschlossen) |
| #527 Geänderte Namen und Adressen | FA9 in KONZEPT-ANMELDUNG, per Kachel am 02.01.2027 beschlossen («Bei der nächsten Anmeldung»); Datenschutzprüfung P18 «mit Auflagen», eingearbeitet (159 bis 165), nicht erneut geprüft; Kachel vom 02.01.2027: In den 7 Tagen nach einer neuen Adresse hilft nur die Kontoverwaltung | Umsetzung in EduKSX-Core #686 | 🟢 Erledigt (Issue geschlossen) |
| #532 Liste der Schulgemeinden | IA17 in KONZEPT-IDENT §2, Schema `v2/transition-organizations` mit Beispielen, SP29; Datenschutzprüfung P19 «mit Auflagen», eingearbeitet (169 bis 173), nicht erneut geprüft | IA17 per Kachel am 02.01.2027 beschlossen. Umsetzung in EduKSX-Ident #244 und EduKSX-Registry #1045 | 🟢 Erledigt (Issue geschlossen) |
| Adminseiten, sieben Vorschläge | Samt zwei Folgefragen aus der Datenschutzprüfung P20 per Kachel am 02.01.2027 entschieden, eingetragen in KONZEPT-ADMINSEITEN §4.3, DB-Standard B3 und API-Standard B4 | Bau in EduKSX-Core #679 bis #681 | Im Test |
| PP4, Hinweis zu geteilten Geräten | Gebaut in EduKSX-UI #510 | Veröffentlicht mit EduKSX-UI 0.20.0; Übernahme in den Modulen | 🟢 Erledigt |
| #534 Passkey-Ablauf im Browser | DS44 in KONZEPT-DESIGN, Verweis in KONZEPT-ANMELDUNG §3a; per Kachel am 02.01.2027 beschlossen («Ja, Ablauf und Liste») | In EduKSX-UI gebaut und mit 0.20.0 auf GitHub veröffentlicht (#498); auf npm am 02.01.2027 noch nicht freigegeben. Übernahme in den Modulen Offen (Auslöser in DS44) | 🟢 Erledigt (Issue geschlossen) |
| #536 Zugang ohne Bindung erneuern | UT17 und IA13: im Portal von Ident (Kachel 02.01.2027) | Bau in EduKSX-Ident #244 und EduKSX-Registry #1045 | Im Test |
| Nein zu Bildern ohne Brief | KONZEPT-ROLLEN RO21 c (Kachel 02.01.2027) | Bau in EduKSX-Registry #1046 | Im Test |
| #538 Ohne Brief: was sofort gilt | RO21 c, weitere Ausnahmen per Kacheln am 02.01.2027 beschlossen; Datenschutzprüfung P22 (Auflagen 188 bis 191) | Bau in EduKSX-Registry #1046 | Im Test |
| #538 Unterschrift der Rückseite ohne Konto | UT9 n bis q: beides erlaubt (Kachel 02.01.2027, abweichend von der Empfehlung); Datenschutzprüfung P23 (Auflagen 192 bis 197) | Bau in EduKSX-Registry #1044; bis dahin gesperrt, echte Daten erst nach #22 | Im Test |
| Termine bei geschützten Kontaktangaben | RO21 d: nur wer gebucht oder vereinbart hat, erfährt den Termin, auch beim Standortgespräch (drei Kacheln 02.01.2027); Datenschutzprüfung P24 (Auflagen 198 bis 200) | Bau in EduKSX-Registry #1074 | Im Test |
| Druck der Rückseite ohne Konto | KONZEPT-IDENT UT9, Nachtrag; Datenschutzprüfung P21 (Auflagen 180 bis 187) | Entschieden per Kacheln am 02.01.2027; Bau in EduKSX-Core #690 (`triage`) und EduKSX-Registry #1044 | Im Test |
| #461 Geschützte Werte | Für EduKSX als geprüft bestätigt (Kachel 02.01.2027) | Prüfung durch die erste Schule: #541 (0.14.0) | 🟢 Erledigt (Issue geschlossen) |
| #22 Datenschutzregeln | Projektverantwortliche:r prüft abschliessend (Kachel 02.01.2027, DATENSCHUTZ-ZH §7); Fragen 1 bis 38 beantwortet, Datenort neu nur Schweiz, auch bei einem Angriff (MarKusSX-Operation #519); Datenschutzprüfungen P25 bis P27 (Auflagen 201 bis 233); AHV-Nummer: eine Regel für alle Module (DATENSCHUTZ-ZH §6b) | Teilfragen: #544, beantwortet (Nachtrag 83); Folge-Issues: EduKSX-Core #709, EduKSX-Registry #1081; MarKusSX-Operation #519 🟢 Erledigt | 🟢 Erledigt (Issue geschlossen) |
| #36, #285 | Nach 0.14.0 verschoben (Projektverantwortliche:r, 02.01.2027) | Edulog; Offerten und Termin für den Sicherheitstest | Offen |
| Auflage 167 | Im DB-Standard AS4 vermerkt | Protokoll des Entscheids über die Herausgabe, mit EduKSX-Core #681 | Offen |

## Nachtrag 01.01.2027 (80): Release 0.12.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.12.0 «Offene Punkte nachführen» | Freigegeben per Kachel am 01.01.2027; PR 525, 526 und 528 gemergt | – | 🟢 Erledigt |
| #513, #518, #519, #521 bis #524 | Einzeln per Kachel geschlossen | #518: Umsetzung EduKSX-Core #649 erscheint mit 0.21.0 | 🟢 Erledigt |
| #520, #234 | Per Kachel nach 0.13.0 verschoben | #520: EduKSX-Core 0.21.0; #234: Inkrafttreten des revidierten IDG, voraussichtlich Mitte 2027 | Offen |
| Adminseiten, sieben Vorschläge | E2-2, E3-3, E4-4, E4-5, E4-7 bis E4-9 standen als VORSCHLAG in KONZEPT-ADMINSEITEN §4.3 | Entschieden am 02.01.2027 (Nachtrag 81) | 🟢 Erledigt |

## Nachtrag 01.01.2027 (79): 0.12.0 geplant, Etappen 1 bis 4 umgesetzt

Entscheid per Kachel am 01.01.2027: «Ja, aufteilen und starten». Die Prüfungen vor echten Daten liegen neu in 0.13.0.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #521 Status nachführen | Rund 450 Angaben in 17 Dokumenten mit Beleg (Issue und Version) angeglichen, ältere Nachträge archiviert | – | 🟢 Erledigt |
| #518, #519 | In KONZEPT-PROTOKOLLIERUNG (PR6), IDENT UT9, ROLLEN RO21 und CORE 4.3a eingetragen | EduKSX-Core #649 erscheint mit 0.21.0 | 🟢 Erledigt |
| #520 | Nach 0.13.0 verschoben (Nachtrag 80) | Wartet auf EduKSX-Core 0.21.0 (EduKSX-Core #657 und #658 sind geschlossen, aber nicht veröffentlicht) | Offen |
| #513 | In Core 0.19.0 umgesetzt (EduKSX-Core #645) | – | 🟢 Erledigt |
| #522 Konzeptlücken | 72 Auflagen nachgeprüft (P14), DATENSCHUTZ §1 bis §6 und STAND-DER-UMSETZUNG geschrieben, KI-Angriffswege mit Status, Passkey-Leitfaden, Regeln für die Adminseiten 2 bis 4 (P15) | – | 🟢 Erledigt |
| #523 Entscheide | 17 Vorschläge aus dem [Plan](https://claude.ai/artifact/H4F4wAwkGhdSNTBpUqSDSK) einzeln per Kachel entschieden und eingetragen. Abweichend vom Vorschlag: Testmail weiter an jede Adresse (Nr. 4) | Umsetzung in den Modulen (Etappe 4); Rechtsfragen bei der Fachperson (#22) | 🟢 Erledigt |
| #524 Übergabe an andere Repositorys | Rund 320 Statusangaben angeglichen, davon 230 mit EduKSX-Ident (0.5.0-beta.2); 23 Issues mit `triage` angelegt; übrige offene Punkte mit Auslöser. Datenschutzprüfung P17: «mit Auflagen», eingearbeitet, nicht erneut geprüft | Freigabe je Issue, – | 🟢 Erledigt |
| Neue Issues aus #524 | EduKSX-Core #676 bis #683, EduKSX-Registry #1057 und #1058, EduKSX-UI #510, EduKSX-Ident #253 bis #261 und #262, MarKusSX-Operation #461, hier #527 (0.13.0) | Freigabe je Issue | Offen |
| Arbeit in Repositorys ohne Zugang | Dem Koordinator gemeldet: Referenzdaten-Paket (EduKSX-Suite), Endtest-Vorlage und Probe-Modul in der CI (my-github-blueprint) | Issues dort anlegen | Offen |
| #22, #36, #285, #353, #461 | Nach 0.13.0 verschoben | Dritte und Erprobung | Offen |
| #234 | Nach 0.13.0 verschoben (Nachtrag 80) | Revidiertes IDG | Offen |

## Nachtrag 01.01.2027 (78): Release 0.11.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.11.0 «Übertritt und Nachführungen» | Freigegeben per Kachel am 01.01.2027 («Ja, jetzt veröffentlichen»); PR 510 und 511 gemergt, 10 Issues geschlossen | – | 🟢 Erledigt |
| #484, #486 | Beschlossen; geschlossen per Kachel am 01.01.2027, der Rest ist ausgelagert | EduKSX-Core #630, EduKSX-Registry #1046 | 🟢 Erledigt |
| #478 | Eintrag im Register; geschlossen per Kachel am 01.01.2027 | Icon: EduKSX-UI #488 | 🟢 Erledigt |
| #284 | Baustein beschrieben; geschlossen per Kachel am 01.01.2027 | Erster Testlauf je Modul: EduKSX-Core #631, EduKSX-Registry #1047, EduKSX-Ident #245 | 🟢 Erledigt |
| Umsetzung in den Modulen | Neu mit `triage`: EduKSX-Core #630 bis #633, EduKSX-Registry #1044 bis #1047, EduKSX-Ident #244 bis #246, EduKSX-UI #488, MarKusSX-Operation #449 | Freigabe je Issue | Offen |
| #461, #36 | Übrige Punkte der Testlisten abgehakt | #461: Prüfung durch den Datenschutz der Schule; #36: Zugang zu Edulog und Schlussergebnis | Im Test |
| #513 | Beschlossen per Kachel am 01.01.2027 (AU4, PR 514, Datenschutzprüfung P12) | EduKSX-Core #645 (F142 g) | In Arbeit |
| #353 | Beschlossen per Kachel am 01.01.2027 (GS13) | Erprobung auf test in EduKSX-Ident #247 | In Arbeit |
| #285 | Umfang und Glossary beschlossen per Kachel am 01.01.2027 | Offerten, Anbieter, Termin; EduKSX-Glossary #965 | In Arbeit |
| #22, #461 | Prüfauftrag Datenschutz um 14 Fragen und Anfragetext ergänzt (PR 514) | Fachperson und Datenschutzstelle der Schule bestimmen | Offen |
| #36 | Fragen an die Geschäftsstelle Edulog stehen in KONZEPT-IDENT §4.1a | Anfrage senden, Vertrag, Zugang | Offen |
| #515 | Modulvorlage §2: Registrierung neuer Module vollständig; im Serverbetrieb Dependabot statt Renovate (Plattform 7.4, Ident I2), per Kachel am 01.01.2027 beschlossen und erprobt | Testliste im Issue | Im Test |
| #234 | Wartet auf das Inkrafttreten des revidierten IDG | Datum | Offen |
