:::bilgi What you will learn
- Magnetic fields of currents from the Biot–Savart law and Ampère's circuital law
- Motion of charged particles in magnetic and crossed fields, the cyclotron and the velocity selector
- Forces and torques on current-carrying conductors and loops, and the moving-coil galvanometer
- Magnetism and matter: bar magnets, the Earth's field and dia-, para- and ferromagnetism
- Electromagnetic induction: Faraday's and Lenz's laws, motional emf, eddy currents, self- and mutual inductance
- Alternating current: phasors, reactance, impedance, LCR resonance, power factor, LC oscillations and transformers
- Displacement current and electromagnetic waves
- How these units are tested in JEE Main, JEE Advanced and NEET-UG, with fourteen solved examples
:::

## 1. Magnetic field of a current: the Biot–Savart law

The field dB produced at a point by a small current element I dl is given by the **Biot–Savart law**:

- dB = (μ₀/4π) I (dl × r̂)/r², with μ₀/4π = 10⁻⁷ T m/A.

The field is perpendicular to both dl and r, and it is zero along the line of the element itself. Its direction follows the right-hand thumb rule: thumb along the current, curled fingers give the field lines.

### Standard results

| Source | Magnetic field |
|---|---|
| Finite straight wire, perpendicular distance d | (μ₀I/4πd)(sinα + sinβ) |
| Infinitely long straight wire | μ₀I/2πd |
| Semi-infinite wire, point opposite its end | μ₀I/4πd |
| Centre of a circular loop of N turns | μ₀NI/2R |
| Axis of a loop, distance x from centre | μ₀NIR²/2(R² + x²)^(3/2) |
| Centre of a circular arc subtending angle θ | μ₀Iθ/4πR |
| Centre of a square loop of side a | 2√2 μ₀I/πa |

The angles α and β are measured at the field point from the perpendicular to the two ends of the wire. Composite shapes (arcs with straight leads, hairpins) are handled by adding the contributions of each piece as vectors; a straight lead whose line passes through the field point contributes nothing.

:::ornek Example 1 — Composite conductor
A long wire is bent into a hairpin: two long straight parallel parts joined by a semicircle of radius R. A current I flows. What is the magnetic field at the centre of the semicircle?
A) μ₀I/4R
B) μ₀I/2πR
C) (μ₀I/4R)(1 + 2/π)
D) (μ₀I/4R)(1 + 1/π)
E) μ₀I/2R
---
Semicircle: μ₀Iπ/4πR = μ₀I/4R. Each straight part is semi-infinite with the centre opposite its end: μ₀I/4πR each, and both point the same way as the semicircle's field. Total = μ₀I/4R + 2μ₀I/4πR = (μ₀I/4R)(1 + 2/π). Answer: **C**. μ₀I/4R counts only the arc; (1 + 1/π) counts only one straight part.
:::

**Exam tip:** In composite-wire questions, list every piece with its own formula and direction before adding; JEE Main typically mixes one arc with one or two straight parts.

## 2. Ampère's circuital law and its applications

Ampère's law states that the line integral of B around any closed loop equals μ₀ times the net current threading the loop:

- ∮ B · dl = μ₀ I_enclosed.

It is always true but useful only when symmetry makes B constant along a chosen loop.

- **Long thick wire of radius R (uniform current):** inside, B = μ₀Ir/2πR² (linear in r); outside, B = μ₀I/2πr. B is maximum at the surface. A hollow pipe has zero field inside.
- **Long solenoid** with n turns per metre: B = μ₀nI inside, uniform and independent of radius; about μ₀nI/2 at the ends; nearly zero outside.
- **Toroid** with N turns: B = μ₀NI/2πr inside the windings, zero in the open space inside and outside the toroid.

With a core of relative permeability μ_r, replace μ₀ by μ₀μ_r.

:::ornek Example 2 — Ampère's law (I, II, III)
A long straight copper pipe (inner radius a, outer radius b) carries a steady current I along its length, spread uniformly through the metal. Consider: I. The field is zero for r < a. II. The field just outside the pipe is μ₀I/2πb. III. The field is maximum on the axis. Which are correct?
A) I only
B) I and II only
C) II and III only
D) III only
E) I, II and III
---
An Amperian circle inside the hollow encloses no current, so B = 0 there (I true). Outside, the whole current is enclosed: B = μ₀I/2πr, which is μ₀I/2πb at the outer surface (II true). III is false: the field on the axis is zero. Answer: **B**.
:::

