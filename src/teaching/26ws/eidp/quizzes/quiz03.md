# EidP - Woche 3

**Themen:** Funktionen: Aufrufe und Definitionen & Bedingungen, bedingte Ausführung

---

## Frage 1 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
def shift(value: int) -> int:
    return value - 1

def double(value: int) -> int:
    return shift(value) * 2

result = double(shift(5))
```

**[A]** `6`  
**[B]** `8`  
**[C]** `10`  
**[D]** `12`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `shift(5)` ergibt 4. `double(4)` berechnet zuerst `shift(4)`, also 3, und verdoppelt diesen Wert zu 6.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Werte haben `value` und `result` am Ende?**

```python
def subtract(value: int, right: int) -> int:
    value = value - right
    return value

value = 9
result = subtract(value, 4)
```

**[A]** `value = 9`, `result = -5`  
**[B]** `value = 5`, `result = 5`  
**[C]** `value = 9`, `result = 5`  
**[D]** Der Code liefert eine Fehlermeldung.  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `subtract(9, 4)` berechnet `9 - 4 = 5`. Der Parameter `value` ist eine lokale Variable der Funktion. Seine Änderung beeinflusst die gleichnamige Variable außerhalb der Funktion nicht; diese bleibt 9.

</details>

---

## Frage 3 · Mehrfachauswahl

**Welche Aufrufe entsprechen den Typannotationen?**

```python
def repeat(text: str, count: int) -> str:
    return text * count

repeat(str(3), 2)   # A
repeat("3", 1 + 1)  # B
repeat(2, "3")      # C
repeat(3, 2)        # D
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[B]**  

> [!TIP]
> Die Annotationen verlangen zuerst einen `str` und dann einen `int`. A erfüllt das durch `str(3)`, B durch den String `"3"` und die Zahl `1 + 1`. Bei C und D ist bereits das erste Argument kein `str`.

</details>

---

## Frage 4 · Einfachauswahl

**Welche Ausgabe und welchen Rückgabewert hat `double(3)`?**

```python
def double(x: int) -> None:
    print(x * 2)

result = double(3)
```

**[A]** Ausgabe: `6`; Rückgabewert: `6`.  
**[B]** Ausgabe: `6`; Rückgabewert: `None`.  
**[C]** Keine Ausgabe; Rückgabewert: `6`.  
**[D]** Der Code liefert eine Fehlermeldung.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `print` gibt `6` aus. Da die Funktion keine `return`-Anweisung ausführt, liefert sie `None` zurück. Dieser Rückgabewert wird in `result` gespeichert.

</details>

---

## Frage 5 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
result = "" or "guest" and not (3 < 2)
```

**[A]** `"guest"`  
**[B]** `True`  
**[C]** `"True"`  
**[D]** `False`  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `3 < 2` ist `False`, also ergibt `not (3 < 2)` den Wert `True`. `"guest"` ist wahrheitswertig; `and` liefert deshalb seinen rechten Operanden `True`. Auch `"" or True` ergibt `True`.

</details>

---

## Frage 6 · Mehrfachauswahl

**Welche Bedingungen sind für ganze Zahlen `x` gleichbedeutend mit `0 <= x < 10`?**

```python
# x is an integer
x >= 0 and x < 10        # A
x > 0 and x <= 10        # B
not (x < 0 or x >= 10)   # C
x >= 0 or x < 10         # D
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  

> [!TIP]
> A beschreibt den Bereich direkt. C schließt genau die Werte unter 0 und ab 10 aus. B behandelt 0 und 10 falsch. D ist für jede ganze Zahl wahr und begrenzt den Bereich daher nicht.

</details>

---

## Frage 7 · Einfachauswahl

**Welchen Wert hat `result` nach diesem Code?**

```python
score = 50
if score > 50:
    status = "pass"
if score < 50:
    status = "fail"
result = status
```

**[A]** `result` erhält den Wert `"pass"`.  
**[B]** `result` erhält den Wert `"fail"`.  
**[C]** `result` erhält den Wert `None`.  
**[D]** Fehler: `status` wurde kein Wert zugewiesen.  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Bei `score = 50` sind beide Bedingungen falsch. Daher wird `status` nie definiert. Der Zugriff in der letzten Zeile erzeugt einen `NameError`; Python setzt die Variable nicht automatisch auf `None`.

</details>

---

## Frage 8 · Einfachauswahl

**Welchen Wert hat `grade` am Ende?**

```python
score = 85
if score >= 50:
    grade = "pass"
elif score >= 80:
    grade = "excellent"
else:
    grade = "fail"
if score >= 80:
    grade = grade + "!"
```

**[A]** `excellent!`  
**[B]** `pass`  
**[C]** `pass!`  
**[D]** `excellent`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> In der `if`/`elif`/`else`-Kette greift bereits `score >= 50` und setzt `grade` auf `"pass"`. Die danach folgende, eigenständige `if`-Anweisung wird trotzdem geprüft und hängt `"!"` an.

</details>

---

## Frage 9 · Einfachauswahl

**Welchen Wert hat `value` am Ende?**

```python
value = 4
if value < 5:
    value = value + 3
if value < 7:
    value = value * 2
else:
    value = 0
elif value == 7:
    value = value - 2
```

**[A]** `5`  
**[B]** `7`  
**[C]** `14`  
**[D]** Der Code liefert eine Fehlermeldung.  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Ein `elif` darf nicht nach dem `else` derselben `if`-Anweisung stehen. Python meldet deshalb einen `SyntaxError`, bevor das Programm ausgeführt wird.

</details>

---

## Frage 10 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
def category(value: int) -> str:
    if value >= 0:
        if value % 2 == 0:
            return "even"
    else:
        return "negative"
    return "other"

result = category(3)
```

**[A]** `negative`  
**[B]** `even`  
**[C]** `None`  
**[D]** `other`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> `3 >= 0` ist wahr, die innere Bedingung ist jedoch falsch. Das `else` gehört zur äußeren `if`-Anweisung und wird deshalb nicht ausgeführt. Anschließend liefert die letzte `return`-Anweisung `"other"`.

</details>

---

## Frage 11 · Mehrfachauswahl

**Welche `if`-Bedingungen werden bei `adjust(-3)` ausgewertet?**

```python
def adjust(value: int) -> int:
    if value > 0:       # A
        if value > 10:  # B
            return value * 2
    if value < 5:       # C
        return value + 5
    if value < 20:      # D
        return value - 5
    return value

result = adjust(-3)
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  

> [!TIP]
> A wird ausgewertet und ist `False`. Deshalb wird die darin verschachtelte Bedingung B übersprungen. C wird ausgewertet und ist `True`. Das folgende `return` beendet den Aufruf mit dem Wert 2; D wird nicht mehr ausgewertet.

</details>

---

## Frage 12 · Einfachauswahl

**Für welche ganzen Zahlen `value` sind `result_a` und `result_b` gleich?**

```python
# Variante 1
if value < 0:
    result_a = "negative"
elif value == 0:
    result_a = "zero"
else:
    result_a = "positive"

# Variante 2
if value < 0:
    result_b = "negative"
else:
    if value == 0:
        result_b = "zero"
    else:
        result_b = "positive"
```

**[A]** Für alle ganzen Zahlen.  
**[B]** Nur für negative Zahlen.  
**[C]** Nur für 0.  
**[D]** Nur für positive Zahlen.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Beide Varianten sind gleichwertig. Das `elif` entspricht hier einem `if` innerhalb des `else`-Blocks. In beiden Varianten wird `value == 0` nur geprüft, wenn `value < 0` falsch ist.

</details>
