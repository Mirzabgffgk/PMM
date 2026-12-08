# ==============================================================================
# Aufgabe KM5-02 — Binomialverteilung und Annahmeschwelle
# Name: Mirza Sadic
# Abgabe: 01.12.2026
# Datei: Hausübung Mirza Sadic 01.12.2026.R
# ==============================================================================

# Setup (wie in der Aufgabe):
# RStudio-Projekt pmm-km5-02, Skript analyse.R
# library(tidyverse)  # wird für Aufgabe 5 gebraucht

# ------------------------------------------------------------------------------
# 1. Vorhersagen (ohne R — erst hinschreiben!)
# ------------------------------------------------------------------------------

# a) Eine Maschine hat 5 % Ausschuss. Du prüfst 5 Teile.
#    Wie wahrscheinlich ist KEIN defektes Teil?
dbinom(0, 5, 0.05)
# Ergebnis: 0.7737809  (ca. 77,4 %)
#
# Vorhersage: ca. 77 % (weil 0,95^5 knapp unter 0,78 liegt).

# b) Wie wahrscheinlich ist MINDESTENS ein defektes Teil?
pbinom(0, 5, 0.05, lower.tail = FALSE)
# Ergebnis: 0.2262191  (ca. 22,6 %)
#
# Vorhersage: ca. 23 %.
# Warum kann das Ergebnis aus a) nicht größer sein als 1 minus dem Ergebnis aus b)?
# Antwort: Weil "kein defektes Teil" und "mindestens ein defektes Teil"
# Gegenereignisse sind. Ihre Wahrscheinlichkeiten ergänzen sich immer zu 1:
# P(X = 0) = 1 - P(X >= 1). Deshalb ist P(X = 0) genau 1 minus Ergebnis aus b).

# c) Bei n = 10, p = 0,10:
#    Erwartungswert: E[X] = n * p = 10 * 0,10 = 1 defektes Teil im Mittel.
#    Die Akzeptwahrscheinlichkeit für "höchstens 2 Fehler" wird mit steigendem n
#    KLEINER (bei gleicher Fehlerquote p), weil bei mehr geprüften Teilen die
#    Chance steigt, dass mehr als 2 defekte dabei sind.

# ------------------------------------------------------------------------------
# 2. d/p/q/r — die vier Ansichten
# ------------------------------------------------------------------------------

# a) n = 20, p = 0,15, Wahrscheinlichkeiten für 0 bis 5 Fehler
data.frame(k = 0:5, p = dbinom(0:5, 20, 0.15))
#   k          p
# 1 0 0.03875953
# 2 1 0.13679835
# 3 2 0.22933840
# 4 3 0.24282890  <- am größten
# 5 4 0.18212168
# 6 5 0.10284518
#
# Antwort: Am größten ist P(X = 3) = 0,2428 (24,3 %). Das passt zum Erwartungswert
# n*p = 20*0,15 = 3.

# b) Welche Rechnung liefert "höchstens 2 Fehler"?
pbinom(2, 20, 0.15)
# 0.4048963  -> richtig: P(X <= 2) = P(0) + P(1) + P(2)

1 - pbinom(1, 20, 0.15)
# 0.8244421  -> falsch für "höchstens 2", das ist P(X >= 2) bzw. 1 - P(X <= 1)
#
# Antwort: pbinom(2, 20, 0.15) ist richtig. Die zweite Rechnung zieht nur
# P(X <= 1) von 1 ab und liefert damit P(X >= 2) (mindestens 2 Fehler), also
# etwas ganz anderes. Sie sind nicht gleich, weil die Grenze unterschiedlich ist.

# c) 95-%-Quantile bei n = 20, p = 0,15
qbinom(0.95, 20, 0.15)
# Ergebnis: 6
#
# Interpretation: Mit 95 % Wahrscheinlichkeit treten bei n = 20 und p = 0,15
# höchstens 6 Fehler auf. Für eine Annahmeprüfung heißt das: Wenn man bis zu
# 6 Fehler toleriert, wird ein Los mit echter Fehlerquote 15 % in rund 95 %
# der Fälle (genauer: 97,8 %) angenommen; bei einer Grenze von 5 läge man
# noch unter 95 %.

# ------------------------------------------------------------------------------
# 3. OC-Tabellen selbst konstruieren
# ------------------------------------------------------------------------------

pfehler <- seq(0.05, 0.30, by = 0.05)
sapply(0:4, function(c) round(pbinom(c, 20, pfehler), 4))

