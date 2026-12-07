# Manin's Conjecture 7.2: Lean formalization, conditional on one named hypothesis (rank stability) and Siegel's four-squares theorem

**Status:** Machine-checked in Lean 4.33 / Mathlib v4.33; informal review pending.

Manin's Conjecture 7.2 asks whether solvability of systems of integral bilinear equations is undecidable. This package assembles a Lean proof of 7.2 for every nonzero integral bilinear form `B`. The proof uses one explicit named hypothesis, `KoymansPaganoRankStability`, and one classical axiom, Siegel's four-squares theorem. Mordell–Weil over number fields is proved, not assumed.

## Results (axiom outputs verified 2026-12-06)

| Theorem | Conclusion | `#print axioms` |
|---|---|---|
| `ManinKP.manin72 (hKP : KoymansPaganoRankStability)` | 7.2 for every nonzero integral bilinear `B` | `propext`, `Classical.choice`, `Quot.sound`, `siegelFourSquares` (classical: Siegel 1921, Math. Z. 11) |
| `ManinKP.manin72_kp25 (hKP : KoymansPaganoCorollary25)` | Same conclusion, from Koymans–Pagano Cor. 2.5 stated literally (arXiv 2412.01768) | Same as above |
| `ManinKP.manin72_of_real (hreal : TotallyRealIntegerSystems) (hKP : KoymansPaganoRankStability)` | Same conclusion, with the totally real base case as a hypothesis | `propext`, `Classical.choice`, `Quot.sound` only |

`manin72` and `manin72_kp25` are in `Lean/GlueManin72.lean`. `manin72_of_real` is in `Lean/GlueFinal.lean`.

## Ingredients

- **Mordell–Weil over number fields: proved.** It comes from a port of Michael Stoll's `EllipticCurves` library (Apache-2.0), in the `Lean/GlueStoll*.lean` files and `Lean/GlueMordellWeil.lean`. The license headers are kept, and the license text is in `LICENSE-EllipticCurves`.
- **Poonen's rank-stability construction (Poonen 2002).** The set is Diophantine and contained in `K` (`Lean/PoonenSet.lean`). Coprime-fraction approximation goes through the formal group of the elliptic curve (`Lean/Approx*.lean`).
- **Denef/Shlapentokh totally real base case.** It was ported from google-deepmind/formal-papers (PaperLib) at commit `642cfe6`, with Hasse–Minkowski replaced by Siegel's four-squares theorem (`Lean/TotallyReal*.lean`).
- **Bilinear-to-centre reduction.** This is the earlier reduction from bilinear systems to the number-ring statement. See the existing packages [ManinBilinearReduction](../ManinBilinearReduction) and [Manin72Formalization](../Manin72Formalization).
- **Classical axiom registry.** `Lean/ClassicalAxioms_Manin72_20261206.lean` has a single axiom, `siegelFourSquares`. The statement it asserts is a `def … : Prop` in `TotallyRealPositivity`.

## Files

**Included** (each one compiled to an olean in the source tree):

- `Lean/ApproxAlgebra.lean`, `ApproxGlobal.lean`, `ApproxLocal.lean`, `ApproxPoonen.lean`, `ApproxValuation.lean`
- `Lean/GlueAssembly.lean`, `GlueFinal.lean`, `GlueKPLiteral.lean`, `GlueKPLiteralFinal.lean`, `GlueKPStatement.lean`, `GlueManin72.lean`, `GlueMordellWeil.lean`
- `Lean/GlueStollBasic.lean`, `GlueStollFractionalIdeal.lean`, `GlueStollMordellWeil.lean`, `GlueStollSIntegers.lean`, `GlueStollSelmerGroup.lean`, `GlueStollVariableChange.lean`, `GlueStollWeakMordellWeil.lean`
- `Lean/PoonenSet.lean`
- `Lean/TotallyRealAssemble.lean`, `TotallyRealDioph.lean`, `TotallyRealPell.lean`, `TotallyRealPositivity.lean`, `TotallyRealPredicate.lean`
- `Lean/ClassicalAxioms_Manin72_20261206.lean`

**In progress, not included:** `KPBlueprint`, `KPSelmerDescent`, `KPSelmerTwist`, `KPTwistSelmerDescent`, `KPTwistSelmerFinite`, `KPTwistSelmerGroup`, `KPTwistSelmerLocal`. These files belong to the blueprint of Zywina's route described below.

**Library layout.** The modules live under `Mathproof.Manin72Full.*`. The classical-axiom registry is at the library path `Mathproof.LibraryBridges.Claude`, a legacy namespace name kept in import lines. Several files also import modules from the main library that are not copied here: `Mathproof.Manin72Arithmetic`, `Mathproof.ManinKPAnalytic`, `Mathproof.ManinKPAssemble`, `Mathproof.ManinKPDenef` and `Mathproof.ManinKPEllipticFixed`. These carry the earlier reduction and the statement scaffolding.

## Open items

- **`KoymansPaganoRankStability` is an explicit hypothesis.** It states rank stability for every quadratic extension, which is Zywina 2025 (arXiv 2505.16960, v1 preprint), Thm 1.2. It is never an axiom. A formal blueprint of Zywina's route is in progress (the files listed as not included above).
- **The Siegel axiom (`siegelFourSquares`) is being worked on.** It is a classical theorem, recorded as a cited axiom for now.

## Credits

- Peter Koymans and Carlo Pagano: rank stability and Hilbert's tenth problem over rings of integers (arXiv 2412.01768).
- David Zywina: rank stability for all quadratic extensions (arXiv 2505.16960).
- Bjorn Poonen: the rank-stability construction (2002).
- Alexandra Shlapentokh and Jan Denef: the totally real case.
- Michael Stoll: the `EllipticCurves` Lean library, giving Mordell–Weil (Apache-2.0).
- Carl Ludwig Siegel: sums of four squares in number fields (Math. Z. 11, 1921).
- Google DeepMind formal-papers (PaperLib): the Lean port of the Denef/Shlapentokh predicate.
