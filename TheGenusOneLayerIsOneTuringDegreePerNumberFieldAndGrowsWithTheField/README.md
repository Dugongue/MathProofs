# The genus-one layer is one Turing degree per number field, and it grows with the field

**Status: written proof, not independently audited.** Unconditional apart from the confirmed statements of Alpöge et al. (effective Mordell for plane curves, used for the curve layer; HeightGap, used only for an explicit saturation bound that classical height bounds also give).

## Summary

Rounds 1–6 left several rows of the number-field atlas "≤_T the genus-one layer, open": three-left-unknown bilinear systems BLIN_3(K), rational points on curves, two-unknown equations, surfaces of general type, the least undecidable dimension d(K). This package pins them to a single degree and shows how that degree depends on K.

**Theorem A (one hub per field).** For every number field K, uniformly in K,

RANK(K) ≡_T MW(K) ≡_T GO(K) ≡_T GO^Z(K) ≡_T CUR(K) ≡_T D_2(K) ≡_T HTP_2(K) ≡_T BLIN_3(K) ≡_T GT_2(K),

a c.e. degree g_K. (Ranks, Mordell–Weil generators, points on genus-one curves with or without a finite exclusion, points on curves, two-unknown equations and systems, three-left-unknown bilinear systems, points on surfaces of general type.)

**Theorem B (monotonicity).** For number fields K ⊆ L, rank E(K) is computable from E and the single number rank E(L): take a finite-index subgroup of E(L), push it down by the trace, and compute the rank of the image. Hence RANK(K) ≤_1q RANK(L) and g_K ≤_T g_L. In particular g_ℚ ≤_T g_K for every K.

**Theorem C (one ceiling).** RANK_AV(K) ≡_1q RANK_AV(ℚ) for every K (Weil restriction one way, the trace the other), so g_ℚ ≤ g_K ≤ g_L ≤ RANK_AV(ℚ) for ℚ ⊆ K ⊆ L.

**Corollaries.**
- Decidability of the hub descends to subfields, and undecidability ascends to extensions. If GO(ℚ) is undecidable, then BLIN_3, D_2, HTP_2, GT_2 and GO are undecidable over every number field, and d(K) = 1 for every K.
- Open question 4 of FieldUniformTwoUnknownEquationsAndRankDegrees ("is D_2(K) ≤_T D_2(L) for K ⊂ L?") has a positive answer.
- On curves defined over K, ranks over a multiquadratic L/K are the sum of the ranks of the quadratic twists over K, so on base changes the reverse reduction holds for multiquadratic extensions.

Two effective lemmas carry the proofs. The rank of finitely many given points is computable, by certifying either a positive Gram determinant or an integer relation. p-saturation terminates without any height bound, because divisibility by p is decidable and the index is finite.

## What changed versus earlier packages

- **FewLeftUnknownsOverEveryNumberField** (atlas row M6, "BLIN_3(K) ≤_T genus one, OPEN"): now BLIN_3(K) ≡_T g_K exactly. The missing direction is RANK(K) ≤_T D_2(K) ≤_m HTP_2(K) ≤_m BLIN_3(K).
- **TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField** (row V13, d(K)): d(ℚ) = 1 implies d(K) = 1 for every K; d(L) ≥ 2 implies d(K) ≥ 2 for every subfield K.
- **RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField**: its degree is placed in the same hub and is now monotone in K.
- **FieldUniformTwoUnknownEquationsAndRankDegrees**: its open question 4 is answered, and its ceiling RANK_AV(ℚ) now holds field by field with one query in both directions.
- **GenusOneLayerTuringEquivalencesAndHypothesisLadder** (over ℚ): extended to every number field, and BLIN_3 and general-type surfaces are added.

## Open questions

1. Is g_L ≤_T g_K for L ⊇ K, that is, do ranks of Weil restrictions Res_{L/K} E reduce to elliptic ranks over K? Equivalently, is the hub independent of the field?
2. Is RANK_AV(ℚ) ≤_T g_ℚ?
3. Many-one versions: is GO(K) ≤_m GO(L)? Is GO(K) ≡_m {(E, k) : rank E(K) ≥ k}?
4. Is g_K = 0? This holds if Ш is finite. See the companion package on Ш for what undecidability would force.

## Credits

Alpöge et al. (Dec 2026, confirmed); Bhargava–Burungale (2612.08971) for the surrounding programme. A. Weil (restriction of scalars); J. H. Silverman, Yu. Zarhin and Yu. Manin (heights); D. Masser and S. David (height lower bounds); C. Hermite. Earlier repository packages named above.
