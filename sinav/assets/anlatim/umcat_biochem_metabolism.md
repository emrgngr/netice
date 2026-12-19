:::bilgi What you will learn
- Amino acid charge and pI; protein structure and folding
- Michaelis–Menten kinetics, inhibition and enzyme regulation
- Bioenergetics, carbohydrate metabolism, the citric acid cycle and oxidative phosphorylation
- Fatty acid, ketone body and amino acid metabolism
- Protein laboratory techniques and passage strategies
:::

## 1. Biochemistry on the MCAT

The MCAT has four scored sections. Bio/Biochem and Chem/Phys each contain 59 questions in 95 minutes, and according to the AAMC content outline first-semester biochemistry makes up roughly 25% of each, one of the highest-yield disciplines on the exam.

This lesson covers content categories 1A (proteins, amino acids and enzymes) and 1D (bioenergetics and fuel metabolism), plus the lab and chemistry material of categories 5C, 5D and 5E.

The MCAT rarely asks you to recite a pathway. A typical passage describes an experiment (a mutant enzyme, a drug, a knockout mouse, a gel) and asks you to predict or interpret, so this lesson stresses pathway logic, quantitative relationships you must handle without a calculator, and the physical basis of each lab method.

**Exam tip:** In every biochemistry passage, identify the independent variable (what the researchers changed) and the dependent variable (what they measured) before you read the questions; most answers follow from linking those two variables to one regulatory principle.

## 2. Amino Acids: Structure, Charge and Isoelectric Point

### General structure

Each standard amino acid has an alpha carbon bonded to an amino group, a carboxyl group, a hydrogen atom and a side chain (R group). All chiral proteinogenic amino acids have the L configuration; glycine, whose side chain is hydrogen, is achiral.

### Side-chain classes

| Class | Members | Key feature |
|---|---|---|
| Nonpolar, aliphatic | Gly, Ala, Val, Leu, Ile, Pro, Met | Buried in protein cores |
| Aromatic | Phe, Tyr, Trp | Tyr and Trp absorb at 280 nm |
| Polar, uncharged | Ser, Thr, Asn, Gln, Cys | Hydrogen bonding; Ser/Thr/Tyr are phosphorylated |
| Acidic (negative at pH 7.4) | Asp, Glu | Side-chain pKa about 4 |
| Basic (positive at pH 7.4) | Lys, Arg, His | His pKa about 6, so mostly neutral |

Proline is special: its side chain loops back to the backbone nitrogen, which makes it rigid and a frequent helix breaker. Cysteine forms disulfide bonds by oxidation. Methionine is the start amino acid. Glycine is small and flexible, common in turns and in collagen.

### Acid–base behavior

Learn approximate pKa values: alpha-carboxyl about 2, alpha-amino about 9–10, Asp and Glu side chains about 4, His about 6, Cys about 8, Tyr about 10, Lys about 10.5, Arg about 12.5. The Henderson–Hasselbalch equation, pH = pKa + log([A−]/[HA]), tells you the protonation state: when pH is below a group's pKa the group is mostly protonated; when pH is above, mostly deprotonated. One pH unit away from the pKa gives a 10:1 ratio, two units a 100:1 ratio.

The **isoelectric point (pI)** is the pH at which the molecule carries no net charge. For an amino acid with no ionizable side chain, pI is the average of the two alpha pKa values. For an acidic amino acid, average the two carboxyl pKa values; for a basic amino acid, average the two amino-type pKa values. In each case you average the two pKa values that sit on either side of the neutral (zwitterionic) form.

:::ornek Example 1 — Isoelectric point of a basic amino acid
Lysine has pKa values of 2.2 (alpha-carboxyl), 9.0 (alpha-amino) and 10.5 (side-chain amino). What is its pI?
A) 5.6
B) 6.35
C) 7.2
D) 9.75
E) 10.5
---
**Answer: D.** For a basic amino acid the neutral form lies between the two amino-group pKa values, so pI = (9.0 + 10.5)/2 = 9.75. The value 5.6 averages the alpha groups only (the method for a neutral amino acid), 6.35 averages the carboxyl and side-chain values, 7.2 averages all three, and 10.5 is simply one pKa.
:::

