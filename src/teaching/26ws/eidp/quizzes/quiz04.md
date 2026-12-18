# EidP - Woche 4

**Themen:** Sequenzen & Entwurf von Schleifen, While-Schleifen, Hilfsfunktionen und Akkumulatoren

---

## Frage 1 · Einfachauswahl

**Welchen Typ hat `result`?**

```python
result = 7,
```

**[A]** `list`  
**[B]** `str`  
**[C]** `tuple`  
**[D]** `int`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Das Komma macht `7,` zu einem Tupel mit einem Element. `(7)` ohne Komma wäre dagegen die ganze Zahl 7.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Werte haben `a`, `b` und `c` am Ende?**

```python
a, (b, c) = [4, (7, 9)]
```

**[A]** `a = 4`, `b = (7, 9)`, `c = 9`  
**[B]** Der Code erzeugt einen Fehler.  
**[C]** `a = 7`, `b = 9`, `c = 4`  
**[D]** `a = 4`, `b = 7`, `c = 9`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Beim Unpacking wird die Struktur schrittweise zerlegt: `a` erhält 4, das innere Paar wird auf `b` und `c` verteilt.

</details>

---

## Frage 3 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
result = [1, 2] * 2 + [3]
```

**[A]** `[1, 2, 3, 1, 2, 3]`  
**[B]** `[2, 4, 3]`  
**[C]** `[1, 1, 2, 2, 3]`  
**[D]** `[1, 2, 1, 2, 3]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Die Wiederholung erzeugt `[1, 2, 1, 2]`. Anschließend hängt `+ [3]` ein weiteres Element an die neue Liste an.

</details>

---

## Frage 4 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
values = [2, 4, 6, 8, 10]
result = values[1:-1]
```

**[A]** `[2, 4, 6, 8]`  
**[B]** `[4, 6, 8, 10]`  
**[C]** `[4, 6, 8]`  
**[D]** `[4, 6]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Der Slice beginnt bei Index 1, also bei 4. Die Endgrenze -1 bezeichnet das letzte Element 10, das nicht mehr enthalten ist.

</details>

---

## Frage 5 · Mehrfachauswahl

**Welche Ausdrücke ergeben `True`?**

```python
"a" in ("ab", "cd")      # A
"ab" in ["Kabel", "ab"]  # B
"ab" in "Kabel"          # C
"ab" in ["a", "b"]       # D
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  
**[C]**  

> [!TIP]
> Bei Strings sucht `in` nach einem Teilstring: `"Kabel"` enthält `"ab"`. Bei Listen und Tupeln wird nach einem vollständigen Element gesucht; nur die Liste in B enthält das Element `"ab"`.

</details>

---

## Frage 6 · Mehrfachauswahl

**Welche Ausdrücke ergeben `[1, 2, 3]`?**

```python
list((1, 2, 3))     # A
list("123")         # B
list((1, 2)) + [3]  # C
sorted((3, 1, 2))   # D
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  
**[D]**  

> [!TIP]
> A wandelt das Tupel in eine Liste um. D liefert eine sortierte Liste, C verkettet zwei Listen. B liefert dagegen die Zeichenliste `['1', '2', '3']` statt ganzer Zahlen.

</details>

---

## Frage 7 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
result = list(range(7, 1, -2))
```

**[A]** `[1, 3, 5, 7]`  
**[B]** `[]`  
**[C]** `[7, 5, 3]`  
**[D]** `[7, 5, 3, 1]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Die Werte beginnen bei 7 und werden jeweils um 2 kleiner. Die Endgrenze 1 gehört nicht dazu.

</details>

---

## Frage 8 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
numbers = [1, 2, 3]
letters = "abc"
result = list(zip(numbers, reversed(letters)))
```

**[A]** `[(3, 'c'), (2, 'b'), (1, 'a')]`  
**[B]** `[(3, 'a'), (2, 'b'), (1, 'c')]`  
**[C]** `[(1, 'c'), (2, 'b'), (3, 'a')]`  
**[D]** `[(1, 'a'), (2, 'b'), (3, 'c')]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `reversed` durchläuft `letters` als `c`, `b`, `a`. `zip` paart diese Zeichen mit den unverändert angeordneten Zahlen 1, 2, 3.

</details>

---

## Frage 9 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
result = ""
for character in "ab":
    result = result + character * 2
```

**[A]** `"aabb"`  
**[B]** `"bb"`  
**[C]** `"abab"`  
**[D]** `"ab"`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Die Schleife durchläuft zuerst `a`, dann `b`. Jeweils zwei gleiche Zeichen werden an das bisherige Ergebnis angehängt: erst `aa`, dann `bb`.

</details>

---

## Frage 10 · Einfachauswahl

**Welche Werte haben `first` und `second` am Ende?**

```python
values = [4, 5, 6]
first = 0
for x in values:
    first = first + x
second = 0
for i in range(len(values)):
    second = second + i
```

**[A]** `first = 15`, `second = 3`  
**[B]** `first = 15`, `second = 15`  
**[C]** `first = 3`, `second = 15`  
**[D]** `first = 3`, `second = 3`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Die erste Schleife addiert die Elemente 4, 5 und 6 zu 15. Die zweite addiert die Indizes 0, 1 und 2 zu 3; sie greift nicht auf `values[i]` zu.

</details>

---

## Frage 11 · Einfachauswahl

**Welchen Wert hat `result`?**

```python
def product(numbers: tuple[int, ...]) -> int:
    total = 1
    for number in numbers:
        total = total * number
    return total

result = product((2, 3, 2)), product(())
```

**[A]** `(7, 0)`  
**[B]** Der Code erzeugt einen Fehler.  
**[C]** `(12, 0)`  
**[D]** `(12, 1)`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Der erste Aufruf berechnet `1 * 2 * 3 * 2 = 12`. Beim leeren Tupel wird der Schleifenrumpf nie ausgeführt; der Anfangswert 1 bleibt erhalten.

</details>

---

## Frage 12 · Mehrfachauswahl

**Bei welchen Funktionen passt die folgende Liste als Argument für `xs` zur Typannotation?**

```python
[("Ada", 3), ("Bob", 5)]
```

**[A]** `def fun[T, U](xs: tuple[T, T]) -> U: ...`  
**[B]** `def fun[U, T](xs: list[tuple[U, T]]) -> T: ...`  
**[C]** `def fun[T, U](xs: list[tuple[T, U]]) -> U: ...`  
**[D]** `def fun[U, T](xs: tuple[list[T], list[U]]) -> T: ...`  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  
**[C]**  

> [!TIP]
> Die Liste enthält Tupel aus einem String und einer ganzen Zahl. Die beiden Signaturen mit `xs: list[tuple[U, T]]` bzw. `xs: list[tuple[T, U]]` passen: In der ersten steht `U` für `str` und `T` für `int`, in der zweiten `T` für `str` und `U` für `int`. Die Namen der Typparameter sind frei wählbar. Die anderen Signaturen erwarten ein Tupel statt einer Liste von Tupeln.

</details>
