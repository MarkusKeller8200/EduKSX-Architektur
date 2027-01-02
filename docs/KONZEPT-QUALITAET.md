# Konzept: Qualitätsziele (0.4.0, #80)

Stand: 17.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 25.11.2026 (Chat, Entscheide QZ1–QZ4;
QZ5 am 17.12.2026);
Abschnitte mit **EMPFOHLEN** gelten, bis das erste Modul sie umsetzt.

Ergänzt die bereits festgelegten Ziele – Sicherheit (ASVS L2, API C10), Barrierefreiheit (WCAG 2.1 AA, KONZEPT-DESIGN),
RPO/RTO (DB C2), Einfachheit beim Selbst-Hosting – um Performance, Verfügbarkeit und Wartbarkeit. Grundlage:
[Lückenanalyse](LUECKENANALYSE-0.4.0.md) Bereich 9. Werkzeuge der Messung stehen nur in Plattform 7.3a bzw.
MarKusSX-Operation. Verbindlichkeit: Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md).

## 1. Übersicht

| Ziel | Wert | Quelle |
| --- | --- | --- |
| Sicherheit | OWASP ASVS Stufe 2, Scan, Pentest | API C10 |
| Barrierefreiheit | WCAG 2.1 AA (eCH-0059), axe-core im Endtest (§4a) | KONZEPT-DESIGN DS7 |
| Datenverlust, Ausfallzeit | RPO/RTO je Dienstart | DB C2 |
| Selbst-Hosting | Installation unter 15 Minuten ohne Docker-Kenntnisse | KONZEPT-SELBSTHOSTING |
| **Antwortzeiten** | §2 | dieses Konzept (QZ1) |
| **Verfügbarkeit** | §3 | dieses Konzept (QZ2) |
| **Wartbarkeit** | §4 | dieses Konzept (QZ3) |
| **Prüfstufen** | §4a | dieses Konzept (QZ5) |

## 2. Antwortzeiten und Last (BESCHLOSSEN, QZ1)

**Antwortzeit p95**, gemessen am Server (ohne Netz zum Client), je Monat:

| Art der Anfrage | p95 | Beispiele |
| --- | --- | --- |
| Lesen öffentlich | **300 ms** | Glossary-Index, Codex-Erlass, Einbindung |
| Lesen angemeldet, Schreiben | **800 ms** | Listen der Administration, Speichern, Freigeben |
| Export, Suche über grosse Mengen | **5 s** | wer länger braucht, läuft als **Auftrag** (Warteschlange) mit Statusmeldung |

**Lastannahmen** (Grundlage für Tests und Grösse der Server):

