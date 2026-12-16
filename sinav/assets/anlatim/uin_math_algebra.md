:::bilgi What you will learn
- How the algebra units of the NTA JEE Main syllabus are examined, and how JEE Advanced and GATE extend them
- Complex numbers: algebra of a + ib, modulus, argument, conjugate, polar form and cube roots of unity
- Quadratic equations: relations between roots and coefficients, the discriminant, symmetric functions of roots
- Arithmetic and geometric progressions, means and the AM–GM inequality
- Permutations and combinations, including arrangements with repetition and distributions
- The binomial theorem: general term, middle term, constant term and remainders
- Matrices and determinants: inverse, adjoint, solving linear systems, eigenvalues
- Probability: addition and multiplication rules, conditional probability, Bayes' theorem, random variables
:::

## 1. Algebra in JEE Main, JEE Advanced and GATE

The NTA syllabus for JEE Main Paper 1 lists mathematics in fourteen units. Six of them form what this lesson calls "algebra": complex numbers and quadratic equations, matrices and determinants, permutations and combinations, binomial theorem, sequences and series, and the probability part of statistics and probability. In recent sessions the mathematics section has had 25 questions: multiple-choice questions in Section A and numerical-value questions in Section B, with negative marking. Pattern details have changed between sessions, so always check the current NTA information bulletin before the exam.

Since 2024 the JEE Main syllabus has been trimmed. Topics such as mathematical induction, square roots of complex numbers, properties of binomial coefficients and the binomial distribution as Bernoulli trials are no longer listed for Main, but they remain fair game for JEE Advanced, whose syllabus is set by the organising IIT. GATE engineering mathematics (for most engineering papers) tests linear algebra (rank, systems, eigenvalues), probability and statistics, so the matrix and probability sections below are directly useful for GATE as well.

What links these topics is a habit of mind: **do not compute what you can deduce**. JEE questions are designed so that a symmetric identity, a periodicity or a structural property (trace, determinant, complement) replaces long arithmetic. The sections below show that habit topic by topic, using NCERT notation.

Exam tip: In numerical-value questions there are no options to check against, so verify every algebraic answer with a quick special case (for example, substitute actual roots).

## 2. Complex Numbers

A complex number is z = x + iy with x = Re z, y = Im z and i² = −1. Its **conjugate** is z̄ = x − iy, its **modulus** is |z| = √(x² + y²), and z·z̄ = |z|². Division is done by multiplying numerator and denominator by the conjugate of the denominator.

### Powers of i

Because i¹ = i, i² = −1, i³ = −i, i⁴ = 1, the powers repeat in a cycle of 4. To find iⁿ, divide n by 4 and use the remainder. The sum of any four consecutive powers of i is 0.

### Argument and polar form

On the Argand plane z = x + iy is the point (x, y). Writing r = |z| and θ = arg z gives the polar form z = r(cos θ + i sin θ). The **principal argument** lies in (−π, π]. Find the reference angle α = tan⁻¹|y/x| and then place it by quadrant:

| Quadrant of z | Principal argument |
|---|---|
| First (x > 0, y > 0) | α |
| Second (x < 0, y > 0) | π − α |
| Third (x < 0, y < 0) | −(π − α) |
| Fourth (x > 0, y < 0) | −α |

Useful facts: |z₁z₂| = |z₁||z₂|, arg(z₁z₂) = arg z₁ + arg z₂ (adjusted by 2π if needed), and |z₁ − z₂| is the distance between the two points. So |z − 1| = |z + 1| describes points equidistant from 1 and −1: the imaginary axis.

### Cube roots of unity

The roots of z³ = 1 are 1, ω and ω², where ω = (−1 + i√3)/2. They satisfy ω³ = 1 and 1 + ω + ω² = 0. The second identity is the key: it lets you replace 1 + ω by −ω² and 1 + ω² by −ω.

:::ornek Example 1 — Simplifying a quotient
If z = (1 + i)/(1 − i), what is z^100?
A) −1
B) 1
C) i
D) 2^50
E) −i
---
Multiply by (1 + i)/(1 + i): z = (1 + i)²/(1 − i²) = 2i/2 = i. Then z^100 = i^100 = (i⁴)^25 = 1. **Answer: B.** Option D wrongly assumes |z| > 1; since |1 + i| = |1 − i|, the modulus of z is exactly 1.
:::

