# Brauer–Manin sufficiency is many-one complete in dimension two above the unknown count

**Status: written proof, not independently audited.**

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). Let n_K be the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally, and n_ℚ ≤ 22 under the premises of the external 3k+8 selector.

This package lowers the dimension of the Brauer–Manin sufficiency theorem from n_K + 3 to n_K + 2. That is the dimension already reached for rational points and the Hasse principle. The Poonen curve that controls Brauer classes is no longer a separate gadget. It is the section of the H10 encoding by a rational line. When f has no zero, the only rational point of that curve is its unique place at infinity, and that place maps to the Hasse-failing Châtelet fibre.

## Main theorems

**Theorem A.** For every number field K there is a computable map f ↦ X_f, from nonconstant f ∈ K[x_1, …, x_n] to nice K-varieties of dimension n + 2, such that:
- X_f(K) ≠ ∅ ⇔ f has a zero in K^n;
- if f has no zero, then X_f(A_K)^{et,Br} ≠ ∅, and hence the Brauer–Manin set and the descent set are nonempty as well. All three contain the image of the adelic points of Poonen's Hasse-failing Châtelet surface.

**Theorem B.** For every number field K and every d ≥ n_K + 2 (for ℚ: d ≥ 29 unconditionally, d ≥ 24 under the selector premises):
- (a) "the Brauer–Manin obstruction is the only obstruction to the Hasse principle" is many-one Σ⁰₁-complete for nice d-folds;
- (b) Hasse failures with nonempty Brauer–Manin set form a Π⁰₁-complete set of nice d-folds;
- (c) the same reductions show that sufficiency of the étale Brauer–Manin and descent obstructions is Σ⁰₁-hard.

## Method

- The encoding U_f: f(x) = G(u, y), y² = 1 + p u^5, comes from the n_K + 2 package. G has a pole of prime order ℓ > deg f at the single point at infinity of the genus-2 curve.
- Restrict to a rational line x = x_0 + s x_1. The curve p(s) = G(P) has a single place at infinity, for the same reason that U_f is geometrically integral (gcd(deg p, ℓ) = 1). Its affine rational points are zeros of f.
- So when f has no zero, its smooth model D has exactly one K-point, and the pencil sends that point to the Hasse-failing fibre.
- After an affine change of the pencil coordinate, the map D → ℙ^1 is étale above Poonen's branch locus. Poonen's 2010 analysis then gives Br X_D = Br D, and finite étale covers of X_D come from D.
- The special fibre now lies over the boundary of the encoding. So the comparison map X_D ⇢ X_f is only rational. Purity in codimension 2 and the Zariski density of local points on the fibre deal with that.

## What changed

- **BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField (22427d0).** Its open question 1, dimension n_K + 2, is answered. Every "d ≥ n_K + 3" there becomes "d ≥ n_K + 2", which is 29 instead of 30 for ℚ unconditionally.
- **SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (0f7a24d).** Its open question 2 is answered. Its pointless instances, built with a translated pencil, all survive the descent obstruction.

## Open questions

1. Dimension n_K + 1. This needs a Poonen fibration with curve fibres. Genus zero is impossible (companion package GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField).
2. Σ⁰₁-membership of étale Brauer–Manin and descent sufficiency.
3. Smooth hypersurfaces and complete intersections.

## Credits

L. Alpöge et al. (confirmed statements 14–16: effective Mordell); M. Bhargava and A. Burungale (2611.16130, 2612.08971); B. Poonen (JEMS 2009; Annals 2010); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (Châtelet surfaces); C. Demarche and A. Skorobogatov (descent and étale Brauer–Manin); K. Česnavičius and O. Gabber (purity). Files: [Proof.md](Proof.md).
