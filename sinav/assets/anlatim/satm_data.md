:::bilgi What you will learn
- The place of Problem-Solving and Data Analysis on the digital SAT and on ACT Math
- Ratios, rates, proportional relationships and scale
- Unit conversion with dimensional analysis, including area and volume units
- Percentages: percent of a quantity, percent change, successive changes, reverse percent problems and percentage points
- One-variable data: mean, median, mode, range and a qualitative understanding of standard deviation; the effect of outliers
- Two-variable data: scatterplots, lines of best fit, residuals, and linear versus exponential models
- Probability, two-way tables and conditional probability
- Inference from samples, margin of error, and what different study designs allow you to conclude
:::

## 1. An Overview of the Domain

**Problem-Solving and Data Analysis** accounts for roughly 15 percent of digital SAT Math, according to the College Board's test specifications: in practice, a handful of questions in each module. It is the most "real-world" domain on the test. Questions describe surveys, recipes, maps, experiments, prices and population changes, and they often include a table, a bar graph, a dot plot or a scatterplot. ACT Math assesses the same skills, particularly in its statistics and probability and number and quantity categories.

These questions are rarely difficult computationally. What makes them tricky is **reading**: deciding which number is the whole in a percent problem, which group is the condition in a probability problem, or which population a survey actually represents. The built-in Desmos calculator helps with arithmetic, but it cannot tell you what to divide by. This explanation therefore emphasizes setup and interpretation. As always, check the current official guide for the latest format details.

Exam tip: Before computing anything, underline (mentally) the quantity asked for and its units. Many distractors are correct numbers in the wrong units or for the wrong group.

## 2. Ratios, Rates and Proportions

A **ratio** compares two quantities of the same kind, such as 3 cups of flour to 2 cups of sugar (3 : 2). A **rate** compares quantities with different units, such as 60 miles per hour or $4.50 per kilogram. A **unit rate** has a denominator of 1.

Two quantities are **proportional** when their ratio is constant: y = kx. Graphically, this is a straight line through the origin. To solve a proportion, write two equal ratios with the same order of units and cross-multiply.

For instance, if 5 notebooks cost $8.75, then 12 notebooks cost 12 × (8.75/5) = 12 × 1.75 = $21.00. Writing the unit rate first ($1.75 per notebook) makes the calculation transparent.

:::ornek Example 1 — Scale model
A model car is built at a scale of 1 : 24. The real car is 4.32 meters long. How long is the model, in centimeters?
A) 1.8
B) 18
C) 24
D) 103.68
E) 180
---
The model is 1/24 of the real length: 4.32 ÷ 24 = 0.18 meters. Converting to centimeters, 0.18 × 100 = **18** centimeters, choice B. Choice A forgets that 1 meter is 100 centimeters (uses 10), and choice D multiplies by 24 instead of dividing.
:::

### Combined rates

When two workers, machines or pipes work together, **add their rates**, not their times. If pipe A fills a tank in 6 hours (rate 1/6 tank per hour) and pipe B in 3 hours (rate 1/3), together they fill 1/6 + 1/3 = 1/2 tank per hour, so they take 2 hours. A useful check: the combined time must be less than the faster individual time.

Exam tip: Write rates as fractions with units ("tank per hour", "pages per minute") so that the units guide the operation.

## 3. Units and Conversion

The safest method is **dimensional analysis**: multiply by conversion factors written as fractions equal to 1, arranged so that the unwanted units cancel.

Example: convert 72 kilometers per hour to meters per second.

72 km/h × (1,000 m / 1 km) × (1 h / 3,600 s) = 72,000/3,600 m/s = 20 m/s.

### Area and volume units

For squared units, square the conversion factor; for cubed units, cube it. Since 1 m = 100 cm, we have 1 m² = 100² cm² = 10,000 cm² and 1 m³ = 100³ cm³ = 1,000,000 cm³. Forgetting to square or cube the factor is one of the most frequent errors in this domain.

:::ornek Example 2 — Area units
A rectangular floor measures 4.5 meters by 6 meters. What is its area in square centimeters?
A) 2,700
B) 10,800
C) 27,000
D) 270,000
E) 2,700,000
---
The area is 4.5 × 6 = 27 square meters. Each square meter contains 100 × 100 = 10,000 square centimeters, so the area is 27 × 10,000 = **270,000** square centimeters, choice D. Choice A multiplies by 100 only, treating square units like linear units. Choice C multiplies by 1,000, and choice E multiplies by 100,000; only 100² = 10,000 is correct.
:::

