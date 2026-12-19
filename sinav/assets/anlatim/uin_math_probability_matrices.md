:::bilgi What you will learn
- How permutations and combinations, statistics and probability, and matrices and determinants are examined in JEE Main and JEE Advanced
- The fundamental principle of counting, permutations with repetition and restriction, circular arrangements and dictionary rank
- Combinations, selections with "at least/at most" conditions, distributions (stars and bars), divisors and derangements
- Probability: addition rule, complements, independence versus mutual exclusion
- Conditional probability, the theorem of total probability and Bayes' theorem
- Random variables, mean and variance, and the binomial distribution
- Measures of dispersion: mean deviation, variance and standard deviation, combined and corrected data
- Matrices: types, transpose, algebra, inverse; determinants and their properties; adjoint; solving linear systems and consistency
:::

## 1. Where these units stand in the JEE

This lesson brings together three units of the NTA JEE Main syllabus that share one feature: they reward careful case analysis more than long algebra. They are permutations and combinations; statistics and probability; and matrices and determinants. NCERT covers them in Class XI (Permutations and Combinations, Statistics, Probability) and Class XII (Matrices, Determinants, Probability).

In JEE Main these units supply a reliable group of questions in every shift, and the numerical-value section often contains a counting problem or a determinant whose answer is an integer. Several items, such as the binomial distribution treated as Bernoulli trials, are reported by many sources as reduced in the JEE Main list in recent sessions, but they are part of the JEE Advanced syllabus and remain the natural language for repeated trials. Check the current official NTA syllabus and JEE Advanced brochure for the exact list.

The common skill is **structuring a problem before computing**: decide whether order matters, whether objects are identical, whether events are independent, whether a matrix identity can replace a computation.

Exam tip: Before you count or compute a probability, write one line saying what an outcome is (an ordered arrangement, an unordered selection, a pair of dice values); most errors come from switching between these mid-solution.

## 2. Permutations

### Fundamental principle and basic formulas

If a task has independent stages with m and n choices, the task can be done in m·n ways (multiplication principle); if it is done in one of two mutually exclusive ways with m or n choices, it can be done in m + n ways (addition principle). The number of arrangements of r objects chosen from n distinct objects is P(n, r) = n!/(n − r)!, and all n can be arranged in n! ways. With repetition allowed, r places can be filled in nʳ ways.

### Repeated objects and restrictions

n objects of which p are alike of one kind, q of another and so on can be arranged in n!/(p!q!…) ways. For restrictions:

- **Together:** glue the objects into a single unit, arrange the units, then multiply by the internal arrangements of the unit.
- **Not together:** subtract the "together" count from the total, or, for "no two together", arrange the other objects first and place the restricted ones in the gaps.
- **Fixed positions:** fill the restricted places first.

:::ornek Example 1 — Repeated letters, vowels together
How many arrangements of the letters of BANANA have all three A's together?
A) 60
B) 24
C) 12
D) 6
E) 36
---
Treat AAA as a single block. The units are [AAA], B, N, N: four units with N repeated twice, giving 4!/2! = 12 arrangements. The block itself has only one internal arrangement because its letters are identical. For comparison, BANANA has 6!/(3!·2!) = 60 arrangements in all. **Answer: C.** Option B forgets to divide by 2! for the two N's; option A is the unrestricted count.
:::

### Circular arrangements

n distinct objects can be arranged in a circle in (n − 1)! ways, because rotations give the same arrangement. If clockwise and anticlockwise arrangements are also the same (a necklace or garland), divide by 2 more: (n − 1)!/2.

:::ornek Example 2 — Necklace
How many different necklaces can be made from 8 distinct beads?
A) 40320
B) 5040
C) 2520
D) 20160
E) 1260
---
Circular arrangements: (8 − 1)! = 5040. A necklace can be turned over, so each arrangement and its mirror image coincide: 5040/2 = 2520. **Answer: C.** Option B is the count for seats around a table, where clockwise and anticlockwise orders differ; option A is 8!, the linear count.
:::

### Rank in the dictionary

To find the rank of a word among all arrangements of its letters in alphabetical order, go letter by letter: at each position count the words that begin with the same prefix but a smaller available letter, then fix the actual letter and continue. The rank is that total plus one. With repeated letters, each partial count must be divided by the factorials of the remaining repetitions.

