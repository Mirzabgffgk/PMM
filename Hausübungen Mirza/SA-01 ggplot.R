# Hausaufgabe SA-01 - Daten visualisieren (ggplot)
# Name: Mirza Sadic

# 1. Setup + erstes Ritual
library(tidyverse)
library(palmerpenguins)

glimpse(penguins)
# 344 Zeilen (Pinguine), 8 Spalten
# species: fct, body_mass_g: int

# 2. Die Einstiegsfrage nachbauen
ggplot(penguins,
       aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossenlänge (mm)", y = "Körpermasse (g)")
# Im Durchschnitt steigt die Körpermasse mit der Flossenlänge bei allen drei Arten.
# Am schwersten ist die Art Gentoo.

# 3a. Vorhersage: Unterschied color als Einstellung vs. Mapping
ggplot(penguins, aes(x = species, y = body_mass_g)) + geom_point(color = "red")
ggplot(penguins, aes(x = species, y = body_mass_g, color = species)) + geom_point()
# Erste Zeile: alle Punkte rot (feste Einstellung außerhalb von aes()).
# Zweite Zeile: Punkte nach species gefärbt + Legende (Mapping innerhalb von aes()).

# 3b. + am Zeilenanfang
# ggplot(penguins, aes(x = body_mass_g))
#   + geom_histogram(binwidth = 250)
# Fehler: R führt die erste Zeile allein aus; "+ geom_histogram(...)" hat dann
# kein linkes Objekt -> "Cannot use '+' with a single argument" / "unexpected '+'".
# Richtig: + immer ans Zeilenende.

# 4. Eigene Frage
# Frage: Besteht ein Zusammenhang zwischen Schnabellänge und Körpergewicht?
ggplot(data = penguins, aes(x = bill_length_mm, y = body_mass_g)) +
  geom_point() +
  geom_smooth() +
  labs(x = "Schnabellänge (mm)", y = "Körpergewicht (g)")
# Der Plot zeigt pro Pinguin einen Punkt (x = Schnabellänge, y = Körpergewicht).
# Die Smooth-Linie zeigt einen leicht steigenden Zusammenhang: längere Schnäbel
# gehen tendenziell mit etwas höherem Körpergewicht einher, bei starker Streuung.
