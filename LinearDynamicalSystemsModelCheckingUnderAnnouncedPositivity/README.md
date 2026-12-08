# Model checking linear dynamical systems under the announced Skolem and positivity statements

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

A linear dynamical system (LDS) is a pair (M, s) with M a d × d matrix and s ∈ R^d, both with real algebraic entries;
its orbit is s, Ms, M²s, …. Given predicates T₁, …, T_ℓ ⊆ R^d, the orbit has a characteristic word over the alphabet
2^{1..ℓ} (which predicates hold at time n), and the model-checking problem asks whether that word satisfies a monadic
second-order (MSO) formula. Reachability, invariance, "eventually always", "infinitely often", and termination of
linear while-loops on a given input are all instances. The Skolem and positivity problems are the simplest instances,
so nothing general was known unconditionally. Karimov, Kelmendi, Nieuwveld, Ouaknine and Worrell (LICS 2023) proved that
semialgebraic MSO model checking for **diagonalisable** LDS is decidable *relative to an oracle* for positivity of simple
integer linear recurrence sequences (LRS). Bilu, Luca, Nieuwveld, Ouaknine, Purser and Worrell obtained algebraic model
checking for diagonalisable LDS assuming the Skolem conjecture and the p-adic Schanuel conjecture.

In December 2026 L. Alpöge and a coauthor announced (Lean statements, proofs not yet public) that the Skolem problem is
decidable for all integer LRS with a computable description of the zero set, and that positivity is decidable for all
simple integer LRS. What exactly does this give for dynamical systems?

## Results

| # | Statement | Status |
|---|---|---|
| Fidelity | `SkolemProblem.lean`: SkolemDecidable and SkolemZeroSet for **all** integer recurrences (no simplicity, coefficient lists arbitrary), and positivityDecision for integer recurrences with separable characteristic polynomial and nonzero constant term. `SkolemPositivity.lean`: positivitySimple, the same class | reading of the statements |
| Lemma 1 | The Lean positivity function yields a positivity oracle for every simple integer LRS in the sense of the dynamics literature (minimal polynomial with simple roots, root 0 allowed), and for every simple LRS over real algebraic numbers | PROVED (Fatou's lemma, shift, plus the KKNOW reduction for the algebraic case) |
| Thm 2 | Semialgebraic MSO model checking for real-algebraic **diagonalisable** LDS is decidable (single uniform algorithm, input (M, s, predicates, formula)) | PROVED from `SkolemProblem.lean` (positivityDecision) or `SkolemPositivity.lean` (positivitySimple), via Karimov–Kelmendi–Nieuwveld–Ouaknine–Worrell Theorem 12 |
| Thm 3 | Algebraic MSO model checking (predicates are Boolean combinations of polynomial equations) is decidable for **all** real-algebraic LDS, diagonalisable or not: every characteristic word is ultimately periodic with computable preperiod and period | PROVED from `SkolemProblem.lean` (SkolemZeroSet) |
| Cor 4 | Decidable (conditional as indicated): (a) semialgebraic (in particular polytope) reachability, invariance, recurrence for diagonalisable LDS; (b) termination on a given input of the loop "while φ(x): x ← Mx" for diagonalisable M and semialgebraic φ; (c) the MSO theory of the sign word of any simple integer LRS; (d) hitting an algebraic set, eventually staying outside it, hitting it infinitely often, for every LDS | PROVED from Thms 2–3 |
| Prop 5 | Boundary. Semialgebraic model checking for non-diagonalisable LDS is not reached: halfspace "eventually always" already contains ultimate positivity of non-simple LRS, which (Ouaknine–Worrell) would compute Lagrange constants of numbers arg λ / 2π; the announced tame non-simple classes exclude exactly the order-6 critical shape on which that hardness argument rests (companion package AnnouncedSkolemAndPositivityStatementsConsistency). Mixed systems (diagonalisable M with algebraic predicates plus semialgebraic predicates) are covered by Thm 2 | PROVED (location of the boundary) / OPEN beyond it |
| Prop 6 | The seed "MSO theory of (N, <, 2^N, 3^N, 5^N) without Schanuel" is not reached: Berthé–Karimov–Nieuwveld–Ouaknine–Vahanwala–Worrell use Schanuel only to obtain linear independence of 1/log 2, 1/log 3, 1/log 5 over Q, a transcendence statement none of the announced statements touches | KILLED |

## Known versus new

KNOWN: the oracle reductions (Karimov et al. 2023 for semialgebraic predicates and diagonalisable systems; the
Turing-equivalence of sign-word MSO and positivity for diagonalisable LRS) and the Skolem-conjecture route of Bilu et al.
for diagonalisable systems with algebraic predicates. NEW: instantiating the oracles by the announced statements with
an exact fidelity check (Lemma 1: the Lean class "separable, nonzero constant term, integer" is enough), and Theorem 3,
which uses the announced Skolem statement for *all* integer recurrences to remove diagonalisability in the algebraic
case. These are short combinations; the content is that a large part of the Ouaknine–Worrell programme becomes
decidable at once, and exactly where it stops.

## Weakest step

Theorem 2 rests on the published reduction of Karimov et al., cited, not re-proved; we checked only that the oracle it
calls is for simple LRS over Z (their Theorem 4 keeps simplicity) and that Lemma 1 supplies it. Theorem 3 is complete
given SkolemZeroSet.

## Open questions

- Semialgebraic model checking for non-diagonalisable LDS assuming the full announcement (the tame classes of
  `SkolemPositivity.lean` plus Skolem): which Jordan structures are reached?
- Complexity: with the announced explicit positivity threshold (seven-fold exponential in k! + H), is the procedure of
  Theorem 2 elementary-recursive?
- Model checking over all initial points (termination of linear loops on every integer input with semialgebraic guards).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (statements used:
`SkolemProblem.lean`, `SkolemPositivity.lean`). T. Karimov, E. Kelmendi, J. Nieuwveld, J. Ouaknine, J. Worrell (The power
of positivity, LICS 2023); Y. Bilu, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser, J. Worrell (Skolem meets Schanuel);
V. Berthé, T. Karimov, J. Nieuwveld, J. Ouaknine, M. Vahanwala, J. Worrell (monadic theories of arithmetic predicates);
J. Ouaknine and J. Worrell (positivity and ultimate positivity); R. Kannan and R. J. Lipton (orbit problem); A. Muchnik,
A. Semenov, M. Ushakov (almost periodic words); J. R. Büchi; P. Fatou; T. Skolem, K. Mahler, C. Lech.

Proofs: [Proof.md](Proof.md).
