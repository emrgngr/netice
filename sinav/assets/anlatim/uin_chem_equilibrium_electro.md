:::bilgi What you will learn
- How thermodynamics, equilibrium, electrochemistry and kinetics are tested together in JEE Main, JEE Advanced and NEET-UG
- The first law, work in reversible and irreversible processes, enthalpy, Hess's law and bond enthalpies
- Entropy, Gibbs energy, the spontaneity table and the link ΔG° = −RT ln K = −nFE°
- Kc, Kp, reaction quotient, Le Chatelier's principle and the effect of inert gases
- Ionic equilibrium: pH of strong and weak acids and bases, salt hydrolysis, buffers, solubility product and the common ion effect
- Electrode potentials, the Nernst equation, concentration cells, conductance, Kohlrausch's law, Faraday's laws and corrosion
- Rate laws, integrated rate equations, half-lives, pseudo-first-order reactions, the Arrhenius equation and catalysis
:::

## 1. Four chapters, one idea

The NTA syllabus for JEE (Main) lists Chemical Thermodynamics, Equilibrium, Redox Reactions and Electrochemistry, and Chemical Kinetics as separate units, and the NEET-UG syllabus of the National Medical Commission contains the same chapters. In NCERT the first two are in Class XI and the last two in Class XII. They belong together because they answer two complementary questions about a reaction: thermodynamics and equilibrium tell you whether and how far it goes; kinetics tells you how fast. Electrochemistry is the bridge, because the cell potential measures the same driving force as ΔG.

The single most useful line in the whole of physical chemistry is:

ΔG° = −RT ln K = −2.303RT log K = −nFE°cell

At 298 K, 2.303RT ≈ 5.71 kJ mol^-1 and 2.303RT/F ≈ 0.059 V. With these two numbers you can move between ΔG°, K and E° mentally. JEE Advanced regularly builds questions that start in one chapter and end in another, for example from E° to K to the solubility product.

This group is the most numerical part of the paper and supplies many numerical-value (integer or decimal) questions in JEE Main. NEET asks shorter, formula-based items with four options, often with "given log 2 = 0.30" data that hints at the intended calculation.

Exam tip: When a question gives log values (log 2, log 3, log 1.8), the examiner is telling you exactly which logarithm appears in the correct route; use the hint to check your method.

## 2. First law of thermodynamics and enthalpy

### System, surroundings and state functions

A system exchanges energy (open, closed) or nothing at all (isolated) with its surroundings. Properties such as U, H, S, G, p, V and T are state functions: their change depends only on the initial and final states. Heat q and work w are path functions. Extensive properties (mass, volume, U, H, heat capacity) depend on the amount of matter; intensive properties (temperature, pressure, density, molar quantities, emf) do not.

### Work and the first law

The first law states ΔU = q + w. In the IUPAC convention used by NCERT, heat absorbed by the system and work done on the system are positive.

- Irreversible expansion against constant external pressure: w = −p_ext ΔV
- Reversible isothermal expansion of an ideal gas: w = −2.303 nRT log(V2/V1) = −2.303 nRT log(p1/p2)
- Free expansion (p_ext = 0): w = 0
- For an isothermal process of an ideal gas: ΔU = 0, so q = −w

Reversible expansion yields the maximum work, because the external pressure is kept infinitesimally lower than the gas pressure at every stage. Useful conversions: 1 L bar = 100 J and 1 L atm = 101.3 J.

### Enthalpy

H = U + pV. At constant pressure ΔH = q_p, and at constant volume ΔU = q_v. For reactions involving gases, ΔH = ΔU + Δn_g RT, where Δn_g counts only gaseous moles. Heat capacities: C_p − C_v = R for one mole of an ideal gas.

:::ornek Example 1 — Reversible isothermal work
Two moles of an ideal gas expand reversibly and isothermally at 300 K from 1.0 L to 10.0 L. What is the work done on the gas (R = 8.314 J K^-1 mol^-1)?
A) −11.5 kJ
B) +11.5 kJ
C) −5.0 kJ
D) −0.9 kJ
E) −26.5 kJ
---
w = −2.303 nRT log(V2/V1) = −2.303 × 2 × 8.314 × 300 × log 10 = −11488 J ≈ −11.5 kJ. The sign is negative because the gas does work on the surroundings. −26.5 kJ uses ln 10 without removing 2.303 (double counting), −5.0 kJ uses only n = 1 and an approximate log, and −0.9 kJ treats it as irreversible against 1 bar (−p ΔV). **Answer: A.**
:::

