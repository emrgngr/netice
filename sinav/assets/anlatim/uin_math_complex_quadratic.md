:::bilgi What you will learn
- Where complex numbers, quadratic equations, sequences and series and the binomial theorem sit in the NTA JEE Main syllabus and how JEE Advanced extends them
- The algebra of complex numbers: conjugate, modulus, multiplicative inverse, the Argand plane, polar form and De Moivre's theorem
- Loci in the complex plane (circles, perpendicular bisectors) and maximum/minimum of |z|
- Cube roots and nth roots of unity and the identities that make long powers collapse
- Quadratic equations: roots and coefficients, nature of roots, transformed equations, common roots, location of roots and the range of rational expressions
- Arithmetic, geometric and harmonic progressions, the means and the AM–GM–HM inequality
- Special sums (Σk, Σk², Σk³), telescoping series and arithmetico-geometric series
- The binomial theorem: general term, middle and greatest terms, coefficients, remainders and sums of binomial coefficients
:::

## 1. How this block is examined

The NTA syllabus for JEE Main mathematics is organised in units, and three of them form the subject of this lesson: complex numbers and quadratic equations, sequence and series, and binomial theorem and its simple applications. They contribute several questions to a typical JEE Main shift, both multiple-choice and numerical-value. JEE Advanced uses the same ideas but chains them: a quadratic whose roots are complex numbers, a binomial sum that is evaluated with roots of unity, or a series that has to be summed by recognising an arithmetico-geometric pattern.

The NCERT Class XI textbook is the base. Several items that are lightly treated in the rationalised NCERT book (such as the arithmetico-geometric progression, the square root of a complex number, and properties of binomial coefficients) are reported by many coaching sources as dropped from JEE Main in recent sessions, but they remain part of the JEE Advanced syllabus. Third-party lists disagree, so read the current official NTA syllabus and JEE Advanced brochure before skipping anything.

The guiding principle for all four topics is the same: **reduce the problem to a structural fact instead of computing directly**. A power of a complex number is computed through its polar form, a symmetric function of roots through the sum and product, a long series through a closed formula or telescoping, and a remainder through a binomial expansion of (multiple ± 1).

Exam tip: In this block a numerical-value answer is almost always a small integer or a simple fraction; if your working produces an ugly number, recheck the sign of i², the quadrant of an argument or the index r of the general term.

## 2. Complex numbers: algebra and the Argand plane

A complex number is z = x + iy with real part x = Re z, imaginary part y = Im z and i² = −1.

### Conjugate, modulus and inverse

The conjugate is z̄ = x − iy and the modulus is |z| = √(x² + y²). The most useful identity in the whole topic is

z·z̄ = |z|²,

from which the multiplicative inverse follows: 1/z = z̄/|z|² for z ≠ 0. Other properties to know by heart: the conjugate of a sum is the sum of conjugates, the conjugate of a product is the product of conjugates, |z₁z₂| = |z₁||z₂|, |z₁/z₂| = |z₁|/|z₂|, and the triangle inequality |z₁ + z₂| ≤ |z₁| + |z₂| together with ||z₁| − |z₂|| ≤ |z₁ − z₂|. Also z + z̄ = 2 Re z and z − z̄ = 2i Im z, so z is real exactly when z = z̄ and purely imaginary exactly when z = −z̄.

Powers of i repeat with period 4: i, −1, −i, 1. So iⁿ depends only on the remainder of n on division by 4, and any four consecutive powers of i add to 0.

:::ornek Example 1 — Division and modulus
If z = (5 + 5i)/(2 − i), what is |z|?
A) 5
B) √10
C) 10
D) √5
E) 2√5
---
Multiply numerator and denominator by the conjugate 2 + i: z = (5 + 5i)(2 + i)/(4 + 1) = (10 + 5i + 10i − 5)/5 = (5 + 15i)/5 = 1 + 3i. Hence |z| = √(1 + 9) = √10. **Answer: B.** Option C is |z|², the usual slip.
:::

### Argument and polar form

