# EidP - Woche 1

**Themen:** Grundlagen & Erste Schritte in Python

---

## Frage 1 · Einfachauswahl

**Was bedeutet Präzision bei einem Algorithmus?**

- [ ] Die Bedeutung jedes Schritts ist eindeutig festgelegt.
- [ ] Jeder Schritt ist ausführbar.
- [ ] Die Vorschrift ist ein endlicher Text.
- [ ] Die Berechnung endet nach endlich vielen Schritten.

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Die Bedeutung jedes Schritts ist eindeutig festgelegt.

> [!TIP]
> **Erklärung:** Präzision verlangt eine eindeutige Bedeutung jedes einzelnen Schritts.

</details>

---

## Frage 2 · Einfachauswahl

**Welche Anweisung verletzt die Effektivität eines Algorithmus?**

- [ ] Addiere zwei ganze Zahlen.
- [ ] Vergleiche zwei ganze Zahlen.
- [ ] Teile eine Zahl durch Unendlich.
- [ ] Multipliziere zwei Gleitkomma-Zahlen.

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Teile eine Zahl durch Unendlich.

> [!TIP]
> **Erklärung:** Im hier verwendeten elementaren Zahlenbereich ist Unendlich keine Zahl, durch die eine Division ausgeführt werden kann. Die anderen genannten Schritte sind ausführbar.

</details>

---

## Frage 3 · Wahr oder falsch

**Eine Vorschrift mit endlich langem Text erfüllt automatisch auch die Eigenschaft Terminierung.**

- [ ] Wahr
- [ ] Falsch

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Falsch

> [!TIP]
> **Erklärung:** Ein endlicher Beschreibungstext garantiert keine endliche Ausführung. Statische Finitheit und Terminierung sind verschiedene Eigenschaften.

</details>

---

## Frage 4 · Einfachauswahl

**Welche Aussage über diesen Algorithmus stimmt?**

```python
Eingabe: eine ganze Zahl.
Wähle bei jeder Ausführung frei einen Rechenweg:
A: Addiere die Zahl zu sich selbst.
B: Multipliziere die Zahl mit 2.
Gib ausschließlich das Rechenergebnis aus.
```

- [ ] Determinismus und Determiniertheit sind erfüllt.
- [ ] Determiniertheit ist erfüllt, Determinismus nicht.
- [ ] Determinismus ist erfüllt, Determiniertheit nicht.
- [ ] Weder Determinismus noch Determiniertheit sind erfüllt.

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Determiniertheit ist erfüllt, Determinismus nicht.

> [!TIP]
> **Erklärung:** Beide Rechenwege liefern für jede ganze Eingabezahl das Doppelte. Daher ist Determiniertheit erfüllt. Da der nächste Rechenweg frei gewählt werden kann, ist Determinismus nicht erfüllt.

</details>

---

## Frage 5 · Einfachauswahl

**Erlaubt sind ganze Zahlen ab 0. Ein Verfahren endet nur für positive Eingaben. Erfüllt es Terminierung?**

- [ ] Ja, weil es für beliebig viele Eingaben endet.
- [ ] Ja, weil die Eingabe 0 keine positive Zahl ist.
- [ ] Ja, sofern jeder einzelne Schritt ausführbar ist.
- [ ] Nein, weil es für die erlaubte Eingabe 0 nicht endet.

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Nein, weil es für die erlaubte Eingabe 0 nicht endet.

> [!TIP]
> **Erklärung:** 0 ist eine erlaubte Eingabe. Da das Verfahren für 0 nicht endet, fehlt Terminierung für alle erlaubten Eingaben.

</details>

---

## Frage 6 · Einfachauswahl

**Was passiert beim Starten dieses Skripts?**

```python
print("Hallo"
```

- [ ] Hallo wird ausgegeben.
- [ ] Eine Syntaxfehlermeldung erscheint.
- [ ] Der Nutzer kann den Code im Terminal vervollständigen!
- [ ] Die fehlende Klammer wird automatisch ergänzt.

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Eine Syntaxfehlermeldung erscheint.

