:::bilgi What you will learn
- Ray optics: reflection by spherical mirrors, refraction, total internal reflection, lenses, prisms and optical instruments
- Wave optics: Huygens' principle, interference (Young's double slit), single-slit diffraction and polarisation
- Electromagnetic waves and the electromagnetic spectrum
- Dual nature of radiation and matter: photoelectric effect and de Broglie waves
- Atoms and nuclei: Bohr model, hydrogen spectrum, nuclear size, binding energy and radioactivity
- Semiconductor electronics: doping, p-n junction, rectifiers, Zener diode and logic gates
:::

## 1. Ray optics: mirrors and refraction

Optics and modern physics are high-scoring units in both JEE Main and NEET-UG because most questions are short and formula-based. The NTA syllabus lists Optics, Electromagnetic Waves, Dual Nature of Matter and Radiation, Atoms and Nuclei, and Electronic Devices as separate units. This lesson covers all of them.

### Sign convention and spherical mirrors

Use the **New Cartesian sign convention**: all distances are measured from the pole; distances in the direction of the incident light are positive, those against it are negative; heights above the principal axis are positive. With the object on the left, u is always negative, f is negative for a concave mirror and positive for a convex mirror.

- Mirror formula: 1/v + 1/u = 1/f, with f = R/2
- Magnification: m = h'/h = −v/u (negative m means inverted, real image)

| Object position (concave mirror) | Image |
|---|---|
| At infinity | at F, real, highly diminished |
| Beyond C | between F and C, real, inverted, diminished |
| At C | at C, real, inverted, same size |
| Between C and F | beyond C, real, inverted, magnified |
| At F | at infinity |
| Between F and P | behind the mirror, virtual, erect, magnified |

A **convex mirror** always forms a virtual, erect and diminished image between P and F; that is why it is used as a rear-view mirror.

:::ornek Example 1 — Convex mirror
An object is placed 20 cm in front of a convex mirror of focal length 20 cm. Which describes the image?
A) Real, inverted, at 20 cm in front of the mirror
B) Virtual, erect, half the size, 10 cm behind the mirror
C) Virtual, erect, twice the size, 40 cm behind the mirror
D) At infinity
E) Virtual, erect, same size, 20 cm behind the mirror
---
With u = −20 cm and f = +20 cm: 1/v = 1/f − 1/u = 1/20 + 1/20 = 1/10, so v = +10 cm (behind the mirror). m = −v/u = −10/(−20) = +0.5. Answer: **B**. "At infinity" is the result for a concave mirror with the object at F; for a convex mirror the image is always virtual and diminished.
:::

### Refraction and total internal reflection

Snell's law: μ₁ sin i = μ₂ sin r. Refractive index μ = c/v. Frequency does not change on refraction; wavelength and speed do (λ_medium = λ/μ).

- Apparent depth = real depth/μ (near-normal viewing); shift = t(1 − 1/μ)
- Critical angle: sin C = 1/μ (denser to rarer)
- Total internal reflection: light travels from the denser to the rarer medium and i > C; applications include optical fibres, the sparkle of diamond (C ≈ 24°), mirages and totally reflecting prisms

### Lenses

Lens formula: 1/v − 1/u = 1/f; magnification m = v/u. **Lens-maker's formula:** 1/f = (μ_rel − 1)(1/R₁ − 1/R₂), where μ_rel = μ_lens/μ_surrounding. Power P = 1/f (f in metres), unit dioptre (D). For thin lenses in contact, P = P₁ + P₂. A lens immersed in a liquid of higher refractive index than its own changes its nature (a convex lens diverges).

:::ornek Example 2 — Lens, same-size image
A convex lens forms a real image of the same size as the object on a screen. The distance between object and screen is 80 cm. What is the focal length?
A) 10 cm
B) 20 cm
C) 40 cm
D) 80 cm
E) 160 cm
---
Same size real image means m = −1, so |u| = |v| = 40 cm, i.e. the object is at 2f. Then 1/40 + 1/40 = 1/f gives f = 20 cm. Answer: **B**. In general the minimum object–screen distance for a real image with a convex lens is 4f.
:::

