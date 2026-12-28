# Prototyp: Row-Level Security mit Laravel und PgBouncer

Werkzeuge zum [Prüfauftrag RLS](../../docs/PRUEFAUFTRAG-RLS.md) (#34). Nur lokal, nur erfundene Daten in einer
Wegwerf-Datenbank, kein Betrieb und kein Code eines Moduls. Die Ergebnisse stehen im Prüfauftrag §3.

| Datei | Zweck |
| --- | --- |
| `probe.sh` | Ganzer Ablauf: PostgreSQL und PgBouncer starten, Laravel anlegen, R1 bis R5 und Nebenwirkungen messen, Dienste stoppen (der Arbeitsordner bleibt liegen) |
| `setup.sql` | Rollen nach DB-Standard B5, Tabelle `notes` mit Richtlinie und `FORCE`, gleiche Tabelle ohne RLS, 200'000 Zeilen für 20 Organisationen |
| `pgbouncer.ini` | Transaktionsmodus mit drei Verbindungen, damit sich Organisationen eine Verbindung teilen |
| `OrganizationContext.php` | Kontext der Organisation: eine Transaktion mit `set_config(…, true)` |
| `NoteJob.php` | Job mit `organization_id` in der Nutzlast |
| `console.php` | Befehle `rls:r1r2`, `rls:r3`, `rls:r4`, `rls:r4-result`, `rls:r5` |

Ablauf (PostgreSQL ab 16, PgBouncer ab 1.21, Composer, PHP mit `pdo_pgsql`; Ports 5499 und 6499 frei):

```bash
sh probe.sh /tmp/rls            # leerer Ordner; dauert etwa eine Minute
PHP=/pfad/zu/php sh probe.sh /tmp/rls
```
