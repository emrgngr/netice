:::bilgi What you will learn
- How coordinate geometry, vectors, 3D geometry and trigonometry are tested in JEE Main, JEE Advanced and GATE
- Straight lines: slope, standard forms, angle between lines, distances
- Circles: general and diameter forms, tangency, length of a tangent
- Conic sections: parabola, ellipse and hyperbola in standard form, eccentricity, foci, directrices, latus rectum
- Vector algebra: components, dot and cross products, projection, area and volume
- Three-dimensional geometry: direction cosines, angle between lines, skew lines, distance from a plane
- Trigonometry: identities, maximum and minimum values, equations, inverse functions and triangle rules
:::

## 1. Geometry in the Engineering Entrance Exams

The NTA syllabus for JEE Main lists coordinate geometry (straight lines, circles and conic sections), three-dimensional geometry, vector algebra and trigonometry as separate units. In practice they behave like one large block: a question on a parabola needs the slope formula, a 3D question needs vectors, and almost every geometry question uses trigonometry somewhere. In JEE Advanced these units are frequently combined with calculus (tangents, areas, extrema on a curve). GATE engineering mathematics uses vectors as the foundation for gradient, divergence and curl.

Since 2024 several items have been removed from the JEE Main syllabus, among them some tangency conditions for circles, translation of axes, the family of lines through an intersection, scalar and vector triple products, various forms of the plane, and heights and distances. They remain part of school mathematics and JEE Advanced, so this lesson covers them briefly but marks them. Check the official syllabus for your session.

The unifying skill is **translation**: turning a geometric statement ("the line touches the circle", "the lines are skew", "the triangle is obtuse") into an algebraic condition you can compute. The sections below give that translation for each figure, using NCERT notation.

Exam tip: Sketch every coordinate geometry question, even roughly. A sketch instantly rules out options with the wrong sign or quadrant.

## 2. Straight Lines

For points (x₁, y₁) and (x₂, y₂), the slope is m = (y₂ − y₁)/(x₂ − x₁), and the line makes angle θ with the positive x-axis where tan θ = m. Common forms:

| Form | Equation |
|---|---|
| Slope–intercept | y = mx + c |
| Point–slope | y − y₁ = m(x − x₁) |
| Two-point | (y − y₁)/(x − x₁) = (y₂ − y₁)/(x₂ − x₁) |
| Intercept | x/a + y/b = 1 |
| General | ax + by + c = 0, slope −a/b |

Two lines are parallel when m₁ = m₂ and perpendicular when m₁m₂ = −1. The acute angle θ between them satisfies tan θ = |(m₁ − m₂)/(1 + m₁m₂)|. The perpendicular distance of (x₁, y₁) from ax + by + c = 0 is |ax₁ + by₁ + c|/√(a² + b²). For parallel lines ax + by + c₁ = 0 and ax + by + c₂ = 0, the distance is |c₁ − c₂|/√(a² + b²), but only after the x and y coefficients have been made identical.

:::ornek Example 1 — Foot of the perpendicular
What is the foot of the perpendicular from (3, 1) to the line x + y = 2?
A) (1, 1)
B) (2, 0)
C) (3, −1)
D) (2, 2)
E) (0, 2)
---
The perpendicular through (3, 1) has slope 1: y − 1 = x − 3, i.e. y = x − 2. Solving with x + y = 2: 2x − 2 = 2, so x = 2, y = 0. **Answer: B.** Check: the distance |3 + 1 − 2|/√2 = √2 equals the distance from (3, 1) to (2, 0), which is √(1 + 1) = √2. Option A is on the line but not the foot.
:::

:::ornek Example 2 — Concurrency and intercepts
A line passes through (2, 3) and cuts equal positive intercepts on the axes. What is its equation?
A) x + y = 5
B) x − y + 1 = 0
C) 3x − 2y = 0
D) x + y = 6
E) 2x + 3y = 13
---
With equal intercepts a, the line is x/a + y/a = 1, i.e. x + y = a. Through (2, 3): a = 5. **Answer: A.** Option C passes through the origin (both intercepts zero), which is excluded by "positive".
:::

Exam tip: When a distance formula gives an answer, ask whether the two equations were in the same scale. Rescaling 6x + 8y = 4 to 3x + 4y = 2 is the step most often skipped.

