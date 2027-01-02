# Konzept: connect – Kontaktmodell (#126, Teil von #43)

Stand: 28.12.2026 · Verantwortlich: Markus Keller · Status: **ENTWURF** – das Kontaktmodell (§3 bis §6) ist die
Nachführung des Richtungsentscheids W1 vom 28.11.2026 und **im Test**; für ID-Zuordnung, Abgleich
mit Fremdsystemen, Abgrenzung zu `licence` und IDA und die Übernahme aus `registry` gelten die Entscheide vom 28.12.2026 (§5a bis §5c, #43).

Verbindlichkeit: Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md). Grundlagen:
[ENTWURF-DATENMODELL.md](ENTWURF-DATENMODELL.md) (§6, W1), [`datenmodell/kontakt-kern.dbml`](datenmodell/kontakt-kern.dbml),
[DB-Standard](KONZEPT-DB-GUIDELINE.md) (B2a, E3, E4), [KONZEPT-ROLLEN.md](KONZEPT-ROLLEN.md) §2,
[MODULE-UEBERSICHT.md](MODULE-UEBERSICHT.md).

## 1. Ziel

Eine Schule führt Namen, Adressen, Beziehungen und Zugehörigkeiten **einmal**. `connect` ist der Ort dafür; andere
Module halten nur die Personenreferenz aus Core (C7, DB E3) und holen, was sie für ihren Zweck brauchen.

**Nichtziele:**

- keine Anmeldung und keine Konten (→ `ident`)
- keine Gesundheitsangaben (→ `healthcare`), keine Zuteilung zu Klassen und keine Schullaufbahn (→ `registry`)
- keine Rechte: Personengruppen und Zugehörigkeiten gewähren nichts, Rechte kommen nur aus Rollen (W6, KONZEPT-ROLLEN)
- kein Feld der Datenklasse «besonders schützenswert»

## 2. Stand und Reihenfolge

