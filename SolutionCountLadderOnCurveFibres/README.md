# SolutionCountLadderOnCurveFibres

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

The repository classifies counting problems for Diophantine equations over Z on an arithmetical ladder: "infinitely
many solutions" Π₂-complete, "exactly k" d.c.e.-complete, "P is finite-fold" Π₃-complete, and solution-height bounds
computing 0″ (under finite-fold or single-fold representations). The effective Mordell and uniform Mordell statements
announced by L. Alpöge and coauthor (December 2026, Lean statements without proofs) give computable bounds on curves.
This package shows that the ladder collapses entirely on families whose fibres are curves, partly unconditionally,
locates the remaining hardness by dimension, and checks that no announced statement conflicts with a repository
completeness theorem.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For parameter families all of whose complex fibres have dimension ≤ 1, "the fibre has infinitely many integer points" is decidable, uniformly; also over O_K | PROVED from classical results (Siegel; Poulakis; Alvanos–Bilu–Poulakis), unconditional |
| 1.2 | On such families "finite-fold" is Π₁-complete and "some fibre infinite" is Σ₁-complete (explicit Pell–conic gadget); so the repository's Π₃-completeness of finite-fold needs fibres of dimension ≥ 2 | PROVED, unconditional |
| 2.1 | Exact fibre counts are computable on curve families whose components have genus ≤ 1 | PROVED from Baker, Baker–Coates, unconditional |
| 2.2 | Exact fibre counts are computable on all curve families, over Z and over O_K | CONDITIONAL on EffectiveMordell.lean (`Plane`) |
| 2.3 | Hence every counting question on curve families is Σ₁ or Π₁ at the family level and decidable fibrewise; the solution-height bound function is computable there; over Q the same holds relative to Mordell–Weil ranks | CONDITIONAL on `Plane` (the Q part via the repository package TwoUnknownEquationsAndMordellWeilRanks) |
| 3.1 | Dimension threshold for H10(Z): 1 ≤ r* ≤ 10 unconditionally, r* ≥ 2 conditionally; for "infinitely many solutions" 2 ≤ r*_Inf ≤ 11 unconditionally | PROVED / CONDITIONAL on `Plane` |
| 4 | Consistency: every repository completeness result (height bounds, finite-fold, Inf) needs fibres of dimension ≥ 2 containing log-special subvarieties, where no announced statement applies | PROVED (comparison) |

## Known versus new

Known: Siegel's theorem; effective integral points in genus 0 and 1 (Baker, Baker–Coates, Poulakis, Alvanos–Bilu–
Poulakis); Faltings; Hasse–Minkowski; Sun's 11-unknown universal equation; the effective Mordell ⇒ two-unknown
decidability implication. New here, as far as we found: the formulation by fibre dimension (the class 𝓕_1 with
decidable membership), the Π₁-completeness of finite-fold on curve families and the resulting contrast with Π₃, the
dimension thresholds r* and r*_Inf, and the explicit consistency analysis. These are elementary.

Reverse direction: the announced bounds are exactly confined to the range in which the repository's ladder has
already collapsed or is decidable; no announced statement contradicts a repository theorem.

## Weakest step

Theorem 1.1(iii) for space curves: the criterion for infinitely many integral points on genus-0 curves with two places
at infinity is classical for plane curves; the extension to curves in many unknowns is written as a sketch.

## Open questions

1. The exact dimension threshold r*(Z) ∈ [2, 10] (conditionally); in particular, is H10(Z) decidable on surfaces?
2. Finite-fold for single-parameter curve families: is it Π₁-hard?
3. Exact level of "infinitely many solutions" over Q and over O_K for surfaces (repository open problem), untouched by
   the announcement.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (EffectiveMordell,
UniformMordellCount). C. L. Siegel; A. Baker; J. Coates; D. Poulakis; E. Voskos; P. Alvanos and Yu. Bilu; G. Faltings;
Z.-W. Sun; M. Davis; Y. Matiyasevich. Builds on the repository packages SolutionCountLevelsUnderSingleFoldRepresentations,
InfinitelyManyPointsAcrossRings, InfinitelyManySolutionsAndTwoUnknowns, TwoUnknownEquationsAndMordellWeilRanks,
PointsOffSpecialSubvarietiesDecidable and BilinearThreeLeftUnknownsUnderAnnouncedHeights.

Proofs: [Proof.md](Proof.md).
