# Prüfauftrag: externer Sicherheitstest (#285)

Stand: 01.01.2027 · Status: Umfang und Bedingungen **BESCHLOSSEN** (Kachel, 01.01.2027) – Grundlage für Offerten. Kein Termin und kein Preis, bis ein Angebot vorliegt.

Grundlage: [API-Standard C10](KONZEPT-API-GUIDELINE.md) Nr. 3 (API-E30). Dieses Dokument enthält keine Befunde und keine Adressen;
Einzelheiten erhält die Prüfstelle nach Unterschrift der Vertraulichkeit auf einem geschützten Weg.

## 1. Umfang

| Nr. | Gegenstand | Schwerpunkt | Status |
| --- | --- | --- | --- |
| 1 | EduKSX-Ident | Anmeldung mit Passkey, Zurücksetzen, Einladungen, Token, Trennung der Organisationen | Offen |
| 2 | EduKSX-Registry | Rechte je Rolle, Klasse und Kind, Zugänge ohne Konto, Importe und Exporte, Trennung der Schulen | Offen |
| 3 | EduKSX-Core | wird in der Registry und in Ident mitgeprüft: Rechte, Sicherheitsprotokoll, Sitzungen | Offen |
| 4 | EduKSX-Glossary | kleiner Zusatz: öffentliche Seiten, Administration, Importe, Einbindung | Offen |

Nicht enthalten: Betrieb und Netz der Server, Täuschung von Personen, Überlastung, Fremdsysteme und Dienste von Dritten.

## 2. Bedingungen

| Nr. | Bedingung | Status |
| --- | --- | --- |
| 1 | Nur gegen test, mit erfundenen Daten und eigenen Testkonten je Rolle; nie gegen prod | Offen |
| 2 | Massstab OWASP ASVS 5.0 Level 2 und OWASP API Security Top 10; der Quellcode darf gelesen werden | Offen |
| 3 | Zeitfenster und Ansprechperson sind vorher schriftlich vereinbart, mit Abbruch jederzeit | Offen |
| 4 | Bericht mit Schweregrad und Weg zur Behebung, nur auf geschütztem Weg; nichts davon öffentlich | Offen |
| 5 | Nachtest der Befunde «kritisch», «hoch» und «mittel» im Preis enthalten | Offen |
| 6 | Setzt die Prüfstelle KI-Werkzeuge ein, nennt sie Anbieter und Ort; Zugangsdaten und Befunde gehen nicht an Anbieter ausserhalb der Vereinbarung | Offen |
| 7 | Löschung aller Unterlagen spätestens 90 Tage nach dem Nachtest, mit Bestätigung | Offen |
| 8 | Sitz und Bearbeitung in der Schweiz oder in einem Staat mit angemessenem Datenschutz | Offen |
| 9 | Trifft die Prüfstelle auf echte Personendaten, bricht sie sofort ab und meldet es; kritische Befunde meldet sie sofort, nicht erst im Bericht | Offen |
| 10 | Unterauftragnehmer nur mit Zustimmung; kein Training von KI mit unseren Unterlagen; Testkonten werden danach gelöscht | Offen |

## 3. Voraussetzungen für den Termin

| Schritt | Wer | Status |
| --- | --- | --- |
| Eigene Angriffstests nach C10 Nr. 5 eingerichtet und bestanden (EduKSX-Core #631, EduKSX-Registry #1047, EduKSX-Ident #245) | Agent nach Freigabe | In Arbeit |
| Zwei bis drei Offerten einholen | Projektverantwortliche:r | Offen |
| Anbieter, Kostenrahmen und Termin bestimmen | Projektverantwortliche:r | Offen |
| Testkonten und Zeitfenster bereitstellen | Betrieb | Offen |
| Befunde beheben und nachtesten, vor den ersten echten Daten; im Glossary sofort, weil es schon öffentlich läuft | Agent nach Freigabe | Offen |

## 4. Text für die Anfrage

> Guten Tag
>
> Wir entwickeln eine quelloffene Plattform für Schulen (Laravel, PostgreSQL, OpenID Connect) und suchen eine Prüfstelle für einen
> Penetrationstest vor dem ersten Einsatz mit echten Daten. Geprüft werden ein Anmeldedienst, eine Anwendung für Klasseneinteilung und
> Übertritt mit der gemeinsamen Bibliothek, dazu als kleiner Zusatz ein öffentliches Glossar. Getestet wird in einer Testumgebung mit
> erfundenen Daten, mit Zugang zum Quellcode, nach OWASP ASVS 5.0 Level 2. Umfang und Bedingungen liegen bei.
>
> Bitte nennen Sie uns Aufwand, Preis mit Nachtest, frühesten Termin und Referenzen aus Schule oder Verwaltung.
>
> Freundliche Grüsse

## 5. Verlauf

- 01.01.2027: Angelegt und Umfang beschlossen (#285).
