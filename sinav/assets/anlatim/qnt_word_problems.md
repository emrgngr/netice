:::bilgi What you will learn
- A reliable four-step method for translating any word problem into mathematics
- Ratios and proportions, including three-part ratios and ratios that change
- Distance, rate and time: meeting, chasing, round trips and average speed
- Work and rate problems: combined workers, pipes and drains, machine-hours
- Mixtures, concentration, evaporation and weighted averages
- Profit, markup, discount, simple and compound interest
- Overlapping sets with the formula and with a two-way table
- Age problems, consecutive integers and "how many of each" problems
:::

## 1. How word problems are tested

Word problems are not a separate content area on the GRE; ETS lists "setting up equations to solve word problems", rate, ratio and percent under arithmetic and algebra, and they appear in every question format. On the GMAT Focus Edition, the Quantitative Reasoning section consists of Problem Solving questions measuring arithmetic and algebra, and a large share of them are short real-world scenarios: prices, salaries, production rates, travel, investments, surveys. Because the GMAT section has no calculator, the numbers are chosen so that a clean set-up leads to easy arithmetic. If you find yourself dividing 1,847 by 37, you have probably set the problem up the hard way.

Most errors in word problems are not mathematical; they are errors of reading. Test-takers answer for the wrong quantity, confuse the base of a percent, mix units, or add times when they should add rates. The method below prevents most of them.

### A four-step method

1. **Identify the question.** Underline exactly what is asked (the son's age *now*, the number of *adult* tickets, the *slower* train's distance).
2. **Name the unknowns.** Write "let k = ..." with units. Use as few variables as possible; express other quantities in terms of the first.
3. **Translate.** Turn each sentence into an equation or a table row. Keywords help: "of" often means multiply, "per" means divide, "is" means equals, "more than" means add.
4. **Solve and check.** Substitute your answer back into the story, and make sure it is reasonable (a combined work time must be shorter than either individual time; a mixture's concentration must lie between its components).

Exam tip: Write the units next to every number. Units catch more errors than any formula.

## 2. Ratios and proportions

A ratio compares quantities: if boys and girls are in the ratio 3 : 5, then for every 3 boys there are 5 girls. The ratio splits the total into 3 + 5 = 8 equal parts, so in a class of 40, each part is 5 students, there are 15 boys and 25 girls. Note the difference between a ratio and a fraction: boys are 3/8 of the class, not 3/5.

When quantities change, use a multiplier. Write boys = 3k and girls = 5k; then any later change ("6 more girls join") becomes an equation in k.

To combine two ratios that share a term, make the shared term equal. If a : b = 3 : 4 and b : c = 6 : 5, rewrite them with b = 12: a : b = 9 : 12 and b : c = 12 : 10, so a : b : c = 9 : 12 : 10.

A **proportion** states that two ratios are equal. If 12 pens cost $9, then 20 pens cost x where 9/12 = x/20, so x = 15. Proportions work only when the rate is constant.

:::ornek Example 1 — Combining ratios
The ratio of a to b is 3 : 4, and the ratio of b to c is 6 : 5. If c = 40, what is a?
A) 30
B) 32
C) 36
D) 45
E) 48
---
Make b the same in both ratios: 3 : 4 = 9 : 12 and 6 : 5 = 12 : 10, so a : b : c = 9 : 12 : 10. Then a/c = 9/10, and a = 0.9 × 40 = 36. Choice B multiplies 3/4 by 40 and ignores the second ratio. **Answer: C.**
:::

:::ornek Example 2 — A ratio that changes
The ratio of cats to dogs in a shelter is 5 : 3. After 8 cats are adopted, the numbers of cats and dogs are equal. How many dogs are in the shelter?
A) 8
B) 12
C) 16
D) 20
E) 24
---
Let cats = 5k and dogs = 3k. After the adoptions, 5k − 8 = 3k, so k = 4. There are 3 × 4 = 12 dogs (and there were 20 cats). Choice D is the original number of cats. **Answer: B.**
:::

Exam tip: For changing ratios, always use a multiplier k. Trying to work with the ratio numbers themselves (5 − 8 = −3) leads nowhere.

## 3. Distance, rate and time

The core relation is distance = rate × time (d = rt). Keep units consistent: 45 minutes is 0.75 hour, and a speed in km/h needs a time in hours.

### Meeting and separating

When two objects move toward each other (or away from each other), the distance between them changes at the **sum** of their speeds. Two trains 300 km apart moving toward each other at 70 and 80 km/h meet after 300 ÷ 150 = 2 hours.

### Chasing

When one object chases another in the same direction, the gap changes at the **difference** of their speeds. A car at 75 km/h chasing a bus at 50 km/h that has a 50 km head start gains 25 km per hour and catches it after 2 hours.

### Average speed

