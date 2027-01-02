# Konzept: Bestandsabgleich für verpasste Lösch- und Entzugsereignisse (#245)

Stand: 18.12.2026 (Meilenstein 0.7.0) · Verantwortlich: Markus Keller · Status: **BESCHLOSSEN** – abgenommen am
18.12.2026 (Entscheide BA1–BA16, Kachel «Mergen, alles wie empfohlen»). Mit **ZU PRÜFEN** bleiben offene
Teilfragen markiert (§4.5). Umgesetzt wird erst nach Freigabe der Folge-Issues (§5).

Konkretisiert [Plattform S3 und S4](KONZEPT-PLATTFORM.md) und den Fall F7 aus
[PLAN-S3-S6-S7-2026-12.md](PLAN-S3-S6-S7-2026-12.md) §1.1 (Entscheid K3 vom 18.12.2026). Ergänzt
[KONZEPT-IDENT.md](KONZEPT-IDENT.md) §2.2. Auslöser ist EduKSX-Core #184; der Core baut den Abgleich erst nach diesem
Konzept.

**Verbindlichkeit:** Stufen nach [KONZEPT-VORLAGE.md](KONZEPT-VORLAGE.md). **Status je Punkt:** Offen, In Arbeit, Im
Test, 🟢 Erledigt.

## 1. Ziel

Ein Modul legt ein Konto bei der ersten Anmeldung über Ident an (S3, I8). Sperre, Entzug der Zugehörigkeit und Löschung
erfährt es danach über Ereignisse (S4). Geht ein Ereignis verloren, bleibt das Konto im Modul liegen:

- Ident gibt die Zustellung nach neun Versuchen in rund 46 Stunden auf (Stand EduKSX-Ident, 18.12.2026).
- Ein Modul, das beim Entstehen des Ereignisses nicht aktiv oder nicht abonniert war, erhält gar keines.
- Nach dem Zurückspielen einer Datensicherung des Moduls sind Konten wieder da, deren Löschung Ident längst gemeldet hat.
- Eine Instanz ohne eingehende Verbindungen (F11) erhält nie ein Ereignis.

Für Sperren schliesst der Abgleich des Sperrstands diese Lücke (Rollenkonzept im Core R18, R38, E52). Für **Löschung**
und **Entzug** fehlt ein Gegenstück. Dieses Konzept legt es fest: Das Modul prüft regelmässig, ob die Konten, die es
aus Ident führt, dort noch bestehen und noch zur Organisation gehören, und holt verpasste Löschungen und Entzüge nach.

**Auftrag:** Entscheid K3 vom 18.12.2026, Freigabe des Issues #245 am 18.12.2026. Frist gesperrter Konten im Modul:
30 Tage (Entscheid vom 18.12.2026, wie in Ident).

**Nichtziele:**

- Kein Ersatz für Ereignisse. Sie bleiben der schnelle Weg; der Abgleich ist das Netz darunter.
- Kein Abgleich von Profilangaben (Name, E-Mail). Dafür gilt K4 (Freigabeliste je Modul bei der Anmeldung).
- Kein Abgleich von Rollen und Rechten. Sie kommen mit jedem Token neu, Sperren über den Sperrstand (E52).
- Ident speichert nicht, welche Konten ein Modul führt oder gelöscht hat (K1 bleibt). Während eines Aufrufs sieht Ident
  die angefragten Kennungen; mehr nicht.
- Konten, die ein Modul lokal oder direkt über Entra ID oder Google führt (ohne Ident), sind nicht betroffen. Für sie
  gibt es keine Stelle, gegen die abgeglichen werden könnte.
- Kein Nachweis eines Löschbegehrens über alle Module hinweg (Auflage D7 bleibt offen).

## 2. Ablauf

```text
Modul (Core)                                   Ident (Brücke)
  │  1. sammelt eigene Paare (Subjekt, Organisation)
  │     aus identity_links, nur Aussteller = Ident
  │  2. POST /api/v1/accounts/status  ───────────►  3. prüft Dienst-Token und Scope,
  │     höchstens 500 Paare je Aufruf                  prüft: Organisation gehört zu dieser Instanz
  │                                                 4. schlägt jedes Paar nach,
  │  ◄───────────────────────────────────────────      antwortet mit Status je Paar und Stand-Kennung,
  │                                                    speichert die Anfrage nicht
  │  5. prüft Aussteller und Stand-Kennung
  │  6. Schritt 1 sofort: sperren (umkehrbar)
  │  7. Schritt 2 nach Bestätigung: entziehen oder löschen, sofern die Notbremse nicht hält
  │  8. hält jede Wirkung im Sicherheitsprotokoll fest (pseudonym)
```

1. Der Lauf startet im Modul, einmal täglich zu einer zufällig verschobenen Nachtzeit, dazu als Pflichtlauf nach dem
   Zurückspielen einer Datensicherung.
2. Ein Modul, das sich an die Regeln hält, fragt nur nach Paaren, die es selbst führt. Ident kann das nicht prüfen
   (K1); das Restrisiko steht in §4.4.
