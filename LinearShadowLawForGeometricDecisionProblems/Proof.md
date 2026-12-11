# The linear-shadow law. Proofs

Status: informal, not independently audited.

## 1. Theorem A (erasure) and L4 (transport)

**Theorem A.** For every c.e. W there are a smooth projective X over ℚ and an involution σ such that the quadratic twists satisfy X^(d)(ℚ) ≠ ∅ ⟺ d ∈ {p_n : n ∈ W}, and all X^(d) are isomorphic over ℚ̄.

*Proof.* This is Theorem 1 of the companion package TwistUniversalityAndTheLocalGlobalGap. It is proved there modulo Poonen's Theorem 1.3 (arXiv 0712.1782) and functorial resolution, and unconditionally in an affine version. ∎

**L4 (transport), precise form.** Let I be a set of instances and E ⊆ I a problem ("has a witness"). The two statements below cover the cases used in the README.

(a) If Φ is any function on instances with Φ(X) = F(X ⊗ ℚ̄), then Φ is constant on the twist family {X^(d)} of Theorem A. Hence no such Φ separates {d : X^(d)(ℚ) ≠ ∅} from its complement, and no many-one reduction from the twist problem through Φ exists unless W is trivial.

(b) If Φ(X^(d)) = F(H^*_et(X^(d) ⊗ ℚ̄, ℚ_ℓ) as G_ℚ-module), then Φ(X^(d)) = F(H^+ ⊕ H^− ⊗ χ_d) is a computable function of d whenever F is computable on the presented data. A reduction of an undecidable set through Φ is therefore impossible.

*Proof.* (a) All X^(d) ⊗ ℚ̄ are isomorphic. (b) Corollary 2 of the companion package. ∎

So a reduction transports universality only if it does not factor through geometric or ℓ-adic data. In the language of the fidelity hierarchy (FidelityHierarchyOfReductionsFoundations), it must have fidelity at least −1 on the witnesses over the arithmetic field. The first sentence is a theorem. The second is a translation.

## 2. L3 (localisation)

Theorems 3 and 4 of the companion package: Loc is decidable, and Ш = Loc ∖ Glob is Π⁰₁, infinite and not c.e. ∎

## 3. Theorem B (jump loci are decidable under Tate)

Setup. Let k be a number field, B a k-variety and f: 𝒳 → B a smooth projective family, all given by equations. For t ∈ B(k̄), put ρ(t) = rk NS(𝒳_t ⊗ k̄), and h_p(t) = dim_ℚ of the space of Hodge classes in H^{2p}(𝒳_t(ℂ), ℚ) for a fixed embedding k̄ ⊂ ℂ.

**Theorem B.**
(1) Unconditionally, t ↦ ρ(t) is lower semicomputable on B(k̄), uniformly. It takes values in [0, b₂], so it changes its mind at most b₂ times. The jump set J = {t : ρ(t) > ρ_gen} is c.e.
(2) If the Tate conjecture for divisors, T¹(𝒳_t, ℓ), holds for all t ∈ B(k̄), then ρ is computable on B(k̄) and J ∩ B(k̄) is decidable.
(3) Assume for all t ∈ B(k̄) the conjectures T^p(𝒳_t, ℓ), E^p(𝒳_t, ℓ) (hom = num) and HC_p(𝒳_t). Then h_p is computable on B(k̄), and so is every jump set of h_p.

*Proof.* A point t ∈ B(k̄) is given by its minimal polynomial and an isolating region, so the fibre 𝒳_t is a smooth projective geometrically integral variety over the finitely generated field k(t), effectively presented. (Geometric integrality holds after removing the finitely many components where it fails; this is decidable.)

(1) Poonen–Testa–van Luijk, arXiv 1210.3720, Corollary 8.14 (opened): an algorithm prints integers whose maximum is rk Num^p of the fibre. For p = 1, Num¹ ⊗ ℚ = NS ⊗ ℚ by E¹, which holds (their Remark 7.12). ρ ≤ b₂ is classical.

(2) PTvL Theorem 8.15(a) (opened): assuming their Hypothesis 7.4 (computability of étale cohomology with finite coefficients), and E^p, the algorithm terminates iff T^p holds, and then returns rk Num^p. Hypothesis 7.4 holds in characteristic 0 by their Theorem 7.9, as stated in their introduction (opened). E¹ holds. So under T¹ the algorithm computes ρ(t), uniformly in t.

(3) Under E^p and T^p, Theorem 8.15(a) computes rk Num^p(𝒳_t). Under E^p, the cycle-class image of Z^p ⊗ ℚ in H^{2p}_et has that dimension (PTvL Proposition 7.13, (a) = (c), opened). By the comparison theorem, this equals the dimension of the space of algebraic classes in H^{2p}(𝒳_t(ℂ), ℚ). Under HC_p this is h_p(t). ∎

