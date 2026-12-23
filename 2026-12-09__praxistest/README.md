# Praxistest PMM — 5AHWIT — 9. Dezember 2026

Name: Mirza Sadic

Abgabe im eigenen Repo: RStudio-Projekt (`analyse.R`, `.Rproj`, `daten/`),
ausgefülltes `baeckerei.xlsx` und dieses `README.md` mit den Antworten.

## Ergebnisübersicht Aufgabe 1 und 2

Kreuztabelle Backlinie × `is_ok` (Sollgewicht 80 g, Toleranz ± 1,5 g, 8 NA):

| Linie | ausserhalb | in_Toleranz | Summe |
|---|---:|---:|---:|
| L1 | 6 | 92 | 98 |
| L2 | 8 | 89 | 97 |
| L3 | 6 | 93 | 99 |
| L4 | 19 | 79 | 98 |
| Summe | 39 | 353 | 392 |

Chi-Quadrat in R und Excel: **X² = 13,331 · df = 3 · p = 0,00397**

---

## Deine Antworten

### Aufgabe 3

**3a** (2 P) Der p-Wert aus Aufgabe 2 bei df = 3 beträgt **0,00397** (≈ 0,004).
Im Versuch 1 ergibt sich bei df = 1 **p = 0,000261** und bei df = 6 **p = 0,0381**.
Der p-Wert ändert sich, obwohl X² gleich bleibt (13,331), weil er immer aus
**X² und den Freiheitsgraden** zusammen berechnet wird: Bei mehr Freiheitsgraden
liegt die Chi-Quadrat-Verteilung weiter rechts (ihr Mittelwert ist df), dieselbe
Abweichung X² ist also weniger ungewöhnlich und der p-Wert wird größer; bei
df = 1 ist die Verteilung dichter links, darum wird der p-Wert kleiner.

**3b** (2 P) Verdoppelt man alle acht beobachteten Häufigkeiten, steigt X² von
13,331 auf **26,662** (genau das Doppelte), weil Zeilen-, Spalten- und
Gesamtsummen sich ebenfalls verdoppeln, die erwarteten Häufigkeiten sich
verdoppeln und damit jeder Zellbeitrag (Abweichung² ÷ erwartet) verdoppelt wird.
Die Backlinien liefern dadurch **nicht** unterschiedlichere Ergebnisse als
vorher: Das Muster der Abweichungen bleibt proportional gleich (weiterhin fällt
vor allem L4 mit 38 statt erwartet 19,5 Ausschuss-Teiglingen auf), nur die
Fallzahl und damit X² sind größer. Der p-Wert wird zwar kleiner (p ≈ 0,0000067),
aber das sagt nur „signifikanter", nicht „inhaltlich stärker".

**3c** (2 P) Bei X² = 2,1 und df = (4 − 1) · (2 − 1) = 3 liegt der Wert deutlich
unter dem Grenzwert 7,81 für p < 0,05, also ist **p > 0,05** (ca. 0,55). Die
Entscheidung lautet: **H₀ beibehalten** (nicht verwerfen). Das bedeutet für diese
Bäckerei, dass es keinen statistischen Beleg für einen Zusammenhang zwischen
Backlinie und Toleranzstatus gibt — man kann aber nicht beweisen, dass die vier
Linien tatsächlich gleich gut sind, und man darf keine Linie als die beste oder
schlechteste auszeichnen.

**3d** (2 P) Nein, der Zusammenhang bei den Studierenden ist nicht „4000-mal
stärker". X² wird erstens durch die **Fallzahl** größer (362 461 statt 392
Beobachtungen, also rund 924-mal mehr Fälle) und zweitens durch die **Zahl der
Zellen bzw. Freiheitsgrade** (10 × 6 = 60 Zellen mit df = 45 statt 4 × 2 = 8
Zellen mit df = 3). Deshalb kann X² bei den Studierenden viel größer sein, ohne
dass die Abweichungen inhaltlich um ein Vielfaches stärker wären; für einen
Vergleich der Stärke müsste man die standardisierten Residuen oder ein
Effektmaß ansehen.

### Aufgabe 4

**4a** (2 P) Den höchsten Frauenanteil im Bachelor hat **Gesundheit und Soziales
mit 76,9 %** (Pädagogik folgt mit 70,5 %), den niedrigsten **Informatik und
Kommunikation mit 20,4 %** (Technik und Ingenieurwesen 31,4 %).

**4b** (3 P) Die drei Zellen mit der größten Abweichung (standardisierte
Residuen aus der Konsole) sind:

1. **Informatik und Kommunikation, Bachelor männlich: +79,9** — dort werden
   deutlich mehr Männer beobachtet als erwartet.
2. **Technik und Ingenieurwesen, Bachelor männlich: +69,4** — ebenfalls mehr
   Männer als erwartet.
3. **Pädagogik, Bachelor weiblich: +69,4** — deutlich mehr Frauen als erwartet.

(Als Nächste folgen Gesundheit und Soziales, Bachelor männlich mit −56,5 und
Pädagogik, Master männlich mit −55,3, also weniger Männer als erwartet.)

**4c** (3 P) Pädagogik, Gesundheit und Soziales, Sozial- sowie Kunst- und
Geisteswissenschaften sind stärker von Frauen besetzt als erwartet (z. B.
Pädagogik Bachelor 70,5 %, Master 77,4 %; Gesundheit und Soziales Bachelor
76,9 %), während Informatik und Kommunikation sowie Technik und Ingenieurwesen
stark von Männern besetzt sind (Informatik Bachelor 20,4 % Frauen, Technik
Bachelor 31,4 % Frauen). Dieses Grundmuster bleibt vom Bachelor über den Master
zum Doktorat bestehen (Informatik 20,4 % / 22,7 % / 21,4 %, Technik 31,4 % /
33,1 % / 29,8 %). Die Ausprägung verschiebt sich aber: Bei Gesundheit und
Soziales sinkt der Frauenanteil von 76,9 % im Bachelor auf 60,3 % im Master und
53,7 % im Doktorat, bei den Naturwissenschaften von 52,5 % auf 40,5 %, während
Pädagogik hoch bleibt.

**4d** (2 P) Zwei mögliche Erklärungen sind erstens unterschiedliche
Studieninteressen und gesellschaftliche Rollenbilder bei der Fachwahl und
zweitens unterschiedliche Übergangs- und Abschlussquoten in Master und Doktorat
je nach Fachrichtung (z. B. mehr berufliche Einstiege nach dem Bachelor bei
Gesundheit und Soziales). Der Chi-Quadrat-Test sagt über diese Ursachen
**nichts**: Er weist nur nach, dass Fachrichtung und Geschlecht bzw.
Abschlussebene nicht unabhängig sind, aber er erklärt keine Kausalität und
bewertet die Ursachen nicht.
