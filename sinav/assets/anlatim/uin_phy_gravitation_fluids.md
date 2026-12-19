:::bilgi What you will learn
- Newton's law of gravitation and how g changes with height, depth and the Earth's rotation
- Gravitational field, potential and potential energy for points, shells and solid spheres
- Satellites: orbital and escape speed, period, energy, geostationary orbits and Kepler's three laws
- Elasticity: stress, strain, Hooke's law, Young's, bulk and shear moduli, Poisson's ratio and elastic energy
- Fluids at rest and in motion: pressure, Pascal's and Archimedes' principles, continuity and Bernoulli's equation
- Viscosity, Stokes' law, terminal velocity, Reynolds number, surface tension and capillarity
- How each idea is tested in JEE Main, JEE Advanced and NEET-UG, with twelve solved examples
:::

## 1. Newton's law of gravitation and the acceleration due to gravity

Every two particles attract each other with a force along the line joining them:

- F = G m₁m₂ / r², with G = 6.67 × 10⁻¹¹ N m² kg⁻² and dimensions [M⁻¹ L³ T⁻²].

The force is central, always attractive, independent of the medium and obeys superposition: the net force on a mass is the vector sum of the forces from all others. A uniform sphere or spherical shell attracts an outside mass as if all its mass were at its centre (shell theorem).

### Acceleration due to gravity at the surface

At the Earth's surface mg = GMm/R², so g = GM/R² = (4/3)πGρR. Two useful forms follow: GM = gR², and for planets of equal density g ∝ R.

### Variation of g

| Situation | Formula | Comment |
|---|---|---|
| Height h | g_h = g/(1 + h/R)² | ≈ g(1 − 2h/R) when h ≪ R |
| Depth d | g_d = g(1 − d/R) | linear; zero at the centre |
| Latitude λ (rotation) | g' = g − ω²R cos²λ | least at equator, unchanged at poles |

Outside the Earth g falls as 1/r²; inside a uniform Earth it rises linearly with r from zero at the centre. So g is maximum at the surface. For a small change, a height h and a depth 2h reduce g by the same fraction.

The Earth's rotation reduces the effective g at the equator by ω²R ≈ 0.034 m/s², about 0.3 %. If the Earth spun with ω = √(g/R), bodies at the equator would be weightless and a day would last only about 1.4 hours.

:::ornek Example 1 — Variation of g
At what height above the Earth's surface does the weight of a body become 64 % of its value at the surface? (R = 6400 km)
A) 1280 km
B) 1600 km
C) 2304 km
D) 3200 km
E) 4000 km
---
g_h/g = R²/(R + h)² = 0.64, so R/(R + h) = 0.8 and R + h = 1.25R. Hence h = 0.25R = 1600 km. Answer: **B**. The approximation g(1 − 2h/R) would give h = 0.18R ≈ 1150 km, but it is valid only for h ≪ R; with a 36 % drop the exact formula must be used. 2304 km comes from 0.36R, taking the fractional drop as h/R.
:::

**Exam tip:** NEET regularly asks "at what height or depth does g become x % of its surface value"; decide first whether the approximation is allowed (changes of a few per cent) or the exact formula is needed.

## 2. Gravitational field, potential and potential energy

### Field and potential

The **gravitational field** E at a point is the force per unit mass, E = F/m; near the Earth it equals g. The **gravitational potential** V is the work done per unit mass in bringing a test mass from infinity to that point: V = −GM/r for a point mass. Potential is negative because gravity is attractive and the zero is chosen at infinity. Field and potential are linked by E = −dV/dr.

| Body | Field at distance r | Potential at distance r |
|---|---|---|
| Point mass or outside a sphere/shell | GM/r² | −GM/r |
| Inside a thin shell (r < R) | 0 | −GM/R (constant) |
| Inside a uniform solid sphere | GMr/R³ | −GM(3R² − r²)/2R³ |

At the centre of a solid sphere the field is zero but the potential is −3GM/2R, 1.5 times the surface value. Zero field never implies zero potential.

### Gravitational potential energy

