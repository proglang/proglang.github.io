# EidP - Woche 1

**Themen:** Grundlagen & Erste Schritte in Python

---

## Frage 1 · Einfachauswahl

**Was bedeutet Präzision bei einem Algorithmus?**

**[A]** Die Bedeutung jedes Schritts ist eindeutig festgelegt.  
**[B]** Jeder Schritt ist ausführbar.  
**[C]** Die Vorschrift ist ein endlicher Text.  
**[D]** Die Berechnung endet nach endlich vielen Schritten.  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Präzision verlangt eine eindeutige Bedeutung jedes einzelnen Schritts.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Anweisung verletzt die Effektivität eines Algorithmus?**

**[A]** Addiere zwei ganze Zahlen.  
**[B]** Vergleiche zwei ganze Zahlen.  
**[C]** Teile eine Zahl durch Unendlich.  
**[D]** Multipliziere zwei Gleitkomma-Zahlen.  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Im hier verwendeten elementaren Zahlenbereich ist Unendlich keine Zahl, durch die eine Division ausgeführt werden kann. Die anderen genannten Schritte sind ausführbar.

</details>

---

## Frage 3 · Wahr oder falsch

**Eine Vorschrift mit endlich langem Text erfüllt automatisch auch die Eigenschaft Terminierung.**

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Ein endlicher Beschreibungstext garantiert keine endliche Ausführung. Statische Finitheit und Terminierung sind verschiedene Eigenschaften.

</details>

---

## Frage 4 · Einfachauswahl

**Welche Aussage über diesen Algorithmus stimmt?**

```text
Eingabe: eine ganze Zahl.
Wähle bei jeder Ausführung frei einen Rechenweg:
A: Addiere die Zahl zu sich selbst.
B: Multipliziere die Zahl mit 2.
Gib ausschließlich das Rechenergebnis aus.
```

**[A]** Determinismus und Determiniertheit sind erfüllt.  
**[B]** Determiniertheit ist erfüllt, Determinismus nicht.  
**[C]** Determinismus ist erfüllt, Determiniertheit nicht.  
**[D]** Weder Determinismus noch Determiniertheit sind erfüllt.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Beide Rechenwege liefern für jede ganze Eingabezahl das Doppelte. Daher ist Determiniertheit erfüllt. Da der nächste Rechenweg frei gewählt werden kann, ist Determinismus nicht erfüllt.

</details>

---

## Frage 5 · Einfachauswahl

**Erlaubt sind ganze Zahlen ab 0. Ein Verfahren endet nur für positive Eingaben. Erfüllt es Terminierung?**

**[A]** Ja, weil es für beliebig viele Eingaben endet.  
**[B]** Ja, weil die Eingabe 0 keine positive Zahl ist.  
**[C]** Ja, sofern jeder einzelne Schritt ausführbar ist.  
**[D]** Nein, weil es für die erlaubte Eingabe 0 nicht endet.  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> 0 ist eine erlaubte Eingabe. Da das Verfahren für 0 nicht endet, fehlt Terminierung für alle erlaubten Eingaben.

</details>

---

## Frage 6 · Einfachauswahl

**Was passiert beim Starten dieses Skripts?**

```python
print("Hallo"
```

**[A]** `Hallo` wird ausgegeben.  
**[B]** Eine Syntaxfehlermeldung erscheint.  
**[C]** Der Nutzer kann den Code im Terminal vervollständigen!  
**[D]** Die fehlende Klammer wird automatisch ergänzt.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Die schließende Klammer fehlt. Beim Start als Skript erscheint ein `SyntaxError`, bevor eine Ausgabe entsteht. Es gibt keinen interaktiven Fortsetzungsprompt.

</details>

---

## Frage 7 · Wahr oder falsch

**Im Skriptmodus werden die Anweisungen aus einer Programmdatei ausgeführt.**

**[A]** Wahr  
**[B]** Falsch  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Im Skriptmodus liest der Interpreter eine Programmdatei ein und führt sie aus.

</details>

---

## Frage 8 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print("2 + 3")
```

**[A]** `5`  
**[B]** `2 + 3`  
**[C]** `"2 + 3"`  
**[D]** `23`  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Der Ausdruck in Anführungszeichen ist Text und wird ohne die umschließenden Anführungszeichen ausgegeben.

</details>

---

## Frage 9 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print("Ergebnis:", 4 + 7, 2 * 3)
```

**[A]** `Ergebnis:116`  
**[B]** `Ergebnis: 17`  
**[C]** `Ergebnis: 11 6`  
**[D]** `Ergebnis: 4 + 7 2 * 3`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Die Ausdrücke ergeben 11 und 6; `print` trennt die Argumente durch Leerzeichen.

</details>

---

## Frage 10 · Einfachauswahl

**Wie viele Zeilen gibt dieser Code aus?**

```python
print("Hallo\nPython")
print("!")
```

**[A]** 1  
**[B]** 2  
**[C]** 3  
**[D]** 4  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Der String enthält einen Zeilenumbruch zwischen `Hallo` und `Python`. Das zweite `print` schreibt `!` in die dritte Zeile.

</details>

---

## Frage 11 · Einfachauswahl

**Wie viele Leerzeilen stehen in der Ausgabe zwischen `A` und `B`?**

```python
print("A\n\n")
print("\nB")
```

**[A]** 1  
**[B]** 2  
**[C]** 3  
**[D]** 4  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> Zwischen `A` und `B` stehen vier Zeilenumbrüche: zwei im ersten String, einer durch das erste `print` und einer am Anfang des zweiten Strings. Das ergibt drei Leerzeilen.

</details>

---

## Frage 12 · Einfachauswahl

**Was passiert beim Ausführen dieses Codes?**

```python
print(--++-+-+13 * 1)
```

**[A]** Eine Fehlermeldung erscheint.  
**[B]** `13` wird ausgegeben.  
**[C]** `-13` wird ausgegeben.  
**[D]** `1` wird ausgegeben.  

<details>
<summary><strong>Antwort:</strong></summary>

**[B]**  

> [!TIP]
> Mehrere unäre Plus- und Minuszeichen sind gültig. Vier Minuszeichen wechseln das Vorzeichen viermal; Pluszeichen ändern den Wert nicht. Die Ausgabe ist `13`.

</details>

---

## Frage 13 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(10 // -3)
```

**[A]** `-3`  
**[B]** `3`  
**[C]** `-4`  
**[D]** `-3.3333333333333335`  

<details>
<summary><strong>Antwort:</strong></summary>

**[C]**  

> [!TIP]
> `10 / -3` ist ungefähr -3,3333. `//` rundet nach unten in Richtung minus unendlich, daher ist das Ergebnis -4.

</details>

---

## Frage 14 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(583 // 10 % 10)
```

**[A]** `58`  
**[B]** `3`  
**[C]** `0`  
**[D]** `8`  

<details>
<summary><strong>Antwort:</strong></summary>

**[D]**  

> [!TIP]
> Die Operatoren `//` und `%` werden hier von links nach rechts ausgewertet: `583 // 10` ergibt 58, und `58 % 10` ergibt 8.

</details>

---

## Frage 15 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(2 ** 3 * 2 + 1)
```

**[A]** `17`  
**[B]** `13`  
**[C]** `65`  
**[D]** `16`  

<details>
<summary><strong>Antwort:</strong></summary>

**[A]**  

> [!TIP]
> Potenzieren geht vor Multiplikation, diese vor Addition: `2 ** 3 = 8`, dann `8 * 2 = 16` und `16 + 1 = 17`.

</details>
