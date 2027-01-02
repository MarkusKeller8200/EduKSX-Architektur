# Konzept: Protokollierung und Fehlersuche (0.4.0, #76)

Stand: 27.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 25.11.2026 (Chat, Entscheide PR1–PR4);
Abschnitte mit **EMPFOHLEN** gelten, bis das erste Modul sie umsetzt.

Hebt [API-Standard C7](KONZEPT-API-GUIDELINE.md) auf BESCHLOSSEN und baut ihn aus. Ergänzt Plattform §6 «Betrieb»
und S5 (OpenTelemetry als Schnittstelle, W3). **Werkzeuge** des Betriebs (Protokollspeicher, Überwachung, Alarmkanäle)
stehen nur in [Plattform 7.3a](KONZEPT-PLATTFORM.md) bzw. MarKusSX-Operation; dieses Konzept legt fest, **was** ein
Modul liefert. Grundlage: [Lückenanalyse](LUECKENANALYSE-0.4.0.md) 2.7. Verbindlichkeit: Stufen nach
[KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md).

## 1. Ziel

Jeder Fehler lässt sich über eine ID von der Meldung bis in alle beteiligten Module verfolgen – ohne Personendaten in
den Protokollen und ohne Debug-Modus in prod.

**Nichtziele:**
- kein eigenes Fehler-Tracking-Werkzeug (PR1)
- keine Auswertung von Nutzungsverhalten; Statistik bleibt ohne Cookies und ohne Personenbezug

## 2. Abgrenzung zu MarKusSX-Operation (BESCHLOSSEN)

| Aufgabe | Modul (dieses Konzept) | Betrieb (Operation, Plattform 7.3a) |
| --- | --- | --- |
| Inhalt, Aufbau und Stufen der Protokolle | ✓ | |
| Maskierung von Personendaten | ✓ (Baustein in Core) | |
| Ausgabe: JSON auf stdout, OpenTelemetry (OTLP) | ✓ | |
| Sammeln, Speichern, Fristen durchsetzen | | ✓ |
| Alarme und Benachrichtigung | Ereignisse und Schwellwerte benennen | ✓ Werkzeug und Kanal |
| Zugriff für Support | Rechte, Protokollpaket (§7) | Zugang zum Protokollspeicher |

## 3. Protokollarten (BESCHLOSSEN, PR3)

