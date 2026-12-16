:::bilgi What you will learn
- How the AP Calculus AB course is organized into eight units and how the exam tests them
- Limits: algebraic techniques, limits at infinity, the squeeze idea and continuity
- The derivative as a limit and every differentiation rule you need, including implicit and inverse differentiation
- Derivatives in context: motion, related rates, linearization and L'Hospital's Rule
- Analytical applications: Mean Value Theorem, extrema, concavity and optimization
- Integration: Riemann sums, the Fundamental Theorem of Calculus, antiderivatives and u-substitution
- Differential equations: slope fields, separation of variables and exponential models
- Applications of integration: average value, accumulation, motion, area and volume
:::

AP Calculus AB is equivalent to a first-semester college calculus course. The College Board organizes it around three big ideas — change, limits, and analysis of functions — and eight units. The exam has a multiple-choice section (one part without a calculator and one part that requires a graphing calculator) and a free-response section with the same split. For 2026–27 the College Board describes only minor wording clarifications to the course; it has announced that the number of multiple-choice questions and the timing will be updated with the May 2027 exam, so check the current official exam page for exact numbers. What does not change is the style: questions present functions in four ways — analytically (a formula), graphically, numerically (a table) and verbally (a context) — and you must move fluently between them.

## 1. Limits and Continuity (Unit 1)

A limit describes the value a function approaches, not necessarily the value it takes. We write lim (x→a) f(x) = L when f(x) gets arbitrarily close to L as x gets close to a from both sides. The limit exists only if the left-hand and right-hand limits exist and are equal.

### Techniques for evaluating limits

- **Direct substitution** works whenever the function is continuous at a (polynomials, rational functions where the denominator is not zero, exponentials, sine and cosine).
- **Factoring and cancelling** removes a 0/0 form: (x^2 − 9)/(x − 3) = x + 3 for x ≠ 3.
- **Rationalizing** removes square roots: multiply (√(x + 4) − 2)/x by the conjugate.
- **Standard trigonometric limits**: lim (x→0) sin x / x = 1 and lim (x→0) (1 − cos x)/x = 0.
- **Squeeze Theorem**: if g ≤ f ≤ h near a and g and h share the limit L, then f also tends to L. Example: x^2 sin(1/x) → 0 because −x^2 ≤ x^2 sin(1/x) ≤ x^2.

### Limits at infinity and asymptotes

For rational functions compare degrees. If the numerator's degree is smaller, the limit is 0; if the degrees are equal, the limit is the ratio of leading coefficients; if the numerator's degree is larger, the function grows without bound. A finite limit at infinity gives a horizontal asymptote. An infinite limit as x→a gives a vertical asymptote. Exponential growth dominates polynomial growth, and polynomial growth dominates logarithmic growth: e^x ≫ x^100 ≫ ln x.

### Continuity

f is continuous at x = a if three conditions hold: f(a) is defined, lim (x→a) f(x) exists, and the limit equals f(a). Discontinuities are removable (a hole), jump (one-sided limits differ) or infinite (vertical asymptote). The **Intermediate Value Theorem (IVT)** states that if f is continuous on [a, b], then f takes every value between f(a) and f(b) somewhere in [a, b]. IVT guarantees existence of a value; it does not tell you where, or how many times.

:::ornek Example 1 — Piecewise continuity
Let f(x) = ax + 3 for x < 1 and f(x) = x^2 + a for x ≥ 1. For what value of a is f continuous everywhere?
A) a = 1
B) a = 2
C) a = 3
D) a = 4
E) No value of a works
---
Each piece is a polynomial and therefore continuous; only x = 1 needs checking. Left-hand limit: a(1) + 3 = a + 3. Right-hand value: 1 + a. Setting a + 3 = 1 + a gives 3 = 1, which is impossible. No value makes the two pieces meet, so f has a jump at x = 1 for every a. Answer: E. This item is a reminder that "solve for the constant" questions can have no solution.
:::

