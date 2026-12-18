# EidP - Woche 5

**Themen:** Entwurf von Schleifen, While-Schleifen, Hilfsfunktionen und Akkumulatoren

---

## Frage 1 · Mehrfachauswahl

**Welche Parameterannotationen sind zu `entries: Entries` gleichbedeutend?**

```python
type Pair = tuple[str, int]
type Entries = list[Pair]
```

**[A]** `entries: list[tuple[str, int]]`  
**[B]** `entries: list[Pair]`  
**[C]** `entries: tuple[list[str], list[int]]`  
**[D]** `entries: list[tuple[int, str]]`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[B]**  

> [!TIP]
> `Entries` steht für `list[Pair]` und `Pair` für `tuple[str, int]`. Die ersten beiden Annotationen beschreiben deshalb denselben Parametertyp. `tuple[list[str], list[int]]` verändert die Verschachtelung; `list[tuple[int, str]]` vertauscht die Elementtypen im Tupel.

</details>

---

## Frage 2 · Mehrfachauswahl

**Welche Aufrufe entsprechen den Typannotationen?**

```python
def safe_index[T](xs: list[T], i: int, default: T) -> T:
    return xs[i] if 0 <= i < len(xs) else default
```

**[A]** `safe_index(["Ada"], 0, "?")`  
**[B]** `safe_index(("Ada",), 0, "?")`  
**[C]** `safe_index([1, 2], 1, 0)`  
**[D]** `safe_index(["Ada"], "0", "?")`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[C]**  

> [!TIP]
> Beim ersten Aufruf steht `T` für `str`, beim dritten für `int`. Der zweite übergibt ein Tupel statt einer Liste. Der vierte übergibt den Index als `str` statt als `int`. Die Typvariable `T` macht weder den äußeren Listentyp noch den Indextyp beliebig.

</details>

---

## Frage 3 · Mehrfachauswahl

**Welche Aussagen über `for`- und `while`-Schleifen stimmen?**

**[A]** Eine `while`-Schleife führt ihren Rumpf mindestens einmal aus.  
**[B]** Jede `for`-Schleife lässt sich auch mithilfe einer `while`-Schleife umsetzen.  
**[C]** Bei einer `while`-Schleife muss die Anzahl der Durchläufe vor dem Start feststehen.  
**[D]** Eine `while`-Schleife kann abhängig von Benutzereingaben enden.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  
**[D]**  

> [!TIP]
> Auch das schrittweise Durchlaufen einer Sequenz lässt sich mit `while` umsetzen. `while` prüft die Bedingung vor jedem Durchlauf und kann deshalb auch null Durchläufe ausführen. Die Anzahl der Durchläufe muss nicht vorher feststehen; beispielsweise kann eine leere Eingabe die Schleife beenden.

</details>

---

## Frage 4 · Einfachauswahl

**Welche Bedingung muss eingesetzt werden, damit beide Varianten dieselben Listenelemente ausgeben?**

```python
values = [4, 7, 9]

# Variante 1
for value in values:
    print(value)

# Variante 2
i = 0
while BEDINGUNG:
    print(values[i])
    i = i + 1
```

**[A]** `i < len(values)`  
**[B]** `i <= len(values)`  
**[C]** `i < len(values) - 1`  
**[D]** `i > len(values)`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Die gültigen Indizes sind 0, 1 und 2. `i < len(values)` verarbeitet genau diese. Mit `<=` wird zusätzlich auf Index 3 zugegriffen. `i < len(values) - 1` lässt das letzte Element aus; `i > len(values)` führt den Rumpf gar nicht aus.

</details>

---

## Frage 5 · Wahr oder falsch

**Erzeugen beide Programme beim Ausführen dieselbe Ausgabe?**

```python
# Programm 1
n = 3
total = 0
while n > 0:
    total = total + n
    n = n - 1
print(total)

# Programm 2
n = 3
total = 0
while n > 0:
    n = n - 1
    total = total + n
print(total)
```

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Programm 1 gibt `6` aus, Programm 2 gibt `3` aus. Im ersten Programm wird `n` vor dem Verringern addiert (3 + 2 + 1), im zweiten danach (2 + 1 + 0).

</details>

---

## Frage 6 · Einfachauswahl

**Wie oft werden `A`, `B` und `C` jeweils ausgegeben?**

```python
i = 0
while i < 2:
    j = 0
    while j < 3:
        print("A")
        j = j + 1
    print("B")
    i = i + 1
print("C")
```

**[A]** `A`: 6-mal, `B`: 6-mal, `C`: 1-mal  
**[B]** `A`: 6-mal, `B`: 2-mal, `C`: 1-mal  
**[C]** `A`: 3-mal, `B`: 2-mal, `C`: 1-mal  
**[D]** `A`: 6-mal, `B`: 1-mal, `C`: 1-mal  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Die äußere Schleife läuft zweimal. In jedem Durchlauf wird `j` auf 0 gesetzt und die innere Schleife gibt dreimal `A` aus, insgesamt sechsmal. `B` steht außerhalb der inneren, aber innerhalb der äußeren Schleife und erscheint zweimal. `C` steht außerhalb beider Schleifen und erscheint einmal.

