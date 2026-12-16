:::bilgi What you will learn
- How inference questions differ from argument questions, and why that changes how you read
- Conditional logic: sufficient and necessary conditions, the contrapositive and the two classic invalid moves
- How to translate "only if", "unless", "no", "only" and other indicator words
- How to reason with "some", "most" and "all"
- Must be true, most strongly supported and cannot be true questions
- Principle, parallel reasoning, parallel flaw and method of reasoning questions
- Resolve-the-paradox (explain the discrepancy) questions
:::

## 1. Two families of Logical Reasoning questions

On the current LSAT, Logical Reasoning fills two of the three scored sections (the third is Reading Comprehension; Analytical Reasoning, or "Logic Games", was removed in August 2024). The questions in those sections fall into two broad families.

**Argument questions** give you an argument and ask you to evaluate it: find an assumption, strengthen, weaken, describe a flaw. The companion lesson covers those.

**Inference questions** give you a set of statements, often with no conclusion at all, and ask what follows from them. In these questions the stimulus is your evidence, and the correct answer is the one the evidence supports. You may not bring in new information.

A third group of questions describes reasoning rather than evaluating or extending it: **method of reasoning**, **parallel reasoning** and **principle** questions. Finally, **resolve the paradox** questions give you facts that seem to conflict and ask you to explain how both can be true.

Formal logic, especially conditional statements, runs through all of these types. Since Logic Games disappeared, conditional reasoning is tested mainly here, inside Logical Reasoning. Mastering it is one of the most reliable ways to raise an LSAT score.

**Exam tip:** In inference questions, read every statement as a fact you must accept, and expect the correct answer to be a modest, cautious claim. In argument questions, expect a gap. Identify which family the stem belongs to before you read the stimulus.

## 2. Conditional statements

A conditional statement links two conditions: "If A, then B." We write it as **A → B**.

- A is the **sufficient condition**: knowing A is enough to know B.
- B is the **necessary condition**: B is required for A; without B, A cannot happen.

From A → B, two inferences are valid:

1. **Applying the rule:** A is true, so B is true.
2. **The contrapositive:** B is false, so A is false. In symbols: not B → not A.

Two inferences are invalid, and the LSAT tests them constantly:

1. **Affirming the consequent (reversing):** B is true, so A is true. Wrong.
2. **Denying the antecedent (negating):** A is false, so B is false. Wrong.

Take the rule "If it is a whale, it is a mammal." A dog is a mammal, but it is not a whale; so knowing "mammal" does not give you "whale". And a dog is not a whale, yet it is still a mammal; so knowing "not whale" does not give you "not mammal".

| Given A → B | Valid? | Example with "whale → mammal" |
|---|---|---|
| A, so B | Valid | It is a whale, so it is a mammal |
| not B, so not A | Valid | It is not a mammal, so it is not a whale |
| B, so A | Invalid | It is a mammal, so it is a whale |
| not A, so not B | Invalid | It is not a whale, so it is not a mammal |

### Chains

Conditionals can be linked when the necessary condition of one is the sufficient condition of the next: A → B and B → C give A → C, and its contrapositive not C → not A. Chains are the backbone of many must-be-true questions.

:::ornek Example 1 — Must be true with a chain
If the theater sells out the premiere, it will add a second showing. If it adds a second showing, it will hire extra ushers. The theater will not hire extra ushers.
If the statements above are true, which one of the following must be true?
A) The theater will add a second showing.
B) The premiere will not sell out.
C) The theater will sell out the premiere but not add a second showing.
D) The theater will hire extra ushers for the premiere.
E) The theater will cancel the premiere.
---
**Answer: B.** Chain: sell out → second showing → extra ushers. Contrapositive: no extra ushers → no second showing → no sell-out. So the premiere will not sell out. A and D contradict the chain. C contradicts the first rule. E is never mentioned; the premiere can happen without selling out.
:::

**Exam tip:** When a stimulus has two or more conditionals, write the chain in one line with arrows, then write its contrapositive in a second line. Most correct answers come straight from one of those two lines.

## 3. Translating indicator words

The hardest part of conditional logic is not the logic; it is translating English into arrows. The key is to know which words introduce the sufficient condition and which introduce the necessary one.

