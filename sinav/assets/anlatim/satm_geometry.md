:::bilgi What you will learn
- The role of Geometry and Trigonometry on the digital SAT and on ACT Math, and how to use the reference sheet
- Lines, angles, parallel lines cut by a transversal, and polygon angle sums
- Triangles: angle sum, the triangle inequality, congruence, similarity and the Pythagorean theorem
- Special right triangles (45°-45°-90° and 30°-60°-90°)
- Perimeter, area, surface area and volume, including scaling of similar figures
- Right-triangle trigonometry (sine, cosine, tangent) and the complementary-angle relationship
- Circles: arc length, sector area, inscribed and central angles, tangents and chords
- Radian measure, the unit circle basics, and equations of circles in the xy-plane
:::

## 1. Geometry on the SAT and ACT

According to the College Board's specifications, **Geometry and Trigonometry** makes up roughly 15 percent of digital SAT Math. The domain covers area and volume, lines and angles, triangles, right-triangle trigonometry and circles. The test provides a **reference sheet** with common formulas (areas of basic shapes, volumes of common solids, the special right triangles, and basic facts such as the number of degrees and radians in a circle). The built-in Desmos calculator is available throughout the Math section and is useful for trigonometric values and for graphing circles.

ACT Math typically contains a larger share of geometry than the SAT and may include some trigonometry beyond right triangles (for example, more unit-circle work). The skills in this explanation form the common core of both tests. Because formats change, check the current official guides for the exact formulas provided and the question counts.

Unlike Algebra, geometry questions often contain a **figure** described in words or shown as an image. Figures on the SAT are drawn to scale unless stated otherwise, but you should still reason from the given information rather than measuring by eye.

Exam tip: Even though a reference sheet is provided, memorize the formulas in this explanation. Looking them up costs time, and the hardest questions require combining two or three facts quickly.

## 2. Lines and Angles

### Basic angle facts

- Angles on a straight line sum to **180°** (supplementary angles).
- Angles around a point sum to **360°**.
- **Vertical angles** (opposite angles formed by two intersecting lines) are equal.
- Complementary angles sum to **90°**.

### Parallel lines and a transversal

When a line (transversal) crosses two parallel lines, it creates eight angles in only two different sizes: all the "acute-looking" angles are equal, all the "obtuse-looking" ones are equal, and an acute plus an obtuse angle sum to 180°.

| Angle pair | Relationship |
|---|---|
| Corresponding angles | equal |
| Alternate interior angles | equal |
| Alternate exterior angles | equal |
| Same-side (consecutive) interior angles | supplementary (sum 180°) |

:::ornek Example 1 — Angles with a transversal
Two parallel lines are cut by a transversal. Two same-side interior angles measure (2x + 15)° and (4x − 9)°. What is the value of x?
A) 12
B) 24
C) 29
D) 31
E) 73
---
Same-side interior angles are supplementary: (2x + 15) + (4x − 9) = 180, so 6x + 6 = 180, 6x = 174 and x = **29**, choice C. The angles are 73° and 107°. Choice A comes from setting the angles equal (2x + 15 = 4x − 9 gives x = 12): that relationship holds for alternate interior angles, not for same-side interior angles. Choice E is one of the angle measures, not x.
:::

### Polygons

For a polygon with n sides:

- Sum of interior angles = (n − 2) × 180°.
- Sum of exterior angles (one at each vertex) = 360°, for every polygon.
- In a **regular** polygon, each interior angle = (n − 2) × 180° / n and each exterior angle = 360° / n.

:::ornek Example 2 — Regular polygon
Each exterior angle of a regular polygon measures 24°. How many sides does the polygon have?
A) 12
B) 15
C) 18
D) 24
E) 156
---
The exterior angles of any polygon sum to 360°, so n = 360 ÷ 24 = **15**, choice B. Check: each interior angle is 180° − 24° = 156°, and (15 − 2) × 180° / 15 = 156°. Choice E is the interior angle, not the number of sides.
:::

## 3. Triangles

### Fundamental facts

- The angles of a triangle sum to **180°**.
- An **exterior angle** equals the sum of the two remote interior angles.
- **Isosceles** triangle: two equal sides and two equal base angles. **Equilateral**: all sides equal, all angles 60°.
- **Triangle inequality:** each side is shorter than the sum of the other two. If two sides are a and b, the third side c satisfies |a − b| < c < a + b.
- The largest angle is opposite the longest side.

