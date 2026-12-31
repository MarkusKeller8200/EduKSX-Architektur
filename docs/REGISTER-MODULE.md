# Modulregister der EduKSX-Plattform

Stand: 31.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 13.11.2026

Einzige Quelle für die **Modulschlüssel**. DB-Standard (E1) und API-Standard (G2) verweisen hierher. Änderungen nur per
Pull Request.

## Regeln

- **Schlüssel intern, englisch, unveränderlich:** Kleinbuchstaben, ohne Bindestrich, englisch (DB A1). Der Schlüssel
  benennt Schema, Datenbankzugänge, Löschregister, Ereignisse (`<key>.<objekt>.<verb>`), Fehlertypen, Token-Präfixe,
  MCP-Werkzeuge und API-Pfade. Ist er einmal vergeben, ändert er sich nie.
- **Marketingname frei:** Wie ein Modul gegenüber Kundinnen und Kunden heisst, wird situativ festgelegt und darf sich
  ändern, ohne dass Code, Datenbank oder API angepasst werden. Die Spalte «Marketingname» ist nur ein Hinweis; sie folgt dem
  Entscheid M1 (EduKSX-UI `docs/KONZEPT-MARKE.md`, 22.11.2026): `EduKSX-<Begriff>`, deutsche Bezeichnung als Untertitel.