Average speed is total distance divided by total time. It is **not** the average of the speeds unless equal *times* are spent at each speed. For a round trip with equal distances at speeds a and b, the average speed is 2ab/(a + b), which is always less than (a + b)/2.

### Current and wind

With a current of speed c, a boat with still-water speed b travels at b + c downstream and b − c upstream. Given the two effective speeds, the boat speed is their average and the current is half their difference.

:::ornek Example 3 — Moving apart
Two cyclists start from the same point at the same time and ride in opposite directions at 18 km/h and 22 km/h. After how many hours will they be 100 km apart?
A) 2 hours
B) 2.5 hours
C) 4 hours
D) 5 hours
E) 5.5 hours
---
Moving in opposite directions, the distance between them grows at 18 + 22 = 40 km/h. Time = 100 ÷ 40 = 2.5 hours. Choice D (5 hours) divides 100 by the average speed of 20 km/h, as if only one cyclist were moving, and choice E (about 100 ÷ 18) uses only the slower cyclist. **Answer: B.**
:::

:::ornek Example 4 — Average speed with unequal distances
A driver travels 30 km at 60 km/h and then 60 km at 40 km/h. What is the average speed for the whole trip?
A) 45 km/h
B) 48 km/h
C) 50 km/h
D) 52 km/h
E) 55 km/h
---
Time for the first part: 30 ÷ 60 = 0.5 h. Time for the second part: 60 ÷ 40 = 1.5 h. Total distance 90 km, total time 2 h, so the average speed is 45 km/h. Choice C averages the two speeds; choice B uses the equal-distance formula, which does not apply because the distances differ. **Answer: A.**
:::

:::dikkat Common trap: averaging speeds
"Average speed" never means "average of the speeds" unless equal times are involved. More time is spent at the slower speed, which pulls the average down. Always compute total distance ÷ total time; if no distance is given, choose a convenient one (such as the least common multiple of the speeds).
:::

Exam tip: For any motion problem, make a small table with columns rate, time and distance, one row per traveller or leg. Fill in what you know and use d = rt in each row.

## 4. Work and rate problems

Work problems are rate problems in disguise. If a worker completes a job in a hours, the worker's rate is 1/a of the job per hour. **Rates add; times do not.** Two workers with times a and b complete the job together in time 1/(1/a + 1/b) = ab/(a + b). A pipe that empties a tank contributes a negative rate.

For crews of identical machines or workers, use total "work units": 6 machines running for 5 hours provide 30 machine-hours. If they make 300 widgets, each machine-hour makes 10 widgets, and you can scale freely.

When a job is done in stages (one worker starts alone, then another joins), compute the fraction of the job completed in each stage. The fractions must add up to 1.

:::ornek Example 5 — Finding an individual rate
Working together, Ali and Bea can complete a project in 12 days. Ali alone would need 20 days. How many days would Bea need working alone?
A) 8
B) 16
C) 24
D) 30
E) 32
---
Bea's rate = combined rate − Ali's rate = 1/12 − 1/20 = 5/60 − 3/60 = 2/60 = 1/30. Bea needs 30 days. Choice A subtracts the times (20 − 12), which is a typical error: times cannot be subtracted. Also notice that Bea must take longer than 12 days, which eliminates A immediately. **Answer: D.**
:::

:::ornek Example 6 — Work in stages
Machine X can complete a job in 10 hours and machine Y in 15 hours. X works alone for 4 hours, and then Y joins it until the job is finished. How many hours does the whole job take?
A) 6.4
B) 7
C) 7.6
D) 8
E) 9
---
In 4 hours X completes 4/10 = 0.4 of the job, leaving 0.6. Together the machines complete 1/10 + 1/15 = 1/6 of the job per hour, so they need 0.6 ÷ (1/6) = 3.6 hours. Total: 4 + 3.6 = 7.6 hours. Choice A (6.4) multiplies the combined time for a whole job (6 hours) by the fraction already done (0.4) instead of the fraction remaining (0.6); choice B assumes the machines need exactly 3 more hours. Track the fraction of the job, stage by stage. **Answer: C.**
:::

Exam tip: Sanity-check every work answer: together, the time must be shorter than the fastest individual time; alone, the time must be longer than the combined time.

## 5. Mixtures, concentration and weighted averages

A mixture problem tracks one ingredient. The amount of the ingredient equals concentration × total amount. Two common situations:

- **Dilution or evaporation.** Adding water or evaporating water changes the total but not the amount of solute. If 50 kg of seawater is 4% salt, it contains 2 kg of salt no matter how much water evaporates.
- **Combining two mixtures.** Amount of ingredient in the result = sum of the amounts in the parts.

