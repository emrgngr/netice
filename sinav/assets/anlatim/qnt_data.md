:::bilgi What you will learn
- Where statistics, counting, probability and data interpretation appear on the GRE and on the GMAT Focus Edition
- Mean, median, mode and weighted averages, with the "work with sums" technique
- Range, standard deviation, quartiles, interquartile range, percentiles and box plots
- The normal distribution and its 68–95–99.7 pattern
- Counting: the multiplication principle, permutations, combinations, arrangements with restrictions or repeated items
- Probability: complements, "and" and "or" rules, drawing without replacement, conditional probability
- Reading tables and graphs described in words, and avoiding the classic interpretation traps
:::

## 1. Data analysis on the two exams

Data analysis is one of the four content areas of the GRE Quantitative Reasoning measure. ETS lists descriptive statistics (mean, median, mode, range, standard deviation, interquartile range, quartiles and percentiles), interpretation of tables and graphs (line graphs, bar graphs, circle graphs, box plots, scatterplots and frequency distributions), elementary probability including conditional probability, random variables and probability distributions including the normal distribution, and counting methods such as combinations, permutations and Venn diagrams. Inferential statistics is not tested. The GRE also contains Data Interpretation sets: groups of questions that refer to the same table or graph.

On the GMAT Focus Edition, the Quantitative Reasoning section focuses on arithmetic and algebra in Problem Solving questions without a calculator; basic statistics, counting, sets and probability belong to that arithmetic foundation. Extended work with tables, graphs and multi-source data has moved to the separate Data Insights section (which has its own question types and allows an on-screen calculator). Check the current official content outline on mba.com for the exact list of topics.

In this app, all graphs and tables are described in words, so reading carefully is part of the skill. Most data questions on both exams test understanding more than computation: what happens to the mean when a value is added, which data set is more spread out, whether order matters in a count.

Exam tip: In every data question, ask first: "Do I need the exact value, or only a comparison?" Many questions can be answered without computing a single standard deviation.

## 2. Measures of centre

### Mean

The arithmetic mean (average) is the sum of the values divided by their number. The most useful rearrangement is **sum = mean × count**. It turns almost every "average" word problem into simple addition and subtraction: if 6 tests average 84, their total is 504; to average 86 over 7 tests, the total must be 602, so the next test must be 98.

The mean is sensitive to extreme values (outliers). In {3, 5, 7, 9, 21}, the value 21 pulls the mean up to 9, above the median 7.

### Median

The median is the middle value of the **sorted** list. With an odd count it is the single middle value; with an even count it is the average of the two middle values. The most common error is forgetting to sort first. The median is resistant to outliers: changing the largest value of a list does not change the median.

### Mode

The mode is the most frequent value. A list can have several modes or none.

### Weighted average

When groups of different sizes are combined, the overall mean is a weighted average: (n₁m₁ + n₂m₂)/(n₁ + n₂). The result lies between the group means and closer to the larger group. Combining a class of 20 with mean 70 and a class of 30 with mean 80 gives 76, not 75.

### Evenly spaced lists

For consecutive integers or any evenly spaced list, mean = median = (first + last)/2. The mean of five consecutive integers is the middle one.

:::ornek Example 1 — Removing values
The average of 8 numbers is 15. Two of the numbers, whose average is 9, are removed. What is the average of the remaining numbers?
A) 15
B) 16
C) 17
D) 18
E) 21
---
Total of 8 numbers: 8 × 15 = 120. Total removed: 2 × 9 = 18. Remaining total: 102, spread over 6 numbers: 102 ÷ 6 = 17. Removing values below the average must raise the average, which eliminates A immediately. Choice E (21) is (15 − 9) added to 15, a meaningless shortcut. **Answer: C.**
:::