Exam tip: In "not together" problems, check whether the question means "no two of them together" (gap method) or "not all of them together" (total minus all-together); they give different answers.

## 3. Combinations and distributions

C(n, r) = n!/[r!(n − r)!] counts selections in which order does not matter. Key identities: C(n, r) = C(n, n − r), C(n, r) + C(n, r − 1) = C(n + 1, r), and if C(n, a) = C(n, b) then a = b or a + b = n.

### Selections with conditions

For "at least" or "at most" conditions, split into cases by the exact number of the special objects, or use the complement when there are fewer cases that way. A particular object always included: choose the rest from the others, C(n − 1, r − 1); always excluded: C(n − 1, r).

:::ornek Example 3 — At least three women
A committee of 5 is to be formed from 7 men and 5 women so that it has at least 3 women. In how many ways can this be done?
A) 252
B) 210
C) 246
D) 792
E) 256
---
Split by the number of women: 3 women and 2 men: C(5, 3)C(7, 2) = 10·21 = 210; 4 women and 1 man: C(5, 4)C(7, 1) = 35; 5 women: C(5, 5) = 1. Total 210 + 35 + 1 = 246. **Answer: C.** Option B keeps only the first case; option D is C(12, 5), with no condition. A tempting wrong method, choosing 3 women first and then any 2 of the remaining 9 people, overcounts committees with 4 or 5 women.
:::

### Geometric counting

From n points with no three collinear: C(n, 2) lines, C(n, 3) triangles; a polygon with n sides has C(n, 2) − n diagonals. If m of the points are collinear, subtract C(m, 3) triangles and replace C(m, 2) lines by 1. A grid with p vertical and q horizontal lines contains C(p, 2)·C(q, 2) rectangles.

:::ornek Example 4 — Rectangles on a chessboard
How many rectangles (of any size, squares included) can be found on an 8 × 8 chessboard?
A) 204
B) 784
C) 1296
D) 1024
E) 4096
---
The board is bounded by 9 horizontal and 9 vertical lines. Every rectangle is fixed by choosing 2 horizontal and 2 vertical lines: C(9, 2)·C(9, 2) = 36·36 = 1296. **Answer: C.** Option A, 204, is the number of squares only (1² + 2² + … + 8²); option B uses C(8, 2)², choosing among 8 lines instead of 9.
:::

### Distributions, divisors and derangements

- n identical objects into r distinct boxes: C(n + r − 1, r − 1) ways; with every box non-empty: C(n − 1, r − 1). This is the count of non-negative (or positive) integer solutions of x₁ + … + x_r = n.
- Dividing mn distinct objects into m unlabelled groups of n each: (mn)!/[(n!)ᵐ·m!]; if the groups are labelled (given to m people), do not divide by m!.
- If N = p^a·q^b·r^c, N has (a + 1)(b + 1)(c + 1) divisors; restrictions such as "even" fix a lower exponent.
- Derangements (no object in its own place): Dₙ = n!(1 − 1/1! + 1/2! − … + (−1)ⁿ/n!); D₂ = 1, D₃ = 2, D₄ = 9, D₅ = 44.

:::ornek Example 5 — Stars and bars
How many solutions in non-negative integers does a + b + c + d = 12 have?
A) 165
B) 455
C) 364
D) 1820
E) 220
---
Represent a solution as 12 stars and 3 bars in a row: C(12 + 3, 3) = C(15, 3) = 455. **Answer: B.** Option A is C(11, 3), the number of solutions in positive integers; option E is C(12, 3), which forgets to add the bars to the total; option D is C(16, 4).
:::

:::dikkat Common trap
"Distinct" versus "identical" changes everything. Five identical balls into 3 distinct boxes: C(7, 2) = 21; five distinct balls into 3 distinct boxes: 3⁵ = 243. Similarly, dividing into equal groups requires an extra division by the number of groups only when the groups are not labelled. Decide these two questions before choosing a formula.
:::

Exam tip: For any "at least one in each" distribution of distinct objects, use inclusion–exclusion; for identical objects, use stars and bars with positive parts.

## 4. Probability: rules and conditional probability

