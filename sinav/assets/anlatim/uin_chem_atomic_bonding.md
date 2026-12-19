:::bilgi What you will learn
- How atomic structure, periodicity and chemical bonding are examined in JEE Main, JEE Advanced and NEET-UG
- The Bohr model for one-electron species, spectral series and the counting of spectral lines
- Dual nature of matter, the photoelectric effect and Heisenberg's uncertainty principle
- Quantum numbers, shapes of orbitals, radial and angular nodes, and the rules for filling orbitals
- Periodic trends in radius, ionisation enthalpy, electron gain enthalpy and electronegativity, with their exceptions
- Ionic and covalent bonding, Fajans' rules, formal charge and dipole moment
- VSEPR theory and hybridisation from sp to sp3d3, including all the common interhalogen and xenon compounds
- Molecular orbital theory for second-period diatomic species: bond order, magnetism and bond length
:::

## 1. Why this chapter matters

Atomic structure and chemical bonding are the foundation units of the NCERT Class XI course. The JEE (Main) syllabus published by the National Testing Agency lists them as separate units, "Atomic Structure" and "Chemical Bonding and Molecular Structure", alongside "Classification of Elements and Periodicity in Properties". The NEET-UG syllabus of the National Medical Commission contains the same three units. Questions from this group appear in almost every paper, and they also support other chapters: you cannot explain colour in coordination compounds, the shapes of p-block molecules or the acidity of oxides without them.

Three styles dominate. NEET prefers direct one-step questions: a configuration, a shape, a bond order. JEE Main mixes one-step questions with numerical-value items such as "how many spectral lines" or "total number of lone pairs". JEE Advanced builds multi-statement questions where every statement checks a different idea, for example nodes, angular momentum and energy order in one item.

Exam tip: In this chapter almost every wrong option is a "nearby" value built from a known slip (Z instead of Z^2, n instead of n^2, h/2π instead of h/4π); identify the slip each option represents and you will rarely be trapped.

## 2. The Bohr model and the hydrogen spectrum

### Postulates and results

Bohr assumed that the electron moves in fixed circular orbits in which its angular momentum is quantised: mvr = nh/2π. Energy is emitted or absorbed only when the electron jumps between orbits, and the photon energy equals the energy difference, ΔE = hν. For a one-electron species with nuclear charge Z the model gives:

- Radius: r_n = 0.529 × n^2/Z Å
- Speed: v_n = 2.18 × 10^6 × Z/n m s^-1
- Energy: E_n = −13.6 × Z^2/n^2 eV per atom = −2.18 × 10^-18 × Z^2/n^2 J per atom

The negative sign means the electron is bound; E = 0 corresponds to a free electron at rest. Kinetic energy equals −E_n and potential energy equals 2E_n. Ionisation energy from the ground state is therefore 13.6 Z^2 eV.

The model works only for one-electron species: H, He+, Li2+, Be3+. It cannot explain the spectra of multi-electron atoms, the splitting of lines in magnetic and electric fields (Zeeman and Stark effects), or the three-dimensional shape of molecules. It also conflicts with the uncertainty principle, because a fixed orbit means both position and momentum are known precisely.

### Spectral series

The Rydberg equation gives the wave number of every line:

1/λ = R_H × Z^2 × (1/n1^2 − 1/n2^2), with R_H = 109677 cm^-1

| Series | Lower level n1 | Region |
|---|---|---|
| Lyman | 1 | Ultraviolet |
| Balmer | 2 | Visible |
| Paschen | 3 | Infrared |
| Brackett | 4 | Infrared |
| Pfund | 5 | Infrared |

The first line of a series is the transition from n1 + 1 (longest wavelength, lowest energy); the series limit is the transition from n2 = ∞ (shortest wavelength).

### Counting lines

When electrons in a large sample fall from level n to the ground state, every possible pair of levels produces a line somewhere in the sample, so the number of lines is n(n − 1)/2. Falling from n2 to n1 (not the ground state) gives (n2 − n1)(n2 − n1 + 1)/2 lines. A single atom, however, follows one path at a time; the maximum number of photons it can emit is n2 − n1.