:::ornek Example 2 — Net charge of a peptide
What is the approximate net charge of the tripeptide Lys–Ala–Asp at pH 7.0?
A) −2
B) −1
C) 0
D) +1
E) +2
---
**Answer: C.** Count every ionizable group: free N-terminal amino (+1), Lys side chain (+1), Asp side chain (−1) and free C-terminal carboxyl (−1). The total is 0. Internal alpha groups are tied up in peptide bonds and do not ionize.
:::

**Exam tip:** For charge questions, list every ionizable group (both termini plus each ionizable side chain), compare each pKa with the pH, and add the charges; never skip the termini.

## 3. Protein Structure, Folding and Function

### Four levels

- **Primary:** the sequence, linked by planar peptide bonds with partial double-bond character.
- **Secondary:** local folding stabilized by backbone hydrogen bonds: the alpha-helix and the beta-pleated sheet (parallel or antiparallel strands).
- **Tertiary:** the three-dimensional fold of one chain, driven largely by the hydrophobic effect (nonpolar side chains bury themselves, increasing the entropy of water) and stabilized by hydrogen bonds, salt bridges, van der Waals contacts and disulfide bonds.
- **Quaternary:** the arrangement of several subunits, as in hemoglobin (α2β2).

### Folding and denaturation

The sequence contains the folding information; chaperones only prevent misfolding and aggregation. Denaturation by heat, extreme pH, urea, guanidinium or detergents such as SDS destroys secondary, tertiary and quaternary structure but leaves peptide bonds intact. Reducing agents (beta-mercaptoethanol, dithiothreitol) break disulfide bonds.

### Function and binding

Binding proteins show saturation: a hyperbolic curve for a single site (myoglobin) or a sigmoidal curve when binding is cooperative (hemoglobin). Cooperativity means that binding at one site changes the affinity of the others; a Hill coefficient above 1 signals positive cooperativity.

:::dikkat Common trap
Denaturation is not degradation. SDS, urea and heat unfold proteins but do not break peptide bonds; only proteases or harsh acid hydrolysis do. Also remember that SDS does not break disulfide bonds; a reducing agent is required for that.
:::

**Exam tip:** When a passage reports that activity is restored after removing a denaturant, the tested idea is almost always that primary structure determines higher-order structure.

## 4. Enzyme Catalysis and Michaelis–Menten Kinetics

### What enzymes do

Enzymes are biological catalysts. They lower the activation energy by stabilizing the transition state, orienting substrates, providing acid–base groups and sometimes forming covalent intermediates. They speed the forward and reverse reactions equally, so they do not change ΔG, the equilibrium constant or the final position of equilibrium. Many need metal cofactors or vitamin-derived coenzymes (NAD+, FAD, coenzyme A, thiamine pyrophosphate, biotin). In the induced-fit model, substrate binding reshapes the active site.

### The Michaelis–Menten equation

For E + S ⇌ ES → E + P, measured under initial-rate conditions:

v = Vmax[S]/(Km + [S])

- **Vmax** is the maximum velocity when all enzyme is saturated; it is proportional to enzyme concentration.
- **Km** is the substrate concentration that gives half of Vmax. A lower Km usually indicates higher apparent affinity.
- **kcat** = Vmax/[E]total is the turnover number: substrate molecules converted per active site per second.
- **kcat/Km** is catalytic efficiency, the effective rate constant when [S] is much lower than Km. A few enzymes approach the diffusion limit of about 10^8 to 10^9 per molar per second.

Useful fractions: [S] = Km gives 0.5 Vmax; [S] = 3Km gives 0.75 Vmax; [S] = 9Km gives 0.9 Vmax. At very low [S], v rises almost linearly with [S] (first order); at very high [S], v is nearly constant (zero order).

### Lineweaver–Burk plot

Taking reciprocals gives 1/v = (Km/Vmax)(1/[S]) + 1/Vmax. A plot of 1/v versus 1/[S] is a straight line with y-intercept 1/Vmax, x-intercept −1/Km and slope Km/Vmax.

