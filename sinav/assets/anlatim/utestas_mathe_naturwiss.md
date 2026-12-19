:::bilgi Das lernen Sie
- was das Fachmodul Mathematik, Informatik und Naturwissenschaften prüft und wie seine Testlets aufgebaut sind
- wie Sie Pseudocode, Schleifen und Rekursionen sicher mit einer Wertetabelle nachverfolgen
- wie Sie mit Zahlensystemen, logischen Verknüpfungen und Mengen arbeiten
- wie Sie aus Wertetabellen und Diagrammen den mathematischen Zusammenhang ablesen
- welche Formeln aus Physik, Chemie und Biologie im Test immer wieder angewendet werden
- wie Sie typische Fehler (Kehrwert, Zehnerpotenz, Faktor ½, Korrelation statt Kausalität) vermeiden
:::

## 1. Das Fachmodul im Überblick

Nach dem Kernmodul bearbeiten Sie im TestAS ein **Fachmodul**, das zu Ihrem Studienwunsch passt. Das Modul **Mathematik, Informatik und Naturwissenschaften** richtet sich an Bewerberinnen und Bewerber für Fächer wie Mathematik, Informatik, Physik, Chemie, Geowissenschaften oder verwandte Studiengänge. Nach der Beschreibung der g.a.s.t. prüft es vor allem zwei Fähigkeiten, die im papierbasierten Test als eigene Aufgabengruppen geführt wurden: **formale Darstellungen verstehen** und **naturwissenschaftliche Zusammenhänge analysieren**.

Im digitalen TestAS ist das Fachmodul in **Testlets** gegliedert: Zu einem kurzen Informationstext oder einer Darstellung (Formel, Tabelle, Diagramm, Programmausschnitt) gehören mehrere Fragen mit jeweils genau einer richtigen Antwort. Die genaue Zahl der Testlets und die Bearbeitungszeit entnehmen Sie bitte den aktuellen offiziellen Informationen; die vorhandenen Angaben haben sich in den letzten Jahren verändert.

Drei Grundsätze gelten für das ganze Modul:

1. **Das Material ist die Quelle.** Formeln und Definitionen stehen im Text. Wenn der Text ein vereinfachtes Modell vorgibt (z. B. ohne Luftwiderstand), rechnen Sie mit diesem Modell.
2. **Schulwissen reicht.** Erwartet wird sicherer Umgang mit Proportionen, Potenzen, Prozenten, Einheiten und einfachen Formeln, kein Hochschulwissen.
3. **Verstehen schlägt Auswendiglernen.** Viele Fragen sind Transferfragen: Was passiert, wenn eine Größe verdoppelt wird? Welche Aussage folgt aus der Tabelle?

| Bereich | typische Materialien |
|---|---|
| Informatik | Pseudocode, Flussdiagramme, Zahlensysteme, Wahrheitstabellen |
| Mathematik | Wertetabellen, Funktionsgraphen, Mengen, Kombinatorik |
| Physik | Bewegungsdiagramme, Energie, Druck, Wellen, Elektrizität |
| Chemie | Reaktionsgleichungen, Stoffmengen, Konzentrationen, pH |
| Biologie | Vererbung, Wachstum, Messreihen aus Experimenten |

Prüfungstipp: Lesen Sie bei jedem Testlet zuerst die Fragen und dann gezielt das Material – so wissen Sie, welche Formel oder welcher Tabellenwert wirklich gebraucht wird.

## 2. Formale Darstellungen I: Algorithmen und Pseudocode

Pseudocode ist eine vereinfachte, sprachunabhängige Schreibweise für Programme. Sie müssen keine Programmiersprache kennen; die Bedeutung der Befehle wird im Material erklärt. Die wichtigsten Bausteine:

- **Zuweisung:** x ← x + 1 bedeutet: Berechne rechts mit dem alten Wert, speichere das Ergebnis in x. Der alte Wert ist danach verloren.
- **Bedingung:** wenn … dann … sonst …
- **Zählschleife:** für i von 1 bis n: … (genau n Durchläufe)
- **Bedingte Schleife:** solange Bedingung: … (die Bedingung wird *vor* jedem Durchlauf geprüft)
- **Felder/Listen:** L[i] ist das i-te Element; ob die Zählung bei 0 oder 1 beginnt, steht im Material.
- **Funktionen und Rekursion:** Eine Funktion ruft sich selbst mit kleinerem Argument auf, bis ein Startwert erreicht ist.

