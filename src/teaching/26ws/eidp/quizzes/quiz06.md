# [eidp] week-6-records-patterns

**Themen:** Objekte und Datenklassen & Alternativen und Pattern Matching

---

## Frage 1 · Einfachauswahl

**Was unterscheidet die Komponenten eines Records von denen eines Tupels?**

**[A]** Records dürfen nur Zahlen enthalten.  
**[B]** Record-Komponenten sind benannt, Tupel-Komponenten nummeriert.  
**[C]** Alle Komponenten eines Records müssen denselben Typ haben.  
**[D]** Ein Record hat immer genau zwei Komponenten.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Auf Record-Komponenten greift man über Attributnamen zu, auf Tupel-Komponenten über Indizes.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Recipe:
    name: str
    portions: int

soup = Recipe("Suppe", 4)
print(soup.portions)
```

**[A]** `Suppe`  
**[B]** `portions`  
**[C]** `Recipe`  
**[D]** `4`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Der Konstruktor setzt `name` auf `"Suppe"` und `portions` auf 4. `soup.portions` liest die Anzahl der Portionen.

</details>

---

## Frage 3 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Pixel:
    x: int
    y: int

first = Pixel(2, 5)
second = Pixel(2, 5)
print(first == second)
```

**[A]** `True`  
**[B]** `False`  
**[C]** `None`  
**[D]** Der Vergleich löst einen Fehler aus.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Beide Objekte gehören zur selben Datenklasse und haben gleiche Attributwerte. Deshalb liefert `==` den Wert `True`.

</details>

---

## Frage 4 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
from dataclasses import dataclass
from typing import Literal

@dataclass(frozen=True)
class Foo:
    x: Literal[1, 2, 3]
    y: int

def magic_function(foo: Foo) -> int:
    return foo.x * foo.y

print(magic_function(Foo(3, 4)))
```

**[A]** `7`  
**[B]** `3`  
**[C]** `12`  
**[D]** `4`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `x` ist mit `Literal[1, 2, 3]` auf diese drei Werte typisiert. Die Funktion multipliziert die Attribute `x` und `y`: `3 * 4` ergibt 12.

</details>

---

## Frage 5 · Mehrfachauswahl

**Gegeben sind die Datenklassen `A`, `B` und `C`. Welche Typdefinitionen sind gültig?**

```python
type T1 = A | B | C

type T2 = A | [B, C]

type T3 = tuple[A, B] | Literal["A", "B"]

type T4 = A & (B | C)
```

**[A]** `T1`  
**[B]** `T2`  
**[C]** `T3`  
**[D]** `T4`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  

> [!TIP]
> `T1` erlaubt ein Objekt vom Typ `A`, `B` oder `C`. `T3` erlaubt entweder ein Tupel aus einem `A`- und einem `B`-Objekt oder einen der beiden Strings `"A"` und `"B"`. Bei `T2` ist `[B, C]` eine Liste statt eines Typs; `&` ist bei `T4` kein unterstützter Typoperator.

</details>

---

## Frage 6 · Mehrfachauswahl

**Welche Aussagen über `extract` stimmen?**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Message:
    kind: str
    payload: int | str

def extract(message: Message) -> int:
    match message:
        case Message("data" | "ERROR", int(n)):
            return n
        case _:
            return -1
```

**[A]** Bei `kind` `"data"` und `payload` `7` liefert die Funktion `7`.  
**[B]** Bei `kind` `"data"` und `payload` `"7"` liefert die Funktion ebenfalls `7`.  
**[C]** Bei `kind` `"error"` und `payload` `7` liefert die Funktion `-1`.  
**[D]** Bei `kind` `"data"` und `payload` `"7"` löst das Pattern einen `TypeError` aus.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  

> [!TIP]
> Das Klassenpattern prüft gleichzeitig die Klasse und beide Attribute. `int(n)` prüft den Typ und bindet die Zahl; es konvertiert keinen String. Passt ein Teilpattern nicht, wird der Wildcard-Fall ausgeführt.

