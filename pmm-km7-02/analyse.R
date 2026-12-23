# ==============================================================================
# Aufgabe KM7-02 — Der Chi-Quadrat-Test
# Name: Mirza Sadic
# Projekt: pmm-km7-02
# ==============================================================================

library(tidyverse)

# ------------------------------------------------------------------------------
# Beispiel 1: Die Chi-Tests an den Betriebsdaten
# ------------------------------------------------------------------------------

# 1a. Der Datensatz
daten <- read_csv("daten/betriebsdaten.csv") |>
  mutate(iok = if_else(is.na(masse_mm), NA,
              if_else(round(abs(masse_mm - 10), 10) > 0.15,
                      "ausserhalb", "in_Toleranz")))
tab <- table(daten$maschine, daten$iok)
tab

# Ergebnis:
#           ausserhalb  in_Toleranz
# M1                0           37
# M2                0           39
# M3                4           36
# (Summe: 4 / 112, gesamt 116)

# 1b. Vorhersagen (ohne R — erst hinschreiben!)
# 1) 116 gültige Messungen insgesamt. Nicht 120, weil 4 Messwerte fehlen (NA)
#    und bei der Klassifikation/Tabelle nicht als gültige Messung zählen.
# 2) Erwartet (M1, außerhalb) = (Zeilensumme M1 * Spaltensumme außerhalb) / Gesamtsumme
#    = (37 * 4) / 116 = 148 / 116 = 1,2759
# 3) Erwartete Häufigkeiten aller 6 Zellen:
#    M1 außerhalb: 37*4/116   = 1,276  (< 5)
#    M1 in_Tol.:   37*112/116 = 35,724 (>= 5)
#    M2 außerhalb: 39*4/116   = 1,345  (< 5)
#    M2 in_Tol.:   39*112/116 = 37,655 (>= 5)
#    M3 außerhalb: 40*4/116   = 1,379  (< 5)
#    M3 in_Tol.:   40*112/116 = 38,621 (>= 5)
#    -> 3 von 6 Zellen liegen unter 5 (50%). Die 80%-Regel verlangt, dass
#       mindestens 80% der Zellen >= 5 sind. Sie ist hier NICHT erfüllt.
#       Daraus folgt: Chi-Quadrat nur als Näherung (unsicher), besser Fisher-Test.

# 1c. Die Teststatistik von Hand
# Beitrag = (beobachtet - erwartet)^2 / erwartet
#
# | Zelle        | beobachtet | erwartet | Beitrag  |
# |--------------|-----------:|---------:|---------:|
# | M1 außerhalb |          0 |   1,2759 |   1,2759 |
# | M2 außerhalb |          0 |   1,3448 |   1,3448 |
# | M3 außerhalb |          4 |   1,3793 |   4,9793 |

erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)
erwartet
round((tab - erwartet)^2 / erwartet, 4)

# Vergleich mit R: passt zu den Handwerten.
# Den größten Beitrag liefert M3 außerhalb (4,9793).
# Das liegt vor allem an der großen absoluten Abweichung (4 beobachtet statt
# 1,38 erwartet = +2,62), und der kleine erwartete Nenner (1,38) verstärkt den
# Beitrag zusätzlich. Entscheidend ist hier die große relative Abweichung bei
# gleichzeitig kleinem Nenner: M3 hat viel mehr Ausschuss als erwartet.

# 1d. Unabhängigkeitstest
chisq.test(tab)
fisher.test(tab)

# Ergebnis (R):
# - Chi-Quadrat: X-squared = 7.871, df = 2, p-value = 0.01954
# - Fisher: p-value = 0.03347 (exakter Test)
#
# Warum weichen die p-Werte leicht ab?
# -> chisq.test() verwendet die Chi-Quadrat-Näherung (Approximation).
#    fisher.test() berechnet die Wahrscheinlichkeit exakt aus den
#    Randbedingungen (hypergeometrisch). Bei kleinen erwarteten Häufigkeiten
#    ist die Näherung ungenau, deshalb unterscheiden sich die p-Werte.
#
# df berechnen:
# df = (Zeilen - 1) * (Spalten - 1) = (3 - 1) * (2 - 1) = 2 * 1 = 2
#
# Warnung von R (wörtlich sinngemäß / typisch):
# Warning message:
# In chisq.test(tab) : Chi-squared approximation may be incorrect
#
# Übersetzung des Chi-p-Werts in einen deutschen Satz:
# Wenn zwischen Maschine und Ausschuss in Wirklichkeit kein Zusammenhang
# bestehen würde (H0), dann wäre eine so große oder größere Abweichung wie
# beobachtet nur in etwa 1,95 % der Fälle (p = 0,0195) durch Zufall zu erwarten.
# Daraus folgt: p = 0,0195 < 0,05, also wird H0 verworfen. Es gibt einen
# statistischen Hinweis auf einen Zusammenhang zwischen Maschine und Ausschuss.

