:::bilgi What you will learn
- How the revised AP Statistics course (2026–27) is organized into five units and what was removed
- Describing and comparing distributions of one variable; z-scores and normal models
- Sampling methods, sources of bias and the design of experiments
- Probability rules, two-way tables, random variables and the binomial distribution
- Sampling distributions, confidence intervals and significance tests for proportions, including chi-square tests for two-way tables
- t procedures for means and mean differences
- Least-squares regression, residuals, r and r^2
:::

AP Statistics introduces the major ideas of a first college course in statistics: exploring data, collecting data, probability and statistical inference. For the 2026–27 school year the College Board revised the course to align with current introductory college statistics. The former eight units (and a ninth on inference for slopes) were consolidated into **five units**: (1) Exploring One-Variable Data and Collecting Data, (2) Probability, Random Variables, and Probability Distributions, (3) Inference for Categorical Data: Proportions, (4) Inference for Quantitative Data: Means, and (5) Regression Analysis. Several topics were removed, including analyzing departures from linearity, combining random variables, the geometric distribution, chi-square goodness-of-fit tests and inference for regression slopes, while topics on investigative questions were added. The digital exam has a multiple-choice section, in which some questions are grouped around a shared prompt, and a free-response section that includes an inference question; graphing calculators are permitted and a formula sheet with tables is provided. Check the current Course and Exam Description for the exact unit weightings and exam timing.

## 1. Exploring One-Variable Data

Statistics starts with an **investigative question** and the variables that can answer it. A **categorical** variable places individuals into groups (eye color, ZIP code); a **quantitative** variable takes numerical values for which arithmetic makes sense (height, income). Categorical data are shown in frequency tables, bar charts and pie charts; quantitative data in dotplots, stemplots, histograms and boxplots.

### Describing a distribution

Describe **shape** (symmetric, skewed left or right, unimodal or bimodal), **center** (mean or median), **spread** (standard deviation, IQR, range) and **unusual features** (outliers, gaps, clusters) — always in context. The median and IQR are **resistant** to outliers; the mean and standard deviation are not. In a right-skewed distribution the mean exceeds the median.

The 1.5 × IQR rule flags outliers: values below Q1 − 1.5·IQR or above Q3 + 1.5·IQR. Boxplots display the five-number summary (minimum, Q1, median, Q3, maximum) with outliers plotted individually.

### Transformations and z-scores

For y = a + bx: measures of center and location become a + b·(old value); measures of spread are multiplied by |b|. A **z-score**, z = (x − mean)/SD, tells how many standard deviations a value lies from the mean, which allows comparison across different scales.

### Normal distributions

Many distributions are approximately normal. The **empirical rule**: about 68% of values lie within 1 SD of the mean, 95% within 2 SD and 99.7% within 3 SD. For other areas use the calculator (normalcdf / invNorm) or the table on the formula sheet; on the free-response section, show the distribution, the boundary and the area, not just calculator syntax.

:::ornek Example 1 — Comparing distributions
Two classes took the same quiz. Class A: median 72, IQR 10, symmetric. Class B: median 72, IQR 22, skewed right with a high outlier. Which comparison is correct?
A) The classes have the same center and the same variability.
B) The classes have the same median, but Class B's scores are more variable.
C) Class A has more variable scores because it is symmetric.
D) Class B has a higher median because of its outlier.
E) The distributions cannot be compared because the shapes differ.
---
A complete comparison addresses center, spread, shape and outliers. The medians are equal, while Class B's IQR (22) is more than twice Class A's (10), so Class B is more variable. Shape does not determine spread, and the median is resistant to outliers. Answer: B. On the free-response section use comparative words ("greater than", "about the same as") rather than listing values separately.
:::

:::ornek Example 2 — Normal calculation
Heights of adult women in a region are approximately normal with mean 162 cm and standard deviation 6 cm. About what percent of women are between 150 cm and 174 cm?
A) 68%
B) 90%
C) 95%
D) 99.7%
E) 47.5%
---
Standardize both endpoints: z = (150 − 162)/6 = −2 and z = (174 − 162)/6 = 2. By the empirical rule, about 95% of a normal distribution lies within 2 standard deviations of the mean. Answer: C. The value 47.5% is only the half between the mean and one endpoint.
:::

