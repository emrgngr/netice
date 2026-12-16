:::bilgi What you will learn
- Electric charge, Coulomb's law, electric field, dipoles and Gauss's law with its standard applications
- Electric potential, equipotential surfaces, conductors, capacitors and dielectrics
- Current electricity: drift velocity, resistivity, cells, Kirchhoff's laws, Wheatstone bridge, metre bridge and potentiometer
- Magnetic effects of current: Biot–Savart and Ampère's laws, Lorentz force, galvanometer conversions and magnetic materials
- Electromagnetic induction and alternating current: Faraday and Lenz, inductance, LCR circuits, resonance and transformers
- Ten solved examples in JEE and NEET style, with the traps examiners like
:::

## 1. Electric charges and fields

Electrostatics, current electricity, magnetism and electromagnetic induction together form the Class XII core of the NTA syllabus and carry a large share of marks in both JEE Main and NEET-UG. The ideas build on each other, so a clear picture of the electric field makes the later units far easier.

### Properties of charge and Coulomb's law

Charge is **quantised** (q = ne, e = 1.6 × 10⁻¹⁹ C), **conserved** and **additive**. Coulomb's law gives the force between two point charges:

F = (1/4πε₀) q₁q₂/r², with 1/4πε₀ = 9 × 10⁹ N m² C⁻².

In a medium of dielectric constant K the force becomes F/K. Forces from several charges add as vectors (superposition principle).

### Electric field and field lines

The field E = F/q₀ is the force per unit positive test charge. For a point charge E = kq/r². Field lines start on positive charges and end on negative charges, never cross, and are closer together where the field is stronger.

**Electric dipole:** two charges ±q separated by 2a, dipole moment p = q(2a) from − to +.

- Field on the axis (far away): E = 2kp/r³
- Field on the equatorial line: E = kp/r³, directed opposite to p
- In a uniform field: torque τ = p × E, net force zero, potential energy U = −pE cosθ

### Gauss's law

The flux through any closed surface equals the enclosed charge divided by ε₀: Φ = ∮E·dA = q_enc/ε₀. The law is always true, but it is useful for finding E only when there is symmetry.

| Charge distribution | Field |
|---|---|
| Infinite line, density λ | λ/(2πε₀r) |
| Infinite plane sheet, density σ | σ/(2ε₀), independent of distance |
| Outside a charged conductor surface | σ/ε₀ |
| Thin spherical shell, outside | kq/r² |
| Thin spherical shell, inside | 0 |
| Uniform solid sphere, inside | kqr/R³ (∝ r) |

:::ornek Example 1 — Gauss's law, flux through a surface
A charge of 8.85 μC is placed at one corner of a cube. What is the total electric flux through the cube? (ε₀ = 8.85 × 10⁻¹² C² N⁻¹ m⁻²)
A) 1.0 × 10⁶ N m² C⁻¹
B) 2.5 × 10⁵ N m² C⁻¹
C) 1.25 × 10⁵ N m² C⁻¹
D) 8.0 × 10⁶ N m² C⁻¹
E) 1.67 × 10⁵ N m² C⁻¹
---
A charge at a corner is shared by eight identical cubes, so one cube receives one-eighth of the total flux q/ε₀. q/ε₀ = 8.85 × 10⁻⁶/8.85 × 10⁻¹² = 1.0 × 10⁶, and one-eighth is 1.25 × 10⁵ N m² C⁻¹. Answer: **C**. A is the total for an enclosing surface; E is the value for one face of a cube with the charge at the centre.
:::

Exam tip: whenever a charge sits on an edge or corner, imagine the identical neighbouring cubes that would surround it completely.

## 2. Electrostatic potential and capacitance

### Potential and equipotentials

Potential at distance r from a point charge is V = kq/r (a scalar, so potentials simply add). The field is the negative gradient: E = −dV/dr. Work done by an external agent in moving charge q from A to B slowly is W = q(V_B − V_A). On an **equipotential surface** no work is done, and the field is perpendicular to the surface everywhere.

Potential energy of two charges: U = kq₁q₂/r. For a system of several charges, add the energy of every pair.

### Conductors

