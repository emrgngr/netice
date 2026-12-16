:::bilgi What you will learn
- How the Chemical and Physical Foundations of Biological Systems section is organized
- Mechanics, energy, fluids and their applications to circulation and breathing
- Electrostatics, circuits and capacitors, including membrane models
- Waves, sound, light and geometric optics
- General chemistry: gases, thermodynamics, kinetics, equilibrium, acids and bases, solubility and electrochemistry
- Organic chemistry: stereochemistry, key reactions, separations and spectroscopy
- Fast, calculator-free arithmetic strategies for the MCAT
:::

The Chem/Phys section is the first section you sit on test day: 59 questions in 95 minutes, mostly in passage sets, with some discrete questions. The AAMC content outline divides it into two foundational concepts: how complex living systems depend on physical principles (motion, fluids, electricity, light, sound, atoms) and how chemical interactions shape biological molecules (water and solutions, molecular structure, separations, thermodynamics and kinetics). The disciplines are general chemistry, introductory physics, organic chemistry and first-semester biochemistry, with a small amount of biology. Scores run from 118 to 132; always check the current official AAMC guide for updates.

The single biggest challenge is arithmetic without a calculator. The MCAT chooses numbers that work out neatly, and the answer choices are usually far enough apart that estimation is enough.

## 1. Mechanics and Energy

### Kinematics and forces

For constant acceleration: v = v0 + at, x = v0t + ½at^2 and v^2 = v0^2 + 2ax. In free fall, a = g ≈ 10 m/s^2 on the MCAT. Projectile motion separates into a horizontal component with constant velocity and a vertical component with constant acceleration.

Newton's laws: an object at rest stays at rest unless a net force acts (first law), F = ma (second law), and forces come in equal and opposite pairs acting on different objects (third law). Friction is μN; on an incline, the component of weight along the slope is mg sin θ and the normal force is mg cos θ. Torque τ = rF sin θ governs rotational equilibrium, which is how the MCAT treats lever systems such as the forearm.

### Work, energy and power

Work W = Fd cos θ. Kinetic energy is ½mv^2, gravitational potential energy mgh, elastic potential energy ½kx^2. When only conservative forces act, total mechanical energy is conserved. Power is the rate of doing work (P = W/t = Fv), measured in watts. Mechanical advantage of pulleys and ramps reduces the force but not the work.

:::ornek Example 1 — Energy conservation
A 0.5 kg ball is released from rest at the top of a frictionless ramp 1.8 m high. What is its speed at the bottom? (g = 10 m/s^2)
A) 3 m/s
B) 6 m/s
C) 9 m/s
D) 18 m/s
E) 36 m/s
---
**Answer: B.** mgh = ½mv^2, so v = √(2gh) = √(2 × 10 × 1.8) = √36 = 6 m/s. The mass cancels, so the 0.5 kg is irrelevant. Choice E forgets the square root, and choice D comes from writing v = gh instead of v^2 = 2gh. Energy methods avoid needing the ramp angle at all.
:::

Exam tip: when a problem gives heights and speeds but no time, start with energy conservation, not kinematics.

## 2. Fluids

**Density** ρ = m/V; water is 1000 kg/m^3 (1 g/mL). **Specific gravity** is the ratio of a substance's density to water's.

**Pressure** P = F/A. In a static fluid, pressure rises with depth: P = P0 + ρgh. Gauge pressure is ρgh alone (the pressure above atmospheric). Pascal's principle says a pressure change applied to an enclosed fluid is transmitted undiminished, which underlies hydraulic lifts.

**Archimedes' principle:** the buoyant force equals the weight of fluid displaced, Fb = ρfluid · Vdisplaced · g. A floating object displaces its own weight, so the submerged fraction equals ρobject/ρfluid.

**Fluid dynamics.** The continuity equation A1v1 = A2v2 means fluid speeds up in narrow sections. Bernoulli's equation, P + ½ρv^2 + ρgh = constant, shows that faster flow comes with lower pressure (the Venturi effect). Real fluids have viscosity; Poiseuille's law Q = πr^4ΔP/(8ηL) gives the flow in a tube. Resistance is proportional to 1/r^4, so small changes in vessel radius have large effects on blood flow.

:::ornek Example 2 — Bernoulli in a stenosed artery
Blood flows from a normal artery segment into a narrowed (stenotic) segment. Assuming the vessel is horizontal and flow is ideal, which statement is correct?
A) Speed and pressure both increase in the narrowed segment
B) Speed increases and pressure decreases in the narrowed segment
C) Speed decreases and pressure increases in the narrowed segment
D) Speed and pressure are unchanged
E) Speed decreases and pressure decreases
---
**Answer: B.** Continuity requires faster flow in the smaller cross section. Bernoulli's equation then demands lower pressure there, since kinetic energy per volume rises while height is constant. Clinically this pressure drop can partially collapse the vessel wall. Choice A is the intuitive but wrong answer.
:::

