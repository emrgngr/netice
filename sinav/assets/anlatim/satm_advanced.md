:::bilgi What you will learn
- What the Advanced Math domain covers on the digital SAT and on ACT Math
- Rewriting expressions: expanding, factoring, special products and matching coefficients
- Exponent and radical rules, including rational (fractional) exponents
- Solving quadratic equations by factoring, square roots, completing the square and the quadratic formula; using the discriminant
- The three forms of a quadratic function and what each one reveals
- Exponential growth and decay models and how to interpret their parameters
- Radical, rational and absolute value equations, and how to recognize extraneous solutions
- Polynomials (remainder and factor theorems), function notation, composition and graph transformations
:::

## 1. Why Advanced Math Matters

In the College Board's specifications for the digital SAT, **Advanced Math** is one of the two largest Math domains: roughly 35 percent of the section, about the same weight as Algebra. Its questions move beyond straight lines to **nonlinear** relationships: quadratics, exponentials, polynomials, rational and radical expressions. The ACT Mathematics test assesses the same content in its algebra and functions categories, usually with a slightly greater emphasis on direct computation.

The domain has a clear logic. Almost every question asks you to do one of three things:

1. **Rewrite** an expression in an equivalent form that reveals something (a factor, a vertex, a growth rate).
2. **Solve** a nonlinear equation or system.
3. **Interpret** a nonlinear function: its graph, its parameters, or its behavior in a real situation.

Because the built-in Desmos graphing calculator is available on every digital SAT Math question, many solving tasks can be confirmed by graphing. However, the hardest questions are deliberately designed so that structure, not brute force, is the fast route: a constant that must make a system have one solution, an expression that must equal another "for all x", or a model whose parameter must be explained in words. Always check the current official guide for format details, as they may change.

Exam tip: When a question says "for all values of x" or "is equivalent to", think *coefficients*, not *solutions*. Expand both sides and compare like terms.

## 2. Equivalent Expressions

### Expanding and factoring

The distributive property a(b + c) = ab + ac is the basis of everything. To multiply two binomials, multiply every term of the first by every term of the second (FOIL: first, outer, inner, last).

Factoring reverses the process. Always try these steps in order:

1. Take out the **greatest common factor**: 6x³ − 9x² = 3x²(2x − 3).
2. Look for a **special product**:
   - a² − b² = (a − b)(a + b)
   - a² + 2ab + b² = (a + b)²
   - a² − 2ab + b² = (a − b)²
3. For x² + bx + c, find two numbers with product c and sum b.
4. For ax² + bx + c with a ≠ 1, use the "ac method": find two numbers with product ac and sum b, split the middle term and factor by grouping.

For example, 2x² + 7x + 3: ac = 6, and 6 + 1 = 7, so 2x² + 6x + x + 3 = 2x(x + 3) + 1(x + 3) = (2x + 1)(x + 3).

:::ornek Example 1 — Equivalent expression
Which expression is equivalent to (2x − 3)² − (x − 1)(x + 1)?
A) 3x² − 12x + 10
B) 3x² − 12x + 8
C) 3x² + 10
D) 5x² − 12x + 10
E) 3x² − 6x + 10
---
Expand each part: (2x − 3)² = 4x² − 12x + 9 and (x − 1)(x + 1) = x² − 1. Subtract, distributing the minus sign: 4x² − 12x + 9 − x² + 1 = **3x² − 12x + 10**, choice A. Choice B forgets that subtracting −1 adds 1. Choice C squares the binomial as 4x² + 9, missing the middle term. Choice E uses −6x for the middle term instead of 2·2x·(−3) = −12x.
:::

### Matching coefficients

If two polynomials are equal for all x, then the coefficients of each power of x must be equal. This is the key to many "constant" questions.

:::ornek Example 2 — Finding a constant
In the equation (ax + 5)(2x − 1) = 6x² + 7x − 5, a is a constant. What is the value of a?
A) 2
B) 3
C) 6
D) 7
E) −3
---
Expand the left side: 2ax² − ax + 10x − 5 = 2ax² + (10 − a)x − 5. Match the x² coefficients: 2a = 6, so a = **3**, choice B. Check with the x coefficient: 10 − 3 = 7, as required. Choice C confuses a with 2a; choice D reads the x coefficient directly.
:::

### Exponent and radical rules