For two masses, U = −Gm₁m₂/r. For a system of particles, add the energy of every pair: three equal masses m at the corners of an equilateral triangle of side a have U = −3Gm²/a. The work needed to pull a system apart to infinity is −U.

Near the surface ΔU = mgh is an approximation of the exact difference GMm(1/R − 1/(R + h)) = mgh/(1 + h/R), valid only for h ≪ R.

:::ornek Example 2 — Statement-based (I, II, III)
Consider: I. The gravitational field at the centre of a uniform solid sphere is zero. II. The gravitational potential at the centre of a uniform solid sphere is zero. III. The potential at the centre is lower (more negative) than at the surface. Which are correct?
A) I only
B) II only
C) I and III only
D) II and III only
E) I, II and III
---
By symmetry the field at the centre is zero (I true). The potential there is −3GM/2R, not zero (II false), and it is more negative than the surface value −GM/R (III true). Answer: **C**. A body released inside a tunnel through the Earth speeds up towards the centre, consistent with the potential being lowest there.
:::

:::dikkat Common mistake: zero field ≠ zero potential
Inside a shell and at the centre of a sphere the field vanishes, but the potential does not. The potential is constant where the field is zero; its value is set by the surroundings (−GM/R for a shell). Options that say "field and potential are both zero inside a shell" are wrong.
:::

**Exam tip:** Sketch the E–r and V–r graphs once: E rises linearly inside a solid sphere and falls as 1/r² outside, while V is always negative and increases towards zero. Graph-matching questions in JEE Main are then immediate.

## 3. Satellites, escape speed and Kepler's laws

### Orbital motion

For a satellite in a circular orbit of radius r = R + h, gravity supplies the centripetal force: GMm/r² = mv₀²/r. Hence

- orbital speed v₀ = √(GM/r) = √(gR²/r); near the surface v₀ = √(gR) ≈ 7.9 km/s
- period T = 2πr/v₀ = 2π√(r³/GM); near the surface about 84 minutes
- kinetic energy K = GMm/2r, potential energy U = −GMm/r, total E = −GMm/2r

Note the pattern K : U : E = 1 : −2 : −1. A higher orbit has more total energy (less negative) but less kinetic energy. The **binding energy** is GMm/2r. Moving a satellite from r₁ to r₂ requires (GMm/2)(1/r₁ − 1/r₂). None of these speeds depends on the satellite's mass.

A **geostationary** satellite has a period of 24 hours, moves from west to east in the equatorial plane and stays above one point on the equator. Its orbital radius is about 42 000 km, i.e. about 36 000 km above the surface. Polar satellites, at much lower heights, pass over the poles and scan the whole Earth as it rotates beneath them.

### Escape speed

The minimum speed needed to escape to infinity follows from ½mv_e² − GMm/R = 0:

- v_e = √(2GM/R) = √(2gR) ≈ 11.2 km/s for the Earth, = √2 × surface orbital speed.

It is independent of the body's mass and of the direction of projection. A body projected with speed v < v_e rises to a height found by energy conservation with −GMm/r, not with mgh. The Moon has no atmosphere partly because its escape speed (about 2.4 km/s) is comparable to the thermal speeds of gas molecules.

:::ornek Example 3 — Energy of orbits
A satellite of mass m orbits the Earth at a height equal to the Earth's radius R. What is the minimum energy that must be given to it to escape from the Earth's gravity?
A) mgR/4
B) mgR/2
C) mgR
D) 2mgR
E) mgR/8
---
At r = 2R its total energy is E = −GMm/2r = −GMm/4R = −mgR/4 (using GM = gR²). To escape it needs total energy zero, so it must be given mgR/4. Answer: **A**. mgR/2 is the magnitude of its potential energy, which ignores the kinetic energy it already has; mgR/2 would be needed if it were at rest at that height.
:::

### Kepler's laws

1. **Law of orbits:** every planet moves in an ellipse with the Sun at one focus.
2. **Law of areas:** the line from the Sun to the planet sweeps equal areas in equal times. Areal velocity dA/dt = L/2m is constant because gravity is a central force and conserves angular momentum. At perihelion and aphelion, v_p r_p = v_a r_a, so the planet moves fastest when nearest.
3. **Law of periods:** T² ∝ a³, where a is the semi-major axis. For circular orbits T² = (4π²/GM) r³.

