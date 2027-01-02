# Konzept: Design-System und Themes (`@eduksx/ui`, 0.4.0, #75)

Stand: 22.11.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 22.11.2026 (Entscheide im Chat), Punkte mit
**ZU PRÜFEN** sind Vorschläge.

Konkretisiert [Plattform 4.3 und §6 «Oberfläche»](KONZEPT-PLATTFORM.md), [Core C10](KONZEPT-CORE.md) und
[Plugins P5](KONZEPT-PLUGINS.md). Grundlagen: CI-Manual v1.0 und Markenfortschreibungen (Repo markussxch,
`docs/brand/`), EduKSX-Produktfamilie (`docs/products/`), Intranet (`docs/KONZEPT-THEMES.md`, `docs/GUI-KOMPONENTEN.md`,
`docs/KONZEPT-DESIGN.md`), Glossary (`docs/KONZEPT-DESIGN.md`, DEC-015, DEC-023). Verbindlichkeit: Stufen nach
[KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md). Für die Module ist das UI-Konzept verbindlich; Abweichungen nur begründet und
regelmässig überprüft (DS38).

## 1. Ziel

Alle EduKSX-Module sehen gleich aus und bedienen sich gleich – mit **einer** Quelle für Farben, Schrift und Abstände
und **einem** Satz Bausteine. Organisationen können ihr eigenes Theme haben, ohne dass Barrierefreiheit oder Marke
leiden.

**Nichtziele:**
- keine Gestaltung am Code vorbei (Entwurfswerkzeuge liefern Vorschläge, der Code bleibt verbindlich)
- kein Code automatisch aus Entwürfen
- kein eigenes Aussehen je Modul (Module unterscheiden sich über ihr Icon)

## 2. Zwei Quellen, eine Regel (BESCHLOSSEN)

| Was | Quelle |
| --- | --- |
| Wortmarke, Markenfarben, Schrift, Signets, Schreibweisen | CI von MarKusSXCH (markussxch `docs/brand/`) |
| Bausteine, Verhalten, Theme-Technik | Intranet (GUI-Prototypen), weitergeführt in `@eduksx/ui` |

Bei Widerspruch gilt für Farbe und Marke das CI, für Bedienung das Intranet bzw. `@eduksx/ui`. **Barrierefreiheit geht
immer vor** (WCAG 2.1 AA, eCH-0059).

## 3. Design-Tokens (BESCHLOSSEN)

- **Eine Quelle:** `tokens.json` im Format der W3C Design Tokens Community Group (DTCG) im Repo EduKSX-UI.
- **Build** (z. B. Style Dictionary) erzeugt daraus:
  - CSS-Variablen für hell und dunkel mit den Namen der Bausteine (`--background`, `--foreground`, `--primary`,
    `--muted-foreground`, `--link`, `--ring`, `--term-underline`, Status, Seitenleiste, Diagramme …) und die
    Markenwerte `--brand-*` des CI,
  - das Theme für Tailwind 4,
  - die Variablen `--eduksx-*` für Web-Komponenten der Plugins (P5),
  - die Liste der bekannten Tokens für Themes (5).
- **Standardwerte «EduKSX»** wie im Glossary (DEC-015): Orange `#FF8A00` als Fläche mit dunkler Schrift, dünne
  Markierungen hell `#D97400` (`primary-mark`, DS19), Link und Fokus
  `#0272AD` (dunkel `#32B8F2`), Sekundärtext `#5A6678`, Schrift **Inter** selbst gehostet (Titel in den
  Stilen Campus und Bühne: Space Grotesk, DS20); Status-Farben wie im
  Intranet.
- **Kontrastprüfung** in der CI: Text ≥ 4,5 : 1, Linien, Fokus und dünne Markierungen (`primary-mark`) ≥ 3 : 1, hell und dunkel (Paare aus dem
  Kontrasttest des Glossary).
- **Penpot** (Intranet-Konzept Stufe 2/3) darf `tokens.json` lesen und schreiben; Änderungen kommen als Pull Request.
  Nicht Pflicht.

## 4. Bausteine in `@eduksx/ui` (BESCHLOSSEN)

- **Repo EduKSX-UI** (angelegt 22.11.2026, öffentlich), npm-Paket `@eduksx/ui`, Lizenz MIT (Plattform §9.7), eigene Versionen und Frontend-CI; Core
  bleibt PHP (Core C10, geändert 22.11.2026).
