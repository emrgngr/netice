:::bilgi What you will learn
- How the Biological and Biochemical Foundations of Living Systems section is built and what it rewards
- Amino acids, protein structure and the acid-base behavior that appears in titration and electrophoresis passages
- Enzyme kinetics: Michaelis-Menten, Lineweaver-Burk plots, inhibition and allosteric control
- The core metabolic pathways and, above all, how they are regulated
- Molecular biology: replication, transcription, translation, mutations, gene regulation and lab techniques
- Cell biology, genetics and evolution, and the organ systems most often tested
- A strategy for experimental passages and the most common question types
:::

On test day the Bio/Biochem section comes third, after Chem/Phys and CARS. It contains 59 questions in 95 minutes, most of them attached to passages that describe experiments, with a smaller number of discrete (stand-alone) questions. According to the AAMC content outline, the section draws mainly on introductory biology, with first-semester biochemistry as the second largest discipline and small amounts of general and organic chemistry. The AAMC organizes the content into three foundational concepts: biomolecules and their functions (the largest), the cell as the basic unit of life, and organ systems working together. Scores for each section run from 118 to 132. Always check the current official AAMC guide for any change before test day.

What makes the section hard is not obscure facts but the combination of content with scientific reasoning. A typical passage introduces an unfamiliar protein, shows a figure, and asks you to predict the effect of a mutation or an inhibitor. If you know the core principles well, you can reason through almost any new scenario.

## 1. Amino Acids and Proteins

### Side-chain classes

Learn the 20 amino acids by group, because the MCAT expects you to recognize them by structure, three-letter code and one-letter code.

| Group | Amino acids |
|---|---|
| Nonpolar, aliphatic | Gly (G), Ala (A), Val (V), Leu (L), Ile (I), Pro (P), Met (M) |
| Aromatic | Phe (F), Tyr (Y), Trp (W) |
| Polar, uncharged | Ser (S), Thr (T), Cys (C), Asn (N), Gln (Q) |
| Acidic (negative at pH 7.4) | Asp (D), Glu (E) |
| Basic (positive at pH 7.4) | Lys (K), Arg (R), His (H, mostly neutral) |

Glycine is the only achiral amino acid. Cysteine forms disulfide bonds through oxidation of two thiol groups, which stabilizes tertiary and quaternary structure, especially in secreted proteins. Proline's ring restricts backbone rotation, which is why it breaks alpha-helices and appears in turns.

### Acid-base behavior

Every amino acid has an alpha-carboxyl group (pKa about 2) and an alpha-amino group (pKa about 9 to 10). At physiological pH it exists as a zwitterion. The isoelectric point (pI) is the pH at which the average net charge is zero. For an amino acid with no ionizable side chain, pI is the average of the two pKa values. For acidic amino acids, average the two lowest pKa values; for basic amino acids, average the two highest.

A simple rule solves most charge questions: if pH is below a group's pKa, the group is mostly protonated; if pH is above pKa, it is mostly deprotonated. In gel electrophoresis, a protein at a pH below its pI is positive and migrates toward the cathode (negative electrode); above its pI it moves toward the anode.

### Levels of protein structure

- **Primary:** the amino acid sequence, held by peptide (amide) bonds.
- **Secondary:** alpha-helices and beta-sheets, held by backbone hydrogen bonds.
- **Tertiary:** the 3D fold of one chain: hydrophobic interactions, disulfide bonds, salt bridges, hydrogen bonds between side chains.
- **Quaternary:** association of several subunits, as in hemoglobin.

Denaturation by heat, extreme pH, urea or detergents disrupts secondary, tertiary and quaternary structure, but not peptide bonds. Hydrolysis of peptide bonds requires strong acid, strong base or proteases.

:::ornek Example 1 — Charge at a given pH
Aspartate has pKa values of 2.0 (alpha-carboxyl), 3.9 (side chain) and 9.9 (alpha-amino). What is its pI, and toward which electrode does it move at pH 7?
A) pI 6.0; toward the cathode
B) pI 2.95; toward the anode
C) pI 6.9; toward the anode
D) pI 2.95; toward the cathode
E) pI 5.25; does not move
---
**Answer: B.** For an acidic amino acid, the pI is the average of the two lowest pKa values: (2.0 + 3.9)/2 = 2.95. At pH 7, well above the pI, both carboxyl groups are deprotonated and the amine is still protonated, giving a net charge near -1, so the molecule moves toward the positive anode. Choice A averages the wrong pair, and choice E uses all three values.
:::

