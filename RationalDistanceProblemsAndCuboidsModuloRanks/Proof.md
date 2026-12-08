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

## 8. Result 9 (integral threshold r = 3, any distinct centres)

Homogenise: in P² with coordinates (x : y : w), d_i becomes the quadratic form (x − a_i w)² + (y − b_i w)² = ℓ_i ℓ_i', where ℓ_i = (x − a_i w) + i(y − b_i w) passes through P_i and the circular point I = (1 : i : 0), and ℓ_i' through P_i and J = (1 : −i : 0). Let X̄_S be the normalisation of P² in the function field of X_S (degree 2^r, Lemma 1.1), π : X̄_S → P², and D = π^{-1}(L_∞) with L_∞ = {w = 0}. The affine surface X_S is X̄_S ∖ D (up to the normalisation of X_S, which does not change integral points of a finite model up to a finite computable set).

*Branch locus and singularities.* π is branched exactly along the 2r lines ℓ_i, ℓ_i' (each d_i is a product of two distinct lines; L_∞ is not a branch component because d_i has even degree). Intersections of branch lines:
- ℓ_i ∩ ℓ_i' = P_i: two lines, both from the same d_i; locally z_i² = uv, an A₁ point (canonical), in the interior.
- ℓ_i ∩ ℓ_j' (i ≠ j): an affine point where exactly two branch lines meet transversally (a third line ℓ_k would have to pass through it, but ℓ_i ∩ ℓ_k = I and ℓ_j' ∩ ℓ_k' = J; and P_k ∈ ℓ_j would force P_k − P_j isotropic, impossible for distinct real points). Locally the cover is z² = u, z'² = v: smooth.
- I = ∩ ℓ_i and J = ∩ ℓ_i': the r lines through I (resp. J), plus L_∞, which is not branch.

Canonical class: K_{X̄_S} = π*(K_{P²} + ½ Σ branch lines) = π*((r − 3)H), as Q-Cartier divisors on the normal surface X̄_S.

*r = 2:* K_{X̄} + D = π*(−H + H) = 0: log Calabi–Yau (κ̄ = 0 on a log resolution, since the boundary points over I, J are then quotient singularities through which D passes; the precise value is not needed).

*r = 3:* K_{X̄} = 0 (the K3 surface of CTZ). Over I the local cover is branched along three concurrent lines u, v, u + v (after a linear change of coordinates), i.e. z_1² = u, z_2² = v, z_3² = u + v, whose normalisation is the quadric cone z_3² = z_1² + z_2²: an A₁ point. Same over J. Let μ : X̃ → X̄ be the minimal resolution of all A₁ points (discrepancies a_E = 0) and D̃ = μ^{-1}(D)_red, which contains the exceptional curves E_I, E_J over I and J. The local equation of L_∞ through I is a linear form λ in u, v not proportional to u, v, u + v (L_∞ is not a branch line); its pullback α z_1² + β z_2² vanishes to order 2 along E_I. Hence μ*D = D' + 2E_I + 2E_J with D' the strict transform, and

K_X̃ + D̃ = μ*K_{X̄} + D' + E_I + E_J = D' + E_I + E_J ≥ ½(D' + 2E_I + 2E_J) = ½ μ*D.

(If D̃ is not yet simple normal crossing, further blow-ups at boundary points add exceptional curves with coefficient ≥ 0 in K + D̃, by the usual log discrepancy computation for points on a reduced boundary of a smooth surface.) Now D = π*L_∞ is the pullback of an ample divisor by a finite map, hence big, and so is μ*D. Therefore K_X̃ + D̃ is big: X_S is of log general type for every three distinct centres.

*r ≥ 4:* the map X_S → X_{S_3} forgetting all but three coordinates z_i is finite and dominant between surfaces. By Iitaka's logarithmic ramification formula (Iitaka, Algebraic Geometry, GTM 76, Thm 11.3), κ̄(X_S) ≥ κ̄(X_{S_3}) = 2.

*Decision.* By Lemma 1.1, X_S is geometrically irreducible, so it is its only subvariety of dimension ≥ 2, and it is of log general type. The argument of Section 7 ([PO] Result 3, then the classical genus-0 case and effective Siegel for the cover curves) applies verbatim with S_3 in place of S_4, giving Result 9; integral points lie in a finite set and finitely many curves, so they are not Zariski dense. ∎

## 9. Result 10 (general type for every four distinct centres; unit square)

Keep the notation of Section 8 with r = 4. Now K_{X̄} = π*((4 − 3)H) = π*H. The interior singular points are the A₁ points over P_1, …, P_4 (canonical). Over I the cover is branched along four concurrent lines: z_i² = λ_i(u, v), i = 1..4, with λ_i pairwise non-proportional. Take λ_1, λ_2 as local coordinates and write λ_3 = aλ_1 + bλ_2, λ_4 = cλ_1 + dλ_2 (ab ≠ 0, cd ≠ 0, ad − bc ≠ 0). Then the germ is {z_3² = a z_1² + b z_2², z_4² = c z_1² + d z_2²} ⊂ C⁴, the affine cone over the smooth complete intersection of two quadrics in P³ (smooth because the four λ_i are distinct), a curve of genus 1 and degree 4. This is a simple elliptic singularity; its minimal resolution has one exceptional curve E_I ≅ that elliptic curve, with discrepancy a = −1. A function homogeneous of degree d in the z_i vanishes to order d along E_I; the local equation of L_∞ is linear in (u, v), hence of degree 2 in z. Same at J. With μ the minimal resolution of all singular points and D' the strict transform of π^{-1}L_∞:

K_X̃ = μ*π*L_∞ − E_I − E_J = D' + 2E_I + 2E_J − E_I − E_J = D' + E_I + E_J ≥ ½ μ*π*L_∞,

which is big (pullback of an ample class by a generically finite map). So X̃ is of general type for every four pairwise distinct centres, without any general-position hypothesis. For r ≥ 5, the finite dominant map X_S → X_{S_4} and K_Ṽ = f*K_W̃ + R (R effective) for generically finite dominant maps of smooth projective surfaces give κ = 2 again.

Consequently Result 3 holds for every r ≥ 4 pairwise distinct centres. For the vertices (0,0), (1,0), (0,1), (1,1) of the unit square (concyclic, so outside any naive general position), Result 3 gives: there are an explicit height bound B and finitely many explicit curves C_j of geometric genus ≤ 1 on X_S such that a point of Q² at rational distance from all four vertices exists iff one exists of height ≤ B or some C_j has a rational point (genus 0: Hasse–Minkowski; genus 1: relative to RANK(Q), via [TU]). ∎

Remark. This is consistent with Shaffaf (distance surfaces are of general type under a mild condition) and with CTZ, who note that the unit-square problem is open and is governed by a surface of general type.

Remark. This matches CTZ (end of §8): "the set of points having integral distances from three or more fixed points" is expected to be degenerate, as predicted by Vojta's conjecture, and they do not know how to prove it. The announced logarithmic height inequality supplies exactly this, with an algorithm.
