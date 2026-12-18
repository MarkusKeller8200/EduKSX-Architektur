# Ident: Anmeldung bei Ausfall der Brücke (Auflage Z2)

**Stand:** 18.12.2026 (EduKSX-Ident #62, Auflage Z2 aus [VERGLEICH-IDENT-2026-12.md](VERGLEICH-IDENT-2026-12.md), #191).
**Entscheid 18.12.2026:** V1, zwei Instanzen der Brücke ohne Zwischenspeicher (§8). Umsetzung nach den Massnahmen B1–B8.

**Status je Punkt:** Offen, In Arbeit, Im Test, 🟢 Erledigt.

## 1. Ausgangslage

| Punkt | Befund | Status |
| --- | --- | --- |
| Abhängigkeit | Zitadel ruft vor jedem Token und jeder Userinfo-Antwort die Brücke auf (Actions v2, `preuserinfo` und `preaccesstoken`, Ziel `POST /v1/zitadel/claims`). Die Brücke liefert `eduksx_orgs` und `eduksx_roles`. Mit `interruptOnError` bricht die Anmeldung ab, wenn die Brücke nicht antwortet (PoC P4) | 🟢 Erledigt |
| Was der Endpunkt tut | Er liest nicht nur: Beim ersten Aufruf legt er das Konto an und verknüpft ein Edulog-Konto mit der Kennung aus Zitadel. Die Claims rechnet er bei jedem Aufruf frisch aus den bestätigten Zugehörigkeiten | 🟢 Erledigt |
| Zustand der Brücke | Die Brücke hält keinen Zustand im Prozess. Auch der Wiederholschutz der Signaturen liegt in der Datenbank. Mehrere Instanzen können deshalb dieselbe Datenbank nutzen | 🟢 Erledigt |
| Betrieb | Weder Zitadel noch die Brücke laufen heute auf test oder prod (MarKusSX-Operation #186, Z3, noch `triage`). Zielwert Verfügbarkeit Ident: 99,9 % (KONZEPT-PLATTFORM) | 🟢 Erledigt |
| Fristen | Access Tokens gelten höchstens 5 Minuten. Sperren wirken sofort ab Eingang der Meldung, spätestens nach dem Abgleich des Sperrstands (höchstens 1 Minute); ist Ident nicht erreichbar, für normale Rechte spätestens mit dem Tokenablauf (Rollenkonzept R18, R38) | 🟢 Erledigt |

Folge der kurzen Tokens: Nicht nur neue Anmeldungen hängen an der Brücke, sondern auch jede Erneuerung eines Tokens.
Fällt die Brücke ganz aus, verlieren auch angemeldete Personen nach höchstens 5 Minuten den Zugang.
(Annahme: Zitadel ruft das Ziel auch bei der Erneuerung auf. Auf test zu bestätigen. Status: Offen.)

## 2. Was ein Ausfall sein kann

| Nr. | Fall | Beispiel |
| --- | --- | --- |
| U1 | Prozess oder Container der Brücke steht | Absturz, Speicher voll, Neustart |
| U2 | Einspielen einer neuen Version | Container wird ersetzt, Migration läuft |
| U3 | Brücke antwortet, aber zu langsam | Datenbank überlastet, Verbindung hängt |
| U4 | Datenbank der Brücke steht | PostgreSQL nicht erreichbar |
| U5 | Ganzer Host steht | trifft Zitadel gleich mit, wenn beide auf demselben Host laufen |

## 3. Varianten

### V1: Zwei Instanzen der Brücke

Zwei gleiche Container der Brücke hinter dem Proxy, beide an derselben Datenbank. Der Proxy prüft die Instanzen
laufend und schickt Aufrufe nur an gesunde. Das Ziel in Zitadel erhält ein kurzes Zeitlimit. Neue Versionen werden
nacheinander eingespielt. Steht keine Instanz, bricht die Anmeldung ab wie heute.

- Deckt U1, U2 und U3. Deckt U4 nicht (gemeinsame Datenbank) und U5 nur, wenn die Instanzen auf zwei Hosts laufen.
- Kein neuer Code in der Brücke für den Ausfall selbst. Nötig: Zustandsabfrage für den Proxy, Migrationen so, dass
  alte und neue Version kurz nebeneinander laufen können, Anlegen des Kontos beim ersten Aufruf fest gegen
  gleichzeitige Aufrufe (der eindeutige Schlüssel auf Aussteller und Kennung besteht bereits).
- Claims sind immer aktuell. Es gibt keine zweite Ablage von Rollen.

### V2: Zwischenspeicher der Claims

Die letzte Antwort der Brücke je Konto wird kurz aufbewahrt und bei einem Ausfall wiederverwendet. Zitadel selbst
kann das nicht. Der Speicher müsste also vor der Brücke sitzen (eigener kleiner Dienst oder Proxy mit Speicher), sonst
fällt er mit ihr aus.

- Deckt U1 bis U4, aber nur für Personen, deren Claims gerade im Speicher liegen. Bei einer Gültigkeit von 5 Minuten
  sind das jene, die in den letzten 5 Minuten ein Token erhalten haben. Wer neu kommt, bleibt draussen; nach 5 Minuten
  Ausfall alle.
- Eine längere Gültigkeit würde mehr überbrücken, verletzt aber R18: Entzüge und Sperren einer Zugehörigkeit kämen
  bis zur Gültigkeit des Speichers plus Tokenlaufzeit zu spät.
- Der erste Aufruf (Konto anlegen, Edulog verknüpfen) lässt sich nicht aus dem Speicher bedienen.
- Neuer Bestandteil mit Personendaten (Rollen je Konto), eigenem Schlüssel für die Signaturprüfung, Löschregeln und
  Tests.

### V3: Ohne Claims durchlassen

`interruptOnError` aus: Antwortet die Brücke nicht, stellt Zitadel das Token ohne `eduksx_orgs` und `eduksx_roles`
aus. Die Anmeldung gelingt, aber kein Modul gewährt Zugang; die Person sieht «Zugang wartet auf Bestätigung», was
in diesem Fall falsch ist.

- Erfüllt Z2 dem Wortlaut nach, hilft aber niemandem beim Arbeiten.
- Sicher gegenüber Sperren (ohne Rollen kein Zugang), kein neuer Bestandteil.
- Nur sinnvoll, wenn die Module den Fall erkennen und eine passende Meldung zeigen. Das wäre eine Änderung am
  Claim-Vertrag (S1) und an `eduksx/core`.
- Das genaue Verhalten von Zitadel in diesem Fall ist in dessen Doku nicht beschrieben. Status: Offen (auf test prüfen).

### V4: V1 und V2 zusammen

Zwei Instanzen und zusätzlich der Zwischenspeicher für U4. Höchste Abdeckung, aber Aufwand und Nachteile von V2 bleiben
vollständig bestehen.

## 4. Vergleich

Reihenfolge der Kriterien nach Projektgrundsatz.

| Kriterium | V1 Zwei Instanzen | V2 Zwischenspeicher | V3 Ohne Claims | V4 Beides |
| --- | --- | --- | --- | --- |
| Datenschutz | keine neue Ablage, Rechte immer aktuell | zweite Ablage von Rollen; veraltete Rechte möglich | keine neue Ablage | wie V2 |
| Sperren (R18) | eingehalten: jedes Token wird frisch berechnet | nur mit Gültigkeit weit unter 5 Minuten und Leeren bei jeder Sperre | eingehalten | wie V2 |
| Bedienbarkeit bei U1 bis U3 | Anmeldung läuft weiter, niemand merkt etwas | läuft weiter für kürzlich Angemeldete, sonst Abbruch | Anmeldung gelingt, Zugang fehlt, Meldung irreführend | läuft weiter |
| Bedienbarkeit bei U4 | Abbruch | wie oben, höchstens 5 Minuten | wie oben | wie V2 |
| Geschwindigkeit | unverändert; kurzes Zeitlimit verhindert hängende Anmeldungen | Treffer im Speicher minimal schneller, fällt nicht ins Gewicht | unverändert | unverändert |
| Wartbarkeit | Sache des Betriebs: zweiter Container, Zustandsprüfung, Einspielen nacheinander | neuer Bestandteil mit eigener Logik, schwer zu testen | eine Einstellung, dafür Änderung an S1 und Core | am aufwendigsten |
| Aufwand (Schätzung, nicht gemessen) | klein | mittel bis gross | klein in Ident, mittel im Core | gross |

Einordnung von U4 und U5: Zitadel braucht selbst eine Datenbank und läuft vorerst auf einem Host. Steht PostgreSQL oder
der Host, gibt es ohnehin kein Token. Die Brücke muss also nicht verfügbarer sein als Zitadel. Liegen beide Datenbanken
im selben PostgreSQL und sind sie gleich gesichert (Z3), ist U4 kein zusätzliches Risiko der Brücke.

## 5. Empfehlung

**V1: zwei Instanzen, kein Zwischenspeicher, bei Totalausfall keine Anmeldung.** Begründung:

1. V1 deckt die häufigen Fälle (Absturz, Einspielen, Hänger) ohne neue Ablage von Personendaten und ohne Abstrich bei
   den Sperren.
2. Der Zwischenspeicher bringt wegen der 5-Minuten-Tokens fast nichts: Er überbrückt höchstens 5 Minuten und nur für
   gerade aktive Personen. Mehr geht nur gegen R18. Datenschutz geht der Bedienbarkeit vor.
3. Die verbleibenden Fälle (Datenbank, Host) treffen Zitadel gleichermassen und gehören in den Betrieb (Z3).

Damit V1 trägt:

| Nr. | Massnahme | Wo | Status |
| --- | --- | --- | --- |
| B1 | Zwei Instanzen der Brücke hinter dem Proxy, Zustandsprüfung je Instanz, Einspielen nacheinander | MarKusSX-Operation (mit Z3, #186) | Offen |
| B2 | Zustandsabfrage der Brücke, die auch die Datenbank prüft, ohne Personendaten in der Antwort | EduKSX-Ident #62 | Offen |
| B3 | Zeitlimit des Ziels in Zitadel kurz (Vorschlag 2 Sekunden), `interruptOnError` bleibt an | Einrichtung Zitadel | Offen |
| B4 | Migrationen der Brücke abwärtsverträglich (alte und neue Version laufen kurz nebeneinander) | EduKSX-Ident, Regel | Offen |
| B5 | Erstes Anlegen des Kontos fest gegen gleichzeitige Aufrufe zweier Instanzen, mit Test | EduKSX-Ident #62 | Offen |
| B6 | Totalausfall: Anmeldung bricht ab; prüfen, was die Anmeldeseite zeigt, und wenn nötig verständliche Meldung | EduKSX-Ident #62, Login V2 | Offen |
| B7 | Überwachung: Ausfall einer Instanz meldet sich, bevor die zweite auch steht | MarKusSX-Operation (Z3) | Offen |
| B8 | Datenschutzprüfung des Plans durch den `privacy-reviewer` vor der Umsetzung | EduKSX-Ident #62 | Offen |

## 6. Verhalten bei Sperren

Gilt für die Empfehlung V1. Kein neuer Entscheid, sondern Anwendung von R18 und R38.

| Fall | Verhalten | Status |
| --- | --- | --- |
| Konto gesperrt | Die Sperre wird in Zitadel gesetzt. Zitadel stellt dann kein Token aus, unabhängig von der Brücke. Meldung an die Module nach S4 (EduKSX-Ident #9, #10) | Offen |
| Zugehörigkeit oder Rolle entzogen | Die Brücke rechnet die Claims bei jedem Token neu; der Entzug wirkt mit dem nächsten Token, spätestens nach 5 Minuten. Sicherheitsbedingte Entzüge zusätzlich über den Sperrstand im Core (R38) | Offen |
| Eine Instanz steht | Die andere antwortet aus derselben Datenbank. Ein gesperrtes Konto erhält kein Token | Offen |
| Beide Instanzen stehen | Niemand erhält ein Token. Laufende Tokens enden nach höchstens 5 Minuten. Der Core verweigert privilegierte Rechte, sobald sein Sperrstand veraltet ist (R38) | Offen |

Die beiden Prüfpunkte aus EduKSX-Ident #62 («Anmeldung funktioniert, während eine Instanz der Brücke steht», «ein
gesperrtes Konto erhält auch dann kein Token») sind mit V1 auf test prüfbar, sobald Zitadel und die Brücke dort laufen.

## 7. Abhängigkeiten

- Die Prüfung auf test setzt Zitadel und die Brücke auf test voraus (MarKusSX-Operation #186, heute `triage`).
  Vorher lassen sich B2, B4 und B5 in der Brücke umsetzen und im PoC mit zwei Instanzen prüfen. Status: Offen.
- Der Proxy für B1 folgt dem, was MarKusSX-Operation für die übrigen Module einsetzt. Status: Offen.

## 8. Entscheid

| Punkt | Entscheid | Status |
| --- | --- | --- |
| Variante für Z2 | **V1: zwei Instanzen der Brücke, kein Zwischenspeicher; stehen beide, gibt es keine Anmeldung** (Entscheid Projektverantwortliche:r, 18.12.2026). V2, V3 und V4 sind verworfen | 🟢 Erledigt |

## 9. Quellen

- [KONZEPT-IDENT.md](KONZEPT-IDENT.md) (I4, P4), [VERGLEICH-IDENT-2026-12.md](VERGLEICH-IDENT-2026-12.md) (Z2),
  [PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md) (F3, F4), Rollenkonzept im Core (R18, R38).
- Stand der Brücke: EduKSX-Ident 0.2.0 (`ClaimsController`, `ClaimsBuilder`, `ReplayGuard`).
- Zitadel Actions v2, Ziele und `interruptOnError` (abgerufen 18.12.2026):
  <https://zitadel.com/docs/guides/integrate/actions/usage>.
