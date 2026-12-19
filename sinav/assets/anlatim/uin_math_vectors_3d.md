:::bilgi What you will learn
- How vector algebra and three dimensional geometry are examined in JEE Main and JEE Advanced
- Vectors in components, position vectors, the section formula and unit vectors
- The dot product: angle, perpendicularity, scalar and vector projections
- The cross product: perpendicular vectors, areas of triangles and parallelograms, Lagrange's identity
- Scalar and vector triple products: volumes, coplanarity and the expansion a × (b × c)
- Direction cosines and ratios, and the equations of a line in vector and Cartesian form
- Equations of a plane in all standard forms, angles between lines and planes
- Distances: point to plane, between parallel planes, between skew and parallel lines; foot of a perpendicular and image of a point
:::

## 1. Vectors and 3D geometry in the JEE

Vector algebra and three dimensional geometry are separate units of the NTA JEE Main syllabus, but in practice they form one block: every 3D formula is a vector formula written in coordinates. NCERT treats them in Class XII (Vector Algebra; Three Dimensional Geometry) after the Class XI chapter Introduction to Three Dimensional Geometry, which supplies coordinates, distance and the section formula. Together they usually give a steady number of questions per JEE Main shift, many of them numerical-value questions with neat integer or surd answers.

JEE Advanced goes further: vector equations such as r × b = c × b, the vector triple product, the angle between a line and a plane, families of planes and coplanarity of lines all appear, often combined in one paragraph-based problem. Some of these refinements (for example the angle between a line and a plane and the coplanarity of two lines) have been reported by several sources as reduced in the JEE Main list, so check the current official syllabus; they remain essential for JEE Advanced.

Throughout this lesson vectors are written in bold-free plain text: a = a₁i + a₂j + a₃k, with i, j, k the unit vectors along the axes.

Exam tip: In 3D questions, write every line in parametric form and every plane as n·r = d at the start; nearly every problem then reduces to one substitution or one determinant.

## 2. Vectors, components and the dot product

### Basics

The magnitude of a = a₁i + a₂j + a₃k is |a| = √(a₁² + a₂² + a₃²), and the unit vector along a is â = a/|a|. If A and B have position vectors a and b, then AB = b − a, and the point dividing AB internally in the ratio m : n has position vector (mb + na)/(m + n); for external division replace n by −n. The midpoint is (a + b)/2 and the centroid of a triangle is (a + b + c)/3. Two vectors are collinear when one is a scalar multiple of the other, i.e. when their components are proportional.

### The dot (scalar) product

a·b = |a||b| cos θ = a₁b₁ + a₂b₂ + a₃b₃, where θ in [0, π] is the angle between the vectors. Consequences:

- a·a = |a|², and a·b = 0 for non-zero vectors means a ⊥ b.
- |a + b|² = |a|² + |b|² + 2a·b and |a − b|² = |a|² + |b|² − 2a·b.
- |a + b| = |a − b| exactly when a ⊥ b (the parallelogram is a rectangle).
- The scalar projection of a on b is a·b/|b|; the vector projection is (a·b/|b|²)b.
- The component of a perpendicular to b is a − (a·b/|b|²)b.

The dot product is commutative and distributive; i·i = j·j = k·k = 1 and i·j = j·k = k·i = 0.

:::ornek Example 1 — Angle between two vectors
What is the angle between a = i + 2j + 3k and b = 3i − j + 2k?
A) π/6
B) π/4
C) π/3
D) π/2
E) 2π/3
---
a·b = 3 − 2 + 6 = 7 and |a| = |b| = √14. So cos θ = 7/14 = 1/2 and θ = π/3. **Answer: C.** Option E corresponds to cos θ = −1/2 (a sign slip in the dot product); option D would need a·b = 0.
:::

:::ornek Example 2 — Resolving a vector
What is the component of a = 2i + 3j + k perpendicular to b = i + j?
A) (5/2)(i + j)
B) −(1/2)i + (1/2)j + k
C) (1/2)i − (1/2)j + k
D) −i + j + k
E) i + 2j + k
---
The component parallel to b is (a·b/|b|²)b = (5/2)(i + j). The perpendicular component is a − (5/2)(i + j) = −(1/2)i + (1/2)j + k. Check: its dot product with b is −1/2 + 1/2 + 0 = 0. **Answer: B.** Option A is the parallel component; option C has the wrong signs and is not perpendicular to b.
:::

