:::bilgi What you will learn
- Centre of mass of discrete, continuous and hollowed bodies, and its motion
- Torque, static equilibrium and the best point for taking moments
- Moment of inertia of standard bodies, radius of gyration, and the parallel and perpendicular axis theorems
- Rotational dynamics about a fixed axis: τ = Iα, work, power and kinetic energy of rotation
- Angular momentum of a particle and of a rigid body, and when it is (and is not) conserved
- Rolling without slipping, rolling on inclines, the role of static friction and the transition from sliding to rolling
- Collisions in one and two dimensions, the coefficient of restitution and impulsive collisions with pivoted or free rigid bodies
- The question types used in JEE Main, JEE Advanced and NEET-UG, with twelve solved examples
:::

## 1. Centre of mass: the point that moves like a particle

The **centre of mass** (CM) is the point that moves as if the whole mass were concentrated there and all external forces acted on it. It need not lie inside the body (think of a ring).

### Locating the centre of mass

For discrete particles:

- x_cm = Σ mᵢxᵢ / Σ mᵢ, and similarly for y and z; in vector form r_cm = Σ mᵢrᵢ / M.

For a continuous body, replace the sums by integrals: r_cm = ∫ r dm / ∫ dm. ### Standard results worth knowing

| Body | Distance of CM from the centre (along the symmetry axis) |
|---|---|
| Semicircular ring (wire) of radius R | 2R/π |
| Semicircular disc (lamina) | 4R/3π |
| Hollow hemisphere (shell) | R/2 |
| Solid hemisphere | 3R/8 |
| Solid cone of height h | h/4 from the base |
| Hollow cone (surface only) | h/3 from the base |

### Bodies with cavities: the negative-mass trick

When a piece is cut out of a uniform body, treat the remaining body as "complete body + removed piece with negative mass". If the complete body has mass M with its CM at the origin and a piece of mass m with its CM at distance d is removed, the remainder has its CM at

- x = −m d / (M − m).

The minus sign tells you the CM moves away from the hole. For a uniform lamina the masses are proportional to areas; for a solid, to volumes.

:::ornek Example 1 — Body with a cavity
A uniform square plate of side 4a has a square piece of side 2a removed from one corner. How far does the centre of mass of the remaining plate lie from the centre of the original plate, measured along the diagonal?
A) a/3
B) √2a/3
C) √2a/2
D) a/2
E) 2√2a/3
---
Areas: full plate 16a², removed piece 4a², so the removed mass is one quarter of the total. The CM of the removed square is at (a, a) from the plate's centre, i.e. at distance √2a along the diagonal. Remaining CM: −(M/4)(√2a)/(3M/4) = −√2a/3, i.e. √2a/3 from the centre on the side away from the cut. Answer: **B**. a/3 is the shift of each coordinate separately; the question asks for the distance along the diagonal, which is √2 times larger.
:::

### Motion of the centre of mass

Summing Newton's second law over all particles, internal forces cancel in pairs (third law) and we get

- M a_cm = F_ext, and P_total = M v_cm.

Consequences that appear again and again in examinations:

- If F_ext = 0, v_cm is constant. A person walking on a boat on still water (no horizontal friction) moves the boat backward so that the CM of person + boat stays put.
- A shell that explodes in mid-air: the fragments scatter, but the CM continues on the original parabola until a fragment hits the ground (after which the ground's force is external).
- A rod falling on a smooth floor: the only external forces are vertical, so the CM falls straight down.

:::ornek Example 2 — Person on a boat
A man of mass 60 kg stands at one end of a 4 m long boat of mass 140 kg floating at rest on still water. He walks to the other end. Ignoring water resistance, how far does the boat move?
A) 0.8 m
B) 1.2 m
C) 1.7 m
D) 2.8 m
E) 4.0 m
---
No horizontal external force, so the CM does not move. If the boat moves x backward, the man's displacement relative to the ground is (4 − x) forward. Then 60(4 − x) = 140x, giving 240 = 200x and x = 1.2 m. Answer: **B**. 2.8 m is the man's displacement relative to the ground, not the boat's. 1.7 m comes from using the ratio 60/140 × 4, which forgets that the man's ground displacement is less than 4 m.
:::