| English form | Translation | Notes |
|---|---|---|
| If A, then B | A → B | "If" introduces the sufficient condition |
| When A, B / Whenever A, B | A → B | Same as "if" |
| All A are B / Every A is B / Any A is B | A → B | Group words work like "if" |
| A only if B | A → B | "Only if" introduces the necessary condition |
| Only A are B | B → A | "Only" (without "if") introduces the necessary condition |
| A requires B / A must have B | A → B | Requirement = necessary |
| A unless B | not B → A | Replace "unless" with "if not" |
| No A is B | A → not B | Also B → not A |
| A if and only if B | A → B and B → A | Both directions |
| Not both A and B | A → not B | Also B → not A |

### Two common confusions

**"If" vs "only if":** "You may vote if you are registered" says registration is enough (registered → may vote). "You may vote only if you are registered" says registration is required (may vote → registered). The two sentences are not equivalent.

**"Unless":** "The match will be played unless it rains" becomes "If it does not rain, the match will be played." It does not say that rain cancels the match. In LSAT logic, "unless" guarantees only one direction.

:::ornek Example 2 — Translating "only if"
A candidate will be interviewed only if she submits a writing sample. Dana submitted a writing sample.
Which one of the following must be true?
A) Dana will be interviewed.
B) Dana will not be interviewed.
C) Every candidate who submits a writing sample will be interviewed.
D) If Dana is interviewed, she submitted a writing sample.
E) Dana's writing sample was of high quality.
---
**Answer: D.** "Interviewed only if writing sample" means interviewed → writing sample. D simply applies that rule to Dana, and it is true (indeed her sample was submitted). A affirms the consequent: submitting a sample is necessary, not sufficient. B is not supported either; she may well be interviewed. C reverses the rule. E is not mentioned.
:::

:::dikkat Common trap: "only" and "only if" point in opposite directions from "if"
"If A, B" puts A on the left of the arrow; "A only if B" also puts A on the left, but "only A are B" puts A on the right (B → A). Many test takers read "Only members may vote" as "members → vote", which is wrong; the correct translation is "vote → member". When you see "only", ask: "What is required?" The required thing always goes on the right of the arrow.
:::

**Exam tip:** "Unless", "without" and "except" can all be translated with "if not". "No entry without a ticket" becomes "If no ticket, then no entry", which is the same as "entry → ticket".

## 4. Quantifiers: some, most, all, none

The LSAT uses quantifiers precisely:

- **All / every / each:** 100 percent. Behaves like a conditional.
- **Most:** more than half. It might also be all.
- **Some / at least one / a few:** at least one. It might also be all.
- **None / no:** zero.
- **Not all:** at least one is not (equivalent to "some are not").

### What combines and what does not

| Statements | Valid conclusion |
|---|---|
| All A are B; all B are C | All A are C |
| Some A are B; all B are C | Some A are C |
| Most A are B; most A are C | Some B are C (the majorities overlap) |
| Most A are B; all B are C | Most A are C |
| Some A are B; some B are C | Nothing follows |
| Most A are B; most B are C | Nothing follows |
| All A are B; some B are C | Nothing follows |

The general pattern: a chain needs a strong link. A "some" or "most" statement can start a chain only if the next link is an "all" statement leading from the right group.

:::ornek Example 3 — Cannot be true (quantifiers)
Most of the volunteers at the shelter are students. Every student volunteer at the shelter has completed a first-aid course.
If the statements above are true, which one of the following CANNOT be true?
A) Some volunteers at the shelter have not completed a first-aid course.
B) Fewer than half of the volunteers at the shelter have completed a first-aid course.
C) Every volunteer at the shelter has completed a first-aid course.
D) Some volunteers who completed a first-aid course are not students.
E) Some student volunteers also volunteer at a library.
---
**Answer: B.** Most volunteers are students, and all student volunteers have the first-aid course, so most volunteers (more than half) have completed it. B contradicts this. A is possible: some non-students might lack the course. C and D are possible, since non-students may or may not have it. E is unrelated and possible.
:::

:::ornek Example 4 — Must be true with two "most" statements
Most of the employees at Corran Ltd. work remotely. Most of the employees at Corran Ltd. joined the company within the last two years.
Which one of the following must be true?
A) Most remote workers at Corran joined within the last two years.
B) Some Corran employees who work remotely joined within the last two years.
C) Every Corran employee who joined recently works remotely.
D) More Corran employees work remotely than joined recently.
E) No Corran employee who has been there longer than two years works remotely.
---
**Answer: B.** Two groups that each contain more than half of the same set must share at least one member. So at least one remote worker joined recently. A is too strong: the overlap may be small. C, D and E are not supported by the percentages given.
:::

**Exam tip:** When you see "most" twice, ask: are both statements about the same group? If so, there is an overlap. If one "most" describes a different group, nothing follows.

## 5. Must be true, most strongly supported, cannot be true