:::ornek Example 2 — Median and mode
For the data 4, 9, 2, 9, 6, 7, 3, 9, 5, what is the mode minus the median?
A) 1
B) 2
C) 3
D) 4
E) 5
---
Sort: 2, 3, 4, 5, 6, 7, 9, 9, 9. With 9 values, the median is the 5th value, 6. The mode is 9 (it appears three times). Mode − median = 9 − 6 = 3. Taking the middle of the unsorted list (6 happens to be the 5th value there too) works here only by luck; always sort. **Answer: C.**
:::

:::ornek Example 3 — Weighted average with percents
In a class, 30% of the students scored an average of 90 on an exam and the rest scored an average of 70. What was the average score of the whole class?
A) 76
B) 78
C) 80
D) 82
E) 84
---
Use the percents as weights: 0.3 × 90 + 0.7 × 70 = 27 + 49 = 76. Choice C (80) is the simple average of 90 and 70; the class average must be closer to 70, because most students are in that group. **Answer: A.**
:::

Exam tip: When a question gives averages, convert them to sums immediately. When it combines groups, think "weighted average, closer to the bigger group".

## 3. Measures of spread

### Range

Range = maximum − minimum. It depends only on the two extreme values.

### Standard deviation

The standard deviation (SD) measures how far values typically lie from the mean. To compute the population SD: find the mean, find each deviation from the mean, square the deviations, average the squares (this is the variance) and take the square root. On the GRE you will seldom compute an SD fully; instead you must judge and compare.

Key properties:

- SD is 0 exactly when all values are equal.
- Adding the same constant to every value does not change the SD (the whole list shifts).
- Multiplying every value by k multiplies the SD by |k|.
- Values clustered close to the mean give a small SD; values far from the mean (on either side) give a large SD.
- The number of values is not what matters; distances from the mean are.

### Quartiles, IQR and box plots

The quartiles divide sorted data into four groups of roughly equal size: Q1 (first quartile), Q2 (the median) and Q3. A common method takes Q1 and Q3 as the medians of the lower and upper halves of the data (excluding the overall median when the count is odd). Different textbooks use slightly different conventions, so follow the definition given in a question. The interquartile range is IQR = Q3 − Q1; it measures the spread of the middle half of the data and is resistant to outliers.

A **box plot** displays the five-number summary: minimum, Q1, median, Q3, maximum. The box spans Q1 to Q3, a line marks the median, and whiskers extend to the extremes. A longer right whisker or a wider right half of the box suggests right skew. A box plot does not show the mean.

### Percentiles

The pth percentile is a value at or below which about p% of the data lie. If a score is higher than 30 of 40 scores, it is near the 75th percentile. A percentile is a position, not a percent score on a test.

:::ornek Example 4 — Quantitative Comparison of spread
Set P: 2, 4, 6, 8, 10
Set Q: 4, 5, 6, 7, 8
Quantity A: the standard deviation of set P
Quantity B: the standard deviation of set Q
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Both quantities are equal to 0.
---
Both sets have mean 6. The deviations in P are −4, −2, 0, 2, 4; in Q they are −2, −1, 0, 1, 2. Every deviation in P is twice the corresponding deviation in Q, so P has the larger standard deviation (in fact exactly twice as large). No set has all values equal, so neither SD is 0. **Answer: A.**
:::

:::ornek Example 5 — Interquartile range
For the data 3, 7, 8, 12, 13, 14, 18, 21, 23, what is the interquartile range, if Q1 and Q3 are the medians of the values below and above the median?
A) 10
B) 11
C) 12
D) 15
E) 20
---
The median is the 5th of 9 values: 13. The lower half is 3, 7, 8, 12, with median (7 + 8)/2 = 7.5. The upper half is 14, 18, 21, 23, with median (18 + 21)/2 = 19.5. IQR = 19.5 − 7.5 = 12. Choice E is the range, 23 − 3. **Answer: C.**
:::

:::dikkat Common trap: what changes the standard deviation
Adding 100 to every value leaves the standard deviation unchanged, even though every number becomes much larger. Conversely, a small data set can have a large SD if its values are far apart. Do not confuse "large numbers" with "large spread", and do not confuse the number of data points with their dispersion.
:::

