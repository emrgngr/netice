:::bilgi What you will learn
- How calculus is weighted in JEE Main, JEE Advanced and GATE engineering mathematics
- Evaluating limits: standard limits, 0/0 and 1^∞ forms, series expansions and L'Hospital's rule
- Continuity and differentiability, including modulus and greatest-integer functions
- Differentiation techniques: chain rule, logarithmic, implicit and parametric differentiation
- Applications: tangents and normals, monotonicity, maxima and minima, rates of change
- Indefinite integration by substitution, parts and partial fractions
- Definite integrals, their properties and areas between curves
- First-order differential equations: separable, homogeneous and linear
:::

## 1. Calculus in the Engineering Entrance Exams

In the NTA syllabus for JEE Main, calculus appears in three units: limit, continuity and differentiability; integral calculus; and differential equations. Together they usually account for a substantial part of the mathematics paper, and in JEE Advanced calculus questions are often the longest and most multi-layered. GATE engineering mathematics also includes limits, continuity, mean value theorems, maxima and minima, definite integrals and ordinary differential equations. Since 2024 some items (for example Rolle's and Lagrange's mean value theorems, and the definite integral as a limit of a sum) are not listed in the JEE Main syllabus but remain in JEE Advanced. Always check the current official syllabus for the session you are taking.

Calculus questions reward two things: a stock of instantly recognised standard results, and the discipline to simplify before computing. A definite integral that looks impossible usually collapses under one property; a limit that looks messy is usually a standard limit in disguise. This lesson follows NCERT Class 11 and 12 notation.

Exam tip: Before differentiating or integrating anything, spend five seconds looking for symmetry, a substitution or a standard form. That habit alone saves several minutes per paper.

## 2. Limits

lim (x → a) f(x) = L means f(x) gets arbitrarily close to L as x approaches a. The limit exists only if the left-hand limit and the right-hand limit are equal.

### Standard limits

| Limit (x → 0 unless stated) | Value |
|---|---|
| sin x / x, tan x / x | 1 |
| (1 − cos x)/x² | 1/2 |
| (eˣ − 1)/x | 1 |
| (aˣ − 1)/x | ln a |
| ln(1 + x)/x | 1 |
| (xⁿ − aⁿ)/(x − a), as x → a | n aⁿ⁻¹ |
| (1 + 1/x)ˣ, as x → ∞ | e |

### Techniques

- **Factorise or rationalise** for 0/0 forms with polynomials or square roots.
- **Series expansions**: eˣ = 1 + x + x²/2! + x³/3! + …, sin x = x − x³/3! + …, cos x = 1 − x²/2! + x⁴/4! − …, ln(1 + x) = x − x²/2 + x³/3 − ….
- **L'Hospital's rule** for 0/0 or ∞/∞: differentiate numerator and denominator separately.
- **1^∞ form**: if f → 1 and g → ∞, then lim f^g = e^(lim g(f − 1)).
- **Limits at infinity** of rational functions: divide by the highest power of x in the denominator.

:::ornek Example 1 — Rationalising
What is lim (x → 0) [√(1 + x) − 1]/x?
A) 0
B) 1
C) 2
D) 1/2
E) Does not exist
---
Multiply by the conjugate: [(1 + x) − 1]/[x(√(1 + x) + 1)] = 1/(√(1 + x) + 1) → 1/2. **Answer: D.** Option E confuses a 0/0 form with a non-existent limit.
:::

:::ornek Example 2 — The 1^∞ form
What is lim (x → 0) (1 + 2x)^(1/x)?
A) e
B) e²
C) 1
D) 2
E) e^(1/2)
---
f = 1 + 2x → 1 and g = 1/x → ∞. lim g(f − 1) = lim (1/x)(2x) = 2, so the limit is e². **Answer: B.** Option C treats the base as exactly 1.
:::

:::ornek Example 3 — Series expansion
What is lim (x → 0) (x − sin x)/x³?
A) 0
B) 1/3
C) 1/6
D) 1
E) −1/6
---
sin x = x − x³/6 + x⁵/120 − …, so x − sin x = x³/6 − x⁵/120 + …. Dividing by x³ gives 1/6 − … → 1/6. **Answer: C.** Sign errors in the expansion lead to −1/6.
:::