These three inference stems require different levels of certainty.

- **Must be true / can be properly inferred:** the answer is guaranteed by the stimulus. Every other choice could be false.
- **Most strongly supported:** the answer is highly probable given the stimulus, though not always certain. Look for modest wording that matches what the facts suggest.
- **Cannot be true / must be false:** the answer contradicts the stimulus. Every other choice is at least possible.

There are also **could be true** questions, where four choices must be false and one is merely possible.

Correct inference answers tend to be cautious ("some", "may", "at least one", "not all"). Wrong answers tend to be extreme ("always", "most", "the best"), to reverse a conditional, or to introduce a comparison or cause that the facts never mention.

:::ornek Example 5 — Most strongly supported
Archaeologist: Pottery found at the Kel site bears a glaze recipe known elsewhere only from the coastal city of Amrad. The clay of the Kel pottery, however, comes from local riverbanks.
The archaeologist's statements most strongly support which one of the following?
A) The Kel pottery was made in Amrad and transported to Kel.
B) The people of Kel conquered Amrad.
C) Knowledge of the glaze recipe probably reached Kel from Amrad or a shared source.
D) The glaze recipe was invented at Kel.
E) Amrad potters used clay from the Kel riverbanks.
---
**Answer: C.** The glaze links Kel to Amrad, but the local clay suggests the pots were made at Kel. The likeliest inference is that the technique, not the pots, travelled. C states this cautiously and allows for a shared source. A conflicts with the local clay. B and E go far beyond the evidence. D is possible but the evidence points more toward transmission from Amrad.
:::

:::dikkat Common trap: real-world plausibility
In inference questions, the correct answer is supported by the stimulus, not by your knowledge of the world. An answer can sound sensible and still be wrong because nothing in the stimulus guarantees it. Conversely, a correct answer may be dull or obviously limited. If you cannot point to the sentences that prove a choice, eliminate it.
:::

**Exam tip:** In must-be-true questions with several conditionals, many answer choices are contrapositives or reversals. Check each against your arrow diagram before reading for meaning.

## 6. Principle questions

Principle questions come in two forms:

1. **Conform (apply) questions:** a general principle is stated, and you choose the case or judgment that conforms to it.
2. **Justify questions:** an argument or judgment is given, and you choose the principle that best supports it. These behave like sufficient-assumption questions written in general terms.

Principles are often conditional statements with exceptions. Translate them, then check each answer choice condition by condition. Pay special attention to "unless" clauses and to whether the answer concludes the right thing ("should" vs "need not").

:::ornek Example 6 — Applying a principle
Principle: A landlord may enter a tenant's apartment without notice only if there is an emergency that threatens health or property.
Which one of the following judgments conforms most closely to the principle?
A) Landlord Park acted properly in entering without notice to show the apartment to a prospective buyer.
B) Landlord Quinn acted improperly in entering without notice to shut off a burst water pipe that was flooding the floor below.
C) Landlord Reyes acted improperly in entering without notice to check whether the tenant had painted the walls.
D) Landlord Soto acted improperly in giving notice before entering to repair a cabinet.
E) Landlord Tran acted improperly in entering with notice to inspect the smoke detectors.
---
**Answer: C.** "Enter without notice only if emergency" means entry without notice → emergency. Checking paint is no emergency, so entering without notice was improper. A is wrong for the same reason in reverse: it calls an unjustified entry proper. B is an emergency, so the entry was allowed. D and E condemn entries made with notice, but the principle restricts only entry without notice, so it gives no basis for calling them improper.
:::

**Exam tip:** In conform questions, ask two things about every choice: Does the case trigger the principle? Is the judgment the one the principle requires? A choice must pass both.

## 7. Parallel reasoning and parallel flaw

**Parallel reasoning** questions ask you to find the argument whose logical structure most closely matches the stimulus. **Parallel flaw** questions ask you to find the argument that commits the same error. The subject matter does not matter at all; only the form does.

### A fast comparison method

1. **Compare conclusions first.** Is the conclusion certain or probable? Positive or negative? A prediction, a recommendation or a factual claim? Eliminate choices whose conclusion differs in type.
2. **Diagram the stimulus** in abstract letters (A → B; A; so B).
3. **Check quantifiers:** "most" must match "most", "some" must match "some".
4. **Check validity:** a valid stimulus needs a valid answer; a flawed stimulus needs the same flaw.

