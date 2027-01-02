# Leitfaden für Schulen: Anmeldung mit Passkey einführen

Entwurf vom 01.01.2027 (#522), Vorlage aus EduKSX-Architektur. Die Schule ergänzt die Angaben in `<…>`. Massgebend ist
[KONZEPT-ANMELDUNG](../KONZEPT-ANMELDUNG.md) §3d (Erwachsene) und §3e (Lernende). Status: In Arbeit. Die
rechtlichen Fragen sind beantwortet (#22, #544); die Rechtsgrundlage nennt die Schule.

**Vor dem Start:** Der Leitfaden gilt, sobald das Modul die Pflicht anbietet. Meldet sich die Schule über EduKSX-Ident an, liegt der
Passkey beim Anmeldedienst. Dort lässt sich die Pflicht erst einschalten, wenn die Erprobung bestanden ist (PM7). Für Lernende gibt
es mit Ident noch keinen Schalter (PL1). Der Betrieb sagt, was für die Schule gilt.

Ein Passkey ersetzt das Passwort bei der Anmeldung; das Gerät prüft die Person. Biometrische Daten erhält die Anwendung nicht (PK3).

## 1. Vorbereitung

| Schritt | Regel |
| --- | --- |
| Ansprechperson für Fragen und Verlust bestimmen: `<Name, Erreichbarkeit>` | §3d |
| Klären, wer kein eigenes Gerät einsetzt; Sicherheitsschlüssel (FIDO2) mit Reserve beschaffen | PP5 |
| Geteilte Geräte erfassen und eine Weisung erlassen: dort wird kein Passkey gespeichert | PP4 |
| Anmeldung mit Telefon (QR-Code, braucht Bluetooth) oder Sicherheitsschlüssel an einem Schulgerät erproben | PP4 |
| Zwei Notfallkonten und ein Admin-Konto mit Passkey bereitstellen; sonst lässt sich die Pflicht nicht einschalten | NK1, PP10 |
| Zwei Personen für die Kontoverwaltung bestimmen; Betroffene informieren (Abschnitt 6) | ZF10, PP12 |

## 2. Mitarbeitende, Behörden, Eltern

- **Kein Zwang zum privaten Gerät** (PP5). Wer keines einsetzen will oder kann, erhält als Mitarbeiterin, Mitarbeiter oder
  Behördenmitglied einen Sicherheitsschlüssel. Die Schule trägt die Kosten.
- Eltern und Externe nutzen ein eigenes Gerät oder einen eigenen Schlüssel. Ob die Schule einen abgibt: `<ja / nein>`.
- Wer keinen Passkey nutzen kann, verliert keine Leistung der Schule. Der Weg ohne Konto (Papier, Schalter, Telefon) bleibt.
- Synchronisierte Passkeys liegen beim Anbieter des Geräts (PK3, PK5). Eine befristete Ausnahme (höchstens 90 Tage, ohne Angabe eines Grundes) ist nicht für privilegierte Konten möglich (PP7).

## 3. Lernende

| Stufe | Empfehlung (PL7) |
| --- | --- |
| Zyklus 1 und 2 | Pflicht **aus**. Möglichst kein eigenes Konto im Modul oder Anmeldung am Schulgerät über den Anbieter der Schule |
| Zyklus 3 und Sekundarstufe II | Pflicht **ein**, sobald jede lernende Person ein persönliches Gerät oder einen Schlüssel der Schule hat |

- Die Pflicht ist ab Werk aus. Die Schule schaltet sie je Organisation oder Klasse ein (PL1).
- Von Lernenden wird nie ein privates Gerät verlangt. Auf geteilten Geräten wird kein Passkey gespeichert. Gibt es nur geteilte
  Geräte, bleibt die Pflicht aus, oder die Schule gibt Schlüssel ab und trägt die Kosten, auch bei Verlust (PL3).
- Die PIN des Geräts genügt. Fingerabdruck oder Gesichtserkennung verlangt die Schule nie. Die PIN steht auf keiner Liste (PL4).
- Auf der Sekundarstufe II dürfen Lernende freiwillig ihr eigenes Gerät nutzen, auch mit synchronisiertem Passkey. Ein Hinweis nennt die Ablage
  beim Anbieter des Geräts; die Schule bietet immer kostenlos einen Schlüssel an (PL7). Sonst nur Passkeys, die auf dem Gerät bleiben (PL5).
- Lernende ohne Pflicht melden sich wie bisher an (PL2). Ihr Passwort hat mindestens 15 Zeichen, am besten aus
  mehreren Wörtern. Vergisst ein Kind es, gibt die Lehrperson das Zurücksetzen am Gerät frei und das Kind setzt selbst ein
  neues. Die Schule führt keine Passwortlisten (PL-O4; Umsetzung offen).

## 4. Erste Einrichtung

| Wer | Ablauf | Regel |
| --- | --- | --- |
| Neue Konten | Über den Aktivierungslink Passkey einrichten und ein Passwort als Rückfall setzen | PP11 |
| Bestehende Konten | Innert 30 Tagen (privilegierte Konten: 7 Tage), mit Passwort und zweitem Faktor oder einem Link an die bisherige Adresse | PP10 |
| Danach | Zweiten Passkey auf einem anderen Gerät einrichten; die 8 Wiederherstellungscodes getrennt vom Gerät aufbewahren | PP3 |
| Lernende unter der Pflicht | Gemeinsam in der Klasse, mit Passwort; die Lehrperson bestätigt mit der Kennzahl am Gerät. Kein Passwort als Rückfall, keine Codes | PL2, PL9, PL10 |

Fristen gelten, wo das Modul die Passkeys führt; mit Ident informiert die Schule selbst über das Ende der Frist (PM4).

## 5. Verlust und Ersatz

| Fall | Vorgehen | Regel |
| --- | --- | --- |
| Gerät verloren, zweiter Passkey vorhanden | Mit dem zweiten anmelden, den verlorenen entfernen | PP6 |
| Nur Codes vorhanden | Code und Link an die bisherige Adresse, dann neuen Passkey einrichten | PP3 |
| Beides fehlt | Kontoverwaltung setzt zurück; Anfragen zu geschützten Konten persönlich oder mit Rückruf prüfen ([Merkblatt](MERKBLATT-PHISHING-SCHULEN.md)) | PP6, ZF11 |
| Lernende unter der Pflicht, im Unterricht | Anfrage am eigenen Gerät, Lehrperson bestätigt mit der Kennzahl | PL9 |
| Lernende unter der Pflicht, sonst | Verwaltung der Schule | PL9 |
| Rückgabe, Tausch oder Reparatur eines Schulgeräts | Gerät entfernen, Passkey neu einrichten | PL10 |
| Lernende Person kann sich nicht anmelden | Lehrperson stellt die Inhalte auf anderem Weg bereit | PL11 |

## 6. Information an die Eltern (Textbaustein)

> Guten Tag
> Ab `<Datum>` meldet sich Ihr Kind bei `<Anwendung>` mit einem Passkey an. Das schützt das Konto besser als ein Passwort. Ihr
> Kind braucht dafür nur das Gerät oder den Sicherheitsschlüssel der Schule, nie ein privates Gerät. Es genügt eine PIN.
> Fingerabdruck oder Gesichtserkennung verlangen wir nicht, und die Anwendung erhält keine biometrischen Daten.
> Ihr Kind richtet den Passkey in der Klasse ein und verwaltet ihn selbst. Geht etwas verloren, hilft die Lehrperson oder die
> Verwaltung. Fragen beantwortet `<Name, Erreichbarkeit>`.

Die Lernenden erhalten die Information in altersgerechter Sprache (PL12).

## 7. Checkliste

| Nr. | Aufgabe | Wer | Status |
| --- | --- | --- | --- |
| 1 | Weisung zu geteilten Geräten erlassen, Ansprechperson und Kontoverwaltung bestimmt | Schulleitung | Offen |
| 2 | Sicherheitsschlüssel und Geräte bereit | Verwaltung | Offen |
| 3 | Notfallkonten eingerichtet | Betrieb, Verwaltung | Offen |
| 4 | Mitarbeitende und Eltern informiert, Anleitung je Gerätetyp abgegeben | Verwaltung | Offen |
| 5 | Erprobung an einem Schulgerät und, für Lernende, an einer Klasse | IT der Schule, Lehrperson | Offen |
| 6 | Rechtsgrundlage der Schule genannt; private Geräte freiwillig, sonst stellt die Schule kostenlos Gerät oder Schlüssel (#544) | Schulleitung | Offen |
| 7 | Folgenabschätzung nachgeführt (PIN, Zurücksetzen durch die Lehrperson), Vorabkontrolle geklärt. Elternbrief und Einschalten erst nach Punkt 6 | Schulleitung, Fachperson | Offen |
| 8 | Pflicht eingeschaltet | Admin der Organisation | Offen |
