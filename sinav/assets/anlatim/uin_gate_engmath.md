:::bilgi What you will learn
- How Engineering Mathematics is weighted in GATE and how its syllabus differs between papers
- Linear algebra: rank, systems of equations, eigenvalues and eigenvectors, Cayley–Hamilton theorem
- Calculus: limits, mean value theorems, maxima and minima, integrals, partial derivatives and vector calculus
- Differential equations: first-order methods, linear second-order equations with constant coefficients, classification of PDEs
- Complex variables: analytic functions, Cauchy–Riemann equations, residues and contour integrals
- Probability and statistics: rules, Bayes' theorem and standard distributions
- Numerical methods: bisection, Newton–Raphson, trapezoidal and Simpson's rules, Euler's method
:::

## 1. Engineering Mathematics in GATE

In most GATE engineering papers, Engineering Mathematics is the first section of the subject part. The information brochure puts it at around 13 of the 85 subject marks in most papers; the XE paper has a separate compulsory mathematics section. The common syllabus for papers such as Mechanical, Civil, Electrical and Electronics covers six areas: linear algebra, calculus, differential equations, complex variables, probability and statistics, and numerical methods. The Computer Science paper keeps linear algebra, calculus and probability but replaces the rest with discrete mathematics (logic, sets, groups, graphs, combinatorics). Always read the syllabus of your own paper for the session you are taking.

Questions come as MCQs, MSQs (one or more correct options) and NAT (numerical answer typed on screen and accepted within a range). The mathematics is rarely long, but it must be exact. The fastest candidates rely on standard results (trace equals the sum of eigenvalues, Simpson's rule is exact for cubics) rather than first principles.

| Area | Most tested ideas |
|---|---|
| Linear algebra | rank, consistency, eigenvalues, Cayley–Hamilton |
| Calculus | limits, maxima/minima, definite and double integrals, gradient, divergence, curl |
| Differential equations | linear first order, constant-coefficient second order, PDE type |
| Complex variables | analyticity, Cauchy–Riemann, residues |
| Probability and statistics | Bayes, binomial, Poisson, uniform, exponential, normal |
| Numerical methods | Newton–Raphson, bisection, trapezoidal, Simpson, Euler |

Exam tip: The mathematics section usually carries some of the easiest marks in the paper. Aim to finish it in about 20–25 minutes, with full accuracy.

## 2. Linear Algebra

### Rank and systems of equations

The rank of a matrix is the maximum number of linearly independent rows (equivalently columns). Find it by row reduction to echelon form and counting non-zero rows, or by the order of the largest non-zero minor.

For a system AX = B with n unknowns:

| Condition | Result |
|---|---|
| rank(A) = rank([A∣B]) = n | unique solution |
| rank(A) = rank([A∣B]) = r < n | infinitely many solutions, n − r free parameters |
| rank(A) ≠ rank([A∣B]) | no solution (inconsistent) |

A homogeneous system AX = 0 is always consistent; it has a non-trivial solution exactly when det(A) = 0 (for a square A).

### Eigenvalues and eigenvectors

λ is an eigenvalue of A if AX = λX for some non-zero X; eigenvalues are the roots of det(A − λI) = 0. Key facts:

- Sum of eigenvalues = trace; product = determinant. A is singular exactly when 0 is an eigenvalue.
- Triangular and diagonal matrices have their diagonal entries as eigenvalues.
- If λ is an eigenvalue of A, then kλ, λ^m, 1/λ and p(λ) are eigenvalues of kA, A^m, A⁻¹ and p(A).
- Real symmetric matrices have real eigenvalues, and eigenvectors for distinct eigenvalues are orthogonal.
- Cayley–Hamilton theorem: A satisfies its own characteristic equation, which gives A⁻¹ and high powers of A.

:::ornek Example 1 — Eigenvalues of a triangular matrix
A = [[3, 5, 7], [0, −1, 2], [0, 0, 4]]. What is det(A) and what are the eigenvalues of A⁻¹?
A) det = −12; eigenvalues 1/3, −1, 1/4
B) det = 12; eigenvalues 3, −1, 4
C) det = −12; eigenvalues 3, −1, 4
D) det = 6; eigenvalues 1/3, 1, 1/4
E) det = −12; eigenvalues −3, 1, −4
---
A is upper triangular, so its eigenvalues are the diagonal entries 3, −1 and 4, and det(A) = 3 × (−1) × 4 = −12. The eigenvalues of A⁻¹ are the reciprocals: 1/3, −1 and 1/4. C lists the eigenvalues of A, not of A⁻¹; E changes signs, which would correspond to −A. **Answer: A.**
:::

