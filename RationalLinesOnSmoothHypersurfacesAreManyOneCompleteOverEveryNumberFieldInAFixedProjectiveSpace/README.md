# Rational lines on smooth hypersurfaces are many-one complete over every number field, in a fixed projective space

**Status: written proof, not independently audited.**

## Summary

Hexagon 2612.00619 (D. Ganz), Theorem 26.1, shows that over ℚ the existence of a rational line on a smooth hypersurface is many-one equivalent to Hilbert's tenth problem over ℚ. Its reduction uses a compactification (Theorem 16.1 there) that works only over ℚ, and the ambient dimension grows with the input. This package extends the result to every number field K and fixes the ambient space.

We use the following known facts:
- ℤ is Diophantine in every number field. This follows from Alpöge et al., Dec 2026 (confirmed), statements 4–6 (abc over number fields), together with Bhargava–Burungale, arXiv 2612.08971.
- Single-output smooth projective encodings of dimension n_K + 2 (package SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount).
- The effective universality theorem with N = κ(W) + 3 (package SchemeOfLinesSharpBounds, Theorem C).
- Its extension to complete intersections (package LinesOnCompleteIntersections, Theorem A).

Combining them gives Theorem 1.

**Theorem 1.** Let K be a number field and n_K the least number of unknowns for which H10(K) is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally.

For every d ≥ n_K + 2 and every c ≥ 1, the following problem is many-one Σ⁰₁-complete: given a smooth complete intersection X ⊂ ℙ^{2d+2+c}_K of codimension c, decide whether X contains a line defined over K. For c = 1 these are hypersurfaces in ℙ^{2d+3}. This stays true under the promise that all of the following hold:
- K_X is ample and the geometric Picard group is ℤ;
- a K-point of X is supplied;
- F(X) is smooth, projective and geometrically integral of dimension exactly d;
- X has a K_v-line at every place v.

For ℚ the smallest ambient space this gives is ℙ^{61} for hypersurfaces (d = 29).

**Corollary 2.**
- The Hasse principle for lines on smooth hypersurfaces in ℙ^{2d+3}_K is many-one Σ⁰₁-complete.
- The hypersurfaces with K_v-lines everywhere and no K-line form a Π⁰₁-complete set.
- For each r ≥ 1, existence of a K-rational r-plane on smooth hypersurfaces is many-one Σ⁰₁-complete. Here the ambient dimension is not fixed.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | LINE_c(K) is many-one Σ⁰₁-complete for every number field K and every c ≥ 1, in the fixed ambient ℙ^{2d+2+c} with d ≥ n_K + 2, under the promises listed above | PROVED (uses the known facts above) |
| 1′ | The reduction f ↦ X_f is computable for each K, and it works for polynomials in any number n of unknowns (Fano dimension n + 2, ambient ℙ^{2n+7}) | PROVED |
| 1″ | The converse reduction LINE_c(K) ≤_m H10(K) is one algorithm, uniform in K, using a norm form in place of sums of squares | PROVED |
| 2 | Hasse principle for lines: Σ⁰₁-complete. Everywhere-locally-lined but K-line-free: Π⁰₁-complete | PROVED |
| 3 | K-rational r-planes, every r ≥ 1 (unbounded ambient) | PROVED (via 2612.00619 §2.3) |
| — | The case K = ℚ, with unbounded ambient dimension | KNOWN: 2612.00619, Theorem 26.1 |
| Q | Undecidability in a fixed degree d | OPEN |

## What is new over the base paper

- **Every number field.** Theorem 16.1 of 2612.00619 uses that sums of squares are anisotropic over ℚ and that 1 − 2z² never vanishes. Both fail over general K; the paper notes this itself after Theorem 16.1. We avoid compactification by feeding in smooth projective encodings, which exist over every K.
- **Fixed ambient.** Theorem C of SchemeOfLinesSharpBounds needs only κ(W) + 3 = 2 dim W + 3 coordinates for smooth W, and the encodings have fixed dimension.
- **Strong promises.** The Fano scheme itself is smooth, geometrically integral and everywhere locally soluble. The undecidability is therefore purely a local-global failure for K-points of one smooth variety.

## Prior art

We searched arXiv and the web for "Fano scheme of lines rational points undecidable", for "rational lines hypersurface Hilbert's tenth problem number field", and for similar phrases. The only decidability statement for lines we found is 2612.00619, Theorem 26.1, over ℚ. Our own earlier package LinesOnCompleteIntersections (Theorem E) gave the ℚ case for complete intersections, as a Turing equivalence.

## Open questions

1. Is LINE(K) undecidable for smooth hypersurfaces of one fixed degree? Universality needs the degree to grow with the encoded scheme. Birch's theorem decides the odd-degree, many-variable range: the answer there is always yes.
2. Can the ambient ℙ^{2n_K+7} be lowered to ℙ^{n_K+5}, matching the lower bound N ≥ dim F + 3 of SchemeOfLinesSharpBounds?
3. Many-one completeness for K-rational r-planes in a fixed ambient space.

## Credits

- D. Ganz, Hexagon 2612.00619: Theorems 2.1 and 26.1, and §2.3.
- L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971).
- B. Poonen (Châtelet surface bundles, through the cited encoding package).
- B. J. Birch (forms of odd degree).
- Repository packages: SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, SchemeOfLinesSharpBounds, LinesOnCompleteIntersections.