Exam tip: Any condition on |a ± b| becomes a condition on a·b after squaring; square first, then substitute magnitudes.

## 3. The cross product

a × b = |a||b| sin θ n̂, where n̂ is the unit vector perpendicular to both a and b chosen by the right-hand rule. In components it is the determinant with rows (i, j, k), (a₁, a₂, a₃), (b₁, b₂, b₃):

a × b = (a₂b₃ − a₃b₂)i − (a₁b₃ − a₃b₁)j + (a₁b₂ − a₂b₁)k.

Properties: b × a = −(a × b); a × a = 0; a × b = 0 for non-zero vectors means a ∥ b; i × j = k, j × k = i, k × i = j. The cross product is distributive over addition but **not** associative.

Geometric meaning: |a × b| is the area of the parallelogram with adjacent sides a and b, so the area of triangle ABC is |AB × AC|/2. If d₁ and d₂ are the diagonals of a parallelogram, its area is |d₁ × d₂|/2. Lagrange's identity |a × b|² + (a·b)² = |a|²|b|² links the two products and is useful when only magnitudes and the dot product are known. The unit vectors perpendicular to both a and b are ±(a × b)/|a × b|.

:::ornek Example 3 — Area of a triangle in space
What is the area of the triangle with vertices A(1, 0, 2), B(2, 1, 0) and C(0, 3, 1)?
A) 5√2
B) 5√2/2
C) 25
D) √50/4
E) 5/2
---
AB = (1, 1, −2) and AC = (−1, 3, −1). Then AB × AC = (1·(−1) − (−2)·3, (−2)(−1) − 1·(−1), 1·3 − 1·(−1)) = (5, 3, 4), with magnitude √50 = 5√2. The triangle's area is half: 5√2/2. **Answer: B.** Option A is the area of the parallelogram; option C forgets the square root.
:::

:::ornek Example 4 — Unit vector perpendicular to two vectors
Which is a unit vector perpendicular to both a = i + j + k and b = i − j?
A) (i + j − 2k)/√6
B) (i − j)/√2
C) (i + j + k)/√3
D) (i + j − 2k)/6
E) (2i + j + k)/√6
---
a × b = (1·0 − 1·(−1))i − (1·0 − 1·1)j + (1·(−1) − 1·1)k = i + j − 2k, with magnitude √6. So ±(i + j − 2k)/√6 are the required unit vectors. Check: (1, 1, −2)·(1, 1, 1) = 0 and (1, 1, −2)·(1, −1, 0) = 0. **Answer: A.** Options B and C are the given directions themselves; option D has length √6/6, not 1.
:::

:::dikkat Common trap
The j-component of a determinant expansion carries a minus sign: −(a₁b₃ − a₃b₁). Most wrong cross products come from forgetting it. Always check your answer by dotting it with both original vectors: both results must be zero.
:::

Exam tip: Area questions are cross-product questions; if the options contain both X and X/2, decide carefully whether the figure is a triangle or a parallelogram.

## 4. Triple products

### Scalar triple product

[a b c] = a·(b × c) equals the determinant whose rows are the components of a, b and c. Its absolute value is the volume of the parallelepiped with coterminous edges a, b, c; the tetrahedron with the same edges has one-sixth of that volume. Properties:

- Cyclic permutation does not change the value: [a b c] = [b c a] = [c a b]; swapping two vectors changes the sign.
- The value is zero when two vectors are equal or parallel, and in general **exactly when the three vectors are coplanar**.
- Four points A, B, C, D are coplanar when [AB AC AD] = 0.
- [a + b, b + c, c + a] = 2[a b c] and [a × b, b × c, c × a] = [a b c]² (JEE Advanced).

