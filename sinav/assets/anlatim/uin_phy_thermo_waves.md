:::bilgi What you will learn
- Mechanical properties of solids: stress, strain, Hooke's law and the elastic moduli
- Mechanical properties of fluids: pressure, Pascal's and Archimedes' principles, Bernoulli's theorem, viscosity and surface tension
- Thermal properties of matter: expansion, calorimetry, conduction and radiation, Newton's law of cooling
- Thermodynamics: the zeroth, first and second laws, thermodynamic processes, heat engines and refrigerators
- Kinetic theory of gases: pressure, rms speed, degrees of freedom, specific heats and mean free path
- Oscillations and waves: SHM, springs and pendulums, wave equation, standing waves, beats and the Doppler effect
:::

## 1. Mechanical properties of solids

The NTA syllabus groups these chapters as Properties of Solids and Liquids, Thermodynamics, Kinetic Theory of Gases, and Oscillations and Waves. In NEET-UG they are a reliable source of direct questions; in JEE they combine with calculus and graphs.

### Stress, strain and Hooke's law

**Stress** is the restoring force per unit area (N/m² or Pa); **strain** is the fractional change in dimension and has no unit. Within the elastic limit, stress is proportional to strain (Hooke's law), and the constant of proportionality is a modulus of elasticity.

| Modulus | Definition | Applies to |
|---|---|---|
| Young's modulus Y | (F/A)/(ΔL/L) | solids (length change) |
| Bulk modulus B | −ΔP/(ΔV/V) | solids, liquids, gases |
| Shear modulus G | (F/A)/θ | solids only |

The reciprocal of bulk modulus is **compressibility**. Elastic potential energy stored per unit volume of a stretched wire = ½ × stress × strain. **Poisson's ratio** is lateral strain divided by longitudinal strain.

On a stress–strain curve, the proportional limit is followed by the elastic limit (yield point), the plastic region and finally the fracture point. Ductile materials (copper) show a large plastic region; brittle materials (glass) break soon after the elastic limit.

:::ornek Example 1 — Ratio of extensions
Two wires A and B are made of the same material. A has length L and diameter 2d; B has length 2L and diameter d. The same load is hung from each. What is the ratio of their extensions ΔL_A : ΔL_B?
A) 1 : 2
B) 1 : 4
C) 1 : 8
D) 2 : 1
E) 8 : 1
---
ΔL = FL/(AY) with A ∝ d², so ΔL ∝ L/d². For A: L/(4d²); for B: 2L/d². Ratio = (1/4) : 2 = 1 : 8. Answer: **C**. Using the diameter instead of its square gives 1 : 4.
:::

Exam tip: in elasticity problems, convert mm² to m² first (1 mm² = 10⁻⁶ m²); it is the most common source of factor-of-1000 errors.

## 2. Mechanical properties of fluids

### Pressure and buoyancy

Pressure at depth h in a liquid: P = P₀ + ρgh. It does not depend on the shape of the container (hydrostatic paradox). **Pascal's law:** a pressure applied to an enclosed fluid is transmitted equally in all directions; in a hydraulic lift F₁/A₁ = F₂/A₂. **Archimedes' principle:** the buoyant force equals the weight of the fluid displaced. A floating body displaces its own weight of fluid, so the fraction submerged equals ρ_body/ρ_fluid.

:::ornek Example 2 — Floating block
A wooden block floats in water with two-fifths of its volume above the surface. What is the density of the wood? (density of water = 1000 kg/m³)
A) 400 kg/m³
B) 600 kg/m³
C) 667 kg/m³
D) 1500 kg/m³
E) 2500 kg/m³
---
The fraction submerged is 3/5, and this equals ρ_wood/ρ_water. ρ_wood = 0.6 × 1000 = 600 kg/m³. Answer: **B**. 400 kg/m³ uses the fraction above the surface instead of the fraction below.
:::

### Fluids in motion

