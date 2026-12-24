# Konzept: EduKSX-Ident mit Zitadel und Proof of Concept (#25)

Stand: 13.11.2026 (Meilenstein 0.2.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** (13.11.2026, eingefroren mit 0.3.0) –
offen bleiben nur Punkte, die der Proof of Concept (#36) entscheidet (I1-Vorbehalt, I8, I9, I13, I14); Änderungen
nur über `konzept-anpassung`.

Konkretisiert [Plattform 4.1, §5 S1–S4, S7 und §9.1](KONZEPT-PLATTFORM.md). Modulschlüssel `ident` laut
[Modulregister](REGISTER-MODULE.md). Schemas der Schnittstellen: [spec/](../spec/README.md).

**Verbindlichkeit:** Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md). Recherche-Ergebnisse (Stand 13.11.2026) sind
als ZU PRÜFEN markiert, bis der PoC sie bestätigt.

## 1. Ziel

Ident ist die einzige Stelle für Anmeldung, zweiten Faktor, Konten, Organisationen und Rollen je Modul. Basis ist
**Zitadel** (BESCHLOSSEN 13.11.2026, vorbehaltlich PoC; Plan B Keycloak). Dieses Konzept legt fest, wie Ident aus Zitadel
und einer schlanken eigenen Brücke entsteht, und beschreibt den PoC so, dass er ohne weitere Klärung durchgeführt
werden kann.

**Stand 17.12.2026 (#185):** Ident ist ein aktives Vorhaben und wird hochgezogen (Entscheid Projektverantwortliche:r).
Das Konzept mit Zitadel wurde überprüft ([VERGLEICH-IDENT-2026-12.md](VERGLEICH-IDENT-2026-12.md), #191).
**Entscheid 17.12.2026: Zitadel bleibt** (I1 gilt weiter), mit diesen Auflagen: Z1 erste Stufe ohne Ident über Entra ID
direkt im Core (EduKSX-Core #162); Z2 ein Ausfall der Brücke blockiert die Anmeldung nicht (EduKSX-Ident #62; Entscheid 18.12.2026: zwei Instanzen ohne
Zwischenspeicher, [VERGLEICH-BRUECKE-AUSFALL-2026-12.md](VERGLEICH-BRUECKE-AUSFALL-2026-12.md)); Z3 Zitadel
wird in den Betrieb aufgenommen (MarKusSX-Operation #186); Z4 OIDC zu Edulog klären (#207, I13); Z5 Entra ID, Google,
Admin-MFA, Passkeys und `acr` nachprüfen (EduKSX-Ident #63); Z6 erneute Beurteilung, sobald der echte Edulog-Anschluss
steht oder Z2 bis Z4 scheitern. Umsetzungsstand: [STAND-DER-UMSETZUNG.md](STAND-DER-UMSETZUNG.md).

**Nichtziele:**
- kein eigener Identity-Provider, keine Änderungen am Quellcode von Zitadel
- keine Zitadel-Eigenheiten in den Modulen – Module sprechen nur OIDC (S1), OAuth2 (S2), SCIM (S3) und S4-Ereignisse
- keine echten Personendaten im PoC; keine Anbindung produktiver Edulog-Identitäten vor Vertrag und Datenschutzprüfung

## 2. Aufbau

```text
 Edulog (SAML 2.0) ─┐   Entra ID / Google (OIDC) ─┐
                    ▼                              ▼
        ┌────────────────────────────────────────────────┐
        │ Zitadel (unverändert, AGPL)  + Login V2         │  OIDC/OAuth2 (S1, S2) ──► Module
        │ Organisationen · Projekte je Modul · Rollen      │
        │ Actions v2 ──(ZITADEL-Signature)──┐              │
        └───────────────────────────────────┼─────────────┘
                     ▲ API                   ▼
        ┌────────────┴───────────────────────────────────┐
        │ Ident-Brücke (Laravel, Modul `ident`)           │  S4 Ereignisse (EduKSX-Signature) ──► Module
        │ Rollen aus Edulog · Claims eduksx_* · Portal     │  S3 SCIM ──► isolierte Instanzen
        │ Einladungen · S7 /api/v1/me/modules              │  S7 ──► Kopfzeile der Module
        └────────────────────────────────────────────────┘
```

- **Zitadel** führt Konten, Organisationen, Anmeldung, MFA und die OIDC-Endpunkte. Je Modul ein **Projekt** mit den
  Rollen aus dem Steckbrief des Moduls (`roles`, S5); Organisationen erhalten Zugriff über Projekt-Grants.
- **Ident-Brücke** ist eine kleine Laravel-Anwendung (nutzt `eduksx/core`). Sie spricht Zitadel nur über dessen API und
  über Actions v2, übersetzt Zitadel-Ereignisse in S4-Ereignisse und ist die Stelle, an der Plattform-Regeln leben
  (Rollen-Abbildung, Einladungen, Freigaben). Fällt Zitadel weg, wird nur die Brücke angepasst.
- **Claims** `eduksx_orgs` und `eduksx_roles` (S1, [Schema](../spec/v1/oidc-claims.schema.json)) setzt eine
  Action vor der Ausgabe von Token und Userinfo, die die Brücke aufruft.

### 2.1 Anmeldung über Edulog

Edulog ist eine Föderation nach SAML 2.0; ein Dienstleistungsanbieter erhält höchstens 13 festgelegte Attribute, darunter
`EdulogPersonRole`, `EdulogPersonTechID` (stabile Kennung, NameID), `o` (Institution), `EdulogPersonCanton`,
`EdulogPersonLevel`, `EdulogPersonCycle` und `EdulogPersonAgeCategory`. Welche davon ein Dienst erhält, regelt der
Föderationsvertrag mit der Geschäftsstelle Edulog je Zweck.

| Edulog | Ident | Regel |
| --- | --- | --- |
| `EdulogPersonTechID` | externe Kennung des Kontos | stabil; nie `mail` als Schlüssel |
| `givenName`, `sn`, `mail`, `preferredLanguage` | Profil | nur wenn vertraglich freigegeben |
| `o`, `EdulogPersonCanton` | Vorschlag Organisation | Zuordnung bestätigt ein:e Organisations-Admin (keine automatische Aufnahme) |
| `EdulogPersonRole` = `principal`, `administration` | Vorschlag Org-Rolle `admin` | erst nach Bestätigung |
| `EdulogPersonRole` = `teacher`, `technician` | Org-Rolle `member` | Modulrollen vergibt die Organisation |
| `EdulogPersonRole` = `pupil`, `legal_guardian`, `other`, leer | kein Zugang | bis ein Modul für diese Gruppe freigegeben ist (Datenschutz, Minderjährige) |

**Formate nach dem Leitfaden für Identitätsanbieter** (Edulog, Version 1.2.1 vom 10.09.2020) – gelten für das, was
Ident von Edulog erhält, und für die Testkonten im PoC (P5):

| Attribut | Werte | Regel für Ident |
| --- | --- | --- |
| alle | SAML-Profil «basic», Namen mit genauer Gross- und Kleinschreibung | Abbildung in Zitadel exakt auf diese Namen |
| mehrwertige (`EdulogPersonRole`, `o`, `EdulogPersonLevel`, `EdulogPersonCycle`) | je Wert ein `AttributeValue` **oder** ein Wert mit `##` getrennt (z. B. Entra: `teacher##principal`) | die Brücke liest beide Formen und trennt an `##` |
| `EdulogPersonTechID` | von der Föderation erzeugt, bis 36 Zeichen (UUID-Form), nie leer, nie geändert | einziger Schlüssel des externen Kontos |
| `uid` | Kennung im Kantons-IdP, kann einer E-Mail-Adresse gleichen; ändert sich bei Neu-Föderation | nie als Schlüssel; höchstens zur Anzeige |
| `EdulogPersonRole` | `pupil`, `teacher`, `administration`, `principal`, `legal_guardian`, `technician`, `other`, leer; `pupil`, `legal_guardian`, `other` und leer stehen allein; `administration` und `principal` schliessen sich aus | wie Tabelle oben; leer = unbekannt = kein Zugang |
| `o` | Name(n) der Institution, oft Kürzel, bei Lehrpersonen häufig mehrere | ein Vorschlag je Wert; Abgleich über Namen **und** Kürzel der Organisation (Alias-Liste in Ident) |
| `EdulogPersonCanton` | Kürzel nach Art. 84 VZV, dazu `FL` (Liechtenstein) und `XX` (Ausland), leer | Hilfe beim Abgleich der Organisation |
| `preferredLanguage` | `de-CH`, `fr-CH`, `it-CH`, `rm-CH`, `en`; fehlt er, setzt die Föderation die Kantonssprache | Vorgabe für `locale`; Sprachen ohne Übersetzung fallen auf `de-CH` zurück |
| `EdulogPersonLevel` | `primary`, `secondary1`, `secondary2`, `tertiary`, leer | nur Information für Module, kein Recht |
| `EdulogPersonCycle` | `0` (nicht zutreffend), `1`–`3`, leer | nur Information für Module, kein Recht |
| `title` | frei gewählte Funktion, nur Nicht-Lernende | nicht anfordern (frei, kantonal verschieden) |
| `EdulogPersonBirthDate` | `JJJJMMTT`; an Dienste geht statt dessen die Altersklasse; fehlt sie bei Lernenden, gilt die jüngste Altersklasse | nicht anfordern; Minderjährige sind über `pupil` ohnehin ausgeschlossen |

**Umgebungen:** Edulog betreibt eine Integrationsumgebung (`go.int.edulog.ch`) getrennt von der Produktion
(`go.edulog.ch`); die Integration kann jederzeit neue Versionen erhalten und Daten löschen. Ident wird zuerst dort als
Dienstleistungsanbieter angeschlossen (dev), Produktion erst nach dem Go (Edulog-API-Referenz 1.4, 17.01.2022).

### 2.2 Ereignisse

Zitadel signiert Aufrufe aus Actions v2 mit der Kopfzeile `ZITADEL-Signature` (HMAC über Inhalt und Zeitstempel). Die
Brücke prüft diese Signatur, schreibt das Ereignis in ihre Ausgangswarteschlange und stellt es den Modulen als
CloudEvent mit `EduKSX-Signature` zu ([event.schema.json](../spec/v1/event.schema.json)). Module sehen das
Zitadel-Format nie.

Sperren und Entzüge (#213): Ident meldet sie als Art `ident.access.changed`
([`spec/v2/event`](../spec/v2/event.schema.json)) und bietet zwei Leseschnittstellen an, `GET /api/v1/access/state`
([`spec/v2/access-state`](../spec/v2/access-state.schema.json)) und `GET /api/v1/access/assignments/{id}`
([`spec/v2/access-assignment`](../spec/v2/access-assignment.schema.json)). Die Einzelheiten stehen in
[KONZEPT-PLATTFORM](KONZEPT-PLATTFORM.md) §S4. Status: Im Test.

Festlegung bei der Planung von Ident #36 (Vorschlag 18.12.2026, Status: Offen bis zum Merge):

| Nr. | Punkt | Festlegung | Status |
|---|---|---|---|
| IA1 | Pfad | Wie in `spec/v2`: `GET /api/v1/access/state` und `GET /api/v1/access/assignments/{id}`, ohne Versionswechsel | Erledigt |
| IA2 | Dienst-Token | Dienst-Token der Instanz (#91), Scopes `ident:access.state` und `ident:access.assignments` (wie `ident:accounts.status`). Das Modul kommt immer aus dem Token, nie aus einem Parameter; nur Organisationen, denen die Instanz zugeordnet ist. Fremde Organisationen werden ohne Unterschied in der Antwort abgewiesen | Erledigt |
| IA3 | Protokoll `state` | Je Abruf nur Instanz, Organisation, `since`, Anzahl Einträge und Ergebnis; keine Kennungen von Personen | Erledigt |
| IA4 | Protokoll `assignments` | Jeder Abruf mit Instanz, Organisation, Zuweisungs-ID und Ergebnis (E53); gleiche Frist wie das Sicherheitsprotokoll von Ident | Erledigt |
| IA5 | Häufigkeit | Begrenzung je Instanz; ein Abgleich je Minute und Organisation (R18) liegt deutlich darunter | Erledigt |
| IA6 | Verlauf | Aufgehobene Sperren und Einträge gelöschter Konten fallen aus dem Verlauf, sobald kein Token mehr gelten kann (Tokenlaufzeit plus 1 Minute); für ein älteres `since` liefert Ident den vollständigen Stand (`complete=true`) | Erledigt |
| IA7 | Manifest der Rechte (E24, Entscheid Markus 18.12.2026) | Der Steckbrief ([`spec/v1/module-manifest`](../spec/v1/module-manifest.schema.json)) erhält das freiwillige Feld `access` (Berechtigungsmanifest Schema 2, abwärtsverträglich). Ident liest es beim Abruf des Steckbriefs, prüft es mit `Access\AccessManifest` aus eduksx/core und speichert es versioniert (Fingerabdruck F7). Der Core gibt es im Steckbrief aus (EduKSX-Core #344). Ohne `access` vergibt Ident für das Modul keine Funktionsrollen | Erledigt |
| IA8 | Besetzung (Ident #102, #95; KONZEPT-ROLLEN EA6–EA8, HI6; beschlossen 18.12.2026 (Merge PR 276)) | `POST /api/v1/access/staffing` ([`spec/v2/access-staffing-request`](../spec/v2/access-staffing-request.schema.json), Antwort [`spec/v2/access-staffing`](../spec/v2/access-staffing.schema.json)), Scope `ident:access.staffing`, Modul nur aus dem Token, Organisation wie IA2. Anfrage mit Einmalwert und genau einem von `roles` (Modulrollen des eigenen Moduls mit `<ressource>.restrict_processing` laut freigegebenem Manifest, sonst 422) oder `rights` (nur `access.audit.hold`: Funktionsrollen der festen Vorlage des Core, nur ganze Organisation, nicht geerbt, nicht delegiert; im Betrieb mit Ident wirkt für `access.audit.hold` nur diese feste Vorlage, eine angepasste Vorlage der Schule nicht). Antwort nur `level` (none, one, many) und `withdrawn_30d`, keine Kennungen, keine Anzahl, `Cache-Control: no-store`. Gezählt werden Konten mit gültiger, genehmigter, nicht gesperrter Zuweisung ohne Sperre im Anmeldedienst. Entzüge der letzten 30 Tage führt Ident ohne Konto (Organisation, Modul, Rolle bzw. Recht, Tag); nach Einführung und nach dem Zurückspielen einer Sicherung 30 Tage lang `true`. Protokoll jeder Abfrage, auch abgewiesener, nur mit Instanz, Organisation und Ergebnis, höchstens 12 Monate, Zweck: Missbrauch durch Module erkennen; Begrenzung je Instanz und je Organisation. Der Core verweigert bei jeder anderen Antwort, bei Fehler oder nach 5 s | Erledigt |
| IA9 | Stand der Durchsetzung der Passkey-Pflicht (Architektur #311; entschieden 22.12.2026, Kacheln) | Ident liest aus dem Steckbrief je Instanz das freiwillige Feld `auth.passkey_enforcement` (`off`, `ready`, `on`), zeigt den Stand beim Einschalten der Pflicht und in der Verwaltung der Organisation und liefert `eduksx_passkey_required` nur an Instanzen mit `ready` oder `on`. Regeln: [KONZEPT-ANMELDUNG §3d](KONZEPT-ANMELDUNG.md) PD1 bis PD12. Der Stand ist eine Selbstauskunft des Moduls; Ident lockert seinetwegen nichts. Umsetzung: EduKSX-Ident #130 | Im Test |
| IA10 | Freigegebener Stand der Rechte (Architektur #359, EduKSX-Core #468; entschieden 23.12.2026, Kachel) | `GET /api/v1/access/state` liefert mit `released=1` zusätzlich das Feld `released`: je Modulrolle die von der Schule freigegebenen Rechte mit Fingerabdruck, für `context=platform` die vom Plattformbetrieb genehmigte Fassung. Ohne den Parameter bleibt die Antwort unverändert. `released` und `configuration_version` stammen aus demselben Lesevorgang; `configuration_version` ändert sich mit jeder Freigabe und jedem Widerruf einer Freigabe, auch innerhalb einer Modulrolle. Token, Scope (`ident:access.state`), Zuordnung der Instanz und Begrenzung wie IA2 und IA5; auch mit `released=1` erhält eine Instanz nur Rollen ihres Moduls aus dem Token, und fremde Organisationen werden ohne Unterschied in Antwort und Antwortzeit abgewiesen. Das Protokoll nach IA3 hält zusätzlich nur fest, ob der Stand verlangt wurde. Der Stand enthält keine Personendaten und nicht, wer freigegeben hat. Regeln: [KONZEPT-ROLLEN §8k](KONZEPT-ROLLEN.md) (FS1–FS11) | Offen |
| IA11 | Meldung zum Übertritt (Architektur #427; KONZEPT-IDENT §3d UT2, UT3, UT7, UT8, UT11; beschlossen 24.12.2026, Kachel «Ja, so mergen») | `PUT /api/v1/transitions/{transition_id}` ([`spec/v2/transition-report`](../spec/v2/transition-report.schema.json)) mit dem Dienst-Token der Registry, Scope `ident:transitions.report`; Antwort und täglicher Abgleich über `GET` auf denselben Pfad ([`spec/v2/transition-state`](../spec/v2/transition-state.schema.json)). Die Meldung trägt den ganzen Stand und eine fortlaufende Nummer; eine tiefere Nummer oder dieselbe Nummer mit anderem Inhalt weist Ident mit 409 ab und nennt dabei den übernommenen Stand, damit die Registry nach dem Zurückspielen einer Sicherung aufholen kann. Das Schuljahr ist jenes der Aufnahme; daraus leitet Ident die Obergrenze für das Enddatum ab (31. Juli vor Beginn dieses Schuljahres, also das Ende des Schuljahres, in dem der Übertritt läuft; UT8), ein eigenes Enddatum trägt die Meldung nicht. Abgebende Schulgemeinden tragen eigene zufällige Kennungen je Übertritt, nicht ihre Kennung auf der Plattform. Nur zufällige Kennungen, kein Freitext; die Antwort nennt nur Nummer und Zustand, keine Zuweisungen und keine Anzahl. Im Protokoll von Ident stehen je Meldung Instanz, Organisation, Kennung des Übertritts, Nummer und Ergebnis, nie die Kennungen nach Fall C; Zweck ist der Nachweis der Meldungen, die Frist richtet sich nach UT11 (ZU PRÜFEN, #22). Fall C: Eine Zuweisung mit `transition_case` löst Ident nur für die Instanz der Registry der aufnehmenden Organisation auf; Fehlerantworten geben nie gesendete Werte zurück; unbekannte und fremde Übertritte beantwortet Ident ohne Unterschied mit 404 | Im Test |
| IA12 | Übergabe lokal geführter Rollen (Architektur #430; KONZEPT-ROLLEN §8n UE1 bis UE7; beschlossen 24.12.2026, Kachel «Ja, so mergen») | `POST /api/v1/access/proposals` ([`spec/v2/access-proposals-request`](../spec/v2/access-proposals-request.schema.json), [`spec/v2/access-proposals`](../spec/v2/access-proposals.schema.json)) mit dem Dienst-Token des Moduls, Scope `ident:access.proposals`. Ident hält die Übergabe höchstens 10 Minuten vor, zeigt sie niemandem sonst und löscht sie ohne Bestätigung; erst die Bestätigung der handelnden Person auf einer Seite von Ident mit frischem Passkey macht daraus Vorschläge. Die Seite zeigt Modul, Organisation und alle Einträge aus dem Bestand von Ident. Die Kennung der Übergabe gilt einmal und ist kein Berechtigungsnachweis. Je Instanz und Organisation gibt es höchstens eine offene Übergabe; unbestätigte zählen zur Höchstzahl je Tag. Derselbe Einmalwert mit anderem Inhalt ergibt 409. Eine unbestätigt gelöschte Übergabe gilt nicht als verfallener Vorschlag nach UE7. Fremde Organisationen weist Ident wie in IA2 ohne Unterschied ab. Die Antwort bestätigt nur den Empfang und sagt nie, was aus einem Eintrag wird. Höchstens 200 Einträge je Übergabe, die Höchstzahl je Tag setzt Ident (429). Im Protokoll je Übergabe Instanz, Organisation, Anzahl und Ergebnis, ohne die Subjekte der betroffenen Konten; die handelnde Person steht nach UE10 im Sicherheitsprotokoll. Zweck ist, ein fehlerhaftes oder übernommenes Modul zu erkennen; Frist wie das Sicherheitsprotokoll von Ident | Im Test |

Verpasste Löschung und Entzug (#245, BESCHLOSSEN 18.12.2026): dritte Schnittstelle `POST /api/v1/accounts/status`, mit
der ein Modul seinen eigenen Bestand prüft ([KONZEPT-BESTANDSABGLEICH.md](KONZEPT-BESTANDSABGLEICH.md); Schemas
[`spec/v2/account-status-request`](../spec/v2/account-status-request.schema.json) und
[`spec/v2/account-status`](../spec/v2/account-status.schema.json)). Umsetzung in
EduKSX-Ident #91 und #92. Status: Offen.

### 2.3 Sicherheitsanforderungen von Edulog an Ident

Nach «Sicherheitsanforderungen für IdP und SP für die Integration in Edulog» (Version 1.2, 5.2023) prüft die
Geschäftsstelle vor dem Anschluss. Abgleich mit dem PoC (Zitadel v4.20.3 als Dienstleistungsanbieter, Stand 13.11.2026):

| Anforderung | Edulog | Ident / Zitadel | Massnahme |
| --- | --- | --- | --- |
| TLS | nur TLS 1.2/1.3, Mozilla «Intermediate» | Sache des vorgeschalteten Proxys (Caddy nach MarKusSX-Operation) | Proxy so konfigurieren |
| Website-Zertifikat | kommerzielle CA, CN und SAN = FQDN, höchstens 2 Jahre, möglichst kein Wildcard | Proxy | ZU PRÜFEN: genügt Let's Encrypt? |
| Sicherheitskopfzeilen | CSP, X-Frame-Options, nosniff, HSTS, Permissions-Policy, Referrer-Policy, `X-Powered-By` entfernen; zusätzlich `X-XSS-Protection` empfohlen | Module über `eduksx/core`; Login-Seiten über den Proxy | `X-XSS-Protection` gilt heute als überholt (OWASP) – nur setzen, falls die Prüfung es verlangt |
| SAML: AuthnRequest signiert | Pflicht | `AuthnRequestsSigned="true"`, SHA-256 | erfüllt |
| SAML: Signaturzertifikat | eigenes Zertifikat (nicht TLS), höchstens 3 Jahre, RSA 2048/3072, SHA-2, **CN und SAN = FQDN, kein Wildcard** | von Zitadel je Anbieter erzeugt: RSA 4096, rund 1 Jahr, **CN «ZITADEL SP <id>»** (kein FQDN) | **Abweichung** – mit der Geschäftsstelle klären oder OIDC nutzen (I13) |
| SAML: Metadaten | `Extensions` mit zulässigen Digest- und Signaturverfahren; nur HTTP-POST und HTTP-Redirect | ohne `Extensions`; ACS zusätzlich mit HTTP-Artifact | Metadaten für Edulog von Hand ergänzen bzw. kürzen (werden ohnehin per Datei ausgetauscht) |
| OIDC (seit 1.2) | etablierte, zertifizierte Software statt Eigenbau | Zitadel als Client | erfüllt, falls Edulog OIDC für Dienstleistungsanbieter anbietet |

## 3. Entscheide

| Nr. | Frage | Optionen | Entscheid | Status |
|---|---|---|---|---|
| I1 | Identity-Provider | Zitadel / Keycloak | Zitadel, Plan B Keycloak | BESCHLOSSEN 13.11.2026 vorbehaltlich PoC |
| I2 | Version | v3 / v4 | aktuelle Hauptversion 4 (Actions v2 und Login V2 dort Standard), genaue Version im Compose fixiert, Updates über Renovate | BESCHLOSSEN 13.11.2026 |
| I3 | Anmeldeseite | Login V2 von Zitadel mit EduKSX-Gestaltung / eigene Seite über die Session-API | Login V2 mit Gestaltung; eigene Seite erst bei Bedarf. Gestaltung je Schule: I16 (§3a) | BESCHLOSSEN 13.11.2026 |
| I4 | Eigene Logik | in Zitadel (Actions) / in einer Brücke | Ident-Brücke als Laravel-App (Modul `ident`), Actions nur als Aufruf der Brücke | BESCHLOSSEN 13.11.2026 |
| I5 | Mandanten | eine Instanz mit Organisationen / Instanz je Kunde | eine Instanz, Organisation = Kunde; eigene Instanz nur auf Wunsch bzw. bei «besonders schützenswert» | BESCHLOSSEN 13.11.2026 (Plattform §9.2) |
| I6 | Anschluss Edulog | je Modul / einmal für die Plattform | einmal: Ident ist der Dienstleistungsanbieter gegenüber Edulog | BESCHLOSSEN 13.11.2026; Vertrag ZU PRÜFEN |
| I7 | Rollen aus Edulog | automatisch / Vorschlag mit Bestätigung | Vorschlag, Bestätigung durch Organisations-Admin (2.1) | BESCHLOSSEN 13.11.2026 |
| I8 | Konten in isolierte Instanzen (S3) | SCIM aus Zitadel / SCIM aus der Brücke / nur beim ersten Login | Zitadel liefert kein SCIM an Anwendungen (P8). Zuerst **Anlage beim ersten Login**, Sperren/Löschen über S4; SCIM aus der Brücke erst, wenn eine isolierte Instanz vorab angelegte Konten braucht | BESCHLOSSEN 22.11.2026 (Gesamtprüfung W9) |
| I9 | An den Absender gebundene Tokens (#16) | DPoP / mTLS / keine | siehe [Prüfauftrag DPoP/mTLS](PRUEFAUFTRAG-DPOP-MTLS.md) | ZU PRÜFEN |
| I10 | Lizenz AGPL-3.0 | unverändert betreiben / ändern | unverändert betreiben; eigene Teile (Brücke, Portal, Gestaltung) nur über API und Konfiguration – nach Auslegung von Zitadel löst das keine Pflicht zur Offenlegung aus; Restrisiko akzeptiert, Rückfall: Komponente ersetzen | BESCHLOSSEN 13.11.2026 |
| I12 | Edulog-API (Föderieren von Identitäten) | Ident nur als Dienstleistungsanbieter / zusätzlich als Identitätsanbieter gegenüber Edulog | nur Dienstleistungsanbieter: Die Edulog-API (Version 1.4) richtet sich an Identitätsanbieter und verlangt je Person die AHV-Nummer (AHVN13); deren systematische Verwendung braucht eine gesetzliche Grundlage und wäre «besonders schützenswert». Konten bringen die Kantone bzw. Schulen über ihren eigenen Identitätsanbieter | BESCHLOSSEN 13.11.2026 |
| I13 | Protokoll zwischen Edulog und Ident | SAML 2.0 / OpenID Connect | OpenID Connect, falls Edulog es Dienstleistungsanbietern anbietet (seit Sicherheitsanforderungen 1.2 vorgesehen): vermeidet die Abweichungen beim SAML-Signaturzertifikat (2.3); sonst SAML mit von Hand ergänzten Metadaten und geklärtem Zertifikat | EMPFOHLEN; bei der Geschäftsstelle ZU PRÜFEN |
| I14 | Wo Edulog-Konten und Schulzugehörigkeit leben | Konto in der Organisation der Schule / ein Plattform-Bereich, Zugehörigkeit in der Brücke | PoC: Konten aus Edulog entstehen in der Organisation des Anmeldekontexts (Plattform); Zitadel kann Konten nicht verschieben, und eine Lehrperson gehört oft mehreren Schulen. Daher Konten im Plattform-Bereich, Schulzugehörigkeit und Bestätigung in der Brücke (Quelle für `eduksx_orgs`); Zitadel nur für Anmeldung. Abbildung der Attribute mit Login V2 in der Brücke (Actions v2, im PoC bestätigt); das JavaScript für Login V1 entfällt | BESCHLOSSEN 13.11.2026 |
| I11 | Sicherung | Datenbank allein / mit Masterkey | PostgreSQL-Sicherung **und** Masterkey (getrennt im Geheimnisspeicher); ohne Masterkey ist die Sicherung wertlos | BESCHLOSSEN 13.11.2026 |
| I15 | Löschen von Konten in Ident (DB-Standard B3) | zuerst Papierkorb, nach Frist endgültig / sofort endgültig mit Löschregister | **Sofort endgültig** (Abweichung von B3 «Konten»): bei `user.removed` aus Zitadel und bei nie verknüpften Konten nach 30 Tagen (EduKSX-Ident #81); ebenso Konten, die ihre letzte wirksame Zugehörigkeit verlieren, nach 30 Tagen (VS7, Frist ZU PRÜFEN), und abgelehnte oder verfallene Anfragen sofort (ZK19). Begründung: Ident führt keine Fachdaten; nie verknüpfte Konten hatten nie Zugang, und die Frist von 30 Tagen ersetzt den Papierkorb; nach `user.removed` gibt es kein Konto mehr beim Anmeldedienst. Schutz vor dem Wiederbeleben: verschlüsseltes Löschregister mit eigener Sicherung, Erkennen einer zurückgespielten Datenbank und Anwenden vor der Annahme von Anfragen (EduKSX-Ident #84). Löschungen von Zugehörigkeiten und Rollen stehen nicht im Register (B3 Nr. 1 nennt «Löschungen»): Ausgleich über die Wächterkennung (jedes Zurückspielen wird erkannt) und den Bestandsabgleich (KONZEPT-BESTANDSABGLEICH, neue `state_id`) | BESCHLOSSEN 18.12.2026 |
| I16 | Gestaltung der Anmeldeseite je Schule | einheitlich EduKSX / EduKSX-Rahmen mit Name und Logo / Name, Logo und Farben der Schule | Name, Logo **und Farben** je Schule im festen EduKSX-Aufbau; Regeln GS1–GS12 (§3a) | BESCHLOSSEN 23.12.2026 (Kachel, #343); Weg nach GS12 OFFEN, bis dahin nicht eingeschaltet |
| I17 | Verwaltung durch die Schule | eigenes Portal in Ident / Konsole des Anbieters / in den Modulen / weiter über den Betrieb | Eigenes Portal der Brücke, in Etappen; Anmeldung mit Passkey, Rollen über den gemeinsamen Baustein (Core-Konzept E55), privilegierte Rollen nur mit zweiter Person; Einladungen gelten einmal und 14 Tage. Regeln VS1–VS16, EL1–EL13 (§3b) | BESCHLOSSEN 23.12.2026 (Kacheln, #345) |
| I18 | Konten ausserhalb von Edulog (Entra ID, Google, weitere) | nur mit Einladung / Personalgruppe des Mandanten / Freigabe je Mandant oder Domäne / Anfrage über den Mandanten mit Bestätigung / Zwischenlösung belassen | Nur über Mandanten, die für die Organisation eingetragen sind. Hauptweg ist der Abgleich mit einer Personalgruppe der Schule, mit Austritten von selbst; für die anderen die Einladung, auch gesammelt aus einer Liste; je Schule einschaltbar die Anfrage über den Mandanten, die die Schule bestätigt (Kacheln 23.12.2026). Jeder Weg gibt nur die einfache Mitgliedschaft; Lernende bleiben ausgeschlossen. Regeln ZK1–ZK22, AG1–AG15, SL1–SL5 (§3c) | BESCHLOSSEN 23.12.2026 (Kacheln, #242); Technik des Abgleichs ZU PRÜFEN |
| I19 | Übertritt: führendes System und Austausch | Registry führt, Ident nur Zuweisungen / Ident führt im Schulportal / kein Austausch, nur Enddatum / führende Quelle der Schule | **Die Registry führt den Übertritt, Ident nur die Zuweisungen**; Meldung von Server zu Server, Ident erhält nur Kennungen und Zustand. Regeln UT1–UT13 (§3d) | BESCHLOSSEN 24.12.2026 (Kacheln, #409); Recht ZU PRÜFEN (#22); Umsetzung **Offen** |

### 3a. Gestaltung der Anmeldeseite je Schule (I16, BESCHLOSSEN 23.12.2026 – #343)

Die Anmeldeseite trägt die EduKSX-Gestaltung (I3). Eine Schule darf darin Name, Logo und Farben setzen.

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| GS1 | Umfang | Je Organisation einstellbar sind: Name, Logo und Farben (Hauptfarbe, Schrift- und Hintergrundfarbe, je hell und dunkel). Fest bleiben Aufbau, Schrift, Symbole, Texte, Reihenfolge der Schritte, Fehlermeldungen und der Hinweis «Anmeldung über EduKSX» an fester Stelle. Hintergrundbilder und eigene Texte gibt es nicht. Das entspricht KONZEPT-DESIGN DS4 (Theme je Organisation nach bestandener Kontrastprüfung), mit der Abweichung, dass auf der Anmeldeseite der Betrieb einstellt (GS7) | Offen |
| GS2 | Erkennbar bleiben | Die Seite bleibt bei jeder Schule als dieselbe Anmeldeseite erkennbar: gleiche Adresse, gleicher Aufbau, EduKSX-Hinweis. EduKSX-Hinweis und Wortmarke behalten ihre Farben (DS4). Die Adresse in der Adresszeile ist das Merkmal, an dem Personen die echte Seite erkennen; die Schulen weisen in ihrer Information darauf hin, weil Farben und Logo es nicht mehr sind. Kein Name und kein Logo, die mit einer anderen Schule verwechselbar sind | Offen |
| GS3 | Wann die Gestaltung erscheint | Nur, wenn die Organisation beim Aufruf feststeht, also bei einer Installation je Schule mit eigener Anwendung (KONZEPT-ANMELDUNG §4b OA2). Die Organisationsauswahl im Aufruf eignet sich dafür nicht: Sie verlangt, dass das Konto in der Organisation der Schule liegt (I14), und würde die Anmeldung verhindern. Erprobt am 23.12.2026: Die Anmeldeseite des Anbieters leitet die Gestaltung auch nicht aus der Anwendung ab. Mit der Seite ab Werk gibt es damit keinen Weg, der diese Regel einhält; die Gestaltung je Schule wird erst eingeschaltet, wenn einer gefunden und erprobt ist (GS12). Bei Installationen mit mehreren Schulen wählt die Person erst nach der Anmeldung in Ident (OA3); die Anmeldeseite zeigt dort neutral EduKSX. Auch sonst zeigt die Seite neutral EduKSX. Die Gestaltung hängt allein von der Organisation des Aufrufs ab und ändert sich in keinem Schritt durch eine Eingabe: nicht durch den Anmeldenamen oder dessen Endung, nicht bei Fehlern und nicht beim Zurücksetzen des Passworts. Das Gerät merkt sich keine Organisation. So verrät die Seite nie, zu welcher Schule ein Anmeldename gehört; es erscheint immer nur die aufgerufene Organisation (OA8) | Offen |
| GS4 | Kontrast | Jede Farbwahl prüft der Betrieb vor dem Einschalten mit dem Kontrasttest aus KONZEPT-DESIGN §7, hell, dunkel und im Kontrastmodus (DS19): Text mindestens 4,5 : 1, auch Schrift auf der Hauptfarbe; Linien, Fokus und Bedienelemente mindestens 3 : 1 (WCAG 2.1 AA). Geprüft werden alle Zustände der Seite, auch Fehler, Fokus und deaktivierte Knöpfe. Festgehalten werden Farbpaare, Werte, Datum und Version der Anmeldeseite. Besteht eine Farbe nicht, wird sie nicht eingestellt; Barrierefreiheit geht vor | Offen |
| GS5 | Status-Farben | Farben für Fehler, Warnung und Erfolg sind nicht wählbar. Eine Hauptfarbe, die mit ihnen verwechselbar ist, auch bei Farbfehlsichtigkeit, wird abgelehnt; Grün und Rot sind als Hauptfarbe ausgeschlossen (DS20) | Offen |
| GS6 | Logo | Nur als Rasterbild in festem Format und fester Höchstgrösse, je eine Fassung für hell und dunkel oder eine, die auf beiden besteht; Alternativtext ist der Name der Schule. Der Betrieb erzeugt die Datei neu, ohne aktive Inhalte, Verweise und Metadaten. Keine Bilder mit Personen. Das Nutzungsrecht liegt bei der Schule | Offen |
| GS7 | Wer einstellt | Die Schule liefert Logo und Farben über ihre bekannte Kontaktstelle, der Betrieb prüft (GS2, GS4 bis GS6) und stellt mit zweiter Person ein; keine Selbstbedienung in der ersten Fassung. Einstellen und Ändern sind protokolliert (Rolle, Zeit, Organisation, alter und neuer Stand); Namen von Personen stehen nie in Issues | Offen |
| GS8 | Ohne eigene Gestaltung | Liefert eine Schule nichts, steht ihr Name im EduKSX-Rahmen mit den EduKSX-Farben. Eine eigene Gestaltung ist nie Pflicht | Offen |
| GS9 | Rückfall und Updates | Der Betrieb kann die Gestaltung einer Organisation jederzeit auf EduKSX zurückstellen. Nach jedem Update der Anmeldeseite wird die Prüfung für alle Organisationen wiederholt, zuerst auf test; was nicht besteht, fällt vor dem Einspielen auf EduKSX zurück | Offen |
| GS10 | Dateien | Logos liegen beim Anbieter der Anmeldung in der Schweiz, nicht bei Dritten; die Anmeldeseite lädt keine Dateien, Schriften oder Symbole von fremden Adressen. Dateinamen haben keinen Personenbezug. Tritt eine Schule aus, werden Logo und Farben gelöscht | Offen |
| GS11 | Schulnamen sichtbar | Wer die Anmeldeseite einer Installation aufruft, sieht den Namen der Schule. Dass eine Schule EduKSX nutzt, ist damit öffentlich; die Schule weiss das, wenn sie die Gestaltung bestellt | Offen |
| GS12 | Voraussetzung | Solange die Anmeldeseite eine Organisation aus einer Eingabe ableiten kann, etwa aus der Endung des Anmeldenamens, ist je Organisation nichts eingestellt: weder Logo noch Farben. Mögliche Wege sind eine eigene oder angepasste Anmeldeseite (I3 «eigene Seite erst bei Bedarf») oder eine Anmeldeseite je Anwendung; welcher gilt, ist offen und wird vor dem ersten Einstellen entschieden und erprobt | Offen |

**Erprobt am 23.12.2026 auf test, nur mit erfundenen Organisationen:** Weder die Anwendung noch eine Einstellung am
Projekt bringen die Gestaltung der Schule auf die Anmeldeseite; mit der Organisationsauswahl im Aufruf erscheint sie,
dieser Weg ist aber wegen I14 nicht gangbar. **OFFEN:** der Weg nach GS12. Bis dahin ist je Organisation nichts
eingestellt.

### 3b. Verwaltung durch die Schule: Portal und Einladungen (I17, BESCHLOSSEN 23.12.2026 – #345)

**Ausgangslage:** Die Schule bestätigt Zugehörigkeiten und vergibt Rollen (I7, §2.1). In EduKSX-Ident gibt es dafür
heute nur die Seite `/bestaetigung` für die erste Admin-Person einer Organisation; alles Weitere läuft über Befehle des
Betriebs. Der Betrieb sieht und entscheidet damit, was Sache der Schule ist. «Einladungen» und «Portal» stehen in §2 nur
als Stichwort.

**Zweck:** Zugriffsverwaltung der Schule als verantwortliches Organ (Informationssicherheit). Die Rechtsgrundlage je
Schule ist ZU PRÜFEN (#22). Die Angaben im Portal dienen keinem anderen Zweck, auch nicht der Verhaltens- oder
Leistungskontrolle.

**Varianten:**

| Variante | Wirkung | Zu beachten | Status |
| --- | --- | --- | --- |
| A – eigenes Portal in Ident | Die Schule bestätigt, vergibt und lädt ein, an einem Ort und nach den Regeln des Rollenkonzepts | neue Oberfläche in Ident, grösster Aufwand | Gewählt |
| B – Konsole des Anbieters der Anmeldung für die Schule öffnen | kein eigener Bau | zeigt und erlaubt mehr, als das Konzept vorsieht; Bestätigung, zweite Person, Fristen und Protokoll der Brücke greifen dort nicht | Verworfen |
| C – Verwaltung in den Modulen | die Schule arbeitet dort, wo sie ohnehin ist | jedes Modul müsste sie bauen; Module führen keinen Auszug der Zuweisungen aus Ident (KONZEPT-ROLLEN MX12) | Verworfen |
| D – weiter über den Betrieb | kein Bau | der Betrieb bearbeitet Personendaten der Schule ohne Not; wächst nicht mit | Verworfen (bleibt Rückfall, VS12) |

**Regeln für das Portal:**

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| VS1 | Ort | Die Schule verwaltet in einem Portal der Ident-Brücke im EduKSX-Design (KONZEPT-PLATTFORM, KONZEPT-DESIGN; WCAG 2.1 AA). Die Konsole des Anbieters der Anmeldung bleibt dem Betrieb vorbehalten. Module zeigen weiterhin nur die eigenen Rollen der Sitzung und verweisen auf das Portal (KONZEPT-ROLLEN MX12) **Ergänzt am 23.12.2026 (#389):** Rollen des eigenen Moduls kann die Verwaltung eines Moduls auch dort vergeben, entziehen und aussetzen; gespeichert und bestätigt wird in Ident (KONZEPT-ROLLEN §8m). | Offen |
| VS2 | Ein Baustein für Rollen | Die Bildschirme für Zuweisungen, Rollen und Zuordnung baut Ident nicht selbst; es bindet den gemeinsamen Baustein der Rechteverwaltung ein (Core-Konzept E55). Selbst baut Ident nur, was es allein gibt: Zugehörigkeiten, Einladungen, die Übersicht der Organisation und das Verfahren für die erste Admin-Person (E54). Bedienung und Regeln sind damit gleich wie in einem Modul mit lokaler Anmeldung | Offen |
| VS3 | Rechte | Das Portal kennt keine eigenen Rollen. Es prüft die Rechte der Vorlage `access.*` (Core-Konzept E27) aus den Zuweisungen in Ident, bei jedem Schritt und zusammen mit dem Sperrstand. Ab Werk verwaltet der `org_admin`; die Kontrollrollen lesen, was ihre Rechte vorsehen. Verwalten ist nicht Sehen: Das Portal gibt niemandem Fachrechte in einem Modul (Core-Konzept R6) | Offen |
| VS4 | Anmeldung | Das Portal ist eine eigene Anwendung beim Anbieter der Anmeldung und meldet über Ident an wie ein Modul. Zugang hat nur, wer sich mit Passkey angemeldet hat; der Beleg ist fest hinterlegt (KONZEPT-ANMELDUNG §3d PP8: bei Zitadel `amr` mit `user` und `mfa`, ohne `pwd` und `otp`). Eine Anmeldung nur über Edulog oder ein Schulkonto ohne eigenen Passkey in Ident genügt nicht. Fehlt der Beleg, gibt es keinen Zugang und kein Ausweichen auf einen schwächeren Faktor. Die erste Admin-Person richtet den Passkey nach ihrer Bestätigung ein (PP11) | Offen |
| VS5 | Frischer Faktor | Jeder ändernde Schritt verlangt eine frische Anmeldung mit Passkey, höchstens 15 Minuten alt (Core-Konzept R7); das Portal verlangt 10 Minuten und schickt die Person dafür erneut zur Anmeldung. Beleg sind `amr` und `auth_time` aus dem ID-Token | Offen |
| VS6 | Eine Organisation je Sitzung | Eine Sitzung gilt für genau eine Organisation (KONZEPT-ANMELDUNG §4b). Wer mehrere Schulen verwaltet, wählt die Organisation wie in VS15 und wechselt über eine neue Anmeldung. Das Portal zeigt nie Daten einer anderen Organisation: Von einer Person, die mehreren Schulen angehört, sieht jede Schule nur die eigene Zugehörigkeit und die eigenen Rollen | Offen |
| VS7 | Zugehörigkeiten | Mitarbeitende kommen über Edulog (§2.1), den Abgleich mit der Personalgruppe (AG1), eine Einladung (EL1, SL1) oder eine Anfrage (ZK13); keine Admin-Person muss sie einzeln erfassen. Die Schule bestätigt einen Vorschlag oder lehnt ihn ab, wählt dabei die Rolle in der Organisation und entzieht eine Zugehörigkeit. Den Geltungsbereich einer Funktionsrolle wählt sie erst bei der Vergabe (Core-Konzept E29). Offene Vorschläge verfallen wie heute; nie verknüpfte Konten löscht Ident nach 30 Tagen (I15). Abgelehnte Vorschläge werden mit ihren Angaben gelöscht; ein neuer Vorschlag entsteht erst bei der nächsten Anmeldung. Ein Konto, das seine letzte wirksame Zugehörigkeit verliert, wird nach 30 Tagen (ZU PRÜFEN) in Ident und beim Anbieter der Anmeldung endgültig gelöscht; I15 wird mit dem Entscheid ergänzt | Offen |
| VS8 | Rollen vergeben | Vergabe, Änderung und Entzug von Funktionsrollen laufen über den gemeinsamen Baustein nach dem Core-Konzept: nie am eigenen Konto (R6, E36); Rollen mit `privileged`, `sensitive` oder Freigabe und jede Kontrollrolle sind ein Antrag, den eine zweite Person bestätigt (E26, E43; `access.audit.hold` nach KONZEPT-ROLLEN HI4); ohne zweite Person bleibt der Antrag offen. Die letzte wirksame Admin-Person lässt sich nicht entziehen (E48). Die Rolle `admin` in der Organisation entsteht ausser bei der ersten Admin-Person (E54) immer als Antrag mit zweiter Person, auch aus einem Vorschlag von Edulog und aus einer Einladung | Offen |
| VS9 | Übersicht und Überprüfung | Das Portal zeigt je Organisation, wer welche Zugehörigkeit und welche Rollen hat, seit wann, bis wann und durch wen vergeben. Die Überprüfung der Zuweisungen führt die Schule hier durch, mit den Fristen des Core-Konzepts (E28; Kontrollrollen und privilegierte Rollen halbjährlich, Vorschlag aus #345). Was die Schule nicht bestätigt, wird nach der dort geregelten Frist gesperrt, nie still verlängert | Offen |
| VS10 | Datenminimierung in der Anzeige | Je Person erscheinen Name, Art des Anmeldewegs (Edulog, Schulkonto, Passkey), Rolle in der Organisation, Funktionsrollen, Fristen und Status. Die E-Mail-Adresse nur, wenn der Anbieter sie liefern darf und sie zum Unterscheiden gleichnamiger Personen nötig ist. Nie: Kennungen der Anbieter, Anmeldezeiten, Geräte, Zugehörigkeiten zu anderen Schulen. Gesucht wird nur in der eigenen Organisation; eine Suche über alle Konten von Ident gibt es nicht. Listen lassen sich in der ersten Fassung nicht exportieren | Offen |
| VS11 | Protokoll und Meldungen | Jeder Schritt im Portal steht im Sicherheitsprotokoll von Ident, mit handelndem Konto, Organisation, Art und Ergebnis, auch der abgewiesene Versuch. Entscheide (Bestätigung, Ablehnung, Vergabe, Entzug) werden wie Rollenentscheide 5 Jahre aufbewahrt, die übrigen Einträge und abgewiesene Versuche 1 Jahr. ZU PRÜFEN: Lesezugriffe auf Übersicht und Suche protokollieren oder ausdrücklich darauf verzichten. Betroffene Personen erfahren Bestätigung, Ablehnung und Entzug in einer Mail ohne Freitext und ohne Begründung. Admin-Personen erfahren von offenen Vorschlägen und Anträgen nur die Anzahl, nie Namen (wie HI5). Automatische Erinnerungen an Dritte gibt es nicht | Offen |
| VS12 | Was beim Betrieb bleibt | Organisation aufnehmen und ihre Mandanten eintragen (ZK2), erste Admin-Person und der Fall ohne wirksame Admin-Person (E54, E48), Module und Instanzen, Dienste im Plattformkontext, Plattformrollen, Halt auf dem Protokoll von Ident (HI11), Gestaltung der Anmeldeseite (GS7), Notfälle. Im Bereich einer Schule handelt der Betrieb nur noch als Rückfall und auf schriftlichen Auftrag einer von der Schule dafür benannten Person (wie HI12); die Echtheit des Auftrags prüft er über einen zweiten Kanal. Jede solche Handlung sieht die Schule im Portal mit Datum, Art und Auftragsreferenz. Notfälle nach KONZEPT-NOTFALL, mit Meldung an die Schule. Bis Etappe 4 laufen Auskunft, Berichtigung und Löschung für betroffene Personen über die Schule, der Betrieb liefert auf Auftrag zu | Offen |
| VS13 | Kein Teil des Anmeldewegs | Fällt das Portal aus, bleibt die Anmeldung an den Modulen unberührt (Z2). Das Portal liegt nicht auf dem Weg der Claims und hält keine Sitzung eines Moduls | Offen |
| VS14 | Pflichtseiten und Sitzung | Das Portal folgt den Pflichtseiten eines Moduls (KONZEPT-MODULVORLAGE §4.7) und den Regeln für Sitzungen und Abmelden (KONZEPT-ANMELDUNG §3, §4c). Die Seite `/bestaetigung` bleibt ohne Sitzung, wie heute | Offen |
| VS15 | Bereich der Person | Jede über Ident angemeldete Person sieht in einem eigenen Bereich nur die eigenen Zugehörigkeiten und Rollen, je Organisation. Dafür genügt eine gültige Anmeldung; der Passkey nach VS4 gilt für die Verwaltung. Hier wählt sie, falls so entschieden, die Organisation für Module mit mehreren Schulen in einer Installation ([KONZEPT-ANMELDUNG §4b](KONZEPT-ANMELDUNG.md) OA3, offen). Ansehen geht mit gültiger Anmeldung; das Ändern der Wahl verlangt eine frische Anmeldung mit zweitem Faktor oder Passkey, damit niemand an einem offenen Gerät die Organisation einer anderen Person umstellt. Nur die Person selbst ändert die Wahl, nie Betrieb, Schule oder Modul, und Ident wählt nie an ihrer Stelle. Sie sieht den Zeitpunkt der letzten Änderung und den Hinweis «gilt ab der nächsten Anmeldung». Die Wahl gibt nie Rechte; Einzelheiten und Löschung regelt OA3. Der Bereich zeigt nichts über andere Personen | Offen |
| VS16 | Voraussetzungen zum Einschalten | Das Portal wird für eine Schule erst eingeschaltet, wenn ihr Datenschutzhinweis mit Version hinterlegt ist (RG8) und sie ihre bestehenden Mitglieder informiert hat. Vor Etappe 1 sind Folgenabschätzung und Verzeichnis von Ident nachgeführt und der Vertrag mit der Schule um Portal, Mailversand und Mandanteneintrag ergänzt; ob eine Vorabkontrolle nötig ist, ist ZU PRÜFEN | Offen |

**Etappen** (freigegeben ist das Konzept, nicht der Bau; jede Etappe braucht eine eigene Freigabe):

| Etappe | Inhalt | Voraussetzung | Status |
| --- | --- | --- | --- |
| 1 | Anmeldung am Portal (VS4 bis VS6), Bereich der Person (VS15), Zugehörigkeiten bestätigen, ablehnen und entziehen (VS7), Übersicht (VS9, VS10), Protokoll (VS11) | Passkey-Beleg auf test erprobt (EduKSX-Ident #118); VS16 erfüllt | Offen |
| 2 | Rollen vergeben und entziehen mit zweiter Person, Überprüfung (VS8, VS9) | Komponenten des gemeinsamen Bausteins in EduKSX-UI (E55, Etappe 10); ZU PRÜFEN, ob sie bereitstehen. Bis dahin vergibt der Betrieb auf Auftrag (VS12) | Offen |
| 3 | Einladungen (EL1 bis EL13, SL1 bis SL5) und Konten ausserhalb von Edulog mit Abgleich und Anfrage (§3c) | Mailversand aus Ident geklärt (EL12), Erprobung Entra ID und Google (EduKSX-Ident #63), Ausschluss der Lernenden beurteilt (ZK6, #22) | Offen |
| 4 | Dienste der Organisation (KONZEPT-ROLLEN §8i), eigenes Sicherheitsprotokoll lesen, Auskunft und Auszug für betroffene Personen, Logo und Farben selbst einreichen (Prüfung bleibt beim Betrieb, GS7) | je eigener Entscheid | Offen |

**Regeln für Einladungen:**

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| EL1 | Wer einlädt | Nur eine Admin-Person der Organisation mit dem Recht `accounts.invite`, im Portal und für die eigene Organisation. Der Betrieb lädt nie für eine Schule ein; für die erste Admin-Person gilt weiter E54 | Offen |
| EL2 | Was eine Einladung ist | Ein Vorschlag einer Zugehörigkeit mit Quelle `invitation`: Organisation, Personengruppe und Adresse der eingeladenen Person. Per Einladung entsteht nur die Rolle `member`; `admin` ist nach der Annahme ein Antrag mit zweiter Person (VS8). Funktionsrollen lassen sich vormerken, soweit sie weder `privileged` noch `sensitive` sind und keine Freigabe verlangen; alle anderen entstehen nach der Annahme als Antrag mit zweiter Person (VS8, KONZEPT-ANMELDUNG RG1) | Offen |
| EL3 | Gültigkeit | Der Link gilt einmal und 14 Tage (RG1 sieht 7 Tage vor und lässt höchstens 14 zu; hier gilt fest die Obergrenze, gleich wie E54 und SG4). Die Admin-Person kann die Einladung jederzeit widerrufen. Eine verfallene Einladung wird nicht verlängert, sondern neu ausgesprochen | Offen |
| EL4 | Annahme | Die Seite der Einladung zeigt vor jeder Anmeldung, welche Organisation einlädt und wozu, und den Datenschutzhinweis mit Version (RG8). Danach meldet sich die Person über einen für diese Organisation zugelassenen Weg an (§2.1, §3c) und nimmt ausdrücklich an. Sie kann auch ablehnen; dann wird die Einladung gelöscht. Der Wert des Links steht nie in Zugriffsprotokollen, Fehlermeldungen oder im Referrer | Offen |
| EL5 | Konto erst mit der Annahme | Ident legt das Konto erst mit der Annahme an (RG4; Zwischenlösung aus EduKSX-Ident #82 bleibt die Regel). Wer schon ein Konto in Ident hat und angemeldet annimmt, erhält die neue Zugehörigkeit zum bestehenden Konto; dann entsteht kein zweites Konto (KONZEPT-ANMELDUNG §4a). Nimmt sie unangemeldet über einen anderen Weg an, kann ein zweites Konto entstehen; das bleibt ein Restrisiko wie in KONZEPT-ROLLEN HI4 | Offen |
| EL6 | Nie über die Adresse | Eine gleiche E-Mail-Adresse verknüpft nie und gibt nie Zugang; nötig ist immer der Link. Stimmt die vom Anbieter bestätigte Adresse der anmeldenden Person mit der eingeladenen Adresse überein, ist die Zugehörigkeit als `member` mit der Annahme wirksam: Die Admin-Person hat sie selbst ausgesprochen, das ersetzt die Bestätigung. Ob ein Anbieter eine Adresse verlässlich bestätigt, ist je Anbieterart fest hinterlegt (ZU PRÜFEN für Entra ID; Edulog nur, wenn der Vertrag die Adresse freigibt). Stimmt sie nicht überein oder gilt die Adresse nicht als bestätigt, wartet die Zugehörigkeit auf die Bestätigung im Portal; die Admin-Person sieht dabei Name und Art des Anmeldewegs | Offen (EL-O1 entschieden 23.12.2026) |
| EL7 | Ausgeschlossene Gruppen | Lernende und Erziehungsberechtigte lassen sich nicht einladen, bis ein eigener Entscheid vorliegt (KONZEPT-ROLLEN §7, KONZEPT-ANMELDUNG §3e). Das Portal bietet diese Personengruppen nicht an; die einladende Person bestätigt, dass die Person keine Lernende ist, und diese Bestätigung steht im Protokoll. Erkennt Ident beim Einlösen eine Lernende (ZK6), weist es ab | Offen |
| EL8 | Datenminimierung | Eine offene Einladung enthält die Adresse (verschlüsselt, dazu ein Schlüssel-Hash für die Eindeutigkeit), Organisation, Rolle, Personengruppe, Fristen, das einladende Konto und die Version des Datenschutzhinweises. Kein Name, kein Freitext. Vom Link steht nur ein Hash in der Datenbank (RG5) | Offen |
| EL9 | Löschung | Mit Annahme, Ablehnung, Widerruf oder Verfall werden Adresse und beide Hashes sofort gelöscht. Die übrige Zeile (Status, handelnde Konten) bleibt höchstens 30 Tage, damit die Schule den Ausgang sieht (RG6). Bricht jemand die Annahme nach der Anmeldung ab, entsteht kein Konto in Ident; was beim Anbieter der Anmeldung dabei entstand, fällt unter die Löschung nie verknüpfter Konten (I15). ZU PRÜFEN: was der Anbieter der Anmeldung bei einer Anmeldung ohne Einladung anlegt (auch von Lernenden eines Mandanten) und ob 30 Tage dafür zu lang sind | Offen |
| EL10 | Keine Aufzählung, kein Mailmissbrauch | Die Antwort im Portal ist gleich, ob die Adresse schon ein Konto in Ident hat oder nicht; ob eine Person schon dazugehört, erfährt die einladende Person nur für die eigene Organisation (RG9). Die Antwortzeit ist nicht unterscheidbar (Versand im Hintergrund). Begrenzt wird je einladender Person, je Organisation, je Adresse und je Herkunft. Die Mail enthält keinen Freitext und keinen Namen der eingeladenen Person, nennt die einladende Organisation und sagt «nicht erwartet? ignorieren». Es gibt keine automatischen Erinnerungen (RG7) | Offen |
| EL11 | Protokoll | Einladung, Annahme, Ablehnung, Widerruf, Verfall und abgewiesene Versuche stehen im Sicherheitsprotokoll von Ident, ohne Adresse und ohne Hash; Annahme und Ablehnung werden wie Rollenentscheide aufbewahrt, die übrigen 1 Jahr (RG10) | Offen |
| EL12 | Versand | Ident versendet die Einladung über den Mailweg der Plattform in der Schweiz; Mail-Aufträge liegen verschlüsselt in der Warteschlange (RG7). ZU PRÜFEN: Ident versendet heute keine Mails an Personen der Schule; Absender, Auftragsbearbeitung und Zustellnachweis sind vor Etappe 3 festzulegen (Verzeichnis und Folgenabschätzung von Ident) | Offen |
| EL13 | Abgrenzung | Einladungen über die Grenze einer Organisation hinweg (Übertritt, externe Schulgemeinden; EduKSX-Ident #37) und Zugänge ohne Konto (Core-Konzept E44) sind nicht Teil dieses Abschnitts; den Übertritt regelt §3d (UT6, #409). Einladungen eines Moduls mit lokaler Anmeldung regelt weiter KONZEPT-ANMELDUNG §3b | Offen |

### 3c. Konten ausserhalb von Edulog: Entra ID, Google und weitere (I18, BESCHLOSSEN 23.12.2026 – #242)

**Ausgangslage:** Edulog liefert `EdulogPersonRole`; daran erkennt Ident, wer kein Konto erhalten darf (§2.1). Schulkonten
von Microsoft (Entra ID) und Google liefern kein solches Merkmal. Seit dem 18.12.2026 gilt als Zwischenlösung: Ein Konto
entsteht nur mit dem ersten Vorschlag einer Zugehörigkeit zu einer aufgenommenen Organisation (EduKSX-Ident #82).
Ausserhalb von Edulog entsteht damit heute kein Konto, es kann aber auch niemand regulär dazukommen.

**Varianten:**

| Variante | Wirkung | Zu beachten | Status |
| --- | --- | --- | --- |
| A – nur mit Einladung | Ein Konto entsteht nur, wenn die Schule die Person ausdrücklich einlädt | Aufwand für die Schule je Person; dafür entscheidet immer ein Mensch der Schule | Gewählt als Regelfall (ZK1) |
| B – Personalgruppe des Mandanten | Wer im Mandanten der Schule zur vereinbarten Gruppe gehört, gehört in Ident dazu; wer herausfällt, verliert die Zugehörigkeit | je Schule einzurichten und zu pflegen; ein Fehler in der Gruppe wirkt auf viele Personen zugleich; was Entra ID und Google liefern, ist ZU PRÜFEN (EduKSX-Ident #63) | Gewählt am 23.12.2026 (Kachel «Abgleich und Liste») als Hauptweg, mit Sammeleinladung für die anderen (AG1 bis AG15, SL1 bis SL5) |
| C – Freigabe je Mandant oder Domäne | Jedes Konto des Mandanten gehört von selbst dazu | Mandanten von Schulen enthalten in der Regel auch die Konten der Lernenden; wer austritt, bliebe dabei; mehrere Schulen teilen oft einen Mandanten | Verworfen als Zulassung, übernommen als Schranke (ZK2) |
| C2 – Anfrage über den Mandanten, die Schule bestätigt | Wer sich mit dem Schulkonto anmeldet, kann die Zugehörigkeit anfragen; die Admin-Person bestätigt in einer Liste, ohne einzeln einzuladen | Angaben der anfragenden Person liegen bis zum Entscheid in Ident; Lernende desselben Mandanten müssen ausgeschlossen sein | Gewählt am 23.12.2026 (Kachel «Ja, je Schule einschaltbar»): je Schule einschaltbar, ab Werk aus (ZK13 bis ZK22) |
| D – Zwischenlösung belassen | kein Zugang ausserhalb von Edulog | Schulen ohne Edulog können Ident nicht nutzen | Verworfen |

**Regeln:**

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| ZK1 | Grundsatz | Ausserhalb von Edulog entsteht ein Konto in Ident nur durch eine angenommene Einladung einer aufgenommenen Organisation (EL1 bis EL13) oder, wo die Schule es eingeschaltet hat, durch den Abgleich mit ihrer Personalgruppe (AG1 bis AG15) oder eine Anfrage über ihren Mandanten (ZK13 bis ZK22). Sonst erhält eine Anmeldung leere Claims, und Ident legt nichts an, wie heute | Offen |
| ZK2 | Zugelassene Mandanten | Je Organisation trägt der Betrieb auf schriftlichen Auftrag der Schule ein, über welche Mandanten ihre Personen sich anmelden dürfen (Entra ID: Kennung des Mandanten; Google: Domäne der Organisation aus dem Token). Eine Einladung lässt sich nur über einen dieser Mandanten einlösen. Private Konten bei Microsoft oder Google sind nie zugelassen. Der Eintrag ist eine Schranke, keine Zulassung: Ein Konto des Mandanten ohne Einladung, ohne bestätigte Anfrage und ohne Zugehörigkeit aus dem Abgleich (AG4) erhält nichts. Eintragen und Ändern geschehen mit zweiter Betreiberperson, sind protokolliert und im Portal der Schule sichtbar. Der Auftrag nennt, ob der Mandant Konten von Lernenden enthält (ZK6). ZU PRÜFEN: Nachweis, dass der Mandant der Schule gehört | Offen |
| ZK3 | Schlüssel des Kontos | Schlüssel ist die stabile Kennung des Anbieters zusammen mit Aussteller und Mandant, nie die E-Mail-Adresse und nie der Anmeldename (wie `EdulogPersonTechID` in §2.1). Ändert der Mandant die Adresse einer Person, bleibt das Konto dasselbe | Offen |
| ZK4 | Merkmale geben keine Rolle | Domäne, Lizenzen und andere Merkmale des Mandanten geben nie Zugang und nie eine Rolle. Zwei Ausnahmen, beide nur für die einfache Mitgliedschaft und nur, wenn die Schule sie einschaltet: die Personalgruppe im Abgleich (AG1) und die Anfrage über den Mandanten, über die die Schule entscheidet (ZK13). Rollen vergibt die Schule im Portal (VS8) | Offen |
| ZK5 | Angaben vom Anbieter | Ident bezieht nur Kennung, Mandant, Name, bestätigte E-Mail-Adresse und Sprache. Keine Gruppen, kein Bild, keine Telefonnummer, kein Zugriff auf Verzeichnis, Postfach oder Dateien des Mandanten. Angefordert werden nur die Scopes `openid`, `profile` und `email`; einzige Ausnahme ist ein mit der Schule vereinbartes Merkmal für Mitarbeitende (ZK15), das nur geprüft und nicht gespeichert wird. Die Lieferung nach AG3 ist ein eigener Weg; Ident erfährt daraus nur die Mitgliedschaft in der einen Personalgruppe. Zweck je Angabe: Name für die Anzeige, Adresse für den Abgleich (EL6) und die Meldungen (VS11), Sprache für die Oberfläche. Was der Anbieter darüber hinaus liefert, speichert Ident nicht; Token des Anbieters werden nicht aufbewahrt (für den Anbieter der Anmeldung ZU PRÜFEN). Die Schule bestätigt, dass ihr Vertrag für den Mandanten diese Nutzung deckt. Anmeldeprotokolle bei Microsoft und Google sind ein Restrisiko der Folgenabschätzung | Offen |
| ZK6 | Lernende bleiben ausgeschlossen | Ohne Merkmal im Token liegt der Ausschluss bei der Schule: Sie lädt keine Lernenden ein (EL7), und ihre Information an die Mitarbeitenden hält das fest. Vereinbart eine Schule mit dem Betrieb ein Merkmal, das ihr Mandant für Lernende liefert, weist Ident solche Anmeldungen ab, auch mit Einladung; enthält der Mandant Lernende und kann er ein Merkmal liefern, ist das Abweisen Pflicht. Das Merkmal dient nur dem Abweisen und wird nicht gespeichert. Wird ein Konto einer Lernenden festgestellt, wird es sofort gesperrt und gelöscht, und die Schule erfährt es. ZU PRÜFEN durch die Fachperson Datenschutz (#22), ob die organisatorische Regel genügt | Offen |
| ZK7 | Edulog bleibt der Hauptweg | Ist eine Schule an Edulog angeschlossen, bleibt Edulog ihr Weg für Lehrpersonen und Verwaltung; Schulkonten dienen Personen, die Edulog nicht führt, und Schulen ohne Edulog. Hat eine Person beide Wege, verknüpft nur sie selbst den zweiten, angemeldet am bestehenden Konto und je Aussteller höchstens einmal (KONZEPT-ANMELDUNG §4a); nie Ident über die Adresse | Offen |
| ZK8 | Faktor | Ein Schulkonto belegt den zweiten Faktor nur, soweit der Wert je Anbieterart fest hinterlegt ist (PP8: Entra ID über `amr`, Google ohne Beleg). Für das Portal und für privilegierte Rechte braucht es sonst den eigenen Passkey in Ident (VS4) | Offen |
| ZK9 | Austritt | Ident erfährt vom Mandanten nicht, wenn eine Person die Schule verlässt. Die Zugehörigkeit in Ident endet erst, wenn die Schule sie im Portal entzieht oder die Überprüfung sie nicht bestätigt (VS9); der Entzug im Portal gehört deshalb in den Austrittsablauf der Schule. Die Sperre des Schulkontos gilt nicht als Schutz: ZU PRÜFEN, ob ein eigener Passkey in Ident (VS4) oder ein zweiter Weg (ZK7) ohne Schulkonto anmeldet. Zugehörigkeiten aus Einladungen über Schulkonten sind deshalb immer befristet (Vorgabe: Ende des Schuljahres) und werden nur in der Überprüfung verlängert | Offen |
| ZK10 | Mandant fällt weg | Entzieht die Schule einem Mandanten die Zulassung oder tritt sie aus, erhalten Anmeldungen über diesen Mandanten keine Claims mehr; die Schule sieht vorher im Portal, wie viele Konten das betrifft. Konten ohne andere Zugehörigkeit werden nach VS7 gelöscht | Offen |
| ZK11 | Weitere Anbieter | Jeder weitere Anmeldeweg gilt nach denselben Regeln und braucht einen eigenen Entscheid mit Prüfung des Datenschutzes (Vertrag, Standort, gelieferte Angaben). Für Entra ID und Google steht diese Prüfung vor Etappe 3 noch aus | Offen |
| ZK12 | Abgrenzung | Entra ID direkt im Core ohne Ident (Z1, EduKSX-Core #162) bleibt unberührt; dort gilt KONZEPT-ANMELDUNG §3b. Der Altbestand an Konten aus der Zeit vor der Zwischenlösung wird vor dem Produktivbetrieb bereinigt (EduKSX-Ident #85) | Offen |

**Anfrage über den Mandanten der Schule** (Entscheid 23.12.2026, Kachel «Ja, je Schule einschaltbar»; Einladungen bleiben
daneben bestehen):

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| ZK13 | Schalter je Schule | Je Organisation lässt sich einschalten, dass Personen aus einem ihrer eingetragenen Mandanten (ZK2) die Zugehörigkeit anfragen können. Ab Werk ist der Schalter aus. Die Schule schaltet ihn im Portal ein und aus; das Einschalten ist ein Antrag mit zweiter Person (VS8) und steht im Protokoll | Offen |
| ZK14 | Mandant, nicht Adresse | Massgebend ist der Mandant aus dem geprüften Token (ZK2, ZK3), nie die Endung einer E-Mail-Adresse oder eines Anmeldenamens: Eine Adresse lässt sich bei manchen Anbietern frei setzen. Sprachlich heisst es «Domain der Schule», technisch gilt der eingetragene Mandant | Offen |
| ZK15 | Nur mit Schutz vor Lernenden | Einschalten lässt sich der Schalter nur, wenn der Auftrag nach ZK2 festhält, dass der Mandant keine Konten von Lernenden enthält, oder wenn der Mandant ein vereinbartes Merkmal für Mitarbeitende liefert. Enthält der Mandant Lernende, lässt Ident nur Anmeldungen zu, die dieses Merkmal tragen; fehlt es, wird abgewiesen (ein Merkmal nur für Lernende genügt nicht, weil sein Fehlen nichts beweist). Die Erklärung der Schule gilt bis Ende des Schuljahres und wird in der Überprüfung (VS9) erneuert, sonst schaltet der Schalter aus. Abgewiesen wird vor jeder Speicherung; die abgewiesene Person sieht dieselbe neutrale Meldung wie ohne Schalter, und das Protokoll nennt dazu weder Kennung noch Name noch Adresse. Ohne eines von beiden bleibt nur die Einladung oder der Abgleich (AG1) | Offen |
| ZK16 | Anfrage statt Automatik | Aus der Anmeldung allein entsteht nichts. Die Person sieht nach der Anmeldung, dass sie noch keinen Zugang hat, und die Schulen ihres Mandanten, die Anfragen annehmen; sie wählt eine Schule, sieht vor dem Absenden deren Datenschutzhinweis mit Version (RG8; einschalten lässt sich der Schalter nur mit einem Hinweis, der diesen Weg nennt) und bestätigt, dass sie dort arbeitet und keine Lernende ist. Erst dann legt Ident Konto und Vorschlag an (Quelle `domain`). Anfragen kann nur, wessen Adresse der Anbieter verlässlich bestätigt (EL6); sonst bleibt die Einladung. Wer nicht anfragt, hinterlässt in Ident nichts; ZU PRÜFEN, was der Anbieter der Anmeldung schon bei der Anmeldung anlegt (EL9) | Offen |
| ZK17 | Kein Zugang vor der Bestätigung | Eine Anfrage gibt keinen Zugang und keine Rolle; die Claims bleiben leer. Die Admin-Person bestätigt oder lehnt jede Anfrage einzeln ab; ein Sammelknopf «alle bestätigen» fehlt mit Absicht. Mit jeder Bestätigung erklärt die Admin-Person, dass die Person an der Schule arbeitet und keine Lernende ist; die Erklärung steht im Protokoll. Die eigene Anfrage bestätigt niemand. Bestätigt entsteht nur `member`; `admin` und Funktionsrollen folgen den Regeln von VS8 | Offen |
| ZK18 | Angaben in der Anfrage | Die Admin-Person sieht Name, bestätigte Adresse (soweit der Anbieter sie verlässlich liefert, EL6) und den Zeitpunkt der Anfrage, sonst nichts. Kein Freitext der anfragenden Person | Offen |
| ZK19 | Frist und Löschung | Eine unbeantwortete Anfrage verfällt nach 14 Tagen. Mit Ablehnung oder Verfall werden Anfrage und Konto sofort endgültig gelöscht, in Ident und beim Anbieter der Anmeldung, sofern das Konto keine andere Zugehörigkeit hat, ausgenommen der Vermerk nach ZK20; die Person erhält vorher eine neutrale Mail ohne Begründung; das ist kürzer als die 30 Tage aus I15, weil hier Angaben von Personen liegen, über die die Schule noch nicht entschieden hat. Die Person kann ihre Anfrage selbst zurückziehen, mit derselben Folge. Schaltet die Schule den Schalter aus, werden offene Anfragen gelöscht | Offen |
| ZK20 | Kein Missbrauch der Liste | Je Konto ist höchstens eine Anfrage je Schule offen; nach einer Ablehnung ist eine neue Anfrage bei derselben Schule frühestens nach 30 Tagen möglich. Dafür bleibt je Schule nur ein Schlüssel-Hash der Kennung, der nach 30 Tagen gelöscht wird; das ist eine bewusste Abweichung von RG3, RG6 und VS7 zum Schutz der Schule vor wiederholten Anfragen. ZU PRÜFEN (#22), ob die Begrenzung je Konto ohne Vermerk genügt. Obergrenzen werden vor dem Bau beziffert; ist eine erreicht, erscheint die neutrale Meldung. Begrenzt wird je Konto, je Mandant und je Schule. Die Admin-Personen erfahren von offenen Anfragen nur die Anzahl (VS11). Die Liste der Schulen eines Mandanten sieht nur, wer über diesen Mandanten angemeldet ist | Offen |
| ZK21 | Befristung und Austritt | Für bestätigte Zugehörigkeiten gilt ZK9 unverändert: befristet bis Ende des Schuljahres, verlängert nur in der Überprüfung. Der Mandant hält niemanden dabei; wer austritt, verliert die Zugehörigkeit durch Entzug oder Ablauf. Ehemalige mit noch aktivem Schulkonto können anfragen: Der Hinweis an die Admin-Person und der Austrittsablauf der Schule nennen das | Offen |
| ZK22 | Protokoll und Feststellung | Ein- und Ausschalten, Anfrage, Bestätigung, Ablehnung, Rückzug und Verfall stehen im Sicherheitsprotokoll von Ident ohne Adresse (Fristen wie VS11). Stellt die Schule fest, dass eine Lernende bestätigt wurde, gilt ZK6: sofort sperren und löschen. Der Schalter schaltet aus und lässt sich nur mit zweiter Person wieder einschalten | Offen |

**Abgleich mit einer Personalgruppe der Schule** (Entscheid 23.12.2026, Kachel «Abgleich und Liste»: Hauptweg für Schulen mit
Microsoft 365 oder Google; Austritte wirken von selbst). Was die Anbieter liefern, ist nicht erprobt; alle technischen
Angaben sind ZU PRÜFEN auf test (EduKSX-Ident #63):

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| AG1 | Grundsatz | Die Schule pflegt in ihrem eigenen Mandanten eine Gruppe ihrer Mitarbeitenden für EduKSX. Wer darin ist, gehört in Ident zur Schule; wer herausfällt, verliert die Zugehörigkeit. Je Organisation einschaltbar, ab Werk aus. Eingeschaltet wird auf schriftlichen Auftrag der Schule durch den Betrieb mit zweiter Betreiberperson (wie ZK2), sichtbar im Portal. Einschalten lässt er sich nur mit hinterlegtem Datenschutzhinweis, der den Abgleich nennt (RG8); der Auftrag bestätigt, dass die Schule die Mitarbeitenden vorher informiert hat, und der Hinweis erscheint bei der ersten Anmeldung | Offen |
| AG2 | Die Schule liefert, Ident liest nicht | Der Mandant der Schule meldet Ein- und Austritte an eine Schnittstelle der Ident-Brücke (SCIM 2.0, eingehend), beschränkt auf die Mitglieder dieser einen Gruppe. Ident erhält kein Leserecht im Verzeichnis der Schule, und der Betrieb hat keinen Verwaltungszugang zum Mandanten. Die Schnittstelle gehört zur Brücke, nicht zum Anbieter der Anmeldung: Konten liegen im Plattform-Bereich, die Zugehörigkeit zur Schule führt die Brücke (I14). ZU PRÜFEN: ob Entra ID und Google Workspace so liefern können. Kann ein Anbieter nur abgefragt werden, braucht das einen eigenen Entscheid mit dem engsten möglichen Recht (nur diese Gruppe) | Offen |
| AG3 | Angaben | Je Person nur: stabile Kennung, Mandant, Name, E-Mail-Adresse und ob sie aktiv ist. Keine weiteren Gruppen, keine Funktion, Abteilung, Personalnummer, Telefonnummer und kein Bild. Was der Mandant darüber hinaus sendet, verwirft die Brücke ungespeichert; die Anleitung für die Schule stellt die Lieferung auf diese Angaben ein | Offen |
| AG4 | Eintritt | Aus einem gemeldeten Eintritt entsteht eine bestätigte Zugehörigkeit als `member` mit Quelle `directory`, ohne weiteren Klick der Admin-Person: Die Gruppe ist die Erklärung der Schule. Bis zur ersten Anmeldung führt Ident nur eine Vormerkung mit Kennung, Mandant und Name; die Adresse nur, wenn ihr Zweck benannt ist (ZU PRÜFEN), sonst kommt sie erst mit der Anmeldung (ZK5). Das Konto beim Anbieter der Anmeldung entsteht erst mit der ersten Anmeldung über den Mandanten. Vormerkungen ohne Anmeldung werden beim Austritt sofort gelöscht (ohne die 30 Tage aus AG6) und spätestens nach 12 Monaten (ZU PRÜFEN); ihre Protokolleinträge bleiben 1 Jahr. Verknüpft wird über die Kennung (ZK3), nie über die Adresse; ZU PRÜFEN, dass die gelieferte Kennung jener im Token entspricht | Offen |
| AG5 | Nie Rollen | Der Abgleich gibt nur die einfache Mitgliedschaft; sie allein gibt in keinem Modul Fachrechte. `admin` und alle Funktionsrollen vergibt ein Mensch nach VS8. Eine Abbildung von Gruppen auf Rollen gibt es nicht | Offen |
| AG6 | Austritt | Meldet der Mandant eine Person als ausgetreten oder inaktiv, endet ihre Zugehörigkeit zu dieser Schule, und ihre Rollen in dieser Organisation ruhen sofort; Module erfahren es über den Sperrstand und die Ereignisse wie bei jedem Entzug (§2.2). Kehrt die Person innert 30 Tagen in die Gruppe zurück, lebt die Zugehörigkeit wieder auf; Rollen ohne `privileged`, `sensitive` und Freigabe gelten wieder, alle anderen bestätigt eine zweite Person neu. Nach 30 Tagen sind die Rollen entzogen, und für das Konto gilt VS7. Nach einem Entzug von Hand oder nach ZK6 legt der Abgleich die Zugehörigkeit erst wieder an, wenn eine Admin-Person sie freigibt | Offen |
| AG7 | Schutz vor Massenaustritten | Würde ein Lauf mehr als 10 % der Zugehörigkeiten einer Schule (mindestens 5 Personen) beenden, hält Ident an: Nichts wird entzogen, Admin-Personen und Betrieb erhalten eine Meldung mit der Anzahl, und die Schule bestätigt im Portal mit zweiter Person oder berichtigt die Gruppe. Eine leere oder nicht lesbare Lieferung gilt nie als Austritt aller. Ein angehaltener Lauf wird innert 7 Tagen entschieden; bis dahin ruhen bei den Betroffenen Rollen mit `privileged` oder `sensitive`. Die letzte wirksame Admin-Person verliert die Zugehörigkeit nie durch den Abgleich; wird sie als ausgetreten gemeldet, erfahren es Schule und Betrieb sofort (E48, E54). Die Schwelle ist ZU PRÜFEN | Offen |
| AG8 | Massen-Eintritte | Kommen in einem Lauf ungewöhnlich viele Personen dazu (Schwelle wie AG7), hält Ident ebenfalls an, bis die Schule bestätigt. So fällt eine verwechselte Gruppe auf, bevor Lernende Zugehörigkeiten erhalten | Offen |
| AG9 | Ausfall | Der Stand des Abgleichs (letzter Lauf, Ergebnis, Anzahl) steht im Portal. Bleibt er 7 Tage aus, erfahren es Schule und Betrieb. Ohne Lieferung wird nichts entzogen und nichts neu aufgenommen; Austritte wirken dann nicht von selbst, die Schule entzieht von Hand. Nach 30 Tagen ohne Lieferung gilt für die Zugehörigkeiten aus dem Abgleich wieder die Befristung nach ZK9, und sie sind zu überprüfen (VS9) | Offen |
| AG10 | Falsch gepflegte Gruppe | Die Schule erklärt im Auftrag, dass die Gruppe nur Mitarbeitende enthält, und erneuert das jährlich in der Überprüfung. Neue Zugehörigkeiten aus dem Abgleich zeigt das Portal als Liste «neu seit der letzten Durchsicht»; eine Admin-Person quittiert sie innert 30 Tagen, sonst ruhen die neuen Zugehörigkeiten. Ein Merkmal nach ZK6 oder ZK15 weist auch Anmeldungen aus dem Abgleich ab. Wird eine Lernende festgestellt, gilt ZK6, und der Abgleich hält an, bis die Schule die Gruppe berichtigt hat (Wiedereinschalten mit zweiter Person) | Offen |
| AG11 | Schutz der Schnittstelle | Je Organisation ein eigenes Geheimnis, das nur für diese Organisation und nur für den Abgleich gilt, wechselbar und befristet, nur als Hash abgelegt, einmal im Portal angezeigt, nie im Protokoll, mit Warnung 30 Tage vor dem Ablauf; Begrenzung je Organisation; jede Lieferung wird gegen den eingetragenen Mandanten geprüft (ZK2). Die Schnittstelle gibt keine Angaben über Personen zurück, die die Schule nicht selbst geliefert hat | Offen |
| AG12 | Protokoll | Jeder Lauf steht mit Organisation, Zeit, Anzahl und Ergebnis im Sicherheitsprotokoll von Ident, ohne Namen. Eintritt und Austritt einer Person sind Entscheide mit Quelle `directory` und werden wie Rollenentscheide aufbewahrt (VS11). Ein- und Ausschalten, Anhalten und Freigeben nach AG7 und AG8 stehen mit den handelnden Konten im Protokoll | Offen |
| AG13 | Neben den anderen Wegen | Der Abgleich beendet nur Zugehörigkeiten, die er selbst angelegt hat; Zugehörigkeiten aus Edulog, Einladung oder Anfrage bleiben unberührt. Mit eingeschaltetem Abgleich ist die Anfrage über den Mandanten (ZK13) für diese Schule aus, damit niemand an der Gruppe vorbei anfragt; Einladungen bleiben für Personen ausserhalb des Mandanten; mit einem Konto des abgeglichenen Mandanten lässt sich keine Einladung einlösen. Beim Einschalten gehen bestehende Zugehörigkeiten dieses Mandanten auf die Quelle `directory` über; wer nicht in der Gruppe ist, erscheint als Vorschlag zum Entzug. Die Befristung nach ZK9 entfällt für Zugehörigkeiten aus dem Abgleich, solange er läuft (AG9) | Offen |
| AG14 | Mehrere Schulen in einem Mandanten | Je Organisation eine eigene Gruppe und eine eigene Lieferung; eine Person kann in mehreren sein. Eine Gruppe gilt nie für zwei Organisationen | Offen |
| AG15 | Ausschalten | Schaltet die Schule den Abgleich aus, werden Vormerkungen ohne Konto sofort gelöscht. Bestehende Zugehörigkeiten bleiben und gelten ab dann als befristet nach ZK9. Tritt die Schule aus, gilt ZK10 | Offen |

**Sammeleinladung aus einer Liste** (derselbe Entscheid; für Schulen ohne Abgleich):

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| SL1 | Grundsatz | Die Admin-Person lädt im Portal eine Liste von E-Mail-Adressen hoch. Je Adresse entsteht eine Einladung nach EL1 bis EL13, als `member`. Es gelten alle Regeln der Einladung, auch die Bindung an zugelassene Anmeldewege | Offen |
| SL2 | Nur Adressen | Die Liste braucht nur die Adresse. Das Portal liest die Datei im Browser; übertragen werden nur die Adressen, andere Spalten verlassen das Gerät nicht, und die Datei wird nie gespeichert. Vor dem Versand zeigt das Portal die Anzahl, doppelte und ungültige Zeilen und wer schon zur eigenen Schule gehört (RG9) | Offen |
| SL3 | Bestätigung und Menge | Die Admin-Person bestätigt einmal für die ganze Liste, dass sie keine Lernenden enthält; das steht im Protokoll. Eine Liste hat höchstens 500 Adressen, der Versand geschieht gestaffelt im Hintergrund, und ab 50 Adressen je Organisation in 24 Stunden braucht der Versand eine zweite Person. Die Grenzen sind ZU PRÜFEN | Offen |
| SL4 | Austritte | Die Liste hält niemanden aktuell. Zugehörigkeiten aus Einladungen über Schulkonten sind befristet (ZK9); dazu kommt die Überprüfung (VS9). Lädt die Schule später eine neue Liste hoch, zeigt das Portal, wer zur Schule gehört und nicht mehr darauf steht, als Vorschlag zum Entzug; entzogen wird erst, wenn die Admin-Person es bestätigt, nie von selbst. Verglichen wird nur mit Adressen, die der Anbieter für die Person bestätigt hat; Personen ohne bestätigte Adresse und Zugehörigkeiten aus Edulog oder Abgleich erscheinen als «nicht vergleichbar». Ein Entzug von mehr als 5 Personen braucht eine zweite Person, und E48 gilt. Die neue Liste wird danach ebenfalls verworfen | Offen |
| SL5 | Protokoll | Hochladen, Anzahl, Versand und Vergleich stehen im Sicherheitsprotokoll von Ident, ohne Adressen; für jede einzelne Einladung gilt EL11 | Offen |

**Offene Entscheide:**

| Nr. | Frage | Empfehlung | Status |
| --- | --- | --- | --- |
| EL-O1 | Wird eine Einladung mit der Annahme sofort wirksam, wenn die bestätigte Adresse übereinstimmt (EL6)? | Entschieden am 23.12.2026 (Kachel «Ja, nur für Mitglieder»): Ja, nur für `member`. `admin` und Rollen mit zweiter Person bleiben ein Antrag | Erledigt 🟢 |

**ZU PRÜFEN** (vor dem Bau der jeweiligen Etappe): Passkey-Beleg von Zitadel auf test (VS4, VS5); Komponenten des
gemeinsamen Bausteins in EduKSX-UI (Etappe 2); Mailversand aus Ident (EL12); welche Angaben Entra ID und Google im Token
liefern und woran ein privates Konto sicher erkannt wird (ZK2, ZK3, ZK5; EduKSX-Ident #63); organisatorischer Ausschluss
der Lernenden (ZK6, ZK15, AG10, #22); ob und wie Entra ID und Google Workspace Ein- und Austritte einer Gruppe liefern
(AG2) und die Schwellen in AG7, AG8 und SL3; Vermerk nach einer Ablehnung (ZK20); Rechtsgrundlage der Anfrage und des
Abgleichs je Schule sowie Nachtrag der Folgenabschätzung von Ident.

### 3d. Übertritt: wer ihn führt und wie Registry und Ident ihn austauschen (I19, BESCHLOSSEN 24.12.2026 – #409)

**Ausgangslage:** Das Core-Konzept (KONZEPT-ROLLEN, Abschnitt «Übertritt», Fälle A bis C) legt die Rollen
`transition.*` und die Geltungsbereiche `transition`, `sending_organization` und `transition_class` fest;
`spec/v2/oidc-claims` kennt diese Bereiche. Offen war, welches System den Übertritt führt und wie das andere davon
erfährt. Projektverantwortliche:r hat am 24.12.2026 die Variante und die Fragen 1 bis 7 je per Kachel entschieden (#409).
Zweck der Bearbeitung in Ident ist allein, die Zuweisungen im Übertritt zu führen und sicher zu beenden.

| Nr. | Thema | Regel | Status |
| --- | --- | --- | --- |
| UT1 | Wer führt | Die Registry der aufnehmenden Organisation führt den Übertritt als Gegenstand: Verfahren eines Schuljahres, abgebende Schulgemeinden, Klassen im Übertritt, Abschluss (Kachel «A: Registry führt, Ident nur Rollen»). Ident führt nur die Zuweisungen. Verworfen: Führung im Schulportal von Ident (Fachdaten in Ident), kein Austausch (Abschluss beendet nichts), führende Quelle der Schule (heute nicht lieferbar) | Offen |
| UT2 | Was Ident erhält | Höchstens: Kennung des Übertritts, aufnehmende Organisation, Schuljahr, Zustand (eröffnet, abgeschlossen), Kennungen der abgebenden Schulgemeinden und der Klassen im Übertritt, dazu die Kennungen nach UT7 und die fortlaufende Nummer (Kachel «Nur Kennungen und Zustand»). Kennungen sind zufällig und sagen nichts aus. Kennungen von Klassen im Übertritt sind eigene Kennungen, nicht jene der regulären Klasse. Ident erhält weder Bezeichnungen von Klassen noch Termine, noch Namen oder andere Angaben zu Kindern oder Eltern; die Kennung im Fall C (UT7) ist ein Pseudonym und gilt als Personendatum. Lesbare Bezeichnungen zeigt nur die Registry | Offen |
| UT3 | Meldeweg | Die Registry meldet Eröffnen, geänderte Klassen und Abschluss von Server zu Server an Ident, mit einem Dienst-Token nach KONZEPT-ROLLEN §8i (RO26) und einem eigenen Scope nur für diese Meldung. Jede Meldung trägt den ganzen Stand nach UT2 und eine fortlaufende Nummer; Ident übernimmt nie einen älteren Stand, eine wiederholte Meldung ändert nichts, und Ident bestätigt mit dem übernommenen Stand. «Abgeschlossen» ist endgültig. Fällt eine Klasse oder abgebende Schulgemeinde weg, enden ihre Zuweisungen sofort. Ident nimmt Meldungen nur für Organisationen an, für die das Modul eingetragen ist (KONZEPT-ANMELDUNG OA10). Schema der Meldung: IA11, [`spec/v2/transition-report`](../spec/v2/transition-report.schema.json) (#427) | Offen |
| UT4 | Eröffnen und Abschliessen | Ein eigenes Recht in der Registry der aufnehmenden Schule erlaubt beides; eine Person genügt (Kachel «Schulverwaltung, eine Person»). Zugang entsteht damit noch nicht, erst mit den bestätigten Zuweisungen (UT5, UT6). Der Abschluss hängt nie an einer zweiten Person. Eröffnen, Ändern und Abschliessen stehen im Sicherheitsprotokoll der Schule | Offen |
| UT5 | Fall A, eigene Schulgemeinde | Die Registry schlägt die Zuweisungen aus den bestehenden Zuweisungen vor (z. B. Klassenlehrperson der 6. Klasse als abgebende Lehrperson). Die Rechteverwaltung der Schule bestätigt die Liste in einem Schritt und kann einzelne Einträge abwählen; erst dann gelten sie (Kachel «Vorschlag, Schule bestätigt»). Bestätigt wird in der Registry, gespeichert wird in Ident als gewöhnliche Zuweisung der Funktionsrolle mit den Geltungsbereichen des Übertritts, mit allen Regeln (Enddatum, Überprüfung, Protokoll). Ein Vorschlag gibt keine Rechte, verfällt nach 14 Tagen und wird dann gelöscht. Das Core-Konzept nennt für Fall A noch «automatisch» und wird nachgeführt | Offen |
| UT6 | Fall B, externe Schulgemeinde | Die aufnehmende Schulverwaltung lädt die Leitung der abgebenden Schulverwaltung ein; die Einladung gilt einmal und 14 Tage (wie EL in §3b) und geht an eine Adresse, die die aufnehmende Schule kennt; versendet wird sie aus der Registry. Die aufnehmende Schulverwaltung bestätigt die Identität der Leitung über einen zweiten Kanal, bevor diese etwas erfasst. Die Rolle der Leitung trägt ein Enddatum nach UT8, ihr Recht vorzuschlagen endet mit dem Abschluss. Die Leitung schlägt Personen der eigenen Gemeinde vor, nur innerhalb dieses Übertritts und ihrer Gemeinde. Die aufnehmende Schulverwaltung bestätigt **je Person** (Kachel «Vorschlag, je Person bestätigen»): Identität, Rolle, Übertritt, abgebende Schulgemeinde und Klasse. Vor der Bestätigung gibt es keine Rechte; die Person braucht ein bestätigtes Konto in Ident, ausser sie nutzt den Zugang ohne Konto (UT9). Vorschläge liegen nur in der Registry der aufnehmenden Schule; sichtbar sind sie nur der vorschlagenden Leitung und der bestätigenden Schulverwaltung. Die Leitung erfährt nicht, ob eine Person ein Konto in Ident hat (EL10). Die Person wird mit der Bestätigung informiert, auch darüber, wer sie vorgeschlagen hat und wo sie Auskunft erhält. Das Protokoll nennt keine Adresse (EL11). Nicht bestätigte Vorschläge verfallen nach 14 Tagen und werden gelöscht, abgelehnte sofort. Die aufnehmende Organisation bleibt Eigentümerin jeder Zuweisung; aus einer Rolle in der abgebenden Organisation folgt kein Zugriff (Core-Konzept R22, R42). Das ergänzt EL13 | Offen |
| UT7 | Fall C, einzelnes Kind | Die Registry vergibt je Schulwechsel eine zufällige Kennung (Kachel «Zufällige Kennung aus der Registry»). Sie enthält keinen Bezug zum Kind, lässt sich nicht aus Angaben des Kindes ableiten und wird nie wiederverwendet. Ident führt nur sie als Geltungsbereich; welches Kind gemeint ist, weiss nur die Registry. Solange die Registry sie zuordnen kann, ist die Kennung ein Pseudonym und gilt als Personendatum: Sie steht nur in Tokens für die Registry dieser Organisation und nie in Fehlermeldungen. Dafür gibt es den eigenen Geltungsbereich `transition_case` in `spec/v2/oidc-claims` (#427, beschlossen 24.12.2026): So behandelt Ident ein einzelnes Kind nie wie eine Klasse und kann die engere Sichtbarkeit und eigene Fristen (UT11) durchsetzen; für die Zugriffsprüfung im Core ist es ein weiterer Typ neben `transition_class`. Restrisiko: Bei einem einzelnen Kind kann schon die Tatsache einer Zuweisung auf das Kind schliessen lassen; die Zuweisung sehen darum nur die Rechteverwaltung der aufnehmenden Schule und die Person selbst | Offen |
| UT8 | Sicheres Ende | Jede Zuweisung im Übertritt trägt ein Enddatum, spätestens das Ende des Schuljahres, in dem der Übertritt läuft, also der 31. Juli vor Beginn des Schuljahres der Aufnahme (Kachel «Enddatum Pflicht, dazu Abgleich»; Core-Konzept R9). Der Abschluss beendet in Ident sofort alle Zuweisungen dieses Übertritts. Bestätigt Ident die Meldung nicht, wiederholt die Registry sie und zeigt der Schulverwaltung, dass der Abschluss in Ident noch aussteht; der tägliche Abgleich vergleicht den Zustand. Unabhängig davon prüft die Registry bei jedem Zugriff selbst, ob der Übertritt offen ist: Nach dem Abschluss gibt es keinen Zugriff, auch wenn ein Token die Rolle noch trägt. **Nachtrag vom 24.12.2026 (#432, beschlossen per Kachel «Nur für Korrekturen in der Registry» zu EduKSX-Registry #510 und Kachel «Ja, mergen»):** Öffnet die Schule eine abgeschlossene Einschulung in der Registry wieder, gilt das nur für Korrekturen durch die aufnehmende Schule in der Registry. Die Registry führt «wiedergeöffnet» als eigenen Zustand; für Meldung, Abgleich und die Prüfung von Zugriffen aus Rollen von Ident gilt er als abgeschlossen. In Ident bleibt der Übertritt abgeschlossen; die Registry meldet das Wiederöffnen und geänderte Klassen nicht, wiederholt aber eine noch unbestätigte Abschlussmeldung weiter, und für Rollen aus Ident zählt allein der Zustand in Ident: Sie geben auch nach dem Wiederöffnen keinen Zugriff, und neue Zuweisungen zu diesem Übertritt entstehen nicht. Beendete Links, Zugänge ohne Konto, Elternzugänge und Vorschläge leben nicht wieder auf. Braucht eine andere Person nochmals Zugang, entsteht er nur neu und nur durch die aufnehmende Schulverwaltung: Sie versendet einen neuen Link (Zugang ohne Konto, UT9) oder gibt einer abgebenden Schulverwaltung in der Registry neu frei, je Person bestätigt und mit eigenem Enddatum. Neue Zugänge enden spätestens am 31. Juli vor Beginn des Schuljahres der Aufnahme; danach entsteht für andere als die aufnehmende Schule keiner mehr, auch nicht nach dem Wiederöffnen. Das Wiederöffnen verlängert keine Frist: Die Fristen in Ident (UT11) laufen ab dem ersten Abschluss. Wiederöffnen verlangt das Recht nach UT4; Wiederöffnen, erneutes Abschliessen und jeder neue Zugang stehen mit Person und Zeit im Sicherheitsprotokoll der Schule, ohne Adresse (EL11). Ob ein Grund aus einer festen Liste verlangt wird und ob die Registry eine wiedergeöffnete Einschulung nach einer Frist selbst wieder schliesst, ist **ZU PRÜFEN** (EduKSX-Registry #510) | Offen |
| UT9 | Zugang ohne Konto, Eltern | Für abgebende Lehrpersonen bleibt der befristete Zugang ohne Konto in der Registry der Regelweg (Core-Konzept R13). Wer schon ein Konto in Ident hat, kann stattdessen eine Zuweisung nach UT5 oder UT6 erhalten; für dieselbe Person und Klasse gilt nie beides zugleich (Kachel «Ohne Konto als Regel, Ident wahlweise»). Eltern kommen nie über Ident, für sie gelten die Regeln der Registry | Offen |
| UT10 | Ausfall | Steht Ident still, führt die Registry den Übertritt weiter. Neue Zuweisungen entstehen erst, wenn Ident wieder erreichbar ist; der Abschluss wirkt in der Registry sofort (UT8) | Offen |
| UT11 | Aufbewahrung in Ident | Die Angaben nach UT2 löscht Ident, sobald die letzte Zuweisung des Übertritts nach ihren eigenen Fristen gelöscht ist, spätestens 12 Monate nach dem Abschluss (Dauer **ZU PRÜFEN**, #22). Meldungen stehen im Protokoll von Ident nur mit Kennungen; wie lange Kennungen in den Protokollen der Zuweisungen bleiben, richtet sich nach deren Fristen und ist für Fall C **ZU PRÜFEN** (#22) | Offen |
| UT12 | Organisation der Anmeldung | Eine externe Person meldet sich im Kontext genau der aufnehmenden Organisation an (KONZEPT-ANMELDUNG OA2, OA4 bis OA8). **Nachtrag vom 24.12.2026 (#427, entschieden per Kachel «Zuweisung genügt»):** Die bestätigte, befristete Zuweisung im Übertritt genügt für die Anmeldung an der Registry der aufnehmenden Organisation; eine Zugehörigkeit zu dieser Organisation entsteht nicht. Die Registry läuft je Organisation als eigene Installation, Ident erkennt die Organisation an der Anwendung (OA2) und stellt das Token nur aus, wenn die Person dort eine gültige Zuweisung hat; eine Wahl der Organisation gibt es dabei nicht. Das Token trägt nur die Rollen des Übertritts mit ihren Geltungsbereichen und in `eduksx_orgs` nur diese Organisation (OA7); der Eintrag belegt hier keine Zugehörigkeit. Die Person erscheint in der aufnehmenden Schule nie in der Liste der Angehörigen, in keinem Verzeichnis und in keiner Auswahl; sichtbar ist sie dort nur über ihre Zuweisung, für die Rechteverwaltung der Schule (UT7 für Fall C): Sie sieht nur Name, Rolle, Geltungsbereich, Enddatum und abgebende Schulgemeinde, nie Anmeldeweg, Adresse oder weitere Zugehörigkeiten; in der Überprüfung stehen Zuweisungen ohne Zugehörigkeit in einer eigenen Liste. In Installationen, die mehrere Organisationen führen (OA3), steht eine Organisation, an der die Person nur wegen eines Übertritts eine Zuweisung hat, nie zur Wahl; Rollen des Übertritts gelten nur in der Registry. Aus der Zuweisung entsteht kein weiteres Recht: keine Grundrolle, keine Zugangsrolle anderer Module (KONZEPT-ROLLEN RO27), kein Konto in anderen Modulen der aufnehmenden Schule. Die Person sieht die Zuweisung in ihrem Bereich in Ident unter «Übertritt», mit aufnehmender Schule und Enddatum, und in der Auskunft. Ident bestätigt eine solche Zuweisung nur für Konten von Mitarbeitenden, nie für Konten von Lernenden oder Eltern. Hat die Person in Ident eine Zugehörigkeit zur abgebenden Schulgemeinde, endet die Zuweisung sofort, wenn diese Zugehörigkeit entfällt oder gesperrt wird; ist das Konto gesperrt, wirkt sie nicht. Ident prüft das bei jeder Ausstellung und Erneuerung. Führt Ident die abgebende Schulgemeinde nicht, stützt sich die Zuweisung allein auf die Bestätigung je Person nach UT6; wie ein Austritt dort die aufnehmende Schule erreicht, ist **ZU PRÜFEN** (UT13, #22). Im Bestandsabgleich gilt eine gültige Zuweisung im Übertritt als `active`, auch ohne Zugehörigkeit, nach ihrem Ende als `removed` (KONZEPT-BESTANDSABGLEICH wird mit der Umsetzung nachgeführt). Endet die Zuweisung (UT8), enden die Sitzungen, und Ident stellt für diese Anwendung kein Token mehr aus; die Meldung lautet wie in OA8. Das Konto in der Registry wird danach nach den Regeln des Bestandsabgleichs gelöscht (30 Tage) | Im Test; Austritt ausserhalb von Ident **ZU PRÜFEN** |
| UT13 | Recht | Folgenabschätzung, Auftragsverhältnis zwischen abgebender und aufnehmender Schule und Rechtsgrundlage der Weitergabe beurteilt die Fachperson Datenschutz (#22), ebenso die Bekanntgabe von Personaldaten der abgebenden Gemeinde an die aufnehmende Schule und an Ident samt Information dieser Personen und die Einordnung der Kennung im Fall C beim Betreiber von Ident, vor dem ersten echten Übertritt. Bis dahin wird nur mit erfundenen Daten erprobt | Offen; **ZU PRÜFEN** (#22) |

## 4. Proof of Concept (#25)

**Rahmen:** lokal bzw. auf einem Test-Server mit Docker Compose; nur erfundene Konten (`…@schule-beispiel.example`);
Zeitbedarf geschätzt 3–5 Arbeitstage ohne Wartezeit auf Edulog. Ergebnis je Schritt in §4.3 eintragen.

### 4.1 Schritte

| # | Schritt | Abnahme | Testliste #25 |
|---|---|---|---|
| P1 | Compose mit Zitadel (fixierte v4), Login V2, PostgreSQL; Masterkey aus Datei, nicht im Repo | Konsole erreichbar, Admin mit MFA | – |
| P2 | Organisation «Schule Beispiel», Projekt `glossary` mit Rollen aus dem Steckbrief, Client für das Glossary (Code + PKCE, vertraulich) | Grant für die Organisation vorhanden | – |
| P3 | Glossary meldet sich an (Glossary #185) und wieder ab (RP-initiated und Back-Channel-Logout, #187) | Anmelden/Abmelden ok; Back-Channel-Logout beendet die Sitzung im Glossary | «Anmeldung Glossary … inkl. Abmelden» |
| P4 | Action vor Token/Userinfo ruft die Brücke (Stub) und setzt `eduksx_orgs`, `eduksx_roles` (#186) | ID-Token besteht [oidc-claims.schema.json](../spec/v1/oidc-claims.schema.json) | – |
| P5 | Edulog: zuerst MockSAML mit den Edulog-Attributnamen; sobald der Testzugang da ist, die Edulog-Testföderation | Attribute kommen an; Abbildung nach 2.1 erzeugt die erwarteten Vorschläge | «Anmeldung über Edulog …» |
| P6 | Actions v2: Ereignis bei neuem Konto und bei Löschung an einen Laravel-Endpunkt; Signatur `ZITADEL-Signature` prüfen, falsche Signatur und alter Zeitstempel werden abgewiesen; Brücke sendet S4 an einen Test-Empfänger | Ereignis besteht [event.schema.json](../spec/v1/event.schema.json) und [signature.schema.json](../spec/v1/signature.schema.json) | «Webhook … signiert/geprüft» |
| P7 | Sicherung: `pg_dump` + Masterkey; Wiederherstellung in eine **leere** Umgebung; Anmeldung P3 erneut | Anmeldung nach Wiederherstellung ok, Dauer notiert (RTO) | «Sicherung und Wiederherstellung» |
| P8 | Prüfpunkte I8 (SCIM) und I9 (DPoP, `private_key_jwt`) gegen die laufende Version | Ergebnis in §4.3 | – |
| P9 | Lizenz: Auslegung I10 mit Fachperson bzw. schriftlicher Auskunft von Zitadel festhalten | Notiz mit Datum | «Lizenzfrage dokumentiert» |
| P10 | Ergebnis in Plattform §9.1 eintragen: Vorbehalt aufgehoben oder Plan B | Pull Request | «Ergebnis … nachgetragen» |

### 4.1a Fragen an die Geschäftsstelle Edulog (vorbereitet, noch nicht gestellt)

Entscheid 13.11.2026: Ident wird so weit wie möglich integriert und gegen einen Edulog-Ersatz getestet; die Fragen werden
gestellt, wenn der Anschluss ansteht.

1. Anschluss als Dienstleistungsanbieter zuerst an die Integrationsumgebung (`go.int.edulog.ch`)?
2. OpenID Connect für Dienstleistungsanbieter möglich (I13)? Kommen die Edulog-Attribute dann als Claims?
3. Falls nur SAML: Wird ein Signaturzertifikat ohne FQDN im CN (von Zitadel erzeugt) und mit RSA 4096 akzeptiert (2.3)?
4. Genügt ein Website-Zertifikat von Let's Encrypt?
5. Anforderungskatalog für Dienstleistungsanbieter und Föderationsvertrag (Ablauf, Fristen, Kosten).
6. Attribute (Datensparsamkeit): `EdulogPersonTechID`, `EdulogPersonRole`, `o`, `EdulogPersonCanton`, `givenName`, `sn`,
   `mail`, `preferredLanguage`; `EdulogPersonLevel` und `EdulogPersonCycle` nur bei Bedarf eines Moduls.

### 4.2 Abbruch und Plan B

Der PoC gilt als **nicht bestanden**, wenn eines davon eintritt; dann wird Keycloak mit denselben Schritten geprüft:
- Edulog-Attribute lassen sich nicht zuverlässig auf Organisation und Rolle abbilden (P5);
- Ereignisse für Konto-Änderung und -Löschung sind nicht zuverlässig oder nicht signiert erhältlich (P6);
- Wiederherstellung gelingt nicht ohne Handarbeit an der Datenbank (P7);
- die Lizenzauslegung verlangt die Offenlegung eigener Teile (P9).

Fehlt nur DPoP (P8), ist das **kein** Abbruchgrund; Entscheid im Prüfauftrag #16.

### 4.3 Ergebnisse

Durchgang 1 am 13.11.2026 in der Cloud-Umgebung von Claude (Docker, Zitadel v4.20.3, PostgreSQL 17), Werkzeuge in
[`poc/ident-zitadel/`](../poc/ident-zitadel/README.md). Ein OIDC-Client simuliert das Glossary; die Anbindung im
Glossary selbst (#185–#187) folgt.

| # | Datum | Ergebnis | Bemerkung |
|---|---|---|---|
| P1 | 13.11.2026 | **bestanden** (bis auf Admin-MFA) | Compose mit fixierter v4.20.3 und PostgreSQL (je ~80 MB RAM, Image 237 MB); Masterkey aus Datei. **Login V2** (Container `zitadel-login` v4.20.3) läuft hinter einem Proxy unter **derselben Adresse** wie die API – getrennte Ports scheitern bei SAML (Zitadel nennt Edulog sonst die Adresse des Login-Containers). Login V2 braucht ein Dienstkonto mit `IAM_LOGIN_CLIENT` (Token als Geheimnis) und sollte `ZITADEL_SESSION_COOKIE_SECRET` erhalten. **EduKSX-Gestaltung** nur über Einstellungen (`branding.py`): Farben, Logo, Hell/Dunkel, eigene Texte, keine Selbstregistrierung. Offen: Admin mit MFA |
| P2 | 13.11.2026 | **bestanden** | zwei Organisationen (Schule, Schulgemeinde), Projekte `glossary` (Rollen reader/editor/admin) und `platform` (Super-Admin), Projekt-Grants an die Organisationen, vertraulicher Web-Client (Code + PKCE), Dienstkonto für S2 – alles per API (`setup.py`) |
| P3 | 13.11.2026 | **bestanden** (mit Test-Client) | Anmelden mit Code + PKCE; ID-/Access-Token als JWT, Prüfung in PHP ohne Zusatzpaket (`verify.php`: Signatur über JWKS, iss, aud, exp; verändertes Token abgelehnt). RP-initiiertes Abmelden und **Back-Channel-Logout** mit passender `sid`. Client Credentials für das Dienstkonto. Befund: Token-Laufzeit ab Werk 12 h → auf 15 Min. gesetzt (API C1) |
| P4 | 13.11.2026 | **bestanden** (Stub) | Actions v2 `preuserinfo`/`preaccesstoken` rufen die Brücke (`bridge.php`), die `eduksx_orgs` und `eduksx_roles` setzt; ID-Token besteht `oidc-claims.schema.json` bis auf `iss` mit http (nur lokal). Befund: Mit `interruptOnError` hängt jede Anmeldung an der Brücke → Brücke hochverfügbar betreiben oder Ausfallverhalten festlegen |
| P5 | 13.11.2026 | **mit Ersatz bestanden** | Edulog-Ersatz (SAML, Testkonten im Format des Leitfadens 1.2.1): signierte Anfrage, Binding **HTTP-Redirect** (POST scheiterte mit Login V1), NameID persistent = `EdulogPersonTechID` als externe Kennung; Abbildung über eine Zitadel-Action (`edulog-mapping.js`): Profil, Sprache (`fr-CH` → `fr`), Mehrfachwerte in beiden Formen (`##`), Metadaten `edulog_roles`/`edulog_orgs`; **kein Konto** für `pupil` und leere Rolle; ohne bestätigte Rolle kein Zugang (I7), nach Bestätigung Anmeldung mit `eduksx_roles`. Echter Anschluss offen (4.1a). Befunde siehe I14. **Mit Login V2:** Abbildung durch die Brücke über Actions v2 (Antwort von `RetrieveIdentityProviderIntent`, `bridge_intent.php`) statt Zitadel-JavaScript – bestehende und neue Konten, Lernende abgewiesen (I4 erfüllt). Fehlende Rollenbestätigung meldete Login V2 nur als «Unknown error occurred» → gelöst nach I14: Rollenprüfung in Zitadel aus (`projectRoleCheck`), Anmeldung gelingt mit leerem `eduksx_roles`, das Modul zeigt «Zugang wartet auf Bestätigung» (Baustein für `eduksx/core`) |
| P6 | 13.11.2026 | **teilweise** | Ereignisse `user.human.added` und `user.removed` kommen signiert an; falsche Signatur und über 5 Min. alter Zeitstempel werden abgewiesen. Offen: Empfänger in Laravel und Umsetzung in S4/CloudEvent (`event.schema.json`) in der Brücke. Befund: Zitadel sperrt Ziele im privaten Netz ab Werk (`ZITADEL_HTTPCLIENT_DENYLIST`) – im PoC gelockert, im Betrieb so lassen |
| P7 | 13.11.2026 | **bestanden** | `pg_dumpall` in eine leere Umgebung zurückgespielt: Zitadel nach **8 s** bereit, Anmeldung ok, Signaturschlüssel unverändert (ausgestellte Tokens bleiben gültig). Mit falschem Masterkey startet Zitadel, stellt aber keine Tokens aus → I11 bestätigt |
| P8 | 13.11.2026 | **festgehalten** | `private_key_jwt` angeboten; **DPoP nicht** angeboten (Discovery); SCIM nur als Server (eingehend), kein ausgehendes Provisioning an Anwendungen gefunden → I8: Brücke sendet SCIM |
| P9 | 13.11.2026 | **angenommen** | Entscheid Projektverantwortliche:r: Auslegung I10 gilt als positiv (unveränderter Betrieb, eigene Teile über API; Module ohnehin AGPL, Plattform §9.7). Restrisiko akzeptiert – im schlimmsten Fall wird Zitadel ersetzt (Plan B Keycloak); deshalb sprechen Module Ident nur über Standards an. Schriftliche Anfrage an Zitadel optional |
| P10 | – | offen | nach dem echten Edulog-Anschluss (Integrationsumgebung) |

Weitere Befunde: Zwei-Faktor-Pflicht lässt sich je Organisation per Richtlinie setzen (API angenommen; Wirkung im
Durchgang nicht abschliessend geprüft). Back-Channel-Logout-Adressen auf `localhost` lehnt Zitadel ab der
Sperrliste ab (Schutz vor SSRF). Bisher kein Abbruchgrund nach 4.2.

## 5. Issues

| Issue | Inhalt | Status |
|---|---|---|
| #25 | Konzept und Drehbuch | `_3 Beta-Test` |
| #36 | Durchführung des PoC nach §4 | `_2 in Arbeit` |
| #16, #35 | Prüfauftrag DPoP/mTLS (I9); Entscheid nach P8 in #35 | Empfehlung im Beta-Test, #35 `triage` |
| #3 | Schemas S1, S4, S5, S6 | `_3 Beta-Test` |
| Glossary #185–#189 | Anmeldung, Rollen, Logout/Ereignisse, Client Credentials, Steckbrief | `triage` |
| EduKSX-Ident #2–#6 | Brücke 0.1: Datenmodell, Claims, Edulog-Abbildung, Ereignisse aus Zitadel | `_3 Beta-Test` |
| (Projektverantwortliche:r) | Testzugang Edulog bei der Geschäftsstelle anfragen | offen |

## 6. Quellen (Stand 13.11.2026)

- Zitadel: Lizenzwechsel auf AGPL-3.0 und nur noch PostgreSQL ab v3 – <https://zitadel.com/blog/zitadel-v3-announcement>,
  Lizenz-FAQ <https://help.zitadel.com/zitadel-licensing-faqs>, Auslegung zur API-Nutzung <https://zitadel.com/blog/apache-to-agpl>
- Zitadel Actions v2 und Signatur – <https://zitadel.com/docs/guides/integrate/actions/usage>,
  Umstieg von v1 <https://zitadel.com/docs/guides/integrate/actions/migrate-from-v1>
- Zitadel mit SAML-Anbieter und Attribut-Abbildung – <https://zitadel.com/docs/guides/integrate/identity-providers/mocksaml>
- Edulog: Sicherheitsanforderungen für IdP und SP 1.2 (5.2023); Leitfaden Hybrid-Infrastruktur AD/Azure AD für IdP 1.0
  (22.3.2021) – beide von Projektverantwortliche:r bereitgestellt; API-Referenz 1.4 (ELCA, 17.01.2022, von Projektverantwortliche:r bereitgestellt) – Föderieren für
  Identitätsanbieter, Integrations- und Produktionsumgebung; Leitfaden zu den Attributen für Identitätsanbieter, Version 1.2.1 (10.09.2020, von Projektverantwortliche:r
  bereitgestellt); Attribute für Dienstleistungsanbieter – <https://www.edulog.ch/sites/default/files/2021-07/Leitfaden_Attribute_Dienstleistungsanbieter_0.pdf>,
  Datenschutz <https://www.edulog.ch/de/was-ist-edulog/umgang-mit-daten-und-datenschutz>
- Keycloak (Plan B): Organisationen ab 26.0 <https://www.keycloak.org/2024/10/keycloak-2600-released.html>, DPoP ab 26.4
  unterstützt <https://www.keycloak.org/2025/10/dpop-support-26-4>

## 7. Verlauf

- 24.12.2026: UT12, Nachtrag (beschlossen per Kachel «Zuweisung genügt», #427): Für die Anmeldung an der Registry der aufnehmenden Schule genügt die befristete Zuweisung im Übertritt, ohne Zugehörigkeit.
- 24.12.2026: UT8, Nachtrag (beschlossen per Kachel, #432): Wiederöffnen einer abgeschlossenen Einschulung gilt nur für Korrekturen in der Registry; in Ident bleibt der Übertritt abgeschlossen.
- 24.12.2026: IA11 und IA12 (beschlossen per Kachel, #427, #430): Schemas der Meldung zum Übertritt und der Übergabe lokal geführter Rollen; eigener Geltungsbereich `transition_case` für Fall C (UT7).
- 24.12.2026: I19 (Kacheln, #409): Die Registry führt den Übertritt, Ident nur die Zuweisungen; Regeln UT1 bis UT13 (§3d), geprüft durch den `privacy-reviewer` («mit Auflagen», eingearbeitet).
- 23.12.2026: IA10 (Kachel, #359): `GET /api/v1/access/state` liefert auf Wunsch den freigegebenen Stand der Rechte (`released`), `configuration_version` ändert sich mit jeder Freigabe.
- 23.12.2026: GS3 präzisiert und GS12 neu (#335, #343): Nach der Erprobung auf test gibt es mit der Anmeldeseite ab Werk keinen Weg, der GS3 einhält; die Gestaltung je Schule bleibt ausgeschaltet, bis einer entschieden und erprobt ist.
- 23.12.2026: EL-O1 entschieden (Kachel): Eine Einladung wird mit der Annahme sofort wirksam, wenn die bestätigte Adresse übereinstimmt, nur für `member` (EL6).
- 23.12.2026: I17 und I18 beschlossen (Kacheln, #345, #242; geprüft durch den `privacy-reviewer`, «mit Auflagen», eingearbeitet): Portal der Schule in Etappen, Einladungen, Konten aus Entra ID und Google über Abgleich, Einladung oder Anfrage (§3b, §3c).
- 23.12.2026: I16 (Kachel, #343): Name, Logo und Farben je Schule auf der Anmeldeseite, Regeln GS1 bis GS11 (§3a), geprüft durch den `privacy-reviewer` («mit Auflagen», eingearbeitet); Erprobung auf test offen.
- 18.12.2026: I15 – Konten in Ident sofort endgültig löschen, Schutz über das Löschregister (EduKSX-Ident #81, #84).
- 13.11.2026: Login V2 mit EduKSX-Gestaltung; Rollenprüfung aus Zitadel in die Module verlegt (leeres `eduksx_roles` = wartet auf Bestätigung).
- 13.11.2026: Konzeptabschluss – alle Entscheide ausser den vom PoC abhängigen beschlossen; eingefroren mit 0.3.0.
- 13.11.2026: I12 und I14 beschlossen; weiter mit Gestaltung Login V2 und Brücke als Laravel-App.
- 13.11.2026: Login V2 hinter gemeinsamem Proxy getestet: Passwort und Edulog-Ersatz, Abbildung über die Brücke (Actions v2); P1 bestanden.
- 13.11.2026: P5 mit Edulog-Ersatz bestanden; I14 (Konten im Plattform-Bereich, Zugehörigkeit in der Brücke) empfohlen.
- 13.11.2026: Sicherheitsanforderungen Edulog 1.2 mit Zitadel abgeglichen (2.3): Signaturzertifikat und Metadaten weichen ab; I13 (OIDC bevorzugt) empfohlen.
- 13.11.2026: Edulog-API-Referenz 1.4 ausgewertet: Integrationsumgebung für dev; I12 (Ident nicht als Identitätsanbieter) empfohlen.
- 13.11.2026: Edulog-Formate nach dem Leitfaden für Identitätsanbieter 1.2.1 ergänzt (2.1).
- 13.11.2026: Edulog vorbereiten, auf dev testen, produktiv erst nach Go (Schalter je Umgebung).
- 13.11.2026: P9 als positiv angenommen, I10 beschlossen (Restrisiko akzeptiert, Rückfall: Komponente ersetzen).
- 13.11.2026: PoC Durchgang 1 (Cloud-Umgebung): P2, P3, P4, P7 bestanden, P1 und P6 teilweise, P8 festgehalten; offen P5, P9, P10 (#36).
- 13.11.2026: Als Drehbuch abgenommen; I2–I11 bleiben empfohlen, Durchführung in #36.
- 13.11.2026: Konzept und PoC-Drehbuch angelegt (Recherche Zitadel, Edulog, Keycloak).
