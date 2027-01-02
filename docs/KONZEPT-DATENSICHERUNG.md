# Konzept: Datensicherung als Baustein von `eduksx/core` (#246)

Stand: 18.12.2026 (Meilenstein 0.6.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** – abgenommen am
18.12.2026 (Umfang, Entscheide SI1–SI21). Rechtsfragen nach §4.3 beantwortet am 02.01.2027 (#22, Frage 14).

Ergänzt [DB-Standard B3, B9 und C2](KONZEPT-DB-GUIDELINE.md), [KONZEPT-CORE.md](KONZEPT-CORE.md),
[KONZEPT-NOTFALL.md](KONZEPT-NOTFALL.md), [KONZEPT-SELBSTHOSTING.md](KONZEPT-SELBSTHOSTING.md) und
[KONZEPT-PROTOKOLLIERUNG.md](KONZEPT-PROTOKOLLIERUNG.md). Auslöser ist EduKSX-Core #94; der Plan dazu steht dort im
Kommentar vom 18.12.2026.

## 1. Ziel

Glossary hat einen eigenen Dump mit Wiederherstellung, Registry zeigt nur eine Liste der Sicherungen. Beides soll ein
Baustein von `eduksx/core` leisten, damit jedes Modul dieselben Regeln mit demselben Code einhält.

**Auftrag (BESCHLOSSEN 18.12.2026):** Der Baustein kommt in vollem Umfang in den Core und ist **je Modul einstellbar**:

1. Liste der Sicherungen,
2. verschlüsselter Dump der Datenbank,
3. Wiederherstellen nur per Befehl auf dem Server,
4. Download nur mit zweitem Faktor.

**Abgrenzung (BESCHLOSSEN 18.12.2026):** Der Baustein ist der **Einzelsnapshot** nach DB-Standard C2 (vor Update, Migration, grossem
Import; Umzug einer Instanz). Die **laufende** Sicherung mit Wiederherstellung auf einen Zeitpunkt, die Aufbewahrung und
der monatliche Wiederherstellungstest bleiben Aufgabe des Betriebs (MarKusSX-Operation bzw. Suite beim Selbst-Hosting).

**Nichtziele:**
- kein Ersatz für die Sicherung des Betriebs (restic, Litestream, WAL-Archivierung)
- kein Wiederherstellen und kein Hochladen einer Sicherung über die Oberfläche
- kein Dump je Organisation; die Wiederherstellung einer einzelnen Organisation (C2) ist ein eigenes Vorhaben
- kein Weg für Auskunftsgesuche: Ein Volldump dient nie der Auskunft an Betroffene

## 2. Ablauf

**Liste:** Die Seite «Sicherungen» zeigt je Sicherung Datum, Grösse, Herkunft (Baustein oder Betrieb) und Zustand. Sie
zeigt keine Dateinamen und keine Pfade.

**Sicherung erstellen:** Befehl auf dem Server oder, wenn das Modul es erlaubt, Schaltfläche auf der Seite. Die
Anwendung schreibt die Tabellen in eine Datei, verschlüsselt sie mit dem öffentlichen Schlüssel des Betriebs und legt
daneben ein Manifest ab. Der Server kann die Datei danach nicht mehr öffnen.

**Herunterladen:** Nur im Plattformkontext, nach frischem zweitem Faktor und mit einem Grund. Der Link gilt einmal und
kurz; die Datei wird nach dem Versand gelöscht. Wer herunterlädt, hat den privaten Schlüssel nicht.

**Wiederherstellen:** Nur per Befehl auf dem Server, durch eine Person des Betriebs mit zweitem Faktor (wie die
Notfallbefehle, KONZEPT-NOTFALL §4): privater Schlüssel einmalig über die Standardeingabe, Probelauf, Bestätigungswort, Sicherung des heutigen Stands,
Wartungsmodus, Einspielen, Zählung je Tabelle, danach Migrationen, Löschregister und Löschlauf. Erst dann nimmt das
Modul wieder Anfragen an.

## 3. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
| --- | --- | --- | --- | --- |
| SI1 | Umfang und Ort | Core / je Modul | Baustein im Core, je Modul einstellbar: Liste, verschlüsselter Dump, Wiederherstellen per Befehl, Download mit zweitem Faktor | BESCHLOSSEN 18.12.2026 |
| SI2 | Verhältnis zur Sicherung des Betriebs | ersetzen / ergänzen | ergänzen (Einzelsnapshot nach C2); laufende Sicherung und Wiederherstellungstest bleiben beim Betrieb | BESCHLOSSEN 18.12.2026 |
| SI3 | Verschlüsselung | öffentlicher Schlüssel / Passwort je Download / age | öffentlicher Schlüssel des Betriebs (libsodium: Zufallsschlüssel versiegelt, Inhalt als Strom), wie das Protokollpaket. Passwort je Download ist für `test` und `produktion` ausgeschlossen. Ohne gültigen Schlüssel weder Erstellen noch Download; es gibt keine unverschlüsselte Rückfallstufe | BESCHLOSSEN 18.12.2026 |
| SI4 | Wer hält den privaten Schlüssel? | Betrieb im Geheimnisspeicher mit Notfallkopie offline / zweite Person (Vier-Augen) / Schule | **Plattformbetrieb:** der Betrieb, getrennt vom Server; wer herunterlädt und wer den Schlüssel hält, sind verschiedene Personen. **Selbst-Hosting:** die Schule, auf dem Wiederherstellungsblatt (KONZEPT-NOTFALL §2); weil dort die Trennung fehlt, bleibt `download` aus | BESCHLOSSEN 18.12.2026 |
| SI5 | Datenbanken | SQLite und PostgreSQL / zusätzlich MySQL | SQLite und PostgreSQL (DB-Standard C1) | BESCHLOSSEN 18.12.2026 |
| SI6 | Werkzeug und Format | PHP mit JSONL / `pg_dump` | PHP, Tabellen als JSONL, streamend; ein konsistenter Schnappschuss je Datenbank (PostgreSQL: eine Lesetransaktion `REPEATABLE READ, READ ONLY`; SQLite: aus der `VACUUM INTO`-Kopie). Übernommen aus Glossary, in beide Datenbanken einspielbar | BESCHLOSSEN 18.12.2026 |
| SI7 | Liste | Manifest je Sicherung ausserhalb der Datenbank / Tabelle / nur Verzeichnis | Manifest ausserhalb der Datenbank, Vorgänge im Sicherheitsprotokoll. Eine Tabelle ginge beim Wiederherstellen selbst zurück | BESCHLOSSEN 18.12.2026 |
| SI8 | Zeigt die Liste auch die Stände des Betriebs? | ja, nur lesend / nein | ja: Der Ordner des Betriebs wird nur lesend eingebunden (wie heute in Registry) | BESCHLOSSEN 18.12.2026 |
| SI9 | Schalter je Modul | – | `list` an; `create`, `download`, `restore_command` aus. `download` setzt nur der Betrieb in der Konfiguration, nie die Oberfläche. Module mit besonders schützenswerten Personendaten brauchen für `download` einen zweiten, bewusst gesetzten Schalter | BESCHLOSSEN 18.12.2026 |
| SI10 | Zweck des Downloads | Umzug einer Instanz / kein Download auf `produktion` | `download` ist ab Werk aus; der Betrieb schaltet ihn nur für den Umzug einer Instanz ein. Der Zweck steht im Verzeichnis der Bearbeitungen. In Registry bleibt er aus. Im Verzeichnis zu begründen bleibt, wozu der Betrieb mit Serverzugang den Weg über die Oberfläche braucht. Die Übergabe an eine einzelne Organisation gehört zum Vorhaben «Export je Organisation», nicht hierher | BESCHLOSSEN 18.12.2026 |
| SI11 | Wer darf erstellen und herunterladen? | Plattformkontext / Organisations-Admin | nur Plattformkontext (mindestens `privileged`, zweiter Faktor, Protokoll), weil ein Dump alle Organisationen enthält; nie Organisations-Admin, keine Gäste. Rechte `backups.read`, `backups.create`, `backups.download`; Einordnung im Rollenkonzept des Core | BESCHLOSSEN 18.12.2026 |
| SI12 | Download | – | zweiter Faktor höchstens 10 Minuten alt, Pflichtgrund aus einer Auswahl mit Geschäftsnummer (keine Personendaten), einmaliger kurzlebiger Link, Obergrenze je Zeitraum, Protokoll auch bei Abbruch, Alarm bei jedem Download und jedem abgelehnten Versuch (KONZEPT-PROTOKOLLIERUNG §8) | BESCHLOSSEN 18.12.2026 |
| SI13 | Dump im Aufruf oder als Auftrag? | im Aufruf / als Auftrag mit späterem Download | als Auftrag; die fertige Datei liegt höchstens 1 Stunde bereit | BESCHLOSSEN 18.12.2026 |
| SI14 | Fristen | – | Datei für den Download: bis zum Versand, sonst höchstens 24 Stunden (bei Auftrag 1 Stunde, SI13). Snapshots auf dem Server: höchstens 30 Tage. Manifest einer gelöschten Sicherung: 1 Jahr | BESCHLOSSEN 18.12.2026 |
| SI15 | Wiederherstellen im laufenden System | alles aus dem Dump / Behalten-Liste | Sicherheitsprotokoll, Halte und Sperrstand der Zugriffe gehen nie zurück; sie bleiben aus dem laufenden System. Danach Migrationen, Löschregister (B3), Löschlauf (A7a Regel 9), Abgleich des Sperrstands mit Ident, erst dann Anfragen. **Leeres Zielsystem (Umzug):** Protokoll und Halte kommen aus dem Dump; der Löschlauf läuft, bevor das Protokoll lesbar ist, und der Sperrstand wird vor der ersten Anfrage abgeglichen | BESCHLOSSEN 18.12.2026 |
| SI16 | Ohne Löschregister | – | kein Wiederherstellen; der Befehl bricht ab (B3 Regel 3, Notfallweg N3 bleibt der einzige Ausweg) | BESCHLOSSEN (B3) |
| SI17 | Stand des Schemas | gleicher Stand / auch älterer | erste Stufe: nur bei gleichem Migrationsstand. Später: älterer Stand, wenn er ein Anfangsstück des heutigen ist. Neuere und abweichende Stände werden immer abgewiesen | BESCHLOSSEN 18.12.2026 |
| SI18 | Umgebungen | – | Erlaubnisliste. Ein nicht anonymisierter Dump von `produktion` wird auf `dev` und `test` abgewiesen (B12), ebenso ein Dump ohne Vermerk zu Herkunft und Anonymisierung im Manifest; «staging» zählt nicht zur Entwicklung | BESCHLOSSEN 18.12.2026 |
| SI19 | Dateien ausserhalb der Datenbank | im Dump / nicht im Dump | nicht im Dump; Dateien sichert der Betrieb (C2 «Dateien»). Das Manifest nennt, dass sie fehlen. Beim Zurückspielen gilt der Dateistand zum Zeitpunkt des Dumps aus der Sicherung des Betriebs | BESCHLOSSEN 18.12.2026 |
| SI20 | Heruntergeladene Kopien | – | Regel des Betriebs: Ablageort, Frist höchstens 30 Tage, Vernichtungsnachweis. Der Schlüsselwechsel stützt das nur zusätzlich: Alte Kopien werden erst unlesbar, wenn der alte private Schlüssel samt Notfallkopie vernichtet ist | BESCHLOSSEN 18.12.2026 |
| SI21 | Austritt einer Organisation | – | Snapshots enthalten sie bis zu ihrem Ablauf (SI14); heruntergeladene Kopien fallen unter SI20. Im Vertrag über das Bearbeiten im Auftrag festhalten | BESCHLOSSEN 18.12.2026 |

## 4. Umsetzung

### 4.1 Bausteine im Core

Namensraum `EduKSX\Core\Backup`: Liste (`BackupStore`, `BackupEntry`), Schalter (`BackupFeatures`), Dump
(`BackupWriter`, `BackupArchive`, `BackupCipher`), Wiederherstellen (`BackupRestore`). Befehle `eduksx:sicherung`,
`eduksx:sicherungen`, `eduksx:wiederherstellen`. Seite «Sicherungen» nach dem Muster der Seite «Mail»; die Routen sind
ab Werk aus. Die Systemprüfung `backup` meldet: letzte Sicherung zu alt, Schlüssel fehlt, Ablage im ausgelieferten
Web-Ordner, liegengebliebene Datei.

Der Core liefert damit eine Seite, aber weiterhin keinen Dienst und keine eigene Datenbank; das Nichtziel in
KONZEPT-CORE §1 ist entsprechend präzisiert.

Voraussetzungen: `ext-sodium`. Das **Löschregister** (B3) ist im Core noch nicht umgesetzt und kommt vor dem
Wiederherstellen (EduKSX-Core #276).

### 4.2 Manifest

Abschliessend: Format und Formatversion, Kennung der Sicherung (UUID v7), Zeitpunkt (UTC), Herkunftsumgebung,
anonymisiert ja oder nein, Modulschlüssel, Version des Moduls und des Core,
Datenbank, Migrationsstand, Zeilen je Tabelle, Prüfsumme, Grösse, Kennung des Schlüssels, Auslöser (von Hand, vor Update,
geplant), Zustand (vorhanden, versandt, gelöscht), Ablaufdatum, Vermerk «ohne Dateien».

Nicht im Manifest: Akteur, Grund, Namen von Organisationen oder Personen. Der Akteur steht nur im Sicherheitsprotokoll.

### 4.3 Sicherheit und Datenschutz

- **Schlüssel:** Der öffentliche Schlüssel liegt in der Umgebung des Moduls, der private nie dauerhaft auf dem Server
  (SI4). Zum Wiederherstellen wird er einmalig über die Standardeingabe übergeben und nur im Arbeitsspeicher gehalten,
  nie in einer Datei, in der Umgebung oder im Verlauf der Shell. Das
  Manifest nennt die Kennung des Schlüssels. Schlüsselwechsel mindestens jährlich und nach jedem Verdacht; der alte
  private Schlüssel wird vernichtet, sobald keine Sicherung mehr auf ihn angewiesen ist. Geht der private Schlüssel
  verloren, sind die Dumps nicht lesbar: neuer Schlüssel, sofort neue Sicherung; die Sicherung des Betriebs bleibt
  davon unberührt.
- **Zwischenstände im Klartext** (Kopie der SQLite-Datei, Stromdaten): nur in einem Ordner mit 0700, Dateien 0600,
  gelöscht auch im Fehlerfall, nie im ausgelieferten Web-Ordner und nicht in der Sicherung des Betriebs.
- **Protokoll:** Erstellen, Herunterladen, Löschen, Beginn und Ende des Wiederherstellens sowie abgelehnte und
  fehlgeschlagene Versuche stehen im Sicherheitsprotokoll (DB A7, KONZEPT-PROTOKOLLIERUNG §3 und §8), ohne Pfad und
  ohne Namen.
- **Verletzung:** Kommt eine Datei oder ein Schlüssel abhanden, gilt der Ablauf nach DB-Standard B13; der Schlüssel wird
  sofort gewechselt und alle Organisationen der Instanz werden benachrichtigt. Ein Verlust wird gemeldet
  (bestätigt 02.01.2027, #22, Frage 14); der Betrieb meldet der Schule sofort, spätestens innert 24 Stunden ab Kenntnis, die Schule
  der Datenschutzbeauftragten unverzüglich (§ 12a IDG; Kachel 02.01.2027, #544).
- **Unterlagen:** Nachtrag in der Folgenabschätzung (Risiken zu Sicherung und Export) und im ISDS-Konzept des Core
  (Verschlüsselung, Sicherung, Löschung; EduKSX-Core #279), als Entwurf vor dem Download (#280), erfüllt vor dem
  Produktivbetrieb; dazu der Nachtrag der Folgenabschätzung je Modul, Eintrag im
  Verzeichnis der Bearbeitungen, Hinweis in der Information der Organisationen und im Vertrag über das Bearbeiten im
  Auftrag. 30 Tage Verbleib gelöschter Daten in Snapshots und der Nachtrag je Modul sind bestätigt (02.01.2027, #22,
  [PRUEFAUFTRAG-DATENSCHUTZ.md](PRUEFAUFTRAG-DATENSCHUTZ.md) Frage 14).
- **Module:** Registry erlaubt nur die Liste (dort AD13 und die Auflagen 90 und 188); eine Änderung braucht einen
  eigenen Entscheid in Registry. Glossary beurteilt seine Auflage Nr. 17 mit der Umstellung neu.
- **Prüfung:** Der `privacy-reviewer` hat den Plan und diesen Entwurf am 18.12.2026 als «unbedenklich mit Auflagen» beurteilt; der Download
  auf `produktion` ist damit nicht freigegeben. Er setzt SI3, SI4, SI10, SI12, SI20 und die Unterlagen voraus. Jede
  Etappe wird vor dem Abschluss erneut geprüft.

### 4.4 Tests

- Einheit: Verschlüsselung (falscher Schlüssel, kein Schlüssel), Manifest, Schalter.
- Funktion: Schalter aus ergibt 404; ohne zweiten Faktor kein Download; Datei nach dem Versand gelöscht; Einträge im
  Sicherheitsprotokoll; keine Klartext-Reste nach Erfolg und nach Fehler.
- Wiederherstellen: Probelauf ändert nichts; Sperrstand und Sicherheitsprotokoll bleiben; gelöschte Personen bleiben
  gelöscht (B3 Regel 4); geleerte Protokolleinträge bleiben leer (A7a Regel 9); abweichender Migrationsstand wird
  abgewiesen.
- Integration: SQLite und PostgreSQL, auch über Kreuz.

## 5. Issues

| Issue | Inhalt | Status |
| --- | --- | --- |
| #246 | Dieses Konzept | abgenommen 18.12.2026 |
| EduKSX-Core #94 | Auftrag und Plan | 🟢 Erledigt (EduKSX-Core #94, 0.9.0) |
| EduKSX-Core #276 | Löschregister (B3) | `triage` |
| EduKSX-Core #277 | Liste, Schalter, Systemprüfung | `triage` |
| EduKSX-Core #278 | Verschlüsselter Dump | `triage` |
| EduKSX-Core #279 | Nachtrag Folgenabschätzung und ISDS-Konzept, Regel für heruntergeladene Kopien | `triage` |
| EduKSX-Core #280 | Download mit zweitem Faktor | `triage` |
| EduKSX-Core #281 | Wiederherstellen per Befehl | `triage` |
| EduKSX-Registry #389 | Umstellung auf die Liste des Core | `triage` |
| EduKSX-Glossary #741 | Umstellung auf den Baustein | `triage` |
| MarKusSX-Operation #209 | Schlüssel und Ordner der Sicherungen | `triage` |

## 6. Verlauf

- 18.12.2026: Abgenommen; alle Entscheide SI1–SI21 beschlossen.
- 18.12.2026: SI8, SI13, SI14, SI19, SI20 und SI21 beschlossen (Fristen 24 Stunden, 30 Tage, 1 Jahr; übrige nach
  Empfehlung). §4.3 seit 02.01.2027 beantwortet (#22, Frage 14).
- 18.12.2026: SI10 beschlossen – Download auf `produktion` nur für den Umzug einer Instanz, ab Werk aus.
- 18.12.2026: SI4 beschlossen – den privaten Schlüssel hält im Plattformbetrieb der Betrieb, getrennt von der Person, die
  herunterlädt.
- 18.12.2026: Konzept angelegt nach dem Entscheid zu EduKSX-Core #94 (SI1) und der Freigabe «Konzept zuerst».
- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
