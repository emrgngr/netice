:::bilgi What you will learn
- How Physical Chemistry is tested in JEE Main, JEE Advanced and NEET-UG, and which chapters carry the most marks
- Mole concept, concentration terms, limiting reagent and empirical formula problems
- Bohr model, spectral lines, de Broglie wavelength, quantum numbers and electronic configuration
- VSEPR shapes, hybridisation, dipole moment and molecular orbital theory
- First law, enthalpy, Hess's law, entropy and Gibbs energy
- Chemical and ionic equilibrium: Kp and Kc, Le Chatelier, pH, buffers and Ksp
- Redox reactions, electrode potentials, Nernst equation and Faraday's laws
- Rate laws, half-life, the Arrhenius equation and colligative properties of solutions
:::

## 1. Physical Chemistry in JEE and NEET

Physical Chemistry is the most numerical third of the Chemistry paper. In the current NTA syllabus for JEE Main the physical units are: Some Basic Concepts in Chemistry, Atomic Structure, Chemical Bonding and Molecular Structure, Chemical Thermodynamics, Solutions, Equilibrium, Redox Reactions and Electrochemistry, and Chemical Kinetics. The NEET-UG syllabus released by the National Medical Commission lists the same physical units, because both are built on the NCERT textbooks for Classes XI and XII. Several older chapters (states of matter, surface chemistry) were removed from the JEE Main and NEET syllabi a few years ago, so concentrate on the units listed here, but check the current information bulletin every year.

In JEE Main each subject has 25 questions: 20 multiple-choice questions and 5 questions whose answer is a numerical value. Physical Chemistry supplies a large share of those numerical-value questions, so you must be able to finish a calculation without options to guide you. NEET-UG has 45 compulsory Chemistry questions, each with four options, and rewards speed and accuracy with formulas: +4 for a correct answer and −1 for a wrong one. JEE Advanced, conducted by one of the IITs, changes its format every year and often mixes several concepts in a single question (for example, thermodynamics with electrochemistry). Always check the official brochure for marking details.

In this app every question has five options. Treat them as you would treat the real paper: solve first, then match your answer with the options.

Exam tip: Physical Chemistry rewards unit discipline. Write units at every step; most wrong answers in this unit are joules mixed with kilojoules or millilitres mixed with litres.

## 2. Some basic concepts: the mole

### The mole and molar mass

One mole is the amount of substance containing 6.022 × 10^23 elementary entities (the Avogadro constant N_A). The molar mass M is the mass of one mole in grams, numerically equal to the relative molecular mass. Three conversions solve almost every problem:

- n = m/M (mass to moles)
- n = N/N_A (number of particles to moles)
- n = V/22.7 L for an ideal gas at STP (0 °C and 1 bar); older books use 22.4 L at 1 atm, so follow the value given in the question

### Concentration terms

| Term | Definition | Depends on temperature? |
|---|---|---|
| Molarity (M) | mol of solute per litre of solution | Yes |
| Molality (m) | mol of solute per kg of solvent | No |
| Mole fraction (x) | mol of component ÷ total mol | No |
| Mass percent | mass of solute ÷ mass of solution × 100 | No |

### Limiting reagent

Convert every reactant to moles and divide each by its coefficient in the balanced equation. The smallest quotient identifies the limiting reagent; the product is calculated from it alone.

:::ornek Example 1 — Limiting reagent
10 g of CaCO3 (M = 100) is treated with 0.15 mol of HCl. CaCO3 + 2HCl → CaCl2 + H2O + CO2. How many moles of CO2 are formed?
A) 0.10 mol
B) 0.075 mol
C) 0.15 mol
D) 0.05 mol
E) 0.30 mol
---
n(CaCO3) = 10/100 = 0.10 mol; n(HCl) = 0.15 mol. Divide by coefficients: CaCO3 0.10/1 = 0.10, HCl 0.15/2 = 0.075. HCl is the limiting reagent. CO2 formed = 0.15/2 = 0.075 mol. Choice A assumes CaCO3 is limiting, and C ignores the 1 : 2 ratio. **Answer: B.**
:::

### Empirical and molecular formula

Divide each mass percentage by the atomic mass, then by the smallest quotient, and round to simple whole numbers (multiply by 2 or 3 if you obtain .5 or .33). The molecular formula is n × empirical formula, where n = molar mass ÷ empirical formula mass.