### Congruence and similarity

Triangles are **congruent** (same shape and size) by SSS, SAS, ASA, AAS or, for right triangles, HL. They are **similar** (same shape) when two pairs of angles are equal (AA), or when sides are proportional (SSS similarity, SAS similarity).

In similar triangles, corresponding sides are proportional. A common setup is a segment parallel to one side of a triangle: it cuts off a smaller triangle similar to the whole.

:::ornek Example 3 — Similar triangles from a parallel segment
In triangle ABC, point D lies on AB and point E lies on AC so that DE is parallel to BC. If AD = 4, DB = 6 and DE = 5, what is the length of BC?
A) 7.5
B) 8
C) 10
D) 12.5
E) 15
---
Because DE ∥ BC, triangle ADE is similar to triangle ABC (they share angle A, and corresponding angles at D and B are equal). The ratio of similarity is AD/AB = 4/(4 + 6) = 4/10. So DE/BC = 4/10, giving BC = 5 × 10/4 = **12.5**, choice D. Choice A uses DB instead of AB (5 × 6/4 = 7.5), the most common error: compare the small triangle with the *whole* triangle.
:::

### The Pythagorean theorem

In a right triangle with legs a and b and hypotenuse c: **a² + b² = c²**. Memorize the common Pythagorean triples and their multiples: 3-4-5, 5-12-13, 8-15-17, 7-24-25 (and 6-8-10, 9-12-15, 10-24-26 …). Recognizing a triple saves a calculation.

:::ornek Example 4 — Ladder problem
A 13-foot ladder leans against a vertical wall. The foot of the ladder is 5 feet from the base of the wall on level ground. How high up the wall does the top of the ladder reach?
A) 8 feet
B) 12 feet
C) 13 feet
D) 18 feet
E) √194 feet
---
The ladder is the hypotenuse: h² + 5² = 13², so h² = 169 − 25 = 144 and h = **12 feet**, choice B (a 5-12-13 triple). Choice E adds the squares (169 + 25), treating the ladder as a leg. Choice A subtracts the lengths directly.
:::

## 4. Special Right Triangles

Two right triangles appear so often that their side ratios should be automatic. Both are on the SAT reference sheet.

| Triangle | Side ratio | Where it appears |
|---|---|---|
| 45°-45°-90° | x : x : x√2 | half of a square (cut along a diagonal) |
| 30°-60°-90° | x : x√3 : 2x | half of an equilateral triangle |

In the 30°-60°-90° triangle, the shortest side (opposite 30°) is half the hypotenuse, and the side opposite 60° is √3 times the shortest side. In the 45°-45°-90° triangle, the hypotenuse is √2 times a leg, so a leg is the hypotenuse divided by √2.

:::ornek Example 5 — Area of an equilateral triangle
What is the area of an equilateral triangle with side length 10?
A) 25
B) 50
C) 25√3
D) 50√3
E) 100√3
---
The altitude splits the triangle into two 30°-60°-90° triangles with hypotenuse 10 and short leg 5, so the altitude is 5√3. Area = (1/2)(base)(height) = (1/2)(10)(5√3) = **25√3**, choice C. Choice D forgets the factor 1/2; choice B uses the side length 10 as the height. General formula: an equilateral triangle with side s has area (√3/4)s².
:::

:::dikkat Common trap: which side is which in 30°-60°-90°
Students often attach √3 to the hypotenuse. The hypotenuse is always the *longest* side, 2x; the side x√3 (about 1.73x) is opposite the 60° angle and is shorter than 2x. If the hypotenuse is 14, the short leg is 7 and the long leg is 7√3 ≈ 12.1 — never 14√3, which would be longer than the hypotenuse.
:::

## 5. Area, Surface Area and Volume

### Area formulas

| Shape | Area |
|---|---|
| Rectangle | length × width |
| Triangle | (1/2) × base × height |
| Parallelogram | base × height |
| Trapezoid | (1/2)(b₁ + b₂) × height |
| Circle | πr² |

### Volume formulas

| Solid | Volume |
|---|---|
| Rectangular prism | length × width × height |
| Any prism or cylinder | (area of base) × height; cylinder πr²h |
| Pyramid or cone | (1/3) × (area of base) × height; cone (1/3)πr²h |
| Sphere | (4/3)πr³ |

