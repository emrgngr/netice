:::bilgi What you will learn
- Motion in one and two dimensions: equations of motion, graphs, calculus-based kinematics, projectiles and relative velocity
- Newton's laws, free-body diagrams, connected bodies, friction, apparent weight and circular motion (including banking)
- Work, energy and power: variable forces, the work–energy theorem, springs, collisions and the coefficient of restitution
- System of particles and rotational motion: centre of mass, torque, moment of inertia, angular momentum and rolling
- Gravitation: variation of g, escape and orbital speed, Kepler's laws and satellite energy
- How each idea is tested in JEE Main, JEE Advanced and NEET-UG, with ten solved examples
:::

## 1. Kinematics: describing motion

Mechanics is the largest block of the physics syllabus in JEE Main and NEET-UG, and kinematics is the language of the whole block. NTA lists Units and Measurement, Kinematics, Laws of Motion, Work–Energy–Power, Rotational Motion and Gravitation as separate units; in practice the same toolkit runs through all of them.

### Position, velocity and acceleration

Velocity is the rate of change of position, v = dx/dt, and acceleration is the rate of change of velocity, a = dv/dt = v·dv/dx. The last form is very useful when acceleration is given as a function of position. Average velocity is total displacement divided by total time; average speed is total path length divided by total time. They are equal only when the particle does not reverse direction.

For **constant acceleration** the three equations of motion apply:

- v = u + at
- s = ut + ½at²
- v² = u² + 2as
- Distance in the n-th second: s_n = u + (a/2)(2n − 1)

These equations are not valid when acceleration changes with time. In that case differentiate x(t) or integrate a(t). For example, if x = 2t³ − 3t², then v = 6t² − 6t and a = 12t − 6.

### Reading graphs

| Graph | Slope gives | Area gives |
|---|---|---|
| x–t | velocity | (no standard meaning) |
| v–t | acceleration | displacement |
| a–t | (jerk) | change in velocity |

A straight-line x–t graph means uniform velocity; a parabola means uniform acceleration. On a v–t graph, area below the time axis is negative displacement, so total distance is the sum of the magnitudes of the areas.

:::ornek Example 1 — Graph interpretation
A particle starts from rest. Its velocity increases uniformly to 12 m/s in 4 s, stays constant for 6 s, and then decreases uniformly to zero in 2 s. What is the total distance travelled?
A) 72 m
B) 96 m
C) 108 m
D) 120 m
E) 144 m
---
Draw the v–t graph: a trapezium. Area = ½ × 4 × 12 + 6 × 12 + ½ × 2 × 12 = 24 + 72 + 12 = 108 m. Answer: **C**. 144 m multiplies 12 m/s by the whole 12 s as if the speed were constant throughout; 72 m counts only the middle segment.
:::

### Motion in a plane and projectiles

In two dimensions, the horizontal and vertical motions are independent. For a projectile launched with speed u at angle θ from level ground (g downward, no air resistance):

- Time of flight T = 2u sinθ / g
- Maximum height H = u² sin²θ / 2g
- Horizontal range R = u² sin2θ / g, maximum (u²/g) at θ = 45°
- Angles θ and (90° − θ) give the same range
- Useful link: R = 4H cotθ, and the trajectory y = x tanθ − gx²/(2u² cos²θ) is a parabola

For a body thrown horizontally from height h with speed u: time = √(2h/g), and horizontal distance = u√(2h/g).

**Relative velocity:** the velocity of A relative to B is v_AB = v_A − v_B. Rain–man and river–boat problems are vector subtractions. To cross a river in the shortest time, head the boat perpendicular to the current (time = width / boat speed); to cross along the shortest path, head upstream at an angle where sinα = v_river/v_boat.

