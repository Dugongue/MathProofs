# Field spectra of fixed varieties: proofs

Status: informal, not independently audited.

## 0. Conventions and inputs

k is a number field with a fixed algebraic closure k̄. "A number field F ⊇ k" means a finite subextension of k̄/k, given by the minimal polynomial of a primitive element. For a closed subscheme X ⊆ ℙ^N_k put Λ_X = {F : X(F) ≠ ∅}. For a geometric subvariety W ⊆ X_k̄, k_W is its field of definition, and Λ_W = {F ⊇ k_W : W(F) ≠ ∅}.

Inputs. All statement numbers refer to Alpöge et al. (Dec 2026, confirmed).

- **[S25] Bombieri–Lang, effective form** (BombieriLangConjecture, predicate BombieriLangWith with G(g) = Ack(17, g + 5)). Let V be a geometrically integral projective variety over a number field k′ of general type. Then V carries data of some size g: a coordinate b with x_b ≢ 0 on V, coordinate ratios t = (x_{T(l)}/x_b) forming a transcendence basis, and pluricanonical forms witnessing general type. For every number field F ⊇ k′ and every x ∈ V(F) with x_b ≠ 0, either some nonzero H ∈ ℤ[t] with deg H ≤ G(g) and coefficient sum ≤ 2^{G(g)} satisfies H(t(x)) = 0, or h(x) ≤ G(g + [F:ℚ])·(1 + log|disc F|). The finite list of polynomials H does not depend on F. (Reading of the Lean statement as in LangExceptionalSetOfGeneralTypeHypersurfaces, Result 2. Pluricanonical data of some finite size exist for every V of general type, because the Lean predicate is the bigness of the pluricanonical system read through a transcendence basis.)
- **[S16] Effective Mordell and Siegel**, uniform in the field: for a curve of genus ≥ 2 over F the points of C(F) have computable height bounds. For an affine curve whose normalization has genus g and n points at infinity with 2g − 2 + n > 0, the S-integral points over O_{F,S} have computable height bounds in terms of F and S.
- **[S20] Effective Faltings for subvarieties of abelian varieties** (EffectiveFaltingsCosets), used through repository package EffectiveMordellLangForFinitelyGeneratedGroups, Corollary 2: for X ⊆ A over F and generators of A(F), whether X(F) ≠ ∅ is decidable.
- **[S31] Lang–Silverman**: for an abelian variety A of dimension g over F of degree d, every non-torsion P ∈ A(F) has ĥ(P) ≥ 1/B with B = (2d)^{Ack(32, g)}, and #A(F)_tors ≤ B.
- **[S22] Uniform Mordell count**: #C(F) ≤ Ack(11, g + [F:ℚ] + 5) for curves of genus g ≥ 2.

Northcott: for fixed F and c, {x ∈ ℙ^N(F) : h(x) ≤ c} is finite and can be listed.

## 1. Theorem 1 (fixed special locus)

**Lemma 1.1.** Let V be as in [S25] over k′. Put Z_V = V ∩ ({x_b = 0} ∪ ⋃_H {x_b^{deg H} H(x_T/x_b) = 0}), where H runs over the finite list. Then Z_V is a proper closed subset of V, independent of F, and for every F ⊇ k′ the set V(F) ∖ Z_V(F) is finite and computable from F.

*Proof.* t is algebraically independent on V, so H(t) is a nonzero rational function on V for every H ≠ 0, and Z_V is a finite union of proper closed subsets. A point x ∈ V(F) ∖ Z_V(F) has x_b ≠ 0 and H(t(x)) ≠ 0 for all H in the list. So [S25] gives h(x) ≤ c(F) = G(g + [F:ℚ])(1 + log|disc F|). List the points of ℙ^N(F) of height ≤ c(F) (Northcott) and keep those in V ∖ Z_V. ∎

**Construction of 𝒮(X).** Let 𝓛 be the smallest set of geometrically integral closed subvarieties of X_k̄ such that:
1. every irreducible component of X_k̄ is in 𝓛;
2. 𝓛 is stable under Gal(k̄/k);
3. if V, V′ ∈ 𝓛 and V ≠ V′, every irreducible component of V ∩ V′ is in 𝓛;
4. if V ∈ 𝓛 is of general type and of positive dimension, every irreducible component of Z_V is in 𝓛. Here Z_V comes from Lemma 1.1 over k_V, and its Galois conjugates come from the conjugate data.

