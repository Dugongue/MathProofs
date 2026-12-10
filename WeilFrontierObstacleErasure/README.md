# WeilFrontierObstacleErasure

**Summary.** The surviving Weil frontier for the Hodge conjecture consists of non-split Weil sixfolds and Weil eightfolds. This package checks the repository's named no-gos (Product, Hard Semiregularity, Fano-of-lines, Leray-Spread, Level-3 Isotrivial Ceresa, P³ correspondences, Satake, Signature, Pontryagin, Polarization-Twisting, plus the "Schottky" and "conservation law" walls) against every construction class that remains.

Five results are new. (1) A Box-Product Hodge-Locus No-Go: at a product point of a Weil family, no pure Künneth tensor class can carry a Weil component and still stay Hodge on the generic member. This covers product cycles and exterior products of sheaves or complexes, because the Weil space of a product contains no nonzero rational pure tensors. (2) A Künneth semiregularity equivalence: an Orlov image Φ(F₁⊠F₂) is semiregular if and only if the factors satisfy explicit conditions, in equivariant form as well. This reduces Markman's eightfold step to a statement (M4) about objects on abelian fourfolds. (3) On an abelian fourfold, injectivity of the semiregularity map is equivalent to surjectivity of HT² → Ext², which forces χ ≤ 30 − 2·ext¹. This corrects an overclaimed "conservation law" in the repository. (4) A boundary transfer theorem: every boundary stratum of the split-eightfold and non-split-sixfold families carries only Weil classes of lower-dimensional Weil varieties where the conjecture is known ("boundary blindness"). (5) A single-point principle: one semiregular object at any point is enough, so the "Schottky wall" is an artefact.

Combined with Schoen's compensation (credited here; the repository's "discriminant compensation" is his 1998 mechanism) and the bounded-degree closedness, the frontier reduces to (U) a uniform witness-degree bound on a dense known-algebraic set, or (S) one semiregular object; (S) for split eightfolds follows from (M4). No new case of the Hodge conjecture is proved unconditionally.

**Status:** written proof, not independently audited; the Hodge conjecture remains open.

## Results

| Statement | Status |
|---|---|
| Correction: "discriminant compensation" = Schoen 1998 Prop. 10 mechanism; general-n ladder (Thm 2) | PROVED (prior art credited) |
| Thm 1: Witt structure — split ⟺ Witt index n; non-split ⟹ hyp^{n−1} ⊥ anisotropic binary H₀ | PROVED |
| Thm 3: limit Weil classes = (Weil classes of the abelian part, a Weil 2(n−k)-fold of disc (−1)^k d) ⊗ Tate; boundary blindness for split eightfolds and non-split sixfolds | PROVED |
| Thm 4: bounded-witness loci T_B closed; HC_W at one very general point ⟺ everywhere; witness-growth dichotomy; Σ⁰₁ form | PROVED (Σ⁰₁ form modulo effectivity of de Rham cycle classes) |
| Thm 5: every frontier family contains Hecke-dense known-algebraic special loci (dim 5 in Sh(3,d), dim 10 in Sh(4,d)) | PROVED (given Markman, Schoen) |
| Cor 5.1–5.2: frontier ⟺ boundedness of δ on the known locus; Hecke transport cannot supply the bound | REDUCED |
| Lemma 6: off-middle closure (contains Product, Pontryagin-weight, C^{(3)} no-gos) | PROVED |
| Thm 7: Box-Product Hodge-Locus No-Go | PROVED (new) |
| Thm 8: single-point semiregularity principle; Schottky wall is an artefact | PROVED (given Buchweitz–Flenner / Markman twisted version) |
| Thm 9: Künneth semiregularity equivalence (incl. equivariant descent) | PROVED |
| Thm 10: fourfold criterion σ inj ⟺ κ: HT² → Ext² surj; χ_G ≤ 30 − 2·ext¹_G | PROVED |
| Non-equivariant window K = ℚ(i), D = 1 | CONDITIONAL on the repository's χ formula |
| (M4) ⟹ HC_W for all split Weil eightfolds and all Weil sixfolds over K | CONDITIONAL on the 8-fold twisted Buchweitz–Flenner step |
| HC_W for non-split sixfolds / eightfolds | OPEN |

## Obstacles

Erased: Polarization-Twisting (artefact; erased by compensation modulo split 2(n+1)-folds), Schottky wall (artefact), conservation law (overclaim; replaced by Thm 10), Fano-of-lines (reformulation).

Relativized: Product, Pontryagin weight, Leray-Spread, Level-3 isotrivial, Hard Semiregularity, P³ correspondences, Signature.

Genuine within its class: Satake weight-1, for weight-1 transfer methods only.

Reduced: Hecke "escape wall" (the uniformity question itself). Degenerations reduce to log-semiregularity.

## Open questions

1. Decide (M4) for genus-4 Jacobians with Markman's secant sheaves and translation groups (rank of a 28-column map HT² → Ext²(F,F)^G).
2. Verify the repository's χ formula and compute χ of equivariantly descended objects.
3. Semiregular tensor-rank-2 objects at (split sixfold) × (Weil surface) points.
4. Is the Spin(q_h)-coupled weight-2 structure of the Signature No-Go realizable at all?
5. Log-semiregular extension of Markman's sixfold object at the k = 1 boundary of the split eightfold family.

## Credits

C. Schoen (Compositio 65 (1988); 114 (1998)); E. Markman (arXiv 2502.03415, 2509.23079, 2509.23403); R.-O. Buchweitz and H. Flenner (Duke 2003); S. Bloch (1972); A. Căldăraru, S. Willerton (Mukai pairing); E. Macrì, P. Stellari; A. Weil (1977); B. van Geemen (1994); J. Kollár; V. Platonov, A. Rapinchuk; C. Simpson (2008); B. Moonen, Yu. Zarhin. Repository hodge/ programme reports cited by file name in Proof.md.