:::ornek Example 2 — Cube roots of unity
If ω is a non-real cube root of unity, what is (1 − ω + ω²)(1 + ω − ω²)?
A) 0
B) 1
C) 2
D) 4
E) −4
---
Since 1 + ω² = −ω, the first factor is −ω − ω = −2ω. Since 1 + ω = −ω², the second factor is −2ω². The product is 4ω³ = 4. **Answer: D.** Students who expand without using 1 + ω + ω² = 0 usually make sign errors and land on −4.
:::

:::dikkat Common trap
The principal argument is not simply tan⁻¹(y/x). For z = −1 + i√3, tan⁻¹(√3/(−1)) would give −π/3 on a calculator, but the point lies in the second quadrant, so arg z = 2π/3. Always draw the point first.
:::

Exam tip: Locus questions (|z − a| = |z − b|, |z − a| = r) are geometry in disguise: translate them into a perpendicular bisector or a circle before calculating.

## 3. Quadratic Equations

For ax² + bx + c = 0 (a ≠ 0) the roots are x = [−b ± √D]/(2a), where D = b² − 4ac. If the coefficients are real:

- D > 0: two real, distinct roots
- D = 0: two equal real roots, x = −b/(2a)
- D < 0: two non-real complex conjugate roots

If a, b, c are rational and D is a perfect square, the roots are rational.

### Vieta's relations and symmetric functions

The sum of roots is α + β = −b/a and the product is αβ = c/a. Any expression unchanged when α and β swap can be written using these two numbers:

| Expression | In terms of s = α + β and p = αβ |
|---|---|
| α² + β² | s² − 2p |
| α³ + β³ | s³ − 3ps |
| (α − β)² | s² − 4p |
| 1/α + 1/β | s/p |

The quadratic with roots α and β is x² − sx + p = 0. For higher powers use a recurrence: if α and β satisfy x² = px + q, then Sₙ = αⁿ + βⁿ satisfies Sₙ = pSₙ₋₁ + qSₙ₋₂.

:::ornek Example 3 — Symmetric function of roots
If α and β are the roots of x² − 5x + 3 = 0, what is α³ + β³?
A) 80
B) 125
C) 110
D) 50
E) 98
---
s = 5, p = 3. α³ + β³ = s³ − 3ps = 125 − 45 = 80. **Answer: A.** Option B forgets the correction term, option C subtracts only ps = 15, and option D subtracts 3s² = 75 instead of 3ps.
:::

:::ornek Example 4 — Condition on the discriminant
For how many integer values of k does x² + 2kx + 9 = 0 have non-real roots?
A) 3
B) 4
C) 5
D) 6
E) 7
---
Non-real roots need D < 0: 4k² − 36 < 0, so k² < 9 and −3 < k < 3. The integers are −2, −1, 0, 1, 2: five values. **Answer: C.** Including ±3 (where D = 0, equal real roots) gives 7.
:::

Exam tip: When a question asks for a combination of roots, write down s and p first; solving for the roots themselves is almost always slower.

## 4. Sequences and Series

An **arithmetic progression** (AP) has a constant difference d: aₙ = a + (n − 1)d and Sₙ = (n/2)[2a + (n − 1)d] = (n/2)(first + last). A **geometric progression** (GP) has a constant ratio r: aₙ = arⁿ⁻¹ and Sₙ = a(rⁿ − 1)/(r − 1) for r ≠ 1. If |r| < 1, the infinite sum is S∞ = a/(1 − r).

For any sequence, aₙ = Sₙ − Sₙ₋₁. If Sₙ is a quadratic in n with no constant term, the sequence is an AP whose common difference is twice the coefficient of n².

### Means and the AM–GM inequality

For positive numbers a and b, the arithmetic mean is A = (a + b)/2 and the geometric mean is G = √(ab), with A ≥ G and equality only when a = b. If A and G are known, a and b are the roots of x² − 2Ax + G² = 0. The inequality is the fastest route to minimum values: for positive u, u + 1/u ≥ 2.

:::ornek Example 5 — Minimum value through AM–GM
What is the minimum value of 9 tan²θ + 4 cot²θ, for θ where both are defined?
A) 6
B) 12
C) 13
D) 36
E) 5
---
Both terms are positive. By AM–GM, 9 tan²θ + 4 cot²θ ≥ 2√(9 tan²θ · 4 cot²θ) = 2√36 = 12, since tan θ · cot θ = 1. Equality holds when 9 tan²θ = 4 cot²θ, i.e. tan²θ = 2/3, which is achievable. **Answer: B.** Option A is the GM, not twice it.
:::