On the Argand plane z = x + iy is the point (x, y). With r = |z| and θ = arg z we have the polar form z = r(cos θ + i sin θ), also written r·e^(iθ) (Euler's form). The **principal argument** lies in (−π, π]. Find the acute reference angle α = tan⁻¹|y/x| and place it by quadrant: α in the first quadrant, π − α in the second, −(π − α) in the third, −α in the fourth. A negative real number has principal argument π, a positive one 0; the argument of 0 is undefined.

Under multiplication, moduli multiply and arguments add; under division, moduli divide and arguments subtract. The result may need ±2π to return to the principal range. **De Moivre's theorem** states that (cos θ + i sin θ)ⁿ = cos nθ + i sin nθ for every integer n, so powers of a complex number are best computed in polar form.

:::ornek Example 2 — A power through De Moivre's theorem
What is (√3 + i)⁶?
A) 64
B) −64
C) 64i
D) −64i
E) 32
---
The modulus of √3 + i is 2 and its argument is π/6. So (√3 + i)⁶ = 2⁶(cos π + i sin π) = 64·(−1) = −64. **Answer: B.** Option A ignores that the angle 6·π/6 = π lies on the negative real axis; options C and D would need an argument of ±π/2.
:::

### Geometry of the modulus: loci

|z − z₀| is the distance between the points z and z₀. Therefore:

- |z − z₀| = r is the circle with centre z₀ and radius r; |z − z₀| < r is its interior.
- |z − a| = |z − b| is the perpendicular bisector of the segment joining a and b.
- |z − a| = k|z − b| with k ≠ 1 is a circle (the circle of Apollonius).
- arg((z − a)/(z − b)) = constant describes an arc of a circle through a and b (JEE Advanced).

For a point on the circle |z − z₀| = r, the greatest value of |z| is |z₀| + r and the least is ||z₀| − r|, both attained on the line through the origin and z₀.

:::ornek Example 3 — Circle of Apollonius
What is the radius of the circle described by |z − 1| = 2|z + 1|?
A) 2
B) 5/3
C) 4/3
D) 1
E) 2/3
---
Put z = x + iy and square: (x − 1)² + y² = 4[(x + 1)² + y²]. Expanding and collecting: 3x² + 3y² + 10x + 3 = 0, i.e. x² + y² + (10/3)x + 1 = 0. The centre is (−5/3, 0) and the radius is √(25/9 − 1) = √(16/9) = 4/3. **Answer: C.** Option B gives the distance of the centre from the origin, not the radius; option A confuses the ratio k = 2 with the radius.
:::

:::dikkat Common trap
The principal argument of a quotient is not always arg z₁ − arg z₂. If the difference falls outside (−π, π], add or subtract 2π. Likewise, arg(z̄) = −arg z fails for negative real z, where both have argument π. And never write an inequality between two non-real complex numbers: only their moduli can be compared.
:::

Exam tip: For any question involving |z − something|, draw the picture first; distances on the Argand plane give maximum and minimum values without calculus.

## 3. Roots of unity

The equation zⁿ = 1 has exactly n roots, cos(2πk/n) + i sin(2πk/n) for k = 0, 1, …, n − 1. They lie on the unit circle at the vertices of a regular n-gon, their sum is 0 (for n ≥ 2) and their product is (−1)ⁿ⁻¹.

### Cube roots of unity

The cube roots of unity are 1, ω and ω², where ω = (−1 + i√3)/2 and ω² = (−1 − i√3)/2 = ω̄. They satisfy

ω³ = 1 and 1 + ω + ω² = 0.

The second identity yields the replacements 1 + ω = −ω², 1 + ω² = −ω and ω + ω² = −1, which make long expressions collapse. Powers of ω depend only on the exponent modulo 3. Note that 1 + i√3 = −2ω² and 1 − i√3 = −2ω, and the roots of x² + x + 1 = 0 are exactly ω and ω².

### A useful product

