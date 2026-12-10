# Proofs

Conventions as in README. A finitely presented algebra A = ℤ[x]/(f) "has an R-point" iff the system f = 0 has a solution in R, i.e. A ∈ I_R. Ideals of 𝔇 are closed downward under ≼ and under ⊗.

## 1. The disjunction algebra and the connected-component lemma

For finitely presented A_1 = ℤ[x]/(f), …, A_k = ℤ[y_k]/(g_k), put
A_1 × ⋯ × A_k = ℤ[x, …, e_1, …, e_k]/(e_i² − e_i, e_i e_j (i≠j), Σ e_i − 1, e_i·(equations of A_i)).
A ring map from it to a ring T is a family of orthogonal idempotents summing to 1 together with points of A_i on the pieces e_i T.

**Lemma 1.1.** If T is connected, then A_1 × ⋯ × A_k ∈ I_T iff some A_i ∈ I_T. For an arbitrary ring T, A_i ∈ I_T implies A_1 × ⋯ × A_k ∈ I_T.

*Proof.* In a connected ring every idempotent is 0 or 1, so exactly one e_i is 1 and the remaining equations say A_i has a T-point. For the second claim take e_i = 1 and all other e_j = 0. ∎

**Lemma 1.2 (connected-component lemma).** Let R be connected, S arbitrary, and Q ∈ I_S ∖ I_R. Then A ↦ A × Q is a many-one reduction of I_R to I_R ∩ I_S = I_{R×S}.

*Proof.* A × Q ∈ I_S because Q ∈ I_S (Lemma 1.1). In R, A × Q ∈ I_R iff A ∈ I_R or Q ∈ I_R, iff A ∈ I_R. ∎

## 2. Theorem A

(1) I_{R×S} = I_R ∩ I_S (`DiophantineLatticeTransferLaws`, Cor. I.2(1): a solution in R × S is a pair of solutions). The intersection of two decidable sets is decidable, so DD→U is forbidden. The U-rows are free by (2) and (4) together with the examples ℚ × ℚ (UU→U), F_p × ℚ (DU→U; Lemma 1.2 with Q = ℤ/p, which has an F_p-point and no ℚ-point, and H10(ℚ) undecidable by Bhargava–Burungale) and F_p × F_p^{(X)} (DU→D; I_{F_p} ⊆ I_{F_p^{(X)}}).

(2) If I_R ⊆ I_S, then I_R ∩ I_S = I_R. If the two are incomparable, choose Q ∈ I_S ∖ I_R and Q′ ∈ I_R ∖ I_S. Lemma 1.2 gives H10(R) ≤_m H10(R×S) and H10(S) ≤_m H10(R×S). Conversely, membership in the intersection is decided from the two oracles. In both cases H10(R×S) is ≥_m an undecidable factor whenever some factor is undecidable and not strictly above the other. If both factors are undecidable, the intersection is either the smaller of the two (comparable case) or ≥ each (incomparable case), so it is undecidable. If exactly one factor is undecidable, the product is decidable iff I_D ⊆ I_U.

(3) Let R = C_1 × ⋯ × C_n with each C_j connected, so I_R = ⋂ I_{C_j}. If I_{C_j} ⊇ I_{C_i}, the factor C_j can be dropped from the intersection. Hence I_R = ⋂ over the ≼-minimal components, one from each equivalence class. Fix a minimal m. For every remaining minimal class c ≠ m we have I_c ⊄ I_m, so we may choose Q_c ∈ I_c ∖ I_m. The map A ↦ A × ∏_c Q_c reduces I_m to I_R. It lies in every I_c by Lemma 1.1. In m it holds iff A ∈ I_m, since no Q_c ∈ I_m and m is connected. So each minimal H10 is ≤_m H10(R), and H10(R) ≤_T their join. The criterion for R × S follows by applying this to the components of both factors. Cross-domination is exactly the statement that no undecidable component survives as a minimal element.

(4) *Undecidability of F_p^{(X)}.* Let N = ∏_{q ∈ X} q, with each prime counted once, and F = ⋃_{n | N} F_{p^n}. For a prime q, the system x^{p^q} = x, (x^p − x)y = 1 has a solution in F iff F contains an element of F_{p^q} ∖ F_p. Since q is prime, that happens iff F_{p^q} ⊆ F, iff q | N, iff q ∈ X. So X ≤_m H10(F), and H10(F) is undecidable for noncomputable X.

