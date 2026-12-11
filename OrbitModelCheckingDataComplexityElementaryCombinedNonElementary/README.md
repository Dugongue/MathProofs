# Model checking of linear orbits: elementary in the data, non-elementary only through the logic

**Status: informal, not independently audited.**

**Label:** given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Statement used: 40 (`SkolemProblem.lean`: `skolemBound_explicit`, `skolemZerosPeriodic_explicit`). Result 2 is unconditional.

## Question

The package LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity showed that the announced Skolem and positivity statements make MSO model checking of linear dynamical systems decidable. Its Theorem 3 covers algebraic predicates and all systems. It left open whether the procedure is elementary-recursive. A second question: does some natural problem in our catalogue stay non-elementary even given all 41 statements?

## Setting

ALG-MSO: the input is a rational matrix M ∈ Q^{d×d}, a starting point s ∈ Q^d, integer polynomials P_1, …, P_ℓ ∈ Z[X_1, …, X_d] of degree ≤ D (dense coefficient lists), and an MSO sentence φ over the alphabet 2^{\{1,…,ℓ\}}. The question is whether the characteristic word w(k) = {j : P_j(M^k s) = 0} satisfies φ. Reachability of an algebraic set, "infinitely often", "eventually never", Presburger-constrained visits and all Boolean combinations are fixed sentences φ.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Data complexity is elementary.** For every fixed φ, ALG-MSO is in DTIME(tower_8(2n + 3)) ⊆ 8-EXPTIME, where n is the input length. For fixed d and D it is in EXPTIME | PROVED from statement 40 (via the bound of the companion package SkolemAndSimplePositivityTowerHeightsAndHardness) |
| 2 | **Combined complexity is non-elementary, unconditionally, already for one fixed trivial system.** With M = (1), s = (1) and ℓ = 0, ALG-MSO is the decision problem of the MSO theory of (N, <). That theory contains weak monadic second-order logic of one successor, which is not elementary-recursive (Meyer) | PROVED modulo Meyer's theorem (cited by name, not opened) |
| 3 | **Exact split.** Combined complexity is tower_{O(\|φ\|)} composed with tower_8(O(n)). The first factor is necessary (2) and comes from logic. The second comes from the announced Skolem constants and is elementary (1). No arithmetic statement can remove the first factor, because the hard instances contain no arithmetic | PROVED from 1, 2 |
| 4 | Answer to the open question of LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity. Its Theorems 2 and 3 are not elementary-recursive in the combined sense (Result 2 applies, since the trivial system is diagonalisable). Theorem 3 is elementary in the data sense for rational systems (Result 1). For Theorem 2 (semialgebraic predicates) the data complexity is open: sign words of simple recurrences are not ultimately periodic, so the argument of Result 1 does not apply | PROVED / OPEN as stated |

## Answer to the second question

Yes. A natural problem of our catalogue remains non-elementary given all 41 statements: MSO model checking of linear orbits. The reason is purely logical, Meyer's lower bound on a system with no arithmetic content. On the arithmetic side, for each fixed property, the announced constants place the problem in 8-EXPTIME. The only arithmetic problem in this area that the 41 statements leave non-elementary is one they leave undecided altogether: positivity of non-simple recurrences in the critical order-6 shape (AnnouncedSkolemAndPositivityStatementsConsistency).

## Open questions

1. Data complexity of semialgebraic MSO model checking for diagonalisable systems (via the Karimov–Kelmendi–Nieuwveld–Ouaknine–Worrell reduction to simple positivity). Is it elementary given statement 40? The positivity oracle calls are 8-EXPTIME each, but the number and size of the calls in that reduction were not analysed.
2. For fixed φ and fixed dimension, is ALG-MSO in PSPACE, or in coRP, as fixed-order Skolem is?

## Credits

L. Alpöge and coauthor, announced statements, December 2026 (SkolemProblem.lean). A. R. Meyer, weak monadic second-order theory of successor is not elementary-recursive (1975; cited by name, not opened). J. R. Büchi (MSO over ω-words via automata). T. Karimov, E. Kelmendi, J. Nieuwveld, J. Ouaknine, J. Worrell (MSO model checking of diagonalisable systems relative to positivity; via the earlier package). Earlier packages: LinearDynamicalSystemsModelCheckingUnderAnnouncedPositivity (whose open question is answered here), SkolemAndSimplePositivityTowerHeightsAndHardness and LinearHeightUnitEquationsAndTheSubspaceComplexityMap (companions), AnnouncedSkolemAndPositivityStatementsConsistency.

Proofs: [Proof.md](Proof.md).