:::ornek Example 2 — Consistency with a parameter
For which value of k does the system x + y = 2, 2x + 2y = k have infinitely many solutions?
A) 2
B) 0
C) 4
D) any k
E) no value of k
---
The coefficient matrix has rank 1 because the second row is twice the first. For consistency the augmented matrix must also have rank 1, so the right side must also double: k = 2 × 2 = 4. Then there are infinitely many solutions (2 unknowns − rank 1 = 1 free parameter). For any other k the system is inconsistent. **Answer: C.**
:::

:::ornek Example 3 — Cayley–Hamilton
A 2 × 2 matrix A satisfies A² − 5A + 6I = 0. Which expression equals A³?
A) 19A − 30I
B) 5A − 6I
C) 25A − 36I
D) 19A + 30I
E) 6A − 5I
---
From the equation, A² = 5A − 6I. Multiply by A: A³ = 5A² − 6A = 5(5A − 6I) − 6A = 25A − 30I − 6A = 19A − 30I. Check with eigenvalues 2 and 3: 19·2 − 30 = 8 = 2³ and 19·3 − 30 = 27 = 3³. **Answer: A.**
:::

Exam tip: For any eigenvalue question, first write down trace and determinant; they check (and often give) the answer instantly.

## 3. Calculus

### Limits and mean value theorems

Standard limits: sin x/x → 1, (eˣ − 1)/x → 1, (1 + x)^(1/x) → e as x → 0. L'Hospital's rule handles 0/0 and ∞/∞ forms. Rolle's theorem: if f is continuous on [a, b], differentiable on (a, b) and f(a) = f(b), there is c in (a, b) with f′(c) = 0. Lagrange's mean value theorem: f′(c) = [f(b) − f(a)]/(b − a) for some c in (a, b).

### Maxima and minima

For one variable: solve f′(x) = 0, then use f″ (negative → maximum, positive → minimum). On a closed interval also evaluate the endpoints. For two variables: at a stationary point, with r = f_xx, s = f_xy, t = f_yy, if rt − s² > 0 then r < 0 gives a maximum and r > 0 a minimum; if rt − s² < 0 it is a saddle point.

### Integrals

- Even function over [−a, a]: 2 × integral over [0, a]; odd function: 0.
- The integral of f(x) from 0 to a equals that of f(a − x).
- Wallis-type results: the integral of sin²x or cos²x from 0 to π/2 is π/4.
- Double integrals: integrate the inner variable first with its limits, which may depend on the outer variable. Changing the order of integration requires redrawing the region.

### Vector calculus

With ∇ = (∂/∂x, ∂/∂y, ∂/∂z): gradient of a scalar ∇f is a vector normal to level surfaces; the directional derivative in the direction of a unit vector u is ∇f · u; divergence ∇ · F is a scalar; curl ∇ × F is a vector. Identities: curl(grad f) = 0 and div(curl F) = 0. Gauss's divergence theorem converts a closed surface integral into a volume integral of div F; Stokes' theorem converts a line integral around a closed curve into a surface integral of curl F; Green's theorem is the plane version.

:::ornek Example 4 — Stationary point of two variables
f(x, y) = x² + y² − 4x + 6y. What is the nature and value of f at its stationary point?
A) maximum, f = 13
B) minimum, f = −13
C) saddle point, f = 0
D) minimum, f = 13
E) maximum, f = −13
---
f_x = 2x − 4 = 0 gives x = 2; f_y = 2y + 6 = 0 gives y = −3. Here r = 2, s = 0, t = 2, so rt − s² = 4 > 0 and r > 0: a minimum. f(2, −3) = 4 + 9 − 8 − 18 = −13. Completing squares confirms it: f = (x − 2)² + (y + 3)² − 13. **Answer: B.**
:::

:::ornek Example 5 — Using symmetry in an integral
What is the value of the integral of x³ cos x from −π to π?
A) 2π
B) π⁴/2
C) 0
D) −2π
E) 1
---
x³ is odd and cos x is even, so the product x³ cos x is odd. The integral of an odd function over a symmetric interval [−a, a] is 0. No integration by parts is needed. **Answer: C.**
:::

:::dikkat Common trap
On a closed interval, the maximum may occur at an endpoint where f′ is not zero. In f(x) = x³ − 3x on [−2, 2], the maximum value 2 is attained both at the critical point x = −1 and at the endpoint x = 2. Always evaluate the endpoints too.
:::

## 4. Differential Equations

