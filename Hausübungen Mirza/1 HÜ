# Hausaufgabe SA-01 - Daten visualisieren (ggplot)

Name: ____Mirza_________ &nbsp;&nbsp;&nbsp; Abgabe: _____________

**Lektüre:** R4DS 2e, [Kap. 1 Data visualization](https://r4ds.hadley.nz/data-visualize.html)
und [Kap. 2 Workflow: basics](https://r4ds.hadley.nz/workflow-basics.html) -
lies sie zuerst, die Aufgaben bauen darauf auf.

---

## 1. Setup + erstes Ritual

Installiere `tidyverse` und `palmerpenguins` (falls noch nicht geschehen) und
führe aus:

```r
library(tidyverse)
library(palmerpenguins)

glimpse(penguins)
```

- Wie viele Zeilen (Pinguine)? _344_____ &nbsp; Wie viele Spalten? __8____
- Welchen Typ hat `species`? ___fct_____ &nbsp; `body_mass_g`? ___int_____

---

## 2. Die Einstiegsfrage nachbauen

Baue im **Skript** (nicht in der Konsole!) das Ziel-Bild aus der Stunde nach:

```r
ggplot(penguins,
       aes(x = flipper_length_mm, y = body_mass_g, color = species)) +
  geom_point() +
  labs(x = "Flossenlänge (mm)", y = "Körpermasse (g)")
```

- Steigt die Körpermasse mit der Flossenlänge für **alle drei Arten**? ___Im Durchschnitt steigt sie bei allen drei Arten._____
- Welche Art ist am schwersten? ____Gentoo___________

---

## 3. Vorhersagen (ohne R - erst hinschreiben!)

**a)** Was unterscheidet diese beiden Zeilen im Ergebnis?

```r
ggplot(penguins, aes(x = species, y = body_mass_g)) + geom_point(color = "red")
ggplot(penguins, aes(x = species, y = body_mass_g, color = species)) + geom_point()
```

Vorhersage: _Die erste Zeile zeigt alle Punkte in Rot. Die zweite Zeile färbt die Punkte nach Art (species) unterschiedlich ein.______________________________________________

<br>R-Ergebnis (ausführen und vergleichen): __Die erste Zeile zeichnet alle Punkte rot, weil `color = "red"` außerhalb von `aes()` als fixe Einstellung gesetzt ist. Die zweite Zeile färbt die Punkte je nach Art unterschiedlich und erstellt automatisch eine Legende, weil `color = species` innerhalb von `aes()` als Mapping verwendet wird._______________________________________________

**b)** Was passiert, wenn du das `+` an den Zeilenanfang stellst?

```r
ggplot(penguins, aes(x = body_mass_g))
  + geom_histogram(binwidth = 250)
```

Vorhersage: ___Fehlermeldung______________________________________________

<br>R-Ergebnis: _______R führt zuerst `ggplot(penguins, aes(x = body_mass_g))` alleine aus und gibt den leeren Plot aus. Die nächste Zeile beginnt mit `+ geom_histogram(...)`, aber R hat kein Objekt mehr, zu dem addiert werden kann. Deshalb kommt ein Fehler wie `Error: Cannot use '+' with a single argument` / `unexpected '+'`.__________________________________________

---

## 4. Eine eigene Frage finden

Wähle zwei Zahlen-Spalten der Pinguine, die dich interessieren, und baue ein
Streudiagramm mit sinnvollen `labs()`-Achsentiteln. Ergänze `geom_smooth()`.

- Deine Frage (in einem Satz): Besteht ein Zusammenhang zwischen der Schnabellänge (bill_length_mm) und dem Körpergewicht (body_mass_g) der Pinguine?_________________________________________________
- Was zeigt der Plot? (2 Sätze): Der Plot zeigt ein Streudiagramm, bei dem jeder Punkt einen Pinguin darstellt (x = Schnabellänge, y = Körpergewicht). Die geglättete Linie (`geom_smooth()`) zeigt insgesamt einen leicht steigenden Zusammenhang: Pinguine mit längerer Schnabellänge sind tendenziell etwas schwerer, wobei die Punkte stark streuen._________________________________________________

  __ggplot(data = penguins, aes(x = bill_length_mm, y = body_mass_g)) +
  geom_point() +
  geom_smooth() +
  labs(x = "Schnabellänge (mm)", y = "Körpergewicht (g)")_______________________________________________

---

## 5. Kapitel-Check (Kap. 2 - Workflow: basics)

Antworte in eigenen Worten (1-2 Sätze je Frage):

- Warum steht das `+` in `ggplot2` **immer am Zeilenende** - was würde auch
  technisch passieren, wenn du es ans Zeilenanfang stellst? Wie meldet sich R?

  Das `+` muss am Zeilenende stehen, damit R erkennt, dass der Befehl noch nicht fertig ist und in der nächsten Zeile weitergeht. Steht `+` am Zeilenanfang, führt R die erste Zeile schon allein aus; die nächste Zeile beginnt dann mit einem unären `+` ohne linke Seite, und R meldet einen Fehler wie `unexpected '+' in "+ geom_..."` bzw. `Cannot use '+' with a single argument`.



- Warum speichert man Werte mit `<-` in einem Skript, statt sie in der
  Konsole direkt auszurechnen?

  Mit `<-` speichert man Werte in Objekten/Variablen, sodass man sie später wiederverwenden kann. Im Skript bleibt der Code gespeichert, deshalb kann man die Analyse jederzeit nachvollziehbar und komplett neu ausführen, statt alles in der Konsole neu zu tippen.