**Exam tip:** Choose the Amperian loop along a field line (a circle for wires, a rectangle for solenoids) and count only the current that actually pierces the loop.

## 3. Moving charges in magnetic fields

### The Lorentz force

A charge q moving with velocity v in fields E and B feels

- F = q(E + v × B).

The magnetic part qvB sinθ is perpendicular to v, so it does no work and cannot change the speed — only the direction.

### Paths in a uniform field

- v parallel to B: no force, straight line.
- v perpendicular to B: uniform circular motion with r = mv/qB = p/qB = √(2mK)/qB. Period T = 2πm/qB and frequency f = qB/2πm, independent of speed.
- v at angle θ to B: a helix with radius mv sinθ/qB and pitch p = 2πm v cosθ/qB.

For particles accelerated from rest through a potential difference V, K = qV, so r = √(2mV/q)/B. Under the same accelerating voltage, heavier ions follow larger circles: the principle of the mass spectrometer.

### Crossed fields and the cyclotron

In a **velocity selector**, E and B are perpendicular to each other and to the beam. Particles with v = E/B pass undeflected whatever their charge or mass.

In a **cyclotron**, ions spiral outwards between two hollow D-shaped electrodes in a magnetic field, gaining energy each time they cross the gap. The oscillator frequency equals the cyclotron frequency qB/2πm. The final kinetic energy for an extraction radius R is q²B²R²/2m. The scheme fails at relativistic speeds, where the mass effectively increases.

:::ornek Example 3 — Charged particles in a field
A proton and an alpha particle are accelerated from rest through the same potential difference and then enter the same uniform magnetic field perpendicular to it. What is the ratio of the radii of their paths (proton : alpha)?
A) 1 : 2
B) 1 : √2
C) √2 : 1
D) 1 : 1
E) 2 : 1
---
r = √(2mqV)/qB = √(2mV/q)/B, so r ∝ √(m/q). Proton: √(1/1) = 1. Alpha: √(4/2) = √2. Ratio = 1 : √2. Answer: **B**. 1 : 2 would apply if they entered with the same speed (r ∝ m/q), and 2 : 1 if they had the same momentum (r ∝ 1/q). Read carefully whether speed, momentum or kinetic energy is equal.
:::

:::dikkat The magnetic force does no work
Because F = qv × B is always perpendicular to v, the kinetic energy of a charge moving only in a magnetic field never changes. Options saying a magnetic field "accelerates the particle to higher speed" are wrong; in a cyclotron the energy comes from the electric field across the gap.
:::

**Exam tip:** Write r = p/qB and then decide which quantity — speed, momentum, kinetic energy or accelerating voltage — is common to the particles; each gives a different proportionality.

## 4. Forces and torques on current-carrying conductors

### Force on a wire

A straight wire of length l carrying current I in a uniform field B feels F = I l × B, magnitude BIl sinθ, direction by Fleming's left-hand rule. For a wire of any shape in a uniform field, the force equals that on a straight wire joining its ends; a closed loop feels zero net force in a uniform field.

**Parallel wires:** F/L = μ₀I₁I₂/2πd. Currents in the same direction attract; opposite currents repel.

### Torque on a current loop

A planar loop of N turns, area A and current I has **magnetic dipole moment** m = NIA, directed along the normal by the right-hand rule. In a uniform field:

- τ = m × B, magnitude NIAB sinθ (θ between the normal and B);
- potential energy U = −m · B = −mB cosθ;
- stable equilibrium at θ = 0, unstable at θ = 180°; work to turn it from 0 to 180° is 2mB.

### Moving-coil galvanometer

A rectangular coil in a radial field (produced by concave poles and a soft-iron core) feels a torque NIAB balanced by the spring's restoring torque kφ, so φ = (NAB/k) I: the deflection is proportional to the current. Current sensitivity is NAB/k; voltage sensitivity is NAB/kG. More turns raise current sensitivity but also G.

- **Ammeter:** a small shunt S = I_gG/(I − I_g) in parallel.
- **Voltmeter:** a large resistance R = V/I_g − G in series.

