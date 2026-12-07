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
- Zywina route (added 2026-12-07): `Lean/KPBlueprint.lean`, `KPSelmerDescent.lean`, `KPSelmerTwist.lean`, `KPTwistSelmerDescent.lean`, `KPTwistSelmerFinite.lean`, `KPTwistSelmerGroup.lean`, `KPTwistSelmerLocal.lean`, `TauHilbertLocal.lean`, `ZywinaAssembly.lean`, `ZywinaIsogenyDescent.lean`, `ZywinaKill.lean`, `ZywinaKillHilbert.lean`, `ZywinaLocalBridge.lean`, `ZywinaLocalImages.lean`, `ZywinaPhiHat.lean`, `ZywinaRegionsGood.lean`, `ZywinaRegionsLocal.lean`, `ZywinaSelmer.lean`, `ZywinaSelmerPhi.lean`

Docstrings in the Zywina-route files refer to development steps 6–14 and blueprint parts A–F. Step 6 is `KPBlueprint`; step 7 is `KPSelmerDescent`, `KPSelmerTwist` and `ZywinaIsogenyDescent`; step 8 is the `KPTwistSelmer*` files and `ZywinaLocalImages`; step 9 is `ZywinaSelmer`; step 10 is `ZywinaPhiHat`; step 11 is `ZywinaAssembly`; step 12 is `TauHilbertLocal`; step 13 is the `ZywinaRegions*` files; step 14 is the `ZywinaKill*` files.

**Library layout.** The modules live under `Mathproof.Manin72Full.*`. The classical-axiom registry is at the library path `Mathproof.LibraryBridges.Claude`, a legacy namespace name kept in import lines. Several files also import modules from the main library that are not copied here: `Mathproof.Manin72Arithmetic`, `Mathproof.ManinKPAnalytic`, `Mathproof.ManinKPAssemble`, `Mathproof.ManinKPDenef`, `Mathproof.ManinKPEllipticFixed` and `Mathproof.ManinKPTwistRank`. These carry the earlier reduction and the statement scaffolding.

## Zywina route (progress, 2026-12-07)

**Status:** partial. The main theorem below is machine-checked; the final derivation of Zywina's 2-descent counts (3.17) is still open, so (3.17) remains a named hypothesis.

- **Main theorem.** `ManinKP.manin72_zywina (hAP : PrimeAP3NumberField) (h : ZywinaTwoDescentCounts)` gives 7.2. Its `#print axioms` output is `propext`, `Classical.choice`, `Quot.sound`, `siegelFourSquares`. The rank-stability hypothesis is thereby replaced by Kai's prime three-term-progression theorem (arXiv 2306.16983, Prop 13.2) plus Zywina's 2-descent counts (3.17). It is in `Lean/ZywinaAssembly.lean`.
- **Proved toward (3.17), standard axioms only:**
  - 2-isogeny descent (φ, φ̂, the Kummer map and its kernel). The rank formula needs E(K)[2] = ℤ/2.
  - Lemma 3.10: |Sel^φ| = 2.
  - Lemma 3.9: |Sel^φ̂| = 4 and 2, from Cassels' Selmer ratio (named hypothesis `CasselsSelmerRatio`).
  - The exact form of Lemma 3.4 (|S₃| = n+1), and Lemma 3.7 from Hilbert reciprocity (named hypothesis `QuadraticReciprocityK`).
  - Lemmas 2.1(iii), 2.2(i)(ii) and 3.6.
  - Local image sizes: |K_p^×/□| = 4 at odd p, and size 2 at good primes by a character-sum argument.
  - Hensel and Hilbert-symbol facts at odd places.
- **Named classical hypotheses so far:** `PrimeAP3NumberField`, `CasselsSelmerRatio`, `MultiquadraticFrobenius` / `RayClassSplitPrime` (Chebotarev), `WeakApproxSquareClasses`, `QuadraticReciprocityK`, `DyadicSquareClassCount`. They are hypotheses, not axioms.
- **Open:** Lemmas 3.1 and 3.2, the proof of 3.3(i), and the final derivation of (3.17).
- **Correction:** the hypothesis `KoymansPaganoRankStability` is Zywina's Theorem 1.2, not Theorem 1.1.

## Open items

- **`KoymansPaganoRankStability` is an explicit hypothesis.** It states rank stability for every quadratic extension, which is Zywina 2025 (arXiv 2505.16960, v1 preprint), Thm 1.2. It is never an axiom. The Zywina route above replaces it with `PrimeAP3NumberField` and `ZywinaTwoDescentCounts`. The open part is (3.17).
- **The Siegel axiom (`siegelFourSquares`) is being worked on.** It is a classical theorem, recorded as a cited axiom for now.

## Credits

- Peter Koymans and Carlo Pagano: rank stability and Hilbert's tenth problem over rings of integers (arXiv 2412.01768).
- David Zywina: rank stability for all quadratic extensions (arXiv 2505.16960).
- Wataru Kai: linear patterns of prime elements in number fields (arXiv 2306.16983).
- Bjorn Poonen: the rank-stability construction (2002).
- Alexandra Shlapentokh and Jan Denef: the totally real case.
- Michael Stoll: the `EllipticCurves` Lean library, giving Mordell–Weil (Apache-2.0).
- Carl Ludwig Siegel: sums of four squares in number fields (Math. Z. 11, 1921).
- Google DeepMind formal-papers (PaperLib): the Lean port of the Denef/Shlapentokh predicate.