:::ornek Example 1 — Counting lines between two excited levels
In a sample of hydrogen atoms, electrons fall from n = 6 to n = 3. How many different spectral lines can be observed?
A) 3
B) 6
C) 10
D) 15
E) 4
---
Here Δn = 6 − 3 = 3, so the number of lines = Δn(Δn + 1)/2 = 3 × 4/2 = 6. All lines belong to the Paschen series or end on levels 4 and 5 (6→3, 5→3, 4→3, 6→4, 5→4, 6→5). Choice C counts only the transitions from 5 levels (n = 5 to ground), and D is 6 × 5/2, the count down to n = 1. Choice A is the maximum for a single atom. **Answer: B.**
:::

:::ornek Example 2 — Wavelength using Z
What is the wavelength of the photon emitted when the electron of He+ falls from n = 4 to n = 2? (R_H = 1.097 × 10^7 m^-1)
A) 121.6 nm
B) 486 nm
C) 243 nm
D) 30.4 nm
E) 972 nm
---
1/λ = R_H Z^2 (1/4 − 1/16) = 1.097 × 10^7 × 4 × 3/16 = 8.23 × 10^6 m^-1, so λ = 1.215 × 10^-7 m ≈ 121.6 nm. This equals the first Lyman line of hydrogen, because Z^2/n^2 scaling makes the He+ 4→2 transition identical in energy to the H 2→1 transition. Choice B is the hydrogen Balmer 4→2 line (Z ignored). **Answer: A.**
:::

Exam tip: Before calculating any wavelength, write Z^2 next to R_H; forgetting Z is the most frequent error in Bohr-model numericals for He+ and Li2+.

## 3. Dual nature, photoelectric effect and uncertainty

### Photoelectric effect

Light consists of photons of energy E = hν = hc/λ. When a photon strikes a metal, part of its energy, the work function W0 = hν0, frees the electron and the remainder appears as kinetic energy: hν = W0 + ½mv^2. Below the threshold frequency ν0 no electrons are emitted no matter how intense the light; above it, increasing intensity increases the number of electrons but not their maximum kinetic energy. The stopping potential V0 satisfies eV0 = KE_max.

### de Broglie relation

Every moving particle has a wavelength λ = h/mv = h/p. Expressed through kinetic energy: λ = h/√(2m·KE). For an electron accelerated from rest through V volts, KE = eV and λ = h/√(2meV) ≈ 12.27/√V Å.

### Heisenberg's uncertainty principle

It is impossible to determine simultaneously the exact position and exact momentum of a microscopic particle: Δx × Δp ≥ h/4π, or Δx × Δv ≥ h/4πm. Because of the 1/m factor, the principle matters for electrons and is negligible for a cricket ball. It rules out fixed Bohr orbits and leads to the idea of orbitals as probability regions.

:::ornek Example 3 — de Broglie wavelength from accelerating voltage
An electron is accelerated from rest through a potential difference of 100 V. What is its approximate de Broglie wavelength?
A) 12.27 Å
B) 0.123 Å
C) 1.227 Å
D) 122.7 Å
E) 0.0123 Å
---
λ ≈ 12.27/√V Å = 12.27/√100 = 12.27/10 = 1.227 Å. Choice A forgets the square root, and the other choices misplace the decimal. The formula itself comes from λ = h/√(2meV) with h, m and e inserted. **Answer: C.**
:::

:::dikkat Common trap: intensity versus frequency
In the photoelectric effect, a brighter lamp ejects more electrons per second but does not make them faster. Only the frequency (photon energy) changes the maximum kinetic energy and the stopping potential. Statements of the type "doubling the intensity doubles the kinetic energy" are always false.
:::

Exam tip: For de Broglie questions, first decide which quantity is the same for the two particles (velocity, momentum or kinetic energy); λ ∝ 1/m, is the same, or ∝ 1/√m respectively.

## 4. Quantum numbers, orbitals and nodes

### The four quantum numbers

| Quantum number | Allowed values | What it describes |
|---|---|---|
| Principal n | 1, 2, 3, … | Shell, size and main energy |
| Azimuthal l | 0 to n − 1 | Subshell and shape (s, p, d, f) |
| Magnetic m_l | −l to +l | Orientation of the orbital |
| Spin m_s | +½ or −½ | Spin of the electron |

