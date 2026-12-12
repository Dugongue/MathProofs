# Proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

F is a number field of degree d. A *subring* is a unital subring R ⊆ F. Replacing F by Frac(R) we may and do assume Frac(R) = F; then R contains a primitive element α of F (F is generated over ℚ by finitely many elements of R, and a suitable ℤ-linear combination of them is primitive and lies in R).

**Coding.** Fix a primitive element α₀ ∈ O_F. Every c ∈ F has a unique reduced form c = (a₀ + a₁α₀ + ⋯ + a_{d−1}α₀^{d−1})/b with aᵢ ∈ ℤ, b ≥ 1 and gcd(a₀, …, a_{d−1}, b) = 1. Let ⌜c⌝ ∈ ℕ be a fixed computable code of this tuple. Field operations are computable on codes. Changing α₀ changes codes by a computable permutation. For R ⊆ F put R° = {⌜c⌝ : c ∈ R}.

The nonzero prime ideals of O_F are listed computably as 𝔭₀, 𝔭₁, …; P_F is the set of all of them. For S ⊆ P_F put S° = {n : 𝔭ₙ ∈ S} and O_{F,S} = {x ∈ F : v_𝔭(x) ≥ 0 for all 𝔭 ∉ S}. Let h be the class number and, for each n, let gₙ ∈ O_F be a generator of 𝔭ₙ^h, computed from n.

**Diophantine.** X ⊆ ℕ^m is Diophantine over R with coefficients in C (C = ℤ or C ⊆ R) if there is G ∈ C[x₁, …, x_m, y₁, …, y_k] with x ∈ X ⟺ ∃ y ∈ R^k G(x, y) = 0. HTP(R) is the set of polynomials in ℤ[y₁, y₂, …] (finitely many variables each) with a zero in R.

**Enumeration reducibility.** X ≤_e A iff there is a c.e. set W of pairs with x ∈ X ⟺ ∃ finite D ⊆ A, ⟨x, D⟩ ∈ W (D coded canonically). Ψ_e is the e-th enumeration operator, K_A = {⟨e, x⟩ : x ∈ Ψ_e(A)}. Standard facts: X ≤_e A ⟺ X ≤_1 K_A; K_A ≤_e A; every m-reduction is an e-reduction; every c.e. set is ≤_e every set; A is *total* if ℕ ∖ A ≤_e A, and then {X : X ≤_e A} = Σ⁰₁(A) and K_A ≅ A′ (computably isomorphic).

**Inputs.**
- (★) ℤ is Diophantine in every number field (Bhargava–Burungale, arXiv 2612.08971, Theorem B and Corollary 1.4, with abc over number fields from Alpöge et al., Dec 2026, confirmed).
- (U) Subring-uniform definition (repository package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, Corollary 2.2, proved from (★)): there is Φ_F ∈ ℤ[X, W₁, …, W_m] such that for every subring R ⊆ F and x ∈ R, x ∈ ℤ ⟺ ∃ w ∈ R^m Φ_F(x, w) = 0, and integer x have integer witnesses.
- (C) Combining equations (same package, Lemma 1.3): fix a rational prime p that is not a square in F. With S₁ = f₁, S_{j+1} = S_j² − p f_{j+1}², for every subring R and u ∈ R^n, S_r(u) = 0 iff f₁(u) = ⋯ = f_r(u) = 0. So finite systems over R are single equations, with the same unknowns.
- (M) MRDP: every c.e. relation on ℕ^k is Diophantine over ℤ; natural-number variables are expressed by four squares.

## 1. Integer relations inside any subring

**Lemma 1.1.** For every c.e. relation Q ⊆ ℕ^k there is G_Q ∈ ℤ[x₁, …, x_k, y₁, …, y_r] such that for every subring R ⊆ F and x ∈ R^k:

  x ∈ Q (in particular x ∈ ℕ^k) ⟺ ∃ y ∈ R^r G_Q(x, y) = 0.

The witnesses for x ∈ Q can be taken in ℤ. G_Q is computable from an index of Q and does not depend on R.

*Proof.* By (M), x ∈ Q ⟺ ∃ z ∈ ℤ^s E(x, z) = 0 for natural x, with E ∈ ℤ[x, z]. Write each xᵢ as a sum of four squares of integers tᵢⱼ. The system is: Φ_F(tᵢⱼ, wᵢⱼ) = 0, Φ_F(z_l, w′_l) = 0, xᵢ = Σⱼ tᵢⱼ², E(x, z) = 0. If it has a solution in R, then by (U) every tᵢⱼ and z_l is an integer, so x ∈ ℕ^k and E(x, z) = 0, so x ∈ Q. Conversely integer solutions exist and integers lie in every R. Combine by (C). ∎

