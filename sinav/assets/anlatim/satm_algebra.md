:::bilgi What you will learn
- How the Algebra domain fits into digital SAT Math and ACT Math, and what kinds of questions it produces
- Solving linear equations in one variable, including equations with fractions, and recognizing equations with no solution or infinitely many solutions
- Solving and interpreting linear inequalities, including "at least" and "at most" word problems
- Slope, intercepts and the three common forms of a linear equation; parallel and perpendicular lines
- Linear functions in function notation, tables and graphs
- Interpreting the slope and intercepts of a linear model in a real-world context
- Solving systems of two linear equations by substitution, elimination and graphing, and deciding how many solutions a system has
- Systems of linear inequalities and how to test points efficiently
:::

## 1. The Algebra Domain on the SAT and ACT

On the digital SAT, the Math section is built from four content domains. According to the College Board's published test specifications, **Algebra** and **Advanced Math** each make up roughly 35 percent of the section, while Problem-Solving and Data Analysis and Geometry and Trigonometry each make up roughly 15 percent. In other words, linear algebra alone accounts for about one question in three. The Math section is divided into two modules; the second module adapts to your performance on the first. Most questions are multiple choice, and some are **student-produced response** items, where you type your own answer. A built-in graphing calculator (Desmos) is available throughout the section, and you may also bring an approved calculator. Because test details can change, always check the current official guide before test day.

The ACT tests the same skills in its Mathematics section, mainly under "Algebra" and "Functions" in its reporting categories. The enhanced ACT, introduced from 2025, uses four answer choices per math question. In this app every practice question has five choices, so you also train to eliminate one extra plausible distractor.

What makes this domain distinctive is not difficulty of computation but **precision of reasoning**. The SAT rarely asks you simply to "solve for x". Instead it asks what a number means in context, how many solutions a system has, or which constant makes an equation behave a certain way. The sections below follow that logic: each skill is explained, then shown in the way it typically appears on the test.

Exam tip: Read the last line of the question first. Many wrong answers on Algebra questions are correct values of the *wrong quantity* (x instead of y, the rate instead of the fixed fee).

## 2. Linear Equations in One Variable

A linear equation in one variable has the form ax + b = c (possibly after simplifying), where the variable appears only to the first power. To solve it, perform the same operation on both sides until the variable is isolated.

### The standard procedure

1. **Clear parentheses** by distributing: 3(2x − 1) = 6x − 3.
2. **Clear fractions** by multiplying every term by the least common denominator (LCD).
3. **Collect** variable terms on one side and constants on the other.
4. **Divide** by the coefficient of the variable.
5. **Check** by substituting back, especially if the answer choices are close together.

For example, to solve 5(x − 2) = 2x + 11, distribute to get 5x − 10 = 2x + 11, subtract 2x to get 3x − 10 = 11, add 10 to get 3x = 21, and divide: x = 7. Check: 5(5) = 25 and 14 + 11 = 25.

### Equations with fractions

Fractions are where most arithmetic errors happen. The cure is to remove them in one step. In x/4 + x/6 = 5, the LCD of 4 and 6 is 12; multiplying every term by 12 gives 3x + 2x = 60, so x = 12. The common error is multiplying only the fractions and forgetting the constant on the other side.

:::ornek Example 1 — Equation with fractions
If (x + 1)/3 + x/2 = 7, what is the value of x?
A) 6
B) 8
C) 10
D) 40
E) 41/5
---
Multiply every term by the LCD, 6: 2(x + 1) + 3x = 42. Distribute: 2x + 2 + 3x = 42, so 5x = 40 and x = **8**, choice B. Check: 9/3 + 8/2 = 3 + 4 = 7. Choice D (40) is the value of 5x, a step before the final answer. Choice E (41/5) comes from forgetting to distribute the 2 into (x + 1): 2x + 1 + 3x = 42.
:::

### How many solutions? The three outcomes

After simplifying, every linear equation in one variable ends up in one of three shapes:

| Final form | Meaning | Number of solutions |
|---|---|---|
| x = number | ordinary equation | exactly one |
| 0 = nonzero number (e.g., 0 = 5) | contradiction | no solution |
| 0 = 0 (or 4 = 4) | identity | infinitely many |

A quick way to see this: write the equation as ax + b = cx + d. If a ≠ c, there is exactly one solution. If a = c, the x-terms cancel; then b ≠ d gives no solution and b = d gives infinitely many. The SAT loves to hide a constant in such an equation and ask which value produces "no solution" or "infinitely many solutions".

