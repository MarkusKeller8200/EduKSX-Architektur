# Konzept: connect – Kontaktmodell (#126, Teil von #43)

Stand: 18.12.2026 · Verantwortlich: Markus Keller · Status: **ENTWURF** – das Kontaktmodell (§3 bis §6) ist die
Nachführung des Richtungsentscheids W1 vom 28.11.2026 und **im Test**; alles Übrige zu `connect` (ID-Zuordnung, Abgleich
mit Fremdsystemen, Abgrenzung zu `licence`, Übernahme aus `registry`) ist **OFFEN** und gehört zu #43.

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
| Kontaktmodell | §3 bis §6 dieses Konzepts | Im Test |
| Übernahme | wann und wie `connect` die Stammdaten aus `registry` übernimmt | Offen (#43) |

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
- Felder mit dem Merkmal **«erhöhter Schutz»** (DB B2a): AHV-Nummer, Sperrvermerke, Sorge- und Auskunftsrecht mit
  «wohnt bei» und «abholberechtigt», Nationalität und Heimatort, Sprachen und Dolmetschbedarf, Freitext-Notizen.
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

## 6. Abgleich mit beschlossenen Konzepten

| Konzept | Befund | Status |
| --- | --- | --- |
| DB-Standard E2 (Schema je Modul) | kein Widerspruch: Die Tabellen liegen im Schema von `connect`; andere Module greifen nicht darauf zu | Erledigt 🟢 |
| DB-Standard E3 (Personen nur als Referenz) | kein Widerspruch: Module halten `platform_id` bzw. `issuer` + `subject`; der Auszug nach §5 ist eine zweckgebundene Kopie über die API, kein gemeinsamer Zugriff | Erledigt 🟢 |
| DB-Standard E4 / DB-E17 | nachgeführt: `connect` führt die Stammdaten der Organisation; Ausnahme `registry` und Stand vom 17.12.2026 vermerkt | Erledigt 🟢 |
| MODULE-UEBERSICHT | Abschnitt `connect` verweist auf dieses Konzept; kein Widerspruch | Erledigt 🟢 |
| KONZEPT-ROLLEN §2 (Personengruppen ohne Rechte) | kein Widerspruch (W6 übernommen) | Erledigt 🟢 |
| KONZEPT-CORE, KONZEPT-IDENT, KONZEPT-PROTOKOLLIERUNG | nicht im Einzelnen abgeglichen | Offen (#43) |

## 7. Offene Punkte

| Punkt | Wo geklärt | Status |
| --- | --- | --- |
| K3 Abruf oder Auszug | entschieden am 18.12.2026: Auszug nach Bedarf, Abruf für den Rest (#126) | Erledigt 🟢 |
| UUID-Hoheit, ID-Zuordnung, Abgleich mit Fremdsystemen, Abgrenzung zu `licence` | #43 | Offen |
| Übernahme der Stammdaten aus `registry` | #43 | Offen |
| Geburtsdatum bei den Stammdaten der Person oder am Kontakt | #43 | Offen |
| Notizen am Kontakt beibehalten oder in die Fachmodule verlegen (Freitext umgeht den Schutz) | #43, Fachperson (#22) | Offen |
| Heimatort als Freitext ohne zuordenbare Gemeinde | #43 | Offen |
| Einstufung der Grenzfälle «erhöhter Schutz» | Fachperson (#22) | Offen |
| Katalog der Sperrarten mit Deckung je Art; Operation für die Einzelabfrage und Frist des Abgleichs (DB B2b SV2, SV10) | #43 | Offen |
| Ressourcen von `connect` nach Zweckgruppen schneiden (DB B2b Ziffer 2, DB-E27) | #43 (Schnitt verbindlich seit 18.12.2026, #247) | Offen |

## 8. Entscheide

| Nr. | Frage | Entscheid | Status |
| --- | --- | --- | --- |
| K1 | Wer führt die Kontaktdaten | `connect`; Modell nach §3 (W1) | Richtung BESCHLOSSEN 28.11.2026; Beschreibung **Im Test** (#126) |
| K2 | Datenklassen in `connect` | nichts «besonders schützenswert»; Grenzfälle mit Merkmal «erhöhter Schutz» | Richtung BESCHLOSSEN 28.11.2026 (W4); **Im Test** (#129) |
| K3 | Wie andere Module Namen und Adressen erhalten | Auszug nach Bedarf, Abruf für den Rest | BESCHLOSSEN 18.12.2026; Beschreibung **Im Test** (#126) |

## 9. Verlauf

- 18.12.2026: Angelegt mit dem Kontaktmodell aus dem Entwurf vom 28.11.2026 (#126); übrige Teile offen (#43).
- 18.12.2026: K3 entschieden – Auszug nach Bedarf, Abruf für den Rest.
- 18.12.2026: Wirkung von Sperrvermerken ohne Recht und Zweckgruppen verweisen auf DB B2b (#247).