**Exam tip:** In NEET the centre-of-mass item is usually a one-step calculation with discrete masses or a cavity; in JEE Advanced it is often hidden inside a "no external horizontal force" argument, so ask first which components of external force are zero.

## 2. Torque and the equilibrium of rigid bodies

### Torque as a vector

The turning effect of a force about a point O is the torque

- τ = r × F, magnitude rF sinθ = F × (perpendicular distance of the line of action from O).

The perpendicular distance is the **lever arm** (moment arm). In component form, τ_z = xF_y − yF_x; the order of the cross product fixes the sign. Counter-clockwise torques (viewed from +z) are positive along +k̂.

### Conditions of equilibrium

A rigid body is in mechanical equilibrium when

1. ΣF_ext = 0 (translational equilibrium), and
2. Στ_ext = 0 about any point (rotational equilibrium).

If the net force is zero, the net torque has the same value about every point, so you may choose the point freely. Choose it where unknown forces act: their torques vanish, and you get an equation with fewer unknowns.

### Ladder problems

For a uniform ladder of weight W and length L at angle θ with a rough floor and smooth wall:

- Floor: normal N₁ (up) and friction f (towards the wall).
- Wall: normal N₂ (horizontal, away from the wall).
- Torques about the foot: N₂ L sinθ = W (L/2) cosθ, so N₂ = (W/2) cotθ.
- f = N₂ and N₁ = W, so the ladder does not slip if μ ≥ (1/2) cotθ.

:::ornek Example 3 — Equilibrium with a hinged beam
A uniform horizontal beam of length 2 m and weight 100 N is hinged to a wall at one end. Its other end is held by a cable attached to the wall above the hinge, making 30° with the beam. A 50 N load hangs from the free end. What is the tension in the cable?
A) 100 N
B) 150 N
C) 200 N
D) 300 N
E) 173 N
---
Take torques about the hinge so that the unknown hinge force drops out. Clockwise: 100 × 1 + 50 × 2 = 200 N m. Counter-clockwise: the cable's vertical component T sin30° acts at 2 m, giving T × 0.5 × 2 = T. So T = 200 N. Answer: **C**. 100 N uses only the load's torque; 173 N uses cos30° instead of sin30° (the horizontal component of the cable passes through the hinge line and has no torque).
:::

:::dikkat Common mistake: torque of the weight
The weight of a uniform body acts at its centre of mass, not at the end where the support is. In beam and ladder problems many students multiply the weight by the full length L; the correct lever arm is the horizontal distance from the chosen point to the CM, which is (L/2) cosθ for a ladder at angle θ with the floor.
:::

**Exam tip:** Write the torque equation about the point with the most unknown forces before writing the force equations; in JEE Main most equilibrium items then reduce to one line.

## 3. Moment of inertia

### Definition and meaning

Moment of inertia about an axis:

- I = Σ mᵢrᵢ², or I = ∫ r² dm,

where r is the perpendicular distance from the axis. It is the rotational analogue of mass, but it depends on the axis and on the mass distribution.

The **radius of gyration** k is defined by I = Mk². It is the distance at which the whole mass could be placed (as a thin ring) to give the same moment of inertia. For a disc about its axis k = R/√2; for a solid sphere about a diameter k = √(2/5) R.

### Standard moments of inertia

