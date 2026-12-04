# Manin's extension problem: complexity in dimension four, fibrewise lifting, and further results

**Status.** Written proofs, independently re-derived once, not peer reviewed. Two files are marked **written, audit pending**: their independent re-derivation is not complete. Items marked SKETCH or OPEN are not claimed as results.

Source: F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. 23 (2023), [arXiv:2007.10632](https://arxiv.org/abs/2007.10632).

Manin's Conjecture 7.2 and the sharp extension threshold are already in this repository, in [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md) and [TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md), and are not repeated. "Theorem 1" below refers to Conjecture 7.2 as proved there.

## Files

| File | Contents | Status |
|---|---|---|
| [FourDimensionalTrichotomy.md](FourDimensionalTrichotomy.md) | **Theorem C.** For a fixed simply connected finite Y and 4-dimensional pairs, extension is c.e.-complete, NP-complete or in P according as W = ⟨[π₂,π₂]⟩ ⊆ π₃ is infinite, finite nonzero, or zero. Explicit cochain formula for the first k-invariant with torsion (Pontryagin square), certificate argument for NP membership, Siggers-based hardness, and the family S² ∪_{mη} e⁴ (P for m ≤ 2, NP-complete for m ≥ 3). The theorem itself already appears in [ManinExtensionComplexity](../ManinExtensionComplexity/FirstUnstableTrichotomy.md) for all k; this is an independent second proof for k = 2. | Independently re-derived once |
| [RingCoefficientsAndOutputSize.md](RingCoefficientsAndOutputSize.md) | **Theorem Z.** The finite-image dichotomy over any finitely generated commutative ring holds with coefficients ±1 and constants in W. **Remark** on the literal reading of Manin's Remark 7.10(1) (coefficients and constants in Z): the naive dichotomy fails over F_p[x]; for p = 1 the problem is H10_Z(R). **Prop. EXP.** Manin's Theorem A output has at least 3^{n−2} orbits for X = #ⁿCP² and Y = S² ∪_{3η} e⁴. | Independently re-derived once; one subcase of the remark OPEN |
| [FibrewiseLifting.md](FibrewiseLifting.md) | Manin §1.4. **Props. F, F′:** lifting through the fat wedge T(S³,S³,S³) → S³ (Lie group base, fibre a rational H-space through dim X), or through a fibration with both base and fibre honest H-spaces, is undecidable at dimension 9. **E2:** whether γ ∈ H⁶(X) is a cup product a ∪ b of degree-3 classes is undecidable. **Lemma R** (relative Andrews–Arkowitz formula), **Theorems F, F′** (a fibrewise Theorem 8.1). **Prop. H:** rational fibrewise H-space ⇔ homogeneous-linear relative model. **Theorem D:** affine-linear relative model through degree d ⇒ decidable for cd ≤ d + 1, by an inductive orbit algorithm. Erratum to Manin's Lemmas 3.4 and 3.6(ii) (counterexample BU, r = 2). | Independently re-derived once; Theorem D modulo a standard lemma given as a sketch; hard side beyond (F1)–(F4) OPEN |
| [HistoryOfLemma72.md](HistoryOfLemma72.md) | Conjecture 7.2 was Lemma 7.2 in v1 of Manin's paper; v3 says it "had been proven incorrectly". The failing step is a line embedding needing a common rank-one corner (counterexamples for p = 1 and for multiplication on Z[i]); the proof of Theorem 1 has no such step. | History from the arXiv sources; analysis independently re-derived once |
| [NonSimplyConnectedTargets.md](NonSimplyConnectedTargets.md) | Dimension thresholds for targets with π₁ ≠ 1: E1 (known: equations in π₁), E2 (unipotent action, repaired proof), E3′ (first k-invariant), E4, E5 (a threshold below that of the universal cover), Theorem H (finite nilpotent Y is c.e.-complete at dim d₀ + 1), Theorem V2 and Corollary N3 (decidable side for d₀ ≤ 3). | **Written, audit pending** |
| [QuantitativeBilinear.md](QuantitativeBilinear.md) | ρ(B), the least number of unknown pairs for undecidability: for bilinear forms rank + 1 ≤ ρ(B) ≤ rank + ρ(Q-DIFF) − 1, with equality ρ = rank + 1 for large unimodular rank. Theorem R: no uniform bound on the number of rows. Images with min(m,n) ≤ 2 are recursive. An explicit map Z⁶ × Z⁵ → Z⁸ whose image encodes sums of three cubes, as a barrier. | **Written, audit pending**; p = 2 SKETCH/OPEN |

## Relation to earlier folders in this repository

- [ManinExtensionComplexity](../ManinExtensionComplexity/README.md) proves the first-unstable-dimension trichotomy for every k; Theorem C is the case k = 2 by another route.
- [ManinTop20/ManinOpenQuestions.md](../ManinTop20/ManinOpenQuestions.md) §1 proves the decidable/c.e.-complete dichotomy for finite nilpotent targets, §2 gives a finite description of [X,Y]_f in the critical dimension, and §6 proves decidability for rational fibrewise H-spaces with a section. The files here add dimension thresholds for non-simply-connected targets, the hard side of the fibrewise question, and the affine (no section) decidable case.
- [PortfolioTop30/ManinExtensions.md](../PortfolioTop30/ManinExtensions.md) §1 is the finite-image dichotomy over finitely generated rings with ring coefficients; Theorem Z removes the ring coefficients.
- [CupPolynomialLifting](../CupPolynomialLifting/CupPolynomialLifting.lean) treats a two-stage fibrewise family without a section.

Novelty was checked against the literature cited in each file and against these folders; a result here may still exist elsewhere.

## Arithmetic input

- P. Koymans and C. Pagano, Hilbert's tenth problem via additive combinatorics, [arXiv:2412.01768](https://arxiv.org/abs/2412.01768), J. Amer. Math. Soc. 40 (2027), 195–234.
- L. Alpöge, M. Bhargava, W. Ho and A. Shnidman, Invent. Math. 243 (2026), 1129–1139: the case of rings of integers, proved independently.
- Garreta–Miasnikov–Ovchinnikov ([arXiv:1805.02573](https://arxiv.org/abs/1805.02573), [arXiv:1805.04085](https://arxiv.org/abs/1805.04085)) and Catli–Myasnikov ([arXiv:2610.22719](https://arxiv.org/abs/2610.22719)) for the interpretation of rings in bilinear maps and nilpotent groups.

Props. F and F′, E2 and E5 need only MRDP, and the NP-hardness and P parts of Theorem C need no arithmetic input.

## Not included

- The structure of [X,Y]_f in the critical dimension (superseded by ManinTop20/ManinOpenQuestions.md §2).
- An earlier dimension-4 statement for J = ⟨x∘η⟩ instead of W, which left the case "J a nonzero 2-group" open; Theorem C closes it.
