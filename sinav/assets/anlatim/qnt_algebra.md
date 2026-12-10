:::bilgi What you will learn
- How algebra appears in GRE Quantitative Reasoning and in GMAT Focus Edition Quantitative Reasoning
- Simplifying expressions, the three essential identities and factoring
- Linear equations, word translation and systems of two equations (including "no solution" systems)
- Quadratic equations: factoring, the quadratic formula, the discriminant, sum and product of roots
- Linear inequalities, ranges of expressions and absolute value equations and inequalities
- Exponential equations with a common base
- Functions: notation, composition, domain, linear functions and "strange operations"
- Arithmetic, geometric, recursive and repeating sequences
:::

## 1. Algebra on the GRE and the GMAT

Algebra is one of the four content areas of the GRE Quantitative Reasoning measure. ETS lists topics such as operations with exponents, factoring and simplifying algebraic expressions, relations and functions, linear and quadratic equations and inequalities, simultaneous equations, setting up equations for word problems, and coordinate geometry. On the GMAT Focus Edition, GMAC describes the Quantitative Reasoning section as measuring arithmetic and algebra, through Problem Solving questions answered without a calculator.

The algebra on these tests is high-school level, but the questions are designed to reward insight over routine. Many questions can be solved in three lines if you notice a structure (a difference of squares, a combination of equations that gives x + y directly, a sign that forces a case split) and in fifteen lines if you do not. Others punish a single careless step, such as dividing by a variable that might be zero or forgetting to reverse an inequality. This chapter focuses on both: the techniques and the traps.

Exam tip: Before solving for each variable separately, look at what the question actually asks for. "What is x + y?" or "What is x² − 9y²?" often has a shortcut.

## 2. Expressions, identities and factoring

### Distributing and combining like terms

Distribute every factor to every term inside the parentheses, and carry the sign with the factor: 3(2x − 4) − 2(x − 5) = 6x − 12 − 2x + 10 = 4x − 2. The most common error is treating −2(x − 5) as −2x − 10. Like terms have exactly the same variables raised to the same powers: 3x²y and −5x²y combine; 3x²y and 3xy² do not.

### The three identities

| Identity | Example |
|---|---|
| (a + b)² = a² + 2ab + b² | (x + 3)² = x² + 6x + 9 |
| (a − b)² = a² − 2ab + b² | (2y − 1)² = 4y² − 4y + 1 |
| a² − b² = (a + b)(a − b) | x² − 9y² = (x + 3y)(x − 3y) |

These identities are tested in both directions. If a question gives x² + y² and xy, then (x + y)² = x² + y² + 2xy is available immediately. If it gives x + 3y and x − 3y, the product is x² − 9y². Notice that (a + b)² is **not** a² + b²; the missing middle term 2ab is a favourite trap.

### Factoring quadratics

To factor x² + bx + c, find two numbers whose product is c and whose sum is b. For x² − x − 6, the numbers −3 and 2 give (x − 3)(x + 2). When the leading coefficient is not 1, factor out a common factor first or use grouping. Factoring also simplifies rational expressions: (x² − x − 6)/(x² − 9) = (x − 3)(x + 2) / [(x − 3)(x + 3)] = (x + 2)/(x + 3), for x ≠ ±3. You may cancel common *factors*, never individual terms.

:::ornek Example 1 — Linear equation with fractions
If x/3 + x/4 = 14, what is the value of x?
A) 12
B) 18
C) 24
D) 28
E) 42
---
Multiply every term by the common denominator 12: 4x + 3x = 168, so 7x = 168 and x = 24. Check: 24/3 + 24/4 = 8 + 6 = 14. Choice E (42) results from multiplying only the left side by 3. **Answer: C.**
:::

Exam tip: Clear fractions by multiplying every term (including the right side) by the least common denominator. Then check your answer by substitution; it takes ten seconds.

## 3. Linear equations and systems

### Solving one equation