### Hess's law and standard enthalpies

Because H is a state function, enthalpy changes of steps add up to the overall change. Three routes are used:

- ΔrH° = Σ ΔfH°(products) − Σ ΔfH°(reactants); ΔfH° of elements in their standard states is zero.
- ΔrH° = Σ ΔcH°(reactants) − Σ ΔcH°(products).
- ΔrH° = Σ bond enthalpies of bonds broken − Σ bond enthalpies of bonds formed (valid only when all species are gaseous).

Other named enthalpies: enthalpy of atomisation, of sublimation (= fusion + vaporisation), of neutralisation (−57.1 kJ mol^-1 for a strong acid with a strong base; less negative when a weak acid or base is involved, because part of the energy goes into ionisation), of solution and lattice enthalpy.

:::ornek Example 2 — Enthalpy from formation data
Given ΔfH° (kJ mol^-1): CH4(g) −74.8, CO2(g) −393.5, H2O(l) −285.8. What is ΔcH° of methane?
A) −604.5 kJ mol^-1
B) −754.1 kJ mol^-1
C) −890.3 kJ mol^-1
D) +890.3 kJ mol^-1
E) −1040.0 kJ mol^-1
---
CH4 + 2O2 → CO2 + 2H2O(l). ΔH = [−393.5 + 2(−285.8)] − [−74.8 + 0] = −965.1 + 74.8 = −890.3 kJ mol^-1. Choice A uses only one water molecule (−679.3 + 74.8), and E forgets that methane's own formation enthalpy is subtracted. Oxygen, an element in its standard state, contributes zero. **Answer: C.**
:::

:::dikkat Common trap: sign conventions in work
NCERT and the current NTA papers use w = −p_ext ΔV (work done on the system is positive). Some older books use the opposite sign. If an expansion gives you positive work, you are using the old convention; correct it before choosing an option.
:::

Exam tip: Before any Hess's-law calculation, write the target equation and check the physical state of water; liquid versus gaseous water changes ΔH by 44 kJ per mole.

## 3. Entropy, Gibbs energy and spontaneity

### Entropy

Entropy measures the dispersal of energy and matter. ΔS = q_rev/T. For a phase change at its equilibrium temperature, ΔS = ΔH_transition/T. Entropy increases on melting, vaporisation and dissolution of solids, and when a reaction produces more gaseous moles. The second law states that the total entropy of an isolated system increases in a spontaneous process; the third law states that the entropy of a perfectly crystalline substance is zero at 0 K.

### Gibbs energy

At constant temperature and pressure, ΔG = ΔH − TΔS, and a process is spontaneous when ΔG < 0.

| ΔH | ΔS | Spontaneity |
|---|---|---|
| − | + | Spontaneous at all temperatures |
| + | − | Non-spontaneous at all temperatures |
| − | − | Spontaneous below T = ΔH/ΔS |
| + | + | Spontaneous above T = ΔH/ΔS |

ΔG also equals the maximum non-expansion (useful) work the system can do. Under non-standard conditions ΔG = ΔG° + RT ln Q; at equilibrium ΔG = 0 and Q = K, giving ΔG° = −RT ln K.

:::ornek Example 3 — Reading the spontaneity table (assertion–reason)
Assertion (A): Water freezes spontaneously at −10 °C although the entropy of the system decreases. Reason (R): At −10 °C the term −TΔS is smaller in magnitude than the negative ΔH of freezing, so ΔG is negative.
A) Both A and R are true, and R is the correct explanation of A
B) Both A and R are true, but R is not the correct explanation of A
C) A is true but R is false
D) A is false but R is true
E) Both A and R are false
---
Freezing has ΔH < 0 and ΔS < 0, so it is spontaneous only below 273 K. At 263 K, |TΔS| < |ΔH| and ΔG < 0: A is true, R is true, and R is exactly the reason, because the entropy increase of the surroundings (from the heat released) outweighs the decrease of the system. **Answer: A.**
:::

