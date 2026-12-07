# Manin's Conjecture 7.2: Lean formalization from named classical results

**Status:** Machine-checked in Lean 4.33 / Mathlib v4.33; informal review pending.

Manin's Conjecture 7.2 asks whether solvability of systems of integral bilinear equations is undecidable. This package gives a Lean proof of 7.2 for every nonzero integral bilinear form `B`. The proof uses seven named classical results, stated as explicit hypotheses, and one classical axiom, Siegel's four-squares theorem. Mordell–Weil over number fields is proved, not assumed.

## Main result (axiom output verified 2026-12-07)

```lean
theorem ManinKP.ZywinaRegion.manin72_zywina_classical
    (hAP : PrimeAP3NumberField) (hC : CasselsSelmerRatio) (hR : RayClassPrimes)
    (hQR : QuadraticReciprocityK) (hDy : DyadicSquareClassCount)
    (hW : WeakApproxSquareClasses) (hF : MultiquadraticFrobenius) :
    ∀ {m n p : ℕ} (B : (Fin m → ℤ) →ₗ[ℤ] (Fin n → ℤ) →ₗ[ℤ] (Fin p → ℤ)), B ≠ 0 →
      ¬ ComputablePred (ManinBilinear.rawSat B)
```

For every nonzero bilinear `B : ℤ^m × ℤ^n → ℤ^p`, solvability of `B` is not decidable. It is in `Lean/ZywinaRegionPhi.lean`.

`#print axioms ManinKP.ZywinaRegion.manin72_zywina_classical` gives `propext`, `Classical.choice`, `Quot.sound`, `siegelFourSquares`. There is no `sorry` anywhere in the package.

### The named hypotheses

Each is a `def … : Prop` taken as a hypothesis of the main theorem, not an axiom.

| Hypothesis | Classical source |
|---|---|
| `PrimeAP3NumberField` | Kai, arXiv 2306.16983, Prop 13.2; van der Corput 1939, Mitsui 1960 |
| `CasselsSelmerRatio` | Cassels 1965 |
| `RayClassPrimes` | Hecke / Chebotarev, combined with weak approximation |
| `QuadraticReciprocityK` | Hilbert reciprocity |
| `DyadicSquareClassCount` | the square-class index of `K_v` for `v ∣ 2` (Serre, *A Course in Arithmetic*; Neukirch II.5) |
| `WeakApproxSquareClasses` | weak approximation |
| `MultiquadraticFrobenius` | Chebotarev in multiquadratic extensions |

The one axiom is `siegelFourSquares` (Siegel 1921, Math. Z. 11), registered in `Lean/ClassicalAxioms_Manin72_20261206.lean`.

**Fidelity note.** These hypotheses were stated by the authors of this package. An independent check that each Lean statement matches its source is pending.

### The route

Zywina (arXiv 2505.16960), Theorem 1.2 → rank stability for quadratic extensions → Poonen's construction → 7.2.

### What is proved

- **Mordell–Weil over number fields**, from a port of Michael Stoll's `EllipticCurves` library (Apache-2.0), in `Lean/GlueStoll*.lean` and `Lean/GlueMordellWeil.lean`. The license headers are kept, and the license text is in `LICENSE-EllipticCurves`.
- **Poonen's rank-stability construction (Poonen 2002).** The set is Diophantine and contained in `K` (`Lean/PoonenSet.lean`). Coprime-fraction approximation goes through the formal group of the elliptic curve (`Lean/Approx*.lean`).
- **The totally real base case (Denef/Shlapentokh)**, ported from google-deepmind/formal-papers (PaperLib) at commit `642cfe6`, with Hasse–Minkowski replaced by Siegel's four-squares theorem (`Lean/TotallyReal*.lean`).
- **All of Zywina §2–§4:**
  - the 2-isogeny descent (φ, φ̂, the Kummer maps and their kernels);
  - the local images, Lemmas 2.1–2.3;
  - Lemmas 3.1–3.11, including the λ-balance 3.1(e),(f), the choice of `S₂` (3.2), the count 3.3, the exact form of 3.4 (`|S₃| = n + 1`), 3.7 and 3.8 from Hilbert reciprocity, and 3.11;
  - the Selmer counts `|Sel^φ_d| = 2` and the φ̂-side counts, giving (3.17);
  - the region construction of §3.2;
  - the dyadic Hensel lemma and local constancy of the Kummer image.

## Earlier results in this package

| Theorem | Conclusion | `#print axioms` |
|---|---|---|
| `ManinKP.manin72 (hKP : KoymansPaganoRankStability)` | 7.2 for every nonzero integral bilinear `B` | `propext`, `Classical.choice`, `Quot.sound`, `siegelFourSquares` |
| `ManinKP.manin72_kp25 (hKP : KoymansPaganoCorollary25)` | Same conclusion, from Koymans–Pagano Cor. 2.5 stated literally (arXiv 2412.01768) | Same as above |
| `ManinKP.manin72_of_real (hreal : TotallyRealIntegerSystems) (hKP : KoymansPaganoRankStability)` | Same conclusion, with the totally real base case as a hypothesis | `propext`, `Classical.choice`, `Quot.sound` only |
| `ManinKP.manin72_zywina (hAP : PrimeAP3NumberField) (h : ZywinaTwoDescentCounts)` | Same conclusion, with Zywina's (3.17) as a hypothesis | `propext`, `Classical.choice`, `Quot.sound`, `siegelFourSquares` |

`KoymansPaganoRankStability` is Zywina's Theorem 1.2. The main result above derives (3.17), and with it the rank stability this route needs, from the seven named hypotheses. `manin72` and `manin72_kp25` are in `Lean/GlueManin72.lean`, `manin72_of_real` in `Lean/GlueFinal.lean`, `manin72_zywina` in `Lean/ZywinaAssembly.lean`.