## 3. Circles

The circle with centre (h, k) and radius r is (x − h)² + (y − k)² = r². The general form x² + y² + 2gx + 2fy + c = 0 has centre (−g, −f) and radius √(g² + f² − c), and it represents a real circle only if g² + f² − c > 0. The circle with (x₁, y₁) and (x₂, y₂) as ends of a diameter is (x − x₁)(x − x₂) + (y − y₁)(y − y₂) = 0.

### Position of a line and a point

Let d be the distance from the centre to a line. Then d > r: the line misses the circle; d = r: the line is a tangent; d < r: it cuts the circle in two points. For y = mx + c and x² + y² = r², tangency is c² = r²(1 + m²). For a point P(x₁, y₁), substitute it into S = x² + y² + 2gx + 2fy + c to get S₁: S₁ > 0 means P is outside, and then the tangent from P has length √S₁.

:::ornek Example 3 — Chord length
What is the length of the chord cut by the line y = 1 on the circle x² + y² = 10?
A) 3
B) 9
C) 6
D) 2√10
E) √10
---
The centre (0, 0) is at distance d = 1 from the line. Half the chord is √(r² − d²) = √(10 − 1) = 3, so the chord is 6. **Answer: C.** Directly: x² = 9, x = ±3, giving points (−3, 1) and (3, 1). Option A is the half-chord; option D is the diameter.
:::

:::ornek Example 4 — Circles touching each other
For which positive r does the circle x² + y² = r² touch the circle (x − 6)² + (y − 8)² = 25 externally?
A) 10
B) 15
C) 25
D) 5
E) 3
---
The centres are (0, 0) and (6, 8), at distance √(36 + 64) = 10. External contact requires the distance to equal r + 5, so r = 5. **Answer: D.** Internal contact would need 10 = r − 5, i.e. r = 15, which is option B, the trap.
:::

Exam tip: Almost every circle question reduces to comparing one distance with one radius (or sum or difference of radii). Find the centre and radius first.

## 4. Conic Sections

A conic is the locus of a point whose distance from a fixed point (focus) is e times its distance from a fixed line (directrix). e = 1 gives a parabola, e < 1 an ellipse and e > 1 a hyperbola.

| Conic (standard form) | Key relations | Foci and directrices |
|---|---|---|
| Parabola y² = 4ax | Latus rectum 4a, vertex (0, 0) | Focus (a, 0), directrix x = −a |
| Ellipse x²/a² + y²/b² = 1, a > b | b² = a²(1 − e²), latus rectum 2b²/a | Foci (±ae, 0), directrices x = ±a/e |
| Hyperbola x²/a² − y²/b² = 1 | b² = a²(e² − 1), latus rectum 2b²/a | Foci (±ae, 0), directrices x = ±a/e |

Variants: x² = 4ay opens upward with focus (0, a); x² = −4ay opens downward. For an ellipse with b > a the major axis is vertical and the roles of a and b swap. The rectangular hyperbola x² − y² = a² has e = √2.

Parametric points are the quickest way to handle tangents: on y² = 4ax, the point (at², 2at) has tangent ty = x + at² and normal y = −tx + 2at + at³. On an ellipse use (a cos θ, b sin θ); the tangent there is (x cos θ)/a + (y sin θ)/b = 1.

:::ornek Example 5 — Ellipse from its data
An ellipse centred at the origin with major axis along the x-axis has foci (±4, 0) and eccentricity 4/5. What is its equation?
A) x²/16 + y²/9 = 1
B) x²/25 + y²/16 = 1
C) x²/25 + y²/9 = 1
D) x²/9 + y²/25 = 1
E) x²/25 − y²/9 = 1
---
ae = 4 and e = 4/5 give a = 5, a² = 25. Then b² = a²(1 − e²) = 25(1 − 16/25) = 9. **Answer: C.** Option B uses b² = (ae)², and option E is a hyperbola.
:::

