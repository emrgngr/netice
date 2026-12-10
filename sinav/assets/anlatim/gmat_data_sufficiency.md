:::bilgi What you will learn
- Where Data Sufficiency fits in the GMAT Data Insights section
- The five fixed answer choices and a fast elimination routine (the "AD / BCE" grid)
- The difference between value questions and yes/no questions
- How to test statements with numbers, including the cases that break patterns
- The classic traps: hidden negatives, squares, identical equations, ratios without totals, weighted averages
- How to save time by not solving completely
:::

## 1. Data Sufficiency in the GMAT

The current GMAT has three sections: Quantitative Reasoning, Verbal Reasoning and Data Insights. According to GMAC, the **Data Insights** section contains five question types: Data Sufficiency, Multi-Source Reasoning, Table Analysis, Graphics Interpretation and Two-Part Analysis. GMAC currently lists the section as 20 questions in 45 minutes, and an on-screen calculator is available in Data Insights (but not in Quantitative Reasoning). Check the official mba.com exam pages for current details.

Data Sufficiency (DS) moved from the old Quantitative section into Data Insights when the GMAT Focus Edition was introduced. The mathematics is the same school-level arithmetic, algebra, geometry and statistics that appears in Quantitative Reasoning, but the task is different. You are not asked to find the answer to a problem. You are asked whether the information given is **enough** to find it.

GMAC's own advice for DS is short and useful: decide whether the information leads to a single value or to a range of values, remember that you only need to know whether the problem can be solved, and do not assume anything from figures, which are not necessarily drawn to scale.

**Exam tip:** The calculator is available, but most DS questions are solved faster by reasoning. Use the calculator only to confirm an awkward computation, never as a substitute for thinking about sufficiency.

## 2. The format and the five answer choices

Every DS question has the same structure:

- a **question stem**, which may contain given facts (for example, "n is a positive integer");
- **statement (1)** and **statement (2)**, two additional pieces of information.

You must decide which of five fixed outcomes applies. In this app the choices appear as follows:

| Choice | Meaning |
|---|---|
| A | Statement (1) alone is sufficient, but statement (2) alone is not |
| B | Statement (2) alone is sufficient, but statement (1) alone is not |
| C | Both statements together are sufficient, but neither alone is |
| D | Each statement alone is sufficient |
| E | The statements together are still not sufficient |

The choices never change, so learn them until you no longer need to read them. Two rules from the official directions are also fixed: the two statements never contradict each other, and the facts in the stem apply to both statements.

### The AD / BCE routine

A simple decision tree prevents most careless errors:

1. Test statement (1) alone.
   - If it is sufficient, the answer is **A or D**.
   - If it is not, the answer is **B, C or E**.
2. Test statement (2) alone, **forgetting everything in (1)**.
   - In the AD branch: sufficient gives D, not sufficient gives A.
   - In the BCE branch: sufficient gives B; otherwise go to step 3.
3. Only if neither statement is sufficient alone, combine them: sufficient gives C, not sufficient gives E.

Many test-takers write "AD" or "BCE" on the noteboard after step 1 and cross letters out as they go.

:::ornek Example 1 — Value question, basic routine
What is the value of y?
(1) 4y + 2 = 18
(2) y² = 16
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: A.** Statement (1): 4y = 16, so y = 4. One value: sufficient, so the answer is A or D. Statement (2): y = 4 or y = −4. Two values: not sufficient. So the answer is A. Note that you should not combine the statements here: (1) already works alone.
:::

:::dikkat Common trap: letting statement (1) leak into statement (2)
When you test statement (2), you must forget statement (1) completely. In Example 1, a candidate who still "knows" that y = 4 might think that (2) also gives y = 4 and choose D. Read statement (2) as if statement (1) did not exist.
:::

## 3. Value questions and yes/no questions

DS questions come in two kinds, and sufficiency means something slightly different in each.

### Value questions

"What is x?", "How many employees...?", "What is the area...?" A statement is sufficient only if it leads to **exactly one** value. Two values, a range of values or "it depends" all mean not sufficient.

Remember that a question can ask for a combination. If the question is "What is a + b?", the statement 2a + 2b = 14 is sufficient, even though a and b individually remain unknown.

### Yes/no questions

"Is x > 0?", "Is n divisible by 12?", "Is triangle ABC isosceles?" A statement is sufficient if it gives an answer that is **always yes** or **always no**. A definite no is just as sufficient as a definite yes. A statement is not sufficient if some cases give yes and others give no.

:::ornek Example 2 — Yes/no question with a definite "no"
If n is an integer, is n odd?
(1) n² + n is even.
(2) n = 2k for some integer k.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: B.** Statement (1): n² + n = n(n + 1), the product of two consecutive integers, is always even. So (1) is true for every integer and tells us nothing: n = 3 (odd) and n = 4 (even) both satisfy it. Not sufficient. Statement (2): n is a multiple of 2, so n is even and the answer is a definite **no**. Sufficient. The answer is B.
:::

