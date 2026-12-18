# Core: Tests aufteilen und Paketzuschnitt (Einschätzung)

**Stand:** 18.12.2026 (#273, Core `main` nach Release 0.9.0).
**Entscheid 18.12.2026:** Variante A (Nachtlauf in unabhängige Teile je Bereich) wird umgesetzt. Die Aufteilung des Core
in Pakete (Variante C) wird nicht umgesetzt und bei der Vorbereitung von Core 1.0 neu geprüft. Bis dahin bleibt
`eduksx/core` ein Paket ([KONZEPT-CORE.md](KONZEPT-CORE.md) C5 und C6, EduKSX-Core #165).

**Status je Punkt:** Offen, In Arbeit, Im Test, 🟢 Erledigt.

## 1. Ausgangslage

Taucht am Ende eines langen Testlaufs im Core ein Fehler auf, beginnt alles von vorn. Geprüft wurde, ob die Tests in
unabhängige Teile zerlegt und ob `eduksx/core` in kleinere Pakete aufgeteilt werden soll.

| Nr. | Befund |
| --- | --- |
| B1 | Der nächtliche Job `mutation` ist ein Job mit einem Infection-Schritt über ganz `src/` (Limit 120 Minuten). Der Lauf lässt sich nicht in Teilen wiederholen. |
| B2 | Laufzeit des Infection-Schritts: 21 Minuten (16.12.), 32 Minuten (17.12.), 75 und 86 Minuten (18.12.). Die Ursache des Sprungs ist nicht geklärt; die Version von Infection ist nicht festgelegt. |
| B3 | In 9 von 11 Nachtläufen seit dem 08.12. scheiterte erst die Prüfung «MSI je Bereich» nach dem vollständigen Lauf. Am 18.12. lag nach 86 Minuten allein der Bereich `Service` mit 66,0 statt 68 Prozent darunter. |
| B4 | Die Einheiten für eine Aufteilung bestehen: `tests/bausteine.php` führt die Bereiche mit Schicht, Pflicht-Suiten, Mindestabdeckung und MSI-Grenze. `bin/bereiche.php check` findet keine Rückbezüge. |
| B5 | Die Prüfung im PR (`tests`) dauert 4 bis 5 Minuten und ist kein Engpass. |
| B6 | Das Release-Gate (`tests` und `tests-nacht`) hängt nicht an der Mutation: Bei einer Änderung von `VERSION` läuft `tests-nacht` ohne den Job `mutation`. Der Job `module` ist nur ein Hinweis. |
| B7 | Ident, Registry und Glossary beziehen `eduksx/core` als ein Paket über Packagist. Direkt genutzt werden vor allem `Data`, `Database`, `Eloquent`, `Security`, `Settings`, `Auth`, `Mail` und `Problem`. |

## 2. Varianten

| Variante | Inhalt | Urteil |
| --- | --- | --- |
| A | Nachtlauf in rund 8 bis 10 Teile je Bereichsgruppe: ein Vorlauf erzeugt die Abdeckung, eine Matrix startet Infection je Gruppe und prüft deren MSI-Grenze selbst, ein Schlussjob fasst zusammen. Ein Paket bleibt. | gewählt |
| B | Wie A, dazu ein Cache je Teil, damit nur geänderte Bereiche neu geprüft werden. | zweite Stufe, Entscheid nach einer Woche Messung |
| C | `eduksx/core` als Kern, Zusätze als eigene Pakete aus demselben Repository. | nicht jetzt, siehe §3 und §4 |
| D | Eigene Repositorys je Paket. | verworfen: alle Nachteile von C, dazu Blueprint, CI und Doku je Repository |

## 3. Variante C im Einzelnen

Der Code bliebe in einem Repository, würde aber als mehrere Composer-Pakete veröffentlicht. Dazu gehören zwingend ein
eigener Service-Provider je Paket (heute lädt `CoreServiceProvider` fast alle Bereiche), ein Versionsmodell (gemeinsame
Nummer oder eigene je Paket) und voraussichtlich ein nur lesbares Spiegel-Repository je Zusatzpaket, weil Packagist je
Repository ein Paket liest (nicht nachgeprüft, K4).

Möglicher Schnitt (Core `main`, 18.12.2026, rund 41 600 Zeilen in `src/`):

| Paket | Bereiche | Zeilen | Direkt genutzt von | Abtrennbar |
| --- | --- | --- | --- | --- |
| Kern `eduksx/core` | Data, Database, Eloquent, Problem, Spec, Codes, Security, Settings, Logging, Auth, Federation, Access, Events, Service, Platform, Erasure, Http, Console, Testing | rund 35 700 | allen drei Modulen | nein |
| Zusatz Mail | Mail | 1 567 | Registry, Glossary | ja |
| Zusatz Datensicherung | Backup | 1 802 | keinem Modul direkt | ja, Befehle aus Console müssen mitziehen |
| Zusatz Konten | Accounts, Spam | 1 127 | keinem Modul direkt | ja, hängt an Access und Auth |
| Zusatz Tabellen | Spreadsheet | 539 | keinem Modul direkt | ja, ohne eigene Abhängigkeiten |
| Zusatz Systemseite | System | 484 | keinem Modul direkt | ja |
| Zusatz Archiv | Archive | 429 | keinem Modul direkt | ja, Teile aus Http und Console müssen mitziehen |

Die Zusätze machen zusammen rund 5 950 Zeilen aus, also etwa 14 Prozent. Der Kern behält 86 Prozent:

- `Access` ist mit 16 277 Zeilen gut ein Drittel des Codes. `Http` bindet es 61-mal ein, `Console` 29-mal.
- `Federation` lässt sich abschalten, aber nicht auslagern: `Access`, `Http`, `Console` und `Events` brauchen es.
- `Security`, `Data` und `Settings` werden von 14, 17 und 8 Bereichen gebraucht.

Nutzen und Kosten nach den Grundsätzen des Projekts:

| Grundsatz | Nutzen | Kosten |
| --- | --- | --- |
| Konzepte | Ein kleiner Kern lässt sich für Core 1.0 leichter stabil zusagen. | Ändert die Festlegung «ein Paket» und braucht eine Konzeptänderung vor dem Bau. |
| Datenschutz | Ein Modul ohne Mail oder Datensicherung führt diesen Code nicht mit. Der Gewinn ist klein, weil Zusätze schon heute abgeschaltet sind. | Folgenabschätzungen und Auflagen verweisen auf Bausteine des Core und müssten nachgeführt werden. |
| Bedienbarkeit | keine Wirkung | keine |
| Geschwindigkeit | Tests der Zusätze laufen getrennt. | Der Nachtlauf des Kerns bleibt fast gleich lang. Variante A braucht es trotzdem. |
| Wartbarkeit | Zusätze können eigene Versionen und einen eigenen Rhythmus erhalten. | Sieben Pakete statt eines: Versionen, Release-Gate und Veröffentlichung je Paket; Ident, Registry und Glossary sowie Renovate und der nächtliche Modul-Test müssen umgestellt werden. |

## 4. Einschätzung

Variante C ist ein Schritt für Core 1.0 und kein Mittel gegen lange Testläufe. Sie wird sinnvoll, wenn eine dieser
Bedingungen eintritt:

- Der Core soll eine Stabilitätszusage erhalten, und Zusätze sollen davon ausgenommen bleiben.
- Ein Zusatz bringt eine schwere Fremdbibliothek mit, die nicht alle Module tragen sollen.
- Ein Zusatz ändert sich deutlich häufiger als der Kern und soll eigene Versionen erhalten.

Möglicher Zwischenschritt im bestehenden Paket (nicht beschlossen): eine Architekturregel, nach der kein Kernbereich
auf einen Zusatz verweist; ein eigener Provider je Zusatz, den `CoreServiceProvider` nur noch aufruft; Befehle und
Routen eines Zusatzes in dessen Ordner. Danach wäre die spätere Aufteilung ein mechanischer Schritt.

## 5. Punkte und Status

| Nr. | Punkt | Status |
| --- | --- | --- |
| P1 | Variante wählen: A jetzt | 🟢 Erledigt |
| P2 | Variante A im Core umsetzen (Gruppen, `bin/eduksx-msi` für Teilberichte, `tests-nacht.yml`, Infection-Version, `docs/TESTEN.md`) | Offen |
| P3 | Messung nach einer Woche, danach Entscheid zur zweiten Stufe (B) | Offen |
| P4 | Entscheid zum Release-Gate (B6): bleiben Mutation und Modul-Tests ohne Einfluss auf ein Release? | Offen |
| K1 | Entscheid zu C: nicht jetzt, bei Core 1.0 neu prüfen | 🟢 Erledigt |
| K2 | C bei der Vorbereitung von Core 1.0 neu prüfen | Offen |
| K3 | Vor einer Aufteilung prüfen, welche Teile von `Http` und `Console` zu welchem Zusatz gehören und wohin `Erasure` gehört | Offen |
| K4 | Vor einer Aufteilung Versionsmodell und Veröffentlichung auf Packagist klären | Offen |