In electrostatic equilibrium: E = 0 inside a conductor; the whole conductor is at one potential; excess charge resides on the outer surface; the field just outside is σ/ε₀ and perpendicular to the surface. Charge density is highest at sharp points, which is why lightning conductors are pointed. A hollow conductor shields its interior from external fields (electrostatic shielding).

### Capacitors

Capacitance C = Q/V. For a parallel-plate capacitor C = ε₀A/d; with a dielectric filling the gap C = Kε₀A/d; with a slab of thickness t, C = ε₀A/(d − t + t/K). For a metal slab (K → ∞), C = ε₀A/(d − t).

- Series: 1/C = 1/C₁ + 1/C₂ + … (same charge, voltage shared in inverse ratio of C)
- Parallel: C = C₁ + C₂ + … (same voltage, charge shared in ratio of C)
- Energy U = ½CV² = Q²/2C = ½QV; energy density ½ε₀E²

:::dikkat Battery connected or disconnected?
Before calculating, decide what stays constant. Battery **disconnected**: Q is constant, so inserting a dielectric gives C → KC, V → V/K, U → U/K. Battery **connected**: V is constant, so C → KC, Q → KQ, U → KU. Most wrong answers in capacitor questions come from mixing these two cases.
:::

:::ornek Example 2 — Charge sharing
A 4 μF capacitor charged to 50 V is connected in parallel with an uncharged 6 μF capacitor. How much energy is lost in the process?
A) 1.0 mJ
B) 2.0 mJ
C) 3.0 mJ
D) 4.0 mJ
E) 5.0 mJ
---
Initial energy ½ × 4 × 10⁻⁶ × 2500 = 5.0 mJ. Charge 200 μC is shared; common voltage = 200/10 = 20 V. Final energy ½ × 10 × 10⁻⁶ × 400 = 2.0 mJ. Loss = 3.0 mJ, which matches the formula C₁C₂(V₁ − V₂)²/2(C₁ + C₂) = (24/20) × 2500 × 10⁻⁶ = 3.0 mJ. Answer: **C**. The energy is lost as heat and electromagnetic radiation in the connecting wires.
:::

Exam tip: charge is conserved when capacitors are reconnected; energy is not.

## 3. Current electricity

### Drift velocity, resistance and resistivity

Current I = neAv_d, where n is the number density of free electrons. Drift speeds are of the order of 10⁻⁴ m/s. Mobility μ = v_d/E. Resistance R = ρl/A; resistivity ρ depends on the material and temperature, not on the shape. For metals ρ increases with temperature: ρ_T = ρ₀(1 + αΔT). For semiconductors it decreases.

A wire stretched to n times its length (volume constant) has resistance n²R. Colour code for carbon resistors: black 0, brown 1, red 2, orange 3, yellow 4, green 5, blue 6, violet 7, grey 8, white 9; gold tolerance 5%, silver 10%.

### Cells and power

A real cell of emf E and internal resistance r delivering current I has terminal voltage V = E − Ir. When it is being charged, V = E + Ir. Power in an external resistor is P = I²R = V²/R; it is maximum when R = r, with P_max = E²/4r.

- Cells in series: E_total = ΣE, r_total = Σr
- n identical cells in parallel: E_total = E, r_total = r/n

### Kirchhoff's laws

1. **Junction rule:** the sum of currents entering a junction equals the sum leaving (conservation of charge).
2. **Loop rule:** the algebraic sum of potential changes around any closed loop is zero (conservation of energy).

**Wheatstone bridge:** balanced when P/Q = R/S; the galvanometer then carries no current, so the galvanometer arm can be removed. The **metre bridge** uses this with a uniform wire: R/S = l/(100 − l). The **potentiometer** compares emfs (E₁/E₂ = l₁/l₂) and measures internal resistance r = R(l₁/l₂ − 1) without drawing current from the test cell at balance.