Exam tip: Whenever you describe a distribution, write in context — "the median commute time is 24 minutes", not "the median is 24".

## 2. Collecting Data

A **census** collects data from every individual; a **sample** studies part of the population to estimate a **parameter** with a **statistic**.

### Sampling methods

- **Simple random sample (SRS)**: every group of n individuals has the same chance of selection.
- **Stratified random sample**: divide into homogeneous strata, take an SRS from each — reduces variability of estimates.
- **Cluster sample**: divide into heterogeneous clusters, randomly select clusters and sample everyone in them — saves time and cost.
- **Systematic random sample**: random starting point, then every kth individual.
- **Convenience and voluntary response samples** are not random and are usually biased.

### Bias

| Type | Cause |
|---|---|
| Undercoverage | Part of the population has little or no chance of being selected |
| Nonresponse | Selected individuals cannot be reached or refuse |
| Response bias | Wording, interviewer or sensitive questions lead to inaccurate answers |
| Voluntary response | People choose themselves, usually those with strong opinions |

Bias is a systematic error; increasing the sample size does not remove it.

### Experiments

In an observational study researchers observe without imposing treatments; in an **experiment** they deliberately impose treatments. A well-designed experiment uses **comparison** of at least two treatments (one may be a control or placebo), **random assignment** of treatments to experimental units, **replication** (enough units in each group), and **control** of other variables. Blinding (single or double) prevents expectations from affecting results. **Blocking** groups similar units and randomizes within blocks; a **matched pairs** design is a special case with blocks of size two or with each unit receiving both treatments in random order. A **confounding variable** is related to both the explanatory variable and the response, making their effects impossible to separate.

The scope of inference: random selection allows generalization to the population; random assignment allows cause-and-effect conclusions.

:::ornek Example 3 — Scope of inference
Researchers randomly assign 60 volunteers to sleep either 6 or 8 hours before a memory test. The 8-hour group scores significantly higher. Which conclusion is justified?
A) More sleep causes higher scores for all adults in the country.
B) More sleep causes higher scores for volunteers like those in the study.
C) There is an association but no causal conclusion is possible.
D) The results apply to all adults but are not causal.
E) No conclusion can be drawn because there was no random sample.
---
Random assignment supports a cause-and-effect conclusion, but because the participants were volunteers rather than a random sample, the results generalize only to people similar to them. Answer: B. A overgeneralizes, C and D ignore random assignment, and E confuses random sampling with random assignment.
:::

:::dikkat Common trap: random sampling versus random assignment
Random sampling (choosing who is in the study) is about generalization. Random assignment (deciding who gets which treatment) is about causation. Free-response questions frequently ask for both conclusions; state each separately with its justification.
:::

## 3. Probability, Random Variables and Probability Distributions

Probability is the long-run relative frequency of an outcome in many repetitions of a random process; simulations estimate probabilities by repeating a chance process many times.

### Rules

- Complement: P(not A) = 1 − P(A).
- General addition: P(A or B) = P(A) + P(B) − P(A and B).
- Conditional: P(A | B) = P(A and B)/P(B).
- General multiplication: P(A and B) = P(A)·P(B | A).
- Independence: P(A | B) = P(A), equivalently P(A and B) = P(A)·P(B).
- Mutually exclusive events cannot occur together: P(A and B) = 0.

Two-way tables organize two categorical variables. Joint relative frequencies divide a cell by the grand total; marginal frequencies use row or column totals; conditional relative frequencies divide by the total of the given row or column. Segmented bar graphs compare conditional distributions — if they are about the same, the variables show little association.

### Random variables

For a discrete random variable, μ = Σ x·P(x) and σ = √(Σ (x − μ)^2·P(x)). Linear transformations follow the same rules as data: for Y = a + bX, μ_Y = a + bμ_X and σ_Y = |b|σ_X.

A **binomial** setting has a fixed number n of independent trials with two outcomes and the same probability p of success. Then P(X = k) = C(n, k)·p^k·(1 − p)^(n − k), μ = np and σ = √(np(1 − p)). Use binompdf for exactly k and binomcdf for "at most" k on the calculator, and write the parameters.