:::ornek Example 2 — Constant that produces no solution
In the equation ax + 3 = 5x − 2(x − 4), a is a constant. For what value of a does the equation have no solution?
A) −3
B) 2
C) 3
D) 5
E) 8
---
Simplify the right side: 5x − 2x + 8 = 3x + 8. The equation becomes ax + 3 = 3x + 8. If a ≠ 3, we can solve for a single x. If a = 3, the x-terms cancel and we get 3 = 8, which is false for every x. So the equation has no solution when a = **3**, choice C. Choice D (5) uses the coefficient before simplifying; choice E (8) is the constant, not the coefficient.
:::

Exam tip: For "no solution" or "infinitely many" questions, you never need to solve for x. Compare coefficients of x first, then constants.

## 3. Linear Inequalities

Linear inequalities are solved like equations, with one critical rule: **when you multiply or divide both sides by a negative number, reverse the inequality sign.** For example, −4x + 1 < 13 gives −4x < 12, and dividing by −4 gives x > −3.

### Translating words into inequalities

| Phrase | Symbol |
|---|---|
| at least, no less than, a minimum of | ≥ |
| at most, no more than, a maximum of, cannot exceed | ≤ |
| more than, exceeds | > |
| fewer than, less than | < |

### Rounding in context

When the variable counts whole objects (tickets, boxes, people), the algebraic answer is often a decimal. Then the context decides the direction of rounding:

- With a **maximum** (≤), round **down**. If a van can carry at most b ≤ 71.25 boxes, the answer is 71.
- With a **minimum** (≥), round **up**. If you need s ≥ 24.13 sales, the answer is 25.

:::ornek Example 3 — "At least" word problem
Maya has $138 saved for a trip that costs $500. She earns $15 for each shirt she designs and sells. What is the least number of shirts she must sell so that her total is at least $500?
A) 23
B) 24
C) 25
D) 33
E) 34
---
Write the inequality: 138 + 15s ≥ 500. Subtract 138: 15s ≥ 362. Divide: s ≥ 24.13… Because s must be a whole number and must be at least 24.13, the least possible value is **25**, choice C. Choice B (24) rounds down and leaves her $2 short (138 + 360 = 498). Choices D and E (about 500/15) ignore her existing savings.
:::

:::dikkat Common trap: flipping the sign
Students often flip the inequality sign when they *subtract* a negative number or when the variable is on the right side. Only multiplication or division by a negative number flips the sign. In 7 > 2 − x, subtracting 2 gives 5 > −x; dividing by −1 gives −5 < x, which means x > −5. Rewriting it as x > −5 and checking a value such as x = 0 (7 > 2, true) confirms the direction.
:::

## 4. Slope, Intercepts and Forms of a Line

### Slope

The slope of a line through (x₁, y₁) and (x₂, y₂) is m = (y₂ − y₁)/(x₂ − x₁). It measures how much y changes for each one-unit increase in x. A positive slope rises from left to right, a negative slope falls, a slope of 0 gives a horizontal line, and a vertical line has undefined slope.

### Three forms of a linear equation

| Form | Equation | What you read off directly |
|---|---|---|
| Slope-intercept | y = mx + b | slope m, y-intercept b |
| Point-slope | y − y₁ = m(x − x₁) | slope m and one point |
| Standard | Ax + By = C | slope −A/B, x-intercept C/A, y-intercept C/B |

The standard form is useful for intercepts: in 4x + 5y = 40, setting y = 0 gives x = 10 and setting x = 0 gives y = 8. The slope is −4/5.

### Parallel and perpendicular lines

- **Parallel** lines have equal slopes (and different intercepts).
- **Perpendicular** lines have slopes that are negative reciprocals: m₁ · m₂ = −1. If one slope is 3/4, the other is −4/3.
- A horizontal line (slope 0) is perpendicular to a vertical line (undefined slope).

:::ornek Example 4 — Perpendicular line
Line p passes through the point (4, 1) and is perpendicular to the line 2x + y = 7. What is the y-intercept of line p?
A) −7
B) −1
C) 1
D) 3
E) 9
---
The given line is y = −2x + 7, so its slope is −2. A perpendicular slope is the negative reciprocal: 1/2. Using point-slope form, y − 1 = (1/2)(x − 4), so y = (1/2)x − 2 + 1 = (1/2)x − 1. The y-intercept is **−1**, choice B. Choice E (9) results from using slope −2 instead of 1/2 (1 = −8 + b gives b = 9). Choice A (−7) is a sign error with the original line's intercept.
:::