### First-order equations

- **Separable**: dy/dx = g(x)h(y) → ∫ dy/h(y) = ∫ g(x) dx.
- **Linear**: dy/dx + P(x)y = Q(x). Integrating factor IF = e^(∫P dx); then y·IF = ∫ Q·IF dx + C.
- **Exact**: M dx + N dy = 0 is exact when ∂M/∂y = ∂N/∂x.
- **Order and degree**: order is the highest derivative; degree is the power of that derivative after the equation is made free of radicals and fractions in derivatives.

### Second-order linear equations with constant coefficients

For ay″ + by′ + cy = 0, solve the auxiliary equation am² + bm + c = 0.

| Roots | Complementary function |
|---|---|
| real, distinct m1, m2 | C1e^(m1x) + C2e^(m2x) |
| real, repeated m | (C1 + C2x)e^(mx) |
| complex a ± ib | e^(ax)(C1 cos bx + C2 sin bx) |

For a right-hand side such as e^(kx), sin kx or a polynomial, guess a particular solution of the same form; multiply by x if the guess already solves the homogeneous equation. The Cauchy–Euler equation x²y″ + axy′ + by = 0 is solved with y = x^m.

### Partial differential equations

For A u_xx + B u_xy + C u_yy + (lower-order terms) = 0, the sign of B² − 4AC decides the type: negative elliptic (Laplace's equation), zero parabolic (heat equation), positive hyperbolic (wave equation). The syllabus also includes solving the one-dimensional heat and wave equations and Laplace's equation by separation of variables.

:::ornek Example 6 — Linear first-order equation
Solve x dy/dx + 2y = x³ for x > 0 with y(1) = 0. What is y(2)?
A) 2
B) 15/16
C) 31/20
D) 8/5
E) 1
---
Divide by x: dy/dx + (2/x)y = x². IF = e^(∫2/x dx) = x². Then d(x²y)/dx = x⁴, so x²y = x⁵/5 + C. y(1) = 0 gives C = −1/5. Thus y = (x⁵ − 1)/(5x²), and y(2) = (32 − 1)/20 = 31/20. **Answer: C.**
:::

:::ornek Example 7 — Complex roots
What is the general solution of y″ + 2y′ + 5y = 0?
A) e^(−x)(C1 cos 2x + C2 sin 2x)
B) e^(x)(C1 cos 2x + C2 sin 2x)
C) C1e^(−x) + C2e^(2x)
D) (C1 + C2x)e^(−x)
E) e^(−2x)(C1 cos x + C2 sin x)
---
m² + 2m + 5 = 0 gives m = [−2 ± √(4 − 20)]/2 = −1 ± 2i. With a = −1 and b = 2, y = e^(−x)(C1 cos 2x + C2 sin 2x): a damped oscillation. B has the wrong sign of the real part; E swaps the real and imaginary parts. **Answer: A.**
:::

:::ornek Example 8 — PDE classification
For which values of the constant k is u_xx + k u_xy + 9 u_yy = 0 hyperbolic?
A) |k| < 6
B) k = 6 only
C) |k| > 6
D) k > 0
E) every real k
---
Hyperbolic means B² − 4AC > 0: k² − 4(1)(9) > 0, so k² > 36, i.e. |k| > 6. At |k| = 6 the equation is parabolic and for |k| < 6 it is elliptic. **Answer: C.**
:::

Exam tip: After solving an initial value problem, substitute x = 0 back into your solution and its derivative; it takes ten seconds and catches most sign errors.

## 5. Complex Variables

A function f(z) = u(x, y) + i v(x, y) is analytic in a region if it is differentiable at every point there. The Cauchy–Riemann equations u_x = v_y and u_y = −v_x are necessary, and with continuous partial derivatives also sufficient. The real and imaginary parts of an analytic function are harmonic (they satisfy Laplace's equation).

- **Entire functions**: polynomials, e^z, sin z, cos z.
- **Not analytic**: z̄, |z|, Re z, Im z.
- **Cauchy's integral theorem**: if f is analytic on and inside a closed curve C, the integral of f around C is 0.
- **Cauchy's integral formula**: the integral of f(z)/(z − a) around C equals 2πi f(a) when a is inside C.
- **Residue theorem**: the integral of f around C equals 2πi times the sum of the residues at singularities inside C. For a simple pole at a, residue = lim (z − a)f(z); for f = p/q with a simple zero of q, residue = p(a)/q′(a).
- **Series**: Taylor series about a point of analyticity; Laurent series about an isolated singularity (the coefficient of 1/(z − a) is the residue).

:::ornek Example 9 — Cauchy's integral formula
Evaluate the integral of e^z/(z − 1) taken counter-clockwise around |z| = 2.
A) 0
B) 2πi
C) 2πe
D) 2πie
E) πie
---
The point z = 1 lies inside |z| = 2, and e^z is entire. By Cauchy's integral formula the integral equals 2πi·f(1) = 2πi·e. A would be correct only if the singularity were outside the curve; C drops the i. **Answer: D.**
:::