A subshell with quantum number l contains 2l + 1 orbitals and 2(2l + 1) electrons; a shell contains n^2 orbitals and 2n^2 electrons. The orbital angular momentum is √(l(l + 1)) × h/2π, so it is zero for s electrons, √2 h/2π for p and √6 h/2π for d electrons. The spin angular momentum is √(s(s + 1)) h/2π with s = ½.

### Shapes and nodes

s orbitals are spherical, p orbitals dumb-bell shaped along the x, y and z axes, and four of the five d orbitals are clover shaped (dxy, dyz, dxz, dx^2−y^2) while dz^2 has two lobes and a ring. A node is a region where the probability of finding the electron is zero.

- Radial (spherical) nodes = n − l − 1
- Angular (planar or conical) nodes = l
- Total nodes = n − 1

For example, 3s has 2 radial nodes and no angular node; 3p has 1 radial and 1 angular; 3d has 0 radial and 2 angular; 5f has 1 radial and 3 angular. The dz^2 orbital has two conical angular nodes rather than planes.

:::ornek Example 4 — Identifying an orbital from its nodes
An orbital has two radial nodes and one angular node. Which orbital is it?
A) 3p
B) 4d
C) 4p
D) 3d
E) 5s
---
Angular nodes = l = 1, so it is a p orbital. Radial nodes = n − l − 1 = 2 gives n = 4. The orbital is 4p. 3p has only 1 radial node, 4d has 2 angular nodes, and 5s has 4 radial nodes and no angular node. **Answer: C.**
:::

### Filling orbitals

- Aufbau principle: orbitals fill in order of increasing energy, judged by the (n + l) rule; when two orbitals have the same n + l, the one with lower n fills first. The order is 1s 2s 2p 3s 3p 4s 3d 4p 5s 4d 5p 6s 4f 5d 6p 7s.
- Pauli exclusion principle: no two electrons in an atom have the same set of four quantum numbers, so an orbital holds at most two electrons of opposite spin.
- Hund's rule: in degenerate orbitals, pairing does not begin until each orbital has one electron, and the single electrons have parallel spins.

The stability of exactly half-filled and completely filled subshells, which arises from symmetry and large exchange energy, explains the configurations of chromium (3d5 4s1) and copper (3d10 4s1). When transition metals form cations, the 4s electrons are removed before the 3d electrons, because once the 3d orbitals are occupied they lie lower in energy than 4s.

:::ornek Example 5 — Spin-only magnetism of an ion
How many unpaired electrons are present in Mn2+ (Mn, Z = 25), and what is its spin multiplicity?
A) 3 unpaired, multiplicity 4
B) 5 unpaired, multiplicity 6
C) 5 unpaired, multiplicity 5
D) 1 unpaired, multiplicity 2
E) 4 unpaired, multiplicity 5
---
Mn is [Ar] 3d5 4s2; Mn2+ loses the two 4s electrons and keeps 3d5. All five d electrons are unpaired, S = 5/2 and 2S + 1 = 6. Choice C counts the unpaired electrons correctly but forgets the "+1"; choice A removes electrons from 3d. **Answer: B.**
:::

:::dikkat Common trap: orbitals, subshells and electrons
"How many orbitals in n = 4?" is 16, "how many electrons in n = 4?" is 32, "how many subshells in n = 4?" is 4 and "how many electrons with m_l = 0 in n = 4?" is 8 (one orbital per subshell, two electrons each). Read the noun at the end of the question before you calculate.
:::

Exam tip: Write the full configuration of the neutral atom first and then remove electrons from the highest n; this one habit prevents the classic Fe2+ / Co2+ / Cu+ errors.

## 5. Periodicity in properties

### Effective nuclear charge and atomic radius

The outer electrons feel the nuclear charge reduced by screening from inner electrons; this effective nuclear charge Z_eff increases across a period, pulling electrons inward. Therefore atomic radius decreases from left to right and increases down a group as new shells are added. Noble-gas radii are van der Waals radii and are larger than the covalent radii of the halogens. For isoelectronic species, radius decreases as nuclear charge increases: N3− > O2− > F− > Na+ > Mg2+ > Al3+.

Two anomalies are frequently tested: Ga (about 135 pm) is smaller than Al (about 143 pm), because ten poorly shielding 3d electrons intervene; and the second and third transition series have almost the same radii (Zr ≈ Hf) because of the lanthanoid contraction.