A mixture's concentration is a **weighted average** of the concentrations of its parts, and it lies closer to the part with the larger quantity. This gives a fast "balance" method: if 10% and 40% solutions make a 20% solution, the result is 10 points from the first and 20 points from the second, so the volumes are in the inverse ratio 20 : 10 = 2 : 1. The same weighted-average logic applies to prices of blended goods and to average scores of combined groups.

:::ornek Example 7 — Blending prices
How many kilograms of nuts costing $6 per kg must be mixed with 10 kg of nuts costing $9 per kg to obtain a mixture costing $7 per kg?
A) 5
B) 10
C) 15
D) 20
E) 25
---
Let x be the kilograms of $6 nuts. Total cost: 6x + 9 × 10 = 7(x + 10), so 6x + 90 = 7x + 70 and x = 20. Balance check: $7 is 1 dollar from $6 and 2 dollars from $9, so the amounts are in the ratio 2 : 1, that is 20 kg to 10 kg. **Answer: D.**
:::

:::ornek Example 8 — Evaporation
50 kg of seawater contains 4% salt by weight. How many kilograms of water must evaporate so that the remaining water contains 10% salt?
A) 20
B) 25
C) 30
D) 35
E) 46
---
Salt: 0.04 × 50 = 2 kg, which does not evaporate. At 10% salt, the total weight must be 2 ÷ 0.10 = 20 kg, so 50 − 20 = 30 kg of water must evaporate. Choice A gives the remaining weight instead of the evaporated amount. **Answer: C.**
:::

Exam tip: In mixture questions, first write "amount of pure ingredient = ..." The answer is usually one line away.

## 6. Profit, discounts and interest

### Profit and markup

Profit = selling price − cost. Profit percent (or markup percent) is profit ÷ cost unless the question explicitly names another base. A discount is a percent of the marked (list) price. Markups and discounts are successive percent changes, so they multiply: a 40% markup followed by a 25% discount gives 1.4 × 0.75 = 1.05, a 5% profit.

### Interest

- **Simple interest:** I = P × r × t. The interest is the same every year.
- **Compound interest:** A = P(1 + r/n)ⁿᵗ, where n is the number of compounding periods per year. Interest earns interest. Semiannual compounding at 8% per year means 4% every six months.

For short periods, compound interest exceeds simple interest by a small amount: on $10,000 at 6% for two years, simple interest is $1,200 and annually compounded interest is $1,236. The extra $36 is interest on the first year's interest (6% of $600).

:::ornek Example 9 — Working backwards from a sale price
A store sells a coat for $126 after a 10% discount off the marked price. At this sale price the store makes a 5% profit on its cost. What was the store's cost?
A) $110
B) $114
C) $120
D) $126
E) $132
---
The cost is found from the sale price: 1.05 × cost = 126, so cost = 126 ÷ 1.05 = $120. (The marked price was 126 ÷ 0.9 = $140, but it is not needed.) Choice E adds 5% to 126 instead of dividing. **Answer: C.**
:::

:::ornek Example 10 — Quantitative Comparison: simple versus compound interest
$10,000 is invested for 2 years at 6% annual interest.
Quantity A: the interest earned if the interest is compounded annually
Quantity B: the interest earned if simple interest is paid
Which statement about Quantity A and Quantity B is true?
A) Quantity A is greater.
B) Quantity B is greater.
C) The two quantities are equal.
D) The relationship cannot be determined from the information given.
E) Quantity A exceeds Quantity B by exactly $6.
---
Simple interest: 10,000 × 0.06 × 2 = $1,200. Compound: 10,000 × 1.06² − 10,000 = 11,236 − 10,000 = $1,236. A exceeds B by $36, not $6, so E is false. **Answer: A.**
:::

Exam tip: In percent stories, name the base out loud: "percent of cost", "percent of the marked price", "percent of last year's value". The base decides the answer.

## 7. Overlapping sets

For two groups, use **Total = A + B − Both + Neither**. The subtraction corrects for people counted in both A and B. Variations ask for "only A" (A − Both) or for "neither".

When each person is classified in two different ways (for example, by gender and by work location), use a two-way table:

| | Remote | On site | Total |
|---|---|---|---|
| Men | ? | ? | 120 |
| Women | 30 | ? | 80 |
| Total | 70 | ? | 200 |

Fill in cells one at a time using row and column totals.

:::ornek Example 11 — Two-way table
A company has 200 employees, of whom 120 are men. 70 employees work remotely, including 30 women. How many men do not work remotely?
A) 40
B) 50
C) 70
D) 80
E) 90
---
Women: 200 − 120 = 80. Men working remotely: 70 − 30 = 40. Men not working remotely: 120 − 40 = 80. Choice A gives the remote men. **Answer: D.**
:::

:::dikkat Common trap: forgetting "neither"
In overlapping-set problems, check whether everyone belongs to at least one group. If the question mentions people who belong to neither group, they must be included in the total; ignoring them gives a wrong count for "both". If it says "every member speaks English, German or both", then Neither = 0.
:::