:::ornek Example 5 — Coplanarity of four points
For which k are the points A(1, 0, 1), B(2, 1, 3), C(0, 2, 1) and D(1, k, 4) coplanar?
A) 3
B) −9/2
C) 2/9
D) 9/2
E) 6
---
AB = (1, 1, 2), AC = (−1, 2, 0), AD = (0, k, 3). The determinant is 1(2·3 − 0·k) − 1((−1)·3 − 0·0) + 2((−1)k − 2·0) = 6 + 3 − 2k. Setting 9 − 2k = 0 gives k = 9/2. **Answer: D.** Option B follows from mishandling the middle cofactor's sign. Note we must use vectors between the points, not their position vectors.
:::

### Vector triple product

a × (b × c) = (a·c)b − (a·b)c and (a × b) × c = (a·c)b − (b·c)a. The result of a × (b × c) lies in the plane of b and c. Since the two expressions differ, brackets matter. A standard JEE Advanced use: from an equation of the form a × (b × c) = pb + qc with b, c non-parallel, compare coefficients to get a·c and a·b, and hence angles.

:::ornek Example 6 — Angles from a vector triple product
a, b, c are unit vectors, b and c are not parallel, and a × (b × c) = b/2. What is the angle between a and c?
A) π/6
B) π/4
C) π/3
D) π/2
E) 2π/3
---
Expand: (a·c)b − (a·b)c = (1/2)b. Since b and c are not parallel, compare coefficients: a·c = 1/2 and a·b = 0. For unit vectors a·c = cos θ, so θ = π/3; also a ⊥ b. **Answer: C.** Option D is the angle between a and b; option E uses cos θ = −1/2, mixing up the sign of the c-term.
:::

### Vector equations

An equation like r × b = c × b means (r − c) × b = 0, so r = c + tb for some scalar t; a second condition (such as r·a = 0) fixes t. Similarly r·a = p together with r × a = q can be solved by crossing with a. Such equations are typical paragraph-type items in JEE Advanced.

Exam tip: When you see three vectors and the word "coplanar", write the 3 × 3 determinant immediately; when you see "×" twice, expand with a × (b × c) = (a·c)b − (a·b)c before doing anything else.

## 5. Lines in space

### Direction cosines and direction ratios

If a line makes angles α, β, γ with the positive axes, its direction cosines are l = cos α, m = cos β, n = cos γ, and l² + m² + n² = 1. Direction ratios a, b, c are any numbers proportional to l, m, n; dividing by √(a² + b² + c²) gives the cosines. The line through (x₁, y₁, z₁) and (x₂, y₂, z₂) has direction ratios x₂ − x₁, y₂ − y₁, z₂ − z₁. The angle between two lines satisfies cos θ = |a₁a₂ + b₁b₂ + c₁c₂|/(√(a₁² + b₁² + c₁²)·√(a₂² + b₂² + c₂²)); the lines are perpendicular when a₁a₂ + b₁b₂ + c₁c₂ = 0 and parallel when the ratios are proportional.

:::ornek Example 7 — Direction cosines from two points
What are the direction cosines of the line from P(1, 2, −1) to Q(3, −1, 5)?
A) 2, −3, 6
B) 2/7, −3/7, 6/7
C) 2/√7, −3/√7, 6/√7
D) 1/7, 2/7, −1/7
E) 4/7, 1/7, 4/7
---
The direction ratios are 3 − 1, −1 − 2, 5 − (−1) = 2, −3, 6, and √(4 + 9 + 36) = 7. So the direction cosines are 2/7, −3/7, 6/7 (or all three negated for the line from Q to P). Check: (4 + 9 + 36)/49 = 1. **Answer: B.** Option A gives ratios, not cosines; option C divides by √7 instead of 7; option D uses the coordinates of P.
:::

### Equations of a line

Vector form: r = a + λb (through the point with position vector a, parallel to b). Through two points: r = a + λ(b − a). Cartesian form: (x − x₁)/a = (y − y₁)/b = (z − z₁)/c. Converting to the parametric point (x₁ + aλ, y₁ + bλ, z₁ + cλ) is the universal tool: it finds intersections with planes, feet of perpendiculars, and points at a given distance.