### Ionisation enthalpy

Ionisation enthalpy increases across a period and decreases down a group. Exceptions in period 2: Be > B (removing a 2p electron is easier than breaking the 2s2 pair) and N > O (half-filled 2p3 is extra stable, and the paired electron in O suffers additional repulsion). The same pattern recurs in period 3 (Mg > Al, P > S). Successive ionisation enthalpies always increase, and a sudden huge jump shows that a noble-gas core has been reached: this identifies the group of an unknown element.

### Electron gain enthalpy and electronegativity

Halogens have the most negative electron gain enthalpies. Chlorine's value is more negative than fluorine's, and sulphur's more negative than oxygen's, because the small 2p shell of the second-period element already contains a high electron density. Noble gases and elements with filled or half-filled subshells (Be, Mg, N) have positive or nearly zero values. Electronegativity, the tendency to attract a shared pair, increases across a period; fluorine is the most electronegative element (4.0 on the Pauling scale), followed by oxygen (3.5).

### Chemical consequences

Metallic character falls across a period and rises down a group. Oxides change from basic (Na2O, MgO) to amphoteric (Al2O3) to acidic (SiO2, P4O10, SO3, Cl2O7). The diagonal relationship (Li–Mg, Be–Al, B–Si) arises from similar charge/radius ratios.

:::ornek Example 6 — Successive ionisation enthalpies
An element X of period 3 has the successive ionisation enthalpies (kJ mol^-1): IE1 = 578, IE2 = 1817, IE3 = 2745, IE4 = 11577. What is the formula of its oxide?
A) XO
B) X2O
C) XO2
D) X2O5
E) X2O3
---
The large jump occurs between IE3 and IE4, so X has three valence electrons and forms X3+. With O2−, the oxide is X2O3. The data match aluminium. Choice A assumes a group 2 element (jump after IE2), and C assumes four valence electrons. **Answer: E.**
:::

:::ornek Example 7 — Isoelectronic radii
Which order of ionic radius is correct?
A) Na+ > Mg2+ > F− > O2−
B) O2− > F− > Na+ > Mg2+
C) F− > O2− > Mg2+ > Na+
D) Mg2+ > Na+ > F− > O2−
E) O2− > Na+ > F− > Mg2+
---
All four ions have 10 electrons. The nuclear charges are O 8, F 9, Na 11, Mg 12. More protons pull the same electron cloud more strongly, so radius decreases as Z increases: O2− > F− > Na+ > Mg2+. Every other order breaks this monotonic relation somewhere. **Answer: B.**
:::

Exam tip: For periodicity statements, memorise the four standard exceptions (Be/B, N/O, Cl/F electron gain, Ga/Al radius); most "incorrect statement" questions are built around one of them.

## 6. Ionic and covalent bonding

### Ionic bond and lattice enthalpy

An ionic bond forms when the energy released by lattice formation outweighs the ionisation enthalpy and electron gain enthalpy required to make the ions. Lattice enthalpy increases with ionic charge and decreases with ionic size, so MgO has a much higher lattice enthalpy than NaCl.

### Fajans' rules

No bond is completely ionic. A cation distorts (polarises) the electron cloud of the anion, introducing covalent character. Covalent character is greater when: the cation is small, the cation charge is high, the anion is large and highly charged, and the cation has a pseudo-noble-gas configuration (18 electrons, e.g. Cu+, Ag+) rather than a noble-gas configuration. This explains why LiCl is soluble in organic solvents, AlCl3 is covalent while AlF3 is ionic, and AgCl is less soluble than NaCl.

### Lewis structures and formal charge

Formal charge = (valence electrons) − (non-bonding electrons) − ½(bonding electrons). The best Lewis structure has formal charges as small as possible, with negative charges on the more electronegative atoms. Formal charges are bookkeeping devices, not real charges. The octet rule fails for electron-deficient molecules (BCl3, BeCl2), odd-electron molecules (NO, NO2) and expanded octets (PCl5, SF6, IF7).

### Resonance and bond parameters