:::ornek Example 4 — Galvanometer conversion
A galvanometer of resistance 50 Ω deflects fully at 2 mA. It is converted into an ammeter of range 0–1 A. What is the resistance of the resulting ammeter, to two significant figures?
A) 0.10 Ω
B) 0.050 Ω
C) 50 Ω
D) 0.20 Ω
E) 25 Ω
---
Shunt S = I_gG/(I − I_g) = 2 × 10⁻³ × 50/0.998 ≈ 0.1002 Ω. The ammeter's resistance is G in parallel with S: 50 × 0.1002/50.1 ≈ 0.10 Ω. Answer: **A**. Since S ≪ G, the parallel combination is practically S. 50 Ω is the galvanometer alone, and 0.050 Ω halves the result by mistake.
:::

**Exam tip:** NEET favours ammeter–voltmeter conversions and sensitivity statements; JEE Main favours torque on loops and forces between wires, often with vector directions to be decided.

## 5. Magnetism and matter

### Bar magnets and the Earth

A bar magnet behaves like a solenoid with dipole moment m. Its field at a large distance r is 2μ₀m/4πr³ on the axis and μ₀m/4πr³ on the equatorial line (half as large, opposite in direction). Magnetic field lines are closed loops: there are no isolated magnetic poles, and Gauss's law for magnetism states that the net magnetic flux through any closed surface is zero.

The Earth's field is described by three elements: **declination** (angle between geographic and magnetic meridians), **dip** or inclination δ (angle of the field below the horizontal) and the **horizontal component** B_H. With B_V the vertical component, tanδ = B_V/B_H and B = √(B_H² + B_V²). Dip is 0° at the magnetic equator and 90° at the magnetic poles.

### Magnetic properties of materials

Magnetisation M is the magnetic moment per unit volume; magnetic intensity H = B/μ₀ − M. Susceptibility χ = M/H, and μ_r = 1 + χ.

| Type | χ | Behaviour | Examples |
|---|---|---|---|
| Diamagnetic | small, negative | weakly repelled, move to weaker field | Bi, Cu, water, superconductors (χ = −1) |
| Paramagnetic | small, positive | weakly attracted; χ ∝ 1/T (Curie's law) | Al, Na, O₂ |
| Ferromagnetic | large, positive | strongly attracted; domains; hysteresis | Fe, Co, Ni |

Above its **Curie temperature** a ferromagnet becomes paramagnetic. The hysteresis loop gives retentivity (residual B when H = 0) and coercivity (reverse H needed to demagnetise). Permanent magnets need high retentivity and high coercivity (steel, alnico); electromagnet and transformer cores need high permeability and a narrow loop (soft iron) to keep hysteresis loss small.

:::ornek Example 5 — Matching materials
Match the material with its property. P: soft iron; Q: steel; R: bismuth; S: aluminium. 1: small negative susceptibility; 2: narrow hysteresis loop, used in transformer cores; 3: susceptibility falls as temperature rises (Curie's law); 4: high coercivity, used in permanent magnets.
A) P–2, Q–4, R–1, S–3
B) P–4, Q–2, R–1, S–3
C) P–2, Q–4, R–3, S–1
D) P–2, Q–1, R–4, S–3
E) P–3, Q–4, R–1, S–2
---
Soft iron: narrow loop, low hysteresis loss (2). Steel: high coercivity and retentivity, permanent magnets (4). Bismuth: diamagnetic, χ < 0 (1). Aluminium: paramagnetic, Curie's law (3). Answer: **A**.
:::

**Exam tip:** NEET frequently asks which material suits a permanent magnet versus a transformer core, and the sign and temperature dependence of χ; memorise the table above.

## 6. Electromagnetic induction

### Faraday's and Lenz's laws

Magnetic flux through a surface: Φ = B · A = BA cosθ (unit weber). Whenever the flux linked with a circuit changes, an emf is induced:

- ε = −N dΦ/dt.

The minus sign is **Lenz's law**: the induced current flows in the direction that opposes the change of flux that produced it. Lenz's law is a consequence of energy conservation — if the induced current aided the change, a small push would grow without limit.

The flux can change because B changes, the area changes, or the orientation changes. The induced charge that flows through a circuit of resistance R is Δq = NΔΦ/R, independent of how fast the flux changes.