:::ornek Example 2 — Rationalizing
Evaluate lim (x→0) of (√(x + 9) − 3)/x.
A) 0
B) 1/6
C) 1/3
D) 3
E) The limit does not exist
---
Multiply numerator and denominator by the conjugate √(x + 9) + 3. The numerator becomes (x + 9) − 9 = x, which cancels with the denominator, leaving 1/(√(x + 9) + 3). As x→0 this tends to 1/(3 + 3) = 1/6. Answer: B. You may also recognize the limit as the derivative of √x at x = 9, which is 1/(2·3).
:::

Exam tip: When a limit question shows a graph, read the y-value the curve approaches, not the plotted dot; open and closed circles are deliberately placed to test this.

## 2. The Derivative: Definition and Rules (Units 2 and 3)

The derivative of f at a is f′(a) = lim (h→0) [f(a + h) − f(a)]/h, the slope of the tangent line and the instantaneous rate of change. On the exam, a limit like lim (h→0) [cos(π + h) + 1]/h is really a derivative in disguise: it equals the derivative of cos x at x = π, which is −sin π = 0.

A function is **differentiable** at a if this limit exists. Differentiability implies continuity, but a continuous function may fail to be differentiable at a corner (|x| at 0), a cusp, or a vertical tangent (cube root of x at 0).

### Rules to know automatically

| Function | Derivative |
|---|---|
| x^n | n·x^(n−1) |
| sin x / cos x | cos x / −sin x |
| tan x | sec^2 x |
| e^x / a^x | e^x / a^x · ln a |
| ln x | 1/x |
| arcsin x | 1/√(1 − x^2) |
| arctan x | 1/(1 + x^2) |

Combination rules: product (uv)′ = u′v + uv′; quotient (u/v)′ = (u′v − uv′)/v^2; chain d/dx f(g(x)) = f′(g(x))·g′(x).

### Implicit differentiation

When an equation mixes x and y, differentiate both sides with respect to x and attach dy/dx every time you differentiate an expression in y. For x^3 + xy + y^2 = 7: 3x^2 + (y + x·dy/dx) + 2y·dy/dx = 0, so dy/dx = −(3x^2 + y)/(x + 2y). Second derivatives require differentiating dy/dx again and substituting the first derivative.

### Derivatives of inverse functions

If g is the inverse of f and f(a) = b, then g′(b) = 1/f′(a). The input of g is an output of f, so first locate a with f(a) = b, usually from a table.

:::ornek Example 3 — Chain rule from a table
The table gives f(2) = 3, f′(2) = −1, g(2) = 5, g′(2) = 4, f(5) = 1 and f′(5) = 6. If h(x) = f(g(x)), what is h′(2)?
A) −4
B) 4
C) 6
D) 24
E) 30
---
By the chain rule, h′(2) = f′(g(2))·g′(2) = f′(5)·4 = 6·4 = 24. Answer: D. The distractor −4 uses f′(2) instead of f′(g(2)); always evaluate the outer derivative at the inner function's output.
:::

:::ornek Example 4 — Implicit differentiation
For the curve x^2 + xy = 10, what is dy/dx at the point (2, 3)?
A) −7/2
B) −2
C) −3/2
D) 7/2
E) 5
---
Differentiate: 2x + y + x·dy/dx = 0, so dy/dx = −(2x + y)/x. At (2, 3): −(4 + 3)/2 = −7/2. Answer: A. Forgetting the product rule on xy (treating its derivative as just dy/dx) leads to wrong choices like −4.
:::

:::ornek Example 5 — Inverse function derivative
Let f(x) = x^3 + x + 1 and let g be the inverse of f. What is g′(3)?
A) 1/28
B) 1/4
C) 1/3
D) 4
E) 28
---
First solve f(a) = 3: a^3 + a + 1 = 3 is satisfied by a = 1. Then f′(x) = 3x^2 + 1, so f′(1) = 4 and g′(3) = 1/4. Answer: B. The trap 1/28 comes from evaluating f′ at 3 instead of at 1.
:::