Perform the same operation on both sides until the variable stands alone. Translate words precisely: "five less than twice a number" is 2n − 5 (not 5 − 2n); "the sum of a number and 3, multiplied by 4" is 4(n + 3); "x is 3 more than y" is x = y + 3.

### Systems of two equations

Two standard methods:

- **Substitution:** solve one equation for one variable and substitute into the other.
- **Elimination:** multiply equations by constants so that adding or subtracting them removes a variable.

On these tests, also look for **direct combination**. If 2a + 3b = 11 and 3a + 2b = 9, adding gives 5a + 5b = 20, so a + b = 4 immediately; subtracting gives b − a = 2.

### Number of solutions

Two linear equations in two variables can have exactly one solution (lines intersect), no solution (parallel distinct lines: coefficients proportional, constants not) or infinitely many solutions (the same line: everything proportional). For 2x + 3y = 5 and 4x + ky = 7, the coefficients are proportional when k = 6, but 7 is not 2 × 5, so there is no solution.

:::ornek Example 2 — System of equations
If 3x + 2y = 19 and x − y = 3, what is x + y?
A) 5
B) 7
C) 9
D) 11
E) 13
---
From the second equation, x = y + 3. Substitute: 3(y + 3) + 2y = 19, so 5y = 10, y = 2 and x = 5. Therefore x + y = 7. Choice A gives x alone. **Answer: B.**
:::

:::ornek Example 3 — Combination shortcut
If 2a + 3b = 11 and 3a + 2b = 9, what is the value of a + b?
A) 2
B) 4
C) 5
D) 10
E) 20
---
Add the equations: 5a + 5b = 20, so a + b = 4. (Solving fully gives a = 1, b = 3, which confirms it.) Choice E stops at 5a + 5b. **Answer: B.**
:::

Exam tip: When two equations are "mirror images" (coefficients swapped), add and subtract them; the sum and difference usually give what you need.

## 4. Quadratic equations

### Methods

1. Move everything to one side so the equation equals zero.
2. Factor if possible: (x − r)(x − s) = 0 gives x = r or x = s.
3. Otherwise use the quadratic formula: x = [−b ± √(b² − 4ac)] / (2a).

The **discriminant** b² − 4ac decides how many real roots there are: positive → two, zero → one (a perfect square such as (x + 4)²), negative → none. For x² + bx + c = 0, the roots add up to −b and multiply to c. These facts let you answer "sum of the solutions" questions without finding the solutions.

### Never divide by a variable

If x² = 4x, dividing by x gives x = 4 and loses the solution x = 0. Instead write x² − 4x = 0, factor as x(x − 4) = 0, and get x = 0 or x = 4. In a Quantitative Comparison question, the lost solution is exactly what makes the answer "cannot be determined".

:::ornek Example 4 — Distance between the roots
What is the positive difference between the two solutions of x² − 2x − 15 = 0?
A) 2
B) 5
C) 8
D) 15
E) 18
---
Factor: (x − 5)(x + 3) = 0, so x = 5 or x = −3. The positive difference is 5 − (−3) = 8. Choice A (2) is the sum of the roots (5 + (−3)), not their difference; choice D (15) is the absolute value of their product. **Answer: C.**
:::

:::ornek Example 5 — Quantitative Comparison with the discriminant
Quantity A: the number of real solutions of x² + 4x + 5 = 0
Quantity B: the number of real solutions of x² − 6x + 9 = 0
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Both quantities are equal to 2.
---
For A, the discriminant is 4² − 4(1)(5) = 16 − 20 = −4 < 0, so there are no real solutions: Quantity A = 0. For B, the discriminant is 36 − 36 = 0, so there is exactly one solution (x² − 6x + 9 = (x − 3)²): Quantity B = 1. B is greater. **Answer: B.**
:::

:::dikkat Common trap: dividing away a solution
Dividing both sides by x, by (x − 2) or by any expression that might be zero removes solutions. Factor instead. In Quantitative Comparison questions, a hidden solution x = 0 is one of the most common reasons why the correct answer is "cannot be determined".
:::

