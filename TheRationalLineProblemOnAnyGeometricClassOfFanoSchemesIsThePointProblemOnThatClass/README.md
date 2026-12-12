# The rational-line problem on any geometric class of Fano schemes is the point problem on that class

**Status: written proof, not independently audited.**

## Summary

Hexagon 2612.00619 (D. Ganz) realises every projective scheme W as the full scheme of lines F(X) of a smooth hypersurface X. This works over every infinite field and is scheme-theoretic. Over a number field K, the K-lines of X are therefore exactly the K-points of W.

We make this into an exact decision-theoretic transfer. Restrict the inputs to any class 𝒞 of projective schemes, for example curves, varieties of general type, or rationally connected varieties. Then deciding K-lines on smooth hypersurfaces (or complete intersections) whose Fano scheme lies in 𝒞 is many-one equivalent to deciding K-points on 𝒞, uniformly in K.

We then read off the status of each geometric class from what is known about rational points. The known inputs are:
- the confirmed Alpöge statements: effective Mordell (14–16), effective Faltings (20) and effective Bombieri–Lang (25–27);
- ℤ Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971);
- the point-problem packages cited in the table.

The geometry of X itself is irrelevant: the hard instances have ample K_X. What decides is the geometry of F(X).

## Results

GO(K) is the genus-one layer: does a smooth projective genus-one curve over K have a K-point? It is open for every K. It is decidable if Ш(E/K)[p^∞] is finite for some prime p, for every E (see the genus-one packages cited below).

| # | Fano scheme F(X) (class 𝒞) | K-line problem | Status |
|---|---|---|---|
| T | any class 𝒞 | ≡_m K-points on 𝒞, uniform in K and in the codimension c | PROVED |
| a | finite (dim 0) | decidable | PROVED (trivial) |
| b | dim ≤ 1 (all curves) | ≡_T GO(K); decided outright when no component has geometric genus 1 | PROVED |
| b′ | smooth curve of genus g ≥ 2 | decidable: the finitely many K-lines are computable, with an explicit height bound | PROVED (effective Mordell, statements 14–16) |
| b″ | smooth curve of genus 1 | ≡_m GO(K) | PROVED |
| c | surfaces of general type (e.g. smooth with ample canonical bundle) | ≡_T GO(K) | PROVED (via RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField) |
| d | general type, dim n | ≤_T the K-line problem with dim F ≤ n − 1 | PROVED (via RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField) |
| e | hereditarily of general type, including subvarieties of abelian varieties that contain no translate of a positive-dimensional abelian subvariety (Ueno) | decidable; the set of K-lines is finite and computable | PROVED |
| f | rationally connected, or geometrically rational | decidable under Colliot-Thélène's conjecture; hardness unknown | OPEN |
| g | smooth, projective, geometrically integral, dim ≥ n_K + 2 | many-one Σ⁰₁-complete | PROVED (companion package c3f55f8) |
| h | the least undecidable Fano dimension ℓ(K) | ℓ(K) = d_min(K) ∈ [1, n_K + 2], and ℓ(K) = 1 iff GO(K) is undecidable. Among general-type Fano schemes the least undecidable dimension is ≥ ℓ(K) + 1 | PROVED |

## What is new

- The transfer theorem T, with an effective realisation over every number field.
- The resulting table for lines. The point-problem entries it rests on come from the cited packages.
- Observation: the general-type property of X controls nothing. The hard instances of (g) have ample canonical bundle, and so do the decidable instances of (e).

## Prior art

We searched arXiv for "Fano scheme of lines rational points undecidable", "rational lines hypersurface number field decidability" and similar phrases. Nothing relevant was found beyond 2612.00619, Theorem 26.1 (over ℚ, all hypersurfaces). Finiteness of K-points on hereditarily general-type varieties under Bombieri–Lang, and Faltings' theorem for subvarieties of abelian varieties, are classical. What we add is the transfer to lines and the decidability supplied by the effective statements.

## Open questions

1. Rationally connected Fano schemes. Is the K-line problem undecidable on hypersurfaces whose F(X) is rationally connected? Any hardness proof must refute Colliot-Thélène's conjecture, or the conjecture must fail to be effective.
2. Is GO(K) ≤_m the K-line problem for one fixed geometric family of smooth hypersurfaces in which F(X) is irreducible?
3. Kodaira dimension 0 and 1 Fano surfaces (abelian, K3, elliptic): status of the K-line problem.

## Credits

- D. Ganz, Hexagon 2612.00619.
- L. Alpöge et al. (Dec 2026, confirmed), statements 14–16, 20, 25–27.
- M. Bhargava and A. Burungale (arXiv 2612.08971).
- G. Faltings; K. Ueno; J.-L. Colliot-Thélène; Hasse–Minkowski.
- Repository packages: RationalPointsOnVarietiesOfGeneralTypeReduceToLowerDimensionOverEveryNumberField, RationalPointsOnSurfacesOfGeneralTypeAreTuringEquivalentToTheGenusOneLayerOverEveryNumberField, TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime, ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField, RationalLinesOnSmoothHypersurfacesAreManyOneCompleteOverEveryNumberFieldInAFixedProjectiveSpace.