:::ornek Example 6 — Term from the sum formula
The sum of the first n terms of a sequence is 2n² + 3n. Which statement is true?
A) It is a GP with ratio 2
B) It is an AP with common difference 2
C) It is an AP with common difference 4 and first term 5
D) It is an AP with first term 3
E) It is neither an AP nor a GP
---
aₙ = Sₙ − Sₙ₋₁ = 2(2n − 1) + 3 = 4n + 1. So a₁ = 5, a₂ = 9, a₃ = 13: an AP with d = 4. **Answer: C.** Option D takes the coefficient of n as the first term.
:::

Exam tip: In a GP question, check |r| < 1 before writing S∞; if |r| ≥ 1 the infinite sum does not exist and that may be exactly what the question tests.

## 5. Permutations and Combinations

The **fundamental principle of counting** says that if one task can be done in m ways and a second, independent task in n ways, both can be done in mn ways. From it:

- P(n, r) = n!/(n − r)!: ordered arrangements of r objects from n distinct objects
- C(n, r) = n!/[r!(n − r)!]: unordered selections; C(n, r) = C(n, n − r)
- Arrangements of n objects with p alike of one kind and q alike of another: n!/(p! q!)
- Circular arrangements of n distinct objects: (n − 1)!

### Restrictions and case splitting

Most JEE counting problems hide one restriction. Common strategies: fill the restricted place first (a first digit cannot be 0); split into cases (last digit 0 or non-zero); use the complement ("at least one" = total − "none"); and treat objects that must be together as a single block. For distributions of distinct objects into distinct boxes with none empty, use inclusion–exclusion: kⁿ − C(k, 1)(k − 1)ⁿ + C(k, 2)(k − 2)ⁿ − …

:::ornek Example 7 — Objects kept together
In how many ways can the letters of MOTHER be arranged so that the vowels O and E are always together?
A) 120
B) 240
C) 720
D) 360
E) 48
---
Treat OE as one block. Then there are 5 units (block, M, T, H, R), arranged in 5! = 120 ways, and the block can be OE or EO: 2 ways. Total 240. **Answer: B.** Option A forgets the internal order of the block; option C ignores the restriction.
:::

:::ornek Example 8 — Selection with "at least"
From 5 boys and 4 girls, a team of 3 is chosen with at least one girl. How many teams are possible?
A) 84
B) 10
C) 74
D) 80
E) 64
---
Total teams: C(9, 3) = 84. Teams with no girl: C(5, 3) = 10. At least one girl: 84 − 10 = 74. **Answer: C.** The direct count C(4, 1)·C(8, 2) = 112 is a classic overcount because the same team is counted more than once.
:::

:::dikkat Common trap
"Choose 1 girl first, then any 2 from the rest" overcounts teams with two or three girls. Whenever a condition says "at least", use the complement or split into exact cases (1 girl, 2 girls, 3 girls) that do not overlap.
:::

Exam tip: Decide at the start whether order matters. Committees, teams and hands of cards use C; numbers, words, seatings and rankings use P or factorials.

## 6. Binomial Theorem

For a positive integer n, (a + b)ⁿ = Σ C(n, r)aⁿ⁻ʳbʳ, r = 0 to n. The expansion has n + 1 terms and the general term is T(r+1) = C(n, r)aⁿ⁻ʳbʳ.

- **Specific power or constant term**: write the power of x in T(r+1) as a function of r and solve.
- **Middle term**: if n is even, the single middle term is T(n/2 + 1); if n is odd, there are two, T((n+1)/2) and T((n+3)/2).
- **Remainders of large powers**: rewrite the base as (multiple of m ± 1) and expand, or find a small power congruent to ±1.

:::ornek Example 9 — Constant term
What is the term independent of x in (2x − 1/x²)⁶?
A) 240
B) −240
C) 160
D) 60
E) −160
---
T(r+1) = C(6, r)(2x)^(6−r)(−1/x²)^r = C(6, r)2^(6−r)(−1)^r x^(6 − 3r). Constant term: 6 − 3r = 0, r = 2. T₃ = C(6, 2)·2⁴·(−1)² = 15 × 16 = 240. **Answer: A.** The sign is positive because r is even; −240 forgets that.
:::

:::ornek Example 10 — Remainder
What is the remainder when 2^100 is divided by 7?
A) 1
B) 4
C) 2
D) 6
E) 3
---
2³ = 8 = 7 + 1 ≡ 1 (mod 7). 2^100 = (2³)^33 × 2 ≡ 1 × 2 = 2. **Answer: C.** By the binomial theorem, (7 + 1)^33 = 7k + 1, so 2^100 = 2(7k + 1) = 14k + 2.
:::