:::ornek Example 2 — Molality from mass percent
A solution of urea (M = 60) in water is 6% by mass. What is its molality?
A) 1.06 mol kg^-1
B) 1.00 mol kg^-1
C) 0.94 mol kg^-1
D) 0.10 mol kg^-1
E) 6.0 mol kg^-1
---
Take 100 g of solution: 6 g urea and 94 g water. Moles of urea = 6/60 = 0.1 mol. Molality = 0.1/0.094 kg = 1.06 mol kg^-1. Choice B divides by 100 g of solution instead of 94 g of solvent; this is the classic trap that separates molality from molarity. **Answer: A.**
:::

Exam tip: Assume a convenient basis (100 g of compound or solution, 1 L of solution) whenever the question gives only percentages or ratios.

## 3. Atomic structure

### Bohr model for one-electron species

For H, He+, Li2+ and other hydrogen-like species:

- Energy: E_n = −13.6 × Z^2/n^2 eV per atom
- Radius: r_n = 0.529 × n^2/Z Å
- Velocity: v_n = 2.18 × 10^6 × Z/n m s^-1

The ionisation energy of He+ is therefore 4 × 13.6 = 54.4 eV. Energy levels get closer together as n increases.

### Spectral lines

The Rydberg equation gives the wave number: 1/λ = R × Z^2 × (1/n1^2 − 1/n2^2), with R = 1.097 × 10^7 m^-1. Lyman lines end at n1 = 1 (ultraviolet), Balmer at n1 = 2 (visible), Paschen at n1 = 3, Brackett at 4 and Pfund at 5 (infrared). When electrons fall from level n to the ground state, the maximum number of different lines is n(n − 1)/2.

### Dual nature and uncertainty

The de Broglie wavelength is λ = h/mv = h/p. For an electron accelerated through V volts, λ = 12.27/√V Å. Heisenberg's uncertainty principle states Δx × Δp ≥ h/4π. The photoelectric equation hν = hν0 + ½mv^2 links light energy with the work function.

### Quantum numbers and configuration

- n (principal): 1, 2, 3, … ; shell size and energy
- l (azimuthal): 0 to n − 1; s, p, d, f subshells
- m_l (magnetic): −l to +l; orientation, 2l + 1 orbitals
- m_s (spin): +½ or −½

Number of radial nodes = n − l − 1; angular nodes = l. Electrons fill orbitals in order of increasing (n + l) (Aufbau), no two electrons share all four quantum numbers (Pauli), and degenerate orbitals are singly occupied first with parallel spins (Hund). Cr ([Ar] 3d5 4s1) and Cu ([Ar] 3d10 4s1) are the exceptions examiners love.

:::ornek Example 3 — Number of spectral lines
Electrons in a sample of hydrogen atoms are excited to n = 5. What is the maximum number of spectral lines that can be emitted as they return to the ground state?
A) 4
B) 5
C) 10
D) 15
E) 20
---
Maximum lines = n(n − 1)/2 = 5 × 4/2 = 10. Choice A counts only the transitions that end directly at n = 1. If the question asked for a single atom, the maximum would be 4 (5 → 4 → 3 → 2 → 1). **Answer: C.**
:::

:::ornek Example 4 — Nodes
How many radial nodes and angular nodes does a 3p orbital have?
A) 1 radial, 1 angular
B) 2 radial, 0 angular
C) 0 radial, 2 angular
D) 1 radial, 2 angular
E) 2 radial, 1 angular
---
For 3p, n = 3 and l = 1. Radial nodes = n − l − 1 = 1; angular nodes = l = 1; total nodes = n − 1 = 2. **Answer: A.**
:::

:::dikkat Common trap: orbitals versus electrons
A shell holds n^2 orbitals but 2n^2 electrons; a subshell holds 2l + 1 orbitals but 2(2l + 1) electrons. Questions ask both ways in the same paper. Underline the word "orbitals" or "electrons" before you answer.
:::

## 4. Chemical bonding and molecular structure

### VSEPR and hybridisation

Count the steric number (bond pairs + lone pairs on the central atom). Double and triple bonds count as one bond pair for shape.

| Steric number | Hybridisation | Examples and shapes |
|---|---|---|
| 2 | sp | BeCl2, CO2 (linear) |
| 3 | sp2 | BF3 (trigonal planar); SO2 (bent, 1 lone pair) |
| 4 | sp3 | CH4 (tetrahedral), NH3 (pyramidal), H2O (bent) |
| 5 | sp3d | PCl5 (trigonal bipyramidal), SF4 (see-saw), ClF3 (T-shaped), XeF2 (linear) |
| 6 | sp3d2 | SF6 (octahedral), BrF5 (square pyramidal), XeF4 (square planar) |

