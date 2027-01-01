# Prüfauftrag: Row-Level Security in PostgreSQL (#13)

Stand: 28.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN 28.12.2026 (Kachel)**, #34 – der Prototyp
ist gelaufen (§3.1). Seine Werkzeuge liegen in [`poc/rls/`](../poc/rls/README.md), nur für die lokale Probe und ohne Code eines Moduls.

Betrifft [DB-Standard B1 Regel 4, B5 und DB-E5](KONZEPT-DB-GUIDELINE.md).

## 1. Frage

Wird Row-Level Security (RLS) als **zweite Schicht** der Mandantentrennung in zentralen Diensten Pflicht – zusätzlich
zum globalen Scope im Modell (B1 Regel 1)? Zu klären sind Laravel, der Verbindungspool (PgBouncer im
Transaktionsmodus), Jobs und der Aufwand.

## 2. Vorgeschlagene Umsetzung (für den Prototyp)

```sql
ALTER TABLE glossary.custom_terms ENABLE ROW LEVEL SECURITY;
ALTER TABLE glossary.custom_terms FORCE ROW LEVEL SECURITY;   -- gilt auch für den Eigentümer
CREATE POLICY organization_isolation ON glossary.custom_terms
  USING (organization_id = NULLIF(current_setting('app.organization_id', true), '')::uuid)
  WITH CHECK (organization_id = NULLIF(current_setting('app.organization_id', true), '')::uuid);
```

- Ohne gesetzten Kontext liefert die Richtlinie **keine** Zeilen (NULL vergleicht nie wahr) – sicherer Ausfall wie
  Regel 1.
- Die Anwendung setzt den Kontext **in derselben Transaktion** wie die Abfragen:
  `SELECT set_config('app.organization_id', ?, true)` (entspricht `SET LOCAL`, aber mit Parameter). Darum laufen
  Anfragen auf Tabellen «Organisation» in einer Transaktion: Middleware für HTTP, Job-Middleware für Warteschlangen,
  ein Helfer für Befehle.
- `SET` ohne `LOCAL` ist verboten: im Transaktionsmodus von PgBouncer bliebe der Wert an der Verbindung hängen und
  gälte für die nächste Anfrage einer anderen Organisation.
- Rollen nach B5: `<modul>_runtime` und `<modul>_readonly` unterliegen RLS, `<modul>_migrate` ist Eigentümer;
  mandantenübergreifende Plattform-Abfragen über eine eigene Rolle mit `BYPASSRLS` und Protokoll (B1 Regel 2).
- Prepared Statements mit PgBouncer im Transaktionsmodus: ab PgBouncer 1.21 mit `max_prepared_statements`, sonst
  `PGSQL_ATTR_DISABLE_PREPARES` oder `PDO::ATTR_EMULATE_PREPARES` (Befund 2 in §3.1).
- Index auf `organization_id` (ohnehin Pflicht, DB A3), damit die Richtlinie die Abfragen nicht verlangsamt.

## 3. Prototyp

| # | Prüfung | Abnahme |
|---|---|---|
| R1 | Zwei Organisationen, Tabelle «Organisation», Abfrage **ohne** Scope im Code | keine Zeile der fremden Organisation; ohne Kontext gar keine |
| R2 | Schreiben mit falscher `organization_id` | von `WITH CHECK` abgewiesen |
| R3 | PgBouncer im Transaktionsmodus, parallele Anfragen zweier Organisationen (Lasttest) | kein Übersprechen; Kontext nie ausserhalb der Transaktion sichtbar |
| R4 | Job einer Organisation, danach Job der anderen auf demselben Worker | Kontext je Job korrekt, nichts bleibt hängen |
| R5 | Leistung: typische Liste mit und ohne RLS (je 1000 Abrufe) | Unterschied gemessen und notiert |
| R6 | Aufwand: Middleware, Job-Middleware, Migrationen-Helfer | als Baustein für `eduksx/core` (Kandidat Core 0.2) beschrieben |

### 3.1 Ergebnisse (28.12.2026)

Umgebung: PostgreSQL 16, PgBouncer 1.22 im Transaktionsmodus, Laravel 12.78, PHP 8.5 (libpq 17) und zum Vergleich PHP 8.3;
200'000 erfundene Zeilen für 20 Organisationen. Werkzeuge: [`poc/rls/`](../poc/rls/README.md). Nicht geprüft: PostgreSQL 18 und
Laravel 13, die Versionen der Module; das holt der Baustein im Core mit seinen Tests nach.

| # | Ergebnis | Status |
|---|---|---|
| R1 | Bestanden. Ohne Scope im Code nur Zeilen der eigenen Organisation, ohne Kontext und nach der Transaktion keine | Erledigt 🟢 |
| R2 | Bestanden. Einfügen und Ändern auf eine fremde Organisation weist PostgreSQL ab (SQLSTATE 42501), fremde Zeilen lassen sich nicht ändern oder löschen | Erledigt 🟢 |
| R3 | Bestanden mit `set_config(…, true)`: 12 Prozesse zu je 300 Anfragen über 3 Verbindungen, keine fremde Zeile, nie Kontext ausserhalb der Transaktion. Gegenprobe mit `SET` je Sitzung: viele fremde Zeilen in jedem Prozess, dieser Weg ist also verboten | Erledigt 🟢 |
| R4 | Bestanden. 160 Jobs mit Kontext sahen nur die eigene Organisation, 40 ohne Kontext gar nichts, alle auf demselben Worker | Erledigt 🟢 |
| R5 | Die Richtlinie selbst kostet auf Seite 1 der Liste nichts Messbares (Median 0,59 gegen 0,58 ms), auf Seite 20 rund 13 % (0,70 gegen 0,79 ms), also **0,1 ms**. Teurer ist die Transaktion mit dem Kontext: rund 0,25 bis 0,3 ms zusätzlich je Anfrage auf derselben Maschine, übers Netz mehr, weil es drei zusätzliche Anweisungen sind. Sie fällt je Anfrage einmal an, nicht je Abfrage. Drei Läufe zu je 1500 Abrufen je Seite und Weg | Erledigt 🟢 |
| R6 | Aufwand klein: siehe §3.2 | Erledigt 🟢 |