Exam tip: Write the general term with all signs and powers before substituting r; most errors come from losing a negative sign or a coefficient like 2^(n − r).

## 7. Matrices and Determinants

A matrix is a rectangular array; the determinant is defined for square matrices. Key results (NCERT Class 12):

- det(AB) = det A · det B; det(Aᵀ) = det A; det(kA) = kⁿ det A for an n × n matrix
- A(adj A) = (adj A)A = |A|I, so A⁻¹ = adj A/|A| when |A| ≠ 0
- |adj A| = |A|ⁿ⁻¹ and |A⁻¹| = 1/|A|
- For a 2 × 2 matrix [a b; c d], the inverse is (1/(ad − bc))[d −b; −c a]

### Systems of linear equations

Write the system as AX = B. If |A| ≠ 0, the unique solution is X = A⁻¹B. If |A| = 0, compute (adj A)B: if it is non-zero the system is inconsistent (no solution); if it is zero, the system may have infinitely many solutions or none, and you check by elimination. A homogeneous system AX = O always has the trivial solution and has non-trivial solutions exactly when |A| = 0.

### Eigenvalues (JEE Advanced and GATE)

The eigenvalues of A are the roots of |A − λI| = 0. For any square matrix, the sum of eigenvalues equals the trace and the product equals the determinant. A triangular matrix has its diagonal entries as eigenvalues. GATE questions frequently ask for the eigenvalues of a 2 × 2 or 3 × 3 matrix, the rank of a matrix, or the number of solutions of a system.

:::ornek Example 11 — Determinant properties
If A is a 3 × 3 matrix with |A| = 2, what is |2 adj A|?
A) 8
B) 16
C) 64
D) 32
E) 4
---
First, |adj A| = |A|² = 4. Scaling a 3 × 3 matrix by 2 multiplies the determinant by 2³ = 8. So |2 adj A| = 8 × 4 = 32. **Answer: D.** Option A forgets the adjoint factor entirely, option B uses |A| = 2 instead of |adj A| = 4, and option E is |adj A| without the factor 2³.
:::

:::ornek Example 12 — Eigenvalues from trace and determinant
A 2 × 2 matrix has trace 6 and determinant 8. What are its eigenvalues?
A) 2 and 4
B) 1 and 8
C) 3 and 3
D) −2 and −4
E) 6 and 8
---
λ² − 6λ + 8 = 0 factors as (λ − 2)(λ − 4) = 0. **Answer: A.** Option B has product 8 but sum 9; option E confuses the coefficients with the roots.
:::

:::dikkat Common trap
det(kA) is not k·det A. Each of the n rows is multiplied by k, so the determinant gains kⁿ. Similarly, adj(adj A) = |A|ⁿ⁻²A, not A, and |adj A| = |A|ⁿ⁻¹, not |A|.
:::

Exam tip: For "infinitely many solutions" questions, first set the determinant to 0, then substitute the value back and confirm the equations are consistent; one of the options is usually the value that makes the system inconsistent.

## 8. Probability

For events in a finite sample space of equally likely outcomes, P(E) = n(E)/n(S). Main rules:

- Addition: P(A ∪ B) = P(A) + P(B) − P(A ∩ B)
- Complement: P(not A) = 1 − P(A)
- Conditional: P(A | B) = P(A ∩ B)/P(B)
- Independence: P(A ∩ B) = P(A)P(B)
- Total probability: P(A) = Σ P(Eᵢ)P(A | Eᵢ) for a partition E₁, E₂, …
- Bayes' theorem: P(Eᵢ | A) = P(Eᵢ)P(A | Eᵢ)/Σ P(Eⱼ)P(A | Eⱼ)

Do not confuse **mutually exclusive** (P(A ∩ B) = 0) with **independent** (P(A ∩ B) = P(A)P(B)); two events with non-zero probability cannot be both.

### Random variables

For a discrete random variable X with probabilities pᵢ, the mean is E(X) = Σ xᵢpᵢ and the variance is Var(X) = E(X²) − [E(X)]². For a binomial variable with n trials and success probability p, the mean is np and the variance is npq. (Bernoulli trials are listed for JEE Advanced; check the current Main syllabus.)

:::ornek Example 13 — Bayes' theorem in a factory setting
Machine M₁ makes 60% of the bolts in a factory and M₂ makes 40%. Defect rates are 2% for M₁ and 3% for M₂. A bolt chosen at random is defective. What is the probability that M₂ made it?
A) 1/2
B) 2/5
C) 3/5
D) 3/100
E) 1/3
---
P(D) = 0.6 × 0.02 + 0.4 × 0.03 = 0.012 + 0.012 = 0.024. P(M₂ | D) = 0.012/0.024 = 1/2. **Answer: A.** Option B is the prior P(M₂); option D is P(D | M₂), the reverse conditional.
:::