| Body and axis | I |
|---|---|
| Thin rod, length L, through centre ⊥ to rod | ML²/12 |
| Thin rod, through one end ⊥ to rod | ML²/3 |
| Ring, through centre ⊥ to plane | MR² |
| Ring, about a diameter | MR²/2 |
| Disc, through centre ⊥ to plane | MR²/2 |
| Disc, about a diameter | MR²/4 |
| Solid cylinder about its axis | MR²/2 |
| Hollow (thin-walled) cylinder about its axis | MR² |
| Solid sphere, about a diameter | 2MR²/5 |
| Hollow sphere (thin shell), about a diameter | 2MR²/3 |
| Rectangular plate a × b, through centre ⊥ to plane | M(a² + b²)/12 |

### The two theorems

**Parallel axis theorem:** I = I_cm + Md², where d is the distance between the given axis and a parallel axis through the centre of mass. It works for any body, but one of the two axes must pass through the CM. Hence I is smallest about the axis through the CM among all parallel axes.

**Perpendicular axis theorem:** for a plane lamina, I_z = I_x + I_y, where x and y lie in the plane and z is perpendicular to it, all three meeting at a point. It does not apply to three-dimensional bodies such as spheres or cubes.

Combined, they give many results quickly. Disc about a diameter: by symmetry I_x = I_y, and I_x + I_y = MR²/2, so I_d = MR²/4. Disc about a tangent in its plane: MR²/4 + MR² = 5MR²/4. Disc about a tangent perpendicular to the plane: MR²/2 + MR² = 3MR²/2. Solid sphere about a tangent: 2MR²/5 + MR² = 7MR²/5.

:::ornek Example 4 — Composite body
Two identical uniform rods, each of mass m and length L, are joined to form a letter "T": the top bar is horizontal and the stem is attached at the bar's midpoint. What is the moment of inertia of the T about an axis perpendicular to its plane through the lower free end of the stem?
A) 2mL²/3
B) 4mL²/3
C) 17mL²/12
D) 7mL²/6
E) 5mL²/3
---
Stem about its own end: mL²/3. Top bar: its centre is at distance L from the axis, so by the parallel axis theorem I = mL²/12 + mL² = 13mL²/12. Total = 4mL²/12 + 13mL²/12 = 17mL²/12. Answer: **C**. 4mL²/3 forgets the bar's own mL²/12; 2mL²/3 treats both rods as if pivoted at their ends.
:::

:::ornek Example 5 — Statement-based (I, II, III)
Consider the following statements. I. The moment of inertia of a body about an axis through its centre of mass is the least among all parallel axes. II. The perpendicular axis theorem gives the moment of inertia of a solid sphere about a diameter as half that about another diameter. III. Two bodies of equal mass and equal radius can have different moments of inertia about their symmetry axes. Which are correct?
A) I only
B) I and III only
C) II and III only
D) I, II and III
E) III only
---
I is correct because I = I_cm + Md² ≥ I_cm. II is false: the theorem is valid only for plane laminas, and all diameters of a sphere are equivalent anyway. III is correct: a ring (MR²) and a disc (MR²/2) of the same mass and radius differ because their mass distributions differ. Answer: **B**.
:::

**Exam tip:** Do not memorise every axis separately. Memorise the five central values (rod, ring, disc, solid sphere, hollow sphere) and generate the rest from the two theorems; JEE Main often asks a composite body that can only be done this way.

## 4. Rotation about a fixed axis

### Dynamics: τ = Iα

For a rigid body rotating about a fixed axis, the component of net external torque along the axis equals Iα, where I is about that axis. This is Newton's second law for rotation. The same equation holds about an axis through the centre of mass even if that axis is accelerating, which is why we can apply it to rolling bodies.

### Work, energy and power

- Work done by a torque: W = ∫τ dθ (= τθ for constant torque).
- Rotational kinetic energy: K = ½Iω² = L²/2I.
- Work–energy theorem: W_net = ΔK.
- Power: P = τω.

### Pulleys with mass

For a pulley with mass the two string tensions differ, and their difference provides the torque. For a disc pulley (I = ½MR²) with masses m₁ > m₂ hanging on either side:

- a = (m₁ − m₂)g / (m₁ + m₂ + M/2).