R1, R2, R4 und R5 liefen direkt auf PostgreSQL, nur R3 über PgBouncer.

Befunde, die der Baustein im Core berücksichtigen muss:

1. **Suchpfad an die Rolle.** Laravel setzt `search_path` je Verbindung. Im Transaktionsmodus trifft das eine andere
   Verbindung; einzelne Prozesse fanden die Tabelle nicht (SQLSTATE 42P01). Mit `ALTER ROLE … SET search_path` tritt es nicht auf.
2. **Vorbereitete Anweisungen.** Mit PHP 8.5 (libpq 17) und `max_prepared_statements` in PgBouncer läuft die Vorgabe von
   Laravel. Mit PHP 8.3 bricht sie ab; dort helfen `PGSQL_ATTR_DISABLE_PREPARES`
   oder `ATTR_EMULATE_PREPARES`; beide Wege bestehen R3 auch mit PHP 8.5.
3. **Migrationen und Sicherung.** `FORCE ROW LEVEL SECURITY` gilt auch für die Eigentümerin der Tabelle: Eine Datenmigration ohne
   Kontext ändert **still 0 Zeilen**, und `pg_dump` bricht ab. Beide brauchen je einen eigenen Zugang mit `BYPASSRLS`
   (Sicherung nur lesend, Migration nur während des Updates; B5).
4. **Plattform-Administration** über mehrere Organisationen läuft über einen eigenen Zugang mit `BYPASSRLS`, nie über den
   der Anwendung.

### 3.2 Baustein für `eduksx/core` (R6)

| Teil | Inhalt | Status |
|---|---|---|
| Kontext | `run($organizationId, …)`: Transaktion mit `set_config('app.organization_id', …, true)`; wirft ohne gültige UUID | 🟢 Erledigt (EduKSX-Core #566, 0.15.0) |
| HTTP | Middleware nach der Anmeldung, je Anfrage ein Kontext; Kontext nur aus der geprüften Mitgliedschaft, nie aus einer Eingabe | 🟢 Erledigt (EduKSX-Core #566, 0.15.0) |
| Jobs | Middleware, die `organization_id` aus der Nutzlast liest und ohne sie abbricht | 🟢 Erledigt (EduKSX-Core #566, 0.15.0) |
| Migrationen | Helfer für Richtlinie, `ENABLE` und `FORCE` sowie Rollen nach B5 mit Suchpfad | 🟢 Erledigt (EduKSX-Core #566, 0.15.0) |
| Konformitätstest | jede Tabelle «Organisation» hat Richtlinie und `FORCE`; Test mit zwei Organisationen ohne Scope | 🟢 Erledigt (EduKSX-Core #566, 0.15.0) |

Grenzen: Aufrufe an fremde Dienste gehören nicht in die Transaktion einer Anfrage, sonst hält sie eine Verbindung besetzt.
RLS ersetzt weder den Scope im Code noch die Prüfung der Rechte.

## 4. Empfehlung

- **Pflicht für zentrale Dienste mit Daten der Klasse «vertraulich» oder höher**, wenn R1–R4 bestehen und R5 unter
  etwa 10 % Mehraufwand bleibt; für die übrigen zentralen Dienste empfohlen. Isolierte Instanzen brauchen RLS nicht
  (B1). R1 bis R4 bestehen. Die 10 % hält die Richtlinie auf der ersten Seite ein, weit hinten in der
  Liste nicht (13 %, 0,1 ms). Das ist in Kauf genommen, weil der Aufschlag je Abfrage nicht spürbar ist. BESCHLOSSEN 28.12.2026 (Kachel), #34.
- Die Helfer (Richtlinie in der Migration, Kontext setzen) gehören nach `eduksx/core`, damit kein Modul sie selbst baut
  (Core-Grundsatz: erst nach dem Prototyp).
- SQLite kennt kein RLS; für SQLite gilt allein Regel 1 – deshalb bleibt der Test mit zwei Organisationen (B1 Regel 5)
  in jedem Modul Pflicht.

## 5. Offene Prüfpunkte

Weitergeführt in **#34** (Meilenstein 0.3.0); #13 ist mit dieser Empfehlung abgeschlossen.

- [x] Prototyp R1–R6 (28.12.2026, §3.1)
- [x] Entscheid DB-E5 im DB-Standard nachführen (B1 Regel 4), als Vorschlag

## 6. Verlauf

- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
- 28.12.2026: Prototyp gebaut und mehrmals durchgespielt; Ergebnisse, Befunde und Baustein beschrieben (#34).
- 13.11.2026: Vorgehen und Empfehlung beschrieben; Entscheid nach dem Prototyp.