**Surface area** is the total area of all faces. For a cube with edge s it is 6s²; for a rectangular box, 2(lw + lh + wh); for a cylinder, 2πr² + 2πrh.

:::ornek Example 6 — Pouring between containers
A cylindrical glass with an inner radius of 4 cm is filled with water to a height of 10 cm. All the water is poured into an empty rectangular container whose base measures 10 cm by 8 cm. To the nearest tenth of a centimeter, how deep is the water in the container?
A) 2.0
B) 5.0
C) 6.3
D) 12.6
E) 20.0
---
Volume of water = πr²h = π(16)(10) = 160π ≈ 502.7 cm³. In the container, volume = 80 × depth, so depth = 160π/80 = 2π ≈ **6.3** cm, choice C. Choice D (4π ≈ 12.6) doubles the correct value, and choice A (2.0) forgets π.
:::

### Scaling similar figures

If every length of a figure is multiplied by k, then perimeters are multiplied by k, **areas by k²**, and **volumes by k³**. This principle answers many questions instantly.

:::ornek Example 7 — Scaling a solid
Every dimension of a rectangular box is increased by 50%. By what factor does the volume increase?
A) 1.5
B) 2.25
C) 3
D) 3.375
E) 4.5
---
The scale factor for lengths is k = 1.5, so the volume is multiplied by k³ = 1.5³ = **3.375**, choice D. Choice B (1.5² = 2.25) is the factor for areas, such as the surface area. Choice A treats volume like length.
:::

Exam tip: When a question changes the dimensions of a figure, avoid computing the whole volume twice. Write the scale factor and apply k² or k³.

## 6. Right-Triangle Trigonometry

For an acute angle A in a right triangle:

- **sin A = opposite / hypotenuse**
- **cos A = adjacent / hypotenuse**
- **tan A = opposite / adjacent**

The mnemonic **SOH-CAH-TOA** helps. These ratios depend only on the angle, not on the size of the triangle; this is why similar right triangles have equal trig ratios.

### Complementary angles

The two acute angles of a right triangle are complementary (A + B = 90°). The side opposite A is adjacent to B, so:

**sin A = cos B = cos(90° − A)** and **cos A = sin(90° − A)**.

The SAT tests this relationship frequently, sometimes with algebraic expressions as the angles.

:::ornek Example 8 — Finding a side with trigonometry
In right triangle PQR, angle R is the right angle, angle P measures 35°, and the hypotenuse PQ has length 20. Which expression gives the length of QR?
A) 20 sin 35°
B) 20 cos 35°
C) 20 tan 35°
D) sin 35° / 20
E) 20 / sin 35°
---
QR is the side opposite angle P (it does not touch P), and PQ is the hypotenuse. So sin 35° = QR/20, which gives QR = **20 sin 35°** ≈ 11.5, choice A. Choice B would give PR, the side adjacent to P. Choice E rearranges the equation incorrectly.
:::

:::ornek Example 9 — Complementary angles with algebra
In a right triangle, the two acute angles measure (2x + 10)° and (3x − 5)°, and sin((2x + 10)°) = cos((3x − 5)°). What is the value of x?
A) 13
B) 15
C) 17
D) 19
E) 44
---
If sin A = cos B for acute angles, then A + B = 90°. So (2x + 10) + (3x − 5) = 90, which gives 5x + 5 = 90 and x = **17**, choice C. The angles are 44° and 46°. Choice E is one of the angles, not x. Setting the angles equal (2x + 10 = 3x − 5, x = 15) is the trap in choice B.
:::

:::dikkat Common trap: adjacent versus opposite
"Opposite" and "adjacent" are always relative to a specific angle. The side adjacent to angle A is opposite angle B. Before writing a ratio, mark the angle you are using and label the three sides from its point of view. Also make sure the calculator is in degree mode when the angle is given in degrees (Desmos lets you choose).
:::

## 7. Circles

### Basic measures

For a circle of radius r: circumference = 2πr = πd, and area = πr². A central angle of θ degrees cuts off a fraction θ/360 of the whole circle, so:

- **Arc length** = (θ/360) × 2πr
- **Sector area** = (θ/360) × πr²

### Angles, chords and tangents

