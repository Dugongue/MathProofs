# Duality, the Δ = 3 theorem, and extremal plane geometry — index

Status: informal, not independently audited.

This index covers eight packages on a list of discrete-geometry problems that projective duality and the Δ = 3 concurrence theorem (`DesarguesForcingAndTheConcurrenceWallAtThree`) were said to point towards. These are big-line-big-clique, empty holes, Erdős #101, the orchard problem and Sylvester–Gallai, and forbidden 4-point patterns (Erdős #135).

## Overall verdict
- The Δ = 3 / ∃K-completeness results decide whether a declared incidence pattern can be realised. They do not settle any of the extremal questions. Tally-language form: an extremal question with n written in unary is in PSPACE. By Berman's theorem it is not NP-hard unless P = NP.
- Projective duality carries only collinearity and the cross-ratio. Distances, parallelism, convex position and betweenness do not transfer, so holes, visibility and #135 are not duality problems.
- Several statuses in the original list were out of date:
  - big-line-big-clique (6, 4) is settled (Bonnet, arXiv 2608.19468), so the first open cases are (7, 4) and (6, 5);
  - (5, 4) is due to Addario-Berry et al.;
  - the "dual face" statement is not the dual of the hole problem.

## Packages
| Package | Main result | Status |
|---|---|---|
| BigLineBigCliqueStatusAndFieldFreeAnalogues | Any proof must use betweenness. The ordinary-line version fails at k = 3, ℓ = 4 (subgroups of cubic curves). The general-position version holds over every field. Includes a status table. | proved / survey |
| NoFourCollinearVisibilityStructure | With no 4 collinear, non-visible pairs correspond to 3-point lines. Edge counting is exactly one short of forcing K₄ (via Green–Tao). Thm A/B give no ∃ℝ-hardness for recognising these visibility graphs. | proved; hardness open |
| EmptyHexagonsWithCollinearTriples | Holes on conics and cubics with s outliers. A no-4-collinear set with no 6-hole needs more than n(log log n)^c ordinary lines and at least ⌊n/30⌋ collinear triples. | proved; 6-hole question open |
| EmptyPolygonsAsBandsUnderDuality | A k-hole corresponds to an envelope band in the dual. Dual faces correspond to line separations, not to holes. | proved |
| FourRichLinesOverFiniteFields | The finite-field analogue of #101 fails in every characteristic, e.g. (x, x⁴) has ~q²/24 four-point lines and no 5 collinear. | proved |
| ErdosHundredOneCurvesAndEuler | Sets on a curve of bounded degree have O(n^{11/6}) four-point lines. Bounds: t₄ ≤ (C(n,2)−3)/7 over ℝ, t₄ ≤ n(n−3)/12 over ℂ. | proved modulo cited theorems; #101 open |
| ErdosGyarfasBarrierForFourPointDistancePatterns | #135 sets span ≥ 5(n−1)/6 distances. Colouring-only arguments stop at 5n/6. Finite-field arguments stop at n^{3/2}. | proved |
| ProjectiveInvarianceAndTheDualityTable | Characterises which 4-point conditions are projectively invariant, gives the tally barrier, and tabulates every item. | proved / table |

## Open questions
- The 6-hole question for sets with no 4 collinear.
- Erdős #101 over ℝ and ℂ.
- Is the number of distances in #135 sets superlinear?
- Big-line-big-clique (7, 4) and (6, 5).
- ∃ℝ-hardness of recognising visibility graphs of no-4-collinear sets.

## Credits
The cited authors are credited in each package. Prepared with AI assistance.