:::dikkat Common trap
The continuity equation and Poiseuille's law answer different questions. Continuity relates speed to area at a fixed flow rate (flow is the same everywhere in a single tube). Poiseuille's law tells you how the flow rate itself changes when you change the radius of the whole tube under a fixed pressure difference. Mixing them leads to answers like "flow doubles" when the correct answer is a sixteen-fold change.
:::

## 3. Electricity and Magnetism

### Electrostatics

Coulomb's law F = kq1q2/r^2 gives the force between charges; the electric field E = F/q points away from positive charges. Electric potential V = kq/r is a scalar, and the work to move a charge q through a potential difference ΔV is qΔV. Equipotential lines are perpendicular to field lines. Moving a charge along an equipotential requires no work.

### Circuits

Ohm's law V = IR. Resistance of a wire R = ρL/A. Resistors in series add (Rtotal = R1 + R2 + ...); in parallel, 1/Rtotal = 1/R1 + 1/R2 + ..., and the total is always less than the smallest resistor. Current is the same through series elements, while voltage is the same across parallel branches. Power P = IV = I^2R = V^2/R. Kirchhoff's junction rule (charge conservation) and loop rule (energy conservation) solve any circuit.

Capacitors store charge: Q = CV, C = κε0A/d, energy U = ½CV^2 = Q^2/(2C). Capacitors combine opposite to resistors: in parallel they add, in series their reciprocals add. A cell membrane acts like a capacitor: the lipid bilayer is the dielectric separating charge across it.

### Magnetism

A charge moving in a magnetic field feels F = qvB sin θ, perpendicular to both v and B, so it does no work and only changes direction. Current-carrying wires produce circular magnetic fields around them.

:::ornek Example 3 — Mixed circuit
A 9 V battery is connected across a 2 Ω resistor in series with a parallel combination of 3 Ω and 6 Ω. What is the total current, and what is the power dissipated in the 2 Ω resistor?
A) 1.5 A; 4.5 W
B) 2.25 A; 10.1 W
C) 0.82 A; 1.3 W
D) 4.5 A; 40.5 W
E) 3 A; 18 W
---
**Answer: B.** Parallel 3 Ω and 6 Ω: (3 × 6)/(3 + 6) = 2 Ω. Total resistance = 2 + 2 = 4 Ω, so I = 9/4 = 2.25 A. Power in the 2 Ω resistor: I^2R = (2.25)^2 × 2 = 5.0625 × 2 ≈ 10.1 W. Choice C uses the series sum 11 Ω, which ignores the parallel arrangement.
:::

:::ornek Example 4 — Capacitor energy
A 10 µF capacitor is charged to 100 V. How much energy does it store?
A) 0.005 J
B) 0.05 J
C) 0.5 J
D) 1 J
E) 1,000 J
---
**Answer: B.** U = ½CV^2 = ½ × (10 × 10^-6) × (100)^2 = ½ × 10^-5 × 10^4 = 0.05 J. A defibrillator stores far more energy using larger capacitance and higher voltage. Choices C and D come from mishandling the exponents of 10^-6 and 10^4; choice A drops one power of ten.
:::

Exam tip: redraw circuits in your scratch area. Collapse parallel groups first, then series, then work back outward to find individual currents and voltages.

## 4. Waves, Sound and Light

### Waves and sound

For any wave, v = fλ. Sound is a longitudinal mechanical wave; it travels fastest in solids and slowest in gases. Intensity level in decibels is β = 10 log(I/I0): every tenfold increase in intensity adds 10 dB. Intensity falls with the square of distance from a point source. The Doppler effect raises the observed frequency when source and observer approach and lowers it when they separate. Standing waves on a string fixed at both ends have λ = 2L/n; in a pipe open at both ends the same formula applies, while a pipe closed at one end has λ = 4L/n with only odd n. Ultrasound imaging uses reflection of high-frequency sound at tissue boundaries.

### Light and optics

Light is an electromagnetic wave with c = 3 × 10^8 m/s in vacuum. Energy of a photon E = hf. The index of refraction n = c/v. Snell's law: n1 sin θ1 = n2 sin θ2. Light bends toward the normal when entering a medium with higher n. Total internal reflection occurs when light travels into a lower-index medium at an angle above the critical angle, sin θc = n2/n1; fiber-optic endoscopes depend on it. Dispersion separates colors because n depends on wavelength.