### Foot of the perpendicular from a point to a line

Take the general point Q(λ) of the line and require PQ·b = 0. This gives one linear equation for λ; the distance is then |PQ|.

:::ornek Example 8 — Foot of the perpendicular on a line
What is the foot of the perpendicular from P(3, 2, 5) to the line x/1 = (y − 1)/2 = (z − 2)/3?
A) (0, 1, 2)
B) (2, 5, 8)
C) (1, 3, 5)
D) (3, 7, 11)
E) (1, 2, 3)
---
A general point is Q(λ, 1 + 2λ, 2 + 3λ), so PQ = (λ − 3, 2λ − 1, 3λ − 3). Perpendicularity: (λ − 3) + 2(2λ − 1) + 3(3λ − 3) = 14λ − 14 = 0, so λ = 1 and Q = (1, 3, 5). The distance is |PQ| = |(−2, 1, 0)| = √5. **Answer: C.** Option A is the fixed point of the line (λ = 0); option E is the direction vector, not a point of the line.
:::

### Shortest distance between two lines

For skew lines r = a₁ + λb₁ and r = a₂ + μb₂ the shortest distance is

SD = |(a₂ − a₁)·(b₁ × b₂)|/|b₁ × b₂|.

If SD = 0 (equivalently [a₂ − a₁, b₁, b₂] = 0) the lines are coplanar, and non-parallel coplanar lines intersect. For parallel lines (b₁ = b₂ = b) the formula breaks down because b₁ × b₂ = 0; use d = |(a₂ − a₁) × b|/|b| instead. In Cartesian form the coplanarity condition is the determinant with rows (x₂ − x₁, y₂ − y₁, z₂ − z₁), (a₁, b₁, c₁), (a₂, b₂, c₂) equal to zero.

:::ornek Example 9 — Shortest distance in vector form
What is the shortest distance between r = (i + 2j + k) + λ(i − j + k) and r = (2i − j − k) + μ(2i + j + 2k)?
A) 3/√2
B) 9
C) 3√2
D) 1/√2
E) 0
---
b₁ × b₂ = (i − j + k) × (2i + j + 2k) = ((−1)·2 − 1·1)i − (1·2 − 1·2)j + (1·1 − (−1)·2)k = −3i + 0j + 3k, with magnitude 3√2. a₂ − a₁ = i − 3j − 2k, and the dot product with (−3, 0, 3) is −3 − 6 = −9. SD = 9/(3√2) = 3/√2. **Answer: A.** Option B forgets to divide; option E would hold only for intersecting lines.
:::

:::dikkat Common trap
The skew-line formula cannot be used for parallel lines: b₁ × b₂ = 0 gives 0/0. Check first whether the direction ratios are proportional. Conversely, before declaring that two lines intersect, check both that they are not parallel and that the triple product vanishes; parallel distinct lines are coplanar but never meet.
:::

Exam tip: For "find k so that the lines intersect", the fastest route is the coplanarity determinant, not solving three simultaneous equations in λ and μ.

## 6. Planes

### Forms of the equation

- Normal form: r·n = d, or ax + by + cz = d with normal (a, b, c). If n is a unit vector, d is the distance from the origin.
- Through a point a with normal n: (r − a)·n = 0.
- Intercept form: x/a + y/b + z/c = 1, meeting the axes at a, b and c.
- Through three non-collinear points A, B, C: normal AB × AC, or the 3 × 3 determinant condition.
- Through the line of intersection of P₁: n₁·r = d₁ and P₂: n₂·r = d₂: (n₁·r − d₁) + μ(n₂·r − d₂) = 0, with μ fixed by one more condition.
- Containing a line r = a + λb and a point c (not on it): normal b × (c − a).

The angle between two planes is the angle between their normals: cos θ = |n₁·n₂|/(|n₁||n₂|). The angle θ between a line with direction b and a plane with normal n satisfies sin θ = |b·n|/(|b||n|), because it is the complement of the angle between the line and the normal. The line is parallel to the plane when b·n = 0 and perpendicular to it when b ∥ n. The direction of the line of intersection of two planes is n₁ × n₂.