Exam tip: For "sum of the roots" or "product of the roots", use −b and c (when the leading coefficient is 1) and skip the solving.

## 5. Inequalities and absolute value

### Linear inequalities

Solve like equations, with one extra rule: multiplying or dividing both sides by a negative number reverses the inequality sign. From −3x + 5 > 17 we get −3x > 12 and then x < −4. Also be careful when a variable's sign is unknown: you cannot multiply both sides of an inequality by x unless you know whether x is positive or negative.

### Ranges of expressions

If −2 ≤ x ≤ 3 and 1 ≤ y ≤ 4, then:

- the largest value of x + y is 3 + 4 = 7 and the smallest is −2 + 1 = −1;
- the largest value of x − y is 3 − 1 = 2 (largest x, smallest y) and the smallest is −2 − 4 = −6;
- for a product, test all four combinations of the endpoints, because signs can flip.

### Absolute value

|x| is the distance from x to 0, and |x − a| is the distance from x to a. This geometric reading makes inequalities easy:

| Statement | Meaning |
|---|---|
| \|x − a\| = k (k > 0) | x = a − k or x = a + k |
| \|x − a\| < k | a − k < x < a + k |
| \|x − a\| > k | x < a − k or x > a + k |

When the other side of an equation contains a variable, solve both cases and check each candidate in the original equation, because one case may produce an extraneous solution.

:::ornek Example 6 — Inequality with a negative coefficient
What is the least integer x that satisfies 5 − 2x ≤ 11?
A) −4
B) −3
C) −2
D) 3
E) 8
---
Subtract 5: −2x ≤ 6. Divide by −2 and reverse the sign: x ≥ −3. The least integer that satisfies this is −3. Choice D (3) forgets the negative sign, and choice A comes from failing to reverse the inequality (x ≤ −3 has no least value, but a careless solver picks −4). **Answer: B.**
:::

:::ornek Example 7 — Absolute value equation with a variable on both sides
What is the sum of all solutions of |3x + 1| = 2x + 9?
A) −2
B) 4
C) 6
D) 8
E) 10
---
Case 1: 3x + 1 = 2x + 9 gives x = 8; check: |25| = 25 and 2(8) + 9 = 25. Valid. Case 2: 3x + 1 = −(2x + 9) gives 5x = −10, so x = −2; check: |−5| = 5 and 2(−2) + 9 = 5. Valid. The sum is 8 + (−2) = 6. **Answer: C.**
:::

:::ornek Example 8 — Range of a product
If −3 ≤ a ≤ 2 and −1 ≤ b ≤ 4, what is the least possible value of ab?
A) −12
B) −8
C) −3
D) −2
E) 3
---
Test the endpoint combinations: (−3)(−1) = 3, (−3)(4) = −12, (2)(−1) = −2, (2)(4) = 8. The least value is −12. Choice D (−2) uses only the upper bound of a, and choice E (3) multiplies the two lower bounds, a common but wrong shortcut: with negative numbers, the smallest product comes from a large negative times a large positive. **Answer: A.**
:::

Exam tip: Read absolute value as distance on a number line. |x − 4| < 3 means "x is within 3 of 4", so 1 < x < 7.

## 6. Exponential equations

When the unknown is in an exponent, rewrite both sides as powers of the same prime and set the exponents equal. For example, 9ˣ = 27ˣ⁻¹ becomes 3²ˣ = 3³⁽ˣ⁻¹⁾, so 2x = 3x − 3 and x = 3. This works because, for a base other than 0, 1 and −1, equal powers mean equal exponents.

:::ornek Example 9 — Common base
If 2ˣ × 4ˣ⁺¹ = 64, what is x?
A) 2/3
B) 1
C) 4/3
D) 2
E) 3
---
Write everything in base 2: 4ˣ⁺¹ = 2²ˣ⁺² and 64 = 2⁶. So 2ˣ⁺²ˣ⁺² = 2⁶, giving 3x + 2 = 6 and x = 4/3. Choice D comes from writing 4ˣ⁺¹ as 2ˣ⁺² (forgetting to double the whole exponent). **Answer: C.**
:::