# 1e. Anpassungstest
quoten <- daten |> filter(!is.na(masse_mm)) |>
  group_by(maschine) |>
  summarise(n = n(), aus = sum(iok == "ausserhalb"),
            .groups = "drop") |>
  mutate(in_toleranz = n - aus)
quoten

lapply(split(quoten, quoten$maschine), function(q) {
  suppressWarnings(
    chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1)))
})

# Tabelle:
# | Maschine | beobachtet (in/aus) | erwartet (in/aus) | X²     | p-Wert |
# |----------|---------------------:|------------------:|-------:|-------:|
# | M1       | 37 / 0               | 33,3 / 3,7        | 4,111  | 0,0426 |
# | M2       | 39 / 0               | 35,1 / 3,9        | 4,333  | 0,0374 |
# | M3       | 36 / 4               | 36,0 / 4,0        | 0,000  | 1,0000 |
#
# Welche Maschinen fallen statistisch auf, in welche Richtung?
# -> M1 (p = 0,0426) und M2 (p = 0,0374) fallen statistisch auf.
#    Beide weichen in die GUTE Richtung ab: erwartet wären 3,7 bzw. 3,9
#    Ausschussteile, beobachtet wurden aber 0.
# -> M3 fällt nicht auf (p = 1,0): 4 beobachtet passt genau zur Erwartung 4,0.
#
# Wie erkennt man die Richtung, wenn der Test nur einen p-Wert liefert?
# -> Man muss die beobachteten Werte mit den erwarteten Werten vergleichen
#    (oder die Rohdaten ansehen). Der Chi-Quadrat-Test selbst liefert nur,
#    DASS eine Abweichung da ist, nicht OB sie gut oder schlecht ist.
#
# Warum ist ein Anpassungstest gegen eine Sollverteilung KEIN Güteurteil?
# -> Der Test prüft nur, ob die beobachtete Verteilung von der Sollverteilung
#    (z. B. 10% Ausschuss) abweicht. Er bewertet nicht, ob die Abweichung
#    gut oder schlecht ist. Eine signifikante Abweichung kann auch bedeuten,
#    dass die Maschine besser als die Vorgabe ist (weniger Ausschuss). Deshalb
#    braucht man für ein Güteurteil immer die Richtung der Abweichung und den
#    fachlichen Kontext.

# 1f. Voraussetzungen prüfen
# 1) Erwartete Häufigkeiten unter 5:
#    M1 außerhalb = 1,276 (<5), M2 außerhalb = 1,345 (<5), M3 außerhalb = 1,379 (<5).
#    Das sind 3 von 6 Zellen = 50%.
# 2) Die 80%-Regel ist NICHT erfüllt (nur 50% sind >= 5, verlangt sind >= 80%).
#    Das bedeutet: p = 0,0195 aus chisq.test() ist nur eine Näherung und hier
#    nicht verlässlich. Man sollte dem exakten Fisher-Test mehr vertrauen.
# 3) Warnung ohne suppressWarnings():
chisq.test(c(37, 0), p = c(0.9, 0.1))
# Typische Warnung:
# Warning message:
# In chisq.test(c(37, 0), p = c(0.9, 0.1)) :
#   Chi-squared approximation may be incorrect
# Daraus folgt: Auch die p-Werte aus 1e (0,0426 / 0,0374 / 1,0) beruhen auf
# der Chi-Quadrat-Näherung mit kleinen erwarteten Häufigkeiten (<5) und sind
# deshalb nur eingeschränkt verlässlich. Für kleine erwartete Werte wäre ein
# exakter Test (z. B. Binomialtest) besser.