:::dikkat Common trap
Before applying the residue theorem, check which singularities lie inside the contour. For 1/[z(z − 2)], the circle |z| = 1 encloses only z = 0 (integral −πi), while |z| = 3 encloses both poles and the residues cancel (integral 0). Most wrong answers in this area come from including a pole that is outside.
:::

## 6. Probability and Statistics

Basic rules: P(A ∪ B) = P(A) + P(B) − P(A ∩ B); P(A | B) = P(A ∩ B)/P(B); independence means P(A ∩ B) = P(A)P(B). Bayes' theorem: P(Aᵢ | B) = P(B | Aᵢ)P(Aᵢ) / Σ P(B | Aⱼ)P(Aⱼ). Expectation is linear; Var(X) = E[X²] − (E[X])², and Var(aX + b) = a²Var(X).

| Distribution | Mean | Variance |
|---|---|---|
| Binomial (n, p) | np | np(1 − p) |
| Poisson (λ) | λ | λ |
| Uniform [a, b] | (a + b)/2 | (b − a)²/12 |
| Exponential (rate λ) | 1/λ | 1/λ² |
| Normal (μ, σ²) | μ | σ² |

Statistics: mean, median and mode; for a normal distribution they coincide. About 68% of a normal population lies within one standard deviation of the mean and about 95% within two. Correlation lies between −1 and 1; the regression line of y on x passes through the point of means.

:::ornek Example 10 — Expectation and variance
X is the number shown when a fair six-sided die is thrown. What is Var(2X + 3)?
A) 35/12
B) 35/3
C) 38/3
D) 7
E) 35/6
---
E[X] = 3.5 and E[X²] = (1 + 4 + 9 + 16 + 25 + 36)/6 = 91/6, so Var(X) = 91/6 − 49/4 = (182 − 147)/12 = 35/12. Then Var(2X + 3) = 4 × 35/12 = 35/3. Adding 3 shifts the values but does not change the spread. C wrongly adds the constant 3 to the variance. **Answer: B.**
:::

:::ornek Example 11 — Poisson approximation
On average 3 calls reach a help desk per minute (Poisson). What is the probability of exactly 2 calls in a given minute?
A) 9e^(−3)/2
B) 3e^(−3)
C) e^(−3)
D) 9e^(−3)
E) 3e^(−2)/2
---
P(X = 2) = e^(−λ)λ²/2! = e^(−3)·9/2 ≈ 0.224. B is P(X = 1); C is P(X = 0); D forgets the 2! in the denominator. **Answer: A.**
:::

## 7. Numerical Methods

### Roots of equations

- **Bisection**: needs f(a) and f(b) of opposite signs; halve the interval and keep the half with a sign change. The error bound halves each step, so it is slow but always converges.
- **Newton–Raphson**: x(n+1) = x(n) − f(x(n))/f′(x(n)). Convergence is quadratic near a simple root (the number of correct digits roughly doubles) but it can fail if f′ is near zero.
- **Regula falsi (false position)** joins the two bracketing points with a chord.

### Integration

With n equal intervals of width h and ordinates f0, …, fn:

- Trapezoidal rule: (h/2)[f0 + 2(f1 + … + f(n−1)) + fn]; exact for straight lines; error of order h².
- Simpson's 1/3 rule (n even): (h/3)[f0 + 4(f1 + f3 + …) + 2(f2 + f4 + …) + fn]; exact for polynomials up to degree 3; error of order h⁴.

### Differential equations

Euler's method: y(n+1) = y(n) + h·f(x(n), y(n)), first-order accurate. Improved methods such as Heun's (modified Euler) and Runge–Kutta of fourth order average several slope estimates for much higher accuracy.

:::ornek Example 12 — Newton–Raphson for a cube root
Newton–Raphson is used to find the cube root of 10 by solving f(x) = x³ − 10 = 0, starting from x0 = 2. What is x1?
A) 2.1667
B) 2.5000
C) 2.1544
D) 1.8333
E) 2.0833
---
f(2) = 8 − 10 = −2 and f′(x) = 3x², so f′(2) = 12. x1 = 2 − (−2)/12 = 2 + 0.1667 = 2.1667. The true cube root is about 2.1544 (option C), which a further iteration approaches. D comes from a sign error. **Answer: A.**
:::