</details>

---

## Frage 7 · Mehrfachauswahl

**Welche Varianten sind syntaktisch gültig?**

```python
# A
while n > 0:
    n = n - 1

# B
while n > 0
    n = n - 1

# C
while n > 0:
n = n - 1

# D
while n == 0:
    n = n + 1
```

**[A]** A  
**[B]** B  
**[C]** C  
**[D]** D  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[D]**  

> [!TIP]
> A und D haben einen Doppelpunkt und einen eingerückten Rumpf. B fehlt der Doppelpunkt. Bei C fehlt die Einrückung; Python meldet einen `IndentationError`, eine spezielle Form des `SyntaxError`.

</details>

---

## Frage 8 · Einfachauswahl

**Welche Eingabe beendet diese Schleife?**

```python
line = input()
while line:
    print(line)
    line = input()
```

**[A]** `0`  
**[B]** `False`  
**[C]** Nur die Eingabetaste wird gedrückt.  
**[D]** Ein Leerzeichen wird eingegeben.  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `input()` liefert einen String. Nur der leere String macht die Bedingung falsch. Die Strings `"0"`, `"False"` und auch ein einzelnes Leerzeichen sind nicht leer und halten die Schleife am Laufen.

</details>

---

## Frage 9 · Einfachauswahl

**Welche Zeile ergänzt die Schleife so, dass sie weitere Eingaben ausgibt und bei einer leeren Eingabe endet?**

```python
line = input()
while line:
    print(line)
    # Hier fehlt eine Zeile.
```

**[A]** `line = ""`  
**[B]** `input()`  
**[C]** `line == input()`  
**[D]** `line = input()`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> `line = input()` liest die nächste Eingabe ein und speichert sie in `line`. `input()` allein und der Vergleich mit `==` lesen zwar eine Eingabe, ändern `line` aber nicht. `line = ""` beendet die Schleife nach höchstens einem Durchlauf, ohne weitere Eingaben zu lesen.

</details>

---

## Frage 10 · Einfachauswahl

**Was passiert bei der Ausführung dieses Codes?**

```python
values = [4, 7]
i = 0
while i <= len(values):
    print(values[i])
    i = i + 1
print("fertig")
```

**[A]** Python meldet einen `SyntaxError`, bevor etwas ausgegeben wird.  
**[B]** Erst werden `4` und `7` ausgegeben, danach entsteht ein `IndexError`.  
**[C]** Erst werden `4` und `7` ausgegeben, danach `fertig`.  
**[D]** Die Schleife gibt abwechselnd `4` und `7` aus und läuft endlos.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Die Indizes 0 und 1 sind gültig. Bei `i = 2` ist die Schleifenbedingung wegen `<=` noch wahr, aber `values[2]` existiert nicht. Der `IndexError` entsteht erst zur Laufzeit; `fertig` wird nicht mehr ausgegeben.

</details>

---

## Frage 11 · Mehrfachauswahl

**Welche Änderungen sorgen dafür, dass der Code `fertig` ausgibt?**

```python
n = 2
while n > 0:
    print(n)
n = n - 1
print("fertig")
```

**[A]** Nichts ändern.  
**[B]** Die Bedingung `n > 0` durch `n < 0` ersetzen.  
**[C]** Die Zeile `n = n - 1` in den Schleifenrumpf einrücken.  
**[D]** Den Anfangswert durch `n = 0` ersetzen.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  
**[C]**  
**[D]**  

> [!TIP]
> Unverändert bleibt `n` in der Schleife immer 2. Mit `n < 0` oder dem Anfangswert 0 wird die Schleife übersprungen. Durch das Einrücken wird `n` in jedem Durchlauf kleiner, bis die Bedingung falsch ist. In allen drei geänderten Varianten wird anschließend `fertig` ausgegeben.

</details>

---

## Frage 12 · Mehrfachauswahl

**Wir starten Programm 1 mit dem Play-Button in VS Code und klicken danach bei Programm 2 auf Play. Der zweite Startbefehl geht in dasselbe, noch belegte Terminal. Welche Aussagen stimmen?**

```python
# Programm 1 (eigene Datei)
n = 1
while n > 0:
    n = n

# Programm 2 (eigene Datei)
print("Moin")
```

**[A]** Programm 1 läuft weiter, obwohl es nichts ausgibt.  
**[B]** Der zweite Klick auf Play beendet Programm 1 automatisch.  
**[C]** Programm 2 gibt im belegten Terminal sofort `Moin` aus.  
**[D]** Wir können Programm 1 mit Strg+C abbrechen und Programm 2 danach erneut starten.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  
**[D]**  

> [!TIP]
> Programm 1 läuft ohne Ausgabe endlos. Solange es das gemeinsame Terminal belegt, kann die Shell dort den Startbefehl für Programm 2 nicht ausführen. Ein weiterer Klick auf Play beendet die Schleife nicht. Mit Strg+C brechen wir Programm 1 ab; anschließend starten wir Programm 2 erneut und erhalten die Ausgabe `Moin`.

</details>