Remark. B(k̄) contains B(k). So under T¹ the k-rational points of the Noether–Lefschetz locus of one fixed family form a decidable set. This answers open question 3 of MurphysLawForGeometricDecisionProblems conditionally. An undecidable Noether–Lefschetz locus would refute the Tate conjecture.

## 4. Theorem C (K₀ and torsors)

**Theorem C.** Let k be a field of characteristic 0, A an abelian variety over k and P an A-torsor. Then [P] = [A] in K₀(Var_k) iff P(k) ≠ ∅.

*Proof.* If P(k) ≠ ∅, then P ≅ A. Conversely, suppose [P] = [A]. The Larsen–Lunts homomorphism K₀(Var_k) → ℤ[SB_k] sends the class of a smooth projective connected variety to its stable birational class. It is valid over every field of characteristic 0, as recorded with references in the companion package GenusOneTorsorsGiveSquareZeroClassesInTheGrothendieckRing (Larsen–Lunts; Lin–Shinder arXiv 2207.07389 §2, quoted there). Hence P × ℙ^m is birational to A × ℙ^n for some m, n. A × ℙ^n has a k-point. By the Lang–Nishimura lemma, a rational map from a variety with a smooth k-point to a proper variety produces a k-point on the target. Apply it to the birational map A × ℙ^n ⇢ P × ℙ^m: P × ℙ^m has a k-point, so P(k) ≠ ∅. ∎

**Corollary C1.** Given a genus-one curve C over ℚ, its Jacobian E is computable, and C is an E-torsor. Hence C(ℚ) ≠ ∅ ⟺ [C] = [E] in K₀(Var_ℚ). If equality in K₀(Var_ℚ) were decidable, rational points on genus-one curves over ℚ would be decidable. ∎

This is the genus-one analogue of Kollár's theorem for conics, [C] = [ℙ¹] iff C(k) ≠ ∅. Existence of points on genus-one curves is expected to be decidable (it follows from finiteness of Ш via descent), so C1 does not make K₀ equality undecidable. It places the K₀ equality problem at least at the level of the Ш problem.

## 5. Theorem D (twist problems split by group structure)

Theorems 1 and 5 of the companion package. ∎

## 6. Consequence E (negative: KZ and Hodge dimensions)

**Claim.** Under the Kontsevich–Zagier formal-relation conjecture KZ, for a finite tuple z₁, …, z_N of periods the relation space R = {q ∈ ℚ^N : Σ q_i z_i = 0} has decidable membership, uniformly. The obvious argument does not compute dim R.

*Proof of the first sentence.* Σ q_i z_i is again a period with an explicit integral representation. Under KZ its vanishing is witnessed by a formal derivation, so vanishing is c.e. Non-vanishing is c.e. by numerical evaluation. ∎

*Why the dimension does not follow.* dim R ≥ r is Σ⁰₁: exhibit r independent relations. dim R ≤ r needs a certificate that some N − r of the z_i are ℚ-linearly independent. That is a Π⁰₁ statement about infinitely many q, and a decision procedure for single q gives no finite certificate. HodgeSandwichAndUniformWitnessReductions, A2, gives a decidable subspace of ℚ^N without computable dimension, so no abstract argument from membership alone can work. The space of Hodge classes of X is the ℚ-kernel of a matrix of periods. Hence: under KZ, Hodge membership is decidable (HodgeClassRecognitionLaw, Theorem 3), but h_p, and ρ in particular, are not shown computable. An earlier draft in this run claimed that KZ makes ρ, TOR2 and the curve layer of H10(ℂ(t)) decidable. That claim is withdrawn. Open question 5 of the README names the missing ingredient: a height bound on linear relations between periods. ∎

## 7. L1 as a schema, and the mind-change bound

**Proposition L1.** Let E ⊆ I be an existence problem with a linear shadow (M(X), cl, criterion, upper certificates u_k(X)), where:
- cl(witnesses) can be enumerated;
- Λ(X) ⊗ ℚ has rank r(X) ≤ rank M(X);
- the criterion is decidable from a ℤ-basis of Λ(X);
- given a finite-index subgroup of Λ(X), a ℤ-basis of Λ(X) is computable (for NS this is carried out in PTvL §8 by saturation; that statement was not re-checked here);
- u_k(X) ≥ r(X) for all k, with u_k(X) → r(X) under hypothesis H(X).

Then under H(X), E is decidable at X. Without H, the computed lower bound for r(X) changes at most rank M(X) times.

*Proof.* Enumerate classes until their span reaches rank u_k for some k. Under H this happens. By the rank count, the span then has finite index in Λ(X), so the last hypothesis computes Λ(X) and the criterion decides E. For NS this is the route of PTvL Theorem 8.15(b). The mind-change bound is immediate from monotonicity. ∎

The instances listed in the README are the content. The proposition is a schema and claims nothing beyond them.
