# Projektstand – Archiv (EduKSX-Architektur)

Ältere Einträge aus [PROJEKTSTAND.md](PROJEKTSTAND.md) und [UEBERGABE.md](UEBERGABE.md), neueste oben. Hierher
verschieben, wenn die aktuellen Dateien zu lang werden; nichts löschen.

## Aus der Übergabe, Nachträge 1 bis 77 (archiviert am 01.01.2027)

### Nachtrag 31.12.2026 (77): Etappe 1 gemergt, Etappe 2 und 3 beschlossen

Datenschutzprüfung P11: «mit Auflagen», 97 bis 117. Alles ist am 31.12.2026 per Kachel beschlossen.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Etappe 1 | PR 510 gemergt, #485 und #495 geschlossen; Folge-Issues EduKSX-Core #630, EduKSX-Registry #1044 bis #1046 | #484 und #486 bis das Core-Konzept nachgeführt ist; EduKSX-Ident #244 | Im Test |
| #506, #507, #284 | Beschlossen in ROLLEN UE5, ANMELDUNG AU4, API-GUIDELINE C10 Nr. 5 | Umsetzung: EduKSX-Core #631 bis #633, EduKSX-Registry #1047, EduKSX-Ident #245 und #246 | Im Test |
| #278 Geheimnisse | Beschlossen, abweichend von der Empfehlung: Abgleich vom Geheimnis-Repo nach 1Password, mit Auflagen 110 bis 117 | Konzept und Umsetzung: MarKusSX-Operation #449 | Im Test |
| #487, #488, #503, #473, #478, #480 | Nachgeführt in API-GUIDELINE D4, MODULVORLAGE W2, DESIGN DS42 und DS43, STACK, Modulregister | Icon für Finance: EduKSX-UI #488 | Im Test |

### Nachtrag 31.12.2026 (76): 0.11.0 aufgeteilt, Etappe 1 entworfen

Projektverantwortliche:r hat am 31.12.2026 per Kachel entschieden: «Aufteilen und 14 Issues freigeben». Dieser Nachtrag geht den Angaben zum Meilenstein in den
Nachträgen 74 und 75 vor. Datenschutzprüfungen P9 und P10: «mit Auflagen», 73 bis 96 eingearbeitet.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| 0.12.0 «Prüfungen vor echten Daten» | #22, #36, #285, #353, #461 verschoben, weil sie auf Dritte oder test warten | Fachperson, Angebot, Zugang zu Edulog, Erprobung | Offen |
| #234 | In der Sammlung «Anpassungen aus der Umsetzung» | Wartet auf das Inkrafttreten des revidierten IDG | Offen |
| #486 | KONZEPT-IDENT UT9, Nachtrag | Beschlossen am 31.12.2026 (Kachel); Merge, danach Folge-Issue in EduKSX-Core (R13, E43, E44) und EduKSX-Registry #440 | In Arbeit |
| #495 | KONZEPT-DB-GUIDELINE RS12 | Beschlossen am 31.12.2026 (Kachel); Merge, danach EduKSX-Registry #1031 | In Arbeit |
| #485 | KONZEPT-IDENT UT12 (Nachtrag), UT17 | Beschlossen am 31.12.2026 (Kachel); Merge, danach Folge-Issues in EduKSX-Ident und EduKSX-Registry | In Arbeit |
| #484 | KONZEPT-ROLLEN RO21 c | Beschlossen am 31.12.2026 (Kachel, volle Sicht); Merge, danach Registry (U113) anpassen, Schalter bleibt aus | In Arbeit |
| Etappe 2: #506, #507, #284, #278 | Freigegeben | Entwurf | Offen |
| Etappe 3: #487, #488, #503, #478, #480, #473 | Freigegeben | Nachführen; #503 wartet auf EduKSX-UI PR 486 | Offen |

### Nachtrag 31.12.2026 (75): Release 0.10.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.10.0 «Ausfall, Phishing und Administration» | Freigegeben per Kachel am 31.12.2026 («Ja, mit neuem Namen»; vorher «Vor dem Einsatz mit echten Daten»); alle Issues des Meilensteins sind geschlossen | – | 🟢 Erledigt |
| Umsetzung in den Modulen | Neu mit `triage`: EduKSX-Core #623 (BA20), #626 (ZF11), #627 (AU3); MarKusSX-Operation #448 (AU6) | Freigabe je Issue | Offen |
| Nächste Version 0.11.0 | Acht Issues verschoben (Nachtrag 74), dazu PR #489 (Blueprint 0.17.0) | Rechtliche Prüfung (#22), Angebot für den Sicherheitstest (#285), Zugang zu Edulog (#36), Erprobungen auf test | Offen |
| Auflage 71 | Übergabe lokaler Rollen in Modulen ohne Schule beim Konto bleibt ausgeschaltet | Weg ohne Angabe der Schule: #506 (`triage`) | Offen |
| Dauerhafter Ausfall von Ident (AU4) | – | Schwelle und Entscheid: #507 (`triage`) | Offen |

### Nachtrag 31.12.2026 (74): 0.10.0 aufgeteilt und umgesetzt

Auftrag von Projektverantwortliche:r im Chat vom 31.12.2026: Umfang kürzen, übrige Issues freigeben und in einem PR umsetzen.
Datenschutzprüfung P7: «unbedenklich mit Auflagen», 62 bis 72 eingearbeitet, nicht erneut geprüft.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #22, #36, #234, #278, #284, #285, #353, #461 | Verschoben nach «0.11.0 – Prüfungen vor echten Daten»: warten auf Fachperson, Angebot, Zugang, test oder ein anderes Repository | je Issue | Offen |
| #502 | MODULVORLAGE §4.4a und BA20 nach `eduksx/core` 0.15.0; BA19 und BA20 auf «Im Test» | Ablehnung bei `unknown` beschlossen (Auflage 64), Umsetzung EduKSX-Core #623 (`triage`) | Erledigt 🟢 |
| #490 | KONZEPT-CORE C12 und 4.3a, aus PR #491 übernommen | PR #491 geschlossen; weiter mit EduKSX-Core #576 (`triage`) | Erledigt 🟢 |
| #483 | PLATTFORM §4.2 CP1 bis CP7 | Umsetzung EduKSX-Connectors #385; Nutzungsbedingungen ZU PRÜFEN | Erledigt 🟢 |
| #299 | Bestätigt: weder DSFA noch Vorabkontrolle für dieses Repository | – | Erledigt 🟢 |
| #496 | UE5, VM19: keine Modulzuweisung bei der Übergabe | Beschlossen per Kachel vom 31.12.2026; Übergabe ohne Angabe der Schule (Auflage 71) | Erledigt 🟢 |
| #287 | ZF11, AN22, Merkblatt für Schulen | Beschlossen per Kachel vom 31.12.2026 (nur geschützte Konten); Umsetzung im Core | Erledigt 🟢 |
| #281 | ANMELDUNG §2a, AN23 | Beschlossen per Kachel vom 31.12.2026; Schwelle für dauerhaften Ausfall (AU4), Übung auf test (AU6) | Erledigt 🟢 |
| #499 | War schon umgesetzt (Nachtrag 72) | – | Erledigt 🟢 |