For a finite sample space of equally likely outcomes, P(E) = (number of favourable outcomes)/(total number of outcomes). In general 0 ≤ P(E) ≤ 1, P(E′) = 1 − P(E) and

P(A ∪ B) = P(A) + P(B) − P(A ∩ B).

For three events, P(A ∪ B ∪ C) = ΣP(A) − ΣP(A ∩ B) + P(A ∩ B ∩ C). By De Morgan's laws, P(neither A nor B) = 1 − P(A ∪ B).

Events are **mutually exclusive** if they cannot happen together, P(A ∩ B) = 0; they are **independent** if P(A ∩ B) = P(A)·P(B). Independence passes to complements: if A and B are independent, so are A and B′, A′ and B, A′ and B′.

:::ornek Example 6 — Sum of three dice
Three fair dice are thrown. What is the probability that the sum of the numbers is 10?
A) 1/8
B) 1/6
C) 5/36
D) 25/216
E) 1/9
---
The number of ordered triples (a, b, c) with 1 ≤ a, b, c ≤ 6 and a + b + c = 10: positive solutions of a + b + c = 10 number C(9, 2) = 36; subtract those with some value ≥ 7: if a ≥ 7, put a = a′ + 6 and solve a′ + b + c = 4 in positive integers, C(3, 2) = 3 ways, and similarly for b and c, so 36 − 9 = 27. The probability is 27/216 = 1/8. **Answer: A.** Option D counts 25 triples by missing permutations of (1, 3, 6)-type combinations.
:::

### Conditional probability and total probability

P(A | B) = P(A ∩ B)/P(B), for P(B) > 0. Rearranged, P(A ∩ B) = P(B)·P(A | B): the multiplication rule, which also handles drawing without replacement. If E₁, …, Eₙ partition the sample space, the theorem of total probability gives

P(A) = P(E₁)P(A | E₁) + … + P(Eₙ)P(A | Eₙ).

:::ornek Example 7 — Reversing a condition
P(A) = 0.4, P(B | A) = 0.5 and P(B | A′) = 0.25. What is P(A | B)?
A) 0.5
B) 4/7
C) 0.2
D) 0.35
E) 3/7
---
P(A ∩ B) = 0.4·0.5 = 0.2 and P(A′ ∩ B) = 0.6·0.25 = 0.15, so P(B) = 0.35 by total probability. Then P(A | B) = 0.2/0.35 = 4/7. **Answer: B.** Option A repeats P(B | A); option C is P(A ∩ B); option E is P(A′ | B).
:::

### Bayes' theorem

If the events Eᵢ are "causes" and A is an observed "effect",

P(Eᵢ | A) = P(Eᵢ)P(A | Eᵢ) / ΣP(Eⱼ)P(A | Eⱼ).

The denominator is simply P(A) from total probability. A tree diagram with one branch per cause is the most reliable way to organise the calculation.

:::ornek Example 8 — Which bag?
Bag I has 3 red and 1 white ball, bag II has 2 red and 2 white, and bag III has 1 red and 3 white. A bag is chosen at random and a ball drawn from it is red. What is the probability that it came from bag I?
A) 1/3
B) 3/4
C) 1/2
D) 1/4
E) 2/3
---
Each bag has prior probability 1/3, so it cancels. The likelihoods of red are 3/4, 2/4 and 1/4. P(I | red) = (3/4)/(3/4 + 2/4 + 1/4) = (3/4)/(3/2) = 1/2. **Answer: C.** Option B is P(red | I), the reversed conditional; option A is the prior, which ignores the evidence.
:::

:::dikkat Common trap
Mutually exclusive and independent are not synonyms. If P(A) > 0 and P(B) > 0, mutually exclusive events are always dependent: knowing that A happened tells you B did not. Another classic slip is confusing P(A | B) with P(B | A); in medical-test problems this turns a probability of about one third into ninety-nine per cent.
:::

Exam tip: Write every probability with its condition explicitly, for example P(red | bag I); the expression to compute in Bayes problems then reads itself off the tree.

## 5. Random variables and the binomial distribution

