# Rational curves, Hasse failures and other decision problems on varieties over every number field

**Status: written proof, not independently audited.** Items marked OPEN are not resolved here.

## Summary
This package builds on the smooth projective encoding Y_f of SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField. That encoding gives one everywhere locally soluble smooth projective geometrically integral (SPGI) variety per instance, of dimension n + 3. Here it is used to sort the remaining geometric decision problems over every number field K into decidable, undecidable and open.

## Main theorems
- **Theorem 1.1.** Deciding whether a projective geometrically integral variety has a K-rational curve through a given K-point is many-one Σ⁰₁-complete over every K. Cones over SPGI varieties already give completeness, with the vertex as the point. For SPGI varieties, deciding whether there is any K-rational curve is Σ⁰₁-complete in every dimension d ≥ n_K + 3.
- **Theorem 2.1.** In every dimension d ≥ n_K + 3, every computably enumerable obstruction misses infinitely many SPGI varieties up to K-isomorphism: they are everywhere locally soluble, have no K-point, and the obstruction does not detect them. This applies to any obstruction certified by finite checkable data. The unexplained Hasse failures cannot be listed by any algorithm.
- **Upper bounds.** Index and zero-cycles of degree 1 are Σ⁰₁. Weak approximation, Zariski density and infinitude of K-points are Π⁰₂. K-unirationality and K-rationality are Σ⁰₁.
- **Periods of torsors under abelian varieties.** Decidable if Ш is finite. This is not among the confirmed statements, so the row stays conditional.

## Table (every number field K)
| Problem | Verdict |
|---|---|
| K-point, Hasse principle, K-rational curve on SPGI, d ≥ n_K + 3 | Σ⁰₁-complete |
| rational curve through a given point (projective geometrically integral) | Σ⁰₁-complete |
| rational curve through a given point (SPGI) | OPEN |
| Brauer–Manin sufficiency (projective geometrically integral / SPGI) | Σ⁰₁-hard / OPEN |
| zero-cycle of degree 1, index | Σ⁰₁; hardness OPEN |
| period of a torsor | decidable if Ш finite; otherwise OPEN |
| weak approximation | Π⁰₂; hardness OPEN |
| K-unirationality, K-rationality | Σ⁰₁; hardness OPEN |

## What changed
- **HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField.** Its table gains the rational-curve rows and the non-enumerability of Hasse failures.
- **HypersurfaceHassePrinciple.** Its Theorem 2 framework is now instantiated for SPGI varieties of each dimension d ≥ n_K + 3. Hypersurfaces remain open.

## Open questions
- Rational curves through a point on SPGI varieties.
- Hardness of the index and of weak approximation.
- Brauer–Manin sufficiency for SPGI varieties.

## Credits
L. Alpöge et al. (confirmed); M. Bhargava, A. Burungale; B. Poonen; A. Kresch, Y. Tschinkel; Yu. Manin; A. Skorobogatov; Lang–Nishimura.