:::ornek Example 6 — Tangent to a parabola with given slope
What is the equation of the tangent to y² = 8x with slope 2?
A) y = 2x + 1
B) y = 2x + 2
C) y = 2x + 4
D) y = 2x − 1
E) y = 2x + 1/2
---
For y² = 4ax, the line y = mx + a/m is a tangent. Here a = 2 and m = 2, so c = 2/2 = 1: y = 2x + 1. **Answer: A.** Check: substituting y = 2x + 1 gives 4x² + 4x + 1 = 8x, i.e. (2x − 1)² = 0, a repeated root, so the line touches the parabola at (1/2, 2).
:::

:::dikkat Common trap
The ellipse uses b² = a²(1 − e²) and the hyperbola uses b² = a²(e² − 1). Mixing them up is the commonest error, and the options are designed around it. A quick check: an ellipse's eccentricity must be less than 1, a hyperbola's greater than 1.
:::

Exam tip: For conics, write a, b, e and the focus before anything else. Most questions ask for one of these quantities or something built directly from them.

## 5. Vector Algebra

A vector in space is a = a₁i + a₂j + a₃k, with magnitude |a| = √(a₁² + a₂² + a₃²). The unit vector along a is a/|a|.

### Products

- **Scalar (dot) product**: a · b = |a||b| cos θ = a₁b₁ + a₂b₂ + a₃b₃. Zero means perpendicular.
- **Vector (cross) product**: a × b has magnitude |a||b| sin θ and is perpendicular to both a and b; compute it as the determinant with rows (i, j, k), (a₁, a₂, a₃), (b₁, b₂, b₃). Zero means parallel. Note b × a = −(a × b).
- **Projection** of a on b: (a · b)/|b|.
- **Areas**: parallelogram on a and b has area |a × b|; triangle has half of that.
- **Scalar triple product** [a b c] = a · (b × c): the 3 × 3 determinant of components. Its absolute value is the volume of the parallelepiped; it is zero exactly when the vectors are coplanar. (Listed for JEE Advanced; removed from the current JEE Main list.)

:::ornek Example 7 — Perpendicular vectors
For what value of λ are a = λi + 2j + k and b = 3i − j + 4k perpendicular?
A) 2/3
B) −2
C) −2/3
D) 2
E) 0
---
a · b = 3λ − 2 + 4 = 3λ + 2 = 0, so λ = −2/3. **Answer: C.** Option A has the sign reversed.
:::

:::ornek Example 8 — Angle from the dot product
If |a| = 2, |b| = 3 and |a + b| = √19, what is the angle between a and b?
A) 30°
B) 45°
C) 90°
D) 120°
E) 60°
---
Squaring, |a + b|² = |a|² + |b|² + 2a · b, so 19 = 4 + 9 + 2a · b and a · b = 3. Then cos θ = 3/(2 × 3) = 1/2 and θ = 60°. **Answer: E.** Forgetting the factor 2 gives a · b = 6, cos θ = 1 and θ = 0°, which is not among the options.
:::

Exam tip: Expressions like |a + b|, |a − b| and |a × b|² + (a · b)² = |a|²|b|² are solved by squaring and expanding, not by finding components.

## 6. Three-Dimensional Geometry

The distance between (x₁, y₁, z₁) and (x₂, y₂, z₂) is √[(x₂ − x₁)² + (y₂ − y₁)² + (z₂ − z₁)²]. A line's **direction ratios** (a, b, c) are any numbers proportional to its direction; its **direction cosines** are l = a/√(a² + b² + c²), and so on, with l² + m² + n² = 1.

- **Line in vector form**: r = a + λb, through the point with position vector a, parallel to b.
- **Angle between two lines**: cos θ = |b₁ · b₂|/(|b₁||b₂|).
- **Skew lines** are neither parallel nor intersecting. The shortest distance between r = a₁ + λb₁ and r = a₂ + μb₂ is |(a₂ − a₁) · (b₁ × b₂)|/|b₁ × b₂|. If this is zero, the lines intersect.
- **Distance between parallel lines** r = a₁ + λb and r = a₂ + μb: |b × (a₂ − a₁)|/|b|.
- **Plane** (JEE Advanced emphasis): ax + by + cz + d = 0 has normal (a, b, c), and the distance of (x₁, y₁, z₁) from it is |ax₁ + by₁ + cz₁ + d|/√(a² + b² + c²).