:::ornek Example 10 — Plane through three points
What is the equation of the plane through (1, 1, 0), (1, 2, 1) and (−2, 2, −1)?
A) 2x + 3y − 3z = 5
B) 2x − 3y + 3z = −1
C) x + y + z = 2
D) 2x + 3y − 3z = 0
E) 3x + 2y − 3z = 5
---
Two vectors in the plane are (0, 1, 1) and (−3, 1, −1). Their cross product is (1·(−1) − 1·1, 1·(−3) − 0·(−1), 0·1 − 1·(−3)) = (−2, −3, 3), so a normal is (2, 3, −3). Through (1, 1, 0): 2x + 3y − 3z = 5. Check the other points: 2 + 6 − 3 = 5 and −4 + 6 + 3 = 5. **Answer: A.** Option D has the right normal but passes through the origin; option C fails the third point.
:::

:::ornek Example 11 — Plane through a line of intersection, perpendicular to a plane
Which plane passes through the line of intersection of x − y + z = 1 and x + 2y − z = 3 and is perpendicular to x + y + z = 0?
A) x + 2y − z = 3
B) 3x − 3y + 3z = 1
C) x − 4y + 3z + 1 = 0
D) x + 4y − 3z = 7
E) 2x + y = 4
---
The family is (x − y + z − 1) + μ(x + 2y − z − 3) = 0, with normal (1 + μ, −1 + 2μ, 1 − μ). Perpendicular planes have perpendicular normals: (1 + μ) + (−1 + 2μ) + (1 − μ) = 1 + 2μ = 0, so μ = −1/2. Multiplying by 2: 2x − 2y + 2z − 2 − x − 2y + z + 3 = 0, i.e. x − 4y + 3z + 1 = 0. Check: the point (1, 2, 2) lies on both given planes and on this one. **Answer: C.** Option E contains the line but its normal (2, 1, 0) gives a dot product 3 with (1, 1, 1).
:::

:::ornek Example 12 — Angle between a line and a plane
What is the angle between the line (x − 2)/1 = (y + 1)/2 = z/2 and the plane 2x − y + 2z = 7?
A) cos⁻¹(4/9)
B) sin⁻¹(4/9)
C) sin⁻¹(2/9)
D) π/2
E) 0
---
b = (1, 2, 2) and n = (2, −1, 2), so b·n = 2 − 2 + 4 = 4 and |b| = |n| = 3. Hence sin θ = 4/9 and θ = sin⁻¹(4/9). **Answer: B.** Option A is the angle between the line and the normal; option E would require b·n = 0 (line parallel to the plane).
:::

Exam tip: In plane questions, identify the normal first; the constant term is found last, by substituting a known point.

## 7. Distances, feet and images

The distance of P(x₀, y₀, z₀) from ax + by + cz = d is |ax₀ + by₀ + cz₀ − d|/√(a² + b² + c²). Between parallel planes ax + by + cz = d₁ and ax + by + cz = d₂ it is |d₁ − d₂|/√(a² + b² + c²), **after** the coefficients of x, y, z have been made identical. The sign of ax₀ + by₀ + cz₀ − d tells on which side of the plane P lies: two points are on the same side when the signs agree.

The foot of the perpendicular from P to the plane is P + t·n with t = −(ax₀ + by₀ + cz₀ − d)/(a² + b² + c²); the image (reflection) of P is P + 2t·n. A distance "measured parallel to a given line" is found by moving from P along that line's direction until the plane is reached.

:::ornek Example 13 — Image of a point in a plane
What is the image of the point (3, 1, 2) in the plane x + 2y − z = 1?
A) (8/3, 1/3, 7/3)
B) (7/3, −1/3, 8/3)
C) (11/3, 7/3, 4/3)
D) (1, −3, 4)
E) (−3, −1, −2)
---
ax₀ + by₀ + cz₀ − d = 3 + 2 − 2 − 1 = 2 and a² + b² + c² = 6, so t = −2/6 = −1/3 and, for the image, 2t = −2/3. Image = (3, 1, 2) + (−2/3)(1, 2, −1) = (7/3, −1/3, 8/3). Check: the midpoint (8/3, 1/3, 7/3) satisfies 8/3 + 2/3 − 7/3 = 1. **Answer: B.** Option A is the foot (the midpoint), option C moves in the wrong direction, and option E reflects in the origin.
:::