:::ornek Example 4 — Kepler's third law with a non-circular orbit
A satellite moves in an elliptical orbit around a planet with nearest distance 2R and farthest distance 6R from the planet's centre. Another satellite moves in a circular orbit of radius 4R around the same planet with period 12 h. What is the period of the first satellite?
A) 6 h
B) 8 h
C) 12 h
D) 18 h
E) 24 h
---
The semi-major axis of the ellipse is a = (2R + 6R)/2 = 4R, the same as the radius of the circular orbit. By T² ∝ a³ the periods are equal: 12 h. Answer: **C**. Using the nearest or farthest distance instead of the semi-major axis gives meaningless values such as 6 h or 18 h.
:::

:::ornek Example 5 — Height reached by a projected body
A body is projected vertically from the Earth's surface with speed √(gR). Ignoring air resistance, how high does it rise?
A) R/4
B) R/2
C) R
D) 2R
E) It escapes
---
Energy: ½m(gR) − GMm/R = −GMm/(R + h). With GM = gR²: gR/2 − gR = −gR²/(R + h), so gR/2 = gR²/(R + h) and R + h = 2R, h = R. Answer: **C**. The constant-g formula h = v²/2g would give R/2, but g falls appreciably over such heights. The body does not escape because √(gR) is less than √(2gR).
:::

**Exam tip:** Every satellite quantity can be written in terms of r alone (v ∝ r⁻¹ᐟ², T ∝ r³ᐟ², K ∝ 1/r, E ∝ −1/r). In ratio questions write these proportionalities first and you will rarely need numbers.

## 4. Elasticity: mechanical properties of solids

### Stress, strain and Hooke's law

- **Stress** = restoring force per unit area (Pa). Tensile or compressive stress acts normal to a surface; shearing stress acts tangentially; hydraulic stress is a uniform pressure from all sides.
- **Strain** = fractional deformation (dimensionless): longitudinal ΔL/L, volume ΔV/V, shear angle θ ≈ Δx/L.
- **Hooke's law:** within the elastic (proportional) limit, stress ∝ strain; the constant of proportionality is the modulus of elasticity.

### Stress–strain curve of a metal wire

Up to the **proportional limit** the graph is a straight line. Beyond it, up to the **elastic limit** (yield point), the wire still returns to its original length. Past the yield point it shows permanent (plastic) deformation; the highest point of the curve is the **ultimate tensile strength**, after which the wire narrows and breaks at the fracture point. **Ductile** materials (copper, mild steel) have a large plastic region; **brittle** materials (glass, cast iron) fracture soon after the elastic limit. Elastomers like rubber can be stretched hugely but do not obey Hooke's law and show elastic hysteresis.

### Moduli of elasticity

| Modulus | Definition | Applies to |
|---|---|---|
| Young's modulus Y | (F/A)/(ΔL/L) = FL/AΔL | solids |
| Bulk modulus B | −ΔP/(ΔV/V) | solids, liquids, gases |
| Shear modulus G (rigidity) | (F/A)/θ | solids |
| Poisson's ratio σ | −(lateral strain)/(longitudinal strain) | dimensionless, 0 to 0.5 in practice |

Compressibility is 1/B. For metals G is roughly Y/3. Steel has a larger Young's modulus than rubber: it needs a much larger stress for the same strain, so in the physics sense steel is "more elastic".

### Elastic potential energy and related results

- Energy stored in a stretched wire: U = ½ F ΔL = ½ × stress × strain × volume.
- Energy density = ½ × stress × strain = ½ Y (strain)².
- Extension of a rod hanging under its own weight: ΔL = ρgL²/2Y (as if half the weight acted along the full length).
- For wires of the same material carrying equal loads: ΔL ∝ L/d².

