# [eidp] week-7-recursion

**Themen:** Bäume

---

## Frage 1 · Mehrfachauswahl

**Für welche Eingaben greift mindestens ein Pattern?**

```python
match tree:
    case None:
        result = 0
    case Node(_, None, _):
        result = 1
```

**[A]** Für einen Knoten mit nur einem linken Kind  
**[B]** Für den leeren Baum  
**[C]** Für einen Knoten mit nur einem rechten Kind  
**[D]** Für ein Blatt  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  
**[C]**  
**[D]**  

> [!TIP]
> Das erste Pattern erfasst den leeren Baum. Das zweite erfasst jeden Knoten mit leerem linkem Teilbaum, unabhängig vom rechten Teilbaum.

</details>

---

## Frage 2 · Einfachauswahl

**Bei welcher Eingabe greift kein Pattern?**

```python
match tree:
    case None:
        result = 0
    case Node(_, None, None):
        result = 1
    case Node(_, Node(), _):
        result = 2
```

**[A]** `Node(4, None, Node(7))`  
**[B]** `Node(4, Node(7), Node(9))`  
**[C]** `None`  
**[D]** `Node(4)`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Der Baum mit Wurzel 4 und einzigem Kind rechts ist weder leer noch ein Blatt. Sein linker Teilbaum ist `None`, daher greift auch das letzte Pattern nicht.

</details>

---

## Frage 3 · Einfachauswahl

**Was berechnet die Funktion?**

```python
def count[T](tree: BTree[T]) -> int:
    match tree:
        case None | Node(_, None, None):
            return 0
        case Node(_, left, right):
            return 1 + count(left) + count(right)
```

**[A]** Die Anzahl der Knoten mit zwei nichtleeren Teilbäumen  
**[B]** Die Anzahl der inneren Knoten  
**[C]** Die Anzahl aller Knoten  
**[D]** Die Anzahl der Blätter  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Der leere Baum und jedes Blatt tragen 0 bei. Jeder übrige Knoten trägt 1 bei, auch wenn er nur ein Kind hat.

</details>

---

## Frage 4 · Einfachauswahl

**Welche Werte müssen für `A`, `B` und `C` eingesetzt werden, damit `count` die Blätter zählt?**

```python
def count[T](tree: BTree[T]) -> int:
    match tree:
        case None:
            return A
        case Node(_, None, None):
            return B
        case Node(_, left, right):
            return C + count(left) + count(right)
```

**[A]** `A = 1`, `B = 1`, `C = 0`  
**[B]** `A = 0`, `B = 1`, `C = 1`  
**[C]** `A = 0`, `B = 1`, `C = 0`  
**[D]** `A = 0`, `B = 0`, `C = 1`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Ein leerer Baum zählt 0 und ein Blatt zählt 1. Ein innerer Knoten trägt selbst 0 bei und addiert die Blattzahlen seiner beiden Teilbäume.

</details>

---

## Frage 5 · Einfachauswahl

**Welche Knoten prüft `contains(tree, 8)` tatsächlich?**

```python
def contains[T](tree: BTree[T], x: T) -> bool:
    match tree:
        case None:
            return False
        case Node(m, left, right):
            return (m == x or contains(left, x)
                    or contains(right, x))

tree = Node(6, Node(8, Node(2)), Node(9))
```

**[A]** 6, 8, 2 und 9  
**[B]** 6, 8 und 9  
**[C]** Nur 8  
**[D]** 6 und 8  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Bei 6 geht die Suche zuerst nach links. Bei 8 ist `m == x` wahr. Durch die Kurzschlussauswertung von `or` werden weder 2 noch 9 geprüft.

</details>

---

## Frage 6 · Mehrfachauswahl

**Welche Knoten erhöhen bei `count(tree)` den Zähler?**

```python
def count(tree: BTree[int]) -> int:
    match tree:
        case None:
            return 0
        case Node(m, left, right) if m % 2 != 0:
            return count(left) + count(right)
        case _:
            return 1 + count(tree.left) + count(tree.right)

tree = Node(4, Node(3, Node(2)), Node(5))

count(tree)
```

**[A]** Knoten 3  
**[B]** Knoten 5  
**[C]** Knoten 2  
**[D]** Knoten 4  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  
**[D]**  

> [!TIP]
> Die Funktion besucht alle vier Knoten. Nur 4 und 2 sind gerade und tragen jeweils 1 bei.

