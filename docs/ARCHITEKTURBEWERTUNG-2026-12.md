# Architekturbewertung der EduKSX-Plattform (Dezember 2026)

Stand: 17.12.2026 · Verantwortlich: Markus Keller · Status: **ANALYSE** – keine Konzeptänderung, nichts umgesetzt. Vorschläge werden erst nach Freigabe als Issue je Repository umgesetzt.

> **Gekürzte Fassung.** Dieses Repository ist öffentlich. Einzelheiten zu Befunden der Sicherheit und des Datenschutzes (betroffene Dateien, Einstellungen, Wege) stehen deshalb nicht hier, sondern im vollständigen Bericht bei Projektverantwortliche:r. Betroffene Stellen sind mit «Einzelheiten nicht öffentlich» gekennzeichnet.

## 1. Kurzfassung

Geprüft wurden neun Repositories: EduKSX-Architektur, -Core, -UI, -Glossary, -Registry, -Ident, -Connectors, MarKusSX-Operation und my-github-blueprint. Es wurde nur gelesen, nichts verändert und nichts ausgeführt.

**Gesamturteil: Die Basis ist gut und tragfähig. Das grösste Risiko ist nicht die Technik, sondern die Breite.** Konzept, Werkzeuge und Modulzahl sind für ein Team von mehreren Personen ausgelegt. Der Code der zwei laufenden Module ist sorgfältig, aber Zielbild und Wirklichkeit laufen an mehreren Stellen auseinander, und einige Bausteine des Zielbilds (Ident, Ereignisse, PostgreSQL im Betrieb, Stammdaten-Modul) sind noch gar nicht im Einsatz.

| Bereich | Urteil | Kern der Begründung |
| --- | --- | --- |
| Grundidee und Modulschnitt | gut | Eigenständige Module mit gemeinsamer Bibliothek statt verteilter Dienste: richtig für diese Grösse |
| Frameworks | gut | Laravel 13, Inertia 3, React 19, Tailwind 4: verbreitet, produktiv, aktuell gehalten |
| Codequalität und Prüfungen | gut | PHPStan 7 bis 8, Mutationstests in Core, PostgreSQL-Lauf, Spectral, axe-core, SHA-gepinnte Actions |
| Verteilung der gemeinsamen Pakete | schwach | Core per Git-Quelle, UI per Release-Tarball, keine Paketregistry, Versionen driften (Ident auf Core 0.1, Module auf 0.8) |
| Schnittstellen zwischen Modulen | lückenhaft | S1 bis S8 sind gut beschrieben, aber S2 (JWT), S4 ausgehend, S6, S7 und `/metrics` in Core fehlen; die Registry hat einen Vertrag mit 55 Pfaden ohne eine einzige API-Route |
| Stammdaten | ungeklärt | `connect` soll Personen und Klassen führen, existiert aber nicht; die Registry bindet Escola direkt an |
| Deployment | brauchbar, nicht am Ziel | Schwimmende Tags statt Digest, keine Signaturprüfung, kein automatischer Rücksprung, ein prod-Server, Kundeninstanzen von Hand |
| Datenhaltung | Widerspruch | Ziel ist PostgreSQL mit RPO 1 Minute; in Betrieb ist nur SQLite mit Litestream |
| Datenschutz | gut im Code, eine dringende Frage | Ein Befund in EduKSX-Connectors ist sofort zu klären (Einzelheiten nicht öffentlich) |
| Ablauf und Dokumentation | überladen | Rund 2,7 MB Dokumentation, Blueprint als Kopie in jedem Repo mit fünf verschiedenen Ständen |

**Die drei wichtigsten Schritte**

1. Den Befund 1 in EduKSX-Connectors klären, bevor sonst etwas geschieht (Abschnitt 7).
2. Breite reduzieren: zwei Module zur Produktreife bringen, Ident und weitere Module zurückstellen, bis ein zweites Modul dieselben Konten wirklich braucht.
3. Die Lieferkette schliessen: Pakete über eine Registry, Images per Digest mit Signaturprüfung und Rücksprung, ein gemeinsames Basis-Image.

## 2. Produktbild: wo EduKSX heute steht

![Produktbild: drei Schichten mit zwölf Bausteinen und ihrem Stand](bilder/bewertung-produktbild.png)

Die Zeichnung folgt der Einteilung aus dem Auftrag: eigenständige Module oben, das Ökosystem in der Mitte, das Fundament unten.

**Was dabei auffällt**

- **Die Einteilung im Auftrag und im Architektur-Repo stimmt nicht überein.** Im Auftrag ist die Registry eigenständig. Die Modulübersicht ordnet sie dagegen unter `connect` ein («Fachmodul auf Basis der Stammdaten aus connect»). In der Praxis ist sie eigenständig: Sie führt Lernende, Klassen und Lehrpersonen selbst und holt Daten direkt aus Escola (`app/Escola/ConnectorsEscolaClient.php`). Das sollte als Entscheid festgehalten werden, sonst baut jedes weitere Modul seine eigenen Personendaten.
- **19 Modulschlüssel sind vergeben, zwei Module laufen.** Fünf weitere Repos sind angelegt und leer oder Prototyp. Jedes angelegte Repo kostet Pflege (Blueprint, Dependabot, Dokumente), auch ohne Code.
- **Core und UI sind keine Module, sondern das Fundament.** Sie gehören in jedem Modul dazu, auch in den eigenständigen. Das Ökosystem unterscheidet sich von den eigenständigen Modulen nur durch die gemeinsamen Stammdaten.
- **Ident ist seit dem 22.11.2026 freiwillig** (lokales Login ist der Standard). Damit ist Ident kein Fundament mehr, sondern ein Zusatz für Kunden mit mehreren Modulen.