:::ornek Example 9 — Do the lines meet?
What is the shortest distance between r = (i + 2j + 3k) + λ(i − j + k) and r = (2i + j + 4k) + μ(2i + j − k)?
A) 1
B) √14
C) 2/√14
D) 0
E) 3/√14
---
b₁ × b₂ = i((−1)(−1) − (1)(1)) − j((1)(−1) − (1)(2)) + k((1)(1) − (−1)(2)) = 0i + 3j + 3k. a₂ − a₁ = i − j + k. Dot product: 0 − 3 + 3 = 0. So the shortest distance is 0 and the lines intersect. **Answer: D.** (Indeed λ = 1, μ = 0 gives the common point (2, 1, 4).)
:::

:::ornek Example 10 — Direction cosines
A line makes angles α, β, γ with the coordinate axes. What is sin²α + sin²β + sin²γ?
A) 1
B) 2
C) 3
D) 0
E) 3/2
---
sin²α + sin²β + sin²γ = 3 − (cos²α + cos²β + cos²γ) = 3 − 1 = 2. **Answer: B.** Option A is the value of the sum of cos² terms, the fact being tested.
:::

:::dikkat Common trap
Direction ratios are not direction cosines. Using (2, −1, 2) directly in a formula that needs l² + m² + n² = 1 gives answers off by a factor of 3. Normalise first by dividing by √(a² + b² + c²).
:::

Exam tip: For skew-line questions, compute b₁ × b₂ carefully once; it is used twice (numerator and denominator). Check it by dotting with b₁ and b₂, which must both give 0.

## 7. Trigonometry

### Identities and values

Compound angle formulas: sin(A ± B) = sin A cos B ± cos A sin B, cos(A ± B) = cos A cos B ∓ sin A sin B, tan(A + B) = (tan A + tan B)/(1 − tan A tan B). Double angles: sin 2A = 2 sin A cos A, cos 2A = 1 − 2 sin²A = 2 cos²A − 1. From these come exact values such as sin 15° = (√6 − √2)/4 and tan 15° = 2 − √3.

Allied angles follow the ASTC rule (all, sine, tangent, cosine positive in quadrants I to IV): cos(π − θ) = −cos θ, sin(π + θ) = −sin θ, tan(π + θ) = tan θ.

### Range of expressions

a sin x + b cos x = √(a² + b²) sin(x + α), so its values lie between −√(a² + b²) and √(a² + b²). For example, 5 sin x − 12 cos x has maximum 13.

### Trigonometric equations

| Equation | General solution (n ∈ Z) |
|---|---|
| sin θ = sin α | θ = nπ + (−1)ⁿα |
| cos θ = cos α | θ = 2nπ ± α |
| tan θ = tan α | θ = nπ + α |
| sin θ = 0 | θ = nπ |
| cos θ = 0 | θ = (2n + 1)π/2 |

### Inverse trigonometric functions

Principal value ranges: sin⁻¹ in [−π/2, π/2], cos⁻¹ in [0, π], tan⁻¹ in (−π/2, π/2). Key results: sin⁻¹x + cos⁻¹x = π/2, and tan⁻¹x + tan⁻¹y = tan⁻¹[(x + y)/(1 − xy)] for xy < 1.

### Properties of triangles

Sine rule a/sin A = b/sin B = c/sin C = 2R; cosine rule a² = b² + c² − 2bc cos A; area = (1/2)bc sin A.

:::ornek Example 11 — Principal value
What is the principal value of cos⁻¹(cos(5π/3))?
A) 5π/3
B) −π/3
C) π/3
D) 2π/3
E) 4π/3
---
cos(5π/3) = cos(2π − π/3) = cos(π/3) = 1/2, and the principal value of cos⁻¹(1/2) in [0, π] is π/3. **Answer: C.** Option A lies outside [0, π]; cos⁻¹(cos x) = x only for x in [0, π].
:::

:::ornek Example 12 — Solving an equation in an interval
How many solutions does 2 cos²x − 3 cos x + 1 = 0 have in [0, 2π)?
A) 2
B) 4
C) 1
D) 3
E) 5
---
Factor: (2 cos x − 1)(cos x − 1) = 0. cos x = 1/2 gives x = π/3, 5π/3; cos x = 1 gives x = 0 (2π is excluded by the half-open interval). Total 3. **Answer: D.** Including 2π would give 4, option B.
:::