:::ornek Example 3 — Finding Vmax from one point
An enzyme with Km = 1 mM shows an initial velocity of 45 µmol/min at a substrate concentration of 9 mM. What is Vmax?
A) 45 µmol/min
B) 50 µmol/min
C) 90 µmol/min
D) 405 µmol/min
E) 22.5 µmol/min
---
**Answer: B.** At [S] = 9Km the velocity is 9/(1 + 9) = 0.9 of Vmax, so Vmax = 45/0.9 = 50 µmol/min. Choosing 45 assumes the enzyme is fully saturated; 90 treats 45 as half of Vmax; 405 multiplies by 9; 22.5 halves the observed rate.
:::

**Exam tip:** Memorize the 0.5, 0.75 and 0.9 benchmarks for [S] equal to Km, 3Km and 9Km; they turn most Michaelis–Menten questions into mental arithmetic.

## 5. Inhibition and Enzyme Regulation

### Reversible inhibition

| Type | Binds | Apparent Km | Apparent Vmax | Lineweaver–Burk |
|---|---|---|---|---|
| Competitive | Free E (active site) | Increases | Unchanged | Lines cross on y-axis |
| Pure noncompetitive | E and ES equally | Unchanged | Decreases | Lines cross on x-axis |
| Uncompetitive | ES only | Decreases | Decreases | Parallel lines |
| Mixed | E and ES unequally | Increases or decreases | Decreases | Lines cross off both axes |

For a competitive inhibitor, define α = 1 + [I]/Ki; the apparent Km is αKm. For a pure noncompetitive inhibitor, the apparent Vmax is Vmax/α. A competitive inhibitor can be overcome by very high substrate; a noncompetitive one cannot, because it reduces the amount of functional enzyme. Mixed inhibitors that prefer free enzyme raise apparent Km; those that prefer ES lower it.

### Irreversible inhibition

Irreversible inhibitors (suicide substrates, covalent modifiers such as aspirin acetylating cyclooxygenase, or organophosphates attacking acetylcholinesterase) permanently inactivate enzyme molecules. Kinetically they look like a loss of enzyme: Vmax falls, and dialysis does not restore activity.

### Physiological regulation

- **Allosteric regulation:** effectors bind outside the active site (ATP and AMP on PFK-1).
- **Feedback inhibition:** an end product inhibits the first committed step, so intermediates do not pile up.
- **Covalent modification:** kinases and phosphatases switch enzymes on or off.
- **Zymogens:** inactive precursors activated by cleavage (trypsinogen, pepsinogen, clotting factors).
- **Enzyme amount:** hormones change gene expression over hours.

:::ornek Example 4 — Reading a kinetics table
A drug is tested on an enzyme. Without the drug, Km = 2 mM and Vmax = 100 µmol/min. With the drug, Km = 2 mM and Vmax = 40 µmol/min. Which conclusion is best supported?
A) The drug is a competitive inhibitor
B) The drug is an uncompetitive inhibitor
C) The drug binds free enzyme and the ES complex with equal affinity
D) The drug can be overcome by raising the substrate concentration
E) The drug is an allosteric activator
---
**Answer: C.** An unchanged Km with a lower Vmax is the pattern of pure noncompetitive inhibition, in which the inhibitor binds E and ES equally. Competitive inhibition would raise Km; uncompetitive would lower Km as well; excess substrate cannot rescue a noncompetitive inhibitor; and an activator would raise Vmax.
:::

:::dikkat Common trap
"Noncompetitive" on the MCAT usually means pure noncompetitive (Km unchanged). If a passage reports that Km changes and Vmax decreases, the inhibitor is mixed, not noncompetitive. Do not let the familiar word override the data.
:::

**Exam tip:** Translate every inhibition question into two words, "Km?" and "Vmax?", before reading the choices; the inhibition type and the Lineweaver–Burk picture then follow directly from the table above.

## 6. Bioenergetics and Electron Carriers

### Free energy

ΔG = ΔH − TΔS. A negative ΔG means a process is spontaneous (exergonic); it says nothing about speed. Under cellular conditions, ΔG = ΔG°' + RT ln Q, and at equilibrium ΔG = 0, so ΔG°' = −RT ln K'eq. At 25 °C, 2.303RT ≈ 5.7 kJ/mol, so each tenfold change in K'eq or Q shifts ΔG by about 5.7 kJ/mol.

A reaction with positive ΔG°' can still proceed in the cell if products are removed quickly (keeping Q small) or if it is **coupled** to a favorable reaction such as ATP hydrolysis (ΔG°' about −30.5 kJ/mol). Free energies of coupled reactions add.