:::ornek Example 6 — Atwood machine with a heavy pulley
Blocks of 5 kg and 3 kg hang on either side of a light string passing over a uniform disc pulley of mass 4 kg. The string does not slip. What is the acceleration of the blocks? (g = 10 m/s²)
A) 2.5 m/s²
B) 2.0 m/s²
C) 1.67 m/s²
D) 3.33 m/s²
E) 1.25 m/s²
---
a = (m₁ − m₂)g/(m₁ + m₂ + M/2) = (5 − 3) × 10/(5 + 3 + 2) = 20/10 = 2.0 m/s². Answer: **B**. 2.5 m/s² ignores the pulley; 1.67 m/s² uses the full pulley mass (correct only for a ring-shaped pulley).
:::

:::ornek Example 7 — Hinged rod released from horizontal
A uniform rod of length L hinged at one end is released from rest in the horizontal position. When the rod makes an angle of 30° below the horizontal, what is its angular speed?
A) √(3g/2L)
B) √(3g/L)
C) √(g/L)
D) √(3√3g/2L)
E) √(6g/L)
---
The CM falls (L/2) sin30° = L/4. Energy: mg(L/4) = ½(mL²/3)ω², so ω² = 3g/2L and ω = √(3g/2L). Answer: **A**. √(3g/L) is the value at the vertical position (CM falls L/2). √(3√3g/2L) uses cos30° for the fall, i.e. it confuses the angle with the vertical.
:::

**Exam tip:** For a rigid body hinged at a point, the pair "energy conservation for ω" and "τ = Iα about the hinge for α" solves almost every item; remember that the hinge force does no work and has no torque about the hinge.

## 5. Angular momentum and its conservation

### Angular momentum of a particle

For a particle with momentum p at position r from a point O,

- L = r × p, magnitude L = r p sinθ = p × (perpendicular distance of the line of motion from O).

### Angular momentum of a rigid body

For a rigid body rotating about a fixed symmetry axis, L = Iω, directed along the axis by the right-hand rule. For a rolling body, the angular momentum about a point on the ground is L = M v_cm R + I_cm ω (orbital part + spin part).

### Torque–angular momentum relation and conservation

- τ_ext = dL/dt (the rotational form of F = dp/dt).
- Angular impulse: ∫τ dt = ΔL.
- If τ_ext = 0 about a point, L about that point is conserved.

Typical cases are a skater or diver changing I, a person walking on a turntable, a planet in an elliptical orbit (central force, so v_p r_p = v_a r_a) and two coaxial wheels coupled by friction.

:::dikkat Conserved angular momentum does not mean conserved energy
When I changes or two rotating bodies couple, K = L²/2I changes even though L is constant. A skater pulling in her arms gains energy (from muscular work); two discs coupled by friction lose energy as heat. Options of the type "both L and K remain constant" are almost always wrong in these situations.
:::

:::ornek Example 8 — Person walking on a turntable
A turntable of moment of inertia 120 kg m² rotates freely at 1.5 rad/s with a 60 kg man standing at its rim, 2 m from the axis. He walks to a point 1 m from the axis. What is the new angular speed? (Treat the man as a point mass.)
A) 1.5 rad/s
B) 2.0 rad/s
C) 2.4 rad/s
D) 2.5 rad/s
E) 3.0 rad/s
---
Initial I = 120 + 60 × 2² = 360 kg m². Final I = 120 + 60 × 1² = 180 kg m². L conserved: 360 × 1.5 = 180 ω, so ω = 3.0 rad/s. Answer: **E**. 2.4 rad/s uses a linear (not squared) dependence on distance; 1.5 rad/s forgets that I changes.
:::

**Exam tip:** Before conserving angular momentum, name the point and check that every external force has zero torque about it; JEE Advanced often hides a hinge or contact force.

## 6. Rolling motion

### Kinematics of rolling without slipping