# 1g. Kapitel-Check (Navarro Kap. 12)
# 1) Drei Voraussetzungen des Chi-Quadrat-Tests:
#    - Unabhängige Beobachtungen: jede Messung stammt unabhängig von einer
#      Maschine/Charge; im Datensatz plausibel erfüllt.
#    - Kategorien sind vollständig und sich gegenseitig ausschließend:
#      jede Messung ist entweder "in_Toleranz" oder "ausserhalb" (oder NA,
#      und NA wird ausgeschlossen) -> erfüllt.
#    - Erwartete Häufigkeiten groß genug (80%-Regel: mind. 80% der Zellen >=5,
#      keine Zelle <1): HIER NICHT erfüllt (3 von 6 Zellen < 5).
#
# 2) Unterschied Unabhängigkeitstest vs. Anpassungstest:
#    - Unabhängigkeitstest: Prüft, ob zwei kategoriale Merkmale zusammenhängen
#      (z. B. Maschine und Ausschuss). In R: chisq.test(tab) mit einer
#      Kreuztabelle (Matrix/Tabelle).
#    - Anpassungstest (Goodness-of-fit): Prüft, ob beobachtete Häufigkeiten
#      zu einer vorgegebenen Sollverteilung passen. In R: chisq.test(x, p = ...)
#      mit einem Vektor beobachteter Häufigkeiten und dem Vektor p der Sollquoten.
#
# 3) "Der Chi-Test sagt, dass M3 schlecht ist, weil 0,0195 < 0,05." — nicht richtig.
#    Der Unabhängigkeitstest sagt nur, dass Maschine und Ausschuss zusammenhängen
#    (p = 0,0195 < 0,05), aber nicht welche Maschine "schlecht" ist und nicht in
#    welche Richtung. Der Blick in die Daten zeigt zwar, dass M3 überdurchschnittlich
#    viele Ausschussteile hat, aber das ist eine inhaltliche Interpretation der
#    Tabelle — der Test allein liefert kein Richtungs- oder Güteurteil.

# 1h. Ergebnis sichern
# Testform -> Dateiform: Labels werden eine Spalte
urxn <- as.data.frame.matrix(tab) |>
  rownames_to_column("maschine")

dir.create("ergebnisse", showWarnings = FALSE)
write_csv(urxn, "ergebnisse/kreuztabelle.csv")

# 1) Ja: erste Spalte heißt "maschine", Werte sind 0/37, 0/39, 4/36.
# 2) write_csv(tab, "tab.csv") scheitert, weil tab ein table-Objekt ist und
#    write_csv() ein data.frame/tibble erwartet (kein passendes Format).
#    write.csv(tab, "tab.csv", row.names = FALSE) schreibt die Tabelle als
#    "flache" Häufigkeitstabelle (Spalten Var1, Var2, Freq) und verliert die
#    Maschinen als Zeilennamen-Struktur der Kreuztabelle ohne Fehlermeldung.
# 3) Zurücklesen und testen:
urxn2 <- read_csv("ergebnisse/kreuztabelle.csv")
tab2 <- urxn2 |> column_to_rownames("maschine") |> as.matrix()
chisq.test(tab2)
# -> X-squared = 7.871, df = 2, p-value = 0.01954 (kommt heraus)
#
# 4) Zusatz:
# res <- chisq.test(tab)
# write_csv(broom::tidy(res), "ergebnisse/testergebnis.csv")
# erwartet_df <- as.data.frame.matrix(erwartet) |> rownames_to_column("maschine")
# write_csv(erwartet_df, "ergebnisse/erwartet.csv")
# Wenn man row.names = FALSE vergisst (bei write.csv auf Matrix), gehen die
# Zeilennamen (M1/M2/M3) verloren.

# ------------------------------------------------------------------------------
# Beispiel 2: Selbsttest im WÜ-Format
# ------------------------------------------------------------------------------

