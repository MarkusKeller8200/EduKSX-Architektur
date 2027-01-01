# Übergabe an einen neuen Chat – EduKSX-Architektur

Stand: **01.01.2027** – Release 0.11.0 «Übertritt und Nachführungen»; nächste Version «0.12.0 – Offene Punkte nachführen» (Nachtrag 79).
[PROJEKTSTAND.md](PROJEKTSTAND.md) (aktuell), [PROJEKTSTAND-ARCHIV.md](PROJEKTSTAND-ARCHIV.md) (Verlauf), Konzepte in
`docs/KONZEPT-*.md`. Bei jeder Übergabe nachführen, spätestens wenn in einem Chat oder Thread alles erledigt ist –
danach wird er geschlossen.

## Start nächster Chat

1. Weiter mit 0.12.0, Etappe 2 bis 4 (Tabelle unten). Der Plan ist am 01.01.2027 freigegeben:
   [Plan 0.12.0](https://claude.ai/artifact/H4F4wAwkGhdSNTBpUqSDSK).
2. Statusregel beachten: KONZEPT-QUALITAET, Abschnitt «Statusregel für Konzepte».
3. EduKSX-Ident war beim Nachführen nicht erreichbar. Punkte dort stehen weiter auf «Offen» oder «Im Test», auch wenn sie gebaut sein können.
4. Nachträge bis 77 und die Entscheide bis 13.11.2026 stehen in [PROJEKTSTAND-ARCHIV.md](PROJEKTSTAND-ARCHIV.md).

## Nachtrag 01.01.2027 (79): 0.12.0 geplant, Etappe 1 umgesetzt

Entscheid per Kachel am 01.01.2027: «Ja, aufteilen und starten». Die Prüfungen vor echten Daten liegen neu in 0.13.0.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #521 Status nachführen | Rund 450 Angaben in 17 Dokumenten mit Beleg (Issue und Version) angeglichen, ältere Nachträge archiviert | Testliste im Issue | Im Test |
| #518, #519 | In KONZEPT-PROTOKOLLIERUNG (PR6), IDENT UT9, ROLLEN RO21 und CORE 4.3a eingetragen | EduKSX-Core #649 erscheint mit 0.21.0 | Im Test |
| #520 | – | Wartet auf EduKSX-Core 0.22.0 | Offen |
| #513 | In Core 0.19.0 umgesetzt (EduKSX-Core #645) | Abhaken und schliessen per Kachel | Im Test |
| #522 Konzeptlücken | 72 Auflagen nachgeprüft (P14), DATENSCHUTZ §1 bis §6 und STAND-DER-UMSETZUNG geschrieben, KI-Angriffswege mit Status, Passkey-Leitfaden, Regeln für die Adminseiten 2 bis 4 (P15) | Testliste im Issue | Im Test |
| #523 Entscheide | 17 Vorschläge aus dem [Plan](https://claude.ai/artifact/H4F4wAwkGhdSNTBpUqSDSK) einzeln per Kachel entschieden und eingetragen. Abweichend vom Vorschlag: Testmail weiter an jede Adresse (Nr. 4) | Drei Regeln zu Ident in DATENSCHUTZ (#369, #356/#357, VK13); Rechtsfragen bei der Fachperson (#22) | In Arbeit |
| #524 Übergabe an andere Repositorys | – | Etappe 4, zuerst Abgleich mit EduKSX-Ident | Offen |
| #22, #36, #285, #353, #461 | Nach 0.13.0 verschoben | Dritte und Erprobung | Offen |
| #234 | In der Sammlung «Anpassungen aus der Umsetzung» | Revidiertes IDG | Offen |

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
| #353 | Beschlossen per Kachel am 01.01.2027 (GS13) | Erprobung auf test in EduKSX-Ident | In Arbeit |
| #285 | Umfang und Glossary beschlossen per Kachel am 01.01.2027 | Offerten, Anbieter, Termin; EduKSX-Glossary #965 | In Arbeit |
| #22, #461 | Prüfauftrag Datenschutz um 14 Fragen und Anfragetext ergänzt (PR 514) | Fachperson und Datenschutzstelle der Schule bestimmen | Offen |
| #36 | Fragen an die Geschäftsstelle Edulog stehen in KONZEPT-IDENT §4.1a | Anfrage senden, Vertrag, Zugang | Offen |
| #515 | Modulvorlage §2: Registrierung neuer Module vollständig; im Serverbetrieb Dependabot statt Renovate (Plattform 7.4, Ident I2), per Kachel am 01.01.2027 beschlossen und erprobt | Testliste im Issue | Im Test |
| #234 | Wartet auf das Inkrafttreten des revidierten IDG | Datum | Offen |
