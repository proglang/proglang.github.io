# EidP - Woche 2

**Themen:** Werte, Typen, Variablen und Ausdrücke & Funktionen: Aufrufe und Definitionen

---

## Frage 1 · Einfachauswahl

**Welchen Dezimalwert hat die Binärzahl 1101₂?**

**[A]** 12  
**[B]** 11  
**[C]** 13  
**[D]** 14  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> 1101₂ = 8 + 4 + 1 = 13.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
points: int = 7
copy: int = points
points = 10
print(copy)
```

**[A]** `7`  
**[B]** `10`  
**[C]** `17`  
**[D]** Der Code erzeugt einen Fehler.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Bei `copy = points` wird der aktuelle Wert 7 übernommen. Die spätere Neuzuweisung von `points` ändert `copy` nicht.

</details>

---

## Frage 3 · Wahr oder falsch

**Variablennamen dürfen in Python mit Großbuchstaben beginnen.**

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Python-Bezeichner dürfen mit Großbuchstaben beginnen, beispielsweise `Number`. Groß- und Kleinschreibung werden unterschieden.

</details>

---

## Frage 4 · Einfachauswahl

**Welcher Name ist ein gültiger Variablenname in Python?**

**[A]** `2points`  
**[B]** `point-count`  
**[C]** `points_2`  
**[D]** `class`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `points_2` ist ein gültiger Bezeichner. `2points` beginnt mit einer Ziffer, `point-count` enthält einen Bindestrich und `class` ist ein reserviertes Schlüsselwort.

</details>

---

## Frage 5 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
number: int = 5
print(Number)
```

**[A]** `5`  
**[B]** `0`  
**[C]** Der Code erzeugt einen `NameError`.  
**[D]** `Number`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Python unterscheidet Groß- und Kleinschreibung. `number` ist definiert, `Number` nicht; daher `NameError`.

</details>

---

## Frage 6 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
price: int = 12
price = price + 3
price = price * 2
print(price)
```

**[A]** `15`  
**[B]** `24`  
**[C]** `27`  
**[D]** `30`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Die rechte Seite wird jeweils zuerst ausgewertet: `12 + 3 = 15`, anschließend `15 * 2 = 30`.

</details>

---

## Frage 7 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(int(-3.8))
```

**[A]** `-4`  
**[B]** `-3`  
**[C]** `-3.8`  
**[D]** Der Code erzeugt einen `ValueError`.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `int` schneidet bei einer `float`-Konversion die Nachkommastellen ab, also in Richtung null: -3.

</details>

---

## Frage 8 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(str(int("12") + 3) * 2)
```

**[A]** `30`  
**[B]** `1515`  
**[C]** `123123`  
**[D]** Der Code erzeugt einen `TypeError`.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `int("12")` ergibt 12, die Addition ergibt 15. `str` erzeugt `"15"`, und `* 2` wiederholt diesen String: `"1515"`. Das Resultat ist keine numerische Multiplikation.

</details>

---

## Frage 9 · Wahr oder falsch

**Die `input`-Funktion liefert bei der Nutzereingabe `42` einen String.**

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `input` liefert einen String. Eine Eingabe wie `42` wird erst durch eine explizite Konversion zum Zahlenwert.

</details>

---

## Frage 10 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(abs(-7) + round(2.6))
```

**[A]** `-10`  
**[B]** `-4`  
**[C]** `9`  
**[D]** `10`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> `abs(-7)` ist 7 und `round(2.6)` ist 3; die Summe ist 10.

</details>

---

## Frage 11 · Wahr oder falsch

**Die `ord`-Funktion gibt für einen beliebigen String dessen Unicode-Codepoint als ganze Zahl zurück.**

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `ord` erwartet einen String der Länge 1. Für einen leeren oder mehrstelligen String entsteht ein `TypeError`; die Aussage für beliebige Strings ist deshalb falsch.

</details>

---

## Frage 12 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(chr(ord("L")))
```

**[A]** `L`  
**[B]** `76`  
**[C]** Es gibt einen `TypeError`.  
**[D]** `l`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `ord("L")` liefert den Unicode-Codepoint 76. `chr(76)` liefert wieder `"L"`; `print` gibt `L` ohne Anführungszeichen aus.

</details>

---

## Frage 13 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
result = print("Hi")
print(result)
```

**[A]** `Hi`, danach `Hi`  
**[B]** `Hi`, danach `None`  
**[C]** Nur `Hi`  
**[D]** Der Code erzeugt einen `TypeError`.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `print("Hi")` gibt `Hi` aus und liefert `None` zurück. `result` erhält diesen Rückgabewert. `print(result)` gibt anschließend `None` aus.

</details>

---

## Frage 14 · Einfachauswahl

**Welche Import-Variante erlaubt `cos(0)` ohne `math.` davor im Code zu verwenden?**

```python
import math            # A
from math import cos   # B
import cos from math   # C
from math import cos() # D
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> B: `from math import cos` bindet `cos` direkt. A: `import math` bindet nur den Modulnamen; `cos(0)` allein löst einen `NameError` aus. C: `import cos from math` hat die Schlüsselwörter in falscher Reihenfolge und ist syntaktisch ungültig. D: Nach `import` wird ein Name erwartet; `cos()` ist ein Aufruf und hier syntaktisch ungültig. C und D erzeugen einen `SyntaxError`. Jede Variante wird isoliert betrachtet.

</details>

---

## Frage 15 · Wahr oder falsch

**Dieser Code läuft ohne Fehlermeldung durch.**

```python
import math
assert math.isclose(2 - 2.1, -0.1)
```

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `math.isclose(2 - 2.1, -0.1)` erkennt die durch Gleitkommadarstellung geringfügig unterschiedlichen Werte als nahe beieinander. `assert` löst deshalb keinen `AssertionError` aus; der Code erzeugt keine Ausgabe.

</details>