:::ornek Example 14 — Statement analysis
A and B are events with P(A) = 1/2, P(B) = 1/3 and P(A ∩ B) = 1/6. Consider: I. A and B are independent. II. A and B are mutually exclusive. III. P(A ∪ B) = 2/3. Which are true?
A) I only
B) II only
C) I and III only
D) II and III only
E) I, II and III
---
P(A)P(B) = 1/6 = P(A ∩ B), so I is true. P(A ∩ B) ≠ 0, so II is false. P(A ∪ B) = 1/2 + 1/3 − 1/6 = 2/3, so III is true. **Answer: C.**
:::

Exam tip: In Bayes' questions, draw a two-level tree: first the "cause" (urn, machine, group), then the observed result. Multiply along branches and divide the branch you want by the sum of all branches with that result.

## 9. Summary Table

| Topic | Core result | Typical JEE question |
|---|---|---|
| Complex numbers | iⁿ cycles every 4; 1 + ω + ω² = 0 | Simplify powers, principal argument, locus |
| Quadratics | α + β = −b/a, αβ = c/a | Symmetric functions, range of a parameter |
| Sequences | aₙ = Sₙ − Sₙ₋₁; AM ≥ GM | nth term, infinite GP, minimum value |
| P and C | n!/(p!q!), complement, cases | Words, numbers, committees, distributions |
| Binomial | T(r+1) = C(n, r)aⁿ⁻ʳbʳ | Constant term, middle term, remainder |
| Matrices | det(kA) = kⁿ det A, det(adj A) = (det A)ⁿ⁻¹ | Inverse, systems, eigenvalues |
| Probability | Addition, independence, Bayes | Dice, cards, urns, mean and variance |

:::akilda Key takeaways
- Use structure before arithmetic: periodicity of iⁿ, 1 + ω + ω² = 0, Vieta's relations, trace and determinant.
- Draw complex numbers on the Argand plane before stating an argument.
- AM ≥ GM gives most minimum-value answers; check that equality can actually occur.
- In counting, decide whether order matters, fill restricted places first and use complements for "at least".
- Write the binomial general term in full, then solve for r.
- For linear systems, |A| = 0 is necessary but not sufficient for infinitely many solutions.
- In probability, separate "independent" from "mutually exclusive", and never swap P(A | B) with P(B | A).
:::

## 10. Question Types and Strategies

**1. Direct computation (Section A, easy).** Powers of i, nth term, a single binomial coefficient. Strategy: one formula, one line; save time for harder items.

**2. Symmetric functions and parameters.** "If α, β are roots of …, find …" or "for which k …". Strategy: write s and p; for parameter questions, translate the condition into an inequality on D, on s or on p.

**3. Counting with restrictions.** Strategy: identify the restriction, fill it first, and check whether your cases overlap. If the answer seems too large, look for double counting.

**4. Numerical-value items (Section B).** The answer is an integer or a decimal you type in. Strategy: test your result on a small case (n = 2 or 3) or by substituting actual roots; there are no options to catch a slip.

**5. Statement-based (I, II, III) items.** Strategy: test each statement independently; one counter-example kills a statement.

**6. Linked concepts (JEE Advanced).** A complex-number locus combined with a quadratic, or a determinant whose entries are binomial coefficients. Strategy: reduce each layer to a standard result you know; the problem is usually a chain of two or three textbook facts.

**7. GATE linear algebra and probability.** Eigenvalues, rank, consistency, expected value. Strategy: use trace and determinant checks, and remember that GATE numerical answers are judged within a stated range.

Exam tip: Keep an error log of the traps in this lesson (quadrant of the argument, kⁿ in determinants, overcounting "at least" cases, reverse conditionals). Most lost marks in algebra come from these few slips, not from unknown theory.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE Main Information Bulletin and Mathematics syllabus (current session)
- JEE Advanced: official syllabus published by the organising IIT
- GATE: Engineering Mathematics syllabus in the official GATE information brochure
- NCERT Mathematics Textbooks for Class XI (Complex Numbers and Quadratic Equations, Sequences and Series, Permutations and Combinations, Binomial Theorem, Probability) and Class XII (Matrices, Determinants, Probability)
- All examples and questions in this lesson are original.
:::
