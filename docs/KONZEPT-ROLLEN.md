# Konzept: Rollen und Rechte (0.4.0, #77)

Stand: 22.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 25.11.2026 (RO1–RO4) und 10.12.2026 (RO5, RO6);
RO1 ist seit 17.12.2026 **ABGELÖST**, RO3 und §6 sind im Core-Konzept weitergeführt (#195). RO17–RO22: Entscheide vom 18. und 20.12.2026 (§8e); RO23 und RO24: 22.12.2026 (§8f, §8g). RO25 und RO26: 22.12.2026 (§8h, §8i). RO27 und RO28: 23.12.2026 (§8j, §8k).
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
- Der Zugang zur Administration heisst in jedem Modul `administration.access` (RO17, §8e).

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
  | P6 | Mit dem Anschluss an Ident endet der lokale Bestand der Plattformrollen des Betriebs; Ident ist dann das Register. Was daneben lokal bestehen darf (Notfallkonten, Externe im Modus `mixed`, Übergang), regelt §8h (RO25, 22.12.2026, #325). Die Übernahme nach Ident braucht das Austauschformat für lokale Zuweisungen (offen, Core-Konzept F33). | Offen |

- **Übernahme bestehender Rollen (RO10, In Arbeit, #254):** Stellt ein Modul auf das Rollenmodell des Core um, werden
  bestehende Rollen nie still übernommen:

  | Punkt | Regel | Status |
  | --- | --- | --- |
  | U1 | Das Modul liefert eine Zuordnung «bisherige Rolle → Funktionsrolle» bzw. «→ Plattformrolle». Ein Befehl des Core legt daraus je Konto einen Vorschlag an; wirksam wird nichts von selbst. | In Arbeit |
  | U2 | Ein Vorschlag hat keinen Geltungsbereich. Der Organisations-Admin bestätigt ihn und wählt dabei den Geltungsbereich (wie bei Edulog, Core-Konzept E29); Vorschläge für Plattformrollen bestätigt die zweite Person nach P3. | In Arbeit |
  | U3 | Anlegen, Bestätigen, Ablehnen und Verfall stehen im Sicherheitsprotokoll. Bis zur Umstellung des Moduls gilt das bisherige Modell weiter (Core-Konzept E32). | In Arbeit |
  | U4 | Unbestätigte Vorschläge verfallen nach der Frist für offene Anträge. | In Arbeit |

### 8a. Halt im Betrieb mit Ident (RO11, BESCHLOSSEN 18.12.2026 – EduKSX-Ident #93)

**Anlass:** Der Core setzt die zweite Person beim Halt heute nur im lokalen Betrieb durch (Core-Konzept E76, F83 a);
`Access\AuditHolds` und die Seite «Halt» verweigern mit Ident, und das Modul müsste den Ablauf selbst bauen. Zwei
Konten derselben Person verhindert nichts (F83 c). Damit der Halt in beiden Betriebsarten gleich geschützt ist
(Core-Konzept R44), braucht es eine Abgrenzung.

Geprüft durch den `privacy-reviewer` am 18.12.2026: «unbedenklich mit Auflagen»; die acht Auflagen sind unten eingearbeitet
(HI3, HI4, HI6, HI7, HI8, HI11, HI12 und die Bewertung von V1).

**Grundsatz:** Ident vergibt das Recht und kennt die Person. Der Ablauf mit Antrag und Bestätigung bleibt beim
Protokoll, also im Baustein des Core im Modul. Ident erfährt von einem Halt nichts, ausser bei der Bestätigung über das Schulpräsidium (HI6) den Zeitpunkt der Besetzungsabfrage (HI2, KONZEPT-IDENT IA8).

| Variante | Beschreibung | Bewertung |
| --- | --- | --- |
| V1 Ablauf im Core, Recht und Person aus Ident | `Access\AuditHolds` erhält einen Weg für den Betrieb mit Ident: Recht und Person aus dem geprüften Token, Anträge wie lokal in der Datenbank des Moduls | **Gewählt am 18.12.2026:** ein Ablauf für beide Betriebsarten (R44); Geschäftsnummer, Anlass und Auswahl verlassen das Modul nicht (Datenminimierung); keine Angaben zum Halt an Ident, keine neue Schnittstelle. Neu sind in Ident nur die Anzeige (HI4) und die Meldung (HI5) |
| V2 Ablauf zentral in Ident | Ident führt Anträge und Bestätigungen und meldet dem Modul den bestätigten Halt | Ident erhielte Geschäftsnummern und die Auswahl (wer betroffen ist) aus allen Modulen und Schulen; widerspricht dem Nichtziel «keine Inhalte der Module»; Ident hat keine Oberfläche; ein Ausfall von Ident verhindert den Halt |
| V3 Jedes Modul baut den Ablauf selbst (heute F83 a) | Das Modul prüft das Recht und ruft `Security\SecurityHolds` | Schutz je Modul verschieden, zweite Person leicht vergessen; widerspricht R44 |

Festlegungen zu V1 (der Status nennt den Stand der Umsetzung):

| Nr. | Punkt | Liegt bei | Festlegung | Status |
| --- | --- | --- | --- | --- |
| HI1 | Vergabe des Rechts | Ident | `access.audit.hold` ist Teil der Vorlage der `access.*`-Rechte (Core E27) und hängt ab Werk an den Rollen für Informationssicherheit und Datenschutz. Ident weist diese Funktionsrollen zu (EduKSX-Ident #36), mit den Regeln für privilegierte Vergaben (Core E26, E43, R15). Das Recht kommt wie jedes andere im Claim `eduksx_roles` mit Geltungsbereich «ganze Organisation» ins Modul; es gibt keinen eigenen Claim | Offen |
| HI2 | Antrag, Bestätigung, Ablehnung | Core (im Modul) | Ein Ablauf für beide Betriebsarten in `Access\AuditHolds`, Anträge in `security_hold_requests` des Moduls. Mit Ident prüft der Baustein das Recht bei jedem Schritt aus dem geprüften Token und dem Sperrstand (Core E52), nicht aus lokalen Zuweisungen. Ident erhält weder Geschäftsnummer noch Anlass noch Auswahl, auch nicht als Ereignis. Abweichung für HI6 (Vorschlag 18.12.2026, KONZEPT-IDENT IA8): Bestätigt das Schulpräsidium, fragt der Core mit Ident die Besetzung mit `rights: ["access.audit.hold"]` ab. Ident erfährt dadurch nur, dass in diesem Modul zu diesem Zeitpunkt eine Bestätigung über das Schulpräsidium läuft, nie Geschäftsnummer, Anlass oder Auswahl. Restrisiko wie EA8 in die Folgenabschätzungen von Ident und Core | Offen |
| HI3 | «Eine andere Person» | Core, Kennung aus Ident | Verglichen wird die Kennung des Kontos aus Ident (Aussteller und `subject`, Plattform S4), zeichengenau und ohne Umschreiben in Kleinbuchstaben (Core E58), nie ein Anzeigename. Dieselbe Form gilt für die Kennung im Antrag, in der Auswahl, im Protokoll und beim Vergessen. Beantragen und bestätigen kann nur eine Person, nie ein Gast, ein Servicekonto, eine Stellvertretung oder eine Plattformrolle | Offen |
| HI4 | Zwei Konten derselben Person | Ident (Vergabe), Schule (Organisation) | Technisch erkennt Ident dieselbe Person nur am selben Konto bzw. an derselben Edulog-Kennung. Deshalb ist die Zuweisung einer Rolle mit `access.audit.hold` ein Antrag mit zweiter Person (Freigabe wie Core E43; im Manifest des Core nachzuführen), niemand weist sie sich selbst zu. Ident zeigt dabei, welche Konten das Recht in der Organisation schon haben, nur der vergebenden und der genehmigenden Stelle; diese bestätigt, dass es eine andere Person ist. Die jährliche Rezertifizierung (§8) prüft es erneut. Restrisiko: Eine Person mit zwei bestätigten Konten bleibt möglich; es ist in der Folgenabschätzung zu nennen | Offen |
| HI5 | Mindestbesetzung | Ident | Haben in einer Organisation weniger als zwei Konten das Recht, ist kein Halt möglich und Einträge können während eines Verfahrens ablaufen. Ident meldet das der Organisation (Organisations-Admin, Informationssicherheit, Datenschutz) und nennt dabei nur die Anzahl der Konten, keine Namen. Ident weist das Recht nie von selbst zu | Offen |
| HI6 | Nur eine berechtigte Person | Schule | Entschieden am 18.12.2026, wie beim Aufheben der eingeschränkten Bearbeitung (Core E84 h): Fehlt die zweite berechtigte Person, bestätigt ausschliesslich das Schulpräsidium, nie der Organisations-Admin und nie die ADV (Core E76 nimmt den Organisations-Admin vom Halt aus). Es sieht Anlass, Art der Auswahl und Datum der Überprüfung, nicht die Einträge. Gilt in beiden Betriebsarten. ZU PRÜFEN durch die Fachperson Datenschutz (#22), zusammen mit E84 h. Mit Ident fragt der Core die fehlende zweite Person nach KONZEPT-IDENT IA8 ab (siehe HI2) | Offen |
| HI7 | Zweiter Faktor | Zitadel, geprüft im Core | Jeder Schritt verlangt eine frische Bestätigung des zweiten Faktors aus dem Token (`acr`, `auth_time`; Plattform S1), höchstens 15 Minuten alt (Core R7); die Seite darf 10 Minuten verlangen und schickt die Person dafür erneut zur Anmeldung. Das Modul prüft keinen eigenen zweiten Faktor. Liefert der Anbieter `acr` und `auth_time` nicht verlässlich (im Plan zur Anmeldung noch offen), ist kein Schritt möglich; es gibt kein Ausweichen auf einen schwächeren Nachweis | Offen |
| HI8 | Entzug und Löschung während eines offenen Antrags | Ident meldet, Core wendet an | Verliert die antragstellende Person das Recht (Ereignis oder Sperrstand), lässt sich ihr Antrag nur noch ablehnen; bei veraltetem Sperrstand wird jeder Schritt verweigert. Meldet Ident die Löschung eines Kontos, wirkt das wie das Vergessen im lokalen Betrieb (F83): offene Anträge fallen weg, in entschiedenen wird die Kennung entfernt. Verpasste Löschungen holt der Bestandsabgleich nach (KONZEPT-BESTANDSABGLEICH). ZU PRÜFEN (#22): ob ein offener Antrag wegfallen darf, wenn das Konto aus seiner Auswahl gelöscht wird (ein Halt liesse sich so vereiteln); gilt gleich im lokalen Betrieb | Offen |
| HI9 | Protokoll | Core (im Modul); Ident nur für die Vergabe | Antrag, Bestätigung, Ablehnung und abgewiesene Versuche stehen im Sicherheitsprotokoll des Moduls wie lokal, mit der Kennung aus HI3 und ohne Geschäftsnummer. Ident protokolliert nur die Zuweisung und den Entzug des Rechts | Offen |
| HI10 | Direkter Aufruf von `Security\SecurityHolds` | Core | Oberflächen und Schnittstellen eines Moduls gehen in beiden Betriebsarten nur über `Access\AuditHolds`. `Security\SecurityHolds` bleibt dem Core und dem täglichen Befehl vorbehalten; der Satz «mit Ident Sache des Moduls» (F83 a) entfällt | Offen |
| HI11 | Halt auf dem Protokoll von Ident selbst | Plattformbetrieb | Ident führt ein eigenes Sicherheitsprotokoll (Betreiberbefehle) und prüft keine Rechte einer Schule. Entschieden am 18.12.2026: Ein Halt dort ist Sache des Plattformbetriebs, per Betreiberbefehl, bestätigt durch eine zweite Betreiberperson (Muster Core E41), mit Geschäftsnummer, Anlass, Datum der Überprüfung und Höchstdauer wie in DB-Standard A7a Regel 8; die Auswahl ist auf eine Organisation begrenzt. Eine Schule verlangt ihn über den Betrieb (Bearbeiten im Auftrag); setzt der Betrieb ihn aus eigenem Anlass, meldet er ihn der betroffenen Schule. Anlässe, Fristen und Meldung regelt der Vertrag (Vorlage AUFTRAGSBEARBEITUNG-ZH Teil E, KONZEPT-DATENSCHUTZ-ZH §3a; Vorschlag, #265). Wer von der Auswahl erfasst ist, beantragt und bestätigt nicht. Voraussetzung für eine technisch durchgesetzte zweite Person ist eine persönliche, angemeldete Betreiberkennung mit zweitem Faktor (EduKSX-Ident #36); bis dahin ist sie eine organisatorische Massnahme, das Restrisiko steht in der Folgenabschätzung von Ident (I8) | Offen |
| HI12 | Vergabe durch den Plattformbetrieb | Plattformbetrieb, Schule | Solange Ident nur Betreiberbefehle kennt, vergibt und entzieht der Plattformbetrieb das Recht nur auf schriftlichen Auftrag der Schule (wie beim ersten Organisations-Admin, Core E25). Jede Vergabe und jeder Entzug wird den übrigen Berechtigten und dem Schulpräsidium gemeldet, nur mit Kennung und Rolle: Ein Entzug bei einer von zwei Personen verhindert jeden Halt (HI5, HI8) | Offen |

Welche Anmeldungen über Ident ein Halt der Schule erfasst, regelt §8g (RO24): nur Einträge mit bekannter Organisation.

Nicht Teil dieser Abgrenzung: Fristen und Dauer des Halts (DB-Standard A7a Regel 8, DB-E25) und die Frage, was einen
Antrag auslöst (Betriebskonzept der Organisation, im Core-Konzept offen).

Folgearbeiten (Issues mit `triage`, umgesetzt wird nach Freigabe):

| Issue | Inhalt | Status |
| --- | --- | --- |
| EduKSX-Core #320 | `Access\AuditHolds` und Seite «Halt» im Betrieb mit Ident (HI2, HI3, HI7, HI8, HI10); Freigabe bei der Zuweisung (HI4); Core-Konzept F83 a und c und die Folgenabschätzung (F83 f) nachführen | Offen |
| EduKSX-Ident #95 | Anzeige der bestehenden Berechtigten beim Zuweisen und Meldung der Mindestbesetzung (HI4, HI5), Meldung von Vergabe und Entzug (HI12), mit EduKSX-Ident #36 | Offen |
| EduKSX-Ident #96 | Halt auf dem eigenen Sicherheitsprotokoll mit zweiter Betreiberperson (HI11); Folgenabschätzung von Ident nachführen (Aufbewahrung über ein Jahr hinaus bei einem Halt, Zugriff des Betriebs auf die Anträge der Module) | Offen |

### 8b. Grundrechte des Kontos, Selbstgründung, fachliche Plattformrollen (RO12–RO14, BESCHLOSSEN 18.12.2026 – #262)

**Anlass:** Das Glossary stellt mit Etappe 6b auf das Rollenmodell um (Modus `hybrid`, Core-Konzept E51,
EduKSX-Glossary #682). Dabei passen drei Stellen nicht: Die Rechte, die jedes angemeldete Konto hat, haben weder in
einer Organisation noch auf der Plattform Platz (Core-Konzept E65, R14). Wer eine Organisation gründet, gäbe sich
selbst die Rolle `org_admin` (Core-Konzept R6, E36, E54). Und Moderation und Redaktion würden als Plattformrollen
gleich streng vergeben wie der Plattformbetrieb (Core-Konzept E41).

Geprüft durch den `privacy-reviewer` am 18.12.2026: die drei empfohlenen Wege je «unbedenklich mit Auflagen»; die
Auflagen sind unten eingearbeitet. **Entschieden am 18.12.2026 (Projektverantwortliche:r, drei Kacheln zu #262):** G1, O1 und R2. Bis zur Umstellung
gilt im Glossary das bisherige Modell (Core-Konzept E32).

**Varianten**

| Frage | Variante | Bewertung | Status |
| --- | --- | --- | --- |
| Grundrechte | G1 Recht des Moduls ausserhalb des Manifests, mit Leitplanken | **Entschieden.** Kein Umbau im Core; betroffen sind nur eigene Daten und öffentliche Inhalte | Erledigt ✅ |
| | G2 eigener Kontext `account` im Manifest des Core | Ein Prüfweg und ein Nachweis, aber mittlerer bis grosser Umbau für ein einziges Modul; neu zu prüfen, sobald ein zweites Modul Grundrechte braucht | Erledigt ✅ |
| | G3 jetzt G1, später G2 | Zwei Umstellungen im Modul | Erledigt ✅ |
| | G4 persönliche Organisation je Konto | Verzerrt das Mandantenmodell, zusätzliche Datensätze je Konto, Selbstvergabe; verworfen | Erledigt ✅ |
| Gründung | O1 geregelte Ausnahme für die leere, selbst gegründete Organisation | **Entschieden.** Bedienung wie heute; niemand erhält Zugriff auf Bestehendes | Erledigt ✅ |
| | O2 Gründung als Antrag, den die Rechteverwaltung der Plattform bestätigt | Keine Ausnahme, aber strenger als heute; geboten, sobald eine Organisation fremde Konten ohne deren Zutun aufnehmen kann | Erledigt ✅ |
| | O3 nur der Plattformbetrieb gründet (wie Core-Konzept E54) | Selbstgründung entfiele | Erledigt ✅ |
| Redaktionsrollen | R1 Core-Konzept E41 ohne Abstriche | Eine Regel, aber für ein Fachgremium deutlich strenger als heute | Erledigt ✅ |
| | R2 leichte Stufe nur für Rollen ohne unmittelbare Aussenwirkung (Glossary: Moderation) | **Entschieden.** Streng, wo Inhalte amtlich nach aussen wirken; leicht, wo eine weitere Rolle jedes Ergebnis prüft | Erledigt ✅ |
| | R3 leichte Stufe für alle fachlichen Plattformrollen (auch Redaktion) | Die Integrität der veröffentlichten Inhalte hinge an einer Person; von der Datenschutzprüfung als bedenklich beurteilt | Erledigt ✅ |
| | R4 E41 mit längerer Frist | Die Hürde bei der Vergabe bliebe; verworfen | Erledigt ✅ |

**RO12 – Grundrechte des Kontos**

| Punkt | Regel | Status |
| --- | --- | --- |
| GK1 | Ein Grundrecht des Kontos ist eine Funktion, die jedes aktive Personenkonto eines Moduls ohne Zuweisung hat. Es steht nicht im Berechtigungsmanifest und ist kein Rollenrecht; das Modul prüft es serverseitig selbst. Es ist eine ausdrückliche, abschliessend aufgezählte Ausnahme von «ohne Zuweisung kein Zugriff» (Core-Konzept R14); alles nicht Aufgezählte bleibt verweigert. | Im Test |
| GK2 | Zulässig ist es nur für Funktionen, die ausschliesslich eigene Daten der Person (eigene Einstellungen, eigene Beiträge ohne Personendaten Dritter im Inhalt) oder öffentliche Inhalte betreffen. Nie für Personendaten Dritter, nie für Daten eines Mandanten, nie für Verwaltung, Technik oder Kontrolle, und nie für eine Funktion, die eine Rolle oder einen Mandanten erzeugt (dafür gilt RO14). | Im Test |
| GK3 | Gibt ein Grundrecht eine Angabe über die Person weiter (z. B. den Anzeigenamen zu einem Beitrag), nennt das Modul Empfängerkreis und Zweck, weist beim Einreichen darauf hin und bietet einen frei gewählten Anzeigenamen an. | Im Test |
| GK4 | Es entspricht der Schutzklasse `normal`: kein Grundrecht, wo das Core-Konzept `privileged`, `sensitive`, `elevated`, Freigabe oder zweiten Faktor verlangt. | Im Test |
| GK5 | Nur Personen mit aktivem Konto (bestätigt, nicht gesperrt). Nie Gäste, nie Servicekonten: Ein Servicekonto braucht für dieselbe Funktion ein Recht im Manifest mit Zuweisung. | Im Test |
| GK6 | Ein Grundrecht ersetzt keine Zuweisung: Es öffnet nichts, wofür das Manifest ein Recht kennt, und wirkt weder in einer Organisation noch im Plattformkontext (Core-Konzept R45). | Im Test |
| GK7 | Ausweis: Das Modul führt seine Grundrechte abschliessend im Steckbrief und in `docs/ROLLEN-RECHTE.md` (eigener Abschnitt) mit Bezeichnung und betroffenen Daten; sie sind in der Rechteübersicht der Oberfläche sichtbar. Ein Test hält die Liste fest; sie ist Teil der Datenschutzprüfung des Moduls. | Im Test |
| GK8 | Die Instanz kann ein Grundrecht für alle Konten abschalten (privilegierte, protokollierte Einstellung). Einzelne Konten schliesst die Sperre des Kontos aus; sie wirkt serverseitig bei jedem Aufruf, auch für laufende Sitzungen und Token (mit Test). | Im Test |
| GK9 | Die gewöhnliche Nutzung steht nicht im Sicherheitsprotokoll (Datenminimierung). Das Modul begrenzt die Menge (z. B. Beiträge und Exporte je Zeitraum); verweigerte Zugriffe und überschrittene Grenzen stehen im Sicherheitsprotokoll, mit Kennung statt Name, ebenso das Ab- und Einschalten nach GK8. | Im Test |
| GK10 | Öffentliche Funktionen ohne Anmeldung bleiben davon getrennt (Core-Konzept, «Plattform- und Organisationsmodule»). | Im Test |

**RO14 – Selbst gegründete Organisation**

| Punkt | Regel | Status |
| --- | --- | --- |
| SG1 | Ein Modul kann vorsehen, dass ein aktives Personenkonto eine Organisation selbst gründet. Die gründende Person wird deren erste Organisations-Admin. Das ist eine geregelte Ausnahme zum Verbot der Vergabe an sich selbst und zum Verfahren für den ersten Organisations-Admin (Core-Konzept R6, E36, E54); sie ist zulässig, weil die Organisation bei der Gründung leer ist und niemand Zugriff auf Bestehendes erhält. | Im Test |
| SG2 | Das Modul weist die Selbstgründung im Steckbrief aus. Ein Konto gründet höchstens eine Organisation; nach dem Löschen gilt eine Sperrfrist. Die Gründung verleiht nie eine Kontrollrolle (`governance.*`, Core-Konzept E47) und keine Fachrechte. | Im Test |
| SG3 | Gründung und erste Zuweisung stehen im Sicherheitsprotokoll und in der Überprüfung der Zuweisungen. Danach gelten alle Regeln unverändert: weitere Admins nur durch Vergabe, Schutz des letzten Admins, jährliche Überprüfung. | Im Test |
| SG4 | Mitglied wird nur, wer eine Einladung selbst annimmt und vorher sieht, wer einlädt. Einladungen sind in der Menge begrenzt und verfallen nach 14 Tagen. | Im Test |
| SG5 | Eine selbst gegründete Organisation nimmt keine Konten ohne deren Zutun auf (keine Zuordnung über die E-Mail-Domain, keine automatische Aufnahme). Soll das möglich werden, braucht es vorher eine eigene Prüfung und entweder die Bestätigung der Gründung (O2) oder einen Nachweis über die Domain. | Im Test |
| SG6 | Der Name ist frei wählbar und kann eine Schule oder Behörde vortäuschen. Selbst gegründete Organisationen sind deshalb als «nicht verifiziert» gekennzeichnet; es gibt eine Meldemöglichkeit, und die Rechteverwaltung der Plattform kann umbenennen oder sperren (protokolliert). | Im Test |
| SG7 | Die Angabe, wer gegründet hat, wird mit der Löschung des Kontos anonymisiert. | Im Test |
| SG8 | Betrieb mit Ident: Entschieden am 22.12.2026 (Kachel «Ja, sie bleibt lokal», #325): Die Selbstgründung bleibt. Eine selbst gegründete Organisation bleibt lokal, mit lokaler Anmeldung und lokalen Rollen (§8h MX8, MX9), bis jemand sie von Hand einer Organisation in Ident zuordnet; nie über den Namen und nie von selbst. Das Modul meldet sie nicht an Ident. Ob eine Schule über Ident arbeitet, bleibt so je Organisation frei, solange die Installation im Modus `mixed` steht. | Offen (Umsetzung EduKSX-Core #442, EduKSX-Glossary #185) |

**RO13 – Fachliche Plattformrolle (leichte Stufe der Vergabe)**

Unverändert bleibt: Jedes Recht der Plattform ist `privileged` und verlangt den zweiten Faktor und Protokoll
(Core-Konzept E65), Gäste erhalten keine Plattformrechte (E64). Rechteverwaltung, Technik und Betriebsrolle der
Plattform folgen dem Core-Konzept E41 ohne Abstriche. Die leichte Stufe betrifft nur die **Vergabe** einer Rolle.

| Punkt | Regel | Status |
| --- | --- | --- |
| FP1 | Ein Modul kann eine Plattformrolle im Manifest als fachliche Plattformrolle kennzeichnen. Ohne Kennzeichnung gilt E41. | Im Test |
| FP2 | Zulässig nur, wenn alle Rechte der Rolle fachlich sind (`category: functional`) und keines `sensitive`, `elevated`, mit Freigabe oder `system` ist. Keines öffnet Personendaten Dritter über den Anzeigenamen von Beitragenden hinaus, keines erlaubt Suche, Liste oder Export über Beitragende, keines löscht endgültig, und keines wirkt unmittelbar nach aussen (Veröffentlichen, offizielle Inhalte, Massenimport). Was das Schema prüfen kann, prüft es; den Rest hält die Datenschutzprüfung des Moduls je Rolle fest. | Im Test |
| FP3 | Vergabe durch eine Person mit dem Plattformrecht der Rechteverwaltung des Moduls (selbst nach E41 vergeben), mit zweitem Faktor. Nie an die eigene Person, nie durch die begünstigte; eine zweite Person ist nicht nötig. Wer vergibt, hat kein Leserecht auf das Sicherheitsprotokoll. | Im Test |
| FP4 | Die Person kann die Rolle selbst beantragen (Bewerbung mit Begründung). Der Antrag gibt keine Rechte. Die Begründung wird nach dem Entscheid innert einer festen Frist gelöscht; das Sicherheitsprotokoll führt Kennungen, keine Begründungstexte. | Im Test |
| FP5 | Befristung höchstens 12 Monate, Überprüfung jährlich durch die Rechteverwaltung der Plattform, ohne Bestätigung Sperre nach 30 Tagen. | Im Test |
| FP6 | Jede Vergabe wird dem Plattformbetrieb gemeldet, der sie nachträglich sichtet; so fällt auf, wenn sich zwei Personen der Rechteverwaltung gegenseitig Rollen geben. | Im Test |
| FP7 | Vergabe, Verlängerung, Überprüfung, Sperre und Entzug stehen im Sicherheitsprotokoll. | Im Test |
| FP8 | Servicekonten erhalten eine Plattformrolle immer nach E41, auch eine fachliche. Dienste mit Token von Ident erhalten keine Rolle, sondern Scopes, befristet auf 90 Tage (§8i, RO26). | Im Test |
| FP9 | Wer vergibt, erhält dadurch keine Fachrechte (Core-Konzept R6). Trägt dieselbe Person Rechteverwaltung und eine fachliche Rolle, hat ihr die fachliche Rolle jemand anderes gegeben. | Im Test |
| FP10 | Bestehende Rollen werden auch in dieser Stufe nur als Vorschlag mit Ablaufdatum übernommen (RO10). | Im Test |

**Anwendung im Glossary**

| Punkt | Folge | Status |
| --- | --- | --- |
| Grundrechte | «Vorschläge einreichen», «Veröffentlichte Begriffe exportieren» und «Eigene Darstellung» sind Grundrechte nach RO12. Der Export enthält keine Angaben über Autorinnen und Autoren. | Offen |
| Gründung | «Organisation gründen» folgt RO14, nicht RO12. | Offen |
| Moderation | fachliche Plattformrolle nach RO13. Sie sieht von Einreichenden nur den Anzeigenamen; der Name wird nach Abschluss eines Vorschlags innert einer festen Frist gelöscht oder anonymisiert. | Offen |
| Redaktion, Benutzerverwaltung, Servicekonten | Plattformrollen nach E41 (Servicekonten ohne Ident; mit Ident §8i) | Offen |
| Servicekonten, die Vorschläge einreichen | brauchen ein Recht im Manifest mit Zuweisung (GK5) | Offen |

**Folgearbeiten** (je als Issue mit `triage`)

| Wo | Inhalt | Status |
| --- | --- | --- |
| EduKSX-Core #326, Konzept | R14 um die Ausnahme der Grundrechte ergänzen; R6, E36 und E54 um die Selbstgründung; E41 und E82 um die fachliche Plattformrolle | Offen |
| EduKSX-Core #326, Code | Kennzeichnung je Plattformrolle im Manifest; Vergabe, Fristen und Meldung nach FP3 bis FP6 | Offen |
| EduKSX-Glossary #682 | Grundrechte ausweisen und abschaltbar machen, Mengengrenzen, Selbstgründung nach SG2 bis SG7, Auflage 11 im Register der Datenschutzauflagen anpassen | Offen |

### 8c. Eingeschränkte Bearbeitung im Betrieb mit Ident (RO15, BESCHLOSSEN 18.12.2026 – EduKSX-Core #330)

**Anlass:** Das Aufheben einer eingeschränkten Bearbeitung (DB-Standard B13) bestätigt eine zweite Person mit dem Recht
`<ressource>.restrict_processing`; fehlt sie, bestätigt das Schulpräsidium (Core-Konzept E84 h, entschieden am
18.12.2026). Der Core setzt das nur im lokalen Betrieb durch (F87): Mit Ident kennt das Modul weder die Zuweisungen
anderer Konten noch das Schulpräsidium, und die Einschränkung bleibt bestehen. Offen sind zwei Fragen: Wer gilt mit
Ident als Schulpräsidium, und wer stellt fest, dass keine zweite Person das Recht hat?

Geprüft durch den `privacy-reviewer` am 18.12.2026: «unbedenklich mit Auflagen»; die Auflagen sind unten eingearbeitet
(EA1, EA5, EA6, EA8) bzw. in DB B13 EB7.

**Grundsatz (wie §8a):** Ident vergibt die Rolle und kennt die Person. Antrag, Bestätigung und Protokoll bleiben im
Baustein des Core im Modul. Ident erfährt von einer Einschränkung nichts: weder Ressource noch Datensatz noch
Geschäftsnummer noch die beteiligten Konten.

Varianten zur Feststellung, dass die zweite Person fehlt:

| Variante | Beschreibung | Bewertung |
| --- | --- | --- |
| W1 Ident meldet die Besetzung als Stufe | Das Modul fragt Ident mit seinem Dienst-Token, wie viele Konten der Organisation eine seiner Modulrollen mit dem Recht tragen. Ident antwortet nur mit einer Stufe (keine, eine, mehrere) und mit Ja oder Nein, ob in den letzten 30 Tagen ein Konto eine dieser Rollen verloren hat | **Gewählt am 18.12.2026 (Kachel «Ident meldet nur eine Stufe»):** gleiche Regel wie lokal (E84 h), auch für kleine Schulen; keine Kennungen und keine Angaben zur Einschränkung an Ident; erfasst auch den Entzug über die Zuordnung, die Ident führt. Kosten: eine neue, enge Schnittstelle in Ident; ohne Antwort von Ident keine Bestätigung über das Schulpräsidium |
| W2 Kein Weg über das Schulpräsidium | Mit Ident bestätigt immer eine zweite Person mit dem Recht. Fehlt sie, gibt die Schule einer zweiten Person die Rolle (Antrag mit Freigabe) | Keine neue Schnittstelle. Die Einschränkung bleibt an kleinen Schulen bestehen, bis eine zweite Person bestimmt ist; die Regel unterscheidet sich vom lokalen Betrieb (Core-Konzept R44) |
| W3 Erklärung des Schulpräsidiums | Das Schulpräsidium bestätigt und erklärt dabei, dass keine zweite Person das Recht hat; das Modul prüft es nicht | Keine Schnittstelle, aber die Schranke hängt allein an einer Erklärung; ein Entzug kurz vor dem Antrag bleibt unerkannt. Verworfen |
| W4 Auszug aller Zuweisungen im Modul | Ident liefert dem Modul laufend, wer welche Rolle hat | Das Modul erhielte Kennungen und Rollen aller Konten der Organisation auf Vorrat; widerspricht der Datenminimierung und dem Grundsatz «nur das Token der anfragenden Person». Verworfen |

Festlegungen zu W1 (der Status nennt den Stand der Umsetzung):

| Nr. | Punkt | Liegt bei | Festlegung | Status |
| --- | --- | --- | --- | --- |
| EA1 | Vergabe des Rechts | Ident | Das Recht steht im Manifest des Moduls und hängt an einer Modulrolle, ab Werk nur an jener der Funktionsrolle `governance.subject_access` (Core E84 f). Ident weist die Funktionsrolle zu und führt die Zuordnung der Schule; eine Zuweisung oder Zuordnung, die das Recht gibt, ist ein Antrag mit zweiter Person (wie HI4), nie für `org_admin` und `ict.system_admin`. Niemand genehmigt eine Vergabe an sich selbst, auch das Schulpräsidium nicht; jede Vergabe und jeder Entzug wird den übrigen Berechtigten und dem Schulpräsidium gemeldet, nur mit Kennung und Rolle (wie HI12) | Offen |
| EA2 | Setzen, Antrag, Bestätigung, Ablehnung, Einsicht | Core (im Modul) | Ein Ablauf für beide Betriebsarten in `Access\ProcessingRestrictions`. Mit Ident prüft der Baustein Recht und Geltungsbereich bei jedem Schritt aus dem geprüften Token und dem Sperrstand (Core E52); bei veraltetem Sperrstand wird jeder Schritt verweigert | Offen |
| EA3 | «Eine andere Person» | Core, Kennung aus Ident | Wie HI3: Kennung aus Aussteller und `subject`, zeichengenau; nur Personen, nie Gast, Servicekonto, Stellvertretung oder Plattformrolle | Offen |
| EA4 | Zweiter Faktor | Zitadel, geprüft im Core | Wie HI7: frische Bestätigung aus dem Token (`acr`, `auth_time`), auch für das Schulpräsidium. Das Modul meldet keinen eigenen zweiten Faktor; fehlt der Nachweis, ist kein Schritt möglich | Offen |
| EA5 | Wer als Schulpräsidium gilt | Ident (Vergabe), Core (Prüfung) | Das Konto, dessen Token für dieses Modul einen Eintrag mit der Quellrolle `board.president` trägt: Geltungsbereich ganze Organisation, nicht geerbt, nicht delegiert, und die Modulrolle enthält `approvals.approve` (Core E26). Ident vergibt die Funktionsrolle nach den Regeln für privilegierte Vergaben; die Prüfung auf zwei Konten derselben Person (HI4) gilt auch hier. Trägt das Schulpräsidium selbst das Recht `restrict_processing`, bestätigt es als gewöhnliche zweite Person (EA2), nicht auf diesem Weg | Offen |
| EA6 | Feststellung «keine zweite Person» | Ident antwortet, Core entscheidet | Bei der Bestätigung durch das Schulpräsidium fragt der Baustein Ident: Organisation und die Modulrollen des eigenen Moduls, die das Recht tragen; Ident nimmt nur Modulrollen an, die für dieses Modul hinterlegt sind. Abfrage und Bestätigung sind ein Schritt: Die Antwort ist an Organisation und einen Einmalwert gebunden und wird nie zwischengespeichert. Ident zählt die Konten mit einer gültigen, nicht gesperrten Zuweisung, deren Zuordnung eine dieser Modulrollen gibt, und antwortet mit der Stufe «keine», «eine» oder «mehrere» sowie mit Ja oder Nein zu EA7. Der Weg ist nur offen bei «eine» und wenn die antragstellende Person das Recht noch hat (sonst lässt sich ihr Antrag nur ablehnen, wie HI8). Bei jeder anderen Antwort, bei einem Fehler oder ohne Antwort verweigert der Baustein; die Einschränkung bleibt bestehen. Gezählt wird je Organisation, ohne Blick auf Ressource und Geltungsbereich: Eine weitere Person mit dem Recht für einen anderen Bereich ergibt «mehrere» und schliesst den Weg, auch wenn sie diesen Antrag nicht bestätigen kann (im Zweifel geschlossen, wie lokal); die Schule löst das über die Zuweisung | Offen |
| EA7 | Entzug in den letzten 30 Tagen | Ident | Ja, wenn in den letzten 30 Tagen ein Konto der Organisation eine dieser Modulrollen verloren hat: Zuweisung beendet oder gesperrt, Konto gesperrt oder gelöscht, oder Zuordnung der Schule geändert. Dann ist der Weg gesperrt (Core E84 h) | Offen |
| EA8 | Was Ident erfährt und liefert | Ident | Die Anfrage enthält keine Kennung eines Kontos, keine Ressource, keinen Datensatz und keine Geschäftsnummer; die Antwort keine Kennungen und keine genaue Zahl über «mehrere» hinaus. Ein Modul fragt nur nach eigenen Modulrollen und nur für Organisationen, in denen es eingesetzt ist. Ident protokolliert die Abfrage (Modul, Organisation, Zeitpunkt), höchstens 12 Monate und ohne Auswertung, und begrenzt die Häufigkeit. Restrisiko für die Folgenabschätzung: Aus dem Zeitpunkt lässt sich schliessen, dass in diesem Modul eine Aufhebung über das Schulpräsidium läuft, und die Stufe «eine» ist an kleinen Schulen einer Person zuzuordnen | Offen |
| EA9 | Was das Schulpräsidium sieht | Core (im Modul) | Wie lokal (E84 h): nur den Antrag mit Geschäftsnummer und Datum, nie Ressource, Datensatz oder Inhalt; den eigenen Antrag bestätigt es nie | Offen |
| EA10 | Protokoll | Core (im Modul); Ident nur für Vergabe und Abfrage | Alle Schritte und abgewiesenen Versuche stehen im Sicherheitsprotokoll des Moduls (`access.processing.*`), mit der Kennung aus EA3; bei der Bestätigung durch das Schulpräsidium zusätzlich die Stufe aus EA6. Ident protokolliert Zuweisung, Entzug und die Abfrage nach EA8. «Abgewiesene Versuche» meint hier die Schritte des Ablaufs (Setzen, Antrag, Bestätigung, Einsicht); abgewiesene Schreibversuche auf den Datensatz regelt DB B13 EB8 (DB-E33) | Offen |

ZU PRÜFEN durch die Fachperson Datenschutz (#22, Frage 20): die Bestätigung durch das Schulpräsidium an sich (mit HI6)
und die Meldung der Besetzung als Stufe. Bis zur Umsetzung gilt der heutige Stand: Mit Ident bestätigt nur eine zweite
Person mit dem Recht.

Folgearbeiten (Issues mit `triage`, umgesetzt nach Freigabe):

| Issue | Inhalt | Status |
| --- | --- | --- |
| EduKSX-Core #339 | `Access\ProcessingRestrictions` im Betrieb mit Ident (EA2 bis EA6, EA9, EA10); Core-Konzept E84 h und F87 e nachführen | Offen |
| EduKSX-Ident #102 | Abfrage der Besetzung als Stufe (EA6 bis EA8) und Regeln der Vergabe (EA1, EA5), mit EduKSX-Ident #36 und #95 | Offen |
| EduKSX-Core #338 | Reihenfolge der Prüfung nach DB B13 EB7 (DB-E30) und gestufte Fristen des Protokolls im Baustein | Im Test |
| EduKSX-Core #372 | Datensatz-Referenz im Protokoll beim Löschen des Datensatzes leeren (DB B13 EB8, DB-E32) | Offen |
| EduKSX-Core #373 | Abgewiesenen Schreibversuch im Baustein protokollieren (DB B13 EB8, DB-E33) | Offen |

### 8d. Sicherheitsprotokoll der Plattform lesen (RO16, BESCHLOSSEN 18.12.2026 – EduKSX-Core #333)

**Anlass:** Einträge ohne Organisation (Anmeldungen über die Föderation ohne bekannte Organisation, Wechsel des Anmeldemodus, Notanmeldung,
Plattformrollen, Datensicherung, Löschläufe) lassen sich seit EduKSX-Core #329 lesen und in die Auskunft geben. Das
Recht dafür übergab bisher jedes Modul selbst; Zweck, Rolle und die Trennung vom Plattformbetrieb waren nicht
festgelegt. Die Einträge zeigen Vorgänge über alle Schulen hinweg und die Arbeit der Betriebspersonen. Nachtrag
22.12.2026: Anmeldungen über Ident mit bekannter Organisation gehören neu zum Protokoll der Schule (§8g, RO24).

Geprüft durch den `privacy-reviewer` am 18.12.2026: «unbedenklich mit Auflagen»; die Auflagen sind unten eingearbeitet
(PP2, PP3, PP5, PP7, PP9 bis PP12). Entschieden per Kachel am 18.12.2026: «Eine Rolle, drei feste Rechte», «Nur
Auskunft zu zweit», «Behalten und kennzeichnen», «Abgleich über die Tabelle».

| Variante | Beschreibung | Bewertung |
| --- | --- | --- |
| Eine Rolle, drei feste Rechte | Der Core gibt Rechte und Rolle vor | **Gewählt:** gleicher Schutz in jedem Modul; die Auskunft lässt sich später einzeln vergeben |
| Zwei Rollen ab Werk | Sicherheit liest und exportiert, Datenschutz gibt nur Auskunft | Sauberer getrennt, aber ein kleiner Betreiber müsste zwei Rollen besetzen; mit dem eigenen Recht für die Auskunft später möglich |
| Recht des Moduls | Jedes Modul bestimmt Recht und Rolle (Stand EduKSX-Core #329) | Schutz je Modul verschieden; verworfen |

Festlegungen (der Status nennt den Stand der Umsetzung):

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| PP1 | Rechte | Drei feste Rechte in der Vorlage der `access.*`-Rechte des Core, Kontext Plattform: `access.platform_audit.read` (Liste), `access.platform_audit.disclose` (Auskunft zu einem Konto), `access.platform_audit.export`. Alle privilegiert mit frischem zweitem Faktor, nicht vererbbar, nicht delegierbar, nur Personen. Ein Modul übergibt kein eigenes Recht | Offen |
| PP2 | Zweck | Zulässig: Vorfälle und Missbrauch erkennen und aufklären, Auskunft an betroffene Personen, Nachweis gegenüber der Aufsicht. Nicht zulässig: Leistungs- und Verhaltenskontrolle, Auswertungen über Schulen hinweg, Suche nach Personen ohne Anlass. Jede Abfrage trägt eine feste Zweckkategorie und eine Geschäftsnummer ohne Namen; der Export zusätzlich eine Begründung (wie RO7) | Offen |
| PP3 | Umfang | Das Recht zeigt nur Einträge ohne Organisation, nie Einträge einer Schule; seit RO24 auch keine Anmeldungen über Ident mit bekannter Organisation (§8g). Für die Auskunft liefert der Betrieb seinen Teil der Schule zu (AI9). Die Liste bietet keine Suche nach Personen; dafür dient nur die Auskunft. Kennungen, die keine technische ID sind, erscheinen in Liste und Export nur als Art der handelnden Stelle | Liste ohne Organisation: Im Test (EduKSX-Core #329); Rest Offen |
| PP4 | Rolle ab Werk | Die Plattformrolle «Informationssicherheit der Plattform» trägt die drei Rechte und sonst keines. Vergabe nach Core-Konzept E41 (P3): Antrag, zweite Person des Plattformbetriebs, höchstens 12 Monate, halbjährliche Überprüfung | Offen |
| PP5 | Funktionstrennung | Wer die Betriebsrolle wirksam hat oder in den letzten 12 Monaten hatte, liest und exportiert nie, und umgekehrt. Geprüft bei der Vergabe und bei jedem Zugriff, je Person. Die Dauer der Karenz ist ZU PRÜFEN (#22, Frage 21) | Zugriff: Im Test (EduKSX-Core #329); Vergabe und Karenz Offen |
| PP6 | Kleine Betreiber | Die Trennung verlangt eine dritte Person. Fehlt sie, ist nur die Auskunft an eine betroffene Person möglich: Eine Person des Betriebs stellt sie zusammen, die zweite bestätigt jeden Vorgang. Liste und Export bleiben gesperrt; für einen Vorfall vergibt der Betrieb die Rolle befristet an eine dritte, auch externe Person | Offen |
| PP7 | Kontrolle der lesenden Person | Jeder Export und jede Auskunft wird dem Plattformbetrieb und der auftraggebenden Stelle gemeldet, nur mit Anzahl und Zweckkategorie. Die halbjährliche Überprüfung der Rolle sichtet die Zugriffe | Offen |
| PP8 | Abgelehnte Entscheide ohne gültige Organisation | Sie bleiben im Protokoll der Plattform und tragen das Merkmal `organization_invalid`. Der ungültige Wert wird nie gespeichert | Offen |
| PP9 | Auskunft zu Plattformrollen | Die Auskunft nimmt die Einträge `access.platform.*` über die Zuweisungen des Kontos dazu; das Protokoll erhält kein neues Feld. Die Zeile der Zuweisung bleibt mindestens so lange wie die Einträge, und die Auskunft sagt, ob sie vollständig ist. Sie nennt nie die Kennung der beantragenden oder bestätigenden Person | Offen |
| PP10 | Mit Ident | Vergibt Ident Plattformrollen (P6), setzt es PP5 bei der Vergabe durch; der Core prüft beim Zugriff aus dem Token. Bis dahin weist der Befehl des Betriebs die verbotene Kombination selbst ab | Offen |
| PP11 | Aufbewahrung | Fristen je Kategorie der Einträge ohne Organisation nach Core-Konzept E40; Frist und Löschung der Exportdatei wie beim Export einer Schule. Festzulegen im Core-Konzept | Offen |
| PP12 | Voraussetzung für den Einsatz | Produktiv gelesen wird erst, wenn Aufgabe und Grundlage des Lesens durch den Betreiber geklärt sind (Bearbeiten im Auftrag der Schulen, Regelung im Vertrag) und die Folgenabschätzung nachgeführt ist. ZU PRÜFEN (#22, Frage 21), auch die Information der Schulen bei der Sichtung nach einem Vorfall | Offen |

Folgearbeiten (Issues mit `triage`, umgesetzt nach Freigabe):

| Issue | Inhalt | Status |
| --- | --- | --- |
| EduKSX-Core #333 | Core-Konzept und Folgenabschätzung nachführen | In Arbeit |
| EduKSX-Core #343 | Feste Rechte, Zweck und Geschäftsnummer, Prüfung bei der Vergabe, Karenz, Auskunft zu zweit, Meldung, Merkmal `organization_invalid`, Auskunft zu Plattformrollen (PP1 bis PP9) | Offen |

### 8e. Nachträge vom 20.12.2026 (RO17–RO22 – #229, #232, #233, #235)

Entscheide per Kachel vom 18.12.2026 (#132, #235) und vom 20.12.2026 (#232, #233). Wo ein Punkt das Rollenkonzept im
Core ändert, ist das Folge-Issue genannt; bis zur Nachführung dort gilt für diese Punkte dieser Abschnitt.

| Nr. | Regel | Folge | Status |
| --- | --- | --- | --- |
| RO17 | **Recht `administration.access`:** Der Zugang zur Administration ist ein Recht im Manifest, kein abgeleiteter Zugang. Die Ressource `administration` im Namen des Rechts und der Funktionsbereich `administration` im Rollenkatalog sind getrennte Namensräume: Das eine benennt ein Recht des Moduls, das andere eine Gruppe von Funktionsrollen. | KONZEPT-MODULVORLAGE MV1; Glossary umgestellt (EduKSX-Glossary #723) | Im Test |
| RO18 | **Technik und Rechteverwaltung in einer Rolle:** Eine Modulrolle darf Rechte der Technik und der Rechteverwaltung bündeln. Fachrechte trägt eine solche Rolle nie (Core-Konzept, Abschnitt «Berechtigungsmanifest», Validierung des Manifests nach E21). Der Core prüft das beim Laden des Manifests. | Umsetzung offen: EduKSX-Core #389 | Im Test |
| RO19 | **Aufgaben hängen an Rechten:** Aufgaben wie «Admin der Organisation» hängen an einem Recht im Manifest, nicht an der Mitgliedschaft. | Umsetzung offen: EduKSX-Glossary #765 | Im Test |
| RO20 | **Fristen des Sicherheitsprotokolls:** In allen Modulen gelten die Fristen je Kategorie nach Core-Konzept E40 und DB B9. Ein Modul setzt ab Werk keine eigene Pauschalfrist; die Anpassung durch die Organisation und begründete Abweichungen nach DB B9 bleiben. | Umsetzung offen: EduKSX-Glossary #764; Fristen ZU PRÜFEN (#22) | Im Test |
| RO21 | **Zugang ohne Konto:** (a) Link und Einmalcode dürfen an dieselbe Adresse gehen, wenn der Code erst in der laufenden Anmeldung erzeugt wird und höchstens 10 Minuten gilt (Core-Konzept E70, bestätigt); die Einschränkungen aus E70 gelten unverändert (im Voraus ausgestellte Codes nach E44 und der erste Organisations-Admin nach E54 brauchen zwei Kanäle). (b) Der mehrfach verwendbare Zugangscode aus dem Brief genügt allein nicht: Jede Sitzung braucht zusätzlich einen Einmalcode über einen zweiten Kanal, nie über den Kanal des Briefs (ändert Core-Konzept E71). Offen sind der zulässige zweite Kanal, die dafür nötigen Kontaktdaten der Eltern und der Weg für Eltern ohne zweiten Kanal. Übergang: Bis EduKSX-Core #391 umgesetzt ist, wird der Zugangscode aus dem Brief nicht produktiv eingesetzt; ein Rückfall auf den Zugangscode allein ist ausgeschlossen. Neue Kontaktdaten der Eltern brauchen Zweck und Frist (DB B9) sowie die Nachführung der Folgenabschätzung und der Musterinformation im Core. | Umsetzung offen: EduKSX-Core #391; EduKSX-Registry #322 | Im Test |
| RO22 | **Entscheide aus der Folgenabschätzung zum Rollenmodell:** (a) Nach einer Kontolöschung bleiben die Fristen nach E40 bestehen; in Protokollen und in der Historie der Zuweisungen bleibt nur eine nicht rückführbare Referenz auf das gelöschte Konto: Sie ist zufällig oder mit einem Salz gebildet, das mit dem Konto gelöscht wird (DB A7a Regeln 2 und 10), und lässt sich aus Kennung, E-Mail-Adresse oder `subject` nicht nachrechnen. Das Verfahren legt das Core-Konzept mit dem Zugriffsprotokoll fest (F39). (b) Zuweisungen mit `pupil` oder `relation`, ihre Protokolleinträge und das Feld «Grundlage» gelten dauerhaft als besonders schützenswert, mit Leseprotokoll nach DB B11. (c) Lernende erhalten vorerst keinen Zugang ohne Konto (Core-Konzept E80); die Rechte urteilsfähiger und volljähriger Lernender bleiben ZU PRÜFEN (#22). | Core-Konzept F39 (Kontolöschung, mit dem Zugriffsprotokoll), E80 und E81 (im Test); ZU PRÜFEN (#22) | In Arbeit |

### 8f. Menge des Sicherheitsprotokolls bei Plattformrechten (RO23, BESCHLOSSEN 22.12.2026 – #321, EduKSX-Core #379)

Jedes Plattformrecht ist mindestens `privileged` (Core-Konzept E65) und damit protokollpflichtig (E33). Führt ein Modul
seine Fachrechte als Plattformrechte (Redaktion im Glossary), entstünde aus normaler Arbeit eine dichte Folge von
Einträgen je Person. E33 schliesst ein lückenloses Verhaltensprotokoll aber aus (IDG §§ 8 und 9).

| Nr. | Regel | Folge | Status |
| --- | --- | --- | --- |
| RO23 | **Zusammenfassen:** Gleiche erlaubte Zugriffe einer Person mit einem fachlichen Plattformrecht (`category: functional`) stehen je Zeitfenster von 60 Minuten einmal im Sicherheitsprotokoll; Wiederholungen folgen als ein Eintrag mit Anzahl, Beginn und letztem Zeitpunkt. Einzeln bleiben Ablehnungen nach F81 d, Rechteverwaltung, Technik, Kontrolle, Datensicherung, Notfallzugriff, Exporte, Rechte mit `sensitive`, `elevated` oder Freigabe, alle Zugriffe von Servicekonten und alle Rechte einer Organisation. Ohne gesicherten ersten Eintrag kein Zugriff (E68). Die Auskunft kennzeichnet Zusammenfassungen. Zweck ist Sicherheit und Nachvollziehbarkeit, keine Leistungs- oder Verhaltenskontrolle. | Ändert Core-Konzept E33 und F81 d (dort E105, F105); EduKSX-Core #379 | Im Test |

Der `privacy-reviewer` hielt das Zusammenfassen für vertretbar, empfahl aber, es auf die Rechte fachlicher
Plattformrollen (RO13) zu beschränken. Der Entscheid fiel in Kenntnis davon auf alle fachlichen Plattformrechte: Sonst
hielte schon das Öffnen eines Begriffs durch die Redaktion weiter jedes Mal einen Eintrag fest. Prüfungen nur für
die Anzeige sind vom Zugriff getrennt (EduKSX-Core #431). Offen: Schutz des Zwischenspeichers der Zähler vor dem Produktivbetrieb.

### 8g. Anmeldungen über Ident im Protokoll der Schule (RO24, BESCHLOSSEN 22.12.2026 – #322, EduKSX-Core #428)

**Anlass:** Anmeldungen über Ident standen bisher ohne Organisation im Sicherheitsprotokoll des Moduls. Ein Halt der
Schule (§8a) erfasste sie nicht, sie konnten während eines Verfahrens ablaufen, und nur der Plattformbetrieb konnte sie
lesen (§8d). Entschieden per Kachel am 22.12.2026: «Schule eintragen, Rest ohne Halt». Geprüft durch den
`privacy-reviewer` am 22.12.2026: «mit Auflagen»; die Auflagen sind eingearbeitet (AI2, AI3, AI7 bis AI9).

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| AI1 | Mit bekannter Organisation | Anmelden, Abmelden, Verknüpfen und Bestätigen des zweiten Faktors über Ident tragen die Organisation, wo sie aus dem geprüften Token bekannt ist. Der Eintrag gehört zum Protokoll der Schule: Ihr Halt erfasst ihn, Personen der Schule mit `access.audit.read` sehen ihn, die Plattform nicht | Im Test (EduKSX-Core #428) |
| AI2 | Ohne Organisation im Eintrag | Fehlgeschlagene oder abgewiesene Anmeldung, abgelehnte Verknüpfung und verworfene Claims, auch wenn das Token eine Organisation nennt; dazu Abmeldung durch den Anbieter, gelöste Verknüpfung (Ausnahme: AI10) sowie Sperre und Löschung des ganzen Kontos. Sie bleiben im Protokoll der Plattform, laufen nach ihrer ordentlichen Frist ab (Core-Konzept E40) und fallen unter keinen Halt einer Schule. Die Organisation wird nie vermutet oder nachträglich ergänzt. Eine gescheiterte Bestätigung des zweiten Faktors gehört zu AI1 | Im Test (EduKSX-Core #428) |
| AI3 | Zweck beim Lesen durch die Schule | Zulässig: Vorfälle und Missbrauch erkennen und aufklären, Auskunft an betroffene Personen, Nachweis gegenüber der Aufsicht. Nicht zulässig: Leistungs- und Verhaltenskontrolle, namentlich Auswertungen von Arbeits- oder Präsenzzeiten aus An- und Abmeldungen, und die Suche nach Personen ohne Anlass. Die Schule informiert alle Personen mit Konto, bevor sie das Protokoll liest | Regel: Im Test; technische Durchsetzung (Zweck und Geschäftsnummer beim Lesen und beim Export der Schule) Offen (EduKSX-Core #436); Information und Personalrecht ZU PRÜFEN (#22) |
| AI4 | Inhalt | Zeitpunkt, interne Konto-ID, Organisation, Anbieter, Fehlercode und «Faktor vom Anbieter ja/nein»; nie Subjekt, `sid`, Token, E-Mail-Adresse oder IP-Adresse. Die Organisation steht nie in der Sitzung des Browsers | Im Test (EduKSX-Core #428) |
| AI5 | Auswahl beim Halt | Der Halt findet die Einträge einer Person über ihre Kennung aus Ident und über ihr Konto im Modul. Wer so ausgewählt ist, entscheidet den Antrag nicht mit (HI3) | Im Test (EduKSX-Core #428) |
| AI6 | Bestehende Einträge | Sie bleiben unverändert, weil das Protokoll verkettet ist (DB-Standard A7a). Ältere Anmeldungen bleiben also bei der Plattform und laufen dort ab; ein Halt der Schule erfasst sie auch später nicht | Im Test (EduKSX-Core #428) |
| AI7 | Missbrauch über Schulen hinweg | Die Plattform sieht erfolgreiche Anmeldungen mit bekannter Organisation nicht mehr. Entschieden am 22.12.2026 (Kachel): kein Ersatz im Modul; auffällige Anmeldungen über Schulen hinweg erkennt der Anmeldedienst, über den alle gehen. Fehlgeschlagene Anmeldungen im Modul tragen kein Konto und eignen sich dafür nur beschränkt. Zweck, Grundlage, Umfang und Frist einer Erkennung in Ident sind im Konzept von Ident festzulegen; bis dahin besteht eine Lücke (Restrisiko in der Folgenabschätzung) | Offen (EduKSX-Ident #141) |
| AI8 | Gelöschte Organisation | Betrifft alle Einträge der Schule, auch Bekanntgaben. Entschieden am 22.12.2026 (Kachel): Vor der Löschung bestimmt die Schule schriftlich, ob sie bzw. ihre Rechtsnachfolge die Einträge erhält oder ob sie gelöscht werden; laufende Halte werden vorher geklärt. Ohne Weisung bleiben die Einträge bis zum Ablauf der Frist (E40): niemand liest sie in der Liste, niemand exportiert sie. Möglich sind dann nur, als ausdrückliche Ausnahme zu PP3, die Auskunft an eine betroffene Person und die Herausgabe an die Rechtsnachfolge, durch die Rolle «Informationssicherheit der Plattform» (§8d), zu zweit und mit Zweck und Geschäftsnummer | Offen (EduKSX-Core #437); Aufbewahrung nach dem Ende des Auftrags ZU PRÜFEN (#22) |
| AI9 | Auskunft aus zwei Protokollen | Einträge einer Person können bei der Schule und bei der Plattform liegen. Entschieden am 22.12.2026 (Kachel, EduKSX-Core #434): Die Schule gibt der Person Auskunft und holt beim Plattformbetrieb den Teil ohne Organisation. Einträge anderer Schulen sieht sie nie; die Auskunft weist darauf hin | Im Test (EduKSX-Core #434); ZU PRÜFEN (#22) |
| AI10 | Lösen, Freigabe und lokale Anmeldung verknüpfter Konten | Entschieden am 23.12.2026 (Kachel, #356, EduKSX-Core #472): Die Einträge «Verknüpfung gelöst», «Lösen abgewiesen», «Freigabe zum neuen Verknüpfen» und «lokale Anmeldung eines verknüpften Kontos» (MX16) tragen eine Organisation nur, wo sie eindeutig ist: bei einer Installation je Organisation die in der Installation hinterlegte Organisation (KONZEPT-ANMELDUNG OA5). Sie gehören dann zum Protokoll der Schule und fallen unter ihren Halt. Bei mehreren Organisationen je Installation bleiben sie im Protokoll der Plattform; eine Organisation wird nie vermutet, nie aus dem letzten Token abgeleitet und nie nachträglich ergänzt. Bestehende Einträge bleiben unverändert | Offen (EduKSX-Core #472) |

### 8h. Lokale Zuweisungen und Zuweisungen aus Ident nebeneinander (RO25, BESCHLOSSEN 22.12.2026 – #325, EduKSX-Core #442)

**Anlass:** KONZEPT-ANMELDUNG erlaubt Modulen mit öffentlicher Selbstregistrierung den Modus `mixed` (§2, AN4): Konten
von Organisationen melden sich über Ident an, die Community lokal. Dazu bleiben in jedem Modus zwei lokale Notfallkonten
(AN2, AN8). Beide brauchen lokale Zuweisungen. P6 (§8) und das Core-Konzept (E59) sagten dagegen: Mit einer Adresse von
Ident führt Ident den Stand allein. Der Core setzt das um; ein lokales Konto hätte nach dem Anschluss keine Rolle mehr,
auch das Notfallkonto nicht. Anlass ist die Anbindung des Glossary (EduKSX-Glossary #185, #186).

**Begriffe:** Eine **Sitzung über Ident** entsteht durch die Anmeldung beim Anbieter Ident. Jede andere Sitzung ist
**lokal**, auch wenn sie über Entra ID oder Google direkt beim Modul entstand. **Verknüpft** ist ein Konto, das eine
Kennung von Ident trägt (KONZEPT-ANMELDUNG §4).

MX2, MX5 und MX6 hat Projektverantwortliche:r am 22.12.2026 per Kachel entschieden (Regeln R1 bis R3 im Plan zu
EduKSX-Glossary #185), MX8 und MX9 am selben Tag (MX-O1, MX-O2). Die übrigen Punkte sind mit dem Konzept am 22.12.2026
freigegeben (Kachel zum Merge, #325). Geprüft durch den `privacy-reviewer` am 22.12.2026: «unbedenklich mit Auflagen»; die acht Auflagen sind
eingearbeitet (MX6 bis MX10, MX13, MX15, MX16). Ob die Fristen (30 Tage, 12 Monate, 7 Tage) genügen, ist ZU PRÜFEN (#22).

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| MX1 | Geltung | Sobald ein Modul an Ident angeschlossen ist, in jedem Anmeldemodus (`local` mit Ident als Anbieter, `mixed`, `federated`). Ohne Ident gilt der lokale Betrieb unverändert (Core-Konzept E59) | Offen |
| MX2 | Eine Quelle je Sitzung | In einer Sitzung über Ident gelten nur die Zuweisungen aus dem geprüften Token, in einer lokalen Sitzung nur die lokalen Zuweisungen. Die beiden Mengen werden nie vereinigt, auch nicht für die Anzeige | Offen |
| MX3 | Wer die Quelle bestimmt | Die Quelle steht mit der Anmeldung fest, liegt nur auf dem Server und ändert sich während der Sitzung nicht; wechseln heisst neu anmelden. Eine einzige Stelle im Core entscheidet für alles: Rechte, Prüfungen für die Anzeige, Rechte in der Organisation, Geltungsbereiche, zweiter Faktor. Das Modul wählt nicht je Anfrage | Offen |
| MX4 | Kein Rückfall | Fehlt in einer Sitzung über Ident das Token, ist es ungültig oder abgelaufen, oder ist der Stand von Ident veraltet, gelten die Regeln für Ident (Core-Konzept R18, R38). Lokale Zuweisungen desselben Kontos springen nie ein. Die Person sieht, dass sie sich neu anmelden muss | Offen |
| MX5 | Verknüpftes Konto in lokaler Sitzung | Es hat nur die Grundrechte des Kontos (RO12), gleich über welchen lokalen Weg es sich angemeldet hat. Sonst behielte jemand über das Passwort Rechte, die Ident entzogen hat. Das Modul sagt der Person, warum Funktionen fehlen und wie sie sich über Ident anmeldet | Offen |
| MX6 | Lokale Zuweisungen ruhen | Mit dem Verknüpfen ruhen alle lokalen Zuweisungen des Kontos; vor dem Bestätigen der Verknüpfung sieht die Person das. Zweck des Ruhens ist allein der Rückweg. Ruhende Zuweisungen bleiben gespeichert, wirken aber in keiner Sitzung. Wieder wirksam wird eine nur, wenn die Verknüpfung gelöst ist **und** eine andere Person mit dem Recht zur Vergabe sie bestätigt, nach denselben Regeln wie eine neue Vergabe; wer bestätigt, sieht Grund und Datum des Ruhens. Solange Ident die Organisation führt, lässt sich nichts bestätigen (MX9). Das Ruhen überdauert das Lösen der Verknüpfung, das Ausschalten von Ident und jeden Befehl für den Rückweg. Für die Wiederherstellung aus einer Sicherung stehen Verknüpfung und Ruhen zusätzlich in einem Register, das wie das Löschregister (DB-Standard B3) nach dem Zurückspielen zuerst angewendet wird; bis zum erfolgreichen Pflichtlauf (KONZEPT-BESTANDSABGLEICH) wirken lokale Zuweisungen nur für Notfallkonten. Fristen laufen weiter. Eine ruhende Zuweisung endet mit ihrem Ablauf, mit Austritt oder Löschung des Kontos, spätestens 12 Monate nach Beginn des Ruhens (Frist ZU PRÜFEN, #22); sie erscheint in der Auskunft | Offen |
| MX7 | Wer lokale Zuweisungen nutzen kann | Lokale Rollen folgen der lokalen Anmeldung am Modul selbst (Passwort, Passkey des Moduls; KONZEPT-ANMELDUNG §2): Wirksam sind sie nur für Konten, die sich im geltenden Modus so anmelden dürfen und nicht verknüpft sind. In `federated` sind das nur die Notfallkonten, in `mixed` dazu die Externen mit Selbstregistrierung. In diesen beiden Modi wirken lokale Zuweisungen nie in einer Sitzung über Entra ID oder Google; solche Sitzungen haben nur Grundrechte. Der Modus `local` mit Ident als Anbieter dient Übergang und Erprobung und ist auf 30 Tage ab dem Eintragen von Ident befristet (AN5; Verlängerung nur mit neuem Entscheid). In dieser Zeit gelten lokale Zuweisungen nicht verknüpfter Konten weiter; danach ruhen lokale Zuweisungen für Betrieb, Technik, Kontrolle, Rechteverwaltung und Datensicherung in jedem Modus, ausser bei Notfallkonten | Offen |
| MX8 | Welche Rollen lokal bestehen dürfen (`mixed`) | Entschieden am 22.12.2026 (Kachel «Nur Moderation und eigene Organisation»): für Externe die Grundrechte, Plattformrollen mit der Kennzeichnung nach FP1 und FP2 (§8b; im Glossary die Moderation, nicht die Redaktion) und Rollen in selbst gegründeten Organisationen (RO14, SG8). Für Externe mit einer solchen Rolle gilt: zweiter Faktor bei jeder Anmeldung, Sitzung höchstens 30 Minuten ohne Aktivität, Vergabe nur aus einer Sitzung über Ident (FP3), Meldung nach FP6. Alle übrigen Plattformrollen (Redaktion, Betrieb, Technik, Kontrolle, Rechteverwaltung, Datensicherung) kommen nur aus Ident. So bleiben Funktionstrennung und Mindestbesetzung (§8a, §8d PP5, PP10) an einer Stelle prüfbar. Die Regel ersetzt ausdrücklich die Auflage zur föderierten Anmeldung im Core, nach der privilegierte Externe sich in `mixed` nicht lokal anmelden | Offen (Umsetzung EduKSX-Core #442) |
| MX9 | Organisationen, die Ident führt | Entschieden am 22.12.2026 (Kachel «Privilegierte sofort, Rest 30 Tage»): In einer Organisation, die einer Organisation in Ident zugeordnet ist, entstehen keine neuen lokalen Zuweisungen. Mit der Zuordnung ruhen bestehende lokale Zuweisungen mit `privileged`, `sensitive`, `elevated` oder Freigabe sofort; die übrigen gelten einmalig noch höchstens 30 Tage (AN5) und nur, solange der Stand von Ident nicht veraltet ist, danach ruhen sie wie in MX6. Solange Ident die Organisation führt, lässt sich keine ruhende Zuweisung bestätigen. Lokale Rollen in Organisationen gibt es darüber hinaus nur in Organisationen, die Ident nicht führt (RO14) | Offen (Umsetzung EduKSX-Core #442) |
| MX10 | Notfallkonten | Ein Notfallkonto trägt eine feste lokale Zuweisung, die nur der Befehl auf dem Server setzt und entfernt (NK4). Sie ist in der Oberfläche nicht änderbar, ein Notfallkonto wird nie verknüpft, und seine Rolle umfasst nur, was es braucht, um den Anbieter zu prüfen und den Modus zurückzustellen (§2 Schritt 5), nicht die Fachdaten. Weil es an keine Person gebunden ist (NK2), vergibt, bestätigt und überprüft es keine Zuweisungen und ist nie verantwortliche Person eines Servicekontos. Neue Rechte im Ausfall entstehen nur über den Installationsbefehl (P2), nie durch Wecken ruhender Zuweisungen. Gesperrt wird ein Notfallkonto nur lokal per Befehl. Es wirkt auch, wenn der Stand von Ident veraltet ist; dafür ist es da | Offen |
| MX11 | Vergabe und Überprüfung lokaler Rollen | Die Regeln bleiben, wie sie ohne Ident gelten (Core-Konzept E41, RO9 P3, RO13): Antrag, zweite Person wo verlangt, zweiter Faktor, Befristung, Überprüfung, Sperre bei überfälliger Bestätigung. Vergeben und überprüfen kann, wer das Recht dazu hat, gleich aus welcher Quelle es in der eigenen Sitzung stammt. Die Seiten «Rechte» bleiben dafür offen. Eine Überprüfung weckt keine ruhende Zuweisung; ruhende sind als solche gekennzeichnet | Offen |
| MX12 | Zuweisungen aus Ident im Modul | Das Modul führt keinen Auszug der Zuweisungen aus Ident (Datenminimierung, wie RO15). Die Seiten «Rechte» zeigen der Person nur die eigenen Rollen der laufenden Sitzung und verweisen für alles Weitere auf Ident **Ergänzt am 23.12.2026 (#389):** Die Seite der Vergabe nach §8m fragt Ident im Durchlauf und speichert nichts (VM8). | Offen |
| MX13 | Sperrstand je Quelle | Stand, Abgleich und Alter werden je Quelle geführt. Ein veralteter Stand von Ident trifft nur Sitzungen über Ident und die Übergangsrechte nach MX9; der lokale Stand gilt unmittelbar. Rechte vereinigen sich nie, **Sperren immer**: Ist ein Konto oder eine Organisation in einer der beiden Quellen gesperrt, gilt die Sperre in jeder Sitzung (Notfallkonten: MX10). Hebt Ident eine Sperre auf, bleibt eine lokale Sperre bestehen, und umgekehrt. Der lokale Teil braucht in Produktion weiter die eigene Bestätigung (Core-Konzept E59) | Offen |
| MX14 | Prüfungen ohne Sitzung der Person | Wo der Core Rechte einer Person prüft, die gerade nicht handelt (letzte Zuweisung einer Rolle, Sperren eines fremden Kontos, Überprüfung, Hintergrundläufe), sieht er nur lokale Zuweisungen. Darum: (a) Zählungen wie «letzte wirksame Zuweisung» gelten je Register; ruhende zählen nicht. (b) Ein verknüpftes Konto gilt für solche Prüfungen als privilegiert, weil seine Rechte aus Ident unbekannt sind; es greift der strengere Weg. (c) Ein Hintergrundlauf handelt mit einem Servicekonto oder ohne Rechte einer Person, nie mit ruhenden Zuweisungen und nie mit einem aufbewahrten Token | Offen |
| MX15 | Servicekonten | Ein lokales Servicekonto braucht eine verantwortliche Person mit wirksamem Zugang. Ist diese verknüpft, erkennt das Modul nur ihren Austritt, ihre Löschung und ihre Sperre (Ereignisse von Ident, KONZEPT-BESTANDSABGLEICH), nicht den Entzug einer einzelnen Rolle; diesen deckt die halbjährliche Überprüfung. Verliert die Person den Zugang, meldet das Modul es der Rechteverwaltung. Ohne neue verantwortliche Person wird das Servicekonto nach 30 Tagen gesperrt, mit privilegierten Rechten nach 7 Tagen, bei einer Sperre der verantwortlichen Person sofort | Offen |
| MX16 | Nachvollziehbarkeit | Einträge zu Zugriffen und zur Rechteverwaltung nennen die Quelle mit einem festen Wert (`local`, `ident`). Ruhen, Bestätigen und Ablauf einer ruhenden Zuweisung sowie die lokale Anmeldung eines verknüpften Kontos stehen im Sicherheitsprotokoll, ohne Kennung aus Ident und ohne Token (wie §8g AI4); Aufbewahrung wie die übrigen Einträge ihrer Art (Core-Konzept E40, KONZEPT-ANMELDUNG AN6) | Offen |
| MX17 | Übernahme nach Ident | Lokale Zuweisungen gehen nie von selbst nach Ident über und umgekehrt. Wer in Ident eine Rolle erhalten soll, erhält sie dort nach den Regeln von Ident. Das Austauschformat bleibt offen (Core-Konzept F33) | Offen |
| MX18 | Verhältnis zu P6 und zum Core-Konzept | P6 gilt weiter für die Plattformrollen des Betriebs (MX8) und für Organisationen, die Ident führt (MX9); im Übrigen löst dieser Abschnitt P6 ab. Das Core-Konzept (E59 «führt immer Ident den Stand», Abschnitt «Mit und ohne Ident») wird mit EduKSX-Core #442 nachgeführt. Bis dahin gilt dort der bisherige Stand | Offen |

**Bedienung:** Wer mit einem verknüpften Konto lokal angemeldet ist, sieht einen Hinweis mit dem Weg zur Anmeldung über
Ident statt leerer Seiten (MX5). Die Verwaltung sieht ruhende Zuweisungen mit Grund und Datum (MX6, MX11).

**Restrisiken:** Eine Person mit zwei Konten (eines verknüpft, eines lokal) kann Rollen aus beiden Quellen haben, nie
aber in derselben Sitzung. Technisch erkennt das niemand; die Überprüfung lokaler Rollen (MX11) mindert es nur, und
das Restrisiko gehört in die Folgenabschätzung des Moduls. Im Übergang (MX7, MX9) bestehen für eine Organisation
höchstens 30 Tage zwei Register, für privilegierte Rechte nie.

| Nr. | Offener Entscheid | Vorschlag | Status |
| --- | --- | --- | --- |
| MX-O1 | Welche lokalen Rollen dürfen Externe im Modus `mixed` halten (MX8)? | **Entschieden am 22.12.2026 (Kachel):** Grundrechte, gekennzeichnete fachliche Plattformrollen (Moderation) und Rollen in selbst gegründeten Organisationen; alles andere nur aus Ident. Eingearbeitet in MX8 | Erledigt 🟢 |
| MX-O2 | Lokale Zuweisungen in Organisationen, die Ident führt (MX9) | **Entschieden am 22.12.2026 (Kachel):** keine neuen; privilegierte ruhen sofort, übrige 30 Tage nach der Zuordnung. Eingearbeitet in MX9 | Erledigt 🟢 |

**Klärungen vom 22.12.2026 (#329, Anlass EduKSX-Registry #432; entschieden per Kachel):**

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| MX19 | Vor der Zuordnung einer Organisation (MX9) | MX9 gilt ohne Ausnahme, auch für Konten Dritter in derselben Organisation (in der Registry die Konten der Primarschulgemeinden). Bevor jemand eine Organisation einer Organisation in Ident zuordnet, zeigt das Modul, welche lokalen Konten mit Rollen in dieser Organisation noch keinen Weg über Ident haben, und verlangt eine ausdrückliche Bestätigung. «Ohne Weg über Ident» heisst: nicht verknüpft. Die Liste sieht nur, wer zuordnen darf, mit zweitem Faktor; sie zeigt Name und Rollen und wird weder gespeichert noch exportiert. Zuordnung und Bestätigung stehen mit der Anzahl der betroffenen Konten, ohne Namen, im Sicherheitsprotokoll. Ein Modul, dessen Betrieb an solchen Konten hängt, ordnet erst zu, wenn sie über Ident laufen (EduKSX-Registry #433, EduKSX-Ident #37). Eine Ausnahme schüfe ein dauerhaftes zweites Register in einer Schule, die Ident führt | Offen (EduKSX-Core #442, EduKSX-Registry #432) |
| MX20 | Zuordnung für Rollen mit Daten von Lernenden | Sieht die Schulverwaltung in einem Modul AHV-Nummer oder besondere Angaben von Lernenden, hängt die Modulrolle an der Funktionsrolle des Fachbereichs Lernende (`administration.pupils`) oder an einer enger zuständigen Funktionsrolle, nie an der allgemeinen Verwaltung (`administration.clerk`). Andere Funktionsrollen bleiben unberührt; Rechte auf geschützte und besonders schützenswerte Feldgruppen werden weiterhin ausdrücklich vergeben (§5). Die Beispiele im Core-Konzept, die `clerk` nennen, sind keine Vorlage für solche Module | Offen (EduKSX-Registry #432; Hinweis im Core-Konzept) |
| MX21 | Meldungen von Ident ohne eingetragene Adresse von Ident | Entschieden am 23.12.2026 (Kachel, #356, EduKSX-Core #476): Ist im Modul keine Adresse von Ident eingetragen, übernimmt es keine neuen Meldungen zu Sperren und Zuweisungen: Ohne sie führt Ident für das Modul keinen Stand, es gibt keinen Abgleich und keinen Weg, eine so entstandene Sperre aufzuheben. Ohne eingetragene Adresse gelten auch keine Sitzungen und Token über Ident. Bestehende Sperren aus Ident gelten unverändert weiter (MX13). Eine nicht übernommene Meldung steht im Betriebsprotokoll ohne Angaben zum Konto. Wird die Adresse wieder eingetragen, holt der Abgleich den Stand nach, bevor Sitzungen über Ident wieder gelten; bis dahin melden sich verknüpfte Konten auch lokal nicht an. Ausgetragen oder geändert wird die Adresse nur durch den Betrieb, mit zweiter Person und Eintrag im Sicherheitsprotokoll, damit sich so keine Sperre umgehen lässt. Eine Sperre aus Ident, die nach dem Ausschalten von Ident stehen geblieben ist, hebt nur der Betrieb auf, mit zweiter Person und Eintrag im Sicherheitsprotokoll | Offen (EduKSX-Core #476) |
| MX22 | Wartefrist der zweiten Person bei Rechten aus Ident | Entschieden am 23.12.2026 (Kachel, #357): Die Wartefrist für Freigaben durch eine zweite Person (7 Tage seit Erhalt des Rechts) gilt mit Ident wie ohne. Ident nennt dazu im Eintrag des Tokens den Tag, seit dem die Zuweisung ununterbrochen gilt (`valid_from`, nur Datum; `spec/v2/oidc-claims`). Ident nennt höchstens einen Tag, der 30 Tage zurückliegt; liegt der Beginn weiter zurück, steht dieser Grenztag. Das Modul verwendet ihn nur für diese Prüfung und speichert und protokolliert ihn nicht. Ein künftiger Tag gilt als nicht erfüllt. Bei einer Delegation zählt der Beginn der Delegation. Wird eine Zuweisung entzogen und neu vergeben, beginnt die Frist neu. **Präzisiert am 23.12.2026 (Kachel, #366):** (a) Eine Sperre des Kontos unterbricht die Zuweisung nicht und setzt den Tag nicht neu, damit Fehlversuche Dritter keine Freigaben aufhalten; neu beginnt er nur, wenn die Zuweisung selbst entzogen und neu vergeben oder gesperrt und wieder entsperrt wird. Während einer Sperre des Kontos gibt es ohnehin kein Token und damit keine Freigabe. (b) Der Tag gehört zur Zuweisung der Funktionsrolle, nicht zum einzelnen Recht. Ordnet die Schule einer Funktionsrolle später eine weitere Modulrolle zu, gilt dafür keine neue Wartefrist: Voraussetzung dafür ist die Regel des Core-Konzepts (R15, F41, F43), die auch in Ident gilt: Gewinnt eine Rolle durch eine geänderte Zuordnung ein Recht mit Freigabe, `privileged` oder `sensitive`, bestätigt eine zweite Person die Änderung, und wer selbst eine Rolle hat, die dadurch Rechte gewinnt, bestätigt nicht. Ein neues Recht innerhalb einer Modulrolle wirkt zudem erst nach Freigabe (§8k). Wo diese Bestätigung fehlt, gilt die Wartefrist ab Wirksamkeit der Zuordnung. Die Wartefrist schützt vor einer frisch vergebenen Zuweisung an eine einzelne Person; dieser Fall bleibt gedeckt. **ZU PRÜFEN:** ob die Frist neu beginnt, wenn Dritte die Anmeldemittel eines Kontos zurücksetzen (KONZEPT-ANMELDUNG §3c, PP6) **Übergang:** Bis Ident den Tag liefert, zählt ein Modul ab der Verknüpfung des Kontos und weist das im Steckbrief als Abweichung aus. Der Übergang gilt nur auf test und endet, sobald Ident den Tag liefert, spätestens vor dem ersten produktiven Einsatz mit Ident; fehlt der Tag danach in einem Eintrag, gilt die Frist als nicht erfüllt | Offen (EduKSX-Ident, EduKSX-Core, EduKSX-Registry #432) |

| Wo | Was | Status |
| --- | --- | --- |
| EduKSX-Core #442, Konzept | Core-Konzept nachführen (E59, «Mit und ohne Ident», neue Entscheide) | Offen |
| EduKSX-Core #442, Code | Quelle je Sitzung an einer Stelle (MX3, MX4), Stand je Quelle (MX13), Ruhen mit Register für die Wiederherstellung (MX6), lokale Anmeldung privilegierter Externer (MX8), Seiten «Rechte» und Überprüfung neben Ident (MX11), Prüfungen ohne Sitzung (MX14), Quelle im Protokoll (MX16) | Offen |
| EduKSX-Glossary #185, #186 | Paket A der Etappe 2 auf dieser Grundlage; Hinweise an die Person (MX5) | Offen |

### 8i. Dienste mit Token von Ident (RO26, BESCHLOSSEN 22.12.2026 – #330, EduKSX-Ident #132)

**Anlass:** Ident stellt Zugriffstoken für Dienste aus (Client Credentials, KONZEPT-PLATTFORM S2 «Zusatz mit Ident»).
Dabei weicht die Umsetzung an drei Stellen vom bisherigen Konzept ab: Ein Dienst erhält einzelne Scopes statt einer
Modulrolle, das Token trägt deshalb keine Rollen, und im Plattformkontext ersetzt eine kurze Befristung die
halbjährliche Überprüfung. Entschieden per Kachel am 22.12.2026 nach den Empfehlungen in #330. Geprüft durch den
`privacy-reviewer` am 22.12.2026: «unbedenklich mit Auflagen»; die Auflagen sind eingearbeitet (DT1, DT7, DT8 und das Schema).

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| DT1 | Form des Tokens | Das Zugriffstoken eines Dienstes trägt `scope` und entweder `eduksx_roles` (mit `organization_id` und `eduksx_orgs` für genau diese Organisation) oder `eduksx_platform`, je mit `actor` = `service` und leerem `modules`. Es trägt genau einen der beiden Kontexte, höchstens eine Organisation und keine Angaben zu einer Person (Name, E-Mail-Adresse, Sprache, `amr`). So steht es in `spec/v2/oidc-claims.schema.json`. Die frühere Form mit einer direkt zugewiesenen Modulrolle gilt nicht mehr | Im Test (EduKSX-Ident #132, EduKSX-Core #417) |
| DT2 | Scopes statt Rollen | Ein Dienst erhält einzelne Scopes, keine Modul- und keine Plattformrolle; nie beides. So bekommt er nur, was er braucht, und eine geänderte Rolle ändert nie still seine Rechte. Zulässig sind nur Scopes, die das Zielmodul im Steckbrief anbietet und deren Rechte im Manifest Dienste zulassen; nie Rechte mit `sensitive`, `elevated`, Freigabe oder `system`. Nichts wird vererbt oder delegiert. Mehr als technische Rechte gibt die Datenschutzverantwortung des Moduls frei (Core-Konzept E36). Der Core prüft wie immer das einzelne Recht | Im Test |
| DT3 | Trennung von Personen | Ein Token einer Person oder eines Gastes trägt nie `scope`, ein Dienst nie Rollen. Ein Dienstkonto wird nie mit einem Konto verknüpft und gehört zu genau einem Zielmodul und einer Organisation oder der Plattform | Im Test |
| DT4 | Befristung statt Überprüfung | Jede Vergabe an einen Dienst ist befristet, höchstens 12 Monate. Im Plattformkontext, wo jedes Recht privilegiert ist (Core-Konzept E65), höchstens **90 Tage**; das ersetzt dort für Dienste die halbjährliche Überprüfung (Core-Konzept E41, FP8). Eine Verlängerung ist ein neuer Antrag mit zweiter Person und damit strenger als eine Überprüfung. Für Personen ändert sich nichts | Im Test |
| DT5 | Ablauf ohne Überraschung | Die verantwortliche Stelle erfährt mindestens 14 Tage vor dem Ablauf davon; der Ablauf steht im Sicherheitsprotokoll. Ein abgelaufener Dienst erhält kein Token mehr | Offen (EduKSX-Ident) |
| DT7 | Entzug und Protokoll | Sperre und Entzug wirken über den Sperrstand wie bei Personen; das Token gilt höchstens 5 Minuten. Im Sicherheitsprotokoll stehen Vergabe, Verlängerung, Entzug, Sperre, Schlüsselwechsel und jeder Zugriff mit Fachrechten (Core-Konzept E47), ohne Token und ohne Geheimnis | Im Test |
| DT8 | Verantwortung | Jede Vergabe nennt Auftrag, Zweck und eine verantwortliche Person. Scheidet sie aus oder wird sie gesperrt, gilt §8h MX15, auch für Dienstkonten in Ident | Offen (EduKSX-Ident) |
| DT6 | Ohne Ident | Servicekonten, die ein Modul selbst führt, bleiben wie im Core-Konzept geregelt (dazu §8h MX15) | Erledigt 🟢 |

| Wo | Was | Status |
| --- | --- | --- |
| EduKSX-Core, Konzept | Rollenkonzept nachführen: Dienste mit Scopes statt Rollen (DT2), Befristung statt Überprüfung im Plattformkontext (DT4, E41) | Offen |
| EduKSX-Ident | Meldung vor dem Ablauf (DT5) prüfen: heute Morgenbericht 30 Tage vorher; verantwortliche Person je Vergabe (DT8) | Offen |
| `spec/v2/access-assignment` | Beschreibt für Dienste weiter eine Modulrolle; anpassen, sobald Ident die Vergabe an Dienste darüber führt | Offen |

### 8j. Zugangsrolle eines Moduls für Mitarbeitende einer Schule (RO27, BESCHLOSSEN 23.12.2026 – EduKSX-Glossary #185, #186)

**Anlass:** Bei der ersten Anmeldung über Ident legt ein Modul ein Konto an (KONZEPT-PLATTFORM S3). Bisher entstand es nur
für Personen mit einer Rolle im Modul; im Glossary also für Moderation, Redaktion, Verwaltung und Organisations-Admins,
nicht für gewöhnliche Lehrpersonen. Entschieden per Kachel am 23.12.2026 («Alle mit einer Rolle ihrer Schule»): Auch
Lehrpersonen und Mitarbeitende mit einer Rolle ihrer Schule in Ident erhalten ein Konto mit Grundrechten. Nicht gewählt
wurde «alle mit einem Konto bei Ident». Das Token nennt die Rolle der Schule nicht für sich: `eduksx_roles` trägt nur
Einträge des anfordernden Moduls, `eduksx_orgs` ist reine Anzeige (#195), und ohne Zuweisung zum Modul stellt Ident kein
Token aus (KONZEPT-ANMELDUNG OA4). Darum führt der Weg über eine Rolle des Moduls und nicht über einen neuen Claim.

**Begriff:** «Zugangsrolle» heisst hier die Rolle ohne Rechte, die nur das Konto begründet. Sie ist nicht die «Grundrolle»
des Core-Konzepts (die Rolle, von der eine eigene Rolle erbt); von einer Zugangsrolle erbt nichts.

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| GR1 | Zugangsrolle | Ein Modul darf in seinem Manifest höchstens eine **Zugangsrolle** führen (im Glossary `member`). Sie hat im Manifest kein einziges Recht und wirkt in keiner Organisation; wer nur sie hat, hat genau die Grundrechte des Kontos (RO12, GK1 bis GK10). GK6 gilt unverändert: Die Zugangsrolle öffnet nichts, wofür das Manifest ein Recht kennt. Sie ist nie Voraussetzung, Ersatz oder Vorstufe einer anderen Rolle. **Präzisiert am 23.12.2026 (Kachel, #361):** Zugangsrolle ist nur die Rolle, die das Modul im Manifest ausdrücklich als solche kennzeichnet. «Ohne Rechte» ist eine Eigenschaft der Zugangsrolle, kein Erkennungsmerkmal. Andere Rollen ohne Rechte im Manifest, etwa für Funktionen der Governance nach §8a (in der Registry `audit_hold`), bleiben zulässig und sind keine Zugangsrollen: Sie entstehen nie aus den Funktionsrollen nach GR2, begründen für sich kein Konto nach GR5 und folgen ihren eigenen Regeln. Eine Zugangsrolle lässt sich umgekehrt nie einer Funktionsrolle unter `governance.*` zuordnen. Gekennzeichnet wird sie im Manifest mit dem freiwilligen Schlüssel `access.access_role`, der den Namen der Modulrolle trägt (`spec/v1/module-manifest`, EduKSX-Core #493); fehlt er, führt das Modul keine Zugangsrolle | Offen |
| GR2 | Woraus sie entsteht | Ident leitet die Zugangsrolle nur aus einer Funktionsrolle ab, die die Schule einer Person der Personengruppen Schulleitung, Verwaltung, Lehrperson, Mitarbeitende oder IT zugewiesen hat (§2). Nie aus einer Funktionsrolle für Lernende oder Erziehungsberechtigte, nie aus der blossen Zugehörigkeit (`eduksx_orgs`), nie aus Merkmalen des Mandanten (KONZEPT-IDENT ZK4) und nie für Gäste oder Dienste. Führt Ident für die Person in dieser Organisation auch die Personengruppe `student` oder `guardian` (§2, mehrere Gruppen je Person), oder fehlt die Personengruppe, entsteht keine Zugangsrolle. Berufslernende der Verwaltung gelten als Mitarbeitende; ob das auch für Minderjährige unter ihnen gilt, ist **ZU PRÜFEN** (#22). Behördenmitglieder und Externe erhalten sie nur mit einem eigenen Entscheid | Offen |
| GR3 | Die Schule entscheidet | Die Zuordnung «Funktionsrolle ergibt Zugangsrolle» ist Teil des Vorschlags des Moduls und wirkt erst mit der freigegebenen Berechtigungskonfiguration der Organisation (Core-Konzept R30). Die Schule sieht vor der Freigabe, welche Funktionsrollen damit ein Konto im Modul erhalten und welche Angaben dorthin gehen, und kann die Zuordnung für ihre Organisation ganz oder je Funktionsrolle weglassen. Freigeben lässt sie sich nur, wenn der Datenschutzhinweis der Schule das Modul nennt und die Schule ihre Mitarbeitenden informiert hat; die Freigabe nennt die Aufgabe der Schule, der das Modul dient. Eine spätere Erweiterung der Zuordnung braucht eine neue Freigabe; eine Abwahl wirkt nach GR8. Ohne Freigabe entsteht nichts | Offen |
| GR4 | Im Token | Die Zugangsrolle steht wie jede Modulrolle als Eintrag in `eduksx_roles` mit `source_role`; es gibt keinen neuen Claim. Für OA4 zählt sie als Zuweisung zum Modul. Das Modul liest für den Zugang nie `eduksx_orgs` | Offen |
| GR5 | Wann das Konto entsteht | Erst bei der ersten Anmeldung der Person im Modul, nie vorab und nie aus einer Liste. Voraussetzung ist ein gültiges Token mit einem Eintrag des Moduls für eine Organisation, die in der Installation geführt und nicht gesperrt ist (OA5); im Glossary also erst, nachdem der Betrieb die Schule zugeordnet hat. Ohne Eintrag entsteht weiterhin kein Datensatz. Kein Konto entsteht für eine Identität, für die eine Sperre nach KONZEPT-ANMELDUNG VK4 besteht (#377) | Offen |
| GR6 | Was gespeichert wird | Abschliessend: interne Kennung und Status des Kontos, Vorname, Name, Aussteller, Subjekt, Zeitpunkt der Verknüpfung und der letzten Anmeldung (für die Frist nach GR8). Die bestätigte E-Mail-Adresse nur, wenn das Modul im Steckbrief einen Zweck dafür nennt (im Glossary: Benachrichtigungen zu eigenen Vorschlägen und Wiederherstellung des Zugangs). Nicht gespeichert und nicht protokolliert werden Organisation, Funktionsrolle (`source_role`), Personengruppe, Rollen und weitere Angaben aus dem Token. Ausgenommen sind die Einträge im Protokoll der Schule nach §8g (AI1 bis AI9), die die Organisation bei Anmeldung, Abmeldung und Verknüpfung nennen; beim Konto selbst steht die Schule nie, ausgenommen in Modulen ohne Zugangsrolle (GR11). Zweck ist allein, dass die Person die Grundrechte unter eigenem Konto nutzen kann. Vor dem ersten Anlegen sieht die Person, welche Angaben das Modul übernimmt und wozu, wer sie sieht, wie lange sie bleiben (GR8) und wo sie Auskunft und Löschung verlangt, mit Verweis auf den Datenschutzhinweis der Schule; sie kann abbrechen, dann entsteht kein Konto. Name und Adresse fordert das Modul erst nach der Bestätigung dieser Seite an, in einer zweiten Anfrage (KONZEPT-ANMELDUNG FA8, #362); die Seite nennt darum die Arten der Angaben, nicht ihre Werte | Offen |
| GR7 | Lernende bleiben ausgeschlossen | Der Ausschluss liegt in GR2: Funktionsrollen für Lernende ergeben nie eine Zugangsrolle, und wer in der Organisation auch als Lernende oder Erziehungsberechtigte geführt ist, erhält keine; ein Geburtsdatum oder ein neues Merkmal braucht es dafür nicht (§7, RO4). Mit der Freigabe nach GR3 erklärt die Schule, dass sie die genannten Funktionsrollen nicht an Lernende vergibt. Im Übrigen gilt KONZEPT-IDENT ZK6 (Merkmal des Mandanten, Abweisen). Wird ein solches Konto festgestellt, entzieht die Schule die Funktionsrolle, das Modul sperrt das Konto sofort und löscht es samt seinen Beiträgen, und die Schule erfährt es. Ob die organisatorische Regel genügt, ist **ZU PRÜFEN** (#22) | Offen |
| GR8 | Wenn die Zugangsrolle entfällt | Entfällt die Zugangsrolle (Entzug der Funktionsrolle, Austritt, Abwahl nach GR3), enden sofort alle Sitzungen des Kontos, und Ident stellt für diese Organisation kein Token mehr aus. Ob die Person an einer anderen Schule weiterarbeitet, weiss nur Ident, nicht das Modul. Darum **ruht** das Konto zuerst: keine Anmeldung, auch nicht lokal, keine Anzeige, keine Benachrichtigung ausser der einen Mitteilung an die Person. Im Ruhen werden die Angaben nur aufbewahrt, nicht ausgewertet und nicht weitergegeben; die Mitteilung nennt die Frist, die Übernahme (wo es sie gibt) und die sofortige Löschung auf Verlangen. Meldet sie sich innert 30 Tagen mit einem gültigen Token an, das für eine andere geführte Organisation einen Eintrag des Moduls enthält (GR4, GR5), gilt das Konto weiter; die blosse Zugehörigkeit genügt nicht. Sonst wird es nach 30 Tagen gelöscht (Frist wie KONZEPT-IDENT AG6 und BA8); Beiträge bleiben ohne Bezug zur Person nach dem Löschkonzept des Moduls. Meldet Ident das Konto als gelöscht oder die Person als ausgetreten ohne weitere Zugehörigkeit, gelten BA6 und BA10 unverändert. Für ein Konto von vor der Verknüpfung im Lauf ohne Organisation siehe KONZEPT-BESTANDSABGLEICH BA17 (#375). Weil das Modul die Schule beim Konto nicht speichert (GR6), fragt es im Bestandsabgleich je Konto ohne Organisation (KONZEPT-BESTANDSABGLEICH BA17, #363); so fällt auch der blosse Entzug der Funktionsrolle auf. **Ausnahme für Module mit Selbstregistrierung (im Glossary die Community, AN4):** Die Person kann das ruhende Konto innert der 30 Tage selbst als eigenes Konto übernehmen, mit denselben Schritten und Hinweisen wie bei einer Selbstregistrierung, mit eigenem Anmeldemittel und nur mit einer eigenen, neu bestätigten E-Mail-Adresse, nie allein über die Adresse aus Ident (oft ein Postfach der Schule, das nach dem Austritt andere lesen); es ist danach ein Konto einer Externen mit Grundrechten, ohne Bezug zur Schule, und die Verknüpfung mit Ident ist gelöst: Aussteller, Subjekt und Zeitpunkt der Verknüpfung werden gelöscht, Name und E-Mail-Adresse bestätigt die Person neu, und sie entscheidet, ob bisherige Beiträge beim Konto bleiben. Die Schule erfährt die Übernahme nicht. Ausgeschlossen ist die Übernahme, wenn Ident eine verlangte Löschung meldet oder ein Fall nach GR7 vorliegt; bei einem Austritt bleibt sie bis zur Ausführung nach BA6 möglich. Ohne diesen Schritt bleibt nichts bestehen; ein vorhandenes Passwort allein genügt nicht. Löst die Person die Verknüpfung eines Kontos, das aus Ident entstanden ist, selbst (KONZEPT-ANMELDUNG VK5), gilt das als Übernahme und verlangt dieselben Schritte. Bestand das Konto schon vor der Verknüpfung als eigenes Konto, ruht es nicht; es bleibt bestehen und verliert nach den 30 Tagen nur die Verknüpfung (MX6 gilt). Eine Anmeldung mit einer Plattformrolle des Moduls aus Ident hebt das Ruhen ebenfalls auf. Meldungen zu Organisationen, die die Installation nicht führt, bewirken nichts. MX5 gilt hier nicht; er betrifft Konten, deren Zuweisung fortbesteht. Ein Konto, das aus Ident entstanden ist und sich 12 Monate nicht angemeldet hat, wird nach Vorankündigung gelöscht; bei der nächsten Anmeldung entsteht ein neues (GR5, GR6). Erfährt ein Modul den blossen Entzug der Funktionsrolle nicht als Ereignis, fällt er mit dem Bestandsabgleich auf, spätestens nach den 12 Monaten; Zugang über Ident gibt es in dieser Zeit ohnehin nicht. Ob der Core oder das Modul Ruhen, Mitteilung, Übernahme und Löschung führt, ist **ZU PRÜFEN** (EduKSX-Core #470); bis dahin führt sie das Modul. Die Fristen (30 Tage, 12 Monate) und das Verhältnis zu BA6 (dort Sperre und Löschung in zwei Schritten ab 24 Stunden) sind **ZU PRÜFEN** (#22, Löschkonzept des Moduls) | Offen |
| GR9 | Nachvollziehbarkeit | Das Anlegen steht im Sicherheitsprotokoll des Moduls mit Quelle `ident`, ohne Namen und ohne Token (MX16). Die Zugangsrolle erscheint in der Rechteübersicht der Person und im Steckbrief des Moduls bei den Grundrechten (GK7) | Offen |
| GR10 | Andere Module | Eine Zugangsrolle führt ein Modul nur, wenn es Grundrechte nach RO12 hat und alle Mitarbeitenden einer Schule es nutzen sollen. Module mit besonders schützenswerten Daten (z. B. Registry) führen keine, solange kein eigener Entscheid vorliegt | Offen |
| GR11 | Module ohne Zugangsrolle (entschieden am 23.12.2026, Kachel, #377) | Gilt nur für Installationen mit fester Organisation (KONZEPT-ANMELDUNG OA2). Legt ein Modul ohne Zugangsrolle Konten aus Ident an (Registry), entsteht das Konto bei der ersten Anmeldung mit einem gültigen Token, das für die Organisation der Installation eine Modulrolle enthält, die im Modul den Zugang gibt (präzisiert am 23.12.2026, #403; eine Rolle nur für den Halt genügt nicht) (GR5 sinngemäss, Hinweisseite nach GR6, zwei Anfragen nach FA8; GR7 gilt sinngemäss). An die Stelle der Freigabe der Zugangsrolle nach GR3 tritt für die Lieferung von Name und Adresse (FA8) die freigegebene Zuordnung der Modulrollen der Schule; die Bedingungen von GR3 gelten gleich (**ZU PRÜFEN**). Am Konto steht zusätzlich zu den Angaben nach GR6 die **Schule**, weil die Installation einer Schule gehört und die Bearbeitung ihr zugerechnet wird. Die **Rolle** steht nie am Konto: Rollen kommen bei jeder Anmeldung aus dem Token (MX2). Entfällt die letzte Rolle, die im Modul den Zugang gibt (Entzug, Austritt, Meldung des Bestandsabgleichs; präzisiert am 23.12.2026, #403), enden sofort alle Sitzungen, und das Konto ist gesperrt wie in GR8. Gelöscht wird nicht von selbst nach 30 Tagen, sondern nach Prüfung durch die Kontoverwaltung nach dem Löschkonzept des Moduls, weil Einträge der Schulverwaltung dem Konto zugeordnet bleiben müssen; die Prüfung ist spätestens 90 Tage nach dem Beginn des Ruhens abgeschlossen (Höchstfrist **ZU PRÜFEN**; präzisiert am 23.12.2026, #380: «gesperrt» ist hier schon das Ruhen aus Schritt 1 des Bestandsabgleichs, die Sperre am Konto darf mit Schritt 2 nach BA6 folgen; hebt ein späterer Lauf das Ruhen auf, endet die Frist), sonst meldet das Modul es der Schule und dem Betrieb, dem Betrieb nur als Kennzahl. Ergebnis der Prüfung ist die Löschung oder das Entfernen des Personenbezugs aus den Einträgen, soweit Löschkonzept und Archivrecht nichts anderes verlangen. Die Sperre endet durch die Anmeldung mit einem gültigen Token mit einer Rolle, die im Modul den Zugang gibt (präzisiert am 23.12.2026, #388), oder durch `active` im Bestandsabgleich (KONZEPT-BESTANDSABGLEICH §4.2, #380); Rechte entstehen erst mit dem Token (MX2). **Nachtrag vom 23.12.2026 (Kachel «Öffnen, mit neuer Frist», #388, Anlass EduKSX-Registry #432):** `active` belegt nur, dass die Person eine Zuweisung zum Modul hat, nicht welche. Verlangt ein Modul für die Anmeldung mehr als irgendeine Modulrolle (in der Registry eine Funktion der Verwaltung Sek; eine Rolle nur für den Halt oder nur für die Primar-Verwaltung genügt nicht), öffnet `active` das Konto trotzdem: Das Modul kann die passende Funktion ohne Token nicht erkennen, und ein neues Feld zwischen Ident und Modul gibt es dafür nicht (Datenminimierung, BA3). Rechte entstehen dadurch keine. Damit kein Konto ohne Aufgabe offen bleibt, läuft ab dem Öffnen durch den Abgleich eine Frist von 90 Tagen (ZU PRÜFEN, #22). Sie endet nur durch eine Anmeldung, die das Modul annimmt, also mit einem gültigen Token mit einer Rolle, die im Modul den Zugang gibt; ein abgewiesener Versuch und eine Anmeldung ohne solche Rolle beenden sie nicht. Bis zur ersten angenommenen Anmeldung nach dem Öffnen behandelt das Modul das Konto weiter wie ein gesperrtes: keine Auswertung, keine Auswahl als Empfänger oder zuständige Person, keine Mitteilungen mit Inhalten des Moduls. Die Mitteilung zum Öffnen nennt das Ende der Frist und dass nur eine Anmeldung mit passender Funktion sie beendet. Läuft die Frist ab, legt das Modul das Konto der Kontoverwaltung zur Prüfung vor, mit derselben Höchstfrist und denselben Folgen wie oben, und sperrt es wieder; die Person wird wie bei jeder Sperre benachrichtigt. Die erneute Sperre hat Projektverantwortliche:r am 23.12.2026 per Kachel bestätigt («Ja, mit erneuter Sperre»). Die Prüfung löscht nicht allein deshalb, weil die Anmeldung fehlt: Wer die Funktion hat und sich selten anmeldet, behält das Konto. Ruht das Konto während der Frist erneut und weckt `active` es wieder, läuft die Frist weiter und beginnt nicht neu; die 12 Monate ohne Anmeldung laufen unabhängig, es gilt das frühere Ende, und es gibt nur eine Prüfung. Beginn und Ablauf der Frist und die Sperre nach Ablauf stehen im Sicherheitsprotokoll des Moduls, ohne Namen, ohne Kennung der Identität und ohne Rolle; aus einem abgewiesenen Versuch wird keine Rolle aus dem Token gespeichert. Diese Sperre hebt ein späteres `active` nicht mehr auf, sonst öffnete jeder Lauf das Konto von neuem; sie endet nur durch eine angenommene Anmeldung oder durch den Entscheid der Kontoverwaltung. **Nachtrag vom 23.12.2026 (Kachel, #397, Anlass EduKSX-Registry #432):** Öffnet die Kontoverwaltung ein nach Ablauf dieser Frist gesperrtes Konto von Hand, beginnt eine neue Frist von 90 Tagen mit denselben Regeln. Das gilt auch, wenn die Verknüpfung mit Ident inzwischen gelöst ist; ob das Öffnen dann nur zulässig sein soll, wenn eine Anmeldung nach VK4 wieder möglich ist, ist **ZU PRÜFEN** (#22). Das Öffnen von Hand setzt die 12 Monate ohne Anmeldung nicht zurück, es gilt weiter das frühere Ende; nur beim einen Öffnen nach dem Nachtrag #399 und beim Öffnen nach Prüfung nach #401, Punkt 2, ruht die Sperre nach 12 Monaten für die Dauer der Frist. **Nachtrag vom 23.12.2026 (Kachel «Einmal 90 Tage, dann Schluss», #399, Anlass EduKSX-Registry #481):** Sind die 12 Monate beim Öffnen von Hand schon abgelaufen oder enden sie vor der neuen Frist, gilt für dieses eine Öffnen die volle Frist von 90 Tagen; die Sperre nach 12 Monaten ohne Anmeldung (weiter unten in dieser Zeile) ruht so lange. Die Mitteilung an die Person nennt dieses Ende, dass danach ein weiteres Öffnen nur noch in zwei Fällen nach Prüfung durch die Schule möglich ist (fehlende Verknüpfung oder Sperre durch die Schule, #401, Punkt 2) und was dann folgt. Meldet sich die Person in dieser Zeit nicht mit einer angenommenen Anmeldung an, lehnt das Modul jedes weitere Öffnen von Hand mit Hinweis ab (ausgenommen das Öffnen nach Prüfung gemäss Nachtrag #401, Punkt 2), und es gilt die Sperre nach 12 Monaten mit Vorlage zur Prüfung; die Ausnahme gibt es je Konto nur einmal, bis eine angenommene Anmeldung die 12 Monate neu beginnen lässt. Vor dem Öffnen zeigt das Modul der Kontoverwaltung, dass die 12 Monate abgelaufen sind oder vor der neuen Frist enden und dass es das letzte Öffnen ist, vorbehalten das Öffnen nach Prüfung in den zwei Fällen von #401, Punkt 2. Dass die Ausnahme gebraucht wurde, steht als Merkmal am Konto und im Sicherheitsprotokoll, ohne weitere Angaben. Das Merkmal kennt nur zwei Stufen, «letztes Öffnen gebraucht» und «Öffnen nach Prüfung gebraucht» (#401, Punkt 2; bereinigt am 23.12.2026, #403); es sieht nur die Kontoverwaltung, es erscheint in der Auskunft an die Person und wird mit der nächsten angenommenen Anmeldung oder mit dem Konto gelöscht, nicht schon mit dem Abschluss einer Prüfung, die das Konto behält, sonst wäre «nur einmal» nicht mehr erkennbar. Ob eine eigene Wartezeit eines Moduls nach einer Änderung am Konto das Ende der 12 Monate verschieben darf, ist **ZU PRÜFEN** (#22, EduKSX-Registry #481). Sonst gibt es keine Obergrenze für die Zahl der Öffnungen: Jede ist ein bewusster Entscheid der Schule, steht im Sicherheitsprotokoll (handelndes Konto nur als interne Konto-ID, betroffenes Konto ohne Namen, ohne Kennung der Identität und ohne Rolle, dazu die Zahl der Öffnungen in Folge) und wird der Person mit dem neuen Ende der Frist mitgeteilt. Niemand öffnet das eigene Konto. Bis zur ersten angenommenen Anmeldung bleibt das Konto auch nach dem Öffnen von Hand wie ein gesperrtes behandelt. Die Höchstfrist der Prüfung (90 Tage ab Beginn der Sperre) läuft mit dem Öffnen nicht weiter und beginnt mit einer späteren Sperre neu. Ob ab der dritten Öffnung in Folge ohne angenommene Anmeldung ein Grund aus einer festen Liste oder eine zweite Person nötig ist, ist **ZU PRÜFEN** (#22). **Nachtrag vom 23.12.2026 (Kachel «Ja, nach den Empfehlungen», #401, Anlass EduKSX-Registry #481), sechs Randfälle:** (1) Die Zahl der Öffnungen von Hand in Folge darf neben dem Merkmal aus #399 am Konto stehen, als blosse Zahl und nur, um die Frist anzuwenden; sie sieht nur die Kontoverwaltung, sie erscheint in der Auskunft an die Person und wird mit der nächsten angenommenen Anmeldung oder mit dem Konto gelöscht (bereinigt, #403). (2) Konnte sich die Person nach dem letzten Öffnen (#399) nicht anmelden, weil die Verknüpfung mit Ident fehlte oder die Schule das Konto in dieser Zeit selbst gesperrt hatte, darf die Kontoverwaltung nach einer Prüfung dieses Grundes (nicht der Prüfung zur Löschung) noch einmal öffnen: mit einem dieser zwei Gründe aus fester Liste, bestätigt durch eine zweite Person der Schule, die weder die öffnende noch die betroffene Person ist; es gilt wieder die volle Frist von 90 Tagen, die Sperre nach 12 Monaten ruht so lange wie in #399 (bereinigt, #403), und danach gibt es bis zur nächsten angenommenen Anmeldung kein weiteres Öffnen. Die Person wird mit dem neuen Ende benachrichtigt; dass dieses Öffnen gebraucht wurde, steht als zweite Stufe des Merkmals aus #399 am Konto. Grund und beide handelnden Konten (nur als interne Konto-ID) stehen im Sicherheitsprotokoll. Ob die zweite Person der Kontoverwaltung angehören muss oder an kleinen Schulen die genehmigende Stelle nach E26 genügt, ist **ZU PRÜFEN** (#22). (3) Solange eine Frist nach dieser Zeile läuft, zählt für die 12 Monate ohne Anmeldung nur eine angenommene Anmeldung, also mit einer Rolle, die im Modul den Zugang gibt; eine Anmeldung ohne solche Rolle lässt die 12 Monate nicht neu beginnen. Ein gesperrtes Konto kennt ohnehin nur die angenommene Anmeldung. Für ein offenes Konto ausserhalb einer Frist ändert dieser Nachtrag nichts: Dort zählt weiter jede Anmeldung, die das Modul zulässt. Lässt ein Modul nach der Präzisierung #403 ohnehin nur Anmeldungen mit einer Rolle zu, die den Zugang gibt, ist der Unterschied gegenstandslos; ob es Module mit anderen zugelassenen Anmeldungen gibt und was dort zählt, ist **ZU PRÜFEN** (#22). (4) Ein Konto, das wegen 12 Monaten ohne Anmeldung gesperrt wurde, öffnet die Kontoverwaltung nach denselben Regeln wie ein Konto nach abgelaufener Frist, auch wenn die Verknüpfung fehlt: Es gilt das eine Öffnen mit 90 Tagen nach #399, nie ein Öffnen ohne Frist. (5) Behält die Schule ein Konto nach einer Löschmeldung aus Ident (`unknown`, BA6 und VK14 c) und öffnet es die Kontoverwaltung danach, beginnt, soweit #399 und Punkt 2 ein Öffnen noch zulassen, ebenfalls eine Frist von 90 Tagen mit den Regeln aus #397; Zahl und Merkmal bleiben dabei stehen und beginnen nicht neu (bereinigt, #403). Ob ein Konto, das nach einer verlangten Löschung nur wegen einer Aufbewahrungspflicht behalten wird, überhaupt geöffnet werden darf, ist **ZU PRÜFEN** (#22, VK14 c); bis dahin öffnet die Kontoverwaltung ein solches Konto nur, wenn die Person wieder eine Aufgabe an der Schule hat. (6) Die Frist ruht, solange die Anmeldung über Ident für die Installation nicht möglich ist, und verlängert sich um diese Dauer; das Modul stellt das für alle Konten gleich fest, nie für eine einzelne Person, und die Mitteilung nennt das neue Ende. Das Ruhen betrifft nur die Frist von 90 Tagen, nicht die Höchstfrist der Prüfung; es dauert je Frist zusammen höchstens 30 Tage (vorläufig gewählt, **ZU PRÜFEN**, #22), und Beginn und Ende stehen ohne Personenbezug im Sicherheitsprotokoll. Wie das Modul den Ausfall feststellt, ist **ZU PRÜFEN** (#22). Die Frist steht am Konto als Datum, ohne Grund und ohne Rolle, erscheint in der Auskunft an die Person und wird mit ihrem Ende gelöscht. Ein Konto ohne Anmeldung während 12 Monaten wird gesperrt und zur Prüfung vorgelegt. Meldet Ident eine verlangte Löschung (`unknown`), gelten BA6 und VK14 c. Im gesperrten Konto werden die Angaben nur aufbewahrt, nicht ausgewertet; der Name bleibt nur sichtbar, soweit Einträge nachvollziehbar bleiben müssen; die Person wird über Sperre, Frist und ihre Rechte benachrichtigt. Eine Übernahme als eigenes Konto wie in GR8 gibt es nicht | Offen |

| Wo | Was | Status |
| --- | --- | --- |
| EduKSX-Glossary #185, #186 | Zugangsrolle `member` im Manifest, Zuordnung aus den Funktionsrollen nach GR2, Hinweis vor dem Anlegen (GR6), Paket C | Offen |
| EduKSX-Ident | Zuordnung im Portal sichtbar und je Organisation abwählbar (GR3) | Offen |
| EduKSX-Core, Konzept | Rolle ohne Rechte als Zugangsrolle beschreiben; erste Anmeldung (F1) nachführen | Offen |

### 8k. Freigegebener Stand der Rechte bei Rollen aus Ident (RO28, BESCHLOSSEN 23.12.2026 – #359, EduKSX-Core #468)

**Anlass:** Ein neues oder erweitertes Recht aus dem Update eines Moduls wirkt erst, wenn die Schule es freigegeben hat
(Core-Konzept R29, E24). Ident hält je Schule und Modul fest, welcher Stand des Berechtigungsmanifests freigegeben ist, und
hält neue Zuordnungen der Vorlage selbst zurück. Das Token nennt aber nur die Modulrolle. Kommt mit einem Update ein Recht
**innerhalb** einer Modulrolle dazu, kann nur der Core im Modul es zurückhalten, und ihm fehlte dafür der freigegebene
Stand. Entschieden per Kachel am 23.12.2026 nach dem Vorschlag in #359.

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| FS1 | Inhalt | Ident liefert dem Core den freigegebenen Stand der Schule für das anfragende Modul: je Modulrolle die freigegebenen Rechte mit ihrem Fingerabdruck (Core-Konzept F7, gleiche Berechnung wie im Core). Der Stand enthält nur Schlüssel von Rollen und Rechten und Fingerabdrücke, keine Personendaten, keine Zuweisungen und keine Angabe, wer wann freigegeben hat | Im Test |
| FS2 | Schnittstelle | Kein neuer Endpunkt: `GET /api/v1/access/state` liefert mit `released=1` zusätzlich das Feld `released` ([`spec/v2/access-state`](../spec/v2/access-state.schema.json), KONZEPT-IDENT IA10). Ohne den Parameter bleibt die Antwort unverändert. Stand und Version stammen so immer aus demselben Lesevorgang | Im Test |
| FS3 | Version | `configuration_version` ändert sich mit **jeder** Freigabe und jedem Widerruf einer Freigabe, auch wenn nur Rechte innerhalb einer Modulrolle betroffen sind. Der Core fragt den Stand nur ab, wenn er zur gemeldeten Version noch keinen kennt, und hält ihn je Organisation und Version | Im Test |
| FS4 | Wirkung im Core | Ein Recht aus einer Modulrolle von Ident gilt nur, wenn es im freigegebenen Stand unter dieser Modulrolle steht **und** sein Fingerabdruck mit dem Manifest des laufenden Moduls übereinstimmt. Fehlt es oder weicht es ab, gilt es nicht, bis die Schule freigibt; alle übrigen Rechte der Rolle wirken weiter. Aus dem Stand entfernte Rechte sind mit der neuen Version sofort weg | Im Test |
| FS5 | Kein Stand bekannt | Kennt der Core zur gemeldeten Version keinen Stand (noch nie abgerufen, Antwort ohne `released`, Antwort ungültig), gibt keine Modulrolle aus Ident ein Recht, wie lokal (Core-Konzept F45). Ein leerer Stand ist ein gültiger Stand: nichts ist freigegeben. Massgebend ist die Version des jüngsten Abgleichs; ein Stand aus einer Antwort mit tieferer `security_version` wird verworfen, und der Core verwendet nie den Stand einer anderen Version. Nennt ein Token eine andere Version als der jüngste Abgleich, gilt für dieses Token ebenfalls, dass keine Modulrolle aus Ident ein Recht gibt, bis es erneuert ist | Im Test |
| FS6 | Ausfall von Ident | Ist Ident nicht erreichbar und die Version unverändert bekannt, gilt der gehaltene Stand weiter, solange der Sperr- und Sicherheitsversionsstand als frisch gilt (Core-Konzept R18); danach greifen dessen Regeln. Der Stand wird nie aus dem Token, aus dem Steckbrief oder aus einer lokalen Freigabe ergänzt | Im Test |
| FS7 | Lokale Zuweisungen | Für lokale Zuweisungen neben Ident (§8h) gilt weiter der lokale freigegebene Stand des Moduls. In einer Organisation, die Ident führt, zählt für Rollen aus Ident nur der Stand aus Ident; die beiden Stände werden nicht vermischt. Ein Recht aus einer lokalen Zuweisung, die nach MX9 noch übergangsweise gilt, wirkt nur, wenn es in beiden Ständen freigegeben ist | Im Test |
| FS8 | Notfallzugriff | Für Notfallzugriffe von Personen mit Rollen aus Ident richtet sich der Umfang in einer Organisation, die Ident führt, nach dem Stand aus Ident, sonst nach dem lokalen; ohne bekannten Stand gilt FS5. Notfallkonten (MX10) folgen immer dem lokalen Stand und wirken darum auch bei einem Ausfall von Ident | Im Test |
| FS9 | Plattformrechte | Keine Schule passt sie an. Freigegeben ist die Fassung, die der Plattformbetrieb in Ident genehmigt hat; `context=platform` liefert sie im gleichen Feld, und die Prüfung nach FS4 und FS5 gilt auch hier. So wirkt ein neues Plattformrecht aus einem Update erst nach der Genehmigung des Betriebs. **Nachtrag vom 23.12.2026 (Kachel, #369):** Gewinnt eine Plattformrolle mit einer neuen Fassung ein Recht mit Freigabe, `privileged` oder `sensitive`, oder wird ein bestehendes Recht so eingestuft oder erweitert, genehmigt eine zweite Person des Plattformbetriebs die Fassung, nie eine Person, die selbst eine begünstigte Plattformrolle hat (wie bei der Vergabe von Plattformrollen, Core-Konzept E41, und bei Zuordnungen, R15). Gibt es keine zweite Person, bleibt die Fassung ungenehmigt und das neue Recht wirkt nicht; die Genehmigung steht im Protokoll von Ident. Bis Ident das durchsetzt, gilt eine solche Fassung nur auf test. **Nachtrag vom 23.12.2026 (Kachel, #373):** (a) Den **Antrag** auf Genehmigung darf auch eine Person stellen, die eine begünstigte Plattformrolle hat; bestätigen darf sie nie, und wer beantragt, bestätigt nicht (Core-Konzept F43: Die zweite Person bestätigt gerade dann, wenn die entwerfende Person selbst begünstigt ist). Antrag und Bestätigung stehen mit beiden Personen im Protokoll von Ident. (b) **Fachliche Plattformrollen:** Eine neue Plattformrolle, die noch niemand hat, braucht für sich keine zweite Person, weil ihre Vergabe zwei Personen verlangt (E41). Für fachliche Plattformrollen genügt bei der Vergabe aber eine Person mit nachträglicher Sichtung (leichte Stufe, E88). Darum genehmigt eine zweite Person des Plattformbetriebs die Fassung auch dann, wenn sie eine bestehende Plattformrolle neu als fachlich kennzeichnet oder wenn eine neue fachliche Plattformrolle ein Recht mit Freigabe, `privileged` oder `sensitive` bringt; sonst würde die leichte Stufe über das Manifest auf strengere Rechte ausgedehnt. Die zweite Person hat die betroffene Rolle nicht. Gibt es keine zweite Person, bleibt die Fassung ungenehmigt; Kennzeichnung und Genehmigung stehen im Protokoll von Ident. Weil jedes Recht der Plattform mindestens `privileged` ist (Core-Konzept E65), braucht damit jede neue fachliche Plattformrolle die zweite Person. (b) ist in Ident noch nicht gebaut (Status Offen); bis Ident es durchsetzt, gilt eine solche Fassung nur auf test. **ZU PRÜFEN** (nicht entschieden): ob auch ausgeschlossen ist, wer die Rolle nach E88 vergibt, auch wenn eine bereits fachliche Rolle später ein solches Recht gewinnt; und was mit Vergaben nach E88 geschieht, wenn eine Fassung die Kennzeichnung als fachlich entfernt | Im Test |
| FS10 | Protokoll und Nachweis | Der Abruf wird wie bisher protokolliert (KONZEPT-IDENT IA3), dazu nur, ob der Stand verlangt wurde. Der Core hält Version, Fingerabdruck des übernommenen Stands und Zeitpunkt fest, ohne Kennungen von Personen und mit der Frist des Sicherheitsprotokolls; den Stand selbst löscht er, sobald eine neuere Version gilt. Ein Recht, das wegen FS4 nicht gilt, ist eine gewöhnliche Abweisung mit eigenem Grund; es erzeugt keinen Eintrag je Person über das hinaus, was eine Abweisung heute erzeugt | Im Test |
| FS11 | Reihenfolge | Zuerst liefert Ident das Feld, dann verlangt es der Core. Bis der Core es verlangt, gilt auf test das heutige Verhalten. Ausserhalb von test schliesst Ident ein Modul erst an, wenn dessen Instanz den Stand verlangt (sichtbar im Protokoll nach IA3). Die Lücke auf test ist bekannt; dort stehen nur erfundene Daten | Offen |

Verworfen: nur ein Fingerabdruck des ganzen Manifests (zeigt, dass etwas abweicht, aber nicht was; der Core müsste alle
Rechte sperren oder alle gelten lassen); Rechte statt Modulrollen im Token (grösseres Token, widerspricht dem Vertrag der
Claims); ein eigener Endpunkt (Stand und Version könnten auseinanderlaufen).

**Folgearbeiten:**

| Wo | Was | Status |
| --- | --- | --- |
| EduKSX-Ident #166 | `released=1` an `GET /api/v1/access/state`, `configuration_version` ändert sich mit jeder Freigabe (FS2, FS3, FS9) | Offen |
| EduKSX-Core #468 | Stand abrufen, je Version halten und bei der Prüfung anwenden (FS3 bis FS10) | Offen |

### 8l. Rechteübersicht der Person (RO29, BESCHLOSSEN 23.12.2026 – #384)

**Anlass:** Nach der Umstellung eines Kontos auf die Anmeldung über Ident ruhen frühere lokale Rollen (MX6); die Person
sah das nirgends. GK7 und GR9 nennen eine «Rechteübersicht», MX12 die Seiten «Rechte» mit den eigenen Rollen der laufenden Sitzung; ihr
Inhalt ist sonst nicht geregelt. Inspektor und Export der
Rechte-Matrix im Core sind für die Rechteverwaltung gedacht, nicht für die Person selbst. Entschieden per Kachel am
23.12.2026 nach dem Vorschlag in #384.

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| RU1 | Geltung | Jedes Modul mit Anmeldung zeigt der angemeldeten Person eine Rechteübersicht im eigenen Konto. Die Daten liefert ein Baustein im Core, die Darstellung kommt aus EduKSX-UI; kein Modul rechnet Rechte dafür selbst nach. Die Übersicht ist Auskunft an die Person, kein Werkzeug der Rechteverwaltung. Sie führt die Seiten «Rechte» nach MX12 aus | Offen |
| RU2 | Eigene Rollen | Je Rolle: Bezeichnung und Kurzbeschreibung aus dem Manifest, **Herkunft** (aus Ident über die Funktion an der Schule, oder lokal im Modul vergeben), Gültigkeit (ab, bis). Dazu die Grundrechte des Kontos (GK7) und, wo es sie gibt, die Zugangsrolle (GR9). Einzelne Rechte zeigt die Übersicht nur zu den eigenen Rollen, und nur die wirksamen (freigegebener Stand, FS4) **Ergänzt am 23.12.2026 (#389):** Dritte Herkunft ist «im Modul vergeben» (in Ident gespeichert, §8m VM2). | Offen |
| RU3 | Ruhende und nicht wirksame Rollen | Präzisiert MX2 und MX12: Ruhende lokale Rollen (MX6) stehen in einem **getrennten Block** als nicht wirksam, mit Grund und Datum des Ruhens, nie bei den wirksamen Rollen und ohne einzelne Rechte. So versteht die Person, warum ein früheres Recht fehlt. Gründe sind abschliessend: mit Ident verknüpft (MX6), Organisation von Ident geführt (MX9), Übergangsfrist abgelaufen (MX7); ohne freien Text und ohne Namen Dritter. Nie gezeigt werden der Grund einer Sperre, ein Halt (§8a), eine eingeschränkte Bearbeitung (§8c) und eine laufende Klärung (KONZEPT-ANMELDUNG VK9, VK11). Abgelaufene und noch nicht gültige Rollen stehen mit ihrem Datum dabei, nur solange die Zuweisung ohnehin gespeichert ist; eine neue Aufbewahrungsfrist entsteht nicht. In der lokalen Sitzung eines verknüpften Kontos (MX5) zeigt die Übersicht nur die Grundrechte und den Hinweis nach MX5 **Ergänzt am 23.12.2026 (#389):** Weiterer Grund ist «im Modul ausgesetzt» mit Datum und Ende (§8m VM12). | Offen |
| RU4 | Schule | Die Übersicht nennt die Schule der laufenden Sitzung (KONZEPT-ANMELDUNG OA9) und zeigt die Rollen für diese Schule. Sie liest das aus der Sitzung; gespeichert wird dafür nichts, GR6 bleibt unverändert. Rollen an anderen Schulen zeigt sie nicht | Offen |
| RU5 | Übrige Rollen des Moduls | Ausgegraut erscheinen nur Rollen des Moduls, die eine Schule an Personen vergeben kann, mit Bezeichnung und Kurzbeschreibung, und nur, wenn das Manifest sie ausdrücklich dafür kennzeichnet; ohne Kennzeichnung erscheint nichts. Gekennzeichnet wird mit dem freiwilligen Schlüssel `access.overview_roles`, einer Liste von Modulrollen (`spec/v1/module-manifest`, #386, EduKSX-Core #506). Der Core weist ein Manifest ab, das dort eine Rolle nennt, die nicht in `access.roles` steht, die Zugangsrolle, die Rolle der Notfallkonten, eine Rolle für Funktionen der Governance, eine Plattformrolle, eine Rolle mit Rechten nur für Dienste oder eine Rolle mit Rechten für Rechteverwaltung, Kontrolle, Sicherheitsprotokoll, Betrieb, Technik oder Datensicherung; im Modus der Plattform ist der Schlüssel unzulässig. Der Schlüssel ändert kein Recht und zählt darum nicht zum freigegebenen Stand der Rechte (§8k); er steuert nur die Anzeige. Ausgegraut erscheint eine gekennzeichnete Rolle nur, wenn sie in der Organisation vergeben werden kann (Zuordnung zu einer Funktion, lokal vergebbar oder im Modul vergebbar nach §8m, ergänzt am 23.12.2026, #403); Änderungen der Liste stehen in den Änderungshinweisen des Updates. Ein Modul ergänzt ihn erst, wenn Ident und Core ihn kennen, wie bei `access.access_role`. Ausgegraute Rollen und die Kontaktangabe nach RU6 sehen nur Mitarbeitende in einer Sitzung mit Organisation; Lernende, Eltern, Gäste, Externe, Notfallkonten und Sitzungen ohne Organisation sehen nur Eigenes. **Nie** gezeigt werden Rollen für Betrieb, Technik, Kontrolle, Rechteverwaltung und Datensicherung, Rollen für Funktionen der Governance (§8a), Plattformrollen, die Rolle der Notfallkonten (MX10), die Zugangsrolle (GR1), Rollen für Dienste und eigene Rollen einer Schule, ausser die Person hat sie selbst (dann nach RU2). Welche Rollen zur Auswahl gehören, bestimmt der Core aus dem Manifest, nicht das Modul von Hand | Offen |
| RU6 | Wer vergibt | Bei jeder ausgegrauten Rolle steht, welche **Stelle** sie vergibt, nie der Name einer Person. Mit Ident folgt die Rolle der Funktion der Person an der Schule: Die Rechteverwaltung der Schule trägt die Funktion in Ident ein, die Rolle im Modul ergibt sich daraus bei der nächsten Anmeldung. Ist die Rolle im Modul vergebbar (§8m, VM3), steht als Stelle zusätzlich die Verwaltung des Moduls an der Schule (ergänzt am 23.12.2026, #403). Ohne Ident vergibt die Rechteverwaltung im Modul. Die Schule kann eine Kontaktangabe der Stelle hinterlegen: eine geprüfte Funktionsadresse oder ein Link, kein freier Text und keine persönliche Adresse; sie liegt bei den Einstellungen der Organisation im Modul, ihre Änderung verlangt das Recht der Rechteverwaltung und steht im Sicherheitsprotokoll, und die Schule bestätigt, dass keine Person erkennbar ist | Offen |
| RU7 | Grenzen | Nie Namen oder Anzahl der Personen mit einer Rolle, nie Rollen anderer Personen. Ausser der Kontaktangabe nach RU6 entsteht kein neuer Datenbestand: Die Übersicht rechnet bei jedem Aufruf aus Sitzung, Manifest und freigegebenem Stand. Der Baustein nimmt keine Kennung von Konto, Organisation oder Rolle entgegen, liest nur aus der Sitzung, ist mengenbegrenzt und für Servicekonten gesperrt. Er zeigt keine technischen Schlüssel, Fingerabdrücke oder Versionen (FS4). Der gewöhnliche Aufruf steht nicht im Sicherheitsprotokoll, überschrittene Grenzen schon (GK9). Das Restrisiko bei einem übernommenen Konto gehört in die Folgenabschätzung des Moduls **Ergänzt am 23.12.2026 (#389):** Weitere Quelle ist das getrennte Feld von Ident für ausgesetzte Rollen der eigenen Person (§8m VM12). | Offen |
| RU8 | Antrag auf eine Rolle | Vorerst gibt es keinen Antrag im Modul: Rollen hängen an der Funktion, und mit Ident wird dort vergeben. Ein Antrag kommt später im Schulportal von Ident (KONZEPT-IDENT I17) mit eigenem Konzept und eigener Datenschutzprüfung. Die Bewerbung für fachliche Plattformrollen nach FP4 bleibt unberührt | Offen |

### 8m. Rollen im Modul vergeben, in Ident gespeichert (RO30, Grundsatz BESCHLOSSEN 23.12.2026 – #389; Ausgestaltung Offen)

**Anlass:** Frage von Projektverantwortliche:r: Kann die Zuweisung aus Ident kommen und trotzdem im Modul übersteuert
werden? Wer ein Modul für die Schule verwaltet, soll Rollen dieses Moduls dort vergeben, wo gearbeitet wird. Heute
vergibt Ident nur Funktionsrollen; die Rollen im Modul ergeben sich aus der Zuordnung (Core-Konzept R15). Eine einzelne
Modulrolle für eine einzelne Person gibt es mit Ident nicht, und lokal ergänzen schliessen MX2 und MX9 aus.

**Entscheid (Kachel vom 23.12.2026, «Im Modul, gespeichert in Ident»):** Vergeben, entziehen und aussetzen beginnt im
Modul; gespeichert wird in Ident. Ident bleibt das einzige Register für Organisationen, die es führt. MX2, MX3, MX4 und
MX9 gelten unverändert: Auch eine so vergebene Rolle wirkt nur, weil sie im geprüften Token von Ident steht. Ein
zweites Register im Modul (lokal ergänzte Rollen in einer Sitzung über Ident) bleibt ausgeschlossen. Weitreichende
Rechte brauchen immer eine zweite Person.

**Was sich an früheren Festlegungen ändert:** MX12 und KONZEPT-IDENT VS1 sagten, das Modul zeige nur die eigenen Rollen
der Sitzung und verweise sonst auf Ident. Neu fragt die Seite der Vergabe Ident im Durchlauf nach den Rollen des
eigenen Moduls für Konten, die das Modul nennt (VM8); gespeichert wird weiterhin nichts. Das ist enger als der in §8c
verworfene Auszug aller Zuweisungen im Modul.

Geprüft durch den `privacy-reviewer` am 23.12.2026: «unbedenklich mit Auflagen»; die zwölf Auflagen sind eingearbeitet
(VM2 bis VM17). Punkte, die über die Kachel hinausgehen, tragen den Vermerk ZU PRÜFEN.

| Nr. | Punkt | Festlegung | Status |
| --- | --- | --- | --- |
| VM1 | Geltung | Für Organisationen, die Ident führt, in einer Sitzung über Ident. Ohne Ident und in Organisationen, die Ident nicht führt, vergibt die Rechteverwaltung im Modul lokal wie bisher (Core-Konzept, §8h MX8). Aus einer lokalen Sitzung (auch Notfallkonto) entsteht nie eine Zuweisung in Ident. Plattformrollen bleiben bei E41 und bei der leichten Stufe (§8b FP3) | Offen |
| VM2 | Neue Art der Zuweisung in Ident | Ident führt neben den Zuweisungen von Funktionsrollen eine **Modulzuweisung**: genau eine Modulrolle, genau ein Modul, genau eine Organisation, eine Person, mit Beginn, Ende, vergebender Person und Herkunft «im Modul vergeben». Sie gibt nie eine Funktionsrolle und wirkt in keinem anderen Modul. Im Token steht sie wie jede andere Zuweisung, erkennbar an ihrer Herkunft. Für OA4, GR5 und den Bestandsabgleich zählt sie als Zuweisung zum Modul; die Antwort des Abgleichs bleibt bei der Feldliste BA3. Die Form im Token steht in VM20 (#391) | Offen |
| VM3 | Welche Rollen | Nur Modulrollen, die das Manifest ausdrücklich als «im Modul vergebbar» kennzeichnet **und** die die Schule dafür je Rolle freigegeben hat (mit zweiter Person, nie allein durch Personen mit dem Recht nach VM4); die Schule kann jede Rolle weglassen. Ausgeschlossen sind dieselben Rollen wie in §8l RU5: die Zugangsrolle, die Rolle der Notfallkonten, Rollen für Funktionen der Governance, Plattformrollen, Rollen mit Rechten nur für Dienste und Rollen mit Rechten für Rechteverwaltung, Kontrolle, Sicherheitsprotokoll, Betrieb, Technik oder Datensicherung. Massgebend sind die Rechte der Rolle im freigegebenen Stand der Schule (§8k), nicht nur das Manifest. Rollen mit `sensitive` oder mit Rechten auf geschützte Feldgruppen (§5, MX20, GR10) sind ausgeschlossen, bis ein eigener Entscheid vorliegt (ZU PRÜFEN). Die Kennzeichnung zählt zum freigegebenen Stand. Gewinnt eine vergebbare Rolle später ein Recht mit `privileged`, `elevated` oder Freigabe, ruhen die ohne zweite Person vergebenen Modulzuweisungen bis zur Bestätigung (wie FS9, Nachtrag b). Schlüssel im Manifest und Freigabe der Schule stehen in VM18 und VM19 (#391); ohne beide ist keine Rolle im Modul vergebbar | Offen |
| VM4 | Wer vergibt | Vergeben, entziehen und aussetzen ist ein eigenes, benanntes Recht je Modul in der Vorlage `access.*` (Core-Konzept E27): `privileged`, nicht vererbbar, nicht delegierbar, nur für Personen und für die ganze Organisation; nie für Gast, Servicekonto, Stellvertretung, Plattformrolle oder Notfallkonto und nie zusammen mit einem Leserecht auf das Sicherheitsprotokoll (wie FP3, E88). Die Person hat es aus Ident über ihre Funktion; es entsteht nie aus einer Modulzuweisung. Die Zuordnung des Rechts zu einer Funktionsrolle ist ein Antrag mit zweiter Person (R15); ab Werk trägt es keine Funktionsrolle (ob `org_admin` es ab Werk erhält, ist ZU PRÜFEN). Nie an die eigene Person (R6, E36). Wer das Recht für ein Modul hat, erhält Modulrollen dieses Moduls nur über die Rechteverwaltung der Schule im Schulportal. Vergeben wird nur für die Organisation der laufenden Sitzung und nur an Personen, die ein Konto im Modul haben und der Organisation in Ident angehören; Ident prüft die Personengruppe nach GR2, Lernende und Erziehungsberechtigte sind ausgeschlossen, solange §7 gilt | Offen |
| VM5 | Zweite Person | Hat die Rolle ein Recht mit `privileged`, `elevated` oder Freigabe, ist die Vergabe ein Antrag. Ihn bestätigt eine genehmigende Stelle nach E26, nicht die Verwaltung des Moduls unter sich: eine Person, die weder begünstigt ist noch in den letzten 12 Monaten von der antragstellenden Person eine Modulzuweisung erhalten hat. Ohne zweite Person bleibt der Antrag offen. Die Wartefrist nach MX22 und die Prüfung auf zwei Konten derselben Person (HI4) gelten. Für alle anderen Rollen genügt eine Person | Offen |
| VM6 | Befristung und Überprüfung | Jede Modulzuweisung ist befristet, höchstens 12 Monate (ZU PRÜFEN, #22); verlängern heisst neu vergeben. Sie steht in der Überprüfung der Schule (KONZEPT-IDENT VS9), die nie die Person durchführt, die vergeben hat (wie E88). Sie endet von selbst, wenn die Person der Organisation in Ident nicht mehr angehört, wenn das Modul für die Organisation endet oder wenn die Rolle Kennzeichnung oder Freigabe nach VM3 verliert. Der Ablauf einer Modulzuweisung allein löst nie Sperre oder Löschung eines Kontos aus, solange eine andere Zuweisung zum Modul besteht; sonst gelten GR8, GR11 und der Bestandsabgleich wie für jede Zuweisung | Offen |
| VM7 | Ident prüft und bestätigt selbst | Das Modul stösst an; Ident entscheidet. Jeden schreibenden Schritt (vergeben, entziehen, aussetzen, aufheben, Antrag, Bestätigung) bestätigt die handelnde Person auf einer Seite von Ident mit dem Beleg nach KONZEPT-IDENT VS4 und VS5 (Passkey, höchstens 10 Minuten alt), nie mit einem aufbewahrten Token (MX14 c). Das Dienst-Token des Moduls allein genügt nie; so kann ein übernommenes Modul weder im Namen einer Person vergeben noch die zweite Person liefern. Ident prüft aus dem eigenen Bestand: Modul und Organisation der Anwendung (KONZEPT-ANMELDUNG §4b), Recht und Sperrstand der handelnden Person, Freigabe der Rolle nach VM3, Zugehörigkeit und Personengruppe der begünstigten Person, Unvereinbarkeiten und Mindestbesetzung (§8a, §8d). Fehlt eine Antwort oder ist sie unklar, entsteht nichts (fail-closed). Ob für nicht weitreichende Rollen ein frischer zweiter Faktor statt des Passkeys genügt, ist ZU PRÜFEN | Offen |
| VM8 | Kein Auszug im Modul | MX12 und RO15 gelten weiter: Das Modul speichert keine Zuweisungen aus Ident. Für die Seite der Vergabe fragt es Ident im Namen der angemeldeten Person mit dem Recht nach VM4 und nur zu Kennungen, die es selbst mitschickt. Ident liefert je Konto die Modulrollen des eigenen Moduls in der Organisation der Sitzung mit Herkunft (Funktion oder Modulzuweisung, ohne die Funktionsrolle), Beginn, Ende und Zustand. Nie: Funktionsrollen, Zuweisungen anderer Module, andere Organisationen, Angaben zur Anmeldung. Das Modul speichert, puffert, protokolliert und exportiert nichts davon; der Abruf ist mengenbegrenzt und steht im Protokoll von Ident. In Modulen, die die Schule beim Konto nicht führen (GR6, BA17; heute das Glossary), ist die Vergabe im Modul erst nach eigenem Entscheid zulässig, weil das Modul sonst die Schule je Konto ableiten könnte (ZU PRÜFEN) | Offen |
| VM9 | Entziehen | Eine Modulzuweisung entzieht jede Person mit dem Recht nach VM4 und die Rechteverwaltung der Schule, allein, sofort wirksam über den Sperrstand (§8k). Rollen aus einer Funktion entzieht das Modul nie; dafür gibt es das Aussetzen (VM10) und den Weg über die Rechteverwaltung der Schule | Offen |
| VM10 | Aussetzen | Eine Person mit dem Recht nach VM4 kann eine einzelne Modulrolle einer anderen Person für das eigene Modul und die eigene Organisation aussetzen, gleich ob die Rolle aus einer Funktion oder aus einer Modulzuweisung stammt; stammt sie aus beiden, wirkt die Aussetzung auf beide. Die Aussetzung liegt in Ident: Das Token führt die Rolle nicht mehr, der Sperrstand wirkt sofort. Sie gilt als Sperre einer Zuweisung, nicht als frei konfigurierbares Verbot (Core-Konzept R2 Satz 2; das Core-Konzept wird nachgeführt). Pflicht sind ein Ende und ein Grund aus der abschliessenden Liste: «Aufgabe ruht vorübergehend», «längere Abwesenheit», «Zuständigkeit wird geklärt», «auf Wunsch der Person». Die Gründe nennen weder Gesundheit noch Verdacht, Disziplin oder Leistung; freien Text gibt es nicht. Allein setzt eine Person höchstens 30 Tage aus (ZU PRÜFEN, #22). Jede weitere Aussetzung derselben Rolle derselben Person innert 12 Monaten und jede längere bestätigt die Rechteverwaltung der Schule, höchstens 90 Tage. Je handelnde Person und Tag gilt eine Höchstzahl mit Meldung. Nach dem Ende wirkt die Rolle von selbst wieder | Offen |
| VM11 | Grenzen des Aussetzens | Nicht aussetzbar sind: (a) alle nach VM3 ausgeschlossenen Rollen, auch die Zugangsrolle (dafür gilt die Sperre des Kontos); (b) jede Rolle, deren Rechte im freigegebenen Stand der Schule eine Freigabe, das Bestätigen als zweite Person, `restrict_processing`, einen Notfallzugriff oder eine Mindestbesetzung tragen; (c) Rollen von Personen mit dem Recht nach VM4; (d) Rollen einer Person, die an einem offenen Antrag, einer laufenden Überprüfung oder einer Sichtung der handelnden Person beteiligt ist; (e) die eigene Rolle. Eine ausgesetzte Rolle zählt für Unvereinbarkeiten und Karenzen weiter und setzt `valid_from` (MX22) nicht neu. Für OA4 und den Bestandsabgleich zählt sie weiter als Zuweisung zum Modul (Zustand `active`): Aussetzen löst nie Ruhen, Sperre oder Löschung des Kontos nach GR8, GR11, BA6 oder BA10 aus, und die Person kann sich weiter anmelden und die Anzeige nach VM12 sehen. Aufheben kann jede andere Person mit dem Recht nach VM4 und die Rechteverwaltung der Schule, nie die betroffene Person | Offen |
| VM12 | Transparenz für die betroffene Person | Vergabe, Entzug, Aussetzen und Aufheben erfährt die Person spätestens mit dem Wirksamwerden in einer Mitteilung ohne freien Text, mit der Stelle für Einwände. Ident versendet sie über den Mailweg nach KONZEPT-IDENT EL12, erst wenn dieser geklärt ist; ein Modul speichert dafür keine Adresse (GR6). In der Rechteübersicht (§8l) steht eine Modulzuweisung bei den eigenen Rollen mit Herkunft «im Modul vergeben» und Gültigkeit. Eine ausgesetzte Rolle steht im getrennten Block der nicht wirksamen Rollen mit «im Modul ausgesetzt», Datum und Ende, ohne Grund und ohne Namen der handelnden Person, dazu die Stelle nach RU6. Dafür liefert Ident die ausgesetzten Rollen der eigenen Person in einem getrennten Feld, das nie als Rolle gelesen wird (nur Rolle, Datum, Ende); für Rechte gilt MX2 unverändert. Ob vor einer Aussetzung eine Anhörung nötig ist, ist ZU PRÜFEN | Offen |
| VM13 | Meldung und Sichtung | Vergabe, Entzug, Aussetzen und Aufheben meldet Ident der Rechteverwaltung der Schule; im Schulportal (KONZEPT-IDENT I17) stehen Modulzuweisungen und Aussetzungen neben den Funktionsrollen und lassen sich dort beenden. Gesichtet wird innert 30 Tagen von einer Person, die weder gehandelt hat noch das Recht nach VM4 für dieses Modul trägt, sonst von Informationssicherheit oder Datenschutz der Schule; die Sichtung steht im Protokoll von Ident. Ohne Sichtung sind im Modul keine weiteren Vergaben und Aussetzungen möglich. Benachrichtigungen nennen nur die Anzahl, nie Namen (wie HI5) | Offen |
| VM14 | Protokoll, Aufbewahrung, Auskunft | Massgebend ist das Sicherheitsprotokoll von Ident: handelndes Konto, betroffenes Konto, Modul, Organisation, Rolle, Art, Ergebnis, Grund aus der Liste, auch der abgewiesene Versuch. Entscheide 5 Jahre, abgewiesene Versuche 1 Jahr (VS11); die Frist für den Grund einer Aussetzung ist ZU PRÜFEN (#22). Das Modul protokolliert nur handelndes Konto, Art, Ergebnis und die Referenz des Eintrags in Ident, nicht betroffenes Konto und Rolle; die Quelle nach MX16 bleibt «Ident». Beendete Modulzuweisungen, Aussetzungen und erledigte oder verfallene Anträge werden 30 Tage nach ihrem Ende aus dem Bestand gelöscht und bleiben nur im Protokoll. Die Angabe der vergebenden Person wird mit der Löschung ihres Kontos anonymisiert. Die Auskunft gibt die Schule; sie nennt Grund und Zeitraum, nie die Kennung der handelnden oder bestätigenden Person | Offen |
| VM15 | Verhältnis zum Schulportal | Das Schulportal bleibt der Ort für Zugehörigkeiten, Funktionsrollen, Zuordnung und Überprüfung (VS1 bis VS9). Die Vergabe im Modul ist ein zweiter Zugang zum selben Register, begrenzt auf die Rollen des einen Moduls und nicht schwächer geschützt als das Portal (VM7). Die Bildschirme im Modul kommen aus dem gemeinsamen Baustein der Rechteverwaltung (Core-Konzept E55). Der Antrag der Person auf eine Rolle (RU8) bleibt ein späteres, eigenes Konzept | Offen |
| VM16 | Voraussetzungen | Einschaltbar je Schule und je Modul, ab Werk aus. Vor dem Einschalten: Aufgabe und Rechtsgrundlage der Schule benannt (ZU PRÜFEN, #22), Folgenabschätzung und Verzeichnis von Ident und des Moduls nachgeführt, Datenschutzhinweis der Schule ergänzt, Mitarbeitende informiert, Vertrag mit der Schule geprüft; ob eine Vorabkontrolle nötig ist, ist ZU PRÜFEN (wie VS16) | Offen |
| VM17 | Seite im Core | Die Seite der Vergabe liegt im selben Bereich wie die übrigen Seiten der Rechteverwaltung. Der Einstieg je Aufgabe und die Seite für die leichte Stufe der Plattformrollen (EduKSX-Core #507) sind davon unabhängig und brauchen diesen Abschnitt nicht; der Einstieg nimmt die Seite der Vergabe später auf | Offen |
| VM18 | Schlüssel im Manifest (#391) | Gekennzeichnet wird mit dem freiwilligen Schlüssel `access.assignable_roles`, einer Liste von Modulrollen ([`spec/v1/module-manifest`](../spec/v1/module-manifest.schema.json)). Core und Ident weisen ein Manifest ab, das dort eine Rolle nennt, die nicht in `access.roles` steht oder die VM3 ausschliesst; im Modus der Plattform ist der Schlüssel unzulässig. Eine Rolle darf zugleich in `access.overview_roles` stehen. Anders als jener Schlüssel zählt dieser zum freigegebenen Stand: Nimmt eine neue Fassung eine Rolle in die Liste auf, wirkt das erst nach der Freigabe der Schule (VM19); fällt eine Rolle heraus, wirkt das sofort (VM6). Änderungen der Liste stehen in den Änderungshinweisen eines Updates. Module ergänzen den Schlüssel erst, wenn Ident und Core ihn kennen | Offen |
| VM19 | Freigabe der Schule (#391) | Der freigegebene Stand (§8k FS1, [`spec/v2/access-state`](../spec/v2/access-state.schema.json)) führt im Feld `released.assignable_roles` die Modulrollen, die die Schule für die Vergabe im Modul freigegeben hat: nur Schlüssel von Rollen, keine Personendaten, nur im Kontext der Organisation. Fehlt das Feld oder ist es leer, ist nichts vergebbar. Vergebbar ist eine Rolle nur, wenn sie im Manifest des laufenden Moduls gekennzeichnet ist **und** in diesem Feld steht; Ident prüft das bei jeder Anfrage selbst (VM7), der Core nutzt das Feld nur für die Anzeige der Seite. Jede Rolle der Liste steht auch in `released.roles`; Freigabe und Widerruf ändern die `configuration_version` (FS3). Für Module, die die Schule beim Konto nicht führen, bleibt VM8 offen | Offen |
| VM20 | Modulzuweisung im Token (#391) | Ein Eintrag in `eduksx_roles` trägt neu das freiwillige Feld `origin` ([`spec/v2/oidc-claims`](../spec/v2/oidc-claims.schema.json)): `function` (Vorgabe, wenn es fehlt) oder `module`. Eine Modulzuweisung hat `origin` = `module`, keine `source_role`, `inherited` = `false`, ist nie delegiert und trägt immer `valid_until` (VM6). Der Geltungsbereich wird bei der Vergabe gewählt wie bei einer Funktionsrolle (Core-Konzept E29), nur aus den Typen, die die Rechte der Rolle zulassen (**ZU PRÜFEN**: Damit wählt die Verwaltung des Moduls Klassen- oder Standortbereiche selbst; das geht über die Kachel hinaus). Ein Gast trägt nie eine Modulzuweisung. Für alle übrigen Einträge bleibt `source_role` Pflicht. Weil ein Modul mit älterem Core einen Eintrag ohne `source_role` abweist, stellt Ident Modulzuweisungen nur für Module aus, deren freigegebenes Manifest `access.assignable_roles` führt, auch als leere Liste; mit dem Schlüssel zeigt ein Modul an, dass sein Core die neuen Felder kennt (**ZU PRÜFEN**, ob das als Signal genügt, auch wenn ein Modul auf einen älteren Core zurückgeht). Der Core behandelt einen solchen Eintrag bei Rechten wie jeden anderen (freigegebener Stand, Sperrstand); nicht vererbbare Rechte gelten, weil die Rolle direkt zugewiesen ist | Offen |
| VM21 | Ausgesetzte Rollen im Token (#391) | `eduksx_roles.suspended` führt die im Modul ausgesetzten Rollen der eigenen Person für das empfangende Modul: je Eintrag nur Rolle, Beginn und Ende als Tag. Kein Grund, keine handelnde Person, keine Zuweisungs-ID. Das Feld dient allein der Anzeige nach VM12; der Core liest daraus nie ein Recht (MX2) und reicht es nur an den Baustein der Rechteübersicht weiter. Das Modul speichert es nicht über die Sitzung hinaus, protokolliert, exportiert und wertet es nicht aus und zeigt es nur der eigenen Person (RU7). Nur bei Personen, nie bei Gast oder Dienst, und nur im Token der Anmeldung, nie in einem weitergereichten. Ident führt nur laufende Aussetzungen und eine Rolle nie zugleich als Eintrag und als ausgesetzt; steht eine Rolle doch in beiden, zeigt der Core sie nicht als ausgesetzt und meldet den Widerspruch ohne Personenbezug. Ident stellt das Feld nur für Module aus, die den Schlüssel nach VM18 führen (Signal wie in VM20); darum ist das Aussetzen nur in solchen Modulen möglich. Dass ein Modul so erfährt, bis wann eine Rolle ruht, erlaubt Rückschlüsse auf Abwesenheiten und gehört in die Folgenabschätzung von Ident und des Moduls (VM16). Die Antwort des Bestandsabgleichs bleibt unverändert (BA3): Eine ausgesetzte Rolle und eine Modulzuweisung zählen dort als Zuweisung zum Modul (VM2, VM11), ohne neues Feld | Offen |

**Bedienung:** Die Seite im Modul zeigt je Person des Moduls die wirksamen Rollen mit Herkunft, bietet «Rolle geben»,
«entziehen» (nur Modulzuweisungen) und «aussetzen» an und sagt bei Rollen aus einer Funktion, dass die
Rechteverwaltung der Schule sie ändert. Zum Bestätigen führt sie kurz zu Ident und zurück. Eine abgewiesene Anfrage
nennt den Ausweg, nie den technischen Grund.

**Restrisiken:** Die Verwaltung eines Moduls erhält Einfluss auf Rechte, die bisher nur die Rechteverwaltung der Schule
vergab; VM3, VM5, VM7 und VM13 begrenzen das. Aussetzen ist eine Massnahme gegen einzelne Mitarbeitende und kann als
Druckmittel missbraucht werden; Befristung, neutrale Gründe, Mitteilung an die Person und Sichtung durch eine andere
Stelle mindern es. Beides gehört in die Folgenabschätzung von Ident und des Moduls.

| Wo | Was | Status |
| --- | --- | --- |
| EduKSX-Architektur | Schlüssel im Manifest für «im Modul vergebbar» (VM3), Form von Modulzuweisung und ausgesetzten Rollen in Token und freigegebenem Stand (VM2, VM12): VM18 bis VM21, #391 | Im Test |
| EduKSX-Ident | Modulzuweisung und Aussetzung als Bestand, Seite zum Bestätigen, Schnittstelle für Module, Prüfungen nach VM7, Meldung, Sichtung und Anzeige im Schulportal | Offen |
| EduKSX-Core | Recht nach VM4 in der Vorlage, Seite der Vergabe im Baustein der Rechteverwaltung, Herkunft und ausgesetzte Rollen in der Rechteübersicht, Core-Konzept R2 nachführen | Offen |
| EduKSX-UI | Darstellung «im Modul vergeben» und «im Modul ausgesetzt» in der Rechteübersicht, Seite der Vergabe | Offen |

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
| RO11 | Halt im Betrieb mit Ident: wo liegen Recht, Person und Ablauf | Ablauf im Core, Recht und Person aus Ident / Ablauf zentral in Ident / jedes Modul selbst | Ablauf im Core beim Protokoll des Moduls, Ident vergibt das Recht, liefert die Kennung der Person und meldet die Mindestbesetzung; Halt auf dem Protokoll von Ident durch den Plattformbetrieb mit zweiter Betreiberperson (§8a, HI1–HI12) | BESCHLOSSEN 18.12.2026 (EduKSX-Ident #93), mit HI6 (nur das Schulpräsidium; ZU PRÜFEN #22) und HI11; Umsetzung offen |
| RO12 | Rechte, die jedes angemeldete Konto hat | Recht des Moduls mit Leitplanken / Kontext `account` im Core / jetzt Modul, später Core | Recht des Moduls ausserhalb des Manifests, eng begrenzt und ausgewiesen (§8b, GK1–GK10) | BESCHLOSSEN 18.12.2026 (#262, Anlass EduKSX-Glossary #682); Ausgestaltung **Im Test** |
| RO13 | Vergabe fachlicher Plattformrollen (Moderation, Redaktion im Glossary) | E41 ohne Abstriche / leichte Stufe nur ohne Aussenwirkung / leichte Stufe für alle fachlichen Rollen | leichte Stufe nur für Rollen ohne unmittelbare Aussenwirkung; eine Person der Rechteverwaltung vergibt, höchstens 12 Monate, jährliche Überprüfung (§8b, FP1–FP10) | BESCHLOSSEN 18.12.2026 (#262); ändert die Vergabe nach Core-Konzept E41 und E82 für gekennzeichnete Rollen; Ausgestaltung **Im Test** |
| RO14 | Selbst gegründete Organisation | geregelte Ausnahme / Gründung mit Bestätigung / nur der Plattformbetrieb | gründende Person wird erste Admin der leeren Organisation, ohne Aufnahme fremder Konten (§8b, SG1–SG8) | BESCHLOSSEN 18.12.2026 (#262); SG8 ZU PRÜFEN; Ausgestaltung **Im Test** |
| RO15 | Aufheben der eingeschränkten Bearbeitung im Betrieb mit Ident: wer gilt als Schulpräsidium, wer stellt fest, dass eine zweite Person fehlt | Ident beantwortet dem Modul eine enge Frage zur Besetzung / kein Weg über das Schulpräsidium, die Schule bestimmt eine zweite Person / Erklärung des Schulpräsidiums ohne Prüfung / Auszug aller Zuweisungen im Modul | Ablauf im Core beim Modul, Schulpräsidium aus dem Token, Besetzung als Stufe (keine, eine, mehrere) und Entzug der letzten 30 Tage aus Ident, ohne Kennungen (§8c, EA1–EA10) | BESCHLOSSEN 18.12.2026 (Kachel, EduKSX-Core #330); ZU PRÜFEN (#22, Frage 20); Umsetzung offen |
| RO16 | Sicherheitsprotokoll der Plattform (Einträge ohne Organisation) lesen: Recht, Rolle, Trennung vom Plattformbetrieb | eine Rolle mit drei festen Rechten / zwei Rollen ab Werk / Recht des Moduls | eine Plattformrolle «Informationssicherheit der Plattform» mit festen Rechten für Liste, Auskunft und Export; nie zusammen mit der Betriebsrolle; ohne dritte Person nur Auskunft zu zweit (§8d, PP1–PP12) | BESCHLOSSEN 18.12.2026 (Kacheln, EduKSX-Core #333); ZU PRÜFEN (#22, Frage 21); Umsetzung offen |
| RO17 | Zugang zur Administration | Recht im Manifest, Name bleibt / anderer Präfix / abgeleiteter Zugang | Recht `administration.access` im Manifest; Ressource und Funktionsbereich sind getrennte Namensräume (§8e) | BESCHLOSSEN 18.12.2026 (#132) und 20.12.2026 (#232 Punkt 7) |
| RO18 | Technik und Rechteverwaltung in einer Modulrolle | erlaubt, Core prüft / getrennte Rollen / erlaubt ohne Prüfung | erlaubt; nie zusammen mit Fachrechten, der Core prüft das Manifest (§8e) | BESCHLOSSEN 20.12.2026 (#232 Punkt 3); Umsetzung offen (EduKSX-Core #389) |
| RO19 | Aufgaben an Mitgliedschaft oder Recht | Recht im Manifest / Mitgliedschaft | Recht im Manifest (§8e) | BESCHLOSSEN 20.12.2026 (#232 Punkt 4); Umsetzung offen (EduKSX-Glossary #765) |
| RO20 | Frist des Sicherheitsprotokolls je Modul | je Kategorie nach E40 / eigene Höchstfrist / Mittelweg ab Ende der Zuweisung | je Kategorie nach E40 und DB B9 in allen Modulen (§8e) | BESCHLOSSEN 20.12.2026 (#232 Punkt 1); ZU PRÜFEN (#22) |
| RO21 | Zugang ohne Konto: Kanäle und Codes | E70 und E71 unverändert / Zugangscode nur mit Einmalcode / nur Einmalcodes | gleicher Kanal auf Anforderung bleibt (E70); Zugangscode aus dem Brief nur zusammen mit einem Einmalcode je Sitzung (§8e) | BESCHLOSSEN 20.12.2026 (#233); Umsetzung offen (EduKSX-Core #391) |
| RO22 | Kontolöschung, Einstufung von `pupil` und `relation`, Zugang für Lernende | je Punkt wie empfohlen / strenger | nicht rückführbare Referenz nach der Löschung; dauerhaft besonders schützenswert; Lernende vorerst ohne eigenen Zugang (§8e) | BESCHLOSSEN 18.12.2026 (#235, aus EduKSX-Core #176); ZU PRÜFEN (#22) |
| RO23 | Erlaubte Zugriffe mit fachlichen Plattformrechten im Protokoll | je Stunde zusammenfassen, alle fachlichen Rechte / nur Rechte der Moderation / nicht protokollieren / unverändert einzeln | je Stunde zusammenfassen, alle fachlichen Plattformrechte (§8f) | BESCHLOSSEN 22.12.2026 (#321); Umsetzung EduKSX-Core #379 |
| RO24 | Anmeldungen über Ident und Halt der Schule | Schule eintragen, Rest ohne Halt / Einträge ohne Organisation ebenfalls anhalten / unverändert bei der Plattform | mit bekannter Organisation im Protokoll der Schule und vom Halt erfasst; ohne bekannte Organisation bei der Plattform, ohne Halt (§8g, AI1–AI9) | BESCHLOSSEN 22.12.2026 (#322, EduKSX-Core #428), AI7 bis AI9 am selben Tag; ZU PRÜFEN (#22); Umsetzung von AI7 bis AI9 offen |
| RO25 | Lokale Zuweisungen neben Zuweisungen aus Ident (Modus `mixed`, Notfallkonten, Übergang) | eine Quelle je Sitzung / beide vereinigen / lokale Rollen enden mit Ident (P6 unverändert) | eine Quelle je Sitzung, verknüpfte Konten lokal nur mit Grundrechten, lokale Zuweisungen ruhen (§8h, MX1–MX20) | MX2, MX5, MX6 BESCHLOSSEN 22.12.2026 (Kachel, EduKSX-Glossary #185); MX8 und MX9 BESCHLOSSEN 22.12.2026 (Kacheln, MX-O1, MX-O2); übrige Punkte mit dem Merge freigegeben (#325); ZU PRÜFEN (#22) |
| RO26 | Dienste mit Token von Ident | Scopes statt Rollen, 90 Tage im Plattformkontext / Modulrollen wie bisher, halbjährliche Überprüfung / beides zulassen | Scopes statt Rollen, leeres `modules`, Befristung statt Überprüfung im Plattformkontext (§8i, DT1–DT8) | BESCHLOSSEN 22.12.2026 (Kachel, #330, EduKSX-Ident #132); Core-Konzept nachzuführen |
| RO27 | Konto im Modul bei der ersten Anmeldung über Ident | nur mit einer Rolle im Modul / alle mit einer Rolle ihrer Schule / alle mit einem Konto bei Ident | alle Mitarbeitenden mit einer Funktionsrolle ihrer Schule, über eine Zugangsrolle ohne Rechte; Lernende nie (§8j, GR1–GR10) | BESCHLOSSEN 23.12.2026 (Kacheln, EduKSX-Glossary #185, #186); Ausgestaltung **Im Test** |
| RO28 | Neues Recht innerhalb einer Modulrolle bei Rollen aus Ident | nur Fingerabdruck des Manifests / Rechte im Token / eigener Endpunkt / freigegebener Stand im Abgleich | Ident liefert den freigegebenen Stand je Modulrolle im Sperr- und Sicherheitsversionsstand, der Core lässt nur freigegebene, unveränderte Rechte gelten (§8k, FS1–FS11) | BESCHLOSSEN 23.12.2026 (Kachel, #359); Ausgestaltung **Im Test** |
| RO29 | Rechteübersicht der Person | nur eigene Rollen / dazu von der Schule vergebbare Rollen ausgegraut / alle Rollen ausgegraut; Antrag im Modul / später im Schulportal / keiner | eigene Rollen mit Herkunft, Gültigkeit und ruhenden Rollen; ausgegraut nur Rollen, die eine Schule an Personen vergibt; Stelle statt Name; Antrag später im Schulportal (§8l, RU1–RU8) | BESCHLOSSEN 23.12.2026 (Kachel, #384); Ausgestaltung **Offen** |
| RO30 | Rollen aus Ident im Modul übersteuern | im Modul vergeben, in Ident gespeichert, dazu aussetzen / nur aussetzen im Modul / lokal ergänzen, eng begrenzt | Vergeben, entziehen und aussetzen im Modul, gespeichert in Ident; ein Register, MX2 und MX9 unverändert; nur freigegebene Rollen, die eine Schule vergeben darf, weitreichende Rechte mit zweiter Person (§8m, VM1–VM21) | Grundsatz BESCHLOSSEN 23.12.2026 (Kachel, #389); Ausgestaltung **Offen** |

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
- 18.12.2026: RO11 – Abgrenzung von Ident und Core beim Halt im Betrieb mit Ident: Ablauf im Core, Recht und Person aus Ident (§8a, EduKSX-Ident #93).
- 18.12.2026: HI11 verweist auf die Klausel zum Halt im Vertrag über das Bearbeiten im Auftrag (#265).
- 18.12.2026: RO12 bis RO14 – Grundrechte des Kontos als Recht des Moduls mit Leitplanken, leichte Stufe der Vergabe für fachliche Plattformrollen ohne Aussenwirkung, selbst gegründete Organisation als geregelte Ausnahme (§8b, #262).
- 18.12.2026: RO15 – Aufheben der eingeschränkten Bearbeitung im Betrieb mit Ident: Schulpräsidium aus dem Token, Besetzung als Stufe aus Ident (§8c, EduKSX-Core #330).
- 18.12.2026: RO16 – Sicherheitsprotokoll der Plattform lesen: feste Rechte, eigene Plattformrolle, Trennung vom Plattformbetrieb (§8d, EduKSX-Core #333).
- 20.12.2026: RO17 bis RO22 – Recht `administration.access`, Technik und Rechteverwaltung in einer Rolle, Aufgaben an Rechten, Fristen des Sicherheitsprotokolls, Zugang ohne Konto, Entscheide aus der Folgenabschätzung (§8e, #229, #232, #233, #235).
- 22.12.2026: RO23 – gleiche erlaubte Zugriffe mit fachlichen Plattformrechten je Stunde zusammenfassen (§8f, #321, EduKSX-Core #379).
- 22.12.2026: RO24 – Anmeldungen über Ident mit bekannter Organisation gehören zum Protokoll der Schule und fallen unter ihren Halt (§8g, §8a, §8d, #322, EduKSX-Core #428).
- 22.12.2026: RO25 – lokale Zuweisungen und Zuweisungen aus Ident nebeneinander: eine Quelle je Sitzung, Ruhen, Notfallkonten, Sperrstand je Quelle; P6 eingegrenzt (§8h, §8, #325, EduKSX-Core #442).
- 22.12.2026: SG8 entschieden (Kachel, #325): Selbstgründung bleibt mit Ident; die Organisation bleibt lokal bis zur Zuordnung von Hand (§8b, §8h).
- 22.12.2026: MX19 und MX20 (Kachel, #329): Prüfung vor der Zuordnung einer Organisation ohne Ausnahme zu MX9; Rollen mit Daten von Lernenden über `administration.pupils` (§8h).
- 22.12.2026: RO26 – Dienste mit Token von Ident: Scopes statt Rollen, leeres `modules`, 90 Tage Befristung statt Überprüfung im Plattformkontext (§8i, `spec/v2/oidc-claims`, #330, EduKSX-Ident #132).
- 23.12.2026: RO27 – Zugangsrolle eines Moduls: Mitarbeitende mit einer Funktionsrolle ihrer Schule erhalten bei der ersten Anmeldung über Ident ein Konto mit Grundrechten; Lernende nie (§8j, Kachel, EduKSX-Glossary #185, #186).
- 23.12.2026: AI10, MX21 und MX22 (Kacheln, #356, #357): Organisation beim Lösen und Freigeben nur, wo sie eindeutig ist; keine neuen Meldungen von Ident ohne eingetragene Adresse; Wartefrist der zweiten Person ab `valid_from` im Token.
- 23.12.2026: RO28 – freigegebener Stand der Rechte bei Rollen aus Ident: Ident liefert ihn im Abgleich, der Core lässt nur freigegebene, unveränderte Rechte gelten (§8k, FS1–FS11, Kachel, #359, EduKSX-Core #468).
- 23.12.2026: RO29 – Rechteübersicht der Person in jedem Modul (§8l, RU1–RU8, Kachel, #384).
- 23.12.2026: GR1 präzisiert (Zugangsrolle nur mit ausdrücklicher Kennzeichnung, #361); GR6 und GR8 ergänzt (Name und Adresse erst nach dem Hinweis, #362; Bestandsabgleich je Konto ohne Organisation, #363).
- 23.12.2026: MX22 präzisiert (Kachel, #366): Eine Sperre des Kontos setzt `valid_from` nicht neu; die spätere Zuordnung einer Modulrolle zu einer Funktionsrolle löst keine neue Wartefrist aus.
- 23.12.2026: FS9 ergänzt (Kachel, #369): Neue Plattformrechte aus einer Fassung des Manifests genehmigt eine zweite Person des Plattformbetriebs.