The bilinear-to-centre reduction is the earlier one; see the packages [ManinBilinearReduction](../ManinBilinearReduction) and [Manin72Formalization](../Manin72Formalization).

## Files

**Included** (each one compiled to an olean in the source tree):

- `Lean/ApproxAlgebra.lean`, `ApproxGlobal.lean`, `ApproxLocal.lean`, `ApproxPoonen.lean`, `ApproxValuation.lean`
- `Lean/GlueAssembly.lean`, `GlueFinal.lean`, `GlueKPLiteral.lean`, `GlueKPLiteralFinal.lean`, `GlueKPStatement.lean`, `GlueManin72.lean`, `GlueMordellWeil.lean`
- `Lean/GlueStollBasic.lean`, `GlueStollFractionalIdeal.lean`, `GlueStollMordellWeil.lean`, `GlueStollSIntegers.lean`, `GlueStollSelmerGroup.lean`, `GlueStollVariableChange.lean`, `GlueStollWeakMordellWeil.lean`
- `Lean/PoonenSet.lean`
- `Lean/TotallyRealAssemble.lean`, `TotallyRealDioph.lean`, `TotallyRealPell.lean`, `TotallyRealPositivity.lean`, `TotallyRealPredicate.lean`
- `Lean/ClassicalAxioms_Manin72_20261206.lean`
- Zywina route: `Lean/KPBlueprint.lean`, `KPSelmerDescent.lean`, `KPSelmerTwist.lean`, `KPTwistSelmerDescent.lean`, `KPTwistSelmerFinite.lean`, `KPTwistSelmerGroup.lean`, `KPTwistSelmerLocal.lean`, `TauHilbertLocal.lean`, `ZywinaAssembly.lean`, `ZywinaIsogenyDescent.lean`, `ZywinaKill.lean`, `ZywinaKillHilbert.lean`, `ZywinaLocalBridge.lean`, `ZywinaLocalImages.lean`, `ZywinaPhiHat.lean`, `ZywinaRegionsGood.lean`, `ZywinaRegionsLocal.lean`, `ZywinaSelmer.lean`, `ZywinaSelmerPhi.lean`
- Zywina route, completed 2026-12-07: `Lean/ZywinaRegionsDyadicHensel.lean`, `ZywinaRegionsDyadicConst.lean`, `ZywinaRegionsDyadicPhi.lean`, `ZywinaRegionsDyadicGlobal.lean`, `ZywinaCountCard.lean`, `ZywinaCountRay.lean`, `ZywinaFinalDescent.lean`, `ZywinaFinalPrime.lean`, `ZywinaFinalLocal.lean`, `ZywinaFinalAssembly.lean`, `ZywinaRegionLocal.lean`, `ZywinaRegionPhi.lean`, `ZywinaPhiHatIneq.lean`, `ZywinaBalanceLocal.lean`, `ZywinaBalance.lean`

Docstrings in the Zywina-route files refer to development steps 6–20 and blueprint parts A–F. Step 6 is `KPBlueprint`; step 7 is `KPSelmerDescent`, `KPSelmerTwist` and `ZywinaIsogenyDescent`; step 8 is the `KPTwistSelmer*` files and `ZywinaLocalImages`; step 9 is `ZywinaSelmer`; step 10 is `ZywinaPhiHat`; step 11 is `ZywinaAssembly`; step 12 is `TauHilbertLocal`; step 13 is `ZywinaRegionsGood` and `ZywinaRegionsLocal`; step 14 is the `ZywinaKill*` files; step 15 is the `ZywinaRegionsDyadic*` files; step 16 is the `ZywinaCount*` files; step 17 is the `ZywinaFinal*` files; step 18 is `ZywinaRegionLocal` and `ZywinaRegionPhi`; step 19 is `ZywinaPhiHatIneq`; step 20 is the `ZywinaBalance*` files.

**Library layout.** The modules live under `Mathproof.Manin72Full.*`. The classical-axiom registry is at the library path `Mathproof.LibraryBridges.Claude`, a legacy namespace name kept in import lines. Several files also import modules from the main library that are not copied here: `Mathproof.Manin72Arithmetic`, `Mathproof.ManinKPAnalytic`, `Mathproof.ManinKPAssemble`, `Mathproof.ManinKPDenef`, `Mathproof.ManinKPEllipticFixed` and `Mathproof.ManinKPTwistRank`. These carry the earlier reduction and the statement scaffolding.

## Open items

- **Fidelity of the seven named hypotheses** to their sources has not yet been independently checked.
- **The Siegel axiom (`siegelFourSquares`)** is a classical theorem, recorded as a cited axiom for now.

## Credits

- Peter Koymans and Carlo Pagano: rank stability and Hilbert's tenth problem over rings of integers (arXiv 2412.01768).
- David Zywina: rank stability for all quadratic extensions (arXiv 2505.16960).
- Wataru Kai: linear patterns of prime elements in number fields (arXiv 2306.16983).
- J. W. S. Cassels: the Selmer ratio for isogenous curves (1965).
- Erich Hecke: primes in ray classes.
- Bjorn Poonen: the rank-stability construction (2002).
- Alexandra Shlapentokh and Jan Denef: the totally real case.
- Michael Stoll: the `EllipticCurves` Lean library, giving Mordell–Weil (Apache-2.0).
- Carl Ludwig Siegel: sums of four squares in number fields (Math. Z. 11, 1921).
- Google DeepMind formal-papers (PaperLib): the Lean port of the Denef/Shlapentokh predicate.