## 2. Membership of finite sets of codes

**Lemma 2.1 (finitely many memberships with d unknowns).** Let R ⊆ F be a subring with α ∈ R primitive, b ≥ 1 an integer and c₁, …, c_k ∈ (1/b)ℤ[α]. Then c₁, …, c_k ∈ R iff there are g₁, …, g_d ∈ R ∩ (1/b)ℤ[α] with every cⱼ ∈ ℤ[α] + ℤg₁ + ⋯ + ℤg_d.

*Proof.* (⇐) ℤ[α] ⊆ R, gᵢ ∈ R and R is a ring. (⇒) The image of ℤ[α] + Σⱼ ℤcⱼ in (1/b)ℤ[α]/ℤ[α] ≅ (ℤ/b)^d is a subgroup of a d-generated abelian group, hence d-generated (its preimage in ℤ^d is free of rank ≤ d). Lift d generators to elements gᵢ ∈ ℤ[α] + Σⱼ ℤcⱼ ⊆ R. ∎

**Lemma 2.2 (uniform membership).** For R ⊆ F with α ∈ R primitive there is M ∈ ℤ[α][u, y₁, …, y_r] such that for every u ∈ ℕ:

  D_u ⊆ R° ⟺ ∃ y ∈ R^r M(u, y) = 0,

where D_u is the finite set with canonical index u. M depends only on α (not on R).

*Proof.* Write elements of (1/b)ℤ[α] as (Σᵢ aᵢαⁱ)/b. The relation

  Q(u, b, a⁽¹⁾, …, a⁽ᵈ⁾) :⟺ b ≥ 1, the codes in D_u are elements of (1/b)ℤ[α], and each lies in ℤ[α] + Σ_l ℤ·(Σᵢ aᵢ⁽ˡ⁾αⁱ)/b

is decidable (linear algebra over ℤ; signs of the aᵢ are absorbed by writing each integer as a difference of naturals). By Lemma 1.1 it is Diophantine over R with integer coefficients and integer witnesses. Add unknowns g₁, …, g_d and the equations b·g_l = Σᵢ aᵢ⁽ˡ⁾αⁱ. Since b ≥ 1 these force g_l = (Σᵢ aᵢ⁽ˡ⁾αⁱ)/b and assert g_l ∈ R. By Lemma 2.1 the resulting system is solvable in R iff D_u ⊆ R° (choose b a common denominator of the codes in D_u). Combine by (C). ∎

**Lemma 2.3 (rings of S-integers: one formula for all S).** There is M₀ ∈ O_F[u, y] such that for every S ⊆ P_F and u ∈ ℕ: D_u ⊆ S° ⟺ ∃ y ∈ O_{F,S}^r M₀(u, y) = 0.

*Proof.* For n ∈ ℕ, 1/gₙ ∈ O_{F,S} ⟺ 𝔭ₙ ∈ S, since v_𝔮(gₙ) = h·[𝔮 = 𝔭ₙ]. Put g_D = ∏_{n∈D} gₙ (g_∅ = 1); then D ⊆ S° ⟺ ∃ z ∈ O_{F,S}: z·g_D = 1. The integer coordinates of g_{D_u} in the basis 1, α₀, …, α₀^{d−1} are a computable function of u, so their graph is Diophantine by Lemma 1.1. ∎

## 3. Theorem 1 (MRDP for every subring of every number field)

**Theorem 1.** Let R be a subring of a number field. For X ⊆ ℕ^m:

  X is Diophantine over R ⟺ X ≤_e R°.

Coefficients in ℤ suffice. For R = O_{F,S}, R° ≡_e S°, so X is Diophantine over O_{F,S} iff X ≤_e S°; here the direction ⇐ is uniform: from e one computes F_e ∈ O_F[x, y] with x ∈ Ψ_e(S°) ⟺ ∃ y ∈ O_{F,S}^k F_e(x, y) = 0 for all S ⊆ P_F simultaneously.

