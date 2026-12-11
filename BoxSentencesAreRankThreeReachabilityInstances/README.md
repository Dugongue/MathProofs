# Box sentences are rank-three reachability instances

**Status:** informal, not independently audited. Every statement here is unconditional.

## Summary

Goel (Hexagon 2612.00955, Question 8.1(1)) asks whether multiple reachability MR_m, m ≥ 2, is decidable for M = diag(2, 3, 5). He remarks that his method would need information of four-exponentials type. We make this exact, with an explicit family of instances in dimension 3 with m = 3:
- the matrix is diag(2, 3, 5);
- the source is the ray {(t, t, t) : t > 0};
- the targets are three thin axis slabs with rational endpoints.

Every instance of the family is positive if and only if log 3·log 5, log 2·log 5 and log 2·log 3 are linearly independent over Q. This is the open transcendence statement "1/log 2, 1/log 3, 1/log 5 are Q-linearly independent". Schanuel's conjecture implies it, and it is not known.

The same condition is the hypothesis (C) under which Berthé, Karimov, Nieuwveld, Ouaknine, Vahanwala and Worrell decide the monadic theory of (N, <, 2^N, 3^N, 5^N). It is also the hypothesis R(L) = 0 of our earlier package on single-occurrence existential Presburger arithmetic with powers. So one transcendence condition is the common hinge of three logics:
- the existential reachability fragment over the reals;
- monadic second-order logic over (N, <);
- existential Presburger arithmetic with powers.

At modulus rank two, Goel's "transcendental slope" lemma 6.1 is exactly the Gelfond–Schneider proof of this condition.

## Results

Let L = {γ_0, …, γ_s} be real algebraic numbers > 1 that are pairwise multiplicatively independent, with s ≥ 1. Put M_L = diag(γ_0, …, γ_s) on R^{s+1}, let S_ray = {(t, …, t) : t > 0} and

 R(L) = {m ∈ Z^{s+1} : Σ_i m_i / log γ_i = 0}.

For rational intervals A_i = (a_i, b_i) with 0 < a_i < b_i < γ_i a_i, let the *slab instance* be

 I(A) := OMR_{s+1}(M_L, S_ray; T_1, …, T_{s+1}), with T_j = {x : x_{s+1−j} ∈ A_{s+1−j}},

so the slabs are visited in the order γ_s, γ_{s−1}, …, γ_0. Let MR(A) be the MR_{s+1} instance with the single target T = ⋃_i {x_i ∈ A_i}.

| # | Statement | Status |
|---|---|---|
| 1 | MR(A) is positive iff some e ∈ N^{s+1} with pairwise distinct coordinates has u(e) := (e_i log γ_i − e_0 log γ_0)_{i=1..s} in an explicit non-empty open polytope D(A) ⊂ R^s. This polytope satisfies D(A) ⊆ ∏_i (log a_i − log b_0, log b_i − log a_0). I(A) is positive iff such an e exists with e_s < … < e_0, where the γ_i are listed in increasing order | PROVED |
| 2 | Every slab instance I(A) is positive ⟺ every MR(A) is positive ⟺ R(L) = 0 | PROVED |
| 3 | For L = {2, 3, 5}: d = 3, m = 3, polyhedral source and targets. All slab instances are positive iff log 3·log 5, log 2·log 5, log 2·log 3 are Q-linearly independent. This is an open statement; Schanuel's conjecture implies it | PROVED (the transcendence statement itself is OPEN) |
| 4 | If MR_3 for diag(2, 3, 5) with polyhedral data is decidable, then "R({2, 3, 5}) ≠ 0" is Σ⁰₁. A priori it is Σ⁰₂, being a statement about exact vanishing of real numbers | PROVED |
| 5 | Rank two is the Gelfond–Schneider case. If the group ⟨L⟩ has rank 2 (for example L = {2, 3, 6}, of any size), then R(L) = 0 and all slab instances are positive. This matches Goel's Theorem 1.2(1) and his Lemma 6.1. The same conclusion holds for rank ≤ |L| − 2 by Berthé et al., Lemma 2.11 | PROVED (Gelfond–Schneider and partial fractions) |
| 6 | Hinge: R(L) = 0 is the hypothesis (C) of Berthé et al., arXiv:2405.07953, Theorem 4.4, for the monadic theory of (N, <, γ_0^N, …, γ_s^N) (integer γ_i). It is also the hypothesis of the single-occurrence existential theory of (Z, +, <, γ^N : γ ∈ L) in SingleOccurrenceExistentialPresburgerWithPowersIsDecidable, and it is the truth of all box sentences there (Theorem C of that package). The slab instances are those box sentences read through the orbit of a ray | PROVED (identification); the cited decision results are theirs |

