:::bilgi What you will learn
- How arithmetic is tested in the GRE Quantitative Reasoning measure and in the GMAT Focus Edition Quantitative Reasoning section
- Integers, parity (odd and even) and the sign rules that Quantitative Comparison questions love to exploit
- Prime numbers, prime factorization, counting divisors, the greatest common divisor and the least common multiple
- Divisibility rules, remainders and the "n = dq + r" model
- Fractions, decimals, terminating decimals and fast comparison techniques
- Exponents, roots, units-digit cycles and scientific notation
- Percents, percent change and successive percent changes
- Counting integers in a range, sums of evenly spaced numbers and trailing zeros of factorials
:::

## 1. Why arithmetic matters on the GRE and the GMAT

Arithmetic is the foundation of both exams. On the GRE General Test, the Quantitative Reasoning measure covers four content areas (arithmetic, algebra, geometry and data analysis), and arithmetic ideas such as integer properties, remainders, exponents, roots and percents appear inside almost every other question type. In the current shorter GRE, Quantitative Reasoning is delivered in two sections, and an on-screen calculator is available. ETS describes four question formats: Quantitative Comparison, multiple-choice questions with one answer, multiple-choice questions with one or more answers, and Numeric Entry. In this app every question has exactly five options, so Quantitative Comparison and Numeric Entry items are adapted to five-option multiple choice, but the reasoning you practise is the same.

On the GMAT Focus Edition, the Quantitative Reasoning section contains 21 Problem Solving questions in 45 minutes, and GMAC states that it measures arithmetic and algebra skills. No calculator is allowed in this section. That single fact changes how you should study: a GMAT candidate must be fluent with mental arithmetic, divisibility shortcuts and number properties, because long computation is slow and error-prone without a calculator. Section scores, total score scales and other administrative details change from time to time, so always check the current official guide before test day.

The good news is that the arithmetic tested is not advanced. Both tests reward *number sense*: recognising structure (for example, that 2¹⁰ × 5⁷ is really 8 × 10⁷) instead of grinding through computation. This chapter teaches that structure topic by topic and finishes with strategies for each question type.

Exam tip: Before you calculate, ask "What structure is hidden here: a factorization, a cycle, a multiplier?" Structure is almost always faster than brute force.

## 2. Integers, signs and parity

### Integers and the number line

The integers are …, −3, −2, −1, 0, 1, 2, 3, … Zero is an integer, it is even, and it is neither positive nor negative. When a question says "x is a positive integer", zero is excluded; when it says "x is a nonnegative integer", zero is included. Small words like these decide many Quantitative Comparison questions.

Consecutive integers differ by 1 (for example 7, 8, 9). Consecutive even integers differ by 2 (−4, −2, 0, 2). In any set of k consecutive integers, exactly one is divisible by k. Therefore the product of any three consecutive integers is divisible by 3, and indeed by 3! = 6.

### Parity rules

| Operation | Result |
|---|---|
| even ± even | even |
| odd ± odd | even |
| even ± odd | odd |
| even × any integer | even |
| odd × odd | odd |

A useful consequence: an integer and its square have the same parity. Also, n(n + 1) is always even because one of two consecutive integers is even.

### Sign rules

The product or quotient of two negatives is positive; an odd number of negative factors makes a product negative. Squares are never negative, but cubes keep the sign of the base. Many test-takers assume variables are positive integers; the exam deliberately includes negatives, zero and fractions to punish that assumption.

:::ornek Example 1 — Must be true (parity)
a is an even integer and b is an odd integer. Which of the following must be odd?
A) ab
B) a + 2b
C) a² + b
D) 2a + 2b
E) a(b + 1)
---
a² is even (even × even), and even + odd is odd, so a² + b is odd. Check the others: ab contains the even factor a, so it is even; 2b is even, so a + 2b is even + even = even; 2a + 2b is even; and b + 1 is even, so a(b + 1) is even. A fast alternative is to plug in a = 2 and b = 1: the values are 2, 4, 5, 6 and 4, and only choice C is odd. **Answer: C.**
:::