:::ornek Example 3 — Kirchhoff's loop rule
Two cells, 6 V (internal resistance 1 Ω) and 4 V (internal resistance 1 Ω), are connected in parallel with like terminals together, and a 2 Ω resistor is connected across them. What is the current through the 2 Ω resistor?
A) 1.0 A
B) 1.5 A
C) 2.0 A
D) 2.5 A
E) 5.0 A
---
Equivalent emf of cells in parallel: E_eq = (E₁/r₁ + E₂/r₂)/(1/r₁ + 1/r₂) = (6 + 4)/2 = 5 V, and r_eq = 0.5 Ω. Current = 5/(2 + 0.5) = 2.0 A. Check by Kirchhoff: let the terminal voltage be V; (6 − V)/1 + (4 − V)/1 = V/2 gives V = 4 V, so I = 4/2 = 2 A. Answer: **C**. Note that the 4 V cell actually carries zero current here.
:::

:::ornek Example 4 — Metre bridge
In a metre bridge, an unknown resistance X is in the left gap and a 30 Ω resistor in the right gap. The balance point is found at 40 cm from the left end. What is X?
A) 12 Ω
B) 18 Ω
C) 20 Ω
D) 45 Ω
E) 75 Ω
---
X/30 = l/(100 − l) = 40/60, so X = 20 Ω. Answer: **C**. 45 Ω results from inverting the ratio. The metre bridge is most sensitive when the balance point is near the middle of the wire.
:::

Exam tip: in circuit problems, first look for a balanced Wheatstone bridge or a symmetry; it often collapses the network in one step.

## 4. Magnetic effects of current and magnetism

### Biot–Savart law and Ampère's law

The field of a current element is dB = (μ₀/4π) I dl × r̂ / r², with μ₀ = 4π × 10⁻⁷ T m A⁻¹.

| Source | Magnetic field |
|---|---|
| Long straight wire | μ₀I/(2πr) |
| Centre of a circular loop | μ₀I/(2R) (N turns: μ₀NI/2R) |
| Axis of a loop | μ₀IR²/[2(R² + x²)^(3/2)] |
| Long solenoid (inside) | μ₀nI |
| Toroid | μ₀NI/(2πr) |

### Force on moving charges and currents

**Lorentz force:** F = q(E + v × B). In a uniform B perpendicular to v, the particle moves in a circle: r = mv/(qB) = p/(qB) = √(2mK)/(qB); period T = 2πm/(qB), independent of speed. This is the basis of the cyclotron. The magnetic force does no work.

Force on a current-carrying wire: F = IL × B. Two parallel wires attract if currents are in the same direction, with force per unit length μ₀I₁I₂/(2πd). A current loop in a field experiences torque τ = NIA × B = m × B.

### Moving coil galvanometer and conversions

Deflection θ = (NAB/k)I. Current sensitivity is NAB/k. To make an **ammeter**, connect a small shunt S = I_g G/(I − I_g) in parallel. To make a **voltmeter**, connect a large resistance R = V/I_g − G in series. An ideal ammeter has zero resistance; an ideal voltmeter has infinite resistance.

### Magnetic materials

- **Diamagnetic** (Bi, Cu, water): χ small and negative; weakly repelled.
- **Paramagnetic** (Al, Na, O₂): χ small and positive; Curie's law χ ∝ 1/T.
- **Ferromagnetic** (Fe, Ni, Co): χ large and positive; domains; above the Curie temperature they become paramagnetic. Soft iron (low retentivity and coercivity) is used for electromagnets and transformer cores; steel for permanent magnets.

:::ornek Example 5 — Charged particle in a magnetic field
An electron is accelerated from rest through 100 V and enters perpendicularly into a uniform magnetic field of 1.0 × 10⁻³ T. Taking √(2m_e e × 100) ≈ 5.4 × 10⁻²⁴ kg m s⁻¹ for its momentum, what is the radius of its path?
A) 1.7 cm
B) 3.4 cm
C) 0.34 cm
D) 17 cm
E) 6.8 cm
---
r = p/(eB) = 5.4 × 10⁻²⁴/(1.6 × 10⁻¹⁹ × 1.0 × 10⁻³) = 3.4 × 10⁻² m = 3.4 cm. (Check of the given momentum: 2 × 9.1 × 10⁻³¹ × 1.6 × 10⁻¹⁹ × 100 ≈ 2.9 × 10⁻⁴⁷, whose square root is about 5.4 × 10⁻²⁴.) Answer: **B**. Errors of a factor of 10 come from not converting the result into centimetres carefully.
:::

