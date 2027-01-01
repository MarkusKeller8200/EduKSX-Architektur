# Konzept: Plugins – Module in Intranet und Portal einbinden (#44)

Stand: 13.11.2026 (Meilenstein 0.3.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 13.11.2026 (eingefroren mit 0.3.0; Änderungen nur über `konzept-anpassung`).

Grundlagen: [Modulübersicht](MODULE-UEBERSICHT.md) §4, [Plattform](KONZEPT-PLATTFORM.md) S1, S2, S5, S7, S8,
[Steckbrief-Schema](../spec/v1/module-manifest.schema.json).

## 1. Ziel

Das Intranet (für Mitarbeitende) und später das Portal (für Externe) zeigen Inhalte und Funktionen der übrigen Module
– Begriffe aus dem Glossary, Erlasse aus dem Codex, «meine Lizenzen», «mein Stundenplan» –, **ohne deren Daten zu
kopieren und ohne fremden Code im Gastgeber auszuführen**. Ein Modul wird angebunden, indem der Gastgeber seinen
Steckbrief liest.

**Nichtziele:**
- keine Plugins Dritter in der ersten Stufe
- keine Anbindung von Fremdsystemen (M365, Apple School Manager, Escola …) als Plugin – das ist Aufgabe von `connect`
- kein Datenbankzugriff über Modulgrenzen

## 2. Ablauf

```text
Intranet (Gastgeber)                         Modul (z. B. Glossary)
  │ 1. liest /.well-known/eduksx-module.json ─►│ Steckbrief mit Abschnitt «ui»
  │ 2. zeigt Menüeintrag, Kachel, Suchtreffer   │
  │ 3. lädt Web-Komponente  ────────────────────►│ /ui/v1/elements.js (vom Modul ausgeliefert)
  │ 4. Komponente ruft die API des Moduls ──────►│ /api/v1/… (öffentlich bzw. mit Token, S2/S1)
```

1. **Anmelden eines Moduls im Gastgeber:** Administratorin gibt die Adresse des Moduls ein (bei zentralen Modulen
   vorausgefüllt). Der Gastgeber liest den Steckbrief, zeigt die angebotenen Kacheln, Menüeinträge und die Suche zur
   Auswahl.
2. **Anzeige:** Kacheln sind Web-Komponenten des Moduls (wie heute `<glossary-term>`, Plattform S8), eingebettet im
   Gastgeber; Menüeinträge sind Links mit Permalinks; die gemeinsame Suche fragt die Such-API jedes Moduls an.
3. **Daten der Person (Stufe 2):** Die Komponente erhält ein kurzlebiges Token für **dieses** Modul (Zielgruppe `aud`
   = Modul) aus Ident; der Gastgeber reicht nie sein eigenes Token weiter.

## 3. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
|---|---|---|---|---|
| P1 | Form | Manifest + Web-Komponenten / Composer-Paket im Gastgeber | **Manifest im Steckbrief (S5) + Web-Komponenten des Moduls**; der Gastgeber installiert keinen fremden Code | BESCHLOSSEN 13.11.2026 |
| P2 | Umfang Stufe 1 | eigene Module / auch Dritte | **eigene Module**; Stufe 1 öffentliche Daten (Glossary, Codex) und Links; Stufe 2 Daten der Person über Ident; Fremdsysteme über `connect`; keine Plugins Dritter | BESCHLOSSEN 13.11.2026 |
| P3 | Beschreibung | eigenes Format / Abschnitt im Steckbrief | Abschnitt `ui` im Steckbrief (`spec/v1/module-manifest.schema.json`, abwärtskompatibel ergänzt) | BESCHLOSSEN 13.11.2026 |
| P4 | Einbettung | Web-Komponente / iframe | Web-Komponente mit Shadow DOM; iframe nur für ganze Seiten mit eigener Anmeldung | BESCHLOSSEN 13.11.2026 |
| P5 | Gestaltung | frei / gemeinsame Gestaltung | Komponenten übernehmen Farben und Schrift des Gastgebers über CSS-Variablen (`--eduksx-*`), erzeugt aus `tokens.json` in `@eduksx/ui` ([Design](KONZEPT-DESIGN.md) 3); WCAG 2.1 AA | BESCHLOSSEN 13.11.2026 |
| P6 | Sicherheit | – | Skripte nur vom Host des Moduls, mit Subresource Integrity bzw. fester Version im Pfad (`/ui/v1/`); CSP des Gastgebers listet erlaubte Module; Tokens nur mit `aud` des Moduls, höchstens 5 Min. (berichtigt nach API C1, #195) | BESCHLOSSEN 13.11.2026 |
| P7 | Selbst-Hosting | – | lokale Gastgeber dürfen zentrale Module (Glossary, Codex) einbinden – nur öffentliche Daten, ohne Anmeldung (SH-E12) | BESCHLOSSEN 13.11.2026 |
| P8 | Versionierung | – | `ui` gehört zur Steckbrief-Version v1; Komponenten-Pfade tragen die Hauptversion (`/ui/v1/`); Brüche nur mit `/ui/v2/` parallel | BESCHLOSSEN 13.11.2026 |
| P9 | Einbettung bei Dritten (Homepages) | – | eigener Fall, kein Plugin: Codex-Einbettung auf Gemeinde-Homepages per JS-Baustein, iFrame (Rückfall) oder öffentlicher API, nur öffentliche Inhalte ([Codex](https://github.com/MarkusKeller8200/EduKSX-Codex/blob/main/docs/KONZEPT-CODEX.md) CX3) | BESCHLOSSEN 26.11.2026 |
| P10 | Antwort der Suche | je Modul eigen / einheitlich | **einheitlich** nach [`spec/v1/search-result`](../spec/v1/search-result.schema.json): Modulschlüssel und höchstens 20 Treffer mit Titel, Kurztext und Permalink, reiner Text ohne HTML, keine Treffer zu Personen in Stufe 1. Der Gastgeber fragt von Server zu Server mit kurzer Wartezeit, zeigt nur Links auf die eingetragene Adresse des Moduls und lässt ein Modul ohne Antwort weg. Der Suchtext kann einen Namen enthalten: Weder Gastgeber noch Modul protokollieren ihn; das gilt auch für Webserver, Proxy und Fehlerberichte (`q` maskieren, API C4). Der Gastgeber sendet weder Kennung noch IP-Adresse der Person mit und weist darauf hin, dass die Suche keine Personensuche ist | BESCHLOSSEN 28.12.2026 (Kachel), #52 |

## 4. Umsetzung

### 4.1 Abschnitt `ui` im Steckbrief

```json
"ui": {
  "elements": "/ui/v1/elements.js",
  "widgets": [
    {"id": "term-search", "title": "Begriff nachschlagen", "element": "glossary-search", "audience": "public"},
    {"id": "my-proposals", "title": "Meine Vorschläge", "element": "glossary-my-proposals", "audience": "user",
     "scopes": ["glossary:proposals.read"]}
  ],
  "menu": [{"title": "Glossar", "url": "/"}],
  "search": {"url": "/api/v1/search?q={query}", "audience": "public"}
}
```

- `element` beginnt mit dem Modulschlüssel (`glossary-…`), damit sich Komponenten verschiedener Module nicht
  überschneiden (Namensraum nach API G2).
- `audience`: `public` (ohne Anmeldung) oder `user` (Token der Person, Stufe 2).

### 4.2 Was ein Modul liefert

- die Web-Komponenten unter `/ui/v1/` (gebaut mit dem Modul, CORS nur lesend, API C6)
- Such-Endpunkt mit einheitlicher Antwort nach P10 ([Schema](../spec/v1/search-result.schema.json))
- Permalinks für alle Treffer (S8)

### 4.3 Was der Gastgeber (Intranet, Portal) liefert

- Verwaltung der angebundenen Module (Adresse, Auswahl der Kacheln, Rechte je Rolle)
- Rahmen für Kacheln, gemeinsame Suche über alle angebundenen Module, Menü (S7)
- in Stufe 2 die Token-Beschaffung je Modul über Ident

### 4.4 Tests

- Steckbrief mit `ui` besteht das Schema (`tests/test_spec.py`)
- Probe: Glossary-Kachel und Glossary-Suche im Intranet nur über Steckbrief und API (Testliste #44)

## 5. Issues

| Issue | Inhalt | Status |
|---|---|---|
| #44 | Dieses Konzept | abgenommen 13.11.2026 |
| #52 | Schema der Such-Antwort (P10); Probe Glossary-Plugin im Intranet | Schema Im Test, Probe Offen, Auslöser: Glossary liefert die Such-Antwort (EduKSX-Glossary #953) |
| Glossary | Steckbrief mit `ui` und Web-Komponenten unter `/ui/v1/` sind gebaut; die Suche antwortet noch im eigenen Format, nicht nach P10 | Offen (EduKSX-Glossary #953) |
| Intranet | liest heute Steckbrief und Menü eines Moduls; Kacheln und gemeinsame Suche fehlen | Offen, Auslöser: nächste Version des Intranets |

## 6. Verlauf

- 28.12.2026: P10 einheitliche Antwort der Suche beschlossen (Kachel, #52), Stand in Glossary und Intranet nachgeführt.
- 26.11.2026: P9 Einbettung bei Dritten (Codex, #119).
- 13.11.2026: Konzeptabschluss – alle Entscheide ausser den vom PoC abhängigen beschlossen; eingefroren mit 0.3.0.
- 13.11.2026: Konzept angelegt; P1, P2 im Chat beschlossen.
