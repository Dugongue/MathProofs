# Empty polygons as bands under point–line duality

Status: **informal, not independently audited.**

## Statements

Use the standard polarity p = (a, b) ↦ p* : y = ax − b. For a finite set X let L_X and U_X be the lower and upper envelopes of the dual lines, and let B(X) be the band between them.

- **Proposition 1.** q ∈ conv(X) ⟺ the line q* stays inside the band B(X), i.e. L_X ≤ q* ≤ U_X everywhere.
- **Corollary 2.** X ⊆ P is a k-hole (strictly convex, closed-empty) ⟺ every line of X* carries a piece of positive length of the envelope of X*, and every other line of P* leaves the band B(X). "No ℓ collinear" becomes "no ℓ concurrent". So the open ℓ = 4 empty-hexagon question becomes a question about 6-line bands in arrangements with only double and triple points.
- **Proposition 3.** Faces of the dual arrangement correspond to line separations of P, not to holes. A convex n-gon has C(n, k) k-holes but its dual arrangement has at most C(n, 2) + n + 1 faces, so holes cannot be matched to faces (k = 3 already fails for n ≥ 7).
- **Remark 4.** The dual needs one distinguished point, the dual of the line at infinity. Without it convex position cannot be expressed, since all 4-point sets in general position are projectively equivalent.

| Statement | Status |
|---|---|
| Proposition 1 (hull membership = band containment) | proved (elementary; folklore in substance) |
| Corollary 2 (exact dual of k-holes) | proved |
| Proposition 3 (holes ≠ faces; faces = separations) | proved |
| Remark 4 (a chart is needed) | proved |

## Relation to the Δ = 3 theorem and projective duality

This package corrects one item of the motivating text. That text proposed a "dual face statement (k-gon faces in arrangements with only double/triple points)" as the dual of the hole problem for sets with no 4 collinear points. Projective duality does swap "no 4 collinear" and "no 4 concurrent", as the Δ = 3 theorem's Theorem B does for realisability. But holes are affine objects, and their exact dual is the band condition of Corollary 2. Faces of the dual arrangement encode separations by lines, the objects of k-set theory, which is a different extremal problem. The Δ = 3 completeness theorem is about deciding realisability and says nothing about either.

## Prior art

The vertical-order property of this polarity and the envelope/hull correspondence (upper envelope of dual lines ↔ lower hull) are textbook material in computational geometry. The face/separation correspondence is likewise standard. What is recorded here is the exact dual of *closed-empty strictly convex* k-holes and the explicit counting obstruction to a hole–face correspondence. We do not claim novelty beyond this precise formulation.

## Open questions

- Is there a useful arrangement-side proof technique (sweeps, zones) for the band form of the ℓ = 4 hexagon question?
- Faces with only double and triple points (dual of no 4 collinear): which k-gon face statements are true for such arrangements? These questions are separate from holes and are not studied here.

## Credits

Informal mathematics; companion to `EmptyHexagonsWithCollinearTriples`.