When one Lewis structure cannot describe a molecule, the real structure is a resonance hybrid. In ozone the two O–O bonds are equal (128 pm), intermediate between single and double bonds. Bond order in resonance species equals the total number of bonds divided by the number of bond positions: CO3 2− has 4/3, NO3− has 4/3, SO4 2− has 1.5 (counting the expanded description).

:::ornek Example 8 — Formal charge in the cyanate ion
In the Lewis structure [O=C=N]−, with two lone pairs on O and two on N, what are the formal charges on O, C and N respectively?
A) 0, 0, −1
B) −1, 0, 0
C) 0, −1, 0
D) +1, 0, −2
E) 0, +1, −2
---
O: 6 − 4 − 4/2 = 0. C: 4 − 0 − 8/2 = 0. N: 5 − 4 − 4/2 = −1. The sum, −1, equals the ion charge, which confirms the bookkeeping. Choice B would place the charge on O, which corresponds to a different resonance structure (O−–C≡N). **Answer: A.**
:::

Exam tip: When you calculate formal charges, always check that their sum equals the overall charge of the species; if it does not, you have miscounted electrons.

## 7. VSEPR theory and hybridisation

### Steric number and geometry

The steric number of a central atom is the number of σ bonds plus the number of lone pairs. Multiple bonds count as one region. A quick formula for many molecules: steric number = ½(V + M − c + a), where V is the valence electrons of the central atom, M the number of monovalent atoms attached, c the positive charge and a the negative charge. Oxygen and sulphur atoms attached by double bonds are not counted in M.

| Steric number | Hybridisation | Electron geometry | Shapes with lone pairs |
|---|---|---|---|
| 2 | sp | Linear | BeCl2, CO2 |
| 3 | sp2 | Trigonal planar | BF3; SO2 bent (1 lp) |
| 4 | sp3 | Tetrahedral | CH4; NH3 pyramidal; H2O bent |
| 5 | sp3d | Trigonal bipyramidal | PCl5; SF4 see-saw; ClF3 T-shaped; XeF2 linear |
| 6 | sp3d2 | Octahedral | SF6; BrF5 square pyramidal; XeF4 square planar |
| 7 | sp3d3 | Pentagonal bipyramidal | IF7; XeF6 distorted octahedral |

### Lone pairs and bond angles

Repulsion decreases in the order lone pair–lone pair > lone pair–bond pair > bond pair–bond pair. In trigonal bipyramidal geometry lone pairs always occupy equatorial positions, where they have only two 90° neighbours instead of three. In octahedral geometry, a second lone pair sits trans to the first, which is why XeF4 and ICl4− are square planar.

Bond angles decrease from CH4 (109.5°) to NH3 (107°) to H2O (104.5°) as lone pairs increase. Down a group the angle in hydrides falls further (NH3 107°, PH3 about 93.6°) because the larger central atom uses nearly pure p orbitals. A more electronegative central atom pulls bond pairs closer and increases the angle: H2O > H2S. More electronegative surrounding atoms decrease the angle: NH3 > NF3.

:::ornek Example 9 — Steric number with charges
What are the hybridisation and shape of the ICl2+ ion?
A) sp3, bent
B) sp, linear
C) sp3d, linear
D) sp2, bent
E) sp3d, T-shaped
---
Steric number = ½(7 + 2 − 1 + 0) = 4: two bond pairs and two lone pairs, sp3 hybridisation, bent shape like water. Compare ICl2− = ½(7 + 2 + 1) = 5: sp3d with three lone pairs, linear. The sign of the charge changes the geometry completely. **Answer: A.**
:::

:::ornek Example 10 — Counting species of a given shape (numerical type)
How many of the following species are planar: XeF4, SF4, BF3, NH3, ICl4−, ClF3, CH4, SO3?
A) 4
B) 3
C) 6
D) 5
E) 2
---
XeF4 (square planar), BF3 (trigonal planar), ICl4− (square planar), ClF3 (T-shaped, all atoms in one plane) and SO3 (trigonal planar) are planar: 5 species. SF4 is see-saw, NH3 pyramidal and CH4 tetrahedral. Students often forget that the T-shaped ClF3 is planar. **Answer: D.**
:::

:::dikkat Common trap: shape is not electron geometry
NH3 is sp3 with a tetrahedral electron arrangement, but its shape (the arrangement of atoms) is trigonal pyramidal. Questions ask for "shape" or "geometry of the molecule" to mean the positions of atoms only. Lone pairs determine the electron geometry; atoms determine the shape.
:::

