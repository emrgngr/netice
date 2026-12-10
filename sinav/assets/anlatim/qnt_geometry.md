:::bilgi What you will learn
- Which exam tests geometry: the GRE does, the GMAT Focus Edition Quantitative Reasoning section does not
- Lines and angles, including parallel lines cut by a transversal
- Triangles: angle sums, exterior angles, the triangle inequality, side–angle relationships and area
- Right triangles, Pythagorean triples and the two special triangles
- Polygons, quadrilaterals and similar figures
- Circles: circumference, area, arcs, sectors, inscribed angles and tangents
- Coordinate geometry: slope, equations of lines, distance and midpoint
- Three-dimensional figures: boxes, cubes and cylinders
- How to handle figures that are not drawn to scale, and a complete Quantitative Comparison strategy
:::

## 1. Geometry on the GRE, and why GMAT candidates can skim

Geometry is one of the four content areas of the GRE Quantitative Reasoning measure. ETS lists parallel and perpendicular lines, circles, triangles (including isosceles, equilateral and 30°-60°-90° triangles), quadrilaterals, other polygons, congruent and similar figures, three-dimensional figures, area, perimeter, volume, the Pythagorean theorem and angle measure in degrees. ETS also states that the ability to construct proofs is not tested. In other words, the GRE tests whether you can *use* geometric facts quickly, not whether you can prove them.

The GMAT Focus Edition is different. Its Quantitative Reasoning section consists of Problem Solving questions on arithmetic and algebra, and geometry is not part of it. If you are preparing only for the GMAT Focus Edition, you can skip most of this chapter; the exception is coordinate geometry (slopes, lines, intercepts), which appears as part of algebra on many tests, and the Quantitative Comparison strategy in section 9 is GRE-only as well.

ETS also publishes conventions about figures. Geometric figures are *not necessarily drawn to scale*, so you should not estimate lengths or angles from their appearance. You may, however, assume that lines shown as straight are straight, that points on a line are in the order shown, and that objects keep the relative positions shown. Coordinate systems and data graphs, by contrast, are drawn to scale. In this app, figures are described in words, which forces you to rely on the stated information, exactly as the GRE intends.

Exam tip: Treat every geometry figure as a rough sketch. Your answer must follow from the given facts, not from what the picture seems to show.

## 2. Lines and angles

- A straight angle measures 180°; angles that form a straight line are **supplementary** (sum 180°).
- Angles that make a right angle are **complementary** (sum 90°).
- Angles around a point sum to 360°.
- **Vertical angles** (opposite angles formed by two intersecting lines) are equal.

When two **parallel lines** are cut by a transversal, eight angles are formed, but they come in only two sizes. Corresponding angles are equal; alternate interior angles are equal; alternate exterior angles are equal; same-side (consecutive) interior angles are supplementary. Any "big" angle plus any "small" angle equals 180°.

Perpendicular lines meet at 90°. In the coordinate plane, parallel lines have equal slopes and perpendicular lines have slopes whose product is −1.

:::ornek Example 1 — Parallel lines
Two parallel lines are cut by a transversal. Two same-side interior angles measure (2x + 15)° and (4x − 15)°. What is the value of x?
A) 15
B) 25
C) 30
D) 35
E) 45
---
Same-side interior angles are supplementary: (2x + 15) + (4x − 15) = 180, so 6x = 180 and x = 30. The angles are 75° and 105°. Setting the angles equal (2x + 15 = 4x − 15) gives x = 15, which would be correct only for alternate interior angles. **Answer: C.**
:::

Exam tip: With parallel lines, identify which angles are "big" and which are "small". Equal sizes are equal; a big and a small one add up to 180°.

## 3. Triangles

### Angles

The interior angles of a triangle sum to 180°. An **exterior angle** equals the sum of the two remote (non-adjacent) interior angles. In an isosceles triangle, the angles opposite the equal sides are equal; in an equilateral triangle, all angles are 60°.

### Sides

- **Triangle inequality:** each side is less than the sum of the other two and greater than their difference. With sides 5 and 12, the third side x satisfies 7 < x < 17.
- **Side–angle relationship:** the longest side is opposite the largest angle and the shortest side is opposite the smallest angle. Equal angles face equal sides.

### Area