</details>

---

## Frage 7 · Einfachauswahl

**Welche Liste liefert `inorder(tree)`?**

```python
def inorder[T](tree: BTree[T]) -> list[T]:
    match tree:
        case None:
            return []
        case Node(m, left, right):
            return inorder(left) + [m] + inorder(right)

tree = Node(7, Node(9, None, Node(2)), Node(4))
```

**[A]** `[2, 4, 7, 9]`  
**[B]** `[7, 9, 2, 4]`  
**[C]** `[9, 2, 7, 4]`  
**[D]** `[2, 9, 4, 7]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Jeder Aufruf verarbeitet zuerst den linken Teilbaum, dann die eigene Markierung und zuletzt den rechten Teilbaum. Links von 7 entsteht die Liste `[9, 2]`, rechts davon `[4]`.

</details>

---

## Frage 8 · Einfachauswahl

**Welcher Funktionsaufruf terminiert nicht?**

```python
def steps[T](tree: BTree[T]) -> int:
    match tree:
        case None:
            return 0
        case Node(_, None, _):
            return 1
        case Node(_, _, _):
            return 1 + steps(tree)
```

**[A]** `steps(Node(4))`  
**[B]** `steps(Node(4, Node(7)))`  
**[C]** `steps(Node(4, None, Node(7)))`  
**[D]** Alle Aufrufe mit gültigen Eingaben terminieren.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Bei einem nichtleeren linken Teilbaum greift der letzte Fall. Er übergibt denselben Baum erneut, sodass Python schließlich einen `RecursionError` meldet.

</details>

---

## Frage 9 · Einfachauswahl

**Welcher Ausdruck zählt nur die Knoten entlang der linken Kette ab der Wurzel?**

```python
def left_steps[T](tree: BTree[T]) -> int:
    match tree:
        case None:
            return 0
        case Node(_, left, right):
            return ...  # ersetzen
```

**[A]** `1 + left_steps(left)`  
**[B]** `1 + left_steps(tree)`  
**[C]** `1 + left_steps(right)`  
**[D]** `left_steps(left)`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Jeder besuchte Knoten zählt als 1. Der nächste Aufruf geht zum linken Kind, bis der leere Teilbaum 0 liefert.

</details>

---

## Frage 10 · Einfachauswahl

**Welche Markierung verletzt die Suchbaumeigenschaft?**

```python
tree = Node(10,
            Node(5, None, Node(12)),
            Node(15))
```

**[A]** 15, weil sie rechts von 10 liegt  
**[B]** Keine, weil die Ordnung zwischen Eltern und Kindern stimmt  
**[C]** 5, weil sie links von 10 liegt  
**[D]** 12, weil sie im linken Teilbaum von 10 liegt  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Im gesamten linken Teilbaum von 10 müssen die Werte kleiner als 10 sein. Die 12 liegt zwar rechts von 5, ist aber für den linken Teilbaum von 10 zu groß.

</details>

---

## Frage 11 · Einfachauswahl

**In welcher Reihenfolge besucht `search(tree, 11)` die Knoten dieses Suchbaums?**

```python
tree = Node(10,
            Node(5, None, Node(8)),
            Node(15, Node(12), Node(18)))

search(tree, 11)
```

**[A]** 10 → 15 → 12  
**[B]** 10 → 15 → 18  
**[C]** 10 → 5 → 8  
**[D]** 10 → 15 → 12 → 18  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Von 10 geht es nach rechts, von 15 nach links und von 12 wieder nach links. Dort ist der Teilbaum leer und die Suche liefert `False`.

</details>

---

## Frage 12 · Einfachauswahl

**Welchen Suchbaum liefert `insert(tree, 8)`?**

```python
tree = Node(10, Node(5), Node(15))

insert(tree, 8)
```

**[A]** `Node(5, None, Node(8))`  
**[B]** `Node(10, Node(5, None, Node(8)), Node(15))`  
**[C]** `Node(10, Node(8), Node(15))`  
**[D]** `Node(10, Node(5, Node(8)), Node(15))`  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Die 8 wird links von 10 und rechts von 5 eingefügt. Beim Zurückkehren werden zuerst der Knoten 5 und dann die Wurzel 10 mit den aktualisierten Teilbäumen aufgebaut.

</details>