# a) Tabelle (Zeilen: Fehlerquote p, Spalten: Annahmeschwelle c)
#        c=0     c=1     c=2     c=3     c=4
# p=0.05 0.3585  0.7358  0.9245  0.9841  0.9974
# p=0.10 0.1216  0.3917  0.6769  0.8670  0.9568
# p=0.15 0.0388  0.1756  0.4049  0.6477  0.8298
# p=0.20 0.0115  0.0692  0.2061  0.4114  0.6296
# p=0.25 0.0032  0.0243  0.0913  0.2252  0.4148
# p=0.30 0.0008  0.0076  0.0355  0.1071  0.2375

# b) Trennschärfe = P(annehmen | p = 0,05) - P(annehmen | p = 0,15)
# c=0: 0.3585 - 0.0388 = 0.3197
# c=1: 0.7358 - 0.1756 = 0.5603  <- bester Plan
# c=2: 0.9245 - 0.4049 = 0.5196
# c=3: 0.9841 - 0.6477 = 0.3364
# c=4: 0.9974 - 0.8298 = 0.1676
#
# Bester Plan (n, c): (20, 1)
# Trennschärfe: 0,5603 (56,0 %)

# c) Vergleich mit Plan (n = 10, c = 1) aus der Lektion:
pbinom(1, 10, 0.05) - pbinom(1, 10, 0.15)
# 0.9138616 - 0.5442998 = 0.3695618
#
# Antwort: Der Plan (n = 20, c = 1) hat die bessere Trennschärfe (0,5603 statt
# 0,3696). Dafür zahlt man den doppelten Prüfaufwand: 20 statt 10 geprüfte Teile
# pro Los.

# ------------------------------------------------------------------------------
# 4. Die Annahmeschwelle rückwärts
# ------------------------------------------------------------------------------

# a) Größtes n mit P(X <= 2 | n, p=0.10) >= 0.95
sapply(1:20, function(n) round(pbinom(2, n, 0.10), 4))
# n=1  1.0000
# n=2  1.0000
# n=3  0.9990
# n=4  0.9963
# n=5  0.9914
# n=6  0.9842
# n=7  0.9743
# n=8  0.9619  <- letztes n mit >= 0.95
# n=9  0.9470  <- unter 0.95
# ...
#
# Größtes zulässiges n: 8
# Akzeptwahrscheinlichkeit dort: 0,9619 (96,19 %)

# b) Warum ist das die interessante Frage?
# Antwort: Man will so viel wie möglich prüfen, um schlechte Lose besser zu
# erkennen, darf dabei aber die 95-%-Garantie für gute Lose nicht verletzen.
# Bei n = 1 wäre die Garantie zwar 100 %, aber die Prüfung wäre praktisch
# wertlos, weil fast jedes Los (auch ein schlechtes) durchrutscht.

# c) Warenrisiko bei schlechtem Prozess p = 0,15
pbinom(2, 8, 0.15)
# 0.8947872
#
# Warenrisiko: Bei p = 0,15 wird das Los trotzdem mit 89,48 % Wahrscheinlichkeit
# angenommen. Das heißt: Schlechte Lose (15 % Ausschuss) werden viel zu oft
# fälschlich akzeptiert — das Risiko liegt beim Kunden (Warenrisiko).

# d) Kunde erhöht c auf 3
sapply(1:20, function(n) round(pbinom(3, n, 0.10), 4))
# n=14 0.9559
# n=15 0.9444  <- Grenze
# Größtes zulässiges n bei c=3: 14 (P = 0,9559)

pbinom(3, 15, 0.15)
# 0.8226552  (für n=15; bei n=14 wäre es noch höher)

# Gewinn: Man darf von n = 8 auf n = 14 erhöhen (6 Teile mehr prüfen).
# Warenrisiko jetzt (bei n=14, p=0,15): pbinom(3,14,0.15) = 0,8535; bei n=15: 0,8227.
# Antwort: Durch die höhere Toleranz (c=3 statt c=2) bleibt die 95-%-Garantie
# für gute Lose bis n=14 erhalten. Der Preis: Das Warenrisiko bleibt hoch, ein
# schlechtes Los mit p=0,15 wird bei n=14 immer noch mit ca. 85,35 % angenommen.

# ------------------------------------------------------------------------------
# 5. Zurück zu unseren Betriebsdaten
# ------------------------------------------------------------------------------

library(tidyverse)
daten <- read_csv("betriebsdaten.csv")
# (Pfad ggf. anpassen, z.B. ".../assets/betriebsdaten.csv" oder
#  "Hausübungen Mirza/hü/data/betriebsdaten.csv")

