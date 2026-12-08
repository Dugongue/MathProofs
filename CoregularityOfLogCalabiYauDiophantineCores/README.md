# Coregularity of the log Calabi–Yau Diophantine cores

**Status: Theorem 2 unconditional (a written-out form of the classical Markoff–Hurwitz descent); §1 and §3 unconditional geometry and quoted arithmetic; Proposition 4 conditional on the integral Hasse principle for sums of three cubes (Heath-Brown's conjecture); Conjecture C is a conjecture; §5 conditional on effective abc over Q and on an effective Lang–Vojta statement for surfaces, both named there. Informal, not independently audited.** Earlier packages of this repository are cited by name and commit. They are informal and unaudited.

Under effective abc, the open part of the programme is the genus-one oracle plus the *abc-inert* surfaces (ManinDecidabilityMapUnderEffectiveAbc `7c6bb1b`). The most prominent inert surfaces are log Calabi–Yau: sums of three cubes, the quartic del Pezzo core Δ of quadratic systems in four unknowns (QuadraticSystemsInFourUnknownsThreeHardCores `3fac23e`), and the H_3 strata. Log Calabi–Yau surfaces are special in Campana's sense, so no form of abc acts on them. This package asks which of them are actually hard. The answer is organised by one invariant of the boundary, the **coregularity**: whether the curve at infinity is a cycle of rational curves (coregularity 0) or a smooth genus-one curve (coregularity 1).

## Results

| # | Statement | Hypotheses | Status |
|---|---|---|---|
| Prop 1 | Cubic surfaces f = 0 in A³ with at most du Val singularities are log Calabi–Yau exactly when the boundary cubic F₃ = 0 is reduced with at most nodes. Coregularity 1: F₃ smooth (sums of three cubes, generic cubics). Coregularity 0: nodal cubic, conic plus secant line, triangle (Markoff-type surfaces). Δ is coregularity 1 when its boundary quartic is smooth | none | proved (classical geometry) |
| Thm 2 | For the four-parameter Markoff-type family x² + y² + z² + xyz = ax + by + cz + d (a, b, c, d ∈ Z), every integral point is carried by Vieta involutions to one with a coordinate of absolute value ≤ 3 + 2√B, B = max(1, abs(a), abs(b), abs(c), abs(d)). Hence integral-point existence is decidable, uniformly in (a, b, c, d), by finitely many binary quadratic problems | none | proved |
| Prop 3 | Sums of three cubes is the coregularity-one core with constant boundary: for every k the curve at infinity is the Fermat cubic u³ + v³ + w³ = 0, an elliptic curve with complex multiplication, three rational points and rank 0. No genus-one residue enters | none | proved (quoted arithmetic of the Fermat cubic) |
| Prop 4 | Under Heath-Brown's conjecture (every k ≢ ±4 mod 9 is a sum of three integer cubes), sums of three cubes is decidable, in fact in P; there is no integral Brauer–Manin obstruction beyond the congruence (Colliot-Thélène–Wittenberg, quoted) | Heath-Brown's conjecture | prior art, recorded |
| Prop 4′ | Sums of three cubes reduces to quadratic systems in five unknowns, so it lies at the first open level of the QS(v) ladder (QS(4) ≡_tt Γ ⊕ Δ under effective abc; v* ≥ 5) | none (effective abc only for the QS(4) comparison) | proved |
| Conj C | Coregularity law: integral points on affine log Calabi–Yau surfaces of coregularity 0 are decidable; the hard log Calabi–Yau cores are exactly the coregularity-one ones | — | conjecture, evidence Thm 2 |
| §5 | Extreme statement and contrapositive for three unknowns | effective abc over Q, effective log Lang–Vojta for surfaces, Conj C | conditional |

## 1. Boundary types (Proposition 1)

Let f ∈ Z[x, y, z] have degree 3 with leading form F₃, let X̄ ⊂ P³ be the projective closure, assumed normal with at most du Val singularities and smooth along the plane at infinity, and D = X̄ ∩ {w = 0} ≅ {F₃ = 0} ⊂ P². Adjunction gives K_X̄ + D ∼ −H + H = 0. The pair (X̄, D) is log canonical, hence X = X̄ ∖ D is log Calabi–Yau, iff D is a reduced curve with at most nodes (ordinary double points). For plane cubics this leaves four types:
- **coregularity 1:** D smooth, a genus-one curve. Examples: x³ + y³ + z³ = k; the generic cubic.
- **coregularity 0** (D contains a cycle of rational curves, dual complex a circle): nodal irreducible cubic; conic plus a secant line; triangle of lines. The triangle F₃ = xyz contains the Markoff-type surfaces x² + y² + z² + xyz = ax + by + cz + d.

Cuspidal cubics, conics with a tangent line, three concurrent lines and non-reduced cubics give pairs that are not log canonical; those surfaces are not log Calabi–Yau and are outside this package.

For Δ, the closure is a quartic del Pezzo surface W̄ = {Q₁ = Q₂ = 0} ⊂ P⁴ and the boundary is the curve Q₁ = Q₂ = 0 in the hyperplane at infinity, a genus-one quartic when smooth (coregularity 1) and a cycle of conics or lines in its nodal degenerations (coregularity 0). IntegralBrauerManinForLogQuarticDelPezzo (`b35f180`) found that the transcendental part of the Brauer group of Δ is carried by this genus-one boundary, so the genus-one core Γ re-enters Δ at infinity. That is a coregularity-one phenomenon.

## 2. Coregularity 0: the Markoff-type family is decidable (Theorem 2)

**Theorem 2.** Let a, b, c, d ∈ Z, B = max(1, |a|, |b|, |c|, |d|), and X: x² + y² + z² + xyz = ax + by + cz + d. Put C = 3 + 2√B. Then X(Z) ≠ ∅ iff for some coordinate, say z, some z₀ ∈ Z with |z₀| ≤ C makes the conic

  x² + y² + z₀xy − ax − by + (z₀² − cz₀ − d) = 0

have an integral point (and symmetrically for x and y). Each of these is a single quadratic equation in two integer unknowns, which is decidable (Gauss, Lagrange; Siegel for single quadratic equations). So X(Z) ≠ ∅ is decidable, uniformly in (a, b, c, d).

*Proof.* The equation is monic quadratic in each variable. For a point (x, y, z), the Vieta involution in x replaces x by the other root x′ of T² + (yz − a)T + (y² + z² − by − cz − d) = 0, so

  x + x′ = a − yz, x·x′ = P := y² + z² − by − cz − d,

and x′ ∈ Z. The involutions preserve X(Z). Let (x, y, z) ∈ X(Z) and order the coordinates so that |x| ≥ |y| ≥ |z|. Suppose |z| > C. We show |x′| < |x|. If not, then |x|² ≤ |x||x′| = |P| ≤ 2y² + 2B|y| + B ≤ 2y² + 3B|y|. On the interval |y| ≤ t ≤ √|P| the function t + |P|/t is largest at t = |y|, so

  |y||z| − B ≤ |a − yz| = |x + x′| ≤ |x| + |P|/|x| ≤ |y| + |P|/|y| ≤ 3|y| + 3B.

Dividing by |y| ≥ |z|: |z| ≤ 3 + 4B/|z|, i.e. |z|² − 3|z| − 4B ≤ 0, so |z| ≤ (3 + √(9 + 16B))/2 ≤ 3 + 2√B = C, a contradiction. Hence the involution in the largest coordinate strictly lowers |x| + |y| + |z| while the smallest coordinate exceeds C. Iterating, every integral point is carried within X(Z) to one whose smallest coordinate has absolute value ≤ C, and fixing that coordinate gives one of the listed conics. Conversely an integral point on a listed conic is a point of X(Z). ∎

*Remarks.* (i) The family contains the classical Markoff surfaces x² + y² + z² − xyz = k (substitute z ↦ −z). For those, the descent and the finiteness of the fundamental set are due to Markoff, Hurwitz and Mordell (1953) and were made explicit by Ghosh–Sarnak (2017). Whang (2020) proved that integral points on the whole four-parameter family form finitely many orbits under the group generated by the involutions, apart from degenerate fibres. Theorem 2 is the decision-theoretic consequence, with an explicit and elementary bound; the conic fibres over small coordinates are exactly where the infinitely many non-descending points live, and they are decided by binary quadratic theory. (ii) These surfaces are log Calabi–Yau with triangle boundary, hence special and abc-inert (`ad51da3` Thm B(ii)), and their integral points are often Zariski dense. So an inert surface with dense integral points can be decidable for a structural reason, a descent group, that abc does not see.

## 3. Coregularity 1: sums of three cubes and Δ

**Proposition 3 (constant boundary).** For every k, the boundary of X_k: x³ + y³ + z³ = k is the Fermat cubic E: u³ + v³ + w³ = 0 in P². E is an elliptic curve over Q with complex multiplication by Z[(1 + √−3)/2] (conductor 27); E(Q) consists of the three points with one coordinate 0 and the other two opposite (Euler's case n = 3 of Fermat), so rank 0; Sha(E) is finite (Coates–Wiles and Rubin for CM curves of analytic rank 0). All quoted. So the genus-one curve at infinity of the three-cubes family is a single, fully understood curve, independent of k. In the language of `b35f180`, whatever Brauer classes the boundary contributes are governed by this one curve: **sums of three cubes carries no genus-one residue**. It is the purest coregularity-one core, and its difficulty is entirely in the interior.

**Proposition 4 (conditional, prior art).** Assume Heath-Brown's conjecture: every integer k ≢ ±4 (mod 9) is a sum of three integer cubes (Heath-Brown 1992, with an asymptotic for the number of representations). Then {k : x³ + y³ + z³ = k has an integral solution} = {k : k ≢ ±4 mod 9}, which is decidable in polynomial time. Colliot-Thélène and Wittenberg (2012) showed that the integral Brauer–Manin obstruction gives nothing beyond the congruence mod 9 for this family, so the conjecture is the integral Hasse principle for X_k. Booker and Sutherland's computations (33, 42, and the third representation of 3) are consistent with it. We record this only to place the core: unconditionally, decidability of three cubes is open, and no form of abc bears on it.

**Proposition 4′ (where three cubes sits on the QS(v) ladder).** x³ + y³ + z³ = k ⟺ ∃ p, q: (x + y)p + zq = k, p = x² − xy + y², q = z², a system of quadratic equations in the five unknowns x, y, z, p, q. So sums of three cubes ≤_m QS(5). Under effective abc, QS(4) ≡_tt Γ ⊕ Δ (`7c6bb1b`), and the threshold v* of the QS(v) ladder satisfies v* ≥ 5 (`1d0b112`). Three cubes therefore enters at the first level of the ladder not yet decomposed into named cores.

**Δ.** By `b35f180` and DecidableSubfamiliesOfTheQuarticDelPezzoCore (`f05dea0`): decidable when W̄ is Q-rational (rational line, conic bundle with a section, rational singular point), and decidable conditionally on integral Brauer–Manin being the only obstruction plus an effective transcendental part. Its genus-one boundary brings Γ-type input. Proposition 1 adds: the nodal degenerations of the boundary are coregularity 0 and are the cases predicted decidable by Conjecture C.

## 4. The coregularity conjecture

**Conjecture C.** Let X be an affine log Calabi–Yau surface over Z (X̄ normal projective, D a reduced boundary with (X̄, D) log canonical, K_X̄ + D ∼ 0, X = X̄ ∖ D). If (X̄, D) has coregularity 0, then X(Z) ≠ ∅ is decidable, uniformly in computable families.

Evidence: Theorem 2 (the whole Markoff-type family). The torus G_m² and norm-type surfaces with toric boundary, where integral points are governed by units (Dirichlet) and binary forms. The structure theory of Gross–Hacking–Keel for log Calabi–Yau surfaces with maximal boundary (theta functions, and in many cases large automorphism groups that can act on integral points, as the Vieta group does in Theorem 2). In coregularity 1 no infinite descent group is known for three cubes or for generic Δ, and the boundary is a genus-one curve.

If Conjecture C holds, the hard log Calabi–Yau cores of the programme are exactly the coregularity-one ones: sums of three cubes, generic Δ, and cubic surfaces with smooth boundary. Whether the H_3 strata (`66bfeca`, `636b5fd`) are coregularity 0 or 1 is not settled here; strata with toric or product boundary would fall under Conjecture C.

## 5. Extreme statement and contrapositive in three unknowns

Hypotheses, named separately. (abc) effective abc over Q. (LV₂) effective log Lang–Vojta for surfaces over Z: for a log general type surface, the integral points off a computable proper closed subset are finite and computable. (C) Conjecture C.

**Statement (conditional on abc + LV₂ + C).** Integral solvability of a single equation f(x, y, z) = 0 over Z reduces, Turing, to integral points on coregularity-one log Calabi–Yau pieces, on log Kodaira dimension −∞ pieces, and on special pieces of log Kodaira dimension 1. *Sketch.* Decompose the surface into components and resolve. Curves: (abc), `7c6bb1b`. Log general type pieces: (LV₂), then curves. Non-special pieces of log Kodaira dimension 1: the log Iitaka fibration has hyperbolic orbifold base, so `ad51da3` Lemma 1 and (abc) confine points to finitely many fibres. Log Calabi–Yau pieces of coregularity 0: (C). What is left is the list. ∎

**Contrapositive.** If integral solvability of three-unknown equations over Z is undecidable (ν(Z) = 3), then (abc), (LV₂) or (C) fails, or the undecidability is carried by one of the three residual classes, the first of which contains sums of three cubes. Combined with InfMultiplicityInertnessOfAffineHypersurfaces (`4447df6`): smooth tame surfaces of degree 4 in A³ are inert, so for them the whole weight rests on (LV₂). If these surfaces carried undecidability, effective log Lang–Vojta would fail for log K3-type surfaces of degree 4.

## 6. Open questions

1. Prove Conjecture C beyond the Markoff-type family, for instance for cubic surfaces with a conic plus secant line at infinity, or for nodal degenerations of Δ.
2. Is there any infinite-order automorphism of x³ + y³ + z³ = k as an affine surface over Z, or of a generic cubic surface with smooth boundary? A descent group in coregularity 1 would be a new tool.
3. Is Δ (generic, coregularity 1) many-one reducible to a cubic surface problem with smooth boundary, or conversely? Proposition 4′ puts three cubes in QS(5); Δ is in QS(4). A reduction three cubes ≤ Δ would collapse the first two open levels of the ladder.
4. Classify the H_3 strata by coregularity.

## 7. Credits and prior art

Markoff, Hurwitz, Mordell (Markoff-type descent), Ghosh and Sarnak (integral points on Markoff surfaces, 2017), Whang (nonlinear descent on moduli of local systems, 2020); Heath-Brown (sums of three cubes, 1992); Colliot-Thélène and Wittenberg (integral Brauer–Manin for sums of three cubes, 2012); Booker and Sutherland (computations); Coates–Wiles and Rubin (CM curves); Gauss, Lagrange and Siegel (binary and single quadratic equations); Gross, Hacking and Keel (log Calabi–Yau surfaces and cluster structures); Campana (special varieties). Repository packages cited by commit are earlier informal, unaudited work. The new content is the coregularity organisation of the inert cores, Theorem 2 as a uniform decision procedure with an explicit bound, the constant-boundary observation for three cubes, the QS(5) placement and Conjecture C.
