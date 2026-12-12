# Two-left-unknown bilinear systems are decidable over every ring of S-integers of every number field

**Status: written proof, not independently audited.**

All results rest on (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971). This package uses statement 1 of Alpöge et al. (ERH, confirmed).

## Summary

BLIN_r(R) is Manin's bilinear problem with r left unknowns: decide whether (x_1A_1 + ⋯ + x_rA_r)y = c has a solution with x, y over R. Over every number field K, BLIN_2(K) was known to be decidable. Over rings of S-integers, the decision had been built up branch by branch:

1. everything off the unit-orbit branch, for every ring;
2. the unit-orbit branch for class number ≤ 2;
3. every class group on torsion-free targets.

One sub-branch was left: class group of order ≥ 3, at least two primes, and a target entangled with roots of unity.

**Theorem 1.1.** Assume ERH (Alpöge et al., statement 1, confirmed). For every number field K and every finite set S of places containing the archimedean ones, BLIN_2(O_{K,S}) is decidable, uniformly in (K, S) and the instance.

**Corollary 1.2.** BLIN_1 and BLIN_2 are decidable over every ring of S-integers with S finite, so the least undecidable number of left unknowns is at least 3 over every such ring.

The last sub-branch is the joint discrete-logarithm problem decided in SimultaneousDiscreteLogarithmsModuloVaryingPrimesAreDecidableOverEveryNumberField. That decision uses the Ax–Kochen–Ershov theorem on ℓ-adic Kummer coordinates, and it needs no torsion hypothesis.

## What changed versus earlier packages

- **TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersWhenTheUnitOrbitTargetsAreTorsionFree**: its PARTIAL status is removed, and its Corollary 5.3 (the undecided sub-branch) is now decided.
- **TwoLeftUnknownBilinearSystemsAreDecidableOverEveryRingOfSIntegersOfClassNumberAtMostTwo**: its open question ((UO) for |Cl| ≥ 3) is answered in full.
- **FewLeftUnknownsOverEveryNumberField**: open question 3 ("Is BLIN_2(O_K) decidable for K ≠ ℚ?") is answered yes, for every ring of S-integers.
- Atlas row BLIN_2(O_{K,S}): decidable for every K and S.

## Open questions

1. NP membership of BLIN_2(O_{K,S}). The unit-orbit branch has no known witness bound.
2. BLIN_3 over rings of S-integers: its relation to the genus-one layer over rings.
3. Decidability of the unit-orbit branch without ERH.

## Credits

F. Manin (the bilinear problem). Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971). H. W. Lenstra Jr.; Ax–Kochen; Ershov; Bashmakov, Ribet, Perucca–Sgobba–Tronto. Repository packages named above.
