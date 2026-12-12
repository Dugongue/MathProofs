# CM rings over stable totally real towers have Diophantine integers and root sets of every degree: proofs

Status: written proof, not independently audited. Type: PARTIAL RESULT. The ring O_F of a CM field F = L_D(√−m) has ℤ Diophantine and Root(F) ≡_T D; HTP(O_F) is pinned to ∅′ for low D and to the interval [D ⊕ ∅′, D′] in general; the top D′ follows from one Diophantine predicate, which we do not construct.

## 0. Setting and inputs

For D ⊆ ℕ, L_D = ⋃ K_i is the computable totally real tower of RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump ([EV]): K_{i+1}/K_i cyclic of prime degree ℓ_i ≥ 5, the ℓ_i increasing with ℓ_i > i + 1, Root(L_D) ≡_T D, and rank E(L_D) = 1 for E = 37a1. Fix an embedding ℚ̄ ⊂ ℂ; then L_D ⊂ ℝ. For a squarefree integer m ≥ 1 put F = F_{D,m} = L_D(√−m). F is a CM field: totally imaginary, quadratic over the totally real L_D, and F ∩ ℝ = L_D because F = L_D ⊕ L_D√−m.

**Inputs.**
- [MRS] Mazur–Rubin–Shlapentokh, arXiv 2208.09963, Corollary 18.2: if F is a quadratic extension of a totally real field L and there is an abelian variety A over L with A(L) infinite and finitely generated, then ℤ is existentially definable over O_F.
- [DS] DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet: Theorem 3.1 (⇒) (valid for every algebraic field: HTP(O_F) ≤_e Root(F)), Proposition 2.1 and its proof.
- [TT] RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, Lemma 1.3: a prime divides the degree of a number subfield of L_D iff it is some ℓ_i; a polynomial of degree k with a root in L_D has one in K_k.
- Serre's open image theorem for non-CM E/ℚ.

## 1. E(L_D) is finitely generated

**Lemma 1.1.** E(L_D)_tors is finite. Hence E(L_D) ≅ ℤ ⊕ (finite) is infinite and finitely generated.

*Proof.* Let P ∈ E(L_D) have order N. Then ℚ(P) ⊆ K_i for some i, so [ℚ(P):ℚ] divides [K_i:ℚ] = ℓ₀⋯ℓ_{i−1}, an odd squarefree number. [ℚ(P):ℚ] is the size of the G_ℚ-orbit of P.

If a prime p ≥ p₀ divides N (p₀ such that ρ̄_{E,p}(G_ℚ) = GL₂(𝔽_p) for p ≥ p₀, Serre), then P′ = (N/p)P has order p and its orbit is all of E[p] ∖ {0}, of even size p² − 1. But ℚ(P′) ⊆ ℚ(P) has degree dividing an odd number. Contradiction. So N is divisible only by primes p < p₀.

For such p, the image of G_ℚ in GL₂(ℤ_p) is open, of index I_p say. A point of exact order p^k has GL₂(ℤ/p^k)-orbit of size p^{2k−2}(p² − 1), so its G_ℚ-orbit has size at least p^{2k−2}(p² − 1)/I_p, and this size divides |GL₂(ℤ/p^k)|; its p-part is at least p^{2k−2}/p^{v_p(I_p)}. Since [ℚ(P):ℚ] is squarefree, p^{2k−2−v_p(I_p)} ≤ p, so k is bounded. Hence N is bounded and the torsion is finite. Rank 1 is [EV] Lemma 3.1(c). ∎

**Corollary 1.2.** For every D ⊆ ℕ and every quadratic extension F of L_D (in particular every F_{D,m}), ℤ is Diophantine over O_F.

*Proof.* [MRS] Corollary 18.2 with A = E over L = L_D, by Lemma 1.1. ∎

## 2. The root set of F

**Proposition 2.1.** Root(F_{D,m}) ≡_T D, and Root(F_{D,m}) is total: D ⊕ (ℕ ∖ D) ≤_e Root(F_{D,m}) ≤_T D.

*Proof.* Write F = F_{D,m}, L = L_D, and c for complex conjugation, which restricts to the nontrivial automorphism of F/L.

(≤_T D.) Let f ∈ ℤ[x] have degree k and a root α ∈ F. Then c(α) ∈ F is also a root of f, and a = (α + c(α))/2, b = (α − c(α))/(2√−m) lie in F ∩ ℝ = L. The numbers a and b are roots of the polynomials f₊(t) = ∏_{β,γ}(t − (β + γ)/2) and f₋(t) = ∏_{β,γ}(m t² + ((β − γ)/2)²) over ordered pairs of roots of f, which have rational coefficients computable from f and degree ≤ 2k². By [TT] Lemma 1.3, a, b ∈ K_{2k²}. So α = a + b√−m ∈ K_{2k²}(√−m). Conversely a root in K_{2k²}(√−m) is a root in F. Hence f ∈ Root(F) iff f has a root in K_{2k²}(√−m), which is decidable from the first 2k² stages of the tower, computable from D ([EV] Lemma 3.1(b)).

(D ⊕ (ℕ ∖ D) ≤_e Root(F).) Call g ∈ ℤ[x] *real-rooted* if all its complex roots are real; this is decidable (Sturm). For real-rooted g, g ∈ Root(F) iff g ∈ Root(L): a root in F is real, hence in F ∩ ℝ = L. Every number subfield of L is totally real, so the minimal polynomial of any of its primitive elements is real-rooted. Hence, as in [TT] Theorem 2.1: i ∈ D iff some monic irreducible real-rooted g ∈ Root(F) has a degree with a prime factor in P_{2i}, and i ∉ D iff the same with P_{2i+1}. Both are enumeration reductions.