### ATP and electron carriers

Biological oxidations move electrons (often as hydride ions) to carriers:

- **NAD+/NADH**: catabolism; NADH delivers electrons to complex I.
- **FAD/FADH2**: bound to enzymes such as succinate dehydrogenase; delivers electrons via ubiquinone.
- **NADP+/NADPH**: anabolism (fatty acid and cholesterol synthesis) and antioxidant defense (glutathione reduction).

:::ornek Example 5 — Driving an unfavorable reaction with mass action
A reaction has ΔG°' = +7.5 kJ/mol. In the cell, the ratio [products]/[reactants] is kept at 0.001. Using 2.303RT ≈ 5.7 kJ/mol, what is the actual ΔG?
A) +24.6 kJ/mol
B) +7.5 kJ/mol
C) −9.6 kJ/mol
D) −17.1 kJ/mol
E) 0 kJ/mol
---
**Answer: C.** ΔG = ΔG°' + 5.7 log Q = 7.5 + 5.7 × (−3) = 7.5 − 17.1 = −9.6 kJ/mol, so the reaction proceeds forward. The value +24.6 adds instead of subtracting, +7.5 ignores the cellular concentrations, −17.1 omits ΔG°', and 0 would mean the system is at equilibrium.
:::

**Exam tip:** Whenever a passage says a reaction with positive ΔG°' "proceeds in vivo", look for one of two explanations: coupling to ATP (or another favorable reaction) or a very low product-to-reactant ratio.

## 7. Glycolysis, Gluconeogenesis, Glycogen and the Pentose Phosphate Pathway

### Glycolysis

Glycolysis occurs in the cytosol of every cell and converts one glucose into two pyruvate, with a net gain of 2 ATP and 2 NADH. The investment phase uses 2 ATP (hexokinase and PFK-1); the payoff phase makes 4 ATP by substrate-level phosphorylation (phosphoglycerate kinase and pyruvate kinase) and 2 NADH (glyceraldehyde-3-phosphate dehydrogenase).

Three steps are irreversible and regulated:

- **Hexokinase** (most tissues; low Km, inhibited by glucose-6-phosphate) and **glucokinase** (liver and pancreatic beta cells; high Km, not inhibited by G6P, induced by insulin).
- **PFK-1**, the rate-limiting step: activated by AMP and fructose-2,6-bisphosphate; inhibited by ATP and citrate.
- **Pyruvate kinase:** activated by fructose-1,6-bisphosphate (feed-forward); inhibited by ATP and alanine; the liver isoform is inactivated by glucagon-induced phosphorylation.

Under anaerobic conditions, lactate dehydrogenase regenerates NAD+ by reducing pyruvate to lactate; yeast instead make ethanol and CO2.

### Gluconeogenesis

Liver (and, in prolonged fasting, kidney) makes glucose from lactate, glycerol and glucogenic amino acids. Three bypasses replace the irreversible glycolytic steps: pyruvate carboxylase plus PEPCK, fructose-1,6-bisphosphatase, and glucose-6-phosphatase (absent in muscle, so muscle cannot release free glucose). Making one glucose from two pyruvate costs 4 ATP, 2 GTP and 2 NADH. Acetyl-CoA activates pyruvate carboxylase, so fatty acid oxidation supports gluconeogenesis even though fatty acids themselves cannot give net glucose. The **Cori cycle** returns muscle lactate to the liver as glucose.

### Glycogen

Glycogen synthase (activated by insulin through dephosphorylation) adds glucose from UDP-glucose by alpha-1,4 bonds; branching enzyme makes alpha-1,6 branches. Glycogen phosphorylase (activated by phosphorylation in response to glucagon in liver and epinephrine in muscle, and allosterically by AMP and Ca2+ in muscle) releases glucose-1-phosphate.

### Pentose phosphate pathway

The oxidative phase, controlled by glucose-6-phosphate dehydrogenase, produces NADPH and ribulose-5-phosphate. The non-oxidative phase, catalyzed by transketolase and transaldolase, interconverts sugars reversibly and links the pathway to glycolysis.