## What this says about Question 8.1(1)

- A decision procedure for MR_m(diag(2, 3, 5)) that is proved correct must answer every slab instance. If it ever answers "no", the open transcendence statement is false. If the statement is true, which is the expected answer, the procedure must answer "yes" on the whole family. Item 4 records the logical consequence: such a procedure makes the failure of the statement semi-decidable.
- So a positive answer to Question 8.1(1) does not by itself prove the transcendence statement. Any proof method that treats the slab family uniformly, as Goel's clustering does at rank two through Lemma 6.1, must know the answer to it. This is the precise version of Goel's remark that rank three "would need information on the simultaneous behavior of two such ratios".
- The instances are as simple as possible: a ray source, slab targets, m = 3 = d, and each slab is hit at most once along any orbit. Nothing else in the instance carries Diophantine difficulty. Equalities and near-cancellations, the part handled by the effective Subspace input, play no role.

## Prior art

- D. Goel, Hexagon 2612.00955: Question 8.1(1), Section 8 remark on Four Exponentials, Lemma 6.1.
- V. Berthé, T. Karimov, J. Nieuwveld, J. Ouaknine, M. Vahanwala, J. Worrell, On the decidability of monadic theories of arithmetic predicates, arXiv:2405.07953v4 (Theorem 4.4, condition (C); Lemma 2.11; the remark that 1/log 2, 1/log 3, 1/log 5 are believed but not known to be Q-independent; Theorem 4.6 under Schanuel).
- J. Nieuwveld, J. Ouaknine, On expansions of monadic second-order logic with dynamical predicates, arXiv:2507.16581 (Theorem 1, two dominant roots). Goel's companion paper [13] (three dominant roots; cited through Hexagon 2612.00955, not opened).
- Our packages: SingleOccurrenceExistentialPresburgerWithPowersIsDecidable (Theorem C, Corollary C.1), IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable. Siblings: MultipleReachabilityIsTheExistentialTheoryOfAnOrbit, OneScaleMultipleReachabilityIsUnconditionallyDecidable.
- Kronecker's theorem; A. O. Gelfond, Th. Schneider.

## Open questions

1. Prove or refute the Q-linear independence of 1/log 2, 1/log 3, 1/log 5. By item 2 this is now also a question about the orbit of one ray under diag(2, 3, 5).
2. Assume R(L) = 0. Is MR_m for diag(2, 3, 5) then decidable under the announced effective Subspace theorem? The conditional analogue of Conjecture D of the single-occurrence package. The slab family shows that R(L) = 0 cannot be avoided. The remaining issue is whether it suffices, that is, whether it replaces Lemma 6.1 in Goel's Section 6.
3. Complex analogue (Question 8.1(2)): for diag(2) ⊕ 3R_θ, the corresponding hinge involves θ/(2π) together with log 2 and log 3. Write it down.

## Credits

D. Goel; V. Berthé, T. Karimov, J. Nieuwveld, J. Ouaknine, M. Vahanwala, J. Worrell; J. Nieuwveld, J. Ouaknine; S. Lang and K. Ramachandra (four exponentials), S. Schanuel; L. Kronecker; A. O. Gelfond, Th. Schneider.

Proofs: [Proof.md](Proof.md).