Exam tip: To compare standard deviations, compare distances from the mean. Line the sets up around their means and see which one is more spread out.

## 4. The normal distribution

A normal distribution is symmetric and bell-shaped; its mean, median and mode coincide. The empirical rule gives approximate shares:

| Interval | Share of values |
|---|---|
| within 1 SD of the mean | about 68% |
| within 2 SD of the mean | about 95% |
| within 3 SD of the mean | about 99.7% |

By symmetry, about 34% lie between the mean and 1 SD above it, about 13.5% between 1 and 2 SD above it, and about 2.5% more than 2 SD above it. A value's distance from the mean measured in standard deviations is often called a z-score: z = (value − mean)/SD.

:::ornek Example 6 — Normal distribution
The weights of packages from a machine are approximately normally distributed with a mean of 70 g and a standard deviation of 8 g. Approximately what percent of the packages weigh more than 86 g?
A) 2.5%
B) 5%
C) 16%
D) 34%
E) 47.5%
---
86 g is (86 − 70)/8 = 2 standard deviations above the mean. About 95% of values lie within 2 SD, so about 5% lie outside, split equally between the two tails: about 2.5% above 86 g. Choice B forgets to split the 5% between the tails; choice C corresponds to 1 SD. **Answer: A.**
:::

Exam tip: Sketch the bell curve and mark the mean and ±1, ±2 SD. Then add up the regions you need: 34, 13.5, 2.5 on each side.

## 5. Counting

### Multiplication principle

If one choice can be made in m ways and a second, independent choice in n ways, the pair can be made in m × n ways. Outfits, codes and menus are counted this way.

### Permutations and combinations

| Situation | Formula | Example |
|---|---|---|
| Arrange all n distinct items | n! | 5 people in a row: 120 |
| Arrange k of n (order matters) | n!/(n − k)! | gold, silver, bronze among 5: 60 |
| Choose k of n (order does not matter) | n!/[k!(n − k)!] | committee of 3 from 8: 56 |
| Arrange n items with repeats | n!/(a! b! …) | letters of LEVEL: 30 |

Ask: "If I swap two chosen items, is it a different outcome?" If yes, order matters (permutation); if no, use a combination. Note that C(n, k) = C(n, n − k): choosing 3 to include is the same as choosing 7 to exclude from 10.

### Restrictions

- **Must be together:** glue the items into one block, arrange the blocks, then multiply by the arrangements inside the block.
- **Must not be together:** total arrangements minus arrangements where they are together.
- **At least one:** total minus "none".
- **Separate groups:** choose from each group separately and multiply (2 men from 5 and 2 women from 4: 10 × 6).

:::ornek Example 7 — Multiplication principle
How many three-digit positive integers have only odd digits?
A) 60
B) 100
C) 125
D) 225
E) 729
---
Each of the three positions can be 1, 3, 5, 7 or 9: 5 choices, independently. 5 × 5 × 5 = 125. Zero is not odd, so there is no issue with a leading zero. Choice E (9³) allows all nonzero digits. **Answer: C.**
:::

:::ornek Example 8 — Combinations
At a meeting, each of 10 people shakes hands exactly once with each of the others. How many handshakes take place?
A) 20
B) 45
C) 90
D) 100
E) 120
---
A handshake is an unordered pair of people, so the count is C(10, 2) = (10 × 9)/2 = 45. Choice C (90) counts each handshake twice (A with B and B with A). **Answer: B.**
:::

:::ornek Example 9 — Repeated letters
How many different arrangements of the letters of the word LEVEL are possible?
A) 20
B) 24
C) 30
D) 60
E) 120
---
There are 5 letters, with L appearing twice and E appearing twice. Divide 5! by the arrangements of the identical letters: 120/(2! × 2!) = 120/4 = 30. Choice E ignores the repeats; choice D divides by only one 2!. **Answer: C.**
:::