:::ornek Example 6 — Inhibitor in a passage
Fluoride is added to blood collection tubes because it inhibits enolase. In such a sample, which glycolytic intermediate would accumulate immediately upstream of the block?
A) Phosphoenolpyruvate
B) 2-Phosphoglycerate
C) Pyruvate
D) Glucose-6-phosphate
E) Lactate
---
**Answer: B.** Enolase dehydrates 2-phosphoglycerate to phosphoenolpyruvate, so its substrate builds up when it is blocked. Phosphoenolpyruvate, pyruvate and lactate are downstream and would decrease. Glucose-6-phosphate is far upstream and would not be the most immediate change. This is why fluoride tubes preserve glucose levels: glycolysis by blood cells stops.
:::

:::ornek Example 7 — Mouse knockout passage
A mouse lacks hepatic glucose-6-phosphatase. After an overnight fast, which pair of findings is most likely?
A) Normal blood glucose and small liver glycogen stores
B) Low blood glucose and enlarged liver glycogen stores
C) High blood glucose and low lactate
D) Low blood glucose and depleted liver glycogen
E) High blood glucose and enlarged liver glycogen stores
---
**Answer: B.** Both glycogenolysis and gluconeogenesis end with glucose-6-phosphate, which the liver can release only after glucose-6-phosphatase removes the phosphate. Without it, fasting hypoglycemia develops and glucose-6-phosphate is diverted into glycogen (and lactate), so the liver enlarges with glycogen. Normal or high blood glucose contradicts the block, and the glycogen stores cannot be depleted because they cannot be exported.
:::

:::dikkat Common trap
Muscle cannot export glucose because it lacks glucose-6-phosphatase. Questions about blood glucose during fasting therefore involve liver glycogen and gluconeogenesis, not muscle glycogen. Muscle contributes indirectly by sending lactate and alanine to the liver.
:::

**Exam tip:** Organize carbohydrate questions around the three irreversible steps and their bypasses; nearly every regulation question points at one of these six enzymes or at fructose-2,6-bisphosphate.

## 8. Pyruvate Dehydrogenase and the Citric Acid Cycle

### Pyruvate dehydrogenase (PDH)

In the mitochondrial matrix, the PDH complex converts pyruvate, CoA and NAD+ into acetyl-CoA, CO2 and NADH. It needs five cofactors: thiamine pyrophosphate, lipoic acid, coenzyme A, FAD and NAD+. PDH is inhibited by its products (acetyl-CoA and NADH) and by phosphorylation by PDH kinase, which is itself stimulated by high ATP, NADH and acetyl-CoA. PDH is irreversible, which is why acetyl-CoA cannot be turned back into glucose.

### The cycle

Acetyl-CoA (2 C) joins oxaloacetate (4 C) to form citrate (6 C) through citrate synthase. Isocitrate dehydrogenase and alpha-ketoglutarate dehydrogenase each release CO2 and make NADH; succinyl-CoA synthetase makes GTP (or ATP); succinate dehydrogenase makes FADH2; malate dehydrogenase makes the third NADH and regenerates oxaloacetate.

Per acetyl-CoA: 3 NADH, 1 FADH2, 1 GTP and 2 CO2. Per glucose, double everything. Isocitrate dehydrogenase is the main control point (activated by ADP and Ca2+, inhibited by ATP and NADH).

The cycle is **amphibolic**: intermediates leave for biosynthesis and are replenished by anaplerotic reactions such as pyruvate carboxylase.

:::ornek Example 8 — Vitamin deficiency
A patient with severe thiamine deficiency has elevated blood pyruvate and lactate after a carbohydrate meal. Which enzymes are most directly impaired?
A) Hexokinase and PFK-1
B) Pyruvate dehydrogenase and alpha-ketoglutarate dehydrogenase
C) Citrate synthase and aconitase
D) Lactate dehydrogenase and pyruvate kinase
E) Glycogen synthase and branching enzyme
---
**Answer: B.** Thiamine pyrophosphate is a cofactor of both oxidative decarboxylation complexes (and of transketolase). When PDH fails, pyruvate accumulates and is diverted to lactate. Hexokinase, PFK-1, citrate synthase, aconitase and the glycogen enzymes do not need thiamine; lactate dehydrogenase is working normally, which is why lactate rises.
:::