Repulsion order: lone pair–lone pair > lone pair–bond pair > bond pair–bond pair. This explains why the H–O–H angle (104.5°) is smaller than the H–N–H angle (107°), which is smaller than the tetrahedral 109.5°.

### Dipole moment

A molecule is polar only if bond dipoles do not cancel. CO2, BF3, CH4, CCl4, PCl5 and SF6 are non-polar. NH3 has a larger dipole moment than NF3 because in NH3 the lone-pair moment adds to the bond moments, while in NF3 it opposes them.

### Molecular orbital theory

Bond order = (number of bonding electrons − number of antibonding electrons)/2. For molecules up to N2, the π2p orbitals lie below σ2p (s–p mixing); from O2 onward σ2p lies lower. Unpaired electrons in the MO diagram mean paramagnetism: B2 and O2 are paramagnetic, N2 and F2 are diamagnetic.

| Species | Bond order | Magnetic nature |
|---|---|---|
| N2 | 3 | Diamagnetic |
| O2+ | 2.5 | Paramagnetic |
| O2 | 2 | Paramagnetic |
| O2− | 1.5 | Paramagnetic |
| O2^2− | 1 | Diamagnetic |

:::ornek Example 5 — Shapes (I-II-III type)
Which of the following statements are correct? I. ClF3 is T-shaped. II. XeF2 is linear. III. NH4+ is square planar.
A) I only
B) II only
C) I and II only
D) II and III only
E) I, II and III
---
ClF3: 3 bond pairs + 2 lone pairs, sp3d, lone pairs equatorial, so T-shaped. XeF2: 2 bond pairs + 3 lone pairs, sp3d, lone pairs equatorial, so linear. NH4+: 4 bond pairs, sp3, tetrahedral, not square planar. **Answer: C.**
:::

Exam tip: For any AXnEm molecule, write the steric number first, then remove lone pairs from the geometry; in trigonal bipyramidal geometry lone pairs always go to equatorial positions.

## 5. Chemical thermodynamics

### First law

ΔU = q + w. NCERT follows the IUPAC convention: heat absorbed by the system and work done on the system are positive. For expansion against a constant external pressure w = −p_ext ΔV; for reversible isothermal expansion of an ideal gas w = −2.303 nRT log(V2/V1). For an ideal gas at constant temperature ΔU = 0, so q = −w.

Enthalpy: H = U + pV, and for reactions involving gases ΔH = ΔU + Δn_g RT. At constant volume q_v = ΔU; at constant pressure q_p = ΔH.

### Hess's law and enthalpy terms

Enthalpy is a state function, so equations can be added, reversed (change the sign) or multiplied (multiply ΔH). Useful definitions: standard enthalpy of formation (ΔfH° of elements in their standard states is zero), combustion, atomisation, bond dissociation, neutralisation (about −57.1 kJ mol^-1 for strong acid with strong base) and lattice enthalpy (Born–Haber cycle). From bond enthalpies: ΔrH = Σ bond enthalpies of reactants − Σ bond enthalpies of products.

### Entropy and Gibbs energy

Entropy measures dispersal of energy; ΔS_total > 0 for a spontaneous process. ΔG = ΔH − TΔS at constant T and p.

| ΔH | ΔS | Spontaneous when |
|---|---|---|
| − | + | at all temperatures |
| + | − | never |
| − | − | low temperature (T < ΔH/ΔS) |
| + | + | high temperature (T > ΔH/ΔS) |

The bridge to equilibrium and cells: ΔG° = −2.303 RT log K = −nFE°cell.

:::ornek Example 6 — Bond enthalpy calculation
Using bond enthalpies H–H = 436, Cl–Cl = 242 and H–Cl = 431 kJ mol^-1, calculate ΔrH for H2(g) + Cl2(g) → 2HCl(g).
A) −184 kJ
B) +184 kJ
C) −247 kJ
D) −431 kJ
E) +247 kJ
---
Bonds broken: 436 + 242 = 678 kJ. Bonds formed: 2 × 431 = 862 kJ. ΔrH = 678 − 862 = −184 kJ. Choice C uses only one H–Cl bond, and B reverses the subtraction. **Answer: A.**
:::