:::ornek Example 2 — Effect of a denaturant
A purified enzyme is incubated in 8 M urea and loses all activity. Which bonds are most likely to remain intact?
A) Hydrogen bonds in alpha-helices
B) Hydrophobic interactions in the core
C) Peptide bonds of the backbone
D) Hydrogen bonds between side chains
E) Ionic interactions between subunits
---
**Answer: C.** Urea disrupts non-covalent interactions such as hydrogen bonds and hydrophobic packing, unfolding secondary, tertiary and quaternary structure. Covalent peptide bonds survive, so the primary structure is intact. This is why some small proteins can refold spontaneously after urea is removed: the sequence contains the folding information.
:::

Exam tip: memorize approximate pKa values for side chains (Asp and Glu about 4, His about 6, Cys about 8, Tyr about 10, Lys about 10.5, Arg about 12.5); many passages hinge on them.

## 2. Enzymes and Kinetics

Enzymes speed reactions by stabilizing the transition state and lowering the activation energy. They do not change ΔG, the equilibrium constant or the final ratio of products to reactants. They are not consumed. Cofactors (metal ions) and coenzymes (organic molecules, often vitamin-derived, such as NAD+, FAD and coenzyme A) are frequently required.

### Michaelis-Menten kinetics

The basic equation is v = Vmax[S]/(Km + [S]). Km is the substrate concentration at which v = Vmax/2; a low Km indicates high apparent affinity. Vmax is proportional to the total enzyme concentration. The turnover number kcat equals Vmax/[E]total, and kcat/Km is a measure of catalytic efficiency.

The Lineweaver-Burk (double reciprocal) plot graphs 1/v against 1/[S]. The y-intercept is 1/Vmax, the x-intercept is -1/Km, and the slope is Km/Vmax.

| Inhibitor type | Binds | Km | Vmax | Lineweaver-Burk lines |
|---|---|---|---|---|
| Competitive | Free enzyme, active site | Increases | Unchanged | Cross on y-axis |
| Noncompetitive (pure) | E and ES equally | Unchanged | Decreases | Cross on x-axis |
| Mixed | E and ES unequally | Up or down | Decreases | Cross off-axis |
| Uncompetitive | ES only | Decreases | Decreases | Parallel |

### Regulation

Enzymes are regulated by allosteric effectors, covalent modification (phosphorylation by kinases, dephosphorylation by phosphatases), proteolytic activation of zymogens (trypsinogen to trypsin), and changes in gene expression. Allosteric enzymes often show sigmoidal rather than hyperbolic kinetics, reflecting cooperativity between subunits. Feedback inhibition, in which the end product inhibits an early committed step, is a recurring theme.

:::ornek Example 3 — Reading kinetic data
An enzyme has Km = 5 µM and Vmax = 40 µM/min. A competitive inhibitor doubles the apparent Km. What is the velocity at [S] = 10 µM with the inhibitor present?
A) 13.3 µM/min
B) 20 µM/min
C) 26.7 µM/min
D) 40 µM/min
E) 10 µM/min
---
**Answer: B.** With the inhibitor, Km(app) = 10 µM and Vmax stays 40 µM/min. v = 40 × 10/(10 + 10) = 20 µM/min. Without the inhibitor, v would be 40 × 10/15 = 26.7 µM/min, which is choice C. Choice A would require a Km of 20 µM, and choice D ignores the Km term.
:::

:::dikkat Common trap
Do not confuse Km with affinity in every situation. Km reflects apparent affinity only when the chemical step is much slower than substrate release. On the MCAT, treat "lower Km = higher affinity" as the default, but never say that an enzyme changes ΔG or the equilibrium constant. Also remember that a noncompetitive inhibitor cannot be overcome by adding more substrate, while a competitive one can.
:::

Exam tip: when a passage gives a table of rates with and without an inhibitor, look first at the highest substrate concentrations. If the inhibited rate catches up, the inhibitor is competitive.

## 3. Metabolism and Bioenergetics

The MCAT tests metabolism through regulation and location rather than through memorizing every intermediate.

### Glucose metabolism

**Glycolysis** (cytosol) converts glucose to 2 pyruvate with a net gain of 2 ATP and 2 NADH. The irreversible, regulated steps are catalyzed by hexokinase (glucokinase in liver), phosphofructokinase-1 (the committed step) and pyruvate kinase. PFK-1 is inhibited by ATP and citrate and activated by AMP and fructose-2,6-bisphosphate.

