# Rotation groups of every quadratic form of dimension at least three have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited.

## 0. Setting and inputs

K is a number field and q a nondegenerate quadratic form over K of dimension 4 whose discriminant δ is **not** a square. Put L = K(√δ). The *existential theory with constants* of a group is the set of true sentences ∃x̄ Φ, with Φ a quantifier-free formula (Boolean combination of equations and inequations) in words in the variables and constants from the group.

Inputs.
- **(★)** ℤ is Diophantine in every number field, so H10(F) is Σ⁰₁-complete for every number field F (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971; over ℚ, arXiv 2611.16130).
- **(Seg)** AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, §2: for an anisotropic ternary form over a field F, Hilbert's segment arithmetic in Π = ℙ²(F), with "point on the line with pole p" read as orthogonality, interprets (F, +, ·) using explicit constant points, joins, meets and one non-incidence "x ≠ X∞" per field variable; no join or meet degenerates on affine inputs (Lemma 2.1 there).
- **(Perp)** NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, Theorem 2.1 (completeness half): let B be a quaternion division algebra over a number field F and v, p ∈ B_0 nonzero pure with B(v, p) = 0. Then there are g ∈ F(v), h ∈ F(p) of reduced norm 1, both of nonzero trace and noncentral, and z ∈ SL_1(B)(F), with z(gh)z^{-1} = gh^{-1}. (In the proof there, a ∉ {0, ±1}; c(u) = 0 for at most two u, which the Zariski-dense set of Châtelet points avoids; in the square case any g, h of nonzero trace work, e.g. γ_v = (1 + v)²/(1 + q(v)), or (1 + 2v)²/(1 + 4q(v)) when q(v) = 1.)
- **(Cl)** Even Clifford algebra and Clifford group of a 4-dimensional form (Knus–Merkurjev–Rost–Tignol, *The Book of Involutions*, §15; Lam, *Introduction to Quadratic Forms over Fields*, Ch. V): C_0(q) = B′ is a quaternion algebra over its centre L; the Clifford group Γ⁺ = {b ∈ B′^× : bVb^{-1} = V} gives an exact sequence 1 → K^× → Γ⁺(K) → SO(q)(K) → 1; every b ∈ Γ⁺(K) has Nrd_{B′/L}(b) ∈ K^× (the spinor norm); Spin(q) = R_{L/K} SL_1(B′), so SL_1(B′)(L) ⊆ Γ⁺(K), with image the spinor kernel.

**Lemma 0.1.** q is K-anisotropic iff B′ is a division algebra.

*Proof.* The K-rank of SO(q) is the Witt index of q. Spin(q) → SO(q) is a central isogeny, so both have the same K-rank, and the K-rank of Spin(q) = R_{L/K} SL_1(B′) equals the L-rank of SL_1(B′), which is 0 iff B′ is a division algebra. ∎

Write ε for the class of √δ ∈ L^× in Γ⁺(K)/K^× when √δ ∈ Γ⁺(K) (it is, since Nrd(√δ) = δ ∈ K^×): it is the element −1 of SO(q)(K).

## 1. The anisotropic case

Assume q anisotropic, so B′ is a quaternion division algebra over the number field L (Lemma 0.1). Let B′_0 be its pure part, q′ = Nrd|_{B′_0} (anisotropic ternary over L) with polar form B′. Write G := SO(q)(K) = Γ⁺(K)/K^× and, for x ∈ G, X ∈ Γ⁺(K) for a lift.

**Lemma 1.1 (commuting in the quotient).** For x, y ∈ G: xy = yx iff XY = YX or XY = −YX. If XY = −YX then X and Y are both pure.

*Proof.* xy = yx iff XY = λYX with λ ∈ K^×; taking Nrd gives λ² = 1. If XY = −YX then X Y X^{-1} = −Y, and the reduced trace is conjugation invariant, so tr Y = 0; symmetrically tr X = 0. ∎

**Lemma 1.2 (the centre and nonpurity).** Fix two norm-one constants C_1 = γ_{f_1}, C_2 = γ_{f_2} ∈ SL_1(B′)(L) ⊆ Γ⁺(K), with f_1, f_2 ∈ B′_0 non-proportional and nonzero traces, and write c_i for their classes. For x ∈ G the following are equivalent:
(i) x² commutes with c_1 and with c_2;
(ii) X² ∈ L;
(iii) X is pure or X ∈ L.

*Proof.* (ii) ⇔ (iii): X = s + w, X² = s² − q′(w) + 2sw. (i) ⇒ (ii): by Lemma 1.1, X² commutes or anticommutes with C_i; anticommuting would make C_i pure, but tr C_i ≠ 0. So X² ∈ L(f_1) ∩ L(f_2) = L. (ii) ⇒ (i): L is central in B′. ∎

Call x **good** if x² does not commute with c_1 or does not commute with c_2. By Lemma 1.2, x is good iff X = s + w with s ≠ 0 and w ≠ 0. For good x, the pure line [w] ∈ ℙ(B′_0)(L) =: Π_L is well defined (independent of the lift, since lifts differ by K^×).

