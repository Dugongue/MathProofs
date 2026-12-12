# Rational lines on hypersurfaces in ℙ⁴ reduce to the genus-one layer, which reduces to ℙ⁵

**Status: written proof, not independently audited.** Two rows rest on classical results quoted without proof: Clemens–Griffiths and Altman–Kleiman for cubic threefolds, and Roulleau for the general cubic threefold.

## Summary

Let K be a number field. GO(K) denotes the genus-one layer: given a smooth projective curve of genus one over K, does it have a K-point? GO(K) is open for every K. It is decidable if Ш(E/K)[p^∞] is finite for some prime p, for every E.

**Theorem 1.** For every number field K, the problem "does a smooth hypersurface X ⊂ ℙ⁴_K contain a K-line?" is Turing reducible to GO(K). The algorithm decides outright, with no oracle call, unless F(X) has a curve of geometric genus one. Examples where it decides outright:
- every quadric and quintic threefold;
- the general cubic threefold;
- every quartic threefold whose Fano curve is smooth of genus ≠ 1, in particular the general quartic.

**Theorem 2.** For every number field K, GO(K) many-one reduces to the K-line problem for smooth hypersurfaces in ℙ⁵_K. The reduction sends a genus-one curve C to a smooth fourfold X with F(X) ≅ C.

**Corollary 3 (ambient-dimension frontier).** Let N*(K) be the least N for which K-lines on smooth hypersurfaces in ℙ^N_K are undecidable. Then:
- if GO(K) is undecidable, N*(K) ∈ {4, 5};
- if GO(K) is decidable, N*(K) ≥ 5;
- always N*(K) ≤ 2n_K + 7. For ℚ this is 61, unconditionally.

So the first undecidable ambient dimension for lines is pinned to the genus-one layer in the same way as the first undecidable dimension for points.

## Results

| # | Statement | Status |
|---|---|---|
| 1a | ℙ⁴, degree 2: decidable (Witt index ≥ 2) | KNOWN (Hasse–Minkowski) |
| 1b | ℙ⁴, degree 3: F(X) is a surface of general type inside an abelian 5-fold. K-lines are finite unless F contains an elliptic curve, and the problem is ≤_T GO(K) | finiteness: classical (Faltings with Clemens–Griffiths). Reduction: PROVED |
| 1c | ℙ⁴, degree ≥ 4: dim F(X) ≤ 1, so the problem is ≤_T GO(K) | PROVED (self-contained, characteristic 0) |
| 1d | Outright decision when no genus-one curve occurs. This includes the general cubic threefold (Roulleau) and every quartic with smooth Fano curve of genus ≥ 2 | PROVED, given the cited results |
| 2 | GO(K) ≤_m smooth hypersurfaces in ℙ⁵. Every smooth curve, and every curve with planar singularities, is F(X) for some smooth X ⊂ ℙ⁵ | PROVED (SchemeOfLinesSharpBounds Thm C, made effective over K) |
| 3 | Frontier N*(K) as above | PROVED |
| 3′ | Over ℚ, the oracle is not needed when every genus-one component of F(X) has its Jacobian outside B_ℚ (for instance analytic rank ≤ 1) | PROVED via TheGenusOneLayerIsDecidable… |
| Q1 | Is GO(K) ≤ the K-line problem on ℙ⁴? | OPEN |

## Prior art

Finiteness of K-lines on a cubic threefold whose Fano surface contains no elliptic curve follows from Faltings' theorem and Clemens–Griffiths. We consider it folklore and do not claim it. We found no decidability statement for lines in ℙ⁴ or ℙ⁵ in a search of arXiv: "rational lines cubic threefold number field", "Fano surface rational points", "lines hypersurface decidable".

## Open questions

1. Does GO(K) reduce to the ℙ⁴ problem? Possible route: quartic threefolds with a cone of lines over a plane cubic. Theorem E of SchemeOfLinesSharpBounds shows that a smooth genus-one curve cannot be all of F(X) in ℙ⁴.
2. Which surfaces occur as F(X) for smooth X ⊂ ℙ⁵, and is the ℙ⁵ problem ≤_T GO(K)? In degree d ≥ 6, Yu's bound gives dim F ≤ 2. Low degrees d ≤ 5 give larger Fano schemes.
3. Close the gap 5 ≤ N*(K) ≤ 2n_K + 7 when GO(K) is decidable.

## Credits

- D. Ganz, Hexagon 2612.00619.
- H. Clemens and P. Griffiths; A. Altman and S. Kleiman (Fano surface of a cubic threefold); X. Roulleau (elliptic curves on Fano surfaces); O. Debarre and L. Manivel (connectedness of Fano schemes).
- C. Yu, arXiv 2610.38812 (dimension of Fano schemes for d ≥ N + 1).
- G. Faltings.
- L. Alpöge et al. (Dec 2026, confirmed), statements 14–16 and 25–27; M. Bhargava and A. Burungale (arXiv 2612.08971).
- Repository packages: SchemeOfLinesSharpBounds, TheGenusOneLayerIsDecidableOverANumberFieldUnlessInfinitelyManyCurvesHaveInfiniteShaAtEveryPrime, TheRationalLineProblemOnAnyGeometricClassOfFanoSchemesIsThePointProblemOnThatClass, RationalLinesOnSmoothHypersurfacesAreManyOneCompleteOverEveryNumberFieldInAFixedProjectiveSpace.
