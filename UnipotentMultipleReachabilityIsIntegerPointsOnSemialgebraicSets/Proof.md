# Proofs

Conventions. N = {0, 1, 2, …}. Semialgebraic sets are given by quantifier-free formulas with coefficients in R_alg (real algebraic numbers). By Tarski–Seidenberg, first-order formulas over (R; +, ·, <) with parameters in R_alg can be effectively converted to quantifier-free ones with coefficients in R_alg, and sentences are decidable. A tuple t ∈ R^m is *increasing* if t_1 < t_2 < ⋯ < t_m.

## Lemma 0 (variants of SA-INT(m))

The following are many-one equivalent: (Z) R ∩ Z^m ≠ ∅; (N) R ∩ N^m ≠ ∅; (<) R ∩ N^m contains an increasing tuple.

*Proof.* (N) ≤ (Z): replace R by R ∩ [0, ∞)^m. (Z) ≤ (N): replace R by R' = ⋃_{ε ∈ {±1}^m} εR, where εR = {(ε_1t_1, …, ε_mt_m) : t ∈ R}; then R' ∩ N^m ≠ ∅ iff some sign pattern of an integer point of R works, i.e. iff R ∩ Z^m ≠ ∅. (<) ≤ (N): intersect with the increasing cone. (N) ≤ (<): the integral affine map A(n)_i = Σ_{j ≤ i} n_j + (i − 1) is a bijection from N^m onto the increasing tuples of N^m, with inverse n_1 = t_1, n_i = t_i − t_{i−1} − 1. Replace R by A(R), which is semialgebraic with a computable presentation. ∎

## Theorem A (upper bound)

Let M ∈ Q^{d×d} have all eigenvalues roots of unity, m ≥ 1, S, T_1, …, T_m semialgebraic. One can compute a semialgebraic R ⊆ R^m with: OMR_m(M, S, T) holds iff R ∩ Z^m ≠ ∅.

*Proof.* Compute L ≥ 1 with all eigenvalues of M^L equal to 1 (L = lcm of the orders of the eigenvalues, read off the cyclotomic factors of the characteristic polynomial). Put U := M^L and N := U − I, which is nilpotent with N^d = 0. For real q define U^{(q)} := Σ_{k=0}^{d−1} binom(q, k) N^k, where binom(q, k) = q(q−1)⋯(q−k+1)/k!. Each entry of U^{(q)} is a polynomial in q with rational coefficients, and U^{(q)} = U^q for q ∈ N by the binomial theorem (N commutes with I).

Every n ∈ N is uniquely n = Lq + r with q ∈ N, r ∈ {0, …, L−1}, and M^n = U^q M^r. For a residue vector ρ = (r_1, …, r_m) ∈ {0, …, L−1}^m let

R_ρ := { q ∈ R^m : q_j ≥ 0 for all j; Lq_j + r_j < Lq_{j+1} + r_{j+1} for j < m; ∃x ∈ S ∧_{j=1}^m U^{(q_j)} M^{r_j} x ∈ T_j }.

This is first-order over the reals with R_alg parameters, so R_ρ is semialgebraic and a presentation is computable. Let R := ⋃_ρ R_ρ. If OMR holds with x and n_1 < ⋯ < n_m, write n_j = Lq_j + r_j; then q ∈ R_ρ ∩ Z^m. Conversely, if q ∈ R_ρ ∩ Z^m then q_j ∈ N, n_j := Lq_j + r_j is strictly increasing, and the witness x satisfies M^{n_j}x = U^{q_j}M^{r_j}x ∈ T_j. ∎

MR_m is the case T_1 = ⋯ = T_m, since "at least m visits" means "visits at some n_1 < ⋯ < n_m".

## Theorem B (fixed-object lower bound)

Let m ≥ 2, M_m = J_2 ⊕ I_{m−2}, so M_m^n (a, b, z) = (a + nb, b, z) for (a, b, z) ∈ R × R × R^{m−2}, and T_m = {X = 0} ∪ {X = 1} ∪ ⋃_{k=1}^{m−2} {X = Z_k}.

Let Ω := {t ∈ R^m : t_1 < t_2} and P := {(a, b, z) : b > 0}. Define Ψ: P → Ω by

Ψ(a, b, z) := ( −a/b, (1 − a)/b, (z_1 − a)/b, …, (z_{m−2} − a)/b ).

Ψ is a semialgebraic bijection, with inverse b = 1/(t_2 − t_1), a = −t_1 b, z_k = a + t_{k+2} b. Indeed t_2 − t_1 = 1/b > 0, and the formulas invert each other.

**Claim.** For (a, b, z) ∈ P, the set of visit times {n ∈ N : M_m^n(a, b, z) ∈ T_m} equals {t_1, …, t_m} ∩ N, where t = Ψ(a, b, z).

*Proof.* M_m^n(a, b, z) ∈ T_m iff a + nb ∈ {0, 1, z_1, …, z_{m−2}} (the Y and Z coordinates do not move), iff n ∈ {−a/b, (1−a)/b, (z_k − a)/b} since b ≠ 0. ∎

*Reduction.* Given R ⊆ R^m, by Lemma 0 assume we must decide whether R contains an increasing tuple of N^m. Put R' := R ∩ {t increasing, t_1 ≥ 0} ⊆ Ω and S := Ψ^{-1}(R'). A presentation of S: b > 0 together with the formula of R' evaluated at Ψ(a, b, z), each polynomial atom P(t) replaced by b^{deg P} P(Ψ(a, b, z)), which is a polynomial in (a, b, z) with the same sign because b > 0. Now:

- If t ∈ R' ∩ N^m, then x := Ψ^{-1}(t) ∈ S visits at the m distinct times t_1, …, t_m.
- If x ∈ S visits at least m times, then by the Claim the m entries of t = Ψ(x) ∈ R' are all in N (the entries are distinct, as t is increasing, so m visits use all of them). So t ∈ R' ∩ N^m.

Hence MR_m(M_m, S, T_m) holds iff R' ∩ N^m ≠ ∅, iff R contains an increasing tuple of N^m. ∎

The same S also gives OMR_m with T_j := {X = c_j} (c_1 = 0, c_2 = 1, c_{k+2} = Z_k), each target a single hyperplane.

## Corollary C (dimension collapse)

For d ≥ m, pad: M := M_m ⊕ I_{d−m}, target T_m × R^{d−m}, source S × {0}. Visits are unchanged, so SA-INT(m) reduces to MR_m for a quasi-unipotent map of dimension d. With Theorem A every problem in the list of C sits between SA-INT(m) and SA-INT(m). ∎

## Corollary D (dimension 9)

KKOW (arXiv:2403.06515, Proposition III.3, citing Jones 1982) state that deciding whether a polynomial in 9 variables with integer coefficients has a zero in distinct positive integers is undecidable. Given such F, put R := {t ∈ [0, ∞)^9 : F(t_1 + 1, …, t_9 + 1) = 0, t_i ≠ t_j for i ≠ j}. Then R ∩ Z^9 ≠ ∅ iff F has a zero in distinct positive integers. So SA-INT(9) is undecidable, and by Theorem B so is MR_9(M_9, ·, T_9) in dimension 9.

*Algebraic source in dimension 10.* Use M_9 ⊕ (1) with a new coordinate w and source S_alg := {(a, b, z, w) : wb = 1, b^{D} F(Ψ(a, b, z) + (1, …, 1)) = 0}, where F is the 9-variable polynomial and D = deg F (the factor b^D clears the denominators of Ψ). Then b ≠ 0 automatically, Ψ extends to the bijection {b ≠ 0} → {t_1 ≠ t_2} (same formulas), and the visit set is {t_1, …, t_9} ∩ N as a set. At least 9 visits iff the t_j are 9 distinct naturals with F(t + 1) = 0, i.e. iff F has a zero in distinct positive integers. No inequality is needed, so S_alg is algebraic. This gives undecidability of algebraic-to-(union of 9 hyperplanes) MR_9 in dimension 10; KKOW have 19 for algebraic sources and a single hyperplane. ∎

## Statement E (tier)

Membership: for a fixed tuple n_1 < ⋯ < n_m, "∃x ∈ S ∧_j M^{n_j}x ∈ T_j" is a sentence over the reals with R_alg parameters (the matrices M^{n_j} are computable rational matrices), hence decidable. So OMR_m is an existential quantifier over N^m in front of a decidable predicate: Σ⁰₁, for every rational M.

Completeness: Jones' universal equation (cited by name, not opened) gives, for every c.e. set W ⊆ N, a computable map e ↦ F_e with F_e ∈ Z[y_1..y_9] such that e ∈ W iff F_e has a zero in N^9. Composing with Lemma 0 and Theorem B gives a many-one reduction W ≤ MR_9(M_9, ·, T_9). ∎

## Theorem F (hyperplane bound)

Let U ∈ Q^{d×d} be unipotent with largest Jordan block of size s, so U^{(t)} (as in Theorem A) has entries of degree ≤ s − 1 in t. Let T = H_1 ∪ ⋯ ∪ H_k with affine hyperplanes H_i = {h_i · X = c_i}. For x ∈ R^d, p_i(t) := h_i · U^{(t)}x − c_i is a polynomial of degree ≤ s − 1. If no p_i is identically 0, the visit set is contained in the union of the real zero sets, of size ≤ k(s − 1). If some p_i ≡ 0 then every n is a visit. Hence for m > k(s − 1): MR_m(U, S, T) holds iff ∃x ∈ S with some p_i ≡ 0, i.e. all coefficients of some p_i vanish — a semialgebraic condition on x, decidable by Tarski–Seidenberg. ∎

With k = 1 an undecidable MR_m needs s − 1 ≥ m, so d ≥ s ≥ m + 1. In KKOW's construction s = d = 10, m = 9. In Theorem B, s = 2 and k = m.

## Statement G (m = 1)

A semialgebraic R ⊆ R is a finite union of points and open intervals with real algebraic endpoints, computable by Tarski–Seidenberg (or by real root isolation of the polynomials in the formula). Whether it contains an integer is decidable: an unbounded interval always does, a bounded one with algebraic endpoints α < β contains one iff ⌊α⌋ + 1 < β, and floors of real algebraic numbers are computable. With Theorem A this decides OMR_1 for quasi-unipotent maps. ∎

## Corollary 1 (the plane)

A non-diagonalizable M ∈ Q^{2×2} with eigenvalue 1 is M = I + N with N ≠ 0 nilpotent of rank 1. Choose a rational v with Nv ≠ 0; in the rational basis (Nv, v) the matrix is J_2. Rational changes of basis carry semialgebraic sets to semialgebraic sets and two parallel lines to two parallel lines, so Theorem B with m = 2 gives SA-INT(2) ≤ MR_2(M, ·, two parallel lines), and Theorem A gives the converse. ∎

## Corollary 3 (rational starting points)

For F ∈ Z[x_1..x_d] take M = I_d, S = {F = 0}, T = R^d, m = 1 (or any m, or infinitely many visits, as the orbit is constant). A rational starting point exists iff F has a zero in Q^d, which is undecidable by Bhargava–Burungale. ∎