### Motional emf

A rod of length l moving with velocity v perpendicular to B develops ε = Blv between its ends, because the magnetic force on its free electrons separates charge. Important variants:

- Rod on rails with resistance R: current Blv/R, retarding force B²l²v/R; under a constant pull F the rod reaches terminal speed FR/B²l².
- Rod rotating about one end with angular speed ω in a field parallel to the axis: ε = ½BωL².
- Coil of N turns rotating in a uniform field: ε = NBAω sinωt — the AC generator, with peak emf NBAω.

### Eddy currents

Changing flux through a bulk conductor induces circulating eddy currents. They cause heating and damping. Useful applications: electromagnetic damping of galvanometers, magnetic braking in trains, induction furnaces and cooktops, and speedometers. They are reduced in transformer cores by lamination.

:::ornek Example 6 — Induced charge
A circular coil of 100 turns and area 0.01 m² has a total resistance of 5 Ω. It lies perpendicular to a uniform field of 0.5 T and is pulled out of the field completely. How much charge flows through the coil?
A) 0.001 C
B) 0.1 C
C) 0.5 C
D) 1.0 C
E) 0.05 C
---
Δq = NΔΦ/R = 100 × (0.5 × 0.01)/5 = 100 × 0.005/5 = 0.1 C. Answer: **B**. The time taken does not matter: pulling quickly gives a larger current for a shorter time. 0.5 C forgets to divide by R, and 0.001 C ignores the number of turns.
:::

:::ornek Example 7 — Rod on rails with gravity
A horizontal conducting rod of mass 0.1 kg and length 0.5 m slides down two smooth vertical rails joined at the top by a 1 Ω resistor. A horizontal uniform field of 1 T is perpendicular to the plane of the rails. What is the terminal speed of the rod? (g = 10 m/s²; ignore other resistances)
A) 1 m/s
B) 2 m/s
C) 4 m/s
D) 8 m/s
E) 0.4 m/s
---
At terminal speed the magnetic force balances gravity: B²l²v/R = mg, so v = mgR/B²l² = 0.1 × 10 × 1/(1 × 0.25) = 4 m/s. Answer: **C**. 2 m/s uses l instead of l²; 1 m/s forgets the length altogether. At terminal speed the power mgv = 4 W is dissipated as Joule heat ε²/R = (Blv)²/R = 2²/1 = 4 W, a good check.
:::

**Exam tip:** For every induction problem state which of B, A or θ changes, apply ε = −dΦ/dt, and then use Lenz's law for direction. JEE Advanced adds mechanics: write F = ma with the magnetic force B²l²v/R included.

## 7. Self-inductance, mutual inductance and LR circuits

### Self-inductance

The flux linked with a coil is proportional to its own current: NΦ = LI. A changing current induces a back emf ε = −L dI/dt that opposes the change — inductance is electrical inertia. Unit: henry (H).

- Long solenoid: L = μ₀n²Al = μ₀N²A/l (multiplied by μ_r with a core).
- Energy stored: U = ½LI²; energy density in a magnetic field u = B²/2μ₀.

### Mutual inductance

The flux linked with coil 2 due to current in coil 1: N₂Φ₂ = MI₁, and ε₂ = −M dI₁/dt. M is the same for both coils (reciprocity) and M = k√(L₁L₂), with coupling coefficient k ≤ 1.

- Two coaxial solenoids (inner area A, n₁ and n₂ turns per metre, common length l): M = μ₀n₁n₂Al.
- Small loop of radius r at the centre of a large coplanar loop of radius R: M = μ₀πr²/2R.

### Growth and decay of current in an LR circuit

When a battery E is switched on in a series LR circuit, I = (E/R)(1 − e^(−t/τ)) with time constant τ = L/R. After one τ the current reaches 63 % of its final value; after about 5τ it is practically steady. On removing the battery (and closing the circuit through R), I = I₀e^(−t/τ). Just after switching on, an inductor behaves like an open circuit; in steady state it behaves like a plain wire.