:::ornek Example 2 — Projectile with equal ranges
Two balls are thrown with the same speed from the same point on level ground at 30° and 60° to the horizontal. Which statement is correct?
A) They have the same range and the same maximum height.
B) They have the same range; the ratio of their maximum heights is 1 : 3.
C) They have the same range; the ratio of their maximum heights is 1 : 2.
D) They have the same time of flight but different ranges.
E) The ball at 60° travels farther horizontally.
---
sin(2 × 30°) = sin(2 × 60°) = √3/2, so the ranges are equal. Heights are in the ratio sin²30° : sin²60° = 1/4 : 3/4 = 1 : 3. Times of flight are in the ratio sin30° : sin60° = 1 : √3, so D is false. Answer: **B**.
:::

Exam tip: in NEET, projectile items are usually one-line ratio questions; in JEE Advanced, expect projectiles on inclined planes or combined with collisions.

## 2. Laws of motion

### Newton's three laws

1. **First law (inertia):** a body continues in its state of rest or uniform motion unless an external force acts on it. Inertia of rest explains why a passenger falls backward when a bus starts; inertia of motion explains falling forward when it stops.
2. **Second law:** F = dp/dt; for constant mass, F = ma. The impulse of a force equals the change in momentum: J = FΔt = Δp. A cricketer lowers his hands while catching to increase Δt and reduce the force.
3. **Third law:** forces occur in equal and opposite pairs acting on **different** bodies. Because they act on different bodies they never cancel each other.

**Law of conservation of linear momentum:** if the net external force on a system is zero, its total momentum stays constant. Recoil of a gun: m_g v_g = m_b v_b.

### The free-body diagram method

For every body, draw all the forces (weight, normal reaction, tension, friction, applied forces) and write F_net = ma along suitable axes. For connected bodies with an inextensible string, all bodies share the same magnitude of acceleration.

- Two blocks pushed together by F on a smooth floor: a = F/(m₁ + m₂), contact force on the second block = m₂F/(m₁ + m₂).
- Atwood machine: a = (m₂ − m₁)g/(m₁ + m₂), T = 2m₁m₂g/(m₁ + m₂).
- Lift: apparent weight N = m(g + a) when accelerating upward, m(g − a) when accelerating downward, zero in free fall.

### Friction

Static friction is **self-adjusting**: it takes exactly the value needed to prevent sliding, up to a maximum f_s(max) = μ_sN. Once sliding begins, kinetic friction f_k = μ_kN acts, with μ_k < μ_s. On an incline of angle θ, a block is on the verge of sliding when tanθ = μ_s (the angle of repose).

:::dikkat Common trap: μN is not always the friction
The value μN is the **maximum** static friction. If the applied force (or the component of weight along an incline) is smaller than μ_sN, the friction equals that applied force, not μN. Always compare the driving force with the limiting friction first. NEET regularly offers μN as a distractor.
:::

### Circular motion

A body moving with speed v in a circle of radius r has centripetal acceleration v²/r = ω²r directed towards the centre. Some real force must provide it:

- Car on a flat road: friction, so v_max = √(μrg).
- Banked road with no friction: tanθ = v²/(rg).
- Banked road with friction: v_max² = rg(μ + tanθ)/(1 − μ tanθ).
- Vertical circle with a string: minimum speed √(gl) at the top and √(5gl) at the bottom; tension difference between bottom and top = 6mg.

:::ornek Example 3 — Connected bodies (free-body diagram)
A 4 kg block on a smooth horizontal table is connected by a light string over a frictionless pulley at the edge to a hanging 1 kg block (g = 10 m/s²). What is the tension in the string?
A) 10 N
B) 8 N
C) 2 N
D) 5 N
E) 4 N
---
System: a = m_hanging g/(m₁ + m₂) = 10/5 = 2 m/s². For the block on the table the only horizontal force is the tension: T = 4 × 2 = 8 N. Check with the hanging block: 10 − T = 1 × 2 gives T = 8 N. Answer: **B**. 10 N would be correct only if the hanging block were at rest.
:::

:::ornek Example 4 — Friction, which statement is true?
A 5 kg box rests on a horizontal floor with μ_s = 0.5 and μ_k = 0.4 (g = 10 m/s²). A horizontal push of 20 N is applied. Which statement is correct?
A) The box moves and kinetic friction is 20 N.
B) The box moves with acceleration 0.4 m/s².
C) The box stays at rest and friction is 25 N.
D) The box stays at rest and friction is 20 N.
E) The box stays at rest and friction is zero.
---
Limiting friction = 0.5 × 50 = 25 N. The push (20 N) is less, so the box does not move and static friction balances the push: 20 N. Answer: **D**. If the push were 30 N the box would move with a = (30 − 0.4 × 50)/5 = 2 m/s².
:::