**Vorschlag für ein klares Produktbild**

| Schicht | Inhalt | Regel |
| --- | --- | --- |
| Fundament | `eduksx/core`, `@eduksx/ui`, Basis-Image, Blueprint | steckt in jedem Modul, keine eigenen Daten |
| Eigenständige Produkte | Glossary, Codex, Registry, Connectors | laufen allein, eigene Anmeldung, eigene Daten, eigener Preis |
| Ökosystem | Module, die Personen und Klassen teilen | erst wenn zwei Module dieselben Stammdaten brauchen; dann entsteht `connect` aus dem, was die Registry schon hat |
| Zusatzdienste | Ident, Leitstand `ops`, Suite für Selbst-Hosting | erst bei Bedarf eines zahlenden Kunden |

## 3. Basis und Frameworks

**Die Wahl ist gut und sollte bleiben.** Laravel mit Inertia und React ist für ein kleines Team die produktivste Kombination für formularlastige Fachanwendungen: eine Anwendung statt getrenntem Frontend, Warteschlangen, Mandanten und Tests sind eingebaut. Der Entscheid «Bibliothek statt Dienst» für Core vermeidet die Betriebslast verteilter Systeme.

| Baustein | Einschätzung | Bemerkung |
| --- | --- | --- |
| Laravel 13, PHP 8.5 | geeignet | Regel «nur Versionen mit Fehlerkorrekturen» ist streng: sie erzwingt jedes Jahr einen PHP-Wechsel in allen Modulen |
| Inertia 3, React 19, TypeScript 7 | geeignet | Sehr neue Hauptversionen von TypeScript, Vite und Vitest; für eine Person bedeutet das laufenden Umstellungsaufwand |
| Tailwind 4 mit `@eduksx/ui` | geeignet | Tokens als einzige Quelle, Regel «nur Tokens» wird getestet |
| SQLite **und** PostgreSQL | fraglich | Jede Migration und jeder Test doppelt; die Registry braucht dafür ein eigenes Hilfsmittel (`Support/SqliteSchemaEdit.php`) |
| `php:8.5-apache` als Image | verbesserbar | Kein `USER` im Dockerfile, Vorgabe `QUEUE_CONNECTION=sync`; Dockerfile und Entrypoint sind zwischen Glossary und Registry kopiert und laufen bereits auseinander |
| Zitadel für Ident | offen | Nur als PoC; Zitadel liefert weder SCIM noch DPoP, die Brücke muss beides ersetzen |
| Python (FastAPI) für Connectors | Ausnahme | Sachlich vertretbar (HTML-Auslesen von Escola), aber ein zweiter Stack ohne Eintrag im Ausnahmeregister |

**Unzulänglichkeiten**

- **Zwei Datenbanken sind teuer und der teurere Weg ist unerprobt.** Das Zielbild nennt PostgreSQL für alles Zentrale. In Betrieb ist ausschliesslich SQLite, auch für die Registry mit besonders schützenswerten Daten. PostgreSQL läuft nur in der CI. Empfehlung: je Betriebsart genau eine Datenbank festlegen. Entweder SQLite mit Litestream als Standard bis zu einer klaren Grenze (dann die RPO-Vorgabe im DB-Standard daran anpassen), oder PostgreSQL für alles mit Personendaten und SQLite nur noch für das Selbst-Hosting.
- **Core wächst zum Sammelbecken.** Der Grundsatz lautet «nichts auf Vorrat». Core 0.8 enthält aber E-Mail-Versand über SMTP, Microsoft Graph und Gmail, Archivangebot, AHV-Prüfung, Rollenanträge und Notfallzugriff. Jede Änderung dort trifft alle Module. Empfehlung: Core in einen kleinen stabilen Kern und optionale Zusatzpakete teilen (zum Beispiel `eduksx/core-mail`).
- **Das Glossary nutzt Core nur teilweise.** `app/Data` (9 Dateien), `Support/Totp.php`, `Support/Settings.php` und `Access/PasswordPolicy.php` stehen neben gleichnamigen Klassen in Core. Das Referenzmodul ist damit nicht mehr die Referenz; die Registry ist weiter.
- **Kein Schutz vor Brüchen in den Paketen.** Beide Pakete sind 0.x mit sehr schnellen Versionssprüngen (UI von 0.5 auf 0.13 in rund drei Wochen). Es gibt keine automatische Prüfung der öffentlichen Schnittstelle, nur den CHANGELOG. `@eduksx/ui` exportiert 182 Namen aus einem einzigen Einstieg, ohne Trennung in stabil und experimentell.
- **Tests der Oberfläche fehlen fast ganz.** Die Registry hat 149 TSX-Dateien und keinen JavaScript-Test, das Glossary nur für den Highlighter. Die Abdeckungsgrenze von 80 % wird nirgends erzwungen (`coverage: none` in allen Läufen).