Area = (1/2) × base × height, where the height is perpendicular to the base (it may fall outside an obtuse triangle). In a right triangle, the legs serve as base and height. An equilateral triangle with side s has height (√3/2)s and area (√3/4)s².

### Congruence and similarity

Congruent triangles have equal corresponding sides and angles. Similar triangles have equal angles and proportional sides; two pairs of equal angles are enough to prove similarity. If the sides are in the ratio k, the perimeters are also in the ratio k, the areas in the ratio k², and (for solids) the volumes in the ratio k³. A segment drawn parallel to one side of a triangle cuts off a smaller triangle similar to the original.

:::ornek Example 2 — Exterior angle
An exterior angle of a triangle measures 130°. One of the two remote interior angles measures 55°. What is the measure of the other remote interior angle?
A) 50°
B) 55°
C) 75°
D) 105°
E) 125°
---
The exterior angle equals the sum of the two remote interior angles: 130 = 55 + x, so x = 75°. Choice A (50°) is the interior angle adjacent to the exterior angle (180 − 130), which is not a remote angle. **Answer: C.**
:::

:::ornek Example 3 — Quantitative Comparison with the triangle inequality
Two sides of a triangle have lengths 3 and 7.
Quantity A: the length of the third side
Quantity B: 4
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Quantity A is equal to 10.
---
By the triangle inequality, 7 − 3 < third side < 7 + 3, that is 4 < x < 10. The third side is always strictly greater than 4, so Quantity A is greater, even though its exact value is unknown. It can never equal 10, so E is false. Notice that "unknown value" does not automatically mean "cannot be determined". **Answer: A.**
:::

:::ornek Example 4 — Similar triangles
In triangle ABC, point D lies on side AB and point E lies on side AC so that DE is parallel to BC. If AD = 4, DB = 6 and DE = 5, what is the length of BC?
A) 7.5
B) 10
C) 11
D) 12.5
E) 15
---
DE ∥ BC, so triangle ADE is similar to triangle ABC. The ratio of corresponding sides is AD/AB = 4/(4 + 6) = 4/10. Therefore DE/BC = 4/10, and BC = 5 × 10/4 = 12.5. Choice A uses DB instead of AB in the ratio (5 × 6/4). **Answer: D.**
:::

Exam tip: Whenever a segment inside a triangle is parallel to a side, look for similar triangles and write the ratio using whole sides from the shared vertex.

## 4. Right triangles and special triangles

The **Pythagorean theorem**: in a right triangle with legs a and b and hypotenuse c, a² + b² = c². The converse also holds: if a² + b² = c², the angle opposite c is a right angle. Useful consequences: if a² + b² > c² the largest angle is acute, and if a² + b² < c² it is obtuse.

Memorise the common **Pythagorean triples**: 3-4-5, 5-12-13, 7-24-25, 8-15-17, and their multiples (6-8-10, 9-12-15, 10-24-26).

The two **special right triangles**:

| Triangle | Side ratio | Typical source |
|---|---|---|
| 45°-45°-90° | 1 : 1 : √2 | half of a square (cut along a diagonal) |
| 30°-60°-90° | 1 : √3 : 2 | half of an equilateral triangle |

A square with side s has diagonal s√2, so a square with diagonal d has area d²/2. An equilateral triangle with side s splits into two 30°-60°-90° triangles with short leg s/2 and height (s/2)√3.

:::ornek Example 5 — A ladder and a triple
A 13-foot ladder leans against a vertical wall. The foot of the ladder is 5 feet from the base of the wall on level ground. How high up the wall does the ladder reach?
A) 8 feet
B) 10 feet
C) 12 feet
D) 14 feet
E) 18 feet
---
The ladder is the hypotenuse: h² + 5² = 13², so h² = 169 − 25 = 144 and h = 12. Recognising the 5-12-13 triple gives the answer instantly. Choice A subtracts lengths (13 − 5), and choice E adds them. **Answer: C.**
:::

:::ornek Example 6 — A 30°-60°-90° triangle inside a rectangle
The diagonal of a rectangle is 12 and makes a 30° angle with the longer side. What is the area of the rectangle?
A) 18√3
B) 36
C) 36√3
D) 72
E) 72√3
---
The diagonal splits the rectangle into two 30°-60°-90° triangles with hypotenuse 12. The side opposite the 30° angle (the shorter side of the rectangle) is 6, and the side opposite the 60° angle (the longer side) is 6√3. Area = 6 × 6√3 = 36√3. Choice A is the area of one of the two triangles. **Answer: C.**
:::

