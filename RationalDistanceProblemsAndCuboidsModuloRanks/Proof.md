# Proofs

Conventions. F is a number field (F = Q unless said otherwise). For S = {P_1, …, P_r} ⊂ F², P_i = (a_i, b_i), put
d_i(x, y) = (x − a_i)² + (y − b_i)² and

X_S = {(x, y, z_1, …, z_r) : z_i² = d_i(x, y), i = 1..r} ⊂ A^{r+2},  π : X_S → A², (x, y, z) ↦ (x, y).

Then J(S) = π(X_S(F)). The map π is finite of degree 2^r (each z_i is determined up to sign), so π maps curves to curves and finite sets to finite sets, and the preimage of a point is finite.

Cited inputs.
- [PO] Repository package PointsOffSpecialSubvarietiesDecidable, Result 1: if W ⊂ A^M_Q is such that every geometrically irreducible closed subvariety of dimension ≥ 2 is of general type, then for every number field F one computes a finite set F_0 ⊂ W(F) and finitely many curves C_1, …, C_m ⊂ W of geometric genus ≤ 1 with W(F) = F_0 ∪ ⋃_j C_j(F). It is conditional on the announced BombieriLangHeights, component `ProjectiveHeights.Special`.
- [TU] Repository package TwoUnknownEquationsAndMordellWeilRanks: relative to RANK(F) one decides whether a genus-one curve over F has an F-point and computes generators of E(F) for elliptic E/F; F-points on curves of genus ≥ 2 are computable conditional on the announced EffectiveMordell (`Plane`).
- [CTZ] P. Corvaja, A. Turchet, U. Zannier, arXiv:2403.02030: r = 2 rational surface and J(S) dense (Thm 3.1); r = 3 non-collinear: existence of a rational-distance point ⇔ Zariski density ⇔ the criterion of Thm 5.2; collinear case rational (Section 5.1); r ≥ 4 in general position: X_S of general type (Prop. 7.2).

## 1. Geometric irreducibility of X_S

**Lemma 1.1.** If the P_i are pairwise distinct, X_S is geometrically irreducible.

*Proof.* Over Q̄, d_i = ℓ_i ℓ_i' with ℓ_i = (x − a_i) + i(y − b_i), ℓ_i' = (x − a_i) − i(y − b_i). These 2r linear forms are pairwise non-proportional (distinct points give distinct lines through each circular point at infinity). A product ∏_{i∈T} d_i with T ≠ ∅ is therefore not a square in Q̄(x, y), since each ℓ_i with i ∈ T occurs to the first power. By Kummer theory the classes of d_1, …, d_r are independent in Q̄(x, y)^×/squares, so Q̄(x, y)(√d_1, …, √d_r) is a field of degree 2^r and X_S (the affine model of this cover) is irreducible over Q̄. ∎

So for a surface X_S the only geometrically irreducible closed subvariety of dimension ≥ 2 is X_S itself.

## 2. Results 1 and 2 (r ≤ 3)

Result 1 is CTZ Thm 3.1 (r = 2); r = 1 is trivial (J = Q²).

Result 2. Translate so that P_1 = 0; translation preserves distances. If P_1, P_2, P_3 are collinear, CTZ Section 5.1 gives a rational surface and density. Otherwise put P = P_2, P' = P_3 and q_S(u, v) = ‖uP + vP'‖², a positive definite binary quadratic form with rational coefficients. CTZ Thm 5.2: J(S) is Zariski dense iff some nonzero point of QP + QP' has rational distance from the origin, i.e. iff q_S(u, v) = w² has a solution with (u, v) ≠ (0, 0); since q_S is definite, this is the same as a non-trivial zero of the ternary form w² − q_S(u, v). Isotropy of a ternary rational form is decided by Hasse–Minkowski (finitely many Hilbert-symbol conditions at 2, ∞ and the primes dividing the coefficients). By CTZ Thm 1.1 existence of one rational-distance point is equivalent to density. ∎

## 3. Result 3 and Result 7 (r ≥ 4)

Let S_4 ⊆ S consist of four points in CTZ general position and W = X_{S_4} ⊂ A^6. By [CTZ] W is a surface of general type, and by Lemma 1.1 it is geometrically irreducible, so [PO] applies:

W(F) = F_0 ∪ C_1(F) ∪ … ∪ C_m(F), F_0 finite and computed, C_j curves of geometric genus ≤ 1, computed.

Let ρ : X_S → W forget the coordinates z_i for P_i ∉ S_4; ρ is finite. Then X_S(F) = ρ^{-1}(F_0)(F) ∪ ⋃_j D_j(F), D_j = ρ^{-1}(C_j).

(a) ρ^{-1}(F_0)(F) is computed exactly: for each point of F_0 and each extra centre P_i, test whether d_i(x, y) is a square in F.

(b) Each D_j is a curve (ρ is finite). Its irreducible components and their geometric genera are computable (normalisation of an explicitly given curve). For a component D:
- genus ≥ 2: D(F) is finite and computable by [TU] (announced EffectiveMordell);
- genus 0: decide D(F) ≠ ∅ through a plane conic model (Hasse–Minkowski over F); if non-empty, D(F) is infinite and parametrised;
- genus 1: decide D(F) ≠ ∅ and compute generators of the Jacobian's Mordell–Weil group relative to RANK(F) [TU]; D(F) is infinite iff the rank is positive; if the rank is 0, D(F) is a computed finite set.
Singular points and points at infinity of the models are finitely many and handled by direct inspection.