Rolling is a combination of translation of the centre with speed v and rotation about the centre with angular speed ω. "Without slipping" means the contact point has zero velocity relative to the surface: v = ωR (and a = αR).

- Velocity of the top point: 2v.
- Velocity of the contact point: 0 (it is the instantaneous axis of rotation).
- A rim point at the height of the centre: √2 v at 45°.
- Any point P: speed = ω × (distance of P from the contact point).

### Kinetic energy of a rolling body

- K = ½Mv² + ½I_cm ω² = ½Mv²(1 + k²/R²).

| Body | k²/R² | K_rot : K_trans | K_rot / K_total |
|---|---|---|---|
| Ring / hollow cylinder | 1 | 1 : 1 | 1/2 |
| Disc / solid cylinder | 1/2 | 1 : 2 | 1/3 |
| Solid sphere | 2/5 | 2 : 5 | 2/7 |
| Hollow sphere | 2/3 | 2 : 3 | 2/5 |

### Rolling down an incline

For a body rolling without slipping down an incline of angle θ:

- a = g sinθ / (1 + k²/R²)
- friction (up the incline) f = Mg sinθ × (k²/R²)/(1 + k²/R²)
- speed after a vertical drop h: v = √[2gh/(1 + k²/R²)]
- minimum coefficient of friction: μ_min = tanθ / (1 + R²/k²)

The smaller k²/R², the larger the acceleration: the solid sphere wins the race, then the disc (solid cylinder), then the hollow sphere and last the ring. Mass and radius do not matter. On a frictionless incline no torque acts about the CM, so the body slides without starting to rotate, and all bodies reach the bottom together.

:::ornek Example 9 — Rolling race with numbers
A hollow sphere rolls without slipping down an incline from rest through a vertical height of 3 m. What is its speed at the bottom? (g = 10 m/s²)
A) 7.7 m/s
B) 6.0 m/s
C) 5.5 m/s
D) 6.5 m/s
E) 4.2 m/s
---
v = √[2gh/(1 + k²/R²)] with k²/R² = 2/3: v² = 60/(5/3) = 36, so v = 6.0 m/s. Answer: **B**. 7.7 m/s is √(2gh) for sliding without friction; 6.5 m/s would be the solid sphere (v² = 60 × 5/7 ≈ 42.9). Notice that the hollow sphere is slower than the solid one from the same height.
:::

### Applied forces and the direction of friction

Static friction is not always opposite to the motion; it takes whatever value and direction is needed to keep v = ωR. For a horizontal force F applied at height h above the centre of a body of radius R on a rough floor:

- If the force is at the centre (h = 0), friction acts backward.
- If the force is at the top of a solid cylinder, friction acts forward with magnitude F/3.
- Friction is zero when h = k²/R, i.e. when F is applied at the "centre of percussion" height. For a solid sphere h = 2R/5, for a solid cylinder h = R/2.

### From sliding to rolling

A ball thrown onto a rough floor with speed v₀ and no spin first skids. Kinetic friction μMg decelerates the centre and its torque spins the ball up. Pure rolling starts when v = ωR. Since friction acts at the contact point, the angular momentum about any point on the floor is conserved:

- M v₀ R = M v R + I ω ⇒ v = v₀/(1 + k²/R²).

For a solid sphere v = 5v₀/7; for a ring v = v₀/2.

:::ornek Example 10 — Sliding to rolling (ring)
A ring of radius R is placed on a rough horizontal floor with its centre moving at 8 m/s and with no rotation. Coefficient of kinetic friction 0.4. How far does it travel before pure rolling begins? (g = 10 m/s²)
A) 4 m
B) 6 m
C) 8 m
D) 2 m
E) 12 m
---
Final speed v = v₀/2 = 4 m/s (ring, k²/R² = 1). Deceleration of the centre = μg = 4 m/s². Distance: v² = v₀² − 2as ⇒ 16 = 64 − 8s ⇒ s = 6 m. Answer: **B**. 8 m would be the stopping distance if friction stopped the ring completely, which never happens because rolling begins first.
:::