### Prism and dispersion

For a prism of angle A, r₁ + r₂ = A and the deviation δ = i + e − A. At minimum deviation i = e and r₁ = r₂ = A/2, giving μ = sin[(A + δ_m)/2]/sin(A/2). For a thin prism δ = (μ − 1)A. Because μ is greater for violet than for red, white light disperses into a spectrum; angular dispersion = (μ_v − μ_r)A.

### Optical instruments

- Simple microscope: M = 1 + D/f (image at near point D = 25 cm), or D/f (image at infinity)
- Compound microscope: M ≈ (L/f_o)(D/f_e) for final image at infinity
- Astronomical telescope (normal adjustment): M = f_o/f_e, tube length f_o + f_e
- Defects of vision: myopia corrected with a concave lens, hypermetropia with a convex lens, presbyopia with bifocals, astigmatism with cylindrical lenses

:::ornek Example 3 — Simple microscope
A convex lens of focal length 5 cm is used as a magnifying glass, with the final image formed at the near point (25 cm). What is its magnifying power?
A) 5
B) 6
C) 4
D) 25
E) 125
---
M = 1 + D/f = 1 + 25/5 = 6. Answer: **B**. If the image were at infinity (relaxed eye), M = D/f = 5. The values 25 and 125 do not follow from any standard formula.
:::

:::dikkat Sign convention slips
Most wrong answers in mirror and lens problems come from signs. Write u, v and f with their signs before substituting, and check the nature of the image at the end: a negative m means real and inverted; a positive m means virtual and erect. Remember that the lens formula has a minus sign (1/v − 1/u) while the mirror formula has a plus sign.
:::

Exam tip: memorise the image table for a concave mirror; many NEET questions can be answered without any calculation.

## 2. Wave optics

### Huygens' principle and interference

Every point on a wavefront acts as a source of secondary wavelets; the new wavefront is their forward envelope. Huygens' principle explains reflection and refraction and gives μ = v₁/v₂.

**Young's double-slit experiment (YDSE):** coherent sources produce bright fringes where the path difference is nλ and dark fringes where it is (2n − 1)λ/2. Fringe width β = λD/d. All fringes have equal width. Immersing the set-up in a liquid of index μ reduces β to β/μ.

- Resultant intensity I = I₁ + I₂ + 2√(I₁I₂) cosφ
- I_max/I_min = (√I₁ + √I₂)²/(√I₁ − √I₂)²
- A thin film of thickness t and index μ placed over one slit shifts the pattern by (μ − 1)tD/d towards that slit

:::ornek Example 4 — Fringe shift in YDSE
In a YDSE using light of wavelength 600 nm, a thin transparent sheet of refractive index 1.5 and thickness 6 μm is placed in front of one slit. By how many fringes does the central maximum shift?
A) 2
B) 3
C) 5
D) 10
E) 15
---
Extra optical path = (μ − 1)t = 0.5 × 6 × 10⁻⁶ = 3 × 10⁻⁶ m. Number of fringes shifted = 3 × 10⁻⁶/600 × 10⁻⁹ = 5. Answer: **C**. 10 is t/λ, obtained by forgetting the (μ − 1) factor.
:::

### Diffraction

For a single slit of width a, minima occur at a sinθ = nλ (n = 1, 2, …). The central maximum is twice as wide as the others: angular width 2λ/a and linear width 2λD/a. Diffraction becomes noticeable when the obstacle or aperture is comparable to the wavelength. The resolving power of a telescope increases with aperture diameter; the limit of resolution is about 1.22λ/D.

### Polarisation

Polarisation shows that light is a **transverse** wave; sound in air cannot be polarised. Malus's law: I = I₀cos²θ. Unpolarised light through one polariser loses half its intensity. **Brewster's law:** tan i_B = μ; at this angle the reflected light is completely plane-polarised and the reflected and refracted rays are perpendicular. Polaroids are used in sunglasses and 3D cinema.

