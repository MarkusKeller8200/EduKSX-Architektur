# Register der Datenschutz-Auflagen – EduKSX-Architektur

Hier stehen die Auflagen aus den Datenschutzprüfungen (anwendbares Recht: IDG (Kanton Zürich), DSG). Das Register gilt ab
Personendaten. Berührt eine Arbeit Personendaten, Anmeldung, Rechte, Protokolle, Exporte, Schnittstellen oder externe Dienste, prüft sie der
Subagent `privacy-reviewer`: zuerst den Plan, dann die Umsetzung. Eine solche Arbeit gilt erst als fertig, wenn ihre
Auflagen hier erfüllt sind. Das Register ist keine Rechtsauskunft und keine Aussage, dass das Projekt
datenschutzkonform ist. Es enthält keine Personendaten.

**Status je Auflage:** Offen, In Arbeit, Im Test, 🟢 Erledigt. Eine Auflage setzt erst die Nachprüfung bzw.
Projektverantwortliche:r auf «Erledigt». Offene Auflagen werden nachgeführt, nie stillschweigend gestrichen.

**Beta-Regel (ab «besonders schützenswert»):** Ein Pull Request darf als Beta gemergt werden, wenn nur Auflagen der Schwere «vor dem Echtbetrieb» offen sind; blockierende Auflagen sind vorher erfüllt. Vor dem Echtbetrieb werden alle Einwände, besonders die des Datenschutzes, in einer abschliessenden Prüfung erneut aufgenommen.

## Prüfungen

Geprüft hat jeweils der `privacy-reviewer` in eigenem Kontext, nicht die Stelle, die geplant oder umgesetzt hat.

| Prüfung | Datum | Gegenstand (Plan, Issue, PR) | Urteil | Auflagen |
| ------- | ----- | ---------------------------- | ------ | -------- |
| P1 | 27.12.2026 | Entwurf der Konzepte zu 0.8.0 (#317 bis #320, #337, #349, #405, #412, #421, #424, #426, #440, #449, #452, #459, #461) | unbedenklich mit Auflagen; die Einarbeitung ist nicht erneut geprüft | 1 bis 19 |

Urteile: «unbedenklich», «unbedenklich mit Auflagen» oder «nicht freigeben». Ein Urteil über einen Plan gilt nicht für
die Umsetzung.

**Nicht geprüft:** Verträge, Hosting, Einstellungen des Anmeldedienstes, Rechtsgrundlagen der Schulen und die Einarbeitung der Auflagen.

## Auflagen

| Nr. | Prüfung | Schwere | Kurztext | Fundstelle bzw. Umsetzung | Status |
| --- | ------- | ------- | -------- | ------------------------- | ------ |
| 1 | P1 | blockierend | Befehl für höhere Ränge nur zu zweit | ANMELDUNG ZF10, ROLLEN SB3 | Im Test |
| 2 | P1 | blockierend | Mehrere Organisationen, veralteter Rang | ANMELDUNG ZF8, ZF10 | Im Test |
| 3 | P1 | blockierend | Alte Konten ohne Passkey | ANMELDUNG PM4; T8 ZU PRÜFEN | Offen |
| 4 | P1 | blockierend | Einsicht des Betriebs bei geschützten Werten | PROTOKOLLIERUNG §3a | Im Test |
| 5 | P1 | blockierend | Rückweg und Löschung beim Ruheregister | ROLLEN MX6 | Im Test |
| 6 | P1 | vor dem Echtbetrieb | Absprache zweier Personen | ANMELDUNG ZF10; Folgenabschätzung je Modul | Offen |
| 7 | P1 | vor dem Echtbetrieb | Entsperren gibt Zugang zurück | ANMELDUNG ZF9 | Im Test |
| 8 | P1 | vor dem Echtbetrieb | Übertritt: Zurücksetzen und Ausnahme wirken über die Schule hinaus | ANMELDUNG PP17; Machbarkeit ZU PRÜFEN | Offen |
| 9 | P1 | vor dem Echtbetrieb | Geschützte Werte: Rollen, Faktor, Notfall, Auskunft | ROLLEN GW1, GW2, GW5 | Im Test |
| 10 | P1 | vor dem Echtbetrieb | Dienste: Nachweis je Datensatz | ROLLEN DT7 | Im Test |
| 11 | P1 | vor dem Echtbetrieb | Dienste mit besonders schützenswerten Rechten | ROLLEN MX15 | Im Test |
| 12 | P1 | vor dem Echtbetrieb | Frische der Anmeldung am Server, Abgleich | ROLLEN SB1, SB4 | Im Test |
| 13 | P1 | vor dem Echtbetrieb | Verweis im Token, beendete Zuweisungen | IDENT IA14, IA16 | Im Test |
| 14 | P1 | vor dem Echtbetrieb | Obergrenze 5 Jahre | ANMELDUNG VK4; ZU PRÜFEN (#22) | Offen |
| 15 | P1 | vor dem Echtbetrieb | Datum am Konto nur für den Halt | ROLLEN GR11; Höchstdauer ZU PRÜFEN (#22) | Offen |
| 16 | P1 | vor dem Echtbetrieb | Link und Code immer aus zwei Händen | IDENT VS12 (beschlossen 28.12.2026) | Im Test |
| 17 | P1 | vor dem Echtbetrieb | Gerätesitzung ohne Höchstdauer, KI-Anbieter | ANMELDUNG AN19, PLATTFORM 4.2 | Offen |
| 18 | P1 | vor dem Echtbetrieb | `time`: Ankunft, Push, Karte | PLATTFORM 4.2 | Im Test |
| 19 | P1 | vor dem Echtbetrieb | Datenschutzdokumente nachführen | diese Liste; Folgenabschätzung je Modul offen | Offen |

Schwere: blockierend (vor dem Merge), vor dem Echtbetrieb, Hinweis. Nummern werden nicht neu vergeben.
