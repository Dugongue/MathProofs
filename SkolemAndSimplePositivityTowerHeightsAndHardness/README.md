# Skolem and simple positivity: exact tower heights from the announced constants, and matching hardness

**Status: informal, not independently audited.**

**Label:** given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Statements used: 40 (`SkolemProblem.lean`: `skolemBound_explicit`, `skolemZerosPeriodic_explicit`, `positivity_explicit`) and, for the last row of the table, 41 (`SkolemPositivity.lean`). The hardness results are unconditional.

## Results

n is the input length. tower_k(x) is the tower of k twos topped by x, so tower_0(x) = x and tower_{k+1}(x) = 2^{tower_k(x)}. The Lean file's `tower h x` is the same function.

| # | Statement | Status |
|---|---|---|
| 1 | **Size of the announced Skolem bound.** log₂ skolemExplicit(N, M) ≤ 2·tower_5(N! + 2N + 440) + 3·tower_2(4(N!)^2)·log₂(M + 2). In the input length: skolemExplicit(N, M) ≤ tower_7(n^2 + 10). The period skolemPeriod(N) equals the factorial P = ((2·N!)^{N!+1})! that occurs inside the bound, and P ≤ tower_2(4(N!)^2) ≤ tower_3(2N log₂N + 2) | PROVED (reading of the Lean definitions) |
| 2 | **Skolem with the order in the input is in 7-EXPTIME.** So is computing the full zero set (finite list plus progressions) | PROVED from statement 40 and 1 |
| 3 | **Positivity of simple integer recurrences is in 8-EXPTIME.** This holds also at every fixed order, because the threshold tower_7(k! + H + 490) is additive in the value H, not in its length | PROVED from statement 40 |
| 4 | **Skolem restricted to simple recurrences is NP-hard.** The instances have separable characteristic polynomial, a product of distinct cyclotomic polynomials, constant term ±1, polynomial order and values in [0, #clauses]. | PROVED, unconditional (construction in the spirit of Blondel–Portier) |
| 5 | **Positivity of simple integer recurrences is coNP-hard.** So is ultimate positivity: the hard instances are periodic, where the two notions agree | PROVED, unconditional |
| 6 | **Correction 1.** SkolemProblemAtEveryFixedOrderInCoRP (Proof §7) says that the exponent e_N = P + N^2 is "non-elementary in N". It is not: e_N ≤ tower_3(2N log₂N + 3), triple exponential in N log N | PROVED |
| 7 | **Correction 2.** The same package (open question 3) says that P(N) "grows faster than a tower of factorials" and that the coRP algorithm is polynomial "only for orders of iterated-logarithmic size". In fact log₂ log₂ P = Θ(N! log N!). The coRP procedure therefore stays polynomial exactly up to orders with N! log N! = O(log log n), which is triple-logarithmic size, not log* | PROVED |
| 8 | Tame non-simple positivity (statement 41) is decidable, but statement 41 gives only computable thresholds, so no complexity class follows. Critical non-simple order-6 positivity is not covered by any of the 41 | reading; the boundary is as in AnnouncedSkolemAndPositivityStatementsConsistency |

## The gaps that remain

| Problem | Lower bound | Upper bound given the 41 |
|---|---|---|
| Skolem, order in input | NP-hard, even for simple recurrences (4) | 7-EXPTIME (2) |
| Skolem, fixed order | not NP-hard unless NP ⊆ coNP (earlier package) | coRP (earlier package) |
| Positivity, simple, order in input | coNP-hard (5) | 8-EXPTIME (3) |
| Positivity, simple, fixed order k ≥ 10 | none known | 8-EXPTIME (3); for k ≤ 9 the unconditional Ouaknine–Worrell bound is much better (cited by name) |
| Ultimate positivity, simple | coNP-hard (5) | PSPACE, unconditional (Ouaknine–Worrell, cited by name, not opened) |

The 41 statements make Skolem and simple positivity ELEMENTARY, with tower heights 7 and 8. Tower height 7 comes from the abc-type step (tower_4) inside the bound, and the factorial P gives the dependence on M. The bounds are certainly not sharp. Nothing in the announcement puts either problem below EXPTIME.

## Open questions

1. Is Skolem (order in input) in PSPACE, or even in NP, given the announced statements? A first-zero bound singly exponential in the input length would give NP^{RP}-type witnesses for the zero test, as in Bacik–Ouaknine–Worrell.
2. Is positivity of simple recurrences of fixed order ≥ 10 in coNP^{PP^{…}}, as for order ≤ 9? That needs a threshold polynomial in log H, while the announced one is a tower in H.
3. Is simple positivity PSPACE-hard?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (SkolemProblem.lean, SkolemPositivity.lean). V. Blondel and N. Portier (NP-hardness of Skolem; cited by name, not opened). J. Ouaknine and J. Worrell (positivity and ultimate positivity of simple recurrences; cited by name, not opened). P. Bacik, J. Ouaknine, J. Worrell (bounded Skolem at fixed order in coRP; via the earlier package). Earlier packages: SkolemProblemAtEveryFixedOrderInCoRP (corrected here in two statements about growth), AnnouncedSkolemAndPositivityStatementsConsistency, LinearHeightUnitEquationsAndTheSubspaceComplexityMap (companion).

Proofs: [Proof.md](Proof.md).