### Dipole moment and polarity

Dipole moment μ = charge × distance, measured in debye (1 D = 3.336 × 10^-30 C m). It is a vector, so symmetric molecules (CO2, BF3, CH4, CCl4, PCl5, SF6, XeF2, XeF4) are non-polar even though their bonds are polar. Among the dichlorobenzenes, the para isomer has μ = 0 and the ortho isomer the largest dipole. Percent ionic character = μ_observed/(e × d) × 100.

### Hydrogen bonding

A hydrogen bond forms when H is attached to F, O or N and is attracted to a lone pair on another highly electronegative atom. Intermolecular hydrogen bonding raises boiling points (H2O, HF, NH3 boil far higher than the heavier hydrides of their groups) and explains the high viscosity of glycerol. Intramolecular hydrogen bonding, as in o-nitrophenol and salicylaldehyde, reduces association between molecules, lowering boiling point and solubility in water.

Exam tip: For any shape question, write the steric number formula on rough paper first; it takes five seconds and removes guesswork about lone pairs.

## 8. Molecular orbital theory

### Principles

Atomic orbitals of comparable energy and proper symmetry combine to form an equal number of molecular orbitals. A bonding MO has lower energy and increased electron density between nuclei; an antibonding MO (marked *) has higher energy and a node between nuclei. Electrons fill MOs by the same Aufbau, Pauli and Hund rules used for atoms.

### Energy orders

For molecules with up to 14 electrons (Li2 to N2), s–p mixing raises the σ2pz orbital above the π2p pair:

σ1s < σ*1s < σ2s < σ*2s < (π2px = π2py) < σ2pz < (π*2px = π*2py) < σ*2pz

For O2, F2 and Ne2 the order is:

σ1s < σ*1s < σ2s < σ*2s < σ2pz < (π2px = π2py) < (π*2px = π*2py) < σ*2pz

### Bond order, stability and magnetism

Bond order = ½(Nb − Na). A positive bond order means the molecule can exist; bond order zero (He2, Be2 in simple treatment) means it does not. A higher bond order means higher bond dissociation enthalpy and shorter bond length. Unpaired electrons make a species paramagnetic.

| Species | Total electrons | Bond order | Magnetic nature |
|---|---|---|---|
| B2 | 10 | 1 | Paramagnetic (2 unpaired) |
| C2 | 12 | 2 | Diamagnetic |
| N2 | 14 | 3 | Diamagnetic |
| O2 | 16 | 2 | Paramagnetic (2 unpaired) |
| O2− | 17 | 1.5 | Paramagnetic (1 unpaired) |
| O2 2− | 18 | 1 | Diamagnetic |
| F2 | 18 | 1 | Diamagnetic |

Removing an electron from N2 lowers the bond order (it leaves a bonding orbital), while removing one from O2 raises it (it leaves an antibonding π* orbital).

:::ornek Example 11 — Effect of ionisation on bond length (I-II-III type)
Consider the statements: I. The bond in N2+ is longer than in N2. II. The bond in O2+ is shorter than in O2. III. CO and NO+ have the same bond order. Which are correct?
A) I only
B) I and II only
C) II and III only
D) I, II and III
E) III only
---
I: N2 (3) → N2+ (2.5), bond order falls, bond lengthens: true. II: O2 (2) → O2+ (2.5), bond order rises, bond shortens: true. III: CO and NO+ are both isoelectronic with N2 (14 electrons) and have bond order 3: true. **Answer: D.**
:::

:::ornek Example 12 — Bond order and existence
Which of the following species does NOT exist according to molecular orbital theory?
A) He2+
B) H2−
C) He2
D) Li2
E) H2+
---
He2 has 4 electrons: σ1s2 σ*1s2, bond order (2 − 2)/2 = 0, so no stable molecule forms. He2+, H2− and H2+ all have bond order 0.5 and are known in the gas phase; Li2 has bond order 1 and exists in lithium vapour. **Answer: C.**
:::