| Rule | Example |
|---|---|
| xᵃ · xᵇ = xᵃ⁺ᵇ | x³ · x⁴ = x⁷ |
| xᵃ / xᵇ = xᵃ⁻ᵇ | x⁷ / x² = x⁵ |
| (xᵃ)ᵇ = xᵃᵇ | (x³)⁴ = x¹² |
| (xy)ᵃ = xᵃyᵃ | (3x)² = 9x² |
| x⁰ = 1 (x ≠ 0) | 5⁰ = 1 |
| x⁻ⁿ = 1/xⁿ | 2⁻³ = 1/8 |
| x^(m/n) = ⁿ√(xᵐ) = (ⁿ√x)ᵐ | 8^(2/3) = (∛8)² = 4 |

:::dikkat Common trap: exponents do not distribute over addition
(x + y)² is not x² + y². It is x² + 2xy + y². Similarly √(x² + 9) is not x + 3. Exponents and roots distribute over multiplication and division only. Test any "shortcut" with small numbers: (1 + 2)² = 9, but 1² + 2² = 5.
:::

Exam tip: To check whether two expressions are equivalent, substitute a simple value such as x = 2 into both. If they differ, they are not equivalent. If they agree, try one more value.

## 3. Quadratic Equations

A quadratic equation can be written as ax² + bx + c = 0 with a ≠ 0. There are four standard solution methods.

| Method | When to use it | Example |
|---|---|---|
| Factoring | integers that factor nicely | x² − x − 12 = 0 → (x − 4)(x + 3) = 0 → x = 4, −3 |
| Square root | no x term, or a perfect square | (x − 2)² = 25 → x − 2 = ±5 → x = 7, −3 |
| Completing the square | to obtain vertex form | x² + 6x + 1 = (x + 3)² − 8 |
| Quadratic formula | always works | x = (−b ± √(b² − 4ac))/(2a) |

### The discriminant

The expression **D = b² − 4ac** under the square root tells you how many real solutions exist without solving:

- D > 0: two distinct real solutions (the parabola crosses the x-axis twice);
- D = 0: exactly one real solution (the vertex touches the x-axis);
- D < 0: no real solutions (the parabola does not reach the x-axis).

### Sum and product of the roots

For ax² + bx + c = 0 with roots r and s: r + s = −b/a and r · s = c/a. These relationships answer many questions in one line.

:::ornek Example 3 — Quadratic formula
What are the solutions of x² − 4x − 1 = 0?
A) x = 2 ± √5
B) x = −2 ± √5
C) x = 4 ± √5
D) x = 2 ± √3
E) x = 2 ± 2√5
---
Here a = 1, b = −4, c = −1. The discriminant is 16 + 4 = 20, and √20 = 2√5. So x = (4 ± 2√5)/2 = **2 ± √5**, choice A. Choice C forgets to divide the 4 by 2; choice E forgets to divide √20 by 2; choice B uses +b instead of −b.
:::

:::ornek Example 4 — Discriminant with a constant
In the equation 2x² + kx + 8 = 0, k is a positive constant. The equation has exactly one real solution. What is the value of k?
A) 4
B) 8
C) 16
D) 32
E) 64
---
Exactly one real solution means D = k² − 4(2)(8) = 0, so k² = 64 and k = 8 (k is positive). The answer is **8**, choice B. Check: 2x² + 8x + 8 = 2(x + 2)², with the single solution x = −2. Choice E is k², not k.
:::

:::ornek Example 5 — Using sum and product of roots
One solution of 3x² − 7x + c = 0 is x = 2, where c is a constant. What is the other solution?
A) 1/3
B) 2/3
C) 3
D) 7/3
E) −2
---
Substitute x = 2: 12 − 14 + c = 0, so c = 2. The sum of the roots is −b/a = 7/3, so the other root is 7/3 − 2 = **1/3**, choice A. Check with the product: 2 · (1/3) = 2/3 = c/a. Choice D is the sum of the roots and choice B is the product.
:::

## 4. Quadratic Functions and Their Graphs

The graph of a quadratic function is a **parabola**. It opens upward when a > 0 (so it has a minimum) and downward when a < 0 (so it has a maximum). Each form of the function displays a different key feature:

| Form | Equation | Feature shown directly |
|---|---|---|
| Standard | f(x) = ax² + bx + c | y-intercept (0, c) |
| Factored | f(x) = a(x − r)(x − s) | x-intercepts r and s |
| Vertex | f(x) = a(x − h)² + k | vertex (h, k), min/max value k |

The **axis of symmetry** is the vertical line x = −b/(2a). It also lies exactly halfway between the two x-intercepts: x = (r + s)/2.

### Quadratics in context