*Proof.* (⇒) Let x ∈ X ⟺ ∃ y ∈ R^k G(x, y) = 0, G with coefficients in R (fixed elements of F). Then x ∈ X ⟺ ∃ a finite set D of codes with D ⊆ R° and some y ∈ F^k whose coordinates have codes in D and G(x, y) = 0. The set of such ⟨x, D⟩ is c.e. (G's coefficients are fixed constants of F). So X ≤_e R°.

(⇐) Let X = Ψ_e(R°): x ∈ X ⟺ ∃u [⟨x, D_u⟩ ∈ W_e ∧ D_u ⊆ R°]. The relation ⟨x, D_u⟩ ∈ W_e is c.e. in (x, u), hence Diophantine over R with integer coefficients by Lemma 1.1, and D_u ⊆ R° is Diophantine over R by Lemma 2.2. Combine by (C). Coefficients lie in ℤ[α].

R° ≡_e S° for R = O_{F,S}: (S° ≤_e R°) n ∈ S° ⟺ ⌜1/gₙ⌝ ∈ R°. (R° ≤_e S°) c ∈ O_{F,S} ⟺ the finite, computable set {n : v_{𝔭ₙ}(c) < 0} is contained in S°. For the uniform statement use Lemma 2.3 in place of Lemma 2.2; nothing then depends on S.

*Integer coefficients.* Let μ be the minimal polynomial of α. Replace the constant α by a new unknown t with μ(t) = 0. Roots of μ in R are τ(α) with τ ∈ Aut(F) and τ(α) ∈ R. Evaluating the formula at t = τ(α) tests membership of τ(c) in R wherever the original tested c, so it describes Ψ_e(⌜τ^{−1}(R)⌝) instead of Ψ_e(R°) (the integer parts are unchanged). Let H = {τ : τ(R) = R}. If τ ∉ H then τ(R) ⊄ R: otherwise τ(R) ⊆ R, and since τ has finite order n, R = τⁿ(R) ⊆ τ(R), so τ(R) = R. So for each τ ∉ H choose c_τ ∈ R with τ(c_τ) ∉ R, written c_τ = h_τ(α)/b_τ with h_τ ∈ ℤ[x], and add the conjunct ∃z b_τ z = h_τ(t). At t = σ(α) this conjunct holds iff σ(c_τ) ∈ R. It holds at σ = id and fails at σ = τ; for σ ∈ H all conjuncts hold, since σ(c_τ) ∈ σ(R) = R. So the admissible t are exactly the σ(α) with σ ∈ H, and for these σ^{−1}(R) = R, so every admissible t gives the same set X. All coefficients are now integers. ∎

The ℤ-coefficient reduction is uniform within the class of R with a fixed stabiliser and fixed test elements, in particular for all Aut(F)-stable S (no conjuncts needed). In general it needs the finitely many constants c_τ, which is unavoidable: complex conjugation shows that, for integer coefficients, O_{ℚ(i),S} and O_{ℚ(i),S̄} are indistinguishable.

## 4. Corollaries

**Corollary 2 (HTP is the enumeration jump of the ring).** HTP(R) ≅ K_{R°} for every subring R of every number field. For S ⊆ P_F, HTP(O_{F,S}) ≅ K_{S°}, and HTP(O_{F,V}) ≤_1 HTP(O_{F,W}) ⟺ V° ≤_e W°.

*Proof.* HTP(R) ≤_e R° by the proof of (⇒), uniformly in the instance, so HTP(R) ≤_1 K_{R°}. Conversely K_{R°} ≤_e R°, so by Theorem 1 there is an integer polynomial G with ⟨e, x⟩ ∈ K_{R°} ⟺ G(⟨e,x⟩, y) has a zero in R. The map n ↦ (G(n, y) = 0 combined by (C) with z − n = 0, z a fresh unknown) is a 1-reduction: the extra equation is always solvable in R, and distinct n give distinct polynomials. Both sets are cylinders (HTP by adding dummy variables; K_A always), so they are computably isomorphic by Myhill's theorem. For the comparison: HTP(O_{F,V}) ≤_1 HTP(O_{F,W}) ⟺ K_{V°} ≤_1 K_{W°} ⟺ K_{V°} ≤_e W° ⟺ V° ≤_e W°, using V° ≤_1 K_{V°} ≤_e V°. ∎

**Corollary 3 (base change).** Let F ⊆ L be number fields, S ⊆ P_F and S_L the set of primes of L above S. Then HTP(O_{L,S_L}) ≅ HTP(O_{F,S}). In particular for every set S of rational primes and every number field L, HTP(O_{L,S_L}) ≅ HTP(ℤ[S⁻¹]).

*Proof.* S_L° ≡_e S°: a prime 𝔓 of L lies in S_L iff 𝔓 ∩ O_F ∈ S (computable from 𝔓), and 𝔭 ∈ S iff any one prime of L above 𝔭 lies in S_L. Apply Corollary 2 in L and in F. ∎

**Corollary 4 (the spectrum does not see the field).** For every number field F,

  {deg₁ HTP(R) : R ⊆ F a subring} = {deg₁ HTP(O_{F,S}) : S ⊆ P_F} = {deg₁ K_A : A ⊆ ℕ}.

The Turing degrees of HTP(R), R ranging over subrings of any fixed number field, are exactly the degrees ≥ 0′.

*Proof.* The first set is contained in the third by Corollary 2. Given A, choose computably one prime 𝔮ₙ of F above the n-th rational prime and put S = {𝔮ₙ : n ∈ A}; then S° ≡_e A (both directions are computable translations), so HTP(O_{F,S}) ≅ K_A. Turing degrees: ∅′ ≤_1 K_A for every A. Conversely, if **d** ≥ 0′, Friedberg's jump inversion gives B with B′ ∈ **d**; A = B ⊕ B̄ is total, so K_A ≅ A′ ≡_T B′. ∎

**Corollary 5 (c.e. rings are complete).** If R° is c.e. (for example O_F, F, O_{F,S} with S c.e., every finitely generated subring), HTP(R) ≅ ∅′. So no c.e. subring of a number field has H10 of intermediate degree.

**Corollary 6 (complement law).** For every c.e. U ⊆ P_F: HTP(O_{F,U}) ≅ ∅′ and HTP(O_{F,P_F∖U}) ≅ U′. Hence HTP(O_{F,U}) ≡_T HTP(O_{F,P_F∖U}) iff U is low.

*Proof.* U° is c.e., so K_{U°} ≡ K_∅. The complement A = ℕ ∖ U° is total, because U° is c.e. and so ≤_e A; then K_A ≅ A′ ≡_1 U′. ∎

**Corollary 7 (HTP-complete = total).** For W ⊆ P_F the following are equivalent: (i) (W°)′ ≤_1 HTP(O_{F,W}); (ii) every set c.e. in W° is Diophantine over O_{F,W}; (iii) the complementary set of primes P_F ∖ W is Diophantine over O_{F,W} (as a set of indices); (iv) W° is total.

*Proof.* (iv)⇒(i),(ii): Σ⁰₁(W°) = {X ≤_e W°}. (i)⇒(iv): ℕ ∖ W° ≤_1 (W°)′ ≤_1 K_{W°} ≤_e W°. (ii)⇒(iii): ℕ ∖ W° is computable in W°. (iii)⇔(iv) is Theorem 1. ∎

**Corollary 8 (generic rings).** If S° is generalized low (S′ ≡_T S ⊕ ∅′; this holds for every 1-generic and every 2-random S°), then HTP(O_{F,S}) ≡_T S° ⊕ ∅′.

*Proof.* S° ≤_1 K_{S°} (identity operator) and ∅′ ≤_1 K_{S°}, so S° ⊕ ∅′ ≤_T K_{S°} ≤_T (S°)′ ≡_T S° ⊕ ∅′. 1-generics are GL₁ (Jockusch); 2-randoms are GL₁ (Kautz). ∎

**Corollary 9 (relative decidability region).** 𝓡_F = {S ⊆ P_F : HTP(O_{F,S}) ≤_T S°} contains every c.e. S with S° ≡_T ∅′, is closed under finite change, is dense and co-dense in 2^{P_F}, and contains no total S. (Same proof as over ℚ: Corollaries 5 and 6, and K_A ≅ A′ >_T A for total A.)

## 5. What this does not cover

- Subrings of infinite algebraic extensions. For the ring of all algebraic integers H10 is decidable (Rumely), so Theorem 1 fails there; for O_{ℚ^ab} and ℤ^tr nothing is claimed.
- The theorem concerns existential definability over R of subsets of ℕ (equivalently of ℤ, since ℤ is Diophantine in R). Subsets of R^m are handled by coding: a set Y ⊆ R^m is Diophantine over R iff ⌜Y⌝ ≤_e R° (same proof, with codes of the inputs expanded by Lemma 1.1 and the equation b·x = Σ aᵢαⁱ).