Since zⁿ − 1 = (z − 1)(zⁿ⁻¹ + … + z + 1), the non-real nth roots α₁, …, αₙ₋₁ satisfy (z − α₁)…(z − αₙ₋₁) = zⁿ⁻¹ + … + z + 1. Putting z = 1 gives Π(1 − αₖ) = n, a result that appears in JEE Advanced in geometric form (the product of the distances from one vertex of a regular n-gon inscribed in the unit circle to all the others equals n).

:::ornek Example 4 — Collapsing an expression with ω
If ω is a non-real cube root of unity, what is (2 + 5ω + 2ω²)⁶?
A) 1
B) 64
C) 729
D) −729
E) 0
---
Group the terms with equal coefficients: 2 + 2ω² = 2(1 + ω²) = −2ω. So the base is −2ω + 5ω = 3ω, and (3ω)⁶ = 3⁶·ω⁶ = 729·1 = 729. **Answer: C.** Option D appears if one writes (3ω)⁶ = −729 by thinking ω⁶ = −1; but ω⁶ = (ω³)² = 1. Option B uses 2⁶, forgetting the 5ω term.
:::

:::ornek Example 5 — Roots of x² + x + 1
If z² + z + 1 = 0, what is z²⁰²⁶ + z⁻²⁰²⁶?
A) −1
B) 1
C) 2
D) 0
E) −2
---
The roots of z² + z + 1 = 0 are ω and ω². Take z = ω (the other root gives the same answer by symmetry). Since 2025 is divisible by 3, ω²⁰²⁶ = ω. Also ω⁻²⁰²⁶ = 1/ω = ω². So the sum is ω + ω² = −1. **Answer: A.** Option C treats z as 1, which is not a root; option B forgets the minus sign in ω + ω² = −1.
:::

Exam tip: Whenever you see 1 ± i√3, ±1/2 ± (√3/2)i or x² + x + 1, rewrite in terms of ω immediately; the answer is then found by reducing exponents modulo 3.

## 4. Quadratic equations

For ax² + bx + c = 0 (a ≠ 0) the roots are x = [−b ± √D]/(2a) with discriminant D = b² − 4ac. If a, b, c are real: D > 0 gives two distinct real roots, D = 0 two equal real roots, D < 0 a pair of non-real conjugate roots. If a, b, c are rational and D is a perfect square, the roots are rational; if D is positive but not a perfect square, irrational roots occur in conjugate pairs p ± √q.

### Relations between roots and coefficients

α + β = −b/a and αβ = c/a. Every symmetric expression in α and β can be written through these two numbers:

- α² + β² = (α + β)² − 2αβ
- α³ + β³ = (α + β)³ − 3αβ(α + β)
- (α − β)² = (α + β)² − 4αβ, so |α − β| = √D/|a|
- 1/α + 1/β = (α + β)/(αβ)

An equation whose roots are given numbers p and q is x² − (p + q)x + pq = 0. To transform roots (squares, reciprocals, roots increased by h) compute the new sum and product, or substitute: the equation with roots 1/α, 1/β is cx² + bx + a = 0, and the one with roots α + h, β + h is a(x − h)² + b(x − h) + c = 0.

:::ornek Example 6 — Sum of cubes of roots
If α and β are the roots of x² − 4x + 2 = 0, what is α³ + β³?
A) 64
B) 56
C) 48
D) 40
E) 24
---
Here α + β = 4 and αβ = 2. Then α³ + β³ = (α + β)³ − 3αβ(α + β) = 64 − 3·2·4 = 64 − 24 = 40. **Answer: D.** Option A stops at (α + β)³; option B subtracts only 8 (forgetting the factor α + β).
:::

### Common roots

If two quadratics a₁x² + b₁x + c₁ = 0 and a₂x² + b₂x + c₂ = 0 share exactly one root, eliminate x². If they share both roots, the coefficients are proportional. In practice, subtracting the equations after making the x² coefficients equal is the quickest route.

### Location of roots

Let f(x) = ax² + bx + c with a > 0. The standard conditions are:

| Required situation | Conditions |
|---|---|
| Both roots greater than k | D ≥ 0, f(k) > 0, −b/(2a) > k |
| Both roots less than k | D ≥ 0, f(k) > 0, −b/(2a) < k |
| k lies between the roots | f(k) < 0 |
| Both roots between k₁ and k₂ | D ≥ 0, f(k₁) > 0, f(k₂) > 0, k₁ < −b/(2a) < k₂ |
| Exactly one root in (k₁, k₂) | f(k₁)·f(k₂) < 0 |
| Both roots positive | D ≥ 0, sum > 0, product > 0 |
| Roots of opposite sign | product < 0 |

When the roots can be written explicitly (because the quadratic factorises), use them directly instead.

:::ornek Example 7 — Both roots greater than 1
For which k are both roots of x² − 2kx + k² + k − 5 = 0 real and greater than 1?
A) k ≤ 5
B) k > 1
C) (1 + √17)/2 < k ≤ 5
D) 1 < k ≤ 5
E) k > (1 + √17)/2
---
Three conditions. D/4 = k² − (k² + k − 5) = 5 − k ≥ 0, so k ≤ 5. f(1) = 1 − 2k + k² + k − 5 = k² − k − 4 > 0, so k < (1 − √17)/2 or k > (1 + √17)/2 ≈ 2.56. The vertex k > 1 removes the negative branch. Intersection: (1 + √17)/2 < k ≤ 5. **Answer: C.** Option D omits f(1) > 0; option E omits the reality condition.
:::

### Range of a rational expression

To find the range of y = (quadratic)/(quadratic) over real x, cross-multiply to get a quadratic in x whose coefficients depend on y, and demand D ≥ 0 for real x.

:::ornek Example 8 — Range by the discriminant
What is the range of y = (x² + x + 1)/(x² − x + 1) for real x?
A) [1/3, 3]
B) (0, ∞)
C) [1, 3]
D) [−1, 1]
E) [1/3, 1]
---
Cross-multiply: y(x² − x + 1) = x² + x + 1, so (y − 1)x² − (y + 1)x + (y − 1) = 0. For real x, D = (y + 1)² − 4(y − 1)² ≥ 0, i.e. (y + 1 − 2y + 2)(y + 1 + 2y − 2) ≥ 0, i.e. (3 − y)(3y − 1) ≥ 0, so 1/3 ≤ y ≤ 3. The case y = 1 (x = 0) lies inside. Both end values are attained, at x = −1 and x = 1. **Answer: A.** Options C and E each keep only half of the interval.
:::

:::dikkat Common trap
In location-of-roots problems students often write only the discriminant condition, or only the sign of f at the end points. All three conditions (D, sign of f(k), position of the vertex) are needed; dropping the vertex condition lets both roots sit on the wrong side of k. Also check whether the question says "real" roots: if the coefficient of x² contains the parameter, treat the case where it vanishes separately.
:::

Exam tip: For quadratics in |x| or with a parameter, substitute t = |x| or factorise first; many apparently hard parameter problems have explicit roots such as k ± 1.

## 5. Sequences and series

### Arithmetic progressions

An AP has aₙ = a + (n − 1)d and Sₙ = (n/2)[2a + (n − 1)d] = (n/2)(a + l), where l is the last term. Also aₙ = Sₙ − Sₙ₋₁, and a sequence is an AP exactly when Sₙ is a quadratic in n with no constant term. Three terms in AP are taken as a − d, a, a + d and four as a − 3d, a − d, a + d, a + 3d. The n arithmetic means inserted between a and b have common difference (b − a)/(n + 1) and sum n(a + b)/2.

If two APs have sums Sₙ and S'ₙ, then the ratio of their mth terms equals S₂ₘ₋₁/S'₂ₘ₋₁, because the middle term of 2m − 1 terms is the mth term.

