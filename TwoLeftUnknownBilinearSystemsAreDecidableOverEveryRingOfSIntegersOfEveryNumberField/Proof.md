# Two-left-unknown bilinear systems are decidable over every ring of S-integers of every number field: proofs

Status: written proof, not independently audited.

## 0. Packages used

- [U] TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch: BLIN_2(O_{K,S}) is decidable off the unit-orbit branch (UO), for every K and S.
- [TF] TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree: Lemmas 1.1–1.3 reduce (UO) to finitely many instances of the joint problem JFTA.
- [SDL] SimultaneousDiscreteLogarithmsModuloVaryingPrimesAreDecidableOverEveryNumberField: Theorem 4.1 decides JFTA (distinct version) for all data, under ERH.
- [FLU] FewLeftUnknownsOverEveryNumberField; [C2] TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo.
- (ERH): Alpöge et al. (Dec 2026, confirmed), statement 1.

BLIN_r(R) asks, for integer matrices A_1, …, A_r and an integer vector c, whether x_1A_1 + ⋯ + x_rA_r applied to y equals c for some x ∈ R^r and y ∈ R^n (Manin's bilinear problem with r left unknowns).

## 1. The theorem

**Theorem 1.1.** Assume (ERH). For every number field K and every finite set S of places containing the archimedean ones, BLIN_2(O_{K,S}) is decidable, uniformly in (K, S) and the instance.

*Proof.* By [U], an instance either is decided directly or reduces, by a computable finite case split, to instances of (UO) on cosets z_jΓ₀ with target classes t ∈ Cl(O_{K,S}). By [TF] Lemma 1.1 and Lemma 1.3, an instance of (UO) holds iff, for one of finitely many computable choices (the exceptional part, s ≤ |Cl| − 1, classes c_1, …, c_s summing to the reduced target, root indices), either the reduced target is 0 or the distinct version of JFTA holds. This equivalence is proved in [TF] §1 without the hypothesis (TF): the direction from JFTA to (UO) uses only that the γ-witnesses form a coset of a finite-index subgroup of Γ₀, and the converse uses only the shortening Lemma 1.2.

JFTA with these data is the problem SDL of [SDL] §0: Γ = Γ₀, H = the ring class field H_R, K′_i = K(θ_i), targets a_i = z_j^{-1}θ_i, classes c_i, and exceptional set 𝔈 of [TF] §0. [SDL] Theorem 4.1 decides it under (ERH), with no condition on torsion. So every branch is decidable. ∎

**Corollary 1.2.** For every ring of S-integers R of every number field, BLIN_1(R) and BLIN_2(R) are decidable. So the least undecidable number of left unknowns satisfies r*(R) ≥ 3 for every such R.

*Proof.* BLIN_1(R) ≤_m BLIN_2(R) by taking A_2 = 0, and BLIN_2(R) is Theorem 1.1. ∎

**Corollary 1.3 (the row of the atlas).** The atlas row "BLIN_2(O_{K,S})" changes from "decidable for |Cl| ≤ 2 and on torsion-free targets; open on the torsion-entangled multi-prime sub-branch" to "decidable for every K and S".

## 2. Remarks

**2.1 (fields versus rings).** Over the field K, BLIN_2(K) was already decidable ([FLU] Theorem 1.1). Over rings, the obstruction was the arithmetic of class groups and unit orbits. Theorem 1.1 answers [FLU] open question 3 ("Is BLIN_2(O_K) decidable for K ≠ ℚ?") for all rings of S-integers.

**2.2 (r = 3).** Over K, BLIN_3(K) is Turing equivalent to the genus-one point problem (repository package TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField). So r*(K) = 3 iff that problem is undecidable. Over rings we do not claim the analogous equivalence. The ring version of BLIN_3 contains integral points on genus-one curves, which are decidable by Baker's method, as well as rational-point problems on norm-type surfaces. No reduction in either direction is proved here.

**2.3 (what remains for BLIN_2).** Complexity. Over the field, BLIN_2(K) is NP-complete. Over rings, the branches off (UO) have polynomial witnesses (repository package TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch), but (UO) has no known witness bound, so NP membership of BLIN_2(O_{K,S}) is open. ERH enters only through Lenstra's theorem in the realisation step.

## References

[U], [TF], [SDL], [FLU], [C2] (repository packages). L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava, A. Burungale, arXiv 2612.08971. F. Manin (the bilinear problem). H. W. Lenstra Jr., Invent. Math. 42 (1977). J. Ax, S. Kochen; Yu. Ershov.