### Die Wertetabelle

Das zuverlässigste Werkzeug ist eine **Wertetabelle**: eine Spalte pro Variable, eine Zeile pro Schritt. Nur so vermeidet man den typischen Fehler, eine Variable mit einem schon überschriebenen Wert weiterzurechnen.

:::ornek Beispiel 1 — Bedingte Schleife nachverfolgen
Pseudocode: x ← 2; y ← 0; solange x < 40: y ← y + x; x ← x · 2; gib y aus. Welcher Wert wird ausgegeben?
A) 30
B) 62
C) 64
D) 126
E) 32
---
Richtig ist **B (62)**. Wertetabelle: Start x = 2, y = 0. Durchlauf 1: y = 2, x = 4. Durchlauf 2: y = 6, x = 8. Durchlauf 3: y = 14, x = 16. Durchlauf 4: y = 30, x = 32. Da 32 < 40, folgt Durchlauf 5: y = 62, x = 64. Jetzt ist die Bedingung verletzt, die Schleife endet. 30 vergisst den letzten Durchlauf (typischer Fehler an der Grenze), 64 gibt x statt y aus, 126 rechnet einen Durchlauf zu viel.
:::

### Was berechnet ein Algorithmus?

Neben „Welcher Wert wird ausgegeben?“ fragt der Test gern nach der **Bedeutung** eines Algorithmus: Maximum, Summe, Anzahl, Durchschnitt, Suche, Sortierung. Testen Sie den Algorithmus mit einer kleinen, selbst gewählten Liste und vergleichen Sie das Ergebnis mit den Optionen.

:::ornek Beispiel 2 — Bedeutung erkennen
Ein Algorithmus erhält eine Liste L ganzer Zahlen: z ← 0; für jedes Element e in L: wenn e mod 2 = 0, dann z ← z + 1; gib z aus. (e mod 2 ist der Rest bei Division durch 2.) Was gibt der Algorithmus aus?
A) die Summe der geraden Zahlen in L
B) die Anzahl der ungeraden Zahlen in L
C) die Anzahl der geraden Zahlen in L
D) die Hälfte der Listenlänge
E) die größte gerade Zahl in L
---
Richtig ist **C**. Die Bedingung e mod 2 = 0 trifft genau auf gerade Zahlen zu, und z wird dann um 1 erhöht – also gezählt, nicht summiert. Test mit L = (3, 4, 8, 5): z = 2, und tatsächlich enthält L zwei gerade Zahlen. Für eine Summe müsste z ← z + e stehen, für ungerade Zahlen e mod 2 = 1. Die Hälfte der Listenlänge stimmt nur zufällig bei bestimmten Listen.
:::

### Rekursion

Bei rekursiven Definitionen wie f(n) = f(n − 1) + 3 · n mit f(1) = 3 rechnet man vom Startwert nach oben: f(2) = 3 + 6 = 9, f(3) = 9 + 9 = 18, f(4) = 18 + 12 = 30. Wer von oben nach unten rechnet, muss viele Zwischenergebnisse im Kopf halten und verliert leicht den Überblick.

:::dikkat Achtung: Grenzen von Schleifen
„für i von 1 bis 5“ hat fünf Durchläufe, „für i von 0 bis 5“ sechs. Bei „solange x < 40“ läuft die Schleife auch noch mit x = 32, bei „solange x < 32“ nicht mehr. Fehler um eins an der Schleifengrenze sind die häufigste Fehlerquelle bei Pseudocode. Schreiben Sie bei jedem Durchlauf die Bedingung mit ihrem aktuellen Wahrheitswert in die Wertetabelle.
:::

Prüfungstipp: Wählen Sie bei „Was berechnet der Algorithmus?“ ein kleines Testbeispiel mit unterschiedlichen Werten (gerade, ungerade, groß, klein) – so lassen sich mehrere Optionen auf einmal ausschließen.

## 3. Formale Darstellungen II: Zahlensysteme, Logik und Mengen

### Zahlensysteme

Im **Dualsystem** (Basis 2) haben die Stellen von rechts die Werte 1, 2, 4, 8, 16, 32, 64, 128. Im **Hexadezimalsystem** (Basis 16) stehen die Ziffern A bis F für 10 bis 15, und die Stellen haben die Werte 1, 16, 256. Eine Hexadezimalziffer entspricht genau vier Bit, deshalb ist 1111 im Dualsystem F im Hexadezimalsystem.