| Conversion | Linear | Square | Cubic |
|---|---|---|---|
| m to cm | × 100 | × 10,000 | × 1,000,000 |
| ft to in | × 12 | × 144 | × 1,728 |
| yd to ft | × 3 | × 9 | × 27 |

## 4. Percentages

### The three basic percent questions

Every basic percent question is a version of **part = percent × whole**:

- What is 35% of 240? Part = 0.35 × 240 = 84.
- 18 is what percent of 72? Percent = 18/72 = 0.25 = 25%.
- 30 is 40% of what number? Whole = 30/0.40 = 75.

### Percent change and multipliers

**Percent change = (new − old) / old × 100%.** Always divide by the **original** value.

It is often faster to use **multipliers**: an increase of p% multiplies by (1 + p/100), and a decrease of p% multiplies by (1 − p/100). A 15% discount means paying 85% (× 0.85); an 8% tax means paying 108% (× 1.08).

### Reverse percent problems

If you know the value **after** a change, divide by the multiplier to recover the original. Subtracting the percent of the new value is wrong, because the percent was taken of the original.

:::ornek Example 3 — Reverse percent
The total cost of a meal, including an 8% sales tax, is $54.00. What was the cost of the meal before tax?
A) $49.68
B) $50.00
C) $46.00
D) $58.32
E) $49.80
---
The total is 108% of the pre-tax price: 1.08p = 54, so p = 54 ÷ 1.08 = **$50.00**, choice B. Choice A subtracts 8% of $54 (54 × 0.92 = 49.68), which is the classic error. Choice D adds tax again, and choice C subtracts $8 as if the percent were a dollar amount.
:::

### Successive changes

Successive percent changes **multiply**. An increase of 10% followed by another 10% is 1.10 × 1.10 = 1.21, a total increase of 21%, not 20%. An increase of 20% followed by a decrease of 20% is 1.2 × 0.8 = 0.96, a net decrease of 4%.

:::ornek Example 4 — Successive increases
The number of visitors to a museum increased by 10% from 2022 to 2023 and by another 10% from 2023 to 2024. By what percent did the number of visitors increase from 2022 to 2024?
A) 10%
B) 20%
C) 21%
D) 11%
E) 100%
---
Multiply the factors: 1.10 × 1.10 = 1.21. The 2024 number is 121% of the 2022 number, an increase of **21%**, choice C. Choice B adds the percents, ignoring that the second 10% is taken of a larger number. If there were 1,000 visitors in 2022, there were 1,100 in 2023 and 1,210 in 2024.
:::

### Percent versus percentage points

When a quantity that is itself a percent changes, distinguish the two kinds of change. If an interest rate rises from 4% to 5%, it rises by **1 percentage point**, but by **25 percent** (because 1 is 25% of 4).

:::ornek Example 5 — Percentage points
The unemployment rate in a region fell from 8% to 6%. Which statement is accurate?
A) The rate fell by 2%.
B) The rate fell by 2 percentage points, which is a 25% decrease.
C) The rate fell by 25 percentage points.
D) The rate fell by 33% because 2 is a third of 6.
E) The rate fell by 2 percentage points, which is a 2% decrease.
---
The difference 8% − 6% is **2 percentage points**. As a percent change relative to the original rate, (6 − 8)/8 = −0.25, a 25% decrease. So choice B is correct. Choice D divides by the new value, and choices A and E confuse percentage points with percent change.
:::

:::dikkat Common trap: dividing by the wrong whole
In percent change, divide by the *original* value. In conditional probability, divide by the *size of the given group*. In "what percent of", divide by the quantity after "of". Almost every Data Analysis distractor uses the wrong denominator.
:::

## 5. One-Variable Data: Center and Spread

### Measures of center

- **Mean** (average): sum of the values divided by the number of values.
- **Median**: the middle value when the data are ordered; with an even number of values, the mean of the two middle values.
- **Mode**: the most frequent value.

A powerful tool is to work with **sums**: if 6 numbers have a mean of 15, their sum is 90. Adding or removing values changes the sum in a predictable way.

### Outliers

An outlier is a value far from the rest. It pulls the mean strongly toward itself but barely moves the median. That is why reports about income and house prices usually give the median.