*R and S are undecidable.* R = F_ℓ × F_p^{(X)} with F_p^{(X)} connected. Q = ℤ/ℓ has an F_ℓ-point and no point in characteristic p ≠ ℓ. Lemma 1.2 applies. Symmetrically for S.

*R × S is decidable.* Its components are F_ℓ, F_p^{(X)}, F_p, F_ℓ^{(Y)}. We have I_{F_p} ⊆ I_{F_p^{(X)}} and I_{F_ℓ} ⊆ I_{F_ℓ^{(Y)}} (subfields), so I_{R×S} = I_{F_ℓ} ∩ I_{F_p}. Solvability over a finite field is decided by exhaustive search. ∎

(5) Let e = (1,0). A system with constants (r_i, s_i) is solvable in R × S iff its R-projection is solvable in R and its S-projection is solvable in S. That gives the upper bound ≤_m the join (pair the two instances). For the lower bound, send a system F over R with constants r_i to the system e·F(x) = 0 with constants (r_i, 0). Its S-part is 0 = 0. Symmetrically for S. So the product is many-one equivalent to the join, and Theorem D applies. ∎

## 3. Theorem B

(1) Assume i ∉ K. Then K ⊗_ℤ ℤ[i] = K[x]/(x² + 1) = K(i). The quoted package constructs K with H10(K) ≡_T X for arbitrary X and H10(K(i)) decidable. H10(ℤ[i]) is undecidable by Koymans–Pagano. For the elementary witness: ℚ ⊗ F_p^{(X)} = 0 because p is invertible and zero, and ℚ ⊗ ℂ = ℂ. Hence ℚ ⊗ (F_p^{(X)} × ℂ) = ℂ, which is decidable (algebraically closed; Tarski/Chevalley). The factor F_p^{(X)} × ℂ is undecidable by Lemma 1.2 with R = F_p^{(X)} and Q = (px = 1). H10(ℚ) is undecidable by Bhargava–Burungale.

(2) ℝ ⊗ ℤ[i] = ℝ[x]/(x² + 1) = ℂ. ℤ_p ⊗ ℚ = ℤ_p[1/p] = ℚ_p, whose existential theory is decidable (Ax–Kochen, Ershov). F_p ⊗ F = F for every F_p-algebra F. For ℂ ⊗ ℂ: there are maps ℂ → ℂ ⊗ ℂ → ℂ (inclusion, then multiplication), so the ideal equals I_ℂ.

(3) This is Corollary II.2 of `DiophantineLatticeTransferLaws`, Weil restriction along a ℤ-basis of P: H10(R⊗P) ≤_m H10(R), uniformly. If R is decidable, R⊗P is decidable whatever P is.

(4) Open. Since every ideal of 𝔇 is realised by a ring and I_{R⊗S} is the ideal join, the question is whether two decidable ideals can have an undecidable join. The join is Σ⁰₁ relative to the two inputs, so nothing forbids this a priori. Our attempts (local fields, real closed fields, finite-field towers) all saturated to a decidable ideal; for example I_{ℤ_p ⊗ ℤ_q} = I_{ℚ̄} if decomposition groups at distinct primes meet trivially.

## 4. Theorem C

(1) Let N_X = ∏_{q ∈ X} q^∞ and F_X = F_p^{(N_X)}. Then F_X ∩ F_{X^c} = F_p (an element of both has degree dividing a number with prime factors in X and also one with prime factors in X^c), and F_X · F_{X^c} = F̄_p (every finite degree n = n_X n_{X^c} is reached as a compositum). The same test as in §2(4) gives X ≤_m H10(F_X). F̄_p is decidable (ACF) and F_p is finite. For DU→D: K = ℚ(i, √q : q ∈ X), with q running over odd primes. Since −1 is a square in K, √q ∈ K iff q lies in the subgroup of ℚ^×/ℚ^{×2} generated by −1 and X, iff q ∈ X. So X ≤_m H10(K) via x² = q. Then ℝ_alg · K ∋ i, and ℝ_alg(i) = ℚ̄. The remaining entries are immediate.