Exam tip: for every friction problem, compute limiting friction first; it takes ten seconds and avoids the most common mistake.

## 3. Work, energy and power

### Work and the work–energy theorem

Work done by a constant force is W = F·s = Fs cosθ. For a variable force, W = ∫F dx, which is the area under the F–x graph. The work–energy theorem says that the work done by **all** forces equals the change in kinetic energy: W_net = ΔK. This is often the fastest route when forces vary or the path is curved.

A force is **conservative** if the work it does is independent of path (gravity, spring force, electrostatic force). For such forces we define potential energy: F = −dU/dx. Gravitational PE near the surface is mgh; spring PE is ½kx². Friction is non-conservative.

**Power** is the rate of doing work: P = dW/dt = F·v. One horsepower is about 746 W. A vehicle moving at constant speed v against a resistive force f needs power fv.

### Collisions

Momentum is conserved in every collision (internal forces are large and brief). Kinetic energy is conserved only in **elastic** collisions.

| Collision type | Momentum | Kinetic energy | e |
|---|---|---|---|
| Perfectly elastic | conserved | conserved | 1 |
| Inelastic | conserved | partly lost | 0 < e < 1 |
| Perfectly inelastic | conserved | maximum loss | 0 |

For a one-dimensional elastic collision with m₂ initially at rest: v₁ = (m₁ − m₂)u/(m₁ + m₂) and v₂ = 2m₁u/(m₁ + m₂). Equal masses exchange velocities. The **coefficient of restitution** e = (speed of separation)/(speed of approach). A ball dropped from height h rises to e²h after one bounce.

:::ornek Example 5 — Work from a graph
A force acting on a body along the x-axis increases linearly from 0 at x = 0 to 10 N at x = 4 m, and then stays constant at 10 N up to x = 6 m. What is the work done from x = 0 to x = 6 m?
A) 20 J
B) 40 J
C) 60 J
D) 30 J
E) 50 J
---
Work is the area under the F–x graph: triangle ½ × 4 × 10 = 20 J plus rectangle 2 × 10 = 20 J, total 40 J. Answer: **B**. 60 J would assume 10 N over the full 6 m.
:::

:::ornek Example 6 — Perfectly inelastic collision (JEE style)
A 10 g bullet moving at 400 m/s embeds itself in a 1.99 kg wooden block hanging from a string. To what height does the block rise (g = 10 m/s²)?
A) 0.2 m
B) 0.4 m
C) 0.8 m
D) 2.0 m
E) 4.0 m
---
Momentum: 0.01 × 400 = 2.0 × V, so V = 2 m/s. Then energy conservation during the swing: h = V²/2g = 4/20 = 0.2 m. Answer: **A**. Using energy conservation during the impact itself is wrong, because kinetic energy is lost in a perfectly inelastic collision.
:::

Exam tip: split collision problems into stages, momentum during the impact and energy after it.

## 4. System of particles and rotational motion

### Centre of mass

For discrete particles r_cm = Σm_i r_i / Σm_i. For a uniform rod it is at the midpoint; for a semicircular ring it is at 2R/π from the centre; for a solid hemisphere at 3R/8. With no external force, the velocity of the centre of mass stays constant, even if the system explodes.

### Torque and angular momentum

Torque τ = r × F, magnitude rF sinθ. Its rotational analogue of Newton's second law is τ = Iα. Angular momentum L = r × p = Iω for a rigid body. If the net external torque is zero, L is conserved. This is why a skater spins faster on pulling in her arms; since KE = L²/2I, her kinetic energy increases (her muscles do work).

### Moment of inertia

