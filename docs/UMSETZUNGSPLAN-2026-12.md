# Umsetzungsplan zur Architekturbewertung (Dezember 2026)

Stand 17.12.2026. Grundlage: [Architekturbewertung](ARCHITEKTURBEWERTUNG-2026-12.md) und die Kommentare von Markus vom 17.12.2026.
Die Issues stehen auf `triage`; umgesetzt wird nach Freigabe (`_1 bereit`) je Issue. Die Reihenfolge ist ein Vorschlag.

## Erledigt (Phase 1: Absichern)

| Repo | Issue | Inhalt | PR |
|---|---|---|---|
| EduKSX-Registry | #332 | Docker-Image signiert, Herkunftsnachweis | #334 |
| EduKSX-Core | #158 | Absender von Ereignissen ausdrücklich nennen | #160 |
| EduKSX-Connectors | #239 | Gemeinsame Prüfung des API-Keys | #241 |
| EduKSX-Connectors | #238 | README: Umgang mit Daten | #240 |
| EduKSX-Architektur | #183, #184 | Registry eigenständig, Datenbank ST6 | #182 |

## Entscheide von Markus (17.12.2026)

- Die Registry ist ein eigenes Modul; das wird an allen Stellen nachgeführt.
- Neue Repos entstehen nur noch für eigenständige Module.
- Ident wird hochgezogen; das Konzept mit Zitadel wird überprüft, wenn nötig mit eigener Lösung.
- Versionen werden laufend in kleinen Schritten nachgezogen.
- Modul-eigene Tokens sind der Standard für S2, JWT ist der Zusatz mit Ident.
- `/metrics` (S5) ist für alle Module Pflicht.
- API-First bleibt das Ziel; die Registry zieht nach dem Prod-Stand nach.
- Oberflächentests ja, aber als Endtest vor Beta und Release.
- Weicht ein Modul vom Konzept ab, läuft das über das Architektur-Repo.
- Cloudflare gilt als datenschutzkonform und wird später erneut geprüft.

## Reihenfolge

### 1. Registry für den Echtbetrieb im Januar

Repo EduKSX-Registry, Meilenstein «Entschlackung vor dem Echtbetrieb». Zuerst das Inventar (gemeinsam mit Markus), danach die Härtung und die Datenbank.