## 4. Schnittstellen

Die acht Plattform-Schnittstellen S1 bis S8 sind sauber beschrieben, versioniert und für S1, S4, S5 und S6 mit JSON-Schemas und Beispielen in `spec/v1` hinterlegt. Das ist überdurchschnittlich. Umgesetzt ist davon bisher vor allem, was ein einzelnes Modul für sich braucht. **Der Austausch zwischen zwei Modulen über diese Schnittstellen ist noch nirgends im Einsatz; die einzige gelebte Verbindung (Registry zu Connectors) läuft daran vorbei.**

| Nr. | Soll | Ist | Stand |
| --- | --- | --- | --- |
| S1 | Anmeldung über OIDC, lokal als Standard | Lokale Anmeldung mit TOTP in Core; kein OIDC-Client, keine Passkeys in Core | teilweise |
| S2 | Dienst zu Dienst mit OAuth2 Client Credentials und JWT | Eigene undurchsichtige Tokens mit Scopes (`AuthenticateServiceToken`), kein JWT, kein JWKS | Ersatzlösung |
| S3 | Konten in isolierte Instanzen (JIT, SCIM bei Bedarf) | nicht umgesetzt | offen |
| S4 | Signierte Ereignisse (CloudEvents, HMAC) | Empfang in Core vorhanden; Ident sendet nichts; Registry schreibt eine Outbox | halb |
| S5 | Steckbrief, `/up`, `/health`, `/metrics`, OpenTelemetry | Steckbrief und `/health` in Core; `/metrics` nur im Glossary selbst gebaut | teilweise |
| S6 | Heartbeat und Aufträge an den Leitstand | nicht umgesetzt, Leitstand `ops` existiert nicht | offen |
| S7 | `GET /api/v1/me/modules` für den Modulwechsel | nicht umgesetzt; die Kopfzeile in `@eduksx/ui` ist vorbereitet | offen |
| S8 | Öffentliche REST-API nach API-Standard | Glossary vollständig (OpenAPI 3.1, Spectral, oasdiff, Idempotenz); Registry nur als Vertrag | uneinheitlich |

**Unzulänglichkeiten**

- **Registry: Vertrag ohne Umsetzung.** `openapi/registry-v1.json` beschreibt 55 Pfade, `routes/api.php` enthält einen leeren Block. «Vertrag zuerst» ist gewollt, aber ohne Abgleich mit echten Routen und ohne oasdiff veraltet der Vertrag unbemerkt. Entweder als Entwurf kennzeichnen oder einen Test einführen, der Vertrag und Routen vergleicht.
- **S2 hat zwei Wahrheiten.** Das Konzept verlangt JWT über Ident, gebaut sind modul-eigene Tokens. Da Ident freiwillig ist, braucht es die modul-eigenen Tokens ohnehin dauerhaft. Empfehlung: diese als Standard festschreiben und JWT als Zusatz für Kunden mit Ident behandeln.
- **Vorgabe beim Ereignisempfang in Core.** Eine Voreinstellung sollte strenger sein (Einzelheiten nicht öffentlich).
- **Der Vertrag der Connectors steht ausserhalb der Plattform.** Die zehn Fremd-APIs teilen einen brauchbaren Vertrag (`/plugin.json` mit OpenAPI und `x-eduksx`, `X-API-Key`, Schreibschalter, Probelauf). Er liegt aber nicht in `spec/` und weicht vom API-Standard ab (deutsche Pfade, eigenes Fehlerformat). Die Registry ruft die Connectors bereits direkt auf.
- **Ident-Brücke.** Der Empfang der Aufrufe ist noch nicht für den Betrieb gehärtet, und die Brücke gibt das Löschen eines Kontos nicht an die Module weiter (Einzelheiten nicht öffentlich).
- **API-First ist nur im Glossary erfüllt.** Die Regel «jede Fachfunktion auch als API» (API-Standard G4) gilt seit dem 22.11.2026. Die Registry hat 83 Controller und keine API. Für ein isoliertes Modul mit hohem Schutzbedarf ist das vertretbar, sollte aber als Ausnahme eingetragen sein.

**Empfehlung zur Reihenfolge:** Zuerst die eine Schnittstelle bauen, die heute gebraucht wird (Registry zu Connectors, mit Vertrag in `spec/`), und daran S2 und das Fehlerformat erproben. S3, S6 und S7 erst angehen, wenn ein Kunde sie auslöst.

## 5. Deployment und Betrieb

![Release-Kette: fünf Schritte bis prod und vier Lücken](bilder/bewertung-release-kette.png)

Die roten Felder zeigen, wo die Kette vom Zielbild abweicht (Plattform 7.4: signiertes Image mit Digest, Ringe, Prüfung, Rücksprung).

**Was gut ist**