:::ornek Example 13 — Simpson's rule
Using Simpson's 1/3 rule with h = 0.5, estimate the integral of 1/(1 + x) from 0 to 1 (to four decimal places).
A) 0.6944
B) 0.6931
C) 0.7083
D) 0.6667
E) 0.7500
---
Ordinates: f(0) = 1, f(0.5) = 1/1.5 = 0.6667, f(1) = 0.5. Simpson: (0.5/3)[1 + 4(0.6667) + 0.5] = (1/6)(4.1667) = 0.6944. The exact value is ln 2 ≈ 0.6931 (option B). The trapezoidal rule with the same h gives 0.25[1 + 2(0.6667) + 0.5] = 0.7083 (option C). **Answer: A.**
:::

Exam tip: In NAT numerical-methods questions, carry at least four decimals through intermediate steps and round only at the end.

## 8. Summary Table

| Topic | Formula or rule | Typical trap |
|---|---|---|
| Eigenvalues | sum = trace, product = det | reading diagonal of a non-triangular matrix |
| Systems | compare rank(A) and rank([A∣B]) | forgetting the augmented matrix |
| Maxima/minima | f′ = 0, then f″ or rt − s² | ignoring endpoints |
| Linear ODE | IF = e^(∫P dx) | not dividing by the coefficient of y′ first |
| 2nd-order ODE | auxiliary equation roots | wrong form for repeated roots |
| PDE type | sign of B² − 4AC | using 4AC − B² |
| Complex | CR equations; 2πi × residues inside | counting poles outside the contour |
| Probability | Bayes, standard means and variances | adding probabilities of non-exclusive events |
| Numerics | NR, trapezoidal, Simpson, Euler | forgetting h/2 or h/3 |

:::akilda Key takeaways
- Trace and determinant are the quickest checks for any eigenvalue answer.
- Consistency of AX = B depends on rank(A) and rank([A∣B]); free parameters = unknowns − rank.
- On a closed interval, compare critical points and endpoints.
- Constant-coefficient ODEs reduce to the roots of the auxiliary equation; repeated roots need the extra factor x.
- B² − 4AC decides whether a PDE is elliptic, parabolic or hyperbolic.
- Analytic functions satisfy the Cauchy–Riemann equations; contour integrals need only the residues inside the curve.
- Know the mean and variance of binomial, Poisson, uniform, exponential and normal distributions by heart.
- Simpson's 1/3 rule is exact for cubics; Newton–Raphson converges quadratically near a simple root.
:::

## 9. Question Types and Strategies

**1. One-line property checks (1 mark).** Eigenvalues of a triangular matrix, type of a PDE, whether a function is analytic. Strategy: recall, do not derive.

**2. Short NAT computations.** Determinants, limits, integrals, probabilities. Strategy: write intermediate values to four decimals; read the requested precision.

**3. Initial value problems.** Strategy: find the general solution, apply both conditions, substitute back to check.

**4. MSQ property lists.** Several statements about a matrix or function, any number of which may be true. Strategy: test each statement independently; there is no negative marking, but there is also no partial credit, so one wrong tick loses the whole question.

**5. Bayes and conditional probability.** Strategy: draw a two-level tree; posterior = (branch of interest)/(sum of all branches leading to the evidence).

**6. Contour integrals.** Strategy: locate singularities, decide which are inside, compute residues, multiply by 2πi.

**7. Iterative numerical methods.** Strategy: tabulate iterations neatly; one arithmetic slip propagates through every later step.

**8. Vector calculus.** Strategy: compute ∇f or the field components first; check whether a theorem (Gauss, Stokes, Green) turns a hard integral into an easy one.

Exam tip: Use the virtual scientific calculator only for the final arithmetic. Setting up the problem on paper first avoids the slow re-typing that costs many candidates several minutes.

:::dayanak Sources and references
- GATE 2027 Information Brochure (organising institute IIT Madras): paper pattern, question types and marking
- GATE 2027 official syllabi for the engineering papers (Engineering Mathematics section) and the CS paper
- Standard engineering mathematics textbooks, e.g. B. S. Grewal, Higher Engineering Mathematics, and E. Kreyszig, Advanced Engineering Mathematics
- All examples and questions in this lesson are original and were solved independently; no past GATE question has been reproduced.
:::