:::ornek Example 6 — Mean, median and an outlier
A small company has five employees with annual salaries (in thousands of dollars) of 40, 42, 45, 48 and 250. Which statement is true?
A) The mean is 45 and the median is 85.
B) The mean is 85 and the median is 45, so the median better represents a typical salary.
C) The mean and median are both 85.
D) The mean is 85 and the median is 45, so the mean better represents a typical salary.
E) The mean is 45 and the median is 45.
---
The sum is 40 + 42 + 45 + 48 + 250 = 425, so the mean is 425/5 = 85. The ordered middle value is 45, so the median is 45. Four of the five salaries are between 40 and 48; the mean of 85 is inflated by the single outlier, so the median is the better summary. The answer is **B**.
:::

### Spread: range and standard deviation

The **range** is maximum − minimum. The **standard deviation** measures how far the values typically are from the mean. The SAT does not ask you to compute standard deviation by formula; it asks you to compare it:

- Data clustered tightly around the mean → small standard deviation.
- Data spread out, especially with values far from the mean → large standard deviation.
- Adding the same constant to every value does not change the standard deviation; multiplying every value by a constant multiplies the standard deviation by that constant (in absolute value).

:::ornek Example 7 — Comparing standard deviations
Two classes took the same quiz, scored from 0 to 10. In class P, the scores were 4, 5, 5, 5, 6. In class Q, the scores were 1, 3, 5, 7, 9. Which statement is true?
A) The classes have the same mean, and class P has the greater standard deviation.
B) Class Q has the greater mean and the greater standard deviation.
C) The classes have the same mean, and class Q has the greater standard deviation.
D) The classes have the same standard deviation because they have the same median.
E) Class P has the greater mean, and the standard deviations are equal.
---
Both classes have a sum of 25 over 5 students, so both means are 5 (and both medians are 5). Class Q's scores are spread far from 5, while class P's scores are clustered around 5. So class Q has the greater standard deviation: **C**. Equal centers tell you nothing about spread, which rules out D.
:::

## 6. Two-Variable Data: Scatterplots and Models

A **scatterplot** shows pairs of values. The pattern can be described by its direction (positive or negative), form (linear, curved) and strength (how closely the points follow the pattern).

A **line of best fit** y = mx + b gives predictions:

- The slope m is the **predicted** change in y for each one-unit increase in x.
- The intercept b is the **predicted** value of y when x = 0 (which may be meaningless if x = 0 is outside the data).
- A **residual** is actual − predicted. Points above the line have positive residuals, points below have negative ones.

:::ornek Example 8 — Prediction and residual
For apartments in a city, the line of best fit for monthly rent y (in dollars) and distance from the city center x (in kilometers) is y = −35x + 1,450. An apartment 8 kilometers from the center rents for $1,210 per month. What is the residual for this apartment?
A) −40
B) 40
C) 280
D) 1,170
E) 240
---
The predicted rent is −35(8) + 1,450 = 1,450 − 280 = $1,170. Residual = actual − predicted = 1,210 − 1,170 = **40**, choice B. The positive residual means this apartment rents for more than the model predicts. Choice A has the wrong sign (predicted − actual), and choice D is the prediction itself.
:::

### Linear or exponential?

| Pattern in a table with equal x-steps | Model |
|---|---|
| constant **difference** between consecutive y-values | linear: y = mx + b |
| constant **ratio** between consecutive y-values | exponential: y = a·bˣ |

:::ornek Example 9 — Choosing a model from a table
The table shows the value y of a machine, in thousands of dollars, x years after purchase: x = 0, 1, 2, 3 gives y = 200, 180, 162, 145.8. Which equation models the data?
A) y = 200 − 20x
B) y = 200(0.8)ˣ
C) y = 200(0.9)ˣ
D) y = 200(1.1)ˣ
E) y = 180(0.9)ˣ
---
The differences are 20, 18 and 16.2 — not constant, so the model is not linear. The ratios are 180/200 = 0.9, 162/180 = 0.9 and 145.8/162 = 0.9, which are constant. The initial value is 200, so the model is **y = 200(0.9)ˣ**, choice C: the value decreases by 10% each year. Choice A fits only the first two points.
:::

Exam tip: On scatterplot questions, read the axis labels and units before anything else. "Thousands of dollars" or "per 100 people" changes the answer by a large factor.