Under anaerobic conditions, lactate dehydrogenase reduces pyruvate to lactate to regenerate NAD+, so glycolysis can continue. In aerobic conditions pyruvate enters the mitochondrion, where pyruvate dehydrogenase converts it to acetyl-CoA.

**Gluconeogenesis** (liver and kidney) builds glucose from lactate, glycerol and most amino acids. It bypasses the three irreversible glycolytic steps with pyruvate carboxylase and PEP carboxykinase, fructose-1,6-bisphosphatase, and glucose-6-phosphatase. Glucagon and cortisol stimulate it; insulin inhibits it.

**Glycogen** is synthesized by glycogen synthase (activated by insulin) and broken down by glycogen phosphorylase (activated by glucagon in liver and by epinephrine and calcium in muscle). Muscle lacks glucose-6-phosphatase, so muscle glycogen fuels the muscle itself and does not raise blood glucose.

The **pentose phosphate pathway** produces NADPH (for fatty acid synthesis and for keeping glutathione reduced) and ribose-5-phosphate for nucleotides. Its rate-limiting enzyme is glucose-6-phosphate dehydrogenase.

### Citric acid cycle and oxidative phosphorylation

Each acetyl-CoA entering the citric acid cycle yields 3 NADH, 1 FADH2, 1 GTP (or ATP) and 2 CO2. Key regulated enzymes are citrate synthase, isocitrate dehydrogenase and alpha-ketoglutarate dehydrogenase.

The electron transport chain on the inner mitochondrial membrane passes electrons from NADH (complex I) and FADH2 (complex II) through coenzyme Q, complex III, cytochrome c and complex IV to O2, forming water. Complexes I, III and IV pump protons into the intermembrane space. ATP synthase uses the proton-motive force to make ATP (chemiosmosis).

| Agent | Target | Effect on O2 use | Effect on ATP |
|---|---|---|---|
| Rotenone | Complex I | Decreases | Decreases |
| Cyanide, CO | Complex IV | Stops | Stops |
| Oligomycin | ATP synthase | Decreases | Decreases |
| Uncoupler (DNP, thermogenin) | Proton gradient | Increases | Decreases |

### Lipid and protein metabolism

Fatty acids are synthesized in the cytosol from acetyl-CoA (acetyl-CoA carboxylase is the committed step, activated by insulin and citrate). They are degraded in the mitochondrial matrix by beta-oxidation after transport by the carnitine shuttle; each cycle shortens the chain by two carbons and produces FADH2, NADH and acetyl-CoA. During prolonged fasting, the liver turns acetyl-CoA into ketone bodies, which brain and muscle can use. Amino acid nitrogen is removed by transamination and disposed of in the urea cycle in the liver.

:::ornek Example 4 — Fed versus fasting state
Twelve hours after a meal, which process is most active in the liver of a healthy person?
A) Glycogen synthesis
B) Fatty acid synthesis
C) Glycogenolysis and gluconeogenesis
D) Increased activity of PFK-1 due to fructose-2,6-bisphosphate
E) Storage of triacylglycerols in hepatocytes
---
**Answer: C.** In the post-absorptive state, glucagon is high and insulin is low. Glucagon activates glycogen phosphorylase and gluconeogenic enzymes while lowering fructose-2,6-bisphosphate, which slows glycolysis (so D is wrong). Glycogen and fatty acid synthesis are insulin-driven fed-state processes. Over longer fasting, gluconeogenesis becomes the dominant source.
:::

:::ornek Example 5 — Electron transport inhibitor
Isolated mitochondria are given succinate as the only fuel and then treated with rotenone. What happens to O2 consumption?
A) It stops completely
B) It continues, because electrons from succinate enter at complex II, after the block
C) It increases, because rotenone is an uncoupler
D) It stops, because coenzyme Q is blocked
E) It continues, but no protons are pumped at all
---
**Answer: B.** Rotenone blocks complex I. Succinate donates electrons through FADH2 in complex II, which feeds coenzyme Q directly, so electrons still flow through complexes III and IV to O2. Protons are still pumped by complexes III and IV, so E is false. This bypass logic is a classic passage question.
:::

Exam tip: for any metabolism question, ask three things: which hormone is high, where the pathway occurs, and which enzyme is the control point.

## 4. Molecular Biology: From Gene to Protein

### DNA structure and replication