:::ornek Example 7 — Parallel reasoning
Anyone who completes the training program is eligible for promotion. Leah is not eligible for promotion. So Leah did not complete the training program.
Which one of the following arguments is most similar in its reasoning to the argument above?
A) Anyone who owns a boat pays the harbor fee. Sam pays the harbor fee. So Sam owns a boat.
B) Anyone who owns a boat pays the harbor fee. Sam does not own a boat. So Sam does not pay the harbor fee.
C) Anyone who owns a boat pays the harbor fee. Sam does not pay the harbor fee. So Sam does not own a boat.
D) Most people who own a boat pay the harbor fee. Sam does not pay the harbor fee. So Sam probably does not own a boat.
E) Anyone who pays the harbor fee owns a boat. Sam owns a boat. So Sam pays the harbor fee.
---
**Answer: C.** The stimulus is a valid contrapositive: A → B; not B; so not A. C has exactly that form. A affirms the consequent and B denies the antecedent, both invalid. D uses "most" and a probable conclusion. E reverses the rule (B → A) and then affirms its consequent.
:::

:::ornek Example 8 — Parallel flaw
The new phone has a faster processor than last year's model. Faster processors make phones more expensive. So the new phone must be the most expensive phone on the market.
Which one of the following contains a flaw most similar to the flaw in the argument above?
A) This apple is larger than the one I ate yesterday. Larger apples are heavier. So this apple must be the heaviest apple in the market.
B) This apple is larger than the one I ate yesterday. Larger apples are heavier. So this apple is heavier than yesterday's apple.
C) All apples in this crate are red. This apple is from this crate. So this apple is red.
D) This apple is sweet. Some sweet apples are expensive. So this apple might be expensive.
E) This apple was picked today. Apples picked today are fresh. So this apple is fresh.
---
**Answer: A.** The stimulus draws a comparison with one item (last year's model) and then leaps to a superlative claim about all items on the market. A makes the same leap, from "heavier than yesterday's apple" to "the heaviest in the market". B is the valid, limited version of the reasoning. C and E are valid rule applications. D draws a hedged conclusion that does not overreach.
:::

**Exam tip:** Parallel questions are often the longest in a section. If time is short, compare only the conclusions and the quantifiers; this alone often removes three choices.

## 8. Method of reasoning

Method questions ask how an argument proceeds or how one speaker responds to another. The choices are abstract, so first describe the method in your own concrete words. Common methods:

| Method | What happens |
|---|---|
| Counterexample | A case is offered in which the general claim fails |
| Analogy | A conclusion is drawn from a similar case |
| Reductio ad absurdum | A claim is shown to lead to an unacceptable consequence |
| Alternative explanation | Another cause is offered for the evidence |
| Challenging a premise | The evidence itself is disputed |
| Pointing out a sampling problem | The evidence is shown not to apply to the relevant group |
| Elimination | All other options are ruled out, leaving one |

:::ornek Example 9 — Method of reasoning (dialogue)
Mayor: Cutting the arts budget will save money without harming the city.
Councilor: Last year the arts festival brought in visitors who spent millions at local businesses. Without the arts budget, there is no festival.
The councilor responds to the mayor by
A) questioning the accuracy of the mayor's budget figures
B) offering evidence that the proposed cut would have a harmful consequence the mayor overlooks
C) proposing an alternative way to save the same amount of money
D) arguing that the arts are valuable for reasons that cannot be measured in money
E) attacking the mayor's motives for proposing the cut
---
**Answer: B.** The councilor shows that the cut would eliminate the festival, which brings money into the city, contradicting "without harming the city". The councilor does not dispute the budget figures (A), propose other savings (C), appeal to non-monetary value (D) or discuss motives (E).
:::

**Exam tip:** In method questions, each word of the correct choice must match the passage. Eliminate a choice if even one part, such as "citing experts" or "questioning data", did not happen.

## 9. Resolve the paradox

Paradox (discrepancy) questions describe two facts that seem incompatible: a fare cut followed by fewer riders, a healthier population with more hospital visits, a cheaper product that loses market share. The stem asks which choice "most helps to resolve" or "explain" the situation.

Rules for these questions:

- Accept both facts as true. A choice that denies one of them is wrong.
- State the conflict in one sentence: "Why would X happen even though Y?"
- Look for a new factor that makes both facts possible: a change in another variable, a difference between the groups, a time lag, or a rate-versus-total distinction.
- Eliminate choices that deepen the paradox (they make one fact even more surprising) or that explain only one of the facts.