Exam tip: Memorise small powers: 2¹⁰ = 1024, 3⁵ = 243, 5⁴ = 625. Recognising them instantly is how you find the common base.

## 7. Functions

### Notation and evaluation

f(x) is a rule that assigns one output to each input. f(−1) means "replace every x by (−1)", parentheses included: for f(x) = x² − 4x + 1, f(−1) = 1 + 4 + 1 = 6. A function may also be defined in disguise: if f(x + 1) = 3x − 2, then f(5) requires x + 1 = 5, that is x = 4, and f(5) = 10.

### Composition

f(g(x)) means apply g first, then f. With f(x) = 2x + 1 and g(x) = x², f(g(3)) = f(9) = 19, but g(f(3)) = g(7) = 49. Order matters.

### Domain

The domain is the set of allowed inputs. Exclude any value that makes a denominator zero or makes the expression under an even root negative. For f(x) = √(x − 3)/(x − 5), the domain is x ≥ 3 with x ≠ 5.

### Linear functions and rate of change

A linear function f(x) = mx + b changes by the same amount m for each unit increase in x. Two values are enough to find it: from f(2) = 7 and f(5) = 16, m = 9/3 = 3 and b = 1.

### Strange operations

Both exams sometimes define a new symbol, such as a ◆ b = ab − a + b. Treat it exactly like a function of two inputs: substitute, and evaluate inner parentheses first.

:::ornek Example 10 — Composition
If f(x) = x² − 3 and g(x) = 2x + 1, what is g(f(2))?
A) 1
B) 3
C) 9
D) 22
E) 25
---
Inside first: f(2) = 4 − 3 = 1. Then g(1) = 2(1) + 1 = 3. Choice D is f(g(2)) = f(5) = 22, the reverse order. **Answer: B.**
:::

:::ornek Example 11 — Function defined in disguise
If f(x + 1) = 3x − 2 for all x, what is f(5)?
A) 7
B) 10
C) 13
D) 15
E) 18
---
Find the input that produces 5 inside the parentheses: x + 1 = 5, so x = 4. Then f(5) = 3(4) − 2 = 10. Choice C substitutes 5 directly into 3x − 2. **Answer: B.**
:::

:::ornek Example 12 — Defined operation
For all numbers a and b, a ◆ b = ab − a + b. What is 3 ◆ (2 ◆ 4)?
A) 13
B) 27
C) 34
D) 37
E) 40
---
Inner operation first: 2 ◆ 4 = 8 − 2 + 4 = 10. Then 3 ◆ 10 = 30 − 3 + 10 = 37. **Answer: D.**
:::

:::dikkat Common trap: f(a + b) is not f(a) + f(b)
For most functions, f(a + b) ≠ f(a) + f(b) and f(2x) ≠ 2f(x). For example, with f(x) = x², f(3 + 4) = 49, but f(3) + f(4) = 25. Only linear functions through the origin (f(x) = mx) behave additively. Always substitute; never "distribute" a function.
:::

Exam tip: Write the substituted expression with brackets before simplifying, especially when the input is negative or an expression.

## 8. Sequences

### Arithmetic sequences

Each term is the previous term plus a constant difference d: aₙ = a₁ + (n − 1)d. The sum of the first n terms is n(a₁ + aₙ)/2. Two terms determine the sequence: if a₅ = 17 and a₁₂ = 45, then 7d = 28, d = 4 and a₁ = 1.

### Geometric sequences

Each term is the previous term times a constant ratio r: aₙ = a₁rⁿ⁻¹. If the 3rd term is 12 and the 6th is 96, then r³ = 8, r = 2 and a₁ = 3.

### Recursive and repeating sequences