DNA is an antiparallel double helix with A pairing to T (two hydrogen bonds) and G pairing to C (three hydrogen bonds). Chargaff's rules state that A = T and G = C in double-stranded DNA. Replication is semiconservative. Helicase unwinds, single-strand binding proteins stabilize, topoisomerases relieve supercoiling, primase lays down an RNA primer, and DNA polymerase extends only in the 5' to 3' direction. The leading strand is synthesized continuously; the lagging strand in Okazaki fragments joined by ligase. Telomerase extends chromosome ends in germ cells, stem cells and many cancers.

DNA repair includes proofreading (3' to 5' exonuclease), mismatch repair, nucleotide excision repair (thymine dimers from UV light) and base excision repair.

### Transcription and processing

RNA polymerase reads the template strand 3' to 5' and builds RNA 5' to 3'. The mRNA matches the coding strand, with U for T. In eukaryotes, the primary transcript receives a 5' cap, a 3' poly-A tail and is spliced by the spliceosome to remove introns. Alternative splicing allows one gene to encode several proteins.

### Translation and the genetic code

The code is read in triplets, is degenerate (most amino acids have several codons) and is nearly universal. AUG codes for methionine and starts translation; UAA, UAG and UGA are stop codons. Ribosomes have A, P and E sites; peptidyl transferase activity belongs to rRNA. Proteins with signal sequences are translated on the rough ER.

| Mutation | Change | Typical consequence |
|---|---|---|
| Silent | Codon changes, same amino acid | Usually none |
| Missense | One amino acid replaced | Variable |
| Nonsense | Codon becomes stop | Truncated protein |
| Frameshift | Insertion or deletion not a multiple of 3 | Downstream sequence scrambled |

### Gene regulation

In prokaryotes, the lac operon is inducible (repressor removed by allolactose; positive control by cAMP-CAP when glucose is low) and the trp operon is repressible (tryptophan acts as corepressor). In eukaryotes, regulation includes chromatin state (histone acetylation opens chromatin; DNA methylation silences it), transcription factors binding enhancers, RNA processing, microRNAs and protein degradation.

### Laboratory techniques

PCR amplifies DNA; gel electrophoresis separates by size; Southern, Northern and Western blots detect DNA, RNA and protein respectively; RT-qPCR quantifies mRNA; ELISA detects antigens; CRISPR-Cas9 edits genes; knockout and knockdown experiments test function.

:::ornek Example 6 — Interpreting a frameshift
A deletion removes a single nucleotide from the middle of an exon. Which outcome is most likely?
A) One amino acid is missing from the protein; the rest is normal
B) The reading frame shifts, altering downstream amino acids and often creating a premature stop codon
C) The protein is unchanged because the code is degenerate
D) Transcription stops at the deletion site
E) The intron next to the exon is retained in the mRNA
---
**Answer: B.** Removing one base shifts every downstream codon, usually generating a premature stop codon within a short distance. Deleting three bases would remove one amino acid (choice A). Degeneracy protects only against some substitutions. Transcription is not halted by a deletion, and splicing depends on splice-site sequences.
:::

:::ornek Example 7 — Experimental design with blots
Researchers want to show that a drug decreases the amount of a specific protein but not of its mRNA. Which pair of methods is most appropriate?
A) Southern blot and PCR
B) Northern blot and Southern blot
C) RT-qPCR and Western blot
D) ELISA and Southern blot
E) Gel electrophoresis of genomic DNA and Western blot
---
**Answer: C.** RT-qPCR (or Northern blot) measures mRNA, and Western blot measures protein. Southern blots and PCR on genomic DNA detect the gene itself, which does not change with a drug. Pairing an mRNA measurement with a protein measurement is the standard way to locate regulation at the post-transcriptional level.
:::

Exam tip: label strands carefully. Write 5' and 3' on every sequence before you transcribe or find a complement; most errors come from orientation, not chemistry.

## 5. Genetics and Evolution

Mendel's law of segregation says alleles separate during gamete formation; the law of independent assortment applies to unlinked genes. A monohybrid cross of heterozygotes gives a 3:1 phenotypic ratio; a dihybrid cross gives 9:3:3:1. Deviations include incomplete dominance, codominance (ABO blood groups), multiple alleles, epistasis, pleiotropy and linkage. Recombination frequency between linked genes estimates map distance: 1% recombination equals 1 map unit (centimorgan).

X-linked recessive disorders affect mostly males, pass from carrier mothers to sons and are never transmitted father to son. Autosomal dominant traits appear in every generation; autosomal recessive traits can skip generations.