:::ornek Example 8 — Inductor at the instant of switching
In a circuit, a 6 Ω resistor in series with a 0.3 H inductor is connected in parallel with a 3 Ω resistor, and the combination is connected through a switch to a 12 V battery of negligible internal resistance. What is the current drawn from the battery just after the switch is closed, and long after?
A) 4 A and 6 A
B) 6 A and 4 A
C) 4 A and 4 A
D) 2 A and 6 A
E) 0 A and 6 A
---
At t = 0 the inductor allows no current, so its branch carries nothing: current = 12/3 = 4 A. Long after, the inductor acts as a wire: both branches conduct, 12/3 + 12/6 = 4 + 2 = 6 A. Answer: **A**. 0 A wrongly assumes the inductor blocks the whole circuit; 6 A and 4 A reverses the two instants.
:::

**Exam tip:** Remember the two limits: an uncharged capacitor acts as a short circuit and an inductor as an open circuit at t = 0; at steady DC the roles reverse. Most JEE transient questions can be answered from these limits and τ.

## 8. Alternating current

### rms values and phasors

For v = V₀ sinωt, the mean over a cycle is zero, so we use rms values: V_rms = V₀/√2, I_rms = I₀/√2. Meters read rms values; Indian mains is 230 V (rms) at 50 Hz, with peak value about 325 V. The mean over a half-cycle is 2V₀/π.

A **phasor** is a rotating vector whose projection gives the instantaneous value. Phase relations:

| Element | Opposition | Phase of current |
|---|---|---|
| Resistor R | R | in phase with voltage |
| Inductor L | X_L = ωL | lags by 90° |
| Capacitor C | X_C = 1/ωC | leads by 90° |

### Series LCR circuit

- Impedance Z = √(R² + (X_L − X_C)²); I = V/Z.
- Phase: tanφ = (X_L − X_C)/R. If X_L > X_C the circuit is inductive (current lags); if X_C > X_L it is capacitive (current leads).
- Average power P = V_rms I_rms cosφ = I_rms²R. cosφ = R/Z is the **power factor**.
- Pure L or C: cosφ = 0, no average power. The component I sinφ is the **wattless current**.

### Resonance

At ω₀ = 1/√(LC), X_L = X_C: Z = R (minimum), current is maximum and in phase with the voltage, and the power factor is 1. The **quality factor** Q = ω₀L/R = (1/R)√(L/C) measures sharpness; the bandwidth is Δω = R/L = ω₀/Q. At resonance the voltages across L and C are each Q times the source voltage but cancel each other. Radio tuning uses series resonance.

:::ornek Example 9 — LCR phasor calculation
A series circuit has R = 40 Ω, an inductor of reactance 60 Ω and a capacitor of reactance 30 Ω, connected to 250 V (rms). What are the current and the phase relation?
A) 5 A, current leads by 37°
B) 5 A, current lags by 37°
C) 2.5 A, current lags by 53°
D) 6.25 A, in phase
E) 3.85 A, current lags by 37°
---
Z = √(40² + (60 − 30)²) = √(1600 + 900) = 50 Ω, I = 250/50 = 5 A. tanφ = 30/40 = 0.75, φ ≈ 37°; X_L > X_C, so the circuit is inductive and the current lags. Answer: **B**. 6.25 A = 250/40 assumes resonance; 3.85 A uses X_L + X_C = 90 Ω instead of their difference.
:::

:::ornek Example 10 — Resonance and bandwidth
A series LCR circuit with L = 20 mH, C = 50 μF and R = 4 Ω is connected to a variable-frequency source. What are the resonant angular frequency and the quality factor?
A) 1000 rad/s and 5
B) 1000 rad/s and 50
C) 159 rad/s and 5
D) 500 rad/s and 5
E) 1000 rad/s and 0.2
---
ω₀ = 1/√(LC) = 1/√(20 × 10⁻³ × 50 × 10⁻⁶) = 1/√(10⁻⁶) = 1000 rad/s. Q = ω₀L/R = 1000 × 0.02/4 = 5. Answer: **A**. 159 is the resonant frequency in hertz, not rad/s; 0.2 inverts Q. The bandwidth is R/L = 200 rad/s.
:::

### LC oscillations

A charged capacitor connected across an inductor (no resistance) makes charge oscillate: q = q₀ cos ω₀t with ω₀ = 1/√(LC). Energy passes back and forth between the capacitor (q²/2C) and the inductor (½LI²); the total stays q₀²/2C and the maximum current is I₀ = q₀ω₀. This is the electrical analogue of a mass on a spring: L ↔ m, 1/C ↔ k.