Mirrors and lenses obey 1/f = 1/o + 1/i and m = -i/o. Sign conventions: for lenses, real images form on the opposite side from the object; for mirrors, on the same side. Converging lenses and concave mirrors have positive f; diverging lenses and convex mirrors have negative f. Lens power P = 1/f in diopters with f in meters; for lenses in contact, powers add. Myopia (image in front of the retina) is corrected with diverging lenses; hyperopia with converging lenses.

| Optical element | f | Object beyond 2f | Object inside f |
|---|---|---|---|
| Converging lens / concave mirror | Positive | Real, inverted, reduced | Virtual, upright, enlarged |
| Diverging lens / convex mirror | Negative | Virtual, upright, reduced | Virtual, upright, reduced |

:::ornek Example 5 — Mirror image
An object stands 30 cm in front of a concave mirror with a radius of curvature of 20 cm. Where is the image, and what is its magnification?
A) 15 cm in front of the mirror; m = -0.5
B) 30 cm behind the mirror; m = +1
C) 15 cm behind the mirror; m = +0.5
D) 60 cm in front of the mirror; m = -2
E) 7.5 cm in front of the mirror; m = -0.25
---
**Answer: A.** f = R/2 = 10 cm. 1/i = 1/10 - 1/30 = 2/30, so i = 15 cm, positive, meaning a real image in front of the mirror. m = -15/30 = -0.5: inverted and half size. An object beyond the center of curvature always gives a real, inverted, reduced image between f and C.
:::

## 5. General Chemistry

### Atoms, bonds and periodic trends

Atomic radius increases down a group and decreases across a period; ionization energy and electronegativity show the opposite trend. Covalent bonds form by sharing electrons; VSEPR predicts geometry (four electron domains: tetrahedral 109.5°; water is bent at about 104.5°). Intermolecular forces, from strongest to weakest: ion-dipole, hydrogen bonding, dipole-dipole, London dispersion. Stronger intermolecular forces raise boiling point and viscosity and lower vapor pressure.

### Gases

The ideal gas law PV = nRT combines Boyle's, Charles's and Avogadro's laws. At STP (273 K, 1 atm), one mole occupies 22.4 L. Dalton's law: total pressure is the sum of partial pressures, and each partial pressure is mole fraction times total. Graham's law: effusion rate is inversely proportional to the square root of molar mass. Real gases deviate from ideal behavior at high pressure and low temperature.

### Thermodynamics

ΔG = ΔH - TΔS determines spontaneity. If ΔH < 0 and ΔS > 0, the reaction is spontaneous at all temperatures; if ΔH > 0 and ΔS < 0, never; mixed signs give a crossover temperature T = ΔH/ΔS. ΔG° = -RT ln K connects free energy to the equilibrium constant: K > 1 means ΔG° < 0. Hess's law adds enthalpies of steps. Heat q = mcΔT, and phase changes occur at constant temperature (q = mL).

### Kinetics and equilibrium

Rate laws are determined experimentally from initial rates. The rate-determining (slowest) step controls the overall rate. Catalysts lower activation energy and speed both directions without changing K. For aA + bB ⇌ cC + dD, K = [C]^c[D]^d/([A]^a[B]^b), excluding pure solids and liquids. Comparing the reaction quotient Q with K tells you the direction of shift: Q < K shifts right. Le Chatelier's principle predicts responses to stress; only temperature changes K.

:::ornek Example 6 — Equilibrium direction
For N2(g) + 3H2(g) ⇌ 2NH3(g), ΔH < 0, which change increases the equilibrium yield of ammonia?
A) Raising the temperature
B) Decreasing the container volume
C) Adding a catalyst
D) Removing H2
E) Adding helium at constant volume
---
**Answer: B.** Reducing the volume raises the total pressure, and the system shifts toward fewer moles of gas (2 versus 4 on the left), favoring ammonia. Raising temperature favors the endothermic reverse reaction. A catalyst speeds the approach to equilibrium but does not change its position. Adding an inert gas at constant volume leaves the partial pressures unchanged.
:::

### Acids, bases and buffers

pH = -log[H+]; pH + pOH = 14 at 25 °C; Ka × Kb = Kw = 10^-14. Strong acids (HCl, HBr, HI, HNO3, H2SO4, HClO4) dissociate completely. For a weak acid, [H+] ≈ √(Ka·C). The Henderson-Hasselbalch equation pH = pKa + log([A-]/[HA]) describes buffers, which work best within one pH unit of the pKa. At the half-equivalence point of a weak acid titration, pH = pKa. The physiological bicarbonate buffer (CO2 + H2O ⇌ H2CO3 ⇌ H+ + HCO3-) links respiration to blood pH.