Exam tip: Before computing, decide the sign of the answer. A line with positive slope passing through (4, 1) must cross the y-axis below 1, which immediately eliminates C, D and E in Example 4.

## 5. Linear Functions

A **linear function** has the form f(x) = mx + b. Its defining property is a **constant rate of change**: equal steps in x always produce equal changes in f(x). This makes tables easy to check: if x increases by 3 each row and f(x) increases by 9 each row, the slope is 9/3 = 3.

Function notation is a frequent source of confusion. f(4) means "the output when the input is 4"; the equation f(x) = 4 asks "which input gives an output of 4?". These are different questions.

:::ornek Example 5 — Function from a table
The table shows three values of the linear function f.

| x | f(x) |
|---|---|
| 1 | 5 |
| 4 | 14 |
| 7 | 23 |

For what value of k is f(k) = 50?
A) 16
B) 17
C) 50
D) 152
E) 15
---
Each time x increases by 3, f(x) increases by 9, so the slope is 3. Then 5 = 3(1) + b gives b = 2, and f(x) = 3x + 2. Solve 3k + 2 = 50: 3k = 48, k = **16**, choice A. Choice D (152) is f(50), the answer to the reverse question. Choice B comes from dividing 50 by 3 and rounding.
:::

:::ornek Example 6 — Building a function from two values
For the linear function g, g(−1) = 8 and g(3) = −4. Which of the following defines g?
A) g(x) = −3x + 5
B) g(x) = −3x + 11
C) g(x) = 3x + 11
D) g(x) = −(1/3)x + 23/3
E) g(x) = −3x − 5
---
Slope = (−4 − 8)/(3 − (−1)) = −12/4 = −3. Then 8 = −3(−1) + b, so b = 5 and g(x) = −3x + **5**, choice A. Check the second point: −9 + 5 = −4. Choice B comes from 8 = 3 + b solved incorrectly as b = 11, and choice D inverts the slope.
:::

## 6. Interpreting Linear Models in Context

This is the most "SAT-like" skill in the domain. A linear model y = mx + b describes a real situation, and the question asks what a number *means*.

| Part of the model | Typical meaning | Units |
|---|---|---|
| Slope m | rate of change: amount y changes per one unit of x | (units of y) per (unit of x) |
| y-intercept b | starting, initial or fixed value (x = 0) | units of y |
| x-intercept | value of x when y reaches 0 (time until empty, break-even point) | units of x |

Consider B = 100 − 0.4m, the percent of battery remaining on a phone after m minutes of video streaming. The 100 is the starting charge (a full battery), the −0.4 means the charge drops by 0.4 percentage points per minute, and the m-intercept, 100/0.4 = 250, is the number of minutes until the battery is empty.

:::ornek Example 7 — Interpreting the slope
The equation B = 100 − 0.4m models the percent B of a phone's battery charge remaining after m minutes of streaming video. Which statement best interprets 0.4 in this context?
A) The battery is 0.4 percent full when streaming begins.
B) The battery lasts 0.4 hours.
C) The battery charge decreases by 0.4 percentage points each minute.
D) The battery charge decreases by 0.4 percent of its current value each minute.
E) Streaming uses 0.4 minutes of battery per percent.
---
The coefficient of m is the rate of change of B with respect to m. Because it is subtracted, the charge **decreases by 0.4 percentage points per minute**, choice C. Choice D describes an exponential (percent-of-current-value) decrease, which would be modeled by a power, not by a linear term. Choice A confuses the slope with the intercept; choice E inverts the rate.
:::

:::dikkat Common trap: "percentage points" versus "percent of"
A linear model subtracts the same *amount* each period. If the quantity itself is a percent, the amount is measured in percentage points. "Decreases by 4 percent each year" in ordinary language usually means multiplying by 0.96, which is exponential and belongs to Advanced Math. Read whether the change is a fixed amount or a fixed proportion.
:::

### Comparing two linear models

When two plans, companies or tanks are compared, set the expressions equal to find the crossover point, then use a test value to decide which is smaller on each side.