# a) Anteil außerhalb der Toleranz 10,00 ± 0,15 mm
daten |>
  filter(!is.na(masse_mm)) |>
  mutate(iok = abs(masse_mm - 10) > 0.15) |>
  group_by(maschine) |>
  summarise(n = n(), ausserhalb = sum(iok),
            anteil = round(mean(iok), 4))

# Ergebnis:
# maschine     n ausserhalb anteil
# M1          37          0 0.0000
# M2          39          0 0.0000
# M3          40          6 0.1500

# b) Wahrscheinlichkeit für 6 oder mehr defekte bei wahrer Quote 10 %
pbinom(5, 40, 0.10, lower.tail = FALSE)
# 0.2062727  (ca. 20,63 %)

# c) Antwort an die Kundin:
# "6 Ausschussteile bei 40 geprüften Teilen wirken auffällig, aber sie sind
# bei einer wahren Ausschussquote von 10 % kein Beweis für ein schlechteres
# M3. Die Wahrscheinlichkeit, bei p = 0,10 trotzdem 6 oder mehr defekte Teile
# zu sehen, liegt bei rund 20,6 %. Das ist nicht selten. Ein einzelner
# Stichprobenbefund kann also auch durch Zufall entstehen und reicht allein
# nicht als Nachweis für eine erhöhte Fehlerquote."

# d) Kleinstes n für Entdeckungswahrscheinlichkeit >= 80 % bei p=0,15, c<=4 normal
sapply(20:60, function(n) 1 - pbinom(4, n, 0.15))  # Entdeckungswahrscheinlichkeit
sapply(20:60, function(n) 1 - pbinom(4, n, 0.10))  # Fehlalarm (bei gutem Prozess)

# Auswertung (Auszug):
# n=42: det=0.7755  fa=0.4121
# n=43: det=0.7931  fa=0.4325  <- knapp unter 80 %
# n=44: det=0.8097  fa=0.4528  <- ab hier >= 80 %
#
# Kleinstes n: 44
# Entdeckungswahrscheinlichkeit: 0,8097 (80,97 %)

# e) Fehlalarm bei diesem n (gutes Los, p = 0,10):
# 1 - pbinom(4, 44, 0.10) = 0,4528 (45,28 %)
#
# Antwort: Bei n = 44 wird ein gutes Los mit 10 % Ausschuss trotzdem in etwa
# 45,3 % der Fälle fälschlich zurückgewiesen, während ein schlechtes Los mit
# 15 % Ausschuss in 81,0 % der Fälle entdeckt wird. Das bedeutet: Die Prüfung
# entdeckt schlechte Lose zwar ziemlich gut, erzeugt aber sehr viele Fehlalarme.
# Für den Prüfaufwand ist dieser Plan deshalb teuer und unausgewogen — man
# braucht entweder einen besseren Plan (anderes n/c) oder man akzeptiert dieses
# Verhältnis bewusst.

# ------------------------------------------------------------------------------
# 6. Kapitel-Check (Navarro Kap. 9)
# ------------------------------------------------------------------------------

# a) Drei Bedingungen für die Binomialverteilung:
# 1. Feste Anzahl von Versuchen n (hier: n geprüfte Teile pro Maschine/Stichprobe).
#    -> Erfüllt: z.B. 40 Teile bei M3.
# 2. Jeder Versuch hat nur zwei mögliche Ausgänge (Erfolg/Misserfolg), z.B.
#    "innerhalb Toleranz" / "außerhalb Toleranz".
#    -> Erfüllt: i.O. oder Ausschuss (außerhalb 10,00 ± 0,15 mm).
# 3. Die Versuche sind unabhängig und die Erfolgswahrscheinlichkeit p ist bei
#    jedem Versuch gleich.
#    -> Nur näherungsweise erfüllt: In der Praxis können Teile aus derselben
#    Charge/Maschine voneinander abhängen (gleiche Einstellung, Werkzeugverschleiß,
#    Materialcharge). Deshalb ist Unabhängigkeit hier eine Modellannahme.

# b) Unterschied Produzentenrisiko / Warenrisiko:
# Produzentenrisiko (Alpha-Fehler): Ein eigentlich gutes Los wird fälschlich
# zurückgewiesen — der Schaden liegt beim Produzenten.
# Warenrisiko (Beta-Fehler): Ein eigentlich schlechtes Los wird fälschlich
# angenommen — der Schaden liegt beim Kunden.
# Ein Kunde, der nur seine eigene Ausschussquote sehen will, trägt vor allem das
# Warenrisiko: Er möchte vermeiden, dass schlechte Ware bei ihm ankommt.