Exam tip: On the no-calculator part, many derivative questions are built from tables; write the rule symbolically first, then look up the numbers.

## 3. Contextual Applications of Differentiation (Unit 4)

The derivative is a rate, and it carries units: if V(t) is volume in liters and t is in minutes, V′(t) is in liters per minute. Free-response questions routinely ask you to "interpret the meaning of V′(4) = −2 in context," which means: at t = 4 minutes the volume is decreasing at 2 liters per minute.

### Straight-line motion

Position s(t), velocity v(t) = s′(t), acceleration a(t) = v′(t). Speed is |v(t)|. The particle moves right when v > 0, left when v < 0, is at rest when v = 0, and changes direction only where v changes sign. Speed increases when v and a have the same sign.

### Related rates

1. Draw and label a diagram; distinguish constants from variables.
2. Write an equation relating the quantities (Pythagorean theorem, volume formula, similar triangles).
3. Differentiate with respect to t.
4. Substitute the known values only after differentiating.

### Linearization and L'Hospital's Rule

The tangent line L(x) = f(a) + f′(a)(x − a) approximates f near a. If f is concave up, the tangent lies below the graph and the approximation is an underestimate; if concave down, it is an overestimate. L'Hospital's Rule applies to 0/0 or ∞/∞ forms: lim f/g = lim f′/g′, provided the latter limit exists. On free-response questions you must state that the original limit has an indeterminate form.

:::ornek Example 6 — Related rates with a ladder
A 13-foot ladder leans against a wall. The bottom slides away from the wall at 2 ft/s. How fast is the top sliding down when the bottom is 5 ft from the wall?
A) 5/6 ft/s
B) 6/5 ft/s
C) 2 ft/s
D) 10/13 ft/s
E) 12/5 ft/s
---
Let x be the distance from the wall and y the height: x^2 + y^2 = 169. Differentiating, 2x·dx/dt + 2y·dy/dt = 0. When x = 5, y = 12. Then 5·2 + 12·dy/dt = 0, so dy/dt = −10/12 = −5/6. The top slides down at 5/6 ft/s. Answer: A. The negative sign means the height decreases; the question asks for the speed of sliding down, so the positive value is reported.
:::

:::ornek Example 7 — Interpreting a derivative
H(t) is the temperature of a cup of tea, in °C, t minutes after it is poured. Which is the best interpretation of H′(10) = −1.5?
A) At 10 minutes the tea's temperature is −1.5 °C.
B) During the first 10 minutes the tea cooled by 1.5 °C.
C) At 10 minutes the temperature is decreasing at 1.5 °C per minute.
D) The temperature falls by 1.5 °C every minute.
E) At 10 minutes the rate of cooling is decreasing by 1.5 °C per minute per minute.
---
A derivative value is an instantaneous rate at a specific time, with units of output per input. Answer: C. Choice D wrongly turns an instantaneous rate into a constant rate, B describes a total change (an integral idea), and E describes H″.
:::

## 4. Analytical Applications of Differentiation (Unit 5)

The **Mean Value Theorem (MVT)**: if f is continuous on [a, b] and differentiable on (a, b), there exists c in (a, b) with f′(c) = [f(b) − f(a)]/(b − a). On free-response questions you must verify both hypotheses. The **Extreme Value Theorem** guarantees an absolute maximum and minimum for a continuous function on a closed interval.

### Increasing, decreasing and extrema

- Critical points are interior points where f′ = 0 or f′ does not exist.
- **First Derivative Test**: f′ changes + to − gives a relative maximum; − to + gives a relative minimum; no sign change gives no extremum.
- **Second Derivative Test**: if f′(c) = 0 and f″(c) > 0, relative minimum; if f″(c) < 0, relative maximum; if f″(c) = 0, the test is inconclusive.
- **Candidates Test** for absolute extrema on [a, b]: evaluate f at every critical point and both endpoints and compare.