:::dikkat Do not assume friction always opposes the motion
In rolling problems friction may act forward, backward or be zero. Always assume a direction, write F + f = ma and the torque equation about the centre, and let the sign of f tell you the true direction. Students who fix the direction in advance often get both the magnitude and direction wrong.
:::

**Exam tip:** NEET asks KE ratios and speeds on inclines; JEE Advanced asks friction direction and sliding-to-rolling. The k²/R² table saves time in all of them.

## 7. Collisions and impulsive motion of rigid bodies

### Linear collisions

In every collision of an isolated system, total linear momentum is conserved. Kinetic energy is conserved only in elastic collisions. The **coefficient of restitution** e is defined along the line of impact:

- e = (relative speed of separation)/(relative speed of approach).
- e = 1: elastic; 0 < e < 1: partially inelastic; e = 0: perfectly inelastic (bodies stick).

For a 1-D collision with the second body at rest:

- v₁ = (m₁ − em₂)u/(m₁ + m₂), v₂ = (1 + e)m₁u/(m₁ + m₂).

For e = 1 these become v₁ = (m₁ − m₂)u/(m₁ + m₂) and v₂ = 2m₁u/(m₁ + m₂). Equal masses exchange velocities.

:::ornek Example 11 — Coefficient of restitution with numbers
A 2 kg ball moving at 4 m/s hits a 2 kg ball at rest head-on. The coefficient of restitution is 0.5. What are the velocities after the collision?
A) 0 and 4 m/s
B) 1 m/s and 3 m/s
C) 2 m/s and 2 m/s
D) 1.5 m/s and 2.5 m/s
E) −1 m/s and 5 m/s
---
v₁ = (m₁ − em₂)u/(m₁ + m₂) = (2 − 1) × 4/4 = 1 m/s; v₂ = (1 + e)m₁u/(m₁ + m₂) = 1.5 × 2 × 4/4 = 3 m/s. Answer: **B**. 0 and 4 m/s is the elastic case; 2 m/s and 2 m/s is the perfectly inelastic case. KE lost = 16 − (1 + 9) = 6 J.
:::

### Impulsive forces on rigid bodies

When a rigid body is struck:

- Free body: J = M Δv_cm and J × (lever arm about CM) = I_cm Δω.
- Body hinged at a fixed point: the hinge supplies an unknown impulse, so linear momentum is not conserved. Use conservation of angular momentum about the hinge instead.

For a free uniform rod of length L struck perpendicularly at one end with impulse J: v_cm = J/M, ω = 6J/ML, and the point 2L/3 from the struck end is momentarily at rest. For a rod hinged at one end and struck at distance x from the hinge, the hinge feels no impulse if x = 2L/3; this is the **centre of percussion**, the "sweet spot" of a cricket bat.

:::ornek Example 12 — Particle hits a pivoted rod
A uniform rod of mass 1.2 kg and length 1 m is pivoted at its centre and lies at rest on a smooth horizontal table. A 0.1 kg ball moving at 9 m/s perpendicular to the rod hits one end and stops dead. What is the angular speed of the rod after the impact?
A) 1.125 rad/s
B) 2.25 rad/s
C) 4.5 rad/s
D) 9 rad/s
E) 3.0 rad/s
---
Angular momentum about the pivot: before, m v (L/2) = 0.1 × 9 × 0.5 = 0.45 kg m²/s; after, the ball has none, so I ω = 0.45. I = ML²/12 = 0.1 kg m². ω = 4.5 rad/s. Answer: **C**. 2.25 rad/s uses I = ML²/6; 1.125 rad/s uses ML²/3 (end axis) although the rod is pivoted at its centre. Linear momentum is not conserved here because the pivot supplies an impulse.
:::

**Exam tip:** Decide first whether the body is free (conserve p and L about the CM) or hinged (conserve only L about the hinge); this removes most errors in impulse problems.

