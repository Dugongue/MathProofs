# PointsOffSpecialSubvarietiesDecidable

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

On 7 December 2026 L. Alpöge and a coauthor released Lean statements (no proofs) of effective Bombieri–Lang and Lang–Vojta height inequalities. The key point is that the exceptional set is described explicitly: a point of large height lies on a positive-dimensional subvariety that is *not of (log) general type* and is cut out by polynomials of explicitly bounded size. This package extracts the exact class of Diophantine problems over number fields, over S-integers and over Z that these statements make decidable. It also locates where the recursion on exceptional subvarieties stops.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Rational points.** Let W ⊂ A^M_Q be such that every geometrically irreducible closed subvariety of dimension ≥ 2 is of general type. For every number field F, W(F) = (finite computable set) ∪ (F-points of finitely many computable curves of geometric genus ≤ 1). Hence W(F) ≠ ∅ is decidable relative to an oracle for Mordell–Weil ranks over F | CONDITIONAL on BombieriLangHeights.lean / `FromEquations`, component `ProjectiveHeights.Special` (nothing else announced is needed) |
| 2 | If moreover W_Q̄ contains no curve of geometric genus ≤ 1 (W is "Mordellic"), W(F) is finite and computable, uniformly in F, with no oracle | CONDITIONAL, same statements |
| 3 | **Integral points.** Let W ⊂ A^M_Q be such that every geometrically irreducible closed subvariety of dimension ≥ 2 has log general type. Then W(O_{F,S}) ≠ ∅ is decidable, uniformly in (W, F, S), with **no oracle**: the only exceptional curves are genus 0 with ≤ 2 places at infinity, which are classical | CONDITIONAL on BombieriLangHeights.lean / `FromEquations`, component `LogarithmicHeights.Special` (nothing else announced is needed) |
| 4 | Surfaces: integral points on every affine surface of log general type are decidable. Rational points on every surface of general type are decidable modulo ranks | CONDITIONAL (special cases of 1 and 3) |
| 5 | Universal families: for any polynomial family over Z whose solvability set A is undecidable, the set N of parameters whose fibre contains a subvariety of dimension ≥ 2 that is not of log general type meets every decidable parameter set D on which A ∩ D is undecidable. In particular N is infinite | CONDITIONAL, same as 3 |
| 6 | The recursion on exceptional subvarieties needs no decision of (log) Kodaira dimension: it suffices to enumerate bounded-size curves | PROVED (given the statements) |
| 7 | UniformBombieriLang.lean (uniform counts and a bounded number of exceptional subvarieties, not located) yields no decision procedure | KILLED as a source of decidability |
| 8 | Reverse direction: the announced `Special` statements are consistent with H10(Z) undecidability, and force undecidable families to live on log-special subvarieties of dimension ≥ 2 | PROVED (comparison) |

## Known versus new

KNOWN: Lang's conjectures and the classical heuristic that an *effective* Vojta inequality with an explicitly computable exceptional set gives decidability off that set. Poulakis–Voskos and Alvanos–Bilu–Poulakis (genus-0 integral points). Hasse–Minkowski. The descent and rank facts are quoted from the companion package TwoUnknownEquationsAndMordellWeilRanks.

New here: the exact form of the decidable classes under the announced statements, read from their literal Lean form. These are subvarieties of dimension ≥ 2 that are (log) general type. In particular the integral version needs no rank oracle, and Result 5 is new. We did not find these statements in the literature, but they are direct consequences and may be folklore once an effective Lang–Vojta statement is assumed.

## Weakest step

The identification of the Lean predicates `IsGeneralType ℚ X.K X.n` and `LogGeneral X B e` with general type and log general type of the geometric components of the subvariety. These are defined through pluriforms with independent ratios, which encode bigness of the (log) pluricanonical system. We read them that way but did not check every clause of the Lean definitions against the classical notions.

## Open questions

1. Affine surfaces of log Kodaira dimension 0 or 1 (for example x³ + y³ + z³ = k, Markoff-type surfaces, conic bundles such as product × Pell): the announcement is silent there, and they are the remaining core over Z in dimension 2.
2. Is there a decision procedure for (log) general type of an explicitly given subvariety, so that the classes in Results 1 and 3 become decidable promises? (Not needed for the algorithms.)
3. Rational points on K3 and Enriques surfaces and on cubic surfaces are untouched.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (files BombieriLangHeights.lean and UniformBombieriLang.lean). S. Lang; P. Vojta; E. Bombieri; D. Poulakis; E. Voskos; P. Alvanos; Yu. Bilu; F. Bogomolov; Yu. Matiyasevich; Z.-W. Sun.