Exam tip: For crossover temperatures, convert ΔH to joules before dividing by ΔS; the factor-of-1000 slip is built into at least one option in almost every such question.

## 4. Chemical equilibrium

### Equilibrium constants

For aA + bB ⇌ cC + dD, Kc = [C]^c[D]^d/([A]^a[B]^b). For gases Kp = Kc(RT)^Δn_g, with R = 0.0821 L atm K^-1 mol^-1 (or 0.0831 L bar K^-1 mol^-1). Pure solids and pure liquids are omitted from the expression. Rules for manipulating equations:

- Reverse the equation: K' = 1/K
- Multiply coefficients by n: K' = K^n (halving gives √K)
- Add equations: K' = K1 × K2

The reaction quotient Q has the same form with non-equilibrium values. Q < K: net forward reaction; Q > K: net backward reaction; Q = K: equilibrium.

### Le Chatelier's principle

- Adding a reactant or removing a product shifts the equilibrium forward; K is unchanged.
- Increasing pressure (decreasing volume) shifts toward fewer gaseous moles.
- Raising temperature favours the endothermic direction; K increases for endothermic reactions and decreases for exothermic ones.
- A catalyst does not shift the equilibrium.
- Inert gas: at constant volume no effect; at constant pressure the shift is toward more gaseous moles.

### Degree of dissociation

For A ⇌ 2B starting with 1 mol and degree of dissociation α, total moles = 1 + α, and Kp = 4α^2P/(1 − α^2). Vapour-density measurements give α = (D − d)/d for this case, where D is the initial and d the equilibrium vapour density.

:::ornek Example 4 — Kc from equilibrium amounts
1.0 mol H2 and 1.0 mol I2 are heated in a 1.0 L flask. At equilibrium 0.80 mol HI is present. What is Kc for H2 + I2 ⇌ 2HI?
A) 0.64
B) 1.33
C) 4.0
D) 1.78
E) 2.22
---
0.80 mol HI forms from 0.40 mol H2 and 0.40 mol I2, leaving 0.60 mol of each. Kc = 0.80^2/(0.60 × 0.60) = 0.64/0.36 ≈ 1.78. Choice B forgets to square [HI] (0.80/0.60), and choice C puts the amounts that reacted (0.40 mol each) in the denominator instead of the amounts that remain. **Answer: D.**
:::

:::ornek Example 5 — Relation between Kp and Kc
For N2(g) + 3H2(g) ⇌ 2NH3(g), which relation is correct?
A) Kp = Kc
B) Kp = Kc(RT)^2
C) Kp = Kc(RT)
D) Kp = Kc(RT)^-2
E) Kp = Kc/(RT)^4
---
Δn_g = 2 − (1 + 3) = −2, so Kp = Kc(RT)^-2 = Kc/(RT)^2. Choice B has the sign of Δn reversed, and choice E uses the total number of reactant moles. Kp = Kc only when Δn_g = 0. **Answer: D.**
:::

Exam tip: Write Δn_g as "gaseous products minus gaseous reactants" on rough paper every time; reversing it is the most common error in Kp–Kc questions.

## 5. Ionic equilibrium

### Acids, bases and pH

Arrhenius, Brønsted–Lowry and Lewis definitions are all in the syllabus. A Brønsted acid and its conjugate base differ by one proton; the stronger the acid, the weaker its conjugate base. Lewis acids accept electron pairs (BF3, AlCl3, Fe3+), Lewis bases donate them (NH3, H2O, OH−).

Kw = [H+][OH−] = 1.0 × 10^-14 at 298 K; Kw increases with temperature, so neutral water has pH below 7 at higher temperatures. pH + pOH = pKw = 14 at 298 K.