| Issue | Inhalt |
|---|---|
| [EduKSX-Registry#336](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/336) | Inventar: was ist gebaut, was braucht die Januar-Fassung, was kann weg |
| [EduKSX-Registry#337](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/337) | OpenAPI-Vertrag als Entwurf kennzeichnen oder mit den Routen abgleichen |
| [EduKSX-Registry#338](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/338) | Zugriffe ohne Mandanten-Filter über einen benannten, getesteten Weg |
| [EduKSX-Registry#339](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/339) | Test- und Demo-Modus vom produktiven Stand trennen |
| [EduKSX-Registry#340](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/340) | Schlüsselwechsel für verschlüsselte Felder umsetzen |
| [EduKSX-Registry#341](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/341) | Endtest: Hauptabläufe im Browser |
| [EduKSX-Registry#333](https://github.com/MarkusKeller8200/EduKSX-Registry/issues/333) | PostgreSQL vor dem Echtbetrieb (bestehend) |

### 2. Connectors: Vertrag nach Plattform-Standard

Repo EduKSX-Connectors, Meilenstein «Vertrag nach Plattform-Standard». Wird bald gebraucht. Der Plan kommt zuerst, das Schema im Architektur-Repo folgt daraus.

| Issue | Inhalt |
|---|---|
| [EduKSX-Connectors#242](https://github.com/MarkusKeller8200/EduKSX-Connectors/issues/242) | Plan: was am Vertrag angepasst werden muss, damit er zur Plattform passt |
| [EduKSX-Connectors#243](https://github.com/MarkusKeller8200/EduKSX-Connectors/issues/243) | PHP-Client für die Connectors als Paket bereitstellen |
| [EduKSX-Connectors#244](https://github.com/MarkusKeller8200/EduKSX-Connectors/issues/244) | docs/DATENSCHUTZ.md ausfüllen |
| [EduKSX-Connectors#245](https://github.com/MarkusKeller8200/EduKSX-Connectors/issues/245) | Anbindungen gegen die echten Systeme prüfen: Reihenfolge festlegen |

### 3. Architektur nachführen

Repo EduKSX-Architektur, Meilenstein «Nachführen nach Architekturbewertung 12/2026». Läuft neben 1 und 2, weil es nur Dokumente betrifft. Ab jetzt gilt: Abweichungen laufen über dieses Repo.

| Issue | Inhalt |
|---|---|
| [EduKSX-Architektur#185](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/185) | Konzepte auf den Stand der Umsetzung bringen |
| [EduKSX-Architektur#186](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/186) | Entscheid: neue Repos nur für eigenständige Module |
| [EduKSX-Architektur#187](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/187) | S2: modul-eigene Tokens als Standard, JWT als Zusatz mit Ident |
| [EduKSX-Architektur#188](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/188) | Vertrag der Connectors als spec/v1/connector aufnehmen |
| [EduKSX-Architektur#189](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/189) | Plan S3: Konten in isolierte Instanzen |
| [EduKSX-Architektur#190](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/190) | Plan S6 und S7: Leitstand und Modulwechsel |
| [EduKSX-Architektur#191](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/191) | Ident: Vergleich Zitadel, fertiger schlanker Dienst oder eigene Lösung |
| [EduKSX-Architektur#192](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/192) | Datenbank je Modul festlegen (ergänzt ST6) |
| [EduKSX-Architektur#193](https://github.com/MarkusKeller8200/EduKSX-Architektur/issues/193) | Prüfstufen: schnelle Prüfungen je Push, Endtest vor Beta und Release |

### 4. Core: Schnittstelle stabil, S1, S2, S5

Repo EduKSX-Core, Meilenstein «Stabile Schnittstelle und Plattform-Bausteine». `/metrics` und der Schutz vor Brüchen zuerst, OIDC-Client danach.

| Issue | Inhalt |
|---|---|
| [EduKSX-Core#161](https://github.com/MarkusKeller8200/EduKSX-Core/issues/161) | /metrics (S5) in Core bereitstellen |
| [EduKSX-Core#162](https://github.com/MarkusKeller8200/EduKSX-Core/issues/162) | OIDC-Client für die Anmeldung (S1) |
| [EduKSX-Core#163](https://github.com/MarkusKeller8200/EduKSX-Core/issues/163) | Dienst-Tokens: Ablauf, Wechsel, Präfix; JWT als Zusatz (S2) |
| [EduKSX-Core#164](https://github.com/MarkusKeller8200/EduKSX-Core/issues/164) | Öffentliche Schnittstelle kennzeichnen und gegen das letzte Release prüfen |
| [EduKSX-Core#165](https://github.com/MarkusKeller8200/EduKSX-Core/issues/165) | Zusatzbereiche einzeln zuschaltbar machen (Mail, Archiv, Rollenanträge) |
| [EduKSX-Core#166](https://github.com/MarkusKeller8200/EduKSX-Core/issues/166) | eduksx/core über Packagist veröffentlichen |

### 5. Glossary auf Core und UI heben

Repo EduKSX-Glossary, Meilenstein «Auf Core und UI heben». Produktiv, darum in kleinen Schritten je Baustein.

| Issue | Inhalt |
|---|---|
| [EduKSX-Glossary#681](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/681) | Plan: eigene Kopien durch Core ersetzen, ohne Funktionen zu verlieren |
| [EduKSX-Glossary#682](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/682) | Rechte über die Rechte-Matrix aus Core |
| [EduKSX-Glossary#683](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/683) | Endtest: Hauptabläufe im Browser und Barrierefreiheit |
| [EduKSX-Glossary#684](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/684) | Öffentliche API (S8) erneut prüfen |

### 6. UI: Stufen und Verteilung

Repo EduKSX-UI, Meilenstein «Stabile Schnittstelle und Verteilung».

| Issue | Inhalt |
|---|---|
| [EduKSX-UI#222](https://github.com/MarkusKeller8200/EduKSX-UI/issues/222) | Exporte in stabil und experimentell trennen, Typen gegen das letzte Release prüfen |
| [EduKSX-UI#223](https://github.com/MarkusKeller8200/EduKSX-UI/issues/223) | @eduksx/ui über eine Paketregistry verteilen |
| [EduKSX-UI#224](https://github.com/MarkusKeller8200/EduKSX-UI/issues/224) | Wissen über das Backend aus dem Design-System lösen, axe im echten Browser |

### 7. Lieferkette im Betrieb

Repo MarKusSX-Operation, Meilenstein «Lieferkette schliessen». Baut auf dem signierten Image der Registry auf.

| Issue | Inhalt |
|---|---|
| [MarKusSX-Operation#174](https://github.com/MarkusKeller8200/MarKusSX-Operation/issues/174) | Images per Digest ausrollen, Signatur prüfen, Rücksprung |
| [MarKusSX-Operation#175](https://github.com/MarkusKeller8200/MarKusSX-Operation/issues/175) | Generator für Kundeninstanzen |
| [MarKusSX-Operation#176](https://github.com/MarkusKeller8200/MarKusSX-Operation/issues/176) | Wiederanlauf des Wächters üben und dokumentieren |
| [MarKusSX-Operation#173](https://github.com/MarkusKeller8200/MarKusSX-Operation/issues/173) | Wiederherstellung auf test durchspielen (bestehend) |

### 8. Blueprint: Referenz statt Kopie

Repo my-github-blueprint, Meilenstein «Referenz statt Kopie».

| Issue | Inhalt |
|---|---|
| [my-github-blueprint#165](https://github.com/MarkusKeller8200/my-github-blueprint/issues/165) | Workflows als Referenz (workflow_call) statt Kopie |
| [my-github-blueprint#166](https://github.com/MarkusKeller8200/my-github-blueprint/issues/166) | Vorlage für signierte Images und gemeinsames Basis-Image |
| [my-github-blueprint#167](https://github.com/MarkusKeller8200/my-github-blueprint/issues/167) | AGENTS-Block: Abweichungen nur über die Architektur, Block kürzen, gemeinsame Skills |

### 9. Ident

Repo EduKSX-Ident, bestehende Meilensteine. Wird in einem eigenen Strang hochgezogen; hier nur die Punkte aus der Bewertung.

| Issue | Inhalt |
|---|---|
| [EduKSX-Ident#54](https://github.com/MarkusKeller8200/EduKSX-Ident/issues/54) | Wiederholschutz für signierte Rückrufe |
| [EduKSX-Ident#24](https://github.com/MarkusKeller8200/EduKSX-Ident/issues/24) | Auf aktuellen Core umstellen (bestehend) |
| [EduKSX-Ident#9](https://github.com/MarkusKeller8200/EduKSX-Ident/issues/9) | Zustellung der S4-Ereignisse (bestehend) |
| [EduKSX-Ident#10](https://github.com/MarkusKeller8200/EduKSX-Ident/issues/10) | Ereignisse auslösen, auch Löschen von Konten (bestehend) |

## Abhängigkeiten

- Connectors-Vertrag: zuerst der Plan in EduKSX-Connectors, dann das Schema hier, dann der PHP-Client, dann die Umstellung der Registry.
- `/metrics`, OIDC-Client und Dienst-Tokens entstehen in Core und erreichen die Module mit dem Core-Update.
- Glossary: fehlt ein Baustein in Core, entsteht zuerst dort ein Issue.
- Digest und Signaturprüfung im Betrieb setzen signierte Images voraus (Registry seit #332, Glossary bereits).
- S3, S6 und S7 hängen an Ident und am Leitstand und stehen darum am Schluss.