:::dikkat Interference versus diffraction widths
In YDSE all bright fringes have the same width β = λD/d (d is slit separation). In single-slit diffraction the central maximum has width 2λD/a (a is slit width) and is twice as wide as the secondary maxima. Mixing d and a, or forgetting the factor 2, are the usual errors.
:::

Exam tip: if a question changes the medium, wavelength or slit separation, use proportionality: β ∝ λD/d.

## 3. Electromagnetic waves

Maxwell added the **displacement current** I_d = ε₀ dΦ_E/dt to Ampère's law, which predicted electromagnetic waves. In vacuum they travel at c = 1/√(μ₀ε₀) = 3 × 10⁸ m/s. E and B oscillate in phase, perpendicular to each other and to the direction of propagation, with E₀ = cB₀. They carry energy and momentum and need no medium.

| Radiation | Typical source or use |
|---|---|
| Gamma rays | nuclear decay; cancer treatment |
| X-rays | sudden deceleration of fast electrons; medical imaging |
| Ultraviolet | Sun, arc lamps; absorbed by ozone; sterilisation |
| Visible | 400–700 nm (approximately) |
| Infrared | hot bodies; remote controls, greenhouse effect |
| Microwaves | radar, microwave ovens |
| Radio waves | broadcasting, mobile communication |

Exam tip: NEET often asks for the order of wavelengths or frequencies and for one use of each band; learn the table in both directions.

## 4. Dual nature of radiation and matter

### Photoelectric effect

Light of frequency ν ejects electrons from a metal only if hν ≥ φ (the work function). Einstein's equation: K_max = hν − φ = eV₀, where V₀ is the stopping potential. Observations:

1. There is a threshold frequency ν₀ = φ/h below which no emission occurs, however intense the light.
2. K_max increases linearly with frequency and does not depend on intensity.
3. The photocurrent (number of electrons per second) is proportional to intensity.
4. Emission is practically instantaneous.

A graph of V₀ against ν is a straight line of slope h/e with intercept ν₀ on the frequency axis; the slope is the same for every metal.

A useful constant: hc ≈ 1240 eV nm, so a photon of wavelength λ (in nm) has energy 1240/λ eV.

:::ornek Example 5 — Photoelectric graph (assertion–reason)
Assertion: Graphs of stopping potential against frequency for two different metals are parallel straight lines. Reason: The slope of the graph equals h/e, which does not depend on the metal.
A) Both assertion and reason are true, and the reason correctly explains the assertion.
B) Both are true, but the reason does not explain the assertion.
C) The assertion is true, but the reason is false.
D) The assertion is false, but the reason is true.
E) Both are false.
---
From eV₀ = hν − φ, V₀ = (h/e)ν − φ/e. The slope h/e is universal; only the intercept (threshold frequency) changes from metal to metal. So the lines are parallel and the reason explains why. Answer: **A**.
:::

### de Broglie waves

Matter has wave properties: λ = h/p = h/mv = h/√(2mK). For a charge q accelerated through V, λ = h/√(2mqV); for an electron λ ≈ 1.227/√V nm. The Davisson–Germer experiment confirmed electron diffraction from a nickel crystal.

:::ornek Example 6 — Photon versus electron
A photon and an electron have the same de Broglie wavelength of 1 nm. Which statement is correct?
A) They have the same energy.
B) They have the same momentum, but the photon has much more energy.
C) The electron has more energy and more momentum.
D) The photon has more momentum but less energy.
E) They have the same speed.
---
Equal wavelengths mean equal momenta (p = h/λ). The photon's energy is pc ≈ 1240 eV, while the electron's kinetic energy is p²/2m ≈ 1.5 eV. Answer: **B**. The photon always travels at c, so their speeds differ.
:::

Exam tip: when comparing de Broglie wavelengths, rewrite λ in terms of whatever is equal (speed, momentum, kinetic energy or accelerating voltage).

