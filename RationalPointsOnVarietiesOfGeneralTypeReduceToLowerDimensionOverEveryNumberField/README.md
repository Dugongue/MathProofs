# Rational points on varieties of general type reduce to lower dimension over every number field

**Status: written proof, not independently audited.**

## Summary

Among the confirmed Alpöge statements (Alpöge et al., Dec 2026, confirmed) is an effective Bombieri–Lang theorem. For X of general type with explicit size g, every K-point satisfies one of three conditions: it lies on a hyperplane; it lies on a hypersurface H(t) = 0 from an explicit finite list; or its height is at most Ack(19, g + [K:ℚ] + 6)·(1 + log|disc K|). We use it as a decision tool.

**Theorem 1.1.** For X/K projective of general type, one can compute a finite set Φ and proper closed subsets Z_1, …, Z_s ⊊ X with X(K) = Φ ∪ ⋃ Z_j(K).

**Corollary 1.2.** The K-point problem for n-dimensional varieties of general type is Turing reducible to the K-point problem in dimension ≤ n − 1. The reduction is uniform in K.

**Corollary 1.4.** Let d_min(K) be the least undecidable dimension for K-points, and d_gt(K) the least undecidable dimension for varieties of general type. Then d_gt(K) ≥ d_min(K) + 1. Hard families of general type therefore live strictly above the frontier. Known bounds: 1 ≤ d_min(K) ≤ n_K + 2, with d_min(K) = 1 iff the genus-one layer is undecidable.

**Theorem 2.2.** If X is hereditarily of general type (every positive-dimensional geometric subvariety is of general type), then X(K) is finite and computable, uniformly from equations.

**Corollary 3.1.** For smooth hypersurfaces or complete intersections X ⊆ ℙ^N with Σd_i ≥ N + 2, K-points reduce to the explicit lower-dimensional subvarieties Z_j. So Poonen's question (iii) can have a hardness answer in degree ≥ N + 2 only if dimension N − 2 is already hard. The open cases in dimension N − 1 are Fano and Calabi–Yau hypersurfaces.

## What changed versus earlier packages

- **SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount** and **BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount**: their hard d-folds cannot be replaced by general-type d-folds unless dimension d − 1 is already hard.
- **RationalPointsOnGeometricallyIntegralProjectiveHypersurfacesAreManyOneCompleteOverEveryNumberField**: its open "smooth Poonen (iii)" is narrowed. High-degree smooth hypersurfaces reduce to their lower-dimensional special loci.
- **ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField**: consistent with it. Its instances contain unirational subvarieties, so they are not hereditarily of general type.
- **TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField**: the curve layer of genus ≥ 2 is recovered as the case n = 1 of Theorem 1.1.

## Open questions

1. Is d_min(K) ≤ n_K + 1? What are Fano and Calabi–Yau smooth hypersurfaces in the critical dimension?
2. Is "hereditarily of general type" decidable from equations?
3. Is there an explicit smooth hypersurface over ℚ of dimension ≥ 2 that is hereditarily of general type?

## Credits

Alpöge et al. (Dec 2026, confirmed), effective Bombieri–Lang statement; Bhargava–Burungale (2612.08971) for the surrounding programme. B. Poonen (question iii). Northcott. Ein, Voisin, Pacienza, Xu (subvarieties of very general hypersurfaces). Repository packages named above.