:::dikkat Common trap
Two classic slips: using the formula for parallel planes without equalising the normal vectors (2x + 2y − z = 3 and 4x + 4y − 2z = 1 must first become 2x + 2y − z = 1/2), and using cos instead of sin for the angle between a line and a plane. Also remember that a distance is always non-negative; take the modulus.
:::

Exam tip: Foot and image are one computation: find t once, then use t for the foot and 2t for the image.

## 8. Summary table

| Task | Formula |
|---|---|
| Angle between vectors | cos θ = a·b/(∣a∣∣b∣) |
| Projection of a on b | a·b/∣b∣ (vector: (a·b/∣b∣²)b) |
| Triangle area | ∣AB × AC∣/2 |
| Parallelepiped volume | ∣[a b c]∣ (tetrahedron: /6) |
| Coplanar vectors | [a b c] = 0 |
| Vector triple product | a × (b × c) = (a·c)b − (a·b)c |
| Skew lines | ∣(a₂ − a₁)·(b₁ × b₂)∣/∣b₁ × b₂∣ |
| Parallel lines | ∣(a₂ − a₁) × b∣/∣b∣ |
| Point to plane | ∣ax₀ + by₀ + cz₀ − d∣/√(a² + b² + c²) |
| Line and plane angle | sin θ = ∣b·n∣/(∣b∣∣n∣) |
| Family of planes | P₁ + μP₂ = 0 |

:::akilda Key takeaways
- Dot product: angles, perpendicularity, projections. Cross product: perpendicular directions, areas. Box product: volumes and coplanarity.
- Check every cross product by dotting it with both factors.
- Parametrise lines; write planes with their normal visible.
- Skew-line formula for non-parallel lines, separate formula for parallel lines.
- Line–plane angle uses sine; plane–plane angle uses the normals' cosine.
- Equalise normals before using the parallel-plane distance formula.
- Foot uses t, image uses 2t.
:::

Exam tip: Before the exam, practise writing the 3 × 3 determinant expansion quickly and accurately; it underlies the cross product, the box product, coplanarity and the shortest distance.

## 9. Question types and strategies

**1. Direct formula items (JEE Main).** Angle, projection, area, distance of a point from a plane. Strategy: one formula, careful arithmetic; check the units of the answer (an area is a length squared, so a magnitude of a cross product, not of a sum).

**2. Parameter items.** Find λ or k for perpendicularity, coplanarity or intersection. Strategy: one equation (dot product or determinant) in one unknown; substitute your value back into the condition.

**3. Construction items.** Equation of a plane through given data or of a line through a point perpendicular to two directions. Strategy: find the normal or direction by a cross product, then fix the constant with a point; check with a second point.

**4. Distance and reflection items (numerical-value).** Strategy: compute t once; the answer is often a small integer or a simple surd such as √2 or 1/√6.

**5. Statement-based and conceptual items.** Properties of triple products, conditions for parallelism, signs. Strategy: test each statement with i, j, k as concrete vectors.

**6. Multi-step JEE Advanced items.** Vector equations, families of planes, distances measured along a given direction, or a line whose image in a plane is required. Strategy: break into standard steps (parametrise, impose condition, solve for the parameter) and verify each intermediate point lies where it should.

Exam tip: Draw a small sketch even in 3D; seeing whether a point should be the foot or the image, or whether lines should meet, catches most sign errors before they cost marks.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE Main Information Bulletin and Mathematics syllabus (current session), units on vector algebra and three dimensional geometry
- JEE Advanced information brochure: Mathematics syllabus (vectors; analytical geometry in three dimensions), published by the organising IIT
- NCERT Mathematics Textbook for Class XI: Introduction to Three Dimensional Geometry; Class XII: Vector Algebra, Three Dimensional Geometry
- All examples and questions in this lesson are original and were checked by computer algebra.
:::