:::ornek Example 6 — Galvanometer conversion (I-II-III)
A galvanometer has resistance G. Consider: I. To use it as an ammeter, a low resistance is connected in parallel. II. To use it as a voltmeter, a high resistance is connected in series. III. Converting it to an ammeter of larger range requires a larger shunt resistance. Which are correct?
A) I only
B) II only
C) I and II only
D) II and III only
E) I, II and III
---
I and II are the standard rules. From S = I_g G/(I − I_g), a larger range I needs a **smaller** shunt, so III is false. Answer: **C**.
:::

Exam tip: memorise the five field formulas in the table above; NEET asks them almost every year.

## 5. Electromagnetic induction

### Faraday's and Lenz's laws

Magnetic flux Φ = B·A = BA cosθ (unit weber). Faraday's law: induced emf ε = −N dΦ/dt. **Lenz's law:** the induced current opposes the change that produces it; it is a statement of conservation of energy.

- Motional emf in a rod: ε = Blv; across a rod rotating about one end: ε = ½Bωl²
- Coil rotating in a field: ε = NBAω sinωt, peak NBAω (the AC generator)
- Eddy currents: induced in bulk conductors; used in electromagnetic brakes, induction furnaces and damping of galvanometers; reduced by laminating cores

### Inductance

Self-inductance L: Φ = LI and ε = −L dI/dt. For a long solenoid L = μ₀n²Al. Energy stored U = ½LI². Mutual inductance M: Φ₂ = MI₁. When a current in an LR circuit is switched on, it rises as I = I₀(1 − e^(−t/τ)) with τ = L/R.

:::ornek Example 7 — Rotating rod
A 1 m long conducting rod rotates at 20 rad/s about an axis through one end, perpendicular to a uniform magnetic field of 0.5 T. What emf is induced between its ends?
A) 2.5 V
B) 5 V
C) 10 V
D) 20 V
E) 1.25 V
---
Each element at distance x moves at ωx, so ε = ∫Bωx dx = ½Bωl² = ½ × 0.5 × 20 × 1 = 5 V. Answer: **B**. 10 V forgets the factor ½ that comes from the integration.
:::

:::dikkat Flux versus rate of change of flux
The induced emf depends on dΦ/dt, not on Φ. When the flux is maximum (coil face perpendicular to B in a generator) the emf is zero, and when the flux is zero the emf is maximum. In questions giving Φ(t), always differentiate before substituting t.
:::

Exam tip: when you see a rotating rod, a falling magnet or a sliding bar, write the flux as a function of time first.

## 6. Alternating current

For v = V₀ sin ωt: V_rms = V₀/√2 and the average over a full cycle is zero. AC meters read rms values; the Indian mains supply is 220 V (rms), 50 Hz.

| Element | Reactance | Phase of current |
|---|---|---|
| Resistor | R | in phase with V |
| Inductor | X_L = ωL | lags V by 90° |
| Capacitor | X_C = 1/(ωC) | leads V by 90° |

**Series LCR:** Z = √(R² + (X_L − X_C)²), tanφ = (X_L − X_C)/R. Average power P = V_rms I_rms cosφ, where cosφ = R/Z is the **power factor**. At **resonance** ω₀ = 1/√(LC): X_L = X_C, Z = R, current maximum, power factor 1. The quality factor Q = ω₀L/R measures the sharpness of resonance. In pure L or pure C circuits the current is wattless.

**LC oscillations:** energy oscillates between the capacitor's electric field and the inductor's magnetic field at ω = 1/√(LC).

**Transformer:** V_s/V_p = N_s/N_p; for an ideal transformer V_pI_p = V_sI_s. Losses arise from winding resistance (copper loss), eddy currents, hysteresis and flux leakage. Power is transmitted at high voltage to reduce I²R loss.

:::ornek Example 8 — Resonance frequency
A series LCR circuit has L = 1/π H and C = 25/π μF. At what frequency does resonance occur?
A) 50 Hz
B) 100 Hz
C) 200 Hz
D) 25 Hz
E) 314 Hz
---
LC = (1/π)(25 × 10⁻⁶/π) = 25 × 10⁻⁶/π², so √(LC) = 5 × 10⁻³/π. f₀ = 1/(2π√(LC)) = 1/(2π × 5 × 10⁻³/π) = 1/(10⁻²) = 100 Hz. Answer: **B**. 314 Hz is a value of ω for 50 Hz, a reminder to separate ω from f.
:::

