# Register der Datenschutz-Auflagen – EduKSX-Architektur

Hier stehen die Auflagen aus den Datenschutzprüfungen (anwendbares Recht: IDG (Kanton Zürich), DSG). Das Register gilt ab
Personendaten. Berührt eine Arbeit Personendaten, Anmeldung, Rechte, Protokolle, Exporte, Schnittstellen oder externe Dienste, prüft sie der
Subagent `privacy-reviewer`: zuerst den Plan, dann die Umsetzung. Eine solche Arbeit gilt erst als fertig, wenn ihre
Auflagen hier erfüllt sind. Das Register ist keine Rechtsauskunft und keine Aussage, dass das Projekt
datenschutzkonform ist. Es enthält keine Personendaten.

**Status je Auflage:** Offen, In Arbeit, Im Test, 🟢 Erledigt. Eine Auflage setzt erst die Nachprüfung bzw.
Projektverantwortliche:r auf «Erledigt». Offene Auflagen werden nachgeführt, nie stillschweigend gestrichen.

**Beta-Regel (ab «besonders schützenswert»):** Ein Pull Request darf als Beta gemergt werden, wenn nur Auflagen der Schwere «vor dem Echtbetrieb» offen sind; blockierende Auflagen sind vorher erfüllt. Vor dem Echtbetrieb werden alle Einwände, besonders die des Datenschutzes, in einer abschliessenden Prüfung erneut aufgenommen.

## Prüfungen

Geprüft hat jeweils der `privacy-reviewer` in eigenem Kontext, nicht die Stelle, die geplant oder umgesetzt hat.