Exam tip: For "must be true" questions about parity or sign, plug in the simplest numbers that satisfy the conditions; to eliminate a choice, one counterexample is enough.

## 3. Primes, prime factorization, GCD and LCM

### Primes

A prime number has exactly two positive divisors: 1 and itself. The first primes are 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47. Memorise the primes below 50. Remember that 1 is not prime and 2 is the only even prime. To test whether a number N is prime, you only need to test divisibility by primes up to √N. For example, to test 97 you check 2, 3, 5 and 7, because √97 is a little less than 10.

### Prime factorization and divisor counting

Every integer greater than 1 can be written as a product of primes in exactly one way (apart from order). Build a factor tree: 360 = 36 × 10 = (2² × 3²) × (2 × 5) = 2³ × 3² × 5.

If N = pᵃ × qᵇ × rᶜ, then N has (a + 1)(b + 1)(c + 1) positive divisors. The reasoning is simple: each divisor chooses an exponent of p from 0 to a (that is a + 1 choices), and similarly for the other primes.

A number is a perfect square exactly when every exponent in its prime factorization is even, and a perfect cube when every exponent is a multiple of 3. Perfect squares are the only positive integers with an odd number of divisors.

### Greatest common divisor and least common multiple

The GCD (also called the greatest common factor) uses the *lowest* power of each shared prime; the LCM uses the *highest* power of each prime that appears. For 18 = 2 × 3² and 24 = 2³ × 3: GCD = 2 × 3 = 6 and LCM = 2³ × 3² = 72. For two positive integers, GCD × LCM equals their product: 6 × 72 = 432 = 18 × 24.

Word problems signal LCM when events repeat and you need the next time they coincide (buses, blinking lights, rotating shifts). They signal GCD when you split items into the largest possible equal groups with nothing left over.

:::ornek Example 2 — Counting divisors
How many positive divisors does 360 have?
A) 12
B) 18
C) 20
D) 24
E) 36
---
360 = 2³ × 3² × 5¹. The number of divisors is (3 + 1)(2 + 1)(1 + 1) = 4 × 3 × 2 = 24. Choice A (12) forgets the factor 5; choice E (36) is a factor of 360, not the number of its divisors. **Answer: D.**
:::

:::ornek Example 3 — LCM word problem
Two warning lights blink at the same moment. One blinks every 12 seconds and the other every 18 seconds. How many more times will they blink at the same moment during the next 3 minutes?
A) 3
B) 4
C) 5
D) 6
E) 10
---
The lights coincide every LCM(12, 18) = 36 seconds. Three minutes is 180 seconds, and 180 ÷ 36 = 5, so they coincide at 36, 72, 108, 144 and 180 seconds. Choice E (10) uses 18 seconds as the cycle; choice D (6) counts the starting moment, which the question excludes with the word "more". **Answer: C.**
:::

:::dikkat Common trap: 1 and 2
Many errors come from forgetting that 1 is not prime and that 2 is prime and even. A statement such as "all primes are odd" is false because of 2, and "p + q is even for any primes p and q" fails when one of them is 2. When a question says "primes greater than 2", it is quietly telling you that they are all odd.
:::

Exam tip: Whenever you see a large number, factorise it into primes first. Divisor counts, perfect squares, GCD, LCM and trailing zeros all fall out of the factorization.

## 4. Divisibility and remainders

### Divisibility rules worth knowing

- By 2: the last digit is even.
- By 3: the sum of the digits is divisible by 3 (for example 87 → 8 + 7 = 15).
- By 4: the last two digits form a number divisible by 4.
- By 5: the last digit is 0 or 5.
- By 6: divisible by both 2 and 3.
- By 8: the last three digits form a number divisible by 8.
- By 9: the digit sum is divisible by 9.
- By 10: the last digit is 0.

These are especially valuable on the GMAT, where there is no calculator. On the GRE the calculator helps, but recognising divisibility is still faster.

### The remainder model