## 7. Probability and Two-Way Tables

When outcomes are equally likely, **P(event) = number of favorable outcomes / total number of outcomes**. Useful rules:

- **Complement:** P(not A) = 1 − P(A). Use it for "at least one".
- **Independent events:** P(A and B) = P(A) · P(B).
- **Without replacement:** the total (and possibly the favorable count) decreases after each draw.

### Two-way tables and conditional probability

A **two-way table** classifies the same people by two categories. A **conditional probability** restricts attention to one row or column. The phrases "given that", "of those who", "among the" tell you which group is the denominator.

:::ornek Example 10 — Conditional probability
A survey of 150 people recorded age group and pet ownership. Under 30: dog 20, cat 15, no pet 25. Age 30 or older: dog 35, cat 25, no pet 30. If a cat owner from the survey is selected at random, what is the probability that the person is under 30?
A) 1/10
B) 1/4
C) 3/8
D) 3/5
E) 5/8
---
The condition is "cat owner", so the denominator is all cat owners: 15 + 25 = 40. Of these, 15 are under 30. The probability is 15/40 = **3/8**, choice C. Choice B is 15/60 (cat owners among the under-30 group — the reverse condition), choice A is 15/150 (no condition at all), and choice E is the probability of being 30 or older.
:::

:::ornek Example 11 — Probability with two dice
Two fair six-sided dice are rolled. What is the probability that the sum is 8?
A) 1/6
B) 5/36
C) 1/9
D) 2/9
E) 8/36
---
There are 6 × 6 = 36 equally likely outcomes. The sums of 8 are (2, 6), (3, 5), (4, 4), (5, 3) and (6, 2): five outcomes. So the probability is **5/36**, choice B. Counting (3, 5) and (5, 3) as one outcome would give 3 favorable outcomes, an undercount; choice E assumes that the sum's value equals the number of ways.
:::

:::dikkat Common trap: reversing the condition
"The probability that a cat owner is under 30" and "the probability that a person under 30 owns a cat" have the same numerator (15) but different denominators (40 versus 60). Identify the group named after "given", "of those" or "among" — that group is the denominator.
:::

## 8. Inference, Margin of Error and Study Design

### Samples and populations

A **sample** is part of a **population**. If the sample is selected **at random** from the population, results can be generalized to that population, and only to that population. A survey of randomly chosen members of one gym tells you about that gym's members, not about all adults.

To estimate a population count, apply the sample proportion: if 6 of 250 sampled items are defective, about (6/250) × 12,000 = 288 of 12,000 items are defective.

### Margin of error

A sample estimate with a **margin of error** m gives a range of plausible values for the population: estimate − m to estimate + m. Key facts:

- The interval describes the **population**, not the sample (the sample value is known exactly).
- It does not guarantee the true value is inside; it gives plausible values.
- Larger random samples produce **smaller** margins of error, all else being equal.
- More variable data produce larger margins of error.

:::ornek Example 12 — Margin of error and sample size
Two polls estimated the proportion of a city's residents who use public transit. Poll A used a random sample of 400 residents; poll B used a random sample of 1,600 residents from the same city. Both used the same method. Which statement is most likely true?
A) Poll A has a smaller margin of error because its sample is smaller.
B) Poll B has a smaller margin of error because its sample is larger.
C) Both polls have the same margin of error because they sampled the same city.
D) Poll B's estimate must be exactly correct.
E) Poll A's results cannot be generalized to the city.
---
With the same method and population, a larger random sample produces a smaller margin of error, so **poll B is more precise**: choice B. No poll is "exactly correct" (D), and a random sample of 400 still allows generalization to the city (E), with a wider margin of error.
:::

### Observational studies versus experiments

| Design | What it allows |
|---|---|
| Random **sampling** from a population | generalizing results to that population |
| Random **assignment** to treatments | cause-and-effect conclusions |
| Both | causal conclusions that generalize to the population |
| Neither (volunteers, no assignment) | only description and association for that group |