**Exam tip:** When a statement is true for every number allowed by the stem, it carries no information. Recognising such "empty" statements saves time.

## 4. Testing statements with numbers

For yes/no questions, the fastest method is often to **try to get both answers**. Choose numbers that satisfy the statement and see whether you can obtain a yes and a no. If you can, the statement is not sufficient. If every number you try gives the same answer, look for an algebraic reason why it must always be so.

Choose numbers that are likely to break patterns:

| Category | Why it matters |
|---|---|
| Negative numbers | They reverse inequalities when you multiply or divide by them; squares hide them |
| Zero | It is even, it is neither positive nor negative, and it cannot be a divisor |
| Fractions between 0 and 1 | Squaring makes them smaller: (½)² = ¼ < ½ |
| 1 and −1 | They are their own squares or cubes in special ways |
| Large and small values | They test whether a relation holds at the extremes |

:::ornek Example 3 — Number properties, both statements sufficient
Is x < 1?
(1) x² < x
(2) x³ < x
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: D.** Statement (1): x² − x < 0 means x(x − 1) < 0, which holds only for 0 < x < 1. So x < 1: sufficient. Statement (2): x³ − x < 0 means x(x − 1)(x + 1) < 0. A sign chart shows that this holds for x < −1 or for 0 < x < 1. In both regions x < 1, so the answer is always yes: sufficient. Many candidates see two separate regions in (2) and wrongly call it insufficient; the question is only whether x < 1, and both regions satisfy it.
:::

## 5. Algebra: counting equations carefully

A familiar guideline says that you need as many different linear equations as unknowns. The guideline is useful but has three important exceptions.

1. **The question may ask for a combination.** "What is x/y?" can be answered by 3x = 5y alone, since it gives x/y = 5/3.
2. **The equations may not be different.** 3a + 2p = 5 and 6a + 4p = 10 are the same equation.
3. **Non-linear equations may have several solutions.** x² = 25 gives two values; adding a second statement may or may not remove one.

:::ornek Example 4 — Asking for a ratio
If y ≠ 0, what is the value of x/y?
(1) x + y = 16
(2) 3x = 5y
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: B.** Statement (1): x = 10, y = 6 gives 5/3, but x = 8, y = 8 gives 1. Not sufficient. Statement (2): divide both sides by 3y to get x/y = 5/3. Sufficient. You do not need x and y separately.
:::

:::ornek Example 5 — The disguised duplicate
At a market, every apple has the same price and every pear has the same price. What is the price of one apple?
(1) Three apples and two pears cost $5 in total.
(2) Six apples and four pears cost $10 in total.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: E.** Statement (1) is one equation, 3a + 2p = 5, with two unknowns. Not sufficient. Statement (2), 6a + 4p = 10, is exactly twice statement (1), so it adds no information. Prices of $1 per apple and $1 per pear, or $1.50 per apple and $0.25 per pear, satisfy both. Not sufficient even together.
:::

:::dikkat Common trap: choosing C because "two equations solve two unknowns"
Before combining, check whether the second equation is a multiple of the first. If it is, the two statements together are no stronger than one of them. The GMAT designs these items to catch candidates who count equations instead of examining them.
:::

## 6. Inequalities and signs

Inequalities create many DS traps because multiplying or dividing by a negative number reverses the direction. The statement x/y > 1 does **not** mean x > y unless you know y is positive.

:::ornek Example 6 — The sign of the denominator
Is x > y?
(1) x/y > 1
(2) y > 0
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: C.** Statement (1): x = 4, y = 2 gives x/y = 2 > 1 and x > y (yes). But x = −4, y = −2 also gives x/y = 2 > 1, while x < y (no). Not sufficient. Statement (2) says nothing about x. Not sufficient. Together: multiplying x/y > 1 by the positive number y keeps the direction, so x > y. Sufficient together.
:::

**Exam tip:** Whenever a statement divides by a variable or squares a variable, ask immediately, "What if it is negative?"

## 7. Integers, divisibility and remainders

Many DS questions use integer properties: even and odd, primes, factors, multiples, remainders and units digits. Useful facts:

- The product of two consecutive integers is always even.
- If a prime p divides a product ab, it divides a or b; so if 3 divides n², 3 divides n.
- A positive integer has an odd number of divisors exactly when it is a perfect square.
- Units digits of powers repeat in cycles: for 7ⁿ the cycle is 7, 9, 3, 1 (length 4).
- If n leaves remainder r on division by d, then n = dq + r with 0 ≤ r < d.

