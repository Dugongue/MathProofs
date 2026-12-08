# Continuous sections of punctured-sphere families cut out by a curve in P¹ × P¹

Status: written proof, not independently audited. Informal mathematics, no computation.

## 0. Setting

Let D ⊂ P¹_t × P¹_y be a reduced algebraic curve defined over Q̄ that contains no vertical line {t_0} × P¹. Put V = (P¹ × P¹) ∖ D and let f: V → P¹_t be the first projection. This is a family of relative dimension one: the fibre over t is P¹ minus the finite set D_t. A **continuous section** is a continuous map s: P¹ → P¹ with s(t) ∉ D_t for every t, including the finitely many t where points of D_t collide (the atypical values).

These families are the genus-0 case of the question of continuous sections of algebraic curve families over P¹, which earlier packages left open beyond two atypical values. When D_t has m ≥ 4 points, the fibre group N = π₁(P¹ ∖ D_t) is free of rank m − 1 and the monodromy can be infinite.

Homology. H₂(P¹ × P¹) has basis A = [pt × P¹] (a fibre) and B = [P¹ × pt]. Then A² = B² = 0 and A·B = 1. Write [D] = mB + eA. Here m = D·A is the number of points in a general fibre, and e = D·B is the degree of the second projection D → P¹_y. The graph Γ_s of a continuous map s of degree k has [Γ_s] = B + kA, since Γ_s·A = 1 and Γ_s·B = deg s.

## 1. The intersection obstruction

**Proposition 1.** If D has a continuous section s, then m divides e, and deg s = −e/m. In particular every continuous section has the same degree, and none is holomorphic when e > 0.

*Proof.* Γ_s is a 2-cycle disjoint from D, so [Γ_s]·[D] = 0. Also (B + kA)·(mB + eA) = e + km. So km = −e. A holomorphic map P¹ → P¹ has degree ≥ 0, so a holomorphic section would need e ≤ 0. Since D is effective, e ≥ 0, and e = 0 forces every component of D to be a horizontal line (Proposition 2). ∎

The same computation in a Hirzebruch surface F_n, with [D] = mσ₀ + eF and a section class σ₀ + kF, gives k = n − e/m. So again m | e is necessary.

**Proposition 2 (horizontal components).** Suppose D contains a horizontal line P¹ × {p}. Then a continuous section exists if and only if e = 0, that is, if and only if D is a finite union of horizontal lines.

*Proof.* A section avoids p, so it maps P¹ into P¹ ∖ {p} ≅ ℂ, which is contractible. So it has degree 0, and Proposition 1 gives e = 0. An irreducible curve with D·B = 0 meets no horizontal line except possibly by containing it, so it is a horizontal line. Conversely, if D is a finite union of horizontal lines, any constant section at a point not in D works. ∎

**Example 3 (Legendre family, no section).** Let D = {y = 0} ∪ {y = 1} ∪ {y = ∞} ∪ {y = t}. Its fibre over t is P¹ ∖ {0, 1, ∞, t}. There are three atypical values (t = 0, 1, ∞), the monodromy is infinite (it is the point-pushing image of π₁(P¹ ∖ {0, 1, ∞}) in the mapping class group of the four-punctured sphere, injective by the Birman exact sequence), and m = 4, e = 1. By Proposition 1 or 2 there is no continuous section.

## 2. Antipodal sections

Identify P¹ with the unit sphere S² ⊂ ℝ³, and PSU(2) with the rotation group SO(3). The antipodal map a(x) = −x is antiholomorphic of degree −1. In the coordinate y it is y ↦ −1/ȳ.

**Theorem 4.** Let R_1, …, R_m be distinct rotations in PSU(2) with algebraic matrix entries, none of which is a rotation by angle π. Let D = Γ_{R_1} ∪ … ∪ Γ_{R_m} be the union of their graphs. Then:

(a) the antipodal map is a continuous section of V → P¹; it is real-algebraic and antiholomorphic;
(b) V has no holomorphic section, and every continuous section has degree −1;
(c) the atypical values are the fixed points of the non-identity rotations R_j^{-1}R_i (i ≠ j), two for each pair.

*Proof.* (a) a(x) = R_i(x) means R_i x = −x, so −1 is an eigenvalue of R_i. For a rotation this holds iff its angle is π. (b) Each Γ_{R_i} has class B + A, so [D] = mB + mA, with e = m. By Proposition 1, sections have degree −1, and no holomorphic map has negative degree. (c) The points of D_t collide exactly when R_i t = R_j t for some i ≠ j. ∎

**Corollary 5 (infinite monodromy, many degenerations, continuous but not holomorphic).** Take m = 4, R_1 = id, and R_2, R_3, R_4 the quarter-turns about the three coordinate axes. In the coordinate y, R_2 is y ↦ iy and R_3 is y ↦ (y + 1)/(1 − y), and R_4 is y ↦ (y + i)/(iy + 1), the quarter-turn about the remaining axis. Normalised to SU(2), each of these matrices has trace of absolute value √2 = 2|cos(θ/2)|, so its rotation angle is θ = π/2. None is a half-turn, so Theorem 4 applies. The family V has:

- an antipodal continuous section, and no holomorphic section;
- at least three atypical values. R_1 and R_2 collide at the two poles of the z-axis, and R_1 and R_3 at the two poles of the x-axis, so there are already four distinct ones;
- infinite monodromy. The cross-ratio λ(t) of (R_1t, R_2t, R_3t, R_4t) is a rational function of t. It is not constant: it takes a value in {0, 1, ∞} at a collision and other values elsewhere. Normalising the first three points to 0, 1, ∞ by a Möbius map depending algebraically on t identifies V, over the complement of the atypical values, with the pull-back by λ of the universal four-punctured-sphere family over P¹ ∖ {0, 1, ∞}. The image λ_*π₁ has finite index in π₁(P¹ ∖ {0, 1, ∞}), so it is a non-trivial free group. The point-pushing monodromy of the universal family is injective (Birman exact sequence), so the monodromy of V is infinite.

Comparison with the elliptic case. For nodal Weierstrass elliptic surfaces, continuous sections disjoint from the zero section exist, and they are non-holomorphic when the Mordell–Weil group is trivial. Theorem 4 is the genus-0 analogue, and here the obstruction to holomorphy is a sign (negative degree) rather than Mordell–Weil.

## 3. What the examples show about the general problem

1. Over P¹ with three or more atypical values and infinite monodromy, both answers occur: no section (Example 3) and a section that is not holomorphic (Corollary 5). The negative example is decided by homology alone. The positive example has a section that no holomorphic or algebraic search finds; a search over real-algebraic (or piecewise-linear) maps does find it. The semi-algorithm of the earlier package halts on both, since it searches topological solutions of the gluing equation and checks the obstruction in finite quotients.
2. For m ≤ 3 the problem was already decided by earlier packages: m ≤ 2 gives an abelian fibre group, and for m = 3 the mapping class group of the thrice-punctured sphere is finite.
3. The first open case in this genus-0 family is m = 4 with 4 | e, no horizontal component, infinite monodromy, and D not a union of graphs of rotations that avoid a common fixed-point-free map.

## 4. Open questions

1. For D ⊂ P¹ × P¹ with m = 4 and 4 | e, is m | e together with the vanishing of the meridian obstruction of the earlier package sufficient for a continuous section? If it is not, find the first counterexample.
2. Is section existence decidable for curves D in P¹ × P¹, as the first infinite-monodromy subclass in relative dimension one?
3. Does every D with m | e, e > 0 and a continuous section admit a real-algebraic one (as in Theorem 4)?