| Dienstart | Organisationen | Personen | Spitzenlast |
| --- | --- | --- | --- |
| zentral | 50 | 20 000 | 50 Anfragen/s |
| isoliert | 1 | 2 000 | 10 Anfragen/s |
| Ident | alle | alle Konten | Anmeldespitze Schulbeginn: wie zentral, ZU PRÜFEN im PoC (#36) |

## 3. Verfügbarkeit (BESCHLOSSEN, QZ2)

| Dienstart | Ziel je Monat | entspricht höchstens |
| --- | --- | --- |
| zentral | **99,5 %** | ca. 3,6 Stunden Ausfall |
| isoliert | **99 %** | ca. 7,3 Stunden Ausfall |
| Ident | **99,9 %** | ca. 44 Minuten Ausfall |

- **Wartungsfenster:** Sonntag 03:00–05:00 (Schweizer Zeit), angekündigt; zählt nicht als Ausfall. Updates auf prod
  laufen in diesem Fenster (heute So 03:05, wenn test grün).
- Verfügbar heisst: `/up` antwortet mit `200` von ausserhalb des Rechenzentrums.
- Ident braucht für 99,9 % Redundanz; das folgt mit dem Betrieb von Ident (Plattform 4.1, §7.5).

## 4. Wartbarkeit (BESCHLOSSEN, QZ3)

| Ziel | Wert |
| --- | --- |
| Statische Analyse | **PHPStan Stufe 7** in bestehenden Modulen, **Stufe 8** in neuen; TypeScript `strict` |
| Testabdeckung | **80 %** der Zeilen in Services und Policies (Fachlogik und Rechte) |
| Abhängigkeiten | **Sicherheitsupdates innert 7 Tagen**, übrige monatlich (Dependabot, Workflow «Fremdkomponenten prüfen») |
| Laufzeiten und Frameworks | nur Versionen mit Fehlerkorrekturen ([KONZEPT-STACK.md](KONZEPT-STACK.md) ST3) |

Alle Werte prüft `composer ci:check` (KONZEPT-STACK §5); eine Unterschreitung lässt die CI scheitern. Tests im
Browser gehören nicht dazu; sie laufen im Endtest (§4a).

## 4a. Prüfstufen (BESCHLOSSEN, QZ5)

Dev- und Test-Stände müssen schnell bleiben (Grundsatz Geschwindigkeit). Geprüft wird deshalb in zwei Stufen; die
Nummer 4a hält die Verweise auf § 5 bis § 8 stabil.

| Stufe | Wann | Inhalt | Wirkung |
| --- | --- | --- | --- |
| **1 – schnelle Prüfung** | bei jedem Push und in jedem Pull Request | `composer ci:check` nach KONZEPT-STACK §5: Stil, statische Analyse, Tests auf SQLite und PostgreSQL mit Abdeckung nach §4, Konformitätstest, Schnittstelle; **keine** Tests im Browser | Pflicht für den Merge |
| **2 – Endtest** | vor jeder Beta und vor jedem Release, von Hand ausgelöst oder mit dem Release-Kandidaten | Hauptabläufe im Browser (je Rolle ein Durchlauf) und Barrierefreiheit mit axe-core auf diesen Seiten (WCAG 2.1 AA, DS7); bei zentralen Modulen vor einem MINOR-Release zusätzlich der Lasttest nach §5 | Pflicht für Beta und Release; ein Fehler hält das Release an |

- **Zeitziel Stufe 1 (EMPFOHLEN):** höchstens 10 Minuten bis zum Ergebnis. Wird es zwei Wochen lang verfehlt, wandern
  langsame Prüfungen in den Endtest oder in einen Nachtlauf.
- **Hauptabläufe** legt jedes Modul in seiner Testdoku fest: die Wege, ohne die das Modul nicht benutzbar ist
  (Anmelden, der wichtigste Ablauf je Rolle, Export). Es sind wenige; Einzelfälle bleiben in Stufe 1.
- **Testdaten** im Endtest sind erfunden; er läuft nie gegen eine Instanz mit echten Personendaten.
- **Nachweis:** Das Ergebnis des Endtests steht im Release-Bericht. Ohne grünen Endtest gibt es weder Beta noch
  Release; Ausnahmen entscheidet Markus und sie stehen im Bericht.
- Prüfungen, die länger laufen und nichts am Merge entscheiden (Mutationstests, vollständige Scans), laufen nachts.

| Punkt | Status |
| --- | --- |
| Zwei Stufen im Standard beschrieben (dieser Abschnitt; KONZEPT-STACK §5, KONZEPT-DESIGN §7 und KONZEPT-MODULVORLAGE nachgeführt) | 🟢 Erledigt (#193) |
| Endtest im Glossary ([EduKSX-Glossary#683](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/683)) | 🟢 Erledigt (EduKSX-Glossary #683, 0.23.0) |
| Endtest in der Registry ([EduKSX-Registry#341](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/341), [EduKSX-Registry#367](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/367)) | 🟢 Erledigt (EduKSX-Registry #341, #367, 0.5.0) |
| Vorlage für den Workflow «Endtest» im Blueprint | Offen (Arbeit im my-github-blueprint) |

## 5. Messung (EMPFOHLEN)

- **Antwortzeiten:** `/metrics` im Prometheus-Textformat mit einem Histogramm der Dauer je Art der Anfrage (Label
  `class` = `read_public`, `read`, `write`, `export`; aus `x-eduksx-operation` bzw. der Route). Keine Personendaten
  in Labels.
- **Verfügbarkeit:** Prüfung von `/up` jede Minute von ausserhalb (Werkzeug nach Plattform 7.3a).
- **Last:** Lasttest mit den Annahmen aus §2 vor jedem MINOR-Release eines zentralen Moduls auf test (ZU PRÜFEN:
  Werkzeug im Betrieb).
- **Wartbarkeit:** Ergebnis von `ci:check` (Stufe, Abdeckung) im Release-Bericht.
- **Bericht:** Der Leitstand (S5, KONZEPT-LEITSTAND) zeigt je Modul und Monat p95, Verfügbarkeit und Stand der
  Abhängigkeiten.

## 6. Wenn ein Ziel verfehlt wird (BESCHLOSSEN, QZ4)

- Die Ziele sind **interne Ziele**, keine Zusage an Kunden. Eine vertragliche Zusage (SLA) braucht einen eigenen
  Entscheid und steht dann in Teil A der Vorlage [AUFTRAGSBEARBEITUNG-ZH.md](vorlagen/AUFTRAGSBEARBEITUNG-ZH.md).
- Ein verfehltes Monatsziel erzeugt ein **Issue mit Label `fehler`** im Modul-Repo, mit Messwert und Ursache.
- Zwei Monate hintereinander verfehlt: Massnahme im nächsten Release-Meilenstein (z. B. Abfrage optimieren, Auftrag
  statt direkter Antwort, mehr Ressourcen).

## 7. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
| --- | --- | --- | --- | --- |
| QZ1 | Antwortzeiten und Last | 300 ms/800 ms/5 s / strenger / lockerer | 300 ms / 800 ms / 5 s; Last zentral 50 Org., 20 000 Personen, 50/s; isoliert 2 000 Personen, 10/s | BESCHLOSSEN 25.11.2026 |
| QZ2 | Verfügbarkeit | 99,5/99/99,9 % / überall 99,9 % / überall 99 % | zentral 99,5 %, isoliert 99 %, Ident 99,9 %; Wartungsfenster So 03:00–05:00 | BESCHLOSSEN 25.11.2026 |
| QZ3 | Wartbarkeit | Stufe 7, 80 %, 7 Tage / max, 90 % / ohne Abdeckung | PHPStan 7 (neu 8), 80 % Services/Policies, Sicherheitsupdates 7 Tage | BESCHLOSSEN 25.11.2026 |
| QZ4 | Verfehlen | interne Ziele / Zusage an Kunden | interne Ziele, Issue `fehler`, Monatsbericht | BESCHLOSSEN 25.11.2026 |
| QZ5 | Prüfstufen | alles je Push / zwei Stufen / Oberflächentests weglassen | zwei Stufen: schnelle Prüfung je Push, Endtest mit Oberflächentests vor Beta und Release | BESCHLOSSEN 17.12.2026 (Kommentar Markus zur Architekturbewertung) |

## Statusregel für Konzepte (BESCHLOSSEN 01.01.2027, Kachel, #521)

- «🟢 Erledigt» gilt, sobald das Issue zur Umsetzung geschlossen und die Version veröffentlicht ist. Der Status nennt beides, z. B.
  «🟢 Erledigt (EduKSX-Core #442, 0.12.0)». Es heisst gebaut, nicht in jedem Modul übernommen oder eingeschaltet.
- «Im Test» bleibt ein Punkt, wenn sein Beleg auf test noch fehlt (Liste: EduKSX-Core #585).
- Auflagen der Datenschutzprüfung bleiben «Im Test», bis das Modul den Core übernommen hat. Ausgenommen sind
  Auflagen, die nur ein Dokument betreffen.
- Ist ein Teil offen, steht er eigens: «Core 🟢 Erledigt (…); Registry Offen». Rechtliche Fragen behalten «ZU PRÜFEN», bis sie nach KONZEPT-DATENSCHUTZ-ZH §7 beantwortet sind (#544).
- Jeder offene Punkt nennt entweder das Issue zur Umsetzung oder ein Ereignis, das ihn startet: «Offen, Auslöser: erste Schule
  betreibt selbst» (#524). Tritt das Ereignis ein, entsteht ein Issue mit `triage`.

## 8. Verlauf

- 25.11.2026: Konzept angelegt (#80), QZ1–QZ4 im Chat entschieden.
- 17.12.2026: §4a Prüfstufen ergänzt (#193, QZ5).
- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