## 8. Summary table and key ideas

| Quantity | Linear motion | Rotational motion |
|---|---|---|
| Inertia | mass m | moment of inertia I = Σmr² |
| Cause of change | force F | torque τ = r × F |
| Second law | F = ma, F = dp/dt | τ = Iα, τ = dL/dt |
| Momentum | p = mv | L = Iω (rigid body), r × p (particle) |
| Kinetic energy | ½mv² | ½Iω² = L²/2I |
| Work and power | ∫F dx, P = Fv | ∫τ dθ, P = τω |
| Impulse | ∫F dt = Δp | ∫τ dt = ΔL |
| Conservation | F_ext = 0 ⇒ p constant | τ_ext = 0 ⇒ L constant |

:::akilda Remember
- I depends on the axis: quote the axis with every formula, and use I = I_cm + Md² or I_z = I_x + I_y (laminas only) to move between axes.
- Internal forces cannot move the centre of mass; cavities are negative masses.
- Rolling: v = ωR, a = g sinθ/(1 + k²/R²), fastest is the body with the smallest k²/R².
- Static friction in pure rolling does no work and can point either way.
- Zero external torque keeps L constant, not kinetic energy.
- Hinged body: conserve angular momentum about the hinge only. Free body: linear momentum plus angular momentum about the CM.
- e = √(h₂/h₁); elastic equal masses exchange velocities head-on and separate at 90° obliquely.
:::

**Exam tip:** Use the linear–rotational analogy table as a checklist: if you know the linear formula, its rotational twin is usually one substitution away, and the units confirm it.

## 9. Exam preparation: question types and strategies

### Typical question types

1. **Direct formula (NEET, JEE Main):** moment of inertia, radius of gyration, KE fractions in rolling.
2. **Ratio questions:** "ratio of speeds/accelerations/times of a ring and a disc rolling down the same incline". Strategy: write the general formula in terms of k²/R² and cancel everything else.
3. **Statement-based (I, II, III) and assertion–reason:** typical traps are "perpendicular axis theorem for a sphere", "friction always opposes motion" and "L conserved, so K conserved".
4. **Matching lists:** start with the pair you are surest of and eliminate options.
5. **Multi-step dynamics (JEE Main/Advanced):** pulley with mass, hinged rod, yo-yo, force at the top of a cylinder. Strategy: free-body diagram, F = ma for the CM, τ = Iα about the CM or a fixed axis, constraint a = αR.
6. **Conservation problems:** skater, turntable, bullet into a rod, coupled discs. Strategy: choose the point, check external torques, then conserve L; compute energy separately.
7. **Numerical-value questions (JEE Main Section B):** the answer is a number such as 33.33 or 2.7. Strategy: keep two extra significant figures until the end and watch the requested units.

### Strategies that save time

- Use energy methods for speeds and Newton's laws for accelerations and forces.
- For pure rolling on a fixed surface, torques about the contact point give the acceleration in one line: τ_P = I_P α with I_P = I_cm + MR².
- Check limiting cases: a frictionless incline should give a = g sinθ; a massless pulley should give the usual Atwood result.

**Exam tip:** In the examination hall, spend the first ten seconds of every rotation question deciding three things — the axis, the point for torques or angular momentum, and whether slipping occurs — and the algebra that follows will be short.

:::dayanak Sources
- NCERT Physics Textbook for Class 11, Part I: "System of Particles and Rotational Motion" and "Work, Energy and Power" (collisions)
- National Testing Agency (NTA), JEE Main Physics syllabus: units "Rotational motion" and "Work, energy and power"
- NTA, NEET-UG Physics syllabus (NCERT Class 11 units on rotational motion)
- JEE Advanced Physics syllabus (rigid-body dynamics, rolling, collisions), published by the organising IIT
- All examples and questions are original and written for practice; they are not taken from past papers.
:::
