# Lizenzen

Eigene Einschätzungen (Rechte am Code, Dienste, Vorlagen) gehören hierher; beim Neuerzeugen ersetzt `third_party.py --lizenzen` nur den markierten Block unten.

## Komponenten und Lizenzen

<!-- third-party:liste -->

Erzeugt aus `docs/third-party.json` mit `python3 .github/blueprint/third_party.py --lizenzen`. Die Spalte «Vermarkten» sagt, ob ein vermarktetes bzw. kostenpflichtiges Angebot die Komponente so einsetzen darf.

### Dieses Projekt

| Komponente                                                                   | Verwendung     | Lizenz                                            | Vermarkten |
| ---------------------------------------------------------------------------- | -------------- | ------------------------------------------------- | ---------- |
| [EduKSX-Architektur](https://github.com/MarkusKeller8200/eduksx-architektur) | Dieses Projekt | GPL-3.0-or-later (spec/: GPL-3.0-or-later OR MIT) | ❔ offen   |

### Im Programm bzw. auf dem Server enthalten

| Komponente                                                                    | Verwendung                                                         | Lizenz  | Vermarkten |
| ----------------------------------------------------------------------------- | ------------------------------------------------------------------ | ------- | ---------- |
| [Inter (Schrift)](https://github.com/rsms/inter)                              | Schrift der Übersichtsseite site/ (selbst gehostet, aus EduKSX-UI) | OFL-1.1 | ❔ offen   |
| [EduKSX-UI (Tokens und Icons)](https://github.com/MarkusKeller8200/EduKSX-UI) | Farben (tokens.json) und Modul-Icons der Übersichtsseite site/     | MIT     | ❔ offen   |

### Bau, Tests und Entwicklung (nicht ausgeliefert)

| Komponente                                                             | Verwendung                                        | Lizenz | Vermarkten |
| ---------------------------------------------------------------------- | ------------------------------------------------- | ------ | ---------- |
| [jsonschema (Python)](https://github.com/python-jsonschema/jsonschema) | Prüfung der Schemas unter spec/ in den Tests (#3) | MIT    | ❔ offen   |

### Vorlagen, Formatbeschreibungen und Texte

| Komponente                                                                                                                                                                       | Verwendung                                                                                       | Lizenz                                                                   | Vermarkten |
| -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------ | ---------- |
| [Amtliches Gemeindeverzeichnis der Schweiz (Bundesamt für Statistik)](https://www.bfs.admin.ch/de/nutzungsbedingungen)                                                           | Quelle der Referenzlisten Gemeinden und Kantone (DB-Standard E4a, #128); noch nicht ausgeliefert | OPEN-BY: freie Nutzung, Quellenangabe Pflicht (geprüft 18.12.2026)       | ❔ offen   |
| [Amtliches Ortschaftenverzeichnis mit Postleitzahl und Perimeter (swisstopo)](https://opendata.swiss/de/dataset/amtliches-ortschaftenverzeichnis-mit-postleitzahl-und-perimeter) | Quelle der Referenzliste Ortschaften mit PLZ (DB-Standard E4a, #128); noch nicht ausgeliefert    | Quellenangabe Pflicht; kommerzielle Nutzung ZU PRÜFEN (Stand 18.12.2026) | ❔ offen   |

**Noch zu klären (Vermarkten):** jsonschema (Python), Inter (Schrift), EduKSX-UI (Tokens und Icons), Amtliches Gemeindeverzeichnis der Schweiz (Bundesamt für Statistik), Amtliches Ortschaftenverzeichnis mit Postleitzahl und Perimeter (swisstopo)

<!-- /third-party:liste -->