- **Equation of continuity:** A₁v₁ = A₂v₂ (incompressible flow)
- **Bernoulli's theorem:** P + ½ρv² + ρgh = constant along a streamline; it is energy conservation per unit volume
- **Torricelli's law:** speed of efflux v = √(2gh)
- Applications: venturimeter, lift on an aircraft wing, atomiser, blowing-off of roofs in storms

### Viscosity

Viscous force F = ηA(dv/dx). **Stokes' law:** a sphere of radius r moving at speed v in a fluid experiences F = 6πηrv. Terminal velocity v_t = 2r²(ρ − σ)g/(9η), so v_t ∝ r². Viscosity of liquids decreases with temperature, while that of gases increases. **Reynolds number** R_e = ρvD/η; flow is streamline for low values and turbulent for high values (roughly above 2000).

### Surface tension

Surface tension T is the force per unit length (or the surface energy per unit area). Excess pressure: 2T/r inside a liquid drop or an air bubble in a liquid; 4T/r inside a soap bubble (two surfaces). Capillary rise: h = 2T cosθ/(rρg) (Jurin's law). Water wets clean glass (θ < 90°, rises); mercury does not (θ > 90°, depressed). Surface tension decreases with temperature and with detergents.

:::ornek Example 3 — Work done in blowing a bubble
How much work is done in blowing a soap bubble of radius 1 cm, if the surface tension of the soap solution is 0.03 N/m?
A) 1.2π × 10⁻⁵ J
B) 2.4π × 10⁻⁵ J
C) 4.8π × 10⁻⁵ J
D) 1.2π × 10⁻³ J
E) 2.4π × 10⁻³ J
---
The soap film has two surfaces, so the increase in surface area is 2 × 4πr² = 8π × 10⁻⁴ m². W = T × ΔA = 0.03 × 8π × 10⁻⁴ = 2.4π × 10⁻⁵ J (about 7.5 × 10⁻⁵ J). Answer: **B**. A counts only one surface; D and E come from using r in centimetres.
:::

:::dikkat Drop versus bubble
A liquid drop and an air bubble inside a liquid have **one** surface: excess pressure 2T/r and surface energy T × 4πr². A soap bubble in air has **two** surfaces: excess pressure 4T/r and surface energy T × 8πr². Check how many free surfaces exist before writing any formula.
:::

Exam tip: Bernoulli problems are energy problems in disguise; identify two points on the same streamline and compare P, v and h.

## 3. Thermal properties of matter

### Thermal expansion

ΔL = LαΔT, ΔA = AβΔT, ΔV = VγΔT with α : β : γ = 1 : 2 : 3 for isotropic solids. Water shows anomalous expansion: its density is maximum at 4 °C, which is why lakes freeze from the top and aquatic life survives below. A bimetallic strip bends towards the metal with the smaller α when heated.

### Calorimetry and change of state

Heat Q = mcΔT (c is specific heat capacity) and Q = mL for a change of state at constant temperature. Heat capacity = mc. In mixing problems: heat lost by hot bodies = heat gained by cold bodies. Water has a high specific heat (4186 J kg⁻¹ K⁻¹ ≈ 1 cal g⁻¹ °C⁻¹), which moderates coastal climates. The latent heat of fusion of ice is about 80 cal/g (336 J/g) and that of vaporisation of water about 540 cal/g.

### Heat transfer

- **Conduction:** H = kA(T₁ − T₂)/L. Thermal resistance R = L/(kA); resistances add in series and their reciprocals add in parallel.
- **Convection:** transfer by bulk motion of fluid (sea breeze, land breeze, trade winds).
- **Radiation:** Stefan–Boltzmann law P = σeAT⁴; Wien's displacement law λ_m T = b ≈ 2.9 × 10⁻³ m K. A perfect black body absorbs all incident radiation; good absorbers are good emitters (Kirchhoff's law).

**Newton's law of cooling:** for small temperature differences, the rate of cooling is proportional to the excess temperature over the surroundings: dT/dt = −k(T − T_s).