3. Ident antwortet je Paar mit genau einem von vier Werten. Das Modul wendet jede Abweichung in **zwei Schritten** an:
   Schritt 1 sofort und umkehrbar, Schritt 2 erst, wenn ein weiterer Lauf frühestens 24 Stunden später denselben
   Status mit derselben Stand-Kennung meldet (BA6).

   | Status | Bedeutung in Ident | Schritt 1 (sofort) | Schritt 2 (nach Bestätigung) |
   | --- | --- | --- | --- |
   | `active` | Konto besteht, Zugehörigkeit zur Organisation bestätigt, dem Modul zugewiesen; ebenso mit gültiger Zuweisung im Übertritt ohne Zugehörigkeit (BA18) | keine Wirkung; eine Sperre aus Schritt 1 eines früheren Laufs wird aufgehoben. Ebenso endet ein Ruhen des Kontos, das auf einer Meldung von Ident beruht (Ereignis, KONZEPT-ROLLEN GR8 und GR11), innerhalb der Frist (#380, Einzelheiten unter der Tabelle) | – |
   | `unassigned` | Konto besteht, Zugehörigkeit bestätigt, aber in Ident keine Zuweisung zum Modul | führt das Modul für die Person eine eigene, lokale Zuweisung: keine Wirkung; sonst wie `removed` (BA10) | wie `removed` |
   | `removed` | Konto besteht, aber keine bestätigte Zugehörigkeit zu dieser Organisation; ebenso, wenn die Organisation nicht mehr besteht oder nicht zur Instanz gehört | Zugehörigkeit ruht: kein Zugriff auf diese Organisation, Sitzungen dort beendet | wie ein verpasstes `ident.membership.removed`: Zugehörigkeit entfernen; ohne weitere Zugehörigkeit bleibt das Konto gesperrt und wird nach 30 Tagen gelöscht (K2, BA8) |
   | `unknown` | kein Konto zu Aussteller und Subjekt | Konto gesperrt, alle Sitzungen beendet | wie ein verpasstes `ident.user.deleted`: Löschung nach dem Löschkonzept des Moduls |

   **Wecken bei `active` (entschieden am 23.12.2026, Kachel, #380, EduKSX-Core #495):** Der Abgleich hebt nur ein Ruhen
   auf, das auf einer Meldung von Ident beruht. Nie aufgehoben werden eine Sperre durch die Kontoverwaltung, ein Halt,
   eine Sperre nach KONZEPT-ANMELDUNG VK4, das Ruhen wegen ungeklärter mehrfacher Verknüpfungen (VK8), die Sperre nach
   12 Monaten ohne Anmeldung, ruhende lokale Zuweisungen (MX6), eine verlangte Löschung und das Ende nach Ablauf der
   Frist. Bestehen mehrere Gründe, endet nur der aus Ident. Frist ist bei GR8 die von 30 Tagen, bei GR11 die Zeit bis
   zum Abschluss der Prüfung; das Modul prüft sie. Ändert sich die Stand-Kennung, wird nicht geweckt (BA15). Rechte
   entstehen erst wieder mit einem gültigen Token (MX2). Jedes Wecken steht im Sicherheitsprotokoll
   des Moduls, ohne Namen und ohne Kennung der Identität; die Person wird benachrichtigt.
   **Nachtrag vom 23.12.2026 (Kachel, #388):** `active` weckt auch dann, wenn das Modul für die Anmeldung eine
   bestimmte Rolle verlangt und nicht erkennen kann, ob die Person sie hat. Ab dem Wecken läuft dann die Frist von
   90 Tagen nach KONZEPT-ROLLEN GR11; die Sperre nach ihrem Ablauf zählt zu den Sperren, die der Abgleich nie aufhebt. Öffnet die Kontoverwaltung
   ein so gesperrtes Konto von Hand, gilt der Nachtrag #397 in GR11 (neue Frist von 90 Tagen), mit den
   Grenzen aus den Nachträgen #399 und #401.

4. Ident kann «gelöscht» und «nie gekannt» nicht unterscheiden: Nach der Löschung bleibt dort nur die interne Konto-ID
   im Löschregister, kein Subjekt. Das ist gewollt (Datenminimierung) und genügt, weil ein Modul jedes Subjekt aus
   einem geprüften Token von Ident kennt. `unknown` heisst für das Modul darum «gelöscht».
5. Weichen in einem Lauf ungewöhnlich viele Paare neu ab, hält die Notbremse Schritt 2 zurück und meldet es dem
   Betrieb. Schritt 1 gilt trotzdem (BA7).
6. Die Meldung endgültig nicht zugestellter Ereignisse an den Betrieb (K7, EduKSX-Ident #88) bleibt nötig. Der
   Abgleich ersetzt sie nicht.

## 3. Entscheide

| Nr. | Frage | Optionen | Entscheid | Stufe | Status |
| --- | --- | --- | --- | --- | --- |
| BA1 | Richtung | A: Modul fragt mit seinem Bestand an / B: Ident liefert die Liste aller zugewiesenen Personen / C: Ident führt eine Liste der Löschungen und Entzüge seit einem Stand | **A.** B gäbe dem Modul Kennungen von Personen, die sich nie angemeldet haben (gegen D2). C zwänge Ident, Subjekte gelöschter Personen aufzubewahren. A überträgt in beide Richtungen am wenigsten und läuft nur ausgehend (F11) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA2 | Schnittstelle | `GET` mit Kennungen in der Adresse / `POST` mit Kennungen im Inhalt | `POST /api/v1/accounts/status` in Ident. `POST`, obwohl nur gelesen wird: Subjekte dürfen nicht in Adressen und damit nicht in Zugriffsprotokollen stehen (D4). Der Aufruf ändert in Ident nichts und ist beliebig wiederholbar. Feldliste in §4.1 | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA3 | Feldliste | – | Abschliessend (D1): Anfrage Aussteller, Subjekt, Organisation; Antwort Aussteller, Stand-Kennung, Zeitpunkt der Antwort, je Paar dieselben Kennungen und der Status. Keine Rollen, keine Namen, keine Zeitpunkte zu Personen, kein Grund. Seit BA17 darf die Organisation in Anfrage und Antwort fehlen | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA4 | Takt | stündlich / täglich / wöchentlich | **Täglich**, Startzeit je Instanz zufällig zwischen 01:00 und 05:00 Uhr verschoben. Ein verpasster Lauf wird beim nächsten Start nachgeholt. Für Instanzen ohne eingehende Verbindungen siehe BA13 | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA5 | Anmeldung des Moduls | Token der Person / Dienst-Token | Nur **Dienst-Token** gegenüber Ident (S2), eigener Scope `ident:accounts.status`, je **Instanz** eines Moduls ein eigenes Token. Kein Abruf durch Personen, keine Oberfläche. Ident leitet Modul und Instanz aus dem Token ab, nie aus der Anfrage (D4). Ablage als Geheimnis, Ablaufdatum, Wechsel und Sperre wie in S2 | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA6 | Wirkung einer Abweichung | sofort ausführen / in zwei Schritten / wie Entzug mit 30 Tagen | **Zwei Schritte** für `unknown`, `removed` und `unassigned`: sofort sperren, ausführen nach Bestätigung frühestens 24 Stunden später. Löschung und Entzug sind nicht umkehrbar; ein falsch eingestellter Aussteller, eine falsche Adresse von Ident, ein Fehler in der Zuordnung oder ein zurückgespielter Stand würden sonst zu Unrecht löschen. 30 Tage wären für eine verlangte Löschung zu lang | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA7 | Notbremse | keine / Schwellenwerte | Die Notbremse zählt nur **neue** Abweichungen eines Laufs, `unknown` strenger als die andern: Sie hält, wenn mehr als 2 Paare und mehr als 1 Prozent neu `unknown` sind, oder mehr als 5 Paare und mehr als 5 Prozent neu `removed` oder `unassigned`. Sie hält nur Schritt 2 zurück; die Sperren aus Schritt 1 gelten sofort. Die Werte sind je Modul einstellbar, höchstens bis zum Vierfachen; abschalten lässt sie sich nicht. Die Schwelle ist eine Faustregel, kein Beweis: Kleine Bestände schützt vor allem BA6, grosse zusätzlich die Stand-Kennung (BA15) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA8 | Frist gesperrter Konten ohne Zugehörigkeit | – | **30 Tage**, wie in Ident (K6) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA9 | Organisation und Instanz | Ident beantwortet jedes Paar / nur Organisationen der anfragenden Instanz | Ident antwortet anders als `removed` nur für Organisationen, die bei Ident dieser **Instanz** des Moduls zugeordnet sind. «Die Organisation nutzt das Modul» genügt nicht: Sonst könnte die Instanz einer Schule Paare einer andern Schule abfragen, die dasselbe Modul anderswo nutzt. Voraussetzung: Ident führt die Zuordnung Instanz zu Organisation (fehlt heute, auch für E52 nötig) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA10 | Person ohne Zuweisung zum Modul | zählt als `active` / zählt als `removed` / eigener Status, das Modul entscheidet | **Eigener Status `unassigned`.** Nur das Modul weiss, ob es für die Person eine lokale Zuweisung führt (Rollenkonzept im Core). Ohne lokale Zuweisung gilt der Fall wie `removed`: Im Modul liegt kein Konto einer Person, die ihm nicht zugewiesen ist (D2, S3) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA11 | Protokoll | – | Ident protokolliert je Aufruf nur Instanz, Zeitpunkt, Anzahl Paare und Anzahl je Status; keine Subjekte, kein Inhalt der Anfrage, auch nicht in Fehlerantworten, im vorgeschalteten Proxy oder in der Fehlererfassung. Ident speichert nicht, welche Instanz nach welcher Person gefragt hat. Das Modul protokolliert je Lauf die Zahlen und je Wirkung einen Eintrag im Sicherheitsprotokoll mit pseudonymer Kennung, wie beim Ereignis (D3, D4) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA12 | Ident nicht erreichbar, Antwort ungültig | – | Der Lauf ändert nichts und wird wiederholt. Ungültig ist eine Antwort, die nicht genau die gefragten Paare, einen andern Aussteller oder keine Stand-Kennung enthält. Nach drei Tagen ohne erfolgreichen Lauf meldet das Modul es dem Betrieb (Kennzahl, ohne Personendaten); nach sieben Tagen gilt die Eskalation aus BA16 Seit BA17 gilt das je Eintrag; nennt die Antwort eine Organisation, die nicht angefragt war, ist sie ungültig, wird verworfen und nicht protokolliert | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA13 | Instanz ohne eingehende Verbindungen (F11) | eigener Weg / derselbe Abgleich | Derselbe Abgleich, er läuft nur ausgehend. Weil dort kein Ereignis und kein Back-Channel-Logout ankommt, läuft er **stündlich**; die Bestätigung für Schritt 2 bleibt bei 24 Stunden. Sperre und Sitzungsende wirken damit nach höchstens einer Stunde | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA14 | Schema | im Konzept / in `spec/` | Anfrage und Antwort als `spec/v2/account-status-request.schema.json` und `spec/v2/account-status.schema.json` mit Beispielen (#258, SP16) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA15 | Zurückgespielter oder falscher Stand in Ident | nur Bestätigung nach 24 Stunden / zusätzlich Stand-Kennung | Die Antwort trägt eine **Stand-Kennung** ohne Personenbezug (`state_id`). Ident erzeugt sie bei der Einrichtung und nach jedem Zurückspielen seiner Daten neu. Ändert sie sich, wendet das Modul in diesem Lauf nichts an, hebt auch keine Sperre auf, meldet es dem Betrieb und beginnt die Bestätigungen neu. Ident schaltet den Endpunkt nach einem Zurückspielen erst wieder ein, wenn sein Löschregister angewendet ist (EduKSX-Ident #84) | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA16 | Angehaltener Lauf: wer entscheidet, bis wann | Betrieb allein / Betrieb nach Rücksprache mit der Organisation / die Organisation | Der **Betrieb** gibt frei oder verwirft, nach Rücksprache mit der verantwortlichen Stelle der betroffenen Organisation; er sieht dabei nur Zahlen je Organisation, keine Personen. Frist **7 Tage** ab dem Anhalten, danach Meldung an die projektverantwortliche Person. Freigabe, Verwerfen und jede Änderung der Schwellen stehen mit handelnder Person und Grund im Sicherheitsprotokoll. Ein verworfener Lauf hält dieselben Paare nicht still zurück: Sie zählen beim nächsten Lauf wieder | BESCHLOSSEN 18.12.2026 | 🟢 Erledigt |
| BA17 | Module, die die Schule beim Konto nicht speichern (KONZEPT-ROLLEN GR6, #363) | A: Ident antwortet je Konto für die ganze Instanz / B: Schule nur für den Abgleich speichern / C: jedes Konto mit jeder geführten Organisation abfragen / D: bei einer einzigen Organisation diese annehmen | **A.** `organization_id` darf in einem Eintrag der Anfrage fehlen. Ident antwortet dann für alle Organisationen zusammen, die dieser Instanz zugeordnet sind (BA9), und nennt nie, welche zutrifft. `active`: mindestens eine bestätigte Zugehörigkeit mit einer Zuweisung für das Modul oder eine gültige Plattformrolle für das Modul. `unassigned`: Zugehörigkeit in der Instanz, aber keine Zuweisung zum Modul. `removed`: keine bestätigte Zugehörigkeit in dieser Instanz. `unknown`: kein Konto. B widerspricht GR6; C fragt nach Paaren, die das Modul nicht führt, und liesse die Schule ableiten; D hielte Personen mit einer Plattformrolle zu Unrecht für ausgetreten. Einzelheiten in §4.1 und §4.2. **Präzisiert am 23.12.2026 (Kachel, #375):** Im Lauf ohne Organisation beendet Schritt 1 bei `removed` und bei `unassigned` ohne lokale Zuweisung sofort alle Sitzungen und Token des Kontos, die aus der Verknüpfung mit Ident stammen (KONZEPT-ANMELDUNG VK5). Eine ruhende lokale Zuweisung (MX6) zählt dabei nicht als lokale Zuweisung. **Konto von vor Ident:** Es gilt KONZEPT-ROLLEN GR8: Das Konto ruht nicht und bleibt bestehen; in Schritt 1 ist nur die Anmeldung über Ident gesperrt, und nach den 30 Tagen aus GR8 wird die Verknüpfung gelöst (Folgen wie KONZEPT-ANMELDUNG VK14 d). Das Konto behält die Grundrechte, ruhende lokale Zuweisungen bleiben ruhend (MX6), und die Person wird benachrichtigt. Bleibt dem Konto im geltenden Modus kein eigener zulässiger Anmeldeweg (KONZEPT-ROLLEN MX7), kann sich danach niemand anmelden; ob es dann wie ein Konto aus Ident ruht und gelöscht wird, ist **ZU PRÜFEN** und bis dahin Sache der Kontoverwaltung. Bei `unknown` bleibt es bei §4.2: Konto gesperrt, alle Sitzungen beendet, auch lokale | BESCHLOSSEN 23.12.2026 (Kachel) | Core 🟢 Erledigt (EduKSX-Core #488, 0.12.0); EduKSX-Ident 🟢 Erledigt (EduKSX-Ident #169, 0.4.0); Teilfrage ZU PRÜFEN |
| BA18 | Zuweisung im Übertritt ohne Zugehörigkeit (KONZEPT-IDENT §3d UT12, #436, Anlass #427) | A: zählt als `active` / B: eigener Status / C: solche Konten vom Abgleich ausnehmen | **A (beschlossen am 24.12.2026, Kachel «Ja, so beschliessen und mergen»).** Fragt die Registry der aufnehmenden Organisation mit `organization_id` an, gilt ein Konto auch ohne bestätigte Zugehörigkeit als `active`, solange es dort eine gültige Zuweisung im Übertritt hat (bestätigt, nicht abgelaufen, nicht entzogen, Übertritt in Ident offen, Konto nicht gesperrt). Endet sie, lautet der Status `removed` mit den zwei Schritten nach BA6; ohne weitere Zugehörigkeit wird das Konto in der Registry 30 Tage nach Schritt 2 gelöscht (BA8). Die Frist von 12 Monaten in KONZEPT-IDENT UT11 betrifft nur Ident. Die Antwort unterscheidet nicht, ob `active` auf einer Zugehörigkeit oder auf dem Übertritt beruht; ein eigener Status (B) gäbe dem Modul eine Angabe, die es nicht braucht, und C liesse verpasste Entzüge unbemerkt. `unassigned` gibt es für solche Konten nicht. `active` gibt nie ein Recht: Rechte kommen allein aus dem Token (UT12), lokale Zuweisungen bleiben, was sie nach KONZEPT-ROLLEN MX6 und MX9 sind. Gilt nur für Anfragen mit Organisation; bei Anfragen ohne Organisation (BA17) zählt eine Zuweisung im Übertritt nie. Zugänge ohne Konto (UT9) kennt der Abgleich nicht. Notbremse (BA7): Schliesst die Registry einen Übertritt ab, beendet sie den Zugriff der betroffenen Konten selbst und sofort (UT8); meldet der Abgleich diese Konten danach als `removed`, bestätigt er das nur. Nicht als neue Abweichung zählt aber nur ein Konto, dessen Zugriff die Registry vor dem Lauf selbst beendet hat und das lokal weder eine Zugehörigkeit noch eine andere Zuweisung führt; BA6 und BA15 gelten unverändert. Alle anderen Fälle zählen wie jede Abweichung, auch Zuweisungen, die enden, ohne dass die Registry den Übertritt abgeschlossen hat. Hat die Registry selbst abgeschlossen, hebt `active` nichts auf: Die 30 Tage laufen ab dem Abschluss in der Registry, auch wenn Ident den Abschluss noch nicht bestätigt hat (UT8, UT10). Ein Zugang, den die Schule nach dem Wiederöffnen in der Registry neu freigibt (UT8), gilt als lokale Zuweisung: `removed` lässt ihn bis zu seinem Enddatum bestehen, die 30 Tage beginnen danach. Die Registry erfährt mit BA18 nur, ob die ihr bekannte Zuweisung noch gilt; das Restrisiko der Abfrage (§4.4) erfasst damit auch Personen anderer Gemeinden | BESCHLOSSEN 24.12.2026 | Im Test (EduKSX-Ident #37, 0.5.0-beta.2) |
| BA19 | Austritt, der für ein Konto des Moduls nicht zählt (#492, Anlass EduKSX-Core #484) | A: das Modul kennzeichnet solche Konten / B: das Modul auch bei `removed` nach einer lokalen Zuweisung fragen / C: solche Konten vom Abgleich ausnehmen | **A.** Das Modul kann ein Paar aus Konto und Organisation kennzeichnen, für das nur `unknown` zählt, zum Beispiel Konten einer Partner-Organisation oder solange Ident die Organisation nicht führt (BA9). `removed` und `unassigned` haben dort keine Wirkung: kein Vermerk, kein Eintrag im Sicherheitsprotokoll, keine Zählung in der Notbremse (BA7). `unknown` wirkt unverändert nach BA6. Ohne Kennzeichnung gilt alles wie bisher, BA10 bleibt unverändert. B hielte den Zugang nach einem echten Austritt offen, C liesse Löschungen unbemerkt. Ein echter Austritt bleibt bei gekennzeichneten Konten im Abgleich ohne Folge; das Modul beendet solche Zugehörigkeiten selbst. Die Systemprüfung nennt darum die Anzahl gekennzeichneter Konten, ohne Kennungen. Datenschutzprüfung der Umsetzung am 31.12.2026 (P8): erfüllt | BESCHLOSSEN 30.12.2026 (Kachel); Anzeige der Anzahl: Vorschlag, mit dem Merge bestätigt | 🟢 Erledigt (EduKSX-Core #484, 0.15.0) |
| BA20 | Konto, das ein Modul absichtlich nicht sperrt (#493, Anlass EduKSX-Core #496) | A: nur das letzte Konto der Verwaltung / B: das Modul bestimmt die Konten / C: keine Ausnahme | **B.** Lehnt das Modul Schritt 1 für ein Konto ausdrücklich ab, etwa beim letzten Konto der Verwaltung, ist das kein Fehler: Der Lauf und der Pflichtlauf nach dem Zurückspielen (§4.2) gelten als erledigt. Zulässig ist das nur für das letzte Konto der Verwaltung (seit 02.01.2027, #22, Frage 34; vorher legte jedes Modul die Konten selbst fest). Jede Ablehnung steht im Sicherheitsprotokoll (pseudonyme Kennung, Status, ohne Freitext). Der tägliche Lauf und die Systemprüfung melden die Anzahl, bis das Konto geklärt ist. Solange das Modul ablehnt, folgt für dieses Konto auch kein Schritt 2. **Nachgeführt am 31.12.2026 nach `eduksx/core` 0.15.0 (#502):** Eine Ablehnung zählt nicht für die Notbremse (BA7), weil sie nichts bewirkt. Nach einer Ablehnung oder einem Fehler in Schritt 1 entfällt Schritt 2 für das ganze Konto, auch gegenüber anderen Organisationen. Der Core 0.15.0 erfüllt das bei einer Ablehnung, bei einem Fehler noch nicht (EduKSX-Core #623). Jeder andere Fehler hält den Pflichtlauf weiterhin offen. Restrisiko: Das Konto bleibt trotz Meldung von Ident offen. Eine Höchstdauer gibt es nicht: Es bleibt nur das letzte Konto der Verwaltung, bis jemand übernimmt (bestätigt 02.01.2027, #22, Frage 34). **Bei `unknown`** (Konto in Ident gelöscht) darf ein Modul nur das letzte Konto der Verwaltung ablehnen, und nur bis ein Ersatz eingesetzt ist, weil sonst eine verlangte Löschung unterbleibt (BESCHLOSSEN 31.12.2026, Kachel, #502). Der Core erzwingt es seit 0.17.0 (EduKSX-Core #623). Datenschutzprüfung der Umsetzung am 31.12.2026 (P8): «unbedenklich mit Auflagen»; ein Modul nutzt die Ausnahme im Echtbetrieb erst mit dieser Version | BESCHLOSSEN 30.12.2026 (Kachel); kein Schritt 2 während der Ablehnung: Vorschlag, mit dem Merge bestätigt; Nachtrag vom 31.12.2026: VORSCHLAG, mit dem Merge bestätigt | 🟢 Erledigt (EduKSX-Core #496, 0.15.0) |

## 4. Umsetzung

### 4.1 Schnittstelle in Ident

`POST /api/v1/accounts/status`, `Authorization: Bearer <Dienst-Token>`, Scope `ident:accounts.status`.

Anfrage:

| Feld | Typ | Inhalt |
| --- | --- | --- |
| `issuer` | Adresse | Aussteller, unter dem das Modul die Subjekte führt; muss der Aussteller von Ident sein, sonst `422` |
| `accounts` | Liste, 1 bis 500 Einträge | je Eintrag `subject` (das `sub` aus dem Token) und `organization_id` (UUID); `organization_id` fehlt, wenn das Modul die Schule beim Konto nicht speichert (BA17) |

Antwort `200`:

| Feld | Typ | Inhalt |
| --- | --- | --- |
| `issuer` | Adresse | Aussteller, für den Ident geantwortet hat; das Modul vergleicht ihn mit dem eigenen |
| `state_id` | UUID | Stand-Kennung von Ident (BA15), ohne Personenbezug |
| `generated_at` | Zeitpunkt (UTC) | Zeitpunkt der Antwort, kein Zeitpunkt zu einer Person |
| `accounts` | Liste | je angefragter Eintrag genau ein Eintrag mit `subject`, `organization_id` (nur, wenn sie angefragt war) und `status` (`active`, `unassigned`, `removed`, `unknown`) |

Regeln:

- Schemas: [`spec/v2/account-status-request`](../spec/v2/account-status-request.schema.json) und
  [`spec/v2/account-status`](../spec/v2/account-status.schema.json) (#258). Status: 🟢 Erledigt.
- Zusätzliche Felder sind verboten (`additionalProperties: false`, SP7). Status: 🟢 Erledigt.
- Ident antwortet nur vollständig oder mit einem Fehler nach dem API-Standard (`401`, `403`, `422`, `429`); eine
  Teilantwort gibt es nicht. Fehlerantworten nennen kein Subjekt und geben den Inhalt der Anfrage nicht zurück.
  Status: 🟢 Erledigt (EduKSX-Ident #92, 0.4.0).
- Mengenbegrenzung je Dienst-Token, ausgerichtet am Bestand der Instanz: Mehr als ein vollständiger Durchgang je
  Stunde ist nicht nötig. Status: 🟢 Erledigt (EduKSX-Ident #92, 0.4.0).
- Ident zählt je Instanz den Anteil `unknown` und warnt den Betrieb bei einem auffällig hohen Wert (Hinweis auf
  Ausprobieren von Kennungen), ohne Personendaten. Status: 🟢 Erledigt (EduKSX-Ident #92, 0.4.0).
- Ein vorläufig angelegtes, nie verknüpftes Konto in Ident hat kein Subjekt und kann nicht angefragt werden. Status:
  🟢 Erledigt (EduKSX-Ident #92, 0.4.0).
- **Abfrage ohne Organisation (BA17, #363):** Fehlt `organization_id`, antwortet Ident für alle Organisationen der
  anfragenden Instanz zusammen und nennt weder eine Organisation noch deren Anzahl. Eine Anfrage enthält ein Subjekt
  entweder mit oder ohne Organisation, nie in beiden Formen; sonst weist Ident sie mit `422` ab. Je Instanz ist in
  Ident hinterlegt, welche Form sie verwendet; die andere weist Ident ab, damit keine Instanz durch Vergleichen beider
  Antworten die Schule ableitet. Die Form setzt nur der Betrieb mit einer zweiten Person, protokolliert; ein Wechsel von
  «ohne» zu «mit Organisation» ist ausgeschlossen, solange das Modul die Schule nach GR6 nicht speichert. Eine Sperre
  einer Organisation ändert den Status nicht: Zugehörigkeit und Zuweisung zählen weiter, Sperren wirken über
  KONZEPT-ROLLEN MX13. `unassigned` bleibt ein eigener Status, weil ein Modul mit lokalen Zuweisungen ihn anders
  behandelt als `removed` (BA10). Restrisiko: Tritt eine ganze Schule aus, wechseln ihre Konten gleichzeitig auf
  `removed`; das Modul wertet diese Gleichzeitigkeit nicht aus. Das Protokoll nach BA11 bleibt unverändert, es zählt Einträge statt Paare. Status: 🟢 Erledigt (EduKSX-Ident #169, 0.4.0).
- **Voraussetzungen in Ident:** Prüfung von Dienst-Tokens je Instanz (dieselbe wie für
  `GET /api/v1/access/state`, E52), die Zuordnung Instanz zu Organisation (BA9), die Stand-Kennung (BA15) und das
  angewendete Löschregister nach einem Zurückspielen (EduKSX-Ident #84). Ohne sie wird der Endpunkt nicht
  eingeschaltet. Status: 🟢 Erledigt (EduKSX-Ident #91, #92, 0.4.0), Löschregister Im Test (EduKSX-Ident #84; getrennte Sicherung Offen: MarKusSX-Operation #214); der Endpunkt ist ab Werk aus.

### 4.2 Lauf im Modul (`eduksx/core`)

- Quelle sind die Verknüpfungen `identity_links` mit dem Aussteller von Ident und die Zugehörigkeiten dieser Konten.
  Konten anderer Aussteller und lokale Konten bleiben unberührt. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Module, die die Schule beim Konto nicht speichern (KONZEPT-ROLLEN GR6), fragen je Konto ohne Organisation (BA17).
  Quelle sind dann allein die Verknüpfungen; die Organisation aus einer Sitzung oder aus dem Protokoll der Schule
  (§8g) wird dafür nie herangezogen. `removed` und `unassigned` wirken wie in GR8, und nur für Konten, die aus Ident entstanden sind (GR5): Schritt 1
  lässt das Konto ruhen, gelöscht wird frühestens nach den 30 Tagen, und die Übernahme nach GR8 bleibt bis dahin
  möglich. Ein Konto, das schon vor der Verknüpfung bestand, ruht nicht und verliert nur die Verknüpfung (GR8, MX6; im Lauf ohne Organisation BA17, #375).
  `unknown` folgt BA6. Solange die Installation als «nur Anmeldung» geführt ist (KONZEPT-ANMELDUNG OA4 c), wirkt nur
  `unknown`, weil dort niemand eine Zuweisung hat. **Löschung auf Verlangen (BESCHLOSSEN
  02.01.2027, Kachel «Sofort löschen», #22):** Verlangt die Person die Löschung, geht das den 30 Tagen aus GR8 und den 24 Stunden aus BA6 vor. Nur das
  letzte Konto der Verwaltung (BA20) bleibt, bis jemand anderes übernimmt; ein Halt geht vor. Gilt eine Einschränkung, hebt die zuständige Stelle sie zuerst auf (DB B13 EB6 f). Die Wartezeit zwischen den zwei Schritten entfällt; Notbremse und Stand-Kennung gelten unverändert. Status dieser Regel: Offen, Auslöser: nächste Änderung am Abgleich im Core. Der Vermerk steht am Konto und nennt keine
  Organisation. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Der Lauf arbeitet in Blöcken von höchstens 500 Paaren, sammelt alle Antworten, prüft Aussteller und Stand-Kennung
  und wendet erst danach an. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Schritt 1 setzt einen eigenen Vermerk am Konto bzw. an der Zugehörigkeit, mit Status und Zeitpunkt des Laufs. Meldet
  ein späterer Lauf `active` mit unveränderter Stand-Kennung, hebt das Modul nur diesen Vermerk auf, nie eine andere
  Sperre. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Schritt 2 nutzt dieselben Wege wie die Ereignisse (Entzug nach K2, Löschung nach dem Löschkonzept des Moduls mit
  Löschregister, samt Zwischenspeichern, Exporten und der Regel für Sicherungen, D3), damit es nur einen Code für
  Löschung und Entzug gibt. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Sicherheitsprotokoll: dieselben Ereignisnamen wie beim Ereignis aus Ident, dazu die Herkunft «Bestandsabgleich»;
  feste Feldliste, nie das Subjekt. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Kennzahlen ohne Personendaten für `/metrics`: Zeitpunkt des letzten erfolgreichen Laufs, Anzahl je Status, «Lauf
  angehalten seit», Anzahl offener Bestätigungen. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- **Pflichtlauf nach dem Zurückspielen** einer Datensicherung des Moduls: Zuerst gilt das Löschregister des Moduls
  (DB-Standard B3), dann der Lauf. Bis er einmal erfolgreich war, bleibt die Anmeldung über Ident gesperrt;
  Notfallkonten bleiben. Schritt 1 genügt für die Wiederaufnahme, auch wenn die Notbremse Schritt 2 hält. Konten, die das
  Modul absichtlich nicht sperrt, halten den Pflichtlauf nicht offen (BA20). Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- Schalter je Modul: Der Lauf ist nur aktiv, wenn die Anmeldung über Ident eingeschaltet und das Dienst-Token
  hinterlegt ist. Ist die Anmeldung über Ident eingeschaltet, der Lauf aber nicht eingerichtet, meldet es die
  Systemprüfung. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).

### 4.3 Fristen im Überblick

Die Werte gelten für den ungestörten Ablauf. Hält die Notbremse oder ist Ident nicht erreichbar, gelten die Fristen aus
BA12 und BA16; die Sperre aus Schritt 1 wirkt auch dann.

| Fall | Wirkt im ungestörten Ablauf nach höchstens | Status |
| --- | --- | --- |
| Sperre (Ereignis verpasst) | 1 Minute über den Sperrstand (E52), nicht Teil dieses Konzepts | Im Test |
| Entzug (Ereignis verpasst) | rund 28 Stunden bis zum Ruhen der Zugehörigkeit, rund 52 Stunden bis zum Entzug; Löschung des Kontos ohne Zugehörigkeit 30 Tage danach | 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| Löschung (Ereignis verpasst) | rund 28 Stunden bis zur Sperre, rund 52 Stunden bis zur Löschung | 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| Instanz ohne eingehende Verbindungen | 1 Stunde bis zur Sperre, rund 25 Stunden bis zu Entzug oder Löschung | 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| Zurückgespielte Datensicherung des Moduls | Sperre mit dem Pflichtlauf vor der Wiederaufnahme, Löschung nach der Bestätigung 24 Stunden später | 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| Angehaltener Lauf | Entscheid innert 7 Tagen, danach Eskalation (BA16) | 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |

Die Stundenwerte ergeben sich aus dem Tagestakt und dem Fenster von vier Stunden für den Start (BA4).

### 4.4 Sicherheit und Datenschutz

Rechtsgrundlagen, Fristen und die Frage der Vorabkontrolle entscheidet die projektverantwortliche Person; sie sind
hier nicht geprüft (§4.5).

- **Datenminimierung (D1):** Übertragen werden nur Kennungen, die beide Seiten schon führen. Subjekte sind pseudonym,
  bleiben aber Personendaten. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- **Was Ident neu erfährt:** dass eine Instanz ein Konto zu einem Subjekt führt, die Person sich dort also mindestens
  einmal angemeldet hat. Ident erfährt das nur für die Dauer des Aufrufs und darf es weder speichern noch
  protokollieren noch auswerten (BA11). Status: 🟢 Erledigt (EduKSX-Ident #92, 0.4.0).
- **Was das Modul neu erfährt:** über eigene Konten, ob sie noch bestehen, zur Organisation gehören und dem Modul
  zugewiesen sind. BA9 verhindert Rückschlüsse auf fremde Organisationen. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- **Restrisiko Abfrage:** Ident kann nicht prüfen, ob eine Instanz ein angefragtes Paar wirklich führt (K1). Wer das
  Dienst-Token besitzt, kann für Subjekte, die er kennt oder errät, Bestand und Zugehörigkeit in den Organisationen
  der eigenen Instanz abfragen, auch für Personen, die sich dort nie angemeldet haben. Dagegen stehen: zufällige,
  nicht erratbare Subjekte, eigener Scope, Token je Instanz als Geheimnis mit Ablaufdatum, Mengenbegrenzung und die
  Warnung bei hohem Anteil `unknown` (§4.1). Die projektverantwortliche Person trägt das Restrisiko (Entscheid
  18.12.2026). Status: 🟢 Erledigt.
- **Falsche Löschung gegen verspätete Löschung:** zwei Schritte (BA6), Notbremse (BA7) und Stand-Kennung (BA15)
  schützen vor der falschen Löschung; die Sperre in Schritt 1, die Fristen aus BA12 und BA16 und die Kennzahl «Lauf
  angehalten seit» verhindern, dass eine Löschung unbemerkt liegen bleibt. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- **Wechsel der Kennung einer Person** (D7) ist nicht geregelt: Erhält eine Person in Ident ein neues Subjekt, meldet
  der Abgleich das alte als `unknown`, und das Modul löscht das Konto. Vor der Umsetzung ist zu klären, ob Zitadel das
  Subjekt in allen vorgesehenen Abläufen stabil hält. Status: Offen (EduKSX-Ident #261).
- **Zurückgespielter Stand in Ident:** Die Stand-Kennung wechselt, das Modul wendet nichts an (BA15). Dass Ident nach
  dem Zurückspielen gelöschte Konten wieder als `active` meldet, verhindert nur sein angewendetes Löschregister
  (EduKSX-Ident #84); darum ist es Voraussetzung. Status: Im Test (EduKSX-Ident #84, 0.4.0; getrennte Sicherung Offen: MarKusSX-Operation #214).
- **Instanz ohne eingehende Verbindungen (F11):** Der Abgleich schliesst die Lücke aus Auflage D3 für Konten und
  Sitzungen (BA13). Das Dienst-Token liegt dort ausserhalb unseres Betriebs; darum Token je Instanz (BA5, BA9). Heute
  gibt es beim Selbst-Hosting kein Ident (Plattform S1). Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- **Lokale Löschungen im Modul** kennt Ident nicht. Der Abgleich ersetzt das Löschregister des Moduls nicht
  (DB-Standard B3). Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).
- **Betrieb:** Der vorgeschaltete Proxy, eine allfällige Filterstufe und die Fehlererfassung halten den Inhalt der
  Anfrage nicht fest (Vorgabe für MarKusSX-Operation, mit Test). Status: Im Test (MarKusSX-Operation #212, Probe #246).
- **Tests:** nur erfundene Kennungen; Fälle je Status, beide Schritte, Notbremse mit Freigabe und Verwerfen, Wechsel
  der Stand-Kennung, ungültige Antwort, Ident nicht erreichbar, Pflichtlauf, Aufhebung nur der eigenen Sperre, kein
  Subjekt in Protokollen, Fehlerantworten und Kennzahlen. Status: 🟢 Erledigt (EduKSX-Core #310, 0.9.0).

### 4.5 Auflagen aus der Datenschutzprüfung (18.12.2026)

Der `privacy-reviewer` hat den Entwurf am 18.12.2026 geprüft: **«unbedenklich mit Auflagen»**. Das ist keine
Rechtsauskunft und keine Freigabe der Umsetzung; die Umsetzungspläne in Ident und Core werden erneut geprüft.

| Nr. | Auflage | Eingearbeitet in | Status |
| --- | --- | --- | --- |
| A1 | Notbremse greift bei kleinen und grossen Beständen nicht: `unknown` getrennt und strenger zählen, nur neue Abweichungen | BA7 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| A2 | Notbremse und Ausfall dürfen Löschungen nicht unbefristet blockieren: Sperre immer sofort, Frist, Eskalation, Kennzahl, Protokoll, Grenzen der Schwellen, Zuständigkeit | BA7, BA12, BA16, §4.3 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| A3 | 24 Stunden schützen nicht vor längeren Störungen in Ident: Stand-Kennung, Aussteller in der Antwort | BA15, §4.1 | 🟢 Erledigt (Konzept); Umsetzung Ident 🟢 Erledigt (EduKSX-Ident #92, 0.4.0) |
| A4 | Zuordnung je Instanz statt je Modul | BA5, BA9 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Ident #91, 0.4.0) |
| A5 | Abfrage bleibt ein Restrisiko: benennen und entscheiden lassen, Mengenbegrenzung, Warnung, Token als Geheimnis | §2, §4.1, §4.4 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Ident #92, 0.4.0) |
| A6 | Konto ohne Zuweisung zum Modul darf nicht unbefristet liegen bleiben (D2, S3) | BA10 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| A7 | Entzug aus dem Abgleich nicht sofort unumkehrbar | BA6 (zwei Schritte auch für `removed`) | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| A8 | Abhängigkeit vom Löschregister in Ident (EduKSX-Ident #84) | BA15, §4.1 | 🟢 Erledigt (Konzept); Umsetzung Im Test (EduKSX-Ident #84, 0.4.0; getrennte Sicherung Offen: MarKusSX-Operation #214) |
| A9 | Inhalt der Anfrage ausserhalb der Anwendung (Proxy, Fehlererfassung, `422`) | BA11, §4.1, §4.4 | 🟢 Erledigt (Konzept); Umsetzung: Core 🟢 Erledigt (EduKSX-Core #310, 0.9.0); MarKusSX-Operation Im Test (#212, Probe #246) |
| A10 | Pflichtlauf nach dem Zurückspielen: Verhalten bei Ausfall und Notbremse | §4.2 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| A11 | F11: Sitzungsende auch bei `removed`, kürzerer Takt; D3 umfasst auch Sicherungen, Exporte, Zwischenspeicher | BA13, §2, §4.2 | 🟢 Erledigt (Konzept); Umsetzung 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| A12 | Widersprüche im Text (Zeitpunkt in der Antwort, «keine Rückmeldung») | BA3, §1, §4.1 | 🟢 Erledigt |
| A13 | Subjekte bleiben Personendaten | §4.4 | 🟢 Erledigt |
| A14 | Meldung nicht zugestellter Ereignisse bleibt nötig (K7, EduKSX-Ident #88) | §2 | 🟢 Erledigt |

**Hinweise an die projektverantwortliche Person (ZU PRÜFEN, nicht entschieden):** Aufgabe und Rechtsgrundlage der
Abfrage, Zweckbindung der Anfragedaten bei Ident, Nachtrag in der Folgenabschätzung je Modul und die Frage der
Vorabkontrolle. Nicht prüfbar waren der Code von Ident und Core, Proxy- und Protokolleinstellungen im Betrieb, die
Verwaltung der Tokens und die Stabilität der Subjekte in Zitadel (EduKSX-Ident #261). Status: Offen (Auslöser: Datenschutzprüfung je Modul
vor dem Echtbetrieb).

## 5. Issues

| Issue | Inhalt | Status |
| --- | --- | --- |
| #245 | dieses Konzept, abgenommen 18.12.2026 | 🟢 Erledigt |
| #258 | Schema `spec/v2/account-status` (BA14), abgenommen 18.12.2026 | 🟢 Erledigt |
| EduKSX-Ident #91 | Dienst-Tokens je Instanz, Zuordnung Instanz zu Organisation (BA5, BA9) | 🟢 Erledigt (EduKSX-Ident #91, 0.4.0) |
| EduKSX-Ident #92 | Endpunkt `POST /api/v1/accounts/status` | 🟢 Erledigt (EduKSX-Ident #92, 0.4.0) |
| EduKSX-Ident #84 | Löschregister nach Wiederherstellung anwenden (Voraussetzung, BA15) | Im Test (EduKSX-Ident #84, 0.4.0; getrennte Sicherung Offen: MarKusSX-Operation #214) |
| EduKSX-Ident #88 | Nicht zugestellte Ereignisse dem Betrieb melden (K7, bleibt nötig) | 🟢 Erledigt (EduKSX-Ident #88, 0.4.0) |
| EduKSX-Core #310 | Lauf im Modul: zwei Schritte, Notbremse, Pflichtlauf | 🟢 Erledigt (EduKSX-Core #310, 0.9.0) |
| MarKusSX-Operation #212 | Inhalt der Anfragen nirgends festhalten (A9) | Im Test (Probe MarKusSX-Operation #246) |
| #436 | BA18: Zuweisung im Übertritt ohne Zugehörigkeit; Umsetzung mit EduKSX-Ident #37 und EduKSX-Registry #510 | Im Test (EduKSX-Ident #37, 0.5.0-beta.2); Registry EduKSX-Registry #510 |
| #492 | BA19: Austritt, der für ein Konto nicht zählt; Umsetzung mit EduKSX-Core #484 (0.15.0) | 🟢 Erledigt (EduKSX-Core #484, 0.15.0) |
| #493 | BA20: Konto, das ein Modul absichtlich nicht sperrt; Umsetzung mit EduKSX-Core #496 (0.15.0), nachgeführt mit #502 | 🟢 Erledigt (EduKSX-Core #496, 0.15.0; #623, 0.17.0) |

## 6. Verlauf

- 18.12.2026: Konzept angelegt (#245), BA8 beschlossen. Prüfung durch den `privacy-reviewer`: «unbedenklich mit
  Auflagen» (A1–A14), eingearbeitet: zwei Schritte für alle Abweichungen, Notbremse neu gefasst, Stand-Kennung,
  Zuordnung je Instanz, Status `unassigned`, Fristen und Zuständigkeit bei angehaltenem Lauf (BA15, BA16).
- 18.12.2026: Abgenommen durch die projektverantwortliche Person (Kachel «Mergen, alles wie empfohlen»): BA1–BA16
  beschlossen, Restrisiko der Abfrage getragen.
- 18.12.2026: Schemas in `spec/v2/` (#258); Folge-Issues freigegeben.
- 23.12.2026: BA17 (Kachel, #363): Abfrage je Konto ohne Organisation für Module, die die Schule beim Konto nicht
  speichern; Schemas `account-status-request` und `account-status` ergänzt.
- 24.12.2026: BA18 (beschlossen per Kachel, #436): Eine gültige Zuweisung im Übertritt gilt im Abgleich der Registry als `active`,
  auch ohne Zugehörigkeit; nach ihrem Ende `removed`.
- 30.12.2026: BA19 und BA20 (beschlossen per Kachel, #492, #493): Das Modul kennzeichnet Konten, für die nur `unknown` zählt,
  und bestimmt, welche Konten es absichtlich nicht sperrt.
- 31.12.2026: BA20 nach `eduksx/core` 0.15.0 nachgeführt: Ablehnung und Notbremse, kein Schritt 2 für das ganze Konto (#502).
- 31.12.2026: BA20, Ablehnung bei `unknown` nur für das letzte Konto der Verwaltung (beschlossen per Kachel, #502).
- 01.01.2027: Status an den gebauten Stand angeglichen (#521), Inhalt unverändert.
