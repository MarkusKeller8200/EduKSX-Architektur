# Konzept: Rollen und Rechte (0.4.0, #77)

Stand: 18.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 25.11.2026 (RO1–RO4) und 10.12.2026 (RO5, RO6);
RO1 ist seit 17.12.2026 **ABGELÖST**, RO3 und §6 sind im Core-Konzept weitergeführt (#195).
Abschnitte mit **EMPFOHLEN** gelten, bis das erste Modul sie umsetzt; **ZU PRÜFEN** klärt die Fachperson (#22).

**Vorrang (#195):** Für Rollen, Geltungsbereiche, Zuweisung, Stellvertretung, Claim und Entzug gilt das
[Rollenkonzept im Core](https://github.com/MarkusKeller8200/EduKSX-Core/blob/main/docs/KONZEPT-ROLLEN.md) (Version 1.4). Dieses Dokument bleibt massgebend für das Namensschema der Rechte (RO2), Minderjährige (RO4) und
Personengruppen (RO5, RO6). Wo beide sich widersprechen, gilt das Core-Konzept.

Baut auf der bestehenden Mechanik auf: Rollen je Modul und Organisation, geprüft wird auf Rechte (DB B4); Scopes
`<modul>:<ressource>.<aktion>` (API C2); Rollen über den Claim `eduksx_roles` (Plattform S1); Rollen im Steckbrief (S5).
Grundlage: [Lückenanalyse](LUECKENANALYSE-0.4.0.md) 2.8, Widerspruch W7 der [Gesamtprüfung](GESAMTPRUEFUNG-0.4.0.md).
Verbindlichkeit: Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md).

## 1. Ziel

Wer in einem Modul eine Rolle vergibt, findet in jedem Modul dieselben Grundrollen, dieselbe Schreibweise der Rechte und
dieselben Regeln für Befristung, Stellvertretung und Austritt. Eine Schule kann jährlich nachweisen, wer was darf.

**Nichtziele:**
- keine Rollen über Module hinweg («Admin überall»); Ausnahme bleibt der Super-Admin aus Ident
- keine Rollenlogik im Client; geprüft wird immer serverseitig (API C2)

## 2. Personengruppen (BESCHLOSSEN, RO5, RO6)

Personengruppen beschreiben, **wer** jemand ist; sie geben keine Rechte. Rechte kommen nur aus Rollen.

| Gruppe | Wert | Edulog-Rolle | Quelle | Typische Rollen |
| --- | --- | --- | --- | --- |
| Schulleitung | `school_management` | `principal` | Ident / Connect | `admin` in Intranet, Staffing, Timetable |
| Verwaltung | `administration` | `administration` | Ident / Connect | `editor` bzw. `admin` in Verwaltungsmodulen |
| Lehrperson | `teacher` | `teacher` | Ident / Connect | `reader`, `editor` in fachlichen Modulen |
| Mitarbeitende | `employee` | – | Ident / Connect | je Modul |
| Behördenmitglied | `board_member` | – | Ident / Connect | je Modul |
| Schülerin, Schüler | `student` | `pupil` | Connect | nur nach RO4 |
| Eltern, Erziehungsberechtigte | `guardian` | `legal_guardian` | Connect | nur nach RO4, nur über Portal |
| IT | `it` | `technician` | Ident | `admin`; Super-Admin nur aus Ident mit zweitem Faktor |
| Extern (Ärztin, Zahnarzt, andere Behörde, Anbieter) | `external` | – | Portal bzw. Servicekonto | nur Portal bzw. Scopes |

Die Edulog-Rolle `other` und eine leere Rolle ergeben keine Personengruppe. Die Abbildung auf Rollen in Ident bleibt, wie
in [KONZEPT-IDENT.md](KONZEPT-IDENT.md) §2.1 beschlossen.

**Ein Begriff, ein Katalog (RO5):** Die «Verwendung» eines Kontakts im [Entwurf Datenmodell](ENTWURF-DATENMODELL.md) ist die
Personengruppe. Eine Person kann **mehreren Personengruppen gleichzeitig** angehören, jede Zugehörigkeit hat einen
**Zeitraum** (`valid_from`, `valid_until`; leeres Ende = offen). Beispiel: Mutter eines Schülers und zugleich
Behördenmitglied.

**Zulassung je Modul (RO6):** Ein Modul erhält aus `connect` nur Kontakte der Personengruppen, die für dieses Modul
zugelassen sind. Beispiel: Time erhält Mitarbeitende und Lehrpersonen, aber keine Schülerinnen, Schüler oder Eltern. Die
Zulassung begrenzt, welche Daten ein Modul bekommt; sie gibt **niemandem Zugang und keine Rechte** (Rollen: §3, Minderjährige: §7).

OFFEN (mit #43, #126): wo die Zulassung gepflegt wird (Steckbrief des Moduls oder Katalog in `connect`) und ob
Schulleitung, Verwaltung, Lehrpersonen und IT zusätzlich als `employee` geführt werden.

## 3. Standardrollen (ABGELÖST, RO1)

> **Abgelöst am 17.12.2026 (Core E21, #195):** Die drei Standardrollen sind keine Pflicht mehr. Ein Modul benennt seine
> Modulrollen frei; geprüft wird das Berechtigungsmanifest. Für Module ohne Schemaversion im Manifest gilt dieser
> Abschnitt übergangsweise weiter (Core E32).

Jedes Modul bietet **mindestens** diese drei Rollen an; die Namen sind in allen Modulen gleich.

| Rolle | Bedeutung | Mindestens |
| --- | --- | --- |
| `reader` | liest alles, was die Organisation im Modul sehen darf | alle `*.read` ausser besonders schützenswerten Feldern |
| `editor` | bearbeitet Fachdaten | `reader` + `*.write` der Fachdaten |
| `admin` | verwaltet das Modul in der Organisation: Einstellungen, Rollen, Importe | `editor` + `*.admin`; zweiter Faktor Pflicht |

- **Fachrollen** sind zusätzlich erlaubt (z. B. `moderator` im Glossary), mit Namen nach Steckbrief-Schema
  (`^[a-z][a-z0-9_]*$`).
- **Super-Admin** bleibt Plattformrolle aus Ident (DB B4); bis zum Anschluss an Ident die höchste geschützte Rolle des
  Moduls. Er ist keine Standardrolle und nicht über die Administration der Organisation vergebbar. Ohne Ident vergibt
  ihn der Plattformbetrieb der Installation nach §8 (RO9).
- Rollen sind kombinierbar; die effektiven Rechte sind die Vereinigung aller Rollen (Vorbild Glossary).

## 4. Namensschema der Rechte (BESCHLOSSEN, RO2)

- Ein Recht heisst **`<ressource>.<aktion>`**, ohne Modulschlüssel; das Modul ergibt sich aus dem Ort (Steckbrief,
  `x-eduksx-ability` in der API-Beschreibung).
- **Ressource** wie im Scope und im Pfad (Plural; Schreibweise wie das Steckbrief-Schema: Kleinbuchstaben, Ziffern,
  `_`). **Aktion:** `read`, `write`, `delete`, `admin` oder eine **Fachaktion** (z. B. `publish`, `moderate`,
  `export`, `report`, `read_sensitive`).
- Jede Fachaktion ist einer Scope-Aktion zugeordnet (z. B. `terms.publish` → `write`), damit ein Token mit
  `glossary:terms.write` sie überhaupt erreichen kann; der Scope begrenzt, das Recht entscheidet (API C2).
- Muster: `^[a-z][a-z0-9_]*\.[a-z][a-z0-9_]*$`. Der Steckbrief (S5) listet die Rechte unter `abilities` mit
  Scope-Aktion (Schema `module-manifest`, ab dieser Version).
- Beispiele: `terms.read`, `terms.publish`, `proposals.write`, `instances.report`, `people.read_sensitive`.

## 5. Rechte auf Datenebene (BESCHLOSSEN, RO3)

> **Weitergeführt im Core-Konzept (#195):** Die Typen der Geltungsbereiche und ihre Schlüssel (`organization`, `site`,
> `unit`, `level`, `class`, `group` …) stehen dort im Abschnitt «Geltungsbereiche und Bedingungen». Eine Zuweisung nennt
> ihren Geltungsbereich immer ausdrücklich; «Organisation» ist keine stille Vorgabe mehr. Die Feldgruppen (`*_sensitive`)
> gelten unverändert.

**Feldgruppen:** Felder der Datenklasse «besonders schützenswert» (DB B2, Stufe «vertraulich» nach
[KONZEPT-DATENSCHUTZ-ZH.md](KONZEPT-DATENSCHUTZ-ZH.md)) liest und ändert nur, wer das eigene Recht
`<ressource>.read_sensitive` bzw. `<ressource>.write_sensitive` hat. `reader` und `editor` haben es nicht von selbst;
jeder Lesezugriff wird protokolliert (DB B11).

**Merkmal «erhöhter Schutz» (BESCHLOSSEN 18.12.2026, Kachel; #129):** Felder der Klasse «personenbezogen» mit dem
Merkmal ([DB B2a](KONZEPT-DB-GUIDELINE.md): AHV-Nummer, Sperrvermerke, Sorge- und Auskunftsrecht, Nationalität,
Sprachen) liest und ändert nur, wer das eigene Recht `<ressource>.read_protected` bzw. `<ressource>.write_protected`
hat.

| Punkt | Regel | Status |
| --- | --- | --- |
| Zuweisung | `reader` und `editor` haben das Recht nicht von selbst; es wird wie ein normales Recht zugewiesen, **ohne** Vier-Augen-Antrag. Eine Klassenlehrperson kann es für ihre Klasse erhalten | Im Test |
| Abgrenzung | `*_sensitive` bleibt den Feldern der Klasse «besonders schützenswert» vorbehalten (Vier-Augen-Antrag, keine Vererbung und Delegation, Core E43) | Erledigt 🟢 |
| Protokoll | jeder Lesezugriff wird protokolliert (DB B11) | Im Test |
| Zweiter Faktor | wer das Recht hat, gilt als privilegiert: zweiter Faktor Pflicht (KONZEPT-ANMELDUNG §3) | Im Test |
| Rollenkonzept im Core | Berechtigungsmanifest um die Feldgruppe ergänzt: Eigenschaft `elevated` (Core-Konzept 1.22, E77; EduKSX-Core #211); Umsetzung im Code in EduKSX-Core #282 | Im Test |
| Sperrvermerke | Die Sperre wirkt auch ohne das Recht; nur ihre Einzelheiten brauchen es (DB B2b Ziffer 1, DB-E26; #247) | Im Test |
| Schnitt nach Zweck | Ein Recht `*_protected` deckt nur Felder eines Zwecks; Module schneiden ihre Ressourcen danach (DB B2b Ziffer 2, DB-E27; #247). BESCHLOSSEN 18.12.2026 (Kachel) | Im Test |

**Teilmengen:** Eine Rollenzuweisung hat einen **Geltungsbereich**:

| Geltungsbereich | Bedeutung | Beispiel |
| --- | --- | --- |
| `organization` | ganze Organisation (Vorgabe) | Schulleitung im Intranet |
| `unit` | eine Einheit der Organisation | Schulhaus Hinterbirch |
| `group` | eine Gruppe | Klasse 2b, Fachschaft |
| `self` | nur eigene Daten | Lehrperson in Time |

Die Zuweisung ist `(user_id, organization_id, role, scope_type, scope_id, valid_from, valid_until, granted_by)`.
Einheiten und Gruppen kommen aus `connect` (Stammdaten, DB E4). Die Prüfung macht ein **Policy-Baustein in
`eduksx/core`**; Module schreiben keine eigene Logik für Geltungsbereiche. RLS in PostgreSQL bleibt die zweite Schicht
(DB-E5, #34).

**Reihenfolge in Core (BESCHLOSSEN 26.11.2026, API G3 «nichts auf Vorrat»):** zuerst Rechte aus Rollen
(`reader`·`editor`·`admin` und Fachrollen), `abilities` im Steckbrief und die Matrix (§8). Geltungsbereiche
(`unit`, `group`, `self`), Befristung, Stellvertretung und `*_sensitive` folgen, sobald das erste Modul sie braucht
(voraussichtlich Time bzw. Intranet).

## 6. Befristung, Stellvertretung, Austritt (EMPFOHLEN)

> **Weitergeführt im Core-Konzept (#195):** Stellvertretung ist dort eine befristete Zuweisung durch die Vergabestelle
> oder eine Delegation durch die Inhaberin bzw. den Inhaber (E30); die Regel zum letzten Admin steht dort als E37.

- **Befristet:** `valid_until` ist bei jeder Zuweisung möglich; abgelaufene Zuweisungen wirken nicht mehr und bleiben im
  Protokoll.
- **Stellvertretung:** eine befristete Zuweisung mit `granted_by` = vertretene Person; sie gibt nie mehr als die
  vertretene Person hat und nie `admin`. Ende spätestens mit der Rückkehr bzw. `valid_until`.
- **Austritt:** Das Ereignis `ident.user.deleted` bzw. die Deaktivierung aus Ident (S4) beendet alle Zuweisungen in
  allen Modulen sofort; `ident.role.changed` gleicht Rollen aus Ident ab. Ohne Ident: Austritt in der Administration
  des Moduls, gleiche Wirkung.
- **Letzter Admin:** Die letzte wirksame Verwaltungsrolle einer Organisation lässt sich nicht entziehen oder sperren
  (Vorbild Glossary).

## 7. Minderjährige (BESCHLOSSEN, RO4 – löst W7)

- **Schülerinnen und Schüler** sehen nur **eigene** Daten (`self`) und nur in Modulen, die das im Steckbrief freigeben.
- **Eltern und Erziehungsberechtigte** sehen nur Daten **ihrer Kinder** (Beziehung aus `connect`) und nur über das
  **Portal**, nie über das Intranet.
- Die Edulog-Rollen `pupil` und `legal_guardian` bleiben gesperrt, bis ein Modul sie im Steckbrief freigibt
  (`audiences` ZU PRÜFEN bei der Umsetzung von Portal bzw. Timetable).
- ZU PRÜFEN (#22): Altersgrenzen (z. B. ab wann Jugendliche selbst entscheiden, was Eltern sehen) und das Ende des
  Zugriffs der Eltern mit der Volljährigkeit.

## 8. Nachweis und Rezertifizierung (EMPFOHLEN)

- **Rollen-Rechte-Matrix je Modul** als Datei `docs/ROLLEN-RECHTE.md`, **aus dem Code erzeugt** (Befehl
  `eduksx:rollen-rechte` in `eduksx/core`, BESCHLOSSEN 26.11.2026); `--check` in der CI prüft, dass Datei und Code
  übereinstimmen.
- **Jährliche Rezertifizierung:** Der `admin` jeder Organisation bestätigt einmal im Jahr die Liste der Zuweisungen;
  nicht bestätigte Zuweisungen von `admin` und `*_sensitive` laufen nach [30 Tagen] ab. Bestätigung im Protokoll.
- Die Matrix ist Teil des Nachweises für das ISMS der Schule (KONZEPT-DATENSCHUTZ-ZH §6).
- **Export des Sicherheitsprotokolls (RO7, Im Test, #240):** Ansehen und Exportieren sind getrennte Rechte. Der
  Export verlangt das eigene Recht `access.audit.export`; es ist privilegiert (zweiter Faktor), jeder Export steht im
  Sicherheitsprotokoll, und ab Werk haben es nur Informationssicherheit und Datenschutz, nicht der `org_admin`. Die
  Vorlage der `access.*`-Rechte führt das Core-Konzept (E27).
- **Halt auf Einträge des Sicherheitsprotokolls (RO8, Im Test, #243):** Einen Halt (Löschsperre für eine benannte
  Auswahl bei Vorfall, Gesuch oder Verfahren; DB-Standard A7a Regel 8) setzt, verlängert und hebt auf, wer das eigene
  Recht `access.audit.hold` hat. Es ist getrennt von `access.audit.read` und `access.audit.export`, privilegiert
  (zweiter Faktor), und ab Werk haben es nur Informationssicherheit und Datenschutz, nicht der `org_admin`. Jeder
  Schritt wirkt erst, wenn eine **zweite Person** mit demselben Recht ihn bestätigt hat; niemand bestätigt den eigenen
  Schritt. Antrag, Bestätigung und Ablehnung stehen im Sicherheitsprotokoll. Ein Halt dauert höchstens 5 Jahre; ist
  seine Überprüfung 30 Tage überfällig, wird das Schulpräsidium benachrichtigt (Core-Konzept F78). Die
  Einträge zu einem Halt bleiben bis zu dessen Ende und danach 12 Monate (DB-Standard A7a Regel 8, DB-E25, #250).
- **Plattformrollen im lokalen Betrieb (RO9, In Arbeit, #254):** Ein Modul im Modus `platform` oder `hybrid` kann
  Plattformrollen (z. B. die globale Redaktion) auch ohne Ident vergeben. Die Regeln sind dieselben wie mit Ident
  (Core-Konzept E41), der Schutz ist nicht schwächer:

  | Punkt | Regel | Status |
  | --- | --- | --- |
  | P1 | Ohne Ident führt der lokale Baustein des Core die Zuweisungen von Plattformrollen selbst. Sie liegen getrennt von den Zuweisungen der Organisationen; ein Weg aus dem einen Kontext gilt nie im anderen (Core-Konzept R45). | In Arbeit |
  | P2 | «Plattformbetrieb» ist lokal, wer die Installation betreibt. Die Rolle des Plattformbetriebs (Betriebsrolle) setzt ein Installationsbefehl mit der Referenz des schriftlichen Auftrags, solange weniger als zwei wirksame Betriebsrollen bestehen (Entscheid 18.12.2026; sonst gäbe es nie eine zweite Person, und der Betrieb bliebe blockiert, wenn eine ausfällt). Vorbild ist der erste Organisations-Admin lokal (Core-Konzept E54). | In Arbeit |
  | P3 | Jede weitere Vergabe folgt E41 unverändert: Antrag, Bestätigung durch eine zweite Person des Plattformbetriebs (nie die begünstigte; ohne zweite Person bleibt der Antrag offen), zweiter Faktor, höchstens 12 Monate, Sicherheitsprotokoll, halbjährliche Überprüfung, Sperre nach 30 Tagen ohne Bestätigung. Die letzte wirksame Zuweisung der höchsten Plattformrolle lässt sich nicht entziehen. | In Arbeit |
  | P4 | Nur Personen und Servicekonten, keine Gäste (E64); jedes Plattformrecht bleibt privilegiert mit zweitem Faktor (E65). Sperren laufen über den Sperrstand der Plattform (E62). | In Arbeit |
  | P5 | Der lokale Claim hat die Form von `eduksx_platform` (E61), gilt nur kurz und verlässt den Core nie. | In Arbeit |
  | P6 | Mit dem Anschluss an Ident endet der lokale Bestand; Ident ist dann das Register. Die Übernahme nach Ident braucht das Austauschformat für lokale Zuweisungen (offen, Core-Konzept F33). | Offen |

- **Übernahme bestehender Rollen (RO10, In Arbeit, #254):** Stellt ein Modul auf das Rollenmodell des Core um, werden
  bestehende Rollen nie still übernommen:

  | Punkt | Regel | Status |
  | --- | --- | --- |
  | U1 | Das Modul liefert eine Zuordnung «bisherige Rolle → Funktionsrolle» bzw. «→ Plattformrolle». Ein Befehl des Core legt daraus je Konto einen Vorschlag an; wirksam wird nichts von selbst. | In Arbeit |
  | U2 | Ein Vorschlag hat keinen Geltungsbereich. Der Organisations-Admin bestätigt ihn und wählt dabei den Geltungsbereich (wie bei Edulog, Core-Konzept E29); Vorschläge für Plattformrollen bestätigt die zweite Person nach P3. | In Arbeit |
  | U3 | Anlegen, Bestätigen, Ablehnen und Verfall stehen im Sicherheitsprotokoll. Bis zur Umstellung des Moduls gilt das bisherige Modell weiter (Core-Konzept E32). | In Arbeit |
  | U4 | Unbestätigte Vorschläge verfallen nach der Frist für offene Anträge. | In Arbeit |

## 9. Beispielmatrix: Glossary

Übersetzung der heutigen Rechte des Glossary (`docs/KONZEPT-BENUTZER.md` dort) in das Schema; die Umstellung im
Glossary ist ein Folgeauftrag (#83).

| Recht (heute) | Recht (neu) | Scope-Aktion | `reader` (Gast) | Benutzer | `moderator` | `editor` | `admin` |
| --- | --- | --- | --- | --- | --- | --- | --- |
| – | `terms.read` | read | ✓ | ✓ | ✓ | ✓ | ✓ |
| `export` | `terms.export` | read | | ✓ | ✓ | ✓ | ✓ |
| `propose` | `proposals.write` | write | | ✓ | ✓ | ✓ | ✓ |
| `moderate` | `proposals.moderate` | write | | | ✓ | | ✓ |
| `edit-terms` | `terms.write` | write | | | ✓ | ✓ | ✓ |
| `publish` | `terms.publish` | write | | | | | ✓ |
| `edit-official` | `official_terms.write` | write | | | | | ✓ |
| `manage-users` | `users.admin` | admin | | | | | ✓ |
| `import`, `lists` | `imports.write`, `lists.write` | write | | | | | ✓ |
| `service-tokens` | `service_tokens.admin` | admin | | | | | ✓ |
| `system` | `system.admin` | admin | Super-Admin (heute Developer) | | | | |

«Benutzer» und `moderator` bleiben Fachrollen des Glossary. `editor` bearbeitet Begriffe, moderiert aber keine
Vorschläge; ob der bisherige Moderator zu `moderator` + `editor` wird, ist ZU PRÜFEN bei der Umstellung.

## 10. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
| --- | --- | --- | --- | --- |
| RO1 | Standardrollen je Modul | reader·editor·admin / fünf Stufen / keine Vorgabe | `reader`, `editor`, `admin`; Fachrollen zusätzlich | ABGELÖST 17.12.2026 durch Core E21 (#195) |
| RO2 | Namensschema der Rechte | `<ressource>.<aktion>` mit Fachaktionen / nur vier Aktionen / mit Modul | `<ressource>.<aktion>`, Fachaktionen mit Zuordnung zu einer Scope-Aktion | BESCHLOSSEN 25.11.2026 |
| RO3 | Datenebene | Feldgruppen + Teilmengen / nur Teilmengen / je Modul | Feldgruppen (`*_sensitive`) und Geltungsbereiche, Policy-Baustein in Core | BESCHLOSSEN 25.11.2026 |
| RO4 | Minderjährige | Freigabe je Modul / vorerst kein Zugang / Eltern auch im Intranet | SuS nur eigene Daten, Eltern nur Kinder und nur über Portal, Freigabe je Modul; löst W7 | BESCHLOSSEN 25.11.2026 |
| RO5 | Personengruppen | Werte wie Datenmodell / wie Edulog | ein Katalog, ergänzt um `employee` und `board_member`; Werte wie im Datenmodell mit Zuordnung zu Edulog; mehrere Gruppen je Person mit Zeitraum | BESCHLOSSEN 10.12.2026 (#130) |
| RO6 | Kontakte je Modul | feste Regel / Empfehlung / keine | Modul erhält nur Kontakte der zugelassenen Personengruppen | BESCHLOSSEN 10.12.2026 (#130) |
| RO7 | Export des Sicherheitsprotokolls | Leserecht genügt / eigenes Recht / eigenes Recht auch für Organisations-Admins | eigenes Recht `access.audit.export`, privilegiert mit zweitem Faktor, ab Werk nur Informationssicherheit und Datenschutz (§8) | Richtung BESCHLOSSEN 18.12.2026 (EduKSX-Core #188, #240); Ausgestaltung **Im Test** |
| RO8 | Halt auf Einträge des Sicherheitsprotokolls | mit dem Exportrecht / eigenes Recht, eine Person / eigenes Recht, zweite Person | eigenes Recht `access.audit.hold`, privilegiert mit zweitem Faktor, ab Werk nur Informationssicherheit und Datenschutz; eine zweite Person mit demselben Recht bestätigt (§8) | Richtung BESCHLOSSEN 18.12.2026 (EduKSX-Core #188, #243); Ausgestaltung **Im Test** |
| RO9 | Plattformrollen ohne Ident | lokal im Core mit den Regeln aus E41 / erst mit Ident / fest in der Konfiguration | lokal im Core: erste Rolle per Installationsbefehl mit Auftragsreferenz, jede weitere mit zweiter Person, zweitem Faktor, höchstens 12 Monate und halbjährlicher Überprüfung (§8, P1–P6) | Richtung BESCHLOSSEN 18.12.2026 (EduKSX-Core #292, #254); Ausgestaltung **In Arbeit** |
| RO10 | Übernahme bestehender Rollen | als Vorschlag zur Bestätigung / direkt wirksam mit Auftrag / nur Anleitung | als Vorschlag ohne Geltungsbereich; der Organisations-Admin bestätigt und wählt den Geltungsbereich (§8, U1–U4) | Richtung BESCHLOSSEN 18.12.2026 (EduKSX-Core #292, #254); Ausgestaltung **In Arbeit** |

## 11. Verlauf

- 25.11.2026: Konzept angelegt (#77), RO1–RO4 im Chat entschieden.
- 26.11.2026: Befehl `eduksx:rollen-rechte` beschlossen; Reihenfolge der Umsetzung in Core nach API G3.
- 10.12.2026: RO5 und RO6 im Chat entschieden: Personengruppen ergänzt, Werte, Mehrfachzugehörigkeit, Zulassung je Modul (#130).
- 17.12.2026: An das Rollenkonzept im Core (Version 1.4) angeglichen: RO1 abgelöst, Geltungsbereiche und Stellvertretung
  verweisen auf das Core-Konzept (#195).
- 18.12.2026: §5 um das Recht `*_protected` für das Merkmal «erhöhter Schutz» ergänzt (Entscheid 18.12.2026, #129).
- 18.12.2026: RO7 – eigenes Recht `access.audit.export` für den Export des Sicherheitsprotokolls (§8, #240).
- 18.12.2026: §5 verweist für Sperrvermerke und den Schnitt der Rechte nach Zweck auf DB B2b (#247).
- 18.12.2026: RO8 – eigenes Recht `access.audit.hold` für den Halt, mit Bestätigung durch eine zweite Person (§8, #243).
- 18.12.2026: RO9 und RO10 – Plattformrollen im lokalen Betrieb und Übernahme bestehender Rollen als Vorschlag (§8, #254).