**Lemma 1.3 (points).** (a) For good x, y: xy = yx iff [w_x] = [w_y].
(b) Every point of Π_L is [w_x] for some good x, which can be taken in the image of SL_1(B′)(L).
(c) The elements of G commuting with a good x are the classes of Γ⁺(K) ∩ L(w_x).

*Proof.* (a) Good elements are not pure, so by Lemma 1.1 their lifts commute; noncentral elements of a quaternion division algebra commute iff their pure parts are L-proportional. (b) Use γ_w = (1 + w)²/(1 + q′(w)) ∈ SL_1(B′)(L), whose trace 2(1 − q′(w))/(1 + q′(w)) is nonzero unless q′(w) = 1; in that case use (1 + 2w)²/(1 + 4q′(w)). Both are defined because 1 + w, 1 + 2w ≠ 0 in a division algebra. (c) The centraliser of a noncentral element of B′ is L(w_x); anticommuting is excluded as in (a). ∎

**The orthogonality test.** For x, y ∈ G put

Perp(x, y) :⟺ ∃ g, h, z ∈ G: gx = xg ∧ hy = yh ∧ g, h good ∧ z(gh)z^{-1} = gh^{-1}.

**Theorem 1.4.** For good x, y with pure lines [v] = [w_x] and [p] = [w_y]: Perp(x, y) holds iff B′(v, p) = 0.

*Soundness.* Let g, h, z witness Perp. By Lemma 1.3(c), G := lift of g = a + bv and H := lift of h = c + dp with a, b, c, d ∈ L, and goodness gives a, b, c, d ≠ 0. The last equation lifts to Z(GH)Z^{-1} = λGH^{-1} with λ ∈ K^×. Reduced norms: Nrd(G)Nrd(H) = λ²Nrd(G)Nrd(H)^{-1}, so λ = ±N_H with N_H := Nrd H. Reduced traces: tr(GH) = λ tr(GH^{-1}) = λ N_H^{-1} tr(GH̄) = ± tr(GH̄). Now

tr(GH) = 2ac − bd·B′(v, p), tr(GH̄) = tr((a + bv)(c − dp)) = 2ac + bd·B′(v, p).

The sign + gives 2bd·B′(v, p) = 0, so B′(v, p) = 0. The sign − gives 4ac = 0, which is excluded. ∎

*Completeness.* If B′(v, p) = 0, apply (Perp) over the number field L to the division algebra B′: there are g ∈ L(v), h ∈ L(p) of norm 1 and nonzero trace, noncentral, and z ∈ SL_1(B′)(L) with z(gh)z^{-1} = gh^{-1}. All three lie in SL_1(B′)(L) ⊆ Γ⁺(K); their classes are good (nonzero trace and noncentral), commute with x, y respectively (Lemma 1.3(c)), and satisfy the conjugacy equation exactly. ∎

**Theorem 1.5.** For every number field K and every anisotropic 4-dimensional q over K with non-square discriminant, H10(L) many-one reduces to the existential theory with constants of SO(q)(K), where L = K(√disc q). Hence that theory is Σ⁰₁-complete. The reduction is uniform in (K, q).

*Proof.* Transcribe (Seg) for the anisotropic ternary space (B′_0, q′) over L:
- a point or pole is a good element of G (Lemma 1.3(b) shows every point and pole occurs);
- equality of points is commuting (Lemma 1.3(a));
- incidence of a point with the line with pole p is Perp (Theorem 1.4);
- each constant point or pole [u] of (Seg) is the class of the computable element γ_u (or its trace-nonzero variant), u given by explicit L-coordinates in a basis of B′_0 computed from q;
- the non-incidence x ≠ X∞ for each field variable is the inequation [x, γ_{X∞}] ≠ 1.

Joins and meets are "∃ℓ: Perp(x, ℓ) ∧ Perp(y, ℓ)" and duals; by (Seg) Lemma 2.1 they are determined up to commuting on affine inputs. So a polynomial system over L has a solution iff its sentence holds in G. H10(L) is Σ⁰₁-complete by (★) for the number field L. The existential theory of the computable group G (elements given as elements of Γ⁺(K) ⊂ B′, equality modulo K^×) is Σ⁰₁. ∎

*Remark.* The interpreted field is the quadratic extension L, not K: the points of SO(q)(K) live in the plane of pure quaternions of B′ over L. We only need that H10(L) is Σ⁰₁-complete, which (★) gives for every L. Before (★) this was available only when L is totally real (Bhargava–Burungale 2612.08971); for instance for K = ℚ and q = x² + y² + z² − 7w² (disc −7; anisotropic over ℚ because over ℚ_2 the form x² + y² + z² does not represent the class of 7 ≡ −1 mod 8), L = ℚ(√−7) is imaginary quadratic and only (★) applies.

## 2. The isotropic case

Assume q isotropic with non-square discriminant. Then B′ ≅ M_2(L) (Lemma 0.1) and, by (Cl), SO(q)(K) = Γ⁺(K)/K^× with Γ⁺(K) ⊆ {b ∈ GL_2(L) : det b ∈ K^×} and SL_2(L) ⊆ Γ⁺(K).

