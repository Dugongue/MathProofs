# Approximate tensor isomorphism under rank distance: the exact class over every field

Written proof, not independently audited. The results are short corollaries of known theorems on tensor rank; the point is to record the exact class, which is stronger than the NP-hardness usually quoted.

## 0. The problem

For a commutative ring K and 3-tensors T, S ∈ K^{n_1} ⊗ K^{n_2} ⊗ K^{n_3}, let G = GL_{n_1}(K) × GL_{n_2}(K) × GL_{n_3}(K) act in the usual way. Define

  AppTI_K = {(T, S, k) : ∃ g ∈ G with rank_K(T − g·S) ≤ k},

where rank_K is tensor rank over K (least number of rank-one tensors u ⊗ v ⊗ w with u, v, w over K). For k = 0 this is tensor isomorphism TI_K. Entries are given in binary (for K = F_q, as field elements in a fixed representation); k is part of the input.

∃Th(K) denotes the existential theory of K (truth of existential sentences in the language of rings with constants 0, 1), i.e. solvability of polynomial systems with integer coefficients over K.

## 1. Results

**Theorem 1 (PROVED).** For every field F, AppTI_F is polynomial-time many-one equivalent to ∃Th(F).

*Proof.* Lower bound: (T, 0, k) ∈ AppTI_F iff rank_F T ≤ k, and Schaefer–Štefankovič (Theorem 1.1) reduce ∃Th(F) to tensor rank over F in polynomial time, for every field F.

Upper bound: (T, S, k) ∈ AppTI_F iff the following polynomial system in unknowns g_i, h_i (n_i × n_i matrices), u_ℓ, v_ℓ, w_ℓ (ℓ ≤ k) has a solution over F:

  g_i h_i = I (i = 1, 2, 3),   T − (g_1, g_2, g_3)·S = Σ_{ℓ ≤ k} u_ℓ ⊗ v_ℓ ⊗ w_ℓ.

Its size is polynomial (degree 3, no determinants), and the constants of T and S are expressed by integer coefficients (for F_q one adds a fixed generator of F_q over F_p with its minimal polynomial; for fields of characteristic 0 the binary integer entries are written by repeated doubling). If k ≥ n_1 n_2 n_3 the answer is trivially yes, so the number of unknowns is polynomial. ∎

**Corollary 2.**
- F_q (q fixed): AppTI is NP-complete (the lower bound is Håstad's NP-completeness of tensor rank over finite fields).
- ℝ: AppTI is ∃ℝ-complete.
- ℂ: AppTI is ∃ℂ-complete (Hilbert's Nullstellensatz problem: NP-hard, in PSPACE, and in AM under GRH by Koiran).
- ℚ: AppTI is ∃ℚ-complete, i.e. equivalent to Hilbert's tenth problem over ℚ, whose decidability is open.

So "approximate TI is NP-hard" is sharp only over finite fields; over ℝ, ℂ, ℚ the problem sits exactly at the existential theory of the field, which is not known to be in NP (and over ℚ not known to be decidable).

**Theorem 3 (PROVED, given Shitov).** Over Z (with G = GL(Z)^3 and rank over Z), AppTI_Z is Σ⁰₁-complete.

*Proof.* Upper bound: the same polynomial system over Z (g_i h_i = I over Z defines GL_{n_i}(Z)) is a Diophantine condition, so AppTI_Z is computably enumerable. Lower bound: Shitov shows that tensor rank over an integral domain is as hard as its existential theory, by a polynomial-time reduction from polynomial systems to rank questions; over Z, ∃Th(Z) is Σ⁰₁-complete (Davis–Putnam–Robinson–Matiyasevich), and S = 0 transfers this to AppTI_Z. ∎

*Weakest step.* Theorem 3 relies on our reading of Shitov's integral-domain theorem as a many-one reduction from ∃Th(Z); Shitov states undecidability of tensor rank over Z explicitly (and Schaefer–Štefankovič, Remark 1.2, record the integral-domain equivalence). If only undecidability is used, the conclusion is "undecidable and computably enumerable".

## 2. What is not settled

- **Fixed k ≥ 1 over F_q.** For k = 0 the problem is TI. For fixed k ≥ 1 the S = 0 slice is in P (a rank-≤ k tensor has all flattening ranks ≤ k, so it is concise in a k × k × k box, and the box is searched exhaustively). Whether AppTI_{F_q} with a fixed k ≥ 1 is TI-complete, NP-complete, or in between is OPEN. Membership in NP is clear; TI-hardness for fixed k ≥ 1 is not proved here.
- **Gap versions in coAM.** Whether a promise version ("isomorphic" versus "rank distance ≥ εn") lies in coAM, as exact TI over F_q does, is OPEN.
- **Bounded integral version.** With all witnesses (g and the rank-one factors) in a box [−N, N], the problem over Z is in NP; NP-hardness for fixed N is not proved here (the field reductions above do not control witness size).

## References

J. Håstad, Tensor rank is NP-complete, J. Algorithms 11 (1990). M. Schaefer, D. Štefankovič, The complexity of tensor rank, Theory Comput. Syst. (arXiv 1612.04338), Theorem 1.1 and Remark 1.2. Y. Shitov, How hard is the tensor rank? (arXiv 1611.01559). P. Koiran, Hilbert's Nullstellensatz is in the polynomial hierarchy, J. Complexity 12 (1996). Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson. J. A. Grochow, Y. Qiao (TI over finite fields, NP ∩ coAM).