| Dezimal | Dual | Hexadezimal |
|---|---|---|
| 5 | 101 | 5 |
| 10 | 1010 | A |
| 15 | 1111 | F |
| 16 | 10000 | 10 |
| 100 | 1100100 | 64 |
| 255 | 11111111 | FF |

Mit **n Bit** lassen sich **2^n** verschiedene Zustände darstellen; die größte darstellbare natürliche Zahl ist 2^n − 1.

:::ornek Beispiel 3 — Rechnen im Dualsystem
Wie lautet die Summe der Dualzahlen 1011 und 0110 im Dualsystem?
A) 1111
B) 10101
C) 10001
D) 11001
E) 10011
---
Richtig ist **C**. Kontrolle über das Dezimalsystem: 1011 = 11 und 0110 = 6, Summe 17 = 16 + 1 = 10001. Schriftlich addiert man von rechts mit Überträgen: 1 + 0 = 1; 1 + 1 = 10 (0, Übertrag 1); 0 + 1 + 1 = 10 (0, Übertrag 1); 1 + 0 + 1 = 10 (0, Übertrag 1); der letzte Übertrag ergibt die führende 1. 1111 (= 15) entsteht, wenn man Überträge vergisst. Die Umrechnung ins Dezimalsystem ist die schnellste Probe.
:::

### Logik

Logische Verknüpfungen werden über **Wahrheitstabellen** definiert:

| Verknüpfung | ist 1 genau dann, wenn … |
|---|---|
| A UND B | beide 1 sind |
| A ODER B | mindestens einer 1 ist |
| NICHT A | A = 0 ist |
| A XOR B | genau einer 1 ist |
| A NAND B | nicht beide 1 sind |

Eine Tabelle mit k Eingängen hat 2^k Zeilen. Bei Schaltungen mit mehreren Gattern berechnet man zuerst die inneren Ausdrücke (Klammern), dann die äußeren.

:::ornek Beispiel 4 — Wahrheitstabelle auswerten
Für ein Gatter gilt Y = NICHT (A UND B). Für wie viele der vier möglichen Kombinationen von A und B ist Y = 1?
A) 1
B) 2
C) 4
D) 0
E) 3
---
Richtig ist **E (3)**. A UND B ist nur bei A = B = 1 wahr. Die Verneinung ist daher in den drei anderen Fällen 1. Die Option 1 verwechselt NAND mit UND. Wer zusätzlich die Regel von De Morgan kennt, sieht: NICHT (A UND B) = (NICHT A) ODER (NICHT B) – mindestens ein Eingang muss 0 sein.
:::

Für Aussagen gilt: „Wenn p, dann q“ ist gleichwertig zur **Kontraposition** „Wenn nicht q, dann nicht p“. Nicht gleichwertig sind die Umkehrung („Wenn q, dann p“) und die Verneinung der Bedingung („Wenn nicht p, dann nicht q“). Diese Unterscheidung kommt sowohl in Informatik- als auch in Textaufgaben vor.

### Mengen und Kombinatorik

Für zwei Mengen gilt das **Prinzip von Einschluss und Ausschluss**: |A ∪ B| = |A| + |B| − |A ∩ B|. Wer die Schnittmenge nicht abzieht, zählt Elemente doppelt.

:::ornek Beispiel 5 — Mengen-Diagramm
Von 40 Studierenden belegen 22 ein Physik-Praktikum und 18 ein Chemie-Praktikum; 7 belegen beide. Wie viele belegen keines der beiden Praktika?
A) 0
B) 7
C) 11
D) 33
E) 4
---
Richtig ist **B (7)**. Mindestens ein Praktikum belegen 22 + 18 − 7 = 33 Studierende. Keines belegen also 40 − 33 = 7. Die Option 0 rechnet 22 + 18 = 40 und vergisst die doppelt gezählten 7; 33 ist die Zahl der Teilnehmenden an mindestens einem Praktikum. Ein kleines Venn-Diagramm mit den Zahlen 15, 7 und 11 macht die Lösung sichtbar.
:::

Für das **Zählen von Möglichkeiten** genügen meist zwei Regeln: Bei unabhängigen Entscheidungen multipliziert man die Anzahlen (Produktregel). Wird ohne Wiederholung ausgewählt, sinkt die Zahl der Möglichkeiten bei jedem Schritt um eins.

