# Ident: Zitadel behalten, fertiger schlanker Dienst oder eigene Lösung

**Stand:** 17.12.2026 (#191). **Entscheid 17.12.2026:** Weg A, Zitadel behalten, mit den Auflagen Z1–Z6 (§5, §6).
[KONZEPT-IDENT.md](KONZEPT-IDENT.md) gilt weiter und nennt die Auflagen.

**Status je Punkt:** Offen, In Arbeit, Im Test, 🟢 Erledigt.

## 1. Ausgangslage

| Punkt | Befund | Status |
| --- | --- | --- |
| Zitadel im Betrieb | Zitadel läuft nur im PoC (`poc/ident-zitadel/`, v4, mit eigenem Login-Container und PostgreSQL). Auf test und prod gibt es keine Instanz, in MarKusSX-Operation kommt Zitadel nicht vor | 🟢 Erledigt |
| Brücke | EduKSX-Ident 0.1.0: rund 770 Zeilen PHP, drei Endpunkte für Zitadel (Claims, Edulog-Abbildung, Ereignisse), Tabellen für Organisationen, Konten, Zugehörigkeiten und Modulrollen | 🟢 Erledigt |
| PoC (#36) | Bestanden: Anmeldung, Organisationen, Claims, Abmeldung über Back-Channel, Wiederherstellung. Teilweise: Ereignisse (kommen signiert an, die Umwandlung nach S4 fehlt). Offen: Admin-MFA, echter Edulog-Anschluss. Nicht geprüft: Entra ID, Google, Passkeys. **Kein Abbruchkriterium des PoC ist eingetreten.** Festgestellt: kein DPoP, SCIM nur als Server, SAML-Zertifikat entspricht nicht der Vorgabe von Edulog, Claim-Abfrage blockiert bei Ausfall der Brücke jede Anmeldung | 🟢 Erledigt |
| Was Core schon kann | Lokale Anmeldung mit zweitem Faktor (TOTP), Wiederherstellungscodes, Step-up, Sicherheitsprotokoll, Servicekonten mit Tokens. Noch nicht gebaut: Passkeys, OIDC-Client (#162 im Core), Rollenkonzept (Version 1.6, beschlossen) | 🟢 Erledigt |
| Entscheid 17.12.2026 | Ident wird hochgezogen; das Konzept mit Zitadel wird überprüft | 🟢 Erledigt |

## 2. Anforderungen

Quelle: KONZEPT-IDENT, KONZEPT-PLATTFORM 4.1 und S1–S4, KONZEPT-ANMELDUNG, Rollenkonzept im Core.

| Nr. | Anforderung | Gewicht |
| --- | --- | --- |
| A1 | OIDC-Anbieter für die Module (Code mit PKCE, vertrauliche Clients, Abmeldung über Back-Channel, kurze Token) | Muss |
| A2 | Anmeldung über Entra ID und Google (OIDC) | Muss |
| A3 | Anmeldung über Edulog, Ident ist einmal Dienstleistungsanbieter; Abbildung der Edulog-Attribute, Rollen nur als Vorschlag. Protokoll: SAML 2.0, bevorzugt OIDC; Edulog bietet es an (I13, Stand 28.12.2026) | Muss, Anschluss noch nicht gestellt |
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
wandelt Ereignisse um. Das ist der beschlossene Stand (I1, I3, I4, I10).

- **Dafür:** A1 und A5 sind im PoC bestanden, dazu Abmeldung über Back-Channel, Verwaltung von Clients und Organisationen
  über die API, zentrale Anmeldeseite mit eigener Gestaltung und Schlüssel in der Sicherung. A2 und A4 bietet das Produkt,
  sie sind aber noch nicht geprüft. Protokolle und Schlüsselverwaltung verantwortet ein Hersteller, der davon lebt.
- **Dagegen:** Zwei Systeme mit zwei Datenbanken; Organisationen, Konten und Rollen liegen doppelt (Zitadel und Brücke)
  und müssen abgeglichen werden. Die Brücke muss hochverfügbar sein, weil ohne sie niemand ein Token erhält. Zitadel ist
  im Betrieb noch nicht aufgenommen (Sicherung mit Wiederherstellung auf einen Zeitpunkt, Updates). Bei SAML zu Edulog
  weicht das Zertifikat von der Vorgabe ab; mit OIDC zu Edulog (I13) entfiele das. Lizenz AGPL-3.0 mit akzeptiertem
  Restrisiko (P9). Das Portal (A8) ist in jedem Fall selbst zu bauen.
- **Kein Unterschied zu Weg C:** SCIM (A11) ist mit der Anlage beim ersten Login gelöst (I8); DPoP (A12) fehlt und ist kein
  Abbruchgrund.

### Weg B: fertiger schlanker Dienst

Geprüft wurde, ob ein kleinerer fertiger OIDC-Dienst Zitadel ersetzen kann.

| Dienst | Lizenz | A2 OIDC-Föderation | A3 SAML-Föderation | A5 Organisationen | Urteil |
| --- | --- | --- | --- | --- | --- |
| Pocket ID (in Operation für den Admin-Zugang vorgesehen) | BSD-2 | nein | nein | nein | nur Passkeys, kein Ersatz |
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
  Protokolle). Zweiter Faktor mit TOTP, Sicherheitsprotokoll und Servicekonten kommen aus Core und sind getestet. Das
  Rollenkonzept wird direkt ausgewertet, die Claim-Abfrage über das Netz entfällt und damit der Ausfallpunkt aus dem PoC.
  Kein Lizenzrisiko.
- **Dagegen:** Die Sicherheitsverantwortung für einen Identitätsanbieter liegt ganz bei uns: Schlüsselwechsel, Sitzungen,
  Abmeldung über Back-Channel, Schutz vor Token-Diebstahl, Konformität zum Standard. Fehler treffen alle Module zugleich.
  Der OIDC-Aufsatz für Passport ist verbreitet, aber nicht zertifiziert. Es gibt keinen Hersteller, der Lücken meldet und
  schliesst.
- **Selbst zu bauen, was Zitadel im PoC geliefert hat:** OIDC-Anbieter mit Abmeldung über Back-Channel, zentrale
  Anmeldeseite mit Gestaltung je Organisation, Verwaltung der Clients, Schlüssel und ihr Wechsel, Föderation zu Entra ID,
  Google und Edulog, Passkeys, `acr`. Für Organisationen gibt es heute fünf Tabellen und zwei Konsolenbefehle in der Brücke.
- **Hebt beschlossene Entscheide auf:** I1 (Zitadel), I3 (Anmeldeseite von Zitadel), I4, I10 (Lizenz) und den Plan B
  Keycloak, der nur für einen gescheiterten PoC vorgesehen ist.

## 4. Vergleich

| Kriterium | A Zitadel | B fertiger Dienst | C eigene Lösung |
| --- | --- | --- | --- |
| Im PoC bestanden oder vorhanden | A1, A5, Abmeldung, Anmeldeseite, Schlüssel | je nach Dienst; schlanke Dienste nur A1 | TOTP, Protokoll, Servicekonten (Core); Tabellen der Brücke |
| Vom Produkt geboten, ungeprüft | A2, A4 | je nach Dienst | – |
| Selbst zu bauen | Portal, Ereignisse nach S4, Abgleich, Betrieb der Brücke ohne Ausfall | wie A, dazu was dem Dienst fehlt | OIDC-Anbieter, Anmeldeseite, Föderation, Passkeys, Clients, Schlüssel, Portal, Ereignisse |
| Aufwand bis zum ersten Modul (Schätzung, nicht gemessen) | kleiner | mittel bis hoch | grösser |
| Laufender Betrieb | zwei Systeme, Updates des Herstellers | zwei Systeme | ein System, Updates wie bei den Modulen |
| Sicherheitsverantwortung | geteilt mit dem Hersteller | geteilt mit dem Projekt | ganz bei uns |
| Datenhaltung | doppelt (Zitadel und Brücke) | doppelt | einmal |
| Passt zum Rollenkonzept (ein Token je Organisation und Modul) | über Claim-Abfrage | über Claim-Abfrage oder gar nicht | direkt |
| Datenschutz | Personendaten in zwei Systemen | Personendaten in zwei Systemen | Personendaten in einem System |

Der Datenschutz ist für keinen Weg unabhängig beurteilt. Vor der Umsetzung des gewählten Wegs prüft der
`privacy-reviewer` den Plan. Status: Offen.

## 5. Empfehlung

**Weg A: Zitadel behalten und schlank halten.** Begründung:

1. Kein Abbruchkriterium des PoC ist eingetreten. Die beschlossenen Entscheide I1, I3, I4 und I10 gelten weiter; es gibt
   keinen neuen Befund, der sie umstösst.
2. Ein fertiger schlanker Dienst (Weg B) erfüllt die Muss-Anforderungen nicht.
3. Weg C spart ein System und die doppelte Datenhaltung, verlangt aber den Eigenbau genau der Teile, bei denen Fehler am
   teuersten sind (Protokollkern, Schlüssel, Sitzungen), ohne Hersteller im Rücken. Datenschutz und Sicherheit gehen der
   Wartbarkeit vor.

Damit Weg A tragbar bleibt:

| Nr. | Auflage | Status |
| --- | --- | --- |
| Z1 | Erste Stufe ohne Ident: Anmeldung über Entra ID direkt im Core (#162 im Core); Module bleiben ohne Ident lauffähig (A13) (EduKSX-Core #162) | Offen |
| Z2 | Brücke so bauen, dass ihr Ausfall die Anmeldung nicht blockiert (zwei Instanzen oder Zwischenspeicher der Claims) (EduKSX-Ident #62). Entscheid 18.12.2026: zwei Instanzen ohne Zwischenspeicher, siehe [VERGLEICH-BRUECKE-AUSFALL-2026-12.md](VERGLEICH-BRUECKE-AUSFALL-2026-12.md) | In Arbeit |
| Z3 | Zitadel in MarKusSX-Operation aufnehmen: Sicherung mit Wiederherstellung auf einen Zeitpunkt, Update-Ablauf, Überwachung (MarKusSX-Operation #186) | Offen |
| Z4 | Bei der Geschäftsstelle Edulog klären, ob OIDC möglich ist (I13); sonst Lösung für das SAML-Zertifikat (#207). Stand 28.12.2026: Edulog bietet OIDC an (Leitfaden SP 1.5, KONZEPT-IDENT I13) | Im Test |
| Z5 | Noch nicht geprüfte Teile nachholen: Entra ID, Google, Admin-MFA, Passkeys, `acr` (EduKSX-Ident #63) | Offen |
| Z6 | Erneut beurteilen, sobald der echte Edulog-Anschluss steht oder Z2 bis Z4 scheitern; dann ist Weg C die Alternative | Offen |

**Wenn Weg C gewählt wird,** gelten diese Auflagen:

| Nr. | Auflage | Status |
| --- | --- | --- |
| C1 | Keine eigene Kryptografie und kein eigener Protokollkern: nur gepflegte Bibliotheken, Versionen fest | Offen |
| C2 | Konformitätstests der OpenID Foundation (Basic OP, Config OP) laufen im Endtest vor jeder Beta und jedem Release | Offen |
| C3 | Unabhängige Sicherheitsprüfung vor dem ersten Einsatz mit echten Konten | Offen |
| C4 | Schlüsselverwaltung beschrieben und geübt: Wechsel der Signaturschlüssel, Vorgehen bei Verlust | Offen |
| C5 | Erste Stufe wie Z1 | Offen |
| C6 | Der PoC mit Zitadel bleibt als Rückfallweg im Repo, bis C2 und C3 bestanden sind | Offen |
| C7 | Verzeichnis und DSFA von Ident werden neu beurteilt, bevor echte Daten fliessen | Offen |

## 6. Entscheid

| Punkt | Entscheid | Status |
| --- | --- | --- |
| Weg für Ident | **Weg A: Zitadel behalten**, Auflagen Z1–Z6 (Entscheid Projektverantwortliche:r, 17.12.2026). I1, I3, I4 und I10 gelten weiter | 🟢 Erledigt |

Folge-Issues (alle `triage`): Z1 EduKSX-Core #162, Z2 EduKSX-Ident #62, Z3 MarKusSX-Operation #186, Z4 #207,
Z5 EduKSX-Ident #63. Z6 ist eine Regel und steht in KONZEPT-IDENT. Die Pläne zu S3 (#189) sowie S6 und S7 (#190)
bauen auf Weg A auf.

## 7. Quellen

- Konzepte und PoC in diesem Repo; Stand der Brücke in EduKSX-Ident; Einsatz von Pocket ID in MarKusSX-Operation.
- Vergleiche fertiger Dienste (abgerufen 17.12.2026):
  <https://wetheflywheel.com/en/guides/authentik-alternatives-2026/>,
  <https://www.pistack.xyz/posts/2026-04-25-dex-vs-kanidm-vs-rauthy-self-hosted-oidc-sso-guide-2026/>.
- OIDC-Aufsatz für Laravel Passport: <https://packagist.org/packages/jeremy379/laravel-openid-connect> (Version 4.0.0
  vom 08.12.2026, Laravel 12 und 13, keine Zertifizierung angegeben).