:::ornek Example 8 — Comparing two models (ACT style)
Rental company A charges $45 plus $0.20 per mile. Company B charges $30 plus $0.25 per mile. For which numbers of miles m is company A less expensive than company B?
A) m < 300
B) m > 300
C) m > 150
D) m < 75
E) m > 75
---
Set up 45 + 0.20m < 30 + 0.25m. Subtract 30 and 0.20m: 15 < 0.05m, so m > **300**, choice B. Interpretation: company A has the higher fixed fee but the lower per-mile rate, so it becomes cheaper only for long trips. Check m = 400: A costs $125, B costs $130. Choice A reverses the direction; choice E uses 15/0.20.
:::

Exam tip: A higher fixed cost with a lower rate always "wins" only after the crossover point. Use this logic to check the direction of your inequality.

## 7. Systems of Two Linear Equations

A system of two linear equations asks for the point (x, y) that satisfies both equations — graphically, the intersection of two lines.

### Methods

- **Substitution:** best when one variable is already isolated (y = 3x − 2).
- **Elimination:** add or subtract multiples of the equations so that one variable cancels. Best when coefficients line up.
- **Graphing:** on the digital SAT, type both equations into the built-in Desmos calculator and click the intersection point.

### Shortcuts the SAT rewards

Often the question asks not for x or y but for a combination such as x + y or x − y. Adding or subtracting the equations can produce that combination directly. In 5x + 3y = 29 and 3x + 5y = 27, adding gives 8x + 8y = 56, so x + y = 7, with no need to find x and y.

:::ornek Example 9 — Elimination
If 2x + 3y = 13 and 5x − 3y = 1, what is the value of x + y?
A) 2
B) 3
C) 5
D) 6
E) 14
---
The y-terms are opposites, so add the equations: 7x = 14 and x = 2. Substitute: 2(2) + 3y = 13, so 3y = 9 and y = 3. Then x + y = **5**, choice C. Choices A and B are x and y individually; choice D is their product; choice E is 7x.
:::

### Number of solutions of a system

| Relationship between the lines | Slopes and intercepts | Solutions |
|---|---|---|
| Intersecting | different slopes | exactly one |
| Parallel | same slope, different intercepts | none |
| Coincident | same slope, same intercept (equations are multiples) | infinitely many |

For ax + by = c and dx + ey = f: no solution when a/d = b/e ≠ c/f; infinitely many when a/d = b/e = c/f.

:::ornek Example 10 — System with no solution
In the system 6x + ay = 10 and 9x + 12y = 7, a is a constant. For what value of a does the system have no solution?
A) 4
B) 6
C) 8
D) 18
E) 70/9
---
For no solution, the x- and y-coefficients must be proportional while the constants are not. The ratio of x-coefficients is 6/9 = 2/3, so a/12 = 2/3 and a = **8**, choice C. Check the constants: 10/7 is not 2/3, so the lines are parallel and distinct. Choice D (18) comes from inverting the ratio (12 · 3/2).
:::

### Writing a system from a word problem

Most word problems give two kinds of information: a **count** (how many items in total) and a **value** (total cost, total weight). Each becomes one equation.

:::ornek Example 11 — Word problem system
A café sold 40 drinks in one hour: teas at $2.50 each and coffees at $4.00 each. Total sales were $127. How many coffees were sold?
A) 15
B) 18
C) 20
D) 22
E) 25
---
Let t be teas and c coffees: t + c = 40 and 2.5t + 4c = 127. Substitute t = 40 − c: 2.5(40 − c) + 4c = 127, so 100 + 1.5c = 127, 1.5c = 27 and c = **18**, choice B. Then t = 22 (choice D is the number of teas). Check: 22(2.50) + 18(4.00) = 55 + 72 = 127.
:::

## 8. Systems of Linear Inequalities

The solution set of a system of inequalities is the region where the shaded half-planes overlap. In a graph, a **solid** boundary line means the boundary is included (≤ or ≥); a **dashed** line means it is excluded (< or >).

To decide whether a point belongs to the solution set, substitute it into **every** inequality. A single failure eliminates it. Points exactly on a dashed boundary are not solutions.

:::ornek Example 12 — Testing points
Which point (x, y) is a solution to the system y > x − 2 and y ≤ −2x + 10?
A) (5, 1)
B) (0, 11)
C) (2, 3)
D) (4, 2)
E) (3, 4.5)
---
Test each point. (2, 3): 3 > 0 is true and 3 ≤ 6 is true, so **(2, 3)** is a solution, choice C. (5, 1): 1 > 3 is false. (0, 11): 11 ≤ 10 is false. (4, 2): 2 > 2 is false, because the point lies on the dashed boundary. (3, 4.5): 4.5 ≤ 4 is false.
:::