A projectile's height, a company's revenue as a function of price, or the area of a fenced region with a fixed perimeter are classic quadratic models. Questions usually ask for the maximum (the y-coordinate of the vertex), the input that produces it (the x-coordinate), or the time when the quantity reaches zero (a positive root).

:::ornek Example 6 — Maximum in context
A store estimates that its weekly revenue R, in dollars, from selling a gadget at price p dollars is R(p) = −5p² + 200p. At what price will the weekly revenue be greatest?
A) $10
B) $20
C) $40
D) $200
E) $2,000
---
The parabola opens downward (a = −5), so the vertex gives the maximum. The vertex is at p = −b/(2a) = −200/(−10) = 20. So the best price is **$20**, choice B. The maximum revenue itself is R(20) = −2,000 + 4,000 = $2,000 (choice E), which answers a different question. The zeros p = 0 and p = 40 are where revenue is $0; the vertex is halfway between them.
:::

Exam tip: For any max/min question, identify which coordinate of the vertex is asked for. "At what price" is the x-coordinate; "what is the maximum revenue" is the y-coordinate.

## 5. Exponential Functions and Models

An exponential function has the form f(x) = a · bˣ, where a is the **initial value** and b > 0, b ≠ 1, is the **growth factor**. The key contrast with linear functions:

| Linear | Exponential |
|---|---|
| adds the same amount each step | multiplies by the same factor each step |
| y = mx + b | y = a · bˣ |
| constant difference in tables | constant ratio in tables |

### Percent growth and decay

- Growth by r percent per period: factor b = 1 + r (for 6% growth, b = 1.06).
- Decay by r percent per period: factor b = 1 − r (for 6% decay, b = 0.94).
- Doubling every d units of time: a · 2^(t/d). Halving (half-life h): a · (1/2)^(t/h).
- If the exponent is t/2, the factor applies **every 2 periods**; if it is 12t, it applies twelve times per period (for example monthly within a year).

:::ornek Example 7 — Interpreting an exponential model
The population of a town t years after 2020 is modeled by P(t) = 3,500(1.04)^(t/2). Which statement is the best interpretation of the model?
A) The population increases by 4% each year.
B) The population increases by 4% every 2 years.
C) The population increases by 2% each year.
D) The population increases by 104% every 2 years.
E) The population increases by 140 people every 2 years.
---
The factor 1.04 is applied once each time t/2 increases by 1, that is, once every 2 years. So the population grows by **4% every 2 years**, choice B. Choice C is tempting but wrong: 2% per year compounded gives 1.02² = 1.0404 every two years, close but not equal. Choice E describes linear growth (140 is 4% of the initial 3,500 only).
:::

### Solving exponential equations

When both sides can be written with the same base, set the exponents equal. Recognize common powers: 4 = 2², 8 = 2³, 16 = 2⁴, 32 = 2⁵, 64 = 2⁶, 9 = 3², 27 = 3³, 81 = 3⁴, 125 = 5³.

:::ornek Example 8 — Common base
If 4ˣ · 2^(x + 3) = 64, what is the value of x?
A) 1
B) 2
C) 3
D) 6
E) 1/3
---
Write everything as a power of 2: 4ˣ = 2^(2x) and 64 = 2⁶. Then 2^(2x) · 2^(x + 3) = 2^(3x + 3) = 2⁶, so 3x + 3 = 6 and x = **1**, choice A. Check: 4 · 16 = 64. Choice C comes from moving the 3 the wrong way (3x = 9), choice D is the exponent in 64 = 2⁶ rather than x, and choice E solves 3x = 1.
:::

:::dikkat Common trap: linear versus exponential change
"Increases by 5% each year" is exponential: multiply by 1.05 each year. "Increases by 5 units each year" is linear: add 5 each year. Over many periods, adding a percent of the *original* value (simple growth) underestimates compound growth. On the SAT, a table with equal ratios between consecutive outputs signals an exponential model; equal differences signal a linear model.
:::

## 6. Radical, Rational and Absolute Value Equations

### Radical equations

Isolate the radical, then square both sides. Squaring can create **extraneous solutions** — values that satisfy the squared equation but not the original one, usually because a square root cannot be negative. Always substitute back.

:::ornek Example 9 — Extraneous solution
What is the set of all solutions of √(2x + 3) = x?
A) {−1}
B) {3}
C) {−1, 3}
D) {1, −3}
E) There are no real solutions.
---
Square both sides: 2x + 3 = x², so x² − 2x − 3 = 0 and (x − 3)(x + 1) = 0, giving x = 3 or x = −1. Check: x = 3 gives √9 = 3, which is true. x = −1 gives √1 = 1, but the right side is −1, so it is extraneous. The solution set is **{3}**, choice B. Choice C forgets to check.
:::