(c) Projection. π is finite, so π(D(F)) is infinite iff D(F) is. J(S) = π(X_S(F)) is therefore: empty, of a given finite size, or infinite, and which case holds (and the list in the finite case, after removing coincidences among finitely many computed points) is computable relative to RANK(F). All steps are uniform in (S, F).

(d) Non-density: J(S) ⊆ π(F_0) ∪ ⋃_j π(C_j), a finite set together with finitely many curves.

Result 7 is part (b): extra centres only intersect the curves with further square conditions. Result 5 is the same argument for arbitrary F, since [PO] and [TU] hold over every number field. ∎

## 4. Result 4 (threshold)

For r ≤ 2, J(S) is always infinite (dense). For r = 3, J(S) is empty or dense, so every counting question ("≥ k", "exactly k", "infinite") has a decidable answer read off from Result 2. For r ≥ 4 Result 3 places every counting question for J(S) at the level "decidable relative to RANK(Q)", and J(S) is never dense. So r = 4 is the least number of centres at which non-empty no longer implies dense: by Result 2 non-empty implies dense at r = 3, and by Result 3(d) density fails for every S at r = 4 (under the announced statement). For general Diophantine sets over Q the corresponding counting questions sit at Π₂/Σ₂ (repository package SolutionCountLevelsUnderSingleFoldRepresentations, under finite-fold representations); on this family they collapse to RANK. ∎

## 5. Result 6 (perfect cuboid)

The cuboid surface Y ⊂ P^6 with coordinates (a, b, c, d_1, d_2, d_3, g) is cut out by

a² + b² = d_3², b² + c² = d_1², c² + a² = d_2², a² + b² + c² = g².

It is a geometrically irreducible surface of general type (van Luijk 2000; Beukers–van Geemen; Stoll–Testa arXiv:1009.0388, quoted). A perfect cuboid is a rational point with abc·d_1d_2d_3 ≠ 0; then g ≠ 0 (over R, g² > 0), so it lies on the affine chart g = 1, W = Y ∩ {g = 1} ⊂ A^6. W is a dense open subset of Y, so its only geometrically irreducible subvariety of dimension ≥ 2 is W itself, which is of general type. Apply [PO]: W(Q) = F_0 ∪ ⋃_j C_j(Q) with F_0 finite and computed (so of height ≤ some explicit B, read off from the announced constants) and C_j of geometric genus ≤ 1. A perfect cuboid exists iff F_0 contains a non-degenerate point, or some C_j (necessarily not contained in the degenerate hyperplane sections abc·d_1d_2d_3 = 0, else it contributes nothing) has a non-degenerate rational point. For C_j of genus 0 this is: C_j(Q) ≠ ∅ (then all but finitely many of its points are non-degenerate, since C_j meets the degenerate locus in finitely many points). For genus 1 it is: C_j(Q) infinite (positive rank), or one of the finitely many points, when the rank is 0, is non-degenerate. ∎

## 6. Self-check (adversarial)

- Could X_S for r ≥ 4 fail to be of general type for some configurations? Yes (e.g. collinear or concyclic centres may degenerate the cover); Result 3 is stated only for the CTZ general-position configurations, and only one such 4-subset is needed.
- Does [PO] really give curves *on W* rather than on a model? [PO] is stated for affine W ⊂ A^M with the exceptional locus cut out by explicit polynomials, so the C_j are explicit curves in A^6.
- The use of RANK hides the genus-one existence problem; [TU] reduces it to Mordell–Weil computations using period = index for elements of Sha (quoted there). This is the weakest inherited step.
- For rational points no claim of decidability without the oracle is made; the oracle-free claim is only for the integral version (Section 7).

## 7. Result 8 (integral version)

Let V = X_{S_4} ⊂ A^6 (affine), with centres in O_{F,S}². The integral points of the problem are the points of V(O_{F,S}): if x, y and all distances are S-integral, so are the z_i, and conversely.

*V is of log general type.* Take a resolution Ṽ of a projective closure of V with reduced simple-normal-crossing boundary D̃ (the complement of the preimage of V). Since D̃ is effective, κ(K_Ṽ + D̃) ≥ κ(K_Ṽ) = 2: Ṽ is birational to X_{S_4}, which is of general type [CTZ], and Kodaira dimension is a birational invariant. By Lemma 1.1, V is geometrically irreducible, so V is its only subvariety of dimension ≥ 2.

*Decision.* [PO] Result 3 (conditional on `LogarithmicHeights.Special`) gives V(O_{F,S}) = (finite computed set) ∪ (S-integral points on finitely many computed curves of genus 0 with ≤ 2 places at infinity). The latter are classical (Poulakis–Voskos, Alvanos–Bilu–Poulakis): existence is decidable and infinite families are parametrised. Extra centres cut each such curve by further square conditions. The resulting cover curves are either again of genus 0 with ≤ 2 places at infinity (classical) or hyperbolic, and then their S-integral points are finite and computable by the announced effective Siegel theorem (EffectiveMordellSharp, `AllDegrees.Siegel`). No rank oracle enters, because no rational-point question on a complete genus-one curve occurs. ∎

Remark. For r = 3 the K3 surface X_S has κ = 0, and the argument gives only κ̄ ≥ 0; the integral question for three centres is not settled here.