:::ornek Example 7 — Work against constant pressure
A gas expands from 2.0 L to 6.0 L against a constant external pressure of 1.0 bar. What is the work done on the gas? (1 L bar = 100 J)
A) +400 J
B) −4.0 J
C) −800 J
D) −400 J
E) −40 J
---
w = −p_ext ΔV = −1.0 bar × 4.0 L = −4.0 L bar = −400 J. The negative sign means the system does work. Choice B forgets to convert L bar into joules; choice A uses the wrong sign convention. **Answer: D.**
:::

:::dikkat Common trap: sign conventions and units
NCERT uses w = −p_ext ΔV (work done on the system is positive). Some older reference books use the opposite sign. Also, ΔH is usually given in kJ and ΔS in J K^-1; convert before computing T = ΔH/ΔS or ΔG = ΔH − TΔS.
:::

## 6. Equilibrium

### Chemical equilibrium

For aA + bB ⇌ cC + dD, Kc = [C]^c[D]^d/([A]^a[B]^b). Pure solids and liquids are omitted. Kp = Kc(RT)^Δn_g. Reversing a reaction inverts K; multiplying the equation by n raises K to the power n; adding reactions multiplies their K values. Comparing the reaction quotient Q with K predicts the direction: Q < K, forward; Q > K, backward.

Le Chatelier's principle: adding a reactant, removing a product, or increasing pressure for a reaction with fewer gas moles on the product side all shift equilibrium forward. Only temperature changes the value of K: for an exothermic reaction K decreases on heating. A catalyst only helps the system reach equilibrium faster. An inert gas added at constant volume has no effect; added at constant pressure it acts like a decrease in pressure.

### Ionic equilibrium

- Kw = [H+][OH−] = 1.0 × 10^-14 at 298 K; pH + pOH = 14
- Weak acid: α = √(Ka/C) and [H+] = √(Ka C) (valid when α is small)
- Acidic buffer: pH = pKa + log([salt]/[acid]); basic buffer: pOH = pKb + log([salt]/[base])
- Salt of weak acid and strong base: pH = 7 + ½(pKa + log C)
- Solubility product: for AxBy, Ksp = x^x y^y s^(x+y); AB: s^2, AB2: 4s^3, A3B: 27s^4
- Precipitation occurs when the ionic product exceeds Ksp; a common ion lowers solubility

:::ornek Example 8 — Equilibrium constant from moles
2.0 mol of HI is heated in a 1.0 L flask. At equilibrium 0.5 mol of H2 is present for 2HI(g) ⇌ H2(g) + I2(g). What is Kc?
A) 0.0625
B) 0.25
C) 0.5
D) 0.125
E) 4.0
---
Make an ICE table. Initially HI = 2.0, H2 = I2 = 0. At equilibrium H2 = I2 = 0.5 mol, so 2 × 0.5 = 1.0 mol of HI has reacted and 1.0 mol remains. Kc = [H2][I2]/[HI]^2 = (0.5 × 0.5)/(1.0)^2 = 0.25. Choice E is the constant for the reverse reaction (1/0.25), and A squares the answer by mistake. Because Δn_g = 0, Kp has the same value. **Answer: B.**
:::

:::ornek Example 9 — pH of a salt solution
What is the pH of 0.1 M sodium acetate (pKa of CH3COOH = 4.74) at 298 K?
A) 7.00
B) 8.87
C) 9.26
D) 5.13
E) 11.87
---
For the salt of a weak acid and a strong base, pH = 7 + ½(pKa + log C) = 7 + ½(4.74 − 1) = 7 + 1.87 = 8.87. The solution is basic because acetate hydrolyses. Choice C is the pKb of acetate (14 − 4.74), not a pH, and D is the pOH of the solution. **Answer: B.**
:::

Exam tip: In Ksp questions, write the dissolution equation and the stoichiometric factors (2s, 3s) before substituting; nearly all wrong answers forget these factors.

## 7. Redox reactions and electrochemistry

### Redox basics

Oxidation is loss of electrons or an increase in oxidation number; reduction is gain of electrons or a decrease in oxidation number. Balance redox equations by the ion-electron (half-reaction) method or the oxidation-number method. In disproportionation the same element is both oxidised and reduced (for example 2H2O2 → 2H2O + O2, where O goes from −1 to −2 and 0).

