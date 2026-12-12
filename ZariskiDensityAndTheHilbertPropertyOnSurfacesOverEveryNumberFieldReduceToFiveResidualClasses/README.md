# Zariski density and the Hilbert property on surfaces over every number field reduce to five residual classes

**Status: written proof, not independently audited. This is a reduction and barrier result. No surface is proved density-hard, and no residual class is decided.**

## Summary

Whether "X(K) is Zariski dense" (DENSE) or "X(K) is not thin" (HIL) is undecidable is open in every dimension. All known hardness constructions live in dimension ≥ n_K + 2, and they produce varieties on which density holds trivially. This package maps the surface case completely, using the Enriques–Kodaira classification together with three confirmed statements of Alpöge et al.:
- Bombieri–Lang (statement 25);
- effective Mordell for plane curves (statements 14/15);
- uniform torsion (statement 32).

Every class of surfaces is decided, or reduced to a Σ⁰₁ point-existence question on rational surfaces, or reduced to Mordell–Weil and Ш data. The exception is five residual classes. So any density-hard family of surfaces must either refute a standard conjecture or consist of residual surfaces.

## Main theorem

Let X be a nice surface over a number field K.

**Theorem 1 (reduction).** DENSE on nice surfaces over K satisfies

DENSE_surf ≤_T PT_rat ⊕ MWT ⊕ DENSE|_ℛ,

uniformly in K. Here:
- **PT_rat** is the Σ⁰₁ question "X(K) ⊄ F" for a computable finite F ⊆ X(K), on del Pezzo surfaces of degree 2, 3, 4 and on conic bundles over ℙ¹ with at most 7 degenerate fibres. It is decidable under Colliot-Thélène's conjecture, and for degree ≥ 5 unconditionally.
- **MWT** gives Mordell–Weil generators of elliptic curves and abelian surfaces, and decides K-points on genus-one curves and on torsors under abelian surfaces. It is computable if the relevant Ш are finite.
- **ℛ** consists of the five residual classes:
  - (R1) K-minimal del Pezzo surfaces of degree 1;
  - (R2) K-minimal conic bundles over ℙ¹ with ≥ 8 degenerate geometric fibres;
  - (E°) conic bundles over a genus-one curve with at least one degenerate fibre;
  - (K3) K3 surfaces;
  - (K1) properly elliptic surfaces whose Iitaka base has genus ≤ 1.

**Theorem 2 (decided classes).**
- DENSE and HIL are **false** on:
  - surfaces of general type (Bombieri–Lang);
  - surfaces dominating a curve of genus ≥ 2;
  - and, for HIL only, every surface with a nontrivial geometrically connected finite étale cover. This covers abelian and bielliptic surfaces, Enriques surfaces, surfaces ruled over a genus-one curve, and properly elliptic surfaces over a genus-one base.
- On del Pezzo surfaces of degree ≥ 3 and on conic bundles over ℙ¹ with ≤ 7 degenerate fibres, DENSE ⇔ HIL ⇔ X(K) ≠ ∅.
- On K-minimal del Pezzo surfaces of degree 2, DENSE ⇔ HIL ⇔ X(K) ⊄ Δ(K). Here Δ(K) is the finite, computable set of K-points on the exceptional curves and on the ramification quartic; the quartic part is computed with the confirmed effective Mordell for plane curves.
- On smooth conic bundles over a genus-one curve C, DENSE ⇔ rank Jac(C)(K) > 0 and some fibre over C(K) is soluble. This is decidable from MWT.
- On torsors under abelian surfaces and on bielliptic surfaces, DENSE is decidable from MWT.
- On Enriques surfaces, DENSE reduces to DENSE on finitely many K3 twists of the canonical double cover.

**Corollary 3.** Under Colliot-Thélène's conjecture and finiteness of Ш, DENSE on surfaces is Turing-equivalent to DENSE on ℛ. Unconditionally, a family of surfaces on which DENSE is Σ⁰₁-hard (or Π⁰₂-hard) must contain one of the following:
- infinitely many rational surfaces of types PT_rat on which point existence is hard, which would refute Colliot-Thélène's conjecture;
- curves or abelian surfaces whose Mordell–Weil or torsor problems are hard, which would refute finiteness of Ш;
- infinitely many residual surfaces from ℛ.

The same holds for HIL, with residual list R1, R2, K3 and the simply connected part of (K1).

**Remark.** ℛ is essentially the list of surface types where a counterexample to Mazur's conjecture must live, namely (R), (E°), K3 and (K1), from DiophantineWitnessVarietiesForTheIntegersAreNotUnirationalAndSurfaceCounterexamplesToMazurAreConfined and BombieriLangUnionFormHoldsForEverySurfaceExceptK3AndEnriquesSurfacesWithoutGenusOnePencils. The geometry that could carry density-hardness on surfaces is the same geometry that could carry a Mazur counterexample.

## What changed

- **WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses:** that package settles curves, abelian varieties and varieties above general type. This package extends the map to every surface class.
- **DensityHardnessViaFibrationsReducesToSolubleFibreSetsAndIsBlockedOverRationalBasesWithRationallyConnectedFibres:** that package says hard instances must be special non-rationally-connected surfaces of dimension ≥ 2, or K3 and elliptic surfaces. Here the rationally connected surfaces are split precisely: degree ≥ 2 del Pezzo surfaces and conic bundles with ≤ 7 degenerate fibres reduce to point existence; del Pezzo surfaces of degree 1 and conic bundles with ≥ 8 degenerate fibres are the residual rational cases.
- The atlas row on density, WA and HIL (V9): add "surfaces: ≤_T PT_rat ⊕ MWT ⊕ residual(R1, R2, E°, K3, K1)".

## Open questions

1. DENSE, or even infinitude of X(K), on del Pezzo surfaces of degree 1: is it decidable? Is it always true?
2. DENSE on conic bundles over ℙ¹ with many degenerate fibres, given a point. This is known under Schinzel's hypothesis.
3. DENSE on K3 surfaces without an elliptic fibration over K, and on elliptic surfaces with generic rank 0.
4. Threefolds: the analogous map needs Bombieri–Lang (confirmed), the MRC fibration, and Fano/Calabi–Yau threefolds, where nothing like the del Pezzo unirationality results is available.

## Credits

L. Alpöge et al. (Dec 2026, confirmed; statements 14/15, 25, 32); M. Bhargava, A. Burungale (arXiv 2612.08971); G. Faltings; P. Corvaja, U. Zannier; Yu. I. Manin; V. A. Iskovskikh; J. Kollár; M. Mella; C. Salgado, D. Testa, A. Várilly-Alvarado; B. Segre; J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer; C. Chevalley, A. Weil; J.-P. Serre.

Files: [Proof.md](Proof.md).