### Concavity

f is concave up where f′ is increasing (f″ > 0) and concave down where f′ is decreasing (f″ < 0). A point of inflection is where concavity changes, that is where f″ changes sign — not merely where f″ = 0. For f(x) = x^4, f″(0) = 0 but there is no inflection point.

### Reading the graph of f′

Many AB questions show the graph of f′ and ask about f. Translate: f′ above the axis means f increasing; f′ crossing the axis from above to below marks a maximum of f; f′ increasing (rising graph) means f concave up; a turning point of the f′ graph marks an inflection point of f.

:::ornek Example 8 — Graph of f′ in words
The graph of f′ is a parabola that opens upward with x-intercepts at x = −1 and x = 3 and vertex at x = 1. Which statement about f is true?
A) f has a relative maximum at x = 3.
B) f has a relative minimum at x = −1.
C) f has a point of inflection at x = 1.
D) f is decreasing for x > 3.
E) f is concave down for x > 1.
---
f′ is positive for x < −1, negative on (−1, 3) and positive for x > 3. So f has a relative maximum at −1 and a relative minimum at 3 — A and B are reversed. f′ decreases until x = 1 and increases after it, so f is concave down then concave up, and x = 1 is a point of inflection. Answer: C. D and E contradict the signs above.
:::

:::ornek Example 9 — Optimization
An open box is made from a 12 cm by 12 cm square of cardboard by cutting equal squares of side x from each corner and folding up the sides. Which x maximizes the volume?
A) 1 cm
B) 2 cm
C) 3 cm
D) 4 cm
E) 6 cm
---
V(x) = x(12 − 2x)^2 for 0 < x < 6. V′(x) = (12 − 2x)^2 + x·2(12 − 2x)(−2) = (12 − 2x)(12 − 2x − 4x) = (12 − 2x)(12 − 6x). In the domain the critical number is x = 2. V′ is positive for x < 2 and negative for 2 < x < 6, so x = 2 gives the maximum volume, V = 2·8^2 = 128 cm^3. Answer: B. x = 6 makes the base vanish.
:::

:::dikkat Common trap: zeros of f′ and f″ are only candidates
A point where f′ = 0 is a relative extremum only if f′ changes sign there, and a point where f″ = 0 is an inflection point only if f″ changes sign. Factors with even powers, like (x − 1)^2, touch zero without changing sign. On free-response questions, a justification must mention the sign change ("f′ changes from negative to positive at x = 3"), not just "f′(3) = 0".
:::

## 5. Integration and Accumulation of Change (Unit 6)

The definite integral ∫ from a to b of f(x) dx is the limit of Riemann sums and represents the net accumulation of the quantity whose rate is f. If f is a rate in gallons per hour, the integral over hours gives gallons.

### Riemann sums and the trapezoidal rule

With a table of values, use the subintervals given (they need not be equal). Left and right sums use one endpoint height for each rectangle; the midpoint sum uses the middle; the trapezoidal sum averages the two endpoints. For an increasing function, the left sum underestimates and the right sum overestimates. For a concave up function the trapezoidal sum overestimates.

A Riemann sum written in sigma notation can be converted to a definite integral: lim (n→∞) Σ (from k = 1 to n) of (1 + 2k/n)^2 · (2/n) equals ∫ from 1 to 3 of x^2 dx, because Δx = 2/n and the left endpoint is 1.

### The Fundamental Theorem of Calculus

- **Part 1**: if F(x) = ∫ from a to x of f(t) dt, then F′(x) = f(x). With a variable upper limit g(x), multiply by g′(x).
- **Part 2**: ∫ from a to b of f(x) dx = F(b) − F(a), where F′ = f.
- Accumulation form: f(b) = f(a) + ∫ from a to b of f′(x) dx. This is the single most used equation on the free-response section.

### Antiderivatives and techniques