### Galvanic cells and the Nernst equation

E°cell = E°cathode − E°anode (both as standard reduction potentials). The species with the higher reduction potential is reduced. For aA + ne− → products, the Nernst equation at 298 K reads E = E° − (0.059/n) log Q. At equilibrium E = 0, so log K = nE°/0.059.

### Electrolysis and conductance

Faraday's first law: m = Z × I × t = (M/nF) × I × t. Faraday's second law: for the same charge, masses deposited are proportional to equivalent masses (M/n). F = 96500 C mol^-1 of electrons.

Conductivity κ decreases on dilution, but molar conductivity Λm = κ × 1000/M (in S cm^2 mol^-1 when κ is in S cm^-1 and M in mol L^-1) increases. For strong electrolytes Λm = Λ°m − A√C (Debye–Hückel–Onsager). For weak electrolytes use Kohlrausch's law of independent migration: Λ°m(CH3COOH) = Λ°m(CH3COONa) + Λ°m(HCl) − Λ°m(NaCl), and the degree of dissociation α = Λm/Λ°m.

:::ornek Example 10 — Charge needed
How many coulombs are required to reduce 1 mol of MnO4− to Mn2+ in acidic medium?
A) 96500 C
B) 193000 C
C) 289500 C
D) 482500 C
E) 675500 C
---
In MnO4− manganese is +7; in Mn2+ it is +2, so 5 electrons are gained per ion. Charge = 5 × 96500 = 482500 C. **Answer: D.**
:::

:::dikkat Common trap: E° is intensive
Never multiply E° by the coefficients of a balanced equation. ΔG° is extensive and does scale with n; E° does not. When you add two half-reactions to get a third half-reaction, combine ΔG° values (−nFE°) first and then divide by the new n.
:::

## 8. Chemical kinetics

Rate = k[A]^x[B]^y, where the orders x and y are experimental. Molecularity applies only to elementary steps and is always a whole number; order can be zero or fractional. The slowest step of a mechanism decides the rate law.

| Order | Integrated law | Half-life | Unit of k |
|---|---|---|---|
| 0 | [A] = [A]0 − kt | [A]0/2k | mol L^-1 s^-1 |
| 1 | k = (2.303/t) log([A]0/[A]) | 0.693/k | s^-1 |
| 2 (equal conc.) | 1/[A] − 1/[A]0 = kt | 1/(k[A]0) | L mol^-1 s^-1 |

For a first-order reaction the times for 50%, 75% and 87.5% completion are in the ratio 1 : 2 : 3, and t99.9% ≈ 10 × t1/2. Radioactive decay is first order.

Arrhenius equation: k = A e^(−Ea/RT), or log(k2/k1) = (Ea/2.303R) × (T2 − T1)/(T1T2). A plot of ln k against 1/T is a straight line with slope −Ea/R. A catalyst provides an alternative path with lower Ea; it does not alter ΔH, ΔG or K.

:::ornek Example 11 — Finding order from data
For A → products, doubling [A] increases the initial rate eightfold. What is the order of the reaction with respect to A?
A) 1
B) 2
C) 3
D) 4
E) 8
---
Rate ∝ [A]^x, so 2^x = 8 and x = 3. Choice E confuses the rate ratio with the order. **Answer: C.**
:::

Exam tip: If a question gives a fraction remaining that is a power of ½ (½, ¼, ⅛), count half-lives instead of using logarithms.

## 9. Solutions and colligative properties

Henry's law: the partial pressure of a gas above a solution is proportional to its mole fraction in the solution (p = K_H x). Raoult's law for a volatile mixture: p_total = x_A p°A + x_B p°B. Ideal solutions have ΔmixH = 0 and ΔmixV = 0. Positive deviation (ethanol + water, acetone + carbon disulphide) gives a minimum-boiling azeotrope; negative deviation (chloroform + acetone, nitric acid + water) gives a maximum-boiling azeotrope.

Colligative properties depend only on the number of solute particles:

- Relative lowering of vapour pressure: (p° − p)/p° = x_solute
- Elevation of boiling point: ΔTb = i Kb m
- Depression of freezing point: ΔTf = i Kf m (Kf of water = 1.86 K kg mol^-1)
- Osmotic pressure: π = iCRT; solutions with equal π are isotonic. Red blood cells shrink in a hypertonic solution and swell in a hypotonic one