- **Start (0.1):** Tokens und Build, Kontrasttest, `BrandWordmark` nach dem Komponentenkontrakt des CI (Markenschlüssel
  `education` plus Produktzusatz, `aria-label`, nur Tokens), **Kopfzeile mit Modulwechsel** (S7), **Verlauf** (Anzeige
  von `data_changes` bzw. Revisionen, DB A7, #73).
- **Danach:** die Bausteine, die das Glossary bereits aus dem Intranet übernommen hat (`ui/*` auf Basis shadcn/Radix,
  Data-Grid, Begriff, Theme-Bereich, Layouts), in der Reihenfolge, in der ein zweites Modul sie braucht.
- **Übernahme mit Herkunft:** Kopfkommentar `Übernommen aus sek-intranet <Pfad> @ <Commit>`, Liste im Repo; keine
  Namen, Texte, Pfade, Rechte oder das Branding der Schule; Lizenz der übernommenen Teile geprüft (das Intranet ist
  privat, das Paket öffentlich).
- **Farbneutral:** Bausteine nutzen nur Tokens (`bg-primary`, `text-muted-foreground` …), nie feste Farbwerte.
- **Musterseite:** Die GUI-Prototypen wandern mit den Bausteinen in EduKSX-UI, als eigene Testseite (Vite + React,
  GitHub Pages, kein Storybook; DS7). Jeder UI-Entscheid wird dort hell und dunkel in allen Pflicht-Ansichten (DS9)
  sichtbar gemacht.

## 5. Themes (BESCHLOSSEN)

| Theme | Wer | Regel |
| --- | --- | --- |
| **EduKSX - Orange (Standard)** | alle | aus `tokens.json`, nicht änderbar ausser im Code; hell CI-Orange `#FF8A00` auf Flächen, `#D97400` für dünne Markierungen (DS19) |
| **EduKSX - Blau** | alle | mitgeliefert (DS11), hell und dunkel, wählbar; Primär hell `#007BB6` (Markenblau `#007EBB` erreicht mit Weiss nur 4,47 : 1) |
| **EduKSX - Violett** | alle | mitgeliefert (DS11), hell und dunkel, wählbar; Markenfarbe `#7952B3` / `#B59AFF` |
| **EduKSX - Neutral** | alle | mitgeliefert (DS11), hell und dunkel, wählbar; `#222222` / `#F2F5F8` |
| **Theme der Organisation** | Admin der Organisation | ganzes Theme (alle bekannten Tokens, hell und dunkel); gespeichert werden nur Abweichungen |

- **Mitgeliefert (DS11, Idee EduKSX-UI #18, erweitert mit EduKSX-UI #105 am 06.12.2026):** je Farbe der Wortmarke ein
  Theme, Standard «EduKSX - Orange» plus Blau, Violett und Neutral. Die Wortmarke bleibt in jedem Theme in den CI-Farben.
  Hoher Kontrast ist kein Theme, sondern der Kontrastmodus (DS19); jedes Theme bringt dafür eigene Werte im eigenen
  Farbton mit. Definiert in `tokens/themes.json` von EduKSX-UI und dort durch die Kontrastprüfung abgesichert. Weitere Themes legt die
  Organisation an; der Admin der Organisation gibt frei, welche Themes zur Wahl stehen, die Person wählt aus dieser
  Liste.
- Nur **bekannte Tokens** und nur `#rrggbb` werden gespeichert und ausgegeben (Technik Intranet `Themes::GROUPS`).
- Ein Theme der Organisation lässt sich erst **aktivieren, wenn die Kontrastprüfung bestanden ist** (strenger als heute im
  Intranet, wo sie nur warnt).
- Es gilt im **Kontext der Organisation** (isolierte Instanz; in zentralen Modulen bei angemeldeten Personen der
  Organisation bzw. in ihrer Organisations-Darstellung). Öffentliche Seiten zentraler Module ohne Organisationskontext
  bleiben im Standard.
- **Unverändert bleiben:** EduKSX-Wortmarke und Signets (Farben nach CI), Fokus-Sichtbarkeit, Statusbedeutung
  (Erfolg, Warnung, Fehler immer mit Symbol und Text). **Marke links oben** (KONZEPT-MARKE M3, EduKSX-UI): entweder die
  EduKSX-Wortmarke des Moduls oder ein **eigenes Logo der Instanz** (White-Label, alle Module); MarKusSXCH nur in der
  Signatur «Developed by MarKusSXCH». Die Signatur ist eingeschaltet; der Admin der Instanz darf sie abschalten (M4).
- Hell, dunkel oder System wählt die Person (DS8).
- **Ausnahme Codex-Einbettung (DS14):** Für die auf der Homepage einer Gemeinde eingebettete Rechtssammlung darf die
  Gemeinde eigenes CSS hinterlegen (geprüft beim Speichern, wirkt nur im Baustein, Kontrastprüfung warnt). Codex selbst
  und seine Administration bleiben bei DS4 ([KONZEPT-CODEX.md](https://github.com/MarkusKeller8200/EduKSX-Codex/blob/main/docs/KONZEPT-CODEX.md) §4.2).

**Intranet (BESCHLOSSEN):** Das Intranet stellt auf `@eduksx/ui` und den Standard «EduKSX» um; das heutige Aussehen
(Farben der Sekundarschule Bülach, Open Sans) bleibt als **Theme der Instanz** erhalten. Umsetzung als Issue im
Intranet (#83), nicht rückwirkend.

## 6. Seiten und Texte (BESCHLOSSEN, aus dem Glossary)

- Breiten: darstellungsoptimiert 1152 px, breit 1536 px, voll; Fliesstext auf Lesebreite (`max-w-prose`) (Glossary
  DEC-023).
- Kopfzeile auf Website und Administration gleich: Wortmarke, Modulwechsel, Suche, Ansicht, Farbschema, Person. Module mit Seitenleiste: Wortmarke, Sprache und Person dürfen in der Seitenleiste stehen (DS31).
- **Farbschema (DS8, Idee EduKSX-UI #17):** Jedes Modul bietet in der Kopfzeile rechts den Umschalter Hell / Dunkel /
  Wie System mit den Symbolen Sonne, Mond und Sonne-Mond an (Baustein `ColorSchemeToggle`, Hook `useColorScheme`).
  Vorgabe «Wie System», gespeichert je Browser.
- **Ansichten (DS9, Idee EduKSX-UI #19):** Jedes Modul bietet auf dem Desktop die Ansichten Darstellungsoptimiert,
  Breit und Voll sowie Vollbild an (Bausteine `ViewWidthToggle`, `FullscreenButton`), Vorgabe Darstellungsoptimiert.
  Jede Oberfläche wird in den **Pflicht-Ansichten** geprüft: Handy hoch und quer, Tablet hoch und quer,
  Darstellungsoptimiert, Breit, Voll, jeweils hell und dunkel. Die Testseite von EduKSX-UI schaltet sie direkt um.
- **Seitenbreite verbindlich (DS15, EduKSX-UI #70):** Alle Module übernehmen das Konzept der Ansicht aus EduKSX-Glossary:
  drei Stufen Darstellungsoptimiert (1152 px, Vorgabe), Breit (1536 px), Voll («Mobil» entfällt seit 25.12.2026, #458;
  die Handy-Fassung zeigt die Gerätevorschau, DS40); Höchststufe je
  **Seitenart** (ergänzt 16.12.2026, EduKSX-UI #215): Info-Seiten bis Breit, Arbeitsseiten (Eingaben, Formulare,
  Detailseiten, Tabellen, Listen) bis Voll, schmale Seiten (Anmeldung, Konto) immer 1152 px; Wahl nur im Browser gespeichert;
  ohne EduKSX-Plattform lauffähig. Weniger Stufen oder andere Breiten nur mit Entscheid in EduKSX-UI
  (KONZEPT-TOKENS 4.3).
- **Farbschema verbindlich (DS16, EduKSX-UI #71):** Hell / Dunkel / Wie System (DS8), gespeichert nur in
  `localStorage` unter `eduksx:farbschema` bzw. `eduksx:ansicht` in allen Modulen (#72), kein Cookie; Skript gegen Aufblitzen aus `@eduksx/ui`; PDFs immer hell. Zugänge für Externe haben
  dieselben Umschalter für Ansicht und Farbschema wie alle anderen (KONZEPT-TOKENS 4.4).
- **Symbole (DS10, Idee EduKSX-UI #20):** Bediensymbole aus Lucide (ISC), Modul-Icons aus dem EduKSX-Set; Symbol-Knöpfe
  immer mit `aria-label`, gleichlautendem Tooltip und bei Umschaltern `aria-pressed`; jede Option eines Umschalters
  mit eigenem Symbol; Warnung, Fehler und Erfolg immer mit Symbol und Text. Feste Zuordnungen und Grössen regelt
  KONZEPT-MARKE §6 in EduKSX-UI.
- **GUI-Profile (DS12, Idee EduKSX-UI #23):** Nicht jede Oberfläche braucht dasselbe. Unterschieden wird nach Art des
  Moduls (intern für eine Organisation, öffentlich, reine Mobilnutzung) und nach Art der Ansicht (Webseite, Anwendung,
  Administration; in der Administration ist eine dichtere, komplexere Oberfläche erlaubt). Die Regeln je Profil stehen
  als Tabelle im Guideline-Text von EduKSX-UI; keine eigene Technik (kein Profil-Attribut, keine eigenen Tokens).
- Schweizer Schreibweise, Datum `DD.MM.YYYY`, Zeit `HH:MM:SS` (DB D2); keine Entscheidnummern in Anzeigetexten.

## 7. Prüfung (BESCHLOSSEN)

- Kontrasttest der Tokens und jedes Themes (CI und beim Aktivieren).
- **axe-core** auf den Hauptseiten jedes Moduls im Endtest vor jeder Beta und jedem Release (z. B. über Playwright;
  KONZEPT-QUALITAET §4a, QZ5 vom 17.12.2026, vorher bei jedem Push); Befunde «serious» und «critical»
  lassen den Endtest scheitern, «moderate» und «minor» erscheinen als Warnung (DS7). In EduKSX-UI prüft axe-core
  jede Seite der Testseite (EduKSX-UI #14).
- Abnahmecheckliste des CI-Manuals (§ 13) in der PR-Vorlage jedes Moduls.

## 8. Entscheide

| Nr. | Frage | Entscheid | Status |
| --- | --- | --- | --- |
| DS1 | Quelle für Aussehen und Bedienung | CI für Aussehen, Intranet/`@eduksx/ui` für Bedienung; Barrierefreiheit vor | BESCHLOSSEN 22.11.2026 |
| DS2 | Token-Quelle | `tokens.json` (DTCG) mit Build | BESCHLOSSEN 22.11.2026 |
| DS3 | Ort von `@eduksx/ui` | eigenes Repo EduKSX-UI, MIT | BESCHLOSSEN 22.11.2026 |
| DS4 | Anpassung durch Organisationen | ganzes Theme, nur bekannte Tokens, aktivierbar erst nach bestandener Kontrastprüfung; Farben der Wortmarke unverändert; links oben EduKSX-Wortmarke oder eigenes Logo der Instanz (KONZEPT-MARKE M3), Signatur abschaltbar (M4) | BESCHLOSSEN 22.11.2026 |
| DS5 | Intranet | EduKSX-Standard, SekBülach als Theme der Instanz | BESCHLOSSEN 22.11.2026 |
| DS6 | Farbe je Modul | keine; Unterscheidung über Icons | BESCHLOSSEN 22.11.2026 |
| DS7 | axe-core sofort als Fehler oder zuerst als Warnung; Musterseite (Storybook o. Ä.) | «serious»/«critical» sofort Fehler, Rest Warnung; Musterseite als eigene Testseite in EduKSX-UI (kein Storybook) | BESCHLOSSEN 22.11.2026 |
| DS8 | Farbschema-Umschalter in allen Modulen (Idee EduKSX-UI #17) | Pflicht, Hell / Dunkel / Wie System mit Symbolen, Baustein `ColorSchemeToggle` | BESCHLOSSEN 22.11.2026 |
| DS9 | Ansichten und Testumgebung (Idee EduKSX-UI #19) | Desktop-Ansichten Darstellungsoptimiert, Breit, Voll und Vollbild Pflicht; Pflicht-Ansichten zum Prüfen Handy/Tablet hoch und quer plus Desktop | BESCHLOSSEN 22.11.2026 |
| DS10 | Icon-Konzept (Idee EduKSX-UI #20) | Lucide für Bedienung, EduKSX-Set für Module, Regeln aus Glossary; Einzelheiten KONZEPT-MARKE §6 | BESCHLOSSEN 22.11.2026 |
| DS11 | Mitgelieferte Themes (Idee EduKSX-UI #18) | Je Wortmarkenfarbe ein Theme: EduKSX - Orange (Standard), - Blau, - Violett, - Neutral (EduKSX-UI #105, 06.12.2026; Hoher Kontrast seit 06.12.2026 als Kontrastmodus, DS19, im Farbton des Themes); weitere je Organisation, Auswahl durch die Person aus den vom Org-Admin freigegebenen | BESCHLOSSEN 22.11.2026 |
| DS12 | GUI-Profile nach Modul- und Ansichtsart (Idee EduKSX-UI #23) | Regeltabelle im Guideline-Text von EduKSX-UI, ohne eigene Technik | BESCHLOSSEN 22.11.2026 |
| DS13 | GUI-Tester (Idee EduKSX-UI #21) | Testseite von EduKSX-UI wird zum GUI-Tester ausgebaut: Erscheinungsbild, Themes in der Vorschau, je Baustein Beispiele, Versionen und Status, Überarbeitung, Wünsche (Regeln aus dem Intranet übernommen, nicht verlinkt) | BESCHLOSSEN 22.11.2026 |
| DS14 | Eigenes CSS für eingebettete Inhalte bei Dritten | Ausnahme zu DS4 nur für die Codex-Einbettung auf Gemeinde-Homepages; CSS geprüft, im Baustein gekapselt, Kontrastprüfung warnt; Verantwortung bei der Gemeinde ([Codex](https://github.com/MarkusKeller8200/EduKSX-Codex/blob/main/docs/KONZEPT-CODEX.md) CX4) | BESCHLOSSEN 26.11.2026 |
| DS15 | Seitenbreite (Ansicht) für alle Module (EduKSX-UI #70, Vorschlag Registry AD19) | Konzept von EduKSX-Glossary verbindlich: drei Stufen Darstellungsoptimiert (Vorgabe) / Breit / Voll; «Mobil» entfällt, weil es die Seite nur schmal machte und nicht die Handy-Fassung zeigte (EduKSX-UI #365, dafür Gerätevorschau DS40). Höchststufe je Seitenart: Info bis Breit, Arbeitsseiten (auch Formulare und Detailseiten) bis Voll, schmale Seiten immer darstellungsoptimiert (`viewWidthClass(view, kind)`, ergänzt mit EduKSX-UI #215, Wunsch Registry #303), nur `localStorage`, ohne Plattform; Einzelheiten EduKSX-UI KONZEPT-TOKENS 4.3 | BESCHLOSSEN 06.12.2026, Seitenart ergänzt 16.12.2026 (Auftrag Markus), drei Stufen seit 25.12.2026 (im Chat, #458) |
| DS16 | Farbschema-Speicherung und Zugänge für Externe (EduKSX-UI #71, Vorschlag Registry AD20/AD21) | Weg der Registry verbindlich: nur `localStorage` mit gleichem Speicher in allen Modulen (`eduksx:ansicht`, `eduksx:farbschema`, EduKSX-UI #72), kein Cookie, Skript gegen Aufblitzen, PDFs immer hell; Externe ohne Einschränkung (Ansicht und Farbschema umschaltbar); Glossary stellt um | BESCHLOSSEN 06.12.2026 |
| DS17 | Kleinzahlregel in Statistiken (EduKSX-UI #73, Vorschlag Registry U33) | Pflicht für jedes Modul, das in Statistiken Personen zählt: Baustein `StatCount` («< 5» für 1–4, «–» für sekundär unterdrückte Zellen, 0 sichtbar), Schwelle je Modul mit Vorgabe 5, Unterdrückung im Backend, gilt für jede Ausgabe; Einzelheiten EduKSX-UI KONZEPT-BAUSTEINE 2.8 | BESCHLOSSEN 06.12.2026 |
| DS18 | Schuljahr (EduKSX-UI #74, Vorschlag Registry U36) | Pflicht für alle Module mit Schuljahren: kurz «SJ 27/28», lang «Schuljahr 2027/28»; gespeichert nur das Startjahr; Stichtag je Modul (Vorgabe 1. August), Quelle einmalig durch den Admin (eigene Einstellung oder zentrales Modul, holen/abgleichen); TS in `@eduksx/ui`, PHP als Muster; EduKSX-UI Guideline §6.1 | BESCHLOSSEN 06.12.2026 |
| DS19 | Primärfarbe hell und Kontrastmodus (EduKSX-UI PR #97, geändert mit EduKSX-UI #286) | Theme «EduKSX - Orange» hell, in allen Modulen: **CI-Orange `#FF8A00` auf Flächen** mit dunkler Schrift `#222222` (`primary`, 6,73 : 1; z. B. Knöpfe, Abzeichen, Zähler, gewählter Tag); **`#D97400` nur für dünne Markierungen** (neues Token `primary-mark`, 3,26 : 1 auf Weiss; z. B. Reiterstrich, Schalter, Kontrollkästchen, Fortschritt, aktiver Menüpunkt, Rahmen). Die Fläche selbst hebt sich mit 2,36 : 1 nur schwach von Weiss ab; erkennbar ist das Element an seiner Schrift, darum trägt eine Fläche in `primary` immer Text oder Symbol in `primary-foreground` und ist nie der einzige Hinweis auf einen Zustand. Ersetzt `#D97400` als `primary` hell (06.12.2026). Dunkler Modus (`#FF8A00`), Kontrastmodus und die übrigen Themes bleiben gleich. Verworfen: CI-Orange überall mit dunkler Kontur (wirkt härter, mehr Umbau) und CI-Orange überall ohne Ausgleich (dünne Teile unter 3 : 1). Eigener Kontrastmodus wie GUI-EX: Schalter `ContrastToggle`, `localStorage` `eduksx:kontrast`, Attribut `data-kontrast="an"`, Primär hell `#A85400` mit weisser Schrift | BESCHLOSSEN 06.12.2026, Orange hell geändert 25.12.2026 (Markus, Variante A, per Kachel) |
| DS20 | Erscheinungsbild aus GUI-EX (EduKSX-UI #107, geändert mit EduKSX-UI #287) | **Wählbare Stile neben dem Theme**, Name der Umschaltung «Stil»: Start mit **Klassisch** (heutiges Aussehen), **Campus** und **Bühne**; später Clay und Glas; Papier nicht vorgesehen. Campus und Bühne dürfen **Space Grotesk für Titel** nutzen, Fliesstext bleibt in jedem Stil Inter. Ersetzt «vorerst keine wählbaren Stile» (06.12.2026). **Technik:** je Stil ein Satz Token-Werte über denselben Bausteinen, `data-stil` am Wurzelelement oder an einem Bereich, gespeichert unter `eduksx:stil`; ein Stil setzt keine Farb-Tokens. **Modul-Symbole** als eigene Einstellung: Wie Stil (Vorgabe), Klar, Campus 2D, Campus 3D; «Wie Stil» heisst im Stil Campus Campus 2D, sonst Klar. **Startbild** für öffentliche Seiten als Baustein `PublicHero`, je Stil eine Darstellung. **Vorgabe** Klassisch; Modul oder Organisation legt Vorgabe und freigegebene Stile fest, die Person darf wechseln. Kontrastmodus vor Stil: keine Verläufe und Schatten. Umgesetzt mit EduKSX-UI #296, Regeln dort in KONZEPT-OBERFLAECHE §2.1a. **Theme = Akzent**, nur die Themes je Wortmarkenfarbe (DS11), kein Grün/Rot als Hauptfarbe; Kopfzeile Farbschema, Ansicht, Kontrast; Fenster «Erscheinungsbild» (`AppearanceDialog`) für Theme, Dichte, Bewegung, Transparenz und «Auf Vorgabe zurücksetzen»; Speicher nur `localStorage` `eduksx:*` wie DS15/DS16; Rangfolge Kontrast vor Theme vor Dichte; Druck immer hell, Standard, Normal | BESCHLOSSEN 06.12.2026, wählbare Stile und deren Technik 25.12.2026 (Markus, per Kachel und im Chat) |
| DS21 | Informationsdichte (EduKSX-UI #107) | Schalter der Person: Kompakt / Normal (Vorgabe) / Komfortabel, `eduksx:dichte`, `data-dichte`; verschiebt die Grunddichte des Profils (DS12) um eine Stufe; Kompakt nur ab `desk`, nie auf Touch, nicht auf öffentlichen Leseseiten | BESCHLOSSEN 06.12.2026 |
| DS22 | Animationen und Transparenz (EduKSX-UI #107) | Schalter «Animationen reduzieren» (`eduksx:bewegung`, zusätzlich zu `prefers-reduced-motion`) und «Transparenz deaktivieren» (`eduksx:transparenz`), beide über jedem Theme | BESCHLOSSEN 06.12.2026 |
| DS23 | Suche und Befehle (EduKSX-UI #108) | Baustein `CommandPalette`, **Pflicht in jedem Modul**: `Ctrl/⌘ K` und `/`, Lupe in der Kopfzeile; Treffer liefert das Modul, nur Erlaubtes; gemeinsamer Suchdienst ZU PRÜFEN (Core) | BESCHLOSSEN 06.12.2026 |
| DS24 | Bedienmuster je Art der Arbeit (EduKSX-UI #109–#111) | Regeln aus GUI-EX in EduKSX-UI `docs/KONZEPT-OBERFLAECHE.md`: Startseite Kacheln **und** Cockpit (ohne festen Dunkel-Stil); Arbeitsfläche optional ab grossem Bildschirm (Breit/Voll); Tabelle/Raster, Dossier mit Tabs (max. 8), Detailspalte und Zeitstrahl als Regeln. Als Bausteine vorhanden: Tabelle `DataTable`, Dossier `RecordTabs`, `RecordSections` und `ProtectedValue` (EduKSX-UI #391, ab 0.17.0); weitere erst bei Bedarf eines Moduls (Zeitstrahl mit Planner/Flow). **Wechsel der Ansicht** (Liste, Karten, Kalender, Zeitstrahl, Dichte): Auswahl, Suche, Filter, Sortierung und nicht gespeicherte Eingaben bleiben erhalten; lässt sich etwas in der neuen Ansicht nicht zeigen, sagt ein Hinweis, was fehlt (EduKSX-UI #396) | BESCHLOSSEN 06.12.2026, Bausteine und Wechsel der Ansicht ergänzt 26.12.2026 (Auftrag Markus, #460) |
| DS25 | GUI-Prototypen live auf DEV (EduKSX-UI #131, Ausbau von DS13) | Lebenszyklus je Baustein (Entwicklung → Prüfung → Freigegeben, ~~SemVer je Baustein~~ Paketversion nach DS36, eine offene Version, Verlauf) mit Reitern Beispiele, Versionen & Status, Überarbeitung, **Verwendet in**, Wünsche; Arbeitsstand in **SQLite auf dem eigenen DEV-Server**, freigegebener Stand per PR als `stand.json` ins Repo (GitHub Pages und Module lesen nur diesen); Betrieb als Docker-Abbild, von Markus ausgerollt, nie PROD/TEST; alle 41 Bausteine aus dem INTRANET werden übernommen (Meilenstein 0.7.0); Einzelheiten EduKSX-UI KONZEPT-BAUSTEINE §6 | BESCHLOSSEN 07.12.2026 |
| DS26 | Zustände der Bausteine (EduKSX-UI #141, externer Komponentenkatalog) | Zustandsliste in EduKSX-UI KONZEPT-MARKE 5.4 erweitert: zu Normal, Hover, Fokus, Gedrückt, Deaktiviert kommen Ausgewählt, Angehakt, Teilweise, Aufgeklappt/Zugeklappt, Nur lesen, Pflicht, Ungültig, Erfolg, Warnung, Leer, Lädt, Wartet, Offline, Wird gezogen, Ablageziel; je Baustein die sinnvollen Zustände im GUI-Tester prüfbar | BESCHLOSSEN 07.12.2026 |
| DS27 | Fehlende Grundlagen (EduKSX-UI #142–#144, externer Komponentenkatalog) | Ebenen-Skala als Tokens `layer.*` (kein fester z-index im Code), gemeinsame Druckregeln im Paket (hell, ohne Bedienelemente, unabhängig von Theme und Kontrast) und Bildvergleichstests jedes Bausteins in der CI (Referenzbilder im Repo, bewusst aktualisiert) | BESCHLOSSEN 07.12.2026 |
| DS28 | Seitenmuster (EduKSX-UI #146–#149, externer Komponentenkatalog) | Ausgewählte Seitenmuster ins UI-Konzept (KONZEPT-OBERFLAECHE): Liste, Detail, Liste mit Detail, Formular, Assistent, Einstellungen, Suchtreffer, Import/Export; ergänzt Startseite und Tabelle aus DS24; eigener Meilenstein 0.8.0 | BESCHLOSSEN 07.12.2026 |
| DS29 | Umgang mit dem externen Komponentenkatalog (EduKSX-UI #145, #150–#156) | Kein Komplett-Bau: Planner-Bausteine (Kalender, Termine, Zeitstrahl/Ressourcen, Stundenplan) und KI-Bausteine (Unterhaltung, Nachvollziehbarkeit, Datenschutz und Freigabe) vorgezogen in Meilenstein 0.9.0; alles Übrige als Lückenliste (EduKSX-UI `docs/KATALOG-LUECKEN.md`), gebaut erst bei Bedarf eines Moduls; weiterhin ein Paket `@eduksx/ui` (DS3), Stile aus dem Katalog werden nicht übernommen (wählbare Stile regelt DS20) | BESCHLOSSEN 07.12.2026 |
| DS30 | Neue Version anzeigen (EduKSX-UI #162) | Alle Module legen beim Bauen `version.json` (Version, Stufe, Build) ab; die geöffnete App fragt sie regelmässig ab und zeigt bei neuer Version das Banner «Neue Version verfügbar» mit «Neu laden» und «Später», **nie automatisch neu laden**; Baustein `NewVersionNotice` in `@eduksx/ui`, Regel EduKSX-UI KONZEPT-BAUSTEINE 2.48 | BESCHLOSSEN 07.12.2026 |
| DS31 | Seitenleiste aus dem Menü des INTRANET (EduKSX-UI #174) | `SideNav` in drei Varianten **Fläche** (getönt aus Token, Schrift in Textfarbe), **Balken** (Vorgabe) und **Schlicht** (seit 25.12.2026, EduKSX-UI #362: ohne Farbe je Hauptmenü, Untergruppen als Zwischentitel), das Modul wählt eine für alle Gruppen; Farben nur aus Tokens; Steuerung «Alle auf-/zuklappen» und «Nur ein Menü offen», Zustand je Browser, höchstens drei Ebenen, Symbolleiste, Breite 200–480 px, überlagernd, Wischen auf dem Handy. Module mit Seitenleiste dürfen **Wortmarke oben und Sprache und Person unten in der Seitenleiste** zeigen (schlankere Kopfzeile) und **zusätzlich eine Version-Box** (Version, Stufe, Commit); `AppFooter` bleibt Pflicht. **Menü oben:** Vorgabe bleibt die Seitenleiste; ein Menü oben (`NavMenu`) ist nur erlaubt mit **höchstens sechs Hauptpunkten und einer Unterebene**, wenn das Modul nicht absehbar wächst; auf dem Handy steht es im Menü der Kopfzeile. Regeln EduKSX-UI KONZEPT-BAUSTEINE §2.17a (Seitenleiste) und §2.17b (Menü oben, EduKSX-UI #416), GUIDELINE §4.1/§4.2 | BESCHLOSSEN 08.12.2026, Variante Schlicht 25.12.2026 (Markus, #453), Menü oben 26.12.2026 (Kachel, #462) |
| DS32 | Fachbausteine aus EduKSX-Prototyp und Rest aus dem INTRANET (EduKSX-UI #183–#187) | Was mehrere Modul-Prototypen (Staffing, Flow, Codex, Sign, Time, AI) je selbst bauen oder im INTRANET allgemein vorhanden ist, kommt als Baustein in `@eduksx/ui`, Regeln im UI-Konzept (nicht nur verlinkt): Rechtsverweis und Gesetzesansicht, Prüfergebnis vor Freigabe, Freigabeweg (Vier-Augen, Stellvertretung, Ablehnen nur mit Begründung), Eingang «Für Sie» und Glocke, Soll/Ist/Saldo mit Vorzeichen, Funktionendiagramm A/E/V/M, Ablage (Ordnerbaum, Dateiliste), Abgleich/Offline und App installieren, Markdown ohne HTML, Löschen nur mit Rückfrage, Kurzbezeichnung, Seitenmuster «Entwickler». Modulspezifisch bleibt die Stempeluhr (Time). Regeln EduKSX-UI KONZEPT-BAUSTEINE 2.60–2.71, KONZEPT-OBERFLAECHE §3.16; Meilenstein 0.10.0 | BESCHLOSSEN 08.12.2026 |
| DS33 | Baustein-Kennung und KI-Anweisung (EduKSX-UI #191) | Jeder Baustein der Testseite trägt eine eindeutige, stabile Kennung `EDX-UI:<seite>` bzw. `EDX-UI:<seite>/<beispiel>` (Seite = Adresse der Testseite, Beispiel = Beschriftung); «Für KI kopieren» liefert eine fertige Anweisung (Paket, Import, Muster, Konzept, Regeln). Die KI eines Moduls baut den Baustein damit aus `@eduksx/ui` ein, nie nachgebaut, und setzt die Kennung als Kommentar in den Code. Regel EduKSX-UI KONZEPT-BAUSTEINE §6.9 | BESCHLOSSEN 09.12.2026 (Format wie vorgeschlagen, mit dem Merge bestätigt) |
| DS34 | Bausteine nur über Tokens, kleine Schrift in dichten Rastern (EduKSX-UI #193) | Alle Bausteine nehmen Farben, Grössen und Bewegungen nur aus `tokens/tokens.json` (tokens.css/theme.css): keine festen Farben, keine Tailwind-Palette, keine Schriftgrösse in px, keine eigenen Style-Blöcke (Ausnahme `@page`); ein Test wacht über alle Bausteine. Neue Tokens für Auswahlwerte (`value-*`) und Konsole (`console*`). Ausnahme zur 12-px-Grenze: Token `font.size.2xs` (11 px, Klasse `text-2xs`) nur für dichte Raster (Kalender, Stundenplan, Planner, Stempel, Tastenkürzel), bei Dichte «komfortabel» 12 px; nie für Fliesstext. Regel EduKSX-UI KONZEPT-TOKENS §2.3 | BESCHLOSSEN 09.12.2026 (Markus: eigener zentraler Eintrag, 11 px) |
| DS35 | Lucide-Bediensymbole über `@eduksx/ui` (EduKSX-UI #195) | `lucide-react` ist Abhängigkeit von `@eduksx/ui` (eine Version für alle Module) und wird über den Einstieg `@eduksx/ui/lucide` weitergereicht; Module importieren Bediensymbole nur noch von dort, nicht direkt aus `lucide-react`. Die Nutzung meldet kein Modul von Hand: das Skript «Verwendet in» erfasst wöchentlich je Modul, welche Symbole wo genutzt werden, die Testseite zeigt sie je Modul (wie die Icon-Bundles) und führt direkte Importe als «noch umstellen». Löst «Lucide ist Abhängigkeit des Moduls» aus KONZEPT-MARKE §6.2 ab. Regel EduKSX-UI KONZEPT-MARKE §6.2 | BESCHLOSSEN 09.12.2026 (Markus, Karte: automatisch erfasst) |
| DS36 | Änderungen an die Module melden (EduKSX-UI #197) | Module binden das ganze Paket `@eduksx/ui` ein; es gilt **nur die Paketversion**, **keine Versionsnummer je Baustein** (ersetzt «SemVer je Baustein» aus DS25, Lebenszyklus mit Status, Verlauf, Wünschen und Überarbeitung bleibt). **SemVer streng:** Korrektur = Patch, Neues = Minor, Änderung, die ein Modul anpassen muss = Major (vor 1.0.0 Minor), per Test geprüft. Jeder CHANGELOG-Eintrag nennt die Kennung `EDX-UI:<seite>` (DS33), Pflichtanpassungen beginnen mit «**Übernahme nötig:**». «Geändert in X.Y.Z» je Baustein entsteht **automatisch** aus dem CHANGELOG (`release.py set` macht aus «Unveröffentlicht» die Version), sichtbar im Seitenkopf der Testseite und auf «Änderungen für Module». Nach einem Release erhält jedes Modul einen Update-PR mit den Einträgen zu den Bausteinen, die es nutzt («Verwendet in»); Dependabot erkennt die tgz-Adresse nicht, darum eigener Ablauf (Umsetzung in den Modulen nach Rückfrage). Einzelheiten EduKSX-UI KONZEPT-BAUSTEINE §6.10 | BESCHLOSSEN 09.12.2026 |
| DS37 | Ausrichtung der Seite (EduKSX-UI #212) | Zweite Einstellung neben der Seitenbreite (DS15): **Automatisch** (Vorgabe: links, wenn das Modul eine Navigation links hat, z. B. Seitenleiste nach DS31, sonst zentriert) / **Zentriert** / **Links**; wirkt nur, wenn die Seite schmaler als das Fenster ist (nicht bei «Voll»); darstellungsoptimierte Seiten und Fusszeile folgen; die Person wählt im Fenster «Erscheinungsbild» (DS20) und kann dort **«Ausrichtung in der Kopfzeile zeigen»** einschalten (drei Knöpfe neben der Breite, `ViewAlignToggle`, `eduksx:ausrichtung-kopfzeile`, Vorgabe aus); «Auf Vorgabe zurücksetzen» stellt «Automatisch» ein und blendet die Knöpfe aus; Speicher nur `localStorage` `eduksx:ausrichtung` wie DS15/DS16; Baustein `useViewAlign`/`viewAlignClass` in `@eduksx/ui`, Regel EduKSX-UI KONZEPT-TOKENS 4.3a | BESCHLOSSEN 13.12.2026 (Markus: Variante A Erscheinungsbild, Kopfzeile zuschaltbar) |
| DS38 | Verbindlichkeit für Module (KONZEPT-MARKE M0, EduKSX-UI) | Module folgen dem UI-Konzept (dieses Konzept, KONZEPT-MARKE und KONZEPT-BAUSTEINE in EduKSX-UI). Eine Abweichung gibt es nur nach globaler Prüfung, mit Begründung im Modul und Eintrag im Abweichungsregister (KONZEPT-MARKE); sie wird vor jedem Meilenstein des Moduls überprüft | BESCHLOSSEN 22.11.2026 (M0), hier nachgeführt 18.12.2026 (#89) |
| DS39 | Entwicklermodus: UI-Bausteine sichtbar machen (EduKSX-UI #280, #281) | Jeder sichtbare Baustein aus `@eduksx/ui` trägt seine Kennung nach DS33 selbst als Attribut `data-edx="<seite>"` (ohne `/<beispiel>`). Eine Anzeige als eigener Einstieg im Paket, erst beim Einschalten geladen, zeigt die Bausteine einer Seite in drei Ansichten: **Hover** (Vorgabe), **Rahmen**, **Liste**. Eigene Bausteine des Moduls erscheinen gestrichelt mit dem Tag «Modul», soweit sie `data-slot` tragen. Einschalten über die Suche (DS23). Nur in **DEV und TEST**, nie in PROD, und nur mit dem Recht `system.develop` (KONZEPT-ROLLEN §4); der Server des Moduls entscheidet, ohne Freigabe fehlt der Befehl und die Anzeige wird nicht geladen. Das Attribut bleibt in PROD im HTML, damit TEST und PROD denselben Build verwenden; es nennt nur öffentliche Bausteinnamen. Der Modus liest nur Kennung, Name und Variante, nie Inhalte, und sendet nichts. Verworfen: nur `data-slot` auswerten (Herkunft nicht erkennbar), React-Interna auslesen (im Build gekürzte Namen), Browser-Erweiterung | BESCHLOSSEN 24.12.2026 (Markus, Variante A, im Chat); Name des Rechts per Kachel |
| DS40 | Gerätevorschau (EduKSX-UI #365) | Entwickler sehen die aktuelle Seite eines Moduls als Handy oder Tablet, hoch und quer, mit dem Umschalter direkt neben dem Modulnamen (`DevicePreview` in `brandActions`). Die Seite läuft in Gerätegrösse in einem `iframe` mit derselben Sitzung, damit die echten Umbrüche gelten; nicht gespeicherte Eingaben kommen nicht mit. Freigabe wie DS39: nur **DEV und TEST**, nie PROD, nur mit dem Recht `system.develop`, der Server des Moduls entscheidet. Kein Ersatz für die Prüfung am echten Gerät. Einzelheiten EduKSX-UI KONZEPT-BAUSTEINE §2.79 | BESCHLOSSEN 25.12.2026 (im Chat, #458) |
| DS41 | Farben für den Bearbeitungsstand (EduKSX-UI #453) | Eine Farbe bedeutet in allen Modulen dasselbe: **Offen** Grau, **Geplant** gestrichelt ohne Fläche, **In Arbeit** Blau, **Erledigt** Grün, **Frist naht** Orange, **Überfällig** Rot. Immer Farbe, Symbol **und** Text. Fachliche Stände erhalten keine neue Farbe, sondern die passende Bedeutung und ein eigenes Symbol; «Mit Rückfrage» ist Blau mit Fragezeichen. Baustein `StatusBadge`; Einzelheiten EduKSX-UI GUIDELINE §2.1 und KONZEPT-BAUSTEINE §2.39a | BESCHLOSSEN 27.12.2026 (Kachel, #464) |
| DS42 | Ort der Eingabe auf grossen Bildschirmen (EduKSX-UI #468, #469) | **Eingabefenster:** ab 1280 px Fensterbreite schmale beim Auslöser (unterhalb, sonst oberhalb, sonst in der Mitte), breite in der Mitte; darunter am rechten Rand. Hilfe, Filter und Details bleiben am Rand. **Liste mit Eingabe:** ohne Auswahl ganze Breite, danach fährt die Eingabe von rechts herein (zwei Drittel zu einem Drittel), ab 1000 px Platz. **Breite:** eine für alle Seiten eines Moduls, nur `localStorage`, keine Personendaten. Einzelheiten: EduKSX-UI KONZEPT-BAUSTEINE §2.18 und §2.24a | BESCHLOSSEN 31.12.2026 (#488) |
| DS43 | Stil Glas und Verhalten bei Eingaben (EduKSX-UI #463, #476, #477) | **Stil Glas** als fünfter Stil neben Klassisch, Campus, Bühne und Clay, mit Symbolen Campus 2D; deckend bei «Transparenz deaktivieren», im Kontrastmodus und im Druck. **Ungespeicherte Eingaben:** Rückfrage auch bei «Zurück» und «Vor» des Browsers. **Heikle Aktionen:** erneute Bestätigung mit frischem Faktor (Passkey, wo Pflicht; über Ident nach FA4) über einen gemeinsamen Baustein; der Server entscheidet immer selbst. Einzelheiten: EduKSX-UI KONZEPT-OBERFLAECHE §2.1a, KONZEPT-BAUSTEINE §2.93 und §2.95 | BESCHLOSSEN 31.12.2026 (#503) |
| DS44 | Passkey-Ablauf im Browser aus `@eduksx/ui` (EduKSX-UI #498) | `@eduksx/ui` liefert den Ablauf im Browser für alle Module; bisher hatte jedes Modul seine eigene Datei. **(1) Umfang:** Aufgabe holen, Gerät fragen, Antwort zurückgeben, dazu die Liste der eigenen Passkeys. Das Modul schickt die Antwort selbst an seinen Server. **(2) Zuständigkeit:** Prüfung, Aufgabe (Challenge), Begrenzung der Versuche und Rechte bleiben bei Core und Modul; Sperren in der Oberfläche sind nur Anzeige (PK7). **(3) Herkunft:** Anfragen gehen nur an die eigene Herkunft, geprüft vor dem Lesen des XSRF-Cookies, ohne Weiterleitung. **(4) Daten:** Optionen und Antwort laufen unverändert durch, nichts wird gespeichert oder protokolliert (PK2). **(5) Meldungen** beim Anmelden verraten weder Konto noch Passkey (PK6). **(6) Einrichten und Entfernen** verlangen eine frische Bestätigung (DS43); das entscheidet der Server. **(7) Hinweise:** Vor dem Knopf stehen die Hinweise zu geteilten Geräten (PP4) und synchronisierten Passkeys (PK3). Für Lernende lässt sich der Hinweis anpassen und die Empfehlung eines zweiten Passkeys abschalten: kein privates Gerät, kein Weg übers Telefon (PL3). PK, PP und PL stehen in [KONZEPT-ANMELDUNG](KONZEPT-ANMELDUNG.md) §3a, §3d und §3e. Datenschutz: am 02.01.2027 durch den `privacy-reviewer` (KI-Agent, keine Rechtsauskunft) geprüft, «mit Auflagen», eingearbeitet in (2) bis (7). Einzelheiten: EduKSX-UI KONZEPT-BAUSTEINE §2.101 | BESCHLOSSEN 02.01.2027 (Kachel «Ja, Ablauf und Liste», #534); EduKSX-UI 🟢 Erledigt (EduKSX-UI #498, 0.20.0, experimenteller Einstieg); Auflagen (2) bis (7) Im Test, bis das Modul den Ablauf übernommen hat; Übernahme in den Modulen Offen, Auslöser: Update des Moduls auf 0.20.0, dabei Prüfung mit echten Geräten |

## 9. Verlauf

- 22.11.2026: Angelegt (#75); Entscheide DS1–DS6 im Chat.
- 22.11.2026: DS7 entschieden (Review EduKSX-UI PR #8); Ideen EduKSX-UI #17, #19, #20, #18, #23, #21 angenommen als DS8–DS13;
  Marke links oben nach KONZEPT-MARKE M3 (DS4-Abschnitt in §5).
- 26.11.2026: DS14 Ausnahme für die Codex-Einbettung (#119).
- 06.12.2026: DS15 Seitenbreite nach Glossary verbindlich für alle Module (EduKSX-UI #70; Registry passt AD19 an).
- 06.12.2026: DS16 Farbschema nur `localStorage`, Externe ohne Einschränkung (EduKSX-UI #71; Glossary entfernt Cookie, Registry AD20).
- 06.12.2026: DS17 Kleinzahlregel für Personen-Statistiken (EduKSX-UI #73).
- 06.12.2026: DS18 Schuljahr einheitlich (EduKSX-UI #74).
- 06.12.2026: DS20–DS24 Erscheinungsbild und Bedienmuster aus dem Prototyp GUI-EX (EduKSX-UI #107–#111; KONZEPT-OBERFLAECHE E1–E8 im Prototyp damit entschieden).
- 07.12.2026: DS25 GUI-Prototypen live auf DEV, SQLite mit Abgleich zu GitHub, alle 41 Bausteine aus dem INTRANET (EduKSX-UI #131).
- 07.12.2026: DS26–DS29 aus dem Abgleich mit einem externen Komponentenkatalog: Zustände, Ebenen/Druck/Bildvergleich, Seitenmuster, Planner- und KI-Bausteine vorgezogen, Rest als Lückenliste (EduKSX-UI #141–#156).
- 07.12.2026: DS30 Neue Version mit «Neu laden» für alle Module (EduKSX-UI #162, PR #165).
- 08.12.2026: DS31 Seitenleiste aus dem Menü des INTRANET (EduKSX-UI #174).
- 08.12.2026: DS32 Fachbausteine aus EduKSX-Prototyp und Rest aus dem INTRANET (EduKSX-UI #183–#187).
- 09.12.2026: DS36 Änderungen an die Module melden, nur Paketversion, «geändert in» automatisch aus dem CHANGELOG; DS25 angepasst (EduKSX-UI #197).
- 13.12.2026: DS37 Ausrichtung der Seite Automatisch / Zentriert / Links (EduKSX-UI #212).
- 16.12.2026: DS15 ergänzt um die Seitenart (Info bis Breit, Arbeitsseiten bis Voll, schmale Seiten), Formulare und Detailseiten dürfen neu «Voll» (EduKSX-UI #215).
- 18.12.2026: An KONZEPT-MARKE angeglichen (#89): DS4 mit Marke links oben und abschaltbarer Signatur (M3, M4), neu DS38 Verbindlichkeit für Module (M0).
- 24.12.2026: DS39 Entwicklermodus, der die verwendeten UI-Bausteine in den Modulen zeigt, nur DEV und TEST (EduKSX-UI #280, #281).
- 25.12.2026: DS19 geändert: Theme «EduKSX - Orange» hell mit CI-Orange `#FF8A00` auf Flächen, `#D97400` nur noch für dünne Markierungen (`primary-mark`, EduKSX-UI #286).
- 25.12.2026: DS20 geändert: wählbare Stile neben dem Theme (Klassisch, Campus, Bühne), Space Grotesk für Titel in Campus und Bühne (EduKSX-UI #287); DS29 angeglichen.
- 25.12.2026: DS20 ergänzt: Technik, Modul-Symbole, Startbild und Vorgabe der Stile (#450, umgesetzt mit EduKSX-UI #296).
- 27.12.2026: Entscheide vom 25. bis 27.12.2026 nachgeführt: DS15 drei Stufen (#458), DS24 Bausteine und Wechsel der Ansicht (#460), DS31 Variante Schlicht (#453) und Grenze für das Menü oben (#462), neu DS40 Gerätevorschau (#458) und DS41 Farben für den Bearbeitungsstand (#464).
- 31.12.2026: DS42 Ort der Eingabe (#488) und DS43 Stil Glas, Rückfrage bei «Zurück», erneute Bestätigung (#503) (BESCHLOSSEN).
- 02.01.2027: DS44 Passkey-Ablauf im Browser und Liste der Passkeys aus `@eduksx/ui` (#534, EduKSX-UI #498) (BESCHLOSSEN).
- 02.01.2027: Status von DS44 nach EduKSX-UI 0.20.0 nachgeführt, Regeln unverändert (#534).