:::dikkat Common trap: assuming a right angle
A triangle looks like a right triangle in a sketch, so the test-taker applies the Pythagorean theorem. Unless the question states a right angle, gives a 90° mark, or provides side lengths that satisfy a² + b² = c², you may not assume it. With two sides 6 and 8 and no angle information, the third side can be any length between 2 and 14, not necessarily 10.
:::

Exam tip: When you see √2 or √3 in the answer choices, look for a 45°-45°-90° or 30°-60°-90° triangle hidden in the figure.

## 5. Polygons and quadrilaterals

The sum of the interior angles of an n-sided polygon is (n − 2) × 180°. The exterior angles of any convex polygon (one at each vertex) sum to 360°, so each exterior angle of a regular n-gon is 360°/n. A regular hexagon has interior angles of 120° and can be split into six equilateral triangles.

| Quadrilateral | Key facts | Area |
|---|---|---|
| Rectangle | opposite sides equal, 4 right angles, equal diagonals | lw |
| Square | all sides equal, diagonals equal and perpendicular | s² or d²/2 |
| Parallelogram | opposite sides parallel and equal, opposite angles equal | bh |
| Rhombus | all sides equal, diagonals perpendicular bisectors | d₁d₂/2 |
| Trapezoid | exactly one pair of parallel sides | (b₁ + b₂)h/2 |

Among rectangles with a fixed perimeter, the square has the largest area; this fact often decides comparison questions.

:::ornek Example 7 — Exterior angles of a regular polygon
Each exterior angle of a regular polygon measures 24°. How many sides does the polygon have?
A) 12
B) 14
C) 15
D) 18
E) 24
---
The exterior angles of a convex polygon sum to 360°, so n = 360 ÷ 24 = 15. Check: each interior angle is 156°, and (15 − 2) × 180 = 2340 = 15 × 156. **Answer: C.**
:::

Exam tip: For regular polygons, the exterior angle (360°/n) is usually the fastest route to the number of sides or the interior angle.

## 6. Circles

- Circumference C = 2πr = πd; area A = πr².
- An **arc** is a fraction of the circumference: arc length = (θ/360°) × 2πr, where θ is the central angle.
- A **sector** is a fraction of the area: sector area = (θ/360°) × πr².
- An **inscribed angle** (vertex on the circle) is half the central angle that intercepts the same arc. Consequently, an angle inscribed in a semicircle is a right angle, and inscribed angles intercepting the same arc are equal.
- A **tangent** line touches the circle at one point and is perpendicular to the radius drawn to that point.
- All radii of a circle are equal, so a triangle formed by two radii and a chord is isosceles.

In the coordinate plane, the circle with centre (h, k) and radius r has equation (x − h)² + (y − k)² = r².

:::ornek Example 8 — Sector area
A circle has radius 6. What is the area of a sector with a central angle of 120°?
A) 4π
B) 6π
C) 12π
D) 24π
E) 36π
---
The sector is 120/360 = 1/3 of the circle. The circle's area is 36π, so the sector's area is 12π. Choice A (4π) is the arc length, (1/3) × 12π; choice E is the whole circle. **Answer: C.**
:::

:::ornek Example 9 — Triangle in a semicircle
Triangle PQR is inscribed in a circle, and side PR is a diameter of length 10. If PQ = 6, what is the area of triangle PQR?
A) 24
B) 30
C) 40
D) 48
E) 60
---
An angle inscribed in a semicircle is a right angle, so angle Q = 90° and PR is the hypotenuse. QR = √(10² − 6²) = √64 = 8 (a 6-8-10 triangle). The legs are the base and height: area = (1/2) × 6 × 8 = 24. Choice D forgets the 1/2. **Answer: A.**
:::

:::ornek Example 10 — Points on a circle
The point (5, 12) lies on a circle centred at the origin. Which of the following points also lies on this circle?
A) (13, 13)
B) (−12, 5)
C) (10, 3)
D) (0, 12)
E) (5, −13)
---
The radius is √(5² + 12²) = √169 = 13, so a point (x, y) is on the circle exactly when x² + y² = 169. For (−12, 5): 144 + 25 = 169. The others give 338, 109, 144 and 194. **Answer: B.**
:::