(2) Assume Jarden's theorem: for Haar-almost all (σ, τ), the closed subgroup ⟨σ, τ⟩ is free profinite on σ, τ. Then ⟨σ⟩ ∩ ⟨τ⟩ = 1 (an element of both is fixed by the retraction killing τ and also sent to 1 by it). So, by Galois theory, ℚ̄(σ)·ℚ̄(τ) = Fix(⟨σ⟩ ∩ ⟨τ⟩) = ℚ̄. The set {q : √q ∈ ℚ̄(σ)} is the pushforward of Haar measure to Gal(ℚ(√q : q)/ℚ) = (ℤ/2)^P, hence an i.i.d. fair coin sequence. It is noncomputable almost surely, and it is many-one reducible to H10(ℚ̄(σ)).

(3) Let c be complex conjugation and ℝ_alg = Fix(c). Then g(ℝ_alg) = Fix(gcg⁻¹), and both are real closed, so their H10 is decidable (Tarski). Put F_g = ℝ_alg ∩ g(ℝ_alg). For a prime q, the only cube root of q in ℝ_alg is the real one, ∛q, so x³ = q is solvable in F_g iff ∛q ∈ g(ℝ_alg), iff g⁻¹(∛q) = ∛q. Restricted to L = ℚ(ω, ∛q : q prime), Gal(L/ℚ) = (ℤ/3)^P ⋊ ℤ/2. Under Haar measure (g⁻¹ is again Haar distributed), g⁻¹(∛q) = ω^{a_q}∛q with the a_q i.i.d. uniform on ℤ/3. So X_g = {q : a_q = 0} is a random set with independent density 1/3. Each computable set has probability 0, and there are countably many, so X_g is noncomputable almost surely. Since X_g ≤_m H10(F_g), the intersection is undecidable. ∎

## 5. Compositum DD→U: candidate (conjecture)

Let H = {(e,s) : φ_e(e) halts at exactly stage s} (a computable set), and let a_e, b_{e,s} be distinct primes. Put A_1 = ℚ(√(a_e b_{e,s}) : (e,s) ∈ H) and A_2 = ℚ(√b_{e,s} : all e, s). Both have computable root data, by the pairing argument on square classes. The compositum contains √a_e iff e is in the halting set. Take E PAC and regular over ℚ, and Ω_j = E·A_j. If the existential theory of a characteristic-0 PAC field is Turing-equivalent to its root data (Theorem 2 of `LargeFieldsAndTheSecondKey`), then Ω_1 and Ω_2 are decidable while Ω_1Ω_2 = E·A_1A_2 is undecidable. We have not checked the root-data claims in detail, so this cell remains open.

## 6. Theorem D

If exactly one of A, B, A C B is undecidable, there are two cases. If it is A (or B), then A ≤_T A C B makes A C B undecidable as well, a contradiction. If it is A C B, then A C B ≤_T A ⊕ B is decidable, a contradiction. The cells follow: in the UU and DU rows the result computes an undecidable input, and in the DD row the result is computed by a decidable join. The non-conservativity of ⊗ is shown by ℚ ⊗ F_p^{(X)} = 0. The non-conservativity of × without constants is shown by Theorem A(4). ∎

## 7. Law E

Sufficiency is Theorem 2 of `ExistentialTransmissionTheorem`: the union pe-interprets (ℤ², +, C) and hence (ℤ, +, ×). The table rows: (ℤ, ·) has decidable existential theory (Skolem arithmetic), and so does Presburger arithmetic; their union is (ℤ, +, ×) (MRDP). Squaring together with + defines 2xy = (x+y)² − x² − y², and hence xy over ℤ by the divisibility trick 2z = 2xy. (ℚ, +) and (ℚ^×, ·) are decidable abelian structures, and their union is ℚ (Bhargava–Burungale). The Heisenberg and (ℤ^ρ, +, C) rows are the cited packages. Necessity holds in the class of rings that are finitely generated as abelian groups (`ExistentialTransmissionTheorem` Theorem 5.1). It fails in general by Theorem 4.2 there.