Let e = e_{12}(1), f = e_{21}(1), ω = [[0, 1], [−1, 0]], all in SL_2(L), with classes ē, f̄, ω̄.

**Lemma 2.1.** (a) The centraliser of ē in G = SO(q)(K) is {[e_{12}(x)] : x ∈ L} × {1, ε}.
(b) U := {y² : y ∈ C_G(ē)} = {[e_{12}(x)] : x ∈ L}, and x ↦ [e_{12}(x)] is injective. Similarly for f̄ and U^- = {[e_{21}(x)]}.

*Proof.* (a) If b e b^{-1} = λe with λ ∈ K^×, traces give λ = 1, so b commutes with e and b = μ e_{12}(x) with μ ∈ L^×. Then det b = μ² ∈ K^×, so μ ∈ K^× ∪ √δK^×. (b) Squares: (μe_{12}(x))² = μ² e_{12}(2x) and μ² ∈ K^×. Injectivity: e_{12}(x) = λe_{12}(x′) forces λ = 1. ∎

**Lemma 2.2 (squaring).** For s, t, r ∈ L, write u_s = [e_{12}(s)]. Then r = s²t holds iff either s = 0 and r = 0, or

∃ v ∈ U^-: m := u_s v u_s satisfies m² = 1, m ≠ 1, and (mω̄^{-1}) u_t (mω̄^{-1})^{-1} = u_r.

*Proof.* Let v = [e_{21}(z)]. The lift M = e_{12}(s)e_{21}(z)e_{12}(s) lies in SL_2(L) and has trace 2(1 + sz). In G, m² = 1 iff M² ∈ K^×, iff M is scalar or tr M = 0 (Cayley–Hamilton: M² = (tr M)M − 1). m ≠ 1 excludes M ∈ K^×, and the only scalars in SL_2(L) are ±1 ∈ K^×. So the conditions say sz = −1: s ≠ 0, z = −1/s and M = [[0, s], [−1/s, 0]]. Then Mω^{-1} = diag(s, 1/s), and conjugating e_{12}(t) by it gives e_{12}(s²t); equality in G of unipotent classes is equality (Lemma 2.1(b)). Conversely for s ≠ 0 take z = −1/s. ∎

**Theorem 2.3.** For every number field K and every isotropic 4-dimensional q over K with non-square discriminant, H10(L) ≤_m ∃Th(SO(q)(K)) with constants, L = K(√disc q). So the theory is Σ⁰₁-complete.

*Proof.* Relativise field variables to U (Lemma 2.1(b), an existential definition with the constant ē). Addition is u_s u_t = u_{s+t}. Squaring is Lemma 2.2 with t = 1. Products: P = xy iff there are a, A, X, Y with a = x + y, A = a², X = x², Y = y² and A = X + Y + P + P, a conjunction of additions and squarings (characteristic 0). Constants of L are u_c = [e_{12}(c)]. ∎

## 3. Every rotation group

**Corollary 3.1.** For every number field K and every nondegenerate quadratic form q over K of dimension ≥ 3, the existential theory with constants of SO(q)(K) is Σ⁰₁-complete.

*Proof.*
- dim 3, and dim ≥ 5: RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField.
- dim 4, square discriminant (isotropic or not): NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, Theorem 4.1(a).
- dim 4, non-square discriminant: Theorem 1.5 (anisotropic) and Theorem 2.3 (isotropic).

Membership in Σ⁰₁ holds because SO(q)(K) is a computable group. ∎

Examples: SO(x² + y² + z² + 3w²)(ℚ) (discriminant 3, positive definite, so anisotropic; Theorem 1.5 with L = ℚ(√3)); SO(x² − y² + z² − 2w²)(ℚ) (contains a hyperbolic plane, discriminant 2; Theorem 2.3 with L = ℚ(√2)); SO(x² + y² + z² − 7w²)(ℚ) (anisotropic, Theorem 1.5 with L = ℚ(√−7)).

## 4. What is still open

1. DP (equations only) for anisotropic SO(q) of dimension 4 with non-square discriminant, as for the other anisotropic rotation groups: the inequations "x good" and "x ≠ X∞" are used.
2. The spinor kernel Ω(q) ⊂ SO(q)(K) itself (the image of SL_1(B′)(L)): Theorem 1.5 does not need it to be definable, and its definability is not settled.
3. The many-one degree is exact (Σ⁰₁-complete), but the reduction goes through H10(L) with L ≠ K; whether H10(K) reduces *uniformly in the form q with fixed K* without passing to L is immaterial for degree and not pursued.

## References

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. M.-A. Knus, A. Merkurjev, M. Rost, J.-P. Tignol, *The Book of Involutions* (1998), §§8, 15. T. Y. Lam, *Introduction to Quadratic Forms over Fields* (2005), Ch. V. J. Voight, *Quaternion Algebras* (2021). D. Hilbert, *Grundlagen der Geometrie*. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 374 (1987) (through (Perp)). Companion packages: AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField, RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, NormOneQuaternionGroupsAndFourDimensionalRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField.
