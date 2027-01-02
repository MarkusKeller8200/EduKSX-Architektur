# Changelog – EduKSX-Architektur

Format angelehnt an [Keep a Changelog](https://keepachangelog.com/de/), Versionen nach
[Semantic Versioning](https://semver.org/lang/de/) (MAJOR.MINOR.PATCH). Neue Einträge kommen laufend unter
**Unveröffentlicht**; `python3 .github/blueprint/release.py set X.Y.Z --commit` macht daraus eine Version.

## [Unveröffentlicht]

### Geändert

- KONZEPT-PLATTFORM: Karte von swisstopo auch zum Anzeigen von Orten der Schule, für alle und erst nach einem Klick (beschlossen, #548).
- KONZEPT-IDENT UT9: Beilage vor Ort unterschreiben im Team-Teaching, bei geschützten Kontakten nur Papier (beschlossen, EduKSX-Registry #1044).
- Datenschutz: 18 Teilfragen T1 bis T18 beantwortet und in ANMELDUNG, ROLLEN, IDENT, DB-GUIDELINE, PROTOKOLLIERUNG, PLATTFORM, DATENSICHERUNG, API-GUIDELINE und DATENSCHUTZ-ZH eingetragen (beschlossen, #544).
- KONZEPT-IDENT UT13: Nachricht der Klassenlehrperson zum Zweitgespräch nur fürs Verfahren sichtbar, danach gelöscht (beschlossen); Ja nur von Personen mit elterlicher Sorge (Präzisierung aus dem Bau, EduKSX-Registry #1081).

## [0.13.0] – 2027-01-02

### In Kürze

Diese Version klärt den Datenschutz, bevor echte Daten in die Plattform kommen. Echte Personendaten liegen nur noch in der Schweiz. Für die AHV-Nummer gilt eine einzige Regel in allen Modulen: Nur die Registry führt sie. Beim Übertritt erhält die neue Schule die Grunddaten und die notwendigen Fördermassnahmen. Alles andere erhält sie nur, wenn die Eltern Ja sagen. Ist eine Angabe umstritten, wird sie markiert. Ändert sich ein Name oder eine Adresse, übernimmt das Modul dies bei der nächsten Anmeldung. Die Module bauen diese Regeln nun ein.

### Hinzugefügt

- KONZEPT-ANMELDUNG FA9: geänderte Namen und Adressen aus Ident nachführen (beschlossen, #527).
- KONZEPT-IDENT IA17 und Schema `v2/transition-organizations`: Liste der wählbaren Schulgemeinden im Übertritt (beschlossen, #532).
- KONZEPT-DESIGN DS44: Passkey-Ablauf im Browser und Liste der Passkeys kommen aus `@eduksx/ui`, Verweis in KONZEPT-ANMELDUNG §3a (beschlossen, #534).

### Geändert

- Konzepte nach EduKSX-Core 0.23.0 nachgeführt: ANMELDUNG §3 und ZF8, STACK §6, CORE §4.3, DB-GUIDELINE RS12 (#549).
- KONZEPT-IDENT UT13: Nein während eines Rekurses sperrt sofort und löscht danach; nur die Erziehungsberechtigten entscheiden (beschlossen, EduKSX-Registry #1081).
- KONZEPT-DATENSCHUTZ-ZH §4: Information der Schulen bei einer längeren Störung durch einen Angriff (beschlossen, MarKusSX-Operation #519).
- KONZEPT-IDENT UT13: Umfang der Grunddaten ergänzt, Einwilligung in einem eigenen Feld «Ja oder Nein» (beschlossen, EduKSX-Registry #1081).
- Konzepte nach EduKSX-Core 0.22.0 nachgeführt: API-GUIDELINE B3 und D5, ROLLEN PP11, ANMELDUNG NK4 und ZF8 (#543).
- KONZEPT-API-GUIDELINE C9: Echte Personendaten der Module liegen nur noch in der Schweiz, nicht mehr wahlweise in der EU (beschlossen, #22).
- KONZEPT-DATENSCHUTZ-ZH §4 und Vorlage Auftragsbearbeitung: Zugriff mit dem Schlüssel nur mit Einwilligung der Schule, Risikobeurteilung durch die Schule, Daten unter Berufsgeheimnis ausgeschlossen; Umleitung über Cloudflare bei einem Angriff nur für Seiten ohne Personendaten (beschlossen, #22).
- KONZEPT-ROLLEN §7: Der Zugriff der Eltern endet mit 18; vorher kann die Schule einzelne Angaben sperren (beschlossen, #22).
- KONZEPT-DB-GUIDELINE B13: Strittige Angaben werden nur noch markiert; ausgeblendet wird, wenn eine Person die Verwendung ihrer Daten insgesamt bestreitet (beschlossen, #22).
- KONZEPT-DATENSCHUTZ-ZH §3a und Vorlage Teil E: Klausel zum Halt auf Sicherheitsprotokollen beschlossen; Lesen des Plattformprotokolls im Vertrag geregelt (#22).
- KONZEPT-IDENT UT13: Beim Übertritt erhält die neue Schule ohne Einwilligung der Eltern nur die Grunddaten samt Nationalität und Erstsprache sowie die notwendigen Fördermassnahmen (beschlossen, #22).
- KONZEPT-DATENSCHUTZ-ZH §6b: eine Regel zur AHV-Nummer für alle Module; DB-GUIDELINE, CONNECT und IDENT verweisen darauf (beschlossen, #22).
- KONZEPT-CONNECT: 90 Tage für beendete Zuordnungen, unbestätigte Vorschläge und das Rückgängigmachen (beschlossen, #22).
- KONZEPT-ANMELDUNG RG11: Selbstregistrierung erst mit benannter Grundlage der Schule (beschlossen, #22).
- Vermerke «ZU PRÜFEN (#22)» in allen Konzepten aufgelöst; Teilfragen ohne Antwort stehen im Prüfauftrag §5 (#544).
- KONZEPT-DATENSCHUTZ-ZH §7: Die Datenschutzregeln prüft Projektverantwortliche:r abschliessend, eine externe Fachperson ist keine Voraussetzung mehr; Restrisiko festgehalten (beschlossen, #22).
- KONZEPT-DESIGN DS44 und KONZEPT-ANMELDUNG §3a: Stand nach EduKSX-UI 0.20.0, Übernahme in den Modulen offen (#534).
- KONZEPT-IDENT UT17: Zugänge ohne Bindung erneuert die Schule im Portal von Ident, die Registry erinnert (beschlossen, #536).
- KONZEPT-ROLLEN RO21 c: Ein Nein zu Bildern gilt ohne Brief sofort, ein Ja erst nach Bestätigung (beschlossen, EduKSX-Registry #1046).
- KONZEPT-ROLLEN RO21 c: Was ohne Brief sofort gilt, ergänzt um Ende der Kontaktfreigabe und Gesprächstermine; Sperre der Online-Buchung bei geschützten Kontaktangaben (beschlossen, #538).
- KONZEPT-ROLLEN RO21 d: Bei geschützten Kontaktangaben erfährt nur die buchende Person vom online gebuchten Termin (beschlossen, EduKSX-Registry #1074).
- KONZEPT-ROLLEN RO21 d: Dieselbe Regel gilt für das Datum des Standortgesprächs (beschlossen).
- KONZEPT-IDENT UT9 n bis q: Digitale Unterschrift und Unterschrift vor Ort der Rückseite im Zugang ohne Konto, unter Bedingungen (beschlossen, #538).
- KONZEPT-IDENT UT9: Abgebende Lehrpersonen ohne Konto dürfen die Rückseite drucken und sehen die Angaben der Lehrpersonen derselben Klasse, unter
  Bedingungen (beschlossen, EduKSX-Registry #1044).
- Stand von Papierkorb, Auskunft und Ausnahmen im Protokoll nach EduKSX-Core 0.21.0 nachgeführt (#520, #518).
- KONZEPT-ADMINSEITEN §4.3: sieben Regeln zu Rollenanträgen, Mailprotokoll, Auskunft, Archiv, Papierkorb und Löschvorschau beschlossen. Wiederherstellen
  aus dem Papierkorb darf nur die Administration.
- KONZEPT-DB-GUIDELINE B3: Die Frist des Papierkorbs ändert nur der Betrieb (beschlossen, #520).

## [0.12.0] – 2027-01-01

### In Kürze

Diese Version räumt auf. Alle Konzepte zeigen jetzt, was schon gebaut ist und was noch fehlt. Offene Punkte nennen eine Aufgabe oder den Anlass, der sie startet. Mehrere Fragen sind entschieden: Unbeantwortete Anträge auf Rollen verfallen nach 30 Tagen. Auskunft mit besonders heiklen Angaben geben immer zwei Personen frei. Vergisst ein Kind sein Passwort, kann die Lehrperson das Zurücksetzen am Gerät freigeben, wenn die Schule das einschaltet. Für Schulen gibt es einen Entwurf für einen Leitfaden zum Anmelden mit Passkey. Es sind Regeln und Beschreibungen; gebaut wird in den einzelnen Modulen.

### Hinzugefügt

- PRUEFAUFTRAG-SICHERHEITSTEST: Umfang, Bedingungen und Text für die Anfrage (beschlossen, #285).
- PRUEFAUFTRAG-DATENSCHUTZ: 14 weitere Fragen, Reihenfolge und Text für die Anfrage (#22, #461).
- KONZEPT-MODULVORLAGE §2: Schritte für Dependabot, Core-Liste und Anschluss an Ident (#515).
- KONZEPT-IDENT GS13: Anmeldung mit Passkey ohne Eingabe eines Namens (beschlossen, Erprobung offen, #353).
- Vorlage LEITFADEN-PASSKEY-EINFUEHRUNG für Schulen (Entwurf, #522).
- KONZEPT-ADMINSEITEN §4.3: Regeln für die Etappen 2 bis 4 (#522).

### Geändert

- 17 Entscheide eingetragen, unter anderem Rollenanträge (30 Tage), Auskunft, Notfallkonto, Notzugang, Restrisiken und Passwort jüngerer Lernender (beschlossen, #523).
- KONZEPT-ANMELDUNG AU4: Notausgang für Module ohne Rückweg (beschlossen, #513).
- KONZEPT-API-GUIDELINE C10 Nr. 3: Glossary im externen Test (beschlossen, #285).
- KONZEPT-PLATTFORM 7.4 und KONZEPT-IDENT I2: Dependabot statt Renovate für die Images im Betrieb (beschlossen, #515).
- Konzepte: rund 450 Statusangaben mit Beleg an den gebauten Stand angeglichen; Statusregel in KONZEPT-QUALITAET (#521).
- KONZEPT-PROTOKOLLIERUNG PR6: Text von Ausnahmen weglassen, nur im befristeten Debug (beschlossen, #518).
- KONZEPT-IDENT UT9, KONZEPT-ROLLEN RO21, KONZEPT-CORE 4.3a: Stand von EduKSX-Core 0.20.0 (#519).
- DATENSCHUTZ §1 bis §6, STAND-DER-UMSETZUNG und die Angriffswege in KONZEPT-KI-WERKZEUGE auf dem Stand vom 01.01.2027; 72 Auflagen nachgeprüft (#522).
- Übergabe und Projektstand: ältere Nachträge im Archiv (#521).
- Konzepte: rund 320 Statusangaben angeglichen, vor allem mit EduKSX-Ident; jeder offene Punkt nennt ein Issue oder einen Auslöser (#524).

## [0.11.0] – 2027-01-01

### In Kürze

Diese Version regelt vor allem den Übertritt von der Primarschule in die Sekundarschule. Lehrpersonen ohne eigenes Konto dürfen besonders heikle Angaben nur unter strengen Bedingungen melden. Die Primarschule sieht ihre Liste so, wie sie geliefert wurde. Eltern erhalten auf Wunsch auch ohne Brief einen Zugang. Fällt die zentrale Anmeldung länger als fünf Arbeitstage aus, entscheidet jede Schulleitung selbst über den Weg zurück. Alle Module mit Angaben zu Personen werden künftig auf Angriffe getestet. Neu im Verzeichnis steht das Modul für Budget und Kosten. Es sind Regeln und Beschreibungen; gebaut wird in den einzelnen Modulen.

### Hinzugefügt

- KONZEPT-IDENT UT9 (Nachtrag): Ausnahme für besonders schützenswerte Angaben im Zugang ohne Konto (beschlossen, #486).
- KONZEPT-IDENT UT17, Nachtrag zu UT12: Auswahl der abgebenden Organisation, Meldung des Austritts, 90 Tage ohne Bindung (beschlossen, #485).
- KONZEPT-ROLLEN RO21 c: Elternzugang ohne Brief, nur auf Wunsch, mit voller Sicht (beschlossen, #484).
- KONZEPT-DB-GUIDELINE RS12: Listen je Schulgemeinde bis zum Abschluss der Lieferung (beschlossen, #495).
- KONZEPT-ANMELDUNG AU4: ab wann ein Ausfall von Ident dauerhaft ist und wer den Rückweg entscheidet (beschlossen, #507).
- KONZEPT-API-GUIDELINE C10 Nr. 5: Angriffstests je Modul mit Personendaten (beschlossen, #284).
- KONZEPT-DESIGN DS42 und DS43: Ort der Eingabe, Stil Glas, Rückfrage bei «Zurück», erneute Bestätigung (beschlossen, #488, #503).
- Modulregister und Modulübersicht: Finance neu (#478), Portal für Lernende und Lehrpersonen, mit Datenklasse (#480).
- Entscheid: Maschinen-Geheimnisse zusätzlich nach 1Password abgleichen, Umsetzung in MarKusSX-Operation #449 (beschlossen, #278).

### Geändert

- KONZEPT-ROLLEN UE5: keine Übergabe in Modulen ohne Schule beim Konto (beschlossen, #506).
- KONZEPT-API-GUIDELINE D4, KONZEPT-MODULVORLAGE W2: Übergang ohne freigeschaltete Operation (beschlossen, #487).
- KONZEPT-STACK §3 und §4: PHP 8.6 in Staffing und Planner früher (#473).

## [0.10.0] – 2026-12-31

### In Kürze

Diese Version regelt, was gilt, wenn etwas schiefgeht. Fällt die zentrale Anmeldung aus, gibt es keinen zweiten Weg: Gesperrte Personen sollen nicht wieder hineinkommen. Dafür soll sie nach höchstens einer Stunde wieder laufen. Gegen täuschend echte Mails und Anrufe gibt es ein Merkblatt für Schulen. Wer ein besonders geschütztes Konto zurücksetzt, prüft die Bitte zuerst persönlich oder mit einem Rückruf. Neu beschrieben sind auch einheitliche Seiten für die Verwaltung und den Betrieb der Module und ein gemeinsamer Baustein für künstliche Intelligenz, der Angaben zu Personen erkennen und zurückhalten soll. Es sind Regeln und Beschreibungen; gebaut wird in den einzelnen Modulen.

### Hinzugefügt

- KONZEPT-ADMINSEITEN: gemeinsame Seiten für Administration, System und Entwickler aus `eduksx/core`, in vier Etappen (beschlossen, #499), mit den Auflagen 51 bis 61 aus der Datenschutzprüfung P6.
- KONZEPT-CORE C12 und 4.3a: Baustein «KI-Aufrufe» als Zusatz in `eduksx/core`, mit Verweisen in API G3 und KONZEPT-KI-WERKZEUGE §7 (beschlossen, #490).
- KONZEPT-PLATTFORM §4.2: Der interne Connector-Server kennt zusätzlich die Sitzung einer Person, mit Regeln CP1 bis CP7 (beschlossen, Ausgestaltung als Vorschlag, #483).
- KONZEPT-ANMELDUNG ZF11 und Merkblatt für Schulen: Anfragen zum Zurücksetzen geschützter Konten über einen zweiten Kanal prüfen (beschlossen, #287).
- KONZEPT-ANMELDUNG §2a: Verhalten bei Ausfall von Ident, nur Notfallkonten und kein zweiter Anmeldeweg (beschlossen, #281).

### Geändert

- KONZEPT-MODULVORLAGE §4.4a und KONZEPT-BESTANDSABGLEICH BA20 nach `eduksx/core` 0.15.0 nachgeführt (#502).
- KONZEPT-ROLLEN UE5, VM19: keine Modulzuweisung bei der Übergabe in Modulen ohne Schule beim Konto (beschlossen, #496).
- DATENSCHUTZ: Für dieses Repository weiterhin keine DSFA und keine Vorabkontrolle nötig (#299).
- KONZEPT-MODULVORLAGE MV3 nennt das Recht für Empfängeradressen: `mail_recipients.read`. Status der Umsetzung in EduKSX-Core 0.16.0 nachgeführt (KONZEPT-ADMINSEITEN, KONZEPT-ROLLEN GW1 bis GW6, AI3, DT7, DB-E38).
- KONZEPT-API-GUIDELINE D4, API-E16: Swagger UI neben Scalar Pflicht, sobald der Core beide liefert (beschlossen, #499).
- KONZEPT-BESTANDSABGLEICH BA19: Module kennzeichnen Konten, für die ein Austritt nicht zählt (beschlossen, #492).
- KONZEPT-BESTANDSABGLEICH BA20: Absichtlich nicht gesperrte Konten halten den Pflichtlauf nach dem Zurückspielen nicht offen (beschlossen, #493).
- KONZEPT-ROLLEN §8m: Festlegungen zur Rollenvergabe im Modul bestätigt; wer einen Schritt als zweite Person bestätigt hat, darf ihn auch sichten, wer davon begünstigt oder betroffen ist, nie (#482). Module, die beim Konto keine Schule führen, bleiben von der Vergabe im Modul ausgeschlossen (beschlossen, #481).

## [0.9.0] – 2026-12-28

### In Kürze

Diese Version beantwortet Fragen, für die zuerst etwas ausprobiert werden musste. Ein Versuch zeigt: Die Daten verschiedener Schulen lassen sich zusätzlich direkt in der Datenbank trennen. Das wird für zentrale Dienste mit vertraulichen Daten zur Pflicht. Klar ist auch, wie sich Schulen mit Edulog anmelden, wer die Nummer einer Person vergibt und wie die Suche über mehrere Module funktioniert. Die Zeiterfassung hält sich künftig an dieselben Regeln für Konten wie alle anderen Module. Es sind Regeln und Beschreibungen; gebaut wird in den einzelnen Modulen.

### Hinzugefügt

- `poc/rls/`: Prototyp zu Row-Level Security mit PostgreSQL, PgBouncer und Laravel, mit Messwerten (#34).
- `spec/v1/search-result`: einheitliche Antwort der Suche für Plugins (SP28, #52).
- `spec/v1/connector-profile-escola-dossier` 1.1: drei freiwillige Operationen, Fehler `route_missing` und Prüfungen (SP27, #476).
- KONZEPT-CONNECT §5a bis §5c: Herkunft der UUID, ID-Zuordnung, Abgrenzung zu `licence` und IDA, Übernahme aus `registry` (beschlossen, #43).
- KONZEPT-ANMELDUNG §6a: Abweichungen in EduKSX-Time und wann sie wegfallen (beschlossen, #474).
- KONZEPT-IDENT §5.1: kein eigener Testclient, keine DEV-Instanz (beschlossen, #279, #280).
- KONZEPT-MODULVORLAGE §4.4a: Ergebnis des Probe-Moduls (#37).

### Geändert

- `spec/v2/access-assignment`: Beendete Zuweisungen haben nur noch die verkürzte Form mit Zustand und Enddatum (SP26, #470).
- KONZEPT-DB-GUIDELINE B1, B5, DB-E5 (Row-Level Security, beschlossen per Kachel, #34) und E4a (Bedingungen von swisstopo, BFS und Unicode CLDR, #231).
- KONZEPT-API-GUIDELINE C1 und KONZEPT-IDENT I9: DPoP, sobald Ident es anbietet (beschlossen, #35); I13: OpenID Connect mit Edulog (beschlossen, #207). Laufzeit der Tokens überall auf 5 Minuten berichtigt (#195).
- KONZEPT-ANMELDUNG AN19: Gerätesitzung höchstens 12 Monate (Kachel vom 28.12.2026).
- Modulregister: Schlüssel `licence` eigenständig (#43), `orgchart` statt `organization` (#471), beide beschlossen; KONZEPT-ROLLEN nachgeführt (#236).
- Datenmodell `kontakt-kern`: Zuordnung zu Fremdsystemen nach K5, Tabelle für freie Notizen entfernt (#43).
- Stand nachgeführt: PoC von Ident (KONZEPT-IDENT Kapitel 5, #36) und EduKSX-Suite (KONZEPT-SELBSTHOSTING §4.5, #51).

## [0.8.0] – 2026-12-28

### In Kürze

Diese Version beantwortet die offenen Fragen zu Konten und Rechten. Neu ist geregelt, wer ein Konto sperren oder zurücksetzen darf und wann es dafür zwei Personen braucht. Geschützte Angaben wie die AHV-Nummer lassen sich nur einzeln anzeigen, und jede Anzeige wird festgehalten. Klar ist auch, wie der Wechsel zur gemeinsamen Anmeldung «Ident» abläuft und welche Regeln beim Übertritt in eine andere Schule gelten. Es sind Regeln und Beschreibungen; gebaut wird in den einzelnen Modulen.

### Hinzugefügt

- Offene Entscheide von 0.8.0, beschlossen am 28.12.2026 (Kacheln): KONZEPT-ANMELDUNG ZF8 bis ZF10 (Rang der Konten
  beim Sperren und Zurücksetzen, #459) und PP17 (Passkey-Pflicht im Übertritt, #440); KONZEPT-ROLLEN §5 GW1 bis GW6 mit
  KONZEPT-PROTOKOLLIERUNG §3a (geschützte Werte, #461) und §8o SB1 bis SB7 (Befehle auf dem Server, Plattformrollen im
  Manifest, #319); KONZEPT-IDENT IA14 und IA16 (Verweis im Token, beendete Zuweisungen, #318).
- `spec/v2/oidc-claims`: freiwilliges Feld `scopes_by_reference` (SP24, #318). `spec/v1/module-manifest`: freiwillige Felder
  `operator_role` und `grant_ability` (SP25, #319).
- Modulregister und Modulübersicht: `ai` neu, eigene Repos für `staffing` und `sign`, `organization` vorgemerkt (#421).
- KONZEPT-ANMELDUNG AN19 (Gerätesitzung in `time`) und KONZEPT-PLATTFORM 4.2 (Ausnahme für das KI-Gateway in `ai`), beide mit
  Entscheid vom 24.12.2026 (#421); Standort, Web Push und Karte in `time` (#424).
- KONZEPT-ROLLEN §8p PE1 bis PE8 (#468, beschlossen am 28.12.2026): Ende der lokalen Plattformrollen beim Anschluss an Ident.

### Geändert

- Nachträge: KONZEPT-ANMELDUNG PP1, PP10, PM4 (#320), PM7 (#317), VK4 (#449, #349); KONZEPT-ROLLEN MX6 (#349), MX15 und
  DT8 (#337, #349), DT7 (#405), GR11 (#426); KONZEPT-IDENT SL1, SL3 (#452), UT12 (#440), IA4 (#318), EL1, EL6, ZK2 (#412) und
  VS12 b: ausserhalb von test immer zwei Betreiberpersonen für die erste Admin-Person (#412).
- KONZEPT-IDENT §3b: Entscheide vom 23.12.2026 aus dem Bau des Portals nachgeführt (#412); IA15 hält fest, dass der Core ein neues
  Recht zurückhält (#318).
- KONZEPT-ANMELDUNG §3c bis §3e: Stand der Umsetzung je Regel (#320).

## [0.7.0] – 2026-12-27

### In Kürze

Diese Version regelt, wie die EduKSX-Module und die gemeinsame Anmeldung «Ident» zusammenarbeiten: wer welche Rolle erhält, wie Konten verbunden und gesperrt werden und wie der Übertritt in eine andere Schule abläuft. Neu steht auch fest, wie sich Lernende mit Passkey anmelden können und wie wir KI-Werkzeuge sicher einsetzen. Es sind Regeln und Beschreibungen; gebaut wird in den einzelnen Modulen.

### Hinzugefügt

- KONZEPT-DESIGN DS40 (Gerätevorschau, #458) und DS41 (Farben für den Bearbeitungsstand, #464).
- KONZEPT-ANMELDUNG NK4 (#448): Notfallkonto bei gestörtem Sicherheitsprotokoll, fehlender Eintrag von Hand aus der Meldung.
- KONZEPT-IDENT UT16 (beschlossen 25.12.2026, #443 Punkte 3 bis 9): Klärungen zu Fall B des Übertritts (Fristen, neuer Link,
  Adressen und Prüfkennzeichen, Beenden einer einzelnen Zuweisung, Inhalt des Tokens); `redeem_url` und
  `confirmation_url` in `spec/v2/transition-claims` und `transition-assignments`, `expires_at` je Einlösecode.
- KONZEPT-IDENT UT6, IA13 (beschlossen 25.12.2026, #443 Punkt 1): Die Leitung einer abgebenden Schulverwaltung erhält ihre Rolle über
  Ident mit Einlösecode; Geltungsbereich `sending_organization` in `spec/v2/transition-assignments-request` und
  `transition-assignment-list`. UT14 (Punkt 2): Rollen des Übertritts über Ident ohne Rechte mit zweiter Person.
  Berichtigung IA13: Die Übergabe nennt die Funktionsrolle (`function_role`) statt der Modulrolle; `transition` ergänzt Ident.
- KONZEPT-IDENT UT14, IA13 (beschlossen 24.12.2026, #439): Weg der in der Registry bestätigten Zuweisungen im Übertritt zu Ident
  (Übergabe und Bestätigung auf einer Seite von Ident, Einlösecode für Personen anderer Schulgemeinden), fünf neue
  Schemas in `spec/v2`. UT15 (beschlossen, #441): Grenzen für das Schuljahr beim Eröffnen. Berichtigung UT3 und
  KONZEPT-ROLLEN UE3: Module rufen Ident mit dem Dienst-Token der Instanz auf, nicht mit einem Token nach §8i.
- KONZEPT-BESTANDSABGLEICH BA18 (beschlossen 24.12.2026, #436): Eine gültige Zuweisung im Übertritt gilt im Abgleich der Registry
  als `active`, auch ohne Zugehörigkeit, nach ihrem Ende als `removed`; Beschreibung in `spec/v2/account-status` ergänzt.
- KONZEPT-IDENT UT8 (beschlossen per Kachel am 24.12.2026, #432, Anlass EduKSX-Registry #510): Wiederöffnen verlangt einen Grund aus einer festen
  Liste; die Registry schliesst nach 30 Tagen von selbst; dieses Schliessen gilt als spätestes Enddatum neuer Zugänge.
- KONZEPT-IDENT UT12, Nachtrag (entschieden per Kachel am 24.12.2026, #427, «Zuweisung genügt»): Für die Anmeldung an der Registry der
  aufnehmenden Schule genügt die befristete Zuweisung im Übertritt; es entsteht keine Zugehörigkeit. Verweis in
  KONZEPT-ANMELDUNG OA2.
- KONZEPT-IDENT UT8, Nachtrag (beschlossen per Kachel am 24.12.2026, #432, Anlass EduKSX-Registry #510): Wiederöffnen einer abgeschlossenen
  Einschulung gilt nur für Korrekturen in der Registry; in Ident bleibt der Übertritt abgeschlossen.
- KONZEPT-DESIGN DS39 (beschlossen am 24.12.2026, EduKSX-UI #280, #281): Entwicklermodus, der in den Modulen die
  verwendeten UI-Bausteine mit ihrer Kennung zeigt; nur DEV und TEST. KONZEPT-ROLLEN §4: Recht `system.develop`
  (beschlossen per Kachel).
- `spec/v2` (#427, #430, beschlossen per Kachel am 24.12.2026): Schemas `transition-report` und `transition-state` (Meldung zum Übertritt, KONZEPT-IDENT
  IA11), `access-proposals-request` und `access-proposals` (Übergabe lokal geführter Rollen, IA12); eigener
  Geltungsbereich `transition_case` für Fall C (UT7). Festlegungen SP20 und SP21.
- KONZEPT-ROLLEN §8n, RO31 (beschlossen per Kachel am 24.12.2026, #428, Anlass EduKSX-Ident #159): Lokal geführte Rollen eines Moduls gehen als
  Vorschlag von Server zu Server an Ident; nur verknüpfte Konten, nie mehr Rechte als zuvor, Bestätigung je Vorschlag
  durch die Rechteverwaltung. Regeln UE1 bis UE13.
- KONZEPT-IDENT §3d, I19 (#409): Die Registry führt den Übertritt, Ident nur die Zuweisungen. Regeln UT1 bis UT13:
  Angaben an Ident (nur Kennungen und Zustand), Meldung von Server zu Server, Vorschlag und Bestätigung in den Fällen
  A und B, zufällige Kennung im Fall C, Enddatum und Abgleich, Zugang ohne Konto.
- KONZEPT-ROLLEN GR11, Nachtrag #422 (Anlass EduKSX-Registry #481): Zahl und Merkmal der Öffnungen bleiben über das
  Ende der Zuordnung hinaus und werden 12 Monate danach gelöscht; Ausnahme für Konten nur mit einer Funktion für den
  Halt; Ruhetage und Grund zum Behalten am Konto; der Grund «die Schule hatte gesperrt» gilt für jede Sperre von Hand.
- DB-Standard B13 EB6, DB-E38 (#417, Kachel vom 24.12.2026): Bei eingeschränkter Bearbeitung läuft die
  Löschfrist weiter, die Löschung wartet bis zum Ende der Einschränkung, danach gilt eine Nachfrist von 30 Tagen; das
  Datum der Überprüfung wird Pflicht. Prüfauftrag Frage 17 um neun Teilfragen ergänzt.
- Öffentlicher Service der Connectors (#419, Entscheid 23.12.2026): KONZEPT-PLATTFORM §4.2, zwei Einträge im Ausnahmeregister
  (API D8) und REGISTER-MODULE nennen Zweck, Grenzen und Adresse.
- KONZEPT-ANMELDUNG VK4 e präzisiert (#407): Der Eintrag im Sicherheitsprotokoll zum Verknüpfen trägt die Organisation
  weiter nach KONZEPT-ROLLEN AI1; ein abgewiesener Versuch nach (d) trägt keine Organisation aus dem Token.
- `spec/v2/access-assignment`: freiwilliges Feld `origin`; bei `module` (im Modul vergebene Rolle, KONZEPT-ROLLEN
  VM23, #414) fehlen `function_role` und `source_role`, die Zuweisung ist befristet und gilt für die ganze
  Organisation. Bestehende Antworten bleiben gültig. Aussetzen im Modul nur mit mindestens einer freigegebenen Rolle.
- KONZEPT-ANMELDUNG VK4 e bis h (#407, Anlass EduKSX-Glossary #836): «selbe Organisation» ohne Schule am Konto,
  «eigenes Anmeldemittel», Zustand ohne zweite Person, Angabe zur Bestätigung des Bestandsabgleichs im Protokoll.
- KONZEPT-ROLLEN VM22 k und l berichtigt (#410, Anlass EduKSX-Ident #183): Als Nachweis der Sitzung zählt nur das
  Ausstellen eines Tokens; ausgesetzte Rollen über Userinfo sind ein vorläufig angenommenes Restrisiko, das Aussetzen
  bleibt bis zur Bestätigung ausgeschaltet.
- KONZEPT-ROLLEN VM22 (#406, Anlass EduKSX-Ident #183): vorläufige Festlegungen zur Vergabe im Modul (Geltungsbereich
  nur die ganze Organisation, Recht nach VM4 im Bestand von Ident, immer Passkey, Spur für die Fristen, Ende einer
  Aussetzung, Übergang bis zum Schulportal, Nachweis der Sitzung bei der Abfrage, Userinfo).
- Bereinigung der Nachträge vom 23.12.2026 (#403): GR11 (Merkmal mit zwei Stufen, Löschung von Merkmal und Zahl,
  Rolle mit Zugang, 12 Monate beim Öffnen nach Prüfung), RU5 und RU6 um §8m ergänzt, Beschreibung von
  `access.assignable_roles` zum Aussetzen berichtigt.
- KONZEPT-ROLLEN GR11, Nachtrag #401 (Anlass EduKSX-Registry #481): sechs Randfälle beim Öffnen gesperrter Konten
  (Zahl der Öffnungen am Konto, weiteres Öffnen nach Prüfung mit zweiter Person, Zählung der 12 Monate, Konten ohne
  Verknüpfung, Öffnen nach «Behalten», Ruhen der Frist bei Ausfall von Ident).
- KONZEPT-ROLLEN GR11, Nachtrag #399 (Anlass EduKSX-Registry #481): Sind die 12 Monate ohne Anmeldung beim Öffnen von
  Hand schon abgelaufen, gilt einmal die volle Frist von 90 Tagen; ein weiteres Öffnen lehnt das Modul ab, ausgenommen das Öffnen nach
  Prüfung (#401).
- KONZEPT-ROLLEN GR11, Nachtrag #397 (Anlass EduKSX-Registry #432): Öffnet die Kontoverwaltung ein nach Ablauf der
  Frist gesperrtes Konto von Hand, beginnt eine neue Frist von 90 Tagen; die 12 Monate ohne Anmeldung laufen weiter.
- `spec/v1/module-manifest`: freiwilliger Schlüssel `access.overview_roles` für die Rollen, die die Rechteübersicht
  ausgegraut zeigt (RU5, #386, Anlass EduKSX-Core #506); bestehende Manifeste bleiben gültig. VK4 b und d im Wortlaut
  präzisiert.
- RO29 (Kachel vom 23.12.2026, #384): Rechteübersicht der Person in jedem Modul: eigene Rollen mit Herkunft, Gültigkeit
  und ruhenden Rollen, übrige von der Schule vergebbare Rollen ausgegraut, Stelle statt Name (KONZEPT-ROLLEN §8l,
  RU1–RU8).
- VM18 bis VM21 und Schemas (Kachel vom 23.12.2026, #391): Manifest-Schlüssel `access.assignable_roles`, Feld
  `released.assignable_roles` im freigegebenen Stand, im Token `origin` je Eintrag und `eduksx_roles.suspended`
  (`spec/v1/module-manifest`, `spec/v2/access-state`, `spec/v2/oidc-claims`; alle freiwillig).
- GR11 und Bestandsabgleich §4.2 (Kachel vom 23.12.2026, #388, Anlass EduKSX-Registry #432): `active` öffnet ein
  gesperrtes Konto auch ohne erkennbare passende Funktion; ohne angenommene Anmeldung innert 90 Tagen prüft die Schule
  das Konto wieder.
- PP16 und OA10 (Kachel vom 23.12.2026, #392, Anlass EduKSX-Ident #174): Steht Ident still, wird zuerst Ident
  wiederhergestellt; ein Notzugang zur Verwaltung des Anmeldedienstes wird erst im Notfall zu zweit eingerichtet und
  danach entfernt. Die nicht erfüllbare Voraussetzung in OA10 entfällt (KONZEPT-ANMELDUNG §3d, §4b).
- RO30, VM1 bis VM17 (Kachel vom 23.12.2026, #389): Rollen eines Moduls lassen sich im Modul vergeben, entziehen und
  aussetzen; gespeichert und bestätigt wird in Ident, ein zweites Register entsteht nicht (KONZEPT-ROLLEN §8m).
- VK4 d (Kachel vom 23.12.2026, #382, Anlass EduKSX-Core #497): Eine falsch verknüpfte Identität darf die
  Kontoverwaltung mit zweiter Person für ein anderes bestehendes Konto freigeben; die Person des Zielkontos bestätigt
  selbst (KONZEPT-ANMELDUNG §4a).
- Bestandsabgleich und Verknüpfung (Kachel vom 23.12.2026, #380, Anlass EduKSX-Core #495 und #497): Der Abgleich weckt
  ein Ruhen aus einer Meldung von Ident (§4.2); nach der Freigabe verknüpft die Person nur mit dem bisherigen Konto
  (VK4), Ausnahme beim Bereinigen nach VK8; Höchstfrist in GR11 zählt ab Beginn des Ruhens.
- Regeln für verknüpfte und neue Konten aus Ident (Kachel vom 23.12.2026, #375, #376, #377): BA17 präzisiert (Lauf ohne
  Organisation), VK4 (Sperre je Identität), VK5, VK14 (vier weitere Anlässe), FA8 (Adresse als Voraussetzung je Modul),
  GR11 (Module ohne Zugangsrolle).
- `spec/v1/module-manifest`: freiwilliger Schlüssel `access.access_role` für die Zugangsrolle (GR1, #378, Anlass
  EduKSX-Core #493); bestehende Manifeste bleiben gültig.
- FA8 und FS9 präzisiert (Kachel vom 23.12.2026, #373, Anlass EduKSX-Ident #173): Den Vermerk für VK13 entfernt eine
  Person des Betriebs allein; den Antrag auf Genehmigung neuer Plattformrechte darf auch eine begünstigte Person
  stellen; zweite Person auch bei neuer Kennzeichnung als fachliche Plattformrolle (KONZEPT-ANMELDUNG §4,
  KONZEPT-ROLLEN §8k).
- OA10 (Kachel vom 23.12.2026, #371, Anlass EduKSX-Ident #174): Für Anwendungen ohne Eintrag im Modulverzeichnis stellt
  Ident kein Token aus; ausgenommen sind die Anwendungen des Anmeldedienstes in einer abschliessenden Liste
  (KONZEPT-ANMELDUNG §4b).
- DB-E37 (Kachel vom 23.12.2026, #368, Anlass EduKSX-Registry #322): Ausnahme von RS7 für das Übertrittsformular als
  Dokument (B2b RS10); die Klassenlehrperson trägt eine fehlende AHV-Nummer nach und sieht sie danach nicht mehr (RS11).
- Klärungen aus EduKSX-Ident #170 (Kachel vom 23.12.2026, #369): FA8 wirkt als Abweisung der Anfrage, Ausnahme für die
  E-Mail-Adresse nach VK13; Token «nur Anmeldung» als eigene Form in `spec/v2/oidc-claims`; neue Plattformrechte aus
  einer Fassung des Manifests brauchen eine zweite Person des Betriebs (KONZEPT-ROLLEN FS9).
- MX22 präzisiert (Kachel vom 23.12.2026, #366): Eine Sperre des Kontos setzt `valid_from` nicht neu; die spätere
  Zuordnung einer Modulrolle zu einer Funktionsrolle löst keine neue Wartefrist aus (KONZEPT-ROLLEN §8h).
- Nachträge vom 23.12.2026 (Kacheln, #352, #361, #362, #363): OA4 bis OA7 (Vermerk «Wahl entfallen», Plattformrolle
  öffnet keine Installation einer Schule, Ausnahme «nur Anmeldung», Prüfung der Organisation bei jeder Erneuerung,
  `eduksx_orgs` höchstens ein Eintrag); GR1 und NK6 präzisiert; FA8 (Name und Adresse erst in einer zweiten Anfrage nach
  dem Hinweis); BA17 (Bestandsabgleich je Konto ohne Organisation, `organization_id` in `spec/v2/account-status-request`
  und `account-status` freiwillig).
- RO28 (Kachel vom 23.12.2026, #359, EduKSX-Core #468): Ident liefert dem Core den freigegebenen Stand der Rechte je
  Modulrolle (`released` in `spec/v2/access-state`, auf Wunsch mit `released=1`); der Core lässt bei Rollen aus Ident nur
  freigegebene, unveränderte Rechte gelten (KONZEPT-ROLLEN §8k, FS1 bis FS11; KONZEPT-IDENT IA10).
- AI10, MX21, MX22 und VK14 (Kacheln vom 23.12.2026, #356, #357): Organisation beim Lösen und Freigeben einer
  Verknüpfung nur, wo sie eindeutig ist; keine neuen Meldungen von Ident ohne eingetragene Adresse; Wartefrist der
  zweiten Person ab `valid_from` im Token (`spec/v2/oidc-claims`, neues optionales Feld); Lösen als Folge einer
  abgesicherten Änderung am Konto.
- DB-E36 (Kachel vom 23.12.2026, #355): Angaben zu Herkunft und Sprache von Lernenden nach Zweck geschnitten
  (Verständigung, Herkunft, Aufenthalt), Import prüft Schreibrechte je Feldgruppe, Erfassung der liefernden Stelle als
  begründete Ausnahme (DB-Standard B2b, RS7 bis RS9).
- VK13 (EduKSX-Core #455, EduKSX-Glossary #808): Die Seite zum Verknüpfen darf die bestätigte E-Mail-Adresse des
  Ident-Kontos zeigen, nur für diesen Vorgang, ab Werk aus, ohne Speicherung (KONZEPT-ANMELDUNG §4a).
- RO27 (Kachel vom 23.12.2026, EduKSX-Glossary #185, #186): Zugangsrolle eines Moduls. Mitarbeitende mit einer
  Funktionsrolle ihrer Schule erhalten bei der ersten Anmeldung über Ident ein Konto mit Grundrechten; Lernende nie
  (KONZEPT-ROLLEN §8j, GR1 bis GR10).
- VK4 präzisiert (#336): Die Freigabe der Kontoverwaltung zum neuen Verknüpfen gilt 7 Tage, wie im Core gebaut
  (KONZEPT-ANMELDUNG §4a).
- I17 und I18, entschieden am 23.12.2026 (Kacheln): Portal der Schule in Ident in Etappen, mit Passkey und
  zweiter Person für privilegierte Rollen; Einladungen gelten einmal und 14 Tage; Konten aus Entra ID und Google entstehen
  nur über einen eingetragenen Mandanten: Hauptweg ist der Abgleich mit einer Personalgruppe der Schule (Austritte wirken
  von selbst), daneben Einladungen, auch gesammelt aus einer Liste, und je Schule einschaltbar die Anfrage über den
  Mandanten mit Bestätigung der Schule (`docs/KONZEPT-IDENT.md` §3b, §3c, VS1 bis VS16, EL1 bis EL13, ZK1 bis ZK22,
  AG1 bis AG15, SL1 bis SL5, #345, #242). EL-O1 entschieden: sofort wirksam nur für `member`. Die Technik des Abgleichs
  ist ZU PRÜFEN.
- I16, entschieden am 23.12.2026 (Kachel): Eine Schule darf auf der Anmeldeseite von Ident Name, Logo und Farben setzen,
  im festen EduKSX-Aufbau und nach bestandener Kontrastprüfung (`docs/KONZEPT-IDENT.md` §3a, GS1 bis GS11, #343).
- AN18, entschieden am 23.12.2026 (Kachel): Ein Modul darf das letzte ID-Token der Sitzung verschlüsselt aufbewahren, nur
  als Hinweis beim Abmelden beim Anbieter, nie in einer Adresse, gelöscht mit dem Ende der Sitzung
  (`docs/KONZEPT-ANMELDUNG.md` §4c, AB1 bis AB11, #340; Umsetzung EduKSX-Core #456).
  Nachtrag vom selben Tag: Der Hinweis geht mit Vorrang von Server zu Server an den Anbieter (AB5, AB9), der Schlüssel
  liegt nie in derselben Sicherung (AB10).
- PP15, entschieden am 23.12.2026 (Kachel): Für die Verwaltung des Anmeldedienstes höchstens zwei persönliche Konten mit
  vollen Rechten, das zweite als versiegelter Rückfall, nur mit Passkey oder Sicherheitsschlüssel; Überprüfung alle drei
  Monate (`docs/KONZEPT-ANMELDUNG.md` §3d).
- OA3 und OA9 (AN17), entschieden am 23.12.2026 (Kachel): Wer in einer Installation mit mehreren Organisationen an mehr als
  einer Rollen hat, wählt die Organisation in Ident; das Modul zeigt die Organisation der Sitzung auf jeder Seite. Die
  Gestaltung je Schule bleibt ausgeschaltet, bis ein Weg gefunden ist, der GS3 einhält (GS12) (`docs/KONZEPT-ANMELDUNG.md` §4b, `docs/KONZEPT-IDENT.md` §3a, #335, #343).
- AN17, entschieden am 23.12.2026 (Kachel): Ident bestimmt die Organisation einer Anmeldung; Installationen für eine
  Organisation erhalten eine eigene Anwendung je Organisation und Modul, nie ein Token ohne Rollen, Wechsel nur über eine
  neue Anmeldung (`docs/KONZEPT-ANMELDUNG.md` §4b, OA1 bis OA8, #335). Offen bleibt der Weg für Installationen mit
  mehreren Organisationen (OA3).
- AN16, entschieden am 23.12.2026 (Kachel): Ein Konto ist je Aussteller mit höchstens einer Identität verknüpft; Wechsel nur
  über Lösen und neu Verknüpfen, bestehende mehrfache Verknüpfungen löst nie das Modul von sich aus auf
  (`docs/KONZEPT-ANMELDUNG.md` §4a, VK1 bis VK12, #336; Umsetzung EduKSX-Core #453).
- RO26, entschieden am 22.12.2026 (Kachel): Dienste mit Token von Ident erhalten Scopes statt Rollen; das Token trägt
  `scope` und ein leeres `modules`, im Plattformkontext gilt eine Befristung von 90 Tagen statt der halbjährlichen
  Überprüfung (`docs/KONZEPT-ROLLEN.md` §8i, `spec/v2/oidc-claims.schema.json` mit Beispielen, #330; EduKSX-Ident #132).
  Die frühere Form mit einer Modulrolle für Dienste gilt im Schema nicht mehr.
- DB-E35, entschieden am 22.12.2026 (Kachel): Ein Modul darf einen Grenzfall aus B2a als «besonders schützenswert»
  führen; die Klasse gilt dann ganz (`docs/KONZEPT-DB-GUIDELINE.md` B2a, SE1 bis SE5, #332; Anlass EduKSX-Registry #322).
- MX19, MX20 und Ergänzung zu FA2, entschieden am 22.12.2026 (Kachel): keine Ausnahme zu MX9, dafür eine Prüfung vor der
  Zuordnung einer Organisation; Rollen mit Daten von Lernenden über `administration.pupils`; ein Modul darf eine Anmeldung
  ohne belegten Faktor abweisen (`docs/KONZEPT-ROLLEN.md` §8h, `docs/KONZEPT-ANMELDUNG.md` §4, #329).
- SG8, entschieden am 22.12.2026 (Kachel): Die Selbstgründung einer Organisation bleibt auch mit Ident; sie bleibt lokal,
  bis jemand sie von Hand einer Organisation in Ident zuordnet (`docs/KONZEPT-ROLLEN.md` §8b, §8h, #325).
- RO25 und AN15, entschieden am 22.12.2026 (Kacheln): lokale Zuweisungen und Zuweisungen aus Ident nebeneinander. Je Sitzung gilt
  eine Quelle, verknüpfte Konten haben lokal nur Grundrechte, lokale Zuweisungen ruhen; dazu Notfallkonten, Sperrstand
  je Quelle und Übergang. P6 ist eingegrenzt (`docs/KONZEPT-ROLLEN.md` §8h, `docs/KONZEPT-ANMELDUNG.md` §2, #325;
  EduKSX-Core #442).
- RO24, entschieden am 22.12.2026 (Kachel): Anmeldungen über Ident mit bekannter Organisation gehören zum Protokoll der
  Schule und fallen unter ihren Halt; ohne bekannte Organisation bleiben sie bei der Plattform (`docs/KONZEPT-ROLLEN.md`
  §8g, §8a, §8d, #322; EduKSX-Core #428).
- RO23, entschieden am 22.12.2026 (Kachel): Gleiche erlaubte Zugriffe mit fachlichen Plattformrechten stehen je Stunde
  einmal im Sicherheitsprotokoll, mit Anzahl (`docs/KONZEPT-ROLLEN.md` §8f, #321; EduKSX-Core #379).
- Konzept «Eigene KI-Werkzeuge absichern», Regeln beschlossen am 22.12.2026: Bedrohungsmodell T1–T12 und Regeln KW1–KW17 für Agenten in der
  Entwicklung, KI in Workflows, eigene MCP-Server und KI-Aufrufe der Module (`docs/KONZEPT-KI-WERKZEUGE.md`, #286).
- Passkey-Pflicht für Lernende beschlossen (AN14): Die Schule schaltet sie ein, nur mit Gerät oder Schlüssel der
  Schule; Regeln PL1–PL13, Varianten V1–V4 (`docs/KONZEPT-ANMELDUNG.md` §3e, #300; schliesst PP-O1).

- Stand der Durchsetzung der Passkey-Pflicht je Modul (entschieden am 22.12.2026, Kacheln): Feld `auth.passkey_enforcement` im Steckbrief,
  Regeln PD1 bis PD12 für Ident und Modul, Variantenvergleich (`docs/KONZEPT-ANMELDUNG.md` §3d,
  `spec/v1/module-manifest` mit Beispielen, `spec/README.md` SP19, `docs/KONZEPT-IDENT.md` IA9; #311).

### Geändert
- **Architekturbewertung:** Stand der Umsetzung in Kapitel 12 auf den 25.12.2026 nachgeführt (#454)
- **Architekturbewertung:** Kapitel 12 nennt je offenes Issue, woran es hängt, und die Freigaben vom 25.12.2026 (#456)

- KONZEPT-DESIGN DS19 (beschlossen per Kachel am 25.12.2026, Variante A, EduKSX-UI #286): Theme «EduKSX - Orange» hell mit
  CI-Orange `#FF8A00` auf Flächen, `#D97400` nur noch für dünne Markierungen (Token `primary-mark`). Dunkler Modus,
  Kontrastmodus und übrige Themes unverändert; §3, §5 und KONZEPT-IDENT GS4 angeglichen.
- KONZEPT-DESIGN DS20 ergänzt (25.12.2026, #450): Technik, Modul-Symbole, Startbild und Vorgabe der Stile, umgesetzt mit
  EduKSX-UI #296.
- KONZEPT-DESIGN DS20 (beschlossen am 25.12.2026, EduKSX-UI #287): wählbare Stile neben dem Theme, Start mit Klassisch,
  Campus und Bühne; Space Grotesk für Titel in Campus und Bühne, Fliesstext bleibt Inter. DS29 angeglichen.
- Blueprint 0.16.0-beta.6 übernommen und hier geprüft (MarkusKeller8200/my-github-blueprint#217); der Kanal steht
  danach wieder auf `stabil`.
- PP-O6 a bis c entschieden (Kacheln vom 22.12.2026): Merkmal `eduksx_passkey_required` im ID-Token von Ident mit den Regeln
  PM1 bis PM8 (Bedeutung, Verhalten ohne Merkmal, Frist bei Ident, Auswertung und Schalter im Modul, Einschalten),
  Klarstellung «Frischer Faktor» in §4, Beschreibung von `acr` und `amr` (`docs/KONZEPT-ANMELDUNG.md` §3d und §4,
  `docs/KONZEPT-PLATTFORM.md` S1, `spec/v1` und `spec/v2` `oidc-claims` mit Beispielen, `spec/README.md` SP18; #309).
- Passkey-Pflicht im Modus mit Ident (PP8, Entscheid vom 22.12.2026, Weg A): Das Modul setzt die Pflicht durch und
  prüft `amr`, Ident liefert das Merkmal «unter der Pflicht»; das Passwort bleibt Rückfall (PP-O3). Ergebnis von PP-O4
  und PL-O5 eingetragen, Belege je Anbieterart hinterlegt (`docs/KONZEPT-ANMELDUNG.md` §3d, §3e, §4;
  `docs/KONZEPT-PLATTFORM.md` S1; #307).
- KI-Werkzeuge: KW-E2 entschieden (Weg B, Pflichtprüfung mit ausdrücklicher Bestätigung für geschützte Pfade), KW-E3
  entschieden (Grundliste der Werkzeuge im Blueprint, Zusätze je Repository) (`docs/KONZEPT-KI-WERKZEUGE.md`, #306).
- Workflow `codeql-erweitert.yml` mit dem Stand des Blueprints 0.15.0 zusammengeführt (Sparregeln); die neuere
  CodeQL-Action 4.39.7 bleibt, die Datei steht dafür vorerst in `[aktualisieren] eigene_dateien` (#298).

## [0.6.0] – 2026-12-22

### Neu
- **Passkey-Pflicht für Erwachsene und Betriebskonten (#283):** KONZEPT-ANMELDUNG §3d mit AN13 und PP1 bis PP14 –
  alle Konten ausser jenen der Lernenden melden sich mit Passkey und Benutzerverifikation an (Entscheid vom
  21.12.2026). Geregelt sind geteilte Geräte, Sicherheitsschlüssel statt privatem Gerät, Zurücksetzen mit Link und
  Passwort oder Code (das Passwort bleibt als Rückfall), befristete Ausnahmen ohne gespeicherten Grund, föderierte Anmeldung, Übergang und Betriebskonten; dazu die
  Prüfung von Datenschutz und Bedienbarkeit. Privilegierte Konten werden nur mit zweiter Person zurückgesetzt (ergänzt AN10). Externe mit Selbstregistrierung sind ausgenommen (PP-O2). Offen: PP-O1 (Lernende,
  #300) und PP-O4. Folge-Issues: EduKSX-Core
  #396, EduKSX-Ident #118, EduKSX-Glossary #772.
- **Pflichtseiten eines Moduls (#294):** KONZEPT-MODULVORLAGE §4.7 mit MV8 – jedes Modul mit eigener Oberfläche bietet
  W1 bis W13 an (Version in Einfacher Sprache, API-Beschreibung, Entwicklerhinweise, KI-Hinweise, Hilfe, Datenschutz,
  Rechtliches, Impressum, Quellcode mit Lizenz, Datenlizenz, GitHub Pages, Ko-fi, Fehler melden) und verlinkt sie
  vorerst in der Fusszeile wie im Glossary. Keine allgemeine Datenlizenz: jedes Modul legt sie fest und zeigt sie an
  (Entscheide vom 20.12.2026). Für reine Testoberflächen gilt MV8 verkürzt mit fünf Links (MV8-O1). Folge-Issues: EduKSX-UI #236,
  EduKSX-Glossary #767, EduKSX-Registry #397, EduKSX-Connectors #299.
- **Übersichtsseite auf GitHub Pages nachgeführt (#291):** Stand 20.12.2026 mit Release 0.5.0 und Version 0.6.0 in
  Arbeit, DB-Standard 1.6 und API-Standard 1.4 (je im Test), Entscheide seit 17.12.2026, neue Konzepte und der Stand
  der Versionen 0.6.0 bis 0.8.0 anstelle der Tabelle zur Erweiterungsrunde 0.4.0.
- **Entscheide zu den Prüfpunkten eingearbeitet (#229, #132–#140):** KONZEPT-MODULVORLAGE §4.6 (MV1–MV7:
  Administration getrennt, Übersicht nur mit Zahlen, keine Rohprotokolle, Sicherungen als Liste, Datenklasse im
  Steckbrief, Glossary-Einbindung, Lizenzübersicht), KONZEPT-DATENSCHUTZ-ZH §6a (DZ7–DZ10), KONZEPT-PLATTFORM 4.2
  (Fremdsysteme mit Personendaten nur über EduKSX-Connectors, `platform_id` für selbst geführte Stammdaten),
  DB-Standard B10 und E3, KONZEPT-ANMELDUNG AN12 (Stufen der Anmeldung). Das Modul `sign` ist im Register und in der
  Modulübersicht ein Oberflächenmodul über EduKSX-Connectors.
- **Auslegungen aus dem Glossary entschieden (#232):** KONZEPT-ROLLEN §8e mit RO17 bis RO20 (Recht
  `administration.access`, Technik und Rechteverwaltung in einer Rolle, Aufgaben an Rechten, Fristen des
  Sicherheitsprotokolls je Kategorie); «Rohprotokoll» und Auslöser der Folgenabschätzung in MV3, MV5, DZ8, DZ9.
  Übersicht in `docs/ENTSCHEIDE-PRUEFPUNKTE-2026-12.md`. Entschieden per Kachel am 20.12.2026.
- **Zugang ohne Konto (#233):** RO21 – gleicher Kanal auf Anforderung bleibt; der Zugangscode aus dem Brief gilt nur
  zusammen mit einem Einmalcode je Sitzung (Entscheid vom 20.12.2026, ändert Core-Konzept E71; Umsetzung
  EduKSX-Core #391).
- **Entscheide aus der Folgenabschätzung zum Rollenmodell (#235):** RO22 – nicht rückführbare Referenz nach einer
  Kontolöschung, `pupil` und `relation` dauerhaft besonders schützenswert, Lernende vorerst ohne eigenen Zugang.
- **Interne APIs unter `/api/v<n>` (#230):** KONZEPT-API-GUIDELINE G4, API-E41 (BESCHLOSSEN 20.12.2026, im Test); das Beispiel
  heisst `/api/v1/sync`.
- **Quellrolle bei Servicekonten (#237):** `spec/v2/oidc-claims` – bei `actor: service` nennt `source_role` die direkt
  zugewiesene Modulrolle; solche Einträge sind nie geerbt und nie delegiert (SP17, BESCHLOSSEN 20.12.2026, im Test). Ein gültiges
  und zwei ungültige Beispiele.
- **Architekturbewertung nachgeführt (#289):** `docs/ARCHITEKTURBEWERTUNG-2026-12.md` enthält neu Kapitel 11 (Bewertung der
  Kommentare vom 17.12.2026) und Kapitel 12 mit dem Stand der Umsetzung je Vorhaben und Repository (20.12.2026).
- **Externer Sicherheitstest bestätigt (#285):** KONZEPT-API-GUIDELINE C10 Nr. 3 (API-E30) gilt für Registry, Ident
  und Core vor dem ersten Einsatz mit echten Daten (Entscheid vom 20.12.2026 per Kachel). Die Abweichung des Glossary
  (nur Selbsttest) ist als offen vermerkt und wird mit Umfang und Kosten des Tests entschieden.
- **Eingeschränkte Bearbeitung: offene Punkte aus der Umsetzung entschieden (EduKSX-Core #346):** DB B13 EB7 ohne
  Widerspruch: `processing_restricted` erhält, wer den Eintrag sehen oder schreiben darf, also auch ein Konto nur mit
  Schreibrecht (DB-E31). Beim Löschen des Datensatzes wird seine Referenz in den Protokolleinträgen geleert, die
  Geschäftsnummer bleibt (DB-E32). Abgewiesene Schreibversuche protokolliert der Core einheitlich als
  `access.processing.write_refused`, 12 Monate (DB-E33). Der Problemcode heisst in DB- und API-Standard
  `processing_restricted` (snake_case wie alle Codes). Prüfauftrag: Fragen 18 und 19 ergänzt. Geprüft durch den
  `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet). Entschieden am 18.12.2026 per Kachel; Umsetzung
  über EduKSX-Core #372 und #373.
- **Besetzung einer Modulrolle oder des Rechts für den Halt (EduKSX-Ident #102, #95; Core #339, #320):** KONZEPT-IDENT
  IA8 und `spec/v2/access-staffing-request` bzw. `access-staffing`: Antwort nur als Stufe (keine, eine, mehrere) und
  Entzug der letzten 30 Tage, ohne Kennungen (KONZEPT-ROLLEN EA6–EA8, HI6). Geprüft durch den `privacy-reviewer`
  (Plan, «mit Auflagen», C1–C11 eingearbeitet).
- **Core: Tests aufteilen und Paketzuschnitt (#273):** `docs/VERGLEICH-CORE-PAKETE-2026-12.md` mit Befunden zum Nachtlauf, vier
  Varianten und der Einschätzung zur Aufteilung des Core in Pakete. Entschieden am 18.12.2026: Nachtlauf in Teile je
  Bereich (Variante A); der Core bleibt ein Paket, die Aufteilung wird bei Core 1.0 neu geprüft.
- **Anmeldung Stufe 2 im Konzept nachgeführt (#270, EduKSX-Core #86 und #95):** KONZEPT-ANMELDUNG mit AN7 bis AN11:
  Passkeys (§3a, PK1–PK8), Notfallkonten im Einzelnen (§2, NK1–NK6), Registrierung mit Einladung, Opt-in und Freigabe
  (§3b, RG1–RG11), Zurücksetzen des zweiten Faktors auch in der Benutzerverwaltung (§3c, ZF1–ZF7; ändert §3), Google und
  Faktor des Anbieters (§4, FA1–FA7). KONZEPT-CORE 4.3 nennt die geprüfte WebAuthn-Bibliothek. Plan geprüft durch den
  `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet, mit Abweichung AN10: eine Person genügt). Entschieden
  am 18.12.2026; Umsetzung über die Issues im Core.
- **Ident-Schnittstellen `access/state` und `access/assignments` festgelegt (EduKSX-Ident #36):** KONZEPT-IDENT
  §2.2 IA1–IA6 (Pfad wie `spec/v2`, Scopes `ident:access.state` und `ident:access.assignments`, Protokoll der Abrufe,
  Begrenzung, Bereinigung des Verlaufs). IA7: freiwilliges Feld `access` (Berechtigungsmanifest Schema 2) im
  Steckbrief `spec/v1/module-manifest`, damit Ident das Register der Rechte führen kann (E24).
- **Sicherheitsprotokoll der Plattform lesen (EduKSX-Core #333):** KONZEPT-ROLLEN §8d und RO16 (PP1–PP12): drei feste
  Rechte `access.platform_audit.*`, Plattformrolle «Informationssicherheit der Plattform», nie zusammen mit der
  Betriebsrolle, ohne dritte Person nur Auskunft zu zweit. Prüfauftrag um Frage 21 ergänzt. Geprüft durch den
  `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet). Entschieden am 18.12.2026; Umsetzung über Folge-Issues.
- **Halt auf Sicherheitsprotokollen im Vertrag über das Bearbeiten im Auftrag (#265):** Vorlage
  `docs/vorlagen/AUFTRAGSBEARBEITUNG-ZH.md` mit Teil E (Klausel HV1–HV15: Anlässe, Verlangen der Schule, Halt aus eigenem
  Anlass der Plattform, Benachrichtigung, Höchstdauer 5 Jahre, Einträge zum Halt bis Ende plus 12 Monate, Zweckbindung,
  Vertragsende) und den möglichen Grundlagen nach IDG; KONZEPT-DATENSCHUTZ-ZH §3a mit DZ6 (entschieden am 18.12.2026), Prüfauftrag Frage 21.
  Geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet). Status je Punkt «Offen» bis zur Beurteilung durch die Fachperson (#22).
- **Eingeschränkte Bearbeitung: Reihenfolge der Prüfung und Betrieb mit Ident (EduKSX-Core #330):** DB-E30 zu
  DB B13 EB7 (Mandant und Leserecht vor der Antwort `processing_restricted`) und KONZEPT-ROLLEN §8c mit RO15 (EA1–EA10:
  Aufheben über das Schulpräsidium im Betrieb mit Ident, Besetzung als Stufe ohne Kennungen). Prüfauftrag um die Fragen 18
  bis 20 ergänzt. Geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet). Entschieden am
  18.12.2026; Umsetzung über Folge-Issues.
- **Grundrechte des Kontos, fachliche Plattformrollen, selbst gegründete Organisation (#262):** KONZEPT-ROLLEN §8b mit
  RO12 (GK1–GK10: Recht des Moduls mit Leitplanken), RO13 (FP1–FP10: leichte Stufe der Vergabe nur für Rollen ohne
  Aussenwirkung) und RO14 (SG1–SG8: geregelte Ausnahme für die leere Organisation), je mit Varianten. Anlass: Umstellung des
  Glossary auf das Rollenmodell (EduKSX-Glossary #682). Geprüft durch den `privacy-reviewer` («unbedenklich mit
  Auflagen», eingearbeitet). Entschieden am 18.12.2026; Umsetzung über Folge-Issues.
- **Konten in Ident sofort endgültig löschen (EduKSX-Ident #81, #84):** KONZEPT-IDENT I15 hält die Abweichung von
  DB-Standard B3 «Konten» fest (kein Papierkorb) und beschreibt den Schutz vor dem Wiederbeleben: verschlüsseltes
  Löschregister, Erkennen einer zurückgespielten Datenbank, Anwenden vor der Annahme von Anfragen. Zugehörigkeiten
  und Rollen stehen nicht im Register; Ausgleich über Wächterkennung und Bestandsabgleich.
- **Halt im Betrieb mit Ident (EduKSX-Ident #93):** KONZEPT-ROLLEN §8a und RO11: Antrag und Bestätigung
  bleiben im Baustein des Core beim Protokoll des Moduls, Ident vergibt das Recht `access.audit.hold`, liefert die
  Kennung der Person und meldet die Mindestbesetzung; Halt auf dem Protokoll von Ident durch den Plattformbetrieb
  (HI1–HI12). Geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet). Entschieden am 18.12.2026; Umsetzung über Folge-Issues.
- **Schema für den Bestandsabgleich (#258):** `spec/v2/account-status-request.schema.json` und
  `spec/v2/account-status.schema.json` mit Beispielen: Anfrage und Antwort von `POST /api/v1/accounts/status` nach
  KONZEPT-BESTANDSABGLEICH §4.1 (Festlegung SP16); abgenommen am 18.12.2026.
- **Plattformrollen im lokalen Betrieb, Übernahme bestehender Rollen (#254):** KONZEPT-ROLLEN §8, RO9 (Regeln P1–P6:
  ohne Ident führt der Core die Plattformrollen mit den Regeln aus E41) und RO10 (Regeln U1–U4: bestehende Rollen
  werden als Vorschlag übernommen, die Schule bestätigt). Anlass: EduKSX-Core #292.
- **Bestandsabgleich für verpasste Lösch- und Entzugsereignisse (#245):** `docs/KONZEPT-BESTANDSABGLEICH.md`
  (Plan S3, Fall F7, Entscheid K3): Das Modul fragt täglich mit seinem eigenen Bestand bei Ident an
  (`POST /api/v1/accounts/status`, nur Kennung und Status), wendet Abweichungen in zwei Schritten an (sofort sperren,
  nach Bestätigung entziehen oder löschen) und hält bei auffällig vielen Abweichungen an. Geprüft durch den
  `privacy-reviewer` («unbedenklich mit Auflagen», A1–A14 eingearbeitet). Entscheide BA1–BA16 abgenommen am 18.12.2026;
  Verweise in KONZEPT-PLATTFORM S3, KONZEPT-IDENT §2.2 und im Plan S3.
- **Anzeige bei eingeschränkter Bearbeitung (#253):** DB-Standard B13 (EB1–EB8, DB-E29) und API-Standard C4: Anzeigename
  bleibt sichtbar, eigener offener Hinweis, Kennzeichen `meta.processing_restricted`; entschieden am 18.12.2026, im Test.
- **Sperrvermerke, Schnitt der Rechte nach Zweck, Auskunft (#247):** DB-Standard B2b: Sperrvermerke wirken unabhängig
  vom Recht der handelnden Person, gedeckte Angaben werden ohne Recht unterdrückt und neutral gekennzeichnet (DB-E26,
  API-Standard C4 mit `meta.withheld`, API-E40). Rechte `*_protected` sind je Zweck zu schneiden (DB-E27).
  Sperrvermerke zum Schutz Dritter stehen nicht in der automatischen Auskunft (DB-E28, B8; ZU PRÜFEN #22). Entscheide
  vom 18.12.2026, Ausgestaltung im Test.
  Nachträge in KONZEPT-CONNECT, KONZEPT-ROLLEN §5 und im Prüfauftrag Datenschutz (Fragen 15 und 16).
- **Frist der Einträge zu einem Halt (#250):** DB-Standard A7a Regel 8 und B9 (DB-E25): Die Protokolleinträge zu einem
  Halt bleiben, solange er läuft, und danach 12 Monate. Nachtrag in KONZEPT-PROTOKOLLIERUNG §3 und KONZEPT-ROLLEN §8.
- **Plan S3, Entscheide K1–K7 (#189, EduKSX-Core #184):** `docs/PLAN-S3-S6-S7-2026-12.md` §1.4 hält die Entscheide vom
  18.12.2026 zu Rückmeldung der Löschung, Entzug, Bestandsabgleich (#245), Profilabgleich, `subject` in
  Zugehörigkeits-Ereignissen (EduKSX-Ident #87), Frist gesperrter Konten und nicht zugestellten Ereignissen (EduKSX-Ident #88) fest.
- **S7 Stufe 2 ohne gespeichertes Token (EduKSX-Core #232):** Modulliste nur bei der Anmeldung abgerufen und bis zum
  Ende der Sitzung gehalten (ändert Auflage D5, Beschreibung in `spec/v1/me-modules.schema.json`).
- **Datensicherung als Baustein des Core (#246):** `docs/KONZEPT-DATENSICHERUNG.md` mit den Entscheiden
  SI1–SI21: Einzelsnapshot neben der Sicherung des Betriebs, Verschlüsselung mit öffentlichem Schlüssel, Liste aus
  Manifesten, Schalter je Modul, Download nur im Plattformkontext mit zweitem Faktor, Wiederherstellen per Befehl ohne
  Rückschritt bei Protokoll, Halten und Sperrstand. Nachträge in DB-Standard C2, A7a, B9 (DB-E24), KONZEPT-CORE,
  KONZEPT-NOTFALL, KONZEPT-SELBSTHOSTING und KONZEPT-PROTOKOLLIERUNG. Abgenommen am 18.12.2026.
- **Recht für den Halt im Sicherheitsprotokoll (#243):** KONZEPT-ROLLEN §8 und RO8: eigenes Recht
  `access.audit.hold`, privilegiert, ab Werk nur Informationssicherheit und Datenschutz, Bestätigung durch eine
  zweite Person; im Test.
- **Recht für den Export des Sicherheitsprotokolls (#240):** KONZEPT-ROLLEN §8 und RO7: eigenes Recht
  `access.audit.export`, privilegiert, ab Werk nur Informationssicherheit und Datenschutz; im Test.
- **Löschung im verketteten Protokoll (#238):** DB-Standard A7a (leere Hülle, DB-E23) und Fristen des
  Sicherheitsprotokolls je Kategorie (B9, DB-E15 neu gefasst), abgestimmt auf das Rollenkonzept E40; im Test.
- **Kontaktmodell für `connect` (#126):** `docs/KONZEPT-CONNECT.md` beschreibt Kontakt, Personengruppe, Verbund,
  Zugehörigkeit, Beziehung, Kommunikationswege, Sperrvermerke und Stammdaten der Person (W1) und den Vorschlag, wie
  andere Module Namen und Adressen erhalten (K3, Entscheid 18.12.2026: Auszug nach Bedarf, Abruf für den Rest).
- **Prüfauftrag Datenschutz (#22):** `docs/PRUEFAUFTRAG-DATENSCHUTZ.md` sammelt die Fragen an die Fachperson (API C9,
  Fristen, Grenzfälle «erhöhter Schutz», Vorlagen des Kantons).
- **Entscheide zu den Prüfpunkten #132–#140:** `docs/ENTSCHEIDE-PRUEFPUNKTE-2026-12.md` hält die neun Entscheide vom
  18.12.2026 mit Zielkonzept und Folgearbeit fest (Administration, Fremd-APIs, Stammdaten, Datenklasse und DSFA,
  Datenschutzprüfung, Glossary-Einbindung, Lizenzübersicht, Anmeldung).
- **Sitemap-Pflicht für Module (#177):** KONZEPT-MODULVORLAGE §4.1 und neuer §4.5 «Sitemap» mit S1–S7 (Seite `/sitemap`,
  `sitemap.xml` nur öffentlich, Produktion allein indexiert, Vollständigkeitstest); Vermerk in MODULE-UEBERSICHT und
  KONZEPT-DATENSCHUTZ-ZH. Status BESCHLOSSEN 18.12.2026.

### Geändert
- **Schema S4: `subject` in Zugehörigkeits-Ereignissen (EduKSX-Ident #87):** `ident.membership.added`,
  `ident.membership.removed` und `ident.role.changed` tragen neben `user_id` das optionale Feld `subject` (`sub` aus dem
  ID-Token), in `spec/v1` und `spec/v2`. Es fehlt nur bei Konten ohne Anmeldung. Damit ordnet ein Modul den Entzug
  seinem Konto zu (Plan S3 K5). Neue Beispiele `membership-removed` und `adresse-als-subject`; Nachtrag KONZEPT-PLATTFORM S4.
- **DB-Standard 1.6, im Test (#128, #129):** Referenzlisten (Länder, Kantone, Gemeinden, Ortschaften, Sprachen) sind
  Tabellen mit Herkunft, Aktivierung je Organisation, Gültigkeit und Nachfolger (E4a, DB-E17 neu gefasst); Update-Weg in
  `KONZEPT-SELBSTHOSTING.md` §4.2a, Quellen in `third-party.json`. Neu das Merkmal «erhöhter Schutz» zur Klasse
  «personenbezogen» (B2a, DB-E21); heikle Felder stehen standardmässig nicht in Export, Suche und Schnittstellen
  (DB-E22). DBML-Entwurf: Tabelle `reference_entry_states`.
- **API-Standard 1.4, im Test (#129):** Felder mit `x-eduksx-protected` fehlen in Standardantworten, Suche, Abgleich
  und MCP (C4, API-E39). `KONZEPT-ROLLEN.md` §5 und `KONZEPT-ANMELDUNG.md` §3: eigenes Recht `*_protected` ohne
  Vier-Augen-Antrag, zweiter Faktor Pflicht (Entscheid 18.12.2026).
- **DSFA bzw. Vorabkontrolle (#169):** `docs/DATENSCHUTZ.md` hält fest, dass dieses Repository keine Personendaten
  bearbeitet und die Pflicht je Modul beim öffentlichen Organ entsteht.
- **Token nur mit Plattformrollen (#225):** `spec/v2/oidc-claims` verlangt neu `eduksx_roles` oder `eduksx_platform`
  statt immer `eduksx_roles`; `eduksx_orgs` ist nur mit `eduksx_roles` Pflicht. `eduksx_platform.actor` kennt nur
  `person` und `service`; beide Claims eines Tokens nennen dieselbe Art des Akteurs. Beispiele ergänzt, Festlegung
  SP14. Grundlage: Rollenkonzept im Core, E63 und E64.
- **Kein einzelnes Kind und keine Beziehung im Token (#215):** `spec/v2/oidc-claims` lässt unter `scopes` die Typen
  `pupil` und `relation` nicht mehr zu; sie werden nur über den Verweis auf die Zuweisung aufgelöst
  (`spec/v2/access-assignment`, dort unverändert erlaubt). Zwei ungültige Beispiele ergänzt, Festlegung SP15. Grundlage:
  Rollenkonzept im Core, E45 und E53. Der Core übernimmt das Schema mit `bin/spec.php update`.
- **Design an die Entscheide zur Marke angeglichen (#89):** `KONZEPT-DESIGN.md` DS4 nennt die Marke links oben
  (EduKSX-Wortmarke oder eigenes Logo der Instanz) und die abschaltbare Signatur (KONZEPT-MARKE M3, M4); neu DS38
  «Module folgen dem UI-Konzept» (M0). PoC `poc/ident-zitadel` mit Farben aus `tokens.json`; Vorschaubild in
  Dunkelblau und Orange (M5).

### Behoben
- **Beispiel `mit-berechtigungsmanifest.json` (Steckbrief mit `access`, IA7):** `function_roles` nannte die Wurzel
  `person`, die der Baustein des Core abweist (S2); jetzt `pedagogy.teacher`. Gefunden beim Einlesen in Ident (#36).

## [0.5.0] – 2026-12-18

### Neu
- **S7 Modulliste (EduKSX-Ident #64):** `spec/v1/me-modules.schema.json` beschreibt die Antwort von
  `GET /api/v1/me/modules` (Schlüssel, Name, Adresse, Symbol; keine Rollen, Auflage D5); der Steckbrief kennt neu das
  optionale Feld `icon`. Entscheid 18.12.2026: Ident erkennt die Person am Access-Token aus Zitadel (PLAN-S3-S6-S7 §3,
  KONZEPT-PLATTFORM S7).
- **Plattformkontext in den Schemas (#218):** `spec/v2/oidc-claims` kennt den eigenen Claim `eduksx_platform` (Rollen der
  Plattform je Modul, ohne Organisation und Geltungsbereiche); `spec/v2/access-state` und `ident.access.changed` in
  `spec/v2/event` kennen `context: platform` ohne Organisation. Beispiele ergänzt, Festlegung SP13. Grundlage:
  Rollenkonzept im Core, E61 und E62.
- **Art des Akteurs im Claim (#216):** `spec/v2/oidc-claims` verlangt in `eduksx_roles` neu das Feld `actor`
  (`person`, `guest`, `service`); Beispiele ergänzt, Festlegung SP12. Grundlage: Rollenkonzept im Core, E60.
- **Schemas für Sperrstand und Herkunft (#213):** `spec/v2/event` (Art `ident.access.changed`), `spec/v2/access-state`
  (Abgleich des Sperr- und Sicherheitsversionsstands) und `spec/v2/access-assignment` (Herkunft einer Zuweisung und
  aufgelöste Geltungsbereiche) mit Beispielen; Festlegung SP11. Grundlage: Rollenkonzept im Core, E52 und E53.

- **Prüfstufen (#193, QZ5):** `KONZEPT-QUALITAET.md` §4a legt zwei Stufen fest: schnelle Prüfung bei jedem Push ohne
  Tests im Browser (`ci:check` wie bisher mit Abdeckung und PostgreSQL), Endtest mit Hauptabläufen im Browser und
  axe-core vor jeder Beta und jedem Release. KONZEPT-STACK §5, KONZEPT-DESIGN §7 und KONZEPT-MODULVORLAGE nachgeführt.
- **Profile der Connectors (#211):** `spec/v1/connector-profile-escola-dossier.schema.json` und
  `spec/v1/connector-profile-deepsign-signature.schema.json` beschreiben je Ablauf die nötigen Operationen, den
  Fehlercode je HTTP-Status und die Feldnamen, mit gültigen und ungültigen Beispielen (auch je Baustein). Festlegung
  SP10 in `spec/README.md`. `x-eduksx.vertrag` im Schema der Beschreibung lässt jetzt auch 2.x zu.
- **Vertrag der Connectors als Schema (#188, Entscheid 17.12.2026):** `spec/v1/connector.schema.json` beschreibt
  `/plugin.json` der Fremd-APIs, `spec/v1/connector-problem.schema.json` die Fehlerantwort; je mit gültigen und
  ungültigen Beispielen. Geprüft gegen die Beschreibungen aller zehn APIs aus EduKSX-Connectors. Festlegung SP9 in
  `spec/README.md`; das Ausnahmeregister (API D8) nennt den Python-Stack und die Abweichungen der Connectors vom
  API-Standard.

### Doku

- **Ident, Auflage Z2 (EduKSX-Ident #62):** `docs/VERGLEICH-BRUECKE-AUSFALL-2026-12.md` vergleicht vier Varianten für
  die Anmeldung bei Ausfall der Brücke (zwei Instanzen, Zwischenspeicher, ohne Claims, beides) und legt das Verhalten bei
  Sperren dar. **Entscheid 18.12.2026: zwei Instanzen ohne Zwischenspeicher**, Massnahmen B1–B8.
- **Anmeldung, AN6 (EduKSX-Core #162, Entscheid 17.12.2026):** `KONZEPT-ANMELDUNG.md` §4 nennt die Schärfungen der
  föderierten Anmeldung aus dem Plan zum OIDC-Client (einmalige `state`/`nonce`, feste Algorithmen, Prüfung von `tid`,
  Bestätigung der Verknüpfung, Feldliste des Sicherheitsprotokolls, Reihenfolge beim Abmelden).
- **Plan S3, S6 und S7 (#189, #190):** `docs/PLAN-S3-S6-S7-2026-12.md` beschreibt die Fälle für Konten in isolierten
  Instanzen (Anlage beim ersten Login, SCIM zurückgestellt), drei Stufen für den Leitstand und zwei für den Modulwechsel,
  je mit Folge-Issues in Core, Ident, UI und Operation. KONZEPT-PLATTFORM S3, S6 und S7 verweisen darauf.
- **Ident: Vergleich der drei Wege (#191):** `docs/VERGLEICH-IDENT-2026-12.md` stellt Zitadel, fertige schlanke Dienste
  und eine eigene Lösung auf Laravel den Anforderungen gegenüber. **Entscheid 17.12.2026: Zitadel bleibt**, mit den Auflagen Z1–Z6
  (KONZEPT-IDENT §1).
- **Stand der Umsetzung (#185):** neue Seite `docs/STAND-DER-UMSETZUNG.md` mit Status je Konzept und Schnittstelle.
  Register, Modulübersicht und Projektstand nennen die veröffentlichten Versionen (Core 0.8.0, UI 0.13.0, Ident 0.1.0,
  Glossary 0.23.0-beta.2, Registry 0.4.0, Connectors 0.1.0). Plattform §7.3a verweist für Werkzeuge des Betriebs nur noch
  auf MarKusSX-Operation, der abweichende Auszug ist entfernt. Ident als aktives Vorhaben vermerkt, Cloudflare mit
  Vermerk zur späteren erneuten Prüfung.
- `CLAUDE.md` mit Abschnitt «Arbeitsweise»: Grundsätze (Konzepte, Datenschutz, Bedienbarkeit, Geschwindigkeit,
  Wartbarkeit), Tokenkosten, Fragen und Entscheide als Kachel mit Empfehlung und «Eigener Text»
  (my-github-blueprint #176).
- **Umsetzungsplan zur Architekturbewertung (#185):** `docs/UMSETZUNGSPLAN-2026-12.md` mit den Entscheiden von Markus vom 17.12.2026, der Reihenfolge und den Issues je Repo (Meilensteine in neun Repos).

### Geändert

- KONZEPT-DESIGN: DS15 mit drei Stufen statt vier (#458), DS24 mit vorhandenen Bausteinen und Regel zum Wechsel der Ansicht
  (#460), DS31 mit der Variante Schlicht (#453) und der Grenze für das Menü oben (#462).
- Projektseite: CI-Orange auf Flächen, dünne Linien in `primary-mark`, Farben von EduKSX-UI 0.17.0 (#446).
- **DZ3 Cloudflare an den Betrieb angeglichen (#185, Entscheid 17.12.2026):** Neben öffentlichen Inhalten sind Tunnel und Access vor Verwaltungsoberflächen des Betriebs erlaubt (MarKusSX-Operation E31). Personendaten der Module laufen weiterhin nie über Cloudflare.
- **Claim-Schema `spec/v2/oidc-claims.schema.json` (#199):** `eduksx_roles` mit Zielorganisation, Version und Einträgen je Zuweisung (Geltungsbereiche, Herkunft, Delegation) nach dem Rollenkonzept im Core 1.4; `eduksx_orgs[].role` ist nur noch Anzeige. `v1` gilt parallel weiter, bis Ident und die Module umgestellt sind.
- **Manifest-Schema (#199):** Beschreibung von `roles` nennt die Standardrollen nicht mehr als Pflicht (RO1 abgelöst, #195).
- **Plattform S2 (#187, Entscheid 17.12.2026):** modul-eigene Dienst-Tokens sind der Standard, JWT über Ident ist der Zusatz; API-Standard C1 nachgeführt.
- **KONZEPT-STACK ST7 (#192, Entscheid 17.12.2026):** je Modul genau eine Datenbank in allen Umgebungen (Personendaten: PostgreSQL, kleine Module: SQLite).
- **Modulregister (#186, Entscheid 17.12.2026):** neue Repos nur noch für eigenständige Module.
- **An das Rollenkonzept im Core (Version 1.4) angeglichen (#195, Entscheid 17.12.2026):** KONZEPT-ROLLEN: RO1 (Standardrollen) abgelöst, Geltungsbereiche (RO3) und Stellvertretung (§6) verweisen auf das Core-Konzept, das bei Widersprüchen vorgeht. KONZEPT-PLATTFORM und KONZEPT-API-GUIDELINE: Access-Token höchstens 5 Minuten, `eduksx_orgs.role` nur Anzeige, Claim `eduksx_roles` mit Verweis auf das neue Format. Schema `spec/v1/oidc-claims.schema.json` unverändert bis Core #148.
- **KONZEPT-STACK ST6 (#184, Entscheid 17.12.2026):** PostgreSQL im Betrieb für jedes Modul mit Personendaten, SQLite nur noch für Selbst-Hosting; Folge-Issues in EduKSX-Registry und MarKusSX-Operation.
- **`registry` als eigenständiges Modul eingeordnet (#183, Entscheid 17.12.2026):** führt Lernende, Klassen und Lehrpersonen selbst; Modulübersicht (Leitlinie, Gruppen, Abgrenzung), Register und ENTWURF-DATENMODELL W2 nachgeführt. DB-Standard E17 bleibt bis #43 offen.
- DS15 Seitenbreite um die Seitenart ergänzt: Info-Seiten bis Breit, Arbeitsseiten (auch Formulare und Detailseiten) bis Voll, schmale Seiten immer darstellungsoptimiert (EduKSX-UI #215).
- Dokumentierten Stack nachgeführt (#175): KONZEPT-STACK §3 (PHP 8.6 erschienen), §6 (Settings in Core 0.3.0 umgesetzt), §7 (Stand der Module 11.12.2026, Übergang auf PHP 8.5, Node 26, PostgreSQL 18 erledigt; verbleibende Abweichungen); STACK-GLOSSARY auf Glossary 0.22.0 und PHP 8.5.
- Blueprint auf 0.11.0 nachgeführt (#173): Prüfsummen der Blueprint-Dateien (`.github/blueprint/DATEIEN`), neue Einstellungen `release_workflow`, `eigene_dateien`, `[renovate]` mit Vorgabewert; `docs/GITHUB-ABLAUF.md` auf Vorlagenstand.
- Übersichtsseite: eigenes Icon für `healthcare` (Schild mit Herz, EduKSX-UI #202).
- `docs/LIZENZEN.md` neu erzeugt (Format von Blueprint 0.10.0 mit markiertem Block; Komponenten unverändert, #161).
- Blueprint auf 0.10.0 nachgeführt (#166): Release-Regel (finale Version nur mit leerem Meilenstein «X.Y.Z – …»), neuer Workflow `issue-status` (Status-Label beim Schliessen entfernen, bei offener Testliste wieder öffnen); `docs/GITHUB-ABLAUF.md` auf dem Stand der Vorlage, SECURITY.md mit «Report a vulnerability», `[datenschutz]` gemäss Projektstart und neu `docs/DATENSCHUTZ.md`; `pruefungen` als Pflichtprüfung vor dem Merge, ungenutzter Block «Deployment» in `blueprint.toml` ausgeschaltet.
- KONZEPT-DESIGN: DS35 Lucide-Bediensymbole über `@eduksx/ui`, Nutzung je Modul automatisch erfasst (EduKSX-UI #195).
- Blueprint auf 0.8.1 nachgeführt: Skripte, Workflows `pruefungen`, `konformitaet`, `codeql-erweitert`, neu `formatieren.py`; `blueprint.toml` mit `ci.umgebung` und `konformitaet.melden` (#159).
- KONZEPT-DESIGN: DS31 Seitenleiste aus dem Menü des INTRANET (EduKSX-UI #174).

### Hinzugefügt

- **Architekturbewertung Dezember 2026:** `docs/ARCHITEKTURBEWERTUNG-2026-12.md` mit drei Bildern (`docs/bilder/`) – Analyse der Plattform über neun Repositories (Basis, Frameworks, Schnittstellen, Deployment), 17 Befunde und 20 Vorschläge in vier Phasen. Gekürzte Fassung ohne Einzelheiten zu Sicherheit und Datenschutz; nichts umgesetzt.
- **Module `registry` und `healthcare` (#127, #151):** im Register und in der Modulübersicht mit Abgrenzung zu `connect`; Schlüssel
  `healthcare` statt `health` (Verwechslung mit `/health`). Entscheide zu `registry` vom 06.12.2026: Betriebsart, Lehrperson der
  Klasse, sonderpädagogische Massnahmen, Ereignisse (API B7), Löschfrist.
- **Personengruppen (#130):** KONZEPT-ROLLEN RO5 (Mitarbeitende und Behördenmitglied, englische Werte mit Edulog-Zuordnung, mehrere
  Gruppen je Person mit Zeitraum) und RO6 (Modul erhält nur Kontakte zugelassener Personengruppen).
- **Entwurf Datenmodell Kontakt-Kern (#124):** `docs/datenmodell/kontakt-kern.dbml` (DBML, 31 Tabellen, 16 Enums, Namen nach
  DB-Standard A1), `docs/datenmodell/README.md` (Arbeitsweise mit drawDB), `docs/ENTWURF-DATENMODELL.md` mit Datenarten und
  acht Widersprüchen zu beschlossenen Konzepten samt Richtungsentscheiden vom 28.11.2026 (Issues #126–#130); Vermerk «Datenmodell und Ansichten» in `AGENTS.md`. Status ENTWURF.
- **DS25 GUI-Prototypen live auf DEV (EduKSX-UI #131, 07.12.2026):** Lebenszyklus je Baustein mit Reiter «Verwendet in», SQLite auf dem eigenen DEV-Server mit Abgleich zu GitHub, alle 41 Bausteine aus dem INTRANET.
- **Konzept Codex (#119, Entscheide 26.11.2026):** neues `docs/KONZEPT-CODEX.md` mit CX1–CX8 – öffentlich wie Glossary
  (Funktionsliste ZU PRÜFEN), Anmeldung wie Glossary, Einbindung bei Gemeinden per JS-Baustein, iFrame oder API, eigenes
  CSS je Gemeinde nur für die Einbettung (Ausnahme DS14 zu DS4), optionale Mustersystematik mit Zuordnung und
  Deaktivieren; Plugins P9, Modulübersicht, README.
- **Übersichtsseite: Steckbriefe der Module (#117):** neuer Abschnitt «Steckbriefe» mit Eckdaten, «Macht / Macht nicht»,
  Verbindungen und offenen Punkten je Modul; erzeugt mit `scripts/site/steckbriefe.py` aus Modulübersicht, Register und
  Grafik; Modulkarten verlinken auf den Steckbrief; Test `tests/test_steckbriefe.py`.

### Geändert

- **Konzept Codex verschoben (#119, #121):** `docs/KONZEPT-CODEX.md` liegt neu im Repo EduKSX-Codex (inkl. §6 Aufnahme
  und Pflege der Dokumente, CX9–CX16); hier nur noch Verweise (README, Modulübersicht, Design DS14, Plugins P9).
- **Entscheide 26.11.2026:** KONZEPT-ANMELDUNG AN5 beschlossen (30 Tage Übergangsfrist; Sitzung 30 Min./8 Std./12 Std.; externe Passwortprüfung nur per Schalter); KONZEPT-ROLLEN: Befehl `eduksx:rollen-rechte`, Umsetzung in Core nach API G3 (Rechte, `abilities`, Matrix zuerst).
- **Schema S4 (`event.schema.json`):** optionales Feld `traceparent` (W3C Trace Context) für die Weitergabe des Traces
  in Ereignissen (KONZEPT-PROTOKOLLIERUNG §7); Beispiele gültig und ungültig.

- **Protokollierung:** Fristen sind Höchstfristen; Module dürfen kürzer aufbewahren (Glossary 14 Tage, Operation #19).
- **Inhalt und Abgrenzung `planner` (#115, Entscheide 26.11.2026):** `planner` führt Ferien, unterrichtsfreie Tage,
  Anlässe, Spezialwochen und Organisationsplanung; `connect` bleibt führend für das Schuljahr; `timetable` liest die
  Termine aus `planner`; Stellvertretungen in `staffing`. Modulübersicht, Register und Übersichtsseite nachgeführt.
- **Systemgrenzen `flow` (#112, Entscheide 26.11.2026):** `portal` erfasst Formulare, `flow` verarbeitet; `flow` ruft `sign`
  als Schritt auf; `flow` fachliche Abläufe, `connect`/EduKSX-Connectors technische Synchronisation; Jahreskalender
  in `planner`, nicht in `flow`. Modulübersicht (neuer Abschnitt `flow`, `planner`, `sign`, `portal`) und Register nachgeführt.
- **Modulübersicht (#111):** veralteten Hinweis «Icon noch nicht im Icon-Set» bei `flow` entfernt; das Icon liegt in EduKSX-UI.
- **Register:** `planner` aktiv mit Repo EduKSX-Planner (noch leer); Modulübersicht und Übersichtsseite nachgeführt.

## [0.4.0] – 2026-11-25

### Behoben

- **PoC Ident (#103):** `setup.py` schreibt `state.json` mit den Zugangsdaten des lokalen Test-Dienstkontos nur
  für den Besitzer lesbar (0600); die Datei bleibt per `.gitignore` ausserhalb des Repos.

### Geändert

- **Repository öffentlich (25.11.2026):** `blueprint.toml` `sichtbarkeit = "oeffentlich"`; damit gelten die
  «auto»-Werte für öffentliche Repos (Pflicht-PR, Secret Scanning, lineare Historie …); neu Workflow «CodeQL erweitert».
- **Blueprint aktualisiert (25.11.2026, #93):** Stand `dbf9372`; neue Skripte `einstellungen.py`, `konformitaet.py`,
  Workflows «Einstellungen anwenden», «Konformität prüfen» und «Branches aufräumen»; `CODE_OF_CONDUCT.md` ergänzt.
  `blueprint.toml`: Topics, Website `auto`, keine Umgebungen (reines Konzept-Repo).
- **Icons nur noch aus EduKSX-UI (22.11.2026):** `docs/assets/icons/` entfernt; die Modulübersicht verweist direkt auf
  `EduKSX-UI/icons/svg` (jetzt auch mit Flow und Planner), `poc/ident-zitadel/branding.py` nennt EduKSX-UI als Quelle.

### Neu

- **Qualitätsziele (25.11.2026, #80):** `docs/KONZEPT-QUALITAET.md` mit QZ1–QZ4 – p95 300 ms (öffentlich lesen),
  800 ms (angemeldet, schreiben), über 5 s als Auftrag; Lastannahmen; Verfügbarkeit zentral 99,5 %, isoliert 99 %,
  Ident 99,9 %, Wartungsfenster So 03:00–05:00; PHPStan 7 (neu 8), Abdeckung 80 %, Sicherheitsupdates innert 7 Tagen;
  interne Ziele mit Issue bei Verfehlen. KONZEPT-STACK §5 und Plattform §6 nachgeführt.
- **Protokollierung und Fehlersuche (25.11.2026, #76):** `docs/KONZEPT-PROTOKOLLIERUNG.md` mit PR1–PR4 – keine eigene
  Fehlerverfolgung, Alarme über den Betrieb; Debug in prod nur je Organisation, 60 Minuten, Super-Admin; Fristen
  Anwendung/Jobs 30 Tage, Zugriff 90 Tage, Sicherheit 1 Jahr; Protokollpaket statt Fernzugriff bei Selbst-Hosting;
  Maskierung und `traceparent` als Core-Bausteine. API C7 BESCHLOSSEN.
- **Rollen und Rechte (25.11.2026, #77):** `docs/KONZEPT-ROLLEN.md` mit RO1–RO4 – Standardrollen `reader`, `editor`,
  `admin`; Rechte `<ressource>.<aktion>` mit Fachaktionen; Feldgruppen (`*_sensitive`) und Geltungsbereiche
  (Organisation, Einheit, Gruppe, eigene Daten) als Core-Baustein; Minderjährige nur eigene Daten bzw. Eltern über
  Portal (löst W7); Befristung, Stellvertretung, Austritt, Rezertifizierung; Beispielmatrix Glossary. Steckbrief-Schema
  mit `abilities`, `classification` nach Kanton ZH; `ops-instances` Rechte im Plural. API C2, DB B4 verweisen darauf.
- **Datenschutz Kanton Zürich (25.11.2026, #78):** `docs/KONZEPT-DATENSCHUTZ-ZH.md` mit DZ1–DZ5 – Zuordnung der
  Datenklassen zu den Stufen des Kantons (löst W1), Vorlage `docs/vorlagen/AUFTRAGSBEARBEITUNG-ZH.md` auf Basis der AGB
  Datenbearbeitung durch Dritte mit Checklisten-Abgleich, Anbieter (Cloudflare nur öffentliche Inhalte), «anbieten, dann
  löschen» mit Export PDF/A + CSV, Nachweis ISMS je Modul. DB-Standard 1.5 (B2, B3, DB-E19, DB-E20), Plattform §6,
  Modulvorlage.
- **Technologie-Stack (25.11.2026, #79):** `docs/KONZEPT-STACK.md` mit ST1–ST5: Inertia, React, TypeScript,
  Tailwind und `@eduksx/ui` als Vorgabe; Mindestversionen PHP 8.5, Laravel 13, Node 26, PostgreSQL 18 ab 31.12.2026;
  Wechsel bei Ende der Fehlerkorrekturen; `composer ci:check` und Feature-Schalter (aus dem Glossary) in Core.
  Plattform §6, Modulvorlage und README verweisen darauf.
- **Übersichtsseite auf GitHub Pages (25.11.2026, #96):** `site/index.html` im EduKSX-CI (Tokens und Icons aus
  EduKSX-UI, Inter selbst gehostet, Hell/Dunkel): beschlossener Stack, Auslieferung, Module, Grafik «Wie die Module
  zusammenarbeiten» (aus MODULE-UEBERSICHT §2–4), Grundsätze und offene Punkte aus 0.4.0. Erzeugt mit
  `scripts/site/build_site.py`. Pages veröffentlicht nur noch `site/` (`[pages] ordner`), nicht mehr `docs/`.
  Modulkarten verlinken die GitHub Page des Moduls (bisher nur Glossary) bzw. das Repo.
- Modulregister und Modulübersicht: sichtbare Namen nach Entscheid M1 (`EduKSX-<Begriff>` mit deutschem Untertitel);
  neues Modul `planner` EduKSX-Planner «Jahresplanung», Abgrenzung zu `flow` OFFEN.
- **KONZEPT-DESIGN DS7–DS11 (22.11.2026):** axe-core «serious»/«critical» sofort Fehler, Musterseite als Testseite in
  EduKSX-UI (DS7); Farbschema-Umschalter (DS8), Pflicht-Ansichten und Vollbild (DS9), Icon-Konzept (DS10) und
  mitgelieferte Themes EduKSX, Hoher Kontrast, Violett (DS11), GUI-Profile (DS12) und GUI-Tester (DS13) aus den
  Ideen EduKSX-UI #17–#23; Marke links oben nach
  KONZEPT-MARKE M3 (EduKSX-Wortmarke oder eigenes Logo).
- **Konzept Design-System und Themes (#75):** `docs/KONZEPT-DESIGN.md` – CI für Aussehen, `@eduksx/ui` für Bedienung;
  `tokens.json` (DTCG) mit Build und Kontrasttest; Repo EduKSX-UI (MIT); ganzes Theme je Organisation, aktivierbar erst
  nach bestandener Kontrastprüfung; Intranet auf EduKSX-Standard mit SekBülach als Theme; axe-core in der CI.
- **Konzept Anmeldung (W11):** `docs/KONZEPT-ANMELDUNG.md` – lokales Login als Standard (Regeln aus dem Glossary plus
  NIST SP 800-63B-4: 15/12 Zeichen, Passkeys, keine Zeichenregeln), Ident/Entra/Google optional; bei aktivem Anbieter
  lokal nur zwei Notfallkonten, Umschalten erst nach Probeanmeldung.
- **Konzept Notfall (W8):** `docs/KONZEPT-NOTFALL.md` – Wiederinbetriebnahme bei fehlendem Register, Schlüssel oder
  Sicherung (N1–N6), Wiederherstellungsblatt, Sperre älterer Sicherungen statt Wiederkehr gelöschter Daten.
- **Folge-Issue #83:** Folgeprojekte mit den Entscheiden 0.4.0 abgleichen.

### Geändert

- **Sicherung (#74, DB-E18):** RPO/RTO bleiben, PITR für PostgreSQL im Betrieb (Operation); Restore-Test monatlich
  automatisch mit Prüfprotokoll; Dateien mit Objektversionierung + restic; Wiederherstellung einer Organisation Pflicht
  für zentrale Module; Historie `source = restore`.
- **DB-Standard 1.4 (#73):** Pflichtspalten je Tabellenart (A3a, DB-E14), Fristen der Historie und Protokolle (B9,
  DB-E15), Mehrsprachigkeit präzisiert – Sprachen de/fr/it/en, Abkürzungen übersetzbar, Sprachkennzeichnung,
  `translation_status`, maschinell nur mit Hinweis (D1, DB-E16) –, gemeinsame Stammdaten: Codelisten in Core,
  Organisationsdaten in `connect` (E4, DB-E17); API A4 ergänzt; Steckbrief-Schema mit `locales` (abwärtskompatibel).
- **API-Standard 1.3 (#72):** G4 API-First – Vertrag zuerst und jede Fachfunktion als API-Operation mit demselben
  Service und derselben Policy (verbindlich), headless erlaubt; automatische Prüfung Route ↔ `operationId`; interne
  APIs mit `x-eduksx-internal` (API-E38).
- **Plattform S1 und Prüfliste §6 (W11):** Anmeldung nicht mehr nur über Ident; lokales Login als Standard.
- **Plattform 7.2, 7.4, S5 (W3):** Werkzeuge nur noch in 7.3a; 7.4 als Anforderungen, Stufe-2-Werkzeuge nur Kandidaten;
  OpenTelemetry als Schnittstelle; Leitstand ohne eigene Werkzeugliste.
- **DB-Standard B3, C2:** Notfallweg N3 für das Löschregister; Beispiel WAL-G/pgBackRest für PITR.
- **Ident I8 (W9) beschlossen**, **Core C7 (W4)** an Fahrplan angeglichen, **Selbst-Hosting 4.3a** Löschregister.
- **Register (W13):** EduKSX-Connectors und EduKSX-Prototyp als «kein Modul»; `time`, `connect`, `shop` aktiv mit Repo;
  Repo EduKSX-Ident (statt EdukSX-Ident) – übernommen aus PR #57, #58, #59, #64.
- **Gesamtprüfung (#71):** `docs/GESAMTPRUEFUNG-0.4.0.md` – Widersprüche W1–W14 zur Entscheidung, veraltete Stellen
  R1–R8; redaktionell nachgeführt: Plattform (Kopf, Stufe 0), Core (§5, C7), Register und Modulübersicht (Core 0.2.0),
  Ident (Schritte P1/P5 in 4.1, Ergebnisse in 4.3, Reihenfolge 2.1–2.3), Übergabe.
- **Erweiterungsrunde 0.4.0 (#70):** neues Label `konzept-erweiterung` neben `konzept-anpassung` (README,
  CONTRIBUTING): neue Themen und Präzisierungen ohne Änderung des Beschlossenen, Freigabe je Issue, nicht rückwirkend;
  nach Release 0.4.0 wieder eingefroren. Lückenanalyse `docs/LUECKENANALYSE-0.4.0.md`, Issues #71–#80 im Meilenstein
  «0.4.0 – Konzept erweitert».
- **Stack-Übersicht Glossary (#68):** `docs/STACK-GLOSSARY.md` mit Diagrammen zu Anwendung und Auslieferung von
  EduKSX-Glossary; Verweis in der Modulübersicht. Nur Dokumentation, Konzept unverändert.
- **DB-Standard 1.3 und API-Standard 1.2 (#65):** zu jedem englischen Namen eine deutsche Beschreibung, verbindlich für
  alle EduKSX-Projekte – Tabelle (Kurzbeschreibung, Geltungsbereich, Herkunft/Verwendung), Spalte und API-Feld
  (Begriff, Herkunft/Verwendung, Datenklasse), Labels je Status- und Art-Wert (`x-eduksx-labels`); DB A8, API A8,
  Entscheide DB-E13 und API-E37. Modulregister: Schlüssel `flow` (EduKSX-Flow).

### Geändert

- **Lizenz `spec/`:** zusätzlich MIT (Doppellizenz `GPL-3.0-or-later OR MIT`, `spec/LICENSE`), damit `eduksx/core` (MIT) die Schemas ausliefern kann.

### Geändert

- **Redaktionell:** Repo EdukSX-Ident im Register und in der Modulübersicht; Issue-Tabellen in KONZEPT-CORE und KONZEPT-IDENT nachgeführt; Name des Konformitätstests in KONZEPT-CORE korrigiert (`AssertsConformance`).
- **Repo:** Python-Cache (`tests/__pycache__/`) nicht mehr eingecheckt, `.gitignore` ergänzt.

## [0.3.0] – 2026-11-13

### Neu

- **Konzept abgeschlossen und eingefroren:** Leitstand L3–L6, Selbst-Hosting SH-E9–SH-E12, Plugins P3–P8, Ident I2–I4, I6, I7, I11 beschlossen; Änderungen ab jetzt nur über Issues mit Label `konzept-anpassung` und Freigabe (README, CONTRIBUTING). Offene Punkte aus der Umsetzung im Meilenstein «Anpassungen aus der Umsetzung» (#22, #34–#37, #43, #51, #52); #29/#30 an MarKusSX-Operation übergeben.

### Neu

- **PoC Ident mit Zitadel, Durchgang 1 (#36):** Werkzeuge in `poc/ident-zitadel/`, Ergebnisse in KONZEPT-IDENT §4.3.

### Geändert

- **Plattform §9.2–9.7 entschieden:** Ident zentral mit Trennung auf Wunsch, Leitstand als eigene Anwendung, zuerst zentral, Kubernetes ab > 30 isolierten Instanzen, Unterdomain mit optionaler eigener Domain, Lizenz «Bibliotheken MIT, Module AGPL-3.0» (Glossary wechselt, Glossary #336).
- **Betrieb Stufe 1 (§7.3a, #29, #30):** Quelle ist das Repo MarKusSX-Operation (Komodo, Caddy, 1Password, VictoriaLogs, Backrest); Widerspruch zum DB-Standard C2 (PITR, RPO) als Prüfauftrag festgehalten.
- **Core-Fahrplan (KONZEPT-CORE 4.1a):** 0.2 ohne Ident (Steckbrief/`/health`, S4-Empfang, `data_changes`, Schemas), 0.3 nach dem PoC (OIDC, JWT, Standardtabellen); Issues EduKSX-Core #13–#16.
- **Modulregister:** `core` aktiv (0.1.0), `codex` aktiv (Repo EduKSX-Codex).
- **Konzepte Leitstand (#48), Selbst-Hosting (#40), Plugins (#44):** ops = Kunden und Kundeninstanzen, Technik bei MarKusSX-Operation; Suite-Paket in neuem Repo EduKSX-Suite (SQLite je Modul, Update-Dienst mit «nur Korrekturen automatisch», tägliche Sicherung, VM-Vorlage); Plugins als Manifest im Steckbrief plus Web-Komponenten. Schema: Abschnitt `ui` im Steckbrief, Instanz-Token in S6 (abwärtskompatibel).
- **Modulübersicht:** `docs/MODULE-UEBERSICHT.md` – Zweck, Kurzbeschreibung, Systemgrenzen und Icons aller Module, Gruppen, Integration über Plugins (Entwurf); Register mit `connect`, `licence`, `portal`, `shop`, `sign`, `time` und neu `staffing` (Einsatzplanung) als geplant.
- **Selbst-Hosting (#40):** Anmeldung ohne Ident – lokale Konten mit zweitem Faktor, optional Entra/Google per OIDC; Ausnahme in Plattform S1, Baustein im Core-Fahrplan.

## [0.2.0] – 2026-11-13

### Neu

- **Konzept Core abgenommen (#27):** `docs/KONZEPT-CORE.md` – Umfang `eduksx/core` 0.1, Herauslöse-Plan aus dem Glossary, Entscheide C1–C11 beschlossen (C11: Schemas aus `spec/`).
- **Schnittstellen als Schemas (#3):** `spec/v1/` – JSON Schemas für Claims (S1), Ereignisse und Signatur (S4), Steckbrief und `/health` (S5), OpenAPI 3.1 für Heartbeat und Aufträge (S6), je mit gültigen und ungültigen Beispielen; Versionierung in `spec/README.md`. Festlegungen SP1–SP8 beschlossen: Ereignisarten von Ident mit Modulschlüssel (`ident.user.deleted`), Feld `role` in `eduksx_orgs`, Signaturformat `t=…,v1=…`; Plattform S1/S4 angeglichen.
- **Konzept Ident (#25):** `docs/KONZEPT-IDENT.md` – Aufbau mit Zitadel und Ident-Brücke, Anbindung Edulog (SAML, Attribute, Rollen), Entscheide I1–I11, Drehbuch für den Proof of Concept mit Abbruchkriterien; als Drehbuch abgenommen, Durchführung in #36.
- **Konzept Modulvorlage (#28):** `docs/KONZEPT-MODULVORLAGE.md` – Ablauf «neues Modul anlegen», Inhalt eines neuen Moduls; Vorlagen für Verzeichnis der Bearbeitungen und Datenschutz-Folgenabschätzung unter `docs/vorlagen/`; M1–M5 beschlossen, Probe-Modul in #37.
- **Prüfaufträge (#13, #16):** `docs/PRUEFAUFTRAG-RLS.md` (Vorgehen und Prototyp für Row-Level Security) und `docs/PRUEFAUFTRAG-DPOP-MTLS.md` (Variantenvergleich, Empfehlung: kurze JWT mit `private_key_jwt`, DPoP vor mTLS); Entscheide bleiben ZU PRÜFEN.

### Geändert

- **Prüfungen:** Tests prüfen die Schemas unter `spec/` (neue Prüf-Abhängigkeit `jsonschema`, MIT, `requirements-pruefung.txt`, in `docs/third-party.json`); CI installiert sie und ruft `python` statt `python3` auf (Windows-Runner).

## [0.1.0] – 2026-11-13

### Neu

- **Plattform-Konzept abgenommen (#2, #4):** Bausteine, Schnittstellen S1–S8, Prüfliste für Module; offene Entscheide §9.2–9.7 bleiben offen.
- **Ident mit Zitadel:** Identity-Provider entschieden (Plattform 4.1, §9.1), vorbehaltlich Proof of Concept (#25); Plan B Keycloak.
- **Modulregister:** `docs/REGISTER-MODULE.md` als einzige Quelle der Modulschlüssel für DB- und API-Standard; interne Schlüssel englisch (`recht` → `codex`, `stundenplan` → `timetable`, `leitstand` → `ops`), Marketingnamen frei. DB-Standard 1.2.1, API-Standard 1.1.1 (redaktionell), Entscheide als `DB-E<n>` bzw. `API-E<n>`.
- **Core als Bibliothek:** Plattform 4.3 – `eduksx/core` ist kein Dienst; bringt Standardtabellen je Modul-Schema mit, Stammdaten in Ident (DB-E12).
- **API-Standard 1.1 (#18):** nach Architektur-Review – Stufen für schlanke Umsetzung, Modulschlüssel als Namensraum der Suite, gemeinsame Bausteine, korrigierte ETag-, Lösch- und Sync-Regeln, Datenschutz nach DSGVO/IDG, Sicherheitsnachweis mit ASVS, Scan und Pentest, Konformitätstest.
- **API-Standard (#15):** Regeln für die Schnittstellen aller Module (`docs/KONZEPT-API-GUIDELINE.md`) – Entwurf, Fehler, Pagination, Idempotenz, Sicherheit und Datenschutz, Versionierung, OpenAPI und Tests; abgeglichen mit gängigen Richtlinien und den Empfehlungen des Bundes, verlinkt aus der Prüfliste der Plattform.
- **DB-Standard (#9, #11, #20):** Regeln für Datenbank, Migrationen und Modelle aller Module (`docs/KONZEPT-DB-GUIDELINE.md`), verlinkt aus der Prüfliste der Plattform; Version 1.1 gegliedert in Grundregeln, Sicherheit und Datenschutz, Betrieb und Sprachen; Version 1.2 mit Teil «Modularität und Zusammenführbarkeit» und Datenschutzregeln nach IDG, DSG und DSGVO.