| Punkt | Inhalt | Status |
| --- | --- | --- |
| Richtung W1 | `connect` führt die Kontaktdaten; andere Module halten nur die Personenreferenz (Entscheid 28.11.2026) | Erledigt 🟢 |
| `registry` eigenständig | `registry` läuft ohne `connect` und führt Lernende, Bezugspersonen, Klassen und Lehrpersonen vorerst selbst (Entscheid 17.12.2026, #183) | Erledigt 🟢 |
| Kontaktmodell | §3 bis §6 dieses Konzepts | 🟢 Erledigt (#126, #43, Architektur 0.9.0) |
| Übernahme | wann und wie `connect` die Stammdaten aus `registry` übernimmt | §5c, BESCHLOSSEN 28.12.2026 (Kachel, #43) |

W1 und der Entscheid vom 17.12.2026 widersprechen sich nicht: Das Kontaktmodell gilt als **Zielbild**. Bis `connect`
besteht, richtet sich `registry` beim Bau seiner Tabellen nach diesem Modell, damit die spätere Übernahme ohne Umbau
der Bedeutung auskommt.

## 3. Kontaktmodell (K1)

Ein Kontakt hat keine feste Rolle. Was er ist, ergibt sich aus Personengruppe, Zugehörigkeit und Beziehung.

| Baustein | Bedeutung | Tabellen im Entwurf | Beispiele |
| --- | --- | --- | --- |
| **Kontakt** | Person oder Organisation | `contacts`, `persons`, `legal_entities` | Schülerin, Mutter, Fachstelle, Firma |
| **Personengruppe** | Art der Person, mit Zeitraum; mehrere gleichzeitig (RO5) | `contact_person_groups`, `module_person_groups` | Lernende, Erziehungsberechtigte, Lehrperson, Behördenmitglied |
| **Verbund** | Gruppe von Kontakten | `groups` | Haushalt, Klasse, Schulhaus, Gremium |
| **Zugehörigkeit** | Kontakt in einem Verbund, mit Funktion und Zeitraum | `memberships`, `membership_functions` | Mitglied der Behörde, Mitglied des Haushalts |
| **Beziehung** | Kontakt zu Kontakt, mit Zeitraum | `relationships`, `relationship_custody`, `emergency_contacts` | erziehungsberechtigt, Notfallkontakt, arbeitet bei |
| **Kommunikationswege** | Telefon, E-Mail, Adresse; je Personengruppe trennbar | `contact_channels`, `addresses`, `contact_addresses` | schulische und private Adresse |
| **Sperrvermerke** | Auskunfts- und Adresssperre, auch gegenüber einer bestimmten Person | `contact_restrictions` | Adresse nicht an den anderen Elternteil |
| **Stammdaten der Person** | Angaben zur Person | `person_details`, `person_languages`, `person_origins`, `contact_consents` | Geburtsdatum, Sprachen, Heimatort, Einwilligungen |
| **Kennung im Fremdsystem** | Zuordnung zu Schulverwaltung und anderen Systemen | `external_identifiers`, `source_systems` | ID in der Schulverwaltung |

Regeln:

- Ein Modul erhält nur Kontakte einer Personengruppe, die für das Modul zugelassen ist (`module_person_groups`).
- Mehrere Personengruppen in einer Person werden nicht zusammengezählt: Wer Elternteil und Lehrperson ist, sieht je
  Zusammenhang nur, was die jeweilige Rolle erlaubt (Rechte nur aus Rollen, W6).
- Jede Personengruppe, Zugehörigkeit und Beziehung hat einen Zeitraum; beendet wird mit Enddatum, nicht durch Löschen.
- Ein Kontakt ohne laufende Personengruppe hat keinen Zweck mehr und wird nach der Frist des Löschkonzepts zur
  Löschung vorgeschlagen (DB B3).
- Sperrvermerke gelten in jedem Modul, das Kontaktdaten zeigt oder weitergibt; sie reisen mit dem Auszug (§5). Sie
  wirken unabhängig vom Recht der handelnden Person; nur ihre Einzelheiten brauchen das Recht (DB B2b Ziffer 1, #247).

Massgebend für Tabellen und Felder ist die DBML-Datei; sie bleibt **Entwurf**, bis #43 das Schema festlegt (W8).

## 4. Datenklassen (K2)

- `connect` enthält kein Feld der Klasse «besonders schützenswert».
- Felder mit dem Merkmal **«erhöhter Schutz»** (DB B2a): Sperrvermerke, Sorge- und Auskunftsrecht mit
  «wohnt bei» und «abholberechtigt», Nationalität und Heimatort, Sprachen und Dolmetschbedarf.
- Die AHV-Nummer führt `connect` nicht (KONZEPT-DATENSCHUTZ-ZH §6b AH1), auch nicht als Zusatzfeld.
- Zusatzfelder der Schule tragen ihre Datenklasse und das Merkmal an der Definition.
- Referenzlisten (Länder, Kantone, Gemeinden, Ortschaften, Sprachen) folgen DB E4a.

## 5. Wie andere Module Namen und Adressen erhalten (K3 – BESCHLOSSEN 18.12.2026)

Zur Wahl stehen der **Abruf** (das Modul fragt `connect` bei jedem Bedarf) und der **Auszug** (das Modul hält eine
Kopie der Felder, die es braucht).

| Kriterium | Abruf | Auszug |
| --- | --- | --- |
| Datenminimierung | keine Kopie | Kopie nur der gemeldeten Felder |
| Geschwindigkeit, Listen und Suche im Modul | jede Liste hängt an `connect` | schnell, im Modul sortier- und durchsuchbar |
| Ausfall von `connect` | Modul zeigt keine Namen | Modul arbeitet weiter |
| Löschen und Berichtigen | ein Ort | jeder Auszug muss nachziehen |

**Entscheid 18.12.2026 (Kachel, #126): Auszug nach Bedarf, Abruf für den Rest.**

1. Jedes Modul nennt im Steckbrief je Personengruppe die Felder, die es dauernd braucht, mit Zweck (`contact_fields`).
   Vorgabe ist der kleinste Satz: Anzeigename und Personengruppe. Mehr (z. B. Adresse für den Versand) nur mit Zweck.
2. `connect` liefert diesen Auszug über den Synchronisationsvertrag (API B6). Ereignisse tragen wie bisher nur IDs
   (SP7); das Modul holt die geänderten Felder ab.
3. Felder mit dem Merkmal «erhöhter Schutz» stehen **nie** im Auszug. Braucht ein Modul sie, ruft es sie im Einzelfall
   ab, mit Recht und Eintrag im Protokoll (DB B2a, DB-E22). Ausnahme: Sperrvermerke reisen als Ja/Nein-Hinweis mit,
   damit kein Modul eine gesperrte Adresse zeigt. Der Hinweis nennt weder Art noch Gegenpartei; bei «Ja» liefert
   `connect` die Adressen und Kommunikationswege des Kontakts nicht mehr in den Auszug, und das Modul entfernt sie
   (DB B2b SV10, Im Test, #247).
4. Endet die Personengruppe, die den Bezug begründet, oder wird die Person gelöscht, entfernt das Modul seinen Auszug
   (Löschregister, DB B3); der Auszug ist Teil der Auskunft nach DB B8.
5. Alles, was nicht im Auszug steht, holt das Modul bei Bedarf per Abruf.

## 5a. Wer die UUID einer Person erzeugt (K4 – BESCHLOSSEN 28.12.2026 (Kachel), #43)

1. Die Kennung einer Person auf der Plattform ist `platform_id` (UUID v7, DB E3). Sie entsteht **einmal**, in dem Modul, das die
   Person zuerst als Stammdaten der Schule erfasst: in `connect`, und solange es `connect` nicht gibt, in `registry` oder einem
   anderen Modul, das Stammdaten befristet selbst führt.
2. `connect` übernimmt eine bestehende `platform_id` unverändert. Danach vergibt nur noch `connect` neue.
3. **Ident vergibt keine** `platform_id` für Personen. Ident führt Konten; ein Konto wird über `issuer` und `subject` mit der
   Person verbunden (DB B4). Viele Personen haben nie ein Konto, und ein Konto kann zu mehreren Schulen gehören.
4. Die Kennung enthält keine Angaben zur Person, lässt aber den Zeitpunkt der Erfassung erkennen (UUID v7); sie wird nie wiederverwendet. Sie gilt als Personendatum. Sie gilt je Organisation:
   Dieselbe Person an zwei Schulen hat zwei Kennungen, ein Abgleich über Schulen hinweg findet nicht statt.
5. Führen zwei Module dieselbe Person mit verschiedenen Kennungen, schlägt `connect` das Zusammenführen vor; eine Person der
   Schulverwaltung bestätigt es. Die Kennung der führenden Quelle bleibt, die andere wird als Verweis geführt.
   Sperren beider Einträge bleiben bestehen. Das Zusammenführen steht im Protokoll und lässt sich befristet rückgängig machen
   (90 Tage, BESCHLOSSEN 02.01.2027, Kachel, #22). Die abgelöste Kennung steht mit Datum in einer eigenen Tabelle und wird mit der Person gelöscht.

## 5b. ID-Zuordnung und Anbindungen (K5 – BESCHLOSSEN 28.12.2026 (Kachel), #43)

Tabellen `source_systems` und `external_identifiers` nach dem [Entwurf](datenmodell/kontakt-kern.dbml), ergänzt um:

| Feld | Zweck |
| --- | --- |
| `organization_id` | Mandant der Zuordnung (DB B1); eindeutig ist die Kennung je Organisation, Fremdsystem und Art |
| `object_type` | Person, Klasse oder Schulhaus; die Zuordnung gilt nicht nur für Kontakte |
| `status` | `proposed`, `confirmed`, `ended`; nur `confirmed` wird abgeglichen |
| `last_synced_at`, `ended_at` | letzter erfolgreicher Abgleich, Ende der Zuordnung |

Regeln:

- Je Feld ist genau ein System führend; der Abgleich schreibt nie in beide Richtungen auf dasselbe Feld.
- Zugeordnet wird über eine Kennung. Ein Treffer nur über Name und Geburtsdatum ist ein Vorschlag, den eine Person bestätigt.
- Die AHV-Nummer dient nie als Schlüssel der Zuordnung (KONZEPT-DATENSCHUTZ-ZH §6b AH5).
- Der erste Abgleich und jede Änderung an vielen Personen laufen zuerst als Probelauf mit Anzahl; auffällig viele Löschungen halten an.
- Jedes Fremdsystem erhält nur die Felder, die sein Zweck braucht; der Zweck steht im Verzeichnis der Bearbeitungen. Einträge
  im Protokoll nennen Kennungen und Anzahl, keine Werte.
- Beendete Zuordnungen werden nach 90 Tagen gelöscht (BESCHLOSSEN 02.01.2027, Kachel, #22). Wird die Person gelöscht, meldet `connect` dies
  jedem belieferten Fremdsystem und hält das Ergebnis ohne Werte fest.
  Sobald diese Meldung abgeschlossen ist, löscht `connect` die Zuordnungen des Objekts; ein Test prüft auf verwaiste Einträge.
  Abgelehnte Vorschläge werden sofort gelöscht, unbestätigte nach 90 Tagen (gleiche Kachel).
- Kein Abgleich mit echten Daten ohne Vertrag nach § 25 IDV, Angabe von Datenstandort, Unterauftragnehmern und Auslandzugriff sowie
  Folgenabschätzung. Sperren gelten auch hier (DB B2b SV1, SV7).
- `connect` spricht Fremdsysteme nur über EduKSX-Connectors an (Plattform 4.2).

| Fremdsystem | Richtung | Inhalt | Stand der Anbindung (EduKSX-Connectors) | Status |
| --- | --- | --- | --- | --- |
| Escola | lesen, später schreiben | Lernende, Klassen, Bezugspersonen | gebaut, Anmeldung am echten System bestätigt | In Arbeit |
| CMI | lesen, später schreiben | Kontakte, Dossiers | gebaut, am echten System nicht geprüft | In Arbeit |
| Microsoft Entra ID | schreiben | Konten und Gruppen; Abgleich mit Ident über KONZEPT-IDENT §3c | Durchreiche, nicht geprüft | In Arbeit |
| Jamf | schreiben | Zuordnung von Geräten | Durchreiche, nicht geprüft | In Arbeit |
| LMVZ | schreiben | Zugänge zu Lehrmitteln | inoffizielle Schnittstelle, nicht geprüft; Zulässigkeit ZU PRÜFEN | Offen, Auslöser: eine Schule braucht diese Anbindung; Zulässigkeit ZU PRÜFEN |
| Apple School Manager, Google Workspace | schreiben | Konten und Klassen | keine Anbindung vorhanden | Offen, Auslöser: eine Schule braucht diese Anbindung |
| IDA | siehe K6 | Personen für Lizenzen und Geräte | vorbereitet, IDA bietet noch keine Schnittstelle | Offen, Auslöser: eine Schule braucht diese Anbindung |

## 5c. Abgrenzungen und Übernahme (K6, K7 – BESCHLOSSEN 28.12.2026 (Kachel), #43)

- **`licence` ist ein eigenes Modul** und nicht Teil von `connect`. `connect` bleibt bei Stammdaten und Abgleich; wer welche
  Lizenz hat, ist ein eigener Zweck mit eigenen Rechten und eigener Löschfrist. Gebaut wird es erst bei Bedarf.
- **IDA** (Lizenz- und Geräteportal) **bleibt ein eigenes Produkt** und wird kein Modul. Es wird höchstens über EduKSX-Connectors
  angebunden und erhält nur Namen, Klasse und Kennung der Personen, die eine Lizenz oder ein Gerät haben. Entsteht `licence`, wird
  neu beurteilt, ob es den Teil Lizenzen übernimmt.
- **Übernahme aus `registry` (K7):** erst, wenn ein zweites Modul dieselben Stammdaten braucht. Ablauf: `connect` liest den Bestand
  mit den bestehenden `platform_id`, beide laufen im Vergleich nebeneinander, dann wechselt die Führung an einem Stichtag je
  Organisation. Nach dem Stichtag behält `registry` nur den Auszug nach §5; die übrigen Stammdaten werden nach bestandenem Vergleich
  gelöscht, und der Vergleich ist befristet. `registry` bleibt danach ohne `connect` lauffähig (#183).

## 6. Abgleich mit beschlossenen Konzepten

| Konzept | Befund | Status |
| --- | --- | --- |
| DB-Standard E2 (Schema je Modul) | kein Widerspruch: Die Tabellen liegen im Schema von `connect`; andere Module greifen nicht darauf zu | Erledigt 🟢 |
| DB-Standard E3 (Personen nur als Referenz) | kein Widerspruch: Module halten `platform_id` bzw. `issuer` + `subject`; der Auszug nach §5 ist eine zweckgebundene Kopie über die API, kein gemeinsamer Zugriff | Erledigt 🟢 |
| DB-Standard E4 / DB-E17 | nachgeführt: `connect` führt die Stammdaten der Organisation; Ausnahme `registry` und Stand vom 17.12.2026 vermerkt | Erledigt 🟢 |
| MODULE-UEBERSICHT | Abschnitt `connect` verweist auf dieses Konzept; kein Widerspruch | Erledigt 🟢 |
| KONZEPT-ROLLEN §2 (Personengruppen ohne Rechte) | kein Widerspruch (W6 übernommen) | Erledigt 🟢 |
| KONZEPT-CORE | kein Widerspruch: C7 (Personenreferenz) passt zu K4; der Core führt keine Stammdaten | 🟢 Erledigt (#43, Architektur 0.9.0) |
| KONZEPT-IDENT | kein Widerspruch: Ident führt Konten und Zugehörigkeiten, keine Stammdaten (I14); der Abgleich mit der Personalgruppe (§3c) legt Konten an, keine Personen in `connect` | 🟢 Erledigt (#43, Architektur 0.9.0) |
| KONZEPT-PROTOKOLLIERUNG | kein Widerspruch: Abgleiche protokollieren Kennungen und Anzahl; die Einsicht in Felder mit «erhöhtem Schutz» folgt GW1 bis GW6 (KONZEPT-ROLLEN §5) | 🟢 Erledigt (#43, Architektur 0.9.0) |

## 7. Offene Punkte

| Punkt | Wo geklärt | Status |
| --- | --- | --- |
| K3 Abruf oder Auszug | entschieden am 18.12.2026: Auszug nach Bedarf, Abruf für den Rest (#126) | Erledigt 🟢 |
| UUID-Hoheit, ID-Zuordnung, Abgleich mit Fremdsystemen, Abgrenzung zu `licence` | K4 bis K6 (§5a bis §5c) | 🟢 Erledigt (#43, Architektur 0.9.0) |
| Übernahme der Stammdaten aus `registry` | K7 (§5c) | 🟢 Erledigt (#43, Architektur 0.9.0) |
| Geburtsdatum | bei den Stammdaten der Person (`person_details`), nie am Kontakt und nie im Auszug ohne eigenen Zweck; BESCHLOSSEN 28.12.2026 (Kachel, #43) | 🟢 Erledigt (#43, Architektur 0.9.0) |
| Notizen am Kontakt | keine freien Notizen in `connect`; Fachliches gehört ins Fachmodul mit dessen Rechten; BESCHLOSSEN 28.12.2026 (Kachel, #43), bestätigt 02.01.2027 (#22, Frage 7) | Im Test |
| Heimatort ohne zuordenbare Gemeinde | kein Freitext: Die Referenzliste führt auch aufgehobene Gemeinden (historisiertes Verzeichnis, DB E4a); für Personen ohne Schweizer Bürgerrecht bleibt das Feld leer; BESCHLOSSEN 28.12.2026 (Kachel, #43) | 🟢 Erledigt (#43, Architektur 0.9.0) |
| Einstufung der Grenzfälle «erhöhter Schutz» | personenbezogen mit Merkmal | bestätigt 02.01.2027 (#22, Frage 7) |
| Katalog der Sperrarten mit Deckung je Art; Operation für die Einzelabfrage und Frist des Abgleichs (DB B2b SV2, SV10) | mit dem Bau von `connect`; bis dahin deckt jede Sperre alle Adressen und Kommunikationswege (SV2) | Offen, Auslöser: Bau von `connect` |
| Wo die Zulassung der Personengruppen gepflegt wird (KONZEPT-ROLLEN §2) | mit dem Bau von `connect` | Offen, Auslöser: Bau von `connect` |
| Datenmodell-Entwurf an K4, K5 und den Entscheid zu Notizen anpassen | nachgeführt am 28.12.2026: Zuordnung nach K5, Tabelle für Notizen entfernt | 🟢 Erledigt (#43, Architektur 0.9.0) |
| Ressourcen von `connect` nach Zweckgruppen schneiden (DB B2b Ziffer 2, DB-E27) | mit dem Bau von `connect` (Schnitt verbindlich seit 18.12.2026, #247) | Offen, Auslöser: Bau von `connect` |

## 8. Entscheide

| Nr. | Frage | Entscheid | Status |
| --- | --- | --- | --- |
| K1 | Wer führt die Kontaktdaten | `connect`; Modell nach §3 (W1) | Richtung BESCHLOSSEN 28.11.2026; Beschreibung **Im Test** (#126) |
| K2 | Datenklassen in `connect` | nichts «besonders schützenswert»; Grenzfälle mit Merkmal «erhöhter Schutz» | Richtung BESCHLOSSEN 28.11.2026 (W4); **Im Test** (#129) |
| K3 | Wie andere Module Namen und Adressen erhalten | Auszug nach Bedarf, Abruf für den Rest | BESCHLOSSEN 18.12.2026; Beschreibung **Im Test** (#126) |
| K4 | Wer die UUID einer Person erzeugt | das Modul, das sie zuerst als Stammdaten erfasst; später nur `connect`, nie Ident (§5a) | BESCHLOSSEN 28.12.2026 (Kachel), #43 |
| K5 | ID-Zuordnung und Anbindungen | Tabellen und Regeln nach §5b, Fremdsysteme nur über EduKSX-Connectors | BESCHLOSSEN 28.12.2026 (Kachel), #43 |
| K6 | `licence` und IDA | `licence` eigenes Modul, IDA eigenes Produkt (§5c) | BESCHLOSSEN 28.12.2026 (Kachel), #43 |
| K7 | Übernahme aus `registry` | erst mit dem zweiten Abnehmer, Stichtag je Organisation (§5c) | BESCHLOSSEN 28.12.2026 (Kachel), #43 |

## 9. Verlauf

- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
- 28.12.2026: K4 bis K7 beschlossen (UUID, ID-Zuordnung, `licence` und IDA, Übernahme) und zu Geburtsdatum, Notizen und Heimatort (#43).
- 18.12.2026: Angelegt mit dem Kontaktmodell aus dem Entwurf vom 28.11.2026 (#126); übrige Teile offen (#43).
- 18.12.2026: K3 entschieden – Auszug nach Bedarf, Abruf für den Rest.
- 18.12.2026: Wirkung von Sperrvermerken ohne Recht und Zweckgruppen verweisen auf DB B2b (#247).