- Strong acid of concentration C: pH = −log C (for C below about 10^-6 M add water's own H+).
- Weak acid: α = √(Ka/C), [H+] = √(Ka C) (Ostwald's dilution law, valid when α is small).
- For a conjugate pair, Ka × Kb = Kw.

### Salt hydrolysis

| Salt type | Example | Nature | pH at 298 K |
|---|---|---|---|
| Strong acid + strong base | NaCl | Neutral | 7 |
| Weak acid + strong base | CH3COONa | Basic | 7 + ½pKa + ½ log C |
| Strong acid + weak base | NH4Cl | Acidic | 7 − ½pKb − ½ log C |
| Weak acid + weak base | CH3COONH4 | Depends on pKa, pKb | 7 + ½pKa − ½pKb |

### Buffers

A buffer resists change in pH on adding small amounts of acid or base. Henderson–Hasselbalch: acidic buffer pH = pKa + log([salt]/[acid]); basic buffer pOH = pKb + log([salt]/[base]). Buffer capacity is greatest when [salt] = [acid], i.e. pH = pKa. Adding a strong acid to an acidic buffer converts an equal amount of salt into acid; recalculate the ratio with the new amounts.

:::ornek Example 6 — pH of a weak acid
What is the pH of 0.10 M formic acid (Ka = 1.8 × 10^-4) at 298 K? (log 4.24 = 0.63)
A) 1.00
B) 2.37
C) 3.74
D) 4.74
E) 2.74
---
[H+] = √(Ka C) = √(1.8 × 10^-5) = 4.24 × 10^-3 M, so pH = 3 − 0.63 = 2.37. Choice A treats formic acid as a strong acid, and choice C is pKa itself. Check: α = 4.24 × 10^-3/0.10 ≈ 4%, small enough for the approximation. **Answer: B.**
:::

### Solubility product

For a sparingly soluble salt AxBy, Ksp = (xs)^x (ys)^y. The ionic product Q decides precipitation: Q > Ksp precipitate forms; Q = Ksp saturated; Q < Ksp no precipitate. A common ion lowers the solubility. In qualitative analysis, group II sulphides are precipitated in acidic medium (low [S2−], only the least soluble sulphides precipitate), while group IV sulphides need ammoniacal medium. Salts of weak acids (such as carbonates or hydroxides) become more soluble in acid.

:::ornek Example 7 — pH at which a hydroxide begins to precipitate
A solution is 0.012 M in Mg2+. Ksp of Mg(OH)2 is 1.2 × 10^-11. Above what pH will Mg(OH)2 start to precipitate at 298 K?
A) 4.5
B) 9.0
C) 5.0
D) 10.5
E) 9.5
---
Precipitation begins when [Mg2+][OH−]^2 = Ksp: [OH−] = √(1.2 × 10^-11/0.012) = √(1.0 × 10^-9) = 3.16 × 10^-5 M. pOH = 4.5, so pH = 9.5. Choice A reports pOH as pH; choice B rounds [OH−] to 10^-5 M and loses the half unit. **Answer: E.**
:::

:::dikkat Common trap: dilution on mixing
When two solutions are mixed, each concentration is diluted by the total volume. Equal volumes halve every concentration before you calculate an ionic product or pH. Ignoring the dilution changes an ionic product by a factor of 4 for a 1:1 salt.
:::

Exam tip: In buffer questions involving added strong acid or base, work in moles rather than concentrations; the volume cancels in the Henderson ratio, and the arithmetic becomes simpler.

## 6. Electrochemistry

### Galvanic cells and electrode potentials

In a galvanic cell oxidation occurs at the anode (negative terminal) and reduction at the cathode (positive terminal). The cell notation writes the anode on the left: Zn | Zn2+ || Cu2+ | Cu. Standard reduction potentials are measured against the standard hydrogen electrode (SHE, E° = 0). E°cell = E°cathode − E°anode. A more negative E° means a stronger reducing agent (Li, K) and a more positive E° a stronger oxidising agent (F2, MnO4− in acid).

E° is an intensive property: it is never multiplied by stoichiometric coefficients. When two half-reactions are added to give a third half-reaction (not a full cell), combine their ΔG° values: n3E°3 = n1E°1 + n2E°2.

### The Nernst equation

For a cell reaction with n electrons, E = E° − (2.303RT/nF) log Q = E° − (0.059/n) log Q at 298 K. Pure solids and liquids are omitted from Q. Important special cases:

- Hydrogen electrode: E = −0.059 pH (p(H2) = 1 bar).
- Concentration cell: E° = 0, E = (0.059/n) log(C_cathode/C_anode).
- At equilibrium E = 0, so log K = nE°/0.059.

