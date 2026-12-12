# Infinitely many rational points on projective hypersurfaces is equivalent to the affine problem over every number field

Status: written proof, not independently audited. Unconditional.

## Summary

"Does X(K) have infinitely many points?" for projective varieties could a priori be easier or harder than the affine question "does F = 0 have infinitely many solutions in K^n?", because projective closures add points at infinity. This package removes the difference. Composing the affine variety with the graph of an anisotropic norm form leaves at most one K-point at infinity, and local confinement then puts the result on a single geometrically integral hypersurface with the same K-points. So all counting questions (infinite, finite, exactly m, cardinality in a given set) on geometrically integral projective hypersurfaces over K are many-one equivalent to the affine ones over K.

## Main theorems

- **Theorem 1.1.** For F in n ≥ 2 variables, the closure X_F ⊆ ℙ^{n+1} of the graph of x ↦ N(x) on V(F), with N a 𝔭-adically anisotropic norm form of degree n, has X_F(K) = V(K) ⊔ (at most the point [0 : … : 0 : 1]).
- **Theorem 2.1.** INF, FIN, "exactly m points" and "|X(K)| ∈ M" on geometrically integral projective hypersurfaces over K are many-one equivalent to the same problems for affine systems over K, uniformly in K.
- **Corollary 2.2.** INF on projective hypersurfaces over K is Π⁰₂, Σ⁰₁-hard, reduces to Inf_ℚ and Inf_ℤ, and is Π⁰₂-complete iff Inf_K is. A Π⁰₂-completeness proof for hypersurfaces over any number field would settle the classical ℤ question.
- **Proposition 3.1.** Density, weak approximation and the Hilbert property do not transfer: they fail on every hypersurface produced.
- **Remark 3.2.** For smooth projective varieties the equivalence is open: known smooth encodings give infinitely many points per solution (Châtelet fibres), and a fibre family with finitely many points over each base point and none at the boundary cannot have a rational section.

## What changed

- The INF row of the atlas (Π⁰₂, Σ⁰₁-hard; open item "INF on nice varieties vs Inf_K" from WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses and ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField): for projective, even hypersurface, inputs the question is now exactly the affine one. The nice case stays open.

## Open questions

1. INF on smooth projective varieties versus Inf_K.
2. Π⁰₂-completeness of Inf_K for any K (equivalently, after this package, for projective hypersurfaces), without finite-fold hypotheses.

## Credits

M. Davis, Yu. Matiyasevich (finite-fold representations); B. Poonen; Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2612.08971).