Exam tip: For x → 0 limits with mixed functions (eˣ, sin x, ln), write each function to the x³ term; the answer usually appears after one line.

## 3. Continuity and Differentiability

f is **continuous** at x = a if lim (x → a) f(x) exists and equals f(a). Polynomials, eˣ, sin x and cos x are continuous everywhere; rational functions are continuous wherever the denominator is non-zero.

f is **differentiable** at x = a if the left derivative lim (h → 0⁻) [f(a + h) − f(a)]/h equals the right derivative. Differentiability implies continuity, but not conversely: |x| is continuous at 0 with left derivative −1 and right derivative +1, so it has a corner.

Typical sources of trouble in JEE questions:

- **Modulus functions** |x − a|: corner at x = a (unless multiplied by a factor that vanishes there, as in (x − a)|x − a|, which is differentiable).
- **Greatest integer function** [x]: jumps at every integer, so it is discontinuous there.
- **Piecewise definitions**: check that the pieces meet (continuity) and that their slopes match (differentiability).

:::ornek Example 4 — Piecewise function
f(x) = ax + 1 for x ≤ 1 and f(x) = x² + b for x > 1. For which (a, b) is f differentiable at x = 1?
A) a = 2, b = 2
B) a = 1, b = 1
C) a = 2, b = 1
D) a = 2, b = 0
E) a = 1, b = 0
---
Differentiability: slopes match at 1, so a = 2x = 2. Continuity: a + 1 = 1 + b, so 3 = 1 + b and b = 2. **Answer: A.** Option C satisfies the slope condition but not continuity; without continuity there is no derivative.
:::

:::dikkat Common trap
Matching slopes is not enough. A piecewise function must first be continuous at the joining point; only then does equality of the one-sided derivatives give differentiability. Always write both equations.
:::

Exam tip: When asked "at how many points is f not differentiable", list every point where a modulus argument is zero or a greatest-integer argument is an integer, then check each one.

## 4. Techniques of Differentiation

The core rules are the product rule (uv)′ = u′v + uv′, the quotient rule (u/v)′ = (u′v − uv′)/v², and the chain rule (f(g(x)))′ = f′(g(x))·g′(x). Learn the derivatives of all elementary functions, including inverse trigonometric ones: d/dx (sin⁻¹ x) = 1/√(1 − x²), d/dx (tan⁻¹ x) = 1/(1 + x²).

- **Logarithmic differentiation**: for y = f(x)^g(x), take ln y = g ln f and differentiate. Example: y = x^x gives dy/dx = x^x(1 + ln x).
- **Implicit differentiation**: differentiate both sides of a relation in x and y, treating y as a function of x, then solve for dy/dx.
- **Parametric differentiation**: dy/dx = (dy/dt)/(dx/dt), and d²y/dx² = [d/dt (dy/dx)]/(dx/dt).

:::ornek Example 5 — Implicit differentiation
If x² + xy + y² = 7, what is dy/dx at the point (1, 2)?
A) −4/5
B) 4/5
C) −5/4
D) −1
E) 1/2
---
Differentiate: 2x + y + x·y′ + 2y·y′ = 0, so y′ = −(2x + y)/(x + 2y). At (1, 2): y′ = −(2 + 2)/(1 + 4) = −4/5. **Answer: A.** (Check: 1 + 2 + 4 = 7, so the point lies on the curve.) Option C inverts the fraction.
:::

:::ornek Example 6 — Second derivative of a parametric curve
For x = a cos t, y = a sin t, what is d²y/dx²?
A) −1/(a sin³t)
B) −cot t
C) 1/(a sin³t)
D) −cosec²t
E) −a sin t
---
dy/dx = (a cos t)/(−a sin t) = −cot t. Then d/dt(−cot t) = cosec²t, and dividing by dx/dt = −a sin t gives d²y/dx² = −cosec²t/(a sin t) = −1/(a sin³t). **Answer: A.** Option D stops before dividing by dx/dt; option B is only the first derivative.
:::

Exam tip: In parametric second-derivative questions, the most common wrong option is d/dt(dy/dx) without the division by dx/dt. Write the formula explicitly every time.