The Hardy-Weinberg principle describes a non-evolving population: p + q = 1 and p^2 + 2pq + q^2 = 1. Its assumptions are a large population, random mating, no mutation, no migration and no natural selection. Evolution occurs through natural selection (directional, stabilizing, disruptive), genetic drift (including bottleneck and founder effects), gene flow, mutation and nonrandom mating.

:::ornek Example 8 — Hardy-Weinberg
In a population in equilibrium, the frequency of a dominant allele is 0.8. What fraction of people with the dominant phenotype are heterozygous?
A) 0.32
B) 0.64
C) 0.96
D) 1/3
E) 0.5
---
**Answer: D.** q = 0.2. Heterozygotes 2pq = 0.32; homozygous dominant p^2 = 0.64; total dominant phenotype = 0.96. The fraction of dominant-phenotype people who are heterozygous is 0.32/0.96 = 1/3. Choice A is the fraction of the whole population, a classic misread of the denominator.
:::

## 6. Cell Biology

### Membranes and transport

The plasma membrane is a fluid mosaic of phospholipids, cholesterol (which buffers fluidity) and proteins. Small nonpolar molecules diffuse freely; ions and polar molecules need channels or carriers. Facilitated diffusion is passive and saturable. Primary active transport uses ATP directly (Na+/K+-ATPase: 3 Na+ out, 2 K+ in). Secondary active transport uses an existing gradient (SGLT1 couples Na+ entry to glucose uptake). Osmosis moves water toward higher solute concentration; cells swell in hypotonic and shrink in hypertonic solutions.

### Organelles, cell cycle and cell death

The rough ER makes membrane and secreted proteins; the smooth ER makes lipids and detoxifies drugs; the Golgi modifies and sorts; lysosomes degrade; peroxisomes perform very-long-chain fatty acid oxidation and break down hydrogen peroxide; mitochondria have their own circular DNA and are maternally inherited. The cytoskeleton includes microfilaments (actin), intermediate filaments (keratin, vimentin) and microtubules (tubulin; spindle, cilia, flagella).

The cell cycle has G1, S, G2 and M phases with checkpoints controlled by cyclins and cyclin-dependent kinases. p53 halts the cycle when DNA is damaged and can trigger apoptosis. Proto-oncogenes become oncogenes by gain-of-function mutations; tumor suppressors cause cancer when both copies are lost. Mitosis produces two identical diploid cells; meiosis produces four genetically different haploid cells, with crossing over in prophase I and separation of homologs in anaphase I.

Prokaryotes lack a nucleus and membrane-bound organelles, have 70S ribosomes and exchange genes by transformation, transduction and conjugation. Viruses replicate only inside host cells, through lytic or lysogenic cycles; retroviruses use reverse transcriptase.

:::ornek Example 9 — Transport mechanism
Glucose uptake into intestinal epithelial cells drops sharply when the basolateral Na+/K+-ATPase is inhibited by ouabain, even though glucose transporters are not directly affected. Which mechanism explains this?
A) Simple diffusion of glucose requires ATP
B) The apical glucose transporter is a Na+-glucose symporter powered by the Na+ gradient the pump maintains
C) Ouabain blocks GLUT2 directly
D) Glucose enters by endocytosis, which requires the pump
E) The pump moves glucose together with K+ ions
---
**Answer: B.** SGLT1 is a secondary active transporter: it couples the downhill movement of Na+ into the cell with uphill glucose transport. When the pump stops, the Na+ gradient dissipates and glucose uptake falls. The pump itself never carries glucose, and simple diffusion does not use ATP.
:::

:::dikkat Common trap
Mitosis versus meiosis questions often hide in DNA content. A human cell in G1 has 46 chromosomes and 2n DNA content; after S phase it still has 46 chromosomes but 4n DNA content (92 chromatids). Count chromosomes by centromeres, not by chromatids. After meiosis I, each cell has 23 chromosomes but each still has two sister chromatids.
:::

## 7. Organ Systems

The third foundational concept asks how systems integrate. Expect cause-and-effect questions.