:::ornek Example 4 — Newton's law of cooling
A body cools from 80 °C to 60 °C in 5 minutes in a room at 20 °C. What will its temperature be after another 5 minutes?
A) 40.0 °C
B) 45.0 °C
C) 46.7 °C
D) 50.0 °C
E) 52.5 °C
---
Excess temperatures: 60 → 40 °C in 5 min, a factor of 2/3. Over the next 5 min the excess again falls by 2/3: 40 × 2/3 = 26.7 °C, so the temperature is 20 + 26.7 = 46.7 °C. (The average-temperature approximation gives the same value here.) Answer: **C**. 40 °C wrongly assumes a constant drop of 20 °C each interval.
:::

Exam tip: in ice–water problems, the first line of the solution must compare the heat available with the heat needed to melt all the ice.

## 4. Thermodynamics

### The laws

- **Zeroth law:** if A and B are each in thermal equilibrium with C, they are in equilibrium with each other; this defines temperature.
- **First law:** Q = ΔU + W, where Q is heat supplied to the system and W is work done **by** the system. For an ideal gas ΔU = nC_vΔT in every process.
- **Second law:** Kelvin–Planck statement (no engine can convert all heat into work in a cycle) and Clausius statement (heat cannot flow by itself from a colder to a hotter body).

### Processes for an ideal gas

| Process | Condition | Work done by gas | Key result |
|---|---|---|---|
| Isothermal | T constant | nRT ln(V₂/V₁) | ΔU = 0, Q = W |
| Adiabatic | Q = 0 | (P₁V₁ − P₂V₂)/(γ − 1) | PV^γ constant |
| Isobaric | P constant | PΔV | Q = nC_pΔT |
| Isochoric | V constant | 0 | Q = ΔU |
| Cyclic | returns to start | area of loop | ΔU = 0 |

On a P–V diagram an adiabatic curve is steeper than an isothermal one through the same point (slope −γP/V against −P/V). Mayer's relation: C_p − C_v = R.

### Heat engines and refrigerators

Efficiency of a heat engine η = W/Q₁ = 1 − Q₂/Q₁. A **Carnot engine** (two isothermal and two adiabatic reversible steps) has the maximum possible efficiency η = 1 − T₂/T₁. A refrigerator has coefficient of performance β = Q₂/W = T₂/(T₁ − T₂) for the Carnot case.

:::ornek Example 5 — Work in a cyclic process
A gas is taken through a rectangular cycle on a P–V diagram: pressure changes between 1 × 10⁵ Pa and 3 × 10⁵ Pa, and volume between 1 L and 3 L. What is the net work done by the gas in one cycle (clockwise)?
A) 200 J
B) 400 J
C) 600 J
D) 800 J
E) zero
---
Net work = area of the loop = ΔP × ΔV = (2 × 10⁵) × (2 × 10⁻³) = 400 J. It is positive because the cycle is clockwise on a P–V diagram. Answer: **B**. "Zero" confuses ΔU (which is zero for a cycle) with W.
:::

:::ornek Example 6 — Isobaric heating
An ideal monatomic gas is heated at constant pressure. What fraction of the heat supplied is used to do external work?
A) 2/5
B) 3/5
C) 1
D) 2/3
E) 1/3
---
At constant pressure Q = nC_pΔT = (5/2)nRΔT and W = PΔV = nRΔT. W/Q = R/C_p = 2/5; the remaining 3/5 increases the internal energy. Answer: **A**. For a diatomic gas the fraction would be 2/7.
:::

:::dikkat Sign convention for work
NCERT uses Q = ΔU + W with W done **by** the gas. Some books write ΔU = Q + W with W done **on** the gas. Both are correct if used consistently. In an expansion the gas does positive work; in a compression the work done by the gas is negative.
:::

Exam tip: for any process of an ideal gas, write ΔU = nC_vΔT first; it is valid for every process, not only isochoric ones.

## 5. Kinetic theory of gases

Assumptions: molecules are point particles in random motion, collisions are elastic, and there are no intermolecular forces except during collisions. Results:

- Pressure P = (1/3)ρv_rms² = (1/3)(N/V)m v_rms²
- v_rms = √(3RT/M), v_avg = √(8RT/πM), v_mp = √(2RT/M); v_rms > v_avg > v_mp
- Average kinetic energy per molecule = (3/2)kT, independent of the nature of the gas
- **Law of equipartition:** each degree of freedom contributes ½kT per molecule; C_v = (f/2)R and γ = 1 + 2/f
- Mean free path λ = 1/(√2 πd²n)

| Gas | Degrees of freedom f | γ |
|---|---|---|
| Monatomic | 3 | 5/3 ≈ 1.67 |
| Diatomic (rigid) | 5 | 7/5 = 1.4 |
| Non-linear polyatomic (rigid) | 6 | 4/3 ≈ 1.33 |

:::ornek Example 7 — rms speed comparison
At the same temperature, what is the ratio of the rms speed of oxygen molecules (M = 32) to that of hydrogen molecules (M = 2)?
A) 1 : 4
B) 4 : 1
C) 1 : 16
D) 16 : 1
E) 1 : 1
---
v_rms ∝ 1/√M at a fixed temperature: v_O₂ : v_H₂ = √(2/32) = √(1/16) = 1/4. Answer: **A**. Their average kinetic energies, however, are equal (1 : 1), which is why option E is a trap.
:::

Exam tip: always convert Celsius to kelvin before using any kinetic theory formula.

## 6. Oscillations

### Simple harmonic motion

SHM occurs when the restoring force is proportional to displacement: F = −kx, a = −ω²x. Solution x = A sin(ωt + φ).

- Velocity v = ω√(A² − x²), maximum ωA at the mean position
- Acceleration maximum ω²A at the extremes
- Total energy E = ½kA² = ½mω²A²; KE = ½k(A² − x²), PE = ½kx²
- KE = PE at x = A/√2

**Spring–mass system:** T = 2π√(m/k), independent of g. Springs in parallel: k₁ + k₂; in series: k₁k₂/(k₁ + k₂). Cutting a spring into n equal parts gives each part a constant nk.

**Simple pendulum:** T = 2π√(l/g) for small amplitudes. In a lift accelerating upward g is replaced by g + a. A seconds pendulum (T = 2 s) is about 1 m long on Earth.

Damped oscillations lose energy gradually; in forced oscillations the amplitude is largest at **resonance**, when the driving frequency equals the natural frequency.

:::ornek Example 8 — Energy in SHM
At what displacement from the mean position is the kinetic energy of a particle in SHM equal to its potential energy? (A = amplitude)
A) A/2
B) A/√2
C) A/4
D) A√3/2
E) A
---
KE = PE means ½k(A² − x²) = ½kx², so A² = 2x² and x = A/√2. Answer: **B**. At x = A/2 the PE is only one-quarter of the total energy, so KE is three times PE.
:::

Exam tip: for spring combinations, find the effective k first, then use T ∝ 1/√k.

## 7. Waves

### Travelling waves

A progressive wave y = A sin(kx − ωt) or A sin 2π(t/T − x/λ) moves with speed v = ω/k = fλ. Speed on a stretched string v = √(T/μ) (T is tension, μ is mass per unit length). Speed of sound in a gas v = √(γP/ρ) = √(γRT/M); it is independent of pressure at constant temperature and increases with temperature and humidity. Sound in air is longitudinal; waves on a string are transverse.

### Standing waves

Superposition of two identical waves moving in opposite directions gives nodes and antinodes; adjacent nodes are λ/2 apart.

| System | Allowed frequencies | Harmonics present |
|---|---|---|
| String fixed at both ends | nv/2L | all |
| Open pipe | nv/2L | all |
| Closed pipe | (2n − 1)v/4L | odd only |

End correction: about 0.6 times the radius of the pipe at each open end.

**Beats:** two waves of slightly different frequencies give beat frequency f₁ − f₂. Loading a tuning fork with wax lowers its frequency; filing its prongs raises it.

**Doppler effect** (sound): f' = f(v + v_o)/(v − v_s) when observer and source move towards each other; reverse the signs for motion away. A moving source and a moving observer with the same speed do not give the same result.