</details>

---

## Frage 7 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Point:
    x: int
    y: int

@dataclass(frozen=True)
class Box:
    point: Point

match Box(Point(2, 5)):
    case Box(Point(0, y)):
        print(y)
    case Box(Point(x, y)):
        print(x + y)
```

**[A]** `0`  
**[B]** `2`  
**[C]** `5`  
**[D]** `7`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Das äußere Pattern prüft die `Box`, das innere deren `Point`-Objekt. Der erste Fall verlangt `x = 0` und passt nicht. Im zweiten Fall werden `x = 2` und `y = 5` gebunden; die Ausgabe ist `7`.

</details>

---

## Frage 8 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
def classify(value: int | str) -> str:
    match value:
        case int(n) if n > 0:
            return "positiv"
        case int(n):
            return "nicht positiv"
        case _:
            return "text"

print(classify(-2), classify("3"))
```

**[A]** `positiv text`  
**[B]** `nicht positiv positiv`  
**[C]** `nicht positiv text`  
**[D]** `text text`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Bei -2 passt `int(n)`, aber die Guard-Bedingung `n > 0` ist falsch. Deshalb wird der nächste passende Fall ausgeführt. Der String `"3"` passt auf kein `int`-Pattern und erreicht den Wildcard-Fall.

</details>

---

## Frage 9 · Einfachauswahl

**Die 0 soll als `"Null"` erkannt werden. Welche Änderung behebt den Fehler?**

```python
value = 0
match value:
    case int(n):
        print("Zahl")
    case 0:
        print("Null")
```

**[A]** Den Fall `case 0:` samt Block vor den Fall `case int(n):` setzen.  
**[B]** `case 0:` durch `case "0":` ersetzen.  
**[C]** Die Pattern-Variable `n` in `value` umbenennen.  
**[D]** Die Zuweisung durch `value = int(0)` ersetzen.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Auch 0 passt auf `int(n)`. Da nur der erste passende Fall ausgeführt wird, muss der speziellere Fall vor dem allgemeineren stehen.

</details>

---

## Frage 10 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
expected = "ready"
status = "failed"

match status:
    case unknown:
        print("start")
```

**[A]** Keine Ausgabe  
**[B]** `start`  
**[C]** `ready`  
**[D]** `failed`  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Ein einfacher Name im Pattern bindet den geprüften Wert. `unknown` wird deshalb an `"failed"` gebunden, und der Block gibt `"start"` aus. Für den festen String wäre das Literal-Pattern `case "ready":` nötig.

</details>

---

## Frage 11 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
from dataclasses import dataclass
from enum import IntEnum

@dataclass(frozen=True)
class Status(IntEnum):
    READY = 1
    DONE = 2

print(Status.READY == Status.DONE)
```

**[A]** `False`  
**[B]** `True`  
**[C]** `None`  
**[D]** Der Code löst einen Fehler aus.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `READY` und `DONE` sind Enum-Einträge, keine Dataclass-Felder. Der von `@dataclass` erzeugte `==`-Vergleich vergleicht hier keine Felder und liefert deshalb `True`. Der Dekorator gehört nicht auf diese `IntEnum`-Klasse.

</details>

---

## Frage 12 · Einfachauswahl

**Was passiert bei der Ausführung dieses Codes?**

```python
from enum import IntEnum

class Direction(IntEnum):
    LEFT = 1
    RIGHT = 2

movement = Direction(3)
print(movement)
```

**[A]** Für den Wert 3 wird dynamisch ein neuer Enum-Eintrag angelegt.  
**[B]** Die Zuweisung löst einen `ValueError` aus; `print` wird nicht ausgeführt.  
**[C]** `movement` erhält den Wert `None`.  
**[D]** `movement` erhält die ganze Zahl 3.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> `Direction(3)` sucht einen bereits definierten Eintrag mit dem Wert 3. Da nur die Werte 1 und 2 existieren, entsteht ein `ValueError`. Ein neuer Eintrag wird nicht angelegt.

</details>