### Rational equations

Multiply both sides by the least common denominator to clear fractions, solve, then **exclude** any value that makes an original denominator zero. Sometimes every candidate is excluded, and the equation has no solution.

:::ornek Example 10 — Rational equation with no solution
How many solutions does the equation x/(x − 3) − 2 = 3/(x − 3) have?
A) 0
B) 1
C) 2
D) 3
E) Infinitely many
---
Multiply every term by (x − 3): x − 2(x − 3) = 3, so −x + 6 = 3 and x = 3. But x = 3 makes the denominator x − 3 equal to zero, so it is not allowed. The equation has **0** solutions, choice A. Choice B accepts x = 3 without checking the domain.
:::

### Absolute value equations

|expression| = k with k > 0 splits into two cases: expression = k or expression = −k. If k < 0 there is no solution, because an absolute value is never negative. For example |2x − 1| = 7 gives 2x − 1 = 7 (x = 4) or 2x − 1 = −7 (x = −3).

Exam tip: For radical and rational equations, a quick Desmos graph of both sides shows immediately how many real intersections exist, which protects you from extraneous answers.

## 7. Polynomials

### Remainder and factor theorems

- **Remainder theorem:** When a polynomial p(x) is divided by x − a, the remainder is p(a).
- **Factor theorem:** x − a is a factor of p(x) if and only if p(a) = 0. Equivalently, a is a zero of p and the graph of y = p(x) crosses or touches the x-axis at x = a.

Be careful with signs: the factor x + 2 corresponds to the zero x = −2.

:::ornek Example 11 — Which is a factor?
The polynomial p is defined by p(x) = x³ + 2x² − 5x − 6. Which of the following is a factor of p(x)?
A) x − 1
B) x + 2
C) x − 3
D) x − 6
E) x + 3
---
Test the zero that corresponds to each choice. p(1) = 1 + 2 − 5 − 6 = −8; p(−2) = −8 + 8 + 10 − 6 = 4; p(3) = 27 + 18 − 15 − 6 = 24; p(6) = 216 + 72 − 30 − 6 = 252; p(−3) = −27 + 18 + 15 − 6 = 0. Only **x + 3** gives a zero remainder, choice E. (In fact p(x) = (x + 3)(x + 1)(x − 2).)
:::

### Zeros and graphs of polynomials

If p(x) = (x − 1)²(x + 4), the zeros are 1 and −4. A factor that appears an even number of times (like (x − 1)²) makes the graph **touch** the x-axis and turn back; an odd number of times makes it **cross**. The end behavior depends on the leading term: for a positive leading coefficient and odd degree, the graph falls to the left and rises to the right.

## 8. Function Notation, Composition and Transformations

### Composition

f(g(x)) means "apply g first, then apply f to the result". Work from the inside out. In general f(g(x)) ≠ g(f(x)).

### Transformations

| New function | Effect on the graph of y = f(x) |
|---|---|
| f(x) + k | shift up k units |
| f(x) − k | shift down k units |
| f(x − h) | shift right h units |
| f(x + h) | shift left h units |
| −f(x) | reflect over the x-axis |
| f(−x) | reflect over the y-axis |
| a·f(x), a > 1 | vertical stretch by a factor of a |

The horizontal shifts feel "backwards": inside the parentheses, minus moves right.

:::ornek Example 12 — Transforming a vertex
The graph of y = f(x) is a parabola with vertex (1, 4). The function g is defined by g(x) = f(x + 2) − 3. What is the vertex of the graph of y = g(x)?
A) (3, 1)
B) (−1, 7)
C) (−1, 1)
D) (3, 7)
E) (−2, −3)
---
f(x + 2) shifts the graph 2 units left, and − 3 shifts it 3 units down. The vertex moves from (1, 4) to (1 − 2, 4 − 3) = **(−1, 1)**, choice C. Choice A shifts right instead of left; choice B adds 3 instead of subtracting it.
:::

:::ornek Example 13 — Composition from a table
The table gives selected values of functions f and g.

| x | f(x) | g(x) |
|---|---|---|
| 1 | 4 | 3 |
| 2 | 1 | 3 |
| 3 | 2 | 2 |