**Exam tip:** Group PDH and alpha-ketoglutarate dehydrogenase together; they share structure, cofactors and regulation, and the MCAT often tests them as a pair through vitamin deficiencies or arsenic poisoning.

## 9. Electron Transport and Oxidative Phosphorylation

### The chain

Electron transport takes place in the inner mitochondrial membrane:

- **Complex I** (NADH dehydrogenase): accepts electrons from NADH, passes them to ubiquinone (Q), pumps protons.
- **Complex II** (succinate dehydrogenase): passes electrons from FADH2 to Q; pumps no protons.
- **Complex III** (cytochrome bc1): transfers electrons from QH2 to cytochrome c, pumps protons.
- **Complex IV** (cytochrome c oxidase): reduces O2 to H2O, pumps protons.

Electrons flow toward O2, the acceptor with the most positive reduction potential, and the pumped protons create the proton-motive force.

### Chemiosmotic coupling

ATP synthase lets protons flow back into the matrix through its F0 portion; the rotation drives ATP formation in the F1 head. Because electron transport and ATP synthesis are coupled through the gradient, blocking one slows the other. Current textbook ratios are about 2.5 ATP per NADH and 1.5 ATP per FADH2, giving about 30–32 ATP per glucose, depending on which shuttle carries cytosolic NADH electrons into the mitochondria.

### Inhibitors and uncouplers

| Agent | Target | Effect on O2 use | Effect on ATP |
|---|---|---|---|
| Rotenone | Complex I | Falls (with NADH substrates) | Falls |
| Antimycin A | Complex III | Falls | Falls |
| Cyanide, CO, azide | Complex IV | Stops | Falls |
| Oligomycin | ATP synthase F0 | Falls | Falls |
| DNP, thermogenin (UCP1) | Proton gradient | Rises | Falls; heat rises |

:::ornek Example 9 — Bypassing a block
Isolated mitochondria oxidizing malate (an NADH-producing substrate) stop consuming oxygen when rotenone is added. Which addition would most likely restore oxygen consumption?
A) More malate
B) Succinate
C) Oligomycin
D) Additional NAD+
E) Cyanide
---
**Answer: B.** Rotenone blocks complex I, but succinate feeds electrons through complex II directly to ubiquinone, downstream of the block, so complexes III and IV can again reduce oxygen. More malate or NAD+ still requires complex I, oligomycin would further slow respiration, and cyanide stops the chain at complex IV.
:::

:::ornek Example 10 — ATP accounting with a shuttle
In a cell that moves cytosolic NADH electrons into the mitochondria with the glycerol-3-phosphate shuttle (so each cytosolic NADH yields 1.5 ATP), how many ATP does complete oxidation of one glucose produce? Use 2.5 ATP per mitochondrial NADH and 1.5 per FADH2.
A) 28
B) 30
C) 32
D) 36
E) 38
---
**Answer: B.** Glycolysis: 2 ATP plus 2 cytosolic NADH × 1.5 = 3. PDH: 2 NADH × 2.5 = 5. Citric acid cycle: 6 NADH × 2.5 = 15, 2 FADH2 × 1.5 = 3 and 2 GTP = 2. Total 2 + 3 + 5 + 15 + 3 + 2 = 30. The malate–aspartate shuttle gives 32; 36 and 38 are older figures based on whole-number ratios.
:::

:::dikkat Common trap
Uncouplers and ETC inhibitors both lower ATP synthesis, but they have opposite effects on oxygen consumption. Inhibitors slow or stop oxygen use; uncouplers speed it up because the chain no longer works against a proton gradient. Always check what happens to oxygen before choosing.
:::

**Exam tip:** In mitochondrial passages, track three measurements together: oxygen consumption, ATP synthesis and the proton gradient. Every drug in the table above has a unique pattern across these three.

## 10. Fatty Acid, Ketone Body and Amino Acid Metabolism

### Fatty acid oxidation

Fatty acids released by hormone-sensitive lipase (stimulated by glucagon and epinephrine, inhibited by insulin) are activated in the cytosol to acyl-CoA, at a cost of two phosphoanhydride bonds. Long-chain acyl groups enter the matrix through the **carnitine shuttle**; carnitine acyltransferase I (CPT-I) is the rate-limiting step and is inhibited by malonyl-CoA. Each round of beta-oxidation (oxidation, hydration, oxidation, thiolysis) shortens the chain by two carbons and yields 1 FADH2, 1 NADH and 1 acetyl-CoA. An even-chain fatty acid with n carbons needs n/2 − 1 rounds and gives n/2 acetyl-CoA.