## 5. Applications of Derivatives

### Tangents and normals

At (x₁, y₁) on y = f(x), the tangent is y − y₁ = f′(x₁)(x − x₁), and the normal is y − y₁ = −[1/f′(x₁)](x − x₁). A horizontal tangent occurs where f′ = 0, a vertical tangent where dx/dy = 0.

### Monotonicity and extrema

f is strictly increasing where f′(x) > 0 and strictly decreasing where f′(x) < 0. Critical points are where f′(x) = 0 or f′ does not exist. A **local maximum** occurs where f′ changes from positive to negative (second derivative test: f′ = 0 and f″ < 0); a **local minimum** where it changes from negative to positive. On a closed interval, the absolute maximum and minimum are among the critical values and the endpoint values.

### Optimisation and rates

Translate the word problem into one function of one variable using the constraint, differentiate, and verify that the critical point is a maximum or minimum. For related rates, differentiate the geometric relation with respect to time: for a sphere, V = (4/3)πr³ gives dV/dt = 4πr² dr/dt.

:::ornek Example 7 — Absolute extrema on a closed interval
What is the absolute maximum value of f(x) = 2x³ − 3x² − 12x + 1 on [−2, 3]?
A) 8
B) −19
C) 1
D) 3
E) −3
---
f′(x) = 6x² − 6x − 12 = 6(x − 2)(x + 1), critical points x = −1, 2. Values: f(−2) = −16 − 12 + 24 + 1 = −3; f(−1) = −2 − 3 + 12 + 1 = 8; f(2) = 16 − 12 − 24 + 1 = −19; f(3) = 54 − 27 − 36 + 1 = −8. The largest is 8. **Answer: A.** Option B is the absolute minimum.
:::

:::ornek Example 8 — Related rates
Air is pumped into a spherical balloon at 100 cm³/s. How fast is the radius increasing when the radius is 5 cm?
A) 1/π cm/s
B) 4π cm/s
C) 1/(4π) cm/s
D) 100π cm/s
E) 1 cm/s
---
dV/dt = 4πr² dr/dt, so 100 = 4π × 25 × dr/dt = 100π dr/dt, giving dr/dt = 1/π cm/s. **Answer: A.** Option D multiplies instead of dividing.
:::

Exam tip: In "absolute maximum on [a, b]" questions, always evaluate the endpoints. An option equal to a local maximum is a trap when an endpoint is larger.

## 6. Indefinite Integration

Integration reverses differentiation: ∫ f(x) dx = F(x) + C where F′ = f. Memorise standard forms such as ∫ xⁿ dx = xⁿ⁺¹/(n + 1), ∫ dx/x = ln|x|, ∫ eˣ dx = eˣ, ∫ dx/(a² + x²) = (1/a) tan⁻¹(x/a), ∫ dx/√(a² − x²) = sin⁻¹(x/a), ∫ dx/(x² − a²) = (1/2a) ln|(x − a)/(x + a)|.

- **Substitution**: look for a function and its derivative. ∫ f′(x)/f(x) dx = ln|f(x)| + C.
- **Integration by parts**: ∫ u dv = uv − ∫ v du. Choose u in the order LIATE (logarithmic, inverse trigonometric, algebraic, trigonometric, exponential).
- **Partial fractions**: split a proper rational function into simple fractions, then integrate each.
- **Special form**: ∫ eˣ[f(x) + f′(x)] dx = eˣ f(x) + C.

:::ornek Example 9 — The eˣ[f + f′] pattern
What is ∫ eˣ (1/x − 1/x²) dx?
A) eˣ/x² + C
B) eˣ ln x + C
C) eˣ/x + C
D) −eˣ/x + C
E) eˣ(1 + 1/x) + C
---
With f(x) = 1/x, f′(x) = −1/x², so the integrand is eˣ[f + f′] and the integral is eˣ/x + C. **Answer: C.** Differentiating eˣ/x gives eˣ/x − eˣ/x², confirming it.
:::

:::dikkat Common trap
Always differentiate your integral to check it. Sign errors in integration by parts (writing uv + ∫ v du) and forgetting the factor 1/a in ∫ dx/(a² + x²) are the two most common slips, and the options are built around them.
:::

