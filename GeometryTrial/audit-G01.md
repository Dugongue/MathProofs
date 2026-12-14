# Independent check and replacement result for G01

Checked source SHA-256 E34C868993728E444E72E0BF65610669E40659D58072B3CC737C84D709232D1E.

**F0, P0 conservative, T1 restricted.** Retract the claimed original forward transfer. The replacement below proves a narrower promise transfer. I keep P out of a strict score because the angular promise has no demonstrated hard source and this gives neither a new hardness case nor an obstruction to the whole route. The fixed-slit obstruction is valid but immediate from Jordan separation.

## Defect

The opposite of direction θ−π−ε is θ−ε modulo 2π. More importantly the crossing direction in the original proof is reversed. In coordinates v=(0,0), t=h(cos δ,−sin δ), q=r(cos φ,sin φ), with 0<δ,φ<π, the segment tq crosses the base line at

    x = hr sin(φ+δ)/(h sin δ+r sin φ).

For the original δ=π−θ+ε, this is **positive** when 0<φ<θ−ε. For a square take the opposite corner, φ=π/4 and θ=π/2. Every permitted ε gives a crossing in the interior of the base for sufficiently small h. The segment from this point to the opposite corner lies in the square, giving an unintended visibility. This disproves the construction, without establishing nonexistence of some other realization of H. Simply reversing the sign of ε fails too.

## Replacement theorem under a stronger promise

Let C be an oriented Hamiltonian cycle of G. Mark all its sides, or all except one specified side. Form H by adding a fresh degree-two vertex for each marked side, adjacent to the endpoints of that side. No coordinates are needed to perform this transformation.

* Every realization of H by a simple polygon gives a realization of G with boundary C up to reversal. No general position is required for this implication.
* Conversely assume there is a general-position realization P of G with boundary C satisfying the following condition at each initial vertex v of a marked side vu. Take the ray vu at angle zero and measure angles through the interior of P up to the predecessor ray at angle θ. Let α be the least positive angle to any visible old vertex other than u. Require **α>θ−π**. Then H has a simple polygon realization.

The minimum exists because the predecessor is visible, and no positive visible angle exceeds θ. The condition is automatic at strictly convex vertices. At reflex vertices it forbids a sector of visible directions adjacent to the outgoing edge. In particular omitting one edge allows any general-position polygon whose only possible reflex vertex is the specified initial vertex of the omitted edge.

### Reverse implication

The two boundary neighbors of each new vertex are prescribed by its degree. With all sides marked these incidences force the entire boundary. With one side omitted the forced path visits every vertex of H so its endpoints must be joined. Triangulate the polygon using all its vertices and no additional ones. Collinear straight boundary chains can be compressed, then restored by subdividing incident triangles. There are no diagonals incident with a degree-two tip, so the tip belongs to a single genuine ear triangle. Removing these ears leaves a simple polygon with boundary C. Each removed triangle attaches to the remainder only through its base. Any segment joining retained vertices that visited the triangle off the base would have to meet the base in two distinct points. The segment would lie on the base line, impossible. This proves preservation of old visibility.

### Forward implication

For each marked side assign a tip to its initial vertex, so no vertex receives two assignments. Choose, independently at those vertices,

    max(0, π−α) < δ < min(π, 2π−θ).

Such δ exists by the hypothesis and 0<θ<2π. Place the tip t at distance h and angle −δ from v and attach the exterior ear on base vu. The added sector at v has angle δ strictly less than its available exterior angle. The sector at the opposite endpoint tends to zero with h. Thus at every vertex the two possible added sectors lie strictly apart in the exterior angle except at the vertex itself. The entire triangle lies in its sector as viewed at either endpoint. Disjoint small vertex disks have the original polygon locally equal to its wedge. On the trimmed edge interiors the triangle lies within h of the base and the original polygon is locally on the opposite side. Compactness and positive separation of nonincident edges show that all the additions simultaneously give a simple polygon Pₕ for sufficiently small h. The base argument above preserves all old visibility.

A visible segment from t to a point outside its triangle must meet [v,u]. Consider a sequence h→0 and targets q tending to an old vertex w outside {v,u}. If these segments are visible along the sequence, the limit vw lies in P because Pₕ lies within distance h of the closed set P. Its angle φ therefore lies in [α,θ]. It cannot equal π by general position. If φ>π the targets eventually lie on the same strict exterior side as t. If φ<π the crossing formula applies to their actual angles for all sufficiently small h. Since δ+φ>π and δ+φ<2π the crossing abscissa is strictly negative. Neither case allows visibility. This excludes all unauthorized old vertices and all tips assigned to vertices other than v and u. A different tip assigned to u has base uw with w≠v. Apply the same argument from that tip, since t tends to v outside {u,w}. There are no two tips assigned to v. Finiteness now gives a common small h for every exclusion. This proves the replacement.

### Scope and overlap check

The graph-only question is unresolved here. The stipulated angular restriction could make the ordered subproblem easy. There is no reduction to the restricted ordered problem. Searching for visibility graph recognition with supplied Hamiltonian cycle, degree-two ears, forcing the boundary and spike reductions found no prior match for this angular promise. Compare the [ordered formulation](https://topp.openproblem.net/p17), [the 2026 graph-only catalogue](https://codingthrust.github.io/problem-reductions/open-questions/simple-polygon-visibility-recognition.html) and [the hardness results for other visibility models](https://arxiv.org/abs/1804.05105). These checks are provisional and do not establish priority.