## 5. Atoms and nuclei

### Bohr model of hydrogen

Postulates: stationary orbits with angular momentum mvr = nh/2π; radiation only on jumping between orbits, hν = E_i − E_f. Results for hydrogen-like atoms:

- r_n = 0.529 n²/Z Å
- v_n = 2.18 × 10⁶ Z/n m/s
- E_n = −13.6 Z²/n² eV

| Series | Lower level | Region |
|---|---|---|
| Lyman | n = 1 | ultraviolet |
| Balmer | n = 2 | visible (and near UV) |
| Paschen | n = 3 | infrared |
| Brackett | n = 4 | infrared |
| Pfund | n = 5 | infrared |

From level n, the maximum number of spectral lines in a sample is n(n − 1)/2.

:::ornek Example 7 — Spectral lines
Hydrogen atoms are excited to the n = 4 level. How many different spectral lines can be emitted as they return to the ground state?
A) 3
B) 4
C) 6
D) 10
E) 12
---
Number of lines = n(n − 1)/2 = 4 × 3/2 = 6: 4→3, 4→2, 4→1, 3→2, 3→1, 2→1. Answer: **C**. 3 counts only the transitions from one atom moving step by step.
:::

### Nuclei

Nuclear radius R = R₀A^(1/3) with R₀ ≈ 1.2 fm, so nuclear density is independent of A. The **mass defect** Δm = [Zm_p + (A − Z)m_n] − M gives the binding energy BE = Δm c²; 1 u corresponds to 931.5 MeV. The binding energy per nucleon is about 8.8 MeV near A = 56. Fission of heavy nuclei and fusion of light nuclei both release energy. Nuclear forces are short-range, strong and charge-independent.

### Radioactivity

N = N₀e^(−λt); half-life T½ = 0.693/λ; mean life τ = 1/λ. After n half-lives, N = N₀/2ⁿ. Activity A = λN, measured in becquerel (1 Bq = 1 decay/s; 1 Ci = 3.7 × 10¹⁰ Bq). In α decay A falls by 4 and Z by 2; in β⁻ decay Z rises by 1; γ decay changes neither.

:::ornek Example 8 — Binding energy
The mass defect of a deuteron (²H) is 0.0024 u. What is its binding energy approximately? (1 u = 931.5 MeV)
A) 1.12 MeV
B) 2.24 MeV
C) 4.48 MeV
D) 0.0024 MeV
E) 931.5 MeV
---
BE = 0.0024 × 931.5 ≈ 2.24 MeV. Answer: **B**. 1.12 MeV is the binding energy per nucleon (divided by 2 nucleons).
:::

:::ornek Example 9 — Half-life from activity
The activity of a radioactive sample falls from 800 Bq to 100 Bq in 30 minutes. What is its half-life?
A) 5 min
B) 7.5 min
C) 10 min
D) 15 min
E) 30 min
---
800 → 400 → 200 → 100 is three halvings, so 3T½ = 30 min and T½ = 10 min. Answer: **C**. 15 min assumes only two halvings.
:::

Exam tip: count halvings when the ratio is a power of 2; use logarithms only when it is not.

## 6. Semiconductor electronics

### Materials and doping

In a semiconductor the band gap is small (about 1.1 eV for Si, 0.7 eV for Ge). Intrinsic semiconductors have n_e = n_h. Doping with a pentavalent element (P, As, Sb) gives **n-type** material (electrons majority); doping with a trivalent element (B, Al, Ga, In) gives **p-type** material (holes majority). In thermal equilibrium n_e n_h = n_i².

### p-n junction and its uses

Diffusion of carriers across the junction creates a **depletion layer** and a barrier potential. In **forward bias** the barrier is lowered and current flows; in **reverse bias** only a tiny saturation current flows until breakdown.

