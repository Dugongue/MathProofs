# Rational points and the Hasse principle on smooth projective varieties are many-one complete in bounded dimension, over every number field

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). Poonen's Châtelet-bundle method turns this into undecidability of rational points on smooth projective geometrically integral (SPGI) varieties, but only via a Turing reduction: a disjunction over a disjoint union of pieces.

This package gives a **single** computable SPGI variety for each instance. That variety is **everywhere locally soluble** and has **fixed dimension**. Two new ingredients make this work:

- **A curve gadget.** A genus-2 curve with computable finite set of rational points (effective Mordell, Alpöge statement 16) forces every rational point of a geometrically integral affine encoding to be a smooth point.
- **One Châtelet bundle.** Effective Mordell also removes Poonen's finite union over candidate twists.

## Main theorems

Let n_K be the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. It is finite by (★). The ℚ entry is n_ℚ ≤ 22, recorded with its retained premises in the promotion ledger package.

**Theorem A.** For every number field K there is a computable map f ↦ Y_f from polynomials in n unknowns to SPGI K-varieties of dimension n + 3 such that:
- Y_f(K) ≠ ∅ exactly when f has a zero in Kⁿ;
- Y_f(K_v) ≠ ∅ for every place v.

**Corollaries.** For every K and every d ≥ n_K + 3, each of the following is many-one Σ⁰₁-complete:
- (a) the existence of a K-point on SPGI varieties of dimension d;
- (b) **the Hasse principle for SPGI varieties of dimension d**;
- (c) the existence of a K-rational curve on SPGI varieties of dimension d.

In addition:
- (d) The everywhere locally soluble, pointless SPGI varieties of dimension d form a Π⁰₁-complete, non-c.e. set.
- (e) The K-point problem for SPGI varieties is closed under finite ∧ (products) and ∨ (a multi-point curve gadget). Both gadgets preserve SPGI and local solubility.

## What changed

- **HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField.** That package proved the Hasse principle Σ⁰₁-complete only for projective geometrically integral varieties (singular joins). It listed the smooth case (its question 1) and the fixed-dimension case (its question 3) as open. Both are now answered for the Hasse principle, in dimension n_K + 3.
- **PoonenDimensionReduction.** That package gives dimension n + 2, but as a Turing reduction to a finite collection. Here the output is one geometrically integral variety, at the cost of one extra dimension.
- **HypersurfaceHassePrinciple.** Corollary (d) is the undecidability input its Theorem 2 framework asks for, but for the class of SPGI varieties of dimension d, not for hypersurfaces.

## Open questions

- Smooth complete intersections and hypersurfaces (Poonen's question (iii)).
- Brauer–Manin sufficiency for SPGI varieties.
- Dimension n_K + 2 with a single output.

## Credits

L. Alpöge et al. (abc and effective Mordell, confirmed); M. Bhargava, A. Burungale (2611.16130, 2612.08971); B. Poonen (Châtelet bundles, JEMS 2009); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (Châtelet surfaces); J.-P. Serre (thin sets); constructive resolution (Villamayor, Bierstone–Milman). Companion packages: PoonenDimensionReduction, HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField, HypersurfaceHassePrinciple, ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain.
