# Hilbert's tenth problem over every number field: consequences index

**Input theorem (★).** With the announced theorems of Alpöge et al. (Dec 2026) treated as confirmed, abc holds over every number field. By Bhargava–Burungale (arXiv 2612.08971, Corollary 1.4, via Lemma 5.1 and Theorem B), ℤ is Diophantine in every number field K, so H10(K) is undecidable, indeed Σ⁰₁-complete.

This index collects thirteen packages that propagate (★) through earlier work: the H10-over-fields laws, the Manin bilinear decidability programme (Conjecture 7.2), the decidability-frontier papers of D. Ganz (Hexagon), unknown counts, and the promotion of results that earlier assumed Alpöge et al.'s statements.

Status: written proofs, not independently audited.

**Correction (see [H10EveryNumberFieldConsequencesRoundThreeIndex](../H10EveryNumberFieldConsequencesRoundThreeIndex/)).** The 22-unknown count for ℚ uses the external 3k+8 selector, whose premises are not implied by the confirmed statements. Unconditionally, HTP_27(ℚ) is Σ⁰₁-complete; any count below derived from 22 (and the other quadratic-field counts built with the same selector) is conditional on those premises.

## Packages

| Area | Package | Headline |
|---|---|---|
| Fields | [NumberFieldResidueFieldsForceUndecidableHilbertTenth](../NumberFieldResidueFieldsForceUndecidableHilbertTenth/) | Every characteristic-0 field with a place whose residue field is a number field has Σ⁰₁-hard H10 (many-one). The proof uses Poonen 2009 Thm 1.3 and the valuative criterion, with no embedded-residue hypothesis. Consequences: every finitely generated field of characteristic 0 has Σ⁰₁-complete H10; so do F((t)), Puiseux series over F, and the function field of the conic x²+y²+1=0. |
| Fields | [UniformDiophantineIntegersAcrossNumberFields](../UniformDiophantineIntegersAcrossNumberFields/) | Definitions of ℤ can be taken parameter-free. No single formula works along a family of number fields cofinal in a large algebraic field. Deciding whether a formula defines ℤ in K is Π⁰₂-complete. |
| Fields | [AbelianImagesAndDiophantineIntegersOverEveryNumberField](../AbelianImagesAndDiophantineIntegersOverEveryNumberField/) | The one-map and finite-union arithmetic Bombieri–Lang forms are false over every K. The Hindry–Silverman union form remains open, and a step in the earlier deduction of its failure is shown impossible. |
| Rings | [HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField](../HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField/) | One integer polynomial per K defines ℤ in every subring of K, totally imaginary K included, so H10 is Σ⁰₁-hard over every subring. Counts: 102 unknowns for real quadratic fields and 115 for imaginary ones. |
| Manin 7.2 | [ManinConjectureHoldsOverEveryNumberField](../ManinConjectureHoldsOverEveryNumberField/) | The fixed-bilinear problem is Σ⁰₁-complete over every K for every B ≠ 0, already with integer data. The rational-target extension dichotomy follows, along with HB/PB(B_K) and LINE(K). |
| Manin 7.2 | [ManinConjectureHoldsOverEveryRingOfSIntegers](../ManinConjectureHoldsOverEveryRingOfSIntegers/) | Over every O_{K,S} (any S) one reduction, independent of S, gives Σ⁰₁-hardness. Over ℤ[1/S] the Manin problem is many-one equivalent to H10(ℤ[1/S]). |
| Manin 7.2 | [FewLeftUnknownsOverEveryNumberField](../FewLeftUnknownsOverEveryNumberField/) | BLIN_r(K) is decidable for r ≤ 2. HTP_{r−1}(K) ≤ BLIN_r(K) ≤ HTP_r(K), so the threshold is finite for every K. |
| Manin 7.2 | [TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField](../TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField/) | BLIN_2 is NP-complete and Thue equations are in NP. Points on curves are decidable uniformly in K apart from the genus-one layer. |
| Hexagon | [TrapFieldLawIsUnconditionalForEveryUniformization](../TrapFieldLawIsUnconditionalForEveryUniformization/) | Every number field is a trap field, and CM-power exponentials are 1-complete. Every downstairs row is decidable via Zilber–Pink (Alpöge et al.). |
| Hexagon | [PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy](../PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy/) | The n-block prenex fragment of Th(K) is exactly Σ⁰_n-complete, parameter-free. The incidence, rank-3 completion and smooth projective rows are 1-complete over every K. The point character μ_pt on K₀(Var_K) is uncomputable. |
| Hexagon | [UnitDilationLawOverEveryNumberField](../UnitDilationLawOverEveryNumberField/) | If G has a scalar dilation, equations over G(K) are Σ⁰₁-complete for every K. Outside ℚ, the O_K/K flip occurs only over imaginary quadratic K. |
| Hexagon | [MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField](../MazurTopologyConjectureFailsAtEveryPlaceOfEveryNumberField/) | Smooth projective counterexamples to Mazur's conjecture exist at every real and complex place, and to Cornelissen–Zahidi at every finite place, over every K. |
| Promotion | [ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain](../ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain/) | About 60 earlier packages promoted, each with its remaining hypotheses listed. HTP_27(ℚ) is Σ⁰₁-complete; HTP_22(ℚ) holds only with the external 3k+8 selector premises. |

## Uniform master theorem (Manin 7.2)
Over every O_{K,S} (any S, including O_K and K itself), the problem for a fixed integral B is decidable iff B = 0. Otherwise it is Σ⁰₁-hard by an S-independent reduction. Real versus complex places affect only unknown counts, not decidability.

## Still open
- Infinite algebraic fields: ℚ^ab, ℚ^sol, ℚ^tr, ℚ^(d), multiquadratic fields. No infinite algebraic field is yet known in which ℤ is Diophantine.
- One formula defining ℤ in all fields of a fixed degree d ≥ 2, and effective dependence on disc K.
- A single N with HTP_N(K) undecidable for every K. A count independent of [K:ℚ].
- The genus-one layer over every number field (BLIN_3(K)), and whether BLIN_2(O_K) is decidable for K ≠ ℚ.
- Plain H10 over 𝔽_p(t). The Hindry–Silverman union form of Bombieri–Lang. Equations over Bianchi groups, Sol lattices and anisotropic G(K).
- Hypotheses not discharged by the confirmed statements: Baker's explicit abc, finiteness of Ш and BSD, the coregularity conjecture, rank stability.

## Credits
Alpöge et al.; Bhargava–Burungale; Koymans–Pagano; Alpöge–Bhargava–Ho–Shnidman; Poonen; Denef; Shlapentokh; Mazur; Cornelissen–Zahidi; Koenigsmann; Pasten–Vidaux; Z.-W. Sun et al.; D. Ganz, Hexagon papers 2612.00484, 2612.00860, 2612.00734, 2612.00955.