:::ornek Example 4 — Conditional probability from a table
In a survey of 500 adults, 300 own a pet. Of the pet owners, 180 live in houses; of the 200 non-owners, 60 live in houses. What is P(owns a pet | lives in a house)?
A) 0.36
B) 0.60
C) 0.75
D) 0.48
E) 0.25
---
The condition limits attention to people living in houses: 180 + 60 = 240. Of these, 180 own pets, so the probability is 180/240 = 0.75. Answer: C. The value 0.36 is the joint probability 180/500, 0.60 is P(owns a pet) = 300/500 and 0.48 is P(lives in a house) = 240/500.
:::

:::ornek Example 5 — Binomial "at least one"
A basketball player makes 80% of free throws, independently. What is the probability she misses at least one of her next 4 free throws?
A) 0.4096
B) 0.5904
C) 0.2000
D) 0.8000
E) 0.0016
---
"At least one miss" is the complement of "makes all four". P(makes all 4) = 0.8^4 = 0.4096. Therefore P(at least one miss) = 1 − 0.4096 = 0.5904. Answer: B. The value 0.0016 = 0.2^4 is the probability of missing all four.
:::

## 4. Inference for Categorical Data: Proportions

### Sampling distributions

A statistic varies from sample to sample. The **sampling distribution of p̂** has mean p (p̂ is unbiased) and standard deviation √(p(1 − p)/n), provided the sample is no more than 10% of the population. It is approximately normal when the large counts condition holds: np ≥ 10 and n(1 − p) ≥ 10. Larger samples give less variable estimates.

### Confidence intervals

The general form is statistic ± (critical value)·(standard error). For one proportion: p̂ ± z*·√(p̂(1 − p̂)/n). Common critical values: z* = 1.645 (90%), 1.96 (95%), 2.576 (99%). The margin of error increases with confidence level and decreases with sample size (proportional to 1/√n). Interpretation: "We are 95% confident that the interval from __ to __ captures the true proportion of [context]." The confidence level describes the method: in many random samples, about 95% of the intervals would capture p.

### Significance tests

1. State hypotheses about a parameter: H0: p = p0; Ha: p > p0, p < p0 or p ≠ p0.
2. Check conditions: random, 10%, large counts (using p0).
3. Compute z = (p̂ − p0)/√(p0(1 − p0)/n) and the p-value.
4. Conclude in context: if p-value < α, reject H0; there is convincing evidence for Ha. Otherwise, fail to reject H0; there is not convincing evidence for Ha.

**Errors**: a Type I error rejects a true H0 (probability α); a Type II error fails to reject a false H0 (probability β). **Power** = 1 − β increases with larger n, larger α and a true parameter farther from p0.

For two proportions, use p̂1 − p̂2 with standard error √(p̂1(1 − p̂1)/n1 + p̂2(1 − p̂2)/n2) for intervals and a pooled proportion for tests of H0: p1 = p2.

### Chi-square tests for two-way tables

The **chi-square test of homogeneity** compares the distribution of a categorical variable across several populations or treatments; the **test of independence** checks for association between two categorical variables in one population. Expected count = (row total)(column total)/(grand total); χ^2 = Σ (observed − expected)^2/expected with df = (rows − 1)(columns − 1). All expected counts should be at least 5.

:::ornek Example 6 — Confidence interval for a proportion
In a random sample of 500 teenagers, 175 say they read a printed book in the last month. Which is the 95% confidence interval for the population proportion?
A) 0.35 ± 0.042
B) 0.35 ± 0.021
C) 0.35 ± 0.035
D) 0.175 ± 0.042
E) 0.35 ± 0.084
---
p̂ = 175/500 = 0.35. Standard error = √(0.35 × 0.65/500) = √0.000455 ≈ 0.0213. Margin of error = 1.96 × 0.0213 ≈ 0.042. Answer: A. The value 0.021 omits z*, 0.084 doubles the margin, and 0.175 misreads the count as a proportion. Conditions: random sample, 500 is less than 10% of all teenagers, and 175 and 325 successes and failures are both at least 10.
:::