Exam tip: Before applying a formula, decide whether order matters and whether repetition is allowed. Those two decisions choose the formula for you.

## 6. Probability

### Basic rules

For equally likely outcomes, P(event) = favourable outcomes ÷ total outcomes. Every probability is between 0 and 1.

- **Complement:** P(not A) = 1 − P(A). Use it for "at least one".
- **And (independent events):** P(A and B) = P(A) × P(B).
- **Or:** P(A or B) = P(A) + P(B) − P(A and B). If A and B cannot happen together (mutually exclusive), the last term is 0.
- **Without replacement:** after each draw the totals change; multiply the changing fractions, or count with combinations.

### Conditional probability

P(A | B), "the probability of A given B", restricts attention to the outcomes in which B happened: P(A | B) = P(A and B)/P(B). With a two-way table, the condition tells you which row or column becomes the new total. Confusing P(A | B) with P(B | A) is the classic error.

:::ornek Example 10 — At least one success
An archer hits a target with probability 0.6 on each shot, independently. If she shoots twice, what is the probability that she hits the target at least once?
A) 0.36
B) 0.6
C) 0.84
D) 0.96
E) 1.2
---
P(miss both) = 0.4 × 0.4 = 0.16, so P(at least one hit) = 1 − 0.16 = 0.84. Choice A is P(both hit); choice E adds the probabilities and exceeds 1, which is impossible. **Answer: C.**
:::

:::ornek Example 11 — Without replacement
A box contains 10 bulbs, 3 of which are defective. Two bulbs are chosen at random without replacement. What is the probability that exactly one is defective?
A) 9/100
B) 21/100
C) 3/10
D) 7/15
E) 1/2
---
Count with combinations: favourable selections = 3 × 7 = 21 (one defective, one good); all selections = C(10, 2) = 45. Probability = 21/45 = 7/15. Check with sequences: P(D then G) + P(G then D) = (3/10)(7/9) + (7/10)(3/9) = 42/90 = 7/15. Choice B assumes replacement and only one order. **Answer: D.**
:::

:::ornek Example 12 — Conditional probability from a table
A survey of 200 people found that 80 of the 120 adults and 20 of the 80 teenagers prefer tea. If a person who prefers tea is selected at random, what is the probability that the person is an adult?
A) 2/5
B) 1/2
C) 3/5
D) 2/3
E) 4/5
---
The condition is "prefers tea", so the new total is 80 + 20 = 100. Of these, 80 are adults: 80/100 = 4/5. Choice D is P(tea | adult) = 80/120, the reverse condition; choice A is 80/200. **Answer: E.**
:::

:::ornek Example 13 — "Or" probability
A card is drawn at random from 20 cards numbered 1 to 20. What is the probability that the number is a multiple of 3 or a multiple of 5?
A) 1/4
B) 2/5
C) 9/20
D) 1/2
E) 11/20
---
Multiples of 3: 6 (3, 6, 9, 12, 15, 18). Multiples of 5: 4 (5, 10, 15, 20). Both: 1 (15). Favourable: 6 + 4 − 1 = 9, so the probability is 9/20. Choice D forgets to subtract the double-counted 15. **Answer: C.**
:::

:::dikkat Common trap: independent is not the same as mutually exclusive
Mutually exclusive events cannot happen together, so P(A and B) = 0 and you add their probabilities for "or". Independent events do not influence each other, so you multiply for "and". Two events with positive probabilities that are mutually exclusive are never independent: if one happens, the other certainly does not. Also remember that P(A | B) and P(B | A) are usually different numbers.
:::

Exam tip: Read "given", "if" and "among those who" as signals for conditional probability. Identify the new total first.

## 7. Interpreting tables and graphs

GRE Data Interpretation sets present one display and ask several questions about it. ETS notes that graphical displays are drawn to scale, so you may read values from them, but always use exact numbers when they are given. In this app, displays are described in text; the reasoning is identical.