:::ornek Example 8 — Nernst equation for a cell
Calculate the emf at 298 K of Zn | Zn2+ (0.10 M) || Ag+ (0.010 M) | Ag, given E°(Zn2+/Zn) = −0.76 V and E°(Ag+/Ag) = +0.80 V.
A) 1.56 V
B) 1.47 V
C) 1.65 V
D) 1.53 V
E) 0.04 V
---
Cell reaction: Zn + 2Ag+ → Zn2+ + 2Ag, n = 2, E° = 0.80 − (−0.76) = 1.56 V. Q = [Zn2+]/[Ag+]^2 = 0.10/(0.010)^2 = 1000, log Q = 3. E = 1.56 − (0.059/2) × 3 = 1.56 − 0.0885 ≈ 1.47 V. Choice C adds the correction, choice A ignores concentrations, and choice D forgets to square [Ag+]. **Answer: B.**
:::

### Conductance

Resistance R = ρ(l/A); conductivity κ = 1/ρ, in S cm^-1; the cell constant G* = l/A = κR. Molar conductivity Λm = κ × 1000/C (S cm^2 mol^-1, with C in mol L^-1). On dilution κ decreases (fewer ions per cm^3) but Λm increases. For strong electrolytes Λm = Λ°m − A√C (Debye–Hückel–Onsager), so Λ°m is found by extrapolating to zero concentration. For weak electrolytes Λm rises steeply at low concentration and Λ°m is obtained from Kohlrausch's law of independent migration of ions: Λ°m = ν+λ°+ + ν−λ°−. Then α = Λm/Λ°m and Ka = Cα^2/(1 − α).

### Electrolysis and Faraday's laws

First law: mass deposited m = ZIt = (M/nF) × It. Second law: for the same charge, masses deposited are proportional to equivalent masses (M/n). One faraday, 96500 C, is the charge of one mole of electrons. The product of electrolysis depends on electrode potentials and overpotentials: aqueous NaCl gives H2 and Cl2; aqueous CuSO4 with inert electrodes gives Cu and O2; with copper electrodes, the anode dissolves (electrorefining).

:::ornek Example 9 — Faraday's second law
The same quantity of electricity deposits 1.08 g of silver from AgNO3 solution in one cell and copper from CuSO4 solution in a second cell connected in series. What mass of copper is deposited (Ag = 108, Cu = 63.5)?
A) 0.635 g
B) 0.3175 g
C) 1.08 g
D) 0.159 g
E) 0.54 g
---
Moles of electrons = moles of Ag = 1.08/108 = 0.010 mol. Cu2+ needs 2 electrons per atom, so moles Cu = 0.0050 and mass = 0.0050 × 63.5 = 0.3175 g. Choice A assumes Cu+ (n = 1), and choice C assumes equal masses. Equal charges give equal equivalents, not equal masses. **Answer: B.**
:::

### Batteries, fuel cells and corrosion

Primary cells (dry cell, mercury cell) cannot be recharged; secondary cells (lead storage battery, nickel–cadmium) can. In the lead storage battery, discharge consumes H2SO4 and produces PbSO4 at both electrodes. The H2–O2 fuel cell converts the energy of combustion directly into electricity. Corrosion of iron is an electrochemical process: at the anode Fe → Fe2+ + 2e−, at the cathode O2 + 4H+ + 4e− → 2H2O; the Fe2+ is oxidised further to hydrated Fe2O3 (rust). Protection: barrier coatings, galvanising (sacrificial zinc) and cathodic protection with Mg or Zn blocks.

:::dikkat Common trap: multiplying E° by coefficients
To balance Zn + 2Ag+ → Zn2+ + 2Ag you multiply the silver half-reaction by 2, but E°(Ag+/Ag) stays +0.80 V. ΔG°, which is extensive, does double; E° does not. Options built on 2 × 0.80 V are deliberate traps.
:::

Exam tip: In every Nernst problem, write the balanced cell reaction first; n and the exponents in Q come only from that balanced equation.

## 7. Chemical kinetics

### Rate, rate law and order

The average rate of a reaction aA → bB is −(1/a)Δ[A]/Δt = (1/b)Δ[B]/Δt. The rate law, rate = k[A]^x[B]^y, is determined experimentally; the order x + y may be zero, fractional or an integer and need not match the coefficients. Molecularity (1, 2 or rarely 3) applies only to elementary steps. For a complex reaction the slowest step (rate-determining step) fixes the rate law.