:::ornek Example 7 — Conclusion of a test
A company claims 90% of its orders arrive on time. In a random sample of 200 orders, 172 arrive on time. The test of H0: p = 0.90 versus Ha: p < 0.90 gives p-value ≈ 0.034. At α = 0.05, which conclusion is correct?
A) Accept H0; the claim is proven.
B) Reject H0; there is convincing evidence that fewer than 90% of orders arrive on time.
C) Fail to reject H0; there is convincing evidence that 90% arrive on time.
D) Reject Ha; the sample proportion is 0.86.
E) The test is invalid because p̂ is less than 0.90.
---
Because 0.034 < 0.05, reject H0. The conclusion must be stated about the parameter, in context, and about the alternative: there is convincing evidence that the true proportion of on-time orders is less than 0.90. Answer: B. We never "accept" or "prove" H0, and the conclusion is about p, not p̂ = 0.86.
:::

:::ornek Example 8 — Chi-square test of homogeneity
Three random samples of students from different schools are asked their preferred lunch (three choices). The resulting table is 3 by 3 with all expected counts above 5. The test statistic is χ^2 = 10.2. Which test and degrees of freedom are correct?
A) Chi-square goodness-of-fit, df = 8
B) Chi-square test of homogeneity, df = 4
C) Chi-square test of independence, df = 9
D) Two-proportion z test, df = 2
E) Chi-square test of homogeneity, df = 6
---
Separate random samples from three populations compared on one categorical variable call for a test of homogeneity. df = (3 − 1)(3 − 1) = 4. Answer: B. With df = 4, χ^2 = 10.2 gives a p-value of about 0.04, so at α = 0.05 there is convincing evidence that the distributions of lunch preference differ among the schools.
:::

:::dikkat Common trap: what the p-value is (and is not)
The p-value is computed assuming H0 is true. It is the probability of a result at least as extreme as the observed one — not the probability that H0 is true, and not the probability of making an error. Likewise, "95% confidence" describes the long-run success rate of the method, not the probability that one particular interval contains p.
:::

## 5. Inference for Quantitative Data: Means

The sampling distribution of x̄ has mean μ and standard deviation σ/√n. By the **Central Limit Theorem**, it is approximately normal when n is large (n ≥ 30 is a common guideline) even if the population is not normal; for small samples, the population should be approximately normal (check a graph of the sample for strong skewness or outliers).

Because σ is usually unknown, we use the sample standard deviation and the **t distribution** with df = n − 1 for one sample. t distributions are symmetric and centered at 0, with heavier tails than the standard normal; as df increases they approach the normal.

- **One-sample t interval**: x̄ ± t*·s/√n. Test statistic t = (x̄ − μ0)/(s/√n).
- **Paired data** (same subjects measured twice, matched pairs): compute differences and apply one-sample t procedures to the mean difference μ_d.
- **Two independent samples**: (x̄1 − x̄2) ± t*·√(s1^2/n1 + s2^2/n2), using calculator df.

:::ornek Example 9 — Paired or two-sample?
A dietitian records the weights of 12 clients before and after an 8-week program. Which procedure should she use to estimate the mean weight change?
A) A two-sample t interval for the difference in means
B) A one-sample t interval for the mean of the 12 differences
C) A one-proportion z interval
D) A chi-square test of independence
E) A two-proportion z interval
---
The before and after measurements come from the same clients, so they are paired. Compute each client's difference and build a one-sample t interval for the mean difference, with df = 11. Answer: B. Treating the samples as independent ignores the pairing and inflates the standard error.
:::

## 6. Regression Analysis

Describe a scatterplot by **direction** (positive or negative), **form** (linear or curved), **strength** and **unusual features**. The correlation r measures the strength and direction of a linear relationship; −1 ≤ r ≤ 1, it has no units and is not resistant. Correlation does not imply causation.