### Nachtrag 31.12.2026 (73): EduKSX-Core 0.16.0 gebaut

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| EduKSX-Core #600 bis #606 | Etappe 1 der Administrationsseiten im Core gebaut (PR 622), Umsetzung auf Datenschutz geprüft | Bausteine in EduKSX-UI #479 bis #482, Übernahme in den Modulen | Im Test |
| KONZEPT-ROLLEN GW1 bis GW6, AI3, DT7 | im Core gebaut (EduKSX-Core #556, #436, #558, #301) | Übernahme in den Modulen; Fristen und Vorlage der Rollen ZU PRÜFEN (#22) | Im Test |
| KONZEPT-DB-GUIDELINE B13 EB6, DB-E38 | im Core gebaut (EduKSX-Core #523) | Der Löschlauf jedes Moduls fragt den Core täglich und vor jedem Löschen | Im Test |
| KONZEPT-MODULVORLAGE MV3 | Name des Rechts: `mail_recipients.read` (EduKSX-Core #390) | Recht in den Modulen aufnehmen und vergeben | Im Test |

### Nachtrag 31.12.2026 (72): Seiten für Administration, System und Entwickler

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #499 | [KONZEPT-ADMINSEITEN](KONZEPT-ADMINSEITEN.md) beschlossen (ADE1 bis ADE6), per Kacheln vom 31.12.2026 | Freigabe je Issue: EduKSX-Core #600 bis #606, EduKSX-UI #479 bis #482 (`triage`); danach Übernahme in den Modulen | Im Test |
| Datenschutzprüfung P6 | Etappe 1 «unbedenklich mit Auflagen»; 51 bis 61 eingearbeitet (ADS8 bis ADS16), per Kachel vom 31.12.2026 beschlossen | Prüfung der Umsetzung; Etappen 2 bis 4 je eigene Prüfung | Offen |

### Nachtrag 31.12.2026 (71): Rollenvergabe im Modul, Bestätigungen aus Ident

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #481 | KONZEPT-ROLLEN VM8, VM19, VM22 e: Module ohne Schule beim Konto (heute das Glossary) bleiben ausgeschlossen, beschlossen per Kachel vom 31.12.2026 | Neu prüfen, sobald ein solches Modul eine nach VM3 vergebbare Rolle führt | Erledigt 🟢 |
| #482 | VM22 und VM23 bestätigt, VM13 ergänzt (Sichtung durch die bestätigende Person), Vermerke in VM4, VM7 und VM20 erledigt; Kacheln vom 28.12.2026 in EduKSX-Ident #183 | Belege auf test nach VM22 h und l (EduKSX-Ident); rechtliche Fragen (#22) | Erledigt 🟢 |
| Datenschutzprüfung P5 | «unbedenklich mit Auflagen», 48 bis 50 eingearbeitet und per Kachel vom 31.12.2026 bestätigt; ersetzt die Vermerke «zu bestätigen» in den Nachträgen 42, 43 und 45 | Übergabe lokaler Rollen in Module ohne Schule beim Konto (UE5): #496 (`triage`) | Offen |

### Nachtrag 30.12.2026 (70): Bestandsabgleich, zwei Nachträge

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #492 | BA19, beschlossen per Kachel vom 30.12.2026 | Umsetzung mit EduKSX-Core #484 (0.15.0), Datenschutzprüfung vor dem Bau | In Arbeit |
| #493 | BA20, beschlossen per Kachel vom 30.12.2026 | Umsetzung mit EduKSX-Core #496 (0.15.0), Datenschutzprüfung vor dem Bau; Höchstdauer ZU PRÜFEN (#22) | In Arbeit |

### Nachtrag 28.12.2026 (69): Release 0.9.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.9.0 «Entscheide nach Prototypen» | Freigegeben per Kachel am 28.12.2026 («Ja, 0.9.0 freigeben»); alle Issues des Meilensteins sind geschlossen | – | 🟢 Erledigt |
| Umsetzung in den Modulen | Folge-Issues mit `triage` angelegt (Nachtrag 68) | Freigabe je Issue | Offen |
| Nicht geprüfte Punkte aus #35, #37, #51, #52 | in den Issues als «Nicht geprüft» vermerkt | Folge-Issues in EduKSX-Core, my-github-blueprint, EduKSX-Suite, EduKSX-Glossary und EduKSX-Intranet; DPoP wartet auf Zitadel | Offen |
| Vor echten Daten (0.10.0) | #36 verschoben | Vertrag und Zugang zu Edulog; Fristen zu den Auflagen 39 und 41 (#22) | Offen |

### Nachtrag 28.12.2026 (68): 0.9.0, alle 16 Issues entworfen und beschlossen

Auftrag von Projektverantwortliche:r im Chat vom 28.12.2026 («Version 0.9.0 vollständig umsetzen»). Projektverantwortliche:r hat die Vorschläge am 28.12.2026 per Kachel
beschlossen, die Reste sind Folge-Issues mit `triage`. Datenschutzprüfung P4: «unbedenklich mit Auflagen»; die Auflagen 37 bis 47 sind eingearbeitet und
nachgeprüft, offen sind die Fristen zu 39 und 41 (#22) ([Auflagen](DATENSCHUTZ-AUFLAGEN.md)).

| Issue | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #34 | Prototyp `poc/rls/` bestanden; DB-GUIDELINE B1, B5, DB-E5 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #566 | Erledigt 🟢 |
| #35 | PRUEFAUFTRAG-DPOP-MTLS §3a, API C1, IDENT I9 | Beschlossen am 28.12.2026 (Kachel); Prüfung bei jeder Hauptversion von Zitadel | Erledigt 🟢 |
| #36 | IDENT Kapitel 5, Stand des PoC | echter Edulog-Anschluss (Vertrag und Zugang): #36 verschoben nach 0.10.0 | Offen |
| #37 | Probe-Modul von Hand erzeugt (MODULVORLAGE §4.4a) | weiter mit EduKSX-Core #567, my-github-blueprint #254 | Erledigt 🟢 |
| #43 | CONNECT K4 bis K7 | Beschlossen am 28.12.2026 (Kachel); Bau von `connect` erst bei Bedarf | Erledigt 🟢 |
| #51 | Stand der EduKSX-Suite (SELBSTHOSTING §4.5) | weiter mit EduKSX-Suite #31 | Erledigt 🟢 |
| #52 | PLUGINS P10, Schema `search-result` (SP28) | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Glossary #953, EduKSX-Intranet #46 | Erledigt 🟢 |
| #207 | IDENT I13: OpenID Connect mit Edulog, belegt im Leitfaden | Beschlossen am 28.12.2026 (Kachel); Probe am echten Zugang mit #36 | Erledigt 🟢 |
| #231 | DB-GUIDELINE E4a, `third-party.json` | Beschlossen am 28.12.2026 (Kachel) | Erledigt 🟢 |
| #236 | KONZEPT-ROLLEN nachgeführt | Beschlossen am 28.12.2026 (Kachel) | Erledigt 🟢 |
| #279, #280 | IDENT §5.1: kein Testclient, keine DEV-Instanz | Beschlossen am 28.12.2026 (Kachel) | Erledigt 🟢 |
| #470 | `v2/access-assignment` mit verkürzter Form (SP26) | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Ident #230, EduKSX-Core #568 | Erledigt 🟢 |
| #471 | Schlüssel `orgchart`, Überprüfung 31.12.2027 | Beschlossen am 28.12.2026 (Kacheln) | Erledigt 🟢 |
| #474 | ANMELDUNG §6a, AN19 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Time #38 (dazu #30, #32) | Erledigt 🟢 |
| #476 | Escola-Profil 1.1 (SP27) | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Connectors #378, EduKSX-Registry #729, EduKSX-Connectors-Client #10 | Erledigt 🟢 |

### Nachtrag 28.12.2026 (67): Release 0.8.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.8.0 «Offene Entscheide zu Ident und Rechten» | Freigegeben per Kachel am 28.12.2026 («Ja, 0.8.0 freigeben»); alle Issues des Meilensteins sind geschlossen | – | 🟢 Erledigt |
| Umsetzung in den Modulen | Folge-Issues mit `triage` angelegt (Nachtrag 66) | Freigabe je Issue, zuerst EduKSX-Core #554 (EduKSX-Registry #532 wartet) | Offen |
| Nächste Version 0.9.0 | Neu darin: #470 (Schema für beendete Zuweisungen), #471 (Schlüssel `organization`) | Freigabe der Issues | Offen |
| Vor echten Daten (0.10.0) | #461 verschoben | Prüfung durch die Datenschutzstelle der Schule; Fachfragen #22 | Offen |

### Nachtrag 27.12.2026 (66): 0.8.0, alle 16 Issues entworfen und beschlossen

Auftrag von Projektverantwortliche:r im Chat vom 27.12.2026 («Version 0.8.0 komplett umsetzen»). Was schon entschieden war, ist nachgeführt.
Alles andere, auch das später dazugekommene #468, hat Projektverantwortliche:r am 28.12.2026 per Kachel beschlossen. Datenschutzprüfung aller 16
Issues: «unbedenklich mit Auflagen», eingearbeitet und nachgeprüft ([Auflagen](DATENSCHUTZ-AUFLAGEN.md)).

| Issue | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #459 | KONZEPT-ANMELDUNG ZF2, ZF8 bis ZF10, AN20 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #554, EduKSX-Registry #726 (zu #532) | Erledigt 🟢 |
| #440 | KONZEPT-ANMELDUNG PP17, AN21; KONZEPT-IDENT UT12 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Ident #229 | Erledigt 🟢 |
| #320 | PP1, PP10, PM4; Status von PP und PL | Beschlossen am 28.12.2026 (Kachel); weiter mit Hinweis und Schalter in Ident: EduKSX-Ident #137, #138 | Erledigt 🟢 |
| #317 | PM7 | Beschlossen am 28.12.2026 (Kachel); umgesetzt im Core, Testliste offen | Erledigt 🟢 |
| #449 | VK4 (h), KONZEPT-DB-GUIDELINE B9 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #557, EduKSX-Glossary #946 | Erledigt 🟢 |
| #461 | KONZEPT-ROLLEN §5 GW1 bis GW6, KONZEPT-PROTOKOLLIERUNG §3a | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #556, EduKSX-UI #391; Prüfung durch die Datenschutzstelle der Schule (verschoben nach 0.10.0) | Offen |
| #426 | KONZEPT-ROLLEN GR11 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Registry #727 | Erledigt 🟢 |
| #405 | KONZEPT-ROLLEN DT7 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #558 | Erledigt 🟢 |
| #349 | KONZEPT-ROLLEN MX6, MX15; VK4 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #559 | Erledigt 🟢 |
| #337 | KONZEPT-ROLLEN MX15, DT8 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #560, EduKSX-Ident #231 | Erledigt 🟢 |
| #319 | KONZEPT-ROLLEN §8o, Schema SP25 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #555, EduKSX-Ident #232 | Erledigt 🟢 |
| #318 | KONZEPT-IDENT IA4, IA14 bis IA16, Schema SP24 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #561, EduKSX-Ident #230, Schema #470 | Erledigt 🟢 |
| #452 | KONZEPT-IDENT SL1, SL3 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Ident #192 | Erledigt 🟢 |
| #412 | KONZEPT-IDENT §3b und ZK2 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Ident #228 | Erledigt 🟢 |
| #421 | Modulregister, Modulkarten, AN19, Plattform 4.2, Datenschutz §2 | Verweise und offene Punkte: Schlüssel und Überprüfungsdatum: #471; EduKSX-Time #32, EduKSX-Flow #45; Abgrenzung Flow und Planner in den Issues #1 nachgeführt | Erledigt 🟢 |
| #424 | KONZEPT-PLATTFORM 4.2 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #562, EduKSX-Time #32 | Erledigt 🟢 |
| #468 | KONZEPT-ROLLEN §8p PE1 bis PE8, RO34 | Beschlossen am 28.12.2026 (Kachel); weiter mit EduKSX-Core #563 (zu #365 Punkt 3) | Erledigt 🟢 |

### Nachtrag 27.12.2026 (65): Release 0.7.0

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Release 0.7.0 «Module und Plattform» | Freigegeben per Kachel am 27.12.2026 («PR 463 mergen, 0.7.0 freigeben»); alle Issues des Meilensteins sind geschlossen | – | 🟢 Erledigt |
| Nächste Version 0.8.0 | Freigegeben und veröffentlicht (Nachtrag 67) | – | 🟢 Erledigt |

### Nachtrag 27.12.2026 (64): Rest von 0.7.0 nachgeführt

Freigegeben per Kachel am 27.12.2026 («Mergen und 7 Issues freigeben»).

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-DESIGN DS15, DS24, DS31, DS40, DS41 (#453, #458, #460, #462, #464) | Entscheide vom 25. bis 27.12.2026 aus EduKSX-UI nachgeführt; DS40 Gerätevorschau und DS41 Farben für den Bearbeitungsstand sind neu | – (am 27.12.2026 abgehakt und geschlossen) | 🟢 Erledigt |
| KONZEPT-ANMELDUNG NK4 (#448) | Notfallkonto bei gestörtem Protokoll: Anmelden und Sperren gehen, Meldung bleibt Pflicht (Kachel vom 25.12.2026). Datenschutzprüfung des Entwurfs: «unbedenklich mit Auflagen», fünf Auflagen danach eingearbeitet, nicht erneut geprüft | Nachführen von Hand und Regel bei ausgebliebener Meldung per Kachel am 27.12.2026 bestätigt, #448 geschlossen; doppelter Ausfall: EduKSX-Core #549 (`triage`) | Im Test |
| Projektseite (#446) | Dünne Linien auf `primary-mark`, neu gebaut mit den Farben von EduKSX-UI 0.17.0; dunkler Modus im Bildvergleich unverändert | – (am 27.12.2026 abgehakt und geschlossen) | 🟢 Erledigt |

### Nachtrag 27.12.2026 (63): Test-Issues geschlossen, offene Issues auf Versionen verteilt

Auftrag von Projektverantwortliche:r im Chat vom 27.12.2026. Dieser Nachtrag geht den Angaben zu Issue-Status und Meilenstein in
den älteren Nachträgen vor. Die Verteilung ist eine Planung, keine Freigabe: Issues mit `triage` bleiben `triage`.

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| 42 Issues auf `_3 Beta-Test` | Testlisten abgehakt, geschlossen, Meilenstein 0.7.0: #286, #335, #336, #340, #343, #352, #355, #356, #357, #359, #361, #362, #363, #366, #368, #369, #371, #373, #375, #376, #377, #378, #380, #382, #384, #386, #389, #391, #392, #401, #403, #406, #407, #409, #410, #414, #417, #422, #427, #428, #430, #432 | Umsetzung in den Modulen läuft über die Issues dort | 🟢 Erledigt |
| #454 | War erledigt und nur mangels Version wieder offen; geschlossen in 0.7.0 | – | 🟢 Erledigt |
| #183, #184, #195, #199 | Geschlossen ohne Version, jetzt in 0.7.0 | – | 🟢 Erledigt |

| Version | Offene Issues | Warum hier | Status |
| --- | --- | --- | --- |
| 0.7.0 – Module und Plattform | #446, #448, #453, #458, #460, #462, #464 | Entscheid liegt vor, nur nachführen; danach ist 0.7.0 bereit für das Release | Offen |
| 0.8.0 – Offene Entscheide zu Ident und Rechten | #317, #318, #319, #320, #337, #349, #405, #412, #421, #424, #426, #440, #449, #452, #459, #461 | Die Umsetzung in Ident, Core, Registry und weiteren Modulen braucht die Antworten; zuerst #459 (EduKSX-Registry #532 wartet) | Offen |
| 0.9.0 – Entscheide nach Prototypen | #34, #35, #36, #37, #43, #51, #52, #207, #231, #236, #279, #280 | Braucht Prototyp, Testzugang oder Arbeit in anderen Repositorys | Offen |
| 0.10.0 – Vor dem Einsatz mit echten Daten | #22, #234, #281, #284, #285, #287, #299, #353 | Vor der ersten echten Schule nötig | Offen |
| Sammlung Verbesserungen | #278 | Bequemlichkeit im Betrieb, ohne Termin | Offen |

### Nachtrag 25.12.2026 (62): Technik der Stile (DS20, #450)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-DESIGN DS20 (#450) | Technik, Modul-Symbole, Startbild und Vorgabe ergänzt; freigegeben von Markus per Kachel «Alles auf einmal» und im Chat, umgesetzt mit EduKSX-UI #296 | Testliste in EduKSX-UI #287 | Im Test |

### Nachtrag 25.12.2026 (61): Wählbare Stile (DS20, EduKSX-UI #287)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-DESIGN DS20 | Beschlossen am 25.12.2026: Umschaltung «Stil» mit Klassisch, Campus und Bühne, später Clay und Glas, Papier nicht; Space Grotesk für Titel in Campus und Bühne; §3 und DS29 angeglichen | Technik, Modul-Symbole und Vorgabe: siehe Nachtrag 62 | Erledigt |

### Nachtrag 25.12.2026 (60): CI-Orange im hellen Modus (DS19, EduKSX-UI #286)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-DESIGN DS19 | Beschlossen per Kachel am 25.12.2026 (Variante A): `#FF8A00` auf Flächen, `#D97400` nur für dünne Markierungen (`primary-mark`); §3, §5 und KONZEPT-IDENT GS4 angeglichen | Umsetzung in EduKSX-UI #286, dort auch KONZEPT-MARKE §5.2 | In Arbeit |
| Projektseite `site/` | – | Dünne Linien auf `primary-mark` umstellen, sobald `@eduksx/ui` das Token enthält (#446) | Offen |

### Nachtrag 25.12.2026 (59): Klärungen zu Fall B des Übertritts (#443 Punkte 3 bis 9)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT16, IA13 (#443 Punkte 3 bis 9) | Beschlossen (Kacheln «Alle sieben freigeben» und «Ja, mergen»): «erledigt», Fristen, neuer Link, Adressen und Prüfkennzeichen (SP23), Löschen eines Codes, Beenden einer einzelnen Zuweisung, Inhalt des Tokens; drei Schemas ergänzt; Datenschutz geprüft («unbedenklich mit Auflagen», sieben Auflagen eingearbeitet) | Umsetzung mit EduKSX-Ident #37 und EduKSX-Registry #510; Testliste #443 | Im Test |

### Nachtrag 25.12.2026 (58): Rolle der Leitung im Übertritt (#443 Punkt 1)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT6, IA13 (#443 Punkt 1) | Beschlossen (Kacheln «Über Ident, Konzept ergänzen» und «Ja, mergen»): Leitung erhält die Rolle mit Einlösecode wie in UT14 Fall B, Geltungsbereich `sending_organization` in zwei Schemas, höchstens drei Leitungen je Gemeinde; Datenschutz geprüft («unbedenklich mit Auflagen», eingearbeitet bis auf die kürzere Befristung ohne Bindung, ZU PRÜFEN) | Umsetzung mit EduKSX-Ident #37 und EduKSX-Registry #510 | Im Test |
| KONZEPT-IDENT UT14 (#443 Punkt 2) | Festgehalten (entschieden per Kachel «Vorerst nein, dafür der Link»): Rollen des Übertritts über Ident ohne Rechte mit zweiter Person | – | Im Test |
| KONZEPT-IDENT IA13, UT14 (Berichtigung nach Prüfung gegen Ident) | `function_role` statt `role` in zwei Schemas, Prüfung der Rolle über `scope_types` der Rechte, `transition` ergänzt Ident, Prüfkennzeichen in Fall B aus Übertritt und Einlösecode | Berechnung des Prüfkennzeichens (#443 Punkt 6) | Im Test |
| #443 Punkte 3 bis 9 | Beschlossen, siehe Nachtrag 59 | – | Im Test |

### Nachtrag 24.12.2026 (57): Zuweisungen im Übertritt zu Ident, Grenzen für das Schuljahr (#439, #441)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT14, IA13 (#439) | Beschlossen per Kachel «Ja, so beschliessen und mergen» (freigegeben per Kachel «Beide freigeben»): Auswahl in der Registry, Bestätigung auf einer Seite von Ident mit Passkey; Fall B mit Einlösecode, Ident erhält keine Adresse; fünf Schemas mit Beispielen in `spec/v2`; Datenschutz geprüft («unbedenklich mit Auflagen», 15 Auflagen eingearbeitet) | Umsetzung mit EduKSX-Ident #37 (Teil 3) und EduKSX-Registry #510 (Paket 6) | Im Test |
| KONZEPT-IDENT UT15 (#441) | Beschlossen per Kachel «Ja, so beschliessen und mergen»: beim Eröffnen höchstens zwei Jahre voraus, 31. Juli nicht vorbei, sonst 422 | Umsetzung mit EduKSX-Ident #37 und EduKSX-Registry #510 | Im Test |
| UT3, IA11, KONZEPT-ROLLEN UE3 | Verweis auf §8i berichtigt: Dienst-Token der Instanz, eigenes Token je schreibendem Scope, höchstens 90 Tage | die 90 Tage erzwingt Ident erst mit EduKSX-Ident #37 | Im Test |

### Nachtrag 24.12.2026 (56): Bestandsabgleich im Übertritt (#436)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-BESTANDSABGLEICH BA18 | Beschlossen per Kachel «Ja, so beschliessen und mergen» (freigegeben per Kachel «Ja, jetzt nachtragen»): Zuweisung im Übertritt ohne Zugehörigkeit gilt als `active`, danach `removed`; Notbremse zählt Konten eines selbst abgeschlossenen Übertritts nicht; Beschreibung in `spec/v2/account-status` ergänzt; Datenschutz geprüft («unbedenklich mit Auflagen», fünf Auflagen eingearbeitet) | Umsetzung mit EduKSX-Ident #37 und EduKSX-Registry #510; Testliste #436 | Im Test |

### Nachtrag 24.12.2026 (55): Wiederöffnen mit Grund und Schliessen nach 30 Tagen (#432)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT8, zwei Prüfpunkte | Nach der Kachel «Grund und Schliessen nach 30 Tagen» (EduKSX-Registry #510) nachgeführt; das Schliessen gilt als spätestes Enddatum neuer Zugänge; Datenschutz geprüft («unbedenklich mit Auflagen», vier Auflagen eingearbeitet) | Gebaut in EduKSX-Registry PR 514 | Im Test |

### Nachtrag 24.12.2026 (54): Organisation der Anmeldung im Übertritt (#427 Punkt 3)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT12, Nachtrag | Entschieden per Kachel am 24.12.2026 («Zuweisung genügt»); Nachtrag geschrieben, Verweis in KONZEPT-ANMELDUNG OA2; Datenschutz geprüft («unbedenklich mit Auflagen», acht Auflagen eingearbeitet) | Umsetzung in EduKSX-Ident #37 nach der fertigen Ident 0.4.0; KONZEPT-BESTANDSABGLEICH nachführen; Austritt bei einer Gemeinde ausserhalb von Ident ZU PRÜFEN | Im Test |

### Nachtrag 24.12.2026 (53): Wiederöffnen eines abgeschlossenen Übertritts (#432)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT UT8, Nachtrag | Beschlossen per Kachel am 24.12.2026 («Nur für Korrekturen in der Registry», «Ja, mergen» (EduKSX-Registry #510): in Ident bleibt der Übertritt abgeschlossen, nichts lebt wieder auf, neue Zugänge nur durch die aufnehmende Schule und längstens bis 31. Juli vor der Aufnahme; Datenschutz geprüft («unbedenklich mit Auflagen», eingearbeitet) | Umsetzung in EduKSX-Registry #510 (Paket 2); Grund und Schliessen siehe Nachtrag 55 | Im Test |

### Nachtrag 24.12.2026 (52): Entwicklermodus für UI-Bausteine (EduKSX-UI #280, #281)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-DESIGN DS39 | Variante A am 24.12.2026 im Chat gewählt, nur DEV und TEST | Bau in EduKSX-UI (#280, danach #281), dann Übernahme je Modul mit eigenem Issue | Offen |
| KONZEPT-ROLLEN §4, Recht `system.develop` | Beschlossen per Kachel am 24.12.2026, getrennt von `system.admin` | Im Steckbrief der Module ergänzen | Offen |

### Nachtrag 24.12.2026 (51): Schemas zum Übertritt und zur Übergabe lokaler Rollen (#427, #430)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Meldung zum Übertritt (#427 Punkt 1, IA11, SP20) | Beschlossen per Kachel am 24.12.2026 («Ja, so mergen»): Schemas `transition-report` und `transition-state` mit Beispielen; Ende spätestens 31. Juli vor der Aufnahme (UT8 präzisiert); Scope `ident:transitions.report`; Rückmeldungen aus der Planung von EduKSX-Registry #510 eingearbeitet (eigene Kennung je Schulgemeinde, Schuljahr der Aufnahme, Antwort bei älterer Nummer) | Wiederöffnen eines abgeschlossenen Übertritts (Kachel der Registry offen, allenfalls Nachtrag zu UT8); danach EduKSX-Registry #510 und EduKSX-Ident #37 | Im Test |
| Geltungsbereich für Fall C (#427 Punkt 2, UT7) | Eigener Bereich `transition_case` in `oidc-claims` und `access-assignment` | Eintrag in `ScopeTypes` im Core | Im Test |
| Organisation der Anmeldung (#427 Punkt 3, UT12) | Entschieden am 24.12.2026, siehe Nachtrag 54 | – | Im Test |
| Übergabe lokal geführter Rollen (#430, IA12, SP21) | Schemas `access-proposals-request` und `access-proposals` mit Beispielen; Scope `ident:access.proposals`; UE3 präzisiert (Vorhalten höchstens 10 Minuten); Datenschutz geprüft («unbedenklich mit Auflagen», neun Auflagen eingearbeitet, gilt für beide Schemas) | danach EduKSX-Core #528 und EduKSX-Ident #159; Abbildung lokaler Geltungsbereiche bleibt ZU PRÜFEN (UE12) | Im Test |

### Nachtrag 24.12.2026 (50): Lokal geführte Rollen an Ident übergeben (#428)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-ROLLEN §8n, RO31, UE1 bis UE13 | Beschlossen per Kachel am 24.12.2026 («Ja, so beschliessen und mergen»; Anlass EduKSX-Ident #159, für 0.5.0 freigegeben); Datenschutz geprüft («unbedenklich mit Auflagen», sechs Auflagen eingearbeitet); MX6 und MX17 nachgeführt | Schema der Übergabe in `spec/`; Umsetzung in EduKSX-Ident #159 und im Core (Issue mit `triage`) nach der fertigen Ident 0.4.0; Geltungsbereiche und Aufbewahrung ZU PRÜFEN | Im Test |

### Nachtrag 24.12.2026 (49): Übertritt zwischen Registry und Ident (#409)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-IDENT §3d, I19, UT1 bis UT13 | Variante A und Fragen 1 bis 7 von Projektverantwortliche:r per Kachel entschieden (24.12.2026); Datenschutz geprüft («unbedenklich mit Auflagen», sechs Auflagen eingearbeitet) | Core-Konzept zu Fall A nachführen (Issue in EduKSX-Core); Schema der Meldung und Geltungsbereich für Fall C (UT3, UT7); Organisation der Anmeldung (UT12); Fachperson (UT13, #22); Umsetzung EduKSX-Ident #37 und Issue in EduKSX-Registry | Im Test |

### Nachtrag 24.12.2026 (48): GR11, sechs Punkte aus dem Bau in der Registry (#422)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-ROLLEN GR11, Nachtrag #422 (1 bis 6) | Freigegeben am 24.12.2026 (Kachel «Ja, nach den Empfehlungen»); Datenschutz geprüft («unbedenklich mit Auflagen», fünf Auflagen eingearbeitet) | Umsetzung EduKSX-Registry (Punkt 1 dort im Entwurf, Punkte 5 und 6 als Issue mit `triage`); Konto nur für den Halt und Dauer von 12 Monaten ZU PRÜFEN (#22) | Im Test |

### Nachtrag 24.12.2026 (47): Löschfristen bei eingeschränkter Bearbeitung (#417)

| Punkt | Status |
| --- | --- |
| DB-Standard B13 EB6, DB-E38 (a bis g), entschieden am 24.12.2026 (Kachel «Weg A, mergen»): Frist läuft weiter, Löschung wartet bis zum Ende der Einschränkung, Nachfrist 30 Tage, Datum der Überprüfung Pflicht (höchstens ein Jahr), nach Fristablauf Überprüfung alle 90 Tage mit zweiter Person; gilt nur für Einschränkungen mit Geschäftsnummer, nicht für vom Modul selbst gesetzte. Datenschutz geprüft («unbedenklich mit Auflagen» als Entscheidvorlage, sechs Auflagen eingearbeitet). | Im Test |
| Fachperson Datenschutz: Prüfauftrag Frage 17, neun Teilfragen zu DB-E38 (#22) | Offen |
| Folgen bei Weg A, je als Issue mit `triage` im Repository: EduKSX-Core (Nachfrist und Abfrage «Löschung wartet» am Baustein der Einschränkung, Vorlage am Datum der Überprüfung), EduKSX-Glossary (Datum der Überprüfung führen, Nachfrist und Mitteilung; #860), EduKSX-Registry (Fristenlauf prüft die Einschränkung) | Offen |
| Selbst gewählte Punkte der Nachträge 40 bis 45 (#401, #403, #406, #407, #410, #414): von Projektverantwortliche:r am 24.12.2026 bestätigt (Kachel «Bestätigen, Aussetzen bleibt aus»). Das Restrisiko Userinfo (#410) ist nicht angenommen: Das Aussetzen von Rollen im Modul bleibt aus, bis der Beleg auf test vorliegt und neu gefragt ist | Im Test |
### Nachtrag 23.12.2026 (46): Öffentlicher Service der Connectors (#419)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Plattform §4.2, Ausnahmeregister, Register der Module | Abweichung «öffentlich statt intern» nach dem Entscheid vom 23.12.2026 eingetragen | Satz «Module nutzen weiterhin den internen Connector-Server» am 23.12.2026 bestätigt; offen: Folgenabschätzung EduKSX-Connectors #301 | Im Test |

### Nachtrag 23.12.2026 (45): Herkunftsabfrage für Modulzuweisungen (#414)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VM23, `spec/v2/access-assignment` | Feld `origin` und Regeln für Modulzuweisungen im Schema, sechs Beispiele; Aussetzen ohne vergebbare Rolle festgehalten; Datenschutz geprüft, drei Auflagen eingearbeitet; Merge ohne Kachel nach dem Auftrag vom 23.12.2026 19:07 | Von Projektverantwortliche:r zu bestätigen; Umsetzung EduKSX-Ident #183, EduKSX-Core #509 | Im Test |

### Nachtrag 23.12.2026 (44): Zugang nach dem Lösen, vier Auslegungen (#407)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VK4 e bis h | Vom Koordinator im Rahmen des Auftrags vom 23.12.2026 19:07 freigegeben, nach eigener Empfehlung eingetragen; (e) präzisiert: der Eintrag im Sicherheitsprotokoll nach AI1 bleibt; Datenschutz geprüft, fünf Auflagen eingearbeitet | Von Projektverantwortliche:r zu bestätigen; (g) zweite Person aus dem Betrieb nicht entschieden (Fachperson, #22); (f) Entfernen eines Anmeldemittels erst nach Entscheid zur Wartefrist; Folge-Issues in EduKSX-Core und EduKSX-Glossary | Im Test |

### Nachtrag 23.12.2026 (43): VM22 k und l berichtigt (#410)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VM22 k, l | Nach Befund aus EduKSX-Ident (Quelltext des Anmeldedienstes): Nachweis zählt nur beim Ausstellen eines Tokens; Beleg zu Userinfo entfällt, Restrisiko vorläufig angenommen; Datenschutz geprüft, drei Auflagen eingearbeitet | Projektverantwortliche:r bestätigt das Restrisiko, bis dahin bleibt das Aussetzen aus; Erprobung auf test | Im Test |

### Nachtrag 23.12.2026 (42): Festlegungen aus dem Bau in Ident (#406)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VM22 a bis l | Wahlen W1 bis W19 aus EduKSX-Ident #183 geprüft und vorläufig übernommen, Nachweis der Sitzung (k) und Userinfo (l) neu geregelt; Datenschutz geprüft, fünf Auflagen eingearbeitet; Merge ohne Kachel nach dem Auftrag vom 23.12.2026 19:07 | Alle Festlegungen von Projektverantwortliche:r zu bestätigen; Belege auf test zu (h) und (l); Übergang (j) nur mit erfundenen Daten; Umsetzung EduKSX-Ident #183, EduKSX-Core #509 | Im Test |

### Nachtrag 23.12.2026 (41): Nachträge zu GR11 und §8m bereinigt (#403)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| GR11, RU5, RU6, Manifest-Schema | Durchsicht der Nachträge #388, #391, #392, #397, #399, #401 nach dem Auftrag vom 23.12.2026 19:07; zehn Befunde behoben, Datenschutz geprüft, vier Auflagen eingearbeitet | Selbst gewählt, von Projektverantwortliche:r zu bestätigen: Merkmal mit zwei Stufen, Löschung von Merkmal und Zahl erst mit Anmeldung oder Konto, Konto nur mit Rolle, die den Zugang gibt; Umsetzung in EduKSX-Registry #481 | Im Test |

### Nachtrag 23.12.2026 (40): Randfälle beim Öffnen gesperrter Konten (#401)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| GR11, sechs Randfälle | Per Kachel am 23.12.2026 freigegeben («Ja, nach den Empfehlungen»), eingetragen; Datenschutz geprüft, fünf Auflagen eingearbeitet; Merge ohne Kachel nach dem Auftrag vom 23.12.2026 19:07 | ZU PRÜFEN: zweite Person an kleinen Schulen, Öffnen nach «Behalten», Feststellen des Ausfalls; Höchstdauer des Ruhens vorläufig 30 Tage (selbst gewählt); Umsetzung in EduKSX-Registry #481 | Im Test |

### Nachtrag 23.12.2026 (39): Öffnen von Hand nach Ablauf der 12 Monate (#399)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| GR11 | Per Kachel am 23.12.2026 entschieden («Einmal 90 Tage, dann Schluss»), eingetragen; Datenschutz geprüft, drei Auflagen eingearbeitet | ZU PRÜFEN: Wartezeit eines Moduls und die 12 Monate; Umsetzung in EduKSX-Registry #481; #399 per Kachel am 23.12.2026 geschlossen | Erledigt |

### Nachtrag 23.12.2026 (38): Konto von Hand öffnen nach abgelaufener Frist (#397)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| GR11 | Per Kachel am 23.12.2026 freigegeben (neue Frist von 90 Tagen je Öffnen), eingetragen; Datenschutz geprüft, vier Auflagen eingearbeitet | ZU PRÜFEN: Grund oder zweite Person ab der dritten Öffnung, Öffnen bei gelöster Verknüpfung; in EduKSX-Registry gebaut (PR 480), Abweichungen in EduKSX-Registry #481; #397 per Kachel am 23.12.2026 geschlossen | Erledigt |

### Nachtrag 23.12.2026 (37): Manifest und Token für im Modul vergebene Rollen (#391)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VM18–VM21, Schemas | Freigegeben per Kachel am 23.12.2026; Schlüssel, Felder und Beispiele eingetragen; Datenschutz geprüft, sechs Auflagen eingearbeitet | Umsetzung in EduKSX-Ident #183, EduKSX-Core #509, EduKSX-UI #264; Module ergänzen den Schlüssel erst danach | Im Test |

### Nachtrag 23.12.2026 (36): Konto öffnen ohne erkennbare Funktion (#388)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| GR11, Bestandsabgleich §4.2 | Per Kachel am 23.12.2026 entschieden («Öffnen, mit neuer Frist»), eingetragen; Datenschutz geprüft, sechs Auflagen eingearbeitet | Frist von 90 Tagen ZU PRÜFEN; in EduKSX-Registry gebaut (PR 480); #388 per Kachel am 23.12.2026 geschlossen | Erledigt |

### Nachtrag 23.12.2026 (35): Rückweg, wenn Ident stillsteht (#392)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| PP16, OA10 | Per Kachel am 23.12.2026 entschieden («Erst im Notfall einrichten»), eingetragen; Datenschutz geprüft, acht Auflagen eingearbeitet | Beleg beider Stufen auf test vor der fertigen Ident 0.4.0 (Betrieb, EduKSX-Ident); Punkte mit ZU PRÜFEN in PP16; dauernder Zugang auf test danach entfernen | Im Test |

### Nachtrag 23.12.2026 (34): Rollen im Modul vergeben, in Ident gespeichert (#389)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO30, VM1–VM17 | Grundsatz per Kachel am 23.12.2026 entschieden, §8m eingetragen; Datenschutz geprüft, zwölf Auflagen eingearbeitet | Punkte mit ZU PRÜFEN in VM3, VM4, VM6, VM7, VM8, VM10, VM12, VM14, VM16; Schlüssel im Manifest; Umsetzung in Ident, Core und UI (Folge-Issues, `triage`) | Im Test |

### Nachtrag 23.12.2026 (33): Manifest-Schlüssel für die Rechteübersicht (#386)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RU5: `access.overview_roles` | Schema `spec/v1/module-manifest` und Beispiele ergänzt, Regeln des Core in RU5 genannt; Datenschutz geprüft | Übernahme in EduKSX-Core #506; Module erst, wenn Ident und Core den Schlüssel kennen | Im Test |
| VK4 b, d: Wortlaut | Präzisiert wie im Core gebaut (EduKSX-Core #500): Sperre der Identität bleibt beim Verfall; Bestätigung durch die Kontoverwaltung nur ohne eigenes Anmeldemittel | – | Im Test |

### Nachtrag 23.12.2026 (32): Rechteübersicht der Person (#384)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO29, RU1–RU7 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ROLLEN §8l; Datenschutz geprüft | Bau: Baustein im Core, Darstellung in EduKSX-UI, Übernahme in den Modulen (Folge-Issues) | Offen |
| RU8: Antrag auf eine Rolle | Entschieden: später im Schulportal von Ident | Eigenes Issue in EduKSX-Ident nach dem Portal (I17) | Offen |

### Nachtrag 23.12.2026 (31): Falsch verknüpftes Konto korrigieren (#382)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VK4 d | Entschieden per Kachel am 23.12.2026, eingetragen; Datenschutz geprüft | Umsetzung in EduKSX-Core #500 | Im Test |

### Nachtrag 23.12.2026 (30): Wecken im Bestandsabgleich, VK4 nach der Freigabe (#380)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| §4.2: Wecken bei `active` | Eingetragen wie im Core gebaut (EduKSX-Core #495), mit Grenzen; Datenschutz geprüft | – | Im Test |
| VK4 a, b: nach der Freigabe nur das bisherige Konto | Entschieden per Kachel, eingetragen | Core baut die Wahl zurück (EduKSX-Core PR 499) | Offen |
| VK4 c: Ausnahme beim Bereinigen nach VK8 | Eingetragen, im Core so gebaut | – | Im Test |
| GR11: Höchstfrist ab Beginn des Ruhens | Eingetragen | Registry zieht nach (EduKSX-Registry PR 474); 90 Tage weiter ZU PRÜFEN | Offen |

### Nachtrag 23.12.2026 (29): Verknüpfte und neue Konten aus Ident (#375, #376, #377, #378)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| BA17: Lauf ohne Organisation (#375) | Sitzungsende ausdrücklich; Konto von vor Ident nach GR8 (ruht nicht, verliert nach 30 Tagen die Verknüpfung) | Konto von vor Ident ohne eigenen zulässigen Anmeldeweg: ZU PRÜFEN | Im Test |
| VK14: weitere Anlässe (#376, #377) | Umstellen auf Passwort, Anlässe der Registry, Behalten, Bestandsabgleich; eingetragen, Datenschutz geprüft | Zulässigkeit des Behaltens bei verlangter Löschung: ZU PRÜFEN; Umsetzung in EduKSX-Registry | Im Test |
| VK4, GR5: Sperre je Identität (#377) | Eingetragen | Frist des Verweises (12 Monate) ZU PRÜFEN; Umsetzung in EduKSX-Core, Folge für das Glossary | Offen |
| FA8: Adresse als Voraussetzung (#377) | Eingetragen | Umsetzung in EduKSX-Registry | Im Test |
| GR11: Module ohne Zugangsrolle (#377) | Schule am Konto, Rolle nie; Sperre sofort, Löschen nach Prüfung | Höchstfrist 90 Tage und Bedingung für die Lieferung von Name und Adresse: ZU PRÜFEN | Offen |
| GR1: `access.access_role` im Manifest (#378) | Schema `spec/v1/module-manifest` und Beispiele ergänzt | Übernahme in EduKSX-Core #493 | Im Test |
| FS9 (b) | Leerer Fall gestrichen: jede neue fachliche Plattformrolle braucht die zweite Person (Core-Konzept E65) | – | Im Test |

### Nachtrag 23.12.2026 (28): Klärungen aus dem Bau von Ident 173 (#373)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| FA8: Vermerk für VK13 entfernen | Entschieden per Kachel am 23.12.2026: Setzen mit zweiter Person, Entfernen allein; eingetragen, Datenschutz geprüft | Meldung an die verantwortliche Stelle und Grund im Protokoll in EduKSX-Ident | Im Test |
| FS9 (a): Antrag durch Begünstigte | Entschieden per Kachel, eingetragen; in Ident so gebaut (#173) | – | Im Test |
| FS9 (b): fachliche Plattformrollen | Entschieden per Kachel, eingetragen | Bau in EduKSX-Ident (Folge-Issue); bis dahin nur auf test | Offen |
| FS9: Ausschluss der nach E88 vergebenden Person; Entfernen der Kennzeichnung «fachlich» | Als ZU PRÜFEN vermerkt | Entscheid von Projektverantwortlichem | Offen |

### Nachtrag 23.12.2026 (27): Anwendungen ohne Eintrag im Modulverzeichnis (#371)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| OA10 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ANMELDUNG §4b; Datenschutz geprüft, Auflagen eingearbeitet | Umsetzung in EduKSX-Ident #174; vor dem Abweisen Beleg auf test, dass der Betrieb nie ausgesperrt wird | Im Test |

### Nachtrag 23.12.2026 (26): Übertrittsformular, AHV-Nummer, Klärungen aus Ident (#368, #369)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| DB-E37, RS10, RS11 (#368) | Entschieden per Kachel, eingetragen im DB-Standard B2b; Datenschutz geprüft | Umsetzung in der Registry (EduKSX-Registry #322); Erforderlichkeit der Nationalität im Formular durch die Fachperson (#22) | Im Test |
| FA8, OA4 c, OA5, FS9 (#369) | Entschieden per Kachel, eingetragen; `spec/v2/oidc-claims` um das Token «nur Anmeldung» ergänzt; Datenschutz geprüft | Umsetzung in EduKSX-Ident #170; zweite Person bei neuen Plattformrechten in Ident noch nicht gebaut (bis dahin nur auf test) | Im Test |

### Nachtrag 23.12.2026 (25): Wartefrist der zweiten Person präzisiert (#366)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| MX22 | Entschieden per Kachel am 23.12.2026: Sperre des Kontos setzt den Tag nicht neu; spätere Zuordnung einer Modulrolle ohne neue Wartefrist | Umsetzung in EduKSX-Ident #168; Core und Registry prüfen den Tag | Im Test |
| Folge-Issues aus Nachtrag 24 | Angelegt und freigegeben: EduKSX-Core #487, #488, #489; EduKSX-Ident #169, #170 | Umsetzung dort; EduKSX-Glossary #820 nach Core #488 | In Arbeit |

### Nachtrag 23.12.2026 (24): Organisation im Token, Zugangsrolle, Kontoanlage, Bestandsabgleich (#352, #361, #362, #363)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| OA4 bis OA7 (#352) | Entschieden per Kachel, eingetragen; `spec/v2/oidc-claims`: `eduksx_orgs` höchstens ein Eintrag | Core prüft die Organisation bei jeder Erneuerung (Folge-Issue im Core); Ident führt Vermerk und «nur Anmeldung» | Im Test |
| GR1, NK6 (#361) | Präzisiert, ohne inhaltliche Änderung | Ident, Core (#470) und Registry kennen die Fassung | Im Test |
| FA8 (#362) | Entschieden per Kachel: Name und Adresse erst in einer zweiten Anfrage nach dem Hinweis | Folge-Issues in Core und Glossary; Nachführen geänderter Profilangaben offen; Übergang nur auf test | Im Test |
| BA17 (#363) | Entschieden per Kachel: Abfrage je Konto ohne Organisation; Schemas ergänzt | Folge-Issues in Ident (Abfrage) und Core (Lauf je Konto), danach EduKSX-Glossary #820; vor prod Pflicht | Im Test |

### Nachtrag 23.12.2026 (23): Freigegebener Stand der Rechte bei Rollen aus Ident (#359)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO28, FS1 bis FS11, IA10 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ROLLEN §8k und KONZEPT-IDENT; Schema `spec/v2/access-state` mit Beispielen ergänzt; Datenschutz geprüft, Auflagen eingearbeitet | Ident liefert das Feld (EduKSX-Ident #166), danach verlangt es der Core (EduKSX-Core #468); vorher kein Einsatz von Ident ausserhalb von test (FS11) | Im Test |

### Nachtrag 23.12.2026 (21): Felder zu Herkunft und Sprache von Lernenden (#355)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| DB-E36, RS7 bis RS9 | Entschieden per Kachel am 23.12.2026, eingetragen im DB-Standard B2a und B2b; Datenschutz geprüft | Umsetzung in der Registry (EduKSX-Registry #322); Einstufung der Aufenthaltsbewilligung durch die Fachperson (#22) | Im Test |

### Nachtrag 23.12.2026 (22): Verknüpfte Konten und Wartefrist (#356, #357)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| AI10, MX21, VK14 | Entschieden per Kachel am 23.12.2026, eingetragen; Datenschutz geprüft, Auflagen eingearbeitet | Umsetzung im Core (EduKSX-Core #472, #476, #477) | Im Test |
| MX22, `valid_from` | Entschieden per Kachel, Regel und Schema `spec/v2/oidc-claims` ergänzt | Ident liefert den Tag (Issue dort nötig), Core und Registry prüfen ihn; Übergang nur auf test | Im Test |

### Nachtrag 23.12.2026 (20): Bezeichnung des Ident-Kontos beim Verknüpfen (VK13)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VK13 | Eingetragen in KONZEPT-ANMELDUNG §4a; Datenschutz geprüft, Auflagen eingearbeitet | Prüfung auf test mit EduKSX-Core #455 und EduKSX-Glossary #808 | Im Test |

### Nachtrag 23.12.2026 (19): Zugangsrolle eines Moduls (RO27)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO27, GR1 bis GR10 | Entscheid per Kachel am 23.12.2026, Fassung in KONZEPT-ROLLEN §8j, mit dem Glossary-Thread abgestimmt, Datenschutz geprüft («mit Auflagen», eingearbeitet) | Umsetzung im Glossary (Paket C), Abwahl je Organisation in Ident (GR3), Fristen (GR8), Mehrfachzugehörigkeit und Berufslernende (GR2, GR7) ZU PRÜFEN (#22); Zuständigkeit Core oder Modul für GR8 (EduKSX-Core #470) | Im Test |

### Nachtrag 23.12.2026 (18): Frist der Freigabe in VK4 (#336)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| VK4 | Frist von 7 Tagen eingetragen, wie im Core gebaut (EduKSX-Core #453) | Prüfung auf test mit der Core-Beta, danach #336 abhaken | Im Test |

### Nachtrag 23.12.2026 (17): Verwaltung des Anmeldedienstes (PP15)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| PP15 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ANMELDUNG §3d; Datenschutz geprüft, Auflagen eingearbeitet | Umsetzung im Betrieb; ob der Anmeldedienst die Anmeldung ohne Passkey sperren kann (PP-O4) | Im Test |

### Nachtrag 23.12.2026 (16): Portal der Schule, Einladungen, Konten ausserhalb von Edulog (#345, #242)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| I17, VS1 bis VS16, EL1 bis EL13 | Beschlossen per Kachel am 23.12.2026 (nur das Konzept, nicht der Bau), eingetragen in KONZEPT-IDENT §3b; EL-O1 entschieden («Ja, nur für Mitglieder»); #345 und #242 geschlossen; Datenschutz geprüft («mit Auflagen»), Auflagen eingearbeitet | Folge-Issues in EduKSX-Ident und EduKSX-UI; Nachtrag Folgenabschätzung und Verzeichnis von Ident (VS16) | Im Test |
| I18, ZK1 bis ZK22, AG1 bis AG15, SL1 bis SL5 | Beschlossen, eingetragen in KONZEPT-IDENT §3c. Kacheln vom 23.12.2026: Anfrage über den Mandanten «Ja, je Schule einschaltbar»; «Abgleich und Liste» (Personalgruppe als Hauptweg, Sammeleinladung für die anderen); Datenschutz geprüft, Auflagen eingearbeitet | Technik des Abgleichs und Angaben der Anbieter auf test erproben (EduKSX-Ident #63); Ausschluss der Lernenden (#22); Schwellen AG7, AG8, SL3 | Im Test |
| VS15, Bereich der Person | Ort für die Wahl der Organisation nach KONZEPT-ANMELDUNG §4b OA3 vorgesehen | OA3 ist seit dem 23.12.2026 entschieden (Wahl in Ident, #335); Bau mit dem Portal | Offen |
| Folge-Issues (alle `triage`) | EduKSX-Ident #150 bis #155, EduKSX-UI #255 angelegt | Freigabe durch Projektverantwortliche:n; Beginn empfohlen mit Ident #155 und der Erprobung in #153 | Offen |

### Nachtrag 23.12.2026 (15): Gestaltung der Anmeldeseite je Schule (#343)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| I16, GS1 bis GS12 | Entschieden per Kachel am 23.12.2026 («Logo und eigene Farben»), eingetragen in KONZEPT-IDENT §3a; Datenschutz geprüft, Auflagen eingearbeitet; auf test erprobt | Mit der Anmeldeseite ab Werk hält kein Weg GS3 ein: Weg nach GS12 entscheiden (eigene oder angepasste Seite, Seite je Anwendung), bis dahin nichts einstellen; Einstellung der Anmeldeseite auf test prüfen (Issue im Betrieb) | Offen |

### Nachtrag 23.12.2026 (14): Abmelden beim Anbieter ohne Rückfrage (#340)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| AN18, AB1 bis AB11 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ANMELDUNG §4c; Nachtrag zu AB5, AB9 und AB10 (Weg von Server zu Server); Datenschutz geprüft, Auflagen eingearbeitet | Umsetzung EduKSX-Core #456; Erprobung auf test (abgelaufenes Token, Hinweis ausserhalb der Adresse); Sitzungsdaten in der Datensicherung (AB10) | Im Test |

### Nachtrag 23.12.2026 (13): Organisation einer Anmeldung über Ident (#335)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| AN17, OA1, OA2, OA4 bis OA8 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ANMELDUNG §4b; Datenschutz geprüft, Auflagen eingearbeitet | Umsetzung in EduKSX-Ident und in der Registry (Issues dort folgen) | Im Test |
| OA3 und OA9, mehrere Organisationen je Installation (Glossary) | Entschieden per Kachel am 23.12.2026: Wahl in Ident, Organisation der Sitzung im Modul sichtbar; Datenschutz geprüft, Auflagen eingearbeitet | Oberfläche im Portal von Ident (#345); Umsetzung in EduKSX-Ident, Core und Glossary; Inhalt von `eduksx_orgs` (OA7) entscheiden | Im Test |

### Nachtrag 23.12.2026 (12): Eine Verknüpfung je Konto und Aussteller (#336)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| AN16, VK1 bis VK12 | Entschieden per Kachel am 23.12.2026, eingetragen in KONZEPT-ANMELDUNG §4a; Datenschutz geprüft, Auflagen eingearbeitet | Umsetzung EduKSX-Core #453, danach Migration in den Modulen; Frist der Klärung (VK9) ZU PRÜFEN | Im Test |

### Nachtrag 22.12.2026 (11): Dienste mit Token von Ident (#330)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO26, DT1 bis DT8 | Entschieden per Kachel am 22.12.2026, eingetragen in KONZEPT-ROLLEN §8i und `spec/v2/oidc-claims.schema.json` | Core-Konzept nachführen (Issue im Core); Meldung vor dem Ablauf und verantwortliche Person in Ident (DT5, DT8); `spec/v2/access-assignment` für Dienste | Im Test |

### Nachtrag 22.12.2026 (10): Strenger einstufen als B2a (#332)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| DB-E35, SE1 bis SE5 | Entschieden per Kachel am 22.12.2026, eingetragen in KONZEPT-DB-GUIDELINE B2a | Umsetzung EduKSX-Registry #322 (AHV-Nummer); Einstufung der Grenzfälle weiter ZU PRÜFEN (#22) | Im Test |

### Nachtrag 22.12.2026 (9): Lokale Zuweisungen neben Ident (#325)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO25, MX2, MX5, MX6 | Entschieden per Kachel am 22.12.2026 (R1 bis R3 im Plan zu EduKSX-Glossary #185). KONZEPT-ROLLEN §8h | Umsetzung EduKSX-Core #442 | Im Test |
| RO25, übrige Punkte MX1 bis MX18 | Freigegeben per Kachel am 22.12.2026, vom `privacy-reviewer` geprüft («mit Auflagen», eingearbeitet). MX-O1: nur Moderation und eigene Organisation; MX-O2: privilegierte ruhen sofort, übrige nach 30 Tagen. P6 eingegrenzt, KONZEPT-ANMELDUNG AN15 | Umsetzung EduKSX-Core #442; Fristen ZU PRÜFEN (#22) | Im Test |
| MX19, MX20, FA2 (#329) | Entschieden per Kachel am 22.12.2026, eingetragen in KONZEPT-ROLLEN §8h und KONZEPT-ANMELDUNG §4 | Umsetzung EduKSX-Core #442 und EduKSX-Registry #432; Hinweis zu `clerk` im Core-Konzept | Im Test |
| Core-Konzept | – | E59 und «Mit und ohne Ident» nachführen (EduKSX-Core #442). SG8 ist entschieden (22.12.2026): Selbstgründung bleibt, die Organisation bleibt lokal | Offen |

### Nachtrag 22.12.2026 (8): Anmeldungen über Ident im Protokoll der Schule (#322)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO24, AI1 bis AI6 | Entschieden per Kachel am 22.12.2026: «Schule eintragen, Rest ohne Halt». KONZEPT-ROLLEN §8g, §8a, §8d | Konzept abgehakt, #322 am 22.12.2026 geschlossen; Umsetzung EduKSX-Core #428 (PR 433 gemergt) dort im Test | 🟢 Erledigt |
| AI7 Missbrauch über Schulen hinweg, AI8 gelöschte Organisation | Entschieden per Kachel am 22.12.2026, wie vorgeschlagen (§8g) | EduKSX-Ident #141, EduKSX-Core #437 (`triage`) | Offen |
| AI9 Auskunft aus zwei Protokollen, AI3 Zweck beim Lesen | AI9 entschieden per Kachel: Die Schule gibt Auskunft, der Betrieb liefert zu | EduKSX-Core #434 umgesetzt (PR 440, dort im Test); EduKSX-Core #436 (`triage`) | Offen |
| Prüfung Datenschutz | `privacy-reviewer` am 22.12.2026: «mit Auflagen», eingearbeitet; `docs/DATENSCHUTZ.md` §3 | Fragen an die Fachperson (#22) | Offen |

### Nachtrag 22.12.2026 (7): Menge des Sicherheitsprotokolls bei Plattformrechten (#321)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO23 | Entschieden per Kachel am 22.12.2026: «Alle fachlichen Plattformrechte». KONZEPT-ROLLEN §8f | Konzept abgehakt, #321 am 22.12.2026 geschlossen; Umsetzung EduKSX-Core #379 (PR 432 gemergt) dort im Test | 🟢 Erledigt |
| Anzeigeprüfungen | EduKSX-Core #431 umgesetzt (PR 438, `AccessGates::shows()`) | Module stellen um: EduKSX-Glossary #804, EduKSX-Registry #437 (`triage`) | Im Test |

### Nachtrag 22.12.2026 (6): Ident erfährt den Stand der Durchsetzung je Modul (#311)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #311 Regeln PD1 bis PD12 | Entschieden per Kacheln am 22.12.2026, alle wie vorgeschlagen. KONZEPT-ANMELDUNG §3d: Das Modul nennt im Steckbrief `auth.passkey_enforcement` (`off`, `ready`, `on`); Ident liest den Stand je Instanz, zeigt ihn beim Einschalten der Pflicht und liefert das Merkmal nur noch bei `ready` und `on`; Variantenvergleich; PM1 und PM6 verweisen darauf | Abnahme: Testliste in #311; Rückfall «Meldung mit Dienst-Token», falls die Folgenabschätzung das Restrisiko aus PD10 nicht trägt | Im Test |
| Schema des Steckbriefs | `spec/v1/module-manifest`: freiwilliges Feld `auth.passkey_enforcement`, je zwei gültige und ungültige Beispiele; `spec/README.md` SP19; KONZEPT-PLATTFORM S5; KONZEPT-IDENT IA9 | der Core übernimmt die Datei mit EduKSX-Core #413 | Im Test |
| Prüfung Datenschutz | `privacy-reviewer` am 22.12.2026: «unbedenklich mit Auflagen», eingearbeitet; `docs/DATENSCHUTZ.md` §3 ergänzt | Restrisiken in der Folgenabschätzung (PD7, PD8, PD10); Nachtrag zur Vorabkontrolle ZU PRÜFEN | Offen |
| PD6 im Anmeldedienst | – | Ob der Anmeldedienst das Merkmal je Client weglassen kann: ZU PRÜFEN in EduKSX-Ident #118; bis dahin erhalten alle Module das Merkmal | Offen |
| Folge-Issues | EduKSX-Core #413 (Meilenstein 0.12.0) und EduKSX-Ident #130 (Meilenstein 0.4.0) angelegt (`triage`) | Freigabe und Umsetzung dort; EduKSX-Core #396 (0.12.0) baut darauf auf | Offen |
| #309 | am 22.12.2026 abgehakt und geschlossen (Meilenstein 0.7.0); Nachtrag (4) nachgeführt | – | 🟢 Erledigt |

### Nachtrag 22.12.2026 (5): Blueprint 0.16.0-beta.6 übernommen und geprüft

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Blueprint 0.16.0-beta.6 | über Kanal `beta` übernommen (PR 312, 313); `docs/GITHUB-ABLAUF.md` ohne Konflikt ersetzt; `eigene_dateien` ist leer; Ergebnis für my-github-blueprint #217 gemeldet | – | 🟢 Erledigt |
| Kanal | Entscheid per Kachel am 22.12.2026: nach der Prüfung zurück auf `stabil` | – | 🟢 Erledigt |

### Nachtrag 22.12.2026 (4): Merkmal «unter der Passkey-Pflicht» im Token von Ident (#309)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #309 Nachtrag zu PP-O6 | Entschieden per Kacheln am 22.12.2026, alle wie vorgeschlagen. KONZEPT-ANMELDUNG §3d: Regeln PM1 bis PM8 (Name `eduksx_passkey_required`, Bedeutung, Verhalten ohne Merkmal, Frist und Ausnahme bei Ident, Auswertung und Schalter im Modul, Einschalten, Abweisung); PP-O6 und die Datenschutz-Zeile nachgeführt | – (#309 am 22.12.2026 geschlossen; Umsetzung in EduKSX-Core #396 und EduKSX-Ident #118 (Punkte 2 bis 4)) | 🟢 Erledigt |
| §4 «Frischer Faktor» | klargestellt: ohne Pflicht genügt `mfa`, für ein Konto unter der Pflicht zählt nur der Passkey-Beleg | – (mit #309 abgenommen) | 🟢 Erledigt |
| Schema der Claims | `spec/v1` und `spec/v2` `oidc-claims`: `eduksx_passkey_required` (Wahrheitswert, kein Pflichtfeld), Beschreibung von `acr` und `amr` angepasst, Beispiele ergänzt; `spec/README.md` SP18; KONZEPT-PLATTFORM S1 | der Core übernimmt die Dateien mit EduKSX-Core #396 | 🟢 Erledigt |
| Erprobung | – | Bedingung für das Einschalten (PM7): Schritte T1, T2 und T8 aus EduKSX-Ident #118, `prompt=login` aus EduKSX-Core #402 | Offen |
| PM6, Stand der Module | Vorschlag PD1 bis PD12 liegt vor: Nachtrag (6), #311 | – (weiter in Nachtrag (6)) | 🟢 Erledigt |
| #306, #307 | beide am 22.12.2026 abgehakt und geschlossen (Meilenstein 0.7.0); in Nachtrag (3) nachgeführt | – | 🟢 Erledigt |

- EduKSX-Core #396 (`triage`) und die Punkte 2 bis 4 von EduKSX-Ident #118 können auf PM1 bis PM8 aufbauen; das
  Einschalten hängt an der Erprobung (PM7).

### Nachtrag 22.12.2026 (3): Entscheide zu PP8, KW-E2 und KW-E3 (#307, #306)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #307 Nachtrag zu PP8 | Entscheid per Kachel am 22.12.2026: Weg A. Im Modus mit Ident setzt das Modul die Pflicht durch und prüft `amr`; Ident liefert das Merkmal «unter der Pflicht»; PP-O3 bleibt. KONZEPT-ANMELDUNG PP8, PP-O4, PL-O5, PL1, PL5 und §4 (Tabelle «Belege je Anbieterart») nachgeführt, KONZEPT-PLATTFORM S1 angepasst | – (#307 am 22.12.2026 abgehakt und geschlossen, Meilenstein 0.7.0; Umsetzung in EduKSX-Core #402 und EduKSX-Ident #118) | 🟢 Erledigt |
| PP-O6 (neu) | offene Punkte der Umsetzung von Weg A eingetragen: Name und Schema des Merkmals, Verhalten ohne Merkmal, Übergang, Einrichtung nicht mit dem Passwort allein, U2F aus | Plan zu EduKSX-Ident #118 und EduKSX-Core #402 mit `privacy-reviewer`; Änderung am Schema der Claims über dieses Repository a bis c entschieden: Nachtrag (4), #309; d und e bleiben zu erproben | Im Test |
| PP-O4, PL-O5 Erprobung | Ergebnis aus Dokumentation und Quelltext eingetragen (EduKSX-Ident #118) | Erprobung auf test, im Testmandanten Entra ID und an einem Schulgerät (Schritte T1 bis T7 des Berichts in EduKSX-Ident) | Offen |
| #306 KW-E2 und KW-E3 | Entscheide per Kachel am 22.12.2026: KW-E2 = Weg B (Pflichtprüfung mit ausdrücklicher Bestätigung), KW-E3 = Grundliste im Blueprint, Zusätze je Repository mit Version und Begründung. KONZEPT-KI-WERKZEUGE §6, KW5 und KW8 nachgeführt. Die Prüfung nach KW-E2 ist vorerst ab Werk aus (Wunsch vom 22.12.2026, Mehraufwand); bis dahin nennt der Agent geschützte Dateien vor dem Merge | – (#306 am 22.12.2026 abgehakt und geschlossen, Meilenstein 0.7.0; Umsetzung my-github-blueprint #219; der Zeitpunkt für das Einschalten der Prüfung je Repository bleibt dort offen) | 🟢 Erledigt |
| #300, #298 | beide am 22.12.2026 geschlossen (Meilenstein 0.7.0) | – | 🟢 Erledigt |

- Der Nachtrag zu PP8 ist nicht eigens durch den `privacy-reviewer` geprüft; das geschieht mit dem Plan zur Umsetzung.
- #286 bleibt auf `_3 Beta-Test`, bis my-github-blueprint #219 die Regel in die Repositorys bringt.

### Nachtrag 22.12.2026 (2): Passkey-Pflicht für Lernende, KI-Werkzeuge, CodeQL-Workflow (#300, #286, #298)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #300 Passkey-Pflicht für Lernende | KONZEPT-ANMELDUNG §3e, AN14 beschlossen (Kacheln 22.12.2026): Variante V3 (Schalter der Schule, nur mit Gerät oder Schlüssel der Schule), Zurücksetzen durch die Lehrperson (PL-O2), kein Passwort als Rückfall (PL-O6); PL1–PL13; Datenschutzprüfung eingearbeitet; §3, PK7, ZF5 und PP1 nachgeführt; Issue am 22.12.2026 abgenommen und geschlossen | Umsetzung in den Modulen: EduKSX-Core #396, EduKSX-Ident #118, EduKSX-Glossary #772 | 🟢 Erledigt |
| #300 offene Prüfpunkte | PL-O3 (Recht, #22), PL-O4 (Passwort jüngerer Lernender), PL-O5 (verwaltete Schulkonten der Anbieter) eingetragen; PL-O5 mit Stand vom 22.12.2026 (Nachtrag 3) | Fachperson (#22); Erprobung am Schulgerät | Offen |
| #286 KI-Werkzeuge | `docs/KONZEPT-KI-WERKZEUGE.md`: Bedrohungsmodell T1–T12, Regeln KW1–KW17 beschlossen (Kachel 22.12.2026, KW-E1); Datenschutzprüfung eingearbeitet | Regel im Blueprint und in den Repositorys; KW-E2 und KW-E3 sind entschieden (Nachtrag 3); Folge-Issues my-github-blueprint #219 und EduKSX-Glossary #776 (`_1 bereit`); KW14 im Vorfallplan (MarKusSX-Operation, dem Koordinator gemeldet) | Im Test |
| #298 Konformität | `codeql-erweitert.yml` mit dem Blueprint 0.15.0 zusammengeführt (Sparregeln); die neuere CodeQL-Action 4.39.7 bleibt, die Datei steht in `[aktualisieren] eigene_dateien` (wie in EduKSX-Registry) | Eintrag in `eigene_dateien` zurücknehmen, sobald der Blueprint die Action mindestens in 4.39.7 führt; die Ursache (Dependabot hebt Action-Stände in Blueprint-Dateien an) liegt beim Blueprint; Issue am 22.12.2026 geschlossen | 🟢 Erledigt |

- Einzelheiten zu Lücken stehen nicht im Repository, sondern im Massnahmenplan.

### Nachtrag 22.12.2026: Release 0.6.0 «Konzept-Nachführung»

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Meilenstein 0.6.0 | alle Issues geschlossen, keines auf `_3 Beta-Test`; Release-PR nach Release-Freigabe (Kachel 22.12.2026) | – | 🟢 Erledigt |
| #233 Zugang ohne Konto | RO21 im Konzept, Issue geschlossen am 21.12.2026 | Umsetzung in EduKSX-Core #391 (`_1 bereit`) und EduKSX-Registry #322; bis dahin kein produktiver Einsatz des Zugangscodes aus dem Brief | In Arbeit |
| #235 Folgenabschätzung | RO22 im Konzept, Issue geschlossen am 21.12.2026 | Übernahme ins Core-Konzept (F39, F57): EduKSX-Core #397 (`_1 bereit`) | In Arbeit |
| #137, #139 Prüfpunkte | Regeln im Konzept (DZ7, MV7), Blueprint 0.15.0 liefert Register, Rolle und Wertliste | my-github-blueprint #217, EduKSX-Glossary #773 (beide `triage`) | Offen |
| #285 Externer Sicherheitstest | C10 nachgeführt; am 22.12.2026 in den Meilenstein 0.7.0 verschoben (Kachel) | Umfang, Termin und Kosten (Angebot holt Projektverantwortliche:r), Abweichung im Glossary | In Arbeit |
| Übersichtsseite (GitHub Pages) | zeigt den Stand 0.6.0 | – | 🟢 Erledigt |

- Die Nachträge vom 18.12. bis 21.12.2026 weiter unten nennen einzelne Issues noch als «Im Test»; massgebend ist diese
  Tabelle: Im Meilenstein 0.6.0 sind alle Issues geschlossen.
- #22 und #207 liegen seit 18.12.2026 im Meilenstein 0.8.0.

### Nachtrag 21.12.2026: Passkey-Pflicht, AN13 (#283)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| AN13, PP1–PP14 | KONZEPT-ANMELDUNG §3d: Pflicht für alle Erwachsenen und Betriebskonten (Kachel 21.12.2026), Prüfung Datenschutz und Bedienbarkeit, Verweise in §2 bis §4, KONZEPT-PLATTFORM S1, SH-E1, DATENSCHUTZ.md §3 | Abnahme (#283); Betriebskonten anhand der Liste prüfen (nicht im Repository) | Im Test |
| PP-O1 Lernende | als offener Punkt eingetragen | #300 (`triage`) | Offen |
| PP-O2 Externe mit Selbstregistrierung | entschieden per Kachel am 21.12.2026: ausgenommen, für sie gilt §3 (PP1) | Abnahme | Im Test |
| PP-O3 Passwort | entschieden per Kachel am 21.12.2026: Das Passwort bleibt als Rückfall für das Einrichten eines neuen Passkeys (PP2, PP6, PP10, PP11) | Abnahme | Im Test |
| PP-O4 Belege der Anbieter | geprüft in EduKSX-Ident #118, eingetragen am 22.12.2026 (Nachtrag 3, #307) | Erprobung auf test | Im Test |
| PP-O5 Zurücksetzen | entschieden per Kachel am 21.12.2026: eine Person, bei privilegierten Konten eine zweite Person; Link und Passwort oder Code, Sperre nach Adressänderung (PP6, ergänzt AN10) | Abnahme | Im Test |
| Umsetzung | Folge-Issues angelegt | EduKSX-Core #396, EduKSX-Ident #118, EduKSX-Glossary #772 (alle `triage`) | Offen |

- Das Rollenkonzept ist nicht geändert; das Recht für Ausnahmen (PP7) benennt das Core-Konzept mit der Umsetzung.
- Die Folgenabschätzung des Core wird mit der Umsetzung ergänzt (EduKSX-Core #396).

### Nachtrag 20.12.2026 (2): Pflichtseiten eines Moduls, MV8 (#294)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| MV8, W1–W13 | KONZEPT-MODULVORLAGE §4.7: Pflichtseiten, gemeinsame Regeln (Einfache Sprache, externe Links, Adressen aus Einstellungen), Stand der Module | Abnahme (#294) | Im Test |
| Ort der Links (K5) | Fusszeile wie im Glossary plus Ko-fi, «vorerst» (Antwort im Chat 20.12.2026) | GUIDELINE §4.1 und `AppFooter`: EduKSX-UI #236 (`triage`) | Offen |
| Datenlizenz (K6) | keine allgemeine Regel, jedes Modul legt sie fest und zeigt sie an (Kachel 20.12.2026) | Entscheid je Modul; Registry in EduKSX-Registry #397 | Offen |
| MV8-O1 | entschieden per Kachel am 20.12.2026: Testoberflächen verkürzt mit fünf Links (W1, W6, W8, W9, W13) | Umsetzung EduKSX-Connectors #299 (`triage`) | Im Test |
| Module | Abgleich aus dem Quellcode | EduKSX-Glossary #767, EduKSX-Registry #397, EduKSX-Connectors #299 (alle `triage`) | Offen |

- Nach der Regel vom 20.12.2026 (K4) arbeitet ein Konzept-Thread nur hier; für andere Repositorys legt er Issues an.
- «KI-Hinweise» (W4) ist nach dem Vorbild «Mit KI recherchieren» im Glossary ausgelegt. Status: Offen bis zur Abnahme.

### Nachtrag 20.12.2026: Meilenstein «0.6.0 – Konzept-Nachführung», Planung und zweiter Block (#229, #230, #232, #233, #235, #237)

Planung per Kachel am 20.12.2026: Alle seit 0.5.0 geschlossenen und im Test stehenden Issues stehen im Meilenstein
0.6.0, dazu #229, #230, #232, #233, #235, #237, #285, #289 und #291.

| Issue | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #229 (#132–#140) | Regeln eingetragen: KONZEPT-MODULVORLAGE §4.6 (MV1–MV7), KONZEPT-DATENSCHUTZ-ZH §6a (DZ7–DZ10), KONZEPT-PLATTFORM 4.2, DB B10 und E3, KONZEPT-ANMELDUNG AN12; Modulkarte `sign` | Abnahme; danach #132–#140 abhaken und schliessen; Regeln zu #137 und #139 kommen in `docs/GITHUB-ABLAUF.md` über den Blueprint | Im Test |
| #232 | Sieben Punkte entschieden (Kacheln 18. und 20.12.2026), eingetragen als RO17–RO20, MV3, MV5, DZ8, DZ9 | Folge-Issues (`triage`): EduKSX-Glossary #764, #765, #766, EduKSX-Core #389, #390; Glossary-Pläne nachführen | Im Test |
| #233 | RO21: E70 bestätigt, Zugangscode nur mit Einmalcode je Sitzung (ändert Core-Konzept E71) | EduKSX-Core #391 (`triage`): zweiter Kanal der Eltern, Kontaktdaten, Weg ohne zweiten Kanal; Musterinformation und Folgenabschätzung im Core; EduKSX-Registry #322 | In Arbeit |
| #235 | RO22: drei Entscheide festgehalten | geschlossen am 21.12.2026; Übernahme ins Core-Konzept (F39, F57) läuft über EduKSX-Core #397; Fachperson (#22) | 🟢 Erledigt |
| #230 | API-E41: interne APIs unter `/api/v<n>`, Beispiel in G4 angepasst | BESCHLOSSEN 20.12.2026 (Kachel); offen nur die Abnahme | Im Test |
| #237 | SP17: `source_role` bei Servicekonten, Schema und Beispiele | BESCHLOSSEN 20.12.2026 (Kachel); offen: Übernahme im Core mit `bin/spec.php update` | Im Test |
| #291 | Issue angelegt und freigegeben | Übersichtsseite (GitHub Pages) auf den Stand 0.6.0 bringen | Offen |
| #265, #273, #285 | – | Abnahme per Kachel | Im Test |

- MV5: Das Feld `classification` im Steckbrief ist Pflicht nach Konzept; das Schema `module-manifest` verlangt es erst
  ab der nächsten Schemaversion, damit bestehende Steckbriefe gültig bleiben. Status: Offen.
- AN12 nennt für Stufe 1 den zweiten Faktor als TOTP, wie im Entscheid zu #140; das Verhältnis zu AN1, §2 und §3
  (zweiter Faktor nach Recht, Passkeys) ist dort nicht eigens geregelt. Status: Offen.
- MV5 und DZ7/DZ8 knüpfen an die Datenklasse «besonders schützenswert» an, nicht an die Stufe «vertraulich»;
  `classification` im Steckbrief unterscheidet das nicht von technischen Geheimnissen. Status: Offen.
- #137 und #139: `docs/GITHUB-ABLAUF.md` stammt aus dem Blueprint und nennt für «vermarkten» noch «ja, nein, prüfen»;
  das Update auf 0.15.0 hat das nicht behoben, Folge-Issue my-github-blueprint #217; #137 und #139 sind am 21.12.2026
  geschlossen. Status: Offen (im Blueprint).
- RO21: Bis EduKSX-Core #391 umgesetzt ist, wird der Zugangscode aus dem Brief nicht produktiv eingesetzt. RO22 (a):
  Das Verfahren für die Kontoreferenz nach der Löschung ist im Core noch nicht festgelegt (F39). Status: Offen.
- Geprüft durch `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet) und `reviewer`. Status: Erledigt 🟢.

### Nachtrag 18.12.2026 (10): Eingeschränkte Bearbeitung, offene Punkte aus der Umsetzung (EduKSX-Core #346)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| DB B13 EB7, DB-E31: Konto nur mit Schreibrecht | Widerspruch bereinigt, entschieden per Kachel am 18.12.2026 («processing_restricted wie heute»); Konformitätstest im Core (EduKSX-Core #346) | Beurteilung durch die Fachperson (#22, Frage 18); Restrisiko in der Folgenabschätzung des Core | Im Test |
| Problemcode `processing_restricted` | DB-Standard EB3 und EB7, API-Standard C4 und CHANGELOG auf snake_case | – | Erledigt |
| DB B13 EB8, DB-E32: Datensatz-Referenz nach dem Löschen | entschieden per Kachel am 18.12.2026 (leeren, Geschäftsnummer bleibt), durch den `privacy-reviewer` geprüft | Umsetzung EduKSX-Core #372 (`_1 bereit`); Mechanismus: A7a Regel 10, Verweis mit Salz (DB-E34, Kachel 19.12.2026); Fachperson (#22, Frage 19) | In Arbeit |
| DB B13 EB8, DB-E33: Protokoll des abgewiesenen Schreibversuchs | entschieden per Kachel am 18.12.2026 (Core protokolliert einheitlich), durch den `privacy-reviewer` geprüft | Umsetzung EduKSX-Core #373 (`_1 bereit`); Fachperson (#22, Frage 19) | In Arbeit |

### Nachtrag 18.12.2026 (9): Anmeldung Stufe 2 (#270, EduKSX-Core #86 und #95)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| KONZEPT-ANMELDUNG AN7–AN11 (§2 NK, §3a PK, §3b RG, §3c ZF, §4 FA) | Regeln aus dem freigegebenen Plan eingetragen, Plan durch den `privacy-reviewer` geprüft, Entscheide per Kachel am 18.12.2026 | Umsetzung im Core (EduKSX-Core #351 bis #354, #95); je Regel Status «Offen» bis zum Bau | Im Test |
| AN10: zweiten Faktor zurücksetzen, eine Person genügt | entschieden gegen die Auflage «zweite Person» der Datenschutzprüfung | Ausgleich ZF1–ZF7; Folgenabschätzung des Core nachführen (Restrisiko, neue Tabellen, Frage Vorabkontrolle) | Offen |
| KONZEPT-CORE 4.3: WebAuthn-Bibliothek | Lizenz und Pflege geprüft, optionale Abhängigkeit | Lauf unter PHP 8.5 belegen (EduKSX-Core #351) | Offen |
| RG11, FA7 | – | Rechtsgrundlage Selbstregistrierung; Vertrag und Standort bei Google und Microsoft: Fachperson bzw. Schule (#22) | Offen |

### Nachtrag 18.12.2026 (8): Halt im Vertrag über das Bearbeiten im Auftrag (#265)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| Vorlage Teil E (HV1–HV15), KONZEPT-DATENSCHUTZ-ZH §3a | Klausel und mögliche Grundlagen als Vorschlag, durch den `privacy-reviewer` geprüft | DZ6 entschieden am 18.12.2026 (eigener Anlass nur bei Sicherheitsvorfall und behördlicher Anordnung, mit Meldung); offen: Werte in Klammern (Fristen für Setzen, Meldung, Aufhebung) | Offen |
| Prüfauftrag Frage 21 | Fragen an die Fachperson zusammengestellt | Beurteilung durch die Fachperson (#22) | Offen |
| Verweise aus Ident | – | EduKSX-Ident `docs/DATENSCHUTZ.md` und Folgenabschätzung (I7, I8) verweisen nach dem Merge auf Teil E (EduKSX-Ident #96) | Offen |

### Nachtrag 18.12.2026 (7): Halt im Betrieb mit Ident (EduKSX-Ident #93)

| Punkt | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| RO11, KONZEPT-ROLLEN §8a | Vorschlag zur Abgrenzung: Ablauf im Core, Recht und Person aus Ident (HI1–HI12), durch den `privacy-reviewer` geprüft | Entschieden am 18.12.2026 (Ablauf im Core; HI6 nur das Schulpräsidium; HI11 Betreiberbefehl mit zweiter Betreiberperson); offen: Abnahme, HI6 und HI8 ZU PRÜFEN (#22) | Im Test |
| Folge-Issues EduKSX-Core #320, EduKSX-Ident #95 und #96 | angelegt mit `triage` | Freigabe durch Projektverantwortliche:r | Offen |
| Core-Konzept F83 a und c | – | Nachführung im Core (mit EduKSX-Core #320) | Offen |

### Nachtrag 18.12.2026 (6): Bestandsabgleich (#245)

Auftrag aus dem Plan S3 (Fall F7, Entscheid K3). Der `privacy-reviewer` hat den Entwurf als «unbedenklich mit Auflagen»
beurteilt (A1–A14, eingearbeitet).

| Punkt | Status |
| --- | --- |
| [KONZEPT-BESTANDSABGLEICH.md](KONZEPT-BESTANDSABGLEICH.md): Schnittstelle, Takt und Feldliste | Erledigt |
| Entscheide BA1–BA16 abgenommen am 18.12.2026 (Kachel «Mergen, alles wie empfohlen»), darunter BA10 (`unassigned`), BA16 (Betrieb gibt frei, 7 Tage) und das getragene Restrisiko der Abfrage (§4.4) | Erledigt |
| Stabilität des Subjekts in Zitadel bei einem Wechsel der Kennung (D7) klären | Offen |
| Fachperson: Rechtsgrundlage der Abfrage, Nachtrag der Folgenabschätzung je Modul, Vorabkontrolle | Offen |
| #258: Schemas `spec/v2/account-status-request` und `spec/v2/account-status` mit Beispielen, SP16, abgenommen 18.12.2026 | Erledigt |
| Folge-Issues, freigegeben am 18.12.2026 (`_1 bereit`): EduKSX-Ident #91 und #92, EduKSX-Core #310, MarKusSX-Operation #212; EduKSX-Ident #84 (Voraussetzung) noch `triage` | Offen |

### Nachtrag 18.12.2026 (5): Sperrvermerke, Schnitt der Rechte nach Zweck, Auskunft (#247)

Auftrag aus der Datenschutzprüfung zu EduKSX-Core #211 (Rollenkonzept 1.22, E77 q und r). Regeln in DB-Standard B2b,
API-Standard C4; Verweise in KONZEPT-CONNECT und KONZEPT-ROLLEN §5.

| Punkt | Status |
| --- | --- |
| 1 Wirkung von Sperrvermerken ohne Recht: DB B2b Ziffer 1 (SV1–SV14, DB-E26), API C4 (`meta.withheld`, API-E40); Erkennbarkeit der Tatsache einer Einschränkung entschieden 18.12.2026 (Kachel «Tatsache erkennbar, Details nicht») | Im Test |
| 2 Schnitt der Rechte `*_protected` nach Zweck: DB B2b Ziffer 2 (RS1–RS6, DB-E27), verbindlich; entschieden 18.12.2026 (Kachel «Verbindlich nach Zweck») | Im Test |
| 3 Auskunft an Betroffene und Sperrvermerke: DB B2b Ziffer 3 (AS1–AS6, DB-E28), B8; entschieden 18.12.2026 (Kachel «Regel jetzt, Fachperson prüft»); Fachperson: Prüfauftrag Frage 16 | Im Test |
| Prüfauftrag Datenschutz um die Fragen 15 und 16 ergänzt (#22) | Erledigt |
| Folgen für `connect`: Katalog der Sperrarten, Einzelabfrage, Frist des Abgleichs, Ressourcen nach Zweckgruppen (KONZEPT-CONNECT §7, #43) | Offen |
| Rollenkonzept im Core: E77 q und r auf dieses Ergebnis verweisen lassen (EduKSX-Core #293, `triage`) | Offen |
| DB B13: Anzeige und Kennzeichen bei eingeschränkter Bearbeitung (#253): EB1–EB8, DB-E29, entschieden 18.12.2026 (Kachel «Eigener offener Hinweis»); Fachperson: Prüfauftrag Frage 17; Recht für Setzen und Aufheben: EduKSX-Core #303 (`triage`) | Im Test |

### Nachtrag 18.12.2026 (4): Datensicherung als Baustein des Core (#246)

Auftrag aus EduKSX-Core #94 (Entscheid 18.12.2026: voller Umfang im Core, je Modul einstellbar; Freigabe «Konzept
zuerst»). Der `privacy-reviewer` hat den Plan als «unbedenklich mit Auflagen» beurteilt.

| Punkt | Status |
| --- | --- |
| [KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md), Entscheide SI1–SI21, abgenommen 18.12.2026 | Erledigt |
| Nachträge: DB-Standard C2, A7a Regel 9, B9, DB-E24; KONZEPT-CORE (Fahrplan, Nichtziel); KONZEPT-NOTFALL §2; KONZEPT-SELBSTHOSTING §4.3a; KONZEPT-PROTOKOLLIERUNG §8 | Erledigt |
| Entscheide durch Projektverantwortliche:n vom 18.12.2026: SI4 Schlüsselhalter (Betrieb, getrennte Person), SI10 Download nur für den Umzug, SI14 Fristen (24 Stunden, 30 Tage, 1 Jahr), SI8, SI13, SI19, SI20, SI21 nach Empfehlung | Erledigt |
| Fachperson: Erweitert der Baustein die Vorabkontrolle? Genügen 30 Tage Verbleib gelöschter Daten in Snapshots? (in den Prüfauftrag #22 aufnehmen) | Offen |
| Umsetzung: EduKSX-Core #276–#281, EduKSX-Registry #389, EduKSX-Glossary #741, MarKusSX-Operation #209 (alle `triage`, Freigabe je Issue durch Projektverantwortliche:n) | Offen |
| Einordnung der Rechte `backups.*` im Rollenkonzept des Core (`docs/KONZEPT-ROLLEN.md` dort), nur nach Absprache mit dem Thread, der es bearbeitet | Offen |

### Nachtrag 18.12.2026: Meilenstein «0.6.0 – Konzept-Nachführung», Block Konzepte (#215, #89, #126, #128, #129, #169, #22, #207)

| Issue | Was gemacht ist | Was offen ist | Status |
| --- | --- | --- | --- |
| #215 | `spec/v2/oidc-claims` ohne `pupil` und `relation`, zwei ungültige Beispiele, SP15 | Core übernimmt mit `bin/spec.php update`; Abnahme | Im Test |
| #89 | KONZEPT-DESIGN DS4 mit Marke links oben und abschaltbarer Signatur, neu DS38; PoC-Farben aus `tokens.json`; Vorschaubild Dunkelblau/Orange in `blueprint.toml` | Vorschaubild erzeugen und von Hand hochladen (Projektverantwortliche:r); Register und Schreibweise waren schon nachgeführt | Im Test |
| #126 | [KONZEPT-CONNECT.md](KONZEPT-CONNECT.md) mit dem Kontaktmodell (K1, K2) | K3 entschieden 18.12.2026 (Auszug nach Bedarf, Abruf für den Rest); Rest von `connect` in #43 | Im Test |
| #128 | DB-Standard 1.6: E4 neu gefasst, E4a Referenzlisten als Tabellen; Update-Weg in KONZEPT-SELBSTHOSTING §4.2a; Quellen in `third-party.json` | Schema entschieden 18.12.2026 (Core liefert, je Modul im eigenen Schema); offen: Nutzungsbedingungen swisstopo, Länder, Sprachen | Im Test |
| #129 | DB-Standard B2a (Merkmal, DB-E21, DB-E22), B11; API-Standard 1.4 (C4, API-E39); Abgleich in KONZEPT-ROLLEN §5 und KONZEPT-ANMELDUNG §3 | Recht `*_protected` mit Pflicht zum zweiten Faktor entschieden 18.12.2026; Nachführung im Core (EduKSX-Core #211, `triage`); Fachperson sieht die Grenzfälle (#22) | Im Test |
| #169 | Einschätzung in [DATENSCHUTZ.md](DATENSCHUTZ.md): für dieses Repository keine DSFA und keine Vorabkontrolle | Einschätzung bestätigt 18.12.2026; Testliste abhaken | Im Test |
| #22 | [PRUEFAUFTRAG-DATENSCHUTZ.md](PRUEFAUFTRAG-DATENSCHUTZ.md): 17 Fragen für die Fachperson | Fachperson bestimmen, gegenlesen lassen, Rückmeldungen nachführen | In Arbeit |
| #207 | nichts geändert; die Fragen an die Geschäftsstelle Edulog stehen in KONZEPT-IDENT §4.1a | Anfrage durch Projektverantwortliche:r, Antwort in I13 festhalten | Offen |
| #238 | DB-Standard A7a (leere Hülle, DB-E23), B9 mit Fristen des Sicherheitsprotokolls je Kategorie (DB-E15 neu gefasst), KONZEPT-PROTOKOLLIERUNG §3 | Abnahme; Fristen durch die Fachperson (#22); Umsetzung in EduKSX-Core #188 | Im Test |
| #240 | KONZEPT-ROLLEN §8 und RO7: eigenes Recht `access.audit.export` für den Export des Sicherheitsprotokolls | Abnahme; Umsetzung in EduKSX-Core #188 (dritter Teil) | Im Test |
| #243 | KONZEPT-ROLLEN §8 und RO8: eigenes Recht `access.audit.hold` für den Halt, mit zweiter Person | Abnahme; Umsetzung in EduKSX-Core #188 | Im Test |
| #250 | DB-Standard A7a Regel 8 und B9 (DB-E25): Einträge zu einem Halt bleiben bis zu dessen Ende und danach 12 Monate | Abnahme; Umsetzung im Core (EduKSX-Core #188, #287) | Im Test |
| #262 | KONZEPT-ROLLEN §8b: Grundrechte des Kontos (RO12), fachliche Plattformrollen (RO13), selbst gegründete Organisation (RO14), je mit Varianten und Datenschutzprüfung; entschieden am 18.12.2026 | Abnahme; Folge-Issues in EduKSX-Core (`triage`: Konzept R14, R6, E36, E54, E41, E82; Kennzeichnung und Vergabe im Code); Umsetzung in EduKSX-Glossary #682; SG8 ZU PRÜFEN | Im Test |
| #254 | KONZEPT-ROLLEN §8: Plattformrollen im lokalen Betrieb (RO9, P1–P6), Übernahme bestehender Rollen als Vorschlag (RO10, U1–U4) | Umsetzung im Core (EduKSX-Core #292); P6 (Übernahme nach Ident) offen | In Arbeit |

- DB-Standard 1.6 und API-Standard 1.4 sind **im Test**, nicht beschlossen: Die Richtung stammt vom 28.11.2026 (W1, W3–W5),
  die Ausgestaltung ist EMPFOHLEN.
- Die übrigen Punkte der Datenschutz-Checkliste in DATENSCHUTZ.md (§1 bis §6) bleiben OFFEN; sie betreffen die Module.

### Nachtrag 18.12.2026 (3): Token nur mit Plattformrollen (#225)

- `spec/v2/oidc-claims`: Pflicht ist `eduksx_roles` oder `eduksx_platform`; `eduksx_orgs` nur mit `eduksx_roles`.
  `eduksx_platform.actor` nur `person` oder `service` (keine Gäste); gleiche Art des Akteurs in beiden Claims.
  Festlegung SP14, Grundlage Rollenkonzept im Core E63 und E64.
- Status: Im Test. Offen: Abnahme des Schemas; Übernahme in den Core; Gegenstelle in Ident.

### Nachtrag 18.12.2026 (2): Plattformkontext in den Schemas (#218)

- `spec/v2/oidc-claims`: eigener Claim `eduksx_platform` (Version, Akteur, je Modul Einträge mit Modulrolle, Zuweisung,
  Ablauf). `spec/v2/access-state` und `ident.access.changed` in `spec/v2/event`: `context: platform` ohne Organisation;
  ohne `context` bleibt die Organisation Pflicht. Festlegung SP13, Grundlage Rollenkonzept im Core E61 und E62.
- Status: Im Test. Offen: Abnahme der Schemas; Übernahme in den Core mit `php bin/spec.php update`; Gegenstelle in Ident.

### Nachtrag 18.12.2026 (1): Art des Akteurs im Claim (#216)

- `spec/v2/oidc-claims`: Pflichtfeld `eduksx_roles.actor` (`person`, `guest`, `service`), Festlegung SP12; Grundlage
  ist E60 im Rollenkonzept des Core (Version 1.10). Ident (#36 dort) setzt den Wert, der Core übernimmt das Schema
  mit `bin/spec.php update`. Status: Im Test.

### Nachtrag 17.12.2026 (8): Schemas für Sperrstand und Herkunft (#213)

- `spec/v2/event` (Art `ident.access.changed`), `spec/v2/access-state` und `spec/v2/access-assignment` mit Beispielen,
  Festlegung SP11; Grundlage sind E52 und E53 im Rollenkonzept des Core (Version 1.8, Core PR 192). Status: Im Test.
- Der Core übernimmt die Schemas mit `php bin/spec.php update` und baut danach Client und lokalen Stand (Core #148,
  #159); Ident bietet Ereignis und die zwei Leseschnittstellen an (Ident #36). Status: Offen.
- KONZEPT-IDENT nennt die zwei Schnittstellen noch nicht im Einzelnen (Pfad, Scope des Dienst-Tokens, Protokoll der
  Abrufe); das gehört zur Planung von Ident #36. Status: Offen.

### Nachtrag 17.12.2026 (7): Profile der Connectors (#211)

- Zwei Profile in `spec/v1/` (Escola-Dossier, Deepsign-Unterschrift), Festlegung SP10 in `spec/README.md`, Prüfung der
  Bausteine in `tests/test_spec.py`. Status: Im Test.
- Abgeleitet aus dem Code, nicht am echten System geprüft (Connectors #279, #280); offene Punkte in `spec/README.md`
  «Profile der Connectors». Status: Offen.
- Danach: PHP-Client (Connectors #243), Ort des Pakets noch nicht entschieden. Status: Offen.

### Nachtrag 17.12.2026 (6): Anmeldung AN6 (EduKSX-Core #162)

- KONZEPT-ANMELDUNG §4 und §6: Schärfungen der föderierten Anmeldung als AN6 beschlossen. Status: 🟢 Erledigt.
- Aufbewahrungsfrist des Sicherheitsprotokolls der Anmeldung. Status: Offen.

### Nachtrag 17.12.2026 (5): Plan S3, S6, S7 (#189, #190)

- [PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md): Fälle, Stufen, Reihenfolge. Folge-Issues (`triage`): EduKSX-Core
  #184 und #185, EduKSX-Ident #64, EduKSX-UI #231, MarKusSX-Operation #189. Status: Im Test.
- S6: Modul `ops` entsteht gemäss KONZEPT-LEITSTAND L6 erst mit dem ersten Kunden im Selbst-Hosting (Stufe 2 und 3);
  bis dahin Stufe 1 (Zustand in der Lagekarte). Status: Offen.
- Im Plan als «nicht beschlossen» markiert: Rückmeldung einer Löschung an Ident (F6), Bestandsabgleich (F7), Konto bei
  fehlender Zuweisung (F1), Instanz ohne eingehende Verbindungen (F11). Status: Offen.

### Nachtrag 18.12.2026: Brücke bei Ausfall (EduKSX-Ident #62, Z2)

- [VERGLEICH-BRUECKE-AUSFALL-2026-12.md](VERGLEICH-BRUECKE-AUSFALL-2026-12.md): vier Varianten, Empfehlung zwei Instanzen
  ohne Zwischenspeicher, Massnahmen B1–B8. **Entscheid 18.12.2026: V1.** Umsetzung in EduKSX-Ident #62 (B2, B4, B5,
  B6) und im Betrieb mit Z3 (B1, B7). Status: In Arbeit.

### Nachtrag 17.12.2026 (4): Vergleich Ident (#191)

- [VERGLEICH-IDENT-2026-12.md](VERGLEICH-IDENT-2026-12.md): Zitadel behalten, fertiger schlanker Dienst oder eigene Lösung.
  Empfehlung: Zitadel behalten mit Auflagen Z1–Z6; für die eigene Lösung gälten C1–C7. Status: Im Test.
- **Entscheid 17.12.2026: Zitadel bleibt**, Auflagen Z1–Z6 in KONZEPT-IDENT §1. Folge-Issues (`triage`): EduKSX-Ident
  #62 und #63, MarKusSX-Operation #186, hier #207; Z1 ist EduKSX-Core #162. Status: 🟢 Erledigt.
- Die Angaben zu fremden Diensten (Föderation, Organisationen) sind nicht am Dienst selbst geprüft. Status: Offen.

### Nachtrag 17.12.2026 (3): Stand der Umsetzung (#185)

- Neu [STAND-DER-UMSETZUNG.md](STAND-DER-UMSETZUNG.md): Status je Konzept und Schnittstelle, veröffentlichte Versionen.
  Nachträge zum Umsetzungsstand kommen künftig dorthin, nicht in die Konzepte. Status: Im Test.
- Register, Modulübersicht und Projektstand nennen die veröffentlichten Versionen (Stand 17.12.2026). Status: Im Test.
- Plattform §7.3a: Auszug der Werkzeuge entfernt, es gilt nur MarKusSX-Operation. **Offen:** DB-Standard, KONZEPT-STACK,
  STACK-GLOSSARY, KONZEPT-LEITSTAND und KONZEPT-NOTFALL nennen weiterhin einzelne Werkzeuge (Litestream, restic, Komodo);
  massgebend ist Operation. Status: Offen.
- Ident als aktives Vorhaben vermerkt (Vergleich in #191); Cloudflare mit Vermerk zur späteren erneuten Prüfung. DZ3 an Operation E31
  angeglichen (Entscheid 17.12.2026: Tunnel und Access vor Verwaltungsoberflächen erlaubt, Daten der Module nicht).
  Status: Im Test.

### Nachtrag 17.12.2026 (2): Umsetzungsplan

- Markus hat die Bewertung kommentiert. Seine Entscheide, die Reihenfolge und alle Issues stehen in
  [UMSETZUNGSPLAN-2026-12.md](UMSETZUNGSPLAN-2026-12.md). Phase 1 ist umgesetzt und gemergt.
- In diesem Repo: Meilenstein «Nachführen nach Architekturbewertung 12/2026» (#185–#193). #188 (Vertrag der
  Connectors) und #193 (Prüfstufen, QZ5 in KONZEPT-QUALITAET §4a) sind umgesetzt und im Beta-Test, die übrigen `triage`.
- Bereits in den Konzepten festgehalten: Repos-Regel (#186, Modulregister), S2 (#187, Plattform und API-Standard C1),
  ST7 Datenbank je Modul (#192, KONZEPT-STACK). Die Issues bleiben offen, bis Markus die Texte gesehen hat.
- Neu gilt: Weicht ein Modul vom Konzept ab, läuft das über dieses Repo. Neue Repos nur für eigenständige Module.

### Nachtrag 17.12.2026: Rollenkonzept (#195)

- Das Rollenkonzept im Core (EduKSX-Core `docs/KONZEPT-ROLLEN.md`, Version 1.4) geht dem hiesigen `KONZEPT-ROLLEN.md` vor:
  RO1 ist abgelöst, Geltungsbereiche und Stellvertretung verweisen dorthin. Access-Token höchstens 5 Minuten
  (Plattform, API-Guideline).
- Offen: `spec/v1/oidc-claims.schema.json` beschreibt noch den alten Claim; das neue Schema kommt mit Core #148 und #159.

### Nachtrag 17.12.2026: Architekturbewertung

- [ARCHITEKTURBEWERTUNG-2026-12.md](ARCHITEKTURBEWERTUNG-2026-12.md): reine Analyse über neun Repositories, **keine Konzeptänderung**
  und keine Freigabe. Gekürzte Fassung (Repository ist öffentlich); Einzelheiten zu Sicherheit und Datenschutz bei
  Projektverantwortliche:r.
- Die Bewertung stellt fest, wo Konzept und Umsetzung auseinanderlaufen (Core-Version, Werkzeuge des Betriebs, Datenbank,
  S2). Nachgeführt ist davon noch nichts.

### Nachtrag 17.12.2026: PostgreSQL für Personendaten (#184)

- Entscheid im Chat (KONZEPT-STACK ST6): Module mit Personendaten laufen im Betrieb auf PostgreSQL, SQLite nur noch für
  Selbst-Hosting. Folge-Issues: EduKSX-Registry #333, MarKusSX-Operation #173 (beide `triage`). **Offen:** Glossary
  (wenig Personendaten, heute SQLite mit Litestream auf prod) ist damit nicht entschieden.

### Nachtrag 17.12.2026: Registry eigenständig (#183)

- Entscheid im Chat: `registry` ist ein eigenständiges Modul und führt Lernende, Klassen und Lehrpersonen selbst.
  Nachgeführt in Modulübersicht, Register und ENTWURF-DATENMODELL W2. **Offen:** DB-Standard E17 («`connect` führt Klassen
  und Schulhäuser») widerspricht dem noch und wird mit #43 angepasst.

### Nachtrag 10.12.2026: Module registry und healthcare, Personengruppen (#127, #130, #151)

- Register und Modulübersicht führen neu `registry` (aktiv) und `healthcare` (geplant, ohne Konzept und Icon). Der Schlüssel heisst
  `healthcare`, nicht `health`; EduKSX-Registry nennt in seinen Dokumenten noch `health`.
- KONZEPT-ROLLEN: RO5 (Katalog, Werte, Mehrfachzugehörigkeit) und RO6 (Zulassung je Modul). OFFEN mit #43/#126: Ort der
  Zulassung, Bedeutung von `employee`.
- Aus dem Entwurf Datenmodell noch nicht übernommen: #126, #128, #129.

### Nachtrag 28.11.2026: Entwurf Datenmodell (#124)

- Entwurf Kontakt-Kern liegt in `docs/datenmodell/kontakt-kern.dbml`, Beschreibung in `docs/ENTWURF-DATENMODELL.md`.
  **Nicht freigegeben.** Bearbeitet wird die DBML-Datei im Repository (AGENTS.md › «Datenmodell und Ansichten»).
- **Richtung entschieden 28.11.2026** (ENTWURF-DATENMODELL §6): Kontaktdaten führt `connect`; `registry` und `health` als
  neue Module; Referenzlisten als Tabellen über den Update-Dienst der Suite; Merkmal «erhöhter Schutz»; Verwendung =
  Personengruppe. Stand der Übernahme in die Konzepte: Nachtrag 10.12.2026.
- Die Modul-Landkarte (Tabelle mit Stichworten, Abhängigkeiten, Anbietern) liegt **nicht** im Repository, weil sie die
  heute eingesetzten Plattformen einer Schule nennt.

### Start nächster Chat (Übergabe 13.11.2026, 20:45)

**Zuerst lesen:** CLAUDE.md → AGENTS.md → dieser Abschnitt → PROJEKTSTAND.md → passende KONZEPT-*.md.

**Stand Code und CI**
- Letztes Release **v0.2.0** (13.11.2026) mit allen Konzepten aus Meilenstein 0.2.0 (PR #33). Nächstes nur auf
  ausdrückliche Freigabe.
- Tests laufen auf Windows/macOS/Linux (`python -m unittest`, Abhängigkeit `jsonschema` über `requirements-pruefung.txt`).
- Workflow `pages` schlägt seit 12.11.2026 fehl (vermutlich GitHub Pages nicht eingerichtet) – nicht untersucht.
- Branch `konzepte-0.2.0` ist gemergt; Löschen nur nach Rückfrage.
- Prüfen: `python3 -m pip install -r requirements-pruefung.txt`, dann `python3 -m unittest discover -s tests`.

**Konzept eingefroren (ab 0.3.0)** – Änderungen nur über Issue mit Label `konzept-anpassung` und Freigabe
(README). **Erweiterungsrunde 0.4.0** (22.11.2026, #70): neue Themen mit Label `konzept-erweiterung`,
Issues #71–#80, Grundlage [LUECKENANALYSE-0.4.0.md](LUECKENANALYSE-0.4.0.md). Weiterarbeit in den Modul-Repos (Core, Glossary, Intranet, Codex, Suite, Operation).

**Offene Issues** (Meilenstein «Anpassungen aus der Umsetzung», alle von der Umsetzung abhängig)

| Issue | Inhalt | wartet auf |
|---|---|---|
| #36 | PoC Zitadel (`_2 in Arbeit`, eigene Sitzung) | Durchführung; danach I1-Vorbehalt, I8, I9, I13, I14 |
| #35 | Entscheid DPoP/mTLS (API C1) | PoC P8 |
| #34 | Entscheid RLS (DB-E5) | Prototyp (Glossary PostgreSQL) |
| #43 | Konzept connect (UUID-Hoheit, IDA, licence) | Core so weit (Entscheid 13.11.2026) |
| #37 | Blueprint-Profil und Probe-Modul | my-github-blueprint |
| #51 | Repo EduKSX-Suite: Installer, Update-Dienst, VM-Vorlage | Umsetzung in EduKSX-Suite #2–#8 (Meilenstein «2026.11.0 – Probe», `triage`); Projektstart 14.11.2026 erledigt |
| #52 | Probe Glossary-Plugin im Intranet | Glossary, Intranet |
| #22 | Datenschutz C9 gegenlesen | Fachperson |

**Hinweise für die Arbeit**
- Modulschlüssel nur aus `docs/REGISTER-MODULE.md`; Entscheide heissen `DB-E<n>` bzw. `API-E<n>`, in Konzepten
  `C<n>` (Core), `I<n>` (Ident), `M<n>` (Modulvorlage), `SP<n>` (Schemas).
- Noch EMPFOHLEN bzw. ZU PRÜFEN: Ident I2–I11 (Entscheid mit #36). Beschlossen 13.11.2026: Core C1–C11, Schemas
  SP1–SP8, Modulvorlage M1–M5.
- Core: 0.1.0 veröffentlicht; Meilenstein «0.2.0 – Plattform-Schnittstellen» mit EduKSX-Core #13–#16 (`triage`), Fahrplan
  in KONZEPT-CORE 4.1a. Ident-Teile erst in Core 0.3 nach #36.
- Glossary #336: Lizenzwechsel MIT → AGPL-3.0 (`triage`).
- Glossary-Guideline zitiert noch «Plattform-Entscheid E4» (gemeint DB-E4) – im Glossary korrigieren.

**Arbeitsregeln** (siehe AGENTS.md)
- Jedes Thema aus dem Chat → Issue mit Testliste; Status `_1 bereit` → `_2 in Arbeit` → `_3 Beta-Test`.
- Releases nur nach ausdrücklicher Freigabe; Löschen nur nach Rückfrage.

### Sitzungen

#### Sitzung 17.12.2026 (10:40–11:10) – Blueprint 0.13.0 (PR #201)

- Erledigt: Blueprint von 0.11.1 auf 0.13.0 über den Workflow «Blueprint aktualisieren», PR #201 als Squash gemergt.
  Neu: Skill `.claude/skills/github-ablauf`, gekürzter AGENTS.md-Block, CLAUDE.md «Arbeitsweise» mit Link-vor-Kachel
  und Status je Punkt, Seite «Repository-Einstellungen» (`site/einstellungen.html`, öffentlich).
- Erledigt: Konflikte einzeln entschieden: `pages.yml`, `KONZEPT-VORLAGE.md`, `UNTERSTUETZEN.md` auf Vorlage;
  `GITHUB-ABLAUF.md` um die neuen Abschnitte ergänzt; README mit Abschnitt «Unterstützen»; PROJEKTSTAND-Tabellen
  ausgerichtet, Einleitung des Archivs angeglichen. Behalten: CHANGELOG, CONTRIBUTING, SECURITY, PR-Vorlage, Issue-Config.
- Erledigt: «Einstellungen anwenden» grün; Konformität 40 bestanden, 0 offen.
- Offen: Die gemeinsamen Skills aus EduKSX-Registry (`skills_quelle`) kamen nicht mit (alter Update-Workflow gab das
  Token nicht weiter, in 0.13.0 behoben). Sie kommen mit dem nächsten Blueprint-Update.
- Offen: `eigene_dateien` gilt nur für Blueprint-Skripte und Workflows, nicht für Vorlagen; die fünf behaltenen Dateien
  erscheinen im nächsten Update-PR wieder als Hinweis.
- Offen: Secret `BLUEPRINT_ADMIN_TOKEN` läuft am 23.12.2026 ab; nach Erneuerung in allen Repos neu eintragen.
- Erledigt: «Preserve this repository» war schon eingeschaltet (im Browser geprüft), neu in `von_hand_erledigt`.
- Offen (nach Bedarf): Social Preview, Projekt-Board, Codespaces, Interaction limits.

#### Sitzung 11.12.2026 – Blueprint 0.11.0 (#173)

- Blueprint von 0.10.0 auf 0.11.0: Prüfsummen in `.github/blueprint/DATEIEN` (alle `ok`), neue Einstellungen mit Vorgabewert,
  `docs/GITHUB-ABLAUF.md` auf Vorlagenstand. Keine eigene CI, kein eigener Release-Workflow.

#### Sitzung 10.12.2026 – Blueprint 0.10.0 (#166)

- Blueprint von 0.8.1 auf 0.10.0: Release-Regel, Workflow `issue-status`, `docs/GITHUB-ABLAUF.md` auf Vorlagenstand,
  Meldeweg in SECURITY.md, `[datenschutz]` gemäss PROJEKTSTART und neu `docs/DATENSCHUTZ.md` (alle Punkte OFFEN).
- `pruefungen` ist neu Pflichtprüfung vor dem Merge; Block «Deployment» in `blueprint.toml` ausgeschaltet (Zeilen `#~`).
- Vor dem nächsten finalen Release braucht es einen Meilenstein «X.Y.Z – …» ohne offene Issues.
- Nach dem Merge legt «Einstellungen anwenden» das Issue «Datenschutz: DSFA bzw. Vorabkontrolle klären» an.

#### Sitzung 25.11.2026 (00:55–02:00) – Blueprint, Übersichtsseite, Stack (#93, #96, #79)

- Blueprint auf Stand `dbf9372` (#93, PR #94); Secret `BLUEPRINT_ADMIN_TOKEN` gesetzt, Workflow «Einstellungen
  anwenden» gelaufen (Topics, Rulesets, Dependabot); GitHub Pages eingeschaltet.
- Übersichtsseite `site/` auf GitHub Pages (#96, PR #97, #98): Stack, Auslieferung, Module mit Links, Grafik
  «Wie die Module zusammenarbeiten»; erzeugt mit `scripts/site/build_site.py`. Pages veröffentlicht nur `site/`.
- #79 Stack: `docs/KONZEPT-STACK.md`, Entscheide ST1–ST5 (Inertia/React/TS/Tailwind als Vorgabe; PHP 8.5, Laravel 13,
  Node 26, PostgreSQL 18 bis 31.12.2026; Wechsel bei Ende der Fehlerkorrekturen; `ci:check` und Feature-Schalter aus
  dem Glossary in Core). Umstellung der Modul-Repos über #83.
- #78 Datenschutz ZH: `docs/KONZEPT-DATENSCHUTZ-ZH.md`, DZ1–DZ5 (Klassifizierung nach MBA, AGB des Kantons + Vorlage
  `AUFTRAGSBEARBEITUNG-ZH.md`, Cloudflare nur öffentlich, Archiv PDF/A + CSV, Nachweis ISMS); DB-Standard 1.5; W1 erledigt.
  Offen: Fachperson benennen (#22).
- #77 Rollen: `docs/KONZEPT-ROLLEN.md`, RO1–RO4; Steckbrief-Schema `abilities`; W7 erledigt.
- Repo öffentlich (PR #102), CI läuft wieder; Einstellungen angewendet.
- #76 Protokollierung: `docs/KONZEPT-PROTOKOLLIERUNG.md`, PR1–PR4; API C7 BESCHLOSSEN; Core-Bausteine in #83.
- #80 Qualitätsziele: `docs/KONZEPT-QUALITAET.md`, QZ1–QZ4.
- CI: GitHub startet keine Jobs mehr (Zahlung/Ausgabenlimit) – PR #100 ohne CI gemergt, Tests lokal grün.
- Offen: Abnahme der Beta-Test-Issues #62, #65, #68, #70–#75; Deployment-Block in `blueprint.toml` noch aktiv.
- Nächste Schritte: #83 Abgleich der Modul-Repos; Abnahme der Beta-Test-Issues; danach Release 0.4.0.

#### Sitzung 22.11.2026 (02:00) – Erweiterungsrunde 0.4.0, Gesamtprüfung (#70, #71)

- Auftrag im Chat (Projektverantwortliche:r): Version 0.4.0 «Konzept erweitert» – Lücken schliessen und das Konzept
  im Ganzen prüfen. Label `konzept-erweiterung`, Meilenstein «0.4.0 – Konzept erweitert», Issues #70–#80; alle
  freigegeben (#71 in Arbeit).
- PR #81 (#70): Regel für die Erweiterung in README/CONTRIBUTING, `docs/LUECKENANALYSE-0.4.0.md`.
- Gesamtprüfung (#71): `docs/GESAMTPRUEFUNG-0.4.0.md` mit Widersprüchen W1–W14 (je Entscheid nötig) und
  redaktionellen Korrekturen R1–R8 (nachgeführt).
- Entscheide im Chat (03:07): W3 (Werkzeuge nur in 7.3a, PITR, OpenTelemetry, Renovate im Betrieb, kein Kubernetes
  vor §9.5), W4, W8 (Löschregister-Ordner + Notfallkonzept), W9, W11 (lokales Login als Standard), W13, W14; neue
  Konzepte `KONZEPT-ANMELDUNG.md` und `KONZEPT-NOTFALL.md`; Folge-Issue #83.
- Offen aus der Gesamtprüfung: W6 (Core bindet alte Standard-Versionen) bewusst offen gelassen; W1, W2, W5, W7,
  W10, W12 in den Themen-Issues. #57–#61, #63, #64 sind offene PRs (Register/Icons), Merge nach den Icon-PRs in markussxch.
- Nächste Schritte: #72–#80 der Reihe nach; PR #81 vor #82 mergen.

#### Sitzung 20.11.2026 (08:20) – Deutsche Beschreibungen zu englischen Namen (#65)

- Auftrag im Chat (Projektverantwortliche:r): verbindlich für alle EduKSX-Projekte nachführen, was bisher nicht
  festgelegt war – deutsche Beschreibung je Tabelle, Spalte/API-Feld und Enum-Wert. DB-Standard 1.3 (A8, DB-E13),
  API-Standard 1.2 (A8, API-E37, `x-eduksx-labels`), Checklisten und Konformitätstest ergänzt.
- Modulregister und Modulübersicht: `flow` (EduKSX-Flow) nachgetragen. Core bindet weiterhin DB 1.2.1/API 1.1.1
  (C9) – Übernahme der neuen Versionen ist je Modul ein Issue (E5).
- Erste Anwendung: Umsetzungsgrundlagen der Prototypen in EduKSX-Prototyp (`docs/umsetzung/`).

#### Sitzung 14.11.2026 (00:03–00:30) – Projektstart EduKSX-Suite (#51)

- Steckbrief EduKSX-Suite `docs/PROJEKTSTART.md` bestätigt: AGPL-3.0-or-later, POSIX-Shell, `VERSION` 2026.11.0
  (SH-E10), Schutzbedarf «vertraulich», Repo öffentlich; Blueprint angewendet, Issues EduKSX-Suite #2–#8 angelegt.
- In der Suite offen (lokal mit eigener gh-Anmeldung): `apply.py --nur-github` für Einstellungen, Rulesets, Actions,
  Dependabot. Konzept unverändert (eingefroren).

#### Sitzung 14.11.2026 (00:00) – Merge Ident, Prüfung der Umsetzung

- EduKSX-Ident PR #7 (Brücke 0.1) und PR #46 (Login V2 mit EduKSX-Gestaltung) gemergt; Ident #2–#6 im Beta-Test.
- Umsetzung gegen die Konzepte geprüft; redaktionell nachgeführt: Register, Modulübersicht, Issue-Tabellen Core/Ident.
- Nächste Schritte: Core 0.2 (#13–#16), Glossary #335 mergen, Ident 0.2 (S4-Zustellung, Prüfung gegen spec/), PoC #36 abschliessen.

#### Sitzung 13.11.2026 (23:17–23:50) – Konzeptabschluss

- Konzepte Leitstand, Selbst-Hosting, Plugins; Icons freigegeben (markussxch #13); Operation #27 freigegeben.
- Alle nicht PoC-abhängigen Empfehlungen beschlossen; Meilenstein «Anpassungen aus der Umsetzung»; Release 0.3.0.

#### Sitzung 13.11.2026 (21:08–21:30) – Offene Entscheide

- Plattform §9.2–9.7, Betrieb Stufe 1 (§7.3a) und Core-Fahrplan entschieden; Register nachgeführt (core, codex aktiv).
- Core-Issues #13–#16 (Meilenstein 0.2.0) und Glossary #336 (Lizenz) angelegt.

#### Sitzung 13.11.2026 (20:25–21:00) – Konzepte Meilenstein 0.2.0 und Verbesserungen

- Auftrag im Chat: «Konzepte fertig stellen, Meilenstein 0.2.0 und Verbesserungen» (gilt als Freigabe für #3, #13,
  #16, #25, #28).
- Core C5–C10 beschlossen, Konzept abgenommen (#27); Schemas `spec/v1/` mit Tests (#3); KONZEPT-IDENT.md mit
  PoC-Drehbuch nach Recherche Zitadel/Edulog/Keycloak (#25); Modulvorlage und Datenschutz-Vorlagen (#28);
  Prüfaufträge RLS (#13) und DPoP/mTLS (#16) mit Empfehlung.
- #13 und #16 auf Wunsch in den Meilenstein 0.2.0 verschoben (vorher Sammlung «Verbesserungen»); abgenommen wird dort
  die Empfehlung, die Entscheide nach Prototyp bzw. PoC sind als #34 und #35 in 0.3.0 abgespalten.
- Abnahme-Runde im Chat: SP1–SP8, C11, M1–M5 beschlossen; I2–I11 bleiben empfohlen; Durchführung PoC (#36) und
  Probe-Modul (#37) nach 0.3.0 abgespalten.
- Testlisten abgehakt, PR #33 gemergt, Issues #3, #13, #16, #25, #27, #28 geschlossen, Release 0.2.0 freigegeben.

#### Sitzung 13.11.2026 (15:05–16:55) – Register, Core, Ident, Meilensteine

- Modulregister mit englischen Schlüsseln (`codex`, `timetable`, `ops`), Entscheid-Nummern `DB-E`/`API-E` (#23, PR #24).
- Zitadel als Identity-Provider vorbehaltlich PoC (#25, PR #26).
- Meilensteine 0.2.0 und 0.3.0 angelegt, #27–#30 erfasst; 0.1.0 abgenommen und released.

### Entscheide

- Entscheid 13.11.2026 (23:45): **Konzept abgeschlossen und eingefroren** mit Release 0.3.0; Empfehlungen einzeln
  übernommen (L3–L6, SH-E9–SH-E12, P3–P8, I2–I4, I6, I7, I11); #29/#30 geschlossen (Operation zuständig).

- Entscheid 13.11.2026 (23:25): ops = Kunden und Kundeninstanzen (L1), Updates beim Kunden über eigenen Update-Dienst
  (L2); Selbst-Hosting SH-E1–SH-E8 (u. a. Repo EduKSX-Suite, SQLite je Modul, nur Korrekturen automatisch, tägliche
  Sicherung); Plugins als Manifest + Web-Komponenten, Stufe 1 eigene Module (P1, P2). PoC und connect warten auf Core.

- Entscheid 13.11.2026 (23:06): **MarKusSX-Operation ist die Quelle für den Betrieb** (Komodo, Caddy, 1Password,
  VictoriaLogs, Backrest/restic, Headscale, Cloudflare Access). Plattform §7.3a verweist nur noch darauf; die um 21:30
  beschlossenen Werkzeuge (SOPS/age, pgBackRest, Litestream, Prometheus/Grafana/Loki) sind aufgehoben. Widerspruch
  DB-Standard C2 (PITR, RPO 1 bzw. 15 Min.) ↔ Operation (täglicher Dump) als Prüfauftrag an Operation (MarKusSX-Operation #27).

- Entscheid 13.11.2026 (22:52): Zweck aller Module festgelegt (MODULE-UEBERSICHT.md); Einsatzplanung = `staffing`,
  Stundenplan bleibt `timetable`; Icon-Entwürfe für intranet, timetable, staffing, ops (markussxch PR #13, Freigabe offen).

- Entscheid 13.11.2026 (22:24): Selbst-Hosting ohne Ident – lokale Konten mit eigenem zweitem Faktor, optional
  Entra/Google per OIDC; kein Zitadel vor Ort, kein Edulog (auch nicht über das zentrale Ident, 22:27). Installation per Befehl und als VM-Vorlage (#40).

- Entscheid 13.11.2026 (21:30): Plattform §9.2–9.7 (siehe Konzept), Betrieb Stufe 1 mit Infomaniak (Werkzeuge
  am 13.11. 23:06 durch MarKusSX-Operation ersetzt, siehe unten); Core 0.2 ohne Ident, Ident-Teile in Core 0.3;
  PoC #36 auf dem Rechner von Projektverantwortliche:r; Module AGPL-3.0, Glossary wechselt.

- Entscheid 13.11.2026: Core C5–C10 übernommen (Packagist, `EduKSX\Core`, Standardtabellen mit Ident in Core 0.2,
  Übernahme-Migration, Standards in `composer.json`, UI-Paket später).
- Entscheid 13.11.2026: Prüf-Abhängigkeit `jsonschema` (MIT) für die Schema-Tests.
- Entscheid 13.11.2026: Schemas SP1–SP8 (u. a. Ereignisse `ident.*`, Feld `role`, Signatur `t=…,v1=…`), Core C11 und
  Modulvorlage M1–M5 beschlossen.

- Entscheid 13.11.2026: Interne Bezeichnungen englisch, Marketingnamen situativ (REGISTER-MODULE.md).
- Entscheid 13.11.2026: `eduksx/core` ist eine Bibliothek, kein Dienst; Standardtabellen je Modul-Schema, Stammdaten in Ident (DB-E12).
- Entscheid 13.11.2026: Identity-Provider Zitadel, vorbehaltlich PoC; Plan B Keycloak.
- Entscheid 13.11.2026: Core in eigenem Repo EduKSX-Core, Lizenz MIT, Core 0.1 nur PHP 8.4 / Laravel 13.

## Aus dem Projektstand, Nachträge bis 88 (archiviert am 01.01.2027)

> Stand 31.12.2026 (Nachtrag 88): 0.10.0 aufgeteilt: acht Issues nach 0.11.0 verschoben, sieben umgesetzt (#281, #287, #299, #483,
> #490, #496, #502; Übergabe, Nachtrag 74). Datenschutzprüfung P7 eingearbeitet (Auflagen 62 bis 72). Alles beschlossen, im Test.
>
> Stand 31.12.2026 (Nachtrag 87): EduKSX-Core 0.16.0 ist gebaut (PR 622): Etappe 1 der Administrationsseiten, geschützte Werte (GW1 bis GW6),
> Zweck im Protokoll der Schule (AI3), Protokoll der Servicekonten (DT7), Löschung bei eingeschränkter Bearbeitung (EB6). Alle Im Test;
> offen sind die Bausteine in EduKSX-UI und die Übernahme in den Modulen.
>
> Stand 31.12.2026 (Nachtrag 86): KONZEPT-ADMINSEITEN beschlossen (#499): Seiten für Administration, System und Entwickler aus dem
> Core, in vier Etappen. Datenschutzprüfung P6 für Etappe 1 eingearbeitet (Auflagen 51 bis 61). Offen: Freigabe der Issues für Etappe 1.
>
> Stand 31.12.2026 (Nachtrag 85): KONZEPT-ROLLEN §8m nachgeführt (#481, #482): VM22 und VM23 bestätigt, Sichtung geklärt,
> Module ohne Schule beim Konto bleiben von der Vergabe im Modul ausgeschlossen. Erledigt; offen ist #496 (`triage`).
>
> Stand 28.12.2026 (Nachtrag 84): Release 0.9.0 «Entscheide nach Prototypen». Alle Issues des Meilensteins sind
> geschlossen; weiter mit 0.10.0 «Vor dem Einsatz mit echten Daten».
>
> Stand 28.12.2026 (Nachtrag 83): alle 16 Issues von 0.9.0 entworfen und beschlossen (Übergabe, Nachtrag 68). Prototyp zu Row-Level Security
> bestanden, Probe-Modul von Hand erzeugt, drei Schemas neu oder geändert. Offen: Merge, Release und die Folge-Issues in den Modulen.
>
> Stand 28.12.2026 (Nachtrag 82): Release 0.8.0 «Offene Entscheide zu Ident und Rechten». Alle Issues des Meilensteins sind
> geschlossen; weiter mit 0.9.0 «Entscheide nach Prototypen».
>
> Stand 27.12.2026 (Nachtrag 81, ergänzt 28.12.2026): alle 16 Issues von 0.8.0 entworfen und beschlossen. Frühere Entscheide sind nachgeführt; die übrigen Punkte
> sind am 28.12.2026 per Kachel beschlossen. Offen: Schlüssel für `organization` (#421) und die Umsetzung in den Modulen
> (Übergabe, Nachtrag 66). Neu dazu, ebenfalls beschlossen: KONZEPT-ROLLEN §8p, Ende der lokalen Plattformrollen beim Anschluss an Ident (#468).
>
> Stand 27.12.2026 (Nachtrag 80): Release 0.7.0 «Module und Plattform». Alle Issues des Meilensteins sind geschlossen; weiter mit
> 0.8.0 «Offene Entscheide zu Ident und Rechten».
>
> Stand 27.12.2026 (Nachtrag 79): Letzte sieben Issues von 0.7.0 nachgeführt (KONZEPT-DESIGN DS15, DS24, DS31, neu DS40 und
> DS41; KONZEPT-ANMELDUNG NK4; Projektseite). Im Test.
>
> Stand 27.12.2026 (Nachtrag 78): Alle Issues im Test abgehakt und in 0.7.0 geschlossen; offene Issues auf 0.7.0, 0.8.0,
> 0.9.0 und 0.10.0 verteilt (Übergabe, Nachtrag 63).
>
> Stand 25.12.2026 (Nachtrag 77): KONZEPT-DESIGN DS20 ergänzt (#450): Technik, Modul-Symbole, Startbild und Vorgabe der
> Stile, umgesetzt mit EduKSX-UI #296 (im Test).
>
> Stand 25.12.2026 (Nachtrag 76): KONZEPT-DESIGN DS20 geändert (beschlossen, EduKSX-UI #287): wählbare Stile neben dem
> Theme (Klassisch, Campus, Bühne). Technik und Vorgaben offen, nichts gebaut.
>
> Stand 25.12.2026 (Nachtrag 75): KONZEPT-DESIGN DS19 geändert (beschlossen per Kachel, EduKSX-UI #286): CI-Orange
> `#FF8A00` auf Flächen im hellen Modus, `#D97400` nur für dünne Markierungen. Umsetzung in EduKSX-UI offen.
>
> Stand 25.12.2026 (Nachtrag 74): KONZEPT-IDENT UT16 (beschlossen, #443 Punkte 3 bis 9): Klärungen zu Fall B des Übertritts.
> Im Test.
>
> Stand 25.12.2026 (Nachtrag 73): KONZEPT-IDENT UT6, IA13 (beschlossen, #443 Punkt 1): Rolle der Leitung einer abgebenden
> Schulverwaltung über Ident mit Einlösecode, Geltungsbereich abgebende Schulgemeinde. Im Test.
>
> Stand 24.12.2026 (Nachtrag 72): KONZEPT-IDENT UT14, IA13 (beschlossen, #439): bestätigte Zuweisungen im Übertritt gehen
> als Übergabe an Ident und gelten erst nach Bestätigung auf einer Seite von Ident; UT15 (beschlossen, #441): Grenzen für
> das Schuljahr; UT3 und UE3 berichtigt (Dienst-Token der Instanz). Im Test.
>
> Stand 24.12.2026 (Nachtrag 71): KONZEPT-BESTANDSABGLEICH BA18 (beschlossen, #436): Zuweisung im Übertritt ohne
> Zugehörigkeit gilt als `active`. Im Test.
>
> Stand 24.12.2026 (Nachtrag 70): KONZEPT-IDENT UT8 (beschlossen per Kachel, #432): Wiederöffnen mit Grund aus fester Liste, Schliessen
> nach 30 Tagen von selbst. Im Test.
>
> Stand 24.12.2026 (Nachtrag 69): KONZEPT-IDENT UT12, Nachtrag (beschlossen per Kachel, #427): Für die Anmeldung an der Registry der
> aufnehmenden Schule genügt die Zuweisung im Übertritt, ohne Zugehörigkeit. Im Test.
>
> Stand 24.12.2026 (Nachtrag 68): KONZEPT-IDENT UT8, Nachtrag (beschlossen per Kachel, #432): Wiederöffnen nur für Korrekturen in der
> Registry, in Ident bleibt der Übertritt abgeschlossen. Im Test.
>
> Stand 24.12.2026 (Nachtrag 67): KONZEPT-DESIGN DS39 (im Chat entschieden, EduKSX-UI #280, #281): Entwicklermodus zeigt
> in den Modulen die verwendeten UI-Bausteine, nur DEV und TEST. Recht `system.develop` beschlossen. Umsetzung offen.
>
> Stand 24.12.2026 (Nachtrag 66): Schemas in `spec/v2` zur Meldung zum Übertritt (#427, IA11, SP20) und zur Übergabe
> lokal geführter Rollen (#430, IA12, SP21); Geltungsbereich `transition_case` für Fall C. Beschlossen per Kachel, im Test; UT12 bleibt ZU PRÜFEN.
>
> Stand 24.12.2026 (Nachtrag 65): KONZEPT-ROLLEN §8n, RO31 (beschlossen per Kachel, #428): Übergabe lokal geführter Rollen an
> Ident als Vorschlag, UE1 bis UE13. Im Test; Fristen und Rechtsgrundlage ZU PRÜFEN (#22).
>
> Stand 24.12.2026 (Nachtrag 64): KONZEPT-IDENT §3d, I19 (#409, Kacheln): Die Registry führt den Übertritt, Ident nur
> die Zuweisungen; UT1 bis UT13. Im Test (Umsetzung offen, Recht ZU PRÜFEN #22).
>
> Stand 24.12.2026 (Nachtrag 63): GR11, Nachtrag #422 (Kachel «Ja, nach den Empfehlungen»): sechs Punkte aus dem Bau
> in der Registry (Zahl und Merkmal nach dem Ende der Zuordnung, Konto nur für den Halt, Ruhetage, Grund zum
> Behalten, Sperre von Hand, Löschung nach 12 Monaten). Im Test.
>
> Stand 24.12.2026 (Nachtrag 62): DB B13 EB6, DB-E38 (#417, Kachel «Weg A, mergen»): Löschfrist läuft bei
> eingeschränkter Bearbeitung weiter, die Löschung wartet, Nachfrist 30 Tage, Datum der Überprüfung Pflicht. Im Test
> (Umsetzung in den Modulen offen, rechtlich ZU PRÜFEN #22). Die selbst gewählten Punkte der Nachträge 40 bis 45 hat
> Projektverantwortliche:r am 24.12.2026 bestätigt (Kachel); das Aussetzen von Rollen im Modul bleibt aus.
>
> Stand 23.12.2026 (Nachtrag 61): Öffentlicher Service der Connectors als Abweichung eingetragen (#419). Im Test.
>
> Stand 23.12.2026 (Nachtrag 60): VM23 (#414): Herkunftsabfrage kennt Modulzuweisungen (`origin` = `module`),
> Aussetzen nur mit mindestens einer freigegebenen Rolle. Im Test.
>
> Stand 23.12.2026 (Nachtrag 59): VK4 e bis h (#407): vier Auslegungen zum Zugang nach dem Lösen (Organisation,
> eigenes Anmeldemittel, keine zweite Person, Bestätigung des Bestandsabgleichs). Im Test.
>
> Stand 23.12.2026 (Nachtrag 58): VM22 k und l berichtigt (#410): Nachweis nur beim Ausstellen eines Tokens,
> Restrisiko Userinfo vorläufig angenommen, Aussetzen bis zur Bestätigung aus. Im Test.
>
> Stand 23.12.2026 (Nachtrag 57): VM22 (#406): Festlegungen aus dem Bau in EduKSX-Ident #183 vorläufig übernommen,
> dazu Nachweis der Sitzung bei der Abfrage und Userinfo. Im Test.
>
> Stand 23.12.2026 (Nachtrag 56): Bereinigung (#403): zehn Widersprüche in den Nachträgen zu GR11 und §8m behoben.
> Im Test.
>
> Stand 23.12.2026 (Nachtrag 55): GR11 (#401): sechs Randfälle beim Öffnen gesperrter Konten geregelt (Zahl am Konto,
> weiteres Öffnen nach Prüfung, 12 Monate, «Behalten», Ruhen bei Ausfall von Ident). Im Test.
>
> Stand 23.12.2026 (Nachtrag 54): GR11 (#399): Nach Ablauf der 12 Monate gibt das Öffnen von Hand einmal 90 Tage,
> danach wird es abgelehnt; #399 geschlossen. Erledigt.
>
> Stand 23.12.2026 (Nachtrag 53): GR11 (#397): Öffnet die Kontoverwaltung ein nach Ablauf gesperrtes Konto von Hand,
> laufen wieder 90 Tage; #388 und #397 geschlossen. Erledigt.
>
> Stand 23.12.2026 (Nachtrag 52): VM18–VM21 (#391): Manifest, freigegebener Stand und Token für Rollen, die im Modul
> vergeben werden. Im Test.
>
> Stand 23.12.2026 (Nachtrag 51): GR11 (#388): `active` öffnet auch ohne erkennbare Funktion, neue Frist von 90 Tagen
> bis zur angenommenen Anmeldung. Im Test.
>
> Stand 23.12.2026 (Nachtrag 50): PP16 (#392): Rückweg bei stehendem Ident in zwei Stufen, Notzugang erst im Notfall;
> OA10 angepasst. Beleg auf test vor der fertigen Ident 0.4.0. Im Test.
>
> Stand 23.12.2026 (Nachtrag 49): RO30 (#389): Rollen eines Moduls im Modul vergeben, entziehen und aussetzen,
> gespeichert in Ident (KONZEPT-ROLLEN §8m, VM1–VM17). Grundsatz entschieden, Ausgestaltung offen. Im Test.
>
> Stand 23.12.2026 (Nachtrag 48): `access.overview_roles` im Manifest für die Rechteübersicht (#386, RU5); zwei
> Präzisierungen im Wortlaut von VK4 b und d. Im Test.
>
> Stand 23.12.2026 (Nachtrag 47): RO29 (#384): Rechteübersicht der Person in jedem Modul (KONZEPT-ROLLEN §8l, RU1–RU8).
> Offen (Bau in Core, UI und Modulen).
>
> Stand 23.12.2026 (Nachtrag 46): VK4 d (#382): Eine falsch verknüpfte Identität lässt sich mit zwei Personen einem
> anderen bestehenden Konto zuordnen. Im Test.
>
> Stand 23.12.2026 (Nachtrag 45): #380: Bestandsabgleich weckt ruhende Konten (§4.2), VK4 nach der Freigabe nur das
> bisherige Konto, Ausnahme bei VK8, Höchstfrist in GR11 ab Beginn des Ruhens. Im Test.
>
> Stand 23.12.2026 (Nachtrag 44): Regeln für verknüpfte und neue Konten (#375, #376, #377): BA17, VK4, VK5, VK14, FA8,
> GR11 (Module ohne Zugangsrolle); `access.access_role` im Manifest (#378). Im Test.
>
> Stand 23.12.2026 (Nachtrag 43): Klärungen aus Ident (#373): FA8 (Vermerk allein entfernen), FS9 (Antrag durch
> Begünstigte, zweite Person bei fachlichen Plattformrollen). Im Test.
>
> Stand 23.12.2026 (Nachtrag 42): OA10 (#371): Ohne Eintrag im Modulverzeichnis stellt Ident kein Token aus. Im Test.
>
> Stand 23.12.2026 (Nachtrag 41): DB-E37 (#368): Ausnahme für das Übertrittsformular, Nachtragen der AHV-Nummer (RS10,
> RS11). Klärungen aus Ident (#369): FA8, Token «nur Anmeldung» im Schema, FS9 mit zweiter Person. Im Test.
>
> Stand 23.12.2026 (Nachtrag 40): MX22 präzisiert (#366): Sperre des Kontos und spätere Zuordnung einer Modulrolle
> ändern `valid_from` nicht. Im Test.
>
> Stand 23.12.2026 (Nachtrag 39): Nachträge zu #352, #361, #362 und #363: OA4 bis OA7, GR1, NK6, FA8, BA17;
> `eduksx_orgs` nennt nur noch die Organisation des Tokens, Bestandsabgleich auch je Konto ohne Organisation. Im Test.
>
> Stand 23.12.2026 (Nachtrag 38): RO28 (#359, EduKSX-Core #468): Ident liefert den freigegebenen Stand der Rechte im
> Abgleich (`released`, `spec/v2/access-state`), der Core lässt nur freigegebene, unveränderte Rechte gelten
> (KONZEPT-ROLLEN §8k, KONZEPT-IDENT IA10). Im Test.
>
> Stand 23.12.2026 (Nachtrag 37): DB-E36 (#355): Felder zu Herkunft und Sprache von Lernenden nach Zweck geschnitten,
> Import und Erfassung geregelt (DB-Standard B2b, RS7 bis RS9). AI10, MX21, MX22, VK14 (#356, #357): Nachträge zu
> verknüpften Konten und zur Wartefrist der zweiten Person, `valid_from` im Token. Im Test.
>
> Stand 23.12.2026 (Nachtrag 36): VK13 (EduKSX-Core #455, EduKSX-Glossary #808): Die Seite zum Verknüpfen darf die
> Adresse des Ident-Kontos zeigen (KONZEPT-ANMELDUNG §4a). Im Test.
>
> Stand 23.12.2026 (Nachtrag 35): RO27 (EduKSX-Glossary #185, #186): Zugangsrolle eines Moduls, Konto bei der ersten
> Anmeldung über Ident für Mitarbeitende mit einer Funktionsrolle ihrer Schule (KONZEPT-ROLLEN §8j). Im Test.
>
> Stand 23.12.2026 (Nachtrag 34): VK4 präzisiert (#336): Freigabe zum neuen Verknüpfen gilt 7 Tage (KONZEPT-ANMELDUNG
> §4a). Im Test.
>
> Stand 23.12.2026 (Nachtrag 33): PP15 entschieden: Verwaltung des Anmeldedienstes mit höchstens zwei Konten mit vollen
> Rechten, Überprüfung alle drei Monate (KONZEPT-ANMELDUNG §3d). Im Test.
>
> Stand 23.12.2026 (Nachtrag 32): OA3 entschieden (#335): Wahl der Organisation in Ident, OA9 neu (KONZEPT-ANMELDUNG
> §4b); GS3 präzisiert, GS12 neu (KONZEPT-IDENT §3a): Gestaltung je Schule bleibt aus, Weg offen. Im Test; Inhalt von `eduksx_orgs` (OA7) ZU PRÜFEN.
>
> Stand 23.12.2026 (Nachtrag 31): I17 und I18 entschieden (#345, #242): Portal der Schule in Ident, Einladungen, Konten
> aus Entra ID und Google über Abgleich mit einer Personalgruppe, Einladung (auch aus einer Liste) oder Anfrage über den
> Mandanten (KONZEPT-IDENT §3b, §3c). EL-O1 entschieden, #345 und #242 geschlossen; Technik des Abgleichs ZU PRÜFEN.
>
> Stand 23.12.2026 (Nachtrag 30): I16 entschieden (#343): Name, Logo und Farben je Schule auf der Anmeldeseite von Ident
> (KONZEPT-IDENT §3a, GS1 bis GS11). Im Test; Erprobung auf test ZU PRÜFEN.
>
> Stand 23.12.2026 (Nachtrag 29): AN18 entschieden (#340): Abmelden beim Anbieter ohne Rückfrage, ID-Token bis zum
> Abmelden verschlüsselt aufbewahrt (KONZEPT-ANMELDUNG §4c, AB1 bis AB11). Im Test; Erprobung auf test ZU PRÜFEN.
>
> Stand 23.12.2026 (Nachtrag 28): AN17 entschieden (#335): Organisation einer Anmeldung über Ident (KONZEPT-ANMELDUNG
> §4b, OA1 bis OA8). Im Test; OA3 (mehrere Organisationen je Installation) offen bis zur Erprobung auf test.
>
> Stand 23.12.2026 (Nachtrag 27): AN16 entschieden (#336): höchstens eine Verknüpfung je Konto und Aussteller
> (KONZEPT-ANMELDUNG §4a, VK1 bis VK12). Im Test; Frist der Klärung (VK9) ZU PRÜFEN.
>
> Stand 22.12.2026 (Nachtrag 26): RO26 entschieden (#330): Dienste mit Token von Ident erhalten Scopes statt Rollen, im
> Plattformkontext 90 Tage Befristung (KONZEPT-ROLLEN §8i, `spec/v2/oidc-claims`). Im Test.
>
> Stand 22.12.2026 (Nachtrag 25): DB-E35 entschieden (#332): Ein Modul darf einen Grenzfall aus B2a strenger einstufen, die
> Klasse gilt dann ganz (DB-Standard B2a). Im Test.
>
> Stand 22.12.2026 (Nachtrag 24): Klärungen aus der Registry entschieden (#329): MX19, MX20 (KONZEPT-ROLLEN §8h) und FA2
> (KONZEPT-ANMELDUNG §4). Im Test.
>
> Stand 22.12.2026 (Nachtrag 23): RO25 entschieden (#325): lokale Zuweisungen und Zuweisungen aus Ident nebeneinander, je
> Sitzung eine Quelle (KONZEPT-ROLLEN §8h, KONZEPT-ANMELDUNG AN15). Im Test; MX-O1 und MX-O2 entschieden. Umsetzung: EduKSX-Core #442.
>
> Stand 22.12.2026 (Nachtrag 22): RO24 entschieden (#322): Anmeldungen über Ident mit bekannter Organisation gehören zum
> Protokoll der Schule und fallen unter ihren Halt (KONZEPT-ROLLEN §8g). Im Test. Umsetzung: EduKSX-Core #428.
>
> Stand 22.12.2026 (Nachtrag 21): RO23 entschieden (#321): Gleiche erlaubte Zugriffe mit fachlichen Plattformrechten stehen
> je Stunde einmal im Sicherheitsprotokoll, mit Anzahl (KONZEPT-ROLLEN §8f). Im Test. Umsetzung: EduKSX-Core #379.
>
> Stand 22.12.2026 (Nachtrag 20): Entschieden per Kacheln (#311): Das Modul nennt im Steckbrief den Stand der Durchsetzung der
> Passkey-Pflicht (`auth.passkey_enforcement`), Ident liest und zeigt ihn und liefert das Merkmal nur noch an Module, die
> es verlangen (KONZEPT-ANMELDUNG §3d, PD1 bis PD12; `spec/v1/module-manifest`, SP19). Im Test. Umsetzung: EduKSX-Core #413, EduKSX-Ident #130. #309 ist geschlossen.
>
> Stand 22.12.2026 (Nachtrag 19): PP-O6 a bis c entschieden (Kacheln, #309): Merkmal `eduksx_passkey_required` im ID-Token von Ident,
> Regeln PM1 bis PM8 in KONZEPT-ANMELDUNG §3d, Klarstellung «Frischer Faktor» in §4, Schema der Claims in `spec/v1` und
> `spec/v2` ergänzt (SP18). Im Test; offen ist die Erprobung (PM7). Umsetzung: EduKSX-Core #396, EduKSX-Ident #118. #306 und #307 sind geschlossen.
>
> Stand 22.12.2026 (Nachtrag 18): Nachtrag zu PP8 (#307, Kachel: Weg A): Im Modus mit Ident setzt das Modul die
> Passkey-Pflicht durch und prüft `amr`, Ident liefert das Merkmal «unter der Pflicht»; PP-O3 bleibt. PP-O4 und PL-O5
> mit dem Ergebnis aus EduKSX-Ident #118 eingetragen, Belege je Anbieterart in KONZEPT-ANMELDUNG §4; offene Punkte der
> Umsetzung in PP-O6. KW-E2 (Weg B) und KW-E3 (Grundliste im Blueprint, Zusätze je Repository) entschieden (#306).
> Im Test. Umsetzung: EduKSX-Core #402, EduKSX-Ident #118, my-github-blueprint #219.
>
> Stand 22.12.2026 (Nachtrag 17): Passkey-Pflicht für Lernende als AN14 beschlossen (KONZEPT-ANMELDUNG §3e, #300;
> Kacheln: Variante V3, Zurücksetzen durch die Lehrperson, kein Passwort als Rückfall; PL1–PL13; schliesst PP-O1).
> «Eigene KI-Werkzeuge absichern» beschlossen (KONZEPT-KI-WERKZEUGE, #286; T1–T12, KW1–KW17; Kachel KW-E1). Beide
> durch den `privacy-reviewer` geprüft («unbedenklich mit Auflagen», eingearbeitet). `codeql-erweitert.yml` ist mit dem Blueprint zusammengeführt und steht vorerst in `eigene_dateien` (#298).
>
> Stand 22.12.2026 (Nachtrag 16): Release 0.6.0 «Konzept-Nachführung». Alle Issues des Meilensteins sind geschlossen;
> die Umsetzung läuft in den Modulen (EduKSX-Core #391, #397). #285 (externer Sicherheitstest) liegt im Meilenstein
> 0.7.0.
>
> Stand 21.12.2026 (Nachtrag 15): Passkey-Pflicht für alle Erwachsenen und die Betriebskonten als AN13 in
> KONZEPT-ANMELDUNG §3d (#283; PP1–PP14), durch den `privacy-reviewer` geprüft, im Test. Offen: PP-O1 Lernende (#300),
> PP-O4 Belege der Anbieter. Entschieden (Kacheln): Das Passwort bleibt als Rückfall (PP-O3); Zurücksetzen mit einer
> Person, bei privilegierten Konten mit zweiter Person (PP-O5, ergänzt AN10); selbst registrierte Externe sind
> ausgenommen (PP-O2).
> Folge-Issues (`triage`): EduKSX-Core #396, EduKSX-Ident #118, EduKSX-Glossary #772.
>
> Stand 20.12.2026 (Nachtrag 14): Pflichtseiten eines Moduls als MV8 in KONZEPT-MODULVORLAGE §4.7 (#294; W1–W13,
> Links vorerst in der Fusszeile, keine allgemeine Datenlizenz), im Test. MV8-O1: Testoberflächen verkürzt mit fünf Links.
> Folge-Issues (`triage`): EduKSX-UI #236, EduKSX-Glossary #767, EduKSX-Registry #397, EduKSX-Connectors #299.
>
> Stand 20.12.2026 (Nachtrag 13): Meilenstein 0.6.0 geplant und zweiter Block der Konzept-Nachführung im Test:
> Entscheide zu den Prüfpunkten #132–#140 eingearbeitet (#229; MV1–MV7, DZ7–DZ10, AN12), Auslegungen aus dem Glossary
> entschieden (#232; RO17–RO20), Zugang ohne Konto neu entschieden (#233; RO21, Umsetzung EduKSX-Core #391),
> Entscheide aus der Folgenabschätzung festgehalten (#235; RO22), API-E41 (#230) beschlossen, SP17 (#237) beschlossen.
>
> Stand 19.12.2026 (Nachtrag 12): DB-Standard A7a Regel 10 – eine einzelne Angabe im verketteten Protokoll wird
> über einen Verweis mit Salz geleert (DB-E34, Kachel vom 19.12.2026, EduKSX-Core #372); im Test.
>
> Stand 18.12.2026 (Nachtrag 11): Eingeschränkte Bearbeitung, offene Punkte aus der Umsetzung entschieden
> (EduKSX-Core #346): Konto nur mit Schreibrecht erhält `processing_restricted` (DB-E31), Datensatz-Referenz im
> Protokoll wird beim Löschen geleert (DB-E32), der Core protokolliert abgewiesene Schreibversuche (DB-E33); durch den
> `privacy-reviewer` geprüft. Umsetzung über EduKSX-Core #372 und #373 (`triage`).
>
> Stand 18.12.2026 (Nachtrag 10): Klausel zum Halt auf Sicherheitsprotokollen im Vertrag über das Bearbeiten im
> Auftrag als Vorschlag (Vorlage Teil E, HV1–HV15; KONZEPT-DATENSCHUTZ-ZH §3a, DZ6 entschieden am 18.12.2026; #265), durch den
> `privacy-reviewer` geprüft; Beurteilung durch die Fachperson offen (#22, Prüfauftrag Frage 21).
>
> Stand 18.12.2026 (Nachtrag 9): Grundrechte des Kontos (RO12), fachliche Plattformrollen mit leichter Stufe der
> Vergabe (RO13) und selbst gegründete Organisation (RO14) in KONZEPT-ROLLEN §8b, durch den `privacy-reviewer`
> geprüft; entschieden am 18.12.2026 (#262, Anlass EduKSX-Glossary #682). Umsetzung über Folge-Issues (`triage`).
>
> Stand 18.12.2026 (Nachtrag 8): Abgrenzung von Ident und Core beim Halt im Betrieb mit Ident
> (KONZEPT-ROLLEN §8a, RO11; EduKSX-Ident #93), durch den `privacy-reviewer` geprüft; entschieden am
> 18.12.2026 (Ablauf im Core, Recht und Person aus Ident). Umsetzung über Folge-Issues (`triage`).
>
> Stand 18.12.2026 (Nachtrag 7): Plattformrollen im lokalen Betrieb (RO9) und Übernahme bestehender Rollen (RO10) in
> KONZEPT-ROLLEN §8, in Arbeit (#254, Anlass EduKSX-Core #292).
>
> Stand 18.12.2026 (Nachtrag 6): Konzept «Bestandsabgleich für verpasste Lösch- und Entzugsereignisse» abgenommen
> (#245, Plan S3 F7): Schnittstelle, Takt und Feldliste, durch den `privacy-reviewer` geprüft, Entscheide BA1–BA16
> beschlossen. Umsetzung über die Folge-Issues (`triage`). Offene Punkte in [UEBERGABE.md](UEBERGABE.md).
>
> Stand 18.12.2026 (Nachtrag 5): DB-Standard B13 um Anzeige und Kennzeichen bei eingeschränkter Bearbeitung ergänzt
> (EB1–EB8, DB-E29; #253), entschieden am 18.12.2026, im Test.
>
> Stand 18.12.2026 (Nachtrag 4): DB-Standard B2b im Test (#247, Anlass EduKSX-Core #211): Sperrvermerke wirken auch
> ohne Recht (DB-E26, API-E40); Schnitt der Rechte nach Zweck (DB-E27) und Auskunft bei Sperrvermerken (DB-E28) sind
> am 18.12.2026 entschieden (Auskunft: ZU PRÜFEN #22).
>
> Stand 18.12.2026 (Nachtrag 3): Frist der Protokolleinträge zu einem Halt (DB-Standard A7a Regel 8, DB-E25) im Test
> (#250, Anlass EduKSX-Core #188).
>
> Stand 18.12.2026 (Nachtrag 2): Konzept «Datensicherung als Baustein des Core» abgenommen (#246, Anlass EduKSX-Core
> #94); Nachträge in DB-Standard C2, A7a und B9. Offene Punkte in [UEBERGABE.md](UEBERGABE.md).
>
> Stand 18.12.2026 (Nachtrag): DB-Standard A7a «Löschung im verketteten Protokoll» und Fristen des
> Sicherheitsprotokolls je Kategorie im Test (#238, Anlass EduKSX-Core #188).
>
> Stand 18.12.2026: Meilenstein «0.6.0 – Konzept-Nachführung», Block Konzepte: `spec/v2/oidc-claims` ohne `pupil` und
> `relation` (#215), Design an die Marke angeglichen (#89), KONZEPT-CONNECT mit dem Kontaktmodell (#126), DB-Standard 1.6
> und API-Standard 1.4 im Test (#128, #129), Einschätzung DSFA (#169), Prüfauftrag Datenschutz (#22). Offene Entscheide
> in [UEBERGABE.md](UEBERGABE.md).
>
> Stand 17.12.2026: KONZEPT-ROLLEN an das Rollenkonzept im Core (Version 1.4) angeglichen (#195): RO1 abgelöst,
> Core-Konzept geht vor; Access-Token höchstens 5 Minuten. Nur Doku.
>
> Stand 13.11.2026 (23:50): Release 0.3.0 «Konzept abgeschlossen» – Konzept eingefroren; Änderungen nur über
> `konzept-anpassung`. Offen nur, was die Umsetzung entscheidet (Meilenstein «Anpassungen aus der Umsetzung»).

## 13.11.2026 (21:30)

> Stand 13.11.2026 (21:30): Release 0.2.0; Plattform-Entscheide §9.2–9.7 und Werkzeuge Betrieb Stufe 1 getroffen.
> Core 0.1.0 veröffentlicht, Core 0.2 (ohne Ident) geplant. Als Nächstes PoC Zitadel (#36) und Core 0.2.

## 13.11.2026 (21:00)

> Stand 13.11.2026 (21:00): Release 0.2.0 «Core und Ident» – Konzepte Core, Ident (Drehbuch), Schemas S1/S4/S5/S6,
> Modulvorlage und Prüfaufträge abgenommen. Als Nächstes Meilenstein 0.3.0 «Betrieb Stufe 1» mit PoC Zitadel (#36).

## 13.11.2026 (16:55)

> Stand 13.11.2026 (16:55): Release 0.1.0 «Grundgerüst» – Plattform-Konzept, DB-Standard 1.2.1, API-Standard 1.1.1 und
> Modulregister abgenommen; Identity-Provider Zitadel (vorbehaltlich PoC). Als Nächstes Meilenstein 0.2.0 «Core und
> Ident», beginnend mit dem Konzept Core 0.1 (#27).
