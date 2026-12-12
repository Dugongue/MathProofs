# Unitary groups of even-degree division algebras with a stable Galois maximal subfield have undecidable existential theory over every number field: proofs

Status: written proof, not independently audited. PARTIAL for SU(D, τ): every (D, τ) of even degree with a τ-stable maximal subfield whose τ-fixed field is Galois (or more generally has a subfield of half degree) is settled. Existence of such a subfield for an arbitrary (D, τ) is not proved here. Odd degree is untouched.

## 0. Setting and inputs

K is a number field, L/K a quadratic extension with nontrivial automorphism ι, and D a central division algebra over L of degree n with an involution τ of the second kind such that τ|_L = ι (a unitary involution; K = L^τ). Put

  U(D, τ)(K) = { g ∈ D^× : τ(g)g = 1 },  SU(D, τ)(K) = { g ∈ U(D, τ)(K) : Nrd_D(g) = 1 }.

The existential theory with constants ∃Th(Γ) of a group Γ is as in [AU] = AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField.

Inputs.
- **(★)** H10(F) is Σ⁰₁-complete for every number field F (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).
- **(SW)** The quaternion sandwich lemma, [AU] Theorem 1.3: given number fields F₀ ⊆ F, a quaternion division algebra Q₀ over F₀, B = Q₀ ⊗_{F₀} F, a group Γ′ with π: Γ′ → B^× and Γ₀ ≤ Γ′ such that (S1) π: Γ₀ ≅ SL_1(Q₀)(F₀), (S2) π(Γ′) normalises Q₀, (S3) π detects commuting. Then H10(F₀) ≤_m ∃Th(Γ′).
- **(KMRT)** Knus–Merkurjev–Rost–Tignol, *The Book of Involutions*, Prop. 2.22: a quaternion algebra B over a field F with a unitary involution τ_B, F/F₀ quadratic, F₀ = F^{τ_B}, is B = Q₀ ⊗_{F₀} F for a unique quaternion F₀-algebra Q₀ with τ_B = γ_{Q₀} ⊗ (conjugation).
- Borel, *Linear Algebraic Groups*, 18.3: K-points of a connected reductive K-group are Zariski dense.

## 1. The criterion

**Theorem 1.1.** Let n = 2k be even. Suppose D contains a τ-stable subfield M ⊇ L with [M : L] = k. Then for every group Γ with SU(D, τ)(K) ≤ Γ ≤ U(D, τ)(K), ∃Th(Γ) is Σ⁰₁-complete. More precisely H10(M₀) ≤_m ∃Th(Γ), where M₀ = M^τ is a number field of degree k over K.

*Proof.* τ|_M restricts to ι on L, so it is a nontrivial automorphism of order 2 of M; M₀ = M^τ has [M : M₀] = 2, M = M₀L, and [M₀ : K] = k.

*Step 1: B = C_D(M).* By the double centraliser theorem B is central simple of degree n/k = 2 over M, a quaternion algebra, and a division algebra since B ⊆ D. As τ(M) = M, τ(B) = C_D(τ(M)) = B, and τ_B := τ|_B is a unitary involution of B over M/M₀. By (KMRT), B = Q₀ ⊗_{M₀} M with τ_B = γ_{Q₀} ⊗ (conjugation of M/M₀); Q₀ is a division algebra since B is.

*Step 2: a constant generating M.* If k = 1, then M = L and B = D; skip to Step 3 with m₀ = 1. Let k ≥ 2. For m ∈ M, Nrd_D(m) = N_{M/L}(m)^{n/k} = N_{M/L}(m)². Consider the K-torus

  T = identity component of { m ∈ R_{M/K}𝔾_m : τ(m)m = 1, N_{M/L}(m) = 1 }.

R^1_{M/M₀}𝔾_m (Weil-restricted to K) has dimension k, and N_{M/L} maps it onto R^1_{L/K}𝔾_m (a nontrivial character on a torus), so dim T = k − 1 ≥ 1. T(K) ⊆ SU(D, τ)(K) and T(K) is Zariski dense in T (Borel 18.3). If m ∈ T(K) lies in a proper subfield M′ ⊊ M containing L, then τ(m) = m^{-1}, so L(m) is τ-stable of degree k′ < k over L, and m lies in the analogous torus for L(m), of dimension ≤ k′ − 1 < k − 1. There are finitely many such subfields, so some m₀ ∈ T(K) has L(m₀) = M.

*Step 3: the centraliser.* Put Γ′ = C_Γ(m₀) = Γ ∩ C_D(m₀)^× = Γ ∩ B^× (C_D(m₀) = C_D(L(m₀)) = B). It is defined by the equation xm₀ = m₀x with the constant m₀ ∈ SU ≤ Γ.

- (S1) Γ₀ := SL_1(Q₀)(M₀) ⊆ Γ′. For g ∈ SL_1(Q₀)(M₀): τ(g)g = γ_{Q₀}(g)g = Nrd_{Q₀}(g) = 1, and Nrd_D(g) = N_{M/L}(Nrd_B(g)) = N_{M/L}(1) = 1. So g ∈ SU(D, τ)(K) ≤ Γ, and g ∈ B.
- (S2) Let g ∈ Γ′. Conjugation κ_g on B is M-linear, so it commutes with the canonical involution γ_B. Since τ(g) = g^{-1}, τ_B ∘ κ_g = κ_{τ(g)^{-1}} ∘ τ_B = κ_g ∘ τ_B. Hence κ_g commutes with τ_B ∘ γ_B = 1 ⊗ (conjugation), whose fixed algebra is Q₀. So gQ₀g^{-1} = Q₀.
- (S3) π is the inclusion Γ′ ⊆ B^×.