The van't Hoff factor i = observed colligative property ÷ calculated value. For dissociation into n ions with degree α, i = 1 + (n − 1)α; for association of n molecules, i = 1 − α(1 − 1/n).

:::ornek Example 12 — Freezing point with dissociation
What is the freezing point of a 0.1 m aqueous solution of NaCl, assuming complete dissociation (Kf = 1.86 K kg mol^-1)?
A) −0.186 °C
B) −0.372 °C
C) −0.558 °C
D) −1.86 °C
E) +0.372 °C
---
i = 2 for NaCl. ΔTf = 2 × 1.86 × 0.1 = 0.372 K, so the freezing point is −0.372 °C. Choice A ignores dissociation, and E adds the depression instead of subtracting it. **Answer: B.**
:::

## 10. Summary table

| Topic | Key relation | Typical trap |
|---|---|---|
| Mole concept | n = m/M; molality = mol/kg solvent | Using mass of solution |
| Bohr model | E = −13.6 Z^2/n^2 eV; r ∝ n^2/Z | Forgetting Z |
| Spectra | 1/λ = R Z^2 (1/n1^2 − 1/n2^2) | Wrong series |
| Bonding | Bond order = (Nb − Na)/2 | Lone pairs ignored in shape |
| Thermodynamics | ΔH = ΔU + Δn_g RT; ΔG = ΔH − TΔS | kJ versus J |
| Equilibrium | Kp = Kc(RT)^Δn_g; Ksp = 4s^3 (AB2) | Missing factors 2s, 3s |
| Electrochemistry | E = E° − (0.059/n) log Q; m = MIt/nF | Multiplying E° |
| Kinetics | t1/2 = 0.693/k; Arrhenius | Order from coefficients |
| Solutions | ΔTf = i Kf m; π = iCRT | Forgetting i |

:::akilda Key takeaways
- Convert to moles first; divide by coefficients to find the limiting reagent.
- Hydrogen-like species: energy ∝ Z^2/n^2, radius ∝ n^2/Z.
- Shapes come from steric number minus lone pairs; symmetric molecules have zero dipole moment.
- ΔG° = −2.303RT log K = −nFE° connects three chapters in one line.
- Only temperature changes K; a catalyst changes the rate, never the position of equilibrium.
- First-order half-life is independent of concentration; use half-life counting for ½, ¼, ⅛.
- Colligative properties count particles, so always ask "What is i?"
:::

## 11. Question types and strategies

**Direct numerical (NEET and JEE Main MCQ).** Identify the formula, substitute with consistent units, and estimate before calculating: many options differ by a factor of 2, 2.303 or 10, which reveals exactly which step went wrong.

**Numerical-value questions (JEE Main Section B).** There are no options to check against, so keep two or three significant figures until the end and round only as instructed. Typical sources: molarity and molality, ΔH − ΔU, pH, Nernst emf, mass deposited, half-life, ΔTf.

**Statement and I-II-III questions.** Test each statement independently. In bonding, shapes and magnetic nature are the usual statements; in equilibrium, the effect of catalysts, inert gases and temperature.

**Assertion–reason style (NEET, JEE Main).** Decide whether each statement is true, then whether the reason truly explains the assertion. A true reason can still be an incorrect explanation.

**Graph and data interpretation.** Know the shapes: ln k versus 1/T is linear with negative slope; [A] versus t is linear for zero order; log[A] versus t is linear for first order; Λm versus √C is linear for strong electrolytes only.

**Multi-concept questions (JEE Advanced).** Break the problem into stages: for example, compute E°cell, then ΔG°, then K. Write each intermediate result clearly so that a mistake in one step does not hide.

Exam tip: Revise NCERT in-text examples and end-of-chapter exercises in Physical Chemistry; NTA and NMC papers stay very close to the concepts and data in those books.

:::dayanak Sources and references
- National Testing Agency (NTA), JEE (Main) information bulletin and syllabus for Chemistry (Physical, Inorganic and Organic sections), consulted for the current units and paper structure.
- National Medical Commission (NMC), NEET-UG syllabus, and NTA NEET-UG information bulletin, consulted for the Chemistry units and marking scheme.
- JEE Advanced information brochure and syllabus published by the organising IIT.
- NCERT, Chemistry Part I and Part II textbooks for Class XI and Class XII (terminology, sign conventions and standard data).
- All examples and questions are original and written for this app; no official or previous-year questions are reproduced. Check the latest official bulletins for format changes.
:::