:::ornek Example 7 — Units digit cycle
If n is a positive integer, what is the units digit of 7ⁿ?
(1) n is divisible by 4.
(2) n is even.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: A.** The units digits of 7¹, 7², 7³, 7⁴ are 7, 9, 3, 1, and the cycle repeats every 4. Statement (1): n is a multiple of 4, so the units digit is always 1. Sufficient. Statement (2): n = 2 gives 9, n = 4 gives 1. Not sufficient.
:::

## 8. Word problems: ratios, rates, percentages and averages

### Ratios and totals

A ratio or percentage alone tells you the **shape** of a group, not its **size**. "60 percent of the marbles are blue" is true of 5 marbles or 500. Combined with one actual number, however, a ratio usually fixes everything.

:::ornek Example 8 — Ratio plus one count
A jar contains only red and blue marbles. How many red marbles are in the jar?
(1) Three fifths of the marbles in the jar are blue.
(2) There are 12 blue marbles in the jar.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: C.** Statement (1) gives only a ratio (red : blue = 2 : 3). Not sufficient. Statement (2) gives the number of blue marbles but nothing about red. Not sufficient. Together: 12 blue marbles are three fifths of the total, so the total is 20 and there are 8 red marbles. Sufficient together.
:::

### Rates and work

Work problems use rates: if a machine finishes a job in t hours, its rate is 1/t of the job per hour, and rates of machines working together add.

:::ornek Example 9 — Two different routes to the same rate
Machines A and B, working together at their constant rates, complete an order in 6 hours. How many hours would machine A, working alone, take to complete the order?
(1) Machine B, working alone, would take 10 hours.
(2) Machine A works at two thirds of the rate of machine B.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: D.** From the stem, a + b = 1/6 of the order per hour. Statement (1): b = 1/10, so a = 1/6 − 1/10 = 1/15, and A alone takes 15 hours. Sufficient. Statement (2): a = (2/3)b, so (5/3)b = 1/6, b = 1/10 and a = 1/15: again 15 hours. Sufficient. The stem's information is used with each statement.
:::

### Percentages

Successive percentage changes multiply: an increase of p percent followed by a decrease of q percent gives a factor of (1 + p/100)(1 − q/100). The order does not matter, but the sizes do.

:::ornek Example 10 — Successive percentage changes
The price of a product was increased by p percent and the new price was then reduced by q percent, where p and q are positive. Is the final price greater than the original price?
(1) p > q
(2) q = 20
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: E.** The final price is the original price times (1 + p/100)(1 − q/100). Statement (1): p = 30, q = 20 gives 1.3 × 0.8 = 1.04 (yes), but p = 21, q = 20 gives 1.21 × 0.8 = 0.968 (no). Not sufficient. Statement (2) alone leaves p free. Not sufficient. Together, the same two cases (both have q = 20 and p > q) give yes and no. Not sufficient. The trap is the intuition that a larger increase than decrease must leave a gain.
:::

### Averages and statistics

The **mean** of a group times the number of members gives the sum. A combined mean of two groups is a **weighted** average and needs the group sizes. The **standard deviation** depends only on how spread out the values are, not on where they are: adding the same number to every value does not change it.

:::ornek Example 11 — Standard deviation from spacing
What is the standard deviation of the three numbers a, b and c?
(1) b − a = 3 and c − b = 3.
(2) The average (arithmetic mean) of a, b and c is 10.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: A.** Statement (1): the numbers are a, a + 3, a + 6. Their distances from the mean (a + 3) are 3, 0 and 3 whatever a is, so the standard deviation is fixed. Sufficient (you do not need to compute it; it equals √6, about 2.45, if you use the population formula). Statement (2): {10, 10, 10} has standard deviation 0, while {5, 10, 15} does not. Not sufficient.
:::

## 9. Geometry in Data Sufficiency

Figures in DS are **not necessarily drawn to scale**. Do not assume that a line is straight, that two lines are parallel, that an angle is a right angle or that two lengths are equal unless the text says so. On the other hand, use geometric facts that are always true: the angles of a triangle add up to 180°, three sides determine a triangle, and the Pythagorean theorem applies to right triangles.

A powerful idea is **determination**: if the information fixes the shape completely (for example, three sides of a triangle, or two sides and the included angle), then any length, angle or area of that shape is fixed too, and the information is sufficient even if computing the value would be tedious.

:::ornek Example 12 — Triangle angles
In triangle ABC, is the triangle isosceles?
(1) Angle A measures 50°.
(2) Angle B measures 80°.
A) Statement (1) ALONE is sufficient, but statement (2) alone is not sufficient.
B) Statement (2) ALONE is sufficient, but statement (1) alone is not sufficient.
C) BOTH statements TOGETHER are sufficient, but NEITHER statement ALONE is sufficient.
D) EACH statement ALONE is sufficient.
E) Statements (1) and (2) TOGETHER are NOT sufficient.
---
**Answer: C.** Statement (1): angles 50°, 65°, 65° (isosceles) or 50°, 60°, 70° (not). Not sufficient. Statement (2): 80°, 50°, 50° (isosceles) or 80°, 60°, 40° (not). Not sufficient. Together, angle C = 180° − 50° − 80° = 50° = angle A, so two angles are equal and the triangle is isosceles. Sufficient together.
:::

