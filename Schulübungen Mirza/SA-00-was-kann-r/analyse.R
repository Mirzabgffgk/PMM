# ==============================================================================
# Aufgabe SA-00 — Was kann R?
# Name: Mirza Sadic
# Projekt: pmm-sa-00
# ==============================================================================

# ------------------------------------------------------------------------------
# Beispiel 1: Die Betriebsdaten von Null auf Vergleichstabelle
# ------------------------------------------------------------------------------

# 1a. Einlesen und Erstblick
library(tidyverse)
teile <- read_csv("daten/betriebsdaten.csv")
glimpse(teile)

# Wie viele Zeilen und Spalten hat die Tabelle?
# -> 120 Zeilen, 3 Spalten.

# Welchen Typ hat `masse_mm` laut `glimpse()`?
# -> <dbl> (double / Dezimalzahl).

# Was zeigt `glimpse()` für die ersten Werte von `maschine` an — und warum
# ist das Typ <chr> und nicht <dbl>?
# -> "M1", "M2", "M3" sind Text/Buchstaben+Zahl, keine Rechenzahlen.
#    Deshalb liest R sie als <chr> (character), nicht als <dbl>.

# 1b. Vorhersage, dann Kennzahlen
# Vorhersage vor dem Ausführen:
# - 3 Zeilen (eine pro Maschine: M1, M2, M3).
# - Mittelwerte ungefähr: M1 ca. 10,00 mm, M2 ca. 9,98 mm, M3 ca. 10,06 mm.

teile |>
  group_by(maschine) |>
  summarise(n = sum(!is.na(masse_mm)),
            mittel = mean(masse_mm, na.rm = TRUE))

# Kontrollwerte: M1 37 / 10.0 | M2 39 / 9.98 | M3 40 / 10.1
# Meine Werte passen (M1: n=37, mittel=10.00054; M2: n=39, mittel=9.97692;
# M3: n=40, mittel=10.06275).

# Warum hat M1 n = 37, obwohl es 40 Zeilen mit M1 gibt?
# -> Weil 3 Messwerte bei M1 fehlen (NA). sum(!is.na(masse_mm)) zählt nur
#    die Zeilen, in denen wirklich ein Wert gemessen wurde. NA zählt nicht mit.

# 1c. Toleranz prüfen
# Sollmaß ist 10,00 mm mit Toleranz +/- 0,15 mm.

# Vorhersage: Ohne na.rm = TRUE liefert der Befehl NA (oder ein problematisches
# Ergebnis), weil in den Daten NA-Werte vorkommen. Vergleiche mit NA ergeben NA,
# und sum() mit NA darin gibt NA zurück (dritter klassischer Fehler aus der Lektion:
# fehlende Werte vergiften die Rechnung, wenn man sie nicht explizit ignoriert).

sum(abs(teile$masse_mm - 10) > 0.15, na.rm = TRUE)
# Ergebnis: 6 Teile liegen außerhalb der Toleranz.

sum(abs(teile$masse_mm - 10) > 0.15)
# Ohne na.rm = TRUE kommt NA, weil die 4 fehlenden Messwerte die Summe
# "vergiften". Deshalb braucht man na.rm = TRUE.

# 1d. Skript als Abgabe
# Skript wurde von oben nach unten geschrieben und kann komplett mit
# Ctrl+Shift+S / Source ausgeführt werden (keine Konsolen-Handarbeit nötig).
# Hinweis: Der Pfad "daten/betriebsdaten.csv" muss zum Projekt passen.

# ------------------------------------------------------------------------------
# Beispiel 2: Selbsttest im W/o-Format (Antworten)
# ------------------------------------------------------------------------------

# 2.1 Der Code, der dein Ergebnis in einem Jahr noch erzeugen kann, steht …
# [ ] in der Console — dort wird er automatisch gesichert
# [ ] im Environment-Tab — dort sammelt R alles auf
# [x] im Skript — als gespeicherte Datei, zeilenweise ausführbar
# [ ] im Plots-Tab — Bilder genügen als Beleg

# 2.2 Du führst `mittel <- mean(c(10.01, 9.98, 10.03))` aus. Was druckt R danach sofort?
# [ ] 10.00667
# [ ] NA
# [ ] den Vektor c(10.01, 9.98, 10.03)
# [x] nichts — die Zuweisung speichert nur