A discrete random variable X takes values xᵢ with probabilities pᵢ, where Σpᵢ = 1. Its mean (expectation) is E(X) = Σxᵢpᵢ and its variance is Var(X) = E(X²) − [E(X)]², the standard deviation being √Var(X). If a probability distribution contains an unknown constant k, find k from Σpᵢ = 1 first.

Repeated independent trials with constant success probability p (Bernoulli trials) give the **binomial distribution**: the number of successes X in n trials has

P(X = r) = C(n, r)pʳqⁿ⁻ʳ, with q = 1 − p, mean np and variance npq.

Since npq < np, the variance is always smaller than the mean; given both, q = variance/mean. "At least one success" is 1 − qⁿ. The most probable number of successes is near (n + 1)p.

:::ornek Example 9 — Quality control
Each item from a machine is defective with probability 0.1, independently. In a sample of 4 items, what is the probability of at most one defective item?
A) 0.6561
B) 0.2916
C) 0.9477
D) 0.9
E) 0.0523
---
X ~ B(4, 0.1). P(X ≤ 1) = P(0) + P(1) = 0.9⁴ + 4·0.1·0.9³ = 0.6561 + 0.2916 = 0.9477. **Answer: C.** Options A and B are the two parts separately; option E is the complement P(X ≥ 2).
:::

:::ornek Example 10 — Mean and variance of a count
Two cards are drawn with replacement from a well-shuffled pack of 52. If X is the number of aces drawn, what is the variance of X?
A) 2/13
B) 24/169
C) 12/169
D) 1/13
E) 4/169
---
Drawing with replacement makes the draws independent with p = 4/52 = 1/13, so X ~ B(2, 1/13). The variance is npq = 2·(1/13)·(12/13) = 24/169. **Answer: B.** Option A is the mean np; option C forgets the factor n = 2. Without replacement the draws would not be independent and the binomial model would not apply.
:::

Exam tip: Recognise the binomial setting by three words: fixed number of trials, independent, same probability; if any one fails, go back to first principles.

## 6. Statistics: measures of dispersion

For ungrouped data x₁, …, xₙ with mean x̄:

- Mean deviation about a point a: Σ|xᵢ − a|/n; it is least about the median.
- Variance: σ² = Σ(xᵢ − x̄)²/n = Σxᵢ²/n − x̄²; standard deviation σ = √σ².
- For grouped data with frequencies fᵢ, replace each sum by a frequency-weighted sum and n by Σfᵢ.

Effect of transformations: if yᵢ = axᵢ + b, then ȳ = a·x̄ + b, σ_y = |a|·σ_x and Var(y) = a²·Var(x). Adding a constant changes the mean but not the spread. The coefficient of variation σ/x̄ × 100 compares the consistency of two series: the smaller value is the more consistent one. For the first n natural numbers the variance is (n² − 1)/12.

**Combined and corrected data.** The combined mean of groups is the weighted mean. For corrections, rebuild Σx and Σx² from the given mean and variance (Σx² = n(σ² + x̄²)), remove the wrong values, add the correct ones, and recompute.

:::ornek Example 11 — Variance directly
What is the variance of 6, 8, 10, 12, 14?
A) 8
B) 10
C) 2√2
D) 40
E) 4
---
The mean is 10. Squared deviations: 16, 4, 0, 4, 16, with sum 40. Variance = 40/5 = 8 and the standard deviation is 2√2. Shortcut: the data are 2·(3, 4, 5, 6, 7), and the variance of five consecutive integers is (25 − 1)/12 = 2, so the variance is 2²·2 = 8. **Answer: A.** Option C is the standard deviation and option D the sum of squared deviations.
:::

Exam tip: For corrected-data questions never adjust the variance directly; always rebuild Σx² from the old values.

## 7. Matrices and determinants

### Matrix algebra

A matrix of order m × n has m rows and n columns. AB is defined when the number of columns of A equals the number of rows of B, and in general AB ≠ BA. The transpose satisfies (Aᵀ)ᵀ = A and (AB)ᵀ = BᵀAᵀ. A square matrix is symmetric if Aᵀ = A and skew-symmetric if Aᵀ = −A (its diagonal is zero); every square matrix is (A + Aᵀ)/2 + (A − Aᵀ)/2. Special matrices in JEE Advanced: idempotent (A² = A), involutory (A² = I), nilpotent (Aᵏ = O) and orthogonal (AAᵀ = I).