Know the reverse of every derivative rule: ∫ x^n dx = x^(n+1)/(n + 1) + C (n ≠ −1), ∫ 1/x dx = ln|x| + C, ∫ e^x dx = e^x + C, ∫ sin x dx = −cos x + C, ∫ cos x dx = sin x + C, ∫ sec^2 x dx = tan x + C. Use u-substitution when the integrand contains a function and (a multiple of) its derivative; when the integral is definite, change the limits to u-values or substitute back. Properties: integrals over reversed limits change sign, and integrals over adjacent intervals add.

:::ornek Example 10 — Accumulation from a graph
g(x) = ∫ from 0 to x of f(t) dt, where f is a line segment from (0, 2) to (4, −2). What is g(4), and where does g have its maximum on [0, 4]?
A) g(4) = 0; maximum at x = 2
B) g(4) = 4; maximum at x = 4
C) g(4) = 0; maximum at x = 4
D) g(4) = −2; maximum at x = 0
E) g(4) = 2; maximum at x = 2
---
f is positive on [0, 2) and negative on (2, 4]. The area of the triangle above the axis is (1/2)(2)(2) = 2 and the area below is also 2, so g(4) = 2 − 2 = 0. Since g′ = f changes from positive to negative at x = 2, g has its maximum there, g(2) = 2. Answer: A.
:::

:::ornek Example 11 — Definite integral with substitution
Evaluate ∫ from 0 to 1 of 2x(x^2 + 1)^3 dx.
A) 15/4
B) 4
C) 15/2
D) 16
E) 1/4
---
Let u = x^2 + 1, du = 2x dx; when x = 0, u = 1 and when x = 1, u = 2. The integral becomes ∫ from 1 to 2 of u^3 du = [u^4/4] from 1 to 2 = 16/4 − 1/4 = 15/4. Answer: A. Forgetting to change the limits (using 0 and 1 for u) gives 1/4.
:::

## 6. Differential Equations (Unit 7)

A differential equation relates a function to its derivatives. A **slope field** draws short segments with slope dy/dx at grid points; a solution curve follows the segments. To match a slope field with its equation, check where slopes are zero (horizontal segments) and where they depend only on x or only on y.

To solve a **separable** equation dy/dx = g(x)h(y): separate (dy/h(y) = g(x) dx), integrate both sides, include the constant of integration immediately, apply the initial condition, and solve for y. The AP scoring is strict: an answer without the constant of integration typically earns very little.

Exponential models: dy/dt = ky has solution y = y0·e^(kt); k > 0 is growth, k < 0 decay. The rate of change is proportional to the amount present. Questions often give a doubling time or half-life: k = ln 2 / (doubling time).

:::ornek Example 12 — Slope field reasoning
Which differential equation produces a slope field with horizontal segments along the entire line y = 2 and slopes that do not depend on x?
A) dy/dx = x − 2
B) dy/dx = y − 2
C) dy/dx = 2x
D) dy/dx = xy − 2
E) dy/dx = 2 − x
---
If the slope does not depend on x, the right-hand side contains only y. Horizontal segments along y = 2 need dy/dx = 0 when y = 2. Only y − 2 satisfies both. Answer: B. A, C and E depend only on x (their horizontal segments lie along vertical lines), and D depends on both variables.
:::

## 7. Applications of Integration (Unit 8)

- **Average value**: (1/(b − a)) ∫ from a to b of f(x) dx. Contrast with the average rate of change [f(b) − f(a)]/(b − a).
- **Motion**: displacement = ∫ v dt; total distance = ∫ |v| dt; position s(b) = s(a) + ∫ from a to b of v dt.
- **Area between curves**: ∫ (top − bottom) dx, or ∫ (right − left) dy for horizontal strips. Find intersection points first and split the integral where the curves cross.
- **Volume with known cross-sections**: ∫ A(x) dx, where A is the area of a square (s^2), semicircle ((π/8)s^2), equilateral triangle ((√3/4)s^2) or rectangle.
- **Disc method**: π ∫ R^2 dx. **Washer method**: π ∫ (R^2 − r^2) dx. For revolution around a line such as y = −1, measure radii from that line: R = top − (−1).