:::ornek Example 7 — Weak acid pH
What is the approximate pH of a 0.10 M solution of a weak acid with Ka = 1.0 × 10^-5?
A) 1
B) 2
C) 3
D) 5
E) 6
---
**Answer: C.** [H+] ≈ √(Ka × C) = √(1.0 × 10^-5 × 0.10) = √(10^-6) = 10^-3 M, so pH = 3. The approximation is valid because only 1% of the acid dissociates. pH 1 would be expected for a strong acid at this concentration; pH 5 simply equals the pKa, which is correct only for a buffer with equal acid and base.
:::

### Solubility and electrochemistry

For a salt like AgCl, Ksp = [Ag+][Cl-] = s^2. For CaF2, Ksp = 4s^3. Adding a common ion lowers solubility. If the ion product Q exceeds Ksp, a precipitate forms.

In galvanic cells, the spontaneous reaction produces current; E°cell = E°cathode - E°anode is positive and ΔG° = -nFE°cell is negative. Electrolytic cells use external energy to drive nonspontaneous reactions. In both, oxidation occurs at the anode. The Nernst equation adjusts potentials for nonstandard concentrations, and it also gives the membrane potential of a neuron for a single ion.

:::dikkat Common trap
Do not multiply standard reduction potentials by stoichiometric coefficients when balancing a cell reaction. Potentials are intensive properties. You may need coefficients to balance electrons, but E° stays the same; n enters only when you convert to ΔG° with ΔG° = -nFE°.
:::

Exam tip: on acid-base questions, decide first whether the species is strong or weak and whether you are in a buffer region. That decision chooses the formula.

## 6. Organic Chemistry

### Structure and stereochemistry

Isomers are structural (different connectivity) or stereoisomers (same connectivity). Enantiomers are nonsuperimposable mirror images with identical physical properties except the direction in which they rotate plane-polarized light; diastereomers differ at some but not all stereocenters and have different properties. A meso compound has stereocenters but an internal plane of symmetry and is optically inactive. Assign R and S with Cahn-Ingold-Prelog priorities by atomic number.

### Key reactions

- **SN1:** two steps through a carbocation; favored by tertiary substrates, weak nucleophiles and polar protic solvents; gives racemization.
- **SN2:** one-step backside attack; favored by methyl and primary substrates, strong nucleophiles and polar aprotic solvents; gives inversion.
- **E1 and E2:** eliminations forming alkenes; strong bulky bases and heat favor E2.
- **Carbonyl chemistry:** aldehydes and ketones undergo nucleophilic addition (aldehydes are more reactive). Carboxylic acid derivatives undergo nucleophilic acyl substitution; reactivity: acyl chloride > anhydride > ester > amide.
- **Oxidation and reduction:** primary alcohols oxidize to aldehydes then carboxylic acids; secondary alcohols to ketones. Hydride reagents (NaBH4, LiAlH4) reduce carbonyls.
- **Biomolecule chemistry:** peptide bond formation, glycosidic bonds in carbohydrates, ester linkages in triacylglycerols, and saponification (base hydrolysis of esters to make soap).

:::ornek Example 8 — Stereochemical outcome
(R)-2-bromobutane reacts with sodium iodide in acetone. What is the main product?
A) (R)-2-iodobutane
B) (S)-2-iodobutane
C) A racemic mixture of 2-iodobutane
D) 1-butene
E) 2-butanol
---
**Answer: B.** Iodide is a strong nucleophile, acetone is polar aprotic, and the substrate is secondary but unhindered, so SN2 dominates. Backside attack inverts the configuration. Iodide and bromide have similar CIP priority relative to the other groups, so the R label becomes S. Racemization would point to SN1, and there is no water to form an alcohol.
:::

### Separations and spectroscopy

Extraction separates compounds by solubility; acids and bases can be moved into water by converting them into salts. Distillation separates by boiling point (fractional distillation for close values). Chromatography separates by polarity or size: in normal-phase thin-layer chromatography, less polar compounds travel farther (higher Rf). Gel filtration separates proteins by size (large ones elute first), ion-exchange by charge, and affinity chromatography by specific binding.

IR spectroscopy identifies functional groups: O-H broad near 3300 cm^-1, C=O sharp near 1700 cm^-1, N-H near 3300 cm^-1 (one or two spikes). 1H NMR gives the number of unique hydrogen environments, their integration and splitting (n + 1 rule); aldehyde hydrogens appear near 9-10 ppm and carboxylic acid hydrogens near 10-12 ppm. UV-Vis detects conjugated systems; mass spectrometry gives molar mass and fragments.