:::ornek Example 6 — Composite wire
A load of 4 kg is suspended from a steel wire of length 2 m and radius 1 mm. What is the elongation? (Y = 2 × 10¹¹ Pa, g = 10 m/s², π ≈ 3.14)
A) 0.13 mm
B) 0.25 mm
C) 0.064 mm
D) 1.3 mm
E) 0.032 mm
---
A = πr² = 3.14 × 10⁻⁶ m². ΔL = FL/AY = 40 × 2/(3.14 × 10⁻⁶ × 2 × 10¹¹) = 80/(6.28 × 10⁵) = 1.27 × 10⁻⁴ m ≈ 0.13 mm. Answer: **A**. 0.032 mm uses the diameter instead of the radius in πr² (area four times too large); 1.3 mm slips a power of ten in converting mm to m.
:::

:::ornek Example 7 — Elastic modulus concepts
Which statement about elastic behaviour is NOT correct?
A) Young's modulus of a wire does not depend on its length or radius.
B) A liquid has a bulk modulus but no shear modulus.
C) Within the elastic limit, the energy stored per unit volume is ½ × stress × strain.
D) Rubber has a higher Young's modulus than steel because it stretches more.
E) For an incompressible material Poisson's ratio would be 0.5.
---
Young's modulus is a property of the material, not of the specimen (A true). Fluids cannot sustain a static shear stress (B true). C is the standard energy density. E is true: if volume is unchanged, lateral strain is half the longitudinal strain. D is false: stretching more for the same stress means a smaller modulus; steel's Y (about 2 × 10¹¹ Pa) is far larger than rubber's. Answer: **D**.
:::

**Exam tip:** In NEET, elasticity questions are mostly one-line ratio problems (ΔL ∝ FL/AY) and stress–strain graph reading; in JEE Main, expect energy stored, wires under their own weight and combinations of wires in series.

## 5. Fluid statics: pressure, Pascal's law and buoyancy

### Pressure in a fluid

Pressure is force per unit area normal to a surface: P = F/A (unit pascal; 1 atm ≈ 1.013 × 10⁵ Pa). In a fluid at rest:

- P = P₀ + ρgh at depth h below a free surface where the pressure is P₀;
- pressure is the same at all points at the same level in a connected fluid at rest, whatever the shape of the vessel (hydrostatic paradox);
- gauge pressure = P − P_atm = ρgh.

A mercury barometer balances the atmosphere with a column about 76 cm high; a water column would need about 10.3 m. In a U-tube with two immiscible liquids, equate pressures at the level of the interface: ρ₁h₁ = ρ₂h₂.

### Pascal's law

A change of pressure applied to an enclosed fluid is transmitted undiminished to every part of the fluid and to the walls. In a hydraulic lift or brake, F₁/A₁ = F₂/A₂: a small force on a small piston supports a large load on a large piston. Energy is not multiplied, because the small piston moves through a correspondingly larger distance.

### Archimedes' principle and floatation

A body wholly or partly immersed in a fluid experiences an upward buoyant force equal to the weight of fluid displaced, acting at the centre of buoyancy. For a floating body, weight = buoyant force, so V_sub/V = ρ_body/ρ_fluid. Relative density of a sinking solid = weight in air/(loss of weight in water).

### Fluids in accelerating containers

In a container accelerating horizontally with a, the free surface tilts so that tanθ = a/g, higher at the rear. In a lift accelerating upward, the effective g becomes g + a: pressure at depth h is ρ(g + a)h, but the fraction of a floating body that is submerged does not change.

:::ornek Example 8 — U-tube with two liquids
A U-tube contains mercury (relative density 13.6). Water is poured into one arm until the water column is 27.2 cm tall. By how much does the mercury level in the other arm stand above the mercury–water interface?
A) 1 cm
B) 2 cm
C) 13.6 cm
D) 27.2 cm
E) 4 cm
---
Equate pressures at the level of the interface: ρ_w g h_w = ρ_Hg g h_Hg, so h_Hg = 27.2/13.6 = 2 cm. Answer: **B**. 1 cm halves this, assuming the mercury moves down 1 cm and up 1 cm and then quoting only one of the movements. The question asks for the height difference measured from the interface, which is the full 2 cm.
:::

