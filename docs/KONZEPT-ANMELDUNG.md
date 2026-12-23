# Konzept: Anmeldung – lokales Login als Standard, föderiert optional (0.4.0, #71 W11)

Stand: 23.12.2026 · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** 22.11.2026 (Entscheid W11 der
[Gesamtprüfung](GESAMTPRUEFUNG-0.4.0.md)); die Werte aus AN5 sind seit 26.11.2026 beschlossen, AN6 seit
17.12.2026, AN7 bis AN11 seit 18.12.2026 (Kacheln zum Plan «Anmeldung Stufe 2», #270), AN13 (Passkey-Pflicht, §3d)
seit 21.12.2026 (#283), AN14 (Passkey-Pflicht für Lernende, §3e) seit 22.12.2026 (#300); Nachtrag zu PP8 vom
22.12.2026 (#307): Im Modus mit Ident setzt das Modul die Pflicht durch, Ident belegt. Das Merkmal dazu im Token
regeln PM1 bis PM8, entschieden am 22.12.2026 (Kacheln, #309). Wie Ident den Stand der Durchsetzung je Modul
erfährt, regeln PD1 bis PD12, entschieden am 22.12.2026 (Kacheln, #311). AN16 (höchstens eine Verknüpfung je Konto und
Aussteller, §4a) seit 23.12.2026 (#336), AN17 (Organisation einer Anmeldung über Ident, §4b) seit 23.12.2026 (#335);
OA3 (Wahl in Ident) ist ebenfalls seit 23.12.2026 entschieden. AN18 (Abmelden beim Anbieter ohne Rückfrage, §4c) seit 23.12.2026 (#340).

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
| `local` (Standard) | alle lokal: Erwachsene mit Passkey (§3d), Lernende vorerst und selbst registrierte Externe mit Passwort und zweitem Faktor nach Recht | ohne föderierten Anbieter |
| `federated` | normale Konten nur über den Anbieter; lokal nur die **Notfallkonten** | nach Einschalten und erfolgreicher Prüfung eines Anbieters |
| `mixed` (Ausnahme) | Organisationskonten über den Anbieter, **Externe mit Selbstregistrierung** lokal | nur Module mit öffentlicher Selbstregistrierung (z. B. Glossary-Community); im Datenmodell des Moduls begründet |

Welche Rollen in welcher Sitzung gelten, sobald Ident angeschlossen ist, regelt KONZEPT-ROLLEN §8h (AN15, beschlossen am
22.12.2026, #325): je Sitzung eine Quelle, lokale Rollen nur für Konten, die sich lokal anmelden dürfen und nicht
verknüpft sind. Der Modus `local` mit Ident als Anbieter ist danach auf 30 Tage befristet.

**Umschalten auf `federated`** (BESCHLOSSEN):

1. Admin trägt den Anbieter ein (Ident, Entra ID oder Google; OIDC, Code + PKCE, vertraulicher Client).
2. **Probeanmeldung:** Mindestens ein Konto mit Admin-Recht meldet sich erfolgreich über den Anbieter an und ist
   verknüpft. Ohne diesen Nachweis lässt sich der Modus nicht umschalten – Schutz vor Aussperren.
3. Ab dem Umschalten ist das lokale Login für normale Konten **gesperrt** (nicht gelöscht). Bestehende Konten werden bei
   der nächsten Anmeldung verknüpft: zuerst über den Anbieter, dann einmalig mit dem lokalen Passwort bestätigt (bei Konten unter der Passkey-Pflicht mit dem Passkey, §3d PP8);
   Schlüssel ist `issuer` + `subject` (DB B4); je Konto und Aussteller gibt es höchstens eine Verknüpfung (§4a).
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
| Zweiter Faktor | TOTP nach RFC 6238, Geheimnis verschlüsselt; **Passkeys (WebAuthn)** zusätzlich; 8 einmalige Wiederherstellungscodes nur als Hash. Für Konten unter der Passkey-Pflicht gilt §3d (geändert 21.12.2026, AN13) | Glossary; NIST (phishing-resistente Option); AN13 |
| Pflicht zum zweiten Faktor | nach **effektiven Rechten** (privilegiert = Pflicht), nicht abschaltbar über Rollen; vor der Bestätigung sind privilegierte Funktionen gesperrt. Seit AN13 gilt diese Zeile nur noch für Lernende, für selbst registrierte Externe (§3d PP1) und für befristete Ausnahmen (§3d PP7); alle übrigen Konten melden sich mit Passkey an. Für Lernende an Schulen mit eingeschalteter Pflicht gilt §3e (AN14) | Glossary DEC-017, DB B4; AN13; AN14 |
| Schutz vor Angriffen | Begrenzung der Versuche je Konto und Adresse, generische Fehlertexte (kein Hinweis, ob ein Konto existiert), neue Sitzungs-ID nach Anmeldung, Cookies `Secure`, `HttpOnly`, `SameSite`, nur HTTPS | Glossary |
| Sitzung | Leerlauf höchstens 30 Min. in der Administration, 8 Std. sonst; absolut 12 Std. (AN5; als Einstellung kürzer wählbar) | neu |
| Heikle Aktionen | frischer zweiter Faktor (höchstens 15 Min. alt) für Rechte, Export, Löschen, Sicherheitseinstellungen | API C1 |
| Zurücksetzen | einmaliger, kurzlebiger Link (60 Min.), verrät nicht, ob ein Konto existiert; Zurücksetzen des zweiten Faktors per Befehl auf dem Server oder in der Benutzerverwaltung nach §3c (geändert 18.12.2026, AN10), immer mit Audit-Eintrag. Bei Konten unter der Passkey-Pflicht meldet das zurückgesetzte Passwort nicht an und zählt 7 Tage nicht für das Einrichten eines Passkeys (§3d PP6). Lernende unter der Pflicht haben kein Passwort; für sie gilt §3e PL9 | Glossary; AN10; AN13; AN14 |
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
| PK6 | Die Anmeldung verrät nicht, ob ein Konto oder ein Passkey besteht (keine Liste der Passkeys, bevor das Passwort geprüft ist; bei Konten unter der Pflicht nach §3d Anmeldung ohne Kontoangabe und ohne Liste der Passkeys). Die Aufgabe (Challenge) gilt einmal und nur in der Sitzung. | Offen |
| PK7 | Passkeys werden mit dem Konto gelöscht. Der letzte Faktor eines Kontos mit Pflicht zum zweiten Faktor lässt sich nicht entfernen, ebenso wenig der letzte Passkey eines Kontos unter der Passkey-Pflicht (§3d, §3e). | Offen |
| PK8 | Die Bibliothek ([KONZEPT-CORE 4.3](KONZEPT-CORE.md)) arbeitet ohne Netzwerkzugriff (kein Metadatendienst). | Offen |

### 3b. Registrierung: Einladung, Selbstregistrierung, Freigabe (AN9, beschlossen 18.12.2026)

Je Modul wählbar über die Einstellung `auth.registration`: `off` (Vorgabe), `invitation`, `approval` (Selbstregistrierung
mit Freigabe), `open` (Selbstregistrierung ohne Freigabe). Einladungen sind in allen Stufen ausser `off` möglich.

| Nr. | Regel | Status |
| --- | --- | --- |
| RG1 | **Einladung:** Eine Person mit dem Recht `accounts.invite` lädt per Mail ein. Der Link gilt einmal und 7 Tage (Einstellung, höchstens 14). Die Rolle wird bei der Einladung festgelegt; Rollen mit Vier-Augen-Pflicht entstehen als Antrag, den eine zweite Person bestätigt. | Offen |
| RG2 | **Selbstregistrierung nur mit Opt-in:** Ohne bestätigte E-Mail-Adresse gibt es keinen Zugang, auch keinen eingeschränkten. Der Bestätigungslink gilt 24 Stunden. Spam-Schutz ist Pflicht, Vorgabe ohne fremden Dienst. | Offen |
| RG3 | **Freigabe:** In der Stufe `approval` gibt eine Person mit dem Recht `accounts.approve` frei und ordnet dabei die Rolle zu. Eine offene Anfrage verfällt nach 30 Tagen. Ablehnen leert die Anfrage nach RG6; die Person erhält eine neutrale Mail ohne Begründung. Eine Sperre gegen erneutes Anfragen gibt es nicht. | Offen |
| RG4 | **Das Konto entsteht erst** mit der Annahme der Einladung bzw. nach Opt-in und Freigabe. Passwort oder Passkey setzt die Person erst über den Aktivierungslink (72 Stunden nach Freigabe); vorher liegt kein Geheimnis vor. Konten unter der Passkey-Pflicht setzen einen Passkey und ein Passwort als Rückfall (§3d PP11). In der Stufe `open` entsteht nur die tiefste, nicht privilegierte Rolle des Moduls; der Aktivierungslink gilt 72 Stunden ab Opt-in. | Offen |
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
Restrisiko «Kontoübernahme durch eine einzelne Admin» in der Folgenabschätzung des Core auszuweisen. Seit 21.12.2026
bestätigt bei privilegierten Konten eine zweite Person (§3d PP6, PP-O5).

| Nr. | Regel | Status |
| --- | --- | --- |
| ZF1 | Die handelnde Person bestätigt mit frischem eigenem zweitem Faktor (heikle Aktion). | Offen |
| ZF2 | Nicht möglich für das eigene Konto, für Notfallkonten und für Konten mit höheren oder gleichen Rechten wie die handelnde Person; diese Fälle bleiben beim Befehl auf dem Server. | Offen |
| ZF3 | Alle Sitzungen des betroffenen Kontos enden. Den neuen Faktor richtet nur die betroffene Person selbst ein. | Offen |
| ZF4 | Die betroffene Person erhält eine Meldung an ihre bisherige Adresse. Der Vorgang steht im Sicherheitsprotokoll. | Offen |
| ZF5 | Zurückgesetzt werden TOTP, Passkeys und Wiederherstellungscodes zusammen. Bis der neue Faktor eingerichtet ist, bleiben privilegierte Funktionen gesperrt; eingerichtet wird er nur nach Anmeldung mit dem Passwort über einen einmaligen Link an die bisherige Adresse. Für Konten unter der Passkey-Pflicht ergänzt durch §3d PP6 (Code anstelle eines vergessenen Passworts); für Lernende unter der Pflicht gilt stattdessen §3e PL9. | Offen |
| ZF6 | Wer zurücksetzt, kann für dasselbe Konto innert 24 Stunden weder die Adresse noch das Passwort ändern oder zurücksetzen. Ergänzt durch §3d PP6 (Sperre von 7 Tagen nach einer Adressänderung durch Dritte). | Offen |
| ZF7 | Zusätzlich geht eine Meldung an eine Funktionsadresse (nachgelagerte Kontrolle). Die Zahl der Rücksetzungen je handelnder Person ist begrenzt. | Offen |

### 3d. Passkey-Pflicht (AN13, beschlossen 21.12.2026)

Entscheid der projektverantwortlichen Person (Kachel 21.12.2026, #283): **Alle Erwachsenen und alle Betriebskonten
melden sich mit Passkey an; Lernende folgen später.** Bisher war der zweite Faktor nur für privilegierte Rechte Pflicht
(§3), und ein Passkey war eine Möglichkeit unter mehreren. Gründe: Gestohlene oder erratene Zugangsdaten sind der
häufigste Einstieg automatisierter Angriffe; bei einem Passkey verlässt kein Geheimnis das Gerät, die Signatur gilt nur
für die Adresse des Moduls (kein Phishing über eine nachgebaute Seite), und eine Zwischenstation auf dem Weg sieht
nichts, was sich wiederverwenden lässt. Die Sitzung nach der Anmeldung schützt ein Passkey nicht; dafür gelten
weiterhin die Regeln zu Sitzung und Cookies (§3).

| Nr. | Regel | Status |
| --- | --- | --- |
| PP1 | **Geltung:** Die Pflicht gilt für jedes persönliche Konto, das nicht ausschliesslich zur Personengruppe `student` (Lernende) gehört: Mitarbeitende, Behörden, Eltern und Erziehungsberechtigte, eingeladene Externe. **Ausgenommen** sind Externe, deren Konto durch Selbstregistrierung entstanden ist (§3b, Stufen `approval` und `open`, z. B. Glossary-Community; Entscheid vom 21.12.2026, PP-O2): Für sie gilt §3 unverändert, also Passwort und zweiter Faktor nach Recht; ein Passkey bleibt freiwillig. Die Ausnahme hängt an der Art, wie das Konto entstanden ist, und endet, sobald das Konto einer Personengruppe der Schule zugeordnet wird. Massgebend ist die Personengruppe aus der führenden Quelle ([KONZEPT-ROLLEN §2](KONZEPT-ROLLEN.md)), nie eine Selbstangabe und nicht das Alter; für die Pflicht wird kein Geburtsdatum erhoben. Ein Konto ohne Personengruppe (z. B. lokales Konto ohne `connect`) fällt unter die Pflicht. Für Lernende gilt §3e (AN14); volljährige Lernende gelten als Lernende (PL8). Gehört ein Konto neben `student` einer weiteren Personengruppe an, gilt die Pflicht. Endet die Zugehörigkeit `student` und bleibt das Konto bestehen, beginnt die Frist nach PP10. | Offen |
| PP2 | **Inhalt:** Die Anmeldung geschieht mit Passkey **und Benutzerverifikation** (PK1). Passwort und TOTP sind für diese Konten nach dem Übergang (PP10) kein Weg der Anmeldung mehr. Das Passwort bleibt als **Rückfall** bestehen (Entscheid vom 21.12.2026, PP-O3): Es dient nur noch dazu, einen neuen Passkey einzurichten (PP6), und öffnet allein nichts. Es hat mindestens 15 Zeichen (§3, Konto ohne zweiten Faktor). Ein frischer Faktor für heikle Aktionen ist eine erneute Bestätigung mit dem Passkey. | Offen |
| PP3 | **Zweiter Passkey und Codes:** Nach der Einrichtung fordert das Modul dazu auf, einen zweiten Passkey auf einem anderen Gerät einzurichten, und gibt 8 Wiederherstellungscodes aus (§3). Für privilegierte Konten ist eines von beiden Pflicht. Ein Wiederherstellungscode meldet nicht an: Er erlaubt nur, einen neuen Passkey einzurichten, und nur zusammen mit einem einmaligen Link an die bisherige Adresse (zwei Wege, nicht einer). Die Versuche sind begrenzt. Danach sind alle alten Codes ungültig, alle Sitzungen des Kontos enden, und die Person erhält eine Meldung. | Offen |
| PP4 | **Geteilte Geräte:** Auf einem Gerät oder Profil, das mehrere Personen nutzen (Schulzimmer, Lehrerzimmer, Empfang), wird kein Passkey gespeichert. Dort meldet sich die Person mit dem eigenen Telefon (Anmeldung über ein anderes Gerät, QR-Code) oder mit einem Sicherheitsschlüssel an. Das Modul kann ein geteiltes Gerät nicht erkennen; es weist bei der Einrichtung darauf hin, und die Schule regelt es in ihrer Weisung. Abmelden und Leerlauf (§3, Zeile «Sitzung») gelten unverändert. | Offen |
| PP5 | **Kein Zwang zum privaten Gerät:** Niemand muss ein privates Telefon für die Anmeldung einsetzen. Mitarbeitende und Behördenmitglieder, die keines einsetzen wollen oder können, erhalten von der Schule einen Sicherheitsschlüssel (FIDO2); die Kosten trägt die Schule. Eltern und Externe nutzen ein eigenes Gerät oder einen eigenen Sicherheitsschlüssel; ob die Schule ihnen einen abgibt, entscheidet sie. Wer keinen Passkey nutzen kann, verliert dadurch keine Leistung der Schule: Der Weg ohne Konto (Papier, Schalter, Telefon) bleibt bestehen. Das steht im Leitfaden zur Einführung. Rechtlich ZU PRÜFEN (#22). | Offen |
| PP6 | **Verlust und Zurücksetzen**, in dieser Reihenfolge: (1) zweiter Passkey; (2) Wiederherstellungscode nach PP3; (3) Zurücksetzen durch die Benutzerverwaltung nach §3c oder per Befehl auf dem Server. Ein Zurücksetzen allein über einen Link per Mail, den die Person selbst anfordert, gibt es nicht: Sonst wäre das Postfach der einzige Faktor. Zu (3) gilt ZF5 weiter: Die Person richtet den neuen Passkey mit **zwei Dingen** ein, einem einmaligen Link an die bisherige Adresse und dem Passwort. Weil ein Passwort, das im Alltag nie gebraucht wird, oft vergessen ist, tritt an seine Stelle auf Wunsch ein einmaliger Code, den die handelnde Person persönlich oder über einen bekannten Kanal übergibt (Link und Code 60 Minuten gültig, nur als Hash gespeichert). Ein Passwort, das in den letzten 7 Tagen über einen Mail-Link zurückgesetzt wurde, zählt dafür nicht; dann gilt nur der Code. So ist das Postfach nie der einzige Faktor. Ergänzung zu ZF6: Wurde die Adresse des Kontos durch eine andere Person geändert, ist das Zurücksetzen 7 Tage gesperrt, unabhängig davon, wer zurücksetzt. ZF1 bis ZF4 und ZF7 gelten unverändert. **Zweite Person** (Entscheid vom 21.12.2026, PP-O5): Für nicht privilegierte Konten genügt weiterhin eine Person (AN10). Das Zurücksetzen eines privilegierten Kontos bestätigt eine zweite Person mit dem Recht `accounts.reset_factor` und frischem eigenem Faktor; sie ist nie die betroffene und nie die erste Person. Ohne zweite Person bleibt der Antrag offen und verfällt nach 7 Tagen; dann bleibt der Befehl auf dem Server. | Offen |
| PP7 | **Ausnahmen:** Kann eine Person keinen Passkey nutzen, erteilt eine Person mit einem eigenen, privilegierten Recht (Name im Core-Konzept) eine **befristete** Ausnahme: höchstens 90 Tage, Verlängerung nur durch erneuten Entscheid. Für die Dauer gilt die bisherige Regel (Passwort und TOTP); den TOTP richtet die betroffene Person selbst ein, auf dem Weg nach PP6 (3). Keine Ausnahme gibt es für das eigene Konto, für Konten mit gleichen oder höheren Rechten als die handelnde Person, für privilegierte Konten und für Notfallkonten; erhält ein Konto ein privilegiertes Recht, endet die Ausnahme. Gespeichert werden nur Konto, Frist und handelnde Person; **kein Grund und kein Freitext**, weil der Grund auf die Gesundheit schliessen lassen kann. Die Ausnahme ist heikle Aktion und steht im Sicherheitsprotokoll; die betroffene Person und eine Funktionsadresse erhalten eine Meldung. Die Liste der Konten mit Ausnahme sieht nur, wer das Recht hat; die Administration sieht die Zahl. Dauerhafte Hindernisse löst zuerst der Sicherheitsschlüssel, sonst der Weg ohne Konto (PP5), nicht die Ausnahme. | Offen |
| PP8 | **Föderierte Anmeldung:** Im Modus `federated` und für Organisationskonten im Modus `mixed` meldet der Anbieter an. Die Pflicht ist erfüllt, wenn der Anbieter eine phishingresistente Anmeldung belegt; welche Werte in `amr` als Beleg gelten, ist je Anbieterart fest hinterlegt (Tabelle «Belege je Anbieterart» in §4; wie FA2 ist die Anerkennung ab Werk aus). Fehlt der Beleg (Google: immer), verlangt das Modul nach der Anmeldung beim Anbieter den eigenen Passkey. Dasselbe gilt für den frischen Faktor bei heiklen Aktionen (FA4): Er zählt nur mit diesem Beleg. **Ident** (Entscheid vom 22.12.2026, Kachel, Weg A, #307; ersetzt den Satz «Ident setzt die Pflicht selbst durch und belegt sie im Token»): Der Anmeldedienst kann die Anmeldung ohne Passkey nicht sperren (PP-O4). Deshalb **setzt das Modul die Pflicht durch, und Ident belegt sie.** Ident liefert im Token ein Merkmal, ob das Konto unter der Pflicht steht; nur Ident kennt die Personengruppe (PP1) und führt den Schalter für Lernende (PL1). Der Anmeldedienst liefert `amr`. Das Modul weist die Anmeldung eines Kontos unter der Pflicht ohne Beleg ab: Es entsteht keine Sitzung im Modul, und die Meldung sagt in einfacher Sprache, dass ein Passkey nötig ist und wo er eingerichtet wird. Der Anmeldedienst selbst nimmt das Passwort weiter an; dabei kann dort eine Sitzung entstehen, aber kein Zugang zu einem Modul. Das Passwort bleibt Rückfall (PP-O3, unverändert); der Weg «Konten ohne Passwort im Anmeldedienst» ist nicht gewählt. Was für die Umsetzung noch festzulegen ist, steht in PP-O6; die Regeln dazu in PM1 bis PM8 (unten). Die Bestätigung einer Verknüpfung (§2 Schritt 3, §4) geschieht bei Konten unter der Pflicht mit dem Passkey statt mit dem Passwort. | Offen |
| PP9 | **Notfallkonten und Dienstkonten:** Für Notfallkonten gelten NK1 bis NK6 unverändert (gerätegebundener Passkey oder TOTP); empfohlen ist ein Sicherheitsschlüssel, versiegelt hinterlegt. Konten von Diensten (Dienst zu Dienst) sind nicht betroffen. | Offen |
| PP10 | **Übergang für bestehende Konten:** Die Pflicht wird je Instanz eingeschaltet (Einstellung `auth.passkey_required`; ab der Version des Core, die sie umsetzt, ab Werk ein). Im Modus mit Ident ist die Durchsetzung ab Werk aus, bis die Erprobung bestanden ist (PM7). Einschalten lässt sie sich nur, wenn mindestens ein Konto mit Admin-Recht einen Passkey hat und beide Notfallkonten bereit sind (Schutz vor Aussperren). Ab dann läuft eine Frist von **30 Tagen** (Einstellung, höchstens 90), für privilegierte Konten von **7 Tagen**. In der Frist fordert jede Anmeldung zur Einrichtung auf. Nach der Frist führt die Anmeldung mit dem alten Weg nur noch zur Einrichtung; alle anderen Funktionen sind gesperrt. Die **erste Einrichtung** verlangt neben dem Passwort den bestehenden TOTP oder, wo keiner besteht, einen einmaligen Link an die bisherige Adresse; die Person erhält eine Meldung. So genügt ein gestohlenes Passwort nicht, um das Konto zu übernehmen. Mit dem ersten Passkey wird das TOTP-Geheimnis des Kontos gelöscht; das Passwort bleibt als Rückfall (PP2) und ist, wo es kürzer als 15 Zeichen ist, bei dieser Gelegenheit neu zu setzen. Konten, die 90 Tage nach Ablauf der Frist noch keinen Passkey haben, werden deaktiviert und verlieren den TOTP; reaktiviert werden sie nur über PP6 (3). Wann ungenutzte Konten gelöscht werden, regelt das Core-Konzept. | Offen |
| PP11 | **Neue Konten** richten über den Aktivierungslink den Passkey ein und setzen ein Passwort als Rückfall (RG4, PP2). Die Einladung nennt vorab, was die Person braucht (Telefon oder Computer mit Bildschirmsperre, sonst Sicherheitsschlüssel). | Offen |
| PP12 | **Information:** Die Information der Betroffenen (PK3) wird ergänzt: Pflicht und Zweck, keine biometrischen Daten beim Modul, synchronisierte Passkeys liegen beim Anbieter des Geräts, Weg ohne privates Gerät (PP5), Vorgehen bei Verlust. Texte der Oberfläche in einfacher Sprache; die Abläufe sind nach WCAG 2.1 AA bedienbar. | Offen |
| PP13 | **Protokoll:** Einschalten der Pflicht, Einrichten und Entfernen eines Passkeys (auch über Wiederherstellungscode oder Rücksetz-Link), Löschen des TOTP, Erteilen, Verlängern und Ablauf einer Ausnahme sowie das Deaktivieren nach PP10 stehen im Sicherheitsprotokoll mit fester Feldliste (§4, letzte Regel zu AN6); Aufbewahrung 1 Jahr. | Offen |
| PP14 | **Betriebskonten:** Konten der Betreiberin bei Dritten und in der eigenen Verwaltung (Quellcode, DNS, Hosting, Paketregister, Geheimnisse, Verwaltung des Anmeldedienstes, Leitstand) nutzen Passkey oder Sicherheitsschlüssel, wo der Dienst es anbietet; sonst TOTP mit einem langen, einmaligen Passwort aus einem Passwortmanager, nie SMS. Die Konten sind persönlich, nicht geteilt. Wiederherstellungscodes liegen versiegelt und getrennt vom Gerät. Unbenutzte Konten und Tokens werden gelöscht. Die Liste der Konten liegt nicht im Repository; sie wird jährlich und bei jedem Personalwechsel geprüft. Für die Verwaltung des Anmeldedienstes gilt strenger PP15. | Offen |
| PP15 | **Verwaltung des Anmeldedienstes:** Wer den Anmeldedienst verwaltet, kann Konten, Anmelderegeln und Schlüssel aller Organisationen ändern. Darum gilt über PP14 hinaus: Volle Rechte haben höchstens **zwei** persönliche Konten. Das zweite ist nur ein Rückfall: Sein Sicherheitsschlüssel liegt versiegelt und getrennt vom ersten, es wird im Alltag nie benutzt, und jede Benutzung wird festgehalten, löst eine Meldung an eine Funktionsadresse aus und endet mit neuem Siegel. Der Schlüssel ist gerätegebunden und nicht synchronisiert (wie NK3); Wiederherstellungscodes bestehen dafür nicht. Wer das Siegel öffnen darf, legt der Betrieb vorab fest; öffnet es eine andere Person als die Inhaberin, wird der Schlüssel danach ersetzt. Beide melden sich nur mit Passkey oder Sicherheitsschlüssel an; für sie ist kein Passwort und kein TOTP eingerichtet. Ob der Anmeldedienst das auch erzwingen kann, ist ZU PRÜFEN (PP-O4). Wo der Dienst es erlaubt, dienen für die tägliche Arbeit Konten mit geringeren Rechten. Die Regel gilt für Konten von Personen; technische Zugänge von Diensten regelt der Betrieb und führt sie in derselben Überprüfung. Solche Zugänge dürfen in den Unterlagen des Betriebs mit ihrer Bezeichnung und ihrem Zweck stehen, nie mit ihrem Geheimnis; persönliche Konten stehen dort nur mit ihrer Funktion. Die Konten mit vollen Rechten, ihre Rechte und ihre Schlüssel werden **alle drei Monate** und bei jedem Personalwechsel geprüft, statt jährlich; das Ergebnis wird festgehalten, ohne Namen im Repository. Anmeldungen und Änderungen dieser Konten stehen im Protokoll des Anmeldedienstes; Aufbewahrung 1 Jahr (wie PP13). Ort der Hinterlegung und Namen stehen nicht im Repository. Die Notfallkonten der Module (NK1–NK6) sind nicht betroffen. | Offen |

**Offene Punkte**

| Nr. | Punkt | Vorschlag | Status |
| --- | --- | --- | --- |
| PP-O1 | Passkey-Pflicht für Lernende: Geräte der Schule statt eigener Geräte, Alter und Zyklus, geteilte Geräte im Unterricht, Rechte urteilsfähiger und volljähriger Lernender (RO22 c) | **Entschieden am 22.12.2026 (Kacheln):** Die Schule schaltet die Pflicht je Organisation ein, nur mit Gerät oder Schlüssel der Schule; Regeln in §3e (AN14, PL1–PL13) | Erledigt 🟢 |
| PP-O2 | Externe mit Selbstregistrierung in öffentlichen Modulen (z. B. Glossary-Community) | **Entschieden am 21.12.2026 (Kachel):** Sie sind von der Pflicht ausgenommen; für sie gilt §3 (zweiter Faktor nach Recht). Eingearbeitet in PP1. Die Auslegung im Entwurf war, dass die Pflicht gilt | Erledigt 🟢 |
| PP-O3 | Passwort bei Konten unter der Pflicht | **Entschieden am 21.12.2026 (Kachel):** Das Passwort bleibt als Rückfall für das Einrichten eines neuen Passkeys (ZF5 wie bisher); eingearbeitet in PP2, PP6, PP10 und PP11. Der Vorschlag war, es ganz wegzulassen | Erledigt 🟢 |
| PP-O5 | Zurücksetzen ohne Passwort: Genügt weiterhin **eine** Person (AN10)? Die Datenschutzprüfung vom 21.12.2026 verlangt, den Entscheid neu vorzulegen, weil er mit dem Passwort als Hürde gefällt wurde | **Entschieden am 21.12.2026 (Kachel):** Eine Person genügt für nicht privilegierte Konten, mit Link und Passwort oder Code nach PP6 und der Sperre nach Adressänderung; für privilegierte Konten bestätigt eine zweite Person. Eingearbeitet in PP6; ergänzt AN10 | Erledigt 🟢 |
| PP-O4 | Belege der Anbieter für eine phishingresistente Anmeldung (Zitadel, Entra ID) und ob Zitadel die Anmeldung ohne Passkey je Organisation sperren kann | **Geprüft am 22.12.2026** (EduKSX-Ident #118, Bericht `docs/pruefung/PRUEFUNG-118-passkeys-zitadel-schulkonten-2026-12.md` dort; Dokumentation und Quelltext von Zitadel v4.22.1): Zitadel kann die Anmeldung ohne Passkey weder je Organisation noch je Personengruppe sperren (Passkeys sind nur «erlaubt» oder «nicht erlaubt»). `acr` liefert es nicht. Beleg ist `amr` im ID-Token. Entra ID belegt mit `fido` in `amr` (optionaler Claim). Werte in §4, Tabelle «Belege je Anbieterart». **Entschieden am 22.12.2026 (Kachel): Weg A**, eingearbeitet in PP8. Offen bleibt die Erprobung auf test und im Testmandanten (Schritte T1 bis T6 des Berichts) | Im Test |
| PP-O6 | Umsetzung von Weg A (PP8) im Modus mit Ident | **Entschieden am 22.12.2026 (Kacheln, #309), Regeln PM1 bis PM8:** (a) Name des Merkmals «unter der Pflicht» und Eintrag im Schema der Claims: PM1, PM2; (b) Verhalten, wenn das Merkmal fehlt: PM3; (c) Übergang nach PP10 und Ort der Einrichtung, wenn der Passkey beim Anmeldedienst liegt: PM4, PM5. Unverändert auf test **ZU PRÜFEN** und Bedingung für das Einschalten (PM7): (d) die Einrichtung eines Passkeys beim Anmeldedienst darf nicht mit dem Passwort allein möglich sein (wie PP10; Schritt T8 des Berichts in EduKSX-Ident #118); (e) U2F als zweiter Faktor im Anmeldedienst ist abgeschaltet, sonst ist der Beleg nicht eindeutig (Schritt T2) | Im Test |

**Merkmal «unter der Pflicht» im Token von Ident (Nachtrag vom 22.12.2026, #309; zu PP-O6, entschieden per
Kacheln am 22.12.2026).** PP8 legt fest, dass Ident das Merkmal liefert und das Modul die Pflicht durchsetzt. PM1 bis PM8
beschreiben, wie das Merkmal heisst, was es bedeutet und wie ein Modul damit umgeht. Sie gelten nur im Modus mit Ident;
für lokale Konten und für Entra ID und Google ändert sich nichts. Grundlage sind die Vorschläge aus dem Plan zu
EduKSX-Core #402. Der `privacy-reviewer` hat PM1 bis PM8 am 22.12.2026 geprüft («unbedenklich mit Auflagen»); die
Auflagen sind eingearbeitet. Entschieden wurde wie vorgeschlagen: Fehlt das Merkmal, gilt das Konto als unter der Pflicht; Ident führt Frist,
Ausnahme und den Schalter für Lernende; Name, Ort, Einschalten und die Klarstellungen wie vorgelegt. Umgesetzt wird
in EduKSX-Core #396 und EduKSX-Ident #118.

| Nr. | Regel | Status |
| --- | --- | --- |
| PM1 | **Name und Ort:** Das Merkmal heisst `eduksx_passkey_required` und ist ein Wahrheitswert (`true` oder `false`) auf der obersten Ebene des **ID-Tokens**. Im Access-Token steht es nicht. Ein Modul liest es nur aus dem geprüften ID-Token, nie aus Userinfo, Access-Token oder Introspektion. Ob der Anmeldedienst es aus Userinfo heraushalten kann, ist ZU PRÜFEN (EduKSX-Ident #118); steht es dort, erfährt es nur die Person selbst. Im Schema der Claims (`spec/v1` und `spec/v2`) ist es beschrieben, aber **kein Pflichtfeld**: So bleiben Tokens von Servicekonten und Gästen, der lokale Baustein ohne Ident und Tokens älterer Fassungen gültig. Sobald Ident den Stand der Module kennt (PM6), liefert es das Merkmal nur noch an Module, die es durchsetzen; wie, regelt PD6 (#311). | Im Test |
| PM2 | **Bedeutung:** `true` heisst: Für dieses Konto verlangt das Modul **jetzt** den Passkey-Beleg nach §4. `false` heisst: Das Modul verlangt ihn nicht; es gilt §3 (zweiter Faktor nach Recht). Ident setzt das Merkmal in jedem ID-Token einer Person ausdrücklich auf einen der beiden Werte. Als Person gilt jedes Token, das nicht `actor: service` oder `actor: guest` trägt; in `spec/v1` jedes Token. Ident berechnet den Wert aus der Personengruppe (PP1), der eingeschalteten Pflicht (PP10), dem Schalter für Lernende (PL1), der Frist (PM4) und einer Ausnahme (PP7). Externe mit Selbstregistrierung (PP1) und Lernende ohne eingeschaltete Pflicht erhalten ausdrücklich `false`. Das Token nennt nie, woraus sich der Wert ergibt: keine Personengruppe, keine Frist, keine Ausnahme, kein zweites Merkmal. Servicekonten (PP9) und Gäste (Zugang ohne Konto) erhalten das Merkmal nicht; für sie gibt es keine Pflicht. | Im Test |
| PM3 | **Merkmal fehlt** **:** Das ist ein Fehler, kein Normalfall. Ist die Durchsetzung im Modul eingeschaltet (PM6) und fehlt das Merkmal im ID-Token einer Person, gilt das Konto als **unter der Pflicht** (sicherer Zustand). Ein Wert, der kein Wahrheitswert ist (z. B. der Text «true»), verletzt das Schema und zählt wie ein fehlendes Merkmal. Wer den Passkey-Beleg mitbringt, kommt weiterhin herein. Alle anderen sehen eine **eigene Störungsmeldung** («Die Anmeldung ist zurzeit gestört»), nicht die Aufforderung, einen Passkey einzurichten: Betroffen wären sonst auch Lernende ohne Pflicht und Personen mit Ausnahme. Das Modul zählt den Fehler im Betriebsprotokoll ohne Angabe zum Konto; ab einer Schwelle geht eine Meldung an die Funktionsadresse des Betriebs. Ist die Durchsetzung aus, bleibt ein fehlendes Merkmal ohne Wirkung. | Im Test |
| PM4 | **Frist und Ausnahme führt Ident:** Nur Ident kennt Konto, Personengruppe und den Zeitpunkt des Einschaltens. Ident liefert deshalb für bestehende Konten `true` erst **nach Ablauf der Frist** nach PP10 (30 Tage, privilegierte Konten 7 Tage) und `false` während einer Ausnahme nach PP7. Neue Konten (PP11) erhalten von Anfang an `true`. In der Frist fordert Ident selbst zur Einrichtung auf; eingerichtet wird der Passkey beim Anmeldedienst, weil er dort liegt. Auch das Deaktivieren nach 90 Tagen (PP10) ist Sache von Ident. Das Modul führt im Modus mit Ident weder Frist noch Ausnahme und kennt keinen Zeitpunkt. **Zweiter Faktor bei `false`:** Für ein Konto mit Ausnahme verlangt PP7 Passwort und TOTP, auch wenn es kein privilegiertes Recht hat. Das Modul kann das nicht verlangen, ohne den Grund zu kennen; Ident stellt deshalb sicher, dass der Anmeldedienst für ein Konto mit Ausnahme den zweiten Faktor verlangt. Ob das je Konto geht, ist ZU PRÜFEN (EduKSX-Ident #118); ein zweites Merkmal gibt es dafür nicht. Wie Ident auffordert und wie die erste Einrichtung ohne «Passwort allein» abläuft, legt der Plan zu EduKSX-Ident #118 fest (PP-O6 d). | Im Test |
| PM5 | **Auswertung im Modul:** Das Modul wertet das Merkmal genau dann aus, wenn es ein ID-Token aus einer **Anmeldung** oder aus einer **erneuten Bestätigung** für eine heikle Aktion (FA4) erhält. Es speichert den Wert nie (weder in der Sitzung noch im Stand der Claims noch am Konto), schreibt ihn in kein Protokoll, zeigt ihn nirgends an und gibt ihn nicht weiter. Das rohe ID-Token steht in keinem Protokoll; wo das Modul es für das Abmelden beim Anbieter aufbewahrt (`id_token_hint`), gilt §4c (AN18): verschlüsselt, nur für diesen Zweck und nie ausgewertet. In der Sitzung steht nur, welcher Beleg erbracht ist (FA3), nie «Pflicht ja oder nein». Beim stillen Erneuern des Tokens wertet das Modul das Merkmal nicht aus: Eine laufende Sitzung bleibt bis zu ihrem Ende bestehen (absolut höchstens 12 Stunden, §3); wechselt ein Konto in dieser Zeit auf `true`, greift die Pflicht bei der nächsten Anmeldung oder der nächsten heiklen Aktion, die ohnehin eine erneute Bestätigung verlangt (FA4). Aus Rollen, Personengruppe oder anderen Claims leitet das Modul nie ab, ob ein Konto unter der Pflicht steht. | Im Test |
| PM6 | **Schalter im Modul:** Im Modus mit Ident bedeutet die Einstellung `auth.passkey_required` im Modul nur: «Das Modul setzt das Merkmal durch.» Ob ein Konto unter der Pflicht steht, entscheidet allein Ident, auch für Lernende: `auth.passkey_required_students` (PL1) führt Ident, das Modul kennt diese Einstellung im Modus mit Ident nicht. Ist die Durchsetzung im Modul aus, wirkt das Merkmal dort nicht, weder für Erwachsene noch für Lernende; ist sie ein, gilt sie für jedes Konto mit `true`. Ident weist beim Einschalten der Pflicht (PP10, PL1) darauf hin, dass sie nur in Modulen mit eingeschalteter Durchsetzung wirkt. Das Modul zeigt den Stand der Durchsetzung in der Administration; Ausschalten verlangt eine frische Bestätigung mit Passkey und löst eine Meldung an die Funktionsadresse aus. Wie Ident den Stand erfährt und zeigt, regeln PD1 bis PD12 (#311); solange das nicht umgesetzt ist, steht diese Lücke als Restrisiko in der Folgenabschätzung. Für lokale Konten im Modus `mixed` gelten PP10 und PL1 unverändert im Modul. | Im Test |
| PM7 | **Einschalten der Durchsetzung:** Sie ist im Modus mit Ident **ab Werk aus** (anders als PP10 für lokale Konten), bis die Erprobung bestanden und in PP-O4 und PP-O6 vermerkt ist (EduKSX-Ident #118: Schritte T1, T2 und T8; EduKSX-Core #402: `prompt=login` beginnt eine neue Sitzung beim Anmeldedienst). Einschalten lässt sie sich nur, wenn (1) die Anerkennung des Faktors für Ident eingeschaltet ist (FA2); (2) die Person, die einschaltet, sich dafür frisch über Ident bestätigt und dieses Token das Merkmal enthält und den Passkey belegt (Beweis, dass Ident liefert, und Schutz vor Aussperren); (3) beide Notfallkonten bereit sind (PP10). Die Bedingungen gelten auch danach: Wer die Anerkennung des Faktors bei laufender Durchsetzung ausschalten will, erhält eine Warnung und bestätigt ausdrücklich; die Notfallkonten werden dabei erneut geprüft. Ohne Anerkennung endet die Durchsetzung nicht still: Das Modul weist dann alle Konten mit `true` ab, bis die Anerkennung wieder gilt oder die Durchsetzung ausdrücklich ausgeschaltet wird. Ein- und Ausschalten stehen im Sicherheitsprotokoll (PP13). | Im Test |
| PM8 | **Abweisung:** Fehlt einem Konto mit `true` der Beleg, entsteht keine Sitzung (PP8). Die Meldung sagt in einfacher Sprache, dass ein Passkey nötig ist, und führt zur Einrichtung beim Anmeldedienst. Im Sicherheitsprotokoll steht die abgewiesene Anmeldung mit fester Feldliste (PP13) und einem festen Grundcode, ohne den Wert des Merkmals und ohne Rohwerte aus `amr`; der Fall nach PM3 hat einen eigenen Code. Der Eintrag zeigt damit, dass das Konto unter der Pflicht stand; das ist für die Aufklärung nötig. Einträge zu erfolgreichen Anmeldungen nennen die Art des Belegs nicht, damit sich daraus kein `false` und keine Ausnahme ablesen lässt. Bei einer erneuten Bestätigung bleibt die Sitzung bestehen, die heikle Aktion findet nicht statt. | Im Test |

**Stand der Durchsetzung je Modul (Nachtrag vom 22.12.2026, #311; zu PM6 und PM1; entschieden per Kacheln am
22.12.2026).** PM6 liess offen, wie Ident erfährt, ob ein Modul die Durchsetzung eingeschaltet hat. PD1 bis PD12 regeln
das: Das Modul nennt den Stand im Steckbrief (S5), Ident liest ihn, zeigt ihn der Schule und liefert das Merkmal nur
noch an Module, die es brauchen. Die Regeln gelten nur im Modus mit Ident. Der Stand ist eine Angabe über das Modul,
nie über ein Konto. Entschieden wurde wie vorgeschlagen: drei Werte; der Stand steht im öffentlichen Steckbrief, die
Meldung mit Dienst-Token bleibt als Rückfall offen; die übrigen Regeln wie vorgelegt.

| Nr. | Regel | Status |
| --- | --- | --- |
| PD1 | **Angabe im Steckbrief:** Der Steckbrief (`/.well-known/eduksx-module.json`, [`spec/v1/module-manifest`](../spec/v1/module-manifest.schema.json)) erhält das freiwillige Feld `auth.passkey_enforcement` mit genau drei Werten: `off` (das Modul kennt das Merkmal, wertet es aber nicht aus), `ready` (das Modul ist bereit und verlangt das Merkmal von Ident, setzt aber noch nicht durch) und `on` (das Modul setzt durch, PM6). Fehlt das Feld, kennt das Modul das Merkmal nicht (ältere Fassung, Modul ohne Anmeldung über Ident); Ident behandelt das wie `off` und zeigt «kennt die Pflicht nicht». Das Feld nennt nur den Stand im Modus mit Ident; wie ein Modul lokale Konten behandelt (PP10), steht nicht im Steckbrief. Entschieden am 22.12.2026 (Kachel): drei Werte. | Im Test |
| PD2 | **Wahrer Stand:** Das Modul erzeugt den Wert aus der wirksamen Einstellung der Instanz, nicht aus einer festen Datei. Eine Änderung steht sofort im Steckbrief; er wird höchstens 5 Minuten zwischengespeichert. Gilt die Durchsetzung, weist das Modul aber mangels Anerkennung des Faktors alle Konten mit `true` ab (PM7), bleibt der Wert `on`. | Im Test |
| PD3 | **Reihenfolge beim Einschalten (ergänzt PM7):** Der Weg ist `off` → `ready` → `on`. Mit `ready` beginnt Ident, das Merkmal an diese Instanz zu liefern (PD6); das Modul wertet es in diesem Stand nicht aus und speichert es nicht (PM5 gilt). Der Schritt auf `on` verlangt unverändert die Bedingungen nach PM7; Bedingung (2) beweist dabei, dass Ident den Stand gelesen hat und liefert. Fehlt das Merkmal in diesem Token, bleibt der Stand `ready`, und die Meldung sagt, dass Ident den Stand noch nicht übernommen hat und wo er sich dort neu lesen lässt (PD4). Ausschalten führt direkt auf `off` (PM6: frische Bestätigung mit Passkey, Meldung an die Funktionsadresse). `ready` gilt höchstens 7 Tage: Folgt der Schritt auf `on` nicht, fällt das Modul von selbst auf `off` zurück, damit Ident das Merkmal nicht auf Dauer ohne Zweck liefert; Ident meldet den Rückfall (PD9). `ready` ein- und ausschalten ist keine heikle Aktion, steht aber im Sicherheitsprotokoll (PP13). | Im Test |
| PD4 | **Ident liest den Stand:** Ident liest den Steckbrief wie bisher (KONZEPT-IDENT IA7) je **Instanz**, nicht je Modul, und nur unter der Adresse, die für die Instanz in Ident hinterlegt ist (nur `https` mit geprüftem Zertifikat, keine Weiterleitung, nach der Namensauflösung keine privaten, lokalen oder Link-Local-Adressen, keine Zugangsdaten in der Anfrage, Antwort begrenzt in Grösse und Zeit, Prüfung gegen das Schema). Gelesen wird beim Eintragen der Instanz, danach mindestens alle 15 Minuten, unmittelbar bevor Ident die Übersicht nach PD5 zeigt, und auf Knopfdruck einer Person mit Admin-Recht («Stand neu lesen»); die beiden letzten Wege sind je Instanz auf einmal pro Minute begrenzt. Ident speichert je Instanz den zuletzt gelesenen Wert und den Zeitpunkt des letzten erfolgreichen Lesens. | Im Test |
| PD5 | **Anzeige in Ident:** Beim Einschalten der Pflicht (PP10, PL1) und dauerhaft in der Verwaltung der Organisation zeigt Ident je Instanz, die der Organisation zugeordnet ist, den Stand in einfacher Sprache: «setzt die Pflicht durch», «bereit, setzt noch nicht durch», «setzt die Pflicht nicht durch», «kennt die Pflicht nicht» (Feld fehlt) und «nicht erreichbar seit …» (mit dem zuletzt gelesenen Stand). Die Anzeige nennt den Stand nicht nur über Farbe (WCAG 2.1 AA). Setzt mindestens eine Instanz nicht durch, lässt sich die Pflicht trotzdem einschalten: Die Person bestätigt ausdrücklich, dass die Pflicht in den genannten Modulen nicht wirkt. Ein Sperren des Einschaltens gäbe einem einzelnen älteren Modul die Macht, die Pflicht für die ganze Schule zu verhindern. Die Bestätigung steht mit der Liste der Instanzen im Sicherheitsprotokoll von Ident (PL13, PP13), ohne Angaben zu Konten. | Im Test |
| PD6 | **Merkmal nur, wo es gebraucht wird (löst den letzten Satz von PM1 ein):** Ident liefert `eduksx_passkey_required` nur in ID-Tokens für Instanzen, deren zuletzt gelesener Stand `ready` oder `on` ist. Für alle anderen Instanzen steht das Merkmal nicht im Token; für sie ist das kein Fehler nach PM3, weil die Durchsetzung dort aus ist. Massgebend ist der Client der Instanz, für den das Token ausgestellt wird. Ob der Anmeldedienst das Merkmal je Client weglassen kann, ist ZU PRÜFEN (EduKSX-Ident #118); bis das belegt ist, liefert Ident das Merkmal wie bisher an alle Module (PM2), und PD6 gilt als nicht umgesetzt. | Im Test |
| PD7 | **Nie still aufhören:** Ein Modul im Stand `on`, das kein Merkmal erhält, zeigt allen Personen ohne Passkey-Beleg die Störungsmeldung (PM3). Ident hört deshalb nur dann auf zu liefern, wenn zwei gültige Lesungen des Steckbriefs im Abstand von mindestens 15 Minuten `off` nennen oder das Feld nicht mehr führen; den Wechsel meldet es sofort (PD9). So führt ein einzelner fehlerhafter Steckbrief (Rückfall der Fassung, Fehlkonfiguration) nicht zur Störung. Ist die Instanz nicht erreichbar oder der Steckbrief ungültig, gilt der zuletzt gelesene Stand weiter. Ist eine Instanz 90 Tage nicht erreichbar, entscheidet eine Person mit Admin-Recht, ob der Stand weiter gilt oder die Instanz entfernt wird. Nach dem Zurückspielen einer Sicherung von Ident und nach einem Wechsel der Fassung liest Ident alle Steckbriefe neu, bevor es einen gespeicherten Stand `off` anwendet; bis dahin liefert es das Merkmal an alle Instanzen. Im Zweifel liefert Ident also: Ein Merkmal zu viel ist der kleinere Schaden als eine gestörte Anmeldung. | Im Test |
| PD8 | **Selbstauskunft, keine Sicherheitsentscheidung:** Der Stand ist eine Angabe des Moduls über sich selbst und nicht signiert. Ident lockert seinetwegen nichts: Es ändert weder den Wert des Merkmals (PM2) noch Frist, Ausnahme oder Anforderungen an die Anmeldung. Der Stand steuert nur die Anzeige (PD5) und die Lieferung (PD6). Ident zeigt ihn als Meldung des Moduls («meldet: setzt durch»), nicht als geprüfte Tatsache; geprüft ist die Durchsetzung erst mit dem Konformitätstest des Core und der Erprobung (PM7). | Im Test |
| PD9 | **Rückfall wird gemeldet:** Wechselt eine Instanz einer Organisation mit eingeschalteter Pflicht von `on` auf einen anderen Wert, ist sie länger als 7 Tage nicht erreichbar, oder wird der Organisation eine Instanz neu zugeordnet, die nicht `on` meldet, meldet Ident das der Funktionsadresse der Organisation und zeigt es in der Übersicht (PD5), bis eine Person mit Admin-Recht es zur Kenntnis nimmt. Die Meldung des Moduls beim Ausschalten (PM6) bleibt; die Meldung von Ident fängt den Fall ab, dass das Modul sie nicht mehr senden kann. Die Meldung nennt nur Instanz, Stand und Zeitpunkt, keine Personen; die Kenntnisnahme steht mit der handelnden Person im Sicherheitsprotokoll (Aufbewahrung 1 Jahr, PP13). Jede Änderung des Stands steht im Betriebsprotokoll von Ident mit Instanz, altem und neuem Wert und Zeitpunkt, ohne Angaben zu Personen; Aufbewahrung höchstens 12 Monate. | Im Test |
| PD10 | **Öffentlich lesbar:** Der Steckbrief ist ohne Anmeldung lesbar (S5); damit ist auch der Stand öffentlich. Das ist vertretbar, weil er keine Personendaten enthält und wenig verrät, was sich nicht auch sonst zeigt: Wer ein gestohlenes Passwort hat, sieht beim ersten Versuch, ob das Modul durchsetzt, und die Fassung des Moduls steht ohnehin im Steckbrief. Wer viele Instanzen absucht, erhält allerdings ohne eigenen Versuch eine Liste der Instanzen ohne Durchsetzung. Deshalb gilt: Das Feld nennt nur diesen einen Stand, nie Fristen, Zahlen (Konten mit oder ohne Passkey, Ausnahmen), Organisationen oder den Zeitpunkt des Umschaltens; `sitemap.xml` und `robots.txt` verweisen nicht auf den Steckbrief, er wird mit `X-Robots-Tag: noindex` ausgeliefert, und der Abruf ist in der Häufigkeit begrenzt. Die öffentliche Liste bleibt ein Restrisiko für die Folgenabschätzung. Trägt die Folgenabschätzung dieses Restrisiko nicht, meldet das Modul den Stand stattdessen über eine angemeldete Schnittstelle an Ident (Rückfall, Variantenvergleich unten). | Im Test |
| PD11 | **Leitstand:** Der Leitstand darf den Stand aus dem Steckbrief je Instanz anzeigen (S5), damit der Betrieb Instanzen ohne Durchsetzung sieht. Zweck ist allein die Betriebssicherheit: Er zeigt nur den aktuellen Stand, nur Personen mit Betriebsrecht, ohne Verlauf und ohne Export; der Stand dient nicht dem Vertrieb und geht nicht an Dritte. | Im Test |
| PD12 | **Ohne Ident:** Ein Modul, das nicht über Ident anmeldet (lokal, Entra ID, Google), führt das Feld nicht. Im Modus `mixed` beschreibt es nur die Durchsetzung für Konten aus Ident. | Im Test |

**Variantenvergleich zu PD1, PD6 und PD10**

| Frage | Variante | Vorteil | Nachteil | Status |
| --- | --- | --- | --- | --- |
| Werte des Felds | **Drei Werte `off`, `ready`, `on` (gewählt am 22.12.2026, Kachel)** | Ident liefert das Merkmal erst, wenn das Modul es verlangt (Datenminimierung, PM1); PM7 (2) bleibt erfüllbar | ein Schritt mehr beim Einschalten; kurze Wartezeit, bis Ident den Stand gelesen hat | Im Test |
| | Zwei Werte `off`, `on`; Ident liefert an jedes Modul, das das Feld führt | ein Schritt weniger | Module mit `off` erhalten das Merkmal, ohne es zu brauchen; der Gewinn gegenüber heute ist klein | Verworfen |
| | Zwei Werte; Ident liefert nur bei `on` | kleinste Datenmenge | nicht umsetzbar: PM7 (2) verlangt das Merkmal vor dem Einschalten, und nach dem Einschalten gäbe es bis zum nächsten Lesen die Störung nach PM3 | Verworfen |
| Weg der Meldung | **Öffentlicher Steckbrief (gewählt am 22.12.2026, Kachel)** | Ident liest ihn schon (IA7); keine neue Schnittstelle, kein neues Recht; der Leitstand sieht den Stand auch | Stand ist öffentlich (PD10) | Im Test |
| | Meldung des Moduls an Ident mit Dienst-Token (neue Schnittstelle) | Stand ist nicht öffentlich; Absender ist belegt | neue Schnittstelle, neuer Scope, eigener Weg für Wiederholung und Ausfall; der Leitstand sieht den Stand nicht; ein Angreifer mit Passwort erfährt ihn trotzdem beim ersten Versuch. **Rückfall (Entscheid vom 22.12.2026, Kachel):** nicht umgesetzt; folgt, falls die Folgenabschätzung das Restrisiko aus PD10 nicht trägt | Offen |
| | Eintrag von Hand in Ident | kein technischer Weg nötig | veraltet unbemerkt; widerspricht dem Ziel von #311 | Verworfen |

Der `privacy-reviewer` hat PD1 bis PD12 am 22.12.2026 geprüft: «unbedenklich mit Auflagen». Die Auflagen sind
eingearbeitet (Frist für `ready` in PD3, Schutz beim Lesen in PD4, getrennte Anzeige in PD5, zwei Lesungen und 90 Tage
in PD7, Meldung bei neuer Instanz und Fristen in PD9, Schranken in PD10, Zweck in PD11). Keine Rechtsauskunft; nicht
geprüft sind die Umsetzung in Ident und im Core, ob der Anmeldedienst das Merkmal je Client weglassen kann
(EduKSX-Ident #118), und der Betrieb des Leitstands. Für die Folgenabschätzung bleiben als Restrisiken: die öffentliche
Liste von Instanzen ohne Durchsetzung (PD10), die ungeprüfte Selbstauskunft (PD8) und die Lieferung im Zweifel (PD7). Umgesetzt wird
in EduKSX-Core #413 und EduKSX-Ident #130 (beide `triage`).

**Prüfung Datenschutz (IDG Kanton Zürich)**

| Punkt | Beurteilung | Status |
| --- | --- | --- |
| Datenminimierung | Es fallen weniger Daten an: kein TOTP-Geheimnis mehr für diese Konten; je Passkey nur die Felder nach PK2. Der Passwort-Hash bleibt (PP-O3). Ein Passkey gilt nur für ein Modul und erlaubt kein Wiedererkennen über Dienste hinweg. | Erledigt 🟢 |
| Biometrie | Das Modul erhält keine biometrischen Daten (PK3); die Prüfung bleibt auf dem Gerät. | Erledigt 🟢 |
| Synchronisierte Passkeys | Der Schlüssel liegt beim Anbieter des Geräts (z. B. Apple, Google, Microsoft); seine Sicherheit hängt damit auch an der Wiederherstellung des privaten Kontos bei diesem Anbieter. Die Person wird informiert (PP12) und kann einen Sicherheitsschlüssel wählen (PP5). Auf Geräten und Konten, die die Schule verwaltet, kann ein Bearbeiten im Auftrag vorliegen (zu prüfen wie FA7). Ob für privilegierte Konten nur gerätegebundene Passkeys gelten sollen (heute PK5: zugelassen), ist mit der Folgenabschätzung zu entscheiden. | ZU PRÜFEN |
| Private Geräte | Freiwillig; die Schule stellt eine Alternative (PP5). Ohne diese Alternative wäre die Pflicht nicht verhältnismässig. | Offen |
| Ausnahmen | Kein Grund gespeichert (PP7), damit kein Hinweis auf die Gesundheit entsteht. | Offen |
| Kontoübernahme beim Zurücksetzen | Kein Zurücksetzen allein über das Postfach: immer Link und dazu Passwort oder Code (PP3, PP6), Sperre nach Adressänderung. Restrisiko «einzelne Admin» bleibt für nicht privilegierte Konten; privilegierte Konten brauchen eine zweite Person (PP-O5). | Offen |
| Passwort als Rückfall | Es bleibt ein Geheimnis, das gestohlen oder erraten werden kann. Allein öffnet es nichts: Es zählt nur zusammen mit einem Link, den erst das Zurücksetzen durch die Verwaltung auslöst, und nicht kurz nach einem Zurücksetzen per Mail (PP6). Restrisiko in der Folgenabschätzung ausweisen. | Offen |
| Kontoübernahme im Übergang | Erste Einrichtung nie mit dem Passwort allein (PP10). | Offen |
| Merkmal «unter der Pflicht» und `amr` (PP8, Nachtrag vom 22.12.2026) | Neu im Token steht je Konto ein Ja oder Nein. Es nennt weder Personengruppe noch Klasse noch einen Grund; bei Lernenden zeigt es, dass die Schule die Pflicht eingeschaltet hat. Das Modul braucht es nur für die Prüfung bei der Anmeldung und bei der erneuten Bestätigung; Es speichert, protokolliert und zeigt es nie (PM5). `false` kann auf eine Ausnahme nach PP7 hindeuten; deshalb nennt Ident nie einen Grund, und in der Frist steht bei allen Konten `false` (PM2, PM4). Von `amr` kommt nur das Ergebnis in die Sitzung, Rohwerte stehen in keinem Protokoll (FA3). Eine abgewiesene Anmeldung steht im Sicherheitsprotokoll mit fester Feldliste (PP13). Restrisiko: Der Anmeldedienst nimmt das Passwort weiter an; die Sitzung dort darf weder Zugang zu einem Modul noch das Einrichten eines Passkeys erlauben (PP-O6 d). Ein Eintrag «abgewiesen, Passkey fehlt» im Sicherheitsprotokoll zeigt, dass das Konto unter der Pflicht stand (PM8). Restrisiken: Schaltet die Schule die Pflicht in Ident ein und setzt ein Modul sie nicht durch, wirkt sie dort nicht (PM6); der zweite Faktor für Konten mit Ausnahme hängt am Anmeldedienst (PM4, ZU PRÜFEN). `privacy-reviewer` am 22.12.2026 zu PM1 bis PM8: «unbedenklich mit Auflagen», eingearbeitet; nicht geprüft sind das Verhalten von Zitadel (Userinfo, zweiter Faktor je Konto, Schritte T1, T2, T8) und die Pläne der Umsetzung. Keine Rechtsauskunft. | Offen |
| Unabhängige Prüfung | `privacy-reviewer` am 21.12.2026: «unbedenklich mit Auflagen»; die Auflagen sind in PP1, PP3, PP5 bis PP8, PP10, PP13 und in den Verweisen in §2 bis §4 eingearbeitet. Keine Rechtsauskunft; nicht geprüft sind Verträge der Anbieter, Weisungen der Schulen und die Betriebskonten. | Erledigt 🟢 |
| Folgenabschätzung | Folgenabschätzung des Core (Abschnitt zur Anmeldung) und Information der Betroffenen nachführen; ob ein Nachtrag zur Vorabkontrolle nötig ist, bleibt ZU PRÜFEN (wie §5). | Offen |

**Prüfung Bedienbarkeit**

| Punkt | Beurteilung | Status |
| --- | --- | --- |
| Alltag | Anmeldung mit Fingerabdruck, Gesicht oder PIN des Geräts; kein Passwort, kein Code zum Abtippen. Für die meisten kürzer als heute. | Erledigt 🟢 |
| Geteilte Geräte | Aufwendiger: Telefon mit QR-Code (braucht Bluetooth an beiden Geräten) oder Sicherheitsschlüssel (braucht einen freien Anschluss oder NFC). Vor der Einführung an einem Schulgerät zu erproben. | Offen |
| Erste Einrichtung | Die grösste Hürde. Braucht eine Anleitung mit Bildern je Gerätetyp, eine Übergangsfrist (PP10) und eine Ansprechperson an der Schule. | Offen |
| Verlust des Geräts | Zweiter Passkey oder Codes lösen es ohne die Verwaltung (PP3); sonst §3c. | Offen |
| Föderierte Anmeldung ohne Beleg | Zwei Schritte hintereinander (Anbieter, dann Passkey des Moduls). Lästig; entfällt, sobald der Anbieter den Beleg liefert (PP8). | Offen |
| Ältere Geräte und Browser | Geräte ohne Bildschirmsperre oder ohne WebAuthn brauchen einen Sicherheitsschlüssel oder eine befristete Ausnahme (PP7). | Offen |

### 3e. Passkey-Pflicht für Lernende (AN14, beschlossen 22.12.2026, #300)

Entscheid der projektverantwortlichen Person (Kacheln vom 22.12.2026, schliesst PP-O1): **Die Schule schaltet die
Pflicht für Lernende ein, und nur mit Gerät oder Schlüssel der Schule** (V3); die Lehrperson setzt am Gerät der
lernenden Person zurück (PL-O2); Lernende unter der Pflicht haben kein Passwort als Rückfall (PL-O6). Ohne
eingeschaltete Pflicht gilt für Konten, die ausschliesslich zur Personengruppe `student` gehören, §3 unverändert (PP1).
PL-O3 bis PL-O5 bleiben offen. Ausgangslage: Lernende haben nur Rechte auf eigene Daten (KONZEPT-ROLLEN RO4)
und keinen Zugang ohne Konto (RO22 c). Anders als Erwachsene haben sie oft kein eigenes Telefon im Unterricht, arbeiten
an geteilten Geräten, und die Volksschule darf von ihnen kein privates Gerät verlangen.

**Varianten**

| Nr. | Variante | Vorteile | Nachteile | Status |
| --- | --- | --- | --- | --- |
| V1 | **Keine Pflicht:** Es bleibt bei §3; ein Passkey ist freiwillig | kein Aufwand für Schulen, keine Hürde im Unterricht | Passwörter von Lernenden bleiben das schwächste Glied (erraten, weitergegeben, auf Listen notiert); kein Weg für Schulen, die mehr wollen | Offen |
| V2 | **Pflicht wie bei Erwachsenen** (PP1 ohne Ausnahme) | eine Regel für alle, stärkster Schutz | an geteilten Geräten nicht bedienbar (PP4 verlangt ein Telefon oder einen Schlüssel); setzt ein Gerät je Kind voraus; für jüngere Kinder nicht zumutbar; ohne Gerät der Schule nicht verhältnismässig | Offen |
| V3 | **Die Schule schaltet die Pflicht je Organisation ein**, und nur, wenn sie jeder lernenden Person ein persönliches Gerät oder einen Sicherheitsschlüssel stellt; ab Werk aus (PL1–PL13) | folgt der Ausstattung statt dem Alter; kein Geburtsdatum und keine Stufe je Konto nötig; Schulen mit persönlichen Geräten erhalten den vollen Schutz, die anderen verlieren nichts | zwei Zustände je Schule; die Schule muss entscheiden und einführen; ohne Pflicht bleibt das Passwort | Offen |
| V4 | **Fest nach Stufe:** Zyklus 1 und 2 nie, ab Zyklus 3 immer | klare, überall gleiche Regel | jedes Modul müsste die Stufe je Konto kennen (neues Merkmal aus der führenden Quelle); übergeht, ob Geräte vorhanden sind; Sonderfälle (gemischte Klassen, Übertritt) | Offen |

**Entscheid vom 22.12.2026 (Kachel, PL-O1): V3.** Sie ist die einzige Variante, die ohne zusätzliche Personendaten auskommt, an geteilten Geräten
nichts verlangt, was nicht geht, und trotzdem den Schutz ermöglicht, wo die Schule die Geräte dafür hat. Die folgenden
Regeln beschreiben V3. V1, V2 und V4 sind damit nicht gewählt.

| Nr. | Regel | Status |
| --- | --- | --- |
| PL1 | **Schalter:** Die Einstellung `auth.passkey_required_students` gilt je Organisation (Schule oder Schuleinheit) oder je Gruppe, die die führende Quelle schon liefert (z. B. Klasse), und ist ab Werk **aus**. Einschalten kann sie nur eine Person mit Admin-Recht der Organisation; sie bestätigt dabei, dass jede betroffene lernende Person ein persönliches, von der Schule verwaltetes Gerät oder einen Sicherheitsschlüssel der Schule hat. Das Modul erhebt dafür kein Geburtsdatum und keine neue Angabe zu Stufe oder Klasse; die vorhandene Klassenzuordnung wird für PL1, PL9 und PL12 genutzt, nicht neu erhoben. Massgebend bleibt die Personengruppe aus der führenden Quelle (PP1). Der Schutz vor Aussperren nach PP10 gilt auch hier. Im Modus mit Ident führt **Ident** den Schalter, nicht der Anmeldedienst (Zitadel kennt Einstellungen nur je Instanz oder Organisation, nicht je Gruppe); das Modul erfährt das Ergebnis über das Merkmal nach PP8. | Offen |
| PL2 | **Ohne Pflicht** gilt für Lernende §3 unverändert, auch für das Zurücksetzen. Ein Passkey ist freiwillig und nie Voraussetzung für eine Leistung. **Mit Pflicht** melden sich Lernende nur mit dem Passkey an (PP2). Sie haben **kein Passwort als Rückfall und keine Wiederherstellungscodes** (anders als PP2, PP3 und PP11; Entscheid vom 22.12.2026, PL-O6): Der Passwort-Hash wird mit dem ersten Passkey gelöscht, und an die Stelle von Rückfall und Codes tritt PL9. | Offen |
| PL3 | **Geräte:** Von Lernenden wird nie ein privates Gerät verlangt, auch kein privates Telefon. Der Passkey liegt auf dem persönlichen Gerät der Schule. Auf geteilten Geräten (Klassensatz, Computerraum) wird kein Passkey gespeichert (PP4); die Anmeldung über ein Telefon mit QR-Code ist für Lernende kein vorgesehener Weg. Wo es nur geteilte Geräte gibt, bleibt die Pflicht aus, oder die Schule gibt Sicherheitsschlüssel ab und trägt die Kosten, auch bei Verlust. | Offen |
| PL4 | **Benutzerverifikation ohne Zwang zur Biometrie:** Die PIN des Geräts genügt. Die Schule darf von Lernenden weder Fingerabdruck noch Gesichtserkennung verlangen. Das Modul erfährt nicht, wie geprüft wurde, und erhält keine biometrischen Daten (PK3). Die PIN ist persönlich und steht auf keiner Liste; dass die Geräteverwaltung der Schule eine PIN zurücksetzen kann, steht als Restrisiko in der Folgenabschätzung. | Offen |
| PL5 | **Synchronisierte Passkeys** lägen bei Lernenden im verwalteten Konto der Schule beim Anbieter des Geräts; dafür braucht die Schule einen Vertrag über das Bearbeiten im Auftrag mit diesem Anbieter (ZU PRÜFEN wie FA7). Bis das belegt ist (PL-O5), lässt das Modul für Konten von Lernenden nur **gerätegebundene** Passkeys zu (Merkmal «synchronisierbar» nach PK2). Ein privates Konto des Kindes bei einem Anbieter setzt die Schule nie voraus. Durchsetzen kann das nur, wer die Passkeys führt: das Modul selbst oder die Schule in der Geräteverwaltung. Liegen die Passkeys beim Anmeldedienst (Modus mit Ident), lässt sich «nur gerätegebunden» dort nicht einstellen (PL-O5). | Offen |
| PL6 | **Föderierte Anmeldung:** Meldet der Anbieter der Schule die Lernenden an (Modus `federated` oder `mixed`), gilt PP8 nur bei eingeschalteter Pflicht. Ohne Pflicht verlangt das Modul keinen eigenen Passkey nach der Anmeldung beim Anbieter. Im Modus `federated` setzt der Anbieter die Anmeldung zurück; PL9 gilt nur für Passkeys des Moduls. | Offen |
| PL7 | **Alter und Zyklus** prüft das Modul nicht. Der Leitfaden zur Einführung empfiehlt den Schulen: Zyklus 1 und 2 **aus**, möglichst ohne eigenes Konto im Modul oder mit Anmeldung am Schulgerät über den Anbieter der Schule; Zyklus 3 und Sekundarstufe II **ein**, sobald jede lernende Person ein persönliches Gerät oder einen Schlüssel der Schule hat. Ob auf der Sekundarstufe II auch eigene Geräte der Lernenden genügen, ist ZU PRÜFEN (#22). Die Freigabe je Modul nach RO4 bleibt. | Offen |
| PL8 | **Alle Lernenden, auch urteilsfähige und volljährige:** Die lernende Person richtet den Passkey selbst ein und verwaltet ihn selbst. Eltern und Erziehungsberechtigte erhalten weder den Passkey noch ein Recht zum Zurücksetzen noch eine Meldung über Anmeldungen. Eine Einwilligung der Eltern ist nicht vorgesehen, weil die Pflicht der Informationssicherheit dient (§ 7 IDG); die Rechtsgrundlage ist ZU PRÜFEN (#22). Für volljährige Lernende gibt es keine eigene Regel und kein Geburtsdatum: Es gilt die Einstellung ihrer Schule; hat das Konto eine weitere Personengruppe, gilt PP1. | Offen |
| PL9 | **Zurücksetzen im Schulalltag** (nur bei eingeschalteter Pflicht): Die lernende Person löst die Anfrage **am eigenen Gerät** aus; das Gerät zeigt eine kurze Kennzahl. Eine Lehrperson mit einem eigenen Recht (Name im Core-Konzept) sieht die Anfrage in ihrer Ansicht, vergleicht die Kennzahl am Gerät der lernenden Person und bestätigt mit frischem eigenem Faktor. Danach richtet die lernende Person auf demselben Gerät den neuen Passkey ein. Ein Code, der sich weitergeben liesse, entsteht nicht; die Anfrage gilt 15 Minuten und nur in der Sitzung, in der sie entstand. Bestätigen kann die Lehrperson nur für Konten, die ausschliesslich zu `student` gehören, und nur in Klassen, denen sie nach der führenden Quelle zugeordnet ist. Alle anderen Sitzungen des Kontos enden. Die Lehrperson setzt nie ein Passwort und sieht nie ein Geheimnis. Mitschülerinnen, Mitschüler und Eltern können nie bestätigen. **Abweichung von PP6:** Der Link an die bisherige Adresse entfällt, weil das Postfach von Lernenden meist an derselben Anmeldung hängt oder fehlt; an seine Stelle tritt die Anwesenheit am Gerät. Ausgleich: Jede Rücksetzung bleibt im Konto der lernenden Person dauerhaft sichtbar («zurückgesetzt am …»), steht im Sicherheitsprotokoll und geht immer, nicht erst bei Häufung, in einer täglichen Zusammenfassung an eine Funktionsadresse der Schule; die Zahl je Lehrperson und Tag ist begrenzt. Das Restrisiko «Lehrperson übernimmt das Konto einer lernenden Person» steht in der Folgenabschätzung. Ausserhalb des Unterrichts bleibt §3c (Verwaltung der Schule). Ob Lehrpersonen ohne Pflicht auch Passwörter von Lernenden zurücksetzen dürfen, ist ein eigener Entscheid zu §3 (PL-O4). | Offen |
| PL10 | **Übergang:** Die Frist nach PP10 beträgt 30 Tage (Einstellung, höchstens 90); die Einrichtung geschieht gemeinsam in der Klasse. Die **erste Einrichtung** verlangt das Passwort und die Bestätigung der Lehrperson nach PL9 (statt TOTP oder Mail-Link nach PP10, die Lernenden meist fehlen). Nach der Frist meldet das Passwort nicht mehr an; es zählt nur noch der Weg nach PL9. Konten von Lernenden werden **nicht** nach 90 Tagen deaktiviert (anders als PP10), damit niemand den Zugang zum Unterricht verliert. Bei Rückgabe, Tausch oder Reparatur des Geräts entfernt die Schule das Gerät, und der Passkey wird neu eingerichtet (PL9). | Offen |
| PL11 | **Ausnahmen** nach PP7 erteilt die Verwaltung der Schule, nicht die Lehrperson; es wird kein Grund gespeichert. Kann eine lernende Person sich nicht anmelden, bleibt der Unterricht möglich: Die Lehrperson stellt die Inhalte auf anderem Weg bereit. | Offen |
| PL12 | **Information und Einsicht:** Die Information richtet sich in einfacher, altersgerechter Sprache an die Lernenden und zusätzlich an die Eltern (Zweck, keine biometrischen Daten beim Modul, kein privates Gerät nötig, Vorgehen bei Verlust). Die Lehrperson sieht je Klasse nur, ob ein Passkey eingerichtet ist (ja oder nein), nicht wann, nicht auf welchem Gerät, nicht die letzte Nutzung (PK4), keine Ausnahmen und nicht die Zahl der Rücksetzungen je Kind. Anzeige und Protokoll dienen nicht der Beurteilung von Verhalten oder Leistung. | Offen |
| PL13 | **Protokoll:** Ein- und Ausschalten je Organisation mit der Bestätigung nach PL1 sowie jedes Zurücksetzen nach PL9 stehen im Sicherheitsprotokoll mit fester Feldliste; im Übrigen gilt PP13. Aufbewahrung 1 Jahr. | Offen |

**Offene Punkte**

| Nr. | Punkt | Vorschlag | Status |
| --- | --- | --- | --- |
| PL-O1 | Variante | **Entschieden am 22.12.2026 (Kachel):** V3, die Schule schaltet die Pflicht ein | Erledigt 🟢 |
| PL-O2 | Zurücksetzen durch die Lehrperson am Gerät der lernenden Person, ohne Link (PL9, Abweichung von PP6) | **Entschieden am 22.12.2026 (Kachel):** zugelassen wie in PL9, eine Lehrperson der Klasse genügt | Erledigt 🟢 |
| PL-O3 | Recht: Urteilsfähigkeit und Volljährigkeit (RO22 c), Biometrie bei Kindern, Unentgeltlichkeit der Volksschule bei Geräten und Schlüsseln | Fachperson (#22) | ZU PRÜFEN |
| PL-O4 | Lernende ohne Pflicht: Passwortlänge von 15 Zeichen (§3) für jüngere Kinder; Zurücksetzen des Passworts durch die Lehrperson | eigener Entscheid zu §3; bis dahin gilt §3 | Offen |
| PL-O5 | Passkeys in verwalteten Schulkonten der Anbieter (Apple, Google, Microsoft) für Minderjährige, an persönlichen und geteilten Geräten | **Stand 22.12.2026 nach der Dokumentation der Anbieter** (EduKSX-Ident #118, Bericht wie PP-O4): Alle drei bieten Passkeys in verwalteten Konten an; keiner beschreibt eine Sperre für Minderjährige. Apple legt sie im Schlüsselbund des verwalteten Accounts ab, Google synchronisiert über das Konto und lässt die Schule auf Sicherheitsschlüssel beschränken, Microsoft steuert je Gruppe über Passkey-Profile. Zitadel kann «nur gerätegebunden» (PL5, NK3) nicht durchsetzen. Offen: geteilte Geräte, Verträge über das Bearbeiten im Auftrag (Sache der Schule, wie FA7) und die Erprobung an einem Schulgerät je Anbieter (Schritt T7 des Berichts) | ZU PRÜFEN |
| PL-O6 | Lernende unter der Pflicht ohne Passwort als Rückfall und ohne Wiederherstellungscodes (PL2). Für Erwachsene wurde am 21.12.2026 entschieden, dass das Passwort bleibt (PP-O3) | **Entschieden am 22.12.2026 (Kachel):** kein Passwort als Rückfall und keine Codes; PL9 ersetzt den Rückfall, weil ein selten gebrauchtes Passwort bei Kindern auf Zetteln und Listen endet | Erledigt 🟢 |

**Prüfung Datenschutz (IDG Kanton Zürich)**

| Punkt | Beurteilung | Status |
| --- | --- | --- |
| Datenminimierung | Kein Geburtsdatum, keine Stufe und keine Klasse für die Pflicht (PL1); je Passkey nur die Felder nach PK2; die Lehrperson sieht nur ja oder nein (PL12). | Offen |
| Verhältnismässigkeit | Die Pflicht gilt nur, wo die Schule das Gerät stellt (PL1, PL3); ohne das wäre sie für Lernende nicht verhältnismässig. | Offen |
| Biometrie von Kindern | Kein Zwang, PIN genügt; das Modul erhält nichts davon (PL4). | Offen |
| Anbieter des Geräts | Synchronisierte Passkeys nur im verwalteten Schulkonto, mit Vertrag der Schule (PL5). | ZU PRÜFEN |
| Kontoübernahme beim Zurücksetzen | Eine Lehrperson genügt, aber nur am Gerät der lernenden Person und ohne übertragbaren Code; Ausgleich und Restrisiko nach PL9. | Offen |
| Eltern | Kein Zugriff der Eltern auf Anmeldung und Zurücksetzen (PL8). | ZU PRÜFEN |
| Unabhängige Prüfung | `privacy-reviewer` am 22.12.2026: «unbedenklich mit Auflagen»; die Auflagen sind in PL1, PL2 und PL4 bis PL10, PL12 eingearbeitet. Keine Rechtsauskunft; nicht geprüft sind Verträge, Geräteverwaltung und Funktionen der Anbieter. | Erledigt 🟢 |
| Folgenabschätzung | Folgenabschätzung je Modul und Information der Betroffenen mit der Umsetzung nachführen; ob ein Nachtrag zur Vorabkontrolle nötig ist, bleibt ZU PRÜFEN. §3 (Zeilen «Pflicht zum zweiten Faktor» und «Zurücksetzen»), PK7, ZF5 und PP1 sind nachgeführt. | Offen |

**Prüfung Bedienbarkeit**

| Punkt | Beurteilung | Status |
| --- | --- | --- |
| Persönliches Schulgerät | Anmeldung mit der PIN des Geräts; kein Passwort zum Abtippen. Für Lernende einfacher als heute. | Offen |
| Geteilte Geräte | Mit Passkey nur über einen Sicherheitsschlüssel; im Schulalltag verlustanfällig. Deshalb bleibt die Pflicht dort aus (PL3). | Offen |
| Vergessen und Verlust | In der Lektion lösbar, ohne Verwaltung, ohne Mail und ohne Code zum Abtippen (PL9); zu Hause erst über die Verwaltung der Schule. | Offen |
| Erste Einrichtung | Gemeinsam in der Klasse, mit Anleitung in Bildern je Gerätetyp; vor der Einführung an einer Klasse zu erproben. | Offen |
| Jüngere Kinder | Kein eigener Passkey empfohlen (PL7); lange Passwörter sind für sie ebenfalls schwer (PL-O4). | Offen |

## 4. Föderierte Anmeldung (BESCHLOSSEN)

- OIDC, Authorization Code mit PKCE, Prüfung von `state`, `nonce`, Signatur, Aussteller, Audience, Ablauf und Redirect-URI.
- Schlüssel des Kontos: `issuer` + `subject`; für Entra ergänzend `tid`/`oid`. Eine gleiche E-Mail-Adresse allein verknüpft nie.
  Ein Konto ist je Aussteller mit höchstens einer Identität verknüpft (§4a, AN16).
- Einen zweiten Faktor des Anbieters erkennt das Modul nur an, wenn `acr`/`amr` ihn belegen und die Anerkennung für diesen Anbieter freigegeben ist; sonst verlangt das Modul seinen eigenen (Ausnahme: Abweisen nach FA2).
- **Ident** liefert zusätzlich Organisationen und Rollen (Claims S1); **Entra/Google** liefern nur die Identität – Rollen vergibt das Modul (bzw. Zuordnung über Gruppen oder Domäne).
- Abmelden: RP-initiated Logout; Back-Channel-Logout, wo der Anbieter ihn bietet (Ident: ja). Die Sitzung im Modul
  endet zuerst, danach folgt die Abmeldung beim Anbieter; so bleibt keine Sitzung übrig, wenn der Anbieter ausfällt (AN6).
  Damit der Anbieter dabei nicht nachfragt, darf das Modul das ID-Token bis zum Abmelden aufbewahren (§4c, AN18).

Schärfungen zu Google und zum Faktor des Anbieters (AN11, beschlossen 18.12.2026):

| Nr. | Regel | Status |
| --- | --- | --- |
| FA1 | **Google** ist eine eigene Anbieterart mit festem Aussteller. Das Modul prüft den Claim `hd` gegen die freigegebenen Domänen und speichert ihn nicht. Eine E-Mail-Adresse wird weder gespeichert noch zum Verknüpfen genutzt. | Offen |
| FA2 | Die Anerkennung des Faktors ist je Anbieter **ab Werk aus**. Welche Werte in `acr`/`amr` als Beleg gelten, ist je Anbieterart fest hinterlegt (Tabelle «Belege je Anbieterart» unten). Liefert ein Anbieter keinen Beleg (Google), gilt immer der eigene Faktor des Moduls. Das ist die Mindestregel: Ein Modul mit besonders schützenswerten Daten darf eine Anmeldung über den Anbieter ohne belegten Faktor abweisen, statt den eigenen Faktor anzubieten (entschieden am 22.12.2026, #329; so die Registry). Voraussetzung ist, dass die Anerkennung des Faktors für diesen Anbieter eingeschaltet ist. Abgewiesen wird erst nach gültiger Anmeldung beim Anbieter, mit derselben Meldung, ob ein Konto besteht oder nicht, ohne Sitzung und ohne neue Daten. Die Meldung sagt, wie die Person den Faktor beim Anbieter einrichtet; im Sicherheitsprotokoll steht `login.failed` mit festem Fehlercode, ohne Rohwerte (FA3). | Offen |
| FA3 | Von `acr`/`amr` kommt nur das Ergebnis in die Sitzung; Rohwerte stehen in keinem Protokoll. | Offen |
| FA4 | Ein **frischer** Faktor über den Anbieter (heikle Aktionen) zählt nur nach erneuter Anmeldung mit `max_age` und geprüfter `auth_time`. | Offen |
| FA5 | Die Anfrage an den Anbieter bleibt minimal: nur die nötigen Scopes, kein `login_hint`. | Offen |
| FA6 | Das Abmelden steht im Sicherheitsprotokoll. | Offen |
| FA7 | Vertrag, Datenstandort und Zugriff aus dem Ausland bei Google und Microsoft sind vor dem Einschalten **ZU PRÜFEN** (Sache der Schule; Vorlage Rechtsgrundlagenanalyse im Core). | Offen |

**Belege je Anbieterart** (Nachtrag vom 22.12.2026, #307; Ergebnis von PP-O4). Die Werte stammen aus dem Quelltext von
Zitadel v4.22.1 und aus der Dokumentation der Anbieter; erprobt sind sie noch nicht.

| Anbieterart | Zweiter Faktor erfüllt (FA2) | Passkey-Pflicht erfüllt (PP8) | Frischer Faktor (FA4) | Status |
| --- | --- | --- | --- | --- |
| Ident (Zitadel) | `amr` enthält `mfa` | `amr` enthält `user` und `mfa`, weder `pwd` noch `otp`. Voraussetzung: U2F als zweiter Faktor ist im Anmeldedienst abgeschaltet | ohne Pflicht der Beleg der zweiten Spalte (`mfa`), für ein Konto unter der Pflicht der Beleg der dritten Spalte (Passkey); in beiden Fällen dazu `auth_time` nach Beginn der erneuten Anmeldung | Im Test |
| Entra ID | unverändert (nicht Teil dieses Nachtrags) | `amr` enthält `fido`. `hwk` (Windows Hello for Business) zählt vorerst nicht. `amr` ist ein optionaler Claim, den die Schule in der App-Registrierung einträgt; fehlt er, fehlt der Beleg | ohne Pflicht der Beleg der zweiten Spalte, für ein Konto unter der Pflicht `fido`; dazu `auth_time` (FA4) | Im Test |
| Google | kein Beleg | kein Beleg: immer der eigene Passkey des Moduls | kein Beleg | Erledigt 🟢 |

- `acr` liefern weder Zitadel (mit Login V2 leer, `acr_values` wirkungslos) noch Entra ID in v2.0-Tokens. Ein Modul
  erkennt den Faktor von Ident deshalb an `amr`, nicht an `acr=mfa` (Umsetzung EduKSX-Core #402).
- Bei Zitadel steht `amr` nur im ID-Token, nicht im Access-Token, nicht in Userinfo und nicht in der Introspektion.
- Ob ein Passkey gerätegebunden oder synchronisiert ist, zeigt kein Token. Bei Entra ID steuert es die Schule über
  Passkey-Profile je Gruppe.
- **Frischer Faktor, Klarstellung vom 22.12.2026 (#309):** Welcher Beleg bei einer heiklen Aktion zählt, hängt am
  Konto. Ohne Pflicht genügt der zweite Faktor (`mfa`). Für ein Konto unter der Passkey-Pflicht zählt nur der
  Passkey-Beleg (PP2, PP8); ein Passwort mit Code genügt dann nicht. Mit Ident zeigt das Merkmal im Token der erneuten
  Bestätigung, was gilt (PM5).
- Die Werte sind Eigenheiten des Anbieters und bleiben in dieser einen Tabelle je Anbieterart; ein Modul wertet sie
  nur an der Stelle aus, die FA2 beschreibt (FA3 gilt).

Schärfungen (AN6, beschlossen 17.12.2026; Herleitung in EduKSX-Core
[PLAN-OIDC-CLIENT-2026-12](https://github.com/MarkusKeller8200/EduKSX-Core/blob/main/docs/PLAN-OIDC-CLIENT-2026-12.md) §3):

- Der Client ist vertraulich. `state` und `nonce` gelten einmalig und sind an die Sitzung gebunden; nach der Anmeldung
  wird die Sitzungs-ID erneuert.
- Zulässige Algorithmen sind fest RS256 und ES256; `none` und HS\* werden abgelehnt. Die `kid` muss in der Schlüsselmenge
  des Anbieters stehen. Toleranz bei `exp` höchstens 60 Sekunden.
- Entra ID: Der Aussteller aus der Konfiguration wird gegen `tid` geprüft; «common» ist nicht erlaubt.
- Bestehende Konten bestätigen die Verknüpfung einmalig mit dem lokalen Passwort (§2), Konten mit Verwaltungsrechten
  zusätzlich mit dem zweiten Faktor; Konten unter der Passkey-Pflicht mit dem Passkey (§3d PP8). Die Bestätigung ist ratenbegrenzt; die Antwort verrät nicht, ob ein Konto besteht.
- Neue Konten legt nur das Modul an. Ohne Zuweisung entsteht kein Datensatz, bis F1 geklärt ist
  ([PLAN-S3-S6-S7-2026-12](PLAN-S3-S6-S7-2026-12.md) §5, D2). Als Zuweisung zählt auch die Zugangsrolle eines Moduls
  (KONZEPT-ROLLEN §8j, RO27).
- Sicherheitsprotokoll mit fester Feldliste: Ereignis (`login.succeeded`, `login.failed`,
  `identity.linked`, `identity.unlinked`, `identity.link_refused`), Zeitpunkt, Anbieter, interne Konto-ID, Fehlercode. Nie das
  Subjekt im Klartext, eine E-Mail-Adresse, ein Token oder Rohmeldungen des Anbieters. Aufbewahrung: 1 Jahr
  (entschieden 18.12.2026, #270); Freigabe und Ablehnung einer Registrierung 5 Jahre (RG10).
- Dieselbe Regel gilt für alle neuen Ereignisse der Stufe 2 (Abmelden, Notfallkonten, Passkeys, Registrierung,
  Benutzerverwaltung): feste Feldliste je Ereignis; nie Adresse, Hash, Kennung des Passkeys, Benutzerkennung,
  Bezeichnung, Token oder Adresse des Geräts. Die Nutzung eines Passkeys steht nur als Methode bei `login.succeeded`.

### 4a. Verknüpfung je Konto und Aussteller (AN16, BESCHLOSSEN 23.12.2026 – #336, EduKSX-Core #453)

Ein Konto gehört genau einer Person. Liesse es sich mit mehreren Identitäten desselben Ausstellers verknüpfen, wären
Handlungen am Konto keiner Person mehr zuzuordnen. Anlass: Bei der Erprobung auf test (nur erfundene Personen) war das
möglich; das Konzept nannte keine Höchstzahl.

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| VK1 | Höchstzahl | Ein Konto ist je Aussteller mit **höchstens einer** Identität (`issuer` + `subject`) verknüpft; wie bisher gehört eine Identität zu höchstens einem Konto. Das gilt für jeden Aussteller (Ident, Entra ID, Google). Verknüpfungen mit verschiedenen Ausstellern bleiben möglich. Geteilte Konten gibt es nicht | Offen |
| VK2 | Erzwungen in der Datenbank | Die Datenbank erzwingt VK1 (eindeutiger Index), nicht nur die Oberfläche; auch gleichzeitige Anfragen ergeben höchstens eine Verknüpfung | Offen |
| VK3 | Zweiter Versuch | Eine zweite Verknüpfung wird abgewiesen, die bestehende bleibt. Der Versuch steht im Sicherheitsprotokoll. Die Meldung nennt den Grund erst nach bestätigtem Konto (Passwort oder Passkey, §2) und nennt nie die bereits verknüpfte Identität. Vor der Bestätigung ist die Antwort dieselbe wie bei jeder fehlgeschlagenen Bestätigung, und die Versuche sind begrenzt | Offen |
| VK4 | Wechsel | Wer die Identität beim selben Aussteller wechselt, löst zuerst die bisherige Verknüpfung und verknüpft dann neu; ein Ersetzen in einem Schritt gibt es nicht. Die neue Verknüpfung wird wie jede erste bestätigt (§2). Hat die Kontoverwaltung gelöst, verknüpft die Person erst neu, wenn die Kontoverwaltung das freigegeben hat; die Freigabe gilt **7 Tage** und verfällt danach. Die Person wird über Lösen und Freigabe benachrichtigt. Ohne neue Verknüpfung gilt die Frist aus §2 Schritt 4 | Offen |
| VK5 | Lösen | Lösen verlangt eine frische Bestätigung am Konto, mit zweitem Faktor oder Passkey, wo das Konto darunter fällt. Es beendet sofort alle Sitzungen und Token aus dieser Verknüpfung. Die Person löst selbst nur, solange ihr ein anderer zulässiger Anmeldeweg bleibt; ob das so ist, weiss das Modul. Sonst löst die Kontoverwaltung, damit sich niemand aussperrt. Im Modus `federated` und für zugeordnete Organisationen im Modus `mixed` löst nur die Kontoverwaltung. Notfallkonten werden nie verknüpft (AN8). Lösen und neu Verknüpfen wecken keine ruhende Zuweisung (KONZEPT-ROLLEN MX6); Rollen kommen nur aus dem Token der neuen Identität (MX2) | Offen |
| VK6 | Kontoverwaltung | Kontoverwaltung ist, wer das Recht zur Benutzerverwaltung der Organisation hat. Sie handelt mit frischem Faktor (FA4) und nie am eigenen Konto | Offen |
| VK7 | Protokoll | Verknüpfen, abgewiesener Versuch, Lösen und Freigabe stehen im Sicherheitsprotokoll, mit den Feldern und der Aufbewahrung der übrigen Einträge zur Anmeldung (AN6) und der internen Konto-ID der handelnden Person, ohne E-Mail-Adresse und ohne Token. Die Identität steht nie im Klartext, höchstens als Verweis mit Salz (DB-Standard A7a Regel 10; wie KONZEPT-ROLLEN MX16) | Offen |
| VK8 | Bestehende mehrfache Verknüpfungen | Das Modul wählt nie von sich aus eine aus, auch nicht die älteste: Sonst behielte womöglich die falsche Person den Zugang. Die Migration mit dem eindeutigen Index bricht ab, wenn sie mehrfache Verknüpfungen findet, und nennt Anzahl und Prüfbefehl; sie lässt den Index nie still weg. Der Prüfbefehl nennt interne Konto-IDs, nie Kennungen der Identität, und löst nur auf ausdrückliche Angabe. Reine Testdaten werden so von Hand bereinigt. Bei echten Konten ruhen alle Verknüpfungen des Kontos zu diesem Aussteller, auch solange die Migration noch nicht gelaufen ist, bis die Kontoverwaltung mit der Person geklärt hat, welche gilt, und die übrigen gelöst hat | Offen |
| VK9 | Klärung | Die Person erfährt bei der Anmeldung den Grund des Ruhens und die zuständige Stelle. Die Kontoverwaltung sieht die betroffenen Konten nach frischem Faktor, ohne Speicherung und ohne Export (wie KONZEPT-ROLLEN MX19). Sie klärt innert **30 Tagen** (Frist ZU PRÜFEN); betrifft es das letzte Konto mit Admin-Recht, wird dieses zuerst geklärt | Offen |
| VK10 | Ereignisse des Ausstellers während des Ruhens | Meldet der Aussteller zu einer der Identitäten eine Sperre, wirkt sie auf das Konto (sichere Seite). Meldet er eine Löschung, entfällt nur diese Verknüpfung, nie das Konto, solange nicht geklärt ist, wem es gehört | Offen |
| VK11 | Handlungen aus der Zeit davor | Bestehende Einträge im Sicherheitsprotokoll bleiben unverändert. Je betroffenes Konto hält ein neuer Eintrag den Zeitraum fest, in dem Handlungen nicht eindeutig einer Person zuzuordnen sind; nachträglich zugeschrieben wird nichts. Die Auskunft an eine betroffene Person nennt diesen Umstand, ohne Angaben zur anderen Identität | Offen |
| VK12 | Aufteilung Core und Modul | Der Core stellt das Lösen als eine Funktion bereit: Bestätigung prüfen, Sitzungen und Token beenden, protokollieren. Das Modul liefert die Seite und beantwortet, ob ein anderer Anmeldeweg bleibt (`AccountResolver`). Bietet ein Aussteller keinen Back-Channel-Logout, beendet der Core die Sitzungen, die das Modul ihm nennt | Offen |
| VK13 | Bezeichnung des Kontos beim Verknüpfen | Vor dem Bestätigen einer Verknüpfung darf die Seite der Person zeigen, mit welchem Konto des Ausstellers sie verknüpft, damit sie nicht das falsche Konto verknüpft. Nur beim Anbieter Ident, je Installation einschaltbar, ab Werk aus. Gezeigt wird genau eine Angabe: die bestätigte E-Mail-Adresse des Ident-Kontos; fehlt sie oder ist sie nicht bestätigt, bleibt die Bezeichnung leer und der Ablauf läuft weiter. Die Angabe wird nur für den Vorgang des Verknüpfens angefordert, nie bei einer gewöhnlichen Anmeldung (FA5 gilt sonst unverändert), und nur der Person gezeigt, die sich dafür eben bei Ident angemeldet hat. Gezeigt wird nur das eben angemeldete Ident-Konto, nie eine bestehende Verknüpfung; beim abgewiesenen zweiten Versuch (VK3) erst nach bestätigtem Konto des Moduls. Angefordert wird nur der dafür nötige Scope. Sie liegt bis zur Bestätigung, höchstens 10 Minuten, verschlüsselt in der Sitzung und ist nach Bestätigung, Abbruch, Ablauf und Abmeldung weg; sie steht nie in Datenbank, Protokoll (VK7), Zwischenspeicher, Fehlermeldung, Adresse der Seite oder einem Analysewerkzeug. Sie dient nur der Anzeige: Konten werden nie über die Adresse gefunden, abgeglichen oder verknüpft, und das Modul übernimmt sie nicht ins Konto. Das flüchtige Halten in der Sitzung ist die einzige Ausnahme von der Regel, dass Profilangaben nicht in der Sitzung liegen (Core-Plan OIDC, AM18); sie gilt nur für Ident, FA1 bleibt für Google unverändert. Eingeschaltet wird die Anzeige vom Betrieb der Installation | Offen |

### 4b. Organisation einer Anmeldung über Ident (AN17, BESCHLOSSEN 23.12.2026 – #335)

Ein Token von Ident trägt Rollen für genau eine Organisation (KONZEPT-PLATTFORM, Claim `eduksx_roles`). Das Konzept
sagte bisher nicht, woran Ident diese Organisation erkennt. Wer im selben Modul bei mehreren Organisationen Rollen hat,
erhielt deshalb keine Rollen oder wurde abgewiesen, wenn das Modul die Organisation fest vorgibt (EduKSX-Core #439).

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| OA1 | Grundsatz | Ident bestimmt die Organisation einer Anmeldung. Nennt ein Modul eine erwartete Organisation, ist das eine Auswahl und nie eine Berechtigung: Rollen stellt Ident nur aus, wenn die Person in dieser Organisation für dieses Modul Zuweisungen hat. Heute erreicht ein solcher Wunsch Ident nicht; massgebend sind die Anwendung (OA2) und die Wahl der Person (OA3). §4b gilt für Personen; für Dienste gelten KONZEPT-ROLLEN DT1 und DT3 | Offen |
| OA2 | Eine Installation je Organisation (z. B. Registry) | Jede Installation hat in Ident eine eigene Anwendung je Organisation und Modul. Ident erkennt die Organisation an der Anwendung. Die Zuordnung von Anwendung zu Organisation liegt fest in Ident, kommt nie vom Aufrufer und wird nur vom Betrieb mit zweiter Person geändert, protokolliert. Eine Anwendung und ihr Geheimnis dienen nie zwei Organisationen | Offen |
| OA3 | Mehrere Organisationen je Installation (z. B. Glossary) | Die Person wählt die Organisation **in Ident**: Im Bereich der Person (KONZEPT-IDENT §3b, Vorschlag zu #345) steht je Installation eines Moduls, für welche ihrer Organisationen Ident das Token ausstellt («aktive Organisation»). Zur Wahl stehen nur bestätigte Zugehörigkeiten mit Zuweisungen für dieses Modul. Die Wahl verlangt eine Anmeldung bei Ident, gilt ab der nächsten Anmeldung im Modul und ist nie eine Berechtigung (OA1). Die Wahl ändert nur die Person selbst, nie Betrieb, Schule oder Modul; die Änderung verlangt eine frische Anmeldung mit zweitem Faktor oder Passkey und steht im Protokoll von Ident (Zeit, alte und neue Organisation), nicht zur Kontrolle von Verhalten oder Leistung. Die Wahl ändert nie Rechte, nur, welche Organisation das nächste Token trägt. Dasselbe gilt für das Portal von Ident selbst, wenn eine Person mehrere Schulen verwaltet. Die Person sieht, wann sie zuletzt gewählt hat und dass eine Änderung erst ab der nächsten Anmeldung gilt. Die Organisationsauswahl des Identitätsanbieters wird dafür nicht verwendet: Sie setzt voraus, dass das Konto in der Organisation der Schule liegt, die Konten liegen aber im Plattform-Bereich (KONZEPT-IDENT I14). Eine Anwendung je Organisation scheidet hier ebenfalls aus: Jede neue Schule bräuchte eine eigene Anwendung samt Geheimnis in derselben Installation. Das Modul bietet keine eigene Auswahl und keinen lokalen Rückfall an (KONZEPT-ROLLEN MX5); betroffene Personen werden vor dem Anschluss informiert. Die Oberfläche regelt das Konzept zum Portal in Ident (#345) | Offen |
| OA4 | Organisation nicht bestimmbar | Ident stellt nie ein Token ohne Rollen aus, als wäre alles in Ordnung, und rät nie eine Organisation, auch nicht «die erste». Geben weder die Anwendung (OA2) noch das Modul eine Organisation vor und hat die Person für dieses Modul nur in einer Organisation Zuweisungen, gilt diese; gesperrte Organisationen zählen nicht (MX13). Ist eine Organisation vorgegeben und hat die Person dort keine Zuweisung, stellt Ident kein Token aus, auch wenn sie anderswo eine hat. In allen übrigen Fällen gilt die Wahl der Person nach OA3; hat sie noch nicht gewählt oder ist die gewählte Organisation entfallen oder gesperrt, endet die Anmeldung mit einer Meldung, die auf die Wahl in Ident verweist. Ident wählt nie an ihrer Stelle: Bleibt nach einem Entzug oder einer Sperre nur noch eine Organisation, gilt nicht von selbst diese, die Person bestätigt neu. Ident prüft Zuweisung und Sperre bei jeder Ausstellung und Erneuerung. Einen Rückfall auf lokale Zuweisungen gibt es nicht (MX2) | Offen |
| OA5 | Prüfung im Modul | Das Modul prüft, dass die Organisation im Token der erwarteten entspricht, und weist sonst ab; es übernimmt nie Rollen für eine andere Organisation als die der Sitzung. Bei einer Installation je Organisation ist die erwartete Organisation in der Installation eigenständig hinterlegt und nie aus Token oder Anwendung abgeleitet. Bei mehreren Organisationen je Installation prüft das Modul, dass die Organisation des Tokens in der Installation geführt und nicht gesperrt ist (MX13), und bindet die Sitzung daran | Offen |
| OA6 | Wechsel der Organisation | Wer an zwei Organisationen Rollen hat, ändert zuerst die Wahl in Ident (OA3) und meldet sich dann neu an: Gewechselt wird nur über eine neue Anmeldung mit neuem Token; die bisherige Sitzung im Modul endet dabei. Eine geänderte Wahl wirkt nie auf eine laufende Sitzung. Eine Erneuerung des Tokens ändert die Organisation nie; weicht sie ab, endet die Sitzung. Ein Token trägt weiterhin genau eine Organisation, Rechte aus zwei Organisationen vereinigen sich nie (für Sperren gilt KONZEPT-ROLLEN MX13 unverändert) | Offen |
| OA7 | Datenminimierung | Eine Auswahl in Ident zeigt der Person nur ihre eigenen Organisationen mit Zuweisung für dieses Modul. Rollen nennt das Token nur für die eine Organisation. **ZU PRÜFEN:** Der Claim `eduksx_orgs` ist heute die Auswahlliste aller bestätigten Organisationen der Person (KONZEPT-PLATTFORM, #195); ob er für Personen auf die Organisation des Tokens beschränkt wird, wie für Dienste (DT1), ist noch zu entscheiden. Mit der Wahl in Ident braucht ein Modul die Liste nicht mehr für eine Auswahl. Ident speichert die Wahl je Person und Installation und sonst nichts dazu; sie wird gelöscht, wenn die Zuweisung oder das Konto entfällt, die Schule austritt oder die Installation endet, geht nie an Module oder in Auswertungen und steht in der Auskunft an die Person | Offen |
| OA8 | Meldung und Protokoll | Die Meldung an die Person lautet in allen Fällen nach OA4 und OA5 gleich, nennt keine Organisationen und verweist nur auf die Stelle der Installation und auf die Wahl in Ident; der Verweis lautet in allen Fällen gleich. Die abgewiesene Anmeldung steht im Sicherheitsprotokoll des Moduls, ohne Kennung aus Ident, ohne Token und ohne die abweichende Organisation (wie MX16; Felder und Aufbewahrung wie AN6). Ident protokolliert nach eigenen Regeln | Offen |
| OA9 | Organisation sichtbar | Führt eine Installation mehrere Organisationen, zeigt das Modul die Organisation der Sitzung auf jeder Seite gut sichtbar, vor allem vor dem Schreiben und Exportieren. Die Angabe stammt aus dem geprüften Token (MX2, MX12) | Offen |

### 4c. Abmelden beim Anbieter ohne Rückfrage (AN18, BESCHLOSSEN 23.12.2026 – #340, EduKSX-Core #456)

Ohne Hinweis auf die Sitzung zeigt der Anbieter nach dem Abmelden im Modul noch eine Auswahlseite. Wer das Fenster dann
schliesst, bleibt beim Anbieter angemeldet; auf einem geteilten Gerät ist das ein Risiko. Mit dem ID-Token als Hinweis
(`id_token_hint`) beendet der Anbieter die Sitzung sofort. §3d PM5 erwähnte das Aufbewahren bisher nur in einem
Nebensatz.

| Nr. | Regel | Inhalt | Status |
| --- | --- | --- | --- |
| AB1 | Zweck | Das Modul darf das ID-Token einer Sitzung aufbewahren, **nur** um es beim Abmelden dem Anbieter als Hinweis zu senden, der es ausgestellt hat. Es wertet daraus nie mehr etwas aus, zeigt nichts davon an und gibt es an niemanden sonst weiter. Das ist die einzige Ausnahme von den Regeln, nach denen Angaben aus dem ID-Token nicht gespeichert werden (PM5, FA1, FA3): Sie liegen dann unlesbar im verschlüsselten Token und nirgends sonst | Offen |
| AB2 | Umfang | Je Sitzung liegt höchstens ein ID-Token vor, das zuletzt erhaltene; ein neues ersetzt das alte. Access-Token werden dafür nicht aufbewahrt. Das Token wird für diesen Zweck nicht eigens erneuert | Offen |
| AB3 | Schutz | Das Token liegt bis zum Abmelden nur serverseitig und verschlüsselt, an die Sitzung gebunden; der Schlüssel liegt nicht in der Datenbank (wie beim Refresh-Token, KONZEPT-PLATTFORM «Refresh nur serverseitig»). Es steht nie im Klartext in der Sitzung, in einem Cookie, im Cache, in einem Protokoll oder in einer Fehlermeldung | Offen |
| AB4 | Dauer | Das Token wird mit dem Ende der Sitzung gelöscht, gleich aus welchem Grund: Abmelden, Ablauf, Widerruf, Abmeldung durch den Anbieter, Sperre, Lösen der Verknüpfung (§4a). Beim Abmelden wird es einmal gelesen und sofort gelöscht. Abgelaufene Sitzungen werden samt Token innert fester Frist bereinigt. Es überdauert die Sitzung nie und damit höchstens 12 Stunden (§3) | Offen |
| AB5 | Übermittlung | Der Hinweis steht nie in einer Adresse, weil das Token Angaben zur Person enthält und Adressen in Verläufen und Protokollen landen. **Vorrang hat der Weg von Server zu Server:** Beendet der Anbieter die Sitzung allein anhand des Hinweises, sendet das Modul ihn direkt an die fest hinterlegte Abmeldeadresse des Ausstellers, mit kurzer Zeitgrenze, nur über eine verschlüsselte Verbindung mit geprüftem Zertifikat und ohne Weiterleitungen zu folgen. Die Adresse stammt nie aus dem Token oder aus einer Abfrage zur Laufzeit. Als beendet gilt nur die ausdrückliche Erfolgsantwort, und das Token wird nie ein zweites Mal gesendet; das Token verlässt den Server dann nur zum Aussteller, und die Person kehrt direkt ins Modul zurück. Nur wo das nicht geht, geht der Hinweis über den Browser der Person, im Rumpf einer Anfrage; die Seite dafür ist nicht zwischenspeicherbar, enthält nichts anderes und sendet nur an dieselbe Abmeldeadresse. Nimmt der Anbieter den Hinweis auf keinem der beiden Wege an oder schlägt das Senden fehl, folgt der Weg ohne Hinweis; dann gilt AB7 | Offen |
| AB6 | Reihenfolge | Die Sitzung im Modul endet zuerst und endgültig (AN6). Fehlt das Token, ist es nicht lesbar oder antwortet der Anbieter nicht, bleibt sie beendet | Offen |
| AB7 | Hinweis an die Person | Kann das Modul die Sitzung beim Anbieter nicht ohne Rückfrage beenden, sagt es der Person nach dem Abmelden gut sichtbar, dass sie beim Anbieter noch angemeldet sein kann, und führt sie direkt zur Abmeldung dort. Auf geteilten Geräten ist das dann der einzige Schutz. Hat das Modul von Server zu Server abgemeldet, erfährt die Person, dass sie auch beim Anbieter abgemeldet ist; ob dessen Sitzung im Browser damit wirklich endet, ist Teil der Erprobung (AB9) | Offen |
| AB8 | Kein Anmeldename als Ersatz | Ein Hinweis mit dem Anmeldenamen (`logout_hint`) wird nicht verwendet: Das Modul erhält den Anmeldenamen heute nicht und soll ihn dafür nicht erhalten (Datenminimierung) | Offen |
| AB9 | Je Anbieter | Ob ein Anbieter den Hinweis braucht und annimmt und auf welchem Weg (AB5), ist je Anbieterart fest hinterlegt und erprobt, nie zur Laufzeit geraten. Für Ident ist der Weg von Server zu Server vorgesehen (Erprobung ZU PRÜFEN). Wo der Hinweis nichts bewirkt, wird kein Token aufbewahrt | Offen |
| AB10 | Protokoll und Sicherung | Das Abmelden steht wie bisher im Sicherheitsprotokoll, ohne Token. Aufbewahrte Token gehören nicht in Exporte. Liegen Sitzungsdaten eines Moduls in der Datenbank, liegt der verschlüsselte Eintrag auch in deren Sicherung; er ist ohne den Schlüssel nicht lesbar. Der Schlüssel liegt deshalb nie in derselben Sicherung. **ZU PRÜFEN:** Sitzungsdaten sind von der Sicherung ausgenommen oder werden nach dem Wiederherstellen verworfen (KONZEPT-DATENSICHERUNG), damit kein Token die Dauer aus AB4 überdauert; auch die Sicherung des Betriebs hält Schlüssel und Datenbank getrennt | Offen |
| AB11 | Kein Beleg | Ein aufbewahrtes Token gilt nie als Beleg einer Anmeldung oder eines Faktors. Seine Lebensdauer von 5 Minuten (KONZEPT-PLATTFORM) wird dafür nicht verlängert | Offen |

**ZU PRÜFEN** (Erprobung auf test, EduKSX-Core #456): Nach dem Quelltext des Anbieters hinter Ident nimmt dieser ein
abgelaufenes ID-Token als Hinweis an, auch ausserhalb der Adresse und von Server zu Server. Auf test ist das noch zu
bestätigen; bis dahin gilt für diesen Anbieter AB7.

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
- Passkey-Pflicht (§3d): Umsetzung über Folge-Issues (`triage`): Baustein «Anmeldung» in EduKSX-Core #396,
  Anmeldedienst in EduKSX-Ident #118, eigene Anmeldung des Glossary in EduKSX-Glossary #772. Status: Offen.
- Tests: Aussperr-Schutz (Umschalten ohne Probeanmeldung scheitert), Notfallkonto bei Ausfall des Anbieters, keine
  Verknüpfung über E-Mail, Passwortregeln, MFA-Pflicht nach Recht, Passkey-Pflicht (Anmeldung ohne Passkey führt nach
  der Frist nur zur Einrichtung, Ausnahme läuft ab, kein Zurücksetzen allein über einen Mail-Link).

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
| AN10 | Zweiten Faktor zurücksetzen | auch in der Benutzerverwaltung, eine Person genügt, mit ZF1–ZF7 (§3c); ändert §3 «nur per Befehl». Ergänzt am 21.12.2026: privilegierte Konten nur mit zweiter Person (§3d PP6) | BESCHLOSSEN 18.12.2026; ergänzt 21.12.2026 |
| AN11 | Google und Faktor des Anbieters | FA1–FA7 (§4) | BESCHLOSSEN 18.12.2026; FA7 ZU PRÜFEN |
| AN12 | Stufen der Anmeldung eines Moduls | Stufe 1: lokales Login mit Pflicht zum zweiten Faktor (TOTP). Stufe 2, vor dem Echtbetrieb: OIDC mit dem Mandanten der Schule (Entra ID) und MFA. Stufe 3: Ident als weiterer Anbieter. Eigenständige Module laufen ohne Ident. OFFEN: das Verhältnis zu AN1 (Anbieter optional), §2 (Modus `mixed`) und §3 (zweiter Faktor nach Recht, Passkeys als Faktor); bis zur Klärung gelten §2 und §3 | BESCHLOSSEN 18.12.2026 (#140); Einarbeitung **Im Test** (#229) |
| AN13 | Passkey-Pflicht | Alle Konten von Erwachsenen melden sich mit Passkey und Benutzerverifikation an, ebenso die Betriebskonten; Regeln PP1–PP15 (§3d). Lernende folgen später (PP-O1). Ändert §3 (Zeilen «Zweiter Faktor» und «Pflicht zum zweiten Faktor»), §3c ZF5 und ZF6 (ergänzt) und in AN12 die Stufe 1 (Passkey statt TOTP für Erwachsene) | BESCHLOSSEN 21.12.2026 (Kachel, #283); PP-O3 (Passwort bleibt als Rückfall) und PP-O5 (privilegierte Konten mit zweiter Person) und PP-O2 (selbst registrierte Externe ausgenommen) entschieden; PP-O1 entschieden am 22.12.2026 (AN14); PP-O4 ZU PRÜFEN |
| AN14 | Passkey-Pflicht für Lernende | Die Schule schaltet die Pflicht je Organisation oder Gruppe ein (`auth.passkey_required_students`, ab Werk aus), nur mit Gerät oder Schlüssel der Schule; Regeln PL1–PL13 (§3e). Zurücksetzen durch die Lehrperson am Gerät der lernenden Person, kein Passwort als Rückfall. Schliesst PP-O1; ergänzt §3 (Zeilen «Pflicht zum zweiten Faktor» und «Zurücksetzen»), PK7, ZF5 und PP1 | BESCHLOSSEN 22.12.2026 (Kacheln, #300); PL-O3 und PL-O5 ZU PRÜFEN, PL-O4 OFFEN |
| AN15 | Rollen je Sitzung mit Ident | Über Ident angemeldet gelten nur Rollen aus dem Token, lokal angemeldet nur lokale Zuweisungen; ein verknüpftes Konto hat lokal nur Grundrechte. Externe mit gekennzeichneter fachlicher Rolle melden sich in `mixed` weiter lokal an, mit zweitem Faktor (KONZEPT-ROLLEN §8h, RO25) | BESCHLOSSEN 22.12.2026 (Kacheln, EduKSX-Glossary #185 und #325); Fristen ZU PRÜFEN |
| AN16 | Verknüpfung je Konto und Aussteller | Höchstens eine Identität je Konto und Aussteller, von der Datenbank erzwungen; Wechsel nur über Lösen und neu Verknüpfen; bestehende mehrfache Verknüpfungen löst nie das Modul von sich aus auf (§4a, VK1–VK12) | BESCHLOSSEN 23.12.2026 (Kachel, #336) |
| AN17 | Organisation einer Anmeldung über Ident | Ident bestimmt die Organisation, der Wunsch des Moduls ist nur eine Auswahl. Eine Installation je Organisation: eigene Anwendung je Organisation und Modul. Nie ein Token ohne Rollen und nie raten; Wechsel nur über neue Anmeldung (§4b, OA1–OA9) | BESCHLOSSEN 23.12.2026 (Kachel, #335); OA3 entschieden am 23.12.2026 (Kachel, #335): Wahl in Ident; Inhalt von `eduksx_orgs` (OA7) ZU PRÜFEN |
| AN18 | Abmelden beim Anbieter ohne Rückfrage | Das Modul darf das letzte ID-Token der Sitzung verschlüsselt aufbewahren, nur als Hinweis beim Abmelden, nie in einer Adresse, gelöscht mit dem Ende der Sitzung (§4c, AB1–AB11) | BESCHLOSSEN 23.12.2026 (Kachel, #340); AB5 und AB9 um den Weg von Server zu Server ergänzt (Kachel zum Nachtrag, #340); Erprobung und Sicherung (AB10) ZU PRÜFEN |

## 7. Quellen

- NIST SP 800-63B-4 (Juli 2025), Passwörter und Authentifikatoren: <https://pages.nist.gov/800-63-4/sp800-63b/authenticators>
- W3C Web Authentication (WebAuthn): <https://www.w3.org/TR/webauthn-3/>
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
- 21.12.2026: AN13 – Passkey-Pflicht für alle Erwachsenen und die Betriebskonten beschlossen (Kachel, #283; Anlass
  Massnahme M6 und der Vergleich zum Schutz am Rand): §3d mit PP1–PP14, Prüfung Datenschutz und Bedienbarkeit;
  Lernende als offener Punkt PP-O1. Geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet;
  AN10 neu vorgelegt, PP-O5).
- 21.12.2026: PP-O3 entschieden (Kachel): Das Passwort bleibt als Rückfall für das Einrichten eines neuen Passkeys.
- 21.12.2026: PP-O5 entschieden (Kachel): Zurücksetzen mit einer Person, bei privilegierten Konten mit zweiter Person;
  ergänzt AN10.
- 21.12.2026: PP-O2 entschieden (Kachel): Externe mit Selbstregistrierung sind von der Passkey-Pflicht ausgenommen.
- 22.12.2026: PP-O1 – Varianten V1 bis V4 zur Passkey-Pflicht für Lernende mit Empfehlung V3 (Schalter je
  Organisation, nur mit Gerät oder Schlüssel der Schule) und Regeln PL1–PL13 als Vorschlag in §3e (#300).
  Geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet).
- 22.12.2026: PL-O1 entschieden (Kachel): Variante V3, die Schule schaltet die Pflicht für Lernende ein.
- 22.12.2026: PL-O2 entschieden (Kachel): Die Lehrperson setzt am Gerät der lernenden Person zurück, ohne Link (PL9).
- 22.12.2026: PL-O6 entschieden (Kachel): Lernende unter der Pflicht haben kein Passwort als Rückfall. Damit ist AN14
  beschlossen und PP-O1 geschlossen; §3, PK7, ZF5 und PP1 nachgeführt.
- 22.12.2026: Nachtrag zu PP8 (#307, Kachel: Weg A): Im Modus mit Ident setzt das Modul die Pflicht durch und prüft
  `amr`; Ident liefert das Merkmal «unter der Pflicht». PP-O3 bleibt. PP-O4 und PL-O5 mit dem Ergebnis aus
  EduKSX-Ident #118 eingetragen, Belege je Anbieterart in §4 hinterlegt, PL1 und PL5 ergänzt, PP-O6 neu (offene Punkte
  der Umsetzung).
- 22.12.2026: PD1 bis PD12 entschieden (Kacheln, #311): Stand der Durchsetzung der Passkey-Pflicht im Steckbrief
  (`auth.passkey_enforcement`: `off`, `ready`, `on`), Ident liest und zeigt ihn und liefert das Merkmal nur noch bei
  `ready` und `on`; Variantenvergleich; PM1 und PM6 verweisen darauf. Meldung mit Dienst-Token bleibt Rückfall.
- 22.12.2026: PP-O6 a bis c entschieden (Kacheln, #309): Merkmal `eduksx_passkey_required` im Token von Ident mit den Regeln PM1 bis
  PM8 (§3d), Klarstellung «Frischer Faktor» in §4, Schema der Claims in `spec/v1` und `spec/v2` ergänzt. Fehlt das
  Merkmal, gilt das Konto als unter der Pflicht; Ident führt Frist, Ausnahme und den Schalter für Lernende. Offen
  bleibt die Erprobung (PP-O6 d und e, PM7).
- 22.12.2026: AN15 (Kacheln, #325): Rollen je Sitzung mit Ident; Verweis in §2 auf KONZEPT-ROLLEN §8h.
- 22.12.2026: FA2 ergänzt (Kachel, #329): Der eigene Faktor des Moduls ist die Mindestregel; ein Modul darf ohne belegten Faktor abweisen.
- 23.12.2026: AN16 (Kachel, #336): höchstens eine Verknüpfung je Konto und Aussteller, neuer §4a (VK1 bis VK12), geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet); Umsetzung EduKSX-Core #453.
- 23.12.2026: AN17 (Kachel, #335): Organisation einer Anmeldung über Ident, neuer §4b (OA1 bis OA8), geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet; Inhalt von `eduksx_orgs` ZU PRÜFEN); OA3 offen bis zur Erprobung auf test.
- 23.12.2026: AN18 (#340, EduKSX-Core #456): Abmelden beim Anbieter ohne Rückfrage, neuer §4c (AB1 bis AB11), geprüft durch den `privacy-reviewer` («unbedenklich mit Auflagen», eingearbeitet); PM5 verweist darauf.
- 23.12.2026: AB5, AB9 und AB10 ergänzt (#340): Der Hinweis geht mit Vorrang von Server zu Server; der Schlüssel liegt nie in derselben Sicherung.
- 23.12.2026: OA3 entschieden (Kachel, #335): Die Person wählt die Organisation in Ident; die Organisationsauswahl des Anbieters scheidet aus (Konten im Plattform-Bereich, KONZEPT-IDENT I14). OA1 und OA4 bis OA8 angepasst, OA9 neu (Organisation der Sitzung sichtbar); geprüft durch den `privacy-reviewer` («mit Auflagen», eingearbeitet).
- 23.12.2026: PP15 (Kachel zu MarKusSX-Operation #323): Für die Verwaltung des Anmeldedienstes höchstens zwei persönliche Konten mit vollen Rechten, das zweite als versiegelter Rückfall; Überprüfung alle drei Monate statt jährlich (PP14); geprüft durch den `privacy-reviewer` («mit Auflagen», eingearbeitet).
- 23.12.2026: VK4 präzisiert (#336, EduKSX-Core #453): Die Freigabe zum neuen Verknüpfen gilt 7 Tage, wie im Core gebaut.
- 23.12.2026: VK13 (EduKSX-Core #455, EduKSX-Glossary #808): Die Seite zum Verknüpfen darf die bestätigte E-Mail-Adresse des Ident-Kontos zeigen, nur für diesen Vorgang und ohne Speicherung.