:::ornek Example 10 — Resolve the paradox
Over the last decade, the number of people diagnosed with a certain skin condition in Norland has risen sharply, even though the factors known to cause the condition have become less common.
Which one of the following, if true, most helps to resolve the apparent discrepancy?
A) The skin condition is more common among older adults than among young people.
B) A decade ago, a simple and inexpensive test for the condition became widely available to doctors in Norland.
C) Norland's population has remained stable over the last decade.
D) Treatments for the condition have improved considerably.
E) Several neighboring countries have seen a decline in diagnoses of the condition.
---
**Answer: B.** If an easy test became widely available, many existing cases that would have gone undetected are now diagnosed. Diagnoses can rise while the true incidence falls. A might help only if the population aged, which is not stated. C removes one possible explanation. D concerns treatment, not diagnosis. E deepens the puzzle.
:::

:::ornek Example 11 — Explain a surprising result
Although Hilltop Bakery raised its prices by 15 percent, it sold more loaves this year than last year.
Which one of the following, if true, most helps to explain this result?
A) Hilltop Bakery's competitors raised their prices by 30 percent during the same year.
B) Hilltop Bakery has used the same recipes for twenty years.
C) Many customers complained about the price increase.
D) Flour prices rose during the year.
E) Hilltop Bakery's sales of cakes declined slightly.
---
**Answer: A.** A price rise usually lowers sales, but if competitors raised prices twice as much, Hilltop became relatively cheaper and could gain customers. B is unchanged background, C deepens the puzzle, D explains the price rise but not the higher sales, and E is about cakes, not loaves.
:::

**Exam tip:** In paradox questions, the correct choice usually introduces something new that applies only to one side of the comparison: a new test, a competitor's change, a different group.

## 10. Summary table

| Question type | What the stem asks | What the right answer does |
|---|---|---|
| Must be true | Can be properly inferred | Follows with certainty from the stimulus |
| Most strongly supported | Strongly supports | Is highly likely given the stimulus |
| Cannot be true | Must be false | Contradicts the stimulus |
| Principle (conform) | Conforms most closely | Triggers the rule and gives the required judgment |
| Principle (justify) | Most helps to justify | General rule bridging premise and conclusion |
| Parallel reasoning | Most similar reasoning | Same form, same strength of conclusion |
| Parallel flaw | Most similar flawed reasoning | Same error in a different subject |
| Method | Proceeds by / responds by | Describes the technique accurately in every part |
| Paradox | Resolve / explain | New fact that lets both facts be true |

:::akilda Key takeaways
- A → B gives two valid moves: apply the rule, or use the contrapositive (not B → not A).
- Reversing (B, so A) and negating (not A, so not B) are invalid.
- "Only if" and "requires" introduce necessary conditions; "unless" means "if not".
- "Most" + "most" about the same group means an overlap; "some" + "some" means nothing.
- Inference answers are supported by the stimulus alone, and cautious wording is a good sign.
- In paradox questions, both facts stay true; look for the new factor.
:::

## 11. Question types and strategies

**Conditional stimuli:** diagram every conditional, link chains, write the contrapositive and only then read the choices. Mark choices that reverse or negate the rule.

**Must be true:** prove the answer from specific sentences. Prefer modest claims. Check quantifiers.

**Most strongly supported:** look for the choice that best fits all the facts together; allow a small degree of probability, but avoid new causes or comparisons.

**Cannot be true:** find the choice that contradicts a rule or chain; everything else could happen.

**Principle:** translate the principle, list its conditions and exceptions, then test each choice for both trigger and outcome.

**Parallel and parallel flaw:** compare conclusions, then structure, then quantifiers. Ignore topic.

**Method:** describe the move in plain words first; reject choices with any inaccurate part.

**Paradox:** say the conflict in one sentence; find the fact that explains it without denying either side.

**Pacing:** LSAC's figures work out to about 84 seconds per scored Logical Reasoning question, but question difficulty varies within a section. Parallel reasoning questions take longer; simple conditional inferences can be quick once diagrammed. There is no penalty for a wrong answer, so never leave a question blank.

**Exam tip:** Practise translating conditional sentences until it becomes automatic. On test day, the translation step should take seconds, leaving your attention for the answer choices.

:::dayanak Sources and references
This lesson was written originally for Netice Sınav; all statements, arguments and questions are original and are not taken from LSAC PrepTests or other LSAC materials. Information about the test is based on LSAC's official pages: "Specifications of the LSAT and LSAT Argumentative Writing", "Types of LSAT Questions" and "The LSAT Will Look a Little Different Starting August 2027" (current section structure, removal of Analytical Reasoning in August 2024, the time per question and the planned 2027 structure). The treatment of conditional logic follows standard introductory logic. Check the LSAC website for the current test format before your test date.
:::