:::ornek Beispiel 6 — Codes zählen
Ein Zugangscode besteht aus vier Ziffern (0–9), wobei keine Ziffer doppelt vorkommen darf. Wie viele verschiedene Codes gibt es?
A) 10 000
B) 40
C) 210
D) 5040
E) 6561
---
Richtig ist **D (5040)**. Für die erste Stelle gibt es 10 Möglichkeiten, für die zweite 9, für die dritte 8, für die vierte 7: 10 · 9 · 8 · 7 = 5040. 10 000 = 10⁴ erlaubt Wiederholungen. 210 wäre die Zahl der Auswahlen ohne Beachtung der Reihenfolge (5040 : 24). 6561 = 9⁴ hat keine sinnvolle Begründung. Achten Sie im Text auf „mit/ohne Wiederholung“ und „Reihenfolge wichtig/unwichtig“.
:::

Prüfungstipp: Rechnen Sie Zahlensystem-Aufgaben immer zusätzlich im Dezimalsystem nach – diese Probe dauert Sekunden und fängt fast alle Übertragsfehler ab.

## 4. Funktionen, Tabellen und Diagramme

Viele Testlets enthalten Messwerte in einer Tabelle oder einen Graphen, der in Worten beschrieben wird. Ihre Aufgabe ist, den **Typ des Zusammenhangs** zu erkennen und daraus Werte vorherzusagen.

| Typ | Erkennungsmerkmal in der Tabelle | Beispiel |
|---|---|---|
| linear | gleiche x-Schritte → gleiche y-Differenzen | y = 3x + 2 |
| direkt proportional | linear und durch den Ursprung; y/x konstant | s = v · t |
| umgekehrt proportional | x · y konstant | p · V = konstant |
| quadratisch | zweite Differenzen konstant; x verdoppelt → y vervierfacht | s = ½ · a · t² |
| Wurzel | x vervierfacht → y verdoppelt | T ~ √L |
| exponentiell | gleiche x-Schritte → gleicher Faktor | N = N₀ · 2^t |
| umgekehrt quadratisch | x verdoppelt → y geviertelt | F ~ 1/r² |

:::ornek Beispiel 7 — Exponentielle Tabelle
Eine Messreihe zeigt: t = 0 min → 5 Einheiten; t = 2 min → 20 Einheiten; t = 4 min → 80 Einheiten. Das Wachstum ist exponentiell. Welcher Wert ist für t = 5 min zu erwarten?
A) 100
B) 160
C) 320
D) 120
E) 110
---
Richtig ist **B (160)**. In 2 Minuten vervierfacht sich der Wert, in 1 Minute verdoppelt er sich also (2 · 2 = 4). Von t = 4 bis t = 5 vergeht eine Minute: 80 · 2 = 160. Die Option 320 gehört zu t = 6. Wer linear zwischen 80 und 320 interpoliert, erhält 200 (nicht angeboten); 100 und 120 entstehen durch Addition fester Beträge. Bei exponentiellen Tabellen immer den Faktor pro Einheit bestimmen.
:::

:::ornek Beispiel 8 — Proportionalität aus einem Text
Ein Informationstext sagt: Die Anziehungskraft zwischen zwei Körpern ist umgekehrt proportional zum Quadrat ihres Abstands. Bei einem bestimmten Abstand beträgt die Kraft 36 N. Wie groß ist sie, wenn der Abstand verdreifacht wird?
A) 12 N
B) 108 N
C) 4 N
D) 324 N
E) 18 N
---
Richtig ist **C (4 N)**. Verdreifacht sich der Abstand, wird das Quadrat des Abstands 9-mal so groß, und die Kraft sinkt auf ein Neuntel: 36 N : 9 = 4 N. 12 N rechnet nur umgekehrt proportional (ohne Quadrat), 108 N und 324 N verwechseln die Richtung. Man braucht das Gravitationsgesetz nicht zu kennen – es genügt, den beschriebenen Zusammenhang korrekt zu formalisieren.
:::

### Diagramme lesen