# 2.3 Adelie 152/3701, Chinstrap 68/3733, Gentoo 124/5076. Welche Aussagen sind richtig?
# [x] Gentoo ist im Schnitt rund 1375 g schwerer als Adelie
# [ ] Gentoo ist die leichteste der drei Arten
# [x] Die Spalte n zählt die Pinguine je Art
# [ ] Die Mittelwerte in der Tabelle sind exakt, nicht gerundet

# 2.4 t-Test liefert p ≈ 5*10^-? (sehr kleiner p-Wert). Welche Aussagen sind richtig?
# [ ] Männchen und Weibchen wiegen im Schnitt gleich viel
# [x] Bloßes Messrauschen kann einen solchen Unterschied fast nie erzeugen
# [ ] Die Wahrscheinlichkeit, dass der Unterschied nicht existiert, beträgt 5*10^-?
# [x] Solche Prüfungen gehören zum Werkzeugkasten, den KM 7 behandelt

# 2.5 Excel gegen R: Welche Aussagen sind richtig?
# [x] In R steht jede Zeile des Wegs in der Datei
# [ ] `auswertung_final2_wirklich.xlsx` ist ein Beispiel für gutes Versionsmanagement
# [x] Bei 120.000 Zeilen bleibt der R-Code dieselbe Zeile
# [x] In R lässt sich das Skript erneut laufen lassen statt alles von Hand zu wiederholen

# 2.6 Der Pinguin-Streuplot: Welche Aussagen sind richtig?
# [ ] Der Plot zeigt 344 Punkte — jede Zeile ein Punkt
# [x] Es sind 342 Punkte, weil zwei Pinguine keine Messung haben
# [x] `aes()` ordnet die Spalten den Achsen zu, `geom_point()` zeichnet die Punkte
# [ ] Der Plot beweist, dass lange Flossen die Masse verursachen

# Kurzbegründungen (wie Musterlösung):
# 2.1: 1 richtig — nur Skript ist gespeichert.
# 2.2: 1 richtig — <- weist zu und druckt nichts.
# 2.3: 1,3 richtig — 5076-3701=1375; n=n() zählt; Gentoo ist schwerste; round() rundet.
# 2.4: 2,4 richtig — p-Wert misst Rauschen, nicht Existenz-Wahrscheinlichkeit; KM 7 Thema.
# 2.5: 1,3,4 richtig — die Excel-Datei ist schlechtes Versionsmanagement.
# 2.6: 2,3 richtig — 2 NA-Messungen; aes()/geom_point() Rollen; keine Kausalaussage.

# ------------------------------------------------------------------------------
# Beispiel 3: Transfer — Inseln statt Maschinen
# ------------------------------------------------------------------------------

# 3a. Vorhersage
# Vorhersage vor dem Ausführen:
# - 3 Zeilen (Biscoe, Dream, Torgersen).
# - Schwerste Insel vermutlich Biscoe, weil dort viele Gentoos leben (größte Art).

penguins |>
  group_by(island) |>
  summarise(n = n(), mittel = round(mean(body_mass_g, na.rm = TRUE)))

# 3b. Ausführen und vergleichen
# Kontrollwerte: Biscoe 168/4716 | Dream 124/3713 | Torgersen 52/3706
# Vorhersage war richtig: 3 Zeilen und Biscoe ist am schwersten.

# 3c. Warum ist Biscoe so schwer?
penguins |>
  count(species, island)

# Verteilung (palmerpenguins):
# Adelie    Biscoe     44
# Adelie    Dream      56
# Adelie    Torgersen  52
# Chinstrap Dream      68
# Gentoo    Biscoe    124
#
# Erklärung: Gentoos sind im Schnitt die schwersten Pinguine (ca. 5076 g) und
# kommen laut count() ausschließlich auf Biscoe vor (124 Tiere). Zusammen mit
# den 44 Adelies ergibt das für Biscoe den höchsten Insel-Mittelwert.
#
# Welche Art kommt nur auf einer einzigen Insel vor — und auf welcher?
# -> Gentoo kommt nur auf Biscoe vor. (Chinstrap kommt auch nur auf Dream vor.)

# 3d. Ein letzter Blick
t.test(body_mass_g ~ sex, data = penguins)
# p-Wert-Zeile notieren (aus R-Ausgabe): p-value ist extrem klein (< 2.2e-16).

# Vermutung: t.test(body_mass_g ~ island, data = penguins) läuft NICHT einfach so
# weiter, weil ein t-Test nur zwei Gruppen vergleichen kann. "island" hat aber
# drei Gruppen (Biscoe, Dream, Torgersen). Dafür braucht man ein anderes Verfahren
# (z. B. ANOVA) — Thema KM 7.
