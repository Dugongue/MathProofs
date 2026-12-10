# LinesOnCompleteIntersections

**Lines on complete intersections: universality in every codimension, cones of lines as a codimension-one phenomenon, a sharp degree threshold, and undecidability of rational lines.**

The theorem that every projective scheme is the scheme of lines on a smooth hypersurface (Hexagon 2612.00619) extends to smooth complete intersections of every prescribed codimension c, in every dimension n ≥ κ(W) + 2. Consequently non-reduced Fano schemes of lines occur on smooth complete intersections of codimension c and dimension n exactly when n ≥ 3. In codimension ≥ 2, a Lefschetz argument shows that no divisor lies in a tangent space. So the cones of lines that produce all minimal non-reduced examples for hypersurfaces (degree d = N) do not exist there, and the degree threshold for non-reducedness in codimension ≥ 2 becomes an open question. Combined with the Barth–Ionescu theorem (Hexagon 2612.01065), every smooth nondegenerate variety of degree ≤ dim − 1 has a nonempty scheme of lines all of whose components have dimension ≥ dim. Hypersurfaces of degree n in P^{n+1} show that this is sharp, so universality needs degree ≥ dimension. Finally, deciding whether a smooth complete intersection of fixed codimension c over Q contains a rational line is equivalent to Hilbert's tenth problem over Q, hence undecidable.

## Results

| # | Statement | Status |
|---|---|---|
| A | For every projective W over an infinite field, every c ≥ 1 and every N ≥ κ(W) + 2 + c, there is a smooth CI X ⊂ P^N of codimension c with F(X) ≅ W as schemes (universal line W × P¹). Explicit degrees in the Segre–Veronese ambient. | PROVED (uses 2612.00619 and our SchemeOfLinesSharpBounds Thm C) |
| A.2 | For every c ≥ 1: some smooth CI of codimension c and dimension n has non-reduced F iff n ≥ 3. | PROVED |
| B | Smooth CI, dim ≥ 3, all degrees ≥ 2: every prime divisor is X ∩ V(f) and spans at least a hyperplane. For c ≥ 2: no divisor in any T_P X, dim C_P ≤ n − 3, and no (n−2)-dimensional cone component of F, i.e. the hypersurface cone mechanism for non-reducedness disappears. | PROVED (probably folklore in part) |
| C | At any line: dim T F ≤ 2n − 4 and F needs ≤ Σ(d_j − 1) − 2 local equations, with equality iff the line is pencil-type; necessary conditions n ≥ 2 + ⌈e/2⌉, Σ(d_j − 1) ≥ r + 2 for F(X) ≅ W. | PROVED |
| D.1 | Smooth CI with Σ d_j ≤ N − 2: F ≠ ∅ and every component has dimension ≥ n. | PROVED |
| D.2 | Smooth nondegenerate X with deg X ≤ dim X − 1: F(X) ≠ ∅, every component of dimension ≥ dim X (≥ n + c − 1 for CIs; Gr(2,5) gives Fl(1,3;5), dimension 8). | CONDITIONAL on the Barth–Ionescu theorem (2612.01065) |
| D.3 | Sharpness: a general hypersurface of degree n in P^{n+1} has F of pure dimension n − 1. | PROVED (classical input) |
| D.4 | If F(X) ≅ W with dim X > dim W then deg X ≥ dim X. | CONDITIONAL on 2612.01065 (unconditional for CIs as Σ d_j ≥ N − 1) |
| E | For each fixed c ≥ 1, existence of a Q-line on a smooth CI of codimension c over Q (with or without a supplied rational point) is Turing-equivalent to H10(Q), hence undecidable. | PROVED (Z Diophantine in Q is proved in arXiv:2611.16130) |
| E.1 | Fano-scheme classes of smooth CIs of any fixed codimension exhaust the classes of projective schemes in K₀(Var) and generate it. | PROVED |
| R | For levels 10–12 and large n, pseudoline-extremal arrangements are non-stretchable. | CONDITIONAL on 2612.00710 |
| Q1 | Degree (index) threshold for non-reduced F in codimension ≥ 2. | OPEN |
| Q2 | Reducedness of F for every smooth CI of index ≥ 2 (CI analogue of the hypersurface result). | OPEN |

Status: written proof, not independently audited.

## Open questions

1. Least Σ d_j (by type) for which a smooth CI of codimension c ≥ 2 and dimension n ≥ 3 has non-reduced F. Theorem B excludes the cone mechanism that gives the hypersurface threshold d = N; we conjecture that the threshold lies strictly above index 1.
2. Is F(X) reduced, lci, of pure dimension n + i − 3 for every smooth CI of index i ≥ 2?
3. Exact degree at which universality F(X) ≅ W begins, between dim X and the degrees of Theorem A.
4. Is n ≥ 2 + ⌈e/2⌉ attained in codimension ≥ 2?
5. Are realization spaces of level-k extremal straight-line arrangements Mnëv-universal?

## Credits

- Hexagon 2612.01065, Y. Li, *The Barth–Ionescu conjecture on complete intersections* (used as a stated input for D.2 and D.4).
- Hexagon 2612.00710, A. Whatley, *Straight lines and pseudolines at levels four through twelve* (Remark R).
- Hexagon 2612.00619, *Every projective scheme over an infinite field is the scheme of lines on a smooth hypersurface*.
- Our packages SchemeOfLinesSharpBounds (Theorems B, C) and TuringMachinesInFixedTensors (Thm E.1, complete intersections of quadrics).
- C. Yu, arXiv:2610.38812 (hypersurface reducedness for d ≤ N − 1); M. Bhargava and A. Burungale, arXiv:2611.16130 (Z is Diophantine in Q); SGA2 Exp. XII (Grothendieck–Lefschetz); J.-P. Jouanolou, *Théorèmes de Bertini et applications*; W. Barth and A. Van de Ven, A. Altman and S. Kleiman (Fano schemes of general hypersurfaces); N. Mnëv, P. Shor (stretchability).
