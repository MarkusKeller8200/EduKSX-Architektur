# Konzept: EduKSX-Plattform – Architektur, Schnittstellen, Betrieb

Stand: 13.11.2026 · Status: **BESCHLOSSEN, eingefroren mit 0.3.0** (Änderungen nur über `konzept-anpassung`,
siehe README) – abgenommen am 13.11.2026 (#2, #4) mit Release 0.1.0; die Entscheide in §9
sind seit 13.11.2026 alle getroffen (9.1 vorbehaltlich PoC #36). Grundlage: Gespräche zum EduKSX-Glossary (Organisationen, Einbindung, Updates).
Umsetzungsstand: [PROJEKTSTAND.md](PROJEKTSTAND.md) (Core, Ident-Brücke und Glossary laufen); Mengen und Preise sind Schätzungen.

## 1. Zweck

Mehrere Anwendungen für Schulen, Schulgemeinden und Gemeinden – heute das **Glossary**, später z. B.
**Rechtssammlung**, **Intranet**, **Stundenplan** – teilen Anmeldung, Konten, Organisationen, Gestaltung und Betrieb.
Dieses Papier legt fest:

- die **Bausteine** der Plattform und ihre Aufgaben,
- die **Schnittstellen** zwischen ihnen (verbindlich für alle Module),
- die **Anforderungen** an jeden weiteren Dienst,
- **Infrastruktur, Updates und Skalierung** in Stufen.

## 2. Begriffe

| Begriff | Bedeutung |
| --- | --- |
| Plattform | Gesamtheit aus Ident, Modulen, gemeinsamem Unterbau und Leitstand |
| Modul | eigenständige Anwendung mit eigenem Repository, Image und eigener Version (Glossary, Rechtssammlung …) |
| Organisation (Mandant) | Schule, Schulgemeinde, Gemeinde oder Team; Kunde der Plattform |
| Zentraler Dienst | eine Instanz für alle Organisationen; Trennung logisch über die Organisation |
| Isolierte Instanz | eigene Instanz je Organisation mit eigener Datenbank, Dateien, Sicherungen und Schlüsseln |
| Leitstand | interne Steuerung: Kunden, Module je Kunde, Versionen, Updates, Zustand |

## 3. Übersicht

```text
                  ┌──────────────────────────────────────────────┐
                  │ EduKSX-Ident  ident.eduksx.ch                │
                  │ Login · MFA · Konten · Organisationen ·      │
                  │ Rollen je Modul · Brücken (Edulog, Entra) ·  │
                  │ OIDC/OAuth2 · SCIM · Ereignisse              │
                  └──────────────────────┬───────────────────────┘
                                         │ S1 Anmeldung · S2 Dienst-Token · S3 Konten · S4 Ereignisse
      ┌──────────────────────────────────┼─────────────────────────────────────┐
┌─────┴──────────────┐  ┌────────────────┴───┐                 ┌───────────────┴──────────────┐
│ Glossary (zentral) │  │ Rechtssammlung     │                 │ Intranet, Stundenplan …      │
│ öffentlich lesbar  │  │ (zentral, öffentl.)│                 │ isolierte Instanz je Kunde   │
└─────────┬──────────┘  └─────────┬──────────┘                 └───────────────┬──────────────┘
          └──── gemeinsamer Unterbau «eduksx/core» (Paket, kein Dienst) ────────┘
                                         │ S5 Steckbrief/Zustand · S6 Heartbeat/Aufträge
                  ┌──────────────────────┴───────────────────────┐
                  │ Leitstand (intern): Kunden, Module, Versionen,│
                  │ Update-Ringe, Wartungsfenster, Zustand        │
                  └──────────────────────────────────────────────┘
```

## 4. Bausteine

### 4.1 EduKSX-Ident

- **Aufgabe:** einzige Stelle für Anmeldung, zweiten Faktor, Konten, Organisationen, Mitgliedschaften und Rollen je
  Modul; Einladungen und Freigaben in einem eigenen Portal im EduKSX-Design.
- **Nicht selbst schreiben:** Basis ist ein bewährter Identity-Provider – **Zitadel** (Entscheid 13.11.2026, vorbehaltlich
  Proof of Concept #25; Plan B: Keycloak). Darum ein dünnes Portal. Module sprechen Ident nur über Standards an (OIDC,
  SCIM, signierte Webhooks), nie über Zitadel-Eigenheiten, damit ein Wechsel machbar bleibt.
- **Brücken:** Edulog, Microsoft Entra ID, Google Workspace als vorgeschaltete Anmeldedienste; MFA zentral.
- **Datenminimierung:** Ident hält Identität (Name, E-Mail, Mitgliedschaften, Rollen), nie Inhalte der Module.
- **Trennung bei strengen Kunden:** eigener Bereich (Realm/Instanz) je Kunde oder direkte Anbindung an das Entra der
  Gemeinde. Für Module unsichtbar – sie sprechen nur OIDC.

### 4.2 Module

| Betriebsart | Beispiele | Instanzen | Datenbank | Öffentlich |
| --- | --- | --- | --- | --- |
| zentral | Glossary, Rechtssammlung | eine für alle | PostgreSQL | Lesen ohne Login |
| isoliert | Intranet, Stundenplan, Registry | je Kunde | SQLite (klein) bzw. PostgreSQL | nie |

Gleicher Quellcode und gleiches Image für alle Kunden; Unterschiede nur über Konfiguration und Einstellungen.

**Fremdsysteme und Stammdaten (BESCHLOSSEN 18.12.2026, #134, #135):**

- Ein Modul spricht Fremdsysteme mit Personendaten nur über EduKSX-Connectors an. Erlaubt bleiben Aufrufe ohne
  Personendaten (z. B. der KI-Aufruf im Glossary) und befristete Webhooks direkt ans Modul, mit geprüfter Signatur
  und festem Enddatum. Status: Im Test.
- Ein eigenständiges Modul darf Stammdaten befristet selbst führen, bis `connect` produktiv ist. Jede dieser Tabellen
  trägt `platform_id` (DB E3) für den späteren Wechsel und hat Zweck und Frist (DB B9); beim Wechsel zu `connect`
  wird die eigene Kopie gelöscht. Status: Im Test.

**Ausnahme `ai` (BESCHLOSSEN 24.12.2026, Kachel, EduKSX-AI AI5; nachgeführt mit #421):** EduKSX-AI spricht Schweizer
KI-Anbieter über ein eigenes Gateway an statt über EduKSX-Connectors (#134), weil Antworten laufend übertragen werden und
die Schutzstufe je Anfrage geprüft wird. Bedingungen: nur Anbieter in der Schweiz mit Vertrag zur Auftragsbearbeitung
und bestandener Datenschutzprüfung, die auch Eigentümer, Unterauftragnehmer, Zugriff aus dem
Ausland und das Verbot des Trainings mit den Daten umfasst; Personendaten erst danach; «besonders schützenswert» nur auf dem internen Server.
Eintrag im Ausnahmeregister (KONZEPT-API-GUIDELINE D8). Kein anderes Modul leitet daraus etwas ab. Status: In Arbeit.

**`time`: Standort, Hinweise und Karte (#424):**

- **Standort (BESCHLOSSEN 24.12.2026, Chat; EduKSX-Time TIM-NF-04, TIM-F-19):** Der Standort wird zuerst nur auf dem Handy
  ausgewertet; eine native App folgt später (EduKSX-Time #29). Freiwillig und abschaltbar, keine Koordinaten auf dem
  Server, keine Überwachung. Status: Im Test.
- **Klarstellung dazu (BESCHLOSSEN 28.12.2026, Kachel):** Auch Ankunft und Verlassen gehen nicht als solche an den Server. Startet die
  App die Zeit auf Wunsch selbst, entspricht die Buchung ungefähr der Ankunft; das steht vor dem Einschalten, und die
  Buchung nennt den Auslöser nicht. Stempeln geht immer auch ohne Standort. Status: BESCHLOSSEN 28.12.2026 (Kachel, #424); Umsetzung Offen.
- **Web Push (in EduKSX-Time beschlossen am 24.12.2026, TIM-F-18; Beurteilung hier: BESCHLOSSEN 28.12.2026, Kachel, #424):** zulässig für Mittagshinweise, nur wenn die Person sie einschaltet, mit neutralem
  Text ohne Namen und Zeiten. Der Inhalt ist verschlüsselt; Apple, Google und Mozilla erfahren trotzdem Adresse des
  Geräts und Zeitpunkt, und das Eintreffen lässt auf Arbeit schliessen. Das steht vor dem Einschalten auf der Seite. Die
  Adresse wird beim Ausschalten, beim Trennen des Geräts und beim Austritt gelöscht. **Ausnahme vom
  Datenort Schweiz (Kachel 02.01.2027, #544):** nur für Mitarbeitende, nie für Lernende, freiwillig und jederzeit abschaltbar, ohne Nachteil für
  Personen, die verzichten. Die Folgenabschätzung von EduKSX-Time nennt die Bekanntgabe ins Ausland und
  belegt vor dem Echtbetrieb den angemessenen Schutz oder die vertraglichen Vorkehrungen nach § 19 IDG; ob die Freiwilligkeit dafür
  genügt, ist **ZU PRÜFEN** (Auslöser: Einschalten mit echten Daten). «Ohne Inhalt» heisst: fester neutraler Text ohne Namen, Zeiten und Bezug zur Person. Status: BESCHLOSSEN 28.12.2026 (Kachel, #424); Umsetzung Offen.
- **Karte von swisstopo (in EduKSX-Time beschlossen am 24.12.2026, TIM-F-19; Beurteilung hier: BESCHLOSSEN 28.12.2026, Kachel, #424):** zulässig
  beim Erfassen von Orten der Schule, nie von Wohnadressen, nur für die Schulverwaltung
  und erst nach einem Klick. Übertragen werden IP-Adresse und Kartenausschnitt, nie eine Person oder ihr Standort. Ohne
  Karte lässt sich der Ort als Koordinate erfassen. Status: BESCHLOSSEN 28.12.2026 (Kachel, #424); Umsetzung Offen.
  **Anzeigen (BESCHLOSSEN 02.01.2027, drei Kacheln, #548):** Die Karte darf auch Orte der Schule anzeigen, nie Wohnadressen, und lädt erst
  nach einem Klick. Laden dürfen sie alle, die die Seite sehen dürfen, auch Erziehungsberechtigte und Lernende. Vor dem Klick steht, welcher
  Dienst lädt und was er erhält (IP-Adresse und Kartenausschnitt). Ohne Karte bleibt eine Liste mit denselben Angaben nutzbar. EduKSX-Codex
  stellt mit der Übernahme des gemeinsamen Bausteins um (EduKSX-UI #500); vor dem Einsatz mit echten Daten. Die Karte wird
  ohne Referrer und ohne Cookies geladen, und der Ausschnitt richtet sich nach dem Standort der Schule, nie nach der angemeldeten Person. Umsetzung in den
  Modulen: Offen (Auslöser: Übernahme des Bausteins).
- **`Permissions-Policy` (BESCHLOSSEN 28.12.2026, Kachel):** `eduksx/core` sperrt den Standort weiterhin in allen Modulen. Neu
  gibt es eine Einstellung im Core, mit der ein Modul `geolocation` für einzelne benannte Seiten auf die eigene Herkunft
  (`self`) öffnet; nie für alle Seiten, nie für fremde Herkunft, und die Systemprüfung zeigt es an. Module
  überschreiben die Kopfzeile nicht selbst. Status: BESCHLOSSEN 28.12.2026 (Kachel, #424); Umsetzung 🟢 Erledigt (EduKSX-Core #562, 0.15.0).

**Öffentlicher Service der Connectors (BESCHLOSSEN 23.12.2026, #419):** Neben dem Connector-Server im internen Netz gibt es
einen getrennten, öffentlichen Service unter `connectors.eduksx.ch`. Eine Person meldet sich dort mit ihrem eigenen
Konto am Fremdsystem an und erhält ein Sitzungstoken. Einzelheiten: EduKSX-Connectors,
`docs/KONZEPT-OEFFENTLICHER-SERVICE.md` (#317).

- Der Service speichert nichts. Zugang, Token und kurze Zwischenspeicher liegen nur im Arbeitsspeicher der Sitzung;
  sein Container kennt keine Zugangsdaten des Connector-Servers. Status: Im Test.
- Zugelassen sind nur freigegebene Schulen; ohne Freigabe ist keine Anmeldung an Systemen mit Personendaten möglich.
  Status: Im Test.
- Bis zur Folgenabschätzung (DB B10, EduKSX-Connectors #301) sind nur Systeme ohne Personendaten öffentlich (SBB,
  Schulferien, GeoAdmin, Glossary). Status: Offen (EduKSX-Connectors #301).
- Module nutzen weiterhin den internen Connector-Server, nie den öffentlichen Service. Er ersetzt weder Ident noch
  `connect` (bestätigt 23.12.2026). Status: Erledigt.

**Interner Connector-Server: Anmeldung pro Person (BESCHLOSSEN 28.12.2026, #483; Umsetzung EduKSX-Connectors #385):** Der
interne Connector-Server kennt zwei Zugänge. Anlass ist EduKSX-Registry, die Daten aus CMI mit den Rechten der angemeldeten
Person liest (EduKSX-Connectors #383).

| Zugang | Rechte im Fremdsystem | Wofür | Status |
| --- | --- | --- | --- |
| Technisches Konto (wie bisher) | jene des technischen Kontos | Abläufe ohne Person, z. B. geplante Importe | Erledigt 🟢 |
| Sitzung einer Person (neu) | jene der angemeldeten Person | Lesen auf Veranlassung dieser Person | Offen (EduKSX-Connectors #383) |

- **CP1 Nur intern:** Die Sitzung wird nur im internen Netz angeboten und nur angemeldeten Modulen. Die Regel «nie den
  öffentlichen Service» bleibt; Code darf geteilt werden, Instanz und Zugangsdaten nicht. Status: Offen (CP1 bis CP5: EduKSX-Connectors #383).
- **CP2 Passwort:** Es dient nur der Anmeldung am Fremdsystem, geht verschlüsselt durch und wird weder gespeichert noch
  protokolliert, auch nicht im Modul. Die Eingabe steht nur auf einer festen Seite nach der Anmeldung im Modul, nennt das
  Fremdsystem und wird nie per Mail verlinkt. Bietet das Fremdsystem eine delegierte Anmeldung, geht diese vor. Ein
  zweiter Faktor wird nie umgangen. Status: Offen.
- **CP3 Sitzung:** Sie liegt nur im Arbeitsspeicher, gehört zu genau einer Person in genau einem Modul und einer
  Organisation, läuft ab und endet mit dem Abmelden. Ein Neustart, das Ende der Sitzung im
  Modul und die Sperre des Kontos beenden sie. Leerlauf höchstens 30 Minuten, absolut nie länger als die Sitzung im Modul. Status: Offen.
- **CP4 Kein Wechsel des Zugangs:** Fehlt der Person ein Recht oder ist die Sitzung abgelaufen, bricht der Abruf ab. Er
  weicht nie auf das technische Konto aus. Status: Offen.
- **CP5 Protokoll:** Festgehalten werden Zeitpunkt, Modul, Fremdsystem, Art des Abrufs und die pseudonyme Kennung der
  Person, nie Passwort, Sitzungsschlüssel oder gelesene Inhalte. Zweck sind nur Sicherheit und Nachweis, keine
  Leistungskontrolle. Die Einträge gelten als Protokollart «Zugriff» ([KONZEPT-PROTOKOLLIERUNG](KONZEPT-PROTOKOLLIERUNG.md) §3):
  90 Tage, Einsicht nur Betrieb (beschlossen 01.01.2027, Kachel, #523; Frist bestätigt 02.01.2027, #22, Frage 2). Status: Offen.
- **CP6 Pflichten des Moduls beim Speichern:** Sobald ein Modul gelesene Daten speichert, gelten die Rechte des Fremdsystems
  dafür nicht mehr. Das Modul braucht darum eigene Rechte je Feldgruppe (KONZEPT-ROLLEN §5), Zweck und Löschfrist je
  Tabelle (DB B9) und übernimmt nur die nötigen Felder. Besonders schützenswerte Angaben sind ab Werk nicht dabei; sie
  brauchen eine ausdrückliche Wahl, ein eigenes Recht und die Folgenabschätzung des Moduls (DB B10). Status: Offen (EduKSX-Registry #1058).

- **CP7 Ab Werk aus:** Mit echten Personendaten wird die Sitzung einer Person je Schule und Fremdsystem erst eingeschaltet,
  wenn Rechtsgrundlage, Nutzungsbedingungen bzw. Vertrag und die Folgenabschätzungen von Connectors und Modul vorliegen.
  Ob eine Vorabkontrolle nötig ist, klärt die Schule mit der Folgenabschätzung (#22, Frage 12). Status: Offen, Auslöser: eine Schule will eine Sitzung einschalten; Abschluss vor echten Daten.

Entschieden am 28.12.2026 sind die zwei Zugänge, der Umgang mit dem Passwort, die Sitzung im Arbeitsspeicher mit Ablauf und die
Pflichten beim Speichern. Alles Weitere in CP1 bis CP7 ist Ausgestaltung (VORSCHLAG, mit dem Merge bestätigt). Ob die
Nutzungsbedingungen der Fremdsysteme die Anmeldung über einen Dienst zulassen, ist **ZU PRÜFEN**.

### 4.3 Gemeinsamer Unterbau «eduksx/core»

Composer- und npm-Paket, von jedem Modul eingebunden (Herkunft: heutiges Glossary). **Entscheid 13.11.2026:** Core ist
eine **Bibliothek, kein Dienst** und hat keine eigene Datenbank. Core bringt Migrationen für gemeinsame Standardtabellen
mit (lokale Personenreferenz mit `issuer`/`subject`/`platform_id`, Organisationen, Mitgliedschaften, `data_changes`,
Einstellungen); jedes Modul legt sie in seinem eigenen Schema an (DB-Standard E2, DB-E12). Umfang und Ablauf:
[KONZEPT-CORE.md](KONZEPT-CORE.md). Wird ein Modul ausgekoppelt,
nimmt es seinen Core-Teil als Code mit und läuft weiter. Die Stammdaten von Personen und Organisationen führt
**Ident** (4.1); Module halten nur, was sie brauchen. Gemeinsame Fachdaten über Personen (z. B. Klassen, Schülerinnen
und Schüler für Stundenplan und Lizenzen) wären ein eigenes Modul mit API, nicht Teil von Core. Modulschlüssel:
[REGISTER-MODULE.md](REGISTER-MODULE.md).

- Anmeldung als OIDC-Client, Abmelden, Rollen aus Ident plus feine Rechte im Modul, zweiter Faktor über `acr`
- Protokoll, Einstellungen, Gesundheit (`/up`, `/health`), Steckbrief, Metriken, strukturierte Protokolle
- Update-Dienst und Meldung an den Leitstand
- Oberfläche: Kopfzeile mit Modulwechsel, Design-System, Tabellen, Dialoge, Hilfe nach Rolle, Barrierefreiheit
- gemeinsame Regeln für CI, Releases, Dockerfile (my-github-blueprint)

### 4.4 Leitstand

Interne Anwendung (Modul `ops`): **Kunden und Kundeninstanzen** – Verträge, Module und Versionen je Kunde,
selbst gehostete Instanzen mit Heartbeat und Update-Ringen; später Abrechnung. Die Technik unserer eigenen Server
(Ausrollen, Container, Zustand, Sicherung) liegt in **MarKusSX-Operation** (Komodo, Lagekarte, §7.3a); ops liest dort
nur (BESCHLOSSEN 13.11.2026, [KONZEPT-LEITSTAND.md](KONZEPT-LEITSTAND.md)).

## 5. Schnittstellen (verbindlich)

Alle Schnittstellen sind versioniert (`v1`), mit JSON-Schema bzw. OpenAPI beschrieben und abwärtskompatibel;
Brüche nur in einer neuen Version mit Übergangszeit.

### S1 · Anmeldung (Ident → Module)

**Geändert 22.11.2026 (Gesamtprüfung W11):** Standard ist das **lokale Login** jedes Moduls; Ident, Entra ID und Google
sind **optional**. Ist ein föderierter Anbieter eingeschaltet und geprüft, ist das lokale Login für normale Konten
gesperrt (Notfallkonten bleiben). Regeln: [KONZEPT-ANMELDUNG.md](KONZEPT-ANMELDUNG.md). Was folgt, gilt für die Anmeldung
über Ident.

- **Verfahren:** OpenID Connect, Authorization Code mit PKCE; nur vertrauliche Clients (Server-seitig).
- **Scopes:** `openid profile email eduksx.org` (+ modulspezifisch, z. B. `glossary`).
- **Claims im ID-Token:**

  | Claim | Inhalt |
  | --- | --- |
  | `sub` | stabile, pseudonyme Kennung (nie die E-Mail) |
  | `email`, `email_verified` | Adresse und Bestätigung |
  | `given_name`, `family_name`, `name`, `locale` | Anzeige |
  | `acr`, `amr` | Stärke der Anmeldung; der Beleg steht in `amr` (z. B. `mfa`), `acr` liefert der Anmeldedienst nicht |
  | `eduksx_passkey_required` | Entscheid vom 22.12.2026 (#309): Ja oder Nein, ob das Modul für dieses Konto den Passkey-Beleg verlangt; nur im ID-Token ([KONZEPT-ANMELDUNG §3d](KONZEPT-ANMELDUNG.md) PM1 bis PM8) |
  | `eduksx_orgs` | Liste `{id, name, role}` mit höchstens einem Eintrag: die Organisation des Tokens (KONZEPT-ANMELDUNG OA7, entschieden 23.12.2026, #352; vorher Auswahlliste aller Organisationen). `role` (`admin`, `member`) ist reine Anzeige und gewährt keine Rechte (#195) |
  | `eduksx_roles` | Rollen je Modul, z. B. `{"glossary": ["moderator"]}`; mit dem Rollenkonzept im Core je Modul Einträge mit Geltungsbereich, Zuweisung und Herkunft, für genau eine Organisation je Token (Schema folgt mit Core #148, #195) |

- **Lebensdauer:** ID/Access-Token höchstens 5 Minuten (#195), Refresh nur serverseitig; Sitzung im Modul höchstens so lange wie
  in Ident.
- **Abmelden:** RP-initiated Logout und **Back-Channel-Logout** an alle Module.
- **Zweiter Faktor:** Module verlangen für privilegierte Rollen `acr=mfa`; fehlt er, Weiterleitung zu Ident mit
  `acr_values`. Nachtrag vom 22.12.2026: Zitadel liefert `acr` nicht; als Beleg gilt `amr`
  ([KONZEPT-ANMELDUNG §4](KONZEPT-ANMELDUNG.md), Tabelle «Belege je Anbieterart»; Umsetzung EduKSX-Core #402).
  Seit 21.12.2026 gilt zusätzlich die Passkey-Pflicht für Erwachsene: Das Modul setzt sie durch und prüft `amr`,
  Ident liefert das Merkmal «unter der Pflicht» ([KONZEPT-ANMELDUNG §3d](KONZEPT-ANMELDUNG.md) PP8, Entscheid vom
  22.12.2026, Weg A).
- **Rückfall:** je Modul zwei lokale Notfallkonten (Break-Glass), protokolliert ([Anmeldung](KONZEPT-ANMELDUNG.md) 2).
- **Ausnahme Selbst-Hosting** (BESCHLOSSEN 13.11.2026, #40): Beim Betrieb durch den Kunden gibt es kein Ident. Die
  Module melden selbst an – lokale Konten mit zweitem Faktor (TOTP/Passkey) – und binden optional Microsoft 365
  (Entra ID) oder Google per OIDC an; Edulog wird beim Selbst-Hosting nicht angeboten. Details:
  [KONZEPT-SELBSTHOSTING.md](KONZEPT-SELBSTHOSTING.md) (#40).

### S2 · Dienst zu Dienst

- **Standard (Entscheid 17.12.2026, #187): modul-eigene Dienst-Tokens.** Jedes Modul stellt Tokens für seine Abnehmer
  selbst aus (Servicekonto, `Bearer`, nur als Hash gespeichert), mit Scopes je Endpunkt (Schema
  `<modul>:<ressource>.<aktion>`, z. B. `glossary:terms.read`, `glossary:proposals.write`; siehe
  [API-Standard](KONZEPT-API-GUIDELINE.md) C2), erkennbarem Präfix, Ablaufdatum, Wechsel mit Überlappung und Sperre.
  Das gilt dauerhaft, weil Ident freiwillig ist. Umsetzung in `eduksx/core` (EduKSX-Core #163).
- **Zusatz mit Ident:** OAuth2 **Client Credentials**, JWT-Zugriffstoken, Prüfung über **JWKS**, `aud` = Ziel-Modul,
  dieselben Scopes. Ein Modul nimmt beide Arten an, sobald es an Ident angeschlossen ist. Form des Tokens, zulässige
  Scopes und Befristung: KONZEPT-ROLLEN §8i (RO26, #330).

### S3 · Konten in isolierte Instanzen

- **Anlage beim ersten Login** (Just-in-Time); Sperren und Löschen über Ereignisse (S4). **SCIM 2.0** (Users, Groups) aus
  der Ident-Brücke erst, wenn eine isolierte Instanz vorab angelegte Konten braucht (Ident I8, BESCHLOSSEN 22.11.2026).
- Sperren/Löschen in Ident wird per SCIM bzw. Ereignis (S4) in der Instanz umgesetzt.
- Nur die für die Instanz freigegebenen Personen werden übertragen.
- **Umsetzungsplan (17.12.2026, #189):** Fälle von der ersten Anmeldung bis zur Löschung, Reihenfolge und Folge-Issues in
  [PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md) §1. SCIM bleibt zurückgestellt (I8).
- **Verpasste Löschung und Entzug (BESCHLOSSEN 18.12.2026, #245):** Das Modul gleicht seinen Bestand regelmässig mit
  Ident ab ([KONZEPT-BESTANDSABGLEICH.md](KONZEPT-BESTANDSABGLEICH.md)). Status: Core 🟢 Erledigt (EduKSX-Core #310, 0.9.0); Ident (#91, #92) Offen.

### S4 · Ereignisse (Ident → Module)

- **Webhooks**, signiert (HMAC-SHA256 über Zeitstempel + Inhalt, Kopfzeile `EduKSX-Signature`), Format
  **CloudEvents 1.0** JSON, Zustellung mit Wiederholung und Ausgangswarteschlange.
- Arten (mit Modulschlüssel nach API B7): `ident.user.updated`, `ident.user.disabled`, `ident.user.deleted`,
  `ident.organization.created`, `ident.organization.updated`, `ident.organization.deleted`, `ident.membership.added`,
  `ident.membership.removed`, `ident.role.changed`. Ereignisse anderer Module: [API-Standard](KONZEPT-API-GUIDELINE.md) B7.
- Daten nur als IDs: `ident.user.*` mit `user_id` und `subject`, `ident.membership.*` und `ident.role.changed` mit
  `user_id` und, sobald das Konto mit einer Anmeldung verknüpft ist, `subject` (`sub` aus dem ID-Token). Über Aussteller
  und `subject` ordnet das Modul die Person seinem Konto zu (Plan S3 K5, EduKSX-Ident #87, 18.12.2026). Ereignisse zu
  einer Person, die das Modul nicht kennt, verwirft es, ohne sie zu speichern (Zweckbindung, Auflage Datenschutz).
  Status: Im Test.
- Module verarbeiten idempotent (Ereignis-ID), weisen Ereignisse älter als 5 Minuten ab.
- **Sperren und Entzüge (Rollenkonzept im Core, E52, #213):** zusätzliche Art `ident.access.changed` mit fortlaufender
  Sicherheitsversion ([`spec/v2/event`](../spec/v2/event.schema.json)). Daneben holt der Core den Stand mindestens jede
  Minute bei Ident ab (`GET /api/v1/access/state`, [`spec/v2/access-state`](../spec/v2/access-state.schema.json)); die
  vollständige Herkunft einer Zuweisung liefert `GET /api/v1/access/assignments/{id}`
  ([`spec/v2/access-assignment`](../spec/v2/access-assignment.schema.json), E53). Auf Wunsch (`released=1`) liefert der
  Abgleich auch den freigegebenen Stand der Rechte je Modulrolle (KONZEPT-ROLLEN §8k, #359). Status: Im Test.
- Maschinenlesbar in [`spec/`](../spec/README.md) (#3). Signatur: `EduKSX-Signature: t=<Unix-Sekunden>,v1=<hex>`
  über `<t>.<Body>` (SP6). Arten mit Präfix und Feld `role` (S1) BESCHLOSSEN 13.11.2026 (SP4/SP5; vorher ohne Präfix
  bzw. «rolle»).

### S5 · Modul-Steckbrief und Zustand (Modul → Leitstand, Plattform)

- `GET /.well-known/eduksx-module.json`: Name, Version, API-Versionen, benötigte Scopes, Rechte des Moduls,
  Betriebsart, URLs für Zustand und Metriken; im Modus mit Ident freiwillig der Stand der Durchsetzung der
  Passkey-Pflicht (`auth.passkey_enforcement`; Entscheid vom 22.12.2026, #311,
  [KONZEPT-ANMELDUNG §3d](KONZEPT-ANMELDUNG.md) PD1 bis PD12).
- `GET /up` (Lebenszeichen, ohne Inhalt) und `GET /health` (JSON: Version, Datenbank, Migrationen, Warteschlange,
  Speicher, Ident erreichbar).
- `GET /metrics` (Prometheus-Textformat, nur mit Berechtigung); Protokolle, Metriken und Traces zusätzlich über
  **OpenTelemetry** (OTLP), wohin sie gehen, legt der Betrieb fest (§7.3a; Inhalt und Fristen: [KONZEPT-PROTOKOLLIERUNG.md](KONZEPT-PROTOKOLLIERUNG.md)).

### S6 · Leitstand ↔ Instanz (Update-Dienst)

- **Nur ausgehend** von der Instanz: `POST /api/v1/instances/{id}/heartbeat` alle 15 Minuten (Version, Zustand,
  Ergebnis des letzten Auftrags – keine Inhalte, keine Personendaten); `GET /api/v1/instances/{id}/jobs` holt
  Aufträge (Update auf Version X mit Digest, Wartungsfenster).
- Anmeldung der Instanz mit Instanz-Token von ops (selbst gehostet, ohne Ident) bzw. Client Credentials (bei uns);
  Aufträge signiert. Bei uns gehostete Instanzen aktualisiert Komodo (Operation); S6 gilt für selbst gehostete
  Instanzen mit deren Update-Dienst ([KONZEPT-SELBSTHOSTING.md](KONZEPT-SELBSTHOSTING.md)).
- Images nur signiert aus der offiziellen Registry; Update mit Sicherung, Prüfung, Rücksprung.
- **Umsetzungsplan (17.12.2026, #190):** drei Stufen, zuerst Zustand der Module in der Lagekarte des Betriebs, in
  [PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md) §2.

### S7 · Modulwechsel und Navigation

- `GET /api/v1/me/modules` in Ident: Module, auf die die Person Zugriff hat (Name, URL, Symbol) – Grundlage für die
  gemeinsame Kopfzeile in allen Modulen. Anfrage mit dem Access-Token der Person aus Zitadel (Entscheid 18.12.2026,
  Ident #64), Antwort nach `spec/v1/me-modules.schema.json`, Symbol aus `icon` im Steckbrief.
- **Umsetzungsplan (17.12.2026, #190):** zuerst Liste aus der Konfiguration, danach aus Ident, in
  [PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md) §3.

### S8 · Öffentliche Daten-APIs der Module

- Regeln für alle APIs: [API-Standard](KONZEPT-API-GUIDELINE.md).
- REST unter `/api/v1`, OpenAPI 3.1, ETag/304, Abruflimits, CORS nur lesend, Doku-Seite (Scalar) und Postman-Sammlung,
  Daten unter klarer Lizenz (Glossary: CC BY 4.0).
- Module verweisen aufeinander über Permalinks (z. B. Glossary `/g/{code}`) und die Einbindung
  (`<glossary-term>`), nicht über Datenbankzugriffe.

## 6. Anforderungen an jeden Dienst (Prüfliste)

### Betrieb

- [ ] Signiertes Docker-Image je Release (Registry, Tags `X.Y.Z`, `X.Y`, `latest`), SBOM
- [ ] Zustandslos: Sitzungen, Cache, Warteschlange in Redis bzw. Datenbank; Dateien in Object Storage
- [ ] Konfiguration nur über Umgebung und Einstellungen; Geheimnisse aus dem Geheimnisspeicher, nie im Image
- [ ] Getrennte Rollen web / worker / scheduler im selben Image
- [ ] `/up`, `/health`, `/metrics`, Steckbrief (S5); Protokolle als JSON auf stdout mit Anfrage-ID; OpenTelemetry (OTLP) für Protokolle, Metriken, Traces
- [ ] Migrationen vorwärts, automatisch, **abwärtskompatibel** (erweitern → umstellen → aufräumen über zwei Versionen)
- [ ] Sicherung vor Update, Wiederherstellung dokumentiert und getestet; Update-Dienst-tauglich (S6)
- [ ] Sauberes Herunterfahren (laufende Anfragen und Aufträge beenden)
- [ ] Qualitätsziele nach [KONZEPT-QUALITAET.md](KONZEPT-QUALITAET.md): p95 300 ms / 800 ms, lange Exporte als Auftrag;
      Verfügbarkeit je Dienstart; Histogramm der Antwortzeiten in `/metrics`

### Datenbank

- [ ] Datenbank, Migrationen und Modelle nach dem [DB-Standard](KONZEPT-DB-GUIDELINE.md): Grundregeln, Mandantentrennung und Datenklassen, Löschregister, Sicherung mit RPO/RTO, Mehrsprachigkeit, Schema je Modul und Plattform-IDs (zusammenlegbar), Auskunft/Export, Zweck je Tabelle

### Identität und Rechte

- [ ] Anmeldung nach [KONZEPT-ANMELDUNG.md](KONZEPT-ANMELDUNG.md) via `eduksx/core`: lokales Login als Standard, Ident/Entra/Google optional; bei aktivem Anbieter lokal nur Notfallkonten
- [ ] Rechte im Modul über Rechte, nicht Rollennamen; Rollen aus Ident abgebildet
- [ ] Zweiter Faktor für privilegierte Rechte (`acr`)
- [ ] Back-Channel-Logout und Ereignisse (S4) verarbeitet; Kontolöschung pseudonymisiert Inhalte nach Löschkonzept
- [ ] Dienst-zu-Dienst nur mit S2

### Mandanten und Datenschutz

- [ ] Zentral: jede Tabelle mit Kundendaten trägt die Organisations-ID; Zugriffe immer darauf eingeschränkt
- [ ] Isoliert: keine Daten verlassen die Instanz ausser Heartbeat (S6)
- [ ] Fremdsysteme mit Personendaten nur über EduKSX-Connectors (4.2, #134); selbst geführte Stammdaten tragen `platform_id` (#135)
- [ ] Klassifizierung je Modul nach den Stufen des Kantons Zürich (öffentlich / intern / vertraulich) nach
      [KONZEPT-DATENSCHUTZ-ZH.md](KONZEPT-DATENSCHUTZ-ZH.md) §2 und daraus Betriebsart
- [ ] Anbieter nach KONZEPT-DATENSCHUTZ-ZH §4; keine Personendaten über Cloudflare; Nachweis `docs/NACHWEIS-ISMS.md`
- [ ] Datenminimierung, Löschfristen, Export für Betroffene, Protokolle; Hosting in der Schweiz; IDG/DSG
- [ ] Datenschutzerklärung und Verzeichnis der Bearbeitungen je Modul

### Sicherheit

- [ ] OWASP ASVS Stufe 2; CSP, sichere Kopfzeilen, Abruflimits
- [ ] Abhängigkeiten geprüft (Dependabot aus dem Blueprint), CodeQL, Geheimnis-Scan
- [ ] Keine Inhalte als HTML aus fremden Quellen; Ausgaben escapen
- [ ] Sicherheitsmeldungen über private Meldestelle

### Oberfläche

- [ ] Design-System, Tokens, Themes und Kopfzeile mit Modulwechsel aus `@eduksx/ui` nach [KONZEPT-DESIGN.md](KONZEPT-DESIGN.md)
- [ ] WCAG 2.1 AA (eCH-0059), geprüft mit Kontrasttest und axe-core; de-CH, Schweizer Schreibweise
- [ ] Hilfe nach Rolle, keine internen Entscheidnummern in Anzeigetexten

### API

- [ ] S8: versioniert, OpenAPI, ETag, Abruflimits, Scalar, Swagger, Postman
- [ ] Schnittstellen nach dem [API-Standard](KONZEPT-API-GUIDELINE.md): Fehler als `problem+json`, Cursor, `If-Match`, Idempotenz, Scopes und Mandanten, OWASP-Abgleich, Linter

### Ablauf

- [ ] Stack und Mindestversionen nach [KONZEPT-STACK.md](KONZEPT-STACK.md) (Laravel, Inertia/React/TypeScript,
      Tailwind, `@eduksx/ui`); nur Versionen mit Fehlerkorrekturen; Prüfbefehl `composer ci:check`
- [ ] Repository mit my-github-blueprint: Issues mit Freigabe, Labels, Meilensteine, CHANGELOG, Konzepte als PR,
      Releases nur nach Freigabe

## 7. Infrastruktur

### 7.1 Stufen

| Stufe | Kunden | Infrastruktur | Betrieb |
| --- | --- | --- | --- |
| 0 – heute | Glossary (Ident-Brücke im Test) | dev auf Hostinger; test-01, prod-01 auf Infomaniak (§7.3a) | dev je Merge, test/prod über Komodo (Operation) |
| 1 – Start Ident | bis ~30 | 2–3 VPS (Zentral, Kunden), Object Storage | Compose + Update-Dienst, Leitstand |
| 2 – Wachstum | ~30–200+ | Kubernetes in der Schweiz, Knotengruppen «zentral» und «Kunden» (erst nach §9.5) | Werkzeuge erst bei Bedarf, siehe 7.4 |

**Stufe 1:** VPS «Zentral» (4 vCPU, 8–16 GB, mit SLA und Snapshots): Ident, zentrale Module, Leitstand,
PostgreSQL, Redis. VPS «Kunden» (je 4 vCPU, 8–16 GB): isolierte Instanzen; Kunden mit hohen Anforderungen eigener VPS.
Sicherungen in Object Storage und an einem zweiten Standort.

**Stufe 2:** Cluster mit Knotengruppen; je Kunde ein Namespace mit eigener Datenbank, Speicher und Netzwerkregeln;
physisch getrennt (eigene Knoten/VM) auf Wunsch; beim Kunden selbst mit Update-Dienst.

### 7.2 Container

| Container | Zweck | zentral | isoliert |
| --- | --- | --- | --- |
| web | Website, API | ≥ 2 Kopien | 1 |
| worker | Warteschlange | ≥ 1 | 1 |
| scheduler | geplante Aufgaben | 1 | 1 |
| Datenbank | PostgreSQL | gemeinsam (mit Ersatz) | je Kunde (oder SQLite) |
| Update-Dienst | Aufträge ausführen | – (Komodo, §7.3a) | Update-Dienst der Suite |

Schätzung: zentral 15–25 Container plus Datenbank, Redis, Ingress, Monitoring; 200 isolierte Instanzen ≈ 600–800
Container, ≈ 60–100 GB RAM, 4–8 Knoten mit 16–32 GB.

### 7.3 Standorte

Schweiz (z. B. Infomaniak), Hauptstandort und zweiter Standort für Sicherungen und Notfall; öffentliche Dienste hinter
CDN (z. B. Cloudflare); isolierte Instanzen wahlweise bei uns oder beim Kunden.

### 7.3a Betrieb: Quelle ist MarKusSX-Operation (BESCHLOSSEN 13.11.2026, #29, #30)

Wie die Plattform betrieben wird – Server, Werkzeuge, Zugang, Sicherung, Überwachung – legt das Repo
**MarKusSX-Operation** fest (`docs/KONZEPT-PLATTFORM.md` dort, Entscheide seit 10.11.2026). Diese Architektur
wiederholt die Werkzeuge nicht, sondern verweist darauf.

**Nachgeführt 17.12.2026 (#185):** Der frühere Auszug der Werkzeuge an dieser Stelle ist entfernt, weil er vom Stand in
Operation abwich. Hosting, Verwaltung, Zugang, Reverse Proxy, Geheimnisse, Protokolle und Alarme, Sicherung und
Provisionierung stehen nur noch in MarKusSX-Operation (`docs/KONZEPT-PLATTFORM.md` und `docs/PROJEKTSTAND.md` dort). Für das
Selbst-Hosting beim Kunden gilt [KONZEPT-SELBSTHOSTING.md](KONZEPT-SELBSTHOSTING.md).

**Widerspruch zum DB-Standard, an Operation übergeben (ZU PRÜFEN, MarKusSX-Operation #27):** DB-Standard C2 verlangt für PostgreSQL
Wiederherstellung auf einen Zeitpunkt (Base Backup + WAL) und RPO 1 Minute (zentral, Ident) bzw. 15 Minuten
(isoliert) sowie einen monatlichen Wiederherstellungstest. Operation sichert die Datenbanken heute per täglichem Dump
(RPO bis 24 Stunden) mit vierteljährlichem Test. Bis Operation das löst bzw. der DB-Standard angepasst wird, gelten
die RPO-Werte des DB-Standards für produktive Dienste mit Personendaten als nicht erfüllt.
**Entscheid 22.11.2026 (#74):** Die Werte bleiben; Operation nimmt Base Backup + WAL-Archivierung für PostgreSQL auf
(auch für Ident/Zitadel) und testet monatlich automatisch (DB C2, DB-E18). Umsetzung als Issue in Operation (#83).

Das Selbst-Hosting beim Kunden (#40) ist bewusst einfacher und braucht diese Betriebswerkzeuge nicht.

### 7.4 Automatisch aktualisieren

Hier stehen nur die **Anforderungen**; die Werkzeuge legt MarKusSX-Operation fest (7.3a), beim Selbst-Hosting die Suite.
Werkzeugnamen stehen nur in MarKusSX-Operation, auf das 7.3a verweist (Entscheid W3, 22.11.2026; nachgeführt 17.12.2026, #185).

| Was | Anforderung |
| --- | --- |
| Module | Release → signiertes Image mit Digest → Zielversion je Ring (wir → Pilot ~5 % → alle); Sicherung, Prüfung `/health`, Rücksprung; Stopp bei Fehlern; blau/grün, wo möglich |
| Abhängigkeiten der Module | automatische PR (Dependabot aus dem Blueprint), CI, nächstes Release |
| Image-Digests im Betrieb | automatisch nachgeführt als PR im Betriebs-Repo (Empfehlung an Operation: Dependabot mit `docker-compose`, gleich wie in den Modulen; beschlossen 01.01.2027 nach Erprobung, #515). Das Image steht dafür mit Tag und Digest direkt in der Compose-Datei; eine reine Variable wie `${DIENST_IMAGE}` führt Dependabot nicht nach |
| Betriebssystem | automatische Sicherheitsupdates |
| PostgreSQL | kleine Updates automatisch; Sicherung mit Wiederherstellung auf einen Zeitpunkt (DB C2) |
| Zertifikate | automatisch |
| Infrastruktur | als Code |

**Stufe 2 (später, nicht beschlossen):** Kandidaten sind GitOps (Argo CD oder Flux), ein PostgreSQL-Operator
(CloudNativePG) und cert-manager. Entschieden wird erst, wenn Stufe 2 nach §9.5 ansteht.

### 7.5 Vorkehrungen für Skalierung

1. Zustandslose Container (Redis, Object Storage)
2. PostgreSQL für alles Zentrale, mit Verbindungspool und Lesekopien
3. Arbeit getrennt (worker, scheduler)
4. Organisations-ID überall in zentralen Diensten
5. Abwärtskompatible Migrationen (Updates ohne Ausfall)
6. Grenzen je Kunde (Abrufe, Speicher, Konten)
7. Beobachtung von Anfang an (nach MarKusSX-Operation: VictoriaLogs, Uptime Kuma, Lagekarte)
8. Sicherungen mit regelmässigem Wiederherstellungstest
9. Geheimnisse zentral (1Password nach MarKusSX-Operation E16), keine handgepflegten `.env` je Instanz

## 8. Fahrplan

1. **Ident** (Produktwahl, Portal, Brücken) – Plattform-Rollen und Organisationen
2. **Glossary als erster Client** (vorbereitende Issues im Glossary, siehe unten)
3. **`eduksx/core`** aus dem Glossary herauslösen
4. **Rechtssammlung** als zweiter zentraler Dienst
5. **Leitstand und Update-Dienst**, dann **Intranet** als erste isolierte Instanz
6. Stufe 2 (Kubernetes), wenn der Aufwand mit einzelnen VPS spürbar wird

### Vorbereitende Arbeiten im EduKSX-Glossary (Issues, Status `triage`)

| Issue | Inhalt | Schnittstelle |
| --- | --- | --- |
| [#185](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/185) | Anmeldung über OpenID Connect | S1 |
| [#186](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/186) | Rollen und Organisation aus Ident | S1 |
| [#187](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/187) | Back-Channel-Logout und Ereignisse | S1, S4 |
| [#188](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/188) | OAuth2 Client Credentials zwischen Diensten | S2 |
| [#189](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/189) | Modul-Steckbrief und `/health` | S5 |
| [#190](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/190) | zustandslos mit Redis und Object Storage | 7.5 |
| [#191](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/191) | PostgreSQL unterstützen | 7.5 |
| [#192](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/192) | strukturierte Protokolle und Metriken | S5, 7.5 |
| [#193](https://github.com/MarkusKeller8200/EduKSX-Glossary/issues/193) | Bausteine für `eduksx/core` abgrenzen | 4.3 |

Dazu im Glossary bereits geplant: Selbst hosten und Updates (Konzept DEC-027, #174–#184).

## 9. Entscheide (früher offen)

1. ~~Identity-Provider: Keycloak oder Zitadel?~~ → **Zitadel**, BESCHLOSSEN 13.11.2026 vorbehaltlich Proof of Concept
   (#25). Gründe: Mandanten (Organisationen) eingebaut, Erweiterung über Webhooks in PHP statt Java, schlanker
   Betrieb, Änderungen als Ereignisse. Zu prüfen im PoC: Anbindung Edulog mit Attributen für Rollen, Umfang der
   Actions/Webhooks, Lizenz AGPL-3.0 (unveränderter Betrieb, Portal nur über API), Sicherung mit PostgreSQL.
   Fällt ein Punkt durch: Keycloak. Aufbau und Drehbuch des PoC: [KONZEPT-IDENT.md](KONZEPT-IDENT.md); Durchführung #36.
2. **Ident zentral, Trennung auf Wunsch** – BESCHLOSSEN 13.11.2026: eine Zitadel-Instanz für alle, Kunde = Organisation. Eine
   eigene Instanz (bzw. direkte Anbindung an das Entra des Kunden) nur für Kunden mit Daten «besonders
   schützenswert» oder auf vertraglichen Wunsch; für Module unsichtbar (4.1).
3. **Leitstand als eigene interne Anwendung** (Modul `ops`, nicht Teil von Ident) – BESCHLOSSEN 13.11.2026.
4. **Zuerst zentral mit Organisationen, isolierte Instanzen nur auf Wunsch** – BESCHLOSSEN 13.11.2026. Module der Betriebsart
   «isoliert» (Intranet, Stundenplan) bleiben isoliert (4.2); für alle übrigen ist «zentral» der Normalfall.
5. **Stufe 2 (Kubernetes) ab mehr als 30 isolierten Instanzen** – BESCHLOSSEN 13.11.2026; früher, wenn Updates und Betrieb mit
   einzelnen VPS mehr als etwa einen Arbeitstag pro Monat kosten.
6. **Domains: Unterdomain als Standard, eigene Domain optional** – BESCHLOSSEN 13.11.2026: `schule-x.intranet.eduksx.ch` für jede
   Instanz; eine eigene Domain des Kunden zusätzlich per CNAME, Zertifikat automatisch (7.4).
7. **Lizenzmodell: Bibliotheken MIT, Module AGPL-3.0** – BESCHLOSSEN 13.11.2026: gemeinsame Bibliotheken und Pakete (`eduksx/core`,
   später `@eduksx/ui`) unter MIT; Module (Glossary, Codex, Intranet, Stundenplan …) unter AGPL-3.0, damit Änderungen
   an gehosteten Modulen offen bleiben. Das Glossary wechselt von MIT zu AGPL-3.0 ab seiner nächsten Version; frühere
   Versionen bleiben MIT. Daten unter eigener Lizenz (Glossary: CC BY 4.0, S8).