:::ornek Example 9 — Ratio of terms from ratio of sums
The sums of n terms of two APs are in the ratio (7n + 1) : (4n + 27). What is the ratio of their 11th terms?
A) 78 : 71
B) 4 : 3
C) 3 : 4
D) 7 : 4
E) 148 : 101
---
The 11th term is the middle term of 21 terms, so a₁₁ : b₁₁ = S₂₁ : S'₂₁ = (7·21 + 1) : (4·21 + 27) = 148 : 111 = 4 : 3. **Answer: B.** Option A puts n = 11 directly, which compares sums, not terms; option D is the ratio of the leading coefficients, valid only as n → ∞.
:::

### Geometric progressions

A GP has aₙ = arⁿ⁻¹ and Sₙ = a(rⁿ − 1)/(r − 1) for r ≠ 1. For |r| < 1 the sum to infinity is S∞ = a/(1 − r). Three terms in GP are taken as a/r, a, ar. Squares of the terms of a GP form a GP with ratio r², which gives a second equation in many problems.

:::ornek Example 10 — Infinite GP with a condition on squares
An infinite GP has sum 15 and the sum of the squares of its terms is 45. What is its first term?
A) 3
B) 5
C) 6
D) 9
E) 10
---
a/(1 − r) = 15 and a²/(1 − r²) = 45. Divide the second by the first: a/(1 + r) = 3. Then a = 15(1 − r) = 3(1 + r), so 15 − 15r = 3 + 3r, r = 2/3 and a = 5. Check: 5/(1/3) = 15 and 25/(5/9) = 45. **Answer: B.** Option A is the value of a/(1 + r); option D comes from dividing 45 by 5.
:::

### Means and the AM–GM–HM inequality

For positive numbers the arithmetic, geometric and harmonic means satisfy A ≥ G ≥ H, with equality exactly when all the numbers are equal. For two numbers a, b: A = (a + b)/2, G = √(ab), H = 2ab/(a + b) and G² = AH. AM–GM is the main tool for minimum values without calculus: split the expression into terms whose product is constant.

:::ornek Example 11 — Minimum value by AM–GM
What is the least value of 2x + 8/x² for x > 0?
A) 4
B) 8
C) 6
D) 12
E) 3·∛2
---
Split 2x as x + x so that the product of the three terms is constant: x·x·(8/x²) = 8. By AM–GM, (x + x + 8/x²)/3 ≥ ∛8 = 2, so the expression is at least 6, with equality when x = 8/x², i.e. x = 2: 4 + 2 = 6. **Answer: C.** Applying AM–GM to the two terms 2x and 8/x² gives 2√(16/x), which is not constant and so gives no bound; this is why option B is wrong.
:::

### Special series and summation methods

Σk = n(n + 1)/2, Σk² = n(n + 1)(2n + 1)/6, Σk³ = [n(n + 1)/2]². Products of consecutive integers telescope: k(k + 1)(k + 2) = [k(k + 1)(k + 2)(k + 3) − (k − 1)k(k + 1)(k + 2)]/4, so Σ k(k + 1)(k + 2) = n(n + 1)(n + 2)(n + 3)/4. Reciprocals of products of AP terms telescope through partial fractions: 1/(aₖaₖ₊₁) = (1/d)(1/aₖ − 1/aₖ₊₁).

An arithmetico-geometric series has terms (a + (k − 1)d)·rᵏ⁻¹. Its sum is found by writing S − rS, which leaves a GP. For |r| < 1 the sum to infinity is a/(1 − r) + dr/(1 − r)². This method is listed in the JEE Advanced syllabus.

:::ornek Example 12 — Product of three consecutive integers
What is 1·2·3 + 2·3·4 + 3·4·5 + … + 10·11·12?
A) 3025
B) 4290
C) 4620
D) 3960
E) 17160
---
Use Σ k(k + 1)(k + 2) = n(n + 1)(n + 2)(n + 3)/4 with n = 10: 10·11·12·13/4 = 17160/4 = 4290. **Answer: B.** Option E forgets to divide by 4; option A is only Σk³.
:::

:::dikkat Common trap
aₙ = Sₙ − Sₙ₋₁ is valid only for n ≥ 2; the first term is S₁. If Sₙ has a constant term, the sequence is not an AP from the first term, even though aₙ for n ≥ 2 is linear. Also, a/(1 − r) needs |r| < 1; for r = −1 or |r| > 1 the infinite series has no sum.
:::