Exam tip: If a problem gives two independent classifications (yes/no and male/female), draw a 3 × 3 table immediately; it organises the data and exposes the missing cell.

## 8. Age, integer and "how many of each" problems

**Age problems.** Use one variable for a present age and shift everybody by the same number of years. "In 6 years Omar will be 3 times as old as he was 6 years ago" becomes x + 6 = 3(x − 6).

**Consecutive integers.** Use n, n + 1, n + 2 (or n − 1, n, n + 1 to make sums easier). For consecutive even or odd integers, use steps of 2. The sum of an odd number of consecutive integers is the middle one times the count.

**How many of each.** Tickets, coins and items at two prices lead to a two-equation system: a count equation and a value equation. Substituting the count equation (child = 20 − adult) gives a single linear equation.

**Exponential growth or decay.** A population that decreases by 20% per year is multiplied by 0.8 each year. Working backwards, divide by the multiplier.

:::ornek Example 12 — Age
In 6 years, Omar will be 3 times as old as he was 6 years ago. How old is Omar now?
A) 9
B) 12
C) 15
D) 18
E) 24
---
Let Omar's age be x: x + 6 = 3(x − 6), so x + 6 = 3x − 18 and x = 12. Check: in 6 years he will be 18, and 6 years ago he was 6; 18 = 3 × 6. **Answer: B.**
:::

:::ornek Example 13 — Working backwards through decay
A fish population decreases by 20% each year. After 2 years there are 3,200 fish. How many fish were there at the start?
A) 4,000
B) 4,480
C) 4,608
D) 5,000
E) 5,120
---
Each year multiplies the population by 0.8, so after two years it is 0.64 times the original: 0.64P = 3200 and P = 5000. Choice B (4,480) adds 40% to 3,200, treating two 20% decreases as one 40% decrease that is reversed by adding 40%; choice C (4,608) adds 20% to 3,200 twice. A decrease is undone by dividing by its multiplier, not by adding the same percent. **Answer: D.**
:::

Exam tip: Check the answer against the story. An age must be a positive whole number, a number of tickets an integer, and a time a positive value.

## 9. Summary table

| Problem type | Key relation |
|---|---|
| Ratio a : b of total T | parts aT/(a + b) and bT/(a + b) |
| Changing ratio | write quantities as ak, bk |
| Motion | d = rt; meet: add speeds; chase: subtract |
| Average speed | total distance ÷ total time |
| Work | rates add: 1/a + 1/b |
| Mixtures | amount of ingredient = concentration × total |
| Weighted average | closer to the larger group |
| Profit | profit ÷ cost |
| Interest | simple Prt; compound P(1 + r/n)ⁿᵗ |
| Sets | Total = A + B − Both + Neither |

:::akilda Key takeaways
- Underline what is asked and define variables with units before writing equations.
- Add rates, never times; check that a combined time is shorter than each individual time.
- Average speed is total distance over total time.
- In mixtures, follow the pure ingredient; water changes only the total.
- Markups, discounts and compound growth are multipliers.
- For two classifications, draw a two-way table.
:::

## 10. Question types and strategies

**Problem Solving (GMAT) and single-answer multiple choice (GRE).** The answer choices are your friends. When the story is complicated but the numbers are small, back-solve: start with the middle choice, run it through the story, and move up or down. Back-solving works particularly well for age problems, ticket problems and ratio changes.

**Picking numbers.** When a question uses only percents or fractions with no actual amounts (for example "a price is raised by 25% and then lowered by 20%"), assume a convenient starting value such as 100. When distances are unspecified in an average-speed problem, pick a distance divisible by both speeds.

**Quantitative Comparison (GRE).** Compute each quantity separately and compare; if the story leaves an amount unknown (for example the number of workers), test two different values before concluding. Remember that a mixture concentration always lies between its components and that combined work time is always less than the shortest individual time; such bounds often decide a comparison without full calculation.

**Data-heavy word problems.** In GRE Data Interpretation sets and GMAT scenarios, read the units of the table or text carefully (thousands, percent, per month) before calculating.

Exam tip: Average about two minutes per question. If a set-up does not appear within 30 seconds, try picking numbers or back-solving rather than staring at the text.

:::dayanak Sources and references
- ETS, GRE General Test: Quantitative Reasoning content description (official GRE website), which lists rate, ratio, percent and setting up equations for word problems among the tested skills.
- ETS, Math Review for the GRE General Test (official preparation material).
- GMAC, GMAT Focus Edition exam overview and exam content pages (gmac.com, mba.com), consulted for the Quantitative Reasoning section (Problem Solving questions, no calculator).
- All examples and questions are original and written for this app; no official test questions are reproduced. Check the current official guides for any format changes.
:::
