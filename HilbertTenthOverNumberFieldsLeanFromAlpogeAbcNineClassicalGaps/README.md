# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc plus named classical inputs

**Status: partial formalization, not fully formalized.** This supersedes HilbertTenthOverNumberFieldsLeanFromAlpogeAbcWithFiveGaps. Three of the earlier five gaps are now proved outright. The other two are reduced to named inputs that are either published theorems or specific steps of the source papers. The main theorem compiles in Lean 4 v4.36 against Mathlib, TauCeti and PaperLib, with no `sorry` and no new axioms. Written proof, not independently audited.

## Main theorem

```lean
theorem H10NumberFields.R2Final.undecidable
    (gS : R2D.Gap_Sec3Setup) (gK : R2D.Gap_KMM20)
    (gBB : L4.Gap_BB26Th_ThmA) (gA3 : L4.Gap_LemmaA3_normPolynomial)
    (gp : R2D.Gap_Lemma310_proof) (gR : R2D.Gap_Rumely) (gSi : R2D.Gap_Siegel4)
    (gD : R2C.Gap_Prop42_Denef) (gF : R2C.Gap_Prop42_FormalGroupCore)
    (hA : AbcInequalityFields.Statement) (K : Type) [Field K] [NumberField K] :
    ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

`AbcInequalityFields.Statement` is copied verbatim from Alpöge's announced Lean statement file, with only the `sorry` theorem dropped.

## Proved with no gaps

| Step | Lean |
|---|---|
| Lemma 5.1 of arXiv 2612.08971: abc over K gives the height hypothesis (1.1) with κ = 1/(4[K:ℚ]), via the explicit Belyi map f(T) = (T−1)(T−4)²/(2(T−2)³) | `L2.heightHypothesis_of_abc` |
| Multiplication by a fixed integer is Diophantine on point coordinates | `R2A.gap_multipleCoordsDioph_proved` |
| h(∑ bᵢβᵢ) ≤ ∑ h(bᵢ) + O(1) for a fixed basis of M/K | `R2A.gap_heightBasis_proved` |
| ĥ(uP₀+vQ₀) = N(u+vω)·ĥ(P₀) with ĥ(P₀) > 0, via the CM automorphism of y² = x³ + a², TauCeti's canonical height and Northcott | `R2B.gap_neronTateLower_proved` (also `R2A.gap_neronTateLower_proved`) |
| Proposition 4.1, for any rank-one handoff | `R2A.prop41_proved` |
| Lemma 3.9 and the witness half of Proposition 3.13 | `R2D.witness` |
| The exponential and DPRM step inside Proposition 4.2 | `R2C.gap_prop42_expDioph_proved` |
| The predicate excludes negative odd valuations, over any number field | `R2D.squareDenom_noNegOdd` |
| ℤ Diophantine in K ⇒ H10(K) undecidable (DPRM, via a port of Freer's formalization) | `L4.dprmTransfer` |

## Named inputs still taken as hypotheses

| Hypothesis | Content | Source |
|---|---|---|
| `Gap_Sec3Setup` | Lemma 3.3, Lemma 3.6, the Chebotarev half of Lemma 3.8, Definition 3.11, and the first two assertions of Proposition 3.13 | arXiv 2612.08971 §3 (still composite) |
| `Gap_KMM20` | prime constellations in number fields | Kai–Matsuda–Matsumoto et al. 2020, Thm 1.4 (published; density normalisation still to check) |
| `Gap_BB26Th_ThmA` | a Diophantine predicate over every number field that contains ℤ and has no negative odd valuations | located: Definition 3.1 of arXiv 2611.16130 **v1**, read over any number field as in arXiv 2611.24748, Thm 3.1. Containing ℤ is v1's Prop 3.14 over ℚ (the same ℚ-witnesses work in K); the exclusion half is proved here |
| `Gap_LemmaA3_normPolynomial` | the predicate applied to norm-polynomial coefficients | arXiv 2612.08971, Lemma A.3 |
| `Gap_Lemma310_proof` | Lemma 3.10 from Lemma A.3 and Rumely | arXiv 2612.08971 §A.2 |
| `Gap_Rumely` | valuation rings of number fields are Diophantine (also used in §4.2) | Rumely 1980, §3 |
| `Gap_Siegel4` | Siegel's four squares theorem over number fields | Siegel 1921 |
| `Gap_Prop42_Denef` | ℤ is Diophantine in ℤ[ζ₃] | Denef 1975 |
| `Gap_Prop42_FormalGroupCore` | formal-group bounds for E_a at a good place | Silverman, AEC IV.2.3, VII.2.2, VII.3.1 |

None of these is one of Alpöge's 41 announced statements. Most are published classical theorems. Two are steps of the source papers: the §3 setup of 2612.08971, and Prop 3.14 of 2611.16130 v1 inside `Gap_BB26Th_ThmA`.

## Fidelity notes on arXiv 2612.08971

- Proposition 3.1(2) is stated as h(b) ≪ |δ|, but its proof gives |δ|^{1/2}, and §4.2 needs the square root. This requires κ ≤ 1/(4d), which Lemma 5.1 supplies.
- No step uses a real place or total positivity. Lemma 5.1 replaces the §2 Shimura-curve argument.

## Files

`Lean/`: 29 modules, 5,922 lines. The entry points are `R2Final.lean` (main theorem) and `Interfaces.lean` (statements). Gap hypotheses are `def … : Prop`, never axioms. Non-vacuity checks are in `L3Sanity.lean`, `Main.lean` and `R2DProp313.lean`.

## Credits

M. Bhargava, A. Burungale (arXiv 2612.08971, arXiv 2611.16130); A. Burungale (arXiv 2611.16130 v1); the authors of arXiv 2611.24748; L. Alpöge (announced statement AbcInequalityFields); N. Elkies, A. Granville, H. Pasten, X. Vidaux; J. Denef; R. Rumely; C. L. Siegel; Kai, Matsuda, Matsumoto et al.; J. Silverman; D. Freer (DPRM formalization); the Mathlib, TauCeti and PaperLib contributors, including the canonical-height and Néron–Tate pairing developments.