When a positive integer n is divided by a positive integer d, there are unique integers q (quotient) and r (remainder) such that n = dq + r and 0 ≤ r < d. If a question says "n leaves a remainder of 4 when divided by 6", immediately write n = 6k + 4. The possible values are 4, 10, 16, 22, … and the smallest one is the remainder itself.

Remainders behave well under addition and multiplication: the remainder of a sum (or product) depends only on the remainders of the parts. If n leaves remainder 4 on division by 6, then 5n leaves the same remainder as 5 × 4 = 20, which is 2. This "replace by the remainder" trick turns hard-looking questions into one-line calculations.

### Counting multiples in a range

From 1 to n there are ⌊n/k⌋ multiples of k (⌊ ⌋ means "round down"). From a to b inclusive, the count is ⌊b/k⌋ − ⌊(a − 1)/k⌋. To count numbers divisible by 3 **or** 5, add the two counts and subtract those divisible by both (that is, by the LCM, 15). This is inclusion–exclusion, the same principle used in overlapping-set word problems.

:::ornek Example 4 — Remainder arithmetic
When the positive integer n is divided by 7, the remainder is 5. What is the remainder when n² + 3n is divided by 7?
A) 0
B) 1
C) 3
D) 5
E) 6
---
Replace n by its remainder: 5² + 3 × 5 = 25 + 15 = 40, and 40 = 5 × 7 + 5, so the remainder is 5. Check with n = 12: 144 + 36 = 180 and 180 = 25 × 7 + 5, again remainder 5. **Answer: D.**
:::

:::ornek Example 5 — Quantitative Comparison (adapted)
n is a positive integer.
Quantity A: the remainder when 4n + 3 is divided by 4
Quantity B: the remainder when n² is divided by 4
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Quantity A is exactly twice Quantity B.
---
4n is a multiple of 4, so 4n + 3 always leaves remainder 3: Quantity A = 3 for every n. A perfect square leaves remainder 0 (n even) or 1 (n odd) when divided by 4, so Quantity B is 0 or 1. In every case 3 is greater. Statement E would need B = 1.5, which is impossible. **Answer: A.**
:::

:::ornek Example 6 — Counting multiples
How many multiples of 6 are there from 100 to 300, inclusive?
A) 32
B) 33
C) 34
D) 35
E) 50
---
Multiples of 6 up to 300: ⌊300/6⌋ = 50. Multiples of 6 up to 99: ⌊99/6⌋ = 16. So from 100 to 300 there are 50 − 16 = 34. You can also list the first and last: 102 = 6 × 17 and 300 = 6 × 50, giving 50 − 17 + 1 = 34. Choice B forgets the "+ 1"; choice E counts from 1. **Answer: C.**
:::

Exam tip: For remainder questions, test the smallest value that satisfies the condition, then confirm with a second value. If the two results disagree, the answer to a Quantitative Comparison is "cannot be determined".

## 5. Fractions and decimals

### Operations

- Add or subtract with a common denominator: 1/2 + 1/3 = 3/6 + 2/6 = 5/6.
- Multiply straight across: (2/3)(9/10) = 18/30 = 3/5. Cancel before multiplying to keep numbers small.
- Divide by multiplying by the reciprocal: (5/6) ÷ (1/4) = (5/6) × 4 = 10/3.
- Mixed numbers: 2¾ = 11/4.

### Comparing fractions

Cross-multiply: to compare a/b and c/d (with positive denominators), compare ad and bc. For example, 9/14 versus 2/3: 9 × 3 = 27 and 14 × 2 = 28, so 9/14 < 2/3. Another shortcut is to compare with a benchmark such as 1/2: 7/15 is less than 1/2 and 8/15 is greater.

A classic Quantitative Comparison fact: for positive a and b with a < b, adding the same positive number to the numerator and denominator moves the fraction closer to 1. So n/(n + 1) < (n + 1)/(n + 2) for every positive n.

### Decimals worth memorising