The **least-squares regression line** ŷ = a + bx minimizes the sum of squared residuals. Its slope b = r·(s_y/s_x), and it passes through (x̄, ȳ). Interpret the slope as "for each one-unit increase in x, the predicted y increases (decreases) by b"; the intercept is the predicted y when x = 0, which may be meaningless in context. A **residual** is y − ŷ. A **residual plot** with random scatter supports a linear model; a curved pattern shows that a linear model is inappropriate. r^2 is the proportion of the variation in y accounted for by the linear model with x, and s is the typical size of a residual. **Extrapolation** beyond the range of x data is unreliable. Points with large residuals are outliers; points with extreme x-values are high-leverage, and a point is influential if removing it substantially changes the slope, intercept or r.

:::ornek Example 10 — Reading computer output
Regression output for predicting a car's fuel use (liters per 100 km, y) from its mass (in 100 kg, x) shows: constant 2.1, slope 0.45, r^2 = 0.81, s = 0.6. Which statement is correct?
A) The correlation is 0.81.
B) For each additional 100 kg, predicted fuel use increases by about 0.45 L/100 km.
C) A car of mass 0 kg uses 2.1 L/100 km.
D) About 45% of the variation in fuel use is explained by mass.
E) Predictions are typically off by about 0.81 L/100 km.
---
The slope is the predicted change in y per one-unit increase in x (here 100 kg). Answer: B. The correlation is √0.81 = 0.9 (positive, because the slope is positive), 81% — not 45% — of the variation is explained, the typical prediction error is s = 0.6, and an intercept at mass 0 is an extrapolation with no real meaning.
:::

:::ornek Example 11 — Influential point
A scatterplot of 15 points shows a moderate positive linear association, r = 0.55. One additional point is added far to the right of the other x-values and well below the line. What happens most likely?
A) r increases and the slope becomes steeper.
B) r decreases and the slope becomes less steep.
C) r and the slope are unchanged.
D) r becomes exactly 0.
E) The point has no influence because its residual is large.
---
A point with an extreme x-value has high leverage; lying well below the line, it pulls the right end of the line down, decreasing the slope and weakening the linear association. Answer: B. Such a point is influential. Whether r becomes 0 depends on the exact values, so D is too strong.
:::

## 7. Summary Table

| Unit | Essentials |
|---|---|
| 1 One-variable data and collecting data | SOCS; resistant measures; z-scores; normal model; sampling, bias, experimental design |
| 2 Probability | Addition and multiplication rules; two-way tables; E(X), SD(X); binomial |
| 3 Proportions | SD of p̂; z intervals and tests; errors and power; chi-square homogeneity and independence |
| 4 Means | t procedures; paired vs two-sample; Central Limit Theorem |
| 5 Regression | LSRL, residuals, r, r^2, residual plots, influential points |

:::akilda Key takeaways
- Always answer in context and name the parameter.
- Random sampling → generalization; random assignment → causation.
- Check conditions before inference: random, 10%, large counts or normality.
- The p-value assumes H0 is true; we reject or fail to reject H0, never "accept" it.
- r measures linear strength; r^2 measures the proportion of variation explained.
:::

## 8. Question Types and Strategies

1. **Identify the procedure**: ask whether the data are categorical (proportions, chi-square) or quantitative (means), one or two samples, paired or independent.
2. **Interpretation items**: memorize the structure of interpretations (confidence interval, confidence level, p-value, slope, r^2, residual) and fill in the context.
3. **Design items**: look for random assignment, blocking, controls and blinding; name the confounding variable explicitly.
4. **Probability items**: draw a two-way table or tree diagram; for "at least one", use the complement.
5. **Calculation items**: write the formula, substitute and keep three or four decimal places until the end.
6. **Shared-stimulus sets**: in multiple-choice sets built on one study, read the description carefully once and note the variables, sample size and design before answering.
7. **Free-response inference question**: follow four steps — state, plan (procedure and conditions), do (statistic and p-value or interval), conclude in context.

Exam tip: Many wrong options are statements about the sample rather than the population; correct conclusions are always about parameters.

:::dayanak Sources and references
- College Board, AP Statistics Course and Exam Description, effective fall 2026 (five-unit course framework)
- College Board, AP Central — AP Statistics exam page and the AP Statistics future revisions page (removed and added topics)
- AP Statistics formula sheet and tables (normal, t and chi-square), as provided on the exam
- All examples and practice questions in this lesson are original and were written for Netice Sınav; they are not College Board released questions.
:::
