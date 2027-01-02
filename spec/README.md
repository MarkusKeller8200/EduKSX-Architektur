# Schnittstellen der EduKSX-Plattform als Schemas (#3)

Stand: 13.11.2026 (Meilenstein 0.2.0) · Status: **BESCHLOSSEN** – Schemas v1 und Festlegungen SP1–SP8 abgenommen am
13.11.2026 (#3). Grundlage: [Plattform §5](../docs/KONZEPT-PLATTFORM.md), [API-Standard](../docs/KONZEPT-API-GUIDELINE.md)
B7, C1, D3, D6.

Die Schnittstellen S1–S8 sind im Plattform-Konzept beschrieben. Hier stehen die Teile, die zwischen Ident, Leitstand
und Modulen ausgetauscht werden, **maschinenlesbar**, damit jedes Modul und `eduksx/core` dagegen prüfen kann. Kein Code
für einzelne Module.

## Inhalt

| Datei | Schnittstelle | Inhalt |
| --- | --- | --- |
| [v1/oidc-claims.schema.json](v1/oidc-claims.schema.json) | S1 | Claims im ID-Token: Standard-Claims, `acr`/`amr`, `eduksx_orgs`, `eduksx_roles`; dazu das Merkmal `eduksx_passkey_required` (SP18, auch in `v2`) |
| [v2/oidc-claims.schema.json](v2/oidc-claims.schema.json) | S1 | Claims im ID-Token nach dem Rollenkonzept im Core: `eduksx_roles` mit Zielorganisation, Version, Art des Akteurs (`actor`, SP12) und Einträgen je Zuweisung (Geltungsbereiche, Herkunft, Delegation); dazu der eigene Claim `eduksx_platform` für Rollen des Plattformkontexts (SP13), auch ohne `eduksx_roles` (SP14); `eduksx_orgs[].role` nur noch Anzeige. Gilt parallel zu `v1`, bis Ident und alle Module umgestellt sind (#195) |
| [v1/event.schema.json](v1/event.schema.json) | S4 | Ereignis als CloudEvents 1.0 (JSON) mit den Arten aus Ident und ihren Daten |
| [v2/event.schema.json](v2/event.schema.json) | S4 | Wie `v1`, dazu die Art `ident.access.changed`: Meldung über Sperren und Entzüge mit fortlaufender Sicherheitsversion (Rollenkonzept im Core E52, #213), je Organisation oder mit `context: platform` für die Plattform (SP13, #218). Gilt parallel zu `v1` |
| [v2/access-state.schema.json](v2/access-state.schema.json) | Ident → Core | Antwort von `GET /api/v1/access/state`: Sperr- und Sicherheitsversionsstand einer Organisation für ein Modul, als Änderungen seit einer Version oder vollständig (E52, #213); mit `?context=platform` der Stand der Plattform für ein Modul, ohne Organisation (SP13, #218) |
| [v2/access-assignment.schema.json](v2/access-assignment.schema.json) | Ident → Core | Antwort von `GET /api/v1/access/assignments/{id}`: vollständige Herkunft einer Zuweisung und aufgelöste Geltungsbereiche, die nie im Token stehen (E53, #213); für beendete Zuweisungen nur Zustand und Ende (SP26, #470) |
| [v2/account-status-request.schema.json](v2/account-status-request.schema.json) | Core → Ident | Inhalt von `POST /api/v1/accounts/status`: Aussteller und bis 500 Paare aus Subjekt und Organisation, mit denen ein Modul den Stand seiner eigenen Konten abfragt ([KONZEPT-BESTANDSABGLEICH.md](../docs/KONZEPT-BESTANDSABGLEICH.md), #258) |
| [v2/account-status.schema.json](v2/account-status.schema.json) | Ident → Core | Antwort darauf: Aussteller, Stand-Kennung `state_id`, Zeitpunkt und je Paar der Status `active`, `unassigned`, `removed` oder `unknown`; keine Rollen, Namen oder Gründe (#258) |
| [v2/transition-report.schema.json](v2/transition-report.schema.json) | Registry → Ident | Inhalt von `PUT /api/v1/transitions/{transition_id}`: ganzer Stand eines Übertritts mit fortlaufender Nummer, nur zufällige Kennungen (KONZEPT-IDENT §3d, IA11, #427) |
| [v2/transition-state.schema.json](v2/transition-state.schema.json) | Ident → Registry | Antwort darauf und auf `GET` für den täglichen Abgleich: übernommene Nummer und Zustand, keine Zuweisungen, keine Anzahl (#427) |
| [v2/access-proposals-request.schema.json](v2/access-proposals-request.schema.json) | Core → Ident | Inhalt von `POST /api/v1/access/proposals`: bis 200 lokal geführte Rollen verknüpfter Konten als Vorschläge, ohne Namen, Adressen und Freitext (KONZEPT-ROLLEN §8n, IA12, #430) |
| [v2/access-proposals.schema.json](v2/access-proposals.schema.json) | Ident → Core | Antwort darauf: nur Empfang, Kennung der Übergabe und Frist für die Bestätigung; kein Ergebnis je Konto (#430) |
| [v2/transition-claims-request.schema.json](v2/transition-claims-request.schema.json) | Registry → Ident | Inhalt von `POST /api/v1/transitions/{transition_id}/claims`: Einlösecodes für Personen anderer Schulgemeinden, nur Kennung und Hashwert (KONZEPT-IDENT UT14, IA13, #439) |
| [v2/transition-claims.schema.json](v2/transition-claims.schema.json) | Ident → Registry | Antwort darauf und auf `GET`: je Kennung nur «offen» oder «eingelöst» (#439) |
| [v2/transition-assignments-request.schema.json](v2/transition-assignments-request.schema.json) | Registry → Ident | Inhalt von `POST /api/v1/transitions/{transition_id}/assignments`: in der Registry bestätigte Zuweisungen im Übertritt, ohne Namen, Adressen und Freitext (KONZEPT-IDENT UT14, IA13, #439) |
| [v2/transition-assignments.schema.json](v2/transition-assignments.schema.json) | Ident → Registry | Antwort darauf: nur Empfang, Kennung der Übergabe und Frist für die Bestätigung (#439) |
| [v2/transition-assignment-list.schema.json](v2/transition-assignment-list.schema.json) | Ident → Registry | Antwort auf `GET /api/v1/transitions/{transition_id}/assignments`: gültige Zuweisungen des Übertritts mit Kennung, ohne Namen (#439) |
| [v2/transition-organizations.schema.json](v2/transition-organizations.schema.json) | Ident → Registry | Antwort auf `GET /api/v1/transition-organizations`: Schulgemeinden, die ihrer Aufnahme in die Auswahl zugestimmt haben, je Eintrag nur Kennung und Name (#532) |
| [v1/signature.schema.json](v1/signature.schema.json) | S4 | Kopfzeile `EduKSX-Signature` |
| [v1/module-manifest.schema.json](v1/module-manifest.schema.json) | S5 | Steckbrief `/.well-known/eduksx-module.json`, mit Abschnitt `ui` für Plugins ([KONZEPT-PLUGINS.md](../docs/KONZEPT-PLUGINS.md)) und `auth.passkey_enforcement` (SP19) |
| [v1/health.schema.json](v1/health.schema.json) | S5 | Antwort von `/health` |
| [v1/me-modules.schema.json](v1/me-modules.schema.json) | S7 | Antwort von `GET /api/v1/me/modules` in Ident: Module der angemeldeten Person in der gewählten Organisation (Schlüssel, Name, Adresse, Symbol; keine Rollen, Auflage D5). Anfrage mit dem Access-Token der Person (Ident #64) |
| [v1/connector.schema.json](v1/connector.schema.json) | Connectors | Beschreibung einer Fremd-API unter `/plugin.json` (Ist-Vertrag der EduKSX-Connectors, #188): Endpunkte, Anmeldung, Einstellungen; optional die Vertragsversion `x-eduksx.vertrag` |
| [v1/connector-problem.schema.json](v1/connector-problem.schema.json) | Connectors | Fehlerantwort der Connectors als `application/problem+json` mit `request_id` (#188) |
| [v1/connector-profile-escola-dossier.schema.json](v1/connector-profile-escola-dossier.schema.json) | Connectors | Profil «Dokument ins Escola-Dossier legen» (#211): sieben Operationen, dazu drei freiwillige seit Profil 1.1 (SP27, #476), Fehlercodes je Status, Feldnamen der Antworten |
| [v1/connector-profile-deepsign-signature.schema.json](v1/connector-profile-deepsign-signature.schema.json) | Connectors | Profil «PDF zur Unterschrift geben» (#211): sechs Operationen, Auftrag, Stand, Prüfsumme des unterschriebenen PDF |
| [v1/search-result.schema.json](v1/search-result.schema.json) | Plugins | Antwort der Such-API eines Moduls: Modulschlüssel, Treffer mit Titel, Kurztext und Permalink ([KONZEPT-PLUGINS.md](../docs/KONZEPT-PLUGINS.md) P10, #52) |
| [v1/ops-instances.openapi.json](v1/ops-instances.openapi.json) | S6 | Heartbeat und Aufträge zwischen Instanz und Leitstand (OpenAPI 3.1); Anmeldung per Client Credentials oder Instanz-Token |

Beispiele liegen unter `v<n>/examples/<name>/valid|invalid/`, hier am Beispiel `v1/examples/<name>/valid|invalid/` (bei OpenAPI `v1/examples/<datei>/<Schema>/…`). Alle Werte sind
erfunden; Adressen nur unter `.example`. Der Steckbrief des Glossary bleibt ein **Entwurf** – die Werte (Version, Rollen,
Ereignisse) übernimmt das Glossary mit Glossary #189.

S2 (Client Credentials, JWT) und S3 (SCIM 2.0) sind Standards ohne eigene Erweiterung; ihre Profile folgen mit dem
Konzept Ident ([KONZEPT-IDENT.md](../docs/KONZEPT-IDENT.md)). S8 (Daten-APIs) beschreibt das anbietende Modul in
seiner eigenen OpenAPI-Datei (API D3); für S7 (`/api/v1/me/modules`) steht die Antwort als Schema hier, den Endpunkt
beschreibt Ident in seiner OpenAPI-Datei.

## Lizenz

`spec/` steht zusätzlich zur GPL-3.0-or-later des Repositorys unter **MIT** ([LICENSE](LICENSE), Doppellizenz
`GPL-3.0-or-later OR MIT`), für alle Versionen. So können `eduksx/core` (MIT) und die Module die Schemas unverändert
ausliefern (Core C11). Angaben `license` in den OpenAPI-Dateien bleiben; die MIT-Lizenz gilt daneben.

## Festlegungen

| Nr. | Frage | Entscheid | Status |
| --- | --- | --- | --- |
| SP1 | Ablage | Quelle der Plattform-Schemas ist dieses Verzeichnis; `eduksx/core` übernimmt die Dateien je Release unverändert (Core C11). Das präzisiert API D3 («gemeinsame Schemas in `eduksx/core`»): Core liefert aus, hier wird gepflegt. | BESCHLOSSEN 13.11.2026 |
| SP2 | Format | JSON Schema Draft 2020-12; HTTP-Schnittstellen als OpenAPI 3.1 (dessen Schemas sind JSON Schema 2020-12) | BESCHLOSSEN 13.11.2026 |
| SP3 | Namen | Felder englisch, `snake_case` (API A2); Arten der Ereignisse `<modul>.<objekt>.<verb>` (API B7) | BESCHLOSSEN (API A2, B7) |
| SP4 | Ereignisarten von Ident | mit Modulschlüssel: `ident.user.*`, `ident.organization.*`, `ident.membership.*`, `ident.role.changed`. Plattform S4 nannte sie ohne Präfix; angeglichen an API B7 | BESCHLOSSEN 13.11.2026 |
| SP5 | Rolle in `eduksx_orgs` | Feld heisst `role` (Plattform S1 schrieb «rolle»); Werte `admin`, `member` | BESCHLOSSEN 13.11.2026 |
| SP6 | Signatur S4 | `EduKSX-Signature: t=<Unix-Sekunden>,v1=<hex>`; HMAC-SHA256 über `<t>.<roher Body>`; mehrere `v1=` beim Schlüsselwechsel; Abweisung nach 300 s; Vergleich in konstanter Zeit | BESCHLOSSEN 13.11.2026 |
| SP7 | Personendaten in Ereignissen und Heartbeat | keine – nur IDs; Schemas verbieten zusätzliche Felder (`additionalProperties: false`) | BESCHLOSSEN (API B7, Plattform S6) |
| SP9 | Vertrag der Connectors | eigener Vertrag `v1/connector*` neben S1–S8 (Entscheid 17.12.2026, Connectors #242). Beschrieben ist der Ist-Stand; Abweichungen vom API-Standard stehen im Ausnahmeregister (API D8). Ausnahme zu SP3: `/plugin.json` folgt dem Format der Intranet-Plugins, unter `x-eduksx` bleiben deutsche Feldnamen. Ausnahme zu SP7: Die Fehlerantwort lässt zusätzliche Felder aus dem Bestand zu. Die Vertragsversion `x-eduksx.vertrag` ist optional, bis die Connectors sie führen (Connectors #249) | BESCHLOSSEN 17.12.2026 (eigener Vertrag); Feldname `vertrag` Vorschlag |
| SP10 | Profile der Connectors | Je Ablauf ein kleiner, fester Ausschnitt des Vertrags als `v1/connector-profile-<api>-<ablauf>.schema.json` (#211, Connectors-Plan Schritt 7). Das Schema prüft die Beschreibung unter `/plugin.json`: Sie muss die Operationen des Profils mit Methode und Pfad anbieten und den Vertrag 2.x führen. `x-eduksx-profile` nennt maschinenlesbar Kopfzeilen, Probelauf und den Fehlercode je HTTP-Status; `$defs` legt die Feldnamen fest, die ein Abnehmer sendet oder liest. Feldnamen bleiben wie im Bestand (SP9); weitere Felder in Antworten werden ignoriert. Eine Operation oder ein Pflichtfeld zu entfernen ist ein Bruch und braucht ein neues Profil | Im Test (Freigabe 17.12.2026, Abnahme offen) |
| SP11 | Sperrstand und Herkunft (Rollenkonzept im Core, E52, E53) | Meldung als S4-Ereignis `ident.access.changed` in `v2/event`; Abgleich und Herkunft als Antworten zweier Leseschnittstellen von Ident (`v2/access-state`, `v2/access-assignment`), Anmeldung mit Dienst-Token (S2). Nur technische IDs (SP7); das `sub` steht für das Konto. Die Sicherheitsversion zählt je Organisation und Modul und steigt je Meldung um 1 | Im Test (Entscheide E52, E53 vom 17.12.2026; Abnahme der Schemas offen) |
| SP12 | Art des Akteurs im Claim (Rollenkonzept im Core, E60) | `eduksx_roles.actor` ist Pflicht und nennt `person`, `guest` oder `service`. Ident setzt den Wert; Module lesen ihn nur aus dem geprüften Token und nennen die Art nie selbst. Ein Claim ohne oder mit unbekanntem Wert wird abgewiesen | Im Test (Entscheid E60 vom 18.12.2026; Abnahme des Schemas offen) |
| SP13 | Plattformkontext (Rollenkonzept im Core, E61, E62) | Rollen des Plattformkontexts stehen im eigenen Claim `eduksx_platform` in `v2/oidc-claims`: Version, Art des Akteurs und je Modul Einträge mit Modulrolle, Zuweisung und Ablauf; keine Organisation, keine Geltungsbereiche, immer befristet. Sperren und Entzüge der Plattform laufen über dieselben Verträge wie SP11 mit `context: platform`: `ident.access.changed` und `v2/access-state` tragen dann keine `organization_id`; ohne `context` gilt wie bisher die Organisation, die dann Pflicht ist. Die Sicherheitsversion der Plattform zählt je Modul | Im Test (Entscheide E61, E62 vom 18.12.2026; Abnahme der Schemas offen) |
| SP14 | Token nur mit Plattformrollen (Rollenkonzept im Core, E63, E64) | Ein Token trägt `eduksx_roles` oder `eduksx_platform` oder beide; `eduksx_orgs` ist nur mit `eduksx_roles` Pflicht. Ein Konto des Plattformbetriebs braucht damit keine Mitgliedschaft in einer Organisation. `eduksx_platform.actor` kennt nur `person` und `service`: Gäste erhalten keine Rechte im Plattformkontext. Trägt ein Token beide Claims, nennen beide dieselbe Art des Akteurs | Im Test (Entscheide E63, E64 vom 18.12.2026; Abnahme des Schemas offen) |
| SP15 | Geltungsbereiche im Token (Rollenkonzept im Core, E45, E53) | `scopes` in `v2/oidc-claims` kennt die Typen `pupil` und `relation` nicht: Ein Geltungsbereich für ein einzelnes Kind oder eine Beziehung steht nie im Token. Der Core löst ihn serverseitig über den Verweis auf die Zuweisung auf (`v2/access-assignment`, SP11), wo beide Typen erlaubt bleiben. Ein Claim mit einem der beiden Typen wird abgewiesen | Im Test (Entscheid E45; Abnahme des Schemas offen, #215) |
| SP16 | Bestandsabgleich (KONZEPT-BESTANDSABGLEICH BA1–BA3, BA9, BA10, BA15) | Anfrage und Antwort von `POST /api/v1/accounts/status` als `v2/account-status-request` und `v2/account-status`. Die Anfrage nennt weder Modul noch Instanz (Ident leitet beide aus dem Dienst-Token ab) und jedes Paar höchstens einmal. Die Antwort trägt je Paar genau einen von vier Status und die Stand-Kennung; zusätzliche Felder sind verboten (SP7). Die Regel «genau die gefragten Paare» prüft der Empfänger, nicht das Schema | BESCHLOSSEN 18.12.2026 (Konzept und Schema, #258) |
| SP17 | Quellrolle bei Servicekonten (Rollenkonzept im Core, E36, E60, F24) | Ein Servicekonto erhält Modulrollen direkt, ohne Funktionsrolle. In `v2/oidc-claims` nennt `source_role` bei `actor: service` die direkt zugewiesene Modulrolle selbst (gleicher Wert wie `role`), gleich wie in `v2/access-assignment`. Einträge eines Servicekontos gelten nie als geerbt (`inherited: false`) und nie als delegiert; das prüft das Schema. Die Gleichheit von `source_role` und `role` prüft der Core (#237) | BESCHLOSSEN 20.12.2026; **Im Test** |
| SP18 | Merkmal «unter der Passkey-Pflicht» (KONZEPT-ANMELDUNG §3d, PM1 bis PM8; #309) | `eduksx_passkey_required` in `v1/oidc-claims` und `v2/oidc-claims`: Wahrheitswert auf oberster Ebene, nur im ID-Token, kein Pflichtfeld des Schemas. Ident setzt ihn für das Konto einer Person immer ausdrücklich; ein Text statt eines Wahrheitswerts ist ungültig. `acr` wird nicht ausgewertet, der Beleg für den Faktor steht in `amr` | BESCHLOSSEN 22.12.2026 (Kacheln); **Im Test** |
| SP19 | Stand der Durchsetzung der Passkey-Pflicht im Steckbrief (KONZEPT-ANMELDUNG §3d, PD1 bis PD12; #311) | `auth.passkey_enforcement` in `v1/module-manifest`: freiwillig, genau `off`, `ready` oder `on`; `auth` lässt keine weiteren Felder zu (keine Fristen, keine Zahlen). Fehlt das Feld, kennt das Modul das Merkmal nicht. Ident liest den Wert je Instanz und liefert `eduksx_passkey_required` nur bei `ready` und `on`. Abwärtsverträglich: ältere Steckbriefe bleiben gültig | BESCHLOSSEN 22.12.2026 (Kacheln); **Im Test** |
| SP20 | Meldung zum Übertritt (KONZEPT-IDENT §3d, UT2, UT3, UT7; #427) | Anfrage `v2/transition-report`, Antwort `v2/transition-state`. Alle Kennungen sind UUID, damit keine Bezeichnung als Kennung durchgeht; das Schuljahr ist jenes der Aufnahme, als Jahr, in dem es beginnt, und gibt die Obergrenze für das Enddatum. Abgebende Schulgemeinden tragen eigene Kennungen je Übertritt. Die Antwort 409 trägt den übernommenen Stand. Die Listen tragen immer den ganzen Stand. Fall C erhält den eigenen Geltungsbereich `transition_case` in `v2/oidc-claims` und `v2/access-assignment`; abwärtsverträglich, ältere Tokens bleiben gültig | BESCHLOSSEN 24.12.2026 (Kachel); **Im Test** |
| SP21 | Übergabe lokal geführter Rollen (KONZEPT-ROLLEN §8n, UE1 bis UE7, UE10, UE12; #430) | Anfrage `v2/access-proposals-request`, Antwort `v2/access-proposals`. Die Anfrage nennt nur die bisherige Modulrolle, nie eine Funktionsrolle; Geltungsbereiche einzelner Kinder und des Übertritts sind ausgeschlossen; Kennungen ohne Punkt, Leerzeichen und @, das genaue Muster ist ZU PRÜFEN (UE12). Der Beginn des Ruhens wird nicht übergeben. Die Antwort kennt nur den Zustand `awaiting_confirmation` | BESCHLOSSEN 24.12.2026 (Kachel); **Im Test** |
| SP22 | Bestätigte Zuweisungen im Übertritt (KONZEPT-IDENT §3d UT14, IA13; #439) und Grenzen für das Schuljahr (UT15, #441) | Einlösecodes `v2/transition-claims-request` und `v2/transition-claims`; Übergabe `v2/transition-assignments-request` und `v2/transition-assignments`, Ergebnis `v2/transition-assignment-list`. Ein Eintrag nennt entweder das Subjekt (Fall A) oder die Kennung eines eingelösten Codes (Fall B), die Funktionsrolle (nie die Modulrolle; `transition` ergänzt Ident aus dem Pfad), genau einen Geltungsbereich des Übertritts (Klasse, einzelnes Kind oder für die Leitung die abgebende Schulgemeinde, #443 Punkt 1, beschlossen am 25.12.2026) und immer ein Enddatum. Ident erhält nie den Einlösecode im Klartext und nie eine Adresse. Die Antwort der Übergabe kennt nur `awaiting_confirmation`. Die Grenzen für `school_year` prüfen Ident und Registry, nicht das Schema | BESCHLOSSEN 24.12.2026 (Kachel, #439, #441) | Im Test |
| SP23 | Adressen und Prüfkennzeichen im Übertritt (KONZEPT-IDENT UT16, #443 Punkt 6) | `v2/transition-claims` nennt `redeem_url` (ohne Code, Abfrage und Fragment), `v2/transition-assignments` nennt `confirmation_url` (nur mit `transfer`). Prüfkennzeichen: SHA-256 über `eduksx-transition-check:v1:<transition_id>:<Wert>` (ASCII, Kennungen in Kleinbuchstaben), erste 5 Bytes in Base32 nach RFC 4648, Anzeige `XXXX-XXXX`. Prüfwerte für den Übertritt `b7a1d2c3-5e6f-4a7b-8c9d-0e1f2a3b4c5d`: Geltungsbereich `5a4b3c2d-1e0f-4a9b-8c7d-6e5f4a3b2c1d` ergibt `U5X2-5XGW`, Einlösecode `6e1d0c9b-8a7f-4e6d-9c5b-4a3f2e1d0c9b` ergibt `WCQC-E4D6` | BESCHLOSSEN 25.12.2026 (Kachel, #443) | Im Test |
| SP24 | Verweis auf ein einzelnes Kind oder eine Beziehung im Token (KONZEPT-IDENT IA14; Rollenkonzept im Core, E45, E53; #318) | Neues freiwilliges Feld `scopes_by_reference` (nur `true`) am Eintrag in `v2/oidc-claims`; nur damit darf `scopes` fehlen. Nie bei einer Modulzuweisung. Module mit einem älteren Core erhalten solche Einträge nicht, weil deren Prüfung sie abweist | BESCHLOSSEN 28.12.2026 (Kachel); Umsetzung Offen |
| SP25 | Betriebsrolle und Vergaberecht im Berechtigungsmanifest (KONZEPT-ROLLEN SB7; #319) | Zwei freiwillige Felder unter `access` in `v1/module-manifest`: `operator_role` und `grant_ability`. Abwärtsverträglich; zuerst übernimmt Ident das Schema, danach nennen Module die Felder | BESCHLOSSEN 28.12.2026 (Kachel); Umsetzung Offen |
| SP26 | Beendete Zuweisungen (KONZEPT-IDENT IA16; #470) | Zweite Form in `v2/access-assignment` statt eines eigenen Schemas, damit die Adresse gleich bleibt: Bei `state` `expired` oder `revoked` nur Organisation, Modul, Verweis, Zustand und `ended_at`. Die volle Form ist für beendete Zuweisungen ungültig. Das ist enger als bisher und in `v2` vertretbar: Die Abnahme von SP11 steht aus, und eine beendete Zuweisung gibt nie ein Recht. Zuerst stellt Ident um, dann übernimmt der Core das Schema | BESCHLOSSEN 28.12.2026 (Kachel); Umsetzung Offen |
| SP27 | Profil «escola-dossier» 1.1 (#476) | Drei Operationen zum zweiten Faktor und zur Liste ohne Klasse sind **freiwillig** (`required: false`), das Profil bleibt damit abwärtsverträglich (SP10). `missing_route` trennt einen fehlenden Pfad (`route_missing`) von einem fehlenden Eintrag (`not_found`), `checks` nennt die Prüfungen der Antworten | BESCHLOSSEN 28.12.2026 (Kachel); Umsetzung Offen |
| SP28 | Antwort der Suche (KONZEPT-PLUGINS P10; #52) | `v1/search-result`: höchstens 20 Treffer in `data` (API-Standard, Hülle), reiner Text, Permalinks nur mit `https`, keine zusätzlichen Felder | BESCHLOSSEN 28.12.2026 (Kachel); Umsetzung Offen |
| SP29 | Liste der wählbaren Schulgemeinden (KONZEPT-IDENT UT17, IA17; #532) | Neues Schema `v2/transition-organizations`, bestehende Schemas unverändert. Eigener Pfad neben `/transitions/{transition_id}`, damit kein Wort als Kennung eines Übertritts gilt. Keine Zusatzfelder, damit nie Personen, Zahlen oder Module mitkommen | BESCHLOSSEN 02.01.2027 (Kachel, #532); Umsetzung Offen |
| SP8 | Aufträge S6 | signiert als JWS mit abgetrenntem Inhalt; Images nur mit `@sha256:`-Digest | BESCHLOSSEN 13.11.2026 |

## Profile der Connectors (#211)

Ein Modul soll für einen Ablauf nicht alle Endpunkte einer Fremd-API kennen. Ein Profil nennt die wenigen Operationen,
die der Ablauf braucht. Der PHP-Client (Connectors #243) baut darauf auf; die Connectors prüfen in ihrer CI, dass ihre
Beschreibung jedes Profil erfüllt.

| Profil | Operationen (`x-eduksx-profile.operations[].key`) | Bausteine (`$defs`) |
| --- | --- | --- |
| `escola-dossier` 1.1 | `login`, `two_factor`, `logout`, `student`, `folder`, `upload`, `delete`; freiwillig `two_factor_method`, `two_factor_resend`, `students_without_class` | `login_result`, `two_factor_method_body`, `two_factor_method_result`, `two_factor_resend_result`, `student_without_class`, `folder`, `upload_query`, `upload_result`, `delete_result` |
| `deepsign-signature` | `create`, `status`, `signed`, `withdraw`, `delete`, `webhook` | `order`, `create_result`, `dry_run_result`, `status_result`, `signed_headers` |

Fehlercodes: Die Connectors liefern `type: about:blank` ohne eigenen Code (Ausnahme zu API A6). Das Profil ordnet
deshalb je Operation dem HTTP-Status einen festen Code zu (`errors`), zum Beispiel `404` → `not_found`,
`429` → `rate_limited`; alles Übrige ist `provider_error`. Ist der Connector nicht erreichbar, meldet der Client
`unreachable`. Fehlt beim Connector der Pfad selbst, lautet der Fehler `route_missing` (Profil `escola-dossier` ab 1.1): Ein Dokument gilt
dann nie als gelöscht. Passt die Antwort nicht zum Auftrag, meldet der Client `invalid_response`.

Probelauf: Schreibende Operationen kennen `?probelauf=true`; dann wird nichts angelegt, geändert oder versendet. Beim
Ablegen im Dossier ist der Probelauf die Vorgabe, echtes Schreiben verlangt `probelauf=false`.

Personendaten: Die Profile enthalten keine. Zur Laufzeit gehen das PDF, die Nummer der Person in Escola und die
E-Mail-Adressen der Unterzeichnenden durch die Aufrufe; sie gehören nie in Protokolle, Fehlermeldungen oder Tests. Titel,
Referenz und Dateiname sind neutral zu halten (keine Namen).

Offene Punkte:

| Punkt | Status |
| --- | --- |
| Beide Profile sind aus dem Code der Connectors (Vertrag 2.0) und der Registry abgeleitet; Prüfung am echten System steht aus (Connectors #279, #280) | Offen |
| Escola: Status 401 unterscheidet nicht zwischen falschem Schlüssel und fehlender Sitzung; das Profil führt 401 als `unauthorized`, eine abgelaufene Sitzung kommt als 503 (`session_expired`) | Offen |
| Deepsign: Einheit der Positionen des Unterschriftsfelds (Punkte oder Millimeter) | Offen |
| Die Connectors prüfen ihre Beschreibung in der CI gegen die Profile (Folge-Issue in EduKSX-Connectors) | Offen |
| `x-eduksx.vertrag` im Schema der Beschreibung lässt neben 1.x auch 2.x zu (vorher nur 1.x, obwohl die Connectors seit #250 «2.0» führen) | Im Test |

## Versionierung

- Der Ordner ist die **Hauptversion** (`v1`) und entspricht der Version der Schnittstelle (Plattform §5). Die `$id`
  lautet `https://docs.eduksx.ch/spec/v<n>/<datei>`.
- **Innerhalb von `v1` nur abwärtskompatibel:** neue optionale Felder, neue Ereignisarten, neue Enum-Werte nur dort,
  wo Empfänger Unbekanntes ignorieren dürfen (bei Ereignisarten ja, bei `role` nein). Pflichtfelder, Muster und
  Bedeutungen ändern sich nicht.
- **Brüche** (Feld entfernt, Pflichtfeld neu, Muster enger) nur in `v2`, parallel zu `v1` mit Übergangszeit nach API D1;
  Ident und Leitstand liefern beide Versionen, bis alle Module umgestellt sind (Steckbrief `api_versions`).
- Jede Änderung steht im CHANGELOG dieses Repos; `eduksx/core` nimmt sie mit der nächsten Minor-Version auf (Core C9).
- Felder für Bindungen (`x-eduksx-*`) folgen API D3.

## Prüfung

`python3 -m unittest discover -s tests` (benötigt `pip install -r requirements-pruefung.txt`):

- jedes Schema ist gültig (Draft 2020-12) und trägt die richtige `$id`;
- jede OpenAPI-Datei ist 3.1, hat Lizenz, Modulschlüssel, eindeutige `operationId` und `security` je Operation;
- je Schema mindestens ein gültiges und ein ungültiges Beispiel, beide werden geprüft; Beispiele in der
  OpenAPI-Datei ebenso; Beispiele zu einzelnen Bausteinen (`$defs`) unter `examples/<name>/defs/<baustein>/valid|invalid`;
- in Beispielen nur Adressen unter `.example`.

Formate (`uuid`, `email`) werden geprüft, soweit `jsonschema` sie ohne Zusatzpakete kennt. Die volle Prüfung von
OpenAPI (Spectral-Regelsatz `eduksx`) kommt mit `eduksx/core` (API D3).