- Der Betrieb ist für den heutigen Umfang sehr sorgfältig: Wartungsfenster mit «test vor prod», Litestream mit monatlichem automatischem Wiederherstellungstest, Geheimnisse konsequent ausserhalb des Repos (SOPS und age), Fremd-Images meist per Digest gepinnt, Drift-Prüfung für Cloudflare.
- Protokolle (VictoriaLogs, Vector), Überwachung (Uptime Kuma, Beszel) und Alarme (ntfy) sind vorhanden.
- Das Glossary-Image ist mit cosign signiert und trägt SBOM und Provenance.

**Unzulänglichkeiten**

| Thema | Befund | Folge |
| --- | --- | --- |
| Eigene Images | `:stable`, `:beta`, `:test` statt Digest (`stacks/eduksx-prod/glossary/compose.yaml:13`) | Der laufende Stand ist nicht eindeutig; ein Rücksprung auf «die Version von gestern» ist nicht definiert |
| Signatur | Registry-Image ohne cosign; auf den Servern wird keine Signatur geprüft | Die Signatur des Glossary bringt heute keinen Schutz |
| Rücksprung | Sicherung vor und `/up` nach dem Update, aber kein automatisches Zurücksetzen | Ein fehlerhaftes Release bleibt bis zum Eingriff von Hand |
| Datenbank | Kein PostgreSQL in Betrieb; die Vorlage `vorlagen/postgres-pitr` ist nicht ausgerollt | Die Vorgabe RPO 1 Minute mit Wiederherstellung auf einen Zeitpunkt ist für kein Modul nachgewiesen |
| Ausfallsicherheit | Ein prod-Server; der Wächter trägt Komodo, VPN, Protokolle, Runner und Tunnel zugleich | Fällt der Wächter aus, sind Ausrollen und Verwaltungszugang weg |
| Kundeninstanzen | Kein Generator: Stack-Ordner, Komodo-Eintrag, Caddy, DNS und Backup von Hand; Infomaniak-Server ohne API | Die Betriebsart «isoliert je Kunde» skaliert so nicht über eine Handvoll Instanzen |
| Zustandslosigkeit | Sitzung, Cache und Warteschlange in der Datenbank, Dateien im Volume; Redis und Object Storage kommen nicht vor | Für eine Instanz in Ordnung, für «zwei Kopien web» (Plattform 7.2) nicht vorbereitet |
| Image-Aufbau | Apache-Image ohne `USER`, Dockerfile und Entrypoint je Modul kopiert | Sicherheitsvorgaben und Korrekturen müssen in jedem Modul einzeln nachgezogen werden |
| Eigenbau | Über 60 Skripte, `host/einrichten.sh` mit 553 Zeilen, Operation Center als lokale Anwendung auf einem Arbeitsplatz | Hohe Pflegelast und Abhängigkeit von einer Person und einem Gerät |
| Dokumente | Architektur nennt 1Password, Entra ID und CrowdSec an Caddy; in Betrieb sind SOPS mit age, Pocket ID mit Passkeys und CrowdSec nur auf Netzebene | Wer nach Konzept prüft, prüft das Falsche |

**Einschätzung zu Kubernetes:** Der Entscheid, erst ab mehr als 30 isolierten Instanzen umzusteigen, ist richtig. Vorher lohnt sich der Generator für Kundeninstanzen deutlich mehr.

## 6. Befunde je Repository

### EduKSX-Architektur