:::ornek Example 13 — Washer method
The region between y = x and y = x^2 is revolved about the x-axis. What is the volume?
A) π/6
B) 2π/15
C) π/15
D) π/3
E) 2π/3
---
The curves meet at x = 0 and x = 1, with y = x on top. Outer radius R = x, inner radius r = x^2. V = π ∫ from 0 to 1 of (x^2 − x^4) dx = π(1/3 − 1/5) = 2π/15. Answer: B. The common error π ∫ (x − x^2)^2 dx squares the difference instead of taking the difference of squares.
:::

:::dikkat Common trap: displacement versus distance, and R^2 − r^2
Displacement can be negative; distance cannot. If a velocity graph dips below the axis, split the integral at the sign change for distance. Similarly, in washer problems (R − r)^2 ≠ R^2 − r^2. On calculator-active questions, use the calculator's integral of |v(t)| for distance, but still write the setup — an answer without the integral expression is not credited on free response.
:::

## 8. Summary Table

| Idea | Key fact |
|---|---|
| Continuity | lim f(x) = f(a) |
| IVT | Continuity on [a, b] guarantees intermediate values |
| MVT | f′(c) = average rate (needs continuity and differentiability) |
| Extremum | f′ changes sign |
| Inflection | f″ changes sign |
| FTC 1 | d/dx ∫ from a to g(x) f(t) dt = f(g(x))·g′(x) |
| FTC 2 | ∫ from a to b f′ = f(b) − f(a) |
| Separable DE | Separate, integrate, + C, apply condition |
| Volume | Discs π ∫ R^2; washers π ∫ (R^2 − r^2) |

:::akilda Key takeaways
- Every derivative is a rate with units; every definite integral of a rate is a net change.
- Theorems have hypotheses: IVT needs continuity; MVT needs continuity and differentiability.
- Extrema and inflection points are about sign changes, not just zeros.
- Accumulation: final amount = initial amount + integral of the rate.
- Check derivative answers mentally by differentiating your antiderivative.
:::

## 9. Question Types and Strategies

1. **Limit evaluation**: substitute first; if you get 0/0, factor, rationalize or use L'Hospital's Rule. If you get a nonzero number over 0, investigate one-sided infinite limits.
2. **Table-based derivatives**: write the rule (chain, product, inverse) symbolically before reading numbers from the table.
3. **Graph of f′ questions**: label the graph "f′" in your notes so that you do not read it as f. Sign of f′ = direction of f; slope of the f′ graph = concavity of f.
4. **Motion**: build a sign chart for v and a; answer "speeding up" questions by comparing signs.
5. **Accumulation and context**: always state units and evaluate initial amount + integral.
6. **Calculator part**: store intermediate values to avoid rounding errors; the exam expects answers correct to three decimal places. Use the calculator to graph, find zeros, compute numerical derivatives and definite integrals.
7. **Elimination**: in multiple-choice items, many distractors are "one-step errors" (missing chain factor, forgotten constant, swapped endpoints). After solving, check whether your answer appears among such patterns — and whether you made that slip.
8. **Free-response justifications**: name the theorem, check its hypotheses, and connect the conclusion to the specific numbers in the problem.

Exam tip: Pace yourself — no-calculator questions reward quick recognition of standard forms, so practice the core rules until they are automatic.

:::dayanak Sources and references
- College Board, AP Calculus AB and BC Course and Exam Description (course framework: units 1–8 for AB), including the clarifications effective fall 2026
- College Board, AP Central — AP Calculus AB exam page (exam format and announced updates for May 2027)
- All examples and practice questions in this lesson are original and were written for Netice Sınav; they are not College Board released questions.
:::