:::ornek Example 13 — Triangle with the sine rule
In triangle ABC, A = 45°, B = 60° and a = 2√2. What is b?
A) √3
B) 2√3
C) 2√2
D) 4
E) √6
---
By the sine rule, b = a sin B/sin A = 2√2 × (√3/2)/(√2/2) = 2√2 × √3/√2 = 2√3. **Answer: B.** Option E forgets to divide by sin A.
:::

:::dikkat Common trap
Never cancel a trigonometric factor from both sides of an equation. In sin 2x = sin x, dividing by sin x loses all solutions with sin x = 0. Factorise instead, then solve each factor and check the interval endpoints.
:::

Exam tip: For "number of solutions in an interval" questions, list solutions from each factor separately and look carefully at whether the interval is open or closed at each end.

## 8. Summary Table

| Topic | Most-used result | Typical question |
|---|---|---|
| Straight lines | Point–line distance, m₁m₂ = −1 | Perpendicular line, distance, angle |
| Circles | Centre (−g, −f), r = √(g² + f² − c) | Tangency, chord length, touching circles |
| Parabola | Focus (a, 0), tangent y = mx + a/m | Focus, directrix, tangent, normal |
| Ellipse and hyperbola | b² = a²(1 − e²) or a²(e² − 1) | Eccentricity, latus rectum, directrices |
| Vectors | Dot and cross products, projection | Angle, area, perpendicularity |
| 3D geometry | Direction cosines, skew-line formula | Angle between lines, shortest distance |
| Trigonometry | Compound angles, general solutions | Exact values, ranges, equations |
| Triangles | Sine and cosine rules | Find a side or an angle |

:::akilda Key takeaways
- Turn every geometric condition into one algebraic equation: tangency means distance equals radius.
- Rescale parallel line equations before using the distance formula.
- For conics write a, b, e first, and match b² = a²(1 − e²) to the ellipse and b² = a²(e² − 1) to the hyperbola.
- A cross product is perpendicular to both factors; check it with two dot products.
- Normalise direction ratios before using them as direction cosines.
- a sin x + b cos x never exceeds √(a² + b²).
- Factorise trigonometric equations; never divide by a factor that may vanish.
:::

## 9. Question Types and Strategies

**1. Formula recall (easy Section A items).** Focus of a parabola, centre of a circle, magnitude of a vector. Strategy: answer in seconds, but read signs carefully, since the distractors are usually sign errors.

**2. Condition-to-equation items.** "For which c is the line a tangent", "for which λ are the vectors perpendicular". Strategy: write the single condition (distance = radius, dot product = 0, determinant = 0) and solve.

**3. Multi-step coordinate problems.** Tangent and normal at a point, chord through a focus, locus. Strategy: use parametric coordinates for conics; they reduce algebra dramatically.

**4. Vector and 3D computations (often numerical-value).** Shortest distance, angle between lines, area. Strategy: compute cross products with the determinant layout and verify by dot products; keep answers in surd form until the end.

**5. Trigonometric equations and counting solutions.** Strategy: factorise, solve each factor on the given interval, and check endpoints. A quick sketch of sin x or cos x helps count.

**6. Inverse-trigonometric simplification.** Strategy: watch principal value ranges; cos⁻¹(cos x) and sin⁻¹(sin x) equal x only on the principal interval.

**7. Statement-based items (I, II, III).** Strategy: test each identity with a specific angle such as θ = 30°; one numerical counter-example disproves a statement.

**8. GATE connections.** Vector products and direction cosines appear in vector calculus (gradient, directional derivative). Strategy: treat these as direct applications of section 5.

Exam tip: In geometry, an option that fails a quick substitution (for example the given point does not lie on the proposed line) can be eliminated without solving the whole problem.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE Main Information Bulletin and Mathematics syllabus (current session)
- JEE Advanced: official syllabus published by the organising IIT
- GATE: Engineering Mathematics syllabus in the official GATE information brochure
- NCERT Mathematics Textbooks for Class XI (Trigonometric Functions, Straight Lines, Conic Sections, Introduction to Three Dimensional Geometry) and Class XII (Inverse Trigonometric Functions, Vector Algebra, Three Dimensional Geometry)
- All examples and questions in this lesson are original.
:::
