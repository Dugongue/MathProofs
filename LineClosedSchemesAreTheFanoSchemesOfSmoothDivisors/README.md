# LineClosedSchemesAreTheFanoSchemesOfSmoothDivisors

**In a fixed smooth ambient, the Fano schemes of lines of smooth divisors of large degree are exactly the line-closed subschemes of the ambient's Fano scheme. Applications to Grassmannians, quadrics and products, and to chains, pairs and planes.**

Hexagon 2612.00619 (D. Ganz) realises every projective scheme W as F(X) for a smooth hypersurface X of a projective space chosen depending on W. Here the ambient is an arbitrary smooth projective variety A. A closed W ⊂ F(A) is called *line-closed* if the subscheme S_W swept by its lines contains no further lines, even infinitesimally: F(S_W) = W. Then:

- if any closed X ⊂ A has F(X) = W, then W is line-closed;
- if W is line-closed and κ(S_W) + c ≤ dim A, a general complete intersection of codimension c in A through S_W, of large degree, is smooth with F(X) = W and F_j(X) = F_j(S_W) for all j.

## Results

| # | Statement | Status |
|---|---|---|
| 1.3 | Criterion: F(X) = W for a subscheme X ⊂ A forces W line-closed; conversely, line-closed W with room κ(S_W) + c ≤ dim A is F of a smooth codimension-c complete intersection in A (any infinite field) | PROVED |
| 1.4 | The tangent lines of a plane conic are not the lines of any subscheme of any P^N | PROVED (elementary) |
| 2.1 | If A contains a rational P^μ with μ ≥ κ(W) + 3, then W is F of a smooth divisor of A of every large degree. Covers Gr(k,n) for n ≥ k + κ(W) + 3 (every smooth w-fold is F of a smooth divisor of Gr(2, 2w+5)), split quadrics Q^q for ⌊q/2⌋ ≥ κ(W)+3, and Segre products A' × P^μ | PROVED |
| 3.1 | Every chain of closed immersions W_1 ⊂ ⋯ ⊂ W_k is realised as F(X_1) ⊂ ⋯ ⊂ F(X_k) for a flag of smooth complete intersections, each a hypersurface section of the next. In particular every pair W ⊂ W′ arises | PROVED |
| 3.2 | Every W is the scheme of maximal r-planes of a smooth complete intersection of every codimension, with F_j = W × Gr(j+1, r+1) | PROVED (immediate from 2612.00619 §2.3 and LinesOnCompleteIntersections Thm A) |
| 3.3 | Arbitrary W_1, …, W_R are simultaneously the schemes of maximal k-planes, k = 1, …, R, of one smooth hypersurface | PROVED |

Status: written proofs, not independently audited.

## Relation to prior work

For A = P^N, Theorem 1.3(2) is 2612.00619 Thm 2.1 (c = 1) and our LinesOnCompleteIntersections Thm A (c ≥ 1). The necessity half and the notion of line-closedness are, as far as we found, not stated in the literature. A search on lines of hyperplane sections of Grassmannians and on universality of Fano schemes found only results for general or special linear sections (Fano varieties of index one), with no realisation statements. Weighted projective spaces are not treated.

## Open questions

1. Close the gap between the necessary condition e_z(S_W) ≤ dim A − c and the sufficient condition κ(S_W) ≤ dim A − c.
2. Exact sets of W for small fixed homogeneous ambients (Gr(2,5), Q⁴, Q⁵, P² × P²).
3. Morphisms W → B realised by lines (for instance, a line goes to its intersection with a fixed subvariety). Many lines through one point thicken F at that point, as on a quadric cone, and this blocks the obvious construction.

## Credits

D. Ganz, Hexagon 2612.00619 (Theorem 2.1, §§2.1–2.3). Our packages SchemeOfLinesSharpBounds (Theorem C) and LinesOnCompleteIntersections (Lemma A.1, Theorem A). J.-P. Jouanolou, *Théorèmes de Bertini et applications*. S. Kleiman and A. Altman.