:::dikkat Common trap: trusting the picture
If a figure shows an angle that looks like 90°, it may be 88° or 95°. If two segments look equal, they may not be. Use only what the stem and the statements state, plus geometric facts that are always true. GMAC's own guidance repeats this point for Data Sufficiency.
:::

## 10. Do not solve completely

DS rewards **knowing that** a unique answer exists, not **finding** it. In Example 9 you could stop as soon as you saw that statement (2) gave one linear equation in one unknown. In a speed problem that leads to a quadratic, you only need to check that exactly one root is acceptable (for example, one positive root). In a geometry problem, you only need to see that the figure is determined.

Signs that you can stop early:

- one linear equation in one unknown (with a non-zero coefficient);
- two genuinely different linear equations in two unknowns;
- a fully determined shape;
- a yes/no question where an algebraic argument shows the answer is forced.

Signs that you should keep checking:

- squares, absolute values or even powers (possible sign ambiguity);
- division by a variable (possible negative or zero);
- "integer" or "positive" restrictions that might remove or keep a second solution;
- percentages without bases, ratios without totals, averages without weights.

## 11. A step-by-step method

1. **Read the stem carefully.** Note restrictions (integer, positive, non-zero) and whether the question asks for a value or a yes/no answer. Rephrase it if possible: "Is x² > x?" becomes "Is x > 1 or x < 0?"
2. **Decide what you need.** "To answer, I need x, or I need the sign of x, or I need the ratio of boys to girls."
3. **Test statement (1) alone.** Write AD or BCE.
4. **Test statement (2) alone.** Forget (1).
5. **Combine only if necessary.**
6. **Check traps:** negatives, zero, fractions, identical equations, unused restrictions.

## 12. Summary table

| Situation | Usually sufficient? | Why |
|---|---|---|
| One linear equation, one unknown | Yes | Unique solution |
| x² = k with k > 0 | No | Two signs |
| x³ = k | Yes | Cubes keep the sign |
| Two equations, one a multiple of the other | No | Same information |
| Ratio or percent only, count asked | No | Size unknown |
| Ratio plus one actual count | Usually yes | Ratio scales the count |
| Two group means, combined mean asked | No | Weights unknown |
| Equal spacing of values, SD asked | Yes | SD depends only on spread |
| Three sides of a triangle, area asked | Yes | Triangle determined |
| x/y > 1, x > y asked | No | y may be negative |

:::akilda Key takeaways
- Learn the five fixed choices and use the AD / BCE routine.
- Value questions need exactly one value; yes/no questions need always yes or always no.
- A definite "no" is sufficient.
- Test each statement alone first, and forget statement (1) while testing statement (2).
- Try negatives, zero and fractions to break patterns.
- Count genuinely different equations; watch for disguised duplicates.
- Do not solve completely: stop when you know whether a unique answer exists.
:::

## 13. Question types and strategies

**Linear algebra:** count different equations and check whether the question asks for a combination that one equation already provides.

**Quadratics, squares and absolute values:** list both signs; see whether a restriction or the other statement removes one.

**Inequalities:** never multiply or divide by a variable of unknown sign; consider negatives and fractions.

**Number properties:** use parity, prime factors, divisibility rules, remainder forms (n = dq + r) and units-digit cycles; test small integers systematically.

**Word problems:** translate into equations; ratios need a count, averages need weights, percentage comparisons need bases.

**Statistics:** mean × count = sum; median depends on order; standard deviation depends on spread, not position.

**Geometry:** ignore appearances; ask whether the information determines the figure.

**Exam tip:** If you cannot decide quickly between C and E, write down two concrete cases that satisfy both statements. If they give different answers, it is E; if every attempt gives the same answer and you can see why, it is C.

:::dayanak Sources and references
This lesson was written originally for Netice Sınav. The description of the GMAT Data Insights section (five question types including Data Sufficiency, 20 questions in 45 minutes, on-screen calculator available in Data Insights but not in Quantitative Reasoning) and GMAC's general advice on Data Sufficiency (single value versus range, figures not necessarily drawn to scale) are based on the official GMAC pages on mba.com, "Exam Structure", "What does the exam cover?" and "Data Insights" prep strategies, and on the GMAT Official Guide series. The answer choices are described in this app's own wording. All questions are original, and each one was checked by systematic case testing. Check the current official information on mba.com before test day.
:::