Exam tip: When a diameter is a side of an inscribed triangle, write "90°" at the opposite vertex immediately.

## 7. Coordinate geometry

- **Slope:** m = (y₂ − y₁)/(x₂ − x₁). Positive slopes rise to the right; negative slopes fall; horizontal lines have slope 0; vertical lines have undefined slope.
- **Equation of a line:** y = mx + b (b is the y-intercept), or point-slope form y − y₁ = m(x − x₁). To find the x-intercept, set y = 0.
- **Parallel and perpendicular:** equal slopes; slopes with product −1 (negative reciprocals).
- **Distance:** √[(x₂ − x₁)² + (y₂ − y₁)²], which is just the Pythagorean theorem.
- **Midpoint:** ((x₁ + x₂)/2, (y₁ + y₂)/2).
- **Area of a triangle in the plane:** if one side lies on an axis or is horizontal or vertical, use it as the base and read the height directly.

:::ornek Example 11 — Equation of a line
A line passes through the points (−2, 5) and (4, −7). What is its y-intercept?
A) −2
B) −1
C) 1
D) 3
E) 5
---
Slope = (−7 − 5)/(4 − (−2)) = −12/6 = −2. Using the point (−2, 5): 5 = −2(−2) + b, so 5 = 4 + b and b = 1. Choice A is the slope, not the intercept. **Answer: C.**
:::

Exam tip: Coordinate questions are the one place where GRE figures are drawn to scale; a quick sketch on scratch paper can eliminate choices with the wrong sign.

## 8. Three-dimensional figures

| Solid | Volume | Surface area |
|---|---|---|
| Rectangular box l × w × h | lwh | 2(lw + lh + wh) |
| Cube with edge s | s³ | 6s² |
| Right circular cylinder | πr²h | 2πr² + 2πrh |

The longest segment inside a box is its space diagonal, √(l² + w² + h²); for a cube it is s√3. When a dimension is scaled, track how each formula responds: doubling the radius of a cylinder multiplies its volume by 4, while halving the height divides it by 2.

:::ornek Example 12 — Scaling a cylinder
The radius of a right circular cylinder is doubled and its height is halved. What happens to its volume?
A) It is halved.
B) It is unchanged.
C) It doubles.
D) It quadruples.
E) It increases by a factor of 8.
---
V = πr²h. New volume = π(2r)²(h/2) = π × 4r² × h/2 = 2πr²h, twice the original. Doubling the radius alone would quadruple the volume (choice D), but halving the height cancels half of that effect. **Answer: C.**
:::

:::dikkat Common trap: area and volume scale differently
If every length is multiplied by k, perimeters multiply by k, areas by k² and volumes by k³. A cube whose edges are doubled has 4 times the surface area and 8 times the volume. Applying the length factor to an area is one of the most frequent errors in similar-figure questions.
:::

Exam tip: For scaling questions, plug in simple numbers (r = 1, h = 2) and compute the before and after values directly.

## 9. Quantitative Comparison strategy for geometry

Quantitative Comparison questions present two quantities, and the standard answers are: Quantity A is greater, Quantity B is greater, the two quantities are equal, or the relationship cannot be determined from the information given. In this app a fifth, checkable statement is added as an extra distractor. Geometry comparisons have their own logic, because figures are not drawn to scale.

1. **List what is fixed.** Write down every given measurement and every fact that follows (angle sums, parallel-line angles, isosceles sides).
2. **Ask whether the figure is determined.** If the given facts fix the figure completely (for example, three sides of a triangle), the answer is A, B or C. If they do not, look for freedom.
3. **Draw two versions.** Try to sketch the figure in two legal ways: stretched and squashed, acute and obtuse. If the comparison changes, answer "cannot be determined".
4. **Use bounds.** The triangle inequality, the "longest side opposite largest angle" rule, and the fact that a square maximises area for a given perimeter often decide a comparison without exact values.
5. **Estimate π carefully.** π is a little more than 3.14, so 9π > 28.

