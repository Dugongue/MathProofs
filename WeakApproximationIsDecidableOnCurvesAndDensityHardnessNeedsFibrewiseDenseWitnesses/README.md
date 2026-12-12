# Weak approximation is decidable on curves, and density hardness needs fibrewise-dense witnesses

Status: written proof, not independently audited. Theorem 5.1 is conditional on the named hypothesis (FD_K). The rest is unconditional, given the confirmed Alpöge statements 25 (Bombieri–Lang) and 32 (uniform torsion).

## Summary

This package covers Zariski density, weak approximation, weak weak approximation, the Hilbert property and Manin's asymptotic for nice varieties over a number field K. It does four things.
1. It places each of them in the arithmetical hierarchy: Π⁰₂, Π⁰₂, Σ⁰₃, Π⁰₂, and Π⁰₃ / Σ⁰₄ respectively.
2. It settles them on curves, on abelian varieties and on varieties dominating a variety of general type.
3. It identifies the one obstruction that stops every known reduction at Σ⁰₁: the witness coordinates of the Diophantine encoding are not dense in their fibres.
4. It proves that a fibrewise-dense Diophantine representation (FD) would make Zariski density Π⁰₂-complete.

## Main theorems

- **Theorem 1.1 (placement).** DENSE, WA, WA_T and HIL are Π⁰₂. WWA is Σ⁰₃. "N_U(B) ~ c B (log B)^{b−1}" is Π⁰₃ for fixed U, and Σ⁰₄ with U existential.
- **Theorem 2.1.** A nice curve satisfies weak approximation iff it has genus 0 or is not everywhere locally soluble. So weak approximation is decidable on curves. For elliptic curves, failure is shown by an ℓ-torsion count at r + 3 Chebotarev places.
- **Theorem 2.2.** A nice curve has the Hilbert property iff it is a genus-0 curve with a point.
- **Theorem 2.3.** On curves, density equals infinitude. It is Σ⁰₁, and decidable iff positive rank and genus-one points are (e.g. if Ш is finite). Positive rank reduces to it.
- **Theorem 2.4.** Every nonzero abelian variety fails weak approximation and the Hilbert property. A simple abelian variety has dense points iff it has positive rank.
- **Proposition 3.1.** If X dominates a positive-dimensional variety of general type, then density, the Hilbert property and (if X is everywhere locally soluble) weak approximation all fail, by confirmed Bombieri–Lang.
- **Remark 4.1.** Under Colliot-Thélène's conjecture, no density-hard family consists of rationally connected varieties. So hard YES-instances must be special non-rationally-connected varieties of dimension ≥ 2.
- **Theorem 5.1 (conditional).** Assume (FD_K): every c.e. W_e is π(V_e(K)) for a geometrically integral V_e whose K-points are dense in each nonempty fibre. Then Zariski density is Π⁰₂-complete on affine varieties, and on nice varieties under the Poonen-bundle hypotheses. (FD) plays for density the role that finite-fold representations (FF) play for infinitude.
- **Proposition 6.1.** On smooth hypersurfaces in the Birch–Skinner range, Manin's asymptotic with Peyre's constant holds iff the hypersurface is everywhere locally soluble, which is decidable. Under the Manin–Peyre (thin-set) and Colliot-Thélène conjectures, it is decidable on all Fano varieties. So undecidability of "Manin's asymptotic holds" would have to come from non-Fano varieties.

## What changed

- The atlas row V9, weak approximation (≤ Π⁰₂, hardness OPEN), gains the following. Curves: decidable. Abelian varieties and general type: always false. Weak weak approximation: Σ⁰₃. The relative versions are complete (companion package WeakApproximationAndDensityOfSolubleFibresAreCompleteAtLevelsTwoAndThreeOverEveryNumberField). The absolute hardness stays OPEN.
- The Zariski density and infinitude rows of ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField (Π⁰₂; Σ⁰₁-hard for infinitude) are unchanged in level. The obstruction is now named, and a conditional completion is given.
- "X(K) infinite" stays Π⁰₂ and Σ⁰₁-hard. A Π⁰₂-completeness proof over any K would also settle the classical question over ℤ without FF, since Inf_K ≤_m Inf_ℤ.

## Open questions

1. Any unconditional hardness for Zariski density, weak approximation, weak weak approximation or the Hilbert property of X(K).
2. The hypothesis (FD_K), or the weaker statement that some infinite c.e. undecidable set has a fibrewise-dense representation.
3. Π⁰₂-completeness of "X(K) infinite": equivalent in difficulty to the ℤ question.
4. Undecidability of "Manin's asymptotic holds" on any natural class.

## Credits

L. Alpöge et al. (Dec 2026, confirmed; statements 25, 32). M. Bhargava, A. Burungale (arXiv 2612.08971). G. Faltings. P. Corvaja, U. Zannier. B. J. Birch; C. Skinner; E. Peyre; B. Lehmann, A. K. Sengupta, S. Tanimoto. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer. F. Campana. B. Poonen.
