# EduKSX-Architektur – Projektstand

> Stand 02.01.2027 (Nachtrag 99): Unterschrift der Beilage vor Ort in KONZEPT-IDENT UT9 nachgetragen (P29, Auflagen 254 bis 258).
>
> Stand 02.01.2027 (Nachtrag 98): Die 18 Teilfragen zum Datenschutz (#544) und die Karte von swisstopo (#548) sind beantwortet und geprüft (P28,
> Auflagen 234 bis 253). Umsetzung in den Modulen: Folge-Issues mit `triage` (Übergabe, Nachtrag 83).
>
> Stand 02.01.2027 (Nachtrag 97): Release 0.13.0 «Prüfungen vor echten Daten». Die Datenschutzregeln sind geprüft (#22), die Konzepte stehen auf EduKSX-Core 0.23.0.
> #353 und #234 liegen in 0.14.0 «Edulog und externer Sicherheitstest».
>
> Stand 02.01.2027 (Nachtrag 96): 0.13.0 in Arbeit: #520 nach EduKSX-Core 0.21.0 nachgeführt, FA9 zu #527 beschlossen, IA17 zu #532 beschlossen, Datenschutzprüfungen P18 bis P20. Sieben Vorschläge zu den Adminseiten beschlossen. DS44 zu #534 (Passkey-Ablauf aus `@eduksx/ui`) beschlossen.
>
> Stand 01.01.2027 (Nachtrag 95): Release 0.12.0 «Offene Punkte nachführen». #520 und #234 liegen in 0.13.0 «Prüfungen vor echten Daten».
>
> Stand 01.01.2027 (Nachtrag 94): 0.12.0, alle vier Etappen im Test. Konzepte mit EduKSX-Ident abgeglichen, 23 Issues mit `triage` in den
> Repositorys angelegt (#524, Übergabe Nachtrag 79). #518 und #520 warten auf EduKSX-Core 0.21.0.
>
> Stand 01.01.2027 (Nachtrag 93): 0.12.0 heisst neu «Offene Punkte nachführen»; die Prüfungen vor echten Daten liegen in 0.13.0. Etappe 1
> (Status an den gebauten Stand angeglichen, #521) ist umgesetzt, im Test.
>
> Stand 01.01.2027 (Nachtrag 92): Release 0.11.0 «Übertritt und Nachführungen». #284, #478, #484 und #486 sind geschlossen, der Rest läuft in
> anderen Repositorys (Übergabe, Nachtrag 78); weiter mit 0.12.0 «Prüfungen vor echten Daten».
>
> Stand 31.12.2026 (Nachtrag 91): Etappe 1 von 0.11.0 ist gemergt (PR 510). Etappe 2 und 3 sind beschlossen und auf Datenschutz geprüft (P11,
> Auflagen 97 bis 117).
>
> Stand 31.12.2026 (Nachtrag 90): 0.11.0 heisst neu «Übertritt und Nachführungen», 14 Issues freigegeben; die Prüfungen vor echten Daten liegen in
> 0.12.0. Etappe 1 (#484, #485, #486, #495) ist beschlossen und auf Datenschutz geprüft (P9, P10, Auflagen 73 bis 96).
>
> Stand 31.12.2026 (Nachtrag 89): Release 0.10.0 «Ausfall, Phishing und Administration». Alle Issues des Meilensteins sind geschlossen; weiter mit
> 0.11.0 «Prüfungen vor echten Daten».

## Umgesetzt

| Bereich                                                              | Stand                                                                                                                                              | Seit Version     | Konzept                                            |
| -------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- | -------------------------------------------------- |
| Plattform: Bausteine, Schnittstellen S1–S8, Prüfliste, Infrastruktur | abgenommen, §9 vollständig entschieden                                                                                                             | 0.1.0            | `docs/KONZEPT-PLATTFORM.md`                        |
| DB-Standard                                                          | 1.3 abgenommen (A8 deutsche Beschreibungen, #65)                                                                                                   | 0.1.0            | `docs/KONZEPT-DB-GUIDELINE.md`                     |
| API-Standard                                                         | 1.2 abgenommen (A8 deutsche Beschreibungen, #65)                                                                                                   | 0.1.0            | `docs/KONZEPT-API-GUIDELINE.md`                    |
| Modulregister (englische Schlüssel)                                  | abgenommen                                                                                                                                         | 0.1.0            | `docs/REGISTER-MODULE.md`                          |
| Identity-Provider Zitadel                                            | entschieden, PoC läuft (#36): P2–P4, P6–P9 bestanden, P5 mit Edulog-Ersatz; offen echter Edulog-Anschluss, P10                                     | 0.1.0            | `docs/KONZEPT-PLATTFORM.md` 4.1, §9.1              |
| Konzept Core (`eduksx/core` 0.1)                                     | abgenommen                                                                                                                                         | 0.2.0            | `docs/KONZEPT-CORE.md`                             |
| Konzept Ident, PoC-Drehbuch                                          | beschlossen bis auf PoC-Punkte (#36)                                                                                                               | 0.2.0            | `docs/KONZEPT-IDENT.md`                            |
| Schemas S1, S4, S5, S6                                               | beschlossen, mit Tests                                                                                                                             | 0.2.0            | `spec/README.md`                                   |
| Modulvorlage, Datenschutz-Vorlagen                                   | beschlossen, Probe-Modul bestanden (#37)                                                                                                           | 0.2.0            | `docs/KONZEPT-MODULVORLAGE.md`                     |
| Prüfaufträge RLS, DPoP/mTLS                                          | Prototyp und PoC gemacht, beschlossen am 28.12.2026 (#34, #35)                                                                                                            | 0.2.0            | `docs/PRUEFAUFTRAG-*.md`                           |
| Konzepte Leitstand, Selbst-Hosting, Plugins, Modulübersicht          | beschlossen, eingefroren                                                                                                                           | 0.3.0            | `docs/KONZEPT-*.md`, `docs/MODULE-UEBERSICHT.md`   |
| Qualitätsziele (#80)                                                 | beschlossen 25.11.2026, Prüfstufen QZ5 17.12.2026 (#193), Messung im Betrieb offen                                                                                                   | unveröffentlicht | `docs/KONZEPT-QUALITAET.md`                        |
| Protokollierung und Fehlersuche, API C7 (#76)                        | beschlossen 25.11.2026, Core-Bausteine offen (#83)                                                                                                 | unveröffentlicht | `docs/KONZEPT-PROTOKOLLIERUNG.md`                  |
| Rollen und Rechte, Steckbrief `abilities` (#77)                      | beschlossen 25.11.2026, Core-Baustein und Glossary-Umstellung offen (#83)                                                                          | unveröffentlicht | `docs/KONZEPT-ROLLEN.md`                           |
| Datenschutz Kanton Zürich, DB-Standard 1.5 (#78)                     | beschlossen 25.11.2026, intern geprüft 02.01.2027 (#22)                                                                                       | unveröffentlicht | `docs/KONZEPT-DATENSCHUTZ-ZH.md`                   |
| Technologie-Stack, Versionen, `ci:check`, Feature-Schalter (#79)     | beschlossen 25.11.2026, Umstellung der Module bis 31.12.2026 offen (#83)                                                                           | unveröffentlicht | `docs/KONZEPT-STACK.md`                            |
| Entwurf Datenmodell Kontakt-Kern (#124)                              | **ENTWURF**, nicht freigegeben; Richtung W1–W8 entschieden 28.11.2026, W2, W6, W7 übernommen 10.12.2026 (#127, #130, #151), W1, W3–W5 im Test (#126, #128, #129) | unveröffentlicht | `docs/ENTWURF-DATENMODELL.md`, `docs/datenmodell/` |

## Umsetzung in den Modul-Repos (Stand 17.12.2026)

Der Plan zu den Schnittstellen S3, S6 und S7 steht in [PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md) (#189, #190); gebaut ist davon noch nichts. Status: Offen.

Was je Konzept umgesetzt ist, steht in [STAND-DER-UMSETZUNG.md](STAND-DER-UMSETZUNG.md) (#185). Veröffentlichte Versionen:

- EduKSX-Core 0.8.0, EduKSX-UI 0.13.0, EduKSX-Ident 0.1.0, EduKSX-Glossary 0.23.0-beta.2, EduKSX-Registry 0.4.0,
  EduKSX-Connectors 0.1.0, MarKusSX-Operation 0.3.0.
- **Ident** ist aktives Vorhaben und wird hochgezogen (Entscheid 17.12.2026); der Vergleich Zitadel, fertiger schlanker
  Dienst oder eigene Lösung läuft als #191.
- **Registry** geht im Januar 2027 in Betrieb und hat Vorrang.

## Offen bzw. geplant

- **Umsetzungsplan 17.12.2026** ([UMSETZUNGSPLAN-2026-12.md](UMSETZUNGSPLAN-2026-12.md)): Entscheide von Markus, Reihenfolge, Issues je Repo; Phase 1 umgesetzt, Rest `triage`.
- **Architekturbewertung 17.12.2026** ([ARCHITEKTURBEWERTUNG-2026-12.md](ARCHITEKTURBEWERTUNG-2026-12.md)): Analyse, noch nicht beurteilt;
  die Vorschläge sind keine Aufträge und werden erst nach Freigabe als Issue je Repository angelegt.
- Meilenstein 0.9.0 (früher «Anpassungen aus der Umsetzung», Stand: Übergabe Nachtrag 68): #36 PoC, #35 DPoP/mTLS, #34 RLS, #43 connect, #37 Probe-Modul,
  #51 Suite (Projektstart 14.11.2026 erledigt, Umsetzung in EduKSX-Suite #2–#8), #52 Plugin-Probe, #22 Datenschutz

## Technik

- Reines Doku-Repository: Konzepte in `docs/`, kein Anwendungscode (bleibt in den Modul-Repos).
- Schemas der Schnittstellen in `spec/v1/` (JSON Schema 2020-12, OpenAPI 3.1) mit Beispielen.
- Prüfen: `python3 -m pip install -r requirements-pruefung.txt`, dann `python3 -m unittest discover -s tests`
  (Verweise, keine Geheimnisse, Pflichtdokumente, Schemas und Beispiele).
