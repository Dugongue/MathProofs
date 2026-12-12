# Rational points on surfaces of general type are Turing equivalent to the genus-one layer over every number field

**Status: written proof, not independently audited.**

## Summary

Let GO(K) be the genus-one layer: does a genus-one curve over K have a K-point? We show that for every number field K,

  GO(K) ≤_m {smooth projective surfaces with ample K_S} ≤_m {surfaces of general type} ≤_T GO(K).

- **≤_T GO.** Combine the confirmed effective Bombieri–Lang statement of Alpöge et al. (Dec 2026, confirmed), via RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, with three facts about curves. Curves of genus ≥ 2 have computable points. Genus-zero curves are decided by Hasse–Minkowski. Singular and geometrically reducible curves are finite computations. Only genus-one curves remain.
- **GO ≤_m.** For a genus-one C, take the double cover S_C of C × ℙ¹ branched along a generic smooth curve in |2(D ⊠ m)| whose equation restricts to t²u₁^{2m} at infinity. It is smooth, and K_S = π*(O(D) ⊠ O(m−2)) is ample. Its projection to C has a K-rational section w = t at infinity, so S_C(K) ≠ ∅ iff C(K) ≠ ∅.

**Corollaries.**

- K-points and the Hasse principle on smooth surfaces in ℙ³ of degree ≥ 5 (and smooth complete-intersection surfaces of general type) are Turing reducible to GO(K).
- General-type surfaces are decidable iff GO(K) is. This holds in particular if every Ш(E/K) is finite, which is not confirmed and not assumed.
- On the dimension frontier: d_gt(K) = 2 iff d_min(K) = 1 iff GO(K) is undecidable.

## What changed versus earlier packages

- **RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField**: its dimension-2 case is made exact. The reduction to lower dimension lands exactly in the genus-one layer, and the converse reduction is new.
- **FewLeftUnknownsOverEveryNumberField** (BLIN_3 ≤_T genus one) and **TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField** (d(K) = 1 iff the genus-one layer is undecidable): GO(K) now also controls surfaces of general type, so the same open problem governs these three rows of the atlas.
- **GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField**: complementary. Genus-one information is again the only missing input.

## Open questions

1. Is GO(K) decidable? Finiteness of Ш would suffice, and it is not among the confirmed statements.
2. Does GO(K) many-one reduce to smooth quintic surfaces in ℙ³?
3. K3 surfaces and smooth quartics in ℙ³: no analogue is known, since they are not of general type.

## Credits

Alpöge et al. (Dec 2026, confirmed), effective Bombieri–Lang and effective Mordell; Bhargava–Burungale (2612.08971) for the surrounding programme. Hasse–Minkowski; Bertini; double covers (Barth–Hulek–Peters–Van de Ven). Repository packages named above.