- **Weg-Zeit-Diagramm:** Steigung = Geschwindigkeit; eine waagerechte Linie bedeutet Stillstand.
- **Geschwindigkeit-Zeit-Diagramm:** Steigung = Beschleunigung; Fläche unter der Kurve = Weg.
- **Kreisdiagramm:** Anteil = Winkel : 360°; 1 % entspricht 3,6°.
- **Logarithmische Achse:** gleiche Abstände bedeuten gleiche Faktoren; exponentielles Wachstum erscheint als Gerade.
- **Streudiagramm:** zeigt Zusammenhänge (Korrelationen), aber keine Ursachen.

:::dikkat Achtung: Korrelation ist keine Kausalität
Zeigt eine Tabelle, dass zwei Größen gemeinsam steigen oder fallen, beweist das keine Ursache-Wirkungs-Beziehung. Es kann eine dritte Größe beide beeinflussen, die Richtung kann umgekehrt sein, oder der Zusammenhang gilt nur im Durchschnitt. Bei Fragen wie „Welche Aussage ist durch die Daten gestützt?“ ist die vorsichtig formulierte Option („in den Daten besteht ein Zusammenhang“) meist die richtige.
:::

Prüfungstipp: Notieren Sie bei jeder Tabelle zuerst, was mit y passiert, wenn x verdoppelt wird – daraus ergibt sich der Typ des Zusammenhangs fast immer sofort.

## 5. Naturwissenschaftliche Zusammenhänge: Physik

Die Physikaufgaben im Fachmodul beruhen auf wenigen, sehr häufigen Formeln. Wichtiger als das Auswendiglernen ist das sichere Umstellen und das Mitführen der Einheiten.

| Größe | Formel | Einheit |
|---|---|---|
| Geschwindigkeit | v = s / t | m/s (1 m/s = 3,6 km/h) |
| Beschleunigung | a = Δv / Δt | m/s² |
| Weg (gleichmäßig beschleunigt, aus dem Stand) | s = ½ · a · t² | m |
| Dichte | ρ = m / V | g/cm³ oder kg/m³ |
| Druck | p = F / A | Pa = N/m² |
| Lageenergie | E = m · g · h | J |
| Bewegungsenergie | E = ½ · m · v² | J |
| Leistung | P = E / t | W = J/s |
| elektrische Leistung | P = U · I | W |
| Ohmsches Gesetz | U = R · I | V |
| Wellen | c = λ · f | m/s |
| Wärme | Q = m · c · ΔT | J |
| Wirkungsgrad | η = P_ab / P_zu | % |

:::ornek Beispiel 9 — Bremsvorgang im v-t-Diagramm
Ein v-t-Diagramm zeigt: Ein Auto fährt mit 30 m/s und bremst gleichmäßig, bis es nach 6 s steht. Wie lang ist der Bremsweg, und wie groß ist die Verzögerung?
A) 180 m; 5 m/s²
B) 90 m; 0,2 m/s²
C) 90 m; 5 m/s²
D) 45 m; 5 m/s²
E) 90 m; 180 m/s²
---
Richtig ist **C**. Der Bremsweg ist die Dreiecksfläche unter der Kurve: ½ · 6 s · 30 m/s = 90 m. Die Verzögerung ist 30 m/s : 6 s = 5 m/s². 180 m rechnet ein Rechteck (ohne ½), 0,2 m/s² teilt Zeit durch Geschwindigkeit, 180 m/s² multipliziert. Bei Optionen mit zwei Angaben zuerst die leichter prüfbare Größe bestimmen und so die Hälfte der Optionen streichen.
:::

:::ornek Beispiel 10 — Formel aus dem Material anwenden
Ein Text gibt an: Die Wärme, die man zum Erwärmen eines Stoffes braucht, ist Q = m · c · ΔT; für Wasser ist c = 4,2 kJ/(kg · K). Wie viel Wärme braucht man, um 2 kg Wasser von 20 °C auf 70 °C zu erwärmen?
A) 420 kJ
B) 588 kJ
C) 42 kJ
D) 168 kJ
E) 210 kJ
---
Richtig ist **A (420 kJ)**. Die Temperaturdifferenz beträgt 70 °C − 20 °C = 50 K (eine Differenz von 1 °C entspricht 1 K). Q = 2 kg · 4,2 kJ/(kg · K) · 50 K = 420 kJ. 588 kJ setzt die Endtemperatur 70 statt der Differenz ein, 168 kJ die Anfangstemperatur 20, 210 kJ vergisst die Masse von 2 kg. Mit ΔT ist immer eine Differenz gemeint.
:::