**Exam tip:** In any hydrostatic problem, pick a horizontal level passing through the same continuous fluid on both sides and equate pressures there; never equate pressures across a level that cuts different liquids.

## 6. Fluid dynamics: continuity and Bernoulli's principle

### Types of flow

In **streamline (steady) flow** the velocity at each point does not change with time, and particles follow fixed streamlines that never cross. At high speed the flow becomes **turbulent** and irregular. The syllabus treats an ideal fluid: incompressible, non-viscous and in steady flow.

### Equation of continuity

For an incompressible fluid, the volume flow rate is the same through every cross-section: A₁v₁ = A₂v₂. The fluid speeds up where the pipe narrows; this is why water from a hose goes farther when the opening is partly closed.

### Bernoulli's equation

Along a streamline in steady ideal flow,

- P + ½ρv² + ρgh = constant.

Each term is an energy per unit volume: pressure energy, kinetic energy and potential energy. Consequences:

- **Torricelli's law:** liquid leaves a small hole at depth h below the free surface with speed v = √(2gh). A jet from a hole at depth h in a tank of height H (standing on the ground) lands at x = 2√(h(H − h)); holes at depths h and H − h give equal ranges, and the maximum range H occurs at mid-height.
- **Venturimeter:** the pressure drop between the wide and narrow parts gives the flow speed.
- **Dynamic lift:** an aerofoil (aircraft wing) has faster flow above, so lower pressure above, giving lift. A spinning ball experiences a sideways force (Magnus effect), producing swing or curl.
- Roofs blow off in storms because fast wind above lowers the pressure while the air inside stays at atmospheric pressure.

:::ornek Example 9 — Venturimeter
Water flows through a horizontal pipe with cross-sections 10 cm² and 5 cm². The pressure difference between them is 600 Pa. What is the speed in the wider section? (ρ = 1000 kg/m³)
A) 0.5 m/s
B) 0.63 m/s
C) 1.0 m/s
D) 1.1 m/s
E) 2.0 m/s
---
Continuity: v₂ = 2v₁. Bernoulli: 600 = ½ × 1000 × (4v₁² − v₁²) = 1500v₁², so v₁² = 0.4 and v₁ ≈ 0.63 m/s. Answer: **B**. 1.1 m/s comes from forgetting v₁ on the right-hand side (600 = 500v₂² gives v₂ ≈ 1.1 m/s). The flow rate is A₁v₁ ≈ 6.3 × 10⁻⁴ m³/s.
:::

:::dikkat Bernoulli's limits
Bernoulli's equation compares points on the same streamline in steady, non-viscous, incompressible flow. It does not apply to viscous flow through long pipes (where pressure falls even at constant speed) or across turbulent regions. Also remember that the "faster flow, lower pressure" rule compares two points of the same flowing fluid; it is not about a fluid at rest beside a moving one.
:::

**Exam tip:** Write continuity before Bernoulli. Most numerical items need both, and students who skip continuity end up with one equation and two unknown speeds.

## 7. Viscosity

### Newton's law of viscosity

Adjacent layers of a real fluid in relative motion exert a tangential friction-like force:

- F = ηA (dv/dy), where η is the coefficient of viscosity (SI unit Pa s; 1 Pa s = 10 poise).

Viscosity of liquids decreases with temperature (honey flows more easily when warm), while that of gases increases with temperature.

### Stokes' law and terminal velocity

A small sphere of radius r moving slowly with speed v through a fluid experiences a drag F = 6πηrv. Falling under gravity, it accelerates until weight = buoyancy + drag, after which it moves at the **terminal velocity**:

- v_t = 2r²(ρ − σ)g / 9η, with ρ the density of the sphere and σ that of the fluid.

So v_t ∝ r²; if ρ < σ the "terminal velocity" is upward (air bubbles rise in water). Raindrops and parachutes reach terminal velocity; larger drops fall faster.

### Reynolds number

Re = ρvD/η is dimensionless. Low Re means viscous forces dominate and flow is streamline; high Re means inertial forces dominate and flow becomes turbulent. For flow in pipes the change is usually quoted as occurring between about 1000 and 3000 (textbooks give slightly different values).

