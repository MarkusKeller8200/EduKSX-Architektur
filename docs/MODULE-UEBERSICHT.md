# Module der EduKSX-Plattform – Übersicht und Systemgrenzen

Stand: 10.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** für Zweck und Kurzbeschreibung (Chat
13.11.2026); Abgrenzungen und Plugin-Integration **EMPFOHLEN**, bis das jeweilige Modul-Konzept sie bestätigt.

Schlüssel, Repos und Status führt allein das [Modulregister](REGISTER-MODULE.md). Icons aus dem EduKSX-Icon-Set, einzige Quelle
ist das Repo EduKSX-UI (`icons/`, Paket `@eduksx/ui`, Regeln in dessen `docs/KONZEPT-MARKE.md` §6). Die Bilder unten
verweisen direkt dorthin; dieses Repo hält keine Kopien mehr (seit 22.11.2026).

## 1. Auf einen Blick

| | Modul | Schlüssel | Kurzbeschreibung | Personendaten | Status |
|---|---|---|---|---|---|
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-core-color.svg" width="32" alt=""> | EduKSX-Core | `core` | gemeinsam genutzte Bausteine aller Module (Bibliothek, kein Dienst) | keine | 0.8.0 |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-ident-color.svg" width="32" alt=""> | EduKSX-Ident | `ident` | eigener Identity-Provider (Zitadel) und Brücke zu Entra, Google, Edulog | Konten | 0.1.0 (Repo EduKSX-Ident), aktives Vorhaben; PoC #36, Vergleich #191 |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-ops-color.svg" width="32" alt=""> | EduKSX-Ops «Leitstand» | `ops` | Kunden, Instanzen, Versionen, Updates und Zustand – intern | keine | geplant |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-glossary-color.svg" width="32" alt=""> | EduKSX-Glossary | `glossary` | Verzeichnis von Begriffen und Abkürzungen | wenig | 0.23.0-beta.2 |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-codex-color.svg" width="32" alt=""> | EduKSX-Codex | `codex` | systematische Rechtssammlung jeder Gemeinde, später Gegenüberstellung mehrerer Gemeinden | wenig | aktiv |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-connect-color.svg" width="32" alt=""> | EduKSX-Connect | `connect` | verbinden und synchronisieren verschiedener Systeme; Stammdaten und ID-Zuordnung | viele | aktiv (Repo EduKSX-Connect) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-registry-color.svg" width="32" alt=""> | EduKSX-Registry | `registry` | Klasseneinteilung, Schullaufbahn, sonderpädagogische Massnahmen und Statistik der Lernenden | viele, besonders schützenswert | 0.4.0 (Repo EduKSX-Registry) |
| | EduKSX-Healthcare | `healthcare` | Gesundheitsangaben, Schularzt, Schulzahnarzt (Icon fehlt noch) | viele, besonders schützenswert | geplant |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-licence-color.svg" width="32" alt=""> | EduKSX-Licence | `licence` | Zuweisung von Softwarelizenzen und Plattformzugängen | viele | geplant |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-timetable-color.svg" width="32" alt=""> | EduKSX-Timetable «Stundenplan» | `timetable` | Planen von Stundenplänen: SuS, LP, Räume und Lektionen | viele | geplant |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-staffing-color.svg" width="32" alt=""> | EduKSX-Staffing «Einsatzplanung» | `staffing` | Planen von Mitarbeitenden und vor allem Lehrpersonen | viele | aktiv (Repo EduKSX-Staffing) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-planner-color.svg" width="32" alt=""> | EduKSX-Planner «Jahresplanung» | `planner` | Jahreskalender und Jahresplanung: Ferien, unterrichtsfreie Tage, Anlässe, Spezialwochen, Organisationsplanung (Icon EduKSX-UI #49) | offen | aktiv (Repo EduKSX-Planner) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-flow-color.svg" width="32" alt=""> | EduKSX-Flow | `flow` | fachliche Abläufe: Schritte, Zuständigkeiten und Fristen, die Vorgänge in den anderen Modulen aufrufen | viele | aktiv |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-time-color.svg" width="32" alt=""> | EduKSX-Time | `time` | Zeiterfassung für Mitarbeitende und Lehrpersonen bzw. Anbindung externer Systeme | viele | aktiv (Repo EduKSX-Time) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-shop-color.svg" width="32" alt=""> | EduKSX-Shop | `shop` | interner Shop für Hard- und Software, Schwerpunkt Klassenbestellungen | mittel | aktiv (Repo EduKSX-Shop) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-sign-color.svg" width="32" alt=""> | EduKSX-Sign | `sign` | Dokumente unterschreiben; Anbieter wie Deepsign über EduKSX-Connectors | mittel | aktiv (Repo EduKSX-Sign) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-ai-color.svg" width="32" alt=""> | EduKSX-AI «Interne KI» | `ai` | Chat, Assistenten und Wissenssammlungen mit Schutzstufen, auf eigenem Server oder bei einem geprüften Schweizer Anbieter | offen | aktiv (Repo EduKSX-AI) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-portal-color.svg" width="32" alt=""> | EduKSX-Portal | `portal` | Self-Service-Portal für Eltern, Lernende, Ärztinnen und Ärzte, Zahnärztinnen und Zahnärzte und alle Externen, schmaler Bereich für Lehrpersonen und Schulleitung | viele | aktiv (Repo EduKSX-Portal) |
| – (Icon offen) | EduKSX-Finance | `finance` | Budgetierung und Kostenkontrolle nach HRM2 mit Excel-Austausch | wenig (vertraulich wegen gespeicherter Zugangsdaten) | aktiv (Repo EduKSX-Finance) |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-intranet-color.svg" width="32" alt=""> | EduKSX-Intranet | `intranet` | interne Plattform, die Module, Schnittstellen, Wissen und Links zusammenbringt | viele | aktiv |
| <img src="https://raw.githubusercontent.com/MarkusKeller8200/EduKSX-UI/main/icons/svg/eduksx-services-color.svg" width="32" alt=""> | EduKSX-Services | `services` | reserviert, noch nicht definiert | – | reserviert |

Leitlinie (Chat 13.11.2026): **Module mit wenig oder keinen Personendaten bleiben eigenständig** (Glossary, Codex) und
lassen sich auch ohne die übrige Plattform nutzen. Module, die von den schulischen Stammdaten leben, gruppieren sich
um `connect`.

**Ausnahme `registry` (BESCHLOSSEN 17.12.2026, #183):** `registry` gilt als eigenständiges Modul, obwohl es viele
Personendaten hält. Es führt Lernende, Klassen und Lehrpersonen selbst und läuft ohne `connect`; `connect` entsteht
später aus dem, was die Registry schon hat. Wann und wie `connect` die Stammdaten übernimmt: [KONZEPT-CONNECT](KONZEPT-CONNECT.md) K7.

**Sitemap (BESCHLOSSEN 18.12.2026, #177):** Jedes Modul mit Oberfläche braucht eine Seite `/sitemap` und eine
`sitemap.xml` nur mit öffentlichen Seiten ([KONZEPT-MODULVORLAGE](KONZEPT-MODULVORLAGE.md) §4.5). Stand: `registry` in
Arbeit; `glossary`, `ident` und alle übrigen Module mit Oberfläche offen; `core` ohne Oberfläche ausgenommen.

## 2. Gruppen

```text
 Plattform-Grundlagen      core · ident · ops
 Eigenständig, offen       glossary · codex
 Eigenständig, geschützt   registry (führt seine Stammdaten selbst, #183)
 Schulische Stammdaten     connect ─┬─ healthcare
                                    ├─ licence
                                    ├─ timetable
                                    └─ staffing
 Dienste für Mitarbeitende time · shop · sign · ai
 Planung und Abläufe       planner ── flow
 Zugänge                   intranet (intern) · portal (extern)
```

## 3. Module und Systemgrenzen

Je Modul: was es **macht**, was es **nicht macht** (gehört woanders hin) und mit wem es spricht. Austausch nur über
APIs und Ereignisse (Plattform §5, DB E2) – kein Modul greift auf die Datenbank eines anderen zu.

### core – gemeinsame Bausteine
- **Macht:** HTTP-Basis, Fehlerformat, Listen, DB-Helfer, Konformitätstest, Steckbrief, Ereignisempfang, später
  OIDC-Client ([KONZEPT-CORE.md](KONZEPT-CORE.md)).
- **Nicht:** keine Daten, keine Oberfläche, kein Fachcode, keine Personen-Stammdaten.

### ident – Identity-Provider und Brücke
- **Macht:** Anmeldung, zweiter Faktor, Konten, Organisationen, Rollen je Modul; Brücke zu Entra, Google, Edulog
  ([KONZEPT-IDENT.md](KONZEPT-IDENT.md)).
- **Nicht:** keine Schülerdaten ohne Login, keine Klassen, keine Zuordnung zu Fremdsystemen (→ `connect`); keine
  Inhalte der Module. Beim Selbst-Hosting gibt es kein Ident (#40).

### ops – Leitstand
- **Macht:** Kunden, Verträge, Module und Versionen je Kunde, selbst gehostete Instanzen mit Heartbeat und
  Update-Ringen (S6) – [KONZEPT-LEITSTAND.md](KONZEPT-LEITSTAND.md).
- **Nicht:** keine Technik unserer Server (→ MarKusSX-Operation mit Komodo), keine Inhalte und keine Personendaten
  der Kunden.

### glossary – Begriffe und Abkürzungen
- **Macht:** zentrales Verzeichnis mit Erklärungen, Kategorien, Vorschlägen; öffentlich lesbar, Daten CC BY 4.0.
- **Nicht:** keine Rechtstexte (→ `codex`), keine Wissensseiten der Schule (→ `intranet`).
- **Stack:** Übersicht über Anwendung und Auslieferung in [STACK-GLOSSARY.md](STACK-GLOSSARY.md).

### codex – systematische Rechtssammlung
- **Macht:** Erlasse und Reglemente jeder Schul- und politischen Gemeinde mit Systematik, Versionen und Gültigkeit;
  öffentlich lesbar wie Glossary, Anmeldung wie Glossary (lokal, Ident optional). Jede Gemeinde nutzt Codex als eigene
  Rechtssammlung und bindet sie auf ihrer Homepage ein (JS-Baustein, iFrame oder öffentliche API) – mit eigenem CSS
  bzw. einem Template nach ihrer Homepage. Optionale Mustersystematik (Nummerierung, Namen), der die Gemeinde ihre
  Erlasse zuordnet oder Einträge deaktiviert; Einlieferung als PDF (optional MD als Grundlage für MCP) mit Erkennung
  und Kategorievorschlag; später Gegenüberstellung mehrerer Gemeinden. Konzept im Repo EduKSX-Codex:
  [KONZEPT-CODEX.md](https://github.com/MarkusKeller8200/EduKSX-Codex/blob/main/docs/KONZEPT-CODEX.md) (#119, #121).
- **Nicht:** keine Unterschriften (→ `sign`), keine allgemeinen Dokumentablagen (→ `intranet`), keine
  Genehmigungsabläufe (→ `flow`).

### connect – Stammdaten und Sync
- **Macht:** Personen (auch ohne Login), Klassen, Schuljahre mit Plattform-ID; Zuordnung der IDs in Fremdsystemen
  (M365/Entra, Google, Apple School Manager, Escola, CMI, LMVZ …); Abgleich mit Protokoll und Ereignissen (#43).
  Führt die Kontaktdaten (Kontakt, Personengruppe, Verbund, Zugehörigkeit, Beziehung, Kommunikationswege,
  Sperrvermerke, Stammdaten der Person; W1, #126): [KONZEPT-CONNECT.md](KONZEPT-CONNECT.md).
- **Nicht:** keine Anmeldung (→ `ident`, das für `connect` ein Zielsystem ist), keine Lizenzlogik (→ `licence`),
  keine Stundenpläne, keine Termine im Schuljahr (→ `planner`). `connect` ist führend für das Schuljahr (ID, Beginn,
  Ende; #115). Keine Zuteilung der Lernenden zu Klassen und keine Schullaufbahn (→ `registry`), keine
  Gesundheitsangaben (→ `healthcare`). Klassen und Schulhäuser selbst führt `connect` (DB-E17, W2).

### registry – Klasseneinteilung und Schullaufbahn
- **Macht:** eigenständiges Fachmodul zu den Lernenden (beschlossen 28.11.2026 und 06.12.2026, #127, #151). Seit
  17.12.2026 (#183) führt es Lernende, Klassen und Lehrpersonen selbst, statt auf den Stammdaten aus `connect` aufzubauen. Konzept im Repo EduKSX-Registry:
  [KONZEPT-REGISTRY.md](https://github.com/MarkusKeller8200/EduKSX-Registry/blob/main/docs/KONZEPT-REGISTRY.md).
  - Klasseneinteilung: Lernende je Schuljahr einer Klasse zuteilen, mit Zeitraum
  - Lehrperson der Klasse: eigene Tabelle in `registry`, Synchronisation über `connect` möglich
  - Schullaufbahn: Eintritt, Übertritt, Promotion bzw. Repetition, Austritt
  - sonderpädagogische Massnahmen: Werte wo nötig verschlüsselt, mindestens mit Rollen geschützt
  - Statistik zu Lernenden, Klassen und Schulhäusern
  - Ereignisse: meldet Zuteilungen als `registry.<objekt>.<verb>` (API B7); Brauchbarkeit nach der ersten Nutzung prüfen
  - Betriebsart: isoliert je Schule; mehrere Schulen mit einer öffentlichen Instanz müssen möglich bleiben
    (Mandantentrennung je Organisation, DB B1)
  - Löschfrist Übertrittsdaten: zum Löschen vorschlagen, wenn die Rekursfrist abgelaufen ist und das Schuljahr begonnen
    hat, plus 30 Tage; nach der ersten Nutzung überprüfen
- **Nicht:** keine Stammdaten für andere Module (→ später `connect`, #43; bis dahin führt `registry` Personen, Klassen
  und Schulhäuser nur für sich, #183), keine Gesundheitsangaben
  (→ `healthcare`; befristete Ausnahme: Rückseite des Übertrittsformulars, bis `healthcare` besteht), keine Stundenpläne
  (→ `timetable`), keine Konten (→ `ident`).

### healthcare – Gesundheit
- **Macht:** Gesundheitsangaben der Lernenden einschliesslich gesundheitlicher Notfallangaben, Schularzt und
  Schulzahnarzt; durchgehend Datenklasse «besonders schützenswert» (DB B2). Geplant, noch ohne Konzept (#127).
- **Nicht:** keine Notfallkontakte wie Name und Nummer (→ `connect`), keine sonderpädagogischen Massnahmen
  (→ `registry`), kein Zugang für Ärztinnen und Zahnärzte (→ `portal`).

### licence – Lizenzen und Zugänge
- **Macht:** welche Person bzw. Klasse welche Software-Lizenz oder welchen Plattformzugang erhält; Zuweisung und
  Entzug beim Anbieter; Übersicht über Bestand.
- **Nicht:** keine Bestellung und kein Einkauf (→ `shop`), keine Personenstammdaten (→ `connect`). Eigenständig, nicht Teil
  von `connect`; IDA bleibt ein eigenes Produkt (BESCHLOSSEN 28.12.2026 (Kachel), #43, [KONZEPT-CONNECT](KONZEPT-CONNECT.md) K6).

### timetable – Stundenplan
- **Macht:** Lektionen, Klassen, SuS-Gruppen, LP und Räume zu einem Stundenplan; Änderungen und Ausfälle. Liest
  unterrichtsfreie Tage, Spezialwochen und Lager aus `planner` und lässt die Lektionen an diesen Tagen ausfallen oder
  ersetzt sie; zeigt bei betroffenen Lektionen die Stellvertretung aus `staffing` an (#115).
- **Nicht:** keine Arbeitszeit (→ `time`), keine Personaleinsatzplanung ausserhalb des Unterrichts (→ `staffing`),
  keine Stellvertretungen planen (→ `staffing`), keine Termine im Schuljahr (→ `planner`). Bezieht Personen und
  Klassen aus `connect`.

### staffing – Einsatzplanung
- **Macht:** Pensen und Einsätze von Mitarbeitenden und Lehrpersonen planen (wer arbeitet wann, wo, mit welchem
  Pensum); Stellvertretungen (wer vertritt wen, wann; beschlossen 26.11.2026, #115).
- **Nicht:** keine Lektionsplanung (→ `timetable`), keine erfasste Ist-Zeit (→ `time`).

### planner – Jahresplanung
- **Macht:** Jahreskalender und Jahresplanung je Schuljahr (beschlossen 26.11.2026, #112, #115):
  - Ferien und unterrichtsfreie Tage (Brückentage, schulfreie Halbtage, Weiterbildungstage der LP)
  - Anlässe und Spezialwochen (Projektwochen, Lager, Sporttage, Elternabende) mit Klassen bzw. Teilnehmenden
  - Organisationsplanung der Schulleitung: Fristen, Sitzungen, Konvente, Zuständigkeiten
  - Der Jahreskalender aus dem Flow-Prototyp gehört vollständig hierher (Kachel vom 24.12.2026, #421)
  - Hängt die Termine an das Schuljahr aus `connect` und stellt sie über API und Ereignisse bereit – für `timetable`
    (Ausfall, Ersatz) und `flow` (Auslöser, Fristen).
- **Nicht:** kein eigenes Schuljahr als Stammdaten (→ `connect`), keine Abläufe (→ `flow`), keine Lektionen und
  keine Ersatzstundenpläne (→ `timetable`), keine Einsätze und Stellvertretungen (→ `staffing`), keine Stoff- oder
  Themenplanung des Unterrichts.

### flow – Abläufe
- **Macht:** fachliche Abläufe mit Menschen: Schritte, Zuständigkeiten, Aufgaben, Bewilligungen, Fristen und Status.
  Ruft für die einzelnen Schritte Vorgänge in den anderen Modulen über deren API auf (beschlossen 26.11.2026, #112).
  - Formulare von Externen: `portal` erfasst und nimmt entgegen, danach startet ein Ablauf in `flow`; `portal` zeigt
    nur den Status an.
  - Unterschriften: `flow` startet die Unterschrift in `sign` als Schritt und wartet auf das Ereignis «unterschrieben».
  - Termine: aus `planner` als Auslöser oder Frist (z. B. «4 Wochen vor Schuljahresbeginn»).
- **Nicht:** keine Formulare für Externe (→ `portal`), keine Signatur (→ `sign`), kein eigener Kalender
  (→ `planner`), keine technische Synchronisation (→ `connect`/EduKSX-Connectors: Daten abgleichen, Zeitplan,
  Wiederholen). `flow` darf einen Abgleich anstossen, steuert ihn aber nicht. Das Funktionendiagramm führt `flow` nur, bis
  es dafür ein eigenes Modul gibt ([Modulregister](REGISTER-MODULE.md), «Vorgemerkt»).

### time – Zeiterfassung
- **Macht:** geleistete Arbeitszeit erfassen oder aus externen Systemen übernehmen; Saldi und Auswertungen.
- **Nicht:** keine Planung (→ `staffing`, `timetable`), keine Lohnabrechnung.

- **Stufen:** zuerst Verwaltung, Betreuung und Assistenzen, später Lehrpersonen mit Jahresarbeitszeit nach
  Berufsauftrag (Kachel vom 24.12.2026, EduKSX-Time TI3, #421).
- **Standort:** wertet nur das eigene Gerät aus, freiwillig ([Plattform 4.2](KONZEPT-PLATTFORM.md), #424).

### shop – interner Shop
- **Macht:** Mitarbeitende und Lehrpersonen bestellen Hard- und Software, besonders Klassenbestellungen; Freigaben
  und Budget.
- **Nicht:** keine Zuweisung der gekauften Lizenzen (→ `licence`), keine Geräteverwaltung (MDM wie Jamf/Intune
  bleibt extern, angebunden über `connect`).

### sign – Unterschriften
- **Macht:** Dokumente zur Unterschrift senden, Status verfolgen, signierte Dokumente zurückgeben. `sign` ist ein
  Oberflächenmodul: Den Anbieter (z. B. Deepsign) spricht es nie direkt an, sondern über EduKSX-Connectors
  (`apis/deepsign`, Entscheid 18.12.2026, #134). Dienst für andere Module (z. B. `codex`, `portal`, `intranet`) über API.
- **Persönliche Arbeitsablage** (Kachel vom 24.12.2026, EduKSX-Sign SG3, #421): Dokumente der Person bis zum Abschluss der
  Unterschrift, mit Abgleich zu OneDrive nur über EduKSX-Connectors (#134). Sie ist kein Archiv und keine Ablage der
  Organisation.
- **Nicht:** keine Dokumentablage der Organisation und kein Archiv, keine eigene Signatur-Infrastruktur, keine eigene Anbindung an Anbieter, keine Abläufe über die Unterschrift
  hinaus (→ `flow` ruft `sign` als Schritt auf).

### ai – Interne KI
- **Macht:** Chat, Assistenten und Wissenssammlungen für Mitarbeitende. Jede Unterhaltung trägt eine von vier
  Schutzstufen; Anfragen gehen nur an Betriebsorte, die dafür freigegeben sind (Zuordnung der Stufen:
  [KONZEPT-DATENSCHUTZ-ZH §2](KONZEPT-DATENSCHUTZ-ZH.md)). Codex und Glossary bindet es als Werkzeuge ein.
- **Nicht:** kein Training eigener Modelle, keine Nutzung durch Lernende ohne eigenes Konzept, keine Fachdaten anderer
  Module auf Vorrat, keine Entscheide über Personen.

### finance – Budget und Kostenkontrolle
- **Macht:** Budgetierung und Kostenkontrolle nach HRM2, originalgetreuer Excel-Austausch mit der Schulverwaltung, Budget und
  Jahresrechnung der Schulgemeinde aus dem PDF (#478).
- **Nicht:** keine Buchhaltung und keine Zahlungen (bleiben in der Finanzsoftware der Gemeinde). Stammdaten der Schulhäuser kommen
  später aus `connect`; Bestellungen aus `shop` können künftig als geplante Kosten erscheinen.
- **Klassifizierung:** vertraulich, weil das Modul Zugangsdaten speichert; die Fachdaten sind intern.

### portal – Self-Service für Externe und Lernende
- **Macht:** Zugang für Eltern, Lernende, Ärztinnen und Ärzte, Zahnärztinnen und Zahnärzte und weitere Externe: Formulare,
  Anmeldungen, Unterschriften, Mitteilungen. Lehrpersonen und Schulleitung haben einen schmalen Bereich für Nachrichten,
  Absenzen, Erfassung und Gesuche.
- **Vorerst auch:** Noten, Prüfungsresultate, Journal und Absenzen, bis ein Fachmodul sie übernimmt. Lehrpersonen erfassen dort
  (abschaltbar), andere Module liefern über die Schnittstelle (Entscheide vom 28.12.2026, #480). Nach der Übernahme löscht das
  Portal den Altbestand (wie Auflage 42); bis dahin gilt eine Frist je Datenart. Status: Offen, Auslöser: Folgenabschätzung des Portals.
- **Klassifizierung:** vertraulich; Absenzgründe und Journal besonders schützenswert. Echte Daten erst mit benannter Rechtsgrundlage,
  Folgenabschätzung, Fristen je Datenart, **Rückmeldung der Datenschutzbeauftragten aus der Vorabkontrolle** (BESCHLOSSEN 02.01.2027,
  Kachel, #22, Frage 26) und Rechten je Klasse und Kind.
- **Nicht:** übrige Arbeit der Mitarbeitenden (→ `intranet` und Fachmodule); keine eigenen Stammdaten (Personen aus `connect`); keine
  Bearbeitung eingegangener Formulare (→ Ablauf in `flow`, `portal` zeigt den Status).

### intranet – interne Plattform
- **Macht:** Einstieg für Mitarbeitende und Lehrpersonen; bringt Module, Schnittstellen, Wissen und Links zusammen –
  über Plugins (§4).
- **Nicht:** übernimmt keine Fachdaten anderer Module; zeigt sie über deren API an.

## 4. Integration über Plugins (Konzept: [KONZEPT-PLUGINS.md](KONZEPT-PLUGINS.md))

Das Intranet – später auch das Portal – bindet Module und Fremdsysteme über **Plugins** an:

- Ein **Plugin** gehört zu genau einem Modul bzw. Fremdsystem (z. B. Glossary, Codex, M365) und spricht nur über
  dessen **API**: bei EduKSX-Modulen die Daten-API nach S8 mit Token nach S2, bei Fremdsystemen deren Schnittstelle.
- Ein Plugin liefert, was der Gastgeber anzeigt: Kacheln bzw. Widgets, Menüeinträge, Treffer für die gemeinsame
  Suche, Einstellungen; die Rechte kommen aus den Scopes im Steckbrief des Moduls (S5).
- Eingebettet wird bevorzugt über Web-Komponenten und Permalinks (wie heute `<glossary-term>`, Plattform S8) –
  keine Datenbankzugriffe, kein Kopieren von Fachdaten.
- Funktioniert auch beim Selbst-Hosting: Das Glossary oder der Codex können als öffentliche Dienste angebunden sein,
  ohne dass der Kunde sie selbst betreibt.

Offen für das Konzept (#44): Plugin als Composer-Paket im Gastgeber oder als reine Beschreibung (Manifest) mit
Web-Komponenten des Moduls; Versionierung der Plugin-Schnittstelle; Freigabe von Plugins Dritter.

## 5. Verlauf

- 13.11.2026: Übersicht angelegt – Zweck und Kurzbeschreibung aller Module aus dem Chat, Abgrenzungen, Gruppen,
  Plugin-Integration; `staffing` neu vergeben; Icon-Entwürfe für intranet, timetable, staffing, ops.
- 13.11.2026: Icons für intranet, timetable, staffing, ops freigegeben.
- 22.11.2026: Sichtbare Namen nach M1 (EduKSX-UI KONZEPT-MARKE): alle `EduKSX-<Begriff>` mit deutschem Untertitel.
  Neues Modul `planner` EduKSX-Planner «Jahresplanung».
- 10.12.2026: `registry` und `healthcare` aufgenommen, Abgrenzung zu `connect` (#127); Entscheide vom 06.12.2026 zu
  `registry` (#151).
- 17.12.2026: `registry` als eigenständiges Modul eingeordnet; führt seine Stammdaten selbst (#183).
- 18.12.2026: `connect` führt die Kontaktdaten, Verweis auf KONZEPT-CONNECT (#126).
- 27.12.2026: Entscheide vom 24.12.2026 aus den Konzepten der Prototypen nachgeführt (#421): `ai` neu, eigene
  Repos für `staffing` und `sign`, Arbeitsablage in `sign`, Stufen in `time`, Jahreskalender in `planner`.
