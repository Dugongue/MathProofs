# Counts of rational lines by Plücker height are exactly point counts on the Fano scheme

**Status: written proof, not independently audited.**

## Summary

In the construction of Hexagon 2612.00619 (D. Ganz), Theorem 2.1, the line attached to a point w of W is spanned by v ⊗ e₀ and v ⊗ e₁. Here v is the a-th Veronese image of w. Its Plücker vector is therefore v ⊗ v. With the maximum norm at each place, this gives the exact identity

  H_Plücker(ℓ_w) = H(w)^{2a}

for the absolute multiplicative height. This holds with no error term, over every number field K. So the number of K-lines of Plücker height ≤ B on the smooth hypersurface X equals the number of K-points of height ≤ B^{1/(2a)} on W. After the generic projections of SchemeOfLinesSharpBounds, Theorem C, the identity holds up to a bounded factor.

Consequences, over every number field K, all for the standard Plücker height of lines on smooth hypersurfaces:

1. **Every growth shape occurs.**
   - Every positive rational exponent: N_X(B) ~ c B^r for each r ∈ ℚ_{>0}.
   - Powers of log B: c B^r (log B)^{m−1}.
   - Logarithmic growth c (log B)^{ρ/2}, where ρ = rank E(K) for any elliptic curve E/K. So the logarithmic growth exponent of the line count can be any half-integer rank.
   - Finite counts of any size.
2. **Undecidability of the growth.**
   - "N_X(B) = O(B^γ)" is Π⁰₁-hard.
   - "the growth exponent is ≥ γ" is Σ⁰₁-hard.
   - "N_X(B)/B^γ has a positive limit" is Σ⁰₁-hard.
   - "X has infinitely many K-lines" is Σ⁰₁-hard (it is Π⁰₂).
   The earlier point-count results needed special non-anticanonical heights. Here the height is the canonical Plücker height of lines.
3. **Uniform bounds** from the confirmed Alpöge statements.
   - If F(X) is a smooth curve of genus g ≥ 2, then #{K-lines} ≤ G(g + [K:ℚ]), with G the explicit function of statement 22 (uniform Mordell count). The bound depends on neither the degree nor the ambient dimension of X.
   - The largest possible number of K-lines on such X equals the largest number of K-points on a genus-g curve. This is a curve invariant.
   - If F(X) is hereditarily of general type, then #{K-lines} ≤ C(N+1, 2) · Ack(23, max(2N − 2, d, [K:ℚ]) + 1), by statement 28 (uniform Bombieri–Lang, "Count" part). Examples: the general cubic threefold, and quartic threefolds with smooth Fano curve.
4. **Weak approximation and the Hasse principle for lines** coincide with the same properties of the Fano scheme. In particular, weak approximation for lines is decidable when dim F(X) ≤ 1.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | H_Pl(ℓ_w) = H(w)^{2a} exactly in the Segre–Veronese model, and up to a bounded factor after projection | PROVED |
| 2 | N_X(B) = N_W(B^{1/(2a)}). Every exponent r ∈ ℚ_{>0}, the shapes B^r (log B)^{m−1}, and (log B)^{ρ/2} occur | PROVED (Schanuel and Néron–Tate inputs are classical) |
| 3 | Growth-exponent and positive-limit questions for lines: Π⁰₁- and Σ⁰₁-hard. Infinitude of lines: Σ⁰₁-hard | PROVED (transfer of RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField and ContainingAUnirationalSurface…) |
| 4 | Genus g ≥ 2 Fano curve: #K-lines ≤ G(g + [K:ℚ]); the extremal value equals the curve extremum | PROVED (statement 22) |
| 5 | Hereditarily general-type Fano scheme: #K-lines ≤ C(N+1,2)·Ack(23, max(2N−2, d, [K:ℚ])+1) | PROVED (statement 28) |
| 6 | Weak approximation and Hasse principle for lines ≡_m the same for projective schemes. Weak approximation is decidable for dim F ≤ 1 | PROVED (transfer of WeakApproximationIsDecidableOnCurves…, Theorem 2.1) |
| Q | Manin-type asymptotic for lines on Fano hypersurfaces of low degree | not addressed (different regime, see prior art) |

## Prior art

- Counting rational lines on low-degree hypersurfaces over ℚ by the circle method: J. Brandes, *The density of rational lines on hypersurfaces: a bihomogeneous perspective* (arXiv 2008.08962). That is the Fano regime, n ≫ d; ours is the high-degree regime, where universality holds.
- Plücker-height counting over number fields for conics: arXiv 2601.10895.
- We found no statement of the exact height identity or of the transfer results.

## Open questions

1. Is the growth exponent of K-lines undecidable among hypersurfaces with F(X) Fano and the anticanonical height of F(X)?
2. Which values does the minimal Plücker height of a K-line take as a function of the input? 2612.00619, Theorem 18.1, gives an exponential lower bound for conics. For lines the analogue is the minimal height of a K-point of W, which has no computable bound on undecidable families.
3. Sharpness of the hereditarily general-type bound in N and d.

## Credits

- D. Ganz, Hexagon 2612.00619.
- L. Alpöge et al. (Dec 2026, confirmed), statements 22 and 28.
- M. Bhargava and A. Burungale (arXiv 2612.08971).
- S. Schanuel; A. Néron and J. Tate; J. Brandes.
- Repository packages: SchemeOfLinesSharpBounds, RationalPointCountsOnSmoothProjectiveRationalVarietiesHaveUndecidableGrowthExponentsOverEveryNumberField, ContainingAUnirationalSurfaceAndHavingInfinitelyManyRationalPointsAreUndecidableForSmoothProjectiveVarietiesOverEveryNumberField, WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses, TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass, RationalLinesOnHypersurfacesInFourSpaceReduceToTheGenusOneLayerWhichReducesToFiveSpace.