:::ornek Example 13 — Diagonals of a rhombus
ABCD is a quadrilateral with AB = BC = CD = DA.
Quantity A: the length of diagonal AC
Quantity B: the length of diagonal BD
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Both diagonals must equal the side length.
---
Four equal sides make ABCD a rhombus, but not necessarily a square. If it is a square, the diagonals are equal; if it is squashed, one diagonal is longer than the other, and which one depends on the direction of the squash. Since different shapes give different answers, the relationship cannot be determined. In a square the diagonals are s√2, not s, so E is false. **Answer: D.**
:::

:::ornek Example 14 — Circle and inscribed square
A square is inscribed in a circle of radius r.
Quantity A: the area of the circle divided by the area of the square
Quantity B: 1.5
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Quantity A is exactly 2.
---
The diagonal of the inscribed square is the diameter 2r, so the square's area is (2r)²/2 = 2r². The ratio is πr²/(2r²) = π/2 ≈ 1.571. The ratio does not depend on r, and it is greater than 1.5. **Answer: A.**
:::

Exam tip: In geometry comparisons, "cannot be determined" is correct only if you can actually build two valid figures with different results. Do not choose it merely because a length is not given; bounds may still decide the comparison, as in Example 3.

## 10. Summary table

| Topic | Key fact |
|---|---|
| Angles | straight line 180°, around a point 360°, vertical angles equal |
| Parallel lines | big = big, small = small, big + small = 180° |
| Triangles | angle sum 180°; exterior angle = sum of remote interiors |
| Triangle inequality | difference < third side < sum |
| Right triangles | a² + b² = c²; triples 3-4-5, 5-12-13, 7-24-25, 8-15-17 |
| Special triangles | 1 : 1 : √2 and 1 : √3 : 2 |
| Polygons | (n − 2) × 180°; exterior angles sum to 360° |
| Circles | 2πr, πr²; arc and sector = θ/360 of the whole |
| Inscribed angle | half the arc; semicircle gives 90° |
| Coordinates | slope, distance, midpoint; perpendicular slopes product −1 |
| Solids | box lwh, cube s³, cylinder πr²h; scale by k, k², k³ |

:::akilda Key takeaways
- GRE: geometry is tested; GMAT Focus Quantitative Reasoning: it is not.
- Figures are not necessarily drawn to scale; use only stated facts.
- Look for special triangles whenever √2 or √3 appears.
- Similar figures: lengths k, areas k², volumes k³.
- A diameter as a side of an inscribed triangle gives a right angle.
- In comparisons, choose "cannot be determined" only after constructing two different valid figures.
:::

## 11. Question types and strategies

**Quantitative Comparison (GRE).** Follow the five-step process in section 9. Remember that a missing value does not automatically make the comparison indeterminate; bounds and fixed relationships often decide it.

**Multiple choice, one answer (GRE).** Redraw the figure on scratch paper, label every given value, and add facts as you deduce them (equal radii, right angles in semicircles, parallel-line angles). Many problems become a chain of small steps: angle → special triangle → side → area.

**Multiple choice, one or more answers (GRE).** Questions such as "Which of the following could be the length of the third side?" require you to test each option against a condition such as the triangle inequality. In this app they appear as Roman-numeral or single-answer items.

**Numeric Entry (GRE, adapted to five options here).** Give answers in the exact form requested (for example, a multiple of π). The on-screen calculator helps with square roots but cannot handle π symbolically, so keep π in your answer when the choices do.

**GMAT Focus Edition.** No geometry questions in Quantitative Reasoning. Use your time instead on arithmetic, algebra and word problems; coordinate-plane ideas (slope, intercepts) still help with algebraic functions.

Exam tip: Memorise the formulas in the summary table; the GRE does not provide a formula sheet, so every second spent reconstructing a formula is a second lost.

:::dayanak Sources and references
- ETS, GRE General Test: Quantitative Reasoning content description and the conventions for figures (official GRE website), consulted for the geometry topics, the statement that proofs are not tested and the rules about figures not drawn to scale.
- ETS, Math Review for the GRE General Test (official preparation material), geometry chapter.
- GMAC, GMAT Focus Edition exam overview and exam content pages (gmac.com, mba.com), consulted for the Quantitative Reasoning section, which tests arithmetic and algebra without geometry.
- All examples and questions are original and written for this app; no official test questions are reproduced. Check the current official guides for any changes.
:::