- An **inscribed angle** (vertex on the circle) is **half** the central angle that intercepts the same arc.
- An inscribed angle that intercepts a diameter (a semicircle) is a **right angle**.
- A **tangent** line is perpendicular to the radius at the point of tangency.
- The perpendicular from the center to a chord **bisects** the chord.

:::ornek Example 10 — Tangent length
Line PT is tangent to a circle with center O at point T. The radius of the circle is 6, and the distance from P to O is 10. What is the length of PT?
A) 4
B) 6
C) 8
D) √136
E) 16
---
A tangent is perpendicular to the radius at the point of tangency, so triangle OTP has a right angle at T, with hypotenuse OP = 10 and leg OT = 6. Then PT = √(10² − 6²) = √64 = **8**, choice C (a 6-8-10 triangle). Choice D adds the squares, and choice A simply subtracts the lengths.
:::

## 8. Radians and the Unit Circle

A **radian** is the angle that cuts off an arc equal in length to the radius. A full circle is 2π radians, so **π radians = 180°**.

- Degrees to radians: multiply by π/180. Example: 135° = 135π/180 = 3π/4.
- Radians to degrees: multiply by 180/π. Example: 7π/6 = 7 × 180/6 = 210°.

With radians, arc length and sector area become very simple: **s = rθ** and **sector area = (1/2)r²θ**, where θ is in radians.

:::ornek Example 11 — Sector in radians
A sector of a circle with radius 12 has a central angle of π/3 radians. What is the area of the sector?
A) 4π
B) 12π
C) 24π
D) 48π
E) 144π
---
Sector area = (1/2)r²θ = (1/2)(144)(π/3) = **24π**, choice C. Check with degrees: π/3 = 60°, which is one-sixth of the circle, and 144π/6 = 24π. Choice A is the arc length rθ = 12 × π/3 = 4π, and choice E is the whole circle's area.
:::

### The unit circle (basic ideas)

On the unit circle (radius 1, center at the origin), the point at angle θ, measured counterclockwise from the positive x-axis, has coordinates (cos θ, sin θ). Two consequences are tested on the SAT and especially on the ACT:

- Angles with the same reference angle have trig values with the same absolute value. For example, 5π/6 has reference angle π/6, so sin(5π/6) = sin(π/6) = 1/2.
- Signs depend on the quadrant: in Quadrant II, sine is positive and cosine negative; in Quadrant III both are negative; in Quadrant IV cosine is positive and sine negative.

| Angle | 30° (π/6) | 45° (π/4) | 60° (π/3) |
|---|---|---|---|
| sin | 1/2 | √2/2 | √3/2 |
| cos | √3/2 | √2/2 | 1/2 |
| tan | √3/3 | 1 | √3 |

:::ornek Example 12 — Degrees and radians
An angle measures 7π/6 radians. What is its measure in degrees?
A) 105°
B) 150°
C) 210°
D) 240°
E) 420°
---
Multiply by 180/π: (7π/6) × (180/π) = 7 × 30 = **210°**, choice C. This angle lies in Quadrant III (between 180° and 270°). Choice B is 5π/6 in degrees, a different angle, and choice E doubles the result.
:::

## 9. Circles in the Coordinate Plane

A circle with center (h, k) and radius r has equation **(x − h)² + (y − k)² = r²**. Read the signs carefully: (x + 3)² means h = −3.

If the equation is given in expanded form, such as x² + y² + Dx + Ey + F = 0, **complete the square** in both x and y. Take half of each linear coefficient, square it, and add it to both sides.

Related coordinate-geometry tools: the **distance formula** √((x₂ − x₁)² + (y₂ − y₁)²), which is the Pythagorean theorem, and the **midpoint formula** ((x₁ + x₂)/2, (y₁ + y₂)/2), which locates the center when the endpoints of a diameter are known.

:::ornek Example 13 — Completing the square
The equation x² + y² + 10x − 4y + 20 = 0 represents a circle in the xy-plane. What are the center and the radius of the circle?
A) Center (5, −2), radius 3
B) Center (−5, 2), radius 3
C) Center (−5, 2), radius 9
D) Center (−10, 4), radius √20
E) Center (5, −2), radius 9
---
Group and complete the square: (x² + 10x + 25) + (y² − 4y + 4) = −20 + 25 + 4. So (x + 5)² + (y − 2)² = 9. The center is (−5, 2) and the radius is √9 = 3: **choice B**. Choice A reverses the signs of the center; choices C and E give r² instead of r; choice D uses the coefficients themselves instead of half of them.
:::