### AC generator and transformer

A coil rotating in a field produces ε = NBAω sinωt. A **transformer** uses mutual induction between two coils on a common laminated core:

- V_s/V_p = N_s/N_p, and for an ideal transformer I_p/I_s = N_s/N_p (power conserved).
- Losses: copper (I²R) loss, eddy-current loss (reduced by lamination), hysteresis loss (soft iron core), and flux leakage.
- Power is transmitted at high voltage and low current to reduce I²R loss in the lines; it is stepped down near consumers.

:::dikkat Transformers and DC
A transformer works only with changing current. Connected to a steady DC supply, the flux is constant, no emf is induced in the secondary, and the primary — having small resistance — may draw a dangerously large current. Options claiming that a transformer "steps up DC voltage" are wrong.
:::

:::dikkat rms or peak?
Formulas for power and meter readings use rms values; amplitude questions use peak values. Mixing them gives wrong factors of √2 or 2. Likewise, X_L = ωL needs ω = 2πf in rad/s, not f in hertz.
:::

**Exam tip:** In LCR questions, compute X_L − X_C first; its sign tells you whether the current leads or lags, and its size gives Z, I, φ and power in quick succession.

## 9. Displacement current and electromagnetic waves

### Displacement current

Ampère's law in its original form gives inconsistent answers for a charging capacitor: a surface passing between the plates encloses no conduction current. Maxwell added the **displacement current** i_d = ε₀ dΦ_E/dt, so that

- ∮ B · dl = μ₀(i_c + ε₀ dΦ_E/dt).

Between the plates of a charging capacitor i_d equals the conduction current in the wires, and it produces a magnetic field just like a real current.

### Electromagnetic waves

Accelerated charges radiate electromagnetic waves: mutually perpendicular oscillating E and B fields, in phase, both perpendicular to the direction of travel (transverse waves). In vacuum:

- c = 1/√(μ₀ε₀) ≈ 3 × 10⁸ m/s and E₀/B₀ = c.
- In a medium v = 1/√(με) = c/n.
- The average energy density is shared equally between the electric and magnetic fields; the waves carry energy and momentum and exert radiation pressure.
- They need no medium.

### The electromagnetic spectrum

| Band | Typical source | Typical use |
|---|---|---|
| Radio waves | oscillating currents in antennas | broadcasting, communication |
| Microwaves | klystrons, magnetrons | radar, microwave ovens |
| Infrared | hot bodies, molecular vibrations | remote controls, thermal imaging |
| Visible | electronic transitions in atoms | vision |
| Ultraviolet | very hot bodies, arcs | sterilisation; absorbed by ozone |
| X-rays | electrons hitting metal targets | medical imaging |
| Gamma rays | nuclear transitions | cancer treatment |

Wavelength decreases and frequency increases from radio to gamma.

:::ornek Example 11 — EM wave fields
The magnetic field of a plane electromagnetic wave in vacuum is B_y = 2 × 10⁻⁸ sin(0.5 × 10³ x + 1.5 × 10¹¹ t) T. Consider: I. The wave travels along −x. II. Its wavelength is about 1.26 cm. III. The amplitude of its electric field is 6 V/m. Which are correct?
A) I only
B) I and II only
C) II and III only
D) I and III only
E) I, II and III
---
The argument kx + ωt indicates travel along −x (I true). λ = 2π/k = 2π/500 ≈ 0.0126 m = 1.26 cm (II true). E₀ = cB₀ = 3 × 10⁸ × 2 × 10⁻⁸ = 6 V/m (III true). Check: ω/k = 1.5 × 10¹¹/500 = 3 × 10⁸ m/s = c. Answer: **E**. This wavelength lies in the microwave region.
:::

:::ornek Example 12 — Displacement current with numbers
A parallel-plate capacitor with circular plates of area 0.02 m² is being charged so that the electric field between the plates rises at 10¹² V/(m s). What is the displacement current? (ε₀ = 8.85 × 10⁻¹² F/m)
A) 0.177 A
B) 8.85 A
C) 0.0885 A
D) 1.77 A
E) 17.7 A
---
i_d = ε₀ dΦ_E/dt = ε₀ A dE/dt = 8.85 × 10⁻¹² × 0.02 × 10¹² = 0.177 A. Answer: **A**. 8.85 A forgets the area.
:::