:::ornek Example 13 — Association or cause?
A researcher surveyed a random sample of 500 high school students in a district and found that students who eat breakfast daily have higher average grades than students who do not. Which conclusion is best supported?
A) Eating breakfast causes higher grades for students in the district.
B) Eating breakfast causes higher grades for all students in the country.
C) In the district, eating breakfast daily is associated with higher grades.
D) Students with higher grades should be required to eat breakfast.
E) No conclusion can be drawn about the district because only 500 students were surveyed.
---
The sample was random, so conclusions generalize to students in that district. However, the researcher did not assign students to eat breakfast; this is an observational study, which shows only an **association**. Answer: **C**. Choices A and B claim causation; choice B also generalizes beyond the district; choice E ignores that a random sample of 500 is adequate for an estimate.
:::

:::ornek Example 14 — Estimating a population count
A quality inspector randomly selects 250 light bulbs from a shipment of 12,000 and finds 6 defective bulbs. Based on this sample, about how many bulbs in the shipment are defective?
A) 6
B) 48
C) 240
D) 288
E) 500
---
The sample proportion is 6/250 = 0.024. Applied to the shipment: 0.024 × 12,000 = **288**, choice D. Choice C uses 2% instead of 2.4%, and choice E divides 12,000 by 24.
:::

## 9. Summary Table

| Skill | Formula or rule | Watch out for |
|---|---|---|
| Proportions | a/b = c/d, cross-multiply | consistent order of units |
| Unit conversion | multiply by factors equal to 1 | square/cube factors for area/volume |
| Percent change | (new − old)/old | dividing by the new value |
| Multipliers | +p% → × (1 + p/100); −p% → × (1 − p/100) | adding successive percents |
| Reverse percent | original = new ÷ multiplier | subtracting percent of the new value |
| Mean | sum ÷ count; use totals | averaging means of unequal groups |
| Median | middle of ordered data | forgetting to sort |
| Standard deviation | spread around the mean | confusing spread with center |
| Residual | actual − predicted | sign |
| Conditional probability | favorable within group ÷ group size | wrong denominator |
| Margin of error | estimate ± m | it describes the population |
| Study design | random sampling → generalize; random assignment → cause | overgeneralizing |

:::akilda Key takeaways
- This domain is about 15% of SAT Math and rewards careful reading more than heavy computation.
- Decide the "whole" before every percent and probability calculation.
- Use multipliers for percent changes; successive changes multiply.
- Work with sums for mean questions; use medians when outliers are present.
- Standard deviation is about spread, not center.
- Residual = actual − predicted.
- Random sampling supports generalization; random assignment supports causation.
:::

## 10. Question Types and Strategies

1. **Ratio and proportion.** Set up a proportion with consistent units, or compute a unit rate first.
2. **Unit conversion.** Use dimensional analysis; for area and volume square or cube the factor.
3. **Percent calculations.** Identify part, whole and percent. For changes, use multipliers; for reverse problems, divide.
4. **Center and spread.** Compute mean via sums; sort before finding the median; compare standard deviations by inspecting spread.
5. **Effect of changes on statistics.** Ask how adding, removing or changing a value affects the sum (for the mean) and the order (for the median).
6. **Scatterplots and models.** Interpret slope and intercept as predictions; compute residuals as actual − predicted; choose linear versus exponential by differences versus ratios.
7. **Probability from tables.** Circle the condition; the denominator is the total for that row or column.
8. **Inference.** Check whether the sample was random and from which population; then decide what can be generalized.
9. **Margin of error.** Build the interval; remember that larger samples reduce the margin.
10. **Experimental design.** Look for random assignment before accepting any causal claim.

### Strategies that save time

- **Make up a convenient number** (100 for percent questions, 1,000 for populations) when no starting value is given.
- **Estimate first:** a reverse percent answer must be smaller than the final value after an increase.
- **Read the graph's scale and units** before reading values.
- **Eliminate overreaching conclusions:** answers with "all", "always", "causes" or "proves" are usually wrong unless the study design justifies them.

Exam tip: Data questions often take more reading time than computing time. On the digital SAT, the second module adapts to your performance, so a careful, accurate approach on these accessible questions is the best investment.

:::dayanak Sources and references
This explanation was written independently for exam preparation. Content scope follows the College Board's published descriptions of the digital SAT Math section (Assessment Framework for the Digital SAT Suite and SAT Suite Math specifications: Problem-Solving and Data Analysis domain) and ACT's published descriptions of the ACT Mathematics test (Preparing for the ACT and ACT test enhancement materials). Section lengths, timing and question formats may change; check the current official guides from the College Board and ACT before test day. All examples, data sets and questions are original and are not taken from official tests.
:::