Each rule adds varieties of dimension smaller than one already present, or conjugates, so 𝓛 is finite. Put 𝒮(X) = {W ∈ 𝓛 : dim W > 0, W not of general type} and let P(X) be the finite set of zero-dimensional members of 𝓛. Both are fixed: they depend on X only.

**Theorem 1.** For every F ⊇ k,

  X(F) = Φ(F) ∪ ⋃_{W ∈ 𝒮(X), k_W ⊆ F} W(F),

where Φ(F) is a finite set computable from F, uniformly. Consequently Λ_X is decidable relative to (Λ_W)_{W ∈ 𝒮(X)}. More precisely, F ∈ Λ_X iff Φ(F) ≠ ∅ or F ∈ Λ_W for some W ∈ 𝒮(X) with k_W ⊆ F.

*Proof.* Let x ∈ X(F) and let V be a member of 𝓛 that contains x and is minimal under inclusion. Such a V exists because the components of X_k̄ are in 𝓛. For σ ∈ Gal(k̄/F), σV ∈ 𝓛 contains σx = x. If σV ≠ V, then x lies on a component of V ∩ σV, which is in 𝓛 and strictly smaller than V, contradicting minimality. So V is Gal(k̄/F)-stable, k_V ⊆ F, and x ∈ V(F).
- If dim V = 0, then x ∈ P(X).
- If V ∈ 𝒮(X), then x ∈ V(F) with k_V ⊆ F.
- If V is of general type and of positive dimension, then x ∉ Z_V, since otherwise a component of Z_V (a member of 𝓛 strictly inside V) would contain x. By Lemma 1.1, x lies in the finite computable set V(F) ∖ Z_V(F).

So put Φ(F) = (P(X) ∩ X(F)) ∪ ⋃_{V general type, k_V ⊆ F} (V(F) ∖ Z_V(F)). This is computable from F. The displayed equality follows, since every W(F) lies in X(F). ∎

*Remark (uniformity).* The construction is uniform in X once it is known which members of 𝓛 are of general type. General type is decidable in each fixed dimension (Hacon–McKernan, Takayama, Tsuji, as used in RationalPointsOnGeneralTypeVarietiesDimensionShift, Result 9), but no uniform bound on the needed pluricanonical index is known in dimension ≥ 4. For a fixed X this does not matter: 𝒮(X) is one finite datum.

**Corollary 1.2.** There is a fixed projective variety with an undecidable field spectrum iff there is one that is not of general type. If X is of general type, Λ_X is decidable unless Λ_W is undecidable for some fixed W ∈ 𝒮(X). Conversely, every fixed W is reached: RationalPointsOnGeneralTypeVarietiesDimensionShift, Result 2, gives a variety V_W of general type with V_W(F) → W(F) surjective for every F, so Λ_{V_W} = Λ_W.

**Corollary 1.3.** If 𝒮(X) = ∅, for example if X is hereditarily of general type, then X(F) is finite and computable uniformly in F. If every member of 𝒮(X) is a curve of geometric genus 0, then Λ_X is decidable.

*Proof of the second sentence.* Let W be a curve of geometric genus 0, with normalization ν : W̃ → W over k_W. W̃ is a smooth conic over k_W. For F ⊇ k_W, W(F) ≠ ∅ iff one of the finitely many singular points of W is F-rational or W̃(F) ≠ ∅. The conic W̃_F has an F-point iff it has a point at every place of F (Hasse–Minkowski). Only the places above the finitely many bad primes of a fixed model of W̃, and the real places, need checking. Each check is decidable. ∎

## 2. Theorem 2 (genus one)

Let C/k′ be a smooth projective curve of genus one, E = Jac(C). For F ⊇ k′ write Rk_E(F) = rank E(F).

**Lemma 2.1 (generators from the rank).** From F and r = Rk_E(F), a basis of E(F) modulo torsion, together with E(F)_tors, is computable.