By (SW) with F₀ = M₀, F = M: H10(M₀) ≤_m ∃Th(Γ′) ≤_m ∃Th(Γ) (relativise variables by xm₀ = m₀x). H10(M₀) is Σ⁰₁-complete by (★), and Γ is a computable group, so ∃Th(Γ) ∈ Σ⁰₁. ∎

## 2. Sufficient conditions for the subfield M

**Proposition 2.1.** If D has a τ-stable maximal subfield E (so [E : L] = n) such that E₀ := E^τ has a subfield M₀ with [M₀ : K] = n/2, then M := M₀L satisfies Theorem 1.1. This holds in particular when E₀/K is Galois.

*Proof.* E = E₀ ⊗_K L is a field and τ|_E = 1 ⊗ ι, so M = M₀L ⊆ E has [M : L] = [M₀ : K] = k and is τ-stable. If E₀/K is Galois with group G of order n, Cauchy's theorem gives a subgroup of order 2, whose fixed field has degree n/2. ∎

**Proposition 2.2 (cyclic unitary algebras).** Let E₀/K be cyclic of degree n with generator s, E = E₀ ⊗_K L (a field when E₀ and L are linearly disjoint), σ = s ⊗ 1, and a ∈ L^× with N_{L/K}(a) = 1. Let D = (E/L, σ, a) = ⊕_{i<n} Eu^i with ueu^{-1} = σ(e), u^n = a. Then

  τ(Σ e_i u^i) = Σ u^{-i} (1 ⊗ ι)(e_i)

is a unitary involution of D with E τ-stable and E^τ = E₀. Hence, whenever D is a division algebra and n is even, Theorem 1.1 applies to (D, τ).

*Proof.* τ is the anti-homomorphism with τ|_E = 1 ⊗ ι and τ(u) = u^{-1}, provided the defining relations are respected. Relation ue = σ(e)u: one needs τ(e)τ(u) = τ(u)τ(σ(e)), i.e. u(1⊗ι)(e)u^{-1} = (1⊗ι)(σ(e)), which holds because σ and 1 ⊗ ι commute. Relation u^n = a: one needs τ(u)^n = τ(a), i.e. a^{-1} = ι(a), which is N_{L/K}(a) = 1. τ² is the identity on E and on u, so τ is an involution; τ|_L = ι. The fixed algebra of τ on E is E₀ ⊗ K = E₀, which is cyclic, hence Galois, and Proposition 2.1 applies. ∎

**Remark 2.3 (degree 2).** For n = 2 (D a quaternion division algebra over L), Theorem 1.1 with M = L gives SU(D, τ)(K) = SL_1(Q₀)(K), Σ⁰₁-complete, with Q₀ the (KMRT) descent of D. This is the division-algebra analogue of [AU] Lemma 3.1.

## 3. Consequences and what is not proved

**Corollary 3.1.** Over every number field K and every quadratic L/K, for every even n and every cyclic unitary division algebra (D, τ) as in Proposition 2.2, every group between SU(D, τ)(K) and U(D, τ)(K) has Σ⁰₁-complete existential theory with constants. The same holds for every (D, τ) of even degree possessing a τ-stable maximal subfield with Galois fixed field.

**Not proved.**
1. *General even-degree (D, τ).* We need one τ-stable maximal subfield E with E^τ having a subfield of index 2. A τ-stable maximal subfield always exists (L(s) for a generic τ-symmetric s), but its fixed field is generically primitive. The natural route is a local-global principle for τ-stable embeddings of (E₀ ⊗ L, 1 ⊗ ι) with E₀ cyclic: Prasad–Rapinchuk (Comment. Math. Helv. 85, 2010) and Bayer-Fluckiger–Lee–Parimala (J. Eur. Math. Soc. 21, 2019) give such principles and their obstruction groups. We did not verify that the obstruction vanishes for some cyclic E₀ for every (D, τ), nor that every (D, τ) is isomorphic to a cyclic unitary algebra (D, τ_a) as in Proposition 2.2. Other unitary involutions Int(h) ∘ τ on the same D are covered only if they stabilise such an E.
2. *Odd degree.* For n odd, no subfield of index 2 exists and every reductive K-subgroup of semisimple rank one is missing, as for SL_1(D) of odd degree. The quaternion sandwich cannot apply.
3. *Isotropic hermitian forms over (D, τ)* of rank ≥ 2 contain unipotents and are expected to be easier; not treated.

## References

[AU] AnisotropicUnitaryGroupsAndNormOneGroupsOfEvenDegreeDivisionAlgebrasHaveUndecidableExistentialTheoryOverEveryNumberField. L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. M.-A. Knus, A. Merkurjev, M. Rost, J.-P. Tignol, *The Book of Involutions* (1998), Prop. 2.22, §2.B. A. Borel, *Linear Algebraic Groups*, 18.3. R. S. Pierce, *Associative Algebras*, §12, §15 (cyclic algebras). G. Prasad, A. S. Rapinchuk, Local-global principles for embedding of fields with involution into simple algebras with involution, Comment. Math. Helv. 85 (2010). E. Bayer-Fluckiger, T.-Y. Lee, R. Parimala, Embeddings of maximal tori in classical groups and explicit Brauer–Manin obstruction, J. Eur. Math. Soc. 21 (2019).