Exam tip: When a series looks unfamiliar, write its general term Tₖ first; then decide among standard sums, telescoping and S − rS. The general term almost always reveals the method.

## 6. The binomial theorem

For a positive integer n,

(a + b)ⁿ = C(n, 0)aⁿ + C(n, 1)aⁿ⁻¹b + … + C(n, n)bⁿ,

with n + 1 terms and general term T(r+1) = C(n, r)aⁿ⁻ʳbʳ. The kth term from the end is the (n − k + 2)th from the beginning. The expansion of (x₁ + x₂ + … + xₖ)ⁿ has C(n + k − 1, k − 1) distinct terms, and its coefficients are multinomial: n!/(a₁!a₂!…aₖ!).

### Particular terms and coefficients

To find the coefficient of xᵐ, write the exponent of x in T(r+1) as a function of r, set it equal to m and solve; if r is not a whole number between 0 and n, the term does not exist and the coefficient is 0. The constant (x-free) term is the case m = 0. The middle term is T(n/2 + 1) when n is even; when n is odd there are two middle terms, T((n + 1)/2) and T((n + 3)/2). The greatest binomial coefficient is the middle one.

:::ornek Example 13 — Coefficient with a fractional constant
What is the coefficient of x⁷ in (x² − 1/(2x))¹¹?
A) 231/16
B) −462
C) −231/16
D) 462/32
E) −231/8
---
T(r+1) = C(11, r)(x²)¹¹⁻ʳ(−1/(2x))ʳ = C(11, r)(−1/2)ʳ x²²⁻³ʳ. Set 22 − 3r = 7, so r = 5. The coefficient is C(11, 5)(−1/2)⁵ = 462·(−1/32) = −231/16. **Answer: C.** Option A loses the sign (r is odd); option B forgets the factor (1/2)⁵; option D also loses the sign.
:::

### Numerically greatest term

To find the greatest term in (a + bx)ⁿ for a given positive value, compare consecutive terms: T(r+1)/T(r) = [(n − r + 1)/r]·(bx/a). Terms increase while this ratio exceeds 1; if it equals 1 for some r, two consecutive terms are equal and both are greatest. For (3 + x)¹⁵ at x = 1 the ratio is (16 − r)/(3r), equal to 1 at r = 4, so T₄ and T₅ are equal and greatest, while the middle terms T₈, T₉ only carry the greatest binomial coefficients.

### Remainders and last digits

To find the remainder of aⁿ on division by m, look for a power of a that equals (multiple of m) ± 1, then expand binomially: every term except the last contains m. For example, 5² = 26 − 1, so 5⁴ leaves remainder 1 on division by 13.

:::ornek Example 15 — Remainder through a binomial
What is the remainder when 5⁹⁹ is divided by 13?
A) 1
B) 5
C) 12
D) 8
E) 3
---
5² = 25 = 26 − 1, so 5⁴ = (26 − 1)² leaves remainder 1. Since 99 = 4·24 + 3, 5⁹⁹ = (5⁴)²⁴·5³ leaves the same remainder as 125 = 9·13 + 8, which is 8. **Answer: D.** Option C would follow from (−1) raised to an odd power if one used 5² ≡ −1 with exponent 99/2, which is not an integer; reduce with an exponent that divides evenly.
:::

### Sums of binomial coefficients

Putting x = 1 and x = −1 in (1 + x)ⁿ gives ΣC(n, r) = 2ⁿ and the even-index and odd-index sums are each 2ⁿ⁻¹. Weighted sums use r·C(n, r) = n·C(n − 1, r − 1), giving Σ r·C(n, r) = n·2ⁿ⁻¹, and C(n, r)/(r + 1) = C(n + 1, r + 1)/(n + 1), giving Σ C(n, r)/(r + 1) = (2ⁿ⁺¹ − 1)/(n + 1). The same results follow by differentiating or integrating (1 + x)ⁿ. These properties are examined mainly in JEE Advanced.