| Body (mass M) | Axis | I |
|---|---|---|
| Thin ring, radius R | through centre, ⊥ plane | MR² |
| Disc, radius R | through centre, ⊥ plane | ½MR² |
| Solid sphere | diameter | (2/5)MR² |
| Hollow sphere | diameter | (2/3)MR² |
| Thin rod, length L | centre, ⊥ rod | ML²/12 |
| Thin rod, length L | end, ⊥ rod | ML²/3 |

**Parallel axis theorem:** I = I_cm + Md². **Perpendicular axis theorem** (plane bodies only): I_z = I_x + I_y. For a ring, I about a diameter is ½MR²; for a disc it is ¼MR².

### Rolling without slipping

The contact point is momentarily at rest, so v = ωR. Total KE = ½mv²(1 + k²/R²), where k is the radius of gyration. Down an incline, a = g sinθ/(1 + k²/R²). Static friction acts but does no work in pure rolling.

:::ornek Example 7 — Moment of inertia with the parallel axis theorem
What is the moment of inertia of a uniform disc of mass 2 kg and radius 0.5 m about an axis perpendicular to its plane passing through a point on its rim?
A) 0.25 kg m²
B) 0.50 kg m²
C) 0.75 kg m²
D) 1.00 kg m²
E) 1.25 kg m²
---
I_cm = ½MR² = ½ × 2 × 0.25 = 0.25 kg m². Parallel axis: I = 0.25 + MR² = 0.25 + 0.5 = 0.75 kg m². Answer: **C**. 0.25 kg m² is only the centre value; 0.50 kg m² is MR² alone.
:::

:::ornek Example 8 — Conservation of angular momentum (assertion type)
Assertion: When a person sitting on a freely rotating stool pulls a pair of dumbbells towards his chest, his angular speed increases. Reason: The net external torque about the axis is zero, so angular momentum is conserved while the moment of inertia decreases.
A) Both assertion and reason are true, and the reason correctly explains the assertion.
B) Both are true, but the reason does not explain the assertion.
C) The assertion is true, but the reason is false.
D) The assertion is false, but the reason is true.
E) Both assertion and reason are false.
---
Pulling the dumbbells inward lowers I. With no external torque, Iω stays constant, so ω increases. The reason gives exactly this explanation. Answer: **A**. This assertion–reason format appears in NEET; read both statements separately before judging the link.
:::

:::dikkat Do not confuse conservation of L with conservation of KE
When I changes with no external torque, angular momentum is conserved but rotational kinetic energy is not. If I becomes I/n, ω becomes nω and KE becomes n times larger. Answers claiming "KE remains constant" are traps.
:::

Exam tip: JEE Advanced combines rolling with collisions or friction; NEET asks for ratios of KE or which body reaches the bottom first.

## 5. Gravitation

### Newton's law and g

Every pair of point masses attracts with F = Gm₁m₂/r², with G = 6.67 × 10⁻¹¹ N m² kg⁻². At the Earth's surface g = GM/R² ≈ 9.8 m/s².

- At height h: g_h = GM/(R + h)² ≈ g(1 − 2h/R) when h ≪ R.
- At depth d: g_d = g(1 − d/R), zero at the centre.
- Effect of rotation: g at latitude λ is g − ω²R cos²λ; the effect is largest at the equator and zero at the poles.

### Potential energy, escape and orbital speed

Gravitational potential energy of two masses is U = −Gm₁m₂/r (zero at infinity). Escape speed from the surface v_e = √(2GM/R) = √(2gR) ≈ 11.2 km/s; it is independent of the mass of the body and the direction of projection. Orbital speed close to the surface v_o = √(gR) ≈ 7.9 km/s, so v_e = √2 v_o. For an orbit of radius r: v = √(GM/r), T = 2π√(r³/GM).

**Satellite energies:** K = GMm/2r, U = −GMm/r, E = −GMm/2r. Binding energy = GMm/2r. A geostationary satellite has a period of 24 h and orbits in the equatorial plane at a height of roughly 36 000 km.

### Kepler's laws

1. Orbits are ellipses with the Sun at one focus.
2. The radius vector sweeps equal areas in equal times (a consequence of conservation of angular momentum), so a planet moves fastest at perihelion.
3. T² ∝ a³, where a is the semi-major axis.