Prüfungstipp: Schreiben Sie bei jeder Physikrechnung die Einheiten mit – passt die Einheit des Ergebnisses nicht zur gesuchten Größe, haben Sie Zähler und Nenner vertauscht.

## 6. Naturwissenschaftliche Zusammenhänge: Chemie

Chemieaufgaben im Fachmodul drehen sich vor allem um **Mengenberechnungen** und um das Verständnis von Gleichungen und Skalen. Die zentrale Größe ist die **Stoffmenge n** (Einheit mol).

- **n = m / M** (Masse durch molare Masse; M wird angegeben)
- **c = n / V** (Stoffmengenkonzentration in mol/L; V in Litern)
- **Verdünnen:** Die Stoffmenge bleibt gleich, also c₁ · V₁ = c₂ · V₂.
- **Reaktionsgleichungen:** Auf beiden Seiten muss jede Atomsorte gleich oft vorkommen; die Koeffizienten geben die Stoffmengenverhältnisse an.
- **pH-Wert:** pH = −lg c(H₃O⁺). Ein pH-Unterschied von 1 bedeutet Faktor 10. Kleiner pH = sauer, 7 = neutral (bei 25 °C), größer = basisch.

### Stöchiometrie in drei Schritten

1. Gegebene Masse in Stoffmenge umrechnen (n = m / M).
2. Mit dem Verhältnis aus der Reaktionsgleichung die Stoffmenge des gesuchten Stoffes bestimmen.
3. Zurück in eine Masse umrechnen (m = n · M).

:::ornek Beispiel 11 — Stöchiometrie
Kalk zerfällt beim Erhitzen nach CaCO₃ → CaO + CO₂. Molare Massen: CaCO₃ = 100 g/mol, CO₂ = 44 g/mol. Wie viel Kohlenstoffdioxid entsteht aus 50 g CaCO₃?
A) 44 g
B) 50 g
C) 88 g
D) 22 g
E) 28 g
---
Richtig ist **D (22 g)**. 50 g CaCO₃ sind 50 : 100 = 0,5 mol. Laut Gleichung entsteht aus 1 mol CaCO₃ genau 1 mol CO₂, also 0,5 mol CO₂ = 0,5 · 44 g = 22 g. 44 g setzt 1 mol voraus, 50 g nimmt Massenerhaltung für ein einzelnes Produkt an. 28 g ist die Masse des anderen Produkts CaO (50 − 22) – eine plausible, aber falsche Option.
:::

:::ornek Beispiel 12 — pH und Verdünnung
Eine Lösung einer starken Säure hat den pH-Wert 4. Sie wird mit Wasser auf das 100-fache Volumen verdünnt. Welchen pH-Wert hat sie danach ungefähr?
A) 6
B) 2
C) 4
D) 400
E) 3
---
Richtig ist **A (6)**. Durch die Verdünnung auf das 100-fache Volumen sinkt die Oxoniumkonzentration auf ein Hundertstel, also um zwei Zehnerpotenzen. Der pH-Wert steigt dadurch um 2. Die Lösung wird weniger sauer, deshalb ist ein kleinerer pH-Wert (2) falsch. „400“ behandelt den pH-Wert linear. Hinweis: Bei sehr starker Verdünnung nähert sich der pH-Wert 7, er kann durch Verdünnen einer Säure nicht über 7 steigen.
:::

:::dikkat Achtung: Milliliter und Liter
In Konzentrationsaufgaben ist das Volumen fast immer in Millilitern angegeben, die Konzentration aber in mol pro Liter. Wer 500 mL als 500 einsetzt, erhält ein um den Faktor 1000 falsches Ergebnis. Zweite Falle beim Verdünnen: Gefragt kann das Endvolumen oder die zugegebene Wassermenge sein – lesen Sie die Frage genau.
:::

Prüfungstipp: Stöchiometrie immer über die Stoffmenge rechnen – Massen dürfen nie direkt ins Verhältnis der Koeffizienten gesetzt werden.

## 7. Naturwissenschaftliche Zusammenhänge: Biologie und Wachstum

### Vererbung

Bei einem Merkmal mit dominantem (A) und rezessivem (a) Allel gelten die Mendelschen Verhältnisse:

| Kreuzung | Genotypen der Nachkommen | Phänotyp dominant : rezessiv |
|---|---|---|
| AA × aa | alle Aa | 1 : 0 |
| Aa × Aa | AA : Aa : aa = 1 : 2 : 1 | 3 : 1 |
| Aa × aa (Rückkreuzung) | Aa : aa = 1 : 1 | 1 : 1 |
| AaBb × AaBb (unabhängig) | – | 9 : 3 : 3 : 1 |

Bei unabhängig vererbten Merkmalen multipliziert man Wahrscheinlichkeiten: P(aabb) = 1/4 · 1/4 = 1/16.

### Wachstum und Zerfall

Wächst eine Größe pro Zeitschritt um p %, multipliziert man in jedem Schritt mit (1 + p/100). Halbiert sie sich in jeder Halbwertszeit T½, bleibt nach der Zeit t der Anteil (1/2)^(t / T½). In der Natur ist unbegrenztes exponentielles Wachstum selten; Populationen erreichen oft eine **Kapazitätsgrenze** und wachsen dann **logistisch** (S-förmige Kurve).

:::ornek Beispiel 13 — Logistisches Wachstum
Ein Text beschreibt das Wachstum einer Hefepopulation in einem Gefäß: Zuerst wächst sie fast exponentiell, dann immer langsamer, bis sie eine Obergrenze K erreicht (S-förmige Kurve). Wann ist die Zunahme pro Stunde am größten?
A) ganz zu Beginn, wenn die Population sehr klein ist
B) wenn die Population die Obergrenze K erreicht hat
C) wenn die Population ungefähr die Hälfte von K erreicht hat
D) die Zunahme ist während des ganzen Versuchs gleich
E) kurz bevor die Population K überschreitet
---
Richtig ist **C**. Am Anfang ist die Wachstums*rate* pro Individuum hoch, aber es gibt wenige Individuen, daher ist die absolute Zunahme klein. Nahe K bremsen Ressourcenmangel und Abfallstoffe das Wachstum fast auf null. Am größten ist die absolute Zunahme dazwischen – im Wendepunkt der S-Kurve, bei etwa K/2. Eine konstante Zunahme wäre lineares Wachstum, und K wird im Modell nicht überschritten.
:::

:::ornek Beispiel 14 — Neue Formel aus dem Text
Ein Informationstext nennt eine Faustregel: Wächst eine Größe um p % pro Jahr, verdoppelt sie sich in ungefähr 70 : p Jahren. Eine Stadtbevölkerung wächst um 3,5 % pro Jahr. Nach wie vielen Jahren hat sie sich laut Faustregel ungefähr verdoppelt?
A) 35 Jahre
B) 245 Jahre
C) 2 Jahre
D) 20 Jahre
E) 7 Jahre
---
Richtig ist **D (20 Jahre)**. Laut Text gilt 70 : 3,5 = 20. Die Option 245 multipliziert statt zu dividieren, 2 Jahre teilt in umgekehrter Richtung. 35 Jahre halbiert 70 einfach, ohne p zu verwenden. Solche Aufgaben prüfen nicht Ihr Vorwissen, sondern ob Sie eine im Material gegebene Regel korrekt anwenden – das ist der Kern des Fachmoduls.
:::

Prüfungstipp: Bei Vererbungsaufgaben immer zuerst die Keimzellen jedes Elternteils aufschreiben und dann ein kleines Kreuzungsquadrat zeichnen; das dauert weniger als eine halbe Minute.

## 8. Überblick und Merkregeln

| Situation | Werkzeug |
|---|---|
| Pseudocode | Wertetabelle, Schleifengrenze prüfen |
| „Was berechnet …?“ | kleines Testbeispiel |
| Dual/Hex | Stellenwerte, Dezimalprobe |
| Logik | Wahrheitstabelle, Kontraposition |
| Mengen | ∣A ∪ B∣ = ∣A∣ + ∣B∣ − ∣A ∩ B∣ |
| Tabelle | Differenzen, Quotienten, Verdopplungstest |
| Diagramm | Steigung und Fläche deuten |
| Physik | Formel, Einheiten, Plausibilität |
| Chemie | über die Stoffmenge rechnen |
| Biologie | Keimzellen, Kreuzungsquadrat, Wachstumsfaktor |