From initial-rate data, compare two experiments in which only one concentration changes: if doubling [A] multiplies the rate by 2^x, the order in A is x.

### Integrated rate equations

| Order | Integrated form | Half-life | Linear plot |
|---|---|---|---|
| Zero | [A] = [A]0 − kt | [A]0/2k | [A] vs t |
| First | k = (2.303/t) log([A]0/[A]) | 0.693/k | log[A] vs t |

For first-order reactions the half-life is independent of the initial concentration; the fraction remaining after n half-lives is (½)^n. 99.9% completion takes about 10 half-lives. Pseudo-first-order reactions involve a reactant in large excess: acid hydrolysis of esters and inversion of cane sugar are the NCERT examples. For a gas-phase first-order reaction A(g) → B(g) + C(g) followed by total pressure, p_A = 2p0 − p_total.

:::ornek Example 10 — First-order constant from two concentrations
The concentration of a reactant in a first-order reaction falls from 0.80 M to 0.20 M in 20 min. What is the rate constant?
A) 0.030 min^-1
B) 0.0347 min^-1
C) 0.0693 min^-1
D) 0.139 min^-1
E) 0.693 min^-1
---
0.80 → 0.20 M is a fall to one quarter, i.e. two half-lives, so t1/2 = 10 min and k = 0.693/10 = 0.0693 min^-1. Choice B treats 20 min as one half-life, choice A assumes zero order ((0.80 − 0.20)/20), and choice D doubles the correct value. **Answer: C.**
:::

:::ornek Example 11 — Gas-phase first-order reaction followed by pressure
A(g) → B(g) + C(g) is first order. Starting with pure A at 0.40 atm, the total pressure is 0.60 atm after 10 min. What is the half-life of the reaction?
A) 10 min
B) 5 min
C) 20 min
D) 6.9 min
E) 15 min
---
If p atm of A reacts, total pressure = (0.40 − p) + 2p = 0.40 + p = 0.60, so p = 0.20 atm and p_A = 0.20 atm. Half of A has reacted in 10 min, so t1/2 = 10 min. Using p_total instead of p_A (0.60 atm) gives nonsense such as an increase of A. **Answer: A.**
:::

### Temperature and the Arrhenius equation

k = A e^(−Ea/RT). The fraction of molecules with energy at least Ea is e^(−Ea/RT). Taking logarithms, ln k = ln A − Ea/RT, so a plot of ln k against 1/T is a straight line with slope −Ea/R (with log10, the slope is −Ea/2.303R). For two temperatures: log(k2/k1) = Ea/(2.303R) × (T2 − T1)/(T1T2). For many reactions near room temperature the rate roughly doubles for a 10 K rise (temperature coefficient about 2).

Collision theory adds that only collisions with sufficient energy and proper orientation are effective: rate = P Z_AB e^(−Ea/RT), where P is the steric factor.

:::ornek Example 12 — Rate change with temperature
A reaction has Ea = 50 kJ mol^-1. By what factor does its rate constant increase between 300 K and 310 K (R = 8.314 J K^-1 mol^-1)?
A) about 1.9
B) about 1.3
C) about 2.6
D) about 10
E) about 0.52
---
log(k2/k1) = 50000/(2.303 × 8.314) × 10/(300 × 310) = 2611 × 1.075 × 10^-4 ≈ 0.281, so k2/k1 = 10^0.281 ≈ 1.91. Choice E inverts the ratio (a rate constant cannot fall when T rises for positive Ea), and choice C uses ln instead of log. **Answer: A.**
:::

### Catalysis

A catalyst provides an alternative mechanism with a lower activation energy. It speeds up the forward and backward reactions equally, does not change ΔH, ΔG or K, and is regenerated at the end. If the catalyst lowers Ea by ΔEa while A is unchanged, the rate increases by e^(ΔEa/RT).

:::ornek Example 13 — Statements on kinetics (I-II-III)
Consider: I. The half-life of a zero-order reaction is proportional to the initial concentration. II. A catalyst increases the rate constant of the backward reaction as well. III. The order of a reaction can be fractional, but molecularity cannot. Which are correct?
A) I and II only
B) II and III only
C) I and III only
D) III only
E) I, II and III
---
I: t1/2 = [A]0/2k, directly proportional: true. II: the barrier drops equally in both directions, so k(backward) increases too: true. III: order is an experimental quantity (e.g. 3/2 for some chain reactions), while molecularity counts molecules in an elementary step and must be a whole number: true. **Answer: E.**
:::

