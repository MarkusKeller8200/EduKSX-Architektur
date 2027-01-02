# Konzept: Seiten für Administration, System und Entwickler aus dem Core (#499)

Stand: 31.12.2026 · Status: **BESCHLOSSEN** am 31.12.2026 (Kacheln); Datenschutzprüfung P6 für Etappe 1 eingearbeitet

Ergänzt [KONZEPT-CORE](KONZEPT-CORE.md) und [KONZEPT-MODULVORLAGE](KONZEPT-MODULVORLAGE.md) §4.5 bis §4.7. Stufen der
Verbindlichkeit nach [KONZEPT-VORLAGE](KONZEPT-VORLAGE.md). Umgesetzt wird erst, was als Issue mit `_1 bereit`
freigegeben ist.

## 1. Ziel

Jedes Modul mit Oberfläche zeigt dieselben Seiten für Administration, System und Entwicklung am selben Ort. Heute bauen
Glossary, Registry und Intranet sie je selbst, obwohl die Logik meist schon in `eduksx/core` liegt.

**Auftrag:** Projektverantwortliche:r, 31.12.2026. Gewünscht waren Sitemap, Berechtigungen und Rollen, Datenbankschema,
API und Umgebungsvariablen, verteilt auf drei Menüs. Nach der Durchsicht der drei
Module ist per Kachel der Umfang «Alle, in Etappen» gewählt.

**Nichtziele:**

- Fachliche Seiten (Begriffe, Ferien, Übersetzungen, Fachanwendungen) bleiben im Modul.
- Die Übersicht der Administration bleibt im Modul; sie zeigt Zahlen des Fachs (MV2).
- Updates aus der Administration anstossen: eigener Entscheid in EduKSX-Core #98.
- Öffentliche Pflichtseiten (MV8, W1 bis W13) bleiben, wie sie sind.
- Der Core liefert keine eigene Anwendung und keine Navigation (KONZEPT-CORE §1); er liefert Menüeinträge als Daten.

## 2. Ablauf

Das Modul führt in der Administration drei Gruppen. Eine Person sieht nur Einträge, für die sie das Recht hat; eine
Gruppe ohne sichtbaren Eintrag erscheint nicht. Das Modul fügt eigene Einträge in dieselben Gruppen ein und schaltet
Seiten aus, die es nicht braucht.

Stand der Module: Durchsicht der Hauptzweige am 31.12.2026. «Logik» heisst: Klassen vorhanden, aber keine fertige Seite.

### 2.1 Administration

