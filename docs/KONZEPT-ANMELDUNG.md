# Konzept: Anmeldung – lokales Login als Standard, föderiert optional (0.4.0, #71 W11)

Stand: 20.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 22.11.2026 (Entscheid W11 der
[Gesamtprüfung](GESAMTPRUEFUNG-0.4.0.md)); die Werte aus AN5 sind seit 26.11.2026 beschlossen, AN6 seit
17.12.2026, AN7 bis AN11 seit 18.12.2026 (Kacheln zum Plan «Anmeldung Stufe 2», #270).

Ändert [Plattform S1 und §6](KONZEPT-PLATTFORM.md) («Anmeldung nur über Ident» → lokales Login als Standard, Ident
optional) und verallgemeinert [Selbst-Hosting SH-E1](KONZEPT-SELBSTHOSTING.md). Grundlage ist die erprobte Anmeldung im
EduKSX-Glossary (`docs/KONZEPT-BENUTZER.md`, `App\Support\Totp`). Verbindlichkeit: Stufen nach
[KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md).

## 1. Ziel

Jedes Modul kann sich **ohne fremden Dienst** sicher anmelden lassen. Eine föderierte Anmeldung – EduKSX-Ident,
Microsoft Entra ID oder Google – ist eine **Option**. Ist sie eingeschaltet und geprüft, ersetzt sie das lokale Login
für die normalen Konten.

**Nichtziele:**
- kein eigener Identity-Provider in jedem Modul (Konten, Rollen und Organisationen über Module hinweg bleiben Aufgabe von Ident)
- keine Verknüpfung von Konten allein über die gleiche E-Mail-Adresse
- keine Passwortregeln mit Zeichenklassen, kein erzwungener Passwortwechsel

## 2. Anmeldearten und Umschalten

| Modus (`auth.mode`) | Wer meldet sich wie an | Wann |
| --- | --- | --- |
| `local` (Standard) | alle lokal (Passwort + zweiter Faktor nach Recht, Passkey) | ohne föderierten Anbieter |
| `federated` | normale Konten nur über den Anbieter; lokal nur die **Notfallkonten** | nach Einschalten und erfolgreicher Prüfung eines Anbieters |
| `mixed` (Ausnahme) | Organisationskonten über den Anbieter, **Externe mit Selbstregistrierung** lokal | nur Module mit öffentlicher Selbstregistrierung (z. B. Glossary-Community); im Datenmodell des Moduls begründet |

**Umschalten auf `federated`** (BESCHLOSSEN):

1. Admin trägt den Anbieter ein (Ident, Entra ID oder Google; OIDC, Code + PKCE, vertraulicher Client).
2. **Probeanmeldung:** Mindestens ein Konto mit Admin-Recht meldet sich erfolgreich über den Anbieter an und ist
   verknüpft. Ohne diesen Nachweis lässt sich der Modus nicht umschalten – Schutz vor Aussperren.
3. Ab dem Umschalten ist das lokale Login für normale Konten **gesperrt** (nicht gelöscht). Bestehende Konten werden bei
   der nächsten Anmeldung verknüpft: zuerst über den Anbieter, dann einmalig mit dem lokalen Passwort bestätigt;
   Schlüssel ist `issuer` + `subject` (DB B4).
4. Nach einer Übergangsfrist von **30 Tagen** (BESCHLOSSEN 26.11.2026, AN5; Einstellung) werden nicht verknüpfte Konten deaktiviert und die
   Admin benachrichtigt.
5. Zurück auf `local` jederzeit durch eine Admin mit frischem zweitem Faktor; protokolliert.

**Notfallkonten (Break-Glass, BESCHLOSSEN):** Auch im Modus `federated` bleiben **zwei** lokale Notfallkonten, damit ein
Ausfall des Anbieters das Modul nicht sperrt. Sie verlangen Passkey oder TOTP, sind nicht für den Alltag gedacht, jede
Anmeldung erzeugt einen Eintrag im Sicherheitsprotokoll und eine Meldung an die Verantwortlichen. Angelegt bzw.
zurückgesetzt werden sie nur per Befehl auf dem Server.

Schärfungen (AN8, beschlossen 18.12.2026):

| Nr. | Regel | Status |
| --- | --- | --- |
| NK1 | Es sind **genau zwei** Notfallkonten. Mit weniger als zwei bereiten Konten lässt sich nicht auf `federated` oder `mixed` umschalten. Bereit ist ein Konto erst mit eingerichtetem zweitem Faktor. | Offen |
| NK2 | Notfallkonten sind nicht an eine Person gebunden. Die Zugangsdaten werden getrennt und versiegelt hinterlegt; wer sie öffnet, regelt die Schule. | Offen |
| NK3 | Als Passkey ist für Notfallkonten nur ein gerätegebundener Schlüssel zugelassen (kein synchronisierter, PK5), soweit das Gerät dies meldet; ohne Attestation lässt es sich nicht weiter belegen. | Offen |
| NK4 | Der Befehl gibt neue Geheimnisse nur einmal auf der Konsole aus, nie in ein Protokoll. Anlegen, Zurücksetzen und jede Anmeldung stehen im Sicherheitsprotokoll. | Offen |
| NK5 | Die Meldung geht an **zwei Funktionsadressen**, von denen mindestens eine nicht zum Notfallkonto gehört. Sie nennt nur Ereignis, Zeitpunkt, Instanz und «Notfallkonto 1» bzw. «2»; keine Adresse des Geräts, keinen Namen, keinen Link. Ein Versandfehler ist für die Admin sichtbar. | Offen |
| NK6 | Aufbewahrung der Einträge zu Notfallkonten: 1 Jahr, wie die übrigen Anmeldeereignisse. | Offen |

## 3. Regeln für das lokale Login (BESCHLOSSEN, aus dem Glossary übernommen und ergänzt)

| Thema | Regel | Herkunft |
| --- | --- | --- |
| Passwortlänge | **mind. 15 Zeichen** für Konten ohne zweiten Faktor, **mind. 12 Zeichen** mit zweitem Faktor; höchstens ≥ 64 Zeichen zulassen; Unicode zählt je Zeichen | NIST SP 800-63B-4; Glossary (12) |
| Passwortinhalt | keine Zeichenklassen-Regeln, kein periodischer Wechsel; Abgleich mit einer Liste bekannter bzw. kompromittierter Passwörter (Liste offline in `eduksx/core`; Abfrage bei einem externen Dienst nur per Schalter, Vorgabe **aus**, AN5) | NIST SP 800-63B-4 |
| Speicherung | nur Hash (Argon2id, sonst bcrypt nach Laravel-Standard) | Glossary, DB B6 |
| Zweiter Faktor | TOTP nach RFC 6238, Geheimnis verschlüsselt; **Passkeys (WebAuthn)** zusätzlich; 8 einmalige Wiederherstellungscodes nur als Hash | Glossary; NIST (phishing-resistente Option) |
| Pflicht zum zweiten Faktor | nach **effektiven Rechten** (privilegiert = Pflicht), nicht abschaltbar über Rollen; vor der Bestätigung sind privilegierte Funktionen gesperrt | Glossary DEC-017, DB B4 |
| Schutz vor Angriffen | Begrenzung der Versuche je Konto und Adresse, generische Fehlertexte (kein Hinweis, ob ein Konto existiert), neue Sitzungs-ID nach Anmeldung, Cookies `Secure`, `HttpOnly`, `SameSite`, nur HTTPS | Glossary |
| Sitzung | Leerlauf höchstens 30 Min. in der Administration, 8 Std. sonst; absolut 12 Std. (AN5; als Einstellung kürzer wählbar) | neu |
| Heikle Aktionen | frischer zweiter Faktor (höchstens 15 Min. alt) für Rechte, Export, Löschen, Sicherheitseinstellungen | API C1 |
| Zurücksetzen | einmaliger, kurzlebiger Link (60 Min.), verrät nicht, ob ein Konto existiert; Zurücksetzen des zweiten Faktors per Befehl auf dem Server oder in der Benutzerverwaltung nach §3c (geändert 18.12.2026, AN10), immer mit Audit-Eintrag | Glossary; AN10 |
| Erste Admin | per Befehl auf dem Server, nie über die Website | Glossary |
| Selbstregistrierung | nur, wo das Modul sie braucht: Double-Opt-in, Spam-Schutz, Schalter «Registrierung offen» (Vorgabe aus); Einzelheiten in §3b | Glossary; AN9 |
| Protokoll | Anmeldung, Fehlversuche, Sperre, Zurücksetzen, Moduswechsel und Notfallkonto im Sicherheitsprotokoll (DB A7, Hash-Kette) | DB A7 |

**Abgleich mit dem Merkmal «erhöhter Schutz» (#129; BESCHLOSSEN 18.12.2026, Kachel):** Die Tabelle bleibt unverändert.
Zuzuordnen ist nur, was als «privilegiert» und was als «heikle Aktion» gilt:

| Punkt | Zuordnung | Status |
| --- | --- | --- |
| Export mit Feldern der Klasse «besonders schützenswert» oder mit dem Merkmal ([DB B2a](KONZEPT-DB-GUIDELINE.md)) | heikle Aktion: frischer zweiter Faktor (Zeile «Heikle Aktionen», gilt schon für jeden Export) | Erledigt 🟢 |
| Recht auf Felder der Klasse «besonders schützenswert» (`*_sensitive`) | privilegiert: zweiter Faktor Pflicht (Zeile «Pflicht zum zweiten Faktor») | Erledigt 🟢 |
| Recht auf Felder mit dem Merkmal (`*_protected`, KONZEPT-ROLLEN §5) | ebenfalls privilegiert: zweiter Faktor Pflicht, aber ohne frischen Faktor bei jedem Lesen | Im Test |

### 3a. Passkeys (AN7, beschlossen 18.12.2026)

| Nr. | Regel | Status |
| --- | --- | --- |
| PK1 | Ein Passkey dient als Anmeldung oder als zweiter Faktor. Eine Anmeldung mit Passkey **und Benutzerverifikation** (PIN oder Biometrie am Gerät) gilt als beide Faktoren; ohne Benutzerverifikation zählt er nicht als zweiter Faktor. | Offen |
| PK2 | Das Modul verlangt keine Attestation (`none`). Gespeichert werden je Passkey nur: Konto, zufällige Benutzerkennung (nie die Konto-ID), Kennung und öffentlicher Schlüssel des Passkeys, Zähler, Transportwege, Merkmal «synchronisierbar», Bezeichnung der Person, Datum der Einrichtung und der letzten Nutzung. Nicht gespeichert werden Gerätemodell (AAGUID), Attestation und Browserkennung. | Offen |
| PK3 | Das Modul erhält keine biometrischen Daten, nur die Angabe, dass die Person am Gerät geprüft wurde. Das steht in der Information der Betroffenen, zusammen mit dem Hinweis, dass synchronisierte Passkeys beim Anbieter der Plattform (z. B. Apple, Google, Microsoft) liegen. | Offen |
| PK4 | Das Datum der letzten Nutzung sieht nur die Inhaberin oder der Inhaber, nie die Benutzerverwaltung. Die Bezeichnung ist kurz und kein Feld für Personendaten. | Offen |
| PK5 | Synchronisierte Passkeys sind zugelassen, auch für privilegierte Konten; für Notfallkonten nicht (NK3). | Offen |
| PK6 | Die Anmeldung verrät nicht, ob ein Konto oder ein Passkey besteht (keine Liste der Passkeys, bevor das Passwort geprüft ist). Die Aufgabe (Challenge) gilt einmal und nur in der Sitzung. | Offen |
| PK7 | Passkeys werden mit dem Konto gelöscht. Der letzte Faktor eines Kontos mit Pflicht zum zweiten Faktor lässt sich nicht entfernen. | Offen |
| PK8 | Die Bibliothek ([KONZEPT-CORE 4.3](KONZEPT-CORE.md)) arbeitet ohne Netzwerkzugriff (kein Metadatendienst). | Offen |

### 3b. Registrierung: Einladung, Selbstregistrierung, Freigabe (AN9, beschlossen 18.12.2026)

Je Modul wählbar über die Einstellung `auth.registration`: `off` (Vorgabe), `invitation`, `approval` (Selbstregistrierung
mit Freigabe), `open` (Selbstregistrierung ohne Freigabe). Einladungen sind in allen Stufen ausser `off` möglich.

| Nr. | Regel | Status |
| --- | --- | --- |
| RG1 | **Einladung:** Eine Person mit dem Recht `accounts.invite` lädt per Mail ein. Der Link gilt einmal und 7 Tage (Einstellung, höchstens 14). Die Rolle wird bei der Einladung festgelegt; Rollen mit Vier-Augen-Pflicht entstehen als Antrag, den eine zweite Person bestätigt. | Offen |
| RG2 | **Selbstregistrierung nur mit Opt-in:** Ohne bestätigte E-Mail-Adresse gibt es keinen Zugang, auch keinen eingeschränkten. Der Bestätigungslink gilt 24 Stunden. Spam-Schutz ist Pflicht, Vorgabe ohne fremden Dienst. | Offen |
| RG3 | **Freigabe:** In der Stufe `approval` gibt eine Person mit dem Recht `accounts.approve` frei und ordnet dabei die Rolle zu. Eine offene Anfrage verfällt nach 30 Tagen. Ablehnen leert die Anfrage nach RG6; die Person erhält eine neutrale Mail ohne Begründung. Eine Sperre gegen erneutes Anfragen gibt es nicht. | Offen |
| RG4 | **Das Konto entsteht erst** mit der Annahme der Einladung bzw. nach Opt-in und Freigabe. Passwort oder Passkey setzt die Person erst über den Aktivierungslink (72 Stunden nach Freigabe); vorher liegt kein Geheimnis vor. In der Stufe `open` entsteht nur die tiefste, nicht privilegierte Rolle des Moduls; der Aktivierungslink gilt 72 Stunden ab Opt-in. | Offen |
| RG5 | **Datenminimierung:** Eine offene Anfrage enthält die Adresse (verschlüsselt, dazu ein Schlüssel-Hash für die Eindeutigkeit), bei Selbstregistrierung den Namen nur, wenn das Modul ihn für die Freigabe braucht, Rolle, Fristen, die handelnden Konten und die Version des Datenschutzhinweises. Vom Link wird nur ein Hash gespeichert. Keine Adresse des Geräts, keine Browserkennung. | Offen |
| RG6 | **Löschung:** Mit Annahme, Ablehnung, Widerruf oder Verfall werden Adresse, Name und beide Hashes sofort gelöscht. Unbestätigte Anfragen werden nach Verfall ganz gelöscht. Die übrige Zeile (Status, handelnde Konten) bleibt höchstens 30 Tage, damit die Verwaltung den Ausgang sieht. | Offen |
| RG7 | **Keine Aufzählung, kein Mailmissbrauch:** Die Antwort ist gleich und die Antwortzeit nicht unterscheidbar (Versand im Hintergrund), ob die Adresse ein Konto hat, eine Anfrage offen ist oder die Domäne nicht erlaubt ist. Begrenzt wird je Adresse, je Herkunft, je einladender Person und je Organisation. Mails enthalten keinen Freitext und keinen Namen, sagen «nicht angefordert? ignorieren», und es gibt keine automatischen Erinnerungen. Mail-Aufträge liegen verschlüsselt in der Warteschlange. | Offen |
| RG8 | **Information:** Die Registrierung lässt sich nur einschalten, wenn ein Datenschutzhinweis mit Version hinterlegt ist. Bei einer Einladung erscheint er bei der Annahme. Die Version geht ins Konto über. | Offen |
| RG9 | **Mandant:** Anfragen gehören zu einer Organisation; Anfragen ohne Organisation sehen nur Plattformrollen. Ob eine Adresse schon vergeben ist, erfährt die einladende Person nur innerhalb der eigenen Organisation. | Offen |
| RG10 | **Protokoll:** Einladung, Freigabe, Ablehnung, Widerruf und Verfall stehen im Sicherheitsprotokoll, ohne Adresse und ohne Hash. Freigabe und Ablehnung werden wie Rollenentscheide 5 Jahre aufbewahrt, die übrigen 1 Jahr. | Offen |
| RG11 | Die Rechtsgrundlage der Selbstregistrierung je Schule ist **ZU PRÜFEN** (Fachperson, #22). | Offen |

### 3c. Zweiten Faktor zurücksetzen (AN10, beschlossen 18.12.2026)

Bisher galt «nur per Befehl auf dem Server». Neu darf auch eine Person mit dem Recht `accounts.reset_factor` den zweiten
Faktor eines Kontos in der Benutzerverwaltung zurücksetzen; **eine Person genügt** (Entscheid der projektverantwortlichen
Person, Kachel 18.12.2026). Die Datenschutzprüfung zum Plan hatte eine zweite Person verlangt; die Abweichung ist als
Restrisiko «Kontoübernahme durch eine einzelne Admin» in der Folgenabschätzung des Core auszuweisen.

| Nr. | Regel | Status |
| --- | --- | --- |
| ZF1 | Die handelnde Person bestätigt mit frischem eigenem zweitem Faktor (heikle Aktion). | Offen |
| ZF2 | Nicht möglich für das eigene Konto, für Notfallkonten und für Konten mit höheren oder gleichen Rechten wie die handelnde Person; diese Fälle bleiben beim Befehl auf dem Server. | Offen |
| ZF3 | Alle Sitzungen des betroffenen Kontos enden. Den neuen Faktor richtet nur die betroffene Person selbst ein. | Offen |
| ZF4 | Die betroffene Person erhält eine Meldung an ihre bisherige Adresse. Der Vorgang steht im Sicherheitsprotokoll. | Offen |
| ZF5 | Zurückgesetzt werden TOTP, Passkeys und Wiederherstellungscodes zusammen. Bis der neue Faktor eingerichtet ist, bleiben privilegierte Funktionen gesperrt; eingerichtet wird er nur nach Anmeldung mit dem Passwort über einen einmaligen Link an die bisherige Adresse. | Offen |
| ZF6 | Wer zurücksetzt, kann für dasselbe Konto innert 24 Stunden weder die Adresse noch das Passwort ändern oder zurücksetzen. | Offen |
| ZF7 | Zusätzlich geht eine Meldung an eine Funktionsadresse (nachgelagerte Kontrolle). Die Zahl der Rücksetzungen je handelnder Person ist begrenzt. | Offen |

## 4. Föderierte Anmeldung (BESCHLOSSEN)

- OIDC, Authorization Code mit PKCE, Prüfung von `state`, `nonce`, Signatur, Aussteller, Audience, Ablauf und Redirect-URI.
- Schlüssel des Kontos: `issuer` + `subject`; für Entra ergänzend `tid`/`oid`. Eine gleiche E-Mail-Adresse allein verknüpft nie.
- Einen zweiten Faktor des Anbieters erkennt das Modul nur an, wenn `acr`/`amr` ihn belegen und die Anerkennung für diesen Anbieter freigegeben ist; sonst verlangt das Modul seinen eigenen.
- **Ident** liefert zusätzlich Organisationen und Rollen (Claims S1); **Entra/Google** liefern nur die Identität – Rollen vergibt das Modul (bzw. Zuordnung über Gruppen oder Domäne).
- Abmelden: RP-initiated Logout; Back-Channel-Logout, wo der Anbieter ihn bietet (Ident: ja). Die Sitzung im Modul
  endet zuerst, danach folgt die Abmeldung beim Anbieter; so bleibt keine Sitzung übrig, wenn der Anbieter ausfällt (AN6).

Schärfungen zu Google und zum Faktor des Anbieters (AN11, beschlossen 18.12.2026):

| Nr. | Regel | Status |
| --- | --- | --- |
| FA1 | **Google** ist eine eigene Anbieterart mit festem Aussteller. Das Modul prüft den Claim `hd` gegen die freigegebenen Domänen und speichert ihn nicht. Eine E-Mail-Adresse wird weder gespeichert noch zum Verknüpfen genutzt. | Offen |
| FA2 | Die Anerkennung des Faktors ist je Anbieter **ab Werk aus**. Welche Werte in `acr`/`amr` als Beleg gelten, ist je Anbieterart fest hinterlegt. Liefert ein Anbieter keinen Beleg (Google), gilt immer der eigene Faktor des Moduls. | Offen |
| FA3 | Von `acr`/`amr` kommt nur das Ergebnis in die Sitzung; Rohwerte stehen in keinem Protokoll. | Offen |
| FA4 | Ein **frischer** Faktor über den Anbieter (heikle Aktionen) zählt nur nach erneuter Anmeldung mit `max_age` und geprüfter `auth_time`. | Offen |
| FA5 | Die Anfrage an den Anbieter bleibt minimal: nur die nötigen Scopes, kein `login_hint`. | Offen |
| FA6 | Das Abmelden steht im Sicherheitsprotokoll. | Offen |
| FA7 | Vertrag, Datenstandort und Zugriff aus dem Ausland bei Google und Microsoft sind vor dem Einschalten **ZU PRÜFEN** (Sache der Schule; Vorlage Rechtsgrundlagenanalyse im Core). | Offen |

Schärfungen (AN6, beschlossen 17.12.2026; Herleitung in EduKSX-Core
[PLAN-OIDC-CLIENT-2026-12](https://github.com/MarkusKeller8200/EduKSX-Core/blob/main/docs/PLAN-OIDC-CLIENT-2026-12.md) §3):

- Der Client ist vertraulich. `state` und `nonce` gelten einmalig und sind an die Sitzung gebunden; nach der Anmeldung
  wird die Sitzungs-ID erneuert.
- Zulässige Algorithmen sind fest RS256 und ES256; `none` und HS\* werden abgelehnt. Die `kid` muss in der Schlüsselmenge
  des Anbieters stehen. Toleranz bei `exp` höchstens 60 Sekunden.
- Entra ID: Der Aussteller aus der Konfiguration wird gegen `tid` geprüft; «common» ist nicht erlaubt.
- Bestehende Konten bestätigen die Verknüpfung einmalig mit dem lokalen Passwort (§2), Konten mit Verwaltungsrechten
  zusätzlich mit dem zweiten Faktor. Die Bestätigung ist ratenbegrenzt; die Antwort verrät nicht, ob ein Konto besteht.
- Neue Konten legt nur das Modul an. Ohne Zuweisung entsteht kein Datensatz, bis F1 geklärt ist
  ([PLAN-S3-S6-S7-2026-12](PLAN-S3-S6-S7-2026-12.md) §5, D2).
- Sicherheitsprotokoll mit fester Feldliste: Ereignis (`login.succeeded`, `login.failed`,
  `identity.linked`, `identity.unlinked`, `identity.link_refused`), Zeitpunkt, Anbieter, interne Konto-ID, Fehlercode. Nie das
  Subjekt im Klartext, eine E-Mail-Adresse, ein Token oder Rohmeldungen des Anbieters. Aufbewahrung: 1 Jahr
  (entschieden 18.12.2026, #270); Freigabe und Ablehnung einer Registrierung 5 Jahre (RG10).
- Dieselbe Regel gilt für alle neuen Ereignisse der Stufe 2 (Abmelden, Notfallkonten, Passkeys, Registrierung,
  Benutzerverwaltung): feste Feldliste je Ereignis; nie Adresse, Hash, Kennung des Passkeys, Benutzerkennung,
  Bezeichnung, Token oder Adresse des Geräts. Die Nutzung eines Passkeys steht nur als Methode bei `login.succeeded`.

## 5. Umsetzung

- Baustein **«Anmeldung»** in `eduksx/core` (Core-Fahrplan, neu: nächste Minor nach 0.2; Quelle Glossary): lokale
  Konten, TOTP, Passkeys, Wiederherstellungscodes, Notfallkonten, Modusschalter, OIDC-Client für Ident/Entra/Google.
- Einstellungen `auth.mode`, `auth.providers`, `auth.registration`; Umschalten nur mit Probeanmeldung (2).
  Umsetzung im Core (festgehalten 18.12.2026): Der Modus steht als Verlauf in einer eigenen Tabelle, die nur angehängt
  wird, und die Anbieter stehen in der Konfiguration des Moduls; beides erfüllt den Zweck der genannten Einstellungen.
- Registrierung und Benutzerverwaltung (§3b, §3c): Bausteine in `eduksx/core` (EduKSX-Core #354, #95). Die Rechte
  `accounts.invite`, `accounts.approve`, `accounts.view`, `accounts.lock` und `accounts.reset_factor` gelten als
  privilegiert; Freigeben, Sperren und Zurücksetzen sind heikle Aktionen. `accounts.view` zeigt eine feste Feldliste
  (keine letzte Anmeldung, keine Einzelheiten zu Passkeys, kein Export). Sperren beendet alle Sitzungen des Kontos, der
  Grund stammt aus einer festen Liste, und das letzte Admin-Konto ist geschützt.
- Folgenabschätzung des Core nachführen (EduKSX-Core #86): beide neuen Tabellen, die Risiken Kontoübernahme über das
  Zurücksetzen (AN10), Mailmissbrauch, Aufzählung von Konten, Bekanntgabe an Google und Microsoft, synchronisierte
  Passkeys; dazu die Frage, ob der Nachtrag zur Vorabkontrolle muss (ZU PRÜFEN). Status: Offen.
- Mehrere Module ohne föderierten Anbieter: ein Konto je Modul (Selbst-Hosting 4.3); gemeinsames Konto über einen Anbieter.
- Tests: Aussperr-Schutz (Umschalten ohne Probeanmeldung scheitert), Notfallkonto bei Ausfall des Anbieters, keine
  Verknüpfung über E-Mail, Passwortregeln, MFA-Pflicht nach Recht.

## 6. Entscheide

| Nr. | Frage | Entscheid | Status |
| --- | --- | --- | --- |
| AN1 | Standard-Anmeldung | lokales Login in jedem Modul; Ident, Entra ID, Google optional | BESCHLOSSEN 22.11.2026 |
| AN2 | Lokales Login bei aktivem Anbieter | für normale Konten gesperrt nach erfolgreicher Probeanmeldung; zwei Notfallkonten bleiben | BESCHLOSSEN 22.11.2026 |
| AN3 | Regeln lokales Login | Tabelle 3 (Glossary plus NIST SP 800-63B-4) | BESCHLOSSEN 22.11.2026 |
| AN4 | Externe mit Selbstregistrierung | Modus `mixed` als begründete Ausnahme je Modul | BESCHLOSSEN 22.11.2026 |
| AN5 | Übergangsfrist, Sitzungsdauer, externe Passwortprüfung | Vorschläge übernommen: 30 Tage; 30 Min. Administration, 8 Std. sonst, absolut 12 Std.; externe Prüfung nur per Schalter (Vorgabe aus); Werte als Einstellungen | BESCHLOSSEN 26.11.2026 |
| AN6 | Schärfungen der föderierten Anmeldung (4) | wie im Plan zum OIDC-Client vorgeschlagen übernommen; Prüfung der Signatur mit `firebase/php-jwt`, erste Anbieter Entra ID und allgemeines OIDC, Konten bleiben im Modul (`AccountResolver`) | BESCHLOSSEN 17.12.2026 |
| AN7 | Passkeys | Regeln PK1–PK8 (§3a); Bibliothek `web-auth/webauthn-lib` als optionale Abhängigkeit des Core | BESCHLOSSEN 18.12.2026 |
| AN8 | Notfallkonten im Einzelnen | NK1–NK6 (§2): genau zwei, nicht personengebunden, Meldung an zwei Funktionsadressen | BESCHLOSSEN 18.12.2026 |
| AN9 | Registrierung | RG1–RG11 (§3b): Einladung, Selbstregistrierung nur mit Opt-in, Freigabe über `accounts.approve`; Konto erst nach Annahme bzw. Freigabe | BESCHLOSSEN 18.12.2026; RG11 ZU PRÜFEN |
| AN10 | Zweiten Faktor zurücksetzen | auch in der Benutzerverwaltung, eine Person genügt, mit ZF1–ZF7 (§3c); ändert §3 «nur per Befehl» | BESCHLOSSEN 18.12.2026 |
| AN11 | Google und Faktor des Anbieters | FA1–FA7 (§4) | BESCHLOSSEN 18.12.2026; FA7 ZU PRÜFEN |
| AN12 | Stufen der Anmeldung eines Moduls | Stufe 1: lokales Login mit Pflicht zum zweiten Faktor (TOTP). Stufe 2, vor dem Echtbetrieb: OIDC mit dem Mandanten der Schule (Entra ID) und MFA. Stufe 3: Ident als weiterer Anbieter. Eigenständige Module laufen ohne Ident. OFFEN: das Verhältnis zu AN1 (Anbieter optional), §2 (Modus `mixed`) und §3 (zweiter Faktor nach Recht, Passkeys als Faktor); bis zur Klärung gelten §2 und §3 | BESCHLOSSEN 18.12.2026 (#140); Einarbeitung **Im Test** (#229) |

## 7. Quellen

- NIST SP 800-63B-4 (Juli 2025), Passwörter und Authentifikatoren: <https://pages.nist.gov/800-63-4/sp800-63b/authenticators>
- EduKSX-Glossary: `docs/KONZEPT-BENUTZER.md` (DEC-017), `docs/KONZEPT-STACK.md`

## 8. Verlauf

- 22.11.2026: Angelegt nach Entscheid W11 (Gesamtprüfung 0.4.0).
- 26.11.2026: AN5 beschlossen (Vorschläge übernommen, Werte als Einstellungen).
- 17.12.2026: AN6 beschlossen (Schärfungen in 4, aus dem Plan zum OIDC-Client, EduKSX-Core #162).
- 18.12.2026: §3 mit dem Merkmal «erhöhter Schutz» abgeglichen (#129); Pflicht zum zweiten Faktor für `*_protected` entschieden.
- 18.12.2026: AN7 bis AN11 beschlossen (#270, Plan «Anmeldung Stufe 2», EduKSX-Core #86 und #95): Passkeys (§3a),
  Notfallkonten (§2), Registrierung (§3b), Zurücksetzen des zweiten Faktors (§3c, ändert §3), Google und Faktor des
  Anbieters (§4). Plan und Konzepttext geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet, mit Abweichung AN10).
- 20.12.2026: AN12 – Stufen der Anmeldung eines Moduls aus dem Prüfpunkt #140 eingetragen (#229).
