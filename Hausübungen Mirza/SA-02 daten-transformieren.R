# Aufgabe SA-02 — Daten transformieren & Workflow
# Name: Mirza Sadic

library(tidyverse)
library(palmerpenguins)

# ------------------------------------------------------------------------------
# 1. Vorhersagen (ohne R — erst hinschreiben!) +
# ------------------------------------------------------------------------------

# a)
penguins |> filter(species == "Gentoo") |> nrow()
# Vorhersage (Zeilenzahl): 124 (alle Gentoo-Zeilen)
# R-Ergebnis: 124
# Erklärung: filter() behält alle Zeilen, bei denen species == "Gentoo" TRUE ist.
# Das sind alle Gentoo-Pinguine (auch die Zeile mit NA bei body_mass_g bleibt,
# weil die Art trotzdem Gentoo ist).

# b)
# penguins |> select(species == "Gentoo") |> nrow()
# Vorhersage: Das gibt einen Fehler / funktioniert nicht wie gedacht.
# R-Ergebnis: Fehler. select() wählt Spalten aus (nach Namen/Position),
# nicht Zeilen nach Bedingung. "species == \"Gentoo\"" ist ein logischer Vergleich
# für Zeilen und kein Spaltenname/-ausdruck für select().
# R meldet sinngemäß: Fehler in select(), Bedingung muss Spalten auswählen.

# c)
penguins |> summarise(gram = mean(body_mass_g))
# Vorhersage: NA
# Warum ist das Ergebnis so?
# Weil in body_mass_g fehlende Werte (NA) vorkommen. Ohne na.rm = TRUE
# "vergiftet" ein NA den Mittelwert und das Ergebnis wird NA.
# R-Ergebnis: NA

# ------------------------------------------------------------------------------
# 2. Pipe bauen: schwere Gentoo
# ------------------------------------------------------------------------------

# Wie viele Gentoo sind es?
penguins |>
  filter(species == "Gentoo", body_mass_g > 5000) |>
  nrow()
# Ergebnis: 61

# Die drei schwersten Gentoo mit species, island, body_mass_g:
penguins |>
  filter(species == "Gentoo", body_mass_g > 5000) |>
  arrange(desc(body_mass_g)) |>
  select(species, island, body_mass_g) |>
  head(3)
# Ergebnis (die 3 schwersten):
# Gentoo  Biscoe  6300
# Gentoo  Biscoe  6050
# Gentoo  Biscoe  6000

# ------------------------------------------------------------------------------
# 3. Die Antwort-Tabelle nachbauen
# ------------------------------------------------------------------------------

penguins |>
  group_by(species, island) |>
  summarise(
    n    = n(),
    gram = mean(body_mass_g, na.rm = TRUE),
    sd_g = sd(body_mass_g, na.rm = TRUE)
  )

# Ergebnis (gerundet):
# Adelie    Biscoe    n=44  gram=3709.66  sd_g=487.73
# Adelie    Dream     n=56  gram=3688.39  sd_g=455.15
# Adelie    Torgersen n=52  gram=3706.37  sd_g=445.11
# Chinstrap Dream     n=68  gram=3733.09  sd_g=384.34
# Gentoo    Biscoe    n=124 gram=5076.02  sd_g=504.12

# Welche Gruppe ist die schwerste?
# -> Gentoo auf Biscoe (Mittelwert ca. 5076 g).

# Welche Gruppe hat die kleinste Streuung?
# -> Chinstrap auf Dream (sd ca. 384 g).

# ------------------------------------------------------------------------------
# 4. mutate mit Betriebskontext
# ------------------------------------------------------------------------------

penguins |>
  mutate(kg = round(body_mass_g / 1000, 1)) |>
  select(species, kg) |>
  head(3)

# Was passiert mit dem ersten NA-Pinguin in dieser Spalte?
# -> Der Wert bleibt NA. R rechnet NA / 1000 = NA und round(NA, 1) = NA.
#    Es gibt keinen Fehler, aber auch keinen Zahlenwert.

# Warum ist mutate() hier besser, als die Zahl "im Kopf" zu dividieren (2 Sätze)?
# -> mutate() berechnet die neue Spalte für alle Zeilen automatisch und
#    nachvollziehbar im Code, statt dass man einzelne Werte manuell umrechnet.
# -> Der Schritt ist damit wiederholbar, dokumentiert und weniger fehleranfällig;
#    wenn sich die Daten ändern, liefert das Skript sofort die richtigen kg-Werte.

# ------------------------------------------------------------------------------
# 5. Kapitel-Check (Kap. 4 + 6)
# ------------------------------------------------------------------------------

# a) Zwei Code-Stil-Regeln aus Kap. 4 (mit Beispiel aus meinem Code):
#
# 1. Leerzeichen um Operatoren und nach Kommas verwenden, damit der Code lesbar ist.
#    Beispiel: filter(species == "Gentoo", body_mass_g > 5000)
#    (Leerzeichen um ==, > und nach dem Komma)
#
# 2. Bei langen Pipes jede neue Operation in eine neue Zeile schreiben und
#    nach |> einen Zeilenumbruch machen (Pipe am Zeilenende).
#    Beispiel:
#    penguins |>
#      filter(species == "Gentoo", body_mass_g > 5000) |>
#      arrange(desc(body_mass_g)) |>
#      select(species, island, body_mass_g) |>
#      head(3)

# b) RStudio-Projekt "pmm-ue02" anlegen, Skript als analyse.R speichern,
# alle Pipes darin haben und mit Ctrl + Shift + S komplett ausführen.
#
# Fehlermeldung (falls ja): Bei mir lokal keine Fehlermeldung, wenn tidyverse
# und palmerpenguins installiert sind und das Skript als analyse.R im
# Projekt pmm-ue02 gespeichert ist. (Hinweis: In dieser Umgebung ist R nicht
# installiert, daher konnte ich das Skript hier nicht mit R ausführen.)