| Fraction | Decimal |
|---|---|
| 1/8 | 0.125 |
| 3/8 | 0.375 |
| 1/6 | 0.1666… |
| 1/7 | about 0.143 |
| 1/9 | 0.111… |
| 1/12 | 0.0833… |

A fraction in lowest terms has a terminating decimal if and only if its denominator has no prime factors other than 2 and 5. So 3/40 terminates (40 = 2³ × 5), while 7/12 does not (12 contains a 3). Always reduce first: 9/24 = 3/8 terminates even though 24 contains a 3.

:::ornek Example 7 — Complex fraction
What is the value of (2/3 − 1/4) ÷ (5/6)?
A) 5/18
B) 1/3
C) 1/2
D) 2/3
E) 25/72
---
2/3 − 1/4 = 8/12 − 3/12 = 5/12. Then (5/12) ÷ (5/6) = (5/12) × (6/5) = 6/12 = 1/2. Choice E multiplies by 5/6 instead of dividing. **Answer: C.**
:::

:::dikkat Common trap: decimals and the calculator
On the GRE, the on-screen calculator shows decimals, but a Numeric Entry question may ask for a fraction, and rounding can create errors. ETS itself warns against using the calculator to introduce decimals when a fraction is required. Keep fractions exact until the last step. On the GMAT there is no calculator, so fluency with fractions is essential.
:::

Exam tip: Convert awkward decimals to fractions (0.125 = 1/8, 0.375 = 3/8) and awkward fractions to decimals only when you need to compare. Choose whichever form makes the arithmetic shorter.

## 6. Exponents, roots and units digits

### Exponent laws

| Law | Example |
|---|---|
| aᵐ × aⁿ = aᵐ⁺ⁿ | 2⁵ × 2³ = 2⁸ |
| aᵐ ÷ aⁿ = aᵐ⁻ⁿ | 3⁷ ÷ 3⁵ = 3² |
| (aᵐ)ⁿ = aᵐⁿ | (5²)³ = 5⁶ |
| (ab)ⁿ = aⁿbⁿ | (2 × 5)⁷ = 2⁷ × 5⁷ = 10⁷ |
| a⁰ = 1 (a ≠ 0) | 9⁰ = 1 |
| a⁻ⁿ = 1/aⁿ | 2⁻³ = 1/8 |
| a^(1/n) = ⁿ√a | 8^(1/3) = 2 |

The most important strategy is to rewrite everything with the same prime base: 4 = 2², 8 = 2³, 9 = 3², 27 = 3³, 25 = 5². Sums of equal powers can be combined by factoring: 3¹² + 3¹² + 3¹² = 3 × 3¹² = 3¹³. But you can never add exponents of a *sum*: 2ⁿ + 2ⁿ is 2ⁿ⁺¹, not 4ⁿ and not 2²ⁿ.

### Roots

√(ab) = √a × √b and √(a/b) = √a / √b. Simplify by pulling out the largest perfect square: √72 = √36 × √2 = 6√2. Like radicals add as like terms: 5√2 + 3√2 = 8√2. But √9 + √16 = 3 + 4 = 7, while √25 = 5, which shows that √a + √b ≠ √(a + b).

For a number between 0 and 1, powers make it smaller and roots make it larger: if x = 0.25, then x² = 0.0625 and √x = 0.5. For a number greater than 1 the order reverses. Quantitative Comparison questions often hide this behind the phrase "0 < x < 1".

### Units digits and scientific notation

The units digit of a power depends only on the units digit of the base, and it repeats in a short cycle: 2 → 2, 4, 8, 6; 3 → 3, 9, 7, 1; 7 → 7, 9, 3, 1; 8 → 8, 4, 2, 6; 4 → 4, 6; 9 → 9, 1; and 0, 1, 5, 6 never change. Divide the exponent by the cycle length and use the remainder (a remainder of 0 means the last term of the cycle).

In scientific notation a number is written as c × 10ⁿ with 1 ≤ c < 10. Multiply coefficients and add exponents, then adjust: 24 × 10² = 2.4 × 10³.