- **Nervous system:** the resting potential (about -70 mV) depends mainly on K+ leak; depolarization comes from Na+ influx, repolarization from K+ efflux. Myelin enables saltatory conduction. At chemical synapses, Ca2+ entry triggers vesicle release.
- **Endocrine system:** peptide hormones (insulin, glucagon, ADH) act through membrane receptors and second messengers; steroid and thyroid hormones act through intracellular receptors. Negative feedback via the hypothalamic-pituitary axes is the norm.
- **Circulation:** right heart to lungs, left heart to body; cardiac output = heart rate × stroke volume. Capillary exchange depends on hydrostatic and oncotic pressures.
- **Respiration:** O2 is carried mainly bound to hemoglobin; CO2 is carried mostly as bicarbonate. The O2 dissociation curve shifts right with high CO2, H+, temperature and 2,3-BPG.
- **Kidney:** filtration, reabsorption and secretion along the nephron; ADH increases water reabsorption; aldosterone increases Na+ reabsorption and K+ secretion; the renin-angiotensin-aldosterone system responds to low blood pressure.
- **Digestion:** carbohydrate digestion starts in the mouth (amylase), protein digestion in the stomach (pepsin), fat digestion mainly in the small intestine (lipase with bile). Secretin and CCK coordinate pancreatic and gallbladder secretion.
- **Immune system:** innate (barriers, neutrophils, macrophages, complement) versus adaptive (B cells and antibodies, T cells). MHC I to CD8+ cells, MHC II to CD4+ cells.
- **Muscle:** in skeletal muscle, Ca2+ released from the sarcoplasmic reticulum binds troponin, moving tropomyosin off myosin-binding sites on actin; ATP is needed to detach myosin.

:::ornek Example 10 — Integrated physiology
A patient has a tumor that secretes aldosterone autonomously. Which set of findings is expected?
A) Hypotension, hyperkalemia, high renin
B) Hypertension, hypokalemia, low renin
C) Hypotension, hypokalemia, high renin
D) Hypertension, hyperkalemia, low renin
E) Normal blood pressure, normal potassium, high renin
---
**Answer: B.** Excess aldosterone increases Na+ reabsorption (water follows, raising blood volume and pressure) and increases K+ secretion, lowering plasma K+. The high blood pressure suppresses renin release by negative feedback. This primary hyperaldosteronism pattern is a favorite way to test feedback logic.
:::

:::dikkat Common trap
Students often reverse the direction of feedback. In primary disease of a gland, the gland's own hormone is high and the upstream tropic hormone is low. In secondary disease (problem upstream), both the tropic hormone and the target hormone change in the same direction.
:::

## 8. Summary Table

| Area | What the MCAT tests most | Key rule |
|---|---|---|
| Amino acids | Charge, pI, structure | pH below pKa: protonated |
| Enzymes | Inhibition types, kinetics | Competitive: Km up, Vmax same |
| Metabolism | Regulation, location | Insulin builds, glucagon mobilizes |
| Bioenergetics | ETC inhibitors, uncouplers | Uncoupler: more O2, less ATP |
| Molecular biology | Strand orientation, mutations | mRNA = coding strand with U |
| Genetics | Ratios, pedigrees, HWE | Carriers = 2pq |
| Cell biology | Transport, cycle, organelles | Secondary active uses gradients |
| Organ systems | Feedback and cause-effect | Primary disease: upstream hormone low |

:::akilda Key takeaways
- Enzymes change rate, never ΔG or Keq.
- Read Lineweaver-Burk intercepts as reciprocals.
- Regulation questions are about the committed step and the hormonal state.
- Orientation (5' to 3') solves most sequence questions.
- Organ-system questions are prediction questions: follow the chain of cause and effect.
:::

## 9. Question Types and Strategies

1. **Experimental passage questions.** Identify the independent and dependent variables, the controls and the main result before reading the questions. Many answers are in the figure.
2. **Prediction questions** ("If the experiment were repeated with an inhibitor of X, which result is expected?"). Trace the pathway step by step and look for the answer that changes only what the manipulation touches.
3. **Calculation questions** (kinetics, Hardy-Weinberg, probabilities). Write the equation, plug in carefully, and check units and reciprocals. Rough estimation is usually enough to separate the options.
4. **Discrete knowledge questions.** These test core facts such as pKa values, stop codons or hormone receptors. Make flash cards for them.
5. **Data interpretation and statistics.** Error bars that overlap, p-values and the difference between correlation and causation appear in this section too.
6. **Roman numeral and "which is NOT" questions.** Evaluate each statement separately and eliminate.

The app uses five answer options for practice, while the real MCAT uses four. Treat the extra option as one more distractor to eliminate.

:::dayanak Sources and references
- AAMC, What's on the MCAT Exam? (content outline for the Biological and Biochemical Foundations of Living Systems section)
- AAMC, The Official Guide to the MCAT Exam (format, timing and score scale)
- Standard university textbooks of introductory biology and biochemistry (e.g., Lehninger Principles of Biochemistry; Campbell Biology)
- All questions and examples are original and written for practice; they are not taken from AAMC materials.
:::