- **Stand:** 0.3.0 eingefroren, Erweiterungsrunde 0.4.0; rund 420 KB Konzepte, Schemas in `spec/v1`, Entwurf Datenmodell in DBML.
- **Stärken:** Entscheide mit Nummer, Datum und Status; Widersprüche werden ausdrücklich geführt (Gesamtprüfung W1 bis W14); Verbindlichkeitsstufen; Modulregister als einzige Quelle für Schlüssel.
- **Schwächen:** Die Dokumente veralten schneller, als sie nachgeführt werden. Register und Projektstand nennen Core 0.2.0, veröffentlicht ist 0.8.0. Der Betrieb weicht in mehreren Werkzeugen ab (Abschnitt 5). Das Konzept ist «eingefroren», während sich die Umsetzung an wesentlichen Stellen anders entschieden hat (lokales Login, SQLite). Das Konzept `connect` (#43) fehlt, obwohl mehrere Module darauf aufbauen.

### EduKSX-Core (`eduksx/core` 0.8.0)

- **Stärken:** 54 Quelldateien, 104 Testdateien, PHPStan Stufe 8, Mutationstests, Abdeckung über 90 %, Architekturregeln mit phpat. Sicherheitsdetails sind durchdacht (zeitkonstante Vergleiche, TOTP mit Wiederholschutz, SMTP-Host gegen SSRF geprüft, Tokens nur als Hash gespeichert).
- **Schwächen:** Nicht auf Packagist, obwohl so beschlossen (Core C5); Module binden es als Git-Quelle ein. Kein automatischer Schutz vor Brüchen der Schnittstelle. Nur eine Laravel-Version in der CI. Umfang wächst über «nichts auf Vorrat» hinaus. Es fehlen OIDC-Client, JWT-Prüfung und `/metrics`.

### EduKSX-UI (`@eduksx/ui` 0.13.0)

- **Stärken:** Eine Quelle für Tokens, 86 Bausteine, drei Themes, axe-core und Kontrastprüfung in den Tests, Bildvergleich mit Playwright über 56 Seiten, nur eine Laufzeit-Abhängigkeit.
- **Schwächen:** Verteilung als Tarball am GitHub-Release, ohne Registry. 182 Exporte aus einem Einstieg, keine Stufen stabil und experimentell, kein Grössenbudget. axe läuft nur in jsdom, nicht im echten Browser. Enthält mit `createCoreMailClient` Wissen über das Backend, das in ein Design-System nicht gehört.

### EduKSX-Glossary (0.23.0-beta.2)

- **Stärken:** Vollständigstes Modul: OpenAPI 3.1 mit Spectral und oasdiff, Idempotenz, Dienst-Tokens mit Scopes, MCP-Server, signiertes Image mit SBOM, ZAP und CodeQL. Dazu Browser-Erweiterung und Highlighter als eigene Pakete.
- **Schwächen:** Eigene Kopien von Core-Bausteinen (Historie, TOTP, Einstellungen, Passwortregeln). Keine Prüfung der Barrierefreiheit in der CI. Rechte über einzelne Gates statt über die Rechte-Matrix aus Core. 706 KB Dokumentation.

### EduKSX-Registry (0.4.0)

- **Stärken:** Mandantentrennung im Datenmodell (Global Scope in 54 von 55 Modellen, zusammengesetzte Fremdschlüssel, Auflösung über die Domain). Echte Datenschutzmechanik: Verschlüsselung auf Feldebene, Löschläufe mit zehn Kategorien, Historie und Sicherheitsprotokoll aus Core, Uploads werden nie gespeichert. Nutzt Core konsequent.
- **Schwächen:** Image ohne Signatur. Vertrag mit 55 Pfaden ohne Routen. Die Mandantentrennung wird an mehreren Stellen von Hand statt über einen Mechanismus gesichert; Test- und Demo-Modus liegen im produktiven Code; der Wechsel des Schlüssels für die Feldverschlüsselung ist offen (Einzelheiten nicht öffentlich). Keine Tests der Oberfläche. `routes/web.php` mit 869 Zeilen. Das Modul ist in kurzer Zeit sehr gross geworden (rund 56 000 Zeilen PHP, 109 Migrationen).

### EduKSX-Ident (Brücke 0.1.0)

- **Stärken:** Sehr klein (rund 450 Zeilen), Zitadel wird nicht nachgebaut, Konten über `issuer` und `subject`, Löschen wird umgesetzt, im Protokoll nur ein Hash.
- **Schwächen:** Kein Portal, nur drei Rückruf-Routen und zwei Artisan-Befehle. Von S1 bis S7 ist nur der Claims-Teil umgesetzt. Core `^0.1` statt 0.8, Blueprint auf einem alten Stand, kein Dockerfile, einziges Repo mit `pull_request_target`. Seit dem Entscheid «lokales Login als Standard» fehlt Ident der zwingende Abnehmer.

### EduKSX-Connectors

- **Stärken:** Klare Schutzmuster (Schreiben standardmässig aus, Probelauf, Nachkontrolle), gemeinsamer Vertrag `plugin.json`, API-Server nur im internen Netz, Testplattform DEV im Plattform-Stack mit 2FA.
- **Schwächen:** Ein Befund zum Datenschutz und einer zum Zugriffsschutz sind sofort zu klären (Einzelheiten nicht öffentlich). Neun von zehn Anbindungen sind nicht gegen das echte System geprüft. Escola wird per HTML ausgelesen, mit Sitzung im Speicher. Zuschnitt auf eine einzelne Schule. `docs/DATENSCHUTZ.md` ist durchgehend offen.

### MarKusSX-Operation

Siehe Abschnitt 5. Zusätzlich: Die Anfrage an die Datenschutzstelle zu Cloudflare (C4) ist laut Repo noch nicht versandt.

### my-github-blueprint (0.12.0)

- **Stärken:** Gute Sicherheitsvorgaben (Actions per SHA, minimale Rechte), Probelauf, Konformitätsprüfung, ein einheitlicher Ablauf über alle Repos.
- **Schwächen:** Verteilung als Kopie: 15 bis 17 Skripte und 13 bis 15 Workflows je Repo, rund 4500 bis 5300 Zeilen. Fünf verschiedene Stände in neun Repos (0.12.0, 0.11.1, 0.11.0, 0.10.0, 0.1.0). Keine cosign-Vorlage für Docker-Images. Der Ablauf mit Status-Labels, Meilensteinen, Testlisten und Freigabestufen ist für eine Person mit KI-Agenten schwer.

## 7. Unzulänglichkeiten, nach Dringlichkeit

**Sofort klären**

| Nr. | Befund | Warum dringend |
| --- | --- | --- |
| 1 | EduKSX-Connectors: Befund zum Datenschutz (Einzelheiten nicht öffentlich). | Betrifft das IDG; zu klären, bevor sonst etwas geschieht. |
| 2 | Registry-Image ohne Signatur, bei höchstem Schutzbedarf der Plattform. | Kleine Änderung, grosse Wirkung; die Vorlage steht im Glossary. |
| 3 | EduKSX-Connectors: Befund zum Zugriffsschutz der Anbindungen (Einzelheiten nicht öffentlich). | Der Schutz hängt heute allein am Netz. |

**Strukturell, hoch**

| Nr. | Befund | Wirkung |
| --- | --- | --- |
| 4 | Breite vor Tiefe: 19 Schlüssel, mehrere leere Repos, zwei laufende Module, ein nicht produktiver Identitätsdienst. | Pflege verteilt sich, kein Modul erreicht den Zustand «fertig und verkauft». |
| 5 | Stammdaten ungeklärt: `connect` fehlt, die Registry führt Personen selbst und bindet Escola direkt an. | Jedes weitere Modul wiederholt das; die spätere Zusammenführung wird teuer. |
| 6 | Gemeinsame Pakete ohne Registry und ohne Schutz vor Brüchen; Versionen driften. | Jedes Update ist Handarbeit je Modul; Ident ist bereits abgehängt. |
| 7 | Lieferkette nicht geschlossen: kein Digest, keine Signaturprüfung, kein Rücksprung, keine Ringe. | Ein fehlerhaftes oder manipuliertes Image erreicht prod ungebremst. |
| 8 | Datenbank: Ziel PostgreSQL mit Wiederherstellung auf einen Zeitpunkt, Betrieb SQLite; doppelte Pflege im Code. | Aufwand ohne Nutzen, Nachweis der RPO fehlt. |
| 9 | Konzept und Wirklichkeit laufen auseinander (Core-Version, Werkzeuge im Betrieb, Anmeldung, S2). | Agenten und Menschen arbeiten nach veralteten Vorgaben; jede Sitzung liest sie erneut. |

**Strukturell, mittel**

| Nr. | Befund | Wirkung |
| --- | --- | --- |
| 10 | Blueprint als Kopie mit fünf Ständen. | Jede Verbesserung neunmal nachziehen. |
| 11 | Dockerfile und Entrypoint je Modul kopiert, Apache ohne `USER`. | Drift, unnötige Rechte im Container. |
| 12 | Core als Sammelbecken; Glossary mit eigenen Kopien. | Kopplung aller Module, zwei Umsetzungen derselben Regel. |
| 13 | Registry: Mandantentrennung stellenweise von Hand gesichert, Test- und Demo-Modus im produktiven Code, Schlüsselwechsel offen. | Mandantentrennung und Vertraulichkeit hängen an Sorgfalt statt an einem Mechanismus. |
| 14 | Oberfläche ohne Tests; Abdeckung nicht erzwungen; axe nur in der Registry. | Der beschlossene Prüfbefehl `ci:check` ist in keinem Modul vollständig. |
| 15 | Ein prod-Server, Wächter als einzelner Knoten, Kundeninstanzen von Hand, Operation Center an einem Arbeitsplatz. | Ausfall und Wachstum treffen dieselbe Person. |
| 16 | Ident-Brücke: Empfang nicht gehärtet, keine Weitergabe von Löschungen, kein Portal. | Für den Betrieb noch nicht geeignet. |
| 17 | Dokumentation und Ablauf sehr umfangreich (rund 2,7 MB, Einstieg je Sitzung in der Registry rund 85 KB). | Zeit und Tokenkosten in jeder Sitzung, siehe Abschnitt 9. |

## 8. Verbesserungsvorschläge und Reihenfolge

![Reihenfolge: vier Phasen ohne Termine](bilder/bewertung-reihenfolge.png)

Die Reihenfolge ist ein Vorschlag ohne Termine. Nichts davon ist ausgeführt; jeder Punkt wäre nach den Regeln der Repos ein eigenes Issue mit Freigabe.

### Phase 1: Absichern

1. **Connectors:** Befund 1 klären (Einzelheiten nicht öffentlich).
2. **Registry:** cosign und Attest aus dem `image.yml` des Glossary übernehmen (Befund 2).
3. **Connectors:** Befund 3 beheben: ein gemeinsames Auth-Modul in `shared/` für alle Anbindungen.
4. **Core:** strengere Voreinstellung beim Ereignisempfang.

### Phase 2: Lieferkette schliessen

5. **Pakete über eine Registry:** `eduksx/core` auf Packagist (wie in Core C5 beschlossen), `@eduksx/ui` auf npm oder GitHub Packages. Module pinnen eng (`~0.8.0`), Renovate schlägt Updates vor.
6. **Schutz vor Brüchen:** öffentliche Schnittstelle in Core und UI markieren (stabil, experimentell, intern) und in der CI gegen das letzte Release vergleichen. Zusätzlich ein Lauf mit den niedrigsten erlaubten Abhängigkeiten.
7. **Digest statt Tag:** Das Release eines Moduls öffnet im Betriebs-Repo einen PR mit dem neuen Digest. Vor dem Ausrollen prüft der Server die Signatur. Damit ist der Rücksprung einfach der vorherige Digest; er lässt sich nach einem fehlgeschlagenen `/up` automatisch auslösen.
8. **Ein Basis-Image** `eduksx/php-base` mit Apache oder FrankenPHP, eigenem Benutzer, php.ini, Healthcheck und dem Entrypoint für web, worker und scheduler. Die Module enthalten nur noch ihren Code. Die cosign-Schritte gehören in die Vorlage des Blueprints.
9. **Blueprint als Referenz statt Kopie:** wiederverwendbare Workflows (`workflow_call`) aus dem Blueprint-Repo, je Modul nur noch ein dünner Aufruf mit Version. Die Skripte als eine versionierte Action.

### Phase 3: Zwei Produkte fertig machen

10. **Glossary:** eigene Kopien durch Core ersetzen, axe-core aus der Registry übernehmen.
11. **Registry:** einen benannten, getesteten Weg für Zugriffe ohne Mandanten-Scope einführen und einen Test, der jedes Modell mit `organization_id` auf den Scope prüft. Test- und Demo-Modus aus dem produktiven Image nehmen. Schlüsselwechsel umsetzen. Vertrag mit den Routen abgleichen oder als Entwurf kennzeichnen.
12. **Eine Datenbank je Betriebsart** entscheiden und die andere aus der Pflicht nehmen. Die gewählte Sicherung einmal auf test vollständig durchspielen, bevor Daten von Lernenden auf prod kommen.
13. **Prüfbefehl vervollständigen:** Abdeckung messen und erzwingen, Tests für die Oberfläche der wichtigsten Abläufe, `ci:check` in beiden Modulen gleich.
14. **Core teilen:** kleiner stabiler Kern (HTTP, Datenbank, Historie, Rechte, Anmeldung) und Zusatzpakete (Mail, Archiv). Ziel ist Core 1.0 mit Stabilitätszusage.
15. **Konzept auftauen und nachführen:** je Konzept eine kurze Seite «Stand der Umsetzung» statt verstreuter Nachträge; Status-Tabellen aus den Dokumenten entfernen (sie stehen in GitHub). Werkzeuge des Betriebs nur noch in Operation.

### Phase 4: Ökosystem

16. **`connect` aus der Registry herauslösen**, sobald ein zweites Modul dieselben Personen und Klassen braucht. Bis dahin in der Registry eine klare Grenze ziehen (eigener Ordner, eigene Tabellen), damit das Herauslösen möglich bleibt. Den Vertrag der Connectors als `spec/v1/connector` in das Architektur-Repo aufnehmen und den PHP-Client aus `testplattform-dev/app/Connectors` als Paket bereitstellen.
17. **Generator für Kundeninstanzen:** eine Vorlage und ein Skript, das Stack, Komodo-Eintrag, Caddy, DNS und Backup erzeugt. Das ist die Voraussetzung für die Betriebsart «isoliert».
18. **Ident zurückstellen**, bis ein Kunde zwei Module mit denselben Konten nutzt. Vorher den OIDC-Client in Core bauen und direkt gegen Entra ID einsetzen; das deckt den häufigsten Fall bei Schulen ab und ist die Vorarbeit für Ident.
19. **Leere Repos archivieren** oder als «geplant» ohne Repo führen, bis die Arbeit beginnt.
20. **Wiederanlauf des Wächters** einmal üben und dokumentieren; CrowdSec an Caddy anbinden; die Anfrage an die Datenschutzstelle versenden.

### Was ausdrücklich bleiben sollte

- Bibliothek statt Dienst, ein Image je Modul, Compose statt Kubernetes.
- Laravel, Inertia, React, Tailwind und die Tokens als einzige Quelle für Farben.
- Lokales Login als Standard, föderierte Anmeldung als Zusatz.
- Die Disziplin bei Entscheiden, Datenklassen, Löschfristen und Testdaten.

## 9. Agenten, Skills und Tokenkosten

### So wurde diese Analyse aufgeteilt

| Rolle | Aufgabe | Modell | Verbrauch |
| --- | --- | --- | --- |
| Hauptchat | Architektur-Repo, Soll-Bild, Nachprüfung, Bericht | Fable | Kontext blieb klein, weil kein Code hineinkam |
| Agent A | Core und UI | Sonnet | rund 118 000 Tokens, 14 Aufrufe |
| Agent B | Glossary und Registry | Sonnet | rund 115 000 Tokens, 21 Aufrufe |
| Agent C | Ident und Connectors | Sonnet | rund 112 000 Tokens, 13 Aufrufe |
| Agent D | Operation und Blueprint | Sonnet | rund 114 000 Tokens, 14 Aufrufe |

Die vier Agenten liefen gleichzeitig und brauchten je rund anderthalb Minuten. Jeder bekam dieselbe Kurzfassung des Solls und gab einen Steckbrief von höchstens 900 Wörtern zurück. Die tragenden Befunde habe ich danach mit wenigen gezielten Abfragen selbst nachgeprüft.

### Vorschlag für die laufende Arbeit

**Agenten: wenige, mit klarer Grenze**

| Agent | Wann | Modell | Bemerkung |
| --- | --- | --- | --- |
| Hauptchat | Planung, Umsetzung, Zusammenfassung | grosses Modell | Liest keine fremden Repos selbst, sondern lässt sich berichten |
| `erkunder` (nur lesen) | Fragen über ein anderes Repo oder viele Dateien | kleines Modell | Gibt nur den Befund zurück, nie Dateiauszüge |
| `reviewer` | vor jedem Abschluss | mittleres Modell | Bekommt den Diff, nicht die Begründung |
| `privacy-reviewer` | nur wenn Personendaten, Anmeldung, Rechte, Exporte oder Schnittstellen betroffen sind | mittleres Modell | Bleibt Pflicht in der Registry |
| `tester` | nach der Umsetzung | mittleres Modell | Führt nur die betroffenen Tests aus |

`architect` und `database-designer` würde ich nicht als ständige Rollen führen, sondern nur bei Vorhaben über Modulgrenzen aufrufen. Für kleine Issues genügen Hauptchat und `reviewer`.

**Skills: gemeinsames Wissen einmal pflegen**

- Die fünf Skills der Registry (`db-standards`, `idg-zh-datenschutz`, `ui-richtlinien`, `user-story`, `doku-nachfuehren`) gelten inhaltlich für alle Module, liegen aber nur dort. Sie gehören in den Blueprint oder in ein gemeinsames Plugin, damit alle Repos dieselbe Fassung nutzen.
- Neu: `architektur-soll` (S1 bis S8 und Stack auf einer Seite) und `modul-audit` (Prüfraster nach Plattform §6). Damit muss kein Agent die Konzepte selbst lesen.
- Neu: `release` (Ablauf Version, PR, Tag) statt des langen Abschnitts in jedem `AGENTS.md`.

### Wo heute Tokens verloren gehen

| Stelle | Umfang | Vorschlag |
| --- | --- | --- |
| Pflichtlektüre zu Beginn jeder Sitzung in der Registry (`AGENTS.md`, `UEBERGABE.md`, `PROJEKTSTAND.md`) | rund 85 KB, also etwa 25 000 Tokens, bevor die Arbeit beginnt | `UEBERGABE.md` auf den Abschnitt «Start nächster Chat» kürzen (Ziel unter 5 KB), Älteres ins Archiv |
| `AGENTS.md` mit dem Blueprint-Block in jedem Repo | 8 bis 10 KB je Repo, in jeder Sitzung geladen | Block auf die Leitplanken kürzen, Abläufe in Skills auslagern |
| Konzepte im Architektur-Repo | 420 KB; allein API- und DB-Standard 120 KB | Je Standard eine Kurzfassung von einer Seite für Agenten; das Volldokument nur bei Zweifeln |
| Blueprint-Kopien | rund 5000 Zeilen je Repo, die bei Suchen mitgelesen werden | Referenz statt Kopie (Vorschlag 9) |
| Dokumentation der Registry und des Glossary | 764 KB und 706 KB | Nachträge zusammenführen, Erledigtes archivieren |

Die Zahlen zum Umfang sind gemessen (Dateigrössen). Die Umrechnung in Tokens ist eine Schätzung mit rund 3,5 Zeichen je Token.

## 10. Methode und Grenzen

**Vorgehen:** Einstieg im Architektur-Repo (Plattform, Stack, Core, Modulregister, Modulübersicht, Lückenanalyse, Gesamtprüfung). Daraus eine Kurzfassung des Solls. Vier Agenten haben je zwei Repos dagegen geprüft. Die Befunde, auf denen dieser Bericht ruht, habe ich selbst in den Dateien nachgesehen: Paketquellen in `composer.json` und `package.json`, cosign in den `image.yml`, `routes/api.php` der Registry, die Kopien im Glossary, Image-Tags und Stacks in Operation, die Blueprint-Stände, `USER` in den Dockerfiles, Abdeckung und Tests in der CI sowie die als nicht öffentlich gekennzeichneten Befunde.

**Nicht geprüft**

- Nichts wurde gebaut, gestartet oder getestet. Aussagen zur Laufzeit (Bundle-Grösse, Antwortzeiten, Verhalten der Wartung) sind aus dem Code gelesen, nicht gemessen.
- Die Repos Codex, Intranet, Connect, Flow, Time, Shop, Planner, Suite, Prototyp und das Repo mit den Geheimnissen gehören nicht zu diesem Projekt und wurden nicht gelesen.
- Der Git-Verlauf der Connectors (nur eine flache Kopie vorhanden).
- Die Stellen der Registry, an denen die Mandantentrennung von Hand gesichert wird, wurden gezählt, nicht einzeln auf Richtigkeit geprüft.
- API- und DB-Standard (120 KB) habe ich nur über Lückenanalyse und Gesamtprüfung berücksichtigt, nicht Regel für Regel.
- Zitadel, Edulog und die Fremdsysteme selbst.
- Rechtliche Würdigung nach IDG: Die Hinweise zum Datenschutz sind technische Beobachtungen, keine Rechtsauskunft.

**Aus den Berichten der Agenten übernommen, ohne eigene Nachprüfung:** Kennzahlen zum Umfang (Zeilen, Anzahl Controller, Modelle, Tests), Einzelheiten der Ident-Brücke, Einzelheiten der Komodo-Wartung und der Sicherung, Einzelheiten zu `@eduksx/ui`.