:::dikkat Common trap
"Coefficient of the term" and "binomial coefficient of the term" are different: in (2x − 3)⁷ the binomial coefficient of T₃ is C(7, 2) = 21, but the coefficient of x⁵ is 21·2⁵·9 = 6048. Read the question carefully, and keep the sign of every negative part raised to the power r.
:::

Exam tip: Write the general term before anything else; the exponent equation and the sign (−1)ʳ come directly from it, and most lost marks in this topic come from skipping that line.

## 7. Summary table

| Topic | Core result | Typical use |
|---|---|---|
| Inverse | 1/z = z̄/∣z∣² | Division, simplification |
| Polar form | z = r(cos θ + i sin θ) | Powers, arguments |
| Locus | ∣z − a∣ = ∣z − b∣ is a bisector | Geometry of z |
| Cube roots | 1 + ω + ω² = 0, ω³ = 1 | Long expressions |
| Roots of a quadratic | α + β = −b/a, αβ = c/a | Symmetric functions |
| Location | D, f(k), vertex | Parameter ranges |
| AP | Sₙ = (n/2)(a + l) | Terms, sums |
| GP | S∞ = a/(1 − r), ∣r∣ < 1 | Infinite sums |
| Means | A ≥ G ≥ H, G² = AH | Minimum values |
| Binomial term | T(r+1) = C(n, r)aⁿ⁻ʳbʳ | Coefficients, constant term |
| Remainders | base = mk ± 1 | Divisibility, last digits |

:::akilda Key takeaways
- Compute powers of complex numbers in polar form; compute expressions in ω by reducing exponents modulo 3.
- |z − z₀| is a distance: circles, bisectors and max/min of |z| are geometry, not algebra.
- Never solve a quadratic just to find a symmetric expression in its roots.
- Location of roots needs three conditions: discriminant, sign of f at the boundary, position of the vertex.
- For a series, find the general term and choose: standard sums, telescoping, or S − rS.
- AM–GM works only when the product of the chosen terms is constant.
- In the binomial theorem the general term decides everything: exponent, sign and coefficient.
:::

Exam tip: Revise the table above the night before the exam; each row corresponds to at least one recurring JEE question type.

## 8. Question types and strategies

**1. Direct computation (JEE Main, easy).** Modulus, argument, nth term or a coefficient. Strategy: one formula, careful signs, a quick plausibility check.

**2. Structural shortcuts.** Expressions in ω, symmetric functions of roots, sums of binomial coefficients. Strategy: replace by the identity before expanding; if you are expanding more than three terms, you are probably missing a shortcut.

**3. Parameter problems.** Ranges of k for which roots are real, positive or lie in an interval, or for which two equations share a root. Strategy: list every condition, solve each separately and intersect; test a value from your final interval and one from outside it.

**4. Locus and extremum problems on the Argand plane.** Strategy: translate each modulus into a distance and draw; use the triangle inequality for bounds.

**5. Series evaluation (numerical-value items).** Strategy: write Tₖ, then use a closed formula, telescoping or S − rS; check the first two partial sums by hand.

**6. Statement-based (I, II, III) and multi-concept items (JEE Advanced).** A quadratic with complex roots, a sum of coefficients evaluated with roots of unity, a GP whose ratio is a root of a quadratic. Strategy: decompose into two or three standard facts; test each statement independently with a counter-example (a negative real number is the classic counter-example for argument properties).

Exam tip: Keep an error log of sign slips (i², (−1)ʳ, quadrant of the argument). In this block those slips cost far more marks than unknown theory.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE Main Information Bulletin and Mathematics syllabus (current session), units on complex numbers and quadratic equations, sequence and series, and binomial theorem
- JEE Advanced information brochure: Mathematics syllabus (algebra), published by the organising IIT
- NCERT Mathematics Textbook for Class XI: Complex Numbers and Quadratic Equations; Sequences and Series; Binomial Theorem
- All examples and questions in this lesson are original and were checked by computer algebra.
:::