:::ornek Example 10 — Terminal velocity ratio
Eight identical raindrops, each falling at terminal velocity 2 cm/s, coalesce into one larger drop. What is the terminal velocity of the larger drop?
A) 4 cm/s
B) 8 cm/s
C) 16 cm/s
D) 2 cm/s
E) 6 cm/s
---
Volume is conserved: R³ = 8r³, so R = 2r. Since v_t ∝ r², the new terminal velocity is 4 × 2 = 8 cm/s. Answer: **B**. 16 cm/s treats v_t as proportional to volume (mass) instead of r²; 4 cm/s assumes v_t ∝ r.
:::

**Exam tip:** Stokes' law questions almost always reduce to v_t ∝ r²(ρ − σ); remember the buoyancy term and the r² dependence, and treat the rest as constants.

## 8. Surface tension

### Surface tension and surface energy

Molecules at the surface of a liquid have fewer neighbours than those inside, so the surface has extra energy and behaves like a stretched membrane. **Surface tension** T is the force per unit length acting along the surface, perpendicular to a line drawn on it; numerically it equals the **surface energy** per unit area (unit N/m = J/m²). Surface tension decreases as temperature rises and is reduced by detergents.

- Work to increase the area by ΔA: W = TΔA. A film has two surfaces, so a soap bubble of radius r has area 2 × 4πr² and the work to blow it is 8πr²T.
- When small drops merge, area decreases and energy is released as heat.

### Excess pressure

| Surface | Excess pressure inside |
|---|---|
| Liquid drop (one surface) | 2T/r |
| Air bubble inside a liquid (one surface) | 2T/r |
| Soap bubble in air (two surfaces) | 4T/r |

A smaller bubble has a larger internal pressure. If two soap bubbles are connected by a tube, air flows from the smaller to the larger one.

### Angle of contact and capillarity

The **angle of contact** θ is measured inside the liquid between the liquid surface and the solid at the point of contact. If θ < 90° (water on clean glass) the liquid wets the solid, the meniscus is concave and the liquid rises in a capillary. If θ > 90° (mercury on glass) the meniscus is convex and the liquid is depressed.

- Capillary rise: h = 2T cosθ / (rρg), so hr is constant (Jurin's law).
- If the tube is shorter than h, the liquid reaches the top and the meniscus flattens (its radius increases); it does not overflow.
- In a freely falling lift (effective g = 0) the liquid would rise to the full length of the tube.

:::ornek Example 11 — Capillary rise
Water (T = 0.072 N/m, θ ≈ 0°) rises in a glass capillary of internal radius 0.2 mm. What is the height of rise? (ρ = 1000 kg/m³, g = 10 m/s²)
A) 3.6 cm
B) 7.2 cm
C) 1.8 cm
D) 14.4 cm
E) 0.72 cm
---
h = 2T cosθ/(rρg) = 2 × 0.072 × 1/(2 × 10⁻⁴ × 1000 × 10) = 0.144/2 = 0.072 m = 7.2 cm. Answer: **B**. 3.6 cm drops the factor 2 in the formula; 14.4 cm takes the radius as 0.1 mm by halving it again. Units must be converted carefully: 0.2 mm = 2 × 10⁻⁴ m.
:::

:::ornek Example 12 — Numerical value (surface energy)
A liquid drop of radius 2 mm splits into 64 identical droplets. If T = 0.05 N/m, how much work (in microjoules) is needed? Take π = 3.14.
---
Each droplet has radius r = R/64^(1/3) = R/4 = 0.5 mm. Final area = 64 × 4πr² = 64 × 4π × 0.25 × 10⁻⁶ = 64π × 10⁻⁶ m²; initial area = 4π × 4 × 10⁻⁶ = 16π × 10⁻⁶ m². Increase = 48π × 10⁻⁶ m². Work = 0.05 × 48 × 3.14 × 10⁻⁶ ≈ 7.5 × 10⁻⁶ J = 7.5 μJ. In a numerical-value item enter 7.54 if two decimals are asked.
:::