### Fatty acid synthesis

Synthesis occurs in the cytosol. Citrate carries acetyl units out of mitochondria; acetyl-CoA carboxylase (biotin-dependent, the committed step) makes malonyl-CoA; fatty acid synthase builds palmitate using NADPH. Insulin and citrate activate acetyl-CoA carboxylase; glucagon, epinephrine, AMP-activated kinase and palmitoyl-CoA inhibit it.

### Ketone bodies

In prolonged fasting or uncontrolled type 1 diabetes, liver mitochondria convert excess acetyl-CoA into acetoacetate and beta-hydroxybutyrate (acetone forms spontaneously). The liver exports them; the heart, muscle, kidney and, after several days, the brain use them. Red blood cells cannot (no mitochondria), and the liver cannot (no thiophorase).

### Amino acid catabolism

Transamination moves amino groups to alpha-ketoglutarate, forming glutamate; oxidative deamination by glutamate dehydrogenase releases ammonia, which the liver converts to urea. The urea cycle runs partly in the mitochondrion (carbamoyl phosphate synthetase I, ornithine transcarbamylase) and partly in the cytosol. Carbon skeletons are glucogenic (enter as pyruvate or cycle intermediates) or ketogenic (become acetyl-CoA or acetoacetyl-CoA); leucine and lysine are purely ketogenic.

:::ornek Example 11 — Beta-oxidation yield
Using 1.5 ATP per FADH2, 2.5 per NADH and 10 per acetyl-CoA, what is the net ATP yield from complete oxidation of stearate (C18), after the activation cost?
A) 106
B) 118
C) 120
D) 122
E) 146
---
**Answer: C.** Stearate needs 8 rounds of beta-oxidation, giving 8 FADH2 (12 ATP), 8 NADH (20 ATP) and 9 acetyl-CoA (90 ATP), a total of 122. Subtracting 2 ATP equivalents for activation gives 120. The value 122 forgets activation, 106 is the result for palmitate, and 118 subtracts the activation cost twice.
:::

**Exam tip:** For beta-oxidation counts, write "n/2 − 1 rounds, n/2 acetyl-CoA, minus 2 for activation" at the top of your scratch paper; most errors come from confusing the number of rounds with the number of acetyl-CoA.

## 11. Laboratory Techniques for Proteins

### Electrophoresis

- **SDS-PAGE:** SDS denatures proteins and coats them with negative charge roughly proportional to length, so separation depends on mass; small polypeptides migrate farthest toward the anode. Adding a reducing agent separates subunits linked by disulfides.
- **Native PAGE:** no denaturant; migration depends on size, shape and charge, and activity can be preserved.
- **Isoelectric focusing:** proteins migrate in a pH gradient until pH = pI. Two-dimensional electrophoresis combines isoelectric focusing with SDS-PAGE.
- **Western blot:** proteins separated by SDS-PAGE are transferred to a membrane and detected with antibodies.

### Chromatography

- **Size-exclusion (gel filtration):** large molecules are excluded from bead pores and elute first.
- **Ion exchange:** cation exchangers (negative beads) bind positively charged proteins (pH below pI); anion exchangers bind negative proteins. Elution uses a salt or pH gradient.
- **Affinity:** a ligand, antibody or metal binds the target specifically; for example, His-tagged proteins bind nickel columns and are eluted with imidazole.

### Quantification and analysis

Protein concentration can be measured by absorbance at 280 nm (tryptophan and tyrosine) using Beer–Lambert's law, A = εlc, or by colorimetric methods such as the Bradford assay (Coomassie dye, read against a standard curve). Dialysis removes small molecules; Edman degradation and mass spectrometry give sequence.

