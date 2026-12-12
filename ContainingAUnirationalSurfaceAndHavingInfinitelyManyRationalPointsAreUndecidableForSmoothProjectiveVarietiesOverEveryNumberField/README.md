# Containing a unirational surface, and having infinitely many rational points, are undecidable for smooth projective varieties over every number field

**Status: written proof, not independently audited.** These are short consequences of the dimension n_K + 2 encodings.

## Summary

ℤ is Diophantine in every number field K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971). On the nice (n + 2)-folds X_f of the Brauer–Manin package, rational points are all or nothing. If f has a zero, X_f contains a smooth Châtelet surface with a rational point, which is K-unirational. If f has no zero, X_f has no rational point, although its étale Brauer–Manin set is nonempty. So questions about the *size* of X(K) are as hard as its emptiness.

## Main theorem

Let n_K be the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete (ℚ: 27 unconditionally, 22 under the 3k+8 selector premises). For every number field K, every d ≥ n_K + 2 and every 1 ≤ k ≤ d − n_K, on nice d-folds over K:
- "X contains a K-unirational k-dimensional subvariety" is **many-one Σ⁰₁-complete**;
- each of the following is **many-one Σ⁰₁-hard**:
  - "X(K) is infinite" (a Π⁰₂ property);
  - "the Zariski closure of X(K) has dimension ≥ k" (Π⁰₂);
  - "#{x : H(x) ≤ B} grows at least polynomially" (Σ⁰₂);
- the pointless instances all have nonempty étale Brauer–Manin and descent sets.

For ℚ: d ≥ 29 unconditionally, d ≥ 24 under the selector premises.

**Limits.** On every instance of the reduction X(K) is not Zariski dense, so Zariski density and weak approximation are not reached. A density-hard reduction would need a family on which a point forces density. For rationally connected families, Colliot-Thélène's conjecture (not assumed) would make existence decidable. So such a family cannot be rationally connected.

## What changed

- Extends the K-rational-curve statement of SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (0f7a24d) to unirational subvarieties of every dimension up to d − n_K. Adds infinitude, the dimension of the Zariski closure and polynomial point growth.
- Uses BrauerManinSufficiencyIsManyOneCompleteInDimensionTwoAboveTheUnknownCount for the Brauer statement.
- On the decision questions raised for density, weak approximation and Manin-type point counts: density and weak approximation remain open. Polynomial growth of the point count is Σ⁰₁-hard.

## Open questions

1. Is Zariski density of X(K) undecidable for nice varieties over K? Is it Π⁰₂-complete?
2. Is "X(K) infinite" Π⁰₂-complete? This needs encodings with finitely many points per zero, hence Poonen fibrations with fibres of general type.
3. Hardness of weak approximation.

## Credits

Alpöge et al. (confirmed statements 14–16); M. Bhargava and A. Burungale; B. Poonen (JEMS 2009); J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer (Châtelet surfaces: Hasse principle, density, unirationality); J.-L. Colliot-Thélène (density conjecture, cited only). Files: [Proof.md](Proof.md).
