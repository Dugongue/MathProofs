# Crossover theorems with new arXiv preprints (December 2026)

Four notes that combine results already in this repository with preprints posted to arXiv in the week of 18 December 2026. **Status: informal, for review.** Every numbered item in the notes is labelled PROVED, PARTIAL, CONDITIONAL or OPEN. None has been independently audited. C++ was used only for sanity checks, and those are listed separately.

| Note | Main result | Inputs |
| :--- | :--- | :--- |
| [QuadraticBarrierForDiophantineComplements](QuadraticBarrierForDiophantineComplements.md) | Over a number field, or a global function field of odd characteristic, K \ O_{K,S} (in particular Q \ Z) has no Diophantine representation of degree ≤ 2 in the unknowns, with any number of unknowns. Degree 4 suffices, so the threshold is 3 or 4. This settles the degree ≤ 2 case of Sun's Conjecture 1.9. Rational quadratic systems in three unknowns are Turing-equivalent to rational points on intersections of two quadrics in P³. | Z.-W. Sun, arXiv 2612.28072; A. Levin, arXiv 2612.27652; QuadraticSystemsInThreeUnknownsAreDecidable |
| [SignedTilingsAndTheCovenMeyerowitzCondition](SignedTilingsAndTheCovenMeyerowitzCondition.md) | Periodic signed tiling by any number of tiles is decidable in every Z^d. In Z, a set has a bounded signed complement exactly when it satisfies Coven–Meyerowitz (T1), so (T2) is exactly the positivity obstruction. Signed-tile densities are positive rationals; for m = 6 the density is 47/847. Sign, not the number of tiles, separates this decidability from Yang–Shen's two-tile undecidability. | C. Yang, J. Shen, arXiv 2612.28486; arXiv 2612.27859; arXiv 2612.28014; IntegerTilingDecidability (FrontierOpenQuestionsI) |
| [BlockPermanentsAtLowRank](BlockPermanentsAtLowRank.md) | Marcus's block-permanent inequality holds strictly whenever the number of blocks is large compared with the rank; for 2×2 blocks, when m ≥ (e³/2)(r−1)². Border rank of table projections of the full-length Nisan–Wigderson polynomial is #P-complete to compute. Asiryan's common-weights theorem fails under quaternionic symmetry. | A. Prabha, Y. Pattekar, arXiv 2612.27459; V. Asiryan, arXiv 2612.28466; A. Dolotov, D. Gorev, arXiv 2612.29353; GeometryForecasts |
| [OneRelatorGroupsWithUndecidableRationalMembership](OneRelatorGroupsWithUndecidableRationalMembership.md) | In the one-relator groups ⟨a,t \| Π_m(a,a^t) = Π_m(a^t,a)⟩ the word, conjugacy and subgroup membership problems are decidable, while double-coset, rational-subset and submonoid membership are undecidable. An Artin group that embeds in a one-relator group has a forest as its defining graph. | O. Kharlampovich, A. Myasnikov, arXiv 2612.27606; Kazachkov, arXiv 2611.37215 (conditional input); ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups |

`signed_tiling_check.cpp` contains the enumeration checks for the tiling note.

**Errors in the new preprints.** None found. The quaternionic example limits the scope of Asiryan's Theorem 2 but does not contradict his main determinant result.

**Open questions.** Each note ends with precisely stated open questions. They include the degree-3 case of Sun's conjecture, whether the Yang–Shen aperiodic pair admits a periodic signed tiling, Marcus's inequality for 2×2 blocks at rank 2 with m = 5 and 6, and the general question of whether subgroup membership is decidable in every one-relator group.

**Credits.** The source preprints belong to their authors, as cited in each note.