:::ornek Example 13 — Magnetic moment from MOT
What is the spin-only magnetic moment of the superoxide ion, O2−, in Bohr magnetons?
A) 2.83 BM
B) 0
C) 3.87 BM
D) 1.73 BM
E) 4.90 BM
---
O2− has 17 electrons; the π* orbitals contain three electrons, so one is unpaired. μ = √(n(n + 2)) = √3 ≈ 1.73 BM. Choice A (√8) corresponds to two unpaired electrons, as in O2; choice B to O2 2−. This is why KO2 is paramagnetic and Na2O2 is diamagnetic. **Answer: D.**
:::

Exam tip: Memorise the electron counts 14 (N2, CO, CN−, NO+) and 16 (O2) as anchors; any species can then be located quickly by adding or removing electrons from these.

## 9. Summary table

| Idea | Key relation or fact |
|---|---|
| Bohr energy | E_n = −13.6 Z^2/n^2 eV |
| Bohr radius and speed | r ∝ n^2/Z; v ∝ Z/n |
| Number of lines | sample n(n − 1)/2; single atom n − 1 |
| de Broglie | λ = h/mv = h/√(2m·KE) |
| Uncertainty | Δx·Δp ≥ h/4π |
| Nodes | radial n − l − 1; angular l |
| Exceptions | Cr 3d5 4s1; Cu 3d10 4s1 |
| IE exceptions | Be > B; N > O |
| Steric number | σ bonds + lone pairs |
| Bond order | ½(Nb − Na) |
| s–p mixing | up to N2: π2p below σ2p |
| Fajans | small, highly charged cation + large anion → covalent |

Exam tip: Rewrite this table from memory the evening before the exam; every row corresponds to at least one recurring question type.

:::akilda Key takeaways
- Z^2 for energy, Z for speed, 1/Z for radius: keep the powers straight.
- A sample gives n(n − 1)/2 lines; one atom gives at most n − 1.
- Remove 4s electrons before 3d electrons when forming transition-metal cations.
- Lone pairs go equatorial in sp3d and trans in sp3d2.
- Removing an electron strengthens O2 but weakens N2.
- Symmetry, not bond polarity alone, decides whether the dipole moment is zero.
:::

## 10. Question types and strategies

**Single-step recall (NEET and JEE Main).** Shape, hybridisation, configuration or bond order of one species. Draw the structure; do not answer from memory of a similar-looking molecule.

**Counting questions (JEE Main numerical-value section).** "How many of the following are planar / paramagnetic / sp3d hybridised?" Make a two-column list on rough paper and tick each species; one careless tick costs the whole question because there are no options.

**Statement-based questions (I-II-III or "which is incorrect").** Each statement tests an independent fact. Typical statements: nodes of an orbital, angular momentum of an s electron, the Be/B and N/O exceptions, the polarity of NF3, the magnetism of B2 and C2.

**Assertion–reason questions (NEET, JEE Main).** Decide truth of each statement separately, then ask whether R actually explains A. For example, "O2 is paramagnetic because it has an even number of electrons" has a true assertion but a reason that is false as an explanation.

**Bohr and spectra numericals.** Estimate first: the answer for He+ must differ from hydrogen by a factor of 4 in energy and 1/2 in radius. If no option fits the estimate, check whether you used Z or Z^2.

**Multi-concept items (JEE Advanced).** Combine MOT with magnetism and bond length, or VSEPR with dipole moment. Work out each property once, write it next to the species, and then read the options.

Exam tip: Spend most revision time on the xenon fluorides, interhalogens and second-period diatomic species; these three families supply the majority of bonding questions in recent papers.

:::dayanak Sources and references
- National Testing Agency (NTA), JEE (Main) Chemistry syllabus: units on Atomic Structure, Classification of Elements and Periodicity in Properties, and Chemical Bonding and Molecular Structure.
- National Medical Commission (NMC), NEET-UG Chemistry syllabus, and the NTA NEET-UG information bulletin.
- JEE Advanced syllabus published in the information brochure of the organising IIT.
- NCERT, Chemistry Part I for Class XI: chapters "Structure of Atom", "Classification of Elements and Periodicity in Properties" and "Chemical Bonding and Molecular Structure" (terminology and standard data such as Pauling electronegativities and bond angles).
- All explanations, examples and questions are original and written for this app; no official or previous-year questions are reproduced. Check the current official bulletins for changes in format or syllabus.
:::