What is the value of f(g(3))?
A) 1
B) 2
C) 3
D) 4
E) 6
---
Work from the inside out. In the row x = 3, g(3) = 2. Then find f(2) in the row x = 2: f(2) = **1**, choice A. Choice C is g(f(3)) = g(2) = 3, the composition in the wrong order. Choice D is f(3) · g(3) = 4, a product instead of a composition, and choice B stops after the inner step.
:::

## 9. Summary Table

| Topic | Key fact | Fast method |
|---|---|---|
| Equivalent expressions | match coefficients of like powers | expand one side; plug in x = 2 to check |
| Factoring | GCF, special products, ac method | a² − b² = (a − b)(a + b) |
| Quadratic solutions | x = (−b ± √D)/(2a) | discriminant D for the number of solutions |
| Roots | sum −b/a, product c/a | avoid solving fully |
| Parabola | vertex at x = −b/(2a); vertex form shows (h, k) | Desmos: click the vertex |
| Exponential | a·bᵗ, b = 1 ± r | identify period from the exponent |
| Radical equations | square, then check | discard extraneous roots |
| Rational equations | clear denominators; exclude zeros | check domain |
| Polynomials | p(a) = remainder; p(a) = 0 ⇔ (x − a) factor | test the matching zero |
| Transformations | f(x − h) + k: right h, up k | move key points |

:::akilda Key takeaways
- Advanced Math is about a third of SAT Math: rewriting, solving and interpreting nonlinear relationships.
- Equivalent expressions are about coefficients; solutions are about specific values.
- The discriminant counts real solutions; −b/a and c/a give their sum and product.
- In a(x − h)² + k the vertex is (h, k); in a(x − r)(x − s) the zeros are r and s.
- Exponential models multiply by a constant factor; identify the factor and its time period.
- Square both sides only with a check for extraneous solutions; never divide by zero.
- f(x − h) moves the graph right; f(x) + k moves it up.
:::

## 10. Question Types and Strategies

1. **"Which expression is equivalent to…?"** Expand or factor; if the algebra is long, substitute a test value (x = 2 or x = 3) into the original and each choice. Avoid x = 0 and x = 1, which make many expressions agree by coincidence.
2. **"What is the value of the constant k?"** Expand and match coefficients, or use a condition: a discriminant equal to zero, a zero remainder, or a known root.
3. **Solve a quadratic.** Factor when possible; otherwise use the formula. If the choices contain radicals, the formula is expected. Simplify radicals (√20 = 2√5) to match the choices.
4. **Graph and features.** Know which form shows which feature. On the digital SAT, type the function into Desmos to see zeros, vertex and intercepts directly.
5. **Exponential interpretation.** Identify the initial value (a), the factor (b), and the period (from the exponent). Convert the factor into a percent change.
6. **Linear versus exponential.** Compare differences and ratios in a table; constant differences mean linear, constant ratios mean exponential.
7. **Nonlinear systems.** Substitute the linear equation into the nonlinear one to obtain a quadratic; the discriminant tells you whether the line misses, touches or crosses the curve.
8. **Radical, rational, absolute value.** Solve, then check every candidate in the original equation.
9. **Function notation and transformations.** Work inside out for compositions; move key points (vertex, intercepts) for transformations.
10. **Student-produced responses (SAT).** Many Advanced Math items on the real test require you to enter a number. In this app they appear with five choices, but always compute the exact value first, then compare.

### Strategies that save time

- **Structure first:** look for a difference of squares, a perfect square or a common base before expanding.
- **Plug in the answer choices** for equations; start with the simplest-looking value.
- **Use Desmos to confirm**, especially for "how many solutions" and maximum/minimum questions.
- **Write the vertex formula** −b/(2a) automatically for any max/min question in standard form.
- **Reread the question:** "the x-coordinate of the vertex", "the maximum value", "the sum of the solutions" and "the positive solution" are four different answers for the same parabola.

Exam tip: Advanced Math distractors are usually the results of predictable errors: a sign error in a shift, forgetting the middle term of a square, or accepting an extraneous root. When you find your answer among the choices, ask which error each nearby choice represents; if you can name it, your answer is very likely right.

:::dayanak Sources and references
This explanation was written independently for exam preparation. Content scope follows the College Board's published descriptions of the digital SAT Math section (Assessment Framework for the Digital SAT Suite and SAT Suite Math specifications: Advanced Math domain) and ACT's published descriptions of the ACT Mathematics test (Preparing for the ACT and ACT test enhancement materials). Section lengths, timing and question formats may change; check the current official guides from the College Board and ACT before test day. All examples and questions are original and are not taken from official tests.
:::