- **Repos nur für eigenständige Module (Entscheid 17.12.2026, #186):** Ein eigenes Repo entsteht nur noch für ein
  Modul, das allein lauffähig ist (z. B. `glossary`, `registry`, `codex`). Teilmodule des Ökosystems bleiben `geplant`
  ohne Repo, bis die Arbeit beginnt. Was mit bereits angelegten, leeren Repos geschieht, wird je Repo entschieden (#186).
- **Status:** `aktiv` (Repo vorhanden), `geplant` (Schlüssel vergeben, noch kein Repo), `reserviert` (für die
  Produktfamilie freigehalten, noch kein Modul).

## Register

Beschreibung, Abgrenzung und Icons je Modul: [MODULE-UEBERSICHT.md](MODULE-UEBERSICHT.md). Versionen in der Spalte «Status»:
zuletzt veröffentlichte Version, Stand 17.12.2026 (#185); was davon umgesetzt ist, steht in
[STAND-DER-UMSETZUNG.md](STAND-DER-UMSETZUNG.md).

| Schlüssel | Modul (intern) | Marketingname (Stand) | Repo | Betriebsart | Status |
| --- | --- | --- | --- | --- | --- |
| `core` | gemeinsame Bibliothek `eduksx/core` (kein Dienst, Plattform 4.3) | EduKSX-Core | EduKSX-Core | Paket | aktiv (0.8.0) |
| `ident` | Anmeldung, Konten, Organisationen, Rollen | EduKSX-Ident | EduKSX-Ident | zentral | aktiv (0.1.0; wird hochgezogen, Vergleich zu Zitadel in #191) |
| `ops` | Leitstand: Kunden, Instanzen, Versionen, Updates, Zustand | EduKSX-Ops | – | intern | geplant |
| `glossary` | Glossar | EduKSX-Glossary | EduKSX-Glossary | zentral | aktiv (0.23.0-beta.2) |
| `codex` | Rechtssammlung | EduKSX-Codex | EduKSX-Codex | zentral | aktiv |
| `intranet` | Intranet einer Schule | EduKSX-Intranet | sek-intranet | isoliert | aktiv |
| `timetable` | Stundenplan | EduKSX-Timetable | – | isoliert | geplant |
| `connect` | Stammdaten und Sync mit Fremdsystemen (M365, ASM, Escola, CMI, LMVZ …) | EduKSX-Connect | EduKSX-Connect | offen | aktiv (Repo angelegt 16.11.2026; #43) |
| `licence` | Zuweisung von Softwarelizenzen und Plattformzugängen | EduKSX-Licence | – | offen | geplant; eigenständig (BESCHLOSSEN 28.12.2026 (Kachel), #43, KONZEPT-CONNECT K6) |
| `portal` | Self-Service-Portal für Eltern, Lernende, Ärztinnen, Zahnärzte und alle Externen der Schule; dazu ein schmaler Bereich für Lehrpersonen und Schulleitung (Nachrichten, Absenzen, Erfassung, Gesuche). Führt vorerst Noten, Prüfungsresultate, Journal und Absenzen, bis ein Fachmodul sie übernimmt | EduKSX-Portal | EduKSX-Portal | offen | aktiv (0.2.0, zum Ausprobieren mit erfundenen Daten; Entscheide vom 28.12.2026, #480) |
| `finance` | Budgetierung und Kostenkontrolle nach HRM2, originalgetreuer Excel-Austausch mit der Schulverwaltung, Budget und Jahresrechnung der Schulgemeinde aus dem PDF | EduKSX-Finance | EduKSX-Finance | isoliert | aktiv (0.2.0; #478) |
| `shop` | interner Shop für Mitarbeitende und Lehrpersonen (Hard- und Software, Klassenbestellungen) | EduKSX-Shop | EduKSX-Shop | offen | aktiv (Repo angelegt 16.11.2026) |
| `sign` | Oberfläche für Unterschriften; Anbieter (z. B. Deepsign) nur über EduKSX-Connectors (#134) | EduKSX-Sign | EduKSX-Sign | offen | aktiv (Repo angelegt; #421) |
| `time` | Zeiterfassung für Mitarbeitende und Lehrpersonen bzw. Anbindung externer Systeme | EduKSX-Time | EduKSX-Time | offen | aktiv (Repo angelegt 16.11.2026) |
| `staffing` | Einsatzplanung von Mitarbeitenden und vor allem Lehrpersonen | EduKSX-Staffing | EduKSX-Staffing | offen | aktiv (Repo angelegt 24.12.2026; #421) |
| `flow` | fachliche Abläufe: Schritte, Zuständigkeiten und Fristen, die Vorgänge in den anderen Modulen aufrufen | EduKSX-Flow | EduKSX-Flow | offen | aktiv (Repo angelegt, Prototyp in EduKSX-Prototyp) |
| `planner` | Jahreskalender und Jahresplanung: Ferien, Anlässe, Spezialwochen, Organisationsplanung | EduKSX-Planner | EduKSX-Planner | offen | aktiv (Repo angelegt; Konzept und erste Fassung) |
| `registry` | Klasseneinteilung, Schullaufbahn, sonderpädagogische Massnahmen und Statistik der Lernenden | EduKSX-Registry | EduKSX-Registry | isoliert (mehrere Schulen je Instanz möglich, #151) | aktiv (0.4.0; #127) |
| `healthcare` | Gesundheitsangaben, Schularzt, Schulzahnarzt | EduKSX-Healthcare | – | offen | geplant (#127) |
| `ai` | Interne KI einer Schule: Chat, Assistenten und Wissenssammlungen mit Schutzstufen | EduKSX-AI | EduKSX-AI | offen (EMPFOHLEN: isoliert, eine Schule je Instanz) | aktiv (Repo angelegt; #421) |
| `services` | Produktfamilie | – | – | – | reserviert (noch nicht definiert) |

**`registry` eigenständig (BESCHLOSSEN 17.12.2026, #183):** `registry` läuft ohne `connect` und führt Lernende, Klassen und
Lehrpersonen selbst; Einordnung in [MODULE-UEBERSICHT.md](MODULE-UEBERSICHT.md) §1 und §2.

**`healthcare` statt `health` (BESCHLOSSEN 10.12.2026, #127):** Der Richtungsentscheid vom 28.11.2026 nannte `health`. Vergeben
wurde `healthcare`, weil jedes Modul unter `/health` seinen Zustand meldet (Plattform S5) und beides in Protokollen und
Doku verwechselt würde. `health` wird nicht als Modulschlüssel verwendet.

**Schlüssel vergeben, Modul noch nicht angelegt (#421, #471):**

| Schlüssel | Modul | Grundlage | Status |
| --- | --- | --- | --- |
| `orgchart` | EduKSX-Orgchart: Funktionendiagramm, Organigramm und Stellenbeschreibungen einer Schule. Bis dahin führt `flow` das Funktionendiagramm | EduKSX-Flow E15 vom 24.11.2026 | BESCHLOSSEN 28.12.2026 (Kachel), #471. Nicht `organization`: So heisst in Claims, Geltungsbereichen und Fremdschlüsseln schon die Schule, und die Kopfzeile `EduKSX-Organization` (API-Standard C1) trüge denselben Namen wie das Modul. Ein Schlüssel ändert sich nie mehr |

**`staffing` mit eigenem Repo (Entscheid vom 24.12.2026, EduKSX-Planner PL3; #421):** Zuerst sollte `staffing` im Repo
EduKSX-Planner liegen. Der spätere Entscheid vom gleichen Tag gibt ihm ein eigenes; #421 nennt noch den ersten Stand.

**Kein Modul:** Repo **EduKSX-Suite** (angelegt 13.11.2026) ist das Verteilpaket für das Selbst-Hosting (Installer, Update-Dienst,
VM-Vorlage; [KONZEPT-SELBSTHOSTING.md](KONZEPT-SELBSTHOSTING.md)) und erhält keinen Modulschlüssel. Ebenso ohne Schlüssel
(22.11.2026, Gesamtprüfung W13): **EduKSX-Connectors** (Sammlung der Anbindungen an Fremd-APIs, Grundlage für `connect`;
öffentlicher Service unter `connectors.eduksx.ch` geplant, #419)
und **EduKSX-Prototyp** (Prototypen und Umsetzungsgrundlagen, kein produktives Modul). Ebenso ohne Schlüssel das Repo
**EduKSX-UI** (npm-Paket `@eduksx/ui`, Design-System, [KONZEPT-DESIGN.md](KONZEPT-DESIGN.md); Repo angelegt 22.11.2026, öffentlich).
Veröffentlichte Versionen dieser Repos (Stand 17.12.2026): EduKSX-Connectors 0.1.0, EduKSX-UI 0.13.0.

## Umbenennungen

| Datum | bisher | neu | Grund |
| --- | --- | --- | --- |
| 13.11.2026 | `recht` (DB-Standard) | `codex` | Widerspruch DB/API bereinigt; englisch (API-E35) |
| 13.11.2026 | `stundenplan` | `timetable` | interne Bezeichnungen englisch |
| 13.11.2026 | `leitstand` | `ops` | interne Bezeichnungen englisch |

Alle drei Module hatten noch kein Repo und keine Daten; die Umbenennung war ohne Migration möglich.