:::akilda Merke
- Das Material hat Vorrang: gegebene Formeln und Modelle anwenden.
- Pseudocode immer mit Wertetabelle; Bedingung vor jedem Durchlauf prüfen.
- n Bit → 2^n Zustände; Hex-Ziffer = 4 Bit.
- Verdopplungstest: y verdoppelt → linear proportional, vervierfacht → quadratisch, Faktor √2 → Wurzel.
- Fläche unter v(t) = Weg; Steigung von s(t) = Geschwindigkeit.
- Chemie: Masse → Stoffmenge → Verhältnis → Masse; pH-Stufe = Faktor 10.
- Aa × Aa → 3 : 1; unabhängige Merkmale: Wahrscheinlichkeiten multiplizieren.
- Korrelation ist keine Kausalität.
:::

Prüfungstipp: Lernen Sie die Formeltabellen dieses Kapitels nicht nur auswendig, sondern üben Sie das Umstellen nach jeder Größe – genau das verlangen die Transferfragen.

## 9. Prüfungsvorbereitung: Fragetypen und Strategien

| Fragetyp | Beispiel | Strategie |
|---|---|---|
| Ausgabe eines Programms | „Welcher Wert wird ausgegeben?“ | Wertetabelle |
| Bedeutung eines Programms | „Was berechnet der Algorithmus?“ | Testbeispiel |
| Umrechnung | Dual, Hex, Einheiten | Stellenwerte, Faktor 3,6 |
| Tabelle fortsetzen | Wert für x = 10 | Typ des Zusammenhangs bestimmen |
| Diagramm deuten | Weg, Beschleunigung, Anteil | Steigung, Fläche, Winkel |
| Formel anwenden | neue Größe aus dem Text | Formel abschreiben, Werte einsetzen |
| Veränderung | „Was passiert, wenn … verdoppelt wird?“ | Proportionalität |
| Schlussfolgerung | „Welche Aussage ist gestützt?“ | vorsichtigste korrekte Aussage |

**Strategie 1 – Optionen als Hinweise nutzen:** Die falschen Optionen entstehen meist aus typischen Fehlern: Kehrwert, falsche Zehnerpotenz, fehlender Faktor ½, linear statt exponentiell. Wenn Ihr Ergebnis genau einem solchen Fehler entspricht, prüfen Sie Ihren Rechenweg noch einmal.

**Strategie 2 – Überschlagen:** Viele Optionen liegen um Faktoren 10 oder 100 auseinander. Ein schneller Überschlag (Größenordnung) reicht oft, um die richtige zu finden.

**Strategie 3 – Zeit pro Testlet:** Teilen Sie die Gesamtzeit grob auf die Testlets auf. Bleiben Sie nicht an einer einzigen Rechnung hängen; andere Fragen desselben Testlets können leichter sein.

**Strategie 4 – Vorbereitung:** Wiederholen Sie Schulstoff in Physik, Chemie und Biologie gezielt an den Formeln dieses Kapitels, üben Sie Pseudocode mit kurzen Programmen (z. B. aus Lehrbüchern zur Einführung in die Informatik) und lesen Sie regelmäßig Diagramme aus populärwissenschaftlichen Texten.

**Strategie 5 – Text vor Vorwissen:** Wenn der Text ein Modell vereinfacht oder eine eigene Definition einführt, gilt diese. Eine Antwort, die „in der Wirklichkeit“ stimmt, aber dem Material widerspricht, ist falsch.

Prüfungstipp: Machen Sie nach jeder Übungseinheit eine Fehlerliste mit den Kategorien „Einheiten“, „Schleifengrenze“, „Zusammenhang falsch erkannt“ und „Text nicht genau gelesen“ – so sehen Sie, wo Sie am meisten Punkte gewinnen.

:::dayanak Quellen
- g.a.s.t. (Gesellschaft für Akademische Studienvorbereitung und Testentwicklung): offizielle Beschreibung des digitalen TestAS und des Fachmoduls Mathematik, Informatik und Naturwissenschaften (Testlets; formale Darstellungen verstehen; naturwissenschaftliche Zusammenhänge analysieren)
- g.a.s.t.: Vorbereitungsmaterialien zum digitalen TestAS
- Schulstoff der Sekundarstufe II in Mathematik, Informatik, Physik, Chemie und Biologie (Formeln und Gesetze wie im Text angegeben)
- Alle Aufgaben und Beispiele sind eigens für diese App entwickelt und keine offiziellen Testaufgaben; Zahl der Testlets und Bearbeitungszeit bitte in den aktuellen offiziellen Informationen prüfen.
:::
