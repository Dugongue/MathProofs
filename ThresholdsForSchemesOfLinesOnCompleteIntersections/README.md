# ThresholdsForSchemesOfLinesOnCompleteIntersections

**Non-reduced schemes of lines on smooth complete intersections of codimension c at index ≤ 3 − 2c (index −1 for c = 2) via pointed cones, sharpness of the embedding-dimension bound in every codimension, and the exact degree 2N − 2 at which a single reduced line first occurs as the whole scheme of lines.**

This package makes progress on open questions Q1, Q3 and Q4 of LinesOnCompleteIntersections. It does not close them.

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | Over ℂ, for c ≥ 2, d ≥ N, e_j ≥ 2 with Σ e_j ≤ N − 3: Y = {x_0^d + x_1^d + g(y) = 0} cut by general hypersurfaces through a cone vertex is a smooth CI of type (d, e_2, …, e_c) whose F has a component of dimension N − 3 − Σ e_j, non-reduced everywhere, with tangent excess n − 2. Index ≤ 3 − 2c; for c = 2, type (N, 2), index −1 | PROVED (unaudited) |
| 1.2 | In codimension ≥ 2, a component of F made of lines through one point forces index ≤ 0 | PROVED |
| 1.3 | Index 0, type (N − 1, 2): the cone lines have h⁰(N) = 2N − 9 > χ = N − 5 (CY threefold (4,2): eight cone lines with N ≅ O ⊕ O(−2)), but we cannot decide whether they form a component | OPEN |
| 2.1 | Every codimension c, every n ≥ 3, every type with Σ d_j ≥ c + 3: a smooth CI with a pencil-type line, N = O(1)^{n−2} ⊕ O(i − n). So n ≥ 2 + ⌈e/2⌉ (LCI Cor. C.1) is attained in every codimension | PROVED (elementary, probably folklore) |
| 3.1 | Least degree of a smooth hypersurface in P^N (N ≥ 3) whose F is one reduced point: exactly 2N − 2 (previously known range [2N − 3, 2N]). For CIs: impossible if χ ≥ 1, or χ = 0 with all d_j odd; possible if χ ≤ −1 and Σ ⌊(d_j+1)/2⌋ ≥ N − 1 | PROVED (unaudited) |

**Q1 for c = 2 after this package.** Some smooth CI has non-reduced F at index −1. Pointed cones cannot reach index ≥ 1. Indices 0 and 1 are open. Index ≥ 2 is conjecturally reduced.

## Open questions

1. Is Z a component in the index-0 configuration (N − 1, 2) (Remark 1.3)? A positive answer gives a non-reduced isolated line on a smooth Calabi–Yau (4,2) threefold.
2. Is there any non-reduced F on a smooth CI of codimension ≥ 2 at index 1, necessarily with no pointed cone?
3. Can a prescribed fat point of embedding dimension 2n − 4 be the whole of F(X) for a CI X of dimension n and codimension ≥ 2?
4. The exact universality degree for finite reduced W of length ≥ 2, and for Spec K[ε]/(ε²) (bounds 2N − 2 ≤ d ≤ 2N + O(1)).

## Credits

- Our packages LinesOnCompleteIntersections (Theorems B, C) and SchemeOfLinesSharpBounds (Theorem B.2, the Fermat cone).
- C. Yu, arXiv:2610.38812 (Thm 1.3, pure dimension for d ≤ N).
- J. Harris and Y. Tschinkel (Fermat quartic threefold).
- J.-P. Jouanolou (Bertini for unramified morphisms).
- Hexagon 2612.00619 (D. Ganz) for the universality theorem whose thresholds are studied here.