:::dikkat Count the surfaces
A soap bubble or a film on a wire frame has two surfaces; a liquid drop or an air bubble inside a liquid has one. Forgetting the second surface halves the excess pressure (2T/r instead of 4T/r) and the work needed to blow the bubble.
:::

**Exam tip:** In JEE Main, surface tension usually appears as excess pressure, energy of merging drops or capillary rise with "hr = constant"; in NEET, angle-of-contact and wetting statements are common.

## 9. Summary table and key ideas

| Topic | Key formula |
|---|---|
| g at height / depth | g(1 + h/R)⁻² ; g(1 − d/R) |
| Orbital speed, period | √(GM/r) ; 2π√(r³/GM) |
| Satellite energy | K : U : E = 1 : −2 : −1 |
| Escape speed | √(2GM/R) = √(2gR) |
| Young's modulus | FL/AΔL |
| Hydrostatic pressure | P₀ + ρgh |
| Bernoulli | P + ½ρv² + ρgh = constant |
| Terminal velocity | 2r²(ρ − σ)g/9η |
| Excess pressure | 2T/r (drop), 4T/r (bubble) |
| Capillary rise | 2T cosθ/rρg |

:::akilda Remember
- g is maximum at the surface: inverse-square above, linear below.
- Inside a shell: field zero, potential constant at −GM/R.
- Satellite energies scale as 1/r; total energy is negative and equals −K.
- Kepler's second law is conservation of angular momentum; T² ∝ a³ uses the semi-major axis.
- Bulk modulus for all states; Young's and shear only for solids.
- Continuity first, then Bernoulli; faster flow means lower pressure on the same streamline.
- v_t ∝ r²; hr = constant in capillaries; count surfaces for films and bubbles.
:::

**Exam tip:** Use the table as a final-day revision sheet; most single-concept NEET questions in these units are one of these ten formulas with a ratio twist.

## 10. Exam preparation: question types and strategies

NTA's JEE Main and NEET-UG syllabi list Gravitation and Properties of Solids and Liquids as separate units based on the NCERT Class 11 chapters on gravitation and on the mechanical properties of solids and of fluids (thermal properties of matter belong to the same NTA unit but are covered with heat).

### Typical question types

1. **Ratio questions:** g, v_e, v₀ or T for two planets or orbits; extensions of two wires; terminal velocities of drops. Write the proportionality first.
2. **Exact versus approximate formulae:** heights comparable with R need the exact expressions and energy conservation with −GMm/r.
3. **Graph questions:** E–r and V–r for spheres and shells; stress–strain curves (proportional limit, yield point, ultimate strength).
4. **Statement-based and assertion–reason:** "weightlessness means zero gravity" (false), "potential is zero inside a shell" (false), "Bernoulli applies to viscous flow" (false).
5. **Multi-step (JEE Main/Advanced):** satellite energy changes, rod stretching under its own weight, tank-draining time, jets from holes, merging drops.
6. **Numerical-value items:** heights, times, energies; round only at the end.

### Strategies

- Replace GM by gR² as soon as g and R are given.
- For fluids, draw a diagram with labelled levels and pressures; compare pressures at the same level in the same liquid.
- For surface tension, count surfaces and check whether the area increases or decreases.
- Check dimensions: [G] = M⁻¹L³T⁻², [η] = ML⁻¹T⁻¹, [T] = MT⁻², moduli = ML⁻¹T⁻².

**Exam tip:** When an option set mixes 2T/r and 4T/r, or g/2 and g/4, the examiner is testing exactly one idea — the number of surfaces or the power of r — so settle that idea before calculating anything.

:::dayanak Sources
- NCERT Physics Textbook for Class 11: "Gravitation", "Mechanical Properties of Solids" and "Mechanical Properties of Fluids"
- National Testing Agency (NTA), JEE Main Physics syllabus: units "Gravitation" and "Properties of solids and liquids"
- NTA, NEET-UG Physics syllabus (same NCERT units)
- JEE Advanced Physics syllabus (gravitation, elasticity, fluid mechanics, surface tension), published by the organising IIT
- All examples and questions are original and written for practice; they are not taken from past papers.
:::