:::ornek Example 8 — Same base
What is the value of (4⁵ × 8²) ÷ 2¹⁵?
A) 1/2
B) 1
C) 2
D) 4
E) 8
---
Rewrite with base 2: 4⁵ = (2²)⁵ = 2¹⁰ and 8² = (2³)² = 2⁶. The expression becomes 2¹⁰⁺⁶⁻¹⁵ = 2¹ = 2. **Answer: C.**
:::

:::ornek Example 9 — Ordering powers and roots
If x = 0.64, which of the following is greatest?
A) x
B) x²
C) x³
D) √x
E) 1/x
---
Because 0 < x < 1: x³ < x² < x < √x. √0.64 = 0.8, and 1/x = 1/0.64 = 1.5625, which is greater than 1. Every other choice is less than 1, so 1/x is greatest. **Answer: E.**
:::

:::ornek Example 10 — Units digit
What is the units digit of 3⁴¹ × 2⁷?
A) 1
B) 2
C) 4
D) 6
E) 8
---
Powers of 3 cycle 3, 9, 7, 1. Since 41 = 4 × 10 + 1, the units digit of 3⁴¹ is 3. 2⁷ = 128, so its units digit is 8. The product's units digit is the units digit of 3 × 8 = 24, which is 4. **Answer: C.**
:::

Exam tip: In exponent questions, rewrite every base as a power of a prime before doing anything else. In GRE Quantitative Comparison, also test a value between 0 and 1 and a negative value.

## 7. Percents

### The multiplier method

Percent means "per hundred": 35% = 0.35. To find p% of a number, multiply by p/100. An increase of p% multiplies the original by (1 + p/100); a decrease of p% multiplies by (1 − p/100).

- Increase by 15%: × 1.15
- Decrease by 30%: × 0.70
- Increase by 150%: × 2.5 (not × 1.5!)

Successive changes multiply. A 20% increase followed by a 20% decrease gives 1.2 × 0.8 = 0.96, a net 4% decrease. A 10% increase followed by a 20% increase gives 1.1 × 1.2 = 1.32, a net 32% increase, not 30%.

### Percent change and "percent of" versus "percent more than"

Percent change = (new − old) / old × 100%. The base is always the original value. If A is 25% more than B, then A = 1.25B; but B is less than A by 25/125 = 20%, because the base is now A. Questions that ask for "percent less" or "percent of" in reverse are among the most frequently missed on both exams.

:::ornek Example 11 — Successive increases
A town's population increased by 10% in one year and by 20% in the following year. By what percent did the population increase over the two years?
A) 30%
B) 31%
C) 32%
D) 33%
E) 132%
---
Multiply the factors: 1.10 × 1.20 = 1.32. The population is 132% of the original, which is an increase of 32%. Choice A adds the percents; choice E gives the final value as a percent of the original rather than the increase. **Answer: C.**
:::

:::ornek Example 12 — Reverse percent
After a 15% discount, a backpack costs $68. What was the price before the discount?
A) $57.80
B) $78.20
C) $80.00
D) $83.00
E) $85.00
---
The discounted price is 85% of the original: 0.85P = 68, so P = 68 ÷ 0.85 = 80. Choice B adds 15% of 68 to 68, using the wrong base; choice A subtracts another 15%. **Answer: C.**
:::

Exam tip: Write percent changes as multipliers immediately. For a reverse percent, divide by the multiplier; never add or subtract the percent of the new value.

## 8. Ranges, sums and factorials

The number of integers from a to b inclusive is b − a + 1. The sum of an evenly spaced list is the number of terms times the average of the first and last terms. For example, the integers from 21 to 60 contain 40 terms, and their sum is 40 × (21 + 60)/2 = 1620. The average of an evenly spaced list equals its median and equals the average of the first and last terms.

The factorial n! is the product 1 × 2 × … × n. To count how many times a prime p divides n!, add ⌊n/p⌋ + ⌊n/p²⌋ + ⌊n/p³⌋ + … The number of trailing zeros of n! equals the number of factors of 5, because factors of 2 are always more plentiful.