# 2.1 -> [x] Auf Häufigkeiten in Kategorien
# 2.2 -> [x] (Zeilensumme · Spaltensumme) / Gesamtsumme
# 2.3 -> [x] 2  (df = (3-1)*(2-1)=2)
# 2.4 -> [x] Ohne Zusammenhang ... rund 2 % ...  [x] H0 wird verworfen
# 2.5 -> [x] Maschine weicht statistisch von der Vorgabe ab
#        [x] Die Abweichung geht in die gute Richtung, das sagt der Test aber nicht
# 2.6 -> [x] fisher.test() ist die passende Alternative
#        [x] Der p-Wert aus chisq.test() ist nur eine Näherung, die hier nicht trägt
# 2.7 -> [x] Unabhängigkeitstest: hängen zwei Merkmale zusammen?
#        [x] Anpassungstest: passt Verteilung zu Sollverteilung?
# 2.8 -> keine Aussage ist richtig (0 richtige)

# ------------------------------------------------------------------------------
# Beispiel 3: Transfer — Wareneingang und Schichtbetrieb
# ------------------------------------------------------------------------------

# 3a) Anpassungstest Lieferung vs. Sollverteilung (50%/30%/20%)
beobachtet <- c(A = 96, B = 68, C = 36)
n_gesamt <- sum(beobachtet) # 200

# Erwartete Häufigkeiten von Hand:
# A: 200 * 0.5 = 100
# B: 200 * 0.3 = 60
# C: 200 * 0.2 = 40

chisq.test(beobachtet, p = c(0.5, 0.3, 0.2))
# X-squared = (96-100)^2/100 + (68-60)^2/60 + (36-40)^2/40
#           = 16/100 + 64/60 + 16/40
#           = 0.16 + 1.0667 + 0.4 = 1.6267, df = 2, p = 0.4433
#
# Ergebnis in einem Satz:
# Der Anpassungstest ergibt X² = 1,63, df = 2, p = 0,443; da p > 0,05,
# gibt es keinen statistischen Hinweis darauf, dass die Lieferung von der
# Sollverteilung 50/30/20 abweicht.
#
# 80%-Regel: erwartete Häufigkeiten sind 100, 60, 40 — alle >= 5 (100%).
# Die Regel ist erfüllt.

# 3b) Unabhängigkeitstest Nachbearbeitung x Lieferant
nacharbeit <- matrix(c(14, 82,
                       18, 50,
                       9, 27),
                     nrow = 3, byrow = TRUE)
rownames(nacharbeit) <- c("A", "B", "C")
colnames(nacharbeit) <- c("nachbearbeitet", "ohne_Nacharbeit")
nacharbeit

chisq.test(nacharbeit)

# Beobachtet:
#   A: 14/82 (96)  B: 18/50 (68)  C: 9/27 (36)  Summe: 41/159 (200)
# Erwartet (z. B. A nachbearbeitet): 96*41/200 = 19,68
# Erwartete Häufigkeiten:
# A nachb.: 19.68  A ohne: 76.32
# B nachb.: 13.94  B ohne: 54.06
# C nachb.:  7.38  C ohne: 28.62
# Alle >= 5 -> 80%-Regel erfüllt.
#
# X-squared = 3.997, df = 2, p-value = 0.1356
#
# Ergebnis: X² = 3,997, df = (3-1)*(2-1) = 2, p = 0,136.
# Kein signifikanter Zusammenhang zwischen Lieferant und Nachbearbeitung (p > 0,05).
#
# Wenn die Voraussetzung verletzt wäre (erwartete Häufigkeiten zu klein),
# würde ich fisher.test(nacharbeit) verwenden, weil der Fisher-Test exakt ist
# und keine Mindestgröße der erwarteten Häufigkeiten voraussetzt.

# 3c) Stellungnahme zum Kollegen
# Der Chi-Quadrat-Test prüft nur, ob ein Zusammenhang zwischen Lieferant und
# Nachbearbeitung besteht (bzw. ob Verteilungen abweichen) — er sagt nicht,
# welcher Lieferant "der schlechteste" ist. Außerdem ist das Ergebnis hier
# mit p = 0,136 nicht einmal signifikant, also gibt es keinen belastbaren
# statistischen Nachweis für Unterschiede. Für ein Lieferantenurteil bräuchte
# man zusätzlich die Richtung/Größe der Abweichungen (Nacharbeitsquoten je
# Lieferant), mehr Kontext (Stückzahlen, Zeiträume, Kosten/Schwere der Fehler)
# und ggf. paarweise Vergleiche oder ein anderes Auswertungsdesign.