:::ornek Example 9 — Power factor
In a series LCR circuit with R = 40 Ω, X_L = 50 Ω and X_C = 20 Ω, what is the power factor?
A) 0.6
B) 0.75
C) 0.8
D) 1.0
E) 0.5
---
Z = √(40² + 30²) = 50 Ω; cosφ = R/Z = 40/50 = 0.8. Answer: **C**. 0.6 is sinφ; 0.75 is (X_L − X_C)/R, which is tanφ.
:::

:::ornek Example 10 — Transmission (reasoning)
Why is electric power transmitted over long distances at very high voltages?
A) Because high voltage increases the current and hence the power delivered.
B) Because for the same power, a higher voltage means a smaller current and lower I²R loss in the lines.
C) Because transformers work only at high voltages.
D) Because high voltage reduces the resistance of the transmission wires.
E) Because the frequency of AC increases at high voltage.
---
For fixed power P = VI, raising V lowers I, and the loss in a line of resistance R is I²R, which falls as 1/V². Answer: **B**. Resistance depends on the wire, not on the voltage, and frequency is unchanged by a transformer.
:::

Exam tip: in AC questions, draw the phasor triangle (R horizontal, X_L − X_C vertical); Z, cosφ and tanφ follow at once.

## 7. Summary table

| Topic | Key relation | Usual trap |
|---|---|---|
| Gauss's law | Φ = q_enc/ε₀ | outside charges change E but not Φ |
| Capacitor with dielectric | C → KC | Q constant or V constant? |
| Cell | V = E − Ir | emf vs terminal voltage |
| Max power | R = r, E²/4r | assuming 100% efficiency |
| Loop field | μ₀I/2R | confusing with μ₀I/2πr |
| Particle in B | r = mv/qB | what is held equal |
| Ammeter/voltmeter | shunt / series R | larger range needs smaller shunt |
| Induction | ε = −dΦ/dt | using Φ instead of its rate |
| LCR | P = V_rms I_rms cosφ | apparent power vs real power |

:::akilda Key takeaways
- Flux depends only on enclosed charge; the field depends on all charges.
- Decide whether Q or V is constant before touching a capacitor formula.
- Kirchhoff's laws are conservation of charge and of energy.
- Magnetic force does no work; the period in a B field is independent of speed.
- At resonance the circuit behaves as a pure resistor.
:::

## 8. Question types and strategies

**1. Proportionality questions.** "If the distance is halved and the charges doubled..." Write F ∝ q₁q₂/r² and change one factor at a time.

**2. Circuit reduction.** Look for series, parallel and balanced-bridge combinations; then apply Kirchhoff's laws only where needed. Mark the potential of each node; it is often quicker than writing loop equations.

**3. Capacitor networks.** For charged capacitors connected together, conserve charge on isolated plates; never conserve energy.

**4. Conceptual statement items (NEET).** Diamagnetism, Lenz's law, properties of conductors and power factor are tested as "which statement is correct/incorrect". Evaluate every statement separately.

**5. Derivative-based numericals (JEE).** Given Φ(t) or I(t), differentiate, then substitute. Keep track of signs and report magnitudes when asked.

**6. Instruments.** Galvanometer conversions, metre bridge and potentiometer also appear under Experimental Skills in the JEE Main syllabus; learn the formula and the reason each instrument is designed the way it is.

Exam tip: electrostatics and magnetism formulas look alike (1/4πε₀ and μ₀/4π); write the constant explicitly in every step to avoid factor-of-2 or π mistakes.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE (Main) syllabus, Physics units on electrostatics, current electricity, magnetic effects of current and magnetism, electromagnetic induction and alternating current.
- National Medical Commission (NMC) / NTA: NEET (UG) syllabus, Physics.
- NCERT Physics Textbook for Class XII, Part I (Electric Charges and Fields to Alternating Current).
- All examples and questions in this lesson are original and written for Netice Sınav.
:::