:::ornek Example 12 — Purifying a tagged protein
A researcher expresses a protein with a six-histidine tag and passes the cell lysate over a nickel affinity column. After washing, which treatment will most specifically release the tagged protein?
A) A buffer containing imidazole
B) A buffer containing SDS
C) A buffer with a pH equal to the protein's pI
D) Pure water
E) A buffer containing beta-mercaptoethanol only
---
**Answer: A.** Imidazole resembles the histidine side chain and competes for the nickel sites, displacing the His-tagged protein while preserving its structure. SDS would denature the protein, adjusting pH to the pI affects ion exchange rather than metal affinity, water lacks a competitor, and a reducing agent does not compete for nickel binding.
:::

**Exam tip:** For any lab-technique question, state the physical property the method uses (mass, charge, pI, size, specific binding) and the direction of movement; the answer almost always follows from those two facts.

## 12. Summary Table

| Topic | Core idea | Number to know |
|---|---|---|
| pI | Average the two pKa values around the neutral form | Below pI positive, above pI negative |
| Michaelis–Menten | v = Vmax[S]/(Km + [S]) | [S] = Km → 0.5 Vmax |
| Competitive | Km up, Vmax same | Km app = αKm |
| Noncompetitive | Vmax down, Km same | Vmax app = Vmax/α |
| Glycolysis | PFK-1 is the control point | Net 2 ATP, 2 NADH |
| Gluconeogenesis | Three bypasses | 4 ATP + 2 GTP + 2 NADH |
| Citric acid cycle | Isocitrate DH controls | 3 NADH, 1 FADH2, 1 GTP, 2 CO2 |
| Oxidative phosphorylation | Chemiosmotic coupling | 2.5 / 1.5 ATP per NADH / FADH2 |
| Beta-oxidation | CPT-I is rate-limiting | Palmitate ≈ 106 ATP |
| Separation | Match method to property | Gel filtration: big first |

:::akilda Key takeaways
- Enzymes change rate, never equilibrium; inhibitors are identified by what they do to Km and Vmax.
- Every pathway has a committed, regulated, irreversible step: PFK-1, isocitrate dehydrogenase, acetyl-CoA carboxylase, CPT-I, glycogen synthase and phosphorylase.
- Insulin stores fuel; glucagon and epinephrine release it, mostly by phosphorylation in liver.
- Inhibitors of the electron transport chain lower oxygen use; uncouplers raise it; both lower ATP.
- Acetyl-CoA cannot become glucose; that single fact explains ketogenic amino acids, ketone bodies and the dependence of the fasting brain on gluconeogenesis.
- Lab techniques are questions about physical properties: mass, charge, pI, size and binding.
:::

**Exam tip:** Use this table as a final checklist the week before the exam; if you cannot explain the number in the right column from first principles, review that section again.

## 13. Question Types and Strategies

**Experimental passages.** Read the axes and units first, then the legend, then the text; ask what the control is and what changed. When a figure shows a kinetic curve, find where it plateaus (Vmax) and the substrate concentration at half that height (Km).

**Prediction questions.** Locate the blocked enzyme, predict accumulation upstream and depletion downstream, and check feedback loops.

**Calculation questions.** The MCAT allows no calculator, so numbers are chosen to work out cleanly. Use benchmarks (0.5, 0.75, 0.9 Vmax; 5.7 kJ/mol per tenfold change; 2.5 and 1.5 ATP) and estimate.

**Graph identification.** For Lineweaver–Burk plots, look at which intercept is shared. For saturation curves, hyperbolic means simple binding and sigmoidal means cooperativity.

**Eliminating answers.** Wrong choices often reverse a direction, confuse two similar enzymes, or state something true that does not answer the question.

**Exam tip:** Spend your first pass on what the passage actually shows, not on what you remember; the AAMC frequently uses unfamiliar enzymes or organisms precisely so that reasoning from the data, not memorization, earns the point.

:::dayanak Sources and references
This lesson was written originally for Netice Sınav; all examples and questions are original and are not taken from AAMC materials. The description of the exam follows the AAMC publications "What's on the MCAT Exam?" (content outline for the Biological and Biochemical Foundations of Living Systems and Chemical and Physical Foundations of Biological Systems sections, content categories 1A, 1D, 5C, 5D and 5E) and the AAMC's MCAT essentials guide for section lengths and timing. Biochemical values follow standard textbooks such as Lehninger Principles of Biochemistry; exact values differ slightly between books, and the MCAT supplies any value it expects you to use. Confirm current exam details on the AAMC website before test day.
:::