Exam tip: If the options are all antiderivatives, differentiating each option can be faster than integrating.

## 7. Definite Integrals and Their Properties

By the fundamental theorem, ∫ₐᵇ f(x) dx = F(b) − F(a). The properties below often make the integration itself unnecessary:

| Property | Use |
|---|---|
| ∫ₐᵇ f(x) dx = ∫ₐᵇ f(a + b − x) dx | Pairs sin with cos; "add the two forms" |
| ∫₋ₐᵃ f(x) dx = 0 if f is odd | Odd integrands vanish |
| ∫₋ₐᵃ f(x) dx = 2∫₀ᵃ f(x) dx if f is even | Halve the work |
| ∫ₐᶜ = ∫ₐᵇ + ∫ᵇᶜ | Split where a modulus or [x] changes form |

:::ornek Example 10 — King's property
What is ∫ from 0 to π of x sin x/(1 + cos²x) dx?
A) π/2
B) π²/2
C) π²/4
D) π
E) 0
---
Let I be the integral. Replace x by π − x: sin(π − x) = sin x, cos²(π − x) = cos²x, so I = ∫ (π − x) sin x/(1 + cos²x) dx. Adding: 2I = π ∫₀^π sin x/(1 + cos²x) dx. With t = cos x, this integral is ∫ from −1 to 1 of dt/(1 + t²) = π/2. So 2I = π²/2 and I = π²/4. **Answer: C.** Option B is 2I.
:::

:::ornek Example 11 — Greatest integer function
What is ∫ from 0 to 2 of [x] dx, where [x] is the greatest integer function?
A) 2
B) 0
C) 3
D) 1/2
E) 1
---
On [0, 1), [x] = 0; on [1, 2), [x] = 1. The integral is 0 × 1 + 1 × 1 = 1. **Answer: E.**
:::

Exam tip: If a definite integral has limits 0 and π/2 (or 0 and π, or −a and a), try a property before any substitution.

## 8. Area Under Curves

The area between y = f(x) and y = g(x) from x = a to x = b, where f ≥ g, is ∫ₐᵇ [f(x) − g(x)] dx. Find the limits from the intersection points, sketch the region, and use symmetry. If the region is easier to describe horizontally, integrate with respect to y instead.

:::ornek Example 12 — Region between a parabola and a line
What is the area bounded by y² = 4x and y = 2x?
A) 1/3
B) 2/3
C) 1/6
D) 1
E) 4/3
---
Intersections: (2x)² = 4x gives x = 0 or x = 1, so the points are (0, 0) and (1, 2). Integrate in y from 0 to 2: the line gives x = y/2 (right boundary) and the parabola x = y²/4 (left boundary). Area = ∫₀² (y/2 − y²/4) dy = 1 − 2/3 = 1/3. **Answer: A.** Integrating in x: ∫₀¹ (2√x − 2x) dx = 4/3 − 1 = 1/3 as well.
:::

:::dikkat Common trap
A definite integral can be negative; an area cannot. If the curve crosses the x-axis inside the interval, split the integral at the crossing and add absolute values, otherwise positive and negative parts cancel.
:::

## 9. Differential Equations

The **order** of a differential equation is the order of its highest derivative; the **degree** is the power of that derivative when the equation is a polynomial in its derivatives (if it is not, the degree is not defined). Methods in the syllabus:

- **Variables separable**: f(y) dy = g(x) dx, integrate both sides.
- **Homogeneous**: dy/dx = F(y/x); substitute y = vx, so dy/dx = v + x dv/dx, and separate.
- **Linear first order**: dy/dx + P(x)y = Q(x). Integrating factor IF = e^∫P dx, and y · IF = ∫ Q · IF dx + C.

GATE extends this to higher-order linear equations with constant coefficients (auxiliary equation), and sometimes Cauchy–Euler equations; JEE stays mostly with the three first-order types.

:::ornek Example 13 — Linear equation
What is the solution of x dy/dx + y = x², x > 0, with y(1) = 1?
A) y = x²/3 + 2/(3x)
B) y = x²/3 + 1/(3x)
C) y = x³/3 + 2/3
D) y = x²
E) y = x/3 + 2/(3x)
---
The left side is d/dx (xy), so d/dx(xy) = x², giving xy = x³/3 + C. y(1) = 1 gives C = 2/3. So y = x²/3 + 2/(3x). **Answer: A.** Check: x(2x/3 − 2/(3x²)) + x²/3 + 2/(3x) = x². Option C is xy, not y.
:::