When matrices commute (for example A and I), the binomial theorem applies: (I + N)ⁿ = I + nN + C(n, 2)N² + …, which stops early when N is nilpotent.

### Determinants and their properties

The determinant is unchanged by transposition and by adding a multiple of one row (or column) to another; it changes sign when two rows are interchanged; it is zero when two rows are equal or proportional; a common factor of a row can be taken out. Consequently, for an n × n matrix, |kA| = kⁿ|A|. Also |AB| = |A||B|. The area of a triangle with vertices (x₁, y₁), (x₂, y₂), (x₃, y₃) is half the absolute value of the determinant with rows (x₁, y₁, 1), (x₂, y₂, 1), (x₃, y₃, 1); it is zero for collinear points.

:::ornek Example 12 — Cyclic determinant
What is the value of the determinant with rows (1, 2, 3), (2, 3, 1), (3, 1, 2)?
A) 18
B) −18
C) 0
D) 36
E) −6
---
For the cyclic determinant with rows (a, b, c), (b, c, a), (c, a, b) the value is −(a³ + b³ + c³ − 3abc). With a = 1, b = 2, c = 3: −(1 + 8 + 27 − 18) = −18. Directly: adding all columns to the first gives the common factor 6, and the remaining determinant with rows (1, 2, 3), (1, 3, 1), (1, 1, 2) equals −3, so the value is −18. **Answer: B.** Option A loses the sign.
:::

### Adjoint and inverse

adj A is the transpose of the cofactor matrix, and A·adj A = adj A·A = |A|·I. Hence A⁻¹ = adj A/|A| exists exactly when |A| ≠ 0 (A is non-singular). For an n × n matrix: |adj A| = |A|ⁿ⁻¹, adj(adj A) = |A|ⁿ⁻²A, |adj(adj A)| = |A|^((n − 1)²), (AB)⁻¹ = B⁻¹A⁻¹ and (A⁻¹)ᵀ = (Aᵀ)⁻¹. For a 2 × 2 matrix with rows (a, b), (c, d), adj A has rows (d, −b), (−c, a).

A 2 × 2 matrix satisfies A² − (trace A)A + (det A)I = O (Cayley–Hamilton), which gives the inverse and high powers without cofactors.

:::ornek Example 13 — Inverse from a matrix equation
For the matrix A with rows (1, 2) and (2, 1), which expression equals A⁻¹?
A) (A − 2I)/3
B) (2I − A)/3
C) (A + 2I)/3
D) (A − 2I)/(−3)
E) 3(A − 2I)
---
trace A = 2 and det A = 1 − 4 = −3, so A² − 2A − 3I = O. Multiply by A⁻¹: A − 2I − 3A⁻¹ = O, hence A⁻¹ = (A − 2I)/3. Check: A − 2I has rows (−1, 2), (2, −1), and A·(A − 2I) has rows (3, 0), (0, 3) = 3I. **Answer: A.** Options B and D are −A⁻¹, from a sign slip with det A = −3.
:::

### Linear systems

For AX = B with A square:

| Situation | Conclusion |
|---|---|
| ∣A∣ ≠ 0 | Unique solution X = A⁻¹B (Cramer: x = Dₓ/D, …) |
| ∣A∣ = 0 and (adj A)B ≠ O | Inconsistent: no solution |
| ∣A∣ = 0 and (adj A)B = O | Usually infinitely many solutions; confirm by comparing equations |
| Homogeneous (B = O), ∣A∣ ≠ 0 | Only the trivial solution |
| Homogeneous, ∣A∣ = 0 | Infinitely many (non-trivial) solutions |

:::ornek Example 14 — Consistency with a parameter
For which values of λ is the system x + y + z = 1, x + 2y + 4z = λ, x + 4y + 10z = λ² consistent?
A) λ = 1 only
B) λ = 2 only
C) λ = 1 or λ = 2
D) all real λ
E) no real λ
---
The coefficient determinant is 1(20 − 16) − 1(10 − 4) + 1(4 − 2) = 0, so a unique solution is impossible. Subtracting equations: (2) − (1) gives y + 3z = λ − 1 and (3) − (2) gives 2y + 6z = λ² − λ. Consistency needs λ² − λ = 2(λ − 1), i.e. (λ − 1)(λ − 2) = 0. So λ = 1 or 2, and then there are infinitely many solutions. **Answer: C.** Option D assumes every system with three equations is solvable.
:::