| Prüfung | Datum | Gegenstand (Plan, Issue, PR) | Urteil | Auflagen |
| ------- | ----- | ---------------------------- | ------ | -------- |
| P1 | 27.12.2026 | Entwurf der Konzepte zu 0.8.0 (#317 bis #320, #337, #349, #405, #412, #421, #424, #426, #440, #449, #452, #459, #461) | unbedenklich mit Auflagen; Einarbeitung geprüft mit P2 | 1 bis 19 |
| P2 | 28.12.2026 | Einarbeitung der Auflagen und Entscheide zu 0.8.0 (PR #469) | unbedenklich mit Auflagen; 20 bis 24 danach eingearbeitet | 20 bis 25 |
| P3 | 28.12.2026 | KONZEPT-ROLLEN §8p, Ende der lokalen Plattformrollen beim Anschluss an Ident (#468) | unbedenklich mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 26 bis 36 |
| P4 | 28.12.2026 | Entwurf zu 0.9.0 (#34, #35, #43, #52, #207, #279, #280, #470, #474, #476) | unbedenklich mit Auflagen; eingearbeitet und am 28.12.2026 nachgeprüft: 39 und 41 bleiben offen, weil die Fristen fehlen | 37 bis 47 |
| P5 | 31.12.2026 | KONZEPT-ROLLEN §8m, Bestätigungen und Ausschluss (#481, #482) | unbedenklich mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 48 bis 50 |
| P6 | 31.12.2026 | KONZEPT-ADMINSEITEN, Etappe 1, und API D4 (#499) | unbedenklich mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 51 bis 61 |
| P7 | 31.12.2026 | Entwurf zu 0.10.0 (#281, #287, #299, #483, #490, #496, #502) | unbedenklich mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 62 bis 72 |
| P8 | 31.12.2026 | Umsetzung von BA19 und BA20 in `eduksx/core` 0.15.0 (gelesen, keine Testläufe) | unbedenklich mit Auflagen; Befunde in EduKSX-Core #623 | – |
| P9 | 31.12.2026 | Entwurf zu 0.11.0, Etappe 1 (#484, #485, #486, #495) | mit Auflagen; eingearbeitet und mit P10 nachgeprüft | 73 bis 88 |
| P10 | 31.12.2026 | ROLLEN RO21 c mit voller Sicht (#484), Einarbeitung von 73 bis 86 | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 89 bis 96 |
| P11 | 31.12.2026 | Entwurf zu 0.11.0, Etappe 2 und 3 (#506, #507, #284, #480, #503, #278) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 97 bis 117 |
| P12 | 01.01.2027 | Entwurf zu 0.12.0 (#22, #285, #353, #461, #513) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 118 bis 127 |
| P13 | 01.01.2027 | 0.12.0, Etappe 1 (#518, #519, #521) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 128 bis 133 |
| P14 | 01.01.2027 | Nachprüfung der Einarbeitung, 72 Auflagen (#522) | 68 eingearbeitet, 4 ergänzt (67, 68, 109, 120); gilt nur für den Konzepttext | – |
| P15 | 01.01.2027 | 0.12.0, Etappe 2 (#522): Adminseiten 2 bis 4, Passkey-Leitfaden, DATENSCHUTZ §1 bis §6, KI-Angriffswege | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 134 bis 145 |
| P16 | 01.01.2027 | 0.12.0, Etappe 3 (#523): eingetragene Entscheide | mit Auflagen, nichts blockierend; danach eingearbeitet, nicht erneut geprüft | 146 bis 153 |
| P17 | 01.01.2027 | 0.12.0, Etappe 4 (#524): Stand von EduKSX-Ident, Auslöser | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 154 bis 158 |
| P18 | 02.01.2027 | 0.13.0: FA9 (#527), Stand nach EduKSX-Core 0.21.0 (#520) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 159 bis 168 |
| P19 | 02.01.2027 | 0.13.0: IA17, Liste der wählbaren Schulgemeinden (#532), Gegenprüfung FA9 | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 169 bis 173 |
| P20 | 02.01.2027 | Entscheide zu den Adminseiten (EduKSX-Core #679 bis #681) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 174 bis 179 |
| P21 | 02.01.2027 | Druck der Rückseite ohne Konto (UT9), Nein zu Bildern (RO21 c), Erneuern in Ident (UT17, #536) | mit Auflagen; nachgeprüft am 02.01.2027, letzte Punkte eingearbeitet | 180 bis 187 |
| P22 | 02.01.2027 | Elternzugang ohne Brief: weitere Ausnahmen ohne Bestätigung (RO21 c, #538) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 188 bis 191 |
| P23 | 02.01.2027 | Digitale Unterschrift und Unterschrift vor Ort der Rückseite ohne Konto (UT9 n bis q, #538) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 192 bis 197 |
| P24 | 02.01.2027 | Termine bei geschützten Kontaktangaben (RO21 d, EduKSX-Registry #1074) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 198 bis 200 |
| P25 | 02.01.2027 | Antworten zum Prüfauftrag Datenschutz (#22, 38 Fragen) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 201 bis 216 |
| P26 | 02.01.2027 | AHV-Nummer: eine Regel für alle Module (KONZEPT-DATENSCHUTZ-ZH §6b) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 217 bis 228 |
| P27 | 02.01.2027 | Übertritt: notwendige Fördermassnahmen ohne Einwilligung (UT13) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 229 bis 233 |
| P28 | 02.01.2027 | Antworten zu den Teilfragen T1 bis T18 (#544), Karte von swisstopo (#548), Nachtrag zu UT13 | unbedenklich mit Auflagen; danach eingearbeitet, drei Punkte per Kachel entschieden, nicht erneut geprüft | 234 bis 253 |
| P29 | 02.01.2027 | Beilage vor Ort unterschreiben: Team-Teaching, nur Papier bei geschützten Kontakten (UT9) | mit Auflagen; danach eingearbeitet, nicht erneut geprüft | 254 bis 258 |

Urteile: «unbedenklich», «unbedenklich mit Auflagen» oder «nicht freigeben». Ein Urteil über einen Plan gilt nicht für
die Umsetzung.

**Nicht geprüft:** Verträge, Hosting, Einstellungen des Anmeldedienstes, Rechtsgrundlagen der Schulen, die Umsetzung ausserhalb des Core und die Einarbeitung der Auflagen 36, 60, 87 und 95.

## Auflagen

| Nr. | Prüfung | Schwere | Kurztext | Fundstelle bzw. Umsetzung | Status |
| --- | ------- | ------- | -------- | ------------------------- | ------ |
| 1 | P1 | blockierend | Befehl für höhere Ränge nur zu zweit | ANMELDUNG ZF10, ROLLEN SB3 | Im Test |
| 2 | P1 | blockierend | Mehrere Organisationen, veralteter Rang | ANMELDUNG ZF8, ZF10 | Im Test |
| 3 | P1 | blockierend | Alte Konten ohne Passkey | ANMELDUNG PM4, PM7: Pflicht nicht einschaltbar, bis T8 belegt ist (Beleg: Auflage 25) | Im Test |
| 4 | P1 | blockierend | Einsicht des Betriebs bei geschützten Werten | PROTOKOLLIERUNG §3a | Im Test |
| 5 | P1 | blockierend | Rückweg und Löschung beim Ruheregister | ROLLEN MX6 | Im Test |
| 6 | P1 | vor dem Echtbetrieb | Absprache zweier Personen | ANMELDUNG ZF10; Folgenabschätzung je Modul | Offen |
| 7 | P1 | vor dem Echtbetrieb | Entsperren gibt Zugang zurück | ANMELDUNG ZF9 | Im Test |
| 8 | P1 | vor dem Echtbetrieb | Übertritt: Zurücksetzen und Ausnahme wirken über die Schule hinaus | ANMELDUNG PP17; Machbarkeit ZU PRÜFEN | Offen |
| 9 | P1 | vor dem Echtbetrieb | Geschützte Werte: Rollen, Faktor, Notfall, Auskunft | ROLLEN GW1, GW2, GW5 | Im Test |
| 10 | P1 | vor dem Echtbetrieb | Dienste: Nachweis je Datensatz | ROLLEN DT7 | Im Test |
| 11 | P1 | vor dem Echtbetrieb | Dienste mit besonders schützenswerten Rechten | ROLLEN MX15 | Im Test |
| 12 | P1 | vor dem Echtbetrieb | Frische der Anmeldung am Server, Abgleich | ROLLEN SB1, SB4 | Im Test |
| 13 | P1 | vor dem Echtbetrieb | Verweis im Token, beendete Zuweisungen | IDENT IA14, IA16 | Im Test |
| 14 | P1 | vor dem Echtbetrieb | Obergrenze 5 Jahre | ANMELDUNG VK4; bestätigt 02.01.2027 (#544), Core baut noch 10 Jahre | Offen |
| 15 | P1 | vor dem Echtbetrieb | Datum am Konto nur für den Halt | ROLLEN GR11; solange die Aufgabe besteht, jährliche Prüfung (#544) | Offen |
| 16 | P1 | vor dem Echtbetrieb | Link und Code immer aus zwei Händen | IDENT VS12 (beschlossen 28.12.2026) | Im Test |
| 17 | P1 | vor dem Echtbetrieb | Gerätesitzung ohne Höchstdauer, KI-Anbieter | ANMELDUNG AN19 (Höchstdauer 12 Monate entschieden am 28.12.2026); PLATTFORM 4.2 (KI-Anbieter offen) | Offen |
| 18 | P1 | vor dem Echtbetrieb | `time`: Ankunft, Push, Karte | PLATTFORM 4.2 | Im Test |
| 19 | P1 | vor dem Echtbetrieb | Datenschutzdokumente nachführen | diese Liste; Folgenabschätzung je Modul offen | Offen |
| 20 | P2 | blockierend | Erste Admin-Person ausserhalb von test immer zu zweit | ROLLEN SB3, IDENT VS12 | Im Test |
| 21 | P2 | blockierend | Zurücksetzen im Übertritt | ANMELDUNG PP17, ZF10 | Im Test |
| 22 | P2 | vor dem Echtbetrieb | Datensatz und Feld im Zugriffsprotokoll | PROTOKOLLIERUNG §3a | Im Test |
| 23 | P2 | vor dem Echtbetrieb | Veralteter Stand beim Entsperren und bei PP7 | ANMELDUNG ZF8 | Im Test |
| 24 | P2 | vor dem Echtbetrieb | Entsperren ohne zweite Person an der Schule | ANMELDUNG ZF9 | Im Test |
| 25 | P2 | vor dem Echtbetrieb | Beleg, dass sich ein Passkey nicht mit dem Passwort allein einrichten lässt (T8) | ANMELDUNG PM4; ZU PRÜFEN | Offen |
| 26 | P3 | blockierend | Betriebsrolle während des Übergangs nur zu zweit | ROLLEN §8p PE1 | Im Test |
| 27 | P3 | blockierend | Beide Notfallkonten bereit | ROLLEN §8p PE3 | Im Test |
| 28 | P3 | blockierend | Bestätigung trotz Wartefrist, Sperre oder veraltetem Stand | ROLLEN §8p PE3 | Im Test |
| 29 | P3 | blockierend | Rückweg mit Austragen von Ident | ROLLEN §8p PE4, PE7 | Im Test |
| 30 | P3 | blockierend | Funktionstrennung in beide Richtungen, Beginn der Karenz | ROLLEN §8p PE8 | Im Test |
| 31 | P3 | vor dem Echtbetrieb | Verknüpfen jedes Kontos mit Betriebsrolle | ROLLEN §8p PE3 | Im Test |
| 32 | P3 | vor dem Echtbetrieb | Gesperrte Rollen nie übergeben | ROLLEN §8p PE5 | Im Test |
| 33 | P3 | vor dem Echtbetrieb | Plattformrollen von Servicekonten | ROLLEN §8p PE6 | Im Test |
| 34 | P3 | vor dem Echtbetrieb | Kein Umschalten am Befehl vorbei | ROLLEN §8p PE2 | Im Test |
| 35 | P3 | vor dem Echtbetrieb | Nachweis der Bestätigungen | ROLLEN §8p PE8 | Im Test |
| 36 | P3 | vor dem Echtbetrieb | Dauer von Ruhen, Karenz und Aufbewahrung | ROLLEN §8p PE8; bestätigt 02.01.2027 (#22, Frage 35) | Offen |
| 37 | P4 | blockierend | Abweichungen in `time`: zweiter Weg, zwei Personen, Ausnahme ZF5 | ANMELDUNG §6a | 🟢 Erledigt |
| 38 | P4 | vor dem Echtbetrieb | Zugänge mit `BYPASSRLS` je Zweck getrennt | DB B5, PRUEFAUFTRAG-RLS §3.1 | 🟢 Erledigt |
| 39 | P4 | vor dem Echtbetrieb | Frist und Löschung der ID-Zuordnung | CONNECT §5b; Frist bestätigt 02.01.2027 (#22, Frage 32) | Offen |
| 40 | P4 | vor dem Echtbetrieb | Fremdsysteme nur mit Vertrag und Folgenabschätzung | CONNECT §5b, DATENSCHUTZ §3 | 🟢 Erledigt |
| 41 | P4 | vor dem Echtbetrieb | Zusammenführen von Personen umkehrbar, Sperren bleiben | CONNECT §5a; Frist bestätigt 02.01.2027 (#22, Frage 32) | Offen |
| 42 | P4 | vor dem Echtbetrieb | Altbestand in `registry` nach der Übernahme löschen | CONNECT §5c | 🟢 Erledigt |
| 43 | P4 | vor dem Echtbetrieb | Fehlablage in Escola melden und prüfen | Profil «escola-dossier», `checks` | 🟢 Erledigt |
| 44 | P4 | vor dem Echtbetrieb | Liste ohne Klasse begrenzen | Profil «escola-dossier», `checks` | 🟢 Erledigt |
| 45 | P4 | vor dem Echtbetrieb | Suchtext nirgends protokollieren | PLUGINS P10 | 🟢 Erledigt |
| 46 | P4 | Hinweis | Claims von Edulog begrenzen, I4 über OpenID Connect prüfen | IDENT I13 | 🟢 Erledigt |
| 47 | P4 | Hinweis | Restrisiko gestohlener Tokens in die Folgenabschätzung | PRUEFAUFTRAG-DPOP-MTLS §3a | 🟢 Erledigt |
| 48 | P5 | vor dem Echtbetrieb | Begünstigte oder betroffene Person sichtet nie selbst | ROLLEN §8m VM13 | Im Test |
| 49 | P5 | vor dem Echtbetrieb | Bestätigendes und sichtendes Konto im Protokoll | ROLLEN §8m VM14 | Im Test |
| 50 | P5 | vor dem Echtbetrieb | Aussetzen erst nach den Belegen auf test und den Voraussetzungen nach VM16 | ROLLEN §8m VM22 l | Im Test |
| 51 | P6 | blockierend | Werte der Umgebung nur auf der Seite «Umgebungsvariablen» | ADMINSEITEN ADS8 | Im Test |
| 52 | P6 | blockierend | Aufruf der Umgebungsvariablen im Sicherheitsprotokoll, Verlauf verschlüsselt | ADMINSEITEN ADS10 | Im Test |
| 53 | P6 | blockierend | Positivliste, unbekannte Namen gelten als geheim | ADMINSEITEN ADS9 | Im Test |
| 54 | P6 | blockierend | Eigenes Recht, kein stilles Freischalten in der Produktion | ADMINSEITEN ADS11 | Im Test |
| 55 | P6 | blockierend | Öffentliches Schema nur mit freigegebenen Tabellen des Fachs | ADMINSEITEN ADS12 | Im Test |
| 56 | P6 | blockierend | Sichtbarkeit der API-Beschreibung | ADMINSEITEN ADS13, API D4 | Im Test |
| 57 | P6 | blockierend | «Ausprobieren» ohne laufende Sitzung | ADMINSEITEN ADS14, API D4 | Im Test |
| 58 | P6 | vor dem Echtbetrieb | Angaben zur Instanz bei mehreren Organisationen nur für den Betrieb | ADMINSEITEN ADS15 | Im Test |
| 59 | P6 | vor dem Echtbetrieb | «Zugriff je Seite» ohne Personen | ADMINSEITEN ADS16 | Im Test |
| 60 | P6 | vor dem Echtbetrieb | Restrisiko sichtbarer Werte in der Produktion festhalten | ADMINSEITEN §4.3; Folgenabschätzung bzw. Betriebskonzept je Modul | Offen |
| 61 | P6 | Hinweis | Abfrage neuer Versionen bei GitHub ab Werk aus | ADMINSEITEN §4.3 | Im Test |
| 62 | P7 | blockierend | Notfallkonto ohne Facharbeit | ANMELDUNG §2a AU2, AU4; Schwelle für dauerhaften Ausfall in AU4 beschlossen (#507) | Im Test |
| 63 | P7 | blockierend | Ident aus einer Sicherung: BA15 | ANMELDUNG §2a AU5 | Im Test |
| 64 | P7 | blockierend | Prüfung der Umsetzung, Ablehnung bei `unknown` | BESTANDSABGLEICH BA19, BA20. Prüfung erledigt (P8), Befunde in EduKSX-Core #623. Ablehnung bei `unknown` nur für das letzte Konto der Verwaltung (Kachel vom 31.12.2026) | Im Test |
| 65 | P7 | blockierend | Sitzung einer Person ab Werk aus | PLATTFORM §4.2 CP7 | Im Test |
| 66 | P7 | vor dem Echtbetrieb | Obergrenze der Sitzung | PLATTFORM §4.2 CP3 | Im Test |
| 67 | P7 | vor dem Echtbetrieb | Zweck und Frist des Protokolls | PLATTFORM §4.2 CP5 | Im Test |
| 68 | P7 | vor dem Echtbetrieb | Eingabe des fremden Passworts | PLATTFORM §4.2 CP2; Merkblatt | Im Test |
| 69 | P7 | vor dem Echtbetrieb | Herkunft der Rückrufnummer | ANMELDUNG ZF11 | Im Test |
| 70 | P7 | vor dem Echtbetrieb | Treffer im Filter verhindert den Aufruf | CORE 4.3a | Im Test |
| 71 | P7 | vor dem Echtbetrieb | Übergabe nennt die Schule | ROLLEN UE5; Übergabe ohne Schule ausgeschlossen (BESCHLOSSEN, #506) | Im Test |
| 72 | P7 | Hinweis | Folgenabschätzung je Modul | DATENSCHUTZ, Bestätigung zu #299 | 🟢 Erledigt (Dokument, P14) |
| 73 | P9 | blockierend | Einmalcode für besonders schützenswerte Angaben über zweiten Kanal | IDENT UT9 d | Im Test |
| 74 | P9 | blockierend | Einschalten nur mit zweiter Person | IDENT UT9 g | Im Test |
| 75 | P9 | blockierend | Liefernde Stelle: Recht nur in der Registry, nicht über Ident | DB RS12 d | Im Test |
| 76 | P9 | blockierend | Liste zeigt den gelieferten Stand und verrät keine Änderung oder Sperre | DB RS12 b | Im Test |
| 77 | P9 | blockierend | Meldung des Austritts verrät keinen Zugang | IDENT UT12, UT17 | Im Test |
| 78 | P9 | vor dem Echtbetrieb | Zweite Stelle für den Austritt der Leitung | IDENT UT12 | Im Test |
| 79 | P9 | vor dem Echtbetrieb | Neuer Zugang nie als verdeckte Verlängerung | IDENT UT9 h | Im Test |
| 80 | P9 | vor dem Echtbetrieb | Voraussetzungen vor echten Daten | IDENT UT9, DB RS12 g | Im Test |
| 81 | P9 | vor dem Echtbetrieb | Elternzugang ohne Brief: alter Code, Protokoll, Frist | ROLLEN RO21 c | Im Test |
| 82 | P9 | vor dem Echtbetrieb | Bestätigte Adresse bestimmt; Liste der sichtbaren Angaben durch den Entscheid vom 31.12.2026 überholt, ersetzt durch 90 bis 93 | ROLLEN RO21 c | Im Test |
| 83 | P9 | vor dem Echtbetrieb | Export: eigenes Recht, heikle Felder nur nach Wahl | DB RS12 e | Im Test |
| 84 | P9 | vor dem Echtbetrieb | Protokoll lässt betroffene Kinder bestimmen | DB RS12 f | Im Test |
| 85 | P9 | vor dem Echtbetrieb | Ende der Liste bei der übernehmenden Schule | DB RS12 a | Im Test |
| 86 | P9 | Hinweis | Organisationsliste begrenzt, Zustimmung widerrufbar | IDENT UT17 | Im Test |
| 87 | P9 | Hinweis | Core-Konzept R13, E43, E44, E71, E103 nachführen | EduKSX-Core #630 | 🟢 Erledigt (EduKSX-Core #630, 0.17.0) |
| 88 | P9 | Hinweis | DATENSCHUTZ nachführen | DATENSCHUTZ | 🟢 Erledigt (Dokument, P14) |
| 89 | P10 | blockierend | Wunsch und Adresse nie über dasselbe Postfach | ROLLEN RO21 c | Im Test |
| 90 | P10 | blockierend | Keine besonders schützenswerten Angaben im Elternzugang | ROLLEN RO21 c | Im Test |
| 91 | P10 | blockierend | Geteiltes Postfach und Schutzvermerke schliessen den Weg aus | ROLLEN RO21 c | Im Test |
| 92 | P10 | vor dem Echtbetrieb | Gesuche gelten erst nach Bestätigung durch die Schule (Ausnahmen: Nein zu Bildern, 186; Kontaktfreigabe und Termine, 188 und 189) | ROLLEN RO21 c | Im Test |
| 93 | P10 | vor dem Echtbetrieb | Zuteilung nur im Zeitfenster, E-Mails ohne Angaben | ROLLEN RO21 c | Im Test |
| 94 | P10 | vor dem Echtbetrieb | Information vor dem Umstellen | ROLLEN RO21 c | Im Test |
| 95 | P10 | vor dem Echtbetrieb | Volle Sicht erst nach Anpassung der Registry | ROLLEN RO21 c; EduKSX-Registry #1046 | Offen |
| 96 | P10 | Hinweis | SMS als freiwilliger zweiter Kanal | ROLLEN RO21 c | Im Test |
| 97 | P11 | blockierend | Rückweg ohne Zweitkonto | ANMELDUNG §2a AU4 | Im Test |
| 98 | P11 | blockierend | Rückweg auf `local` bei Organisationen von Ident nur nach AU4 | ANMELDUNG §2 Schritt 5 | Im Test |
| 99 | P11 | vor dem Echtbetrieb | Übrige Organisationen derselben Installation unberührt | ANMELDUNG §2a AU4 | Im Test |
| 100 | P11 | vor dem Echtbetrieb | Abgleich mit der Personalliste, bis dahin gesperrt | ANMELDUNG §2a AU4 | Im Test |
| 101 | P11 | blockierend | Prüfberichte nicht öffentlich, keine automatischen Issues | API-GUIDELINE C10 Nr. 5 | Im Test |
| 102 | P11 | vor dem Echtbetrieb | Grenzen für den KI-gestützten Testlauf | API-GUIDELINE C10 Nr. 5 | Im Test |
| 103 | P11 | blockierend | Datenklasse des Portals benannt | MODULE-UEBERSICHT §3 | 🟢 Erledigt (Dokument, P14) |
| 104 | P11 | vor dem Echtbetrieb | Portal: echte Daten erst nach Rechtsgrundlage und Folgenabschätzung | MODULE-UEBERSICHT §3 | Offen |
| 105 | P11 | vor dem Echtbetrieb | Portal: Frist je Datenart, Löschen nach der Übernahme | MODULE-UEBERSICHT §3; #22 | Offen |
| 106 | P11 | vor dem Echtbetrieb | Ident weist Übergaben ohne Schule ab | ROLLEN UE5; EduKSX-Core #633, EduKSX-Ident #246 | Im Test |
| 107 | P11 | Hinweis | Erneute Bestätigung mit frischem Faktor | DESIGN DS43 | Im Test |
| 108 | P11 | vor dem Echtbetrieb | Bedingungen für das Lesen in die Zwischenablage | entfällt nach dem Entscheid zu #278, ersetzt durch 110 bis 117 | 🟢 Erledigt |
| 109 | P11 | Hinweis | Auflagen und Zugriffskonzept nachführen | DATENSCHUTZ §3 | Im Test |
| 110 | P11 | blockierend | 1Password-Abgleich, Nur eine Richtung, Quelle bleibt das Geheimnis-Repo | MarKusSX-Operation #449 | Offen |
| 111 | P11 | blockierend | 1Password-Abgleich, Ausnahmen vom Abgleich | MarKusSX-Operation #449 | Offen |
| 112 | P11 | blockierend | 1Password-Abgleich, Positivliste | MarKusSX-Operation #449 | Offen |
| 113 | P11 | blockierend | 1Password-Abgleich, Nur von Hand am Arbeitsplatz | MarKusSX-Operation #449 | Offen |
| 114 | P11 | blockierend | 1Password-Abgleich, Kein Zugang für KI-Agenten | MarKusSX-Operation #449 | Offen |
| 115 | P11 | vor dem Echtbetrieb | 1Password-Abgleich, Eigene Tresore, namentlich Berechtigte | MarKusSX-Operation #449 | Offen |
| 116 | P11 | vor dem Echtbetrieb | 1Password-Abgleich, Erneuern und Löschen | MarKusSX-Operation #449 | Offen |
| 117 | P11 | vor dem Echtbetrieb | 1Password-Abgleich, Bewertung des Anbieters vor prod | MarKusSX-Operation #449 | Offen |
| 118 | P12 | blockierend | Verknüpfte Konten vor dem Notausgang sperren | ANMELDUNG §2a AU4 | Im Test |
| 119 | P12 | blockierend | Anmeldeweg, Rechte und Rückkehr geregelt | ANMELDUNG §2a AU4 | Im Test |
| 120 | P12 | vor dem Echtbetrieb | Schulen informieren, verantwortliche Stelle im Steckbrief | ANMELDUNG §2a AU4 | Im Test |
| 121 | P12 | Hinweis | Keine Einzelheiten zu test öffentlich | IDENT GS13 | 🟢 Erledigt (Dokument, P14) |
| 122 | P12 | vor dem Echtbetrieb | Antwortzeit, Lernende, befristetes Restrisiko | IDENT GS13 | Im Test |
| 123 | P12 | vor dem Echtbetrieb | Bedingungen für die Prüfstelle | PRUEFAUFTRAG-SICHERHEITSTEST §2 | 🟢 Erledigt (Dokument, P14) |
| 124 | P12 | Hinweis | Befunde im Glossary sofort beheben | PRUEFAUFTRAG-SICHERHEITSTEST §3 | 🟢 Erledigt (Dokument, P14) |
| 125 | P12 | vor dem Echtbetrieb | Frage zu gesperrten und ruhenden Konten | PRUEFAUFTRAG-DATENSCHUTZ Frage 35 | 🟢 Erledigt (Dokument, P14) |
| 126 | P12 | Hinweis | Unterlagen ergänzt, doppelte Nummer bereinigt | PRUEFAUFTRAG-DATENSCHUTZ | 🟢 Erledigt (Dokument, P14) |
| 127 | P12 | Hinweis | Dringende Fragen ergänzt | PRUEFAUFTRAG-DATENSCHUTZ §3 | 🟢 Erledigt (Dokument, P14) |
| 128 | P13 | blockierend | Offenen Teil bei Ident sichtbar lassen | ANMELDUNG FA8 | 🟢 Erledigt (Dokument, P14) |
| 129 | P13 | vor dem Echtbetrieb | Traces und `failed_jobs` regeln | PROTOKOLLIERUNG §6 | Im Test |
| 130 | P13 | vor dem Echtbetrieb | Zugangscode erst produktiv, wenn das Modul den zweiten Schritt hat | ROLLEN RO21 b | Im Test |
| 131 | P13 | Hinweis | Zählregel vollständig nennen | ROLLEN RO21 b | 🟢 Erledigt (Dokument, P14) |
| 132 | P13 | Hinweis | Offenes Feld im Steckbrief nennen | MODULVORLAGE MV5 | 🟢 Erledigt (Dokument, P14) |
| 133 | P13 | Hinweis | Ausnahme für Auflagen zu Dokumenten | QUALITAET, Statusregel | 🟢 Erledigt (Dokument, P14) |
| 134 | P15 | blockierend (vor dem Bau) | Auskunft mit besonderen Daten nur zu zweit | ADMINSEITEN E4-3 | Im Test |
| 135 | P15 | vor dem Echtbetrieb | Übergabe der Auskunft und Identität | ADMINSEITEN E4-1 | Im Test |
| 136 | P15 | vor dem Echtbetrieb | Wiederholen nur nach Prüfung, Löschaufträge nie verwerfen | ADMINSEITEN E3-7 | Im Test |
| 137 | P15 | vor dem Echtbetrieb | Verfallene Anträge löschen | ADMINSEITEN E2-3 | Im Test |
| 138 | P15 | Hinweis | Kleine Zahlen nicht aus Summen berechenbar | ADMINSEITEN E4-10 | Im Test |
| 139 | P15 | Hinweis | Frist des Mailprotokolls (90 Tage, bestätigt 02.01.2027, #22, Frage 36) | ADMINSEITEN E3-3 | Im Test |
| 140 | P15 | vor dem Echtbetrieb | Folgenabschätzung vor dem Einschalten | LEITFADEN-PASSKEY §7 | Im Test |
| 141 | P15 | Hinweis | Einrichtung Lernender mit Passwort | LEITFADEN-PASSKEY §4 | Im Test |
| 142 | P15 | vor dem Echtbetrieb | Offene Rechtsfragen in den Tabellen nennen | DATENSCHUTZ §1, §2, §4, §5 | Im Test |
| 143 | P15 | vor dem Echtbetrieb | Anbieter der KI-Aufrufe offen | DATENSCHUTZ §4 | Im Test |
| 144 | P15 | vor dem Echtbetrieb | Name und Adresse beim Anlegen nennen | DATENSCHUTZ §1 | Im Test |
| 145 | P15 | vor dem Echtbetrieb | Lücken nicht öffentlich aufzählen | KI-WERKZEUGE §3.2, §4 | Im Test |
| 146 | P16 | Hinweis | Testmail: fester Text, Zahl begrenzt, Hinweis auf der Seite | ADMINSEITEN E3-4 | Im Test |
| 147 | P16 | vor dem Echtbetrieb | Bedingungen für das Zurücksetzen durch die Lehrperson | ANMELDUNG PL-O4 | Im Test |
| 148 | P16 | vor dem Echtbetrieb | Fristbeginn der Information an die Schule | ANMELDUNG NK4, PP16 | Im Test |
| 149 | P16 | vor dem Echtbetrieb | Offene Punkte des Notzugangs nennen | DATENSCHUTZ (PP16) | Im Test |
| 150 | P16 | vor dem Echtbetrieb | Restrisiken entscheidet je Einsatz das öffentliche Organ | DATENSCHUTZ | Im Test |
| 151 | P16 | vor dem Echtbetrieb | Zweiter Faktor bei Ausnahme bleibt offen | DATENSCHUTZ (PM4) | Im Test |
| 152 | P16 | Hinweis | Inhalt der Datenschutzerklärung prüfen | DATENSCHUTZ §6 | Im Test |
| 153 | P16 | Hinweis | Einsicht in Zugriffsprotokolle nur Betrieb | PLATTFORM CP5 | Im Test |
| 154 | P17 | vor dem Merge | Vier Angaben zu Ident nicht besser darstellen als belegt (Merkmal je Anwendung, Organisationen im Token, Löschregister, Lernende) | ANMELDUNG PD6, OA7; IDENT IA9; BESTANDSABGLEICH; ROLLEN GR7 | 🟢 Erledigt (Dokument, #524) |
| 155 | P17 | vor dem Echtbetrieb | Zweite Person beim Halt in Ident technisch durchsetzen; Grundlage klären | ROLLEN HI11, RO11 | Offen |
| 156 | P17 | vor dem Echtbetrieb | Stand der Passkey-Pflicht für die Schule anzeigen | ANMELDUNG PD4, PD5 (EduKSX-Ident #262) | Offen |
| 157 | P17 | Hinweis | Auslöser liegen vor den echten Daten bzw. vor dem ersten Vertrag | PLATTFORM CP7, ANMELDUNG PL12, DATENSCHUTZ-ZH, ROLLEN PP12, IDENT §3b | 🟢 Erledigt (Dokument, #524) |
| 158 | P17 | Hinweis | Offene Teilfragen im Status nennen («ZU PRÜFEN») | ANMELDUNG, IDENT, ROLLEN | 🟢 Erledigt (Dokument, #524) |
| 159 | P18 | blockierend (vor dem Bau) | Neue Adresse nur mit frischem Faktor, Wartefrist für die Wiederherstellung, Nachricht an die bisherige | ANMELDUNG FA9 | Im Test |
| 160 | P18 | blockierend (vor dem Bau) | Herkunft je Angabe und Merkmal in die abschliessende Liste; nur Konten mit Angaben aus Ident | ANMELDUNG FA9, ROLLEN GR6 | Im Test |
| 161 | P18 | blockierend (vor dem Bau) | Gemeinsam benutzte Geräte: fremdes Subjekt verwerfen, keine Werte zeigen | ANMELDUNG FA9 | Im Test |
| 162 | P18 | blockierend (vor dem Bau) | Angaben in der Sitzung: Ende und Ausnahme zu VK13 | ANMELDUNG FA9, VK13 | Im Test |
| 163 | P18 | vor dem Echtbetrieb | Merkmal endet auch ohne Adresse und nach höchstens drei Versuchen | ANMELDUNG FA9 | Im Test |
| 164 | P18 | vor dem Echtbetrieb | Entfallene Adresse nicht mehr für die Wiederherstellung nutzen | ANMELDUNG FA9 | Im Test |
| 165 | P18 | vor dem Echtbetrieb | Alter Name in `actor_label` und Sicherungen; GR11, Ruhen und Module ohne Adresse | ANMELDUNG FA9 | Im Test |
| 166 | P18 | vor dem Echtbetrieb | Fehlende Meldung gedeckter Angaben erkennt der Konformitätstest nicht | DB-GUIDELINE AS2, AS6 | 🟢 Erledigt (Dokument, #520) |
| 167 | P18 | vor dem Echtbetrieb | Protokoll des Entscheids über die Herausgabe fehlt | DB-GUIDELINE AS4 (EduKSX-Core #681) | Offen |
| 168 | P18 | vor dem Echtbetrieb | Papierkorb: Löschlauf ab Werk aus, Löschregister im Modul, Frist durch den Betrieb | DB-GUIDELINE B3 | 🟢 Erledigt (Dokument, #520) |
| 169 | P19 | vor dem Echtbetrieb | Zeitpunkt der Übernahme einer Adresse in die abschliessende Liste; Wiederherstellung während der Wartefrist | ANMELDUNG FA9, ROLLEN GR6 | Im Test |
| 170 | P19 | vor dem Echtbetrieb | Austritt: auch offene Vorschläge, Übergaben und Einlösecodes beenden, `DELETE` wiederholen | IDENT IA17 | Im Test |
| 171 | P19 | vor dem Echtbetrieb | Bindung in Fall A ohne Liste, Wirkung eines Widerrufs, gesperrte Organisationen | IDENT IA17 | Im Test |
| 172 | P19 | vor dem Echtbetrieb | Protokoll der Abrufe: Zweck, Frist, abgewiesene Abrufe | IDENT IA17; Frist bestätigt 02.01.2027 (#22, Frage 4) | Im Test |
| 173 | P19 | Hinweis | Ausfall beim Ändern schwächt die Bindung nicht; Liste nie still kürzen | IDENT IA17 | Im Test |
| 174 | P20 | vor dem Merge | Wiederherstellen nur durch die Administration und nur, was sie ansehen darf | ADMINSEITEN E4-8, DB B3, API B4 | Im Test |
| 175 | P20 | vor dem Merge | Auskunft durch die Administration nie ablegen, Abgrenzung zur Selbstauskunft | ADMINSEITEN E4-4, API C9 | Im Test |
| 176 | P20 | vor dem Echtbetrieb | Rollenanträge: Löschung des Grunds und entschiedener Anträge | ADMINSEITEN E2-2 | Im Test |
| 177 | P20 | vor dem Echtbetrieb | Ältestes Datum in der Löschvorschau darf auf keine Person weisen | ADMINSEITEN E4-9 | Im Test |
| 178 | P20 | vor dem Echtbetrieb | Sperre ohne Nachweis gilt auch für Route und API | ADMINSEITEN E4-5 | Im Test |
| 179 | P20 | Hinweis | Mailprotokoll in Fristenliste und Prüfauftrag | DATENSCHUTZ §2, PRUEFAUFTRAG Frage 36 | 🟢 Erledigt (Dokument) |
| 180 | P21 | vor dem Merge | Druck: Form und Ablage entsprechen dem Gebauten | IDENT UT9 l | Im Test |
| 181 | P21 | vor dem Merge | Druck: Kreis der Personen, die das Blatt bearbeiten; mit Sekretariat entschieden (Kachel 02.01.2027), Restrisiko, bestätigt 02.01.2027 (#22, Frage 37) | IDENT UT9; EduKSX-Registry #1044 | Im Test |
| 182 | P21 | vor dem Echtbetrieb | Druck: Frist für das Papier, Fehldrucke | IDENT UT9; Regel bestätigt 02.01.2027 (#22, Frage 37); die Archivpflicht klärt die Schule (Frage 5) | Im Test |
| 183 | P21 | vor dem Echtbetrieb | Druck gesperrt, bis (d), (g) und (j) umgesetzt sind | IDENT UT9; EduKSX-Registry #1044 | Offen |
| 184 | P21 | vor dem Echtbetrieb | Druck und Sicht: Angaben anderer Lehrpersonen derselben Klasse erlaubt (Kachel 02.01.2027), sonst nicht; bestätigt 02.01.2027 (#22, Frage 37) | IDENT UT9 e, j; EduKSX-Registry #1044 | Im Test |
| 185 | P21 | vor dem Echtbetrieb | Zweck und Rechtsgrundlage der Unterschrift | IDENT UT9 (#22) | Offen |
| 186 | P21 | vor dem Echtbetrieb | Unbestätigtes Ja zu Bildern getrennt führen, Dauer des Nein | ROLLEN RO21 c; EduKSX-Registry #1046 | Offen |
| 187 | P21 | vor dem Echtbetrieb | Erneuern im Portal: Prüfungen wie UT14, Nachweis der Rückfrage, Prüfkennzeichen, Austritt geht vor | IDENT UT17; EduKSX-Ident #244, EduKSX-Registry #1045 | Offen |
| 188 | P22 | vor dem Echtbetrieb | Ende der Kontaktfreigabe: unbestätigte Freigabe verfällt, keine Meldung an die andere Person, Hinweis bei gleicher Adresse | ROLLEN RO21 c; EduKSX-Registry #1046 | Offen |
| 189 | P22 | vor dem Echtbetrieb | Termine und Verzicht: sofort geltende Handlungen abschliessend genannt, Meldung nur an zustellbare Personen, Aufhebung sichtbar | ROLLEN RO21 c; EduKSX-Registry #1046 | Offen |
| 190 | P22 | vor dem Echtbetrieb | Verhalten der Online-Buchung bei geschützten Kontaktangaben | ROLLEN RO21 c; EduKSX-Registry #1046 | Offen |
| 191 | P22 | vor dem Echtbetrieb | Protokoll mit Zugang, Anmeldeweg und Auslöser; Buchung und Aufhebung nur zusammen | ROLLEN RO21 c; EduKSX-Registry #1046 | Offen |
| 192 | P23 | vor dem Echtbetrieb | Digital: Sicht der Lehrperson beim Dienst, keine Kopie, Rückzug beim Ende des Zugangs | IDENT UT9 n bis q; EduKSX-Registry #1044 | Offen |
| 193 | P23 | vor dem Echtbetrieb | Digital: zweiter Faktor vor dem ersten Anzeigen, Abgleich der Person, am Testkonto belegt | IDENT UT9 n bis q; EduKSX-Registry #1044 | Offen |
| 194 | P23 | vor dem Echtbetrieb | Schutzvermerke schliessen den digitalen Weg aus, keine Kontaktangaben anderer sichtbar | IDENT UT9 n bis q; EduKSX-Registry #1044 | Offen |
| 195 | P23 | vor dem Echtbetrieb | Digital: Prüfung der Adressen nachweisbar | IDENT UT9 n bis q; EduKSX-Registry #1044 | Offen |
| 196 | P23 | vor dem Echtbetrieb | Digital: Löschen beim Dienst nach jedem Ende, Laufzeit, Vertrag (#22) | IDENT UT9 n bis q; EduKSX-Registry #1044 | Offen |
| 197 | P23 | vor dem Echtbetrieb | Vor Ort: eigene Ansicht ohne Navigation, Ablauf der Freigabe | IDENT UT9 n bis q; EduKSX-Registry #1044 | Offen |
| 198 | P24 | vor dem Echtbetrieb | Termin nur für die buchende Person, in jeder Ausgabe an Eltern, auch nach Änderung durch die Klassenlehrperson | ROLLEN RO21 d; EduKSX-Registry #1074 | Offen |
| 199 | P24 | vor dem Echtbetrieb | Kein Rückschluss über Verzicht, Meldungen oder Doppelbuchung; Restrisiko in die Folgenabschätzung | ROLLEN RO21 d; EduKSX-Registry #1074 | Offen |
| 200 | P24 | vor dem Echtbetrieb | Angabe «gebucht durch» und «verzichtet durch» mit Zweck und Löschung, Warnung bei der Auskunft | ROLLEN RO21 d; EduKSX-Registry #1074 | Offen |
| 201 | P25 | vor dem Merge | Digitaler Weg: Vertrag, Datenort Schweiz, Rechtswirkung und Folgenabschätzung als Bedingung | IDENT UT9; EduKSX-Registry #1044 | 🟢 Erledigt |
| 202 | P25 | vor dem Merge | Löschgesuch: Einschränkung zuerst aufheben, Wartezeit entfällt, Halt geht vor | BESTANDSABGLEICH | 🟢 Erledigt |
| 203 | P25 | vor dem Merge | Offen gelassenes Konto nur beim letzten Konto der Verwaltung | BESTANDSABGLEICH BA20 | 🟢 Erledigt |
| 204 | P25 | vor dem Merge | Strittige Angabe markieren statt ausblenden überall gleich beschrieben | DB B13 BV1 bis BV7; DATENSCHUTZ §6 | 🟢 Erledigt |
| 205 | P25 | vor dem Merge | Übertritt: Sperren gehen auch den Grunddaten vor | IDENT UT13 | 🟢 Erledigt |
| 206 | P25 | vor dem Merge | «Bestätigt» nur, wo die Antwort die Frage deckt | PRUEFAUFTRAG §5; #544 | 🟢 Erledigt |
| 207 | P25 | vor dem Merge | Eingeschränkte Bearbeitung: offene Teilfragen gesammelt | PRUEFAUFTRAG §5 T16; #544 | 🟢 Erledigt |
| 208 | P25 | vor dem Merge | Verweise auf die Fragen richtiggestellt | DATENSCHUTZ; ROLLEN §8p | 🟢 Erledigt |
| 209 | P25 | vor dem Merge | Beantwortetes nicht mehr als offen geführt | DATENSCHUTZ §2, §3, §6 | 🟢 Erledigt |
| 210 | P25 | vor dem Merge | Unterlagen an Schulen nennen die interne Prüfung, nicht eine Fachperson | Vorlagen; DATENSCHUTZ-ZH §7 | 🟢 Erledigt |
| 211 | P25 | vor dem Echtbetrieb | Angaben vor der Einwilligung gesperrt, Löschung bei Nein oder Widerruf, Nachweis | IDENT UT13; EduKSX-Registry #1081 | Offen |
| 212 | P25 | vor dem Echtbetrieb | Datenort im Vertrag: Sicherungen, Protokolle, Unterauftragnehmer, Fernzugriff | Vorlage Teil A | Im Test |
| 213 | P25 | vor dem Echtbetrieb | Paragrafen gegen die geltende Fassung des IDG prüfen | PRUEFAUFTRAG §5 T17; IDG gelesen, Wortlaut der IDV offen (#234) | In Arbeit |
| 214 | P25 | Hinweis | Löschen der Angabe zur vereinbarten Person | ROLLEN RO21 d; EduKSX-Registry #1074 | Im Test |
| 215 | P25 | Hinweis | Schulen in öffentlichen Unterlagen neutral benennen | PRUEFAUFTRAG; UEBERGABE | 🟢 Erledigt |
| 216 | P25 | Hinweis | Eigene Dienste der Schule (Microsoft, Google): Auslegung bestätigen | API C9; PRUEFAUFTRAG §5 T13; #544 | 🟢 Erledigt |
| 217 | P26 | vor dem Merge | Zugang ohne Konto: Ausnahme für die AHV-Nummer ausdrücklich festhalten | IDENT UT9 | 🟢 Erledigt |
| 218 | P26 | vor dem Merge | Elternzugang: AHV-Nummer auf keinem Weg sichtbar | DATENSCHUTZ-ZH AH4 | 🟢 Erledigt |
| 219 | P26 | vor dem Merge | Kontrolle der Nummer auch bei digitaler Unterschrift möglich | DATENSCHUTZ-ZH AH8 | 🟢 Erledigt |
| 220 | P26 | vor dem Merge | Alte Regeln zum Nichtanzeigen ablösen | DB SE1, RS10, RS11 | 🟢 Erledigt |
| 221 | P26 | vor dem Merge | Periodische Prüfung durch die Zentrale Ausgleichsstelle zulassen | DATENSCHUTZ-ZH AH5, AH6 | 🟢 Erledigt |
| 222 | P26 | vor dem Merge | Gesperrte Nummer: Nachtrag überschreibt nicht und verrät nichts | DATENSCHUTZ-ZH AH4 | 🟢 Erledigt |
| 223 | P26 | vor dem Merge | Listen und gespeicherte Kopien: Nummer nur für das Sekretariat | DB RS10, RS12; DATENSCHUTZ-ZH AH7 | 🟢 Erledigt |
| 224 | P26 | vor dem Echtbetrieb | Schule legt das Vorgehen bei Missbrauch fest | DATENSCHUTZ-ZH AH10; EduKSX-Registry #1081 | Offen |
| 225 | P26 | vor dem Echtbetrieb | Löschen von Blättern, Kopien, Exportdateien und Sicherungen | DATENSCHUTZ-ZH AH9; EduKSX-Registry #1081 | Offen |
| 226 | P26 | Hinweis | Status der angepassten Regeln in der DB-Guideline | DB RS10, RS11 | 🟢 Erledigt |
| 227 | P26 | Hinweis | Restrisiko in der Folgenabschätzung festhalten | DATENSCHUTZ-ZH §6b; EduKSX-Registry #1081 | Offen |
| 228 | P26 | vor dem Echtbetrieb | AHV-Nummer beim Unterschriftsdienst nur mit Vertrag, Datenort Schweiz, Folgenabschätzung, zweitem Faktor und Löschung (nach der Prüfung ergänzt) | DATENSCHUTZ-ZH AH8; EduKSX-Registry #1081 | Offen |
| 229 | P27 | vor dem Merge | Weitere Angaben auf getrenntem Blatt, Notwendiges auch ohne Unterschrift | IDENT UT13 | 🟢 Erledigt |
| 230 | P27 | vor dem Merge | Vorbehalt der Sperre auch für Fördermassnahmen | IDENT UT13 | 🟢 Erledigt |
| 231 | P27 | vor dem Merge | «Notwendig» als genehmigte Liste ohne Diagnosen | IDENT UT13 | 🟢 Erledigt |
| 232 | P27 | vor dem Merge | Kreis, Zeitpunkt und Löschen bei «nicht eintretend» | IDENT UT13 | 🟢 Erledigt |
| 233 | P27 | vor dem Echtbetrieb | Rückseite als eigenes Dokument; Rechte in der Registry danach prüfen | DB RS10; EduKSX-Registry #1081 | Offen |
| 234 | P28 | vor dem Merge | Höchstdauer der Einschränkung: hängiges Verfahren, Archiv, Information | DB B13 EB6 | 🟢 Erledigt |
| 235 | P28 | vor dem Merge | Zurücksetzen im Übertritt: Absender, Link, Code, Prüfung durch den Betrieb | ANMELDUNG PP17 | 🟢 Erledigt |
| 236 | P28 | vor dem Merge | Leseprotokoll bei Zuweisungen zu einem einzelnen Kind | IDENT VS11; EduKSX-Ident #273 | 🟢 Erledigt |
| 237 | P28 | vor dem Merge | Notfallzugriff auf Listen: nur Anzeige, ohne AHV-Nummer und Gesperrtes | DB RS12; EduKSX-Core #735 | 🟢 Erledigt |
| 238 | P28 | vor dem Merge | Eigene Geräte und synchronisierte Passkeys auf der Sekundarstufe II | ANMELDUNG PL3, PL5, PL7 | 🟢 Erledigt |
| 239 | P28 | vor dem Merge | Push-Mitteilungen auf EduKSX-Time begrenzt, «ohne Inhalt» erklärt | PLATTFORM; API C9 | 🟢 Erledigt |
| 240 | P28 | vor dem Merge | Nachricht zum Zweitgespräch: Rekurs, keine Gesundheitsangaben, Information | IDENT UT13 | 🟢 Erledigt |
| 241 | P28 | vor dem Merge | Meldefrist an allen Stellen gleich | ANMELDUNG NK4, PP16; DB B13; Vorlage Teil A | 🟢 Erledigt |
| 242 | P28 | vor dem Merge | Status nennt, was noch zu bauen ist | ROLLEN GR11; ANMELDUNG VK4 | 🟢 Erledigt |
| 243 | P28 | vor dem Merge | Abgeleitetes als solches bezeichnet | PRUEFAUFTRAG §5 | 🟢 Erledigt |
| 244 | P28 | vor dem Merge | Alter Stand in weiteren Dokumenten nachgeführt | DATENSCHUTZ; Leitfaden; UEBERGABE | 🟢 Erledigt |
| 245 | P28 | vor dem Merge | Status der Prüfung der Paragrafen richtig angegeben | PRUEFAUFTRAG §5 T17; Auflage 213 | 🟢 Erledigt |
| 246 | P28 | vor dem Echtbetrieb | Auftrag an den Betrieb: berechtigte Personen, Echtheit, Ausführung zu zweit | ROLLEN VM22 j; EduKSX-Ident #272 | Offen |
| 247 | P28 | vor dem Echtbetrieb | Vertrag regelt Handlungen des Betriebs und eigene Dienste der Schule | Vorlage Teil A | Im Test |
| 248 | P28 | vor dem Echtbetrieb | Leerbare Angaben vor dem ersten echten Eintrag gebaut | DB A7a Regel 10; EduKSX-Ident #272 | Offen |
| 249 | P28 | vor dem Echtbetrieb | Antrag auf einen Halt ohne Konto: Referenz, Benachrichtigung, Frist | ROLLEN HI8; EduKSX-Core #734 | Offen |
| 250 | P28 | vor dem Echtbetrieb | Karte von swisstopo ohne Referrer und Cookies, in Codex erst nach einem Klick | PLATTFORM; EduKSX-UI #500 | Offen |
| 251 | P28 | Hinweis | Name der handelnden Person nur auf Gesuch, Ablehnung begründet | ROLLEN VM14; PROTOKOLLIERUNG §3a | 🟢 Erledigt |
| 252 | P28 | Hinweis | Aussage zum Alter auf Ident und Core begrenzt | ROLLEN GR2 | 🟢 Erledigt |
| 253 | P28 | Hinweis | Restrisiko ohne Einzelheiten beschrieben | ANMELDUNG PP17 | 🟢 Erledigt |
| 254 | P29 | vor dem Merge | Unterschrift einer Lehrperson genügt: erst nach der Antwort als entschieden führen | IDENT UT9 | 🟢 Erledigt |
| 255 | P29 | vor dem Merge | Bezeichnung gilt nur für die Unterschrift vor Ort | IDENT UT9; EduKSX-Registry #1099 | 🟢 Erledigt |
| 256 | P29 | vor dem Merge | Papierweg ohne Hinweis auf den Schutz | IDENT UT9 q | 🟢 Erledigt |
| 257 | P29 | vor dem Echtbetrieb | Änderungen während des Ablaufs: Prüfung beim Öffnen und Übernehmen, Wechsel, eine Unterschrift je Kind | IDENT UT9; EduKSX-Registry #1044 | Offen |
| 258 | P29 | vor dem Merge | Eintrag in DATENSCHUTZ.md nachgeführt | DATENSCHUTZ | 🟢 Erledigt |

Schwere: blockierend (vor dem Merge), vor dem Echtbetrieb, Hinweis. Nummern werden nicht neu vergeben.