## 10. Summary Table

| Topic | Key formula or fact | Typical trap |
|---|---|---|
| Parallel lines | alternate/corresponding equal; same-side interior sum 180° | setting supplementary angles equal |
| Polygons | interior sum (n − 2)·180°; exterior sum 360° | confusing interior and exterior |
| Triangle inequality | c lies strictly between a − b and a + b (a ≥ b) | including endpoints |
| Similar triangles | ratios of corresponding sides equal | comparing with a part, not the whole |
| Pythagorean theorem | a² + b² = c² | adding when you should subtract |
| Special triangles | x : x : x√2; x : x√3 : 2x | √3 on the hypotenuse |
| Scaling | area × k², volume × k³ | using k for area or volume |
| Trigonometry | SOH-CAH-TOA; sin A = cos(90° − A) | opposite vs adjacent |
| Circles | arc (θ/360)·2πr; sector (θ/360)·πr² | mixing arc and sector |
| Radians | π = 180°; s = rθ | wrong conversion factor |
| Circle equation | (x − h)² + (y − k)² = r² | sign of h, k; r vs r² |

:::akilda Key takeaways
- Geometry and Trigonometry is about 15% of SAT Math; a reference sheet is provided, but fluency matters.
- Parallel lines create only two angle sizes; same-side interior angles are supplementary.
- Learn the Pythagorean triples and the two special right triangles.
- Scale factors: lengths k, areas k², volumes k³.
- SOH-CAH-TOA, and sin x° = cos(90 − x)°.
- Arc length and sector area are fractions of the circumference and area.
- Complete the square to read the center and radius of a circle.
:::

## 11. Question Types and Strategies

1. **Angle chasing.** Mark every angle you can find from vertical angles, straight lines, parallel lines and triangle sums. Set up an equation when angles are given as expressions.
2. **Triangle relationships.** Look for right angles (Pythagorean theorem), special angles (30°, 45°, 60°) and parallel segments (similar triangles).
3. **Area and volume.** Identify the formula, then the needed dimensions. For composite figures, add or subtract simple shapes.
4. **Scaling.** Use k, k², k³ rather than recomputing.
5. **Trigonometry.** Label opposite, adjacent and hypotenuse relative to the given angle. Use the complementary-angle identity for "sin = cos" questions.
6. **Circle measures.** Write the fraction of the circle (θ/360 or θ/2π) first, then multiply by circumference or area.
7. **Circle theorems.** Look for radii (equal lengths, isosceles triangles), tangents (right angles) and inscribed angles (half the central angle).
8. **Circle equations.** Complete the square; check signs of the center; remember r is the square root of the right side.
9. **Radians.** Convert with π = 180°; use s = rθ.
10. **Student-produced responses (SAT).** Geometry items that require a typed answer usually have a clean number (an angle, a length, a coefficient of π). In this app they appear with five choices; compute first, then compare.

### Strategies that save time

- **Draw and label** a quick sketch for any figure described only in words.
- **Use the reference sheet** to confirm a formula you are unsure of, but do not depend on it for routine facts.
- **Check plausibility:** a leg cannot be longer than the hypotenuse; a sector area cannot exceed the circle's area; an inscribed angle is smaller than its central angle.
- **Use Desmos:** graph a circle's equation to see its center and radius, or evaluate trigonometric expressions in degree mode.
- **Keep π and radicals exact** until the end when the answer choices are given in terms of π or √.

Exam tip: Most geometry distractors come from using the wrong part of the figure (a segment instead of the whole side, the diameter instead of the radius, r² instead of r). Before selecting your answer, ask yourself which segment or quantity the question named.

:::dayanak Sources and references
This explanation was written independently for exam preparation. Content scope follows the College Board's published descriptions of the digital SAT Math section (Assessment Framework for the Digital SAT Suite, SAT Suite Math specifications: Geometry and Trigonometry domain, and the description of the SAT Math reference sheet) and ACT's published descriptions of the ACT Mathematics test (Preparing for the ACT and ACT test enhancement materials). Section lengths, timing, provided formulas and question formats may change; check the current official guides from the College Board and ACT before test day. All examples and questions are original and are not taken from official tests.
:::