:::ornek Example 13 — Trailing zeros
How many zeros are at the end of 50! when it is written as an integer?
A) 5
B) 10
C) 11
D) 12
E) 15
---
Each trailing zero needs a factor 10 = 2 × 5, and 5s are scarcer than 2s. Factors of 5 in 50!: ⌊50/5⌋ + ⌊50/25⌋ = 10 + 2 = 12. Choice B forgets that 25 and 50 each contribute an extra 5. **Answer: D.**
:::

Exam tip: For a factorial question, think "prime factorization of a product" and count the relevant prime with repeated division.

## 9. Summary table

| Topic | Key rule |
|---|---|
| Parity | odd ± odd = even; product even if any factor even |
| Primes | 1 is not prime; 2 is the only even prime |
| Divisors | pᵃqᵇ has (a + 1)(b + 1) divisors |
| GCD / LCM | lowest powers / highest powers; GCD × LCM = ab |
| Remainders | n = dq + r, 0 ≤ r < d; replace numbers by remainders |
| Fractions | cross-multiply to compare; divide = multiply by reciprocal |
| Terminating decimals | reduced denominator of form 2ᵐ5ⁿ |
| Exponents | same base; never add exponents across a sum |
| Roots | √(ab) = √a√b; √a + √b ≠ √(a + b) |
| Percents | multipliers; successive changes multiply |
| Ranges | b − a + 1 terms; sum = terms × average |

:::akilda Key takeaways
- Read the conditions word by word: integer, positive, distinct, consecutive, inclusive.
- Factorise large numbers into primes; most number-property questions dissolve after that.
- Remainder questions: write n = dq + r and test the smallest value.
- Percents: use multipliers and identify the correct base.
- Exponents: rewrite with a common prime base; units digits repeat in cycles.
- For 0 < x < 1, x² < x < √x; always test fractions and negatives in comparisons.
:::

## 10. Question types and strategies

**Quantitative Comparison (GRE).** You compare two quantities, and the four standard answers are "A is greater", "B is greater", "equal" and "cannot be determined". In this app a fifth, checkable statement is added. Strategy: simplify both quantities in the same way (you may add, subtract or multiply both sides by the same *positive* number), then test a set of cases: a positive integer, zero if allowed, a negative number and a fraction between 0 and 1. If two cases give different relationships, choose "cannot be determined" at once. If no variables appear, the answer can never be "cannot be determined".

**Multiple choice with one answer (GRE and GMAT Problem Solving).** Estimate before computing and use the answer choices: they are often ordered, so you can test the middle value and move up or down. Back-solving is especially effective for remainder and reverse-percent questions.

**Multiple choice with one or more answers (GRE).** In this app, these appear as Roman-numeral items (I, II, III). Test each statement separately; a single counterexample removes a statement.

**Numeric Entry (GRE).** The real exam asks you to type the answer, so there are no choices to check against. Here such items are offered as five options, but practise solving them without looking at the options first, and check units, rounding instructions and whether a fraction needs to be reduced.

**GMAT Focus Problem Solving.** No calculator: favour factorization, cancellation, benchmark fractions and divisibility rules. Average about two minutes per question across the section, and do not let one hard arithmetic item consume five minutes.

Exam tip: Keep a short error log. Most arithmetic mistakes come from a small set of traps: forgetting that zero is even, the base in percent change, adding exponents across a sum, and counting a range without the "+ 1".

:::dayanak Sources and references
- ETS, GRE General Test: test structure and Quantitative Reasoning content pages (official GRE website), consulted for the current section structure, question types, calculator policy and content areas.
- ETS, Math Review for the GRE General Test (official preparation material).
- GMAC, GMAT Focus Edition exam overview and exam content pages (mba.com and gmac.com), consulted for the Quantitative Reasoning section length, question type and calculator policy.
- All examples and questions in this chapter are original and written for this app; no official test questions are reproduced. Check the current official guides for any changes to timing or scoring.
:::