- Half-wave rectifier: output frequency equal to input; full-wave rectifier: ripple frequency twice the input
- **Zener diode:** operated in reverse breakdown to keep voltage constant (regulator)
- **Photodiode** (reverse biased, light detector), **LED** (forward biased, emits light when electrons and holes recombine), **solar cell** (no external bias, generates emf)

### Logic gates

| Gate | Output Y |
|---|---|
| OR | A + B |
| AND | A·B |
| NOT | complement of A |
| NAND | NOT(A·B) |
| NOR | NOT(A + B) |

NAND and NOR are universal gates.

:::ornek Example 10 — Logic circuit
The two inputs of a NOR gate are both connected to A, and its output is fed to both inputs of a second NOR gate. The final output equals
A) A
B) NOT A
C) 0 always
D) 1 always
E) It alternates between 0 and 1
---
A NOR gate with both inputs equal to A gives NOT(A + A) = NOT A, i.e. it acts as a NOT gate. Feeding NOT A into a second such gate gives NOT(NOT A) = A. Answer: **A**. Two inverters in series restore the original signal.
:::

Exam tip: for gate combinations, write a four-row truth table; it takes less time than Boolean algebra and avoids slips.

## 7. Summary table

| Topic | Key relation | Usual trap |
|---|---|---|
| Mirrors | 1/v + 1/u = 1/f | sign of f for concave mirror |
| Lenses | 1/v − 1/u = 1/f, P = 1/f | f must be in metres for dioptres |
| Prism | μ = sin[(A + δ_m)/2]/sin(A/2) | using A instead of A/2 |
| YDSE | β = λD/d | intensity vs amplitude ratio |
| Single slit | central width 2λD/a | forgetting the factor 2 |
| Photoelectric | K_max = hν − φ | intensity changing K_max |
| de Broglie | λ = h/√(2mK) | what is held equal |
| Bohr | E = −13.6Z²/n² eV | r ∝ n²/Z, not n/Z |
| Decay | α from ΔA/4, then β | asking decayed vs remaining |
| Diodes | full-wave ripple = 2f | half-wave vs full-wave |

:::akilda Key takeaways
- Fix the sign convention before every mirror or lens calculation.
- Frequency never changes on refraction; wavelength and speed do.
- Photon energy in eV = 1240/λ in nm.
- In the photoelectric effect, intensity controls how many electrons, frequency controls how fast.
- Count α particles from mass numbers, then β particles from charge.
:::

## 8. Question types and strategies

**1. Image-formation questions.** Classify the object position first (beyond C, between C and F and so on); many answers follow without calculation.

**2. Formula-based numericals.** YDSE, photoelectric, Bohr energies and half-life questions are quick marks; use shortcuts such as hc = 1240 eV nm and the n(n − 1)/2 rule.

**3. Ratio questions.** "Proton and alpha with the same kinetic energy", "lens immersed in water", "He⁺ versus H": write the proportionality and substitute only what changes.

**4. Graph questions.** V₀–ν graphs (slope h/e), BE/A against A (peak near 56), I–V characteristics of diodes. State what the slope and intercept mean.

**5. Conceptual statements (NEET).** Polarisation proves transverse nature; TIR needs denser-to-rarer travel; doping type depends on valence; NAND and NOR are universal.

**6. Experimental skills (JEE Main).** Focal length of mirrors and lenses by the u–v method, refractive index using a travelling microscope, and diode characteristics are part of the syllabus; know the graphs you would obtain.

Exam tip: modern physics questions rarely need long calculations; if your working runs beyond four lines, look for a shortcut.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE (Main) syllabus, Physics units on optics, electromagnetic waves, dual nature of matter and radiation, atoms and nuclei, and electronic devices; check the current information bulletin for the exam pattern.
- National Medical Commission (NMC) / NTA: NEET (UG) syllabus, Physics.
- NCERT Physics Textbook for Class XII, Part I (Electromagnetic Waves) and Part II (Ray Optics to Semiconductor Electronics).
- All examples and questions in this lesson are original and written for Netice Sınav.
:::