> [!TIP]
> **Erklärung:** Die schließende Klammer fehlt. Beim Start als Skript erscheint ein SyntaxError, bevor eine Ausgabe entsteht. Es gibt keinen interaktiven Fortsetzungsprompt.

</details>

---

## Frage 7 · Wahr oder falsch

**Im Skriptmodus werden die Anweisungen aus einer Programmdatei ausgeführt.**

- [ ] Wahr
- [ ] Falsch

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Wahr

> [!TIP]
> **Erklärung:** Im Skriptmodus liest der Interpreter eine Programmdatei ein und führt sie aus.

</details>

---

## Frage 8 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print("2 + 3")
```

- [ ] 5
- [ ] 2 + 3
- [ ] "2 + 3"
- [ ] 23

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- 2 + 3

> [!TIP]
> **Erklärung:** Der Ausdruck in Anführungszeichen ist Text und wird ohne die umschließenden Anführungszeichen ausgegeben.

</details>

---

## Frage 9 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print("Ergebnis:", 4 + 7, 2 * 3)
```

- [ ] Ergebnis:116
- [ ] Ergebnis: 17
- [ ] Ergebnis: 11 6
- [ ] Ergebnis: 4 + 7 2 * 3

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- Ergebnis: 11 6

> [!TIP]
> **Erklärung:** Die Ausdrücke ergeben 11 und 6; print trennt die Argumente durch Leerzeichen.

</details>

---

## Frage 10 · Einfachauswahl

**Wie viele Zeilen gibt dieser Code aus?**

```python
print("Hallo\nPython")
print("!")
```

- [ ] 1
- [ ] 2
- [ ] 3
- [ ] 4

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- 3

> [!TIP]
> **Erklärung:** Der String enthält einen Zeilenumbruch zwischen Hallo und Python. Das zweite print schreibt ! in die dritte Zeile.

</details>

---

## Frage 11 · Einfachauswahl

**Wie viele Leerzeilen stehen in der Ausgabe zwischen A und B?**

```python
print("A\n\n")
print("\nB")
```

- [ ] 1
- [ ] 2
- [ ] 3
- [ ] 4

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- 3

> [!TIP]
> **Erklärung:** Zwischen A und B stehen vier Zeilenumbrüche: zwei im ersten String, einer durch das erste print und einer am Anfang des zweiten Strings. Das ergibt drei Leerzeilen.

</details>

---

## Frage 12 · Einfachauswahl

**Was passiert beim Ausführen dieses Codes?**

```python
print(--++-+-+13 * 1)
```

- [ ] Eine Fehlermeldung erscheint.
- [ ] 13 wird ausgegeben.
- [ ] -13 wird ausgegeben.
- [ ] 1 wird ausgegeben.

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- 13 wird ausgegeben.

> [!TIP]
> **Erklärung:** Mehrere unäre Plus- und Minuszeichen sind gültig. Vier Minuszeichen wechseln das Vorzeichen viermal; Pluszeichen ändern den Wert nicht. Die Ausgabe ist 13.

</details>

---

## Frage 13 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(10 // -3)
```

- [ ] -3
- [ ] 3
- [ ] -4
- [ ] -3.3333333333333335

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- -4

> [!TIP]
> **Erklärung:** 10 / -3 ist ungefähr -3,3333. // rundet nach unten in Richtung minus unendlich, daher ist das Ergebnis -4.

</details>

---

## Frage 14 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(583 // 10 % 10)
```

- [ ] 58
- [ ] 3
- [ ] 0
- [ ] 8

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- 8

> [!TIP]
> **Erklärung:** Die Operatoren // und % werden hier von links nach rechts ausgewertet: 583 // 10 ergibt 58, und 58 % 10 ergibt 8.

</details>

---

## Frage 15 · Einfachauswahl

**Welche Ausgabe erzeugt dieser Code?**

```python
print(2 ** 3 * 2 + 1)
```

- [ ] 17
- [ ] 13
- [ ] 65
- [ ] 16

<details>
<summary><strong>Richtige Antwort:</strong></summary>

- 17

> [!TIP]
> **Erklärung:** Potenzieren geht vor Multiplikation, diese vor Addition: 2 ** 3 = 8, dann 8 * 2 = 16 und 16 + 1 = 17.

</details>
