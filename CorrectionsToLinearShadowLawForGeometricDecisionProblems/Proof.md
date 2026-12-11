# Proofs

Status: informal, not independently audited.

## 1. C1: mind changes on the rigid side

Setting (L1 of LinearShadowLawForGeometricDecisionProblems): M(X) is a finitely generated abelian group or a finite-dimensional ℚ-vector space. Witness classes c_1, c_2, … are enumerated, Λ_k = ⟨c_1, …, c_k⟩, Λ(X) = ∪ Λ_k, and a criterion χ, decidable from a ℤ-basis, assigns yes/no to subgroups. The answer function is a_k = χ(Λ_k).

**Proposition 1.**
(1) If χ is monotone, (a_k) changes at most once.
(2) If χ(Λ) depends only on Λ ⊗ ℚ, (a_k) changes at most rank M(X) times. The same holds for a_k = χ(Λ_k^sat), where Λ_k^sat = (Λ_k ⊗ ℚ) ∩ M(X), whenever M(X) is a lattice in which Λ(X) is saturated.
(3) For general χ, the number of changes is at most rank M(X) + log₂[Λ(X) : Λ_{k₀}], where k₀ is the first index with rank Λ_{k₀} = rank Λ(X).

*Proof.* (1) Once a_k = yes, monotonicity gives a_{k′} = yes for all k′ ≥ k. (2) Λ_k ⊗ ℚ is an increasing chain of subspaces of M(X) ⊗ ℚ, so it changes at most rank M(X) times, and a_k can change only when it does. In the saturated case, Λ_k^sat is determined by Λ_k ⊗ ℚ, and Λ(X) ∩ (Λ_k ⊗ ℚ) = Λ_k^sat by saturation. (3) Before k₀ the rank increases at most rank M(X) times; between rank increases, Λ_k may also grow inside its rational span. After k₀, every strict increase Λ_k ⊊ Λ_{k+1} multiplies the index in Λ(X) by at least 1/2, so there are at most log₂[Λ(X) : Λ_{k₀}] such steps. Steps before k₀ inside a fixed rational span are bounded in the same way by the index of Λ_k in Λ(X) ∩ (Λ_k ⊗ ℚ). ∎

**Example 2 (no bound in terms of rank M alone).** Let M = ℤ, let the witness classes be enumerated as 2^N, 2^{N−1}, …, 2, 1, and let χ(Λ) = "v₂([ℤ : Λ]) is even" (decidable from a generator). Then a_k alternates N times while rank M = 1. Nothing in the hypotheses of L1 excludes the order of enumeration or a criterion of this kind; the criterion "disc(Λ) is a square" is a natural lattice-valued example. So the clause "the answer function changes its mind at most rank M(X) times", applied to all criteria decidable from a basis, is false. ∎

**NS is saturated.** For smooth projective X over ℂ, NS(X)/tors = H²(X, ℤ)/tors ∩ H^{1,1} (Lefschetz (1,1)). This intersection is saturated, because H^{1,1} is a ℂ-subspace. So for NS criteria, case (2) applies with M(X) = H²(X, ℤ)/tors, and the original bound rank M(X) = b₂ holds. For Mordell–Weil there is no ambient lattice in which E(ℚ) is known to be saturated before E(ℚ) is computed. So only rank criteria get the bound.

## 2. C2: uniformity in Theorem B(1)

ρ(t) is lower semicomputable uniformly in t (PTvL Cor. 8.14). J = {t : ρ(t) > ρ_gen} = {t : ∃k, lower bound_k(t) ≥ ρ_gen + 1} is c.e. once the integer ρ_gen is fixed. An index for J is computed from (family, ρ_gen). ρ_gen = rk NS of the geometric generic fibre. PTvL apply to the generic fibre over the finitely generated field k(B), which gives a lower semicomputation, and under T¹ for that fibre a computation. Without an upper bound, nothing produces ρ_gen from the family. Since ρ(t) ≥ ρ_gen for every t by injectivity of specialisation on NS ⊗ ℚ, min_t ρ(t) = ρ_gen, but the minimum of uniformly lower-semicomputable values is not upper semicomputable. So the word "uniformly" must be restricted to "uniformly in t, for a fixed family". ∎

## 3. C3: L5 is a restatement

L5: every linear-shadow problem whose upper certificates come from cohomology of varieties over a finitely generated field is decidable. L1 (proved schema) gives: if the upper certificates u_k converge to the rank under hypothesis H, the problem is decidable. For each instance listed in the source:
- NS / Picard: H = T¹. PTvL Thm 8.15(a): convergence of the Tate upper bound is equivalent to T¹ for that variety.
- Codimension-p cycles: H = T^p + E^p (+ HC_p for Hodge dimensions). Same theorem.
- Mordell–Weil ranks and torsor points: H = finiteness of Ш[ℓ^∞]. ℓ^k-Selmer bounds converge to the rank iff Ш[ℓ^∞] is finite. Torsor points need finiteness of the relevant part of Ш, via the Cassels–Tate pairing.
- Linear groups: H holds (finiteness of Ш¹ and the Brauer–Manin description, classical).