:::ornek Example 9 — Tension and frequency
The tension in a stretched string is increased to four times its original value, everything else unchanged. Its fundamental frequency
A) is halved
B) stays the same
C) doubles
D) becomes four times
E) becomes sixteen times
---
f₁ = v/2L and v = √(T/μ), so f ∝ √T. Four times the tension doubles the speed and hence the frequency. Answer: **C**.
:::

:::ornek Example 10 — Pipes in resonance
The fundamental frequency of a pipe closed at one end equals the first overtone of an open pipe of length 60 cm. What is the length of the closed pipe?
A) 7.5 cm
B) 15 cm
C) 30 cm
D) 60 cm
E) 120 cm
---
First overtone of the open pipe = second harmonic = 2v/(2 × 0.60) = v/0.60. Fundamental of the closed pipe = v/(4L_c). Setting them equal: 4L_c = 0.60 m, so L_c = 0.15 m = 15 cm. Answer: **B**. 30 cm would match the open pipe's fundamental instead of its first overtone.
:::

Exam tip: write "harmonic number" next to every overtone in a question; first overtone means the second harmonic for an open pipe but the third harmonic for a closed pipe.

## 8. Summary table

| Topic | Key relation | Usual trap |
|---|---|---|
| Elasticity | ΔL = FL/(AY) | mm² to m² |
| Fluids | A₁v₁ = A₂v₂, Bernoulli | ignoring height terms |
| Surface tension | 2T/r drop, 4T/r bubble | number of surfaces |
| Viscosity | v_t ∝ r² | merging drops: R = n^(1/3) r |
| Calorimetry | mcΔT, mL | not checking if all ice melts |
| First law | Q = ΔU + W | sign of W |
| Adiabatic | TV^(γ−1) constant | using P ratio for T |
| Carnot | 1 − T₂/T₁ | Celsius instead of kelvin |
| Kinetic theory | v_rms ∝ √(T/M) | Celsius again |
| SHM | T = 2π√(m/k), 2π√(l/g) | which depends on g |
| Closed pipe | odd harmonics only | overtone vs harmonic |

:::akilda Key takeaways
- Count the surfaces in every surface-tension question.
- ΔU = nC_vΔT for every process of an ideal gas.
- Carnot efficiency and all kinetic-theory formulas need kelvin.
- A spring–mass period does not depend on g; a pendulum period does.
- In a closed pipe the first overtone is the third harmonic.
:::

## 9. Question types and strategies

**1. Proportionality questions.** Terminal velocity ∝ r², v_rms ∝ √(T/M), h ∝ 1/r, f ∝ √T. Change one factor at a time.

**2. Process questions on P–V diagrams.** Identify each step (isothermal, adiabatic, isobaric, isochoric), find W from the area and ΔU from nC_vΔT, then Q from the first law.

**3. Mixing and calorimetry.** Set up heat lost = heat gained, but first decide the final state (all ice melted or not).

**4. Statement and assertion–reason items (NEET).** Laplace's correction, anomalous expansion of water, elasticity of steel versus rubber, and equipartition are classic conceptual themes.

**5. SHM and waves numericals (JEE).** Compare the given equation with the standard form to read A, ω, k and the direction of travel. For beats and Doppler, use the reasoning steps rather than memorised shortcuts.

**6. Experimental skills (JEE Main).** Young's modulus by Searle's method, surface tension by capillary rise, viscosity by terminal velocity, specific heat by mixtures, and resonance tube experiments are in the syllabus; know which graph is plotted and what its slope gives.

Exam tip: thermodynamics and kinetic theory questions are often the quickest marks in the paper; do them in your first pass.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE (Main) syllabus, Physics units on properties of solids and liquids, thermodynamics, kinetic theory of gases, oscillations and waves, and experimental skills.
- National Medical Commission (NMC) / NTA: NEET (UG) syllabus, Physics.
- NCERT Physics Textbook for Class XI, Part II (Mechanical Properties of Solids to Waves).
- All examples and questions in this lesson are original and written for Netice Sınav.
:::