Exam tip: Look for half-life shortcuts (½, ¼, ⅛ remaining) before reaching for logarithms; they save a minute in almost every first-order question.

## 8. Summary table

| Topic | Relation to remember |
|---|---|
| First law | ΔU = q + w; w = −p_ext ΔV |
| Reversible isothermal work | w = −2.303 nRT log(V2/V1) |
| Enthalpy and internal energy | ΔH = ΔU + Δn_g RT |
| Gibbs energy | ΔG = ΔH − TΔS; ΔG° = −2.303RT log K |
| Kp and Kc | Kp = Kc(RT)^Δn_g |
| Weak acid | [H+] = √(Ka C) |
| Buffer | pH = pKa + log(salt/acid) |
| Solubility | Ksp = 4s^3 for AB2 |
| Nernst | E = E° − (0.059/n) log Q |
| Cell and energy | ΔG° = −nFE°; log K = nE°/0.059 |
| Conductance | Λm = 1000κ/C; α = Λm/Λ°m |
| First order | t1/2 = 0.693/k |
| Arrhenius | log(k2/k1) = Ea(T2 − T1)/(2.303R T1T2) |

Exam tip: Group these formulas by the constant they share (RT, 0.059, 2.303) when revising; many questions are solved by recognising which constant connects the given and asked quantities.

:::akilda Key takeaways
- ΔG°, K and E° are three views of one quantity; at 298 K use 5.71 kJ and 0.059 V as conversion factors.
- Only temperature changes K; catalysts and inert gases at constant volume change nothing at equilibrium.
- Very dilute acids never give pH above 7; include water's own ions below 10^-6 M.
- Mixing dilutes; recompute every concentration before using Ksp or pH formulas.
- E° is intensive; ΔG° is extensive.
- Order is experimental; first-order half-life does not depend on concentration.
:::

## 9. Question types and strategies

**Direct formula substitution (NEET, JEE Main MCQ).** ΔH − ΔU, pH of a strong acid or buffer, Λm from κ, t1/2 from k. Write the formula, substitute with units and compare orders of magnitude before computing exactly.

**Numerical-value questions (JEE Main).** Common answers are integers or two-decimal values: log K from E°, number of faradays, pH of a buffer, time for 87.5% completion, Ea in kJ. Round only at the end and follow the rounding rule in the question.

**Data tables in text form.** Initial-rate data for order, E° tables for strongest oxidising agent, Λ° tables for Kohlrausch combinations. Compare two rows that differ in exactly one variable.

**Graph interpretation.** ln k against 1/T (slope −Ea/R), log[A] against t (first order, slope −k/2.303), Λm against √C (straight line only for strong electrolytes), ΔG against T (slope −ΔS).

**Statement and assertion–reason questions.** Typical statements: catalysts do not change K; inert gas at constant volume has no effect; molar conductivity increases on dilution; zero-order half-life depends on concentration; E° does not depend on coefficients.

**Multi-step problems (JEE Advanced).** Example chains: E° → ΔG° → K; Ksp from E° of a cell involving the insoluble salt; ΔH and ΔS → T of crossover → direction of shift with temperature. Write every intermediate result with its unit.

Exam tip: In JEE Advanced, a long problem in this area usually has a short core; identify which single relation connects the first given quantity to the asked quantity, then fill in the conversions.

:::dayanak Sources and references
- National Testing Agency (NTA), JEE (Main) Chemistry syllabus: Chemical Thermodynamics, Equilibrium, Redox Reactions and Electrochemistry, Chemical Kinetics.
- National Medical Commission (NMC), NEET-UG Chemistry syllabus, and the NTA NEET-UG information bulletin.
- JEE Advanced syllabus in the information brochure of the organising IIT.
- NCERT, Chemistry Class XI ("Thermodynamics", "Equilibrium") and Class XII ("Electrochemistry", "Chemical Kinetics"): sign conventions, standard potentials and constants.
- All explanations, examples and questions are original and written for this app; no official or previous-year questions are reproduced. Check the current official bulletins for changes in format or syllabus.
:::