A recursive rule such as aₙ = 3aₙ₋₁ − 1 is computed step by step. A repeating pattern (2, 5, 9, 2, 5, 9, ...) is handled with division and remainders: the 50th term has position 50 = 3 × 16 + 2 in the cycle, so it equals the 2nd term, 5.

:::ornek Example 13 — Arithmetic sequence from two terms
In an arithmetic sequence, the 5th term is 17 and the 12th term is 45. What is the 30th term?
A) 113
B) 117
C) 120
D) 121
E) 125
---
From the 5th to the 12th term there are 7 steps: 7d = 45 − 17 = 28, so d = 4. Then a₁ = 17 − 4 × 4 = 1 and a₃₀ = 1 + 29 × 4 = 117. Choice D uses 30 steps instead of 29. **Answer: B.**
:::

Exam tip: In sequence questions count *steps*, not terms: from term m to term n there are n − m steps.

## 9. Summary table

| Topic | Key idea |
|---|---|
| Expressions | distribute signs; cancel factors, never terms |
| Identities | (a ± b)², a² − b² = (a + b)(a − b) |
| Systems | eliminate, substitute or combine directly |
| No solution | proportional coefficients, non-proportional constants |
| Quadratics | set to zero, factor; discriminant b² − 4ac |
| Roots of x² + bx + c | sum −b, product c |
| Inequalities | negative multiplier reverses the sign |
| Absolute value | distance: \|x − a\| < k ⇔ a − k < x < a + k |
| Exponential equations | common base, equal exponents |
| Functions | substitute with brackets; inside first in compositions |
| Sequences | aₙ = a₁ + (n − 1)d; aₙ = a₁rⁿ⁻¹ |

:::akilda Key takeaways
- Look at what is asked; often a combination such as x + y or xy can be found directly.
- Never divide by an expression that could be zero; factor instead.
- Reverse the inequality when multiplying or dividing by a negative number.
- Absolute value equations have two cases; check both in the original equation.
- In functions, substitute carefully and evaluate compositions from the inside out.
- In sequences, count steps (n − 1), not terms.
:::

## 10. Question types and strategies

**Quantitative Comparison (GRE).** Treat the comparison like an inequality with an unknown sign. You may add or subtract the same expression on both sides, or multiply and divide by a known positive quantity, but never by a variable of unknown sign. Solve any given equation completely before comparing: x² = 4x has two solutions, and they may lead to different relationships. If the quantities depend on a variable, test several values, including 0, negatives and fractions.

**Problem Solving / multiple choice (GRE and GMAT).** Three techniques save time. *Back-solving*: plug the answer choices into the equation, starting with the middle value. *Picking numbers*: when choices contain variables, choose simple values (avoid 0 and 1, which make many expressions equal) and test each choice. *Structural shortcuts*: identities, sum and product of roots, adding mirror-image equations.

**Numeric Entry (GRE, adapted here to five options).** Solve without looking at the options first. Reduce fractions, respect rounding instructions and enter the quantity asked for, not an intermediate result such as x when the question asks for x + y.

**Word translation.** Define your variable in writing ("let n = the smaller number"), translate sentence by sentence, and check that the answer is sensible. GMAT Focus questions frequently present algebra as a short business scenario; the underlying equation is usually linear or a simple system.

Exam tip: After solving, reread the last line of the question. A large share of algebra errors are correct solutions to a different question (x instead of 2x, the larger root instead of the sum).

:::dayanak Sources and references
- ETS, GRE General Test: Quantitative Reasoning content description and test structure pages (official GRE website), consulted for content areas and question formats.
- ETS, Math Review for the GRE General Test (official preparation material), algebra chapter.
- GMAC, GMAT Focus Edition exam overview and exam content pages (gmac.com, mba.com), consulted for the Quantitative Reasoning section description and calculator policy.
- All examples and questions are original and written for this app; no official test questions are reproduced. Check the current official guides for any changes to the test format.
:::