*Proof.* E(F)_tors is computable: reduce at two primes of good reduction to bound it, then search. Search for r points P_1, …, P_r whose Néron–Tate height matrix is nonsingular. They exist, and nonsingularity can be certified with interval arithmetic once the regulator is bounded away from 0. Let Γ = ⟨P_i⟩ + E(F)_tors, of finite index in E(F). For the index m = [E(F) : Γ], [S31] together with Hermite's bound on the minimum of a lattice gives m^2 ≤ γ_r^r · Reg(Γ) · B^r. So m is bounded by a computable M. For each prime ℓ ≤ M, ℓ-saturation is decided by testing the finitely many classes of Γ/ℓΓ for ℓ-divisibility in E(F), which is a finite computation on division points. Saturating at all ℓ ≤ M gives E(F). ∎

**Theorem 2.** Λ_C ≤_T Rk_E. In fact C(F) ≠ ∅ is decidable from F and Rk_E(F), uniformly in F.

*Proof.* Search for an effective F-rational divisor D on C of some degree n ≥ 1. It exists: the Galois orbit of any point of C(k̄) gives one. Define π : C → E = Pic⁰(C), P ↦ [nP − D]. π is defined over F and finite.

Claim: if C(F) ≠ ∅, then π(C(F)) = c_0 + nE(F) for any c_0 ∈ π(C(F)). For P, Q ∈ C(F) we have π(P) − π(Q) = n[P − Q] with [P − Q] ∈ E(F), so π(C(F)) lies in one coset of nE(F). For R ∈ E(F) and P ∈ C(F), the point P + R (C is an E-torsor) is in C(F), and π(P + R) = π(P) + nR. So the coset is filled.

Algorithm. Compute E(F) (Lemma 2.1) and representatives c_1, …, c_s of E(F)/nE(F). If C(F) ≠ ∅, the coset π(C(F)) contains some c_i, and c_i = π(P) for some P ∈ C(F), so the zero-dimensional F-scheme π^{-1}(c_i) has an F-point. Conversely an F-point of π^{-1}(c_i) is a point of C(F). Deciding whether a zero-dimensional scheme over F has an F-point is a finite computation. ∎

**Corollary 2.2.** Λ_C is decidable if, for all but finitely many F ⊇ k′, some ℓ-primary part Ш(E/F)[ℓ^∞] is finite. In that case Rk_E(F) is computed by running ℓ^j-descents for all ℓ, j and point searches in parallel. The upper and lower bounds meet. (Standard. The uniform version is TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime.)

## 3. Theorem 3 (subvarieties of abelian varieties)

Let A/k be an abelian variety and X ⊆ A closed. **Λ_X ≤_T Rk_A.**

*Proof.* Lemma 2.1 holds verbatim for A in place of E: [S31] is stated for abelian varieties, and division points of A are computable. So generators of A(F) are computable from F and Rk_A(F). By [S20], through EffectiveMordellLangForFinitelyGeneratedGroups Corollary 2, X(F) ≠ ∅ is decidable from generators of A(F). ∎

Remark. In terms of Theorem 1: the members of 𝒮(X) are the subvarieties of X that are not of general type. By Ueno's theorem each is stable under a positive-dimensional abelian subvariety B ⊆ A, so it is a union of B-cosets. Theorem 3 avoids analysing them one by one.

## 4. Corollary 3.1 (surfaces of general type)

Let X/k be a surface of general type. Every member of 𝒮(X) is a curve not of general type, so of geometric genus 0 or 1. Genus-0 members are decidable (Corollary 1.3). For a genus-1 member W, apply Theorem 2 to its normalization W̃ over k_W with Jacobian E_W, and treat the finitely many singular points of W directly. By Theorem 1, Λ_X ≤_T ⊕_W Rk_{E_W}. If X contains no curve of geometric genus one, every member of 𝒮(X) has genus 0 and Λ_X is decidable. (Every curve of geometric genus ≤ 1 on X lies in the special locus, by LangExceptionalSetOfGeneralTypeHypersurfaces Result 3 and RationalPointsOnGeneralTypeVarietiesDimensionShift Result 7. So the E_W are the Jacobians of all genus-one curves on X, and there are finitely many.) ∎

## 5. Theorem 4 (integral points on fixed affine curves)