:::ornek Example 14 — Order and degree
Which statement about the equation d²y/dx² = √(1 + (dy/dx)²) is true?
A) Order 2, degree 1/2
B) Order 1, degree 2
C) Order 2, degree 2
D) Order 2, degree not defined
E) Order 1, degree 1
---
Squaring removes the radical: (d²y/dx²)² = 1 + (dy/dx)². The highest derivative is second order, raised to the power 2. So order 2, degree 2. **Answer: C.** Degree must be a positive integer, so option A is impossible; the equation is a polynomial in derivatives after squaring, so the degree is defined.
:::

Exam tip: Before choosing a method, test in order: separable? homogeneous? linear in y? A quick rearrangement often turns one type into another.

## 10. Summary Table

| Area | Key result | Watch out for |
|---|---|---|
| Limits | Standard limits, expansions, e^(lim g(f − 1)) | 0/0 is not "does not exist" |
| Continuity | lim f = f(a) | Check both sides of piecewise points |
| Differentiability | Left derivative = right derivative | Corners of modulus functions |
| Differentiation | Chain, logarithmic, parametric | Divide by dx/dt for d²y/dx² |
| Applications | f′ sign, f″ test, endpoints | Endpoints for absolute extrema |
| Integration | Substitution, parts, partial fractions | Sign in by parts; factor 1/a |
| Definite integrals | King's property, odd/even | Split at sign changes |
| Area | ∫ (upper − lower) | Area is never negative |
| Differential equations | Separable, y = vx, integrating factor | Constant inside or outside exp |

:::akilda Key takeaways
- Recognise the form of a limit first: 0/0, ∞/∞ or 1^∞, and pick the matching tool.
- Differentiability needs continuity plus equal one-sided derivatives.
- Logarithmic differentiation for variable exponents; divide by dx/dt for parametric second derivatives.
- Absolute extrema on a closed interval: compare critical values and endpoints.
- Check every antiderivative by differentiating it.
- Use King's property and odd/even symmetry before calculating a definite integral.
- In a linear differential equation, the integrating factor turns the left side into a single derivative.
:::

## 11. Question Types and Strategies

**1. Quick-recall items.** Standard limits, derivatives and integrals. Strategy: answer in seconds; these build the time bank you need for longer questions.

**2. Parameter-finding.** "Find k so that f is continuous" or "find a, b so that f is differentiable". Strategy: write one equation per condition; two unknowns need two conditions.

**3. Counting points.** "At how many points is f not differentiable?" Strategy: list candidate points from moduli and greatest-integer functions, then test each.

**4. Optimisation word problems.** Strategy: define the variable, express the quantity in one variable using the constraint, then differentiate. State the domain, because endpoints matter.

**5. Definite integrals with symmetry.** Strategy: try a + b − x, odd/even tests and periodicity before computing; the "impossible" integral usually becomes elementary.

**6. Area problems.** Strategy: sketch, find intersections, decide whether x- or y-strips are simpler.

**7. Differential equations with an initial condition (often numerical-value).** Strategy: solve, apply the condition, then compute the requested value; recheck by substituting into the equation.

**8. GATE-style items.** Mean value theorem values of c, maxima of functions of one variable, solutions of linear ODEs. Strategy: the same techniques apply; GATE numerical answers are accepted within a stated range, so compute carefully to two decimals.

Exam tip: When a calculus question takes more than three minutes, mark it and move on; return after finishing the quicker algebra and geometry items.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE Main Information Bulletin and Mathematics syllabus (current session)
- JEE Advanced: official syllabus published by the organising IIT
- GATE: Engineering Mathematics syllabus in the official GATE information brochure
- NCERT Mathematics Textbooks for Class XI (Limits and Derivatives) and Class XII (Continuity and Differentiability, Application of Derivatives, Integrals, Application of Integrals, Differential Equations)
- All examples and questions in this lesson are original.
:::