**Exam tip:** NEET regularly asks the order, sources and uses of the EM spectrum; JEE Main asks wave equations — read k and ω from the argument, then use c = ω/k and E₀ = cB₀.

## 10. Summary table and key ideas

| Quantity | Key result |
|---|---|
| Long wire / loop centre / solenoid | μ₀I/2πd ; μ₀I/2R ; μ₀nI |
| Charge in B | r = mv/qB, f = qB/2πm |
| Force between wires | μ₀I₁I₂/2πd per metre |
| Torque on loop | NIAB sinθ |
| Induced emf | −N dΦ/dt ; Blv ; ½BωL² |
| Inductor energy | ½LI² |
| LR growth | (E/R)(1 − e^(−tR/L)) |
| Impedance | √(R² + (X_L − X_C)²) |
| Resonance | ω₀ = 1/√(LC), Q = ω₀L/R |
| EM wave | c = 1/√(μ₀ε₀) = E₀/B₀ |

:::akilda Remember
- Right-hand thumb rule for fields of currents; Fleming's left-hand rule for forces on currents.
- Magnetic force does no work; cyclotron frequency is independent of speed.
- Like currents attract; θ in τ = NIAB sinθ is measured from the normal.
- Lenz's law is energy conservation; induced charge NΔΦ/R does not depend on time.
- Inductor: open circuit at the instant of switching, plain wire in steady DC.
- Current leads in C, lags in L; at resonance Z = R and cosφ = 1.
- Ideal transformer conserves power; it does not work on DC.
- EM waves are transverse, E ⊥ B, E₀ = cB₀; spectrum radio → gamma by decreasing wavelength.
:::

**Exam tip:** In the last week, practise one composite-wire field, one rod-on-rails problem and one LCR phasor calculation every day; together they cover most of the marks from these units.

## 11. Exam preparation: question types and strategies

NTA lists this material as "Magnetic effects of current and magnetism", "Electromagnetic induction and alternating currents" and "Electromagnetic waves" (NCERT Class 12); NEET-UG uses the same chapters.

### Typical question types

1. **Field calculation:** composite wires, loops, solenoids, thick conductors; superposition with directions.
2. **Charged-particle motion:** radius, period, pitch, velocity selector, comparison of particles with equal speed, momentum or energy.
3. **Statement-based and assertion–reason:** "magnetic force changes kinetic energy" (false), "transformer works on DC" (false), "paramagnetic susceptibility rises with temperature" (false).
4. **Matching lists:** materials and properties, circuit elements and phase relations, spectrum bands and uses.
5. **Induction with mechanics (JEE Main/Advanced):** rods on rails, falling loops, terminal speed, energy balance.
6. **AC circuits:** impedance, phase, power factor, resonance, Q, voltages across components; transformer efficiency.
7. **Numerical-value items:** emf, charge, current after a time constant, resonant frequency.

### Strategies

- Draw the geometry and mark directions before using any formula; most errors in magnetism are sign or direction errors.
- For induction, write the flux as a function of time first; then differentiate.
- In AC, separate rms and peak values and angular frequency (rad/s) from frequency (Hz).
- Check energy: mechanical power in = electrical power out in generator-type problems.

**Exam tip:** When options differ only by a factor of 2, √2 or 2π, the question is testing one specific idea (rms versus peak, ω versus f, half versus full solenoid field); identify it before you calculate.

:::dayanak Sources
- NCERT Physics Textbook for Class 12, Part I: "Moving Charges and Magnetism", "Magnetism and Matter", "Electromagnetic Induction", "Alternating Current" and "Electromagnetic Waves"
- National Testing Agency (NTA), JEE Main Physics syllabus: units on magnetic effects of current and magnetism, electromagnetic induction and alternating currents, and electromagnetic waves
- NTA, NEET-UG Physics syllabus (same NCERT chapters)
- JEE Advanced Physics syllabus (magnetism, induction, AC circuits), published by the organising IIT
- All examples and questions are original and written for practice; they are not taken from past papers.
:::
