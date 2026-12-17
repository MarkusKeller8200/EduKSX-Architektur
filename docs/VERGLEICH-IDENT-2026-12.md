# Ident: Zitadel behalten, fertiger schlanker Dienst oder eigene Lösung

**Stand:** 17.12.2026 (#191). **Verbindlichkeit:** Entscheidungsgrundlage, noch kein Entscheid. Bis zum Entscheid gilt
[KONZEPT-IDENT.md](KONZEPT-IDENT.md) unverändert.

**Status je Punkt:** Offen, In Arbeit, Im Test, 🟢 Erledigt.

## 1. Ausgangslage

| Punkt | Befund | Status |
| --- | --- | --- |
| Zitadel im Betrieb | Zitadel läuft nur im PoC (`poc/ident-zitadel/`, v4, mit eigenem Login-Container und PostgreSQL). Auf test und prod gibt es keine Instanz, in MarKusSX-Operation kommt Zitadel nicht vor | 🟢 Erledigt |
| Brücke | EduKSX-Ident 0.1.0: rund 770 Zeilen PHP, drei Endpunkte für Zitadel (Claims, Edulog-Abbildung, Ereignisse), Tabellen für Organisationen, Konten, Zugehörigkeiten und Modulrollen | 🟢 Erledigt |
| PoC (#36) | Bestanden: Anmeldung, Organisationen, Claims, Wiederherstellung. Offen: Admin-MFA, echter Edulog-Anschluss. Festgestellt: kein DPoP, SCIM nur als Server, SAML-Zertifikat entspricht nicht der Vorgabe von Edulog, Claim-Abfrage blockiert bei Ausfall der Brücke jede Anmeldung | 🟢 Erledigt |
| Was Core schon kann | Lokale Anmeldung mit zweitem Faktor, Wiederherstellungscodes, Step-up, Sicherheitsprotokoll, Servicekonten mit Tokens. Das Rollenkonzept (Core, Version 1.6) ist beschlossen, aber noch nicht gebaut | 🟢 Erledigt |
| Entscheid 17.12.2026 | Ident wird hochgezogen; das Konzept mit Zitadel wird überprüft | 🟢 Erledigt |

## 2. Anforderungen

Quelle: KONZEPT-IDENT, KONZEPT-PLATTFORM 4.1 und S1–S4, KONZEPT-ANMELDUNG, Rollenkonzept im Core.

| Nr. | Anforderung | Gewicht |
| --- | --- | --- |
| A1 | OIDC-Anbieter für die Module (Code mit PKCE, vertrauliche Clients, Abmeldung über Back-Channel, kurze Token) | Muss |
| A2 | Anmeldung über Entra ID und Google (OIDC) | Muss |
| A3 | Anmeldung über Edulog: SAML 2.0, Ident ist einmal Dienstleistungsanbieter; Abbildung der Edulog-Attribute, Rollen nur als Vorschlag | Muss, Anschluss noch nicht gestellt |
| A4 | Zweiter Faktor zentral, `acr` für privilegierte Rollen; Passkeys | Muss |
| A5 | Eine Instanz für alle Kunden, Kunde = Organisation | Muss |
| A6 | Claims `eduksx_orgs` und `eduksx_roles` nach `spec/v2` (ein Token gilt für eine Organisation und ein Modul); Sperren wirken sofort, Rechteänderungen innert 5 Minuten | Muss |
| A7 | Ereignisse an die Module (S4, signiert) | Muss |
| A8 | Portal für die Admins einer Organisation | Muss, nicht gebaut |
| A9 | Verfügbarkeit 99,9 %, Datenverlust höchstens 1 Minute, Datenort Schweiz | Muss |
| A10 | Dienst-Tokens als JWT über JWKS (S2) | Kann |
| A11 | SCIM zu den Modulen (S3) | Kann |
| A12 | DPoP oder mTLS für Dienst-Tokens | Kann (Prüfauftrag) |
| A13 | Kein Ident beim Selbst-Hosting; Module bleiben ohne Ident lauffähig (lokale Anmeldung) | Muss |

## 3. Die drei Wege

### Weg A: Zitadel behalten

Zitadel übernimmt Anmeldung, zweiten Faktor, Föderation und Tokens. Die Brücke liefert Claims, bildet Edulog ab und
wandelt Ereignisse um.

- **Dafür:** A1, A2, A4, A5 sind fertig und im PoC bestanden. Protokolle und Schlüsselverwaltung verantwortet ein
  Hersteller, der davon lebt.
- **Dagegen:** Zwei Systeme mit zwei Datenbanken; Organisationen, Konten und Rollen liegen doppelt (Zitadel und Brücke)
  und müssen abgeglichen werden. Die Brücke muss hochverfügbar sein, weil ohne sie niemand ein Token erhält. A11 und A12
  fehlen und müssten in der Brücke nachgebaut werden. Für A3 braucht es eine Lösung für das SAML-Zertifikat. Lizenz
  AGPL-3.0 mit akzeptiertem Restrisiko (P9). Das Portal (A8) ist in jedem Fall selbst zu bauen.

### Weg B: fertiger schlanker Dienst

Geprüft wurde, ob ein kleinerer fertiger OIDC-Dienst Zitadel ersetzen kann.

| Dienst | Lizenz | A2 OIDC-Föderation | A3 SAML-Föderation | A5 Organisationen | Urteil |
| --- | --- | --- | --- | --- | --- |
| Pocket ID (in Operation für den Admin-Zugang im Einsatz) | BSD-2 | nein | nein | nein | nur Passkeys, kein Ersatz |
| Authelia | Apache-2.0 | nein | nein | nein | kein Ersatz |
| Kanidm | MPL-2.0 | nein | nein | nein | kein Ersatz |
| Rauthy | Apache-2.0 | ja | nein | nein | A3 und A5 fehlen |
| Dex | Apache-2.0 | ja | ja (Anbindung gilt als wenig gepflegt) | nein | keine eigene Kontenverwaltung, kein zweiter Faktor |
| Authentik | MIT mit kostenpflichtiger Stufe | ja | ja | eingeschränkt | nicht schlank (PostgreSQL, mehrere Dienste) |
| Keycloak (Plan B im Konzept) | Apache-2.0 | ja | ja | ja (ab 26) | vollständig, aber der schwerste Dienst |

- **Befund:** Die schlanken Dienste decken A3 und A5 nicht ab. Was A3 und A5 kann (Keycloak, Authentik), ist nicht
  schlank und bringt dieselbe Doppelführung wie Zitadel. Die Brücke bliebe nötig und würde grösser.
- Die Angaben zu Föderation und Organisationen stammen aus den Unterlagen der Hersteller und aus Vergleichen (Stand
  Dezember 2026) und sind vor einem Entscheid für Weg B am Dienst selbst zu prüfen. Status: Offen.

### Weg C: eigene Lösung auf Laravel

Ident wird selbst OIDC-Anbieter. Grundlage sind geprüfte Bibliotheken, keine eigene Kryptografie: OAuth2-Server der PHP
League (Laravel Passport) mit OIDC-Aufsatz für `id_token`, Discovery und JWKS; eine SAML-Bibliothek für Edulog; der
OIDC-Client aus Core (#162 im Core) für Entra ID und Google. Konten, Organisationen und Rollen liegen nur noch an einem
Ort.

- **Dafür:** Ein Stack, eine Datenbank, ein Betrieb wie bei jedem anderen Modul (Sicherung, `/health`, `/metrics`,
  Protokolle). Anmeldung, zweiter Faktor, Sicherheitsprotokoll und Servicekonten kommen aus Core und sind getestet. Das
  Rollenkonzept wird direkt ausgewertet, die Claim-Abfrage über das Netz entfällt und damit der Ausfallpunkt aus dem PoC.
  A10 bis A12 lassen sich bei Bedarf ergänzen, ohne auf einen Hersteller zu warten. Kein Lizenzrisiko.
- **Dagegen:** Die Sicherheitsverantwortung für einen Identitätsanbieter liegt ganz bei uns: Schlüsselwechsel, Sitzungen,
  Abmeldung über Back-Channel, Schutz vor Token-Diebstahl, Konformität zum Standard. Fehler treffen alle Module zugleich.
  Der OIDC-Aufsatz für Passport ist verbreitet, aber nicht zertifiziert. Es gibt keinen Hersteller, der Lücken meldet und
  schliesst.

## 4. Vergleich

| Kriterium | A Zitadel | B fertiger Dienst | C eigene Lösung |
| --- | --- | --- | --- |
| Muss-Anforderungen ohne Eigenbau | A1, A2, A4, A5 | je nach Dienst; schlanke Dienste nur A1 | A4, A5 (aus Core und Brücke) |
| Selbst zu bauen | Portal, Ereignisse, Abgleich, Edulog-Zertifikat, hochverfügbare Brücke | wie A, dazu was dem Dienst fehlt | OIDC-Anbieter, Föderation, Portal, Ereignisse |
| Aufwand bis zum ersten Modul (Schätzung, nicht gemessen) | mittel | mittel bis hoch | mittel bis hoch |
| Laufender Betrieb | zwei Systeme, Updates des Herstellers (zwei Hauptversionen in rund 18 Monaten) | zwei Systeme | ein System, Updates wie bei den Modulen |
| Sicherheitsverantwortung | geteilt mit dem Hersteller | geteilt mit dem Projekt | ganz bei uns |
| Datenhaltung | doppelt (Zitadel und Brücke) | doppelt | einmal |
| Passt zum Rollenkonzept (ein Token je Organisation und Modul) | über Claim-Abfrage | über Claim-Abfrage oder gar nicht | direkt |
| Datenschutz | Personendaten in zwei Systemen | Personendaten in zwei Systemen | Personendaten in einem System |

## 5. Empfehlung

**Weg C, mit Auflagen.** Begründung: Was Zitadel abnimmt (Anmeldung, zweiter Faktor, Organisationen), ist im Core und in
der Brücke grösstenteils schon vorhanden; was bei Zitadel fehlt oder klemmt (Claim-Abfrage als Ausfallpunkt, doppelte
Datenhaltung, SCIM, DPoP, Edulog-Zertifikat), müsste ohnehin selbst gelöst werden. Ein schlanker fertiger Dienst (Weg B)
erfüllt die Muss-Anforderungen nicht.

Das stärkste Argument dagegen ist die Sicherheitsverantwortung. Sie wird nur mit diesen Auflagen tragbar:

| Nr. | Auflage | Status |
| --- | --- | --- |
| C1 | Keine eigene Kryptografie und kein eigener Protokollkern: nur gepflegte Bibliotheken, Versionen fest | Offen |
| C2 | Konformitätstests der OpenID Foundation (Basic OP, Config OP) laufen im Endtest vor jeder Beta und jedem Release | Offen |
| C3 | Unabhängige Sicherheitsprüfung vor dem ersten Einsatz mit echten Konten | Offen |
| C4 | Schlüsselverwaltung beschrieben und geübt: Wechsel der Signaturschlüssel, Vorgehen bei Verlust | Offen |
| C5 | Module bleiben ohne Ident lauffähig (A13); die erste Stufe ist die Anmeldung über Entra ID direkt im Core (#162 im Core) | Offen |
| C6 | Der PoC mit Zitadel bleibt als Rückfallweg im Repo, bis C2 und C3 bestanden sind | Offen |
| C7 | Datenschutz: Verzeichnis und DSFA von Ident werden für die neue Lösung neu beurteilt, bevor echte Daten fliessen | Offen |

Wer die Sicherheitsverantwortung nicht selbst tragen will, wählt Weg A. Weg A ist der Weg mit dem kleinsten Risiko im
Protokollkern und dem grössten Aufwand im Betrieb.

## 6. Entscheid

| Punkt | Entscheid | Status |
| --- | --- | --- |
| Weg für Ident | noch offen, Entscheid durch Projektverantwortliche:r | Offen |

Nach dem Entscheid: KONZEPT-IDENT anpassen (I1, §2, §4), Folge-Issues in EduKSX-Ident und EduKSX-Core anlegen (`triage`),
die Pläne zu S3 (#189) sowie S6 und S7 (#190) darauf abstimmen.

## 7. Quellen

- Konzepte und PoC in diesem Repo; Stand der Brücke in EduKSX-Ident; Einsatz von Pocket ID in MarKusSX-Operation.
- Vergleiche fertiger Dienste (abgerufen 17.12.2026):
  <https://wetheflywheel.com/en/guides/authentik-alternatives-2026/>,
  <https://www.pistack.xyz/posts/2026-04-25-dex-vs-kanidm-vs-rauthy-self-hosted-oidc-sso-guide-2026/>.
- OIDC-Aufsatz für Laravel Passport: <https://packagist.org/packages/jeremy379/laravel-openid-connect> (Version 4.0.0
  vom 08.12.2026, Laravel 12 und 13, keine Zertifizierung angegeben).