:::ornek Example 9 — Chromatography
Three compounds are run on a silica TLC plate with hexane/ethyl acetate: a hydrocarbon, a ketone and a carboxylic acid. What is the expected order of Rf values from highest to lowest?
A) Carboxylic acid > ketone > hydrocarbon
B) Ketone > hydrocarbon > carboxylic acid
C) Hydrocarbon > ketone > carboxylic acid
D) Hydrocarbon > carboxylic acid > ketone
E) All three have the same Rf
---
**Answer: C.** Silica is polar, so polar compounds stick to it and travel less. The nonpolar hydrocarbon moves farthest (highest Rf), the moderately polar ketone is intermediate, and the carboxylic acid, which hydrogen-bonds strongly with silica, moves least. Reversed-phase chromatography would invert this order.
:::

## 7. Biochemistry with a Physical Lens

The section revisits biochemistry through chemistry and physics: the Henderson-Hasselbalch equation for amino acid side chains, thermodynamic coupling (an unfavorable reaction proceeds when coupled to ATP hydrolysis, whose ΔG°' is about -30 kJ/mol), redox potentials in the electron transport chain, and the physics of membranes (Nernst potential, capacitance, diffusion).

:::ornek Example 10 — Coupled reactions
Reaction X has ΔG°' = +14 kJ/mol. It is coupled to ATP hydrolysis (ΔG°' = -30 kJ/mol). What is ΔG°' of the coupled process, and is it favorable?
A) +44 kJ/mol; unfavorable
B) -16 kJ/mol; favorable
C) +16 kJ/mol; unfavorable
D) -44 kJ/mol; favorable
E) -14 kJ/mol; favorable
---
**Answer: B.** Free energies of coupled reactions add: +14 + (-30) = -16 kJ/mol, so the overall process is spontaneous under standard conditions. This additivity is why cells couple endergonic steps (such as hexokinase phosphorylating glucose) to ATP hydrolysis. Choice A subtracts a negative incorrectly.
:::

## 8. Summary Table

| Topic | Core equation | Typical trap |
|---|---|---|
| Kinematics | v^2 = v0^2 + 2ax | Forgetting the square root |
| Fluids | P = ρgh; A1v1 = A2v2 | Gauge vs absolute pressure |
| Poiseuille | Q ∝ r^4 | Using r^2 |
| Circuits | V = IR; P = IV | Total vs branch current |
| Optics | 1/f = 1/o + 1/i | Sign of f for diverging lens |
| Sound | β = 10 log(I/I0) | Doubling dB instead of adding |
| Thermodynamics | ΔG = ΔH - TΔS | kJ vs J units |
| Buffers | pH = pKa + log(A-/HA) | Inverting the ratio |
| Electrochemistry | ΔG° = -nFE° | Multiplying E° by coefficients |

:::akilda Key takeaways
- Write the equation before you plug in numbers; most errors are setup errors.
- Use scientific notation and round; answer choices are usually far apart.
- Check units at the end: joules, watts, diopters, pascals.
- Only temperature changes K; catalysts never change equilibrium.
- Polarity explains solubility, extraction and chromatography.
:::

## 9. Question Types and Strategies

1. **Plug-and-chug calculations.** Identify the relationship (linear, inverse, square, fourth power) and use ratios. If radius halves in Poiseuille's law, you do not need to calculate absolute flow: just apply (1/2)^4.
2. **Proportional reasoning.** Many questions ask "what happens to X if Y doubles?" Write the formula and isolate the relationship.
3. **Graph interpretation.** Know what slopes and intercepts mean (for example, the slope of a V-I graph is resistance; the slope of ln[A] versus time gives -k for first-order reactions).
4. **Experimental passages.** Laboratory procedures (titrations, extractions, spectroscopy) are described; ask what each step accomplishes and why a reagent was chosen.
5. **Conceptual physics in biology.** Expect blood flow, nerve conduction modeled as circuits, the eye as a lens and ultrasound. Translate the biology into the physics model first.
6. **Unit and estimation checks.** If an answer gives a speed of 600 m/s for a falling stone, eliminate it.

The MCAT has four options per question; in this app you will see five. Use elimination: two options are usually far off, and careful arithmetic separates the remaining choices.

:::dayanak Sources and references
- AAMC, What's on the MCAT Exam? (content outline for the Chemical and Physical Foundations of Biological Systems section)
- AAMC, The Official Guide to the MCAT Exam (format, timing and score scale)
- Standard university textbooks of general chemistry, organic chemistry and college physics
- All calculations were solved independently; all questions and examples are original and not taken from AAMC materials.
:::