:::dikkat Common trap
|kA| = kⁿ|A|, not k|A|: for a 3 × 3 matrix, |2A| = 8|A|. Likewise |adj A| = |A|ⁿ⁻¹ uses n − 1, not n. And when |A| = 0, Cramer's rule says nothing on its own; check consistency before concluding "no solution".
:::

Exam tip: For any power or inverse of a 2 × 2 matrix, write A² − (trace)A + (det)I = O first; it usually halves the work.

## 8. Summary table

| Idea | Result |
|---|---|
| Repeated objects | n!/(p!q!…) |
| Circular / necklace | (n − 1)! / (n − 1)!/2 |
| Identical objects into r boxes | C(n + r − 1, r − 1) |
| Derangements | D₄ = 9, D₅ = 44 |
| At least one | 1 − P(none) |
| Conditional probability | P(A ∣ B) = P(A ∩ B)/P(B) |
| Bayes | P(E ∣ A) = P(E)P(A ∣ E)/P(A) |
| Binomial | mean np, variance npq |
| Variance | Σx²/n − x̄² |
| Linear change | SD(ax + b) = ∣a∣·SD(x) |
| Scalar multiple | ∣kA∣ = kⁿ∣A∣ |
| Adjoint | ∣adj A∣ = ∣A∣ⁿ⁻¹ |
| Homogeneous system | non-trivial ⇔ ∣A∣ = 0 |

:::akilda Key takeaways
- Decide order (arrangement or selection) and identity (distinct or identical) before counting.
- Use gaps for "no two together", glue for "together", complement for "at least".
- Mutually exclusive is not independent; P(A | B) is not P(B | A).
- Bayes problems are trees: prior × likelihood, then divide by the total.
- Binomial needs fixed n, independence and constant p; q = variance/mean.
- Dispersion: adding constants changes nothing, multiplying by a scales SD by |a|.
- Determinants: kⁿ for scalars, n − 1 for adjoints, and row operations before expansion.
:::

Exam tip: Revise the table once more on the last day; nearly every question in these units uses one of its rows.

## 9. Question types and strategies

**1. Counting with restrictions (MCQ and numerical).** Strategy: identify what an outcome is, handle restrictions first, split into disjoint cases, and verify with a small version of the problem (for example with 3 objects instead of 8).

**2. Probability from counting.** Dice, cards, balls. Strategy: count favourable and total outcomes in the same model (both ordered or both unordered); use the complement for "at least one".

**3. Conditional, total probability and Bayes.** Strategy: draw the tree, label every branch with a conditional probability, multiply along branches and add across them.

**4. Distributions.** Find k from Σp = 1, then mean and variance; for binomial items identify n and p from the context or from the mean and variance.

**5. Statistics.** Variance, standard deviation, combined or corrected data. Strategy: work with Σx and Σx², not with the variance itself.

**6. Determinant and matrix properties.** Strategy: apply the rule for kⁿ, adjoint powers or transpose of a product; for determinants with patterns, use row/column operations to extract factors.

**7. Systems of equations with parameters.** Strategy: set the determinant to zero for the critical parameter value, then test consistency by comparing or combining equations.

**8. Statement-based and multi-concept items (JEE Advanced).** Probability combined with counting, matrices with entries from a set (count the invertible ones), idempotent or nilpotent matrices with the binomial theorem. Strategy: test each statement with a small concrete example.

Exam tip: In the numerical section, a probability is always between 0 and 1 and a count is a whole number; a result outside these bounds signals an error to fix before moving on.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE Main Information Bulletin and Mathematics syllabus (current session), units on permutations and combinations, statistics and probability, and matrices and determinants
- JEE Advanced information brochure: Mathematics syllabus (algebra, matrices, probability), published by the organising IIT
- NCERT Mathematics Textbook for Class XI: Permutations and Combinations; Statistics; Probability. Class XII: Matrices; Determinants; Probability
- All examples and questions in this lesson are original and were checked by computer algebra.
:::