:::ornek Example 9 — Variation of g
At what height above the Earth's surface does the value of g become 64% of its value at the surface? (R = 6400 km)
A) 800 km
B) 1600 km
C) 2560 km
D) 3200 km
E) 1280 km
---
g_h/g = R²/(R + h)² = 0.64, so R/(R + h) = 0.8 and R + h = 8000 km, giving h = 1600 km. Answer: **B**. The approximation g(1 − 2h/R) would give h = 0.18R ≈ 1152 km; it is not valid when h is not small compared with R.
:::

:::ornek Example 10 — Satellite energy, multi-statement
A satellite in a circular orbit is shifted to a higher circular orbit. Consider: I. its orbital speed decreases; II. its total energy increases (becomes less negative); III. its period decreases. Which are correct?
A) I only
B) I and II only
C) II and III only
D) I and III only
E) I, II and III
---
v = √(GM/r) falls as r grows (I true). E = −GMm/2r becomes less negative, that is, it increases (II true). T ∝ r^(3/2) increases, so III is false. Answer: **B**.
:::

Exam tip: memorise the ratios v_e/v_o = √2 and K : U : E = 1 : −2 : −1; NEET often tests these in a single line.

## 6. Summary table

| Idea | Key relation | Typical trap |
|---|---|---|
| Uniform acceleration | v² = u² + 2as | using it for variable a |
| Projectile | R = u² sin2θ/g | forgetting sin²θ in H |
| Static friction | f ≤ μ_sN | writing μN always |
| Lift | N = m(g ± a) | sign of a |
| Elastic collision | v₂ = 2m₁u/(m₁ + m₂) | assuming KE always conserved |
| Rolling | a = g sinθ/(1 + k²/R²) | mass or radius dependence |
| Angular momentum | Iω = constant | KE wrongly constant |
| g with height/depth | 1/(R + h)², (1 − d/R) | small-h formula for large h |
| Orbits | T² ∝ r³, E = −GMm/2r | sign of total energy |

:::akilda Key takeaways
- Always draw a free-body diagram before writing equations.
- Compare the driving force with limiting friction before using μN.
- Momentum is conserved in every collision; kinetic energy only in elastic ones.
- Rolling order: solid sphere, disc, hollow sphere, ring.
- Escape speed is √2 times orbital speed near the surface; total energy of a bound orbit is negative.
:::

## 7. Question types and strategies

**1. Direct formula numericals (NEET, JEE Main).** Write the formula, substitute with units and check orders of magnitude. Typical items: equations of motion, power, g at height, escape speed.

**2. Ratio questions.** "If the radius is doubled and the mass halved..." Write the proportionality (v_e ∝ √(M/R), T ∝ r^(3/2)) and change only what changes. This saves time and avoids arithmetic errors.

**3. Graph-based items.** Identify what slope and area mean before reading values. For v–t graphs with negative portions, separate displacement from distance.

**4. Statement (I-II-III) and assertion–reason items (NEET).** Judge each statement independently; then check whether the reason actually explains the assertion.

**5. Multi-concept problems (JEE Advanced).** Break the motion into stages (impact, then swing; sliding, then rolling) and choose the conservation law that holds in each stage.

**6. Numerical-value answers (JEE Main Section B, JEE Advanced).** No options are given, so check the answer with a second method, for example dimensional analysis or a limiting case (θ = 0 or 90°, m₁ = m₂).

Exam tip: in the exam hall, spend at most two minutes on a mechanics numerical in the first pass; mark long rotational problems for review.

:::dayanak Sources and references
- National Testing Agency (NTA): JEE (Main) syllabus, Physics, units on kinematics, laws of motion, work–energy–power, rotational motion and gravitation (check the current information bulletin on the official website for the exam pattern).
- National Medical Commission (NMC) / NTA: NEET (UG) syllabus, Physics.
- NCERT Physics Textbook for Class XI, Part I (Units and Measurement to Gravitation).
- All examples and questions in this lesson are original and written for Netice Sınav.
:::