A reliable routine:

1. Read the title, the axis labels and the units (thousands? percent? per month?).
2. Note whether the display shows amounts or percents. A circle graph shows parts of a whole; a 20% sector has a central angle of 0.2 × 360° = 72°.
3. For each question, identify the exact cells needed before calculating.
4. Estimate first; answer choices are often far enough apart.

Common traps: percent change uses the earlier value as the base; an average of percents is not the percent of a combined total when group sizes differ; a larger percent of a smaller total can be fewer items.

:::ornek Example 14 — Greatest percent change
A shop's monthly sales were: January 120, February 150, March 90, April 180, May 160 (units). In which month was the percent increase over the previous month greatest?
A) February
B) March
C) April
D) May
E) It cannot be determined from the data.
---
Compute changes relative to the previous month: February +30/120 = +25%; March −60/150 = −40% (a decrease); April +90/90 = +100%; May −20/180 ≈ −11%. The greatest increase is in April. The largest *absolute* increase is also April here, but in general the two can differ, which is why you must divide by the earlier value. **Answer: C.**
:::

Exam tip: In a Data Interpretation set, spend the first 30 seconds understanding the display before reading the first question. That investment pays back across all the questions in the set.

## 8. Summary table

| Concept | Key fact |
|---|---|
| Mean | sum ÷ count; sum = mean × count |
| Median | middle of sorted data |
| Weighted average | closer to the larger group |
| Standard deviation | unchanged by adding a constant; × \|k\| when scaled by k |
| IQR | Q3 − Q1; resistant to outliers |
| Normal | 68% / 95% / 99.7% within 1 / 2 / 3 SD |
| Permutations | order matters: n!/(n − k)! |
| Combinations | order does not matter: n!/[k!(n − k)!] |
| At least one | 1 − P(none) |
| Conditional | restrict to the given condition's total |

:::akilda Key takeaways
- Convert averages to sums; sort before finding a median.
- Spread depends on distances from the mean, not on the size of the numbers.
- Decide order and repetition before choosing a counting formula.
- Multiply for independent "and"; subtract the overlap for "or"; use complements for "at least one".
- In conditional probability, the condition defines the denominator.
- In graphs, read units and use the earlier value as the base for percent change.
:::

## 9. Question types and strategies

**Quantitative Comparison (GRE).** Data questions are well suited to comparisons that need no computation: mean versus median (outliers pull the mean), two standard deviations (compare spreads), C(n, k) versus C(n, n − k) (always equal), a probability versus 1/2. Look for structure before calculating.

**Multiple choice, one or more answers (GRE).** Questions such as "Which of the following must be true about the new data set?" test properties: how mean, median, range and SD respond to changes. In this app they appear as Roman-numeral items. Test each statement with a small example.

**Numeric Entry (GRE, adapted to five options here).** Probabilities may need to be entered as fractions; do not round unless the question says so.

**GMAT Focus Problem Solving.** Without a calculator, prefer counting by structure (complements, symmetry) over listing large cases, and simplify fractions as you go.

**Data Interpretation sets (GRE).** Several questions share one display. Questions often move from simple reading to percent change to estimation. Use the calculator for multi-digit arithmetic but estimate first to catch entry errors.

Exam tip: Many data answers can be checked by common sense: a probability cannot exceed 1, an average must lie between the smallest and largest values, and a combined average lies between the group averages.

:::dayanak Sources and references
- ETS, GRE General Test: Quantitative Reasoning content description (official GRE website), consulted for the data analysis topics, Data Interpretation sets and the statement that inferential statistics is not tested.
- ETS, Math Review for the GRE General Test (official preparation material), data analysis chapter.
- GMAC, GMAT Focus Edition exam overview and exam content pages (gmac.com, mba.com), consulted for the division between Quantitative Reasoning and Data Insights.
- All examples and questions are original and written for this app; no official test questions are reproduced. Check the current official guides for the latest content outlines.
:::