| Nr. | Seite | Heute in | Stand im Core | Etappe | Status |
| --- | --- | --- | --- | --- | --- |
| A1 | Berechtigungen und Rollen, mit «Zugriff je Seite» | Glossary, Registry | Seiten mit «Zugriff je Seite» (0.16.0) | 1 | 🟢 Erledigt (Core: EduKSX-Core #601, 0.16.0) |
| A2 | Sitemap | alle drei | Route und Daten; Darstellung in `@eduksx/ui` (0.16.0) | 1 | 🟢 Erledigt (Core: EduKSX-Core #602, 0.16.0) |
| A3 | Benutzer und Konten | alle drei | Logik | 2 | Offen (EduKSX-Core #679) |
| A4 | Rollenanträge | Glossary, Registry | Logik | 2 | Offen (EduKSX-Core #679) |
| A5 | Servicekonten | Glossary, Intranet; Registry geplant | Logik | 2 | Offen (EduKSX-Core #679) |
| A6 | Einstellungen | alle drei | Logik | 2 | Offen (EduKSX-Core #679) |
| A7 | Auskunft an Personen | Registry, Intranet | Logik `PersonalData` (0.21.0), Seite fehlt | 4 | Offen (EduKSX-Core #681) |
| A8 | Archiv | Intranet | Logik | 4 | Offen (EduKSX-Core #681) |
| A9 | Papierkorb | Glossary, Intranet | Logik `Trash` (0.21.0), Seite fehlt | 4 | Offen (EduKSX-Core #681) |

### 2.2 System

| Nr. | Seite | Heute in | Stand im Core | Etappe | Status |
| --- | --- | --- | --- | --- | --- |
| S1 | Systemzustand und Prüfungen | alle drei | Route und Daten (0.16.0) | 1 | 🟢 Erledigt (Core: EduKSX-Core #603, 0.16.0) |
| S2 | Sicherungen | alle drei | Seite vorhanden | 3 | Offen (EduKSX-Core #680) |
| S3 | Mail: Verbindungen, Testmail, Protokoll | Glossary, Registry | Logik und Routen | 3 | Offen (EduKSX-Core #680) |
| S4 | Sicherheitsprotokoll | Intranet | Logik | 3 | Offen (EduKSX-Core #680) |
| S5 | Warteschlange, fehlgeschlagene Aufträge | Registry; Glossary nur Mails | nur Prüfung | 3 | Offen (EduKSX-Core #680) |
| S6 | Löschfristen, Vorschau | Registry | fehlt (EduKSX-Core #595) | 4 | Offen (EduKSX-Core #681) |

### 2.3 Entwickler

| Nr. | Seite | Heute in | Stand im Core | Etappe | Status |
| --- | --- | --- | --- | --- | --- |
| D1 | Umgebungsvariablen | Registry (eigene Seite), Glossary (Einstellungen), Intranet (System) | Route und Daten, eigenes Recht (0.16.0) | 1 | 🟢 Erledigt (Core: EduKSX-Core #604, 0.16.0) |
| D2 | Datenbankschema: Diagramm, Tabellen, SQL nur mit Struktur | Glossary (öffentlich) | Route und Daten, öffentliche Fassung je Modul (0.16.0) | 1 | 🟢 Erledigt (Core: EduKSX-Core #605, 0.16.0) |
| D3 | API-Beschreibung | Glossary (Scalar, Swagger), Registry und Intranet (eigene Seite) | Route und Daten für Scalar und Swagger UI (0.16.0) | 1 | 🟢 Erledigt (Core: EduKSX-Core #606, 0.16.0) |
| D4 | Laufzeit: Versionen, Treiber, Schalter, Migrationen | Registry | fehlt | 3 | Offen (EduKSX-Core #680) |

### 2.4 Regeln

| Nr. | Regel | Verbindlichkeit |
| --- | --- | --- |
| ADS1 | **Recht statt Rolle:** Jede Seite hat ein Recht aus dem Manifest. Menü, Route und Sitemap prüfen dasselbe Recht (S3 der Modulvorlage). `administration.access` allein öffnet keine Seite mit Werten der Umgebung, Protokollen oder Personendaten. | BESCHLOSSEN 31.12.2026 |
| ADS2 | **Ab Werk aus:** Das Modul schaltet jede Seite einzeln ein. Ohne Schalter gibt es weder Route noch Menüeintrag. Eine eingeschaltete Seite ohne Recht hält den Start an. | BESCHLOSSEN 31.12.2026 |
| ADS3 | **Geheimnisse bleiben auf dem Server:** Geheime Werte erscheinen nur als «gesetzt» oder «nicht gesetzt», ohne Länge und ohne Anfang. Im Zweifel gilt ein Wert als geheim. Massgebend ist die strengere Fassung von Core und Registry; sie werden zusammengeführt. | BESCHLOSSEN 31.12.2026 |
| ADS4 | **Nur lesen:** Umgebung, Schema und Laufzeit lassen sich ansehen, nie ändern. | BESCHLOSSEN 31.12.2026 |
| ADS5 | **Keine Daten im Schema:** D2 zeigt Tabellen, Spalten, Schlüssel und Beschreibungen, nie Inhalte und keine Anzahl Zeilen. | BESCHLOSSEN 31.12.2026 |
| ADS6 | **Bestehende Regeln gelten weiter:** keine Rohprotokolle (MV3), Sicherungen als Liste (MV4), Pfad `/admin` mit zweitem Faktor (MV1). S5 zeigt Art, Zeitpunkt und Fehlerklasse eines Auftrags, nie dessen Inhalt. | BESCHLOSSEN 31.12.2026 |
| ADS7 | **Frische Bestätigung:** D1 verlangt einen frischen zweiten Faktor, wie heute in der Registry. Antworten werden nicht zwischengespeichert (`no-store`). | BESCHLOSSEN 31.12.2026 |
| ADS8 | **Werte der Umgebung nur auf D1 (Auflage 51):** S1 und alle anderen Seiten zeigen höchstens «gesetzt» oder «nicht gesetzt». | BESCHLOSSEN 31.12.2026 (P6) |
| ADS9 | **Positivliste (Auflage 53):** D1 zeigt den Wert nur bei Variablen, die der Core oder das Modul ausdrücklich als sichtbar führt. Unbekannte Namen gelten als geheim. Benutzernamen, Zugangsdaten in Adressen, Werte der Abfrage und nicht sauber lesbare Adressen bleiben verborgen, ebenso Mailadressen ausser bestätigten Funktionsadressen. Vorgaben und Beispiele folgen denselben Regeln. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS10 | **Aufruf im Protokoll (Auflage 52):** Jeder Aufruf von D1 steht im Sicherheitsprotokoll, ohne Werte. Der Verlauf im Browser ist verschlüsselt. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS11 | **Eigenes Recht für D1 (Auflage 54):** D1 hat ein neues Recht, das keine Rolle von selbst erhält. So schaltet kein Update die Seite in einer Produktion still frei. Andere Entwicklerrechte bleiben in der Produktion gesperrt, wo sie es heute sind. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS12 | **Öffentliches Schema (Auflage 55):** Öffentlich sind nur Tabellen des Fachs, die das Modul einzeln freigibt, nie jene für Konten, Anmeldung, Rechte, Protokolle und Token. Neue Tabellen bleiben ohne Freigabe verborgen. D2 liest nur das eigene Schema; Vorgabewerte erscheinen nur, wenn sie keine Inhalte verraten. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS13 | **Sichtbarkeit der API (Auflage 56):** Ohne Anmeldung sichtbar ist nur die Beschreibung öffentlicher Operationen. Interne entfernt der Server aus allen Ausgaben gleich. Die vollständige Fassung verlangt das Entwicklerrecht. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS14 | **Ausprobieren (Auflage 57):** Scalar und Swagger UI senden nie die laufende Sitzung mit, nur ein bewusst eingegebenes Token, das die Seite nicht speichert. Schreibende Aufrufe sind in der Produktion ab Werk aus. Telemetrie, Proxy, KI-Funktionen, fremde Schriften und Prüfdienst sind aus, gesichert durch CSP und Test. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS15 | **Mehrere Organisationen (Auflage 58):** D1, S1 und die nicht öffentliche D2 gelten für die ganze Instanz. Auf Instanzen mit mehreren Organisationen sieht sie nur der Betrieb. | BESCHLOSSEN 31.12.2026 (P6) |
| ADS16 | **«Zugriff je Seite» (Auflage 59):** Die Seite nennt Rollen, keine Personen. Anzahlen je Rolle verlangen das Recht der Benutzerverwaltung. Weitere Wege zu denselben Daten (PDF, Export) stehen dabei. | BESCHLOSSEN 31.12.2026 (P6) |

## 3. Entscheide

| Nr. | Frage | Optionen | Vorschlag | Status |
| --- | --- | --- | --- | --- |
| ADE1 | Umfang | alle 19 Punkte in Etappen / nur die fünf gewünschten / nur System und Entwickler | alle, in Etappen | BESCHLOSSEN 31.12.2026 (Kachel) |
| ADE2 | Namen der drei Menüs | «Administrator», «System», «Developer» / «Administration», «System», «Entwickler» | «Administration», «System», «Entwickler»: So heissen die Einträge heute in den Modulen | BESCHLOSSEN 31.12.2026 (Kachel) |
| ADE3 | Umgebungsvariablen in der Produktion | nur Name und «gesetzt / nicht gesetzt», unter System / wie auf TEST / gar nicht | wie auf TEST: nicht geheime Werte sind sichtbar, Geheimnisse und Angaben zu Personen bleiben verborgen (ADS3); mit eigenem Recht und frischem zweitem Faktor (ADS7) | BESCHLOSSEN 31.12.2026 (Kachel) |
| ADE4 | Wer sieht das Datenbankschema? | nur mit dem Entwicklerrecht; ein Modul kann es zusätzlich veröffentlichen / immer öffentlich / nur mit dem Entwicklerrecht, ohne Ausnahme | nur mit dem Entwicklerrecht, Veröffentlichen als Schalter des Moduls. Das Glossary behält so seine öffentliche Seite | BESCHLOSSEN 31.12.2026 (Kachel) |
| ADE5 | Darstellung der API | Scalar, Swagger als Schalter / nur Scalar / beide immer | beide immer: Scalar unter `/api/docs`, Swagger unter `/api/swagger` (API D4 angepasst) | BESCHLOSSEN 31.12.2026 (Kachel) |
| ADE6 | Woher kommt die Oberfläche? | Core liefert Route, Recht und Daten, `@eduksx/ui` den Baustein / fertige Blade-Seiten im Core / nur Logik, Seite im Modul | Core und `@eduksx/ui` (§4.1). Blade-Seiten fielen aus dem Aussehen der Module | BESCHLOSSEN 31.12.2026 (Kachel) |

## 4. Umsetzung

### 4.1 Aufteilung

| Ort | Aufgabe |
| --- | --- |
| `eduksx/core` | Route, Prüfung des Rechts, Daten als feste Feldliste, Aktionen, Menüeinträge als Daten |
| `@eduksx/ui` | ein Baustein je Seite, ohne Kenntnis von Inertia; Barrierefreiheit nach WCAG 2.1 AA |
| Modul | schaltet Seiten ein, ordnet Rechte zu, bindet den Baustein in seinen Rahmen ein, ergänzt eigene Einträge |

Der Core bleibt frei von React. Er übergibt die Daten an eine Ansicht, die das Modul nennt. Bestehende Blade-Seiten
(Rechteverwaltung, Sicherungen) bleiben, bis der Baustein in `@eduksx/ui` sie ablöst; Adressen und Rechte ändern dabei
nicht. Ob die Darstellung von D2 (Mermaid) und D3 (Scalar, Swagger UI) als Abhängigkeit in `@eduksx/ui` gehört oder erst
beim Öffnen der Seite geladen wird, ist wegen Grösse und Lizenz **ZU PRÜFEN**. Alle Dateien kommen vom eigenen Server.

### 4.2 Etappen

| Etappe | Inhalt | Voraussetzung | Status |
| --- | --- | --- | --- |
| 1 | Gerüst für die drei Menüs; A1, A2, S1, D1, D2, D3 | Freigabe je Issue | In Arbeit: Core 🟢 Erledigt (0.16.0), `@eduksx/ui` 🟢 Erledigt (0.19.0); Module offen |
| 2 | A3 bis A6 | Etappe 1 | Offen (EduKSX-Core #679) |
| 3 | S2 bis S5, D4 | Etappe 1; für S3 EduKSX-Core #390 | Offen (EduKSX-Core #680) |
| 4 | A7 bis A9, S6 | Etappe 1; für S6 EduKSX-Core #595; für A7 bis A9 je ein Plan mit Datenschutzprüfung | Offen (EduKSX-Core #681) |

Je Etappe: zuerst Core und `@eduksx/ui`, danach ein Modul auf test (Vorschlag: Registry, weil sie die meisten Seiten
hat), dann die übrigen. Ein Modul löscht seine eigene Seite erst, wenn die gemeinsame dort im Test bestanden hat.

### 4.3 Sicherheit und Datenschutz

- Etappe 1 zeigt mit Ausnahme von A1 keine Personendaten. Werte der Umgebung können Angaben zu Personen enthalten, etwa
  eine Mailadresse; solche Werte bleiben verborgen (ADS3).
- Umgebung, Schema und Versionen helfen auch Angreifenden. Darum gelten eigene Rechte
  und ADS7. Die Werte sind auch in der Produktion sichtbar (ADE3): vertretbar mit ADS8 bis ADS11. Das Restrisiko
  (Hostnamen, Pfade, Versionen; wer das Recht hat und wie oft es überprüft wird) gehört in die Folgenabschätzung bzw. das
  Betriebskonzept des Moduls (Auflage 60).
- Die Registry sperrt ihr Entwicklerrecht in der Produktion. Vor der Übernahme von D1 passt sie AD12 und ihre
  Auflagen 89, 1165 und 1169 mit eigenem Entscheid an.
- S1 fragt GitHub nach neuen Versionen nur, wenn der Betrieb es einschaltet; ab Werk aus (Auflage 61).
- Das Menü «Entwickler» gibt es damit auch in der Produktion. Für D2 und D4 gilt dort dasselbe wie auf TEST (EMPFOHLEN).
- A3, A7 und S4 zeigen Personendaten; A7 kann besonders schützenswerte enthalten. Vor dem Bau der Etappen 2 bis 4 prüft
  der Datenschutz den Plan. Etappe 1 ist geprüft (P6, 31.12.2026): «unbedenklich mit Auflagen» ([Register](DATENSCHUTZ-AUFLAGEN.md)). Das
  Urteil gilt für den Plan, nicht für die Umsetzung.

Regeln zu den offenen Fragen der Etappen 2 bis 4. «BESCHLOSSEN» verweist auf eine bestehende Regel oder auf den Entscheid
vom 01.01.2027 (Kacheln, #523) oder vom 02.01.2027 (Kacheln zu EduKSX-Core #679 bis #681). Die Etappen sind nicht gebaut. Datenschutzprüfung des Plans am 01.01.2027 (P15): «mit Auflagen», eingearbeitet. Für A7 und A9 sind die
Grundlagen seit EduKSX-Core 0.21.0 vorhanden (EduKSX-Core #657, #658), die Seiten fehlen.

| Nr. | Seite | Zu klären | Regel | Grundlage | Status |
| --- | --- | --- | --- | --- | --- |
| E2-1 | A3 | Sicht und Felder | Nur Konten der eigenen Organisation, feste Feldliste. Sperren und Zurücksetzen nach Rang; geschützte Konten zu zweit | Core `AccountManagement`; KONZEPT-ANMELDUNG ZF1 bis ZF11, RG1 bis RG10 | BESCHLOSSEN (§3b, §3c) |
| E2-2 | A4 | Sicht und Felder | Nur die Rechteverwaltung der betroffenen Organisation. Person, Rolle, Geltungsbereich, Befristung, beantragende Person, Zeitpunkt, Status; Grund aus einer festen Auswahl (z. B. Stellvertretung, neue Funktion), ohne Gründe zu Gesundheit oder Familie; kein Freitext. Gilt für Anträge in einer Organisation; die Bewerbung für fachliche Plattformrollen regelt KONZEPT-ROLLEN FP4. Der Grund steht nicht im Protokoll und endet mit dem Entscheid oder Verfall; der übrige entschiedene Antrag bleibt 30 Tage (Kachel 02.01.2027) | KONZEPT-ROLLEN E41; Datenminimierung | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #679) |
| E2-3 | A4 | Frist für Rollenanträge | Ein offener Antrag verfällt nach 30 Tagen (wie eine offene Kontoanfrage, RG3) und steht im Protokoll. Verfallene Anträge werden nach 30 Tagen aus dem Bestand gelöscht; Frist im Protokoll nach DB B9 | Ändert für offene Anträge «bleibt offen» (KONZEPT-ROLLEN §8b P3) | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E2-4 | A4 | Zweite Person | Wo eine Vergabe zwei Personen verlangt, bestätigt eine andere, nie die begünstigte. Die Seite senkt keine Anforderung | KONZEPT-ROLLEN E41 | BESCHLOSSEN (E41) |
| E2-5 | A5 | Sicht, Token | Verantwortliche Person oder Recht für alle Servicekonten, je Organisation. Token nur einmal sichtbar, gespeichert als Hash, höchstens 365 Tage, einzeln widerrufbar; Protokoll `service_account_audit` | Core `ServiceAccounts`; API-Standard C1 | BESCHLOSSEN (C1) |
| E2-6 | A6 | Sicht und Recht | Eigenes Recht des Moduls. Geheimnisse nur als «gesetzt»; Werte aus der Umgebung sind gesperrt. Auf Instanzen mit mehreren Organisationen sieht und ändert instanzweite Einstellungen nur der Betrieb | Core `Settings` (KONZEPT-STACK ST5); sinngemäss ADS15 | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E2-7 | A6 | Protokoll geänderter Einstellungen | Jede Änderung in der Historie mit Konto und Zeitpunkt, Geheimnisse nur als «gesetzt» oder «entfernt». Die Seite zeigt die letzten Änderungen mit fester Feldliste | Core `Settings` (DB-Standard A7); MV3 | BESCHLOSSEN (A7, MV3) |
| E3-1 | S2 | Liste, Dateinamen | Nur Liste, ohne Download und Wiederherstellen; weder Dateinamen noch Pfade und damit keine Namen von Organisationen | MV4; KONZEPT-DATENSICHERUNG SI7, SI8; Core `BackupStore` | BESCHLOSSEN (MV4) |
| E3-2 | S2 | Sicht | Eigenes Recht; auf Instanzen mit mehreren Organisationen nur der Betrieb | sinngemäss ADS15 | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E3-3 | S3 | Empfängeradressen, Frist | Maskierte Adresse nur mit `mail_recipients.read`. Kein Inhalt, kein Betreff. Frist 90 Tage | MV3; Core `MailLog` | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #680); Frist bestätigt 02.01.2027 (#22, Frage 36) |
| E3-4 | S3 | Ziel der Testmail | An jede Adresse, wie heute im Core. Fester Text; frei ist nur die Bezeichnung der Verbindung, ohne Personendaten. Nur mit Schreibrecht, Zahl begrenzt; im Sicherheitsprotokoll ohne Adresse. Die Seite weist darauf hin, nur eigene oder abgesprochene Adressen zu verwenden | Core `MailConnections`, `TestMail`; der Vorschlag «nur an die eigene Adresse» ist abgelehnt | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E3-5 | S4 | Zweck, Leserecht, Protokoll | Die Seite nutzt den Leseweg des Core: `access.audit.read`, Zweck und Geschäftsnummer, jeder Aufruf steht im Protokoll; Export mit eigenem Recht. `administration.access` allein öffnet sie nicht (ADS1). Das Protokoll der Plattform bleibt getrennt | Core `AuditLog`; KONZEPT-ROLLEN AI1 bis AI3, RO16 | BESCHLOSSEN (AI3, RO16) |
| E3-6 | S5 | Felder | Art, Zeitpunkt und Fehlerklasse, nie Inhalt oder Fehlermeldung im Wortlaut | ADS6, MV3 | BESCHLOSSEN (ADS6) |
| E3-7 | S5 | «Erneut versuchen» und verwerfen | Eigenes Recht. Wiederholen nur für Auftragsarten, die das Modul als wiederholbar meldet; sonst nur verwerfen. Der Auftrag läuft unverändert; beides steht mit Art und Konto im Sicherheitsprotokoll. Vor dem Wiederholen prüft das Modul, ob Konto und Datensatz noch bestehen und nicht gesperrt sind. Lösch- und Sperraufträge lassen sich nicht verwerfen | Schutz vor doppelten Wirkungen, etwa doppeltem Versand | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E3-8 | D4 | Umfang in der Produktion | Wie auf TEST: Versionen, Treiber, Schalter und Migrationen, nur lesend, ohne Werte der Umgebung; eigenes Recht, Betrieb bei mehreren Organisationen | ADS4, ADS8, ADS15; §4.3 (EMPFOHLEN) | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E4-1 | A7 | Geprüfte Identität | Gesuch nur nach Prüfung persönlich oder mit Rückruf auf eine bekannte Nummer, wie bei geschützten Konten; Geschäftsnummer und frische Bestätigung vor der Ausgabe. Übergabe persönlich, per Einschreiben oder verschlüsselt, nie als gewöhnliche E-Mail. Ist die Person nicht bekannt: amtlicher Ausweis, ohne Kopie abzulegen. Vertretung nach AS5 | sinngemäss ZF11; Core `PersonalData` | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E4-2 | A7 | Besondere Personendaten, Rechte Dritter | Nur gemeldete Felder, nur die eigene Organisation. Andere Personen ersetzt, Sperren zum Schutz Dritter nie erwähnt, zurückgehaltene Angaben nur mit `read_protected`; Prüfung vor der Herausgabe | DB-Standard B2b AS1 bis AS6, B8 | BESCHLOSSEN (B8; AS1 bis AS6, Stand im DB-Standard) |
| E4-3 | A7 | Zweite Person | Eigenes Recht, frische Bestätigung und Protokoll `personal_data.disclosed` ohne Inhalt. Bei besonders schützenswerten Angaben oder Konten ab Rang 2 bestätigt eine zweite Person; nie für das eigene Konto. Jede Ausgabe meldet das Modul ohne Namen an die Funktionsadresse | Core `PersonalData` | BESCHLOSSEN 01.01.2027 (Kachel, #523) |
| E4-4 | A7 | Ablage | Die Datei entsteht beim Abruf und wird direkt übertragen. Sie liegt nie auf dem Server, auch nicht als Zwischendatei, Auftrag oder im Cache; die Antwort trägt `no-store`. Die 7 Tage nach API C9 gelten nur für die Selbstauskunft `/me/data-export`. Ablage des Gesuchs regelt die Schule | Core `PersonalData` | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #681) |
| E4-5 | A7 | Folgenabschätzung, Vorabkontrolle | Folgenabschätzung des Moduls vor dem Einschalten nachführen: Die Seite lässt sich erst einschalten, wenn das Modul das Datum der nachgeführten Folgenabschätzung eingetragen hat. Ohne gültiges Datum, auch bei einem in der Zukunft, sind Seite, Route und API gesperrt; Gesuche bearbeitet die Schule bis dahin ausserhalb der Seite. Ist eine Vorabkontrolle nötig, wird mit echten Daten erst nach deren Abschluss eingeschaltet. Das Datum ersetzt die fachliche Prüfung nicht; ob eine Vorabkontrolle nötig ist, klärt die Schule mit der Folgenabschätzung, EduKSX bereitet sie vor (bestätigt 02.01.2027, #22, Frage 12) | MV5 | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #681) |
| E4-6 | A8 | Fristen, Archiv | «Anbieten, dann löschen»: Die Schule entscheidet, ohne Antwort wird erinnert, nie still gelöscht. Fristen je Unterlagenart bestätigt 02.01.2027 (#22, Frage 5) | DB-Standard B3, DB-E20; Core `ArchiveOffers` | BESCHLOSSEN (DB-E20) |
| E4-7 | A8 | Leserechte, Sicherungen | Lesen und Entscheiden verlangen ein eigenes Recht und das Leserecht am Original. Gelöschtes bleibt in Sicherungen bis zu deren Ablauf; das Löschregister verhindert die Rückkehr | DB-Standard B3 | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #681) |
| E4-8 | A9 | Frist, Rechte, Sicherungen | 30 Tage, dann endgültig im Löschlauf. Ansehen darf, wer das Recht für die Art hat; Wiederherstellen darf nur die Administration, mit einem eigenen Recht, das keine andere Rolle erhält, und nur, was sie auch ansehen darf. Bei eingeschränkter Bearbeitung (DB B13) ist es gesperrt; Konten folgen DB B3 «Konten». Das gilt für Seite und API gleich. Nur eigene Organisation. Der Papierkorb in EduKSX-Core 0.21.0 kennt erst ein Recht je Art für beides. Sicherungen wie E4-7 | Core `Trash`; DB-Standard B3 | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #681) |
| E4-9 | S6 | Nur Zahlen | Vorschau je Organisation und Art als Anzahl und mit dem ältesten Datum je Art, ohne Namen und IDs; eigenes Recht. Das Datum steht nur, wenn die Anzahl selbst sichtbar ist (E4-10). Weil es auf eine Person hinweisen kann, erscheint es nur als Monat und Jahr und nur ab 5 betroffenen Personen; lässt sich deren Zahl nicht bestimmen, entfällt es (Kachel 02.01.2027) | Core `RetentionRun` (#595) | BESCHLOSSEN 02.01.2027 (Kachel); Offen (EduKSX-Core #681) |
| E4-10 | S6 | Kleine Zahlen | Werte von 1 bis 4 als «< 5», wie in Statistiken. Lässt sich ein Wert aus Summen berechnen, wird auch er unterdrückt | DS17 | BESCHLOSSEN 01.01.2027 (Kachel, #523) |

### 4.4 Tests

- Konformitätstest: Jede eingeschaltete Seite hat ein Recht, steht im Menü und in der Sitemap (S7 der Modulvorlage).
- Je Seite: ohne Recht 403, ausgeschaltet 404, in der Produktion derselbe Umfang wie auf TEST (ADE3).
- D1: Kein geheimer Wert steht in der Antwort, geprüft mit erfundenen Werten für jedes Muster und mit
  unbekannten Namen. S1 enthält gar keine Werte der Umgebung.
- D2: Eine neue Tabelle erscheint ohne Freigabe nicht öffentlich. D3: keine Anfrage an fremde Server, kein Aufruf mit der
  laufenden Sitzung.

## 5. Issues

| Issue | Inhalt | Status |
| --- | --- | --- |
| #499 | dieses Konzept | 🟢 Erledigt (#499) |
| EduKSX-Core #600 bis #606 | Etappe 1: Gerüst, Zugriff je Seite, Sitemap, Systemzustand, Umgebungsvariablen, Datenbankschema, API | 🟢 Erledigt (Core 0.16.0, PR 622) |
| EduKSX-UI #479 bis #482 | Etappe 1: Bausteine dazu | 🟢 Erledigt (`@eduksx/ui` 0.19.0) |
| folgt | Übernahme in den Modulen und Etappen 2 bis 4 | Etappen 2 bis 4 Offen (EduKSX-Core #679, #680, #681); Übernahme Offen, Auslöser: Modul hebt den Core an |

## 6. Verlauf

- 31.12.2026: Konzept angelegt (#499).
- 31.12.2026: Namen der Menüs beschlossen (ADE2).
- 31.12.2026: Umgebungsvariablen in der Produktion wie auf TEST beschlossen (ADE3), entgegen dem Vorschlag.
- 31.12.2026: Sichtbarkeit des Datenbankschemas beschlossen (ADE4).
- 31.12.2026: Scalar und Swagger in jedem Modul beschlossen (ADE5), entgegen dem Vorschlag; API D4 und API-E16 angepasst.
- 31.12.2026: Aufteilung auf Core und `@eduksx/ui` (ADE6) und Regeln ADS1 bis ADS7 mit der Freigabe des Pull Requests beschlossen.
- 31.12.2026: Datenschutzprüfung P6 eingearbeitet: ADS8 bis ADS16, §4.3, §4.4.
- 31.12.2026: ADS8 bis ADS16 per Kachel beschlossen.
- 02.01.2027: Stand von A7 und A9 nach EduKSX-Core 0.21.0 nachgeführt (#520).
- 31.12.2026: Etappe 1 im Core gebaut (EduKSX-Core PR 622), unabhängig auf Datenschutz geprüft; Befunde behoben.
- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
- 01.01.2027: Neun Regeln der Etappen 2 bis 4 per Kachel beschlossen; Testmail bleibt an jede Adresse möglich (#523).
- 01.01.2027: Regeln zu den offenen Fragen der Etappen 2 bis 4 als Vorschlag ergänzt, §4.3 (#522).
- 02.01.2027: E2-2, E3-3, E4-4, E4-5 und E4-7 bis E4-9 per Kachel beschlossen. Abweichend vom Vorschlag: E4-8 (nur die Administration stellt wieder her) und E4-9 (dazu das älteste Datum).