| Art | Inhalt | Ort | Frist | Zugriff |
| --- | --- | --- | --- | --- |
| **Anwendung** | Fehler, Warnungen, Abläufe | stdout/OTLP → Protokollspeicher | **30 Tage** | Betrieb, Support |
| **Zugriff** | Anfragen nach C7 (Methode, Pfad ohne Query-Werte, Status, Dauer, Token-Präfix, Organisation) | stdout/OTLP → Protokollspeicher | **90 Tage** (wie API C9) | Betrieb, Sicherheit |
| **Job** | Aufträge der Warteschlange, Zeitpläne, Sync | stdout/OTLP → Protokollspeicher | **30 Tage** | Betrieb, Support |
| **Sicherheit** | Anmeldung, Rechteänderung, Debug ein/aus, Exporte, Lesezugriffe auf besonders schützenswerte Daten (DB B11) | Datenbank, hash-verkettet (DB A7) + Kopie im Protokollspeicher | **1 Jahr**, Rechteverwaltung je Kategorie bis 5 Jahre (DB-E15, B9; Im Test, #238); Einträge zu einem Halt bis zu dessen Ende und danach 12 Monate (DB-E25; Im Test, #250); gelöscht wird als leere Hülle (DB A7a) | Sicherheit, `admin` der Organisation für eigene Einträge |
| **Historie (Audit)** | fachliche Änderungen `data_changes` | Datenbank (DB A7) | nach DB-E15 | nach Rollen des Moduls |

Fristen gelten im Protokollspeicher des Betriebs und bei Selbst-Hosting in der Instanz. Sie sind **Höchstfristen**
(BESCHLOSSEN 25.11.2026): Ein Modul darf kürzer aufbewahren, wenn sein Löschkonzept es verlangt (z. B. Glossary:
Protokolle mit IP-Adressen höchstens 14 Tage, MarKusSX-Operation #19); länger nur mit Eintrag im Ausnahmeregister. Ausgenommen
ist der Eintrag nach KONZEPT-ANMELDUNG VK4 (h): Er bleibt mindestens bis zum Ende der Sperre und höchstens 5 Jahre ab dem Lösen (#449;
bestätigt 02.01.2027, #544). Für die Einsicht in Anzeigen geschützter Werte geht §3a vor.

### 3a. Anzeige geschützter Werte (PR5, BESCHLOSSEN 28.12.2026, Kachel, #461)

Gilt für jede Anzeige eines geschützten Werts nach [KONZEPT-ROLLEN §5](KONZEPT-ROLLEN.md) (GW1 bis GW6).

| Punkt | Regel | Status |
| --- | --- | --- |
| Inhalt | Konto, Zeitpunkt, Organisation, Verweis auf den Datensatz, Name des Felds, verwendetes Recht, Ergebnis; bei besonders schützenswerten Feldern der Zweck. Nie der Wert, auch nicht gekürzt oder als Hash, und nicht, ob das Feld leer ist | BESCHLOSSEN 28.12.2026 (Kachel, #461); Umsetzung 🟢 Erledigt (EduKSX-Core #556, 0.16.0) |
| Menge | ein Eintrag je Anzeige; auch der abgewiesene Versuch. Listen und Exporte folgen DB B11. Weil der Baustein jeden Wert einzeln lädt, ist jede Anzeige eine Anfrage und nennt ihr Feld; das ergänzt B11 | BESCHLOSSEN 28.12.2026 (Kachel, #461); Umsetzung 🟢 Erledigt (EduKSX-Core #556, 0.16.0) |
| Frist | erhöhter Schutz **12 Monate**; besonders schützenswert **5 Jahre** (DB B9, Core-Konzept E81). Die «1 Jahr» in §3 sind die Grundfrist; für diese Kategorie geht B9 vor. Beide Fristen bestätigt 02.01.2027 (#22, Frage 22) | BESCHLOSSEN 28.12.2026 (Kachel, #461); Umsetzung 🟢 Erledigt (EduKSX-Core #556, 0.16.0); Teilfrage bestätigt 02.01.2027 (#22, Frage 22) |
| Einsicht | wer an der Schule `access.audit.read` hat, dazu die betroffene Person über die Auskunft. Wer den Wert anzeigen darf, sieht das Protokoll nicht von selbst. Die Kopie im Protokollspeicher des Betriebs (§3) enthält für diese Einträge nur Zeitpunkt, Art und Anzahl, nie Datensatz, Feld oder Zweck. Auch das Zugriffsprotokoll enthält für diese Anfragen nur die Vorlage des Pfads, nie Kennung oder Feld; dasselbe gilt für Anwendungsprotokoll und Traces. Einträge zu besonders schützenswerten Feldern gelten selbst als besonders schützenswert, und ihre Einsicht wird protokolliert. Die Auskunft nennt bei Mitarbeitenden nur die Funktion; verlangt die Person den Namen, entscheidet die Schule im Einzelfall und begründet eine Ablehnung (Kachel 02.01.2027, #544) | BESCHLOSSEN 28.12.2026 (Kachel, #461); Umsetzung 🟢 Erledigt (EduKSX-Core #556, 0.16.0); Funktion statt Name BESCHLOSSEN 02.01.2027 (Kachel, #544), Umsetzung Offen (EduKSX-Core #736) |
| Zweck | Nachweis und Aufklärung von Missbrauch; keine Auswertung von Verhalten oder Leistung der Mitarbeitenden | BESCHLOSSEN 28.12.2026 (Kachel, #461); Umsetzung 🟢 Erledigt (EduKSX-Core #556, 0.16.0) |

## 4. Stufen (EMPFOHLEN)

| Stufe | Wofür | prod | test | dev |
| --- | --- | --- | --- | --- |
| `error` | Fehler, die eine Anfrage oder einen Auftrag abbrechen | ✓ | ✓ | ✓ |
| `warning` | erwartete Störungen, Wiederholungen, Muster nach C7 | ✓ | ✓ | ✓ |
| `info` | Start/Ende von Aufträgen, Zustandswechsel | ✓ (Standard) | ✓ | ✓ |
| `debug` | Einzelheiten für die Fehlersuche | nur nach §5 | ✓ (Standard) | ✓ (Standard) |

## 5. Fehlersuche in prod (BESCHLOSSEN, PR2)

- `APP_DEBUG` ist in test und prod **immer aus**; Fehler an Clients ohne Stacktrace (API A6).
- Zusätzliches Debug nur **je Organisation**, **höchstens 60 Minuten**, nur durch den **Super-Admin**; danach schaltet
  es sich selbst aus.
- Ein- und Ausschalten mit Grund im **Sicherheitsprotokoll**; der `admin` der Organisation sieht den Eintrag.
- Nur solange das befristete Debug für die Organisation läuft, kommt der Text einer Ausnahme ins Protokoll, maskiert und gekürzt. Namen
  können darin trotzdem stehen; darum gelten Dauer, Grund und Kreis oben (PR6).
- Auch im Debug gilt die Maskierung (§6); Bodies, Tokens und Geheimnisse werden nie protokolliert.

## 6. Maskierung von Personendaten (BESCHLOSSEN)

- Baustein in **`eduksx/core`**: ein Prozessor für den Logger, der Felder nach Datenklasse (DB B2) und bekannte Muster
  (E-Mail, Telefonnummer, AHV-Nummer, IBAN, Token) ersetzt.
- Module protokollieren IDs (`user_id`, `organization_id`, `request_id`), nie Namen oder Inhalte.
- **Ausnahmen (PR6):** Zu einer Ausnahme stehen nur Klasse, Datei, Zeile und Code im Protokoll, auch bei vorangehenden Ausnahmen. Den Text
  lässt der Core weg, weil ein Muster keine Namen erkennt und ein Datenbankfehler die Werte der Abfrage enthält. Bildet das Framework die
  Meldung aus dem Text der Ausnahme, steht dort die Klasse; eigene Meldungen des Moduls bleiben.
- **Traces und `failed_jobs` (Auflage 129, VORSCHLAG, mit dem Merge bestätigt):** Für Traces gilt dasselbe wie für Ausnahmen. `failed_jobs`
  enthält den ganzen Text: Zugriff nur für den Betrieb, Löschung spätestens nach 30 Tagen. Module geben beim Protokollieren die Ausnahme
  mit, nie nur ihren Text.
- **Test aus Core:** schreibt Protokolle mit Beispiel-Personendaten und prüft, dass keine davon in der Ausgabe stehen
  (Teil des Konformitätstests, API D8); dazu eine Ausnahme mit einem erfundenen Namen im Text (PR6).

## 7. Korrelation (BESCHLOSSEN)

- Jede Anfrage hat eine `request_id` (C7) und einen W3C-**`traceparent`**; beide werden übernommen oder erzeugt.
- Weitergabe an andere Module bei Dienst-zu-Dienst-Aufrufen (S2), in Ereignissen (S4, CloudEvents-Erweiterung
  `traceparent`) und an Aufträge der Warteschlange; der Auftrag protokolliert dieselben IDs.
- Fehlermeldungen an Nutzerinnen und Nutzer zeigen die `request_id` («Fehlernummer»), damit der Support sie findet.

## 8. Alarme (BESCHLOSSEN, PR1)

Kein eigenes Fehler-Tracking. Fehler sind strukturierte Protokolle mit `request_id`; Alarme laufen über den Betrieb.
Jedes Modul benennt in seinem Betriebsteil mindestens:

- Anteil `5xx` über einem Schwellwert, `/health` nicht «ok»
- Muster nach C7 (viele `401`/`403`, viele verschiedene IDs, grosse Exporte)
- fehlgeschlagene Aufträge nach der letzten Wiederholung, Sicherung oder Restore-Test fehlgeschlagen
- jeder Download einer Sicherung und jedes Wiederherstellen ([KONZEPT-DATENSICHERUNG.md](KONZEPT-DATENSICHERUNG.md), BESCHLOSSEN 18.12.2026, #246);
  beide stehen als `backup.*` im Sicherheitsprotokoll, ohne Pfad und ohne Namen
- Debug länger als erlaubt (sollte nie vorkommen)

## 9. Support-Zugriff (BESCHLOSSEN, PR4)

- **Zentral betrieben:** Support liest im Protokollspeicher des Betriebs nur mit eigenem Recht; jeder Zugriff auf
  Protokolle einer Organisation steht im Sicherheitsprotokoll.
- **Selbst gehostet:** kein Fernzugriff. Die Instanz erzeugt ein **Protokollpaket** für einen Zeitraum (Befehl bzw.
  Administration › System): maskiert, mit Version, Steckbrief und `/health`, verschlüsselt für den Support. Der Kunde
  sendet es selbst; die Erzeugung steht im Sicherheitsprotokoll.
- Protokollpakete gelten als «intern» (KONZEPT-DATENSCHUTZ-ZH §2) und werden nach dem Fall gelöscht, spätestens nach
  30 Tagen.

## 10. Bausteine für Core (Folgeauftrag)

Logger-Format (JSON, OTLP), Maskierungs-Prozessor mit Test, Middleware für `request_id` und `traceparent`, Weitergabe
an Aufträge und Ereignisse, befristetes Debug je Organisation, Befehl «Protokollpaket». Erfasst in #83 (Abgleich der
Folgeprojekte) für das Repo EduKSX-Core.

## 11. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
| --- | --- | --- | --- | --- |
| PR1 | Fehler-Tracking | nur Logs + Alarme / eigenes Werkzeug / später | nur strukturierte Logs und Alarme über den Betrieb | BESCHLOSSEN 25.11.2026 |
| PR2 | Debug in prod | je Organisation befristet / je Anfrage / gar nicht | je Organisation, höchstens 60 Minuten, nur Super-Admin, protokolliert | BESCHLOSSEN 25.11.2026 |
| PR3 | Fristen | nach Art / einheitlich 90 Tage / einheitlich 1 Jahr | Anwendung und Jobs 30 Tage, Zugriff 90 Tage, Sicherheit 1 Jahr, Historie nach DB-E15 | BESCHLOSSEN 25.11.2026 |
| PR4 | Support bei Selbst-Hosting | Protokollpaket / Fernzugriff / beides | Protokollpaket, kein Fernzugriff | BESCHLOSSEN 25.11.2026 |
| PR5 | Anzeige geschützter Werte | Fristen nach Schutzstufe (B9, E81) / einheitlich 1 Jahr | nach Schutzstufe: 12 Monate bei erhöhtem Schutz, 5 Jahre bei besonders schützenswerten Daten; Inhalt und Einsicht nach §3a | BESCHLOSSEN 28.12.2026 (Kachel, #461) |
| PR6 | Text von Ausnahmen | nur maskieren / nur Klasse und Stelle / nur Klasse und Stelle, Text befristet im Debug | nur Klasse und Stelle; Text nur im befristeten Debug je Organisation, maskiert und gekürzt | BESCHLOSSEN 01.01.2027 (Kachel, #518); Umsetzung 🟢 Erledigt (EduKSX-Core #649, 0.21.0) |

## 12. Verlauf

- 01.01.2027: PR6, Text von Ausnahmen weglassen (§5, §6; Kachel, #518). Status an den gebauten Stand angeglichen (#521).
- 27.12.2026: §3a und PR5 als Vorschlag (#461): Protokoll der Anzeige geschützter Werte.
- 28.12.2026: §3a und PR5 beschlossen: 1 Jahr, bei besonders schützenswerten Daten 5 Jahre (Kachel, #461).
- 18.12.2026: Alarm und Protokoll für Download und Wiederherstellen einer Sicherung (§8, #246).
- 25.11.2026: Fristen als Höchstfristen festgelegt (Abgleich mit MarKusSX-Operation #19).
- 25.11.2026: Konzept angelegt (#76), PR1–PR4 im Chat entschieden; API C7 auf BESCHLOSSEN.
