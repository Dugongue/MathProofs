# The Skolem problem at every fixed order is in deterministic polynomial time, given the announced effective Subspace theorem

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 13 (EffectiveSubspace, as input) and 40 (SkolemProblem, whose two Skolem clauses are derived from 13 here). The derivations are proved. Theorem 5 is unconditional.

## The point

The announced effective Subspace theorem (statement 13) bounds the height of a large solution, and of the exceptional hyperplane, *linearly* in the arithmetic data. Through the linear unit-equation theorem (Theorem A of LinearHeightUnitEquationsAndTheSubspaceComplexityMap) this gives, for an integer recurrence u_k = Σ P_i(k)λ_i^k, a zero bound that is linear in log M. The reason is that h(λ_i^k/λ_j^k) = k·h(λ_i/λ_j) grows linearly in k, while the unit theorem caps it by a quantity growing only like log k. An elementary quantitative Kronecker lemma bounds h(λ_i/λ_j) from below. Earlier packages used statement 13 only for "Skolem is decidable" (folklore implication), and used statement 40's tower bound for complexity. The linearity changes the complexity picture completely.

## Results

N is the order, M bounds the coefficients and initial values, and n is the input length.

| # | Statement | Status |
|---|---|---|
| 1 | **Zero law.** Let K be the splitting field (degree d ≤ N!) and w_K ≤ 2d² its number of roots of unity. For each residue class r mod w_K, either u vanishes on the whole class, or every zero k ≡ r in it is (a) one of at most N − 1 *polynomial zeros*, where all coefficient polynomials of the class vanish, or (b) at most G(N)·log(M+2), with G(N) = 2^{(32N)^{10N+90}}. Polynomial zeros are at most 4(N!)²((N+1)(M+2))^{100N^5(N!)^3}. For **simple** recurrences there are no polynomial zeros, so every zero outside a vanishing class is O_N(log M) | proved from 13 |
| 2 | **SKOLEM_N ∈ P (deterministic) for every fixed N.** The full zero set (finite list plus progressions, the Lean `SkolemZeroSet` format), its cardinality and bounded Skolem ("a zero in [a, b]?") are computable in deterministic polynomial time | proved from 13 |
| 3 | **Skolem with the order in the input is in EXPSPACE** (time 2^{2^{O(n log n)}}). It is NP-hard (Blondel–Portier; for simple recurrences, SkolemAndSimplePositivityTowerHeightsAndHardness) | proved from 13; hardness cited / earlier |
| 4 | **Redundancy.** Statement 13 implies both Skolem clauses of statement 40: `skolemBound_explicit` and `skolemZerosPeriodic_explicit`, with skolemPeriod(N) as period. Our threshold B'(N, M) is at most skolemExplicit(N, M) for all N, M | proved from 13 |
| 5 | **The shape is sharp** (unconditional). (a) 2^k − 2^m: the log M term is needed for simple, non-degenerate sequences. (b) k − M: polynomial zeros of size M occur. (c) A recurrence of order N with coefficients ≤ e^{O(√(N log N))} has first zero e^{(1+o(1))√(N log N)} in a vanishing class, so a uniform first-zero bound is at least exponential in √(N log N) | proved, unconditional |
| 6 | **Corollaries at fixed dimension N.** Subspace reachability (∃k: A^k x ∈ V, V a rational subspace) is in P. Ordered multiple reachability with a point source and linear-subspace targets V_1, …, V_m (m in the input) is in P | proved from 13 |

## Why the two statements meet here

Statement 40 gives first-zero bound tower_7 and period ((2·N!)^{N!+1})!. On its own this places Skolem in 7-EXPTIME and fixed-order Skolem in coRP (randomness from the zero test u_k = 0 at large binary k). Statement 13, read with its linear height dependence, makes the randomness unnecessary: at a fixed order, a zero far out can only be a polynomial zero or lie in a vanishing class, and both are found algebraically. Statement 13 therefore implies the Skolem part of 40 and improves it by a tower of exponentials. It does not reach the positivity clause of 40.

## What this sharpens or corrects

- SkolemProblemAtEveryFixedOrderInCoRP: coRP becomes P. Its open question 1 ("is SKOLEM_N in NP?") is answered: it is in P. Open question 2 (the exponent of M in the first-zero bound): the exponent is O_N(1), at most 100N^5(N!)^3, against the lower bound 1.
- SkolemAndSimplePositivityTowerHeightsAndHardness: Skolem moves from 7-EXPTIME to EXPSPACE. Its open question 1 (PSPACE?) now has EXPSPACE as the upper bound.
- AnnouncedERHAndTheRandomisedStepsOfRecentPackages, row F(i): the identity-testing randomness in fixed-order Skolem is removed, by statement 13 rather than by a Riemann hypothesis.
- AllAnnouncedStatementsAssumedManinProgrammeIndex, map B: the Skolem rows become "fixed order: P; order in input: NP-hard, EXPSPACE".
- SkolemProblemTierCollapseAndProfiniteBlindness says that decidability on a class is equivalent to a computable localisation bound. Theorem 1 gives that bound explicitly, and it is linear in log M.
- AnnouncedSkolemAndPositivityStatementsConsistency, Prop 4.1, recorded "13 ⇒ Skolem decidable" as a folklore sketch. Here it is a full proof with explicit, sharp-shape bounds.

## Prior art

Decidability of Skolem from an effective Subspace theorem is folklore. Order ≤ 4 is unconditionally decidable (Mignotte–Shorey–Tijdeman, Vereshchagin; Bacik), and in coRP (Bacik–Ouaknine–Worrell, arXiv 2507.11234). We know of no deterministic polynomial-time result for Skolem at orders 3 and 4, which earlier work places in coRP (read through the earlier packages; papers not re-opened here). Kronecker's theorem and Mahler's discriminant bound are classical. The linear zero law and its algorithmic consequences appear to be new as stated.

## Open questions

1. Is Skolem with the order in the input in PSPACE, or in NEXP? The obstacle is the exact zero test of u_k for k with exponentially many bits.
2. Is the doubly exponential G(N) necessary for non-degenerate sequences, or only the e^{√(N log N)} period of Theorem 5(c)?
3. Positivity of simple recurrences at fixed order: statement 13 gives growth bounds, but the precision needed seems exponential. Is it in P?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (EffectiveSubspace.lean, SkolemProblem.lean). Skolem, Mahler, Lech. M. Mignotte, T. N. Shorey, R. Tijdeman, N. K. Vereshchagin. P. Bacik, J. Ouaknine, J. Worrell. V. Blondel and N. Portier. L. Kronecker. K. Mahler. A. K. Lenstra; A. K. Lenstra, H. W. Lenstra Jr., L. Lovász (factoring). M. Nair (lcm lower bound argument). D. Goel; Karimov, Kelmendi, Ouaknine, Worrell (multiple reachability).