In each case L5 at that instance is implied by H. In the first three, the decision procedure supplied by L1 halts on all inputs exactly when H holds (that is the content of the equivalences above). An L5 proof by another route would be a decision procedure that does not certify H. No such route is suggested in the source. So L5 makes no prediction that the conjunction of the standard conjectures does not already make, and it fails the not-a-renaming test. ∎

## 4. V1: the resolution step of the twist theorem

Inputs, both opened:
- Poonen, arXiv 0712.1782, Theorem 1.3. For a projective variety X over a number field k and U ⊆ X open, there are a regular projective variety Y and ψ: Y → X with ψ(Y(k)) = U(k), and an algorithm constructing (Y, ψ). Remark 1.2(a): in characteristic 0, regular = smooth.
- Kollár, arXiv math/0508332, Theorem 36. There is a blow-up sequence functor BR, defined on all schemes of finite type over a field of characteristic 0, such that (1) the end X_r is smooth, (2) X_r → X is an isomorphism over the smooth locus, and (4) BR commutes with smooth morphisms (34.1) and with change of fields (34.2). Section 4 records that lifts of smooth morphisms are unique when they exist.

Claim: with R(Z) = BR(Z) and Z_d as in Step 5 of the twist theorem, R(Z_d) is the twist of R(Z_1) by R(τ) along L = ℚ(√d), and R(Z_d) → Z_d is an isomorphism over a neighbourhood of Z_d(ℚ).

*Proof.* Let φ: (Z_d)_L → (Z_1)_L be the L-isomorphism (y, s) ↦ (y, √d s), restricted to the closures. It preserves the open set over Y° and hence the closures. By 34.2, R((Z_d)_L) = R(Z_d)_L, and the same for Z_1. An isomorphism is a smooth morphism, so by 34.1 φ lifts to an isomorphism R(φ): R(Z_d)_L → R(Z_1)_L. Let γ be the non-trivial element of Gal(L/ℚ). Change of fields along γ (34.2 applies to any field map) shows that R commutes with γ-conjugation. Uniqueness of lifts then gives γ(R(φ)) ∘ R(φ)^{−1} = R(γ(φ) ∘ φ^{−1}) = R(τ). This is the twisting cocycle, which proves the first sentence. The second sentence: every rational point of Z_d lies over Y°, where Z_d is étale over the regular Y and hence smooth. By (2), R(Z_d) → Z_d is an isomorphism there. The composite of blow-ups of a projective scheme is projective, and R(Z_d) is smooth by (1). ∎

Supplement to Theorem 3 (Loc decidable). Let 𝒳 be a smooth proper model over ℤ[1/M]. The Stein factorisation 𝒳 → π₀(𝒳/ℤ[1/M]) → Spec ℤ[1/M] has finite étale middle term. So the field L of definition of the geometric components is unramified outside M, and Frobenius classes are defined for all p ∤ 2Md. The finite exceptional set in the source proof is therefore complete. ∎

## 5. V2: E₈ modulo 120

Let H = (−1, −1)_{ℚ(√5)}. It is ramified at both real places, hence a division algebra. Let I ⊂ H be the icosian ring, with unit group 2I of order 120 and reduced norm N: I → ℤ[φ]. In the Conway–Sloane model the E₈ quadratic form on I ≅ ℤ⁸ is Q = f ∘ N for a ℤ-linear functional f: ℤ[φ] → ℤ (cited, not re-derived). Theorem 4 of the audited package needs only the following, for every g ∈ 2I:
- g·I = I, since I is a ring;
- Q(gx) = f(N(g) N(x)) = f(N(x)) = Q(x), since N(g) = 1. Hence g preserves the polar form B and every ball {Q ≤ R};
- gx = x with g ≠ 1 gives (g − 1)x = 0, hence x = 0 in the division algebra H.

So the action is free off 0 and preserves the form and the regions. Theorem 4 gives #solutions ≡ [c = 0] (mod 120). Consistency check, by the same orbit argument applied to the diagonal row "Q(x) = n": the count is the theta coefficient 240σ₃(n), which is ≡ 0 (mod 120) for n ≥ 1, as predicted. The Coxeter clause (mod 30) is independent of the icosian model. A Coxeter element has order 30 and exponents 1, 7, 11, 13, 17, 19, 23, 29, all prime to 30, so no non-trivial power has eigenvalue 1. ∎
