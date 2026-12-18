# [eidp] week-8-mutable-oop

**Themen:** 11. Veränderliche Daten & 12. Objekt-Orientierung

---

## Frage 1 · Mehrfachauswahl

**Welche dieser Datentypen sind veränderbar?**

**[A]** `tuple`  
**[B]** `int`  
**[C]** `str`  
**[D]** `list`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Listen (`list`) sind veränderlich. Ganzzahlen (`int`), Strings (`str`) und Tupel (`tuple`) sind unveränderlich.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Ausgabe entsteht?**

```python
xs = [1, 2]
xs[0] = 9
print(xs)
```

**[A]** Es entsteht ein Fehler.  
**[B]** `[1, 2]`  
**[C]** `[9, 2]`  
**[D]** `[9]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `xs[0] = 9` ersetzt das Element am Index 0 durch 9. Die Liste lautet danach `[9, 2]`.

</details>

---

## Frage 3 · Einfachauswahl

**Welche Ausgabe erzeugt der Code?**

```python
xs = ["a", "b"]
ys = ["a", "b"]
print(xs == ys, xs is ys)
```

**[A]** `True`, `True`  
**[B]** `True`, `False`  
**[C]** `False`, `True`  
**[D]** `False`, `False`  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Die Listen haben denselben Inhalt, daher ist `xs == ys` `True`. Sie sind zwei getrennte Objekte, daher ist `xs is ys` `False`.

</details>

---

## Frage 4 · Einfachauswahl

**Was ist die Ausgabe?**

```python
xs = [1]
xs.append([2, 3])
xs.extend([4, 5])
del xs[2]
print(xs)
```

**[A]** `[1, [2, 3], 5]`  
**[B]** `[[2, 3], 4, 5]`  
**[C]** `[1, 2, 3, 5]`  
**[D]** `[1, [2, 3], 4, 5]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `append([2, 3])` fügt diese Liste als einzelnes Element an; `extend([4, 5])` fügt 4 und 5 einzeln an. Danach löscht `del xs[2]` das Element am Index 2, also die 4, nicht die angehängte Liste.

</details>

---

## Frage 5 · Einfachauswahl

**Was wird ausgegeben?**

```python
xs = ["rot", "blau"]
ys = xs
ys.reverse()
print(xs)
```

**[A]** `['blau', 'rot']`  
**[B]** `['rot', 'blau']`  
**[C]** Es entsteht ein Fehler, weil `reverse` nur auf `xs` aufgerufen werden darf.  
**[D]** `['tor', 'ualb']`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `reverse()` kehrt die Liste direkt um. Da `xs` und `ys` dasselbe Listenobjekt bezeichnen, sieht man die Änderung auch über `xs`.

</details>

---

## Frage 6 · Einfachauswahl

**Welche Aussage über `self` in einer Methode stimmt?**

**[A]** `self` wird beim Methodenaufruf als letztes Argument übergeben.  
**[B]** `self` bezeichnet die Instanz, auf der die Methode aufgerufen wird.  
**[C]** `self` ist ein Schlüsselwort, das nur in Datenklassen erlaubt ist.  
**[D]** `self` ist immer eine globale Variable.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Der erste Methodenparameter heißt üblicherweise `self`. Beim Aufruf über eine Instanz wird diese Instanz automatisch als erstes Argument übergeben.

</details>

---

## Frage 7 · Mehrfachauswahl

**Was kann eine Unterklasse durch Vererbung erhalten?**

**[A]** Automatisch jede Instanz, die zuvor von der Oberklasse erzeugt wurde  
**[B]** Alle lokalen Variablen aus Funktionen der Oberklasse  
**[C]** Methoden der Oberklasse  
**[D]** Attribute der Oberklasse  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  
**[D]**  

> [!TIP]
> Unterklassen erben Attribute und Methoden ihrer Oberklasse. Lokale Variablen aus Funktionsaufrufen und bereits erzeugte Instanzen werden nicht vererbt.

</details>

---

## Frage 8 · Einfachauswahl

**Welche Beschreibung einer Klasse stimmt?**

**[A]** Eine Klasse ist immer eine Liste von Methoden ohne Attribute.  
**[B]** Eine Klasse kann nicht zur Erzeugung von Objekten verwendet werden.  
**[C]** Eine Klasse ist ein Bauplan, der Attribute und Methoden für ihre Instanzen festlegt.  
**[D]** Eine Klasse ist eine einzelne Instanz mit festem Zustand.  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Eine Klasse beschreibt gemeinsame Attribute und Methoden. Aufrufe der Klasse erzeugen Instanzen.

</details>

---

## Frage 9 · Mehrfachauswahl

**Was ist die Ausgabe?**

```python
@dataclass
class Article:
    name: str
    price: int

a = Article("Tastatur", 50)
b = Article("Tastatur", 50)
print(a is b, a == b)
```

**[A]** `False False`  
**[B]** `True True`  
**[C]** `True False`  
**[D]** `False True`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Die beiden Dataclass-Instanzen sind verschieden, daher ist `a is b` `False`. Ihre Attribute sind gleich, daher ist `a == b` `True`.

</details>

---

## Frage 10 · Mehrfachauswahl

**Welche Aufrufe sind gültig?**

```python
@dataclass
class Foo:
    x: int

    def bar(self) -> int:
        return x + 1

foo = Foo(1337)
```

**[A]** `foo.bar()`  
**[B]** `Foo.bar()`  
**[C]** `Foo.bar(foo)`  
**[D]** `foo.bar(foo)`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  

> [!TIP]
> Beim Aufruf über eine Instanz wird diese automatisch als `self` übergeben; beim Aufruf über die Klasse muss die Instanz explizit mitgegeben werden. Die Aufrufe sind gültig, aber der Methodenrumpf würde wegen `x` statt `self.x` beim Ausführen einen `NameError` auslösen.

</details>

---

## Frage 11 · Einfachauswahl

**Was gibt dieser Code aus?**

```python
@dataclass
class Base:
    x: int

@dataclass
class Child(Base):
    y: int

    def total(self):
        return self.x + self.y

item = Child(3, 4)
print(item.total())
```

**[A]** `7`  
**[B]** Es entsteht ein `AttributeError`.  
**[C]** `3`  
**[D]** `4`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> `x` wird von `Base` initialisiert und `y` kommt als zusätzliches Attribut in `Child` hinzu. `total` verwendet beide Werte und liefert `3 + 4`.

</details>

---

## Frage 12 · Einfachauswahl

**Was gibt der Aufruf aus?**

```python
@dataclass
class Base:
    x: int = 1

    def value(self):
        return self.x

@dataclass
class Child(Base):
    def value(self):
        return super().value() + 10

item = Child()
print(item.value())
```

**[A]** Es entsteht ein `RecursionError`.  
**[B]** `1`  
**[C]** `11`  
**[D]** `10`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `Child.value` überschreibt die geerbte Methode. `super().value()` ruft die Implementierung aus `Base` auf und addiert 10.

</details>
