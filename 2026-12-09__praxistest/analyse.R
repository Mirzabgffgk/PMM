# Praxistest PMM - 9. Dezember 2026 - Aufgabe 1: Teiglinge in der Bäckerei
# Name: Mirza Sadic
# Sollgewicht 80 g, Toleranz +/- 1,5 g

library(tidyverse)

# 2. Einlesen: ";" als Trennzeichen, "," als Dezimalzeichen (deutsche Schreibweise)
teiglinge <- read_csv2("daten/teiglinge.csv")

# Kontrolle der ersten Gewichte gegen die Datei:
# 79,3 | 79,3 | 79,9 | 79,8 | 80,4 | 78,9 | 81,1 | 80,0
head(teiglinge$gewicht_g, 8)

# 3. Spalte is_ok: NA bleibt NA, sonst "in_Toleranz" oder "ausserhalb"
teiglinge <- teiglinge |>
  mutate(is_ok = if_else(
    is.na(gewicht_g), NA,
    if_else(round(abs(gewicht_g - 80), 10) > 1.5,
            "ausserhalb", "in_Toleranz")))

# 4. Kreuztabelle Backlinie x is_ok und Chi-Quadrat-Test
tab <- table(linie = teiglinge$linie, is_ok = teiglinge$is_ok)
tab
#           ausserhalb in_Toleranz
# L1                 6          92
# L2                 8          89
# L3                 6          93
# L4                19          79

chisq.test(tab)
# X-squared = 13.331, df = 3, p-value = 0.003973