(Total.) ℕ ∖ Root(F) ≤_T D, hence ≤_e D ⊕ (ℕ ∖ D) ≤_e Root(F). ∎

## 3. Where HTP(O_F) sits

**Theorem 3.1.** For every D and m, with F = F_{D,m}:
(a) D ⊕ ∅′ ≤_T HTP(O_F) and HTP(O_F) ≤_m D′.
(b) If D is low, HTP(O_F) ≡_T ∅′. In particular, for low non-computable D, Hilbert's tenth problem over the CM ring O_F is Turing-equivalent to the halting problem, while Root(F) is not computable.
(c) Every c.e. set is Diophantine over O_F, and every Diophantine set over O_F is c.e. in D.

*Proof.* (a) Root(F) ≤_m HTP(O_F) by the monic normalisation f ↦ f̃ = c^{k−1}f(x/c) (a root of f in F gives an integral root of f̃ in O_F, and conversely). H10(ℤ) ≤_m HTP(O_F) by Corollary 1.2. With Proposition 2.1 this gives D ⊕ ∅′ ≤_T HTP(O_F). The upper bound is [DS] Theorem 3.1 (⇒), which needs neither ℤ-definability nor total reality: HTP(O_F) ≤_e Root(F), so HTP(O_F) ≤_m K_{Root(F)} ≡_m Root(F)′ ≡ D′ (Root(F) total of degree deg D).
(b) For low D, D ⊕ ∅′ ≡_T ∅′ ≡_T D′.
(c) MRDP plus Corollary 1.2 for the first claim; [DS] Theorem 3.1 (⇒) and totality for the second. ∎

## 4. The top from one predicate

Call a relation Bd(θ, B) ⊆ O_F × ℕ a *bounded-house predicate* if it is Diophantine over O_F (with ℕ-arguments forced into ℤ by Corollary 1.2), and there is a computable β with: house(θ) ≤ B ⇒ Bd(θ, B) ⇒ house(θ) ≤ β(B). Here house(θ) = max_σ |σθ| over all complex embeddings of ℚ(θ).

**Proposition 4.1.** If O_F has a bounded-house predicate, then the root relation Rt(g, θ) (g monic, g(θ) = 0) is Diophantine over O_F, the Diophantine subsets of ℕ over O_F are exactly the sets c.e. in D, and HTP(O_F) ≡_m D′.

*Proof.* Replace Lemma 1.3 of [DS] by Bd and B by β(B) in the definition of b. The norm argument of [DS] Proposition 2.1 uses only |b − σθ| ≥ b − |σθ| and |g(σθ)| ≤ (n + 1)H(g)max(1, |σθ|)^n for every complex embedding σ, so it goes through verbatim in the number field ℚ(θ) ⊆ F. Then [DS] Theorem 3.1 (⇐) and Corollary 3.2 apply with Root(F) total of degree deg D (Proposition 2.1). ∎

**Proposition 4.2.** If O_{L_D} is Diophantine over O_F, then O_F has a bounded-house predicate.

*Proof.* For θ ∈ O_F, both θ + cθ and √−m(θ − cθ) are c-invariant algebraic integers, hence in O_L, and 2mθ = a′ + b′√−m with a′ = m(θ + cθ) ∈ O_L and b′ = −√−m(θ − cθ) ∈ O_L. So "∃a′, b′ ∈ O_L: 2mθ = a′ + b′√−m", with √−m written as a root of x² + m (either root works, by symmetry), is Diophantine once O_L is. Then |σθ|² = (σa′² + m σb′²)/(4m²) for the extension of each real embedding σ of L, and house(θ) ≤ B iff 4m²B² − a′² − m b′² is totally non-negative in L, iff there are w ∈ O_L ∖ {0} and u₁, …, u₄ ∈ O_L with w²(4m²B² − a′² − mb′²) = Σ u_j² (Siegel, as in [DS] Lemma 1.3). All quantifiers range over O_L, which is Diophantine by hypothesis; w ≠ 0 is Diophantine by [DS] Lemma 1.2, whose proof works over O_F. ∎

Proposition 4.2 reduces the existential top for these CM rings to one question: **is O_{L_D} Diophantine over O_{L_D(√−m)}?** For number fields this is Denef's theorem for totally imaginary quadratic extensions of totally real fields. For the infinite L_D, [MRS] Proposition 14.6 gives only a Diophantine D with ℕ ⊆ D ⊆ O_L, and [MRS] Theorem 3.5 gives O_K for number fields K ⊆ L with a stable abelian variety, one formula for each K. Neither is O_L. We do not settle it.

## 5. Status

Proved: Lemma 1.1, Corollary 1.2, Proposition 2.1, Theorem 3.1, Propositions 4.1 and 4.2. Open: whether HTP(O_{F_{D,m}}) ≡_m D′ for non-low D (equivalently, by Proposition 4.1, a sufficient condition is a Diophantine bounded-house predicate, which follows from O_{L_D} being Diophantine over O_F). The field versions (H10 of L_D or F_{D,m}) are untouched.

## References

B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2208.09963 (Corollary 18.2, Proposition 14.6, Theorem 3.5). J. Denef, Diophantine sets over algebraic integer rings II, Trans. AMS 257 (1980). C. L. Siegel (1921). J.-P. Serre (1972). B. Mazur, K. Rubin, Diophantine stability (2018). Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) frame the series. Companion packages: RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump, RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, DiophantineSetsOverRingsOfIntegersOfTotallyRealAlgebraicFieldsAreEnumerableFromTheRootSet.