Let Y ⊆ 𝔸^M be a closed subscheme over O_k of relative dimension ≤ 1. For a number field F ⊇ k and a finite set S of places of F, Y(O_{F,S}) is the set of points of Y(F) with coordinates in O_{F,S}. **Claim: Y(O_{F,S}) ≠ ∅ is decidable from (F, S), uniformly.**

*Proof.* As in Theorem 1, an O_{F,S}-point lies on a geometric component Y_j that is Gal(k̄/F)-stable, or at one of finitely many intersection points (a finite check). Let ν : Ỹ_j → Y_j be the normalization, with genus g and n ≥ 1 points at infinity over k̄. Singular points are a finite check. Off them, ν is an isomorphism, and integrality of ν(t) is a condition on t ∈ Ỹ_j(F).

- If 2g − 2 + n > 0: [S16] (effective Siegel) bounds the height of S-integral points by a computable function of (F, S). List the candidates.
- If g = 0 and n = 1: the point at infinity is Galois-fixed, so Ỹ_j ≅ 𝔸¹ over k_j. The coordinates of ν are polynomials p_1(t), …, p_M(t) over k_j, at least one nonconstant. If p_i has degree e ≥ 1 and leading coefficient a, integrality of p_i(t) at a place v ∉ S forces v(t) ≥ −v(a)/e − c for a constant c depending on the coefficients. So t ∈ δ^{-1}O_{F,S} for a computable δ ∈ O_k. Then "p_i(t) ∈ O_{F,S} for all i" depends only on t modulo a computable ideal 𝔪 of O_{F,S}. Test the finitely many residue classes.
- If g = 0 and n = 2: Ỹ_j minus the two points is a form of 𝔾_m, namely the norm-one torus of a quadratic algebra L/F or 𝔾_m itself. Integral points are the solutions of a norm-form equation N_{L/F}(x) = c in a computable S-order, with congruence conditions. Such equations are decidable by the classical algorithms (computable S-class groups and S-unit groups; S-unit generators are computable).

These cases are exhaustive for affine curves (n ≥ 1, so g ≥ 1 forces 2g − 2 + n > 0). ∎

**Corollary 4.1.** For an affine variety Y over ℤ put Spec_S(Y) = {S finite set of primes : Y(ℤ_S) ≠ ∅}. If dim Y ≤ 1, Spec_S(Y) is decidable (Theorem 4 with F = ℚ). By DiophantineSetsOverSubringsOfQ, Theorem 1 (one polynomial per enumeration operator, valid in every R_S), there is one fixed affine Y whose S-spectrum is c.e.-complete. Concretely: for a c.e. set A of primes, the formula "∃ z ∈ ℤ, z ≥ 2, z invertible in R_S, every prime factor of z lies in A" is Diophantine uniformly over all R_S, and holds iff S ∩ A ≠ ∅. So the least dimension of a fixed affine variety with undecidable S-spectrum lies between 2 and the number of unknowns of that uniform polynomial. ∎

## 6. Where the table entries come from

- Genus ≥ 2 rows: [S16], [S22]. A twist of a curve of genus ≥ 2 is again a curve of genus ≥ 2 with equations computable from the cocycle, so [S16] applies directly.
- Elliptic-curve rows: FixedFamiliesOfVarietiesAndMovingInvariants, Theorem 3, and Corollary 2.2 above.
- Exponential rows: in the notation of FixedObjectUniversalityForDecisionProblems, exponentiation β : K^× × ℤ → K^×, (a, m) ↦ a^m, is ℤ-bilinear. With a fixed in a finitely generated Γ ⊆ K^×, the unknowns are exponent vectors and the equations are additive relations among fixed-base monomials. Their solution sets are finite unions of cosets, computable from statement 13 (FixedBaseExponentialEquationsAndPellToriDecidability, Theorem A). This is the multiplicative counterpart of Theorem C there. With a also unknown, 2^{xy} = 2^z encodes multiplication (Theorem B there), and the classical exponential Diophantine universality applies.
- Fibre and twist rows: FixedFamiliesOfVarietiesAndMovingInvariants Theorem 1 over every number field once ℤ is Diophantine in it (Bhargava–Burungale 2612.08971 with abc over K, statements 5/6), and the companion twist package.