:::dikkat Common trap: boundaries and strict inequalities
A point that makes one side exactly equal to the other is on the boundary line. It is a solution only for ≤ or ≥. Many SAT distractors are boundary points of a strict inequality, as in choice D of Example 12.
:::

## 9. Summary Table

| Skill | Key rule | Typical question |
|---|---|---|
| One-variable equations | clear fractions with the LCD; check by substitution | "What value of x satisfies…?" |
| Solution count | ax + b = cx + d: a ≠ c one; a = c, b ≠ d none; a = c, b = d infinitely many | "For what value of k does … have no solution?" |
| Inequalities | flip the sign when multiplying/dividing by a negative | "What is the least/greatest number of…?" |
| Slope | m = Δy/Δx; parallel equal, perpendicular m₁m₂ = −1 | "Which equation represents the line…?" |
| Linear functions | constant rate of change; f(a) vs f(x) = a | "What is f(10)?" / "For what k is f(k) = 50?" |
| Models in context | slope = rate, intercept = starting value | "What is the best interpretation of…?" |
| Systems | substitution, elimination, graphing; add/subtract for x + y | "What is the value of x + y?" |
| Systems of inequalities | test every inequality; dashed boundary excluded | "Which point is a solution?" |

:::akilda Key takeaways
- Algebra is about a third of SAT Math; its questions test meaning as much as calculation.
- Always identify which quantity is asked for before solving.
- The constant in a linear model is the starting value; the coefficient is the rate, with units.
- "No solution" means equal slopes with different intercepts; "infinitely many" means the equations are multiples.
- Round down for a maximum, up for a minimum, when the answer must be a whole number.
- Use Desmos to confirm intersections, but use reasoning for constant-k questions.
:::

## 10. Question Types and Strategies

The Algebra questions on the digital SAT and the ACT fall into a small number of recognizable types. Knowing the type tells you the fastest method.

1. **Direct solve.** "What value of x satisfies…?" Clear fractions, isolate, check. If the choices are numbers, you can also substitute them (backsolving), starting from the middle value.
2. **Solution count with a constant.** "For what value of k…no solution / infinitely many solutions?" Compare coefficients, not solutions. For systems, compare ratios a/d, b/e and c/f.
3. **Interpretation.** "What is the best interpretation of the number 90?" Identify whether the number is multiplied by the variable (rate) or stands alone (initial value). Attach units. Eliminate choices that describe a different quantity or an exponential change.
4. **Model building.** "Which equation models…?" Identify the starting value and the rate in the words, then match. Check one data point in the chosen equation.
5. **Lines in the plane.** Slope from two points, parallel and perpendicular lines, intercepts from standard form. Sketch quickly to predict signs.
6. **Function notation.** Distinguish f(a) from f(x) = a. When a table is given, compute the rate of change first.
7. **Systems.** Choose elimination when coefficients align. If the question asks for x + y, 2x − y or similar, look for a combination of the equations that produces it directly.
8. **Inequalities in context.** Translate the phrases carefully and round in the direction the context demands.
9. **Student-produced response (SAT).** Some SAT items require you to type the answer. In this app they appear as five-choice questions, but practice computing the exact value: a fraction such as 12/5 or a decimal such as 2.4 are both acceptable on the real test when entered correctly; follow the current official entry rules.

### Strategies that save time

- **Backsolve** with the answer choices when the equation is messy: test the middle value and adjust up or down.
- **Pick numbers** for abstract questions: if a question says "for all values of x", try x = 0 and x = 1 to eliminate choices.
- **Graph it** in Desmos when a system or an equation with x on both sides resists quick algebra; read the intersection coordinates.
- **Estimate the sign and size** of the answer before calculating; it eliminates distractors and catches errors.
- **Reread the question** after you finish: is the answer x, y, the number of children's tickets, or the total cost?

Exam tip: On the adaptive digital SAT, the first module affects the difficulty of the second. Accuracy on the "easy" Algebra items early on is worth more than racing; never leave a question blank, because there is no penalty for guessing.

:::dayanak Sources and references
This explanation was written independently for exam preparation. Content scope follows the College Board's published descriptions of the digital SAT Math section (Assessment Framework for the Digital SAT Suite and SAT Suite Math specifications: Algebra domain) and ACT's published descriptions of the ACT Mathematics test (Preparing for the ACT and ACT test enhancement materials). Section lengths, timing and question formats may change; check the current official guides from the College Board and ACT before test day. All examples and questions are original and are not taken from official tests.
:::
