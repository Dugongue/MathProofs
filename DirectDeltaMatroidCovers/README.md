# Direct proof of the complementary delta-matroid cover theorem

Let $R$ be a Boolean fiber on a finite cube, and assume delta exchange for $R$ and for its complement. Then every even-neighbor component of either fiber is an even delta-matroid. The component of each feasible tuple is a cover in the sense of Kazda, Kolmogorov and Rolínek. Every distance-two pair in the same component has a path contained in a face of dimension at most three. [Cover definitions](https://arxiv.org/pdf/1602.03124#page=5)

## Cut synchronization and boundary exchange

An even-neighbor step consists of two cut edges of the cube through a vertex of the opposite color. A cut edge changes a single coordinate and changes color. Call a vertex a boundary vertex if it has a cut neighbor. If two same-color boundary vertices at distance two have no three-face witness, their entire square is monochromatic. Exchange forces their outgoing cut directions to agree. Translating both vertices along any such direction preserves the absence of a three-face witness. In particular neither of the two separating coordinates can be used anywhere in a cut walk starting at the first vertex. This proves the bridge and also gives the following criterion. If a cut walk from the first vertex changes one of their separating coordinates, the pair must have a three-face witness. [Cut synchronization](Bridge.md)

The direct exchange argument concerns two same-color boundary vertices $x,y$ at distance four and any prescribed coordinate $a$ where they differ. Normalize them to the empty set and $abcd$. Suppose no double flip of the form $a j$, with $j$ one of $b,c,d$, gives a boundary vertex of their color. Each of $ab,ac,ad$ then either has the opposite color or is cut-isolated. Group by the number of cut-isolated candidates. For each of the four possibilities, ordinary exchange forces a contradiction with the available cut neighbors of the endpoints. The proof displays the exchange directions and all their allowed candidates. [Four-case boundary proof](Boundary.md)

## Exchange in an entire component

Join two vertices by a move when they are at distance two and lie in the same even-neighbor component. This graph has exactly the original components. Fix a shortest walk between vertices $x,y$ in this graph. Adjacent moves cannot share a coordinate: if the same two coordinates are changed twice, delete both moves. If they share exactly one, their endpoints are at distance two in the component, and they already admit one move.

Two adjacent moves on disjoint coordinate pairs give endpoints $u,v$ at distance four. For any of these four coordinates $i$, the boundary lemma gives a same-color boundary vertex $w$ at distance two from $u$, changing $i$ and one other coordinate from the endpoint difference. The cut path from $u$ to $v$ necessarily changes $i$. By cut synchronization, $w$ is in this component. It is at distance two from $v$, so the two moves can be replaced by $u,w,v$. This moves any chosen coordinate into the first move.

If a coordinate occurs twice on the shortest walk, repeatedly move its later occurrence one step left until it is next to the earlier one. Shortestness is preserved by each replacement, and the two adjacent moves would then admit a shortcut. Thus every differing coordinate appears once, and every other coordinate appears zero times. Slide any specified differing coordinate into the first step. Its partner is also in the endpoint difference. This is even exchange. Each component has constant parity because every move changes two coordinates. It contains all tuples reachable from each of its vertices and lies entirely within its fiber, so it satisfies all three conditions of a cover.

The same proof with three-face witnesses as moves only needs exchange through distance four. In the sole boundary subcase using a distance-six pair, the two witnessing faces supply an extra opposite-color vertex that gives the same implication at distance four. The written strengthening is included in the boundary proof. The Lean theorem assumes the two full exchange axioms. [Short-witness strengthening](Boundary.md)

## Lean theorem

The standalone Lean source proves `CoverDirect.complementary_component_covers` and `CoverDirect.complementary_cover_and_bridge`. The hypotheses are ordinary delta exchange for a predicate on finite sets and ordinary delta exchange for its complement. The conclusion constructs the two systems of component covers, proves parity and even exchange, verifies all cover conditions, and gives the three-face bridge for either color. The formal proof handles the four cases by instantiating the two exchange axioms at the vertices in the written argument and simplifying the resulting set identities. [Complete Lean proof](FormalProof.md)

The cover can be found by graph search on an explicit list of feasible tuples. Thus the result supplies the edge-CSP algorithm for the all-exchange branch of the arbitrary-arity read-two shortlex dichotomy. [Polynomial-time feasibility for efficiently coverable relations](https://arxiv.org/abs/1602.03124)

