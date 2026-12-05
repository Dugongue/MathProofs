# A proof of complementary covers by local exchange

Let a Boolean coloring of a finite cube have two output fibers. If both fibers satisfy delta-matroid exchange, then **every even-neighbor component of either fiber is an even delta-matroid**. In particular the component of a feasible tuple is a cover of that tuple. Every two vertices of a component at Hamming distance two also have an even-neighbor path contained in a face of dimension at most three.

The proof only uses ordinary exchange between same-color pairs at Hamming distance at most four. For coverability as defined for delta-matroids, apply it when both full fibers satisfy exchange. [Definitions of even neighbors and covers](https://arxiv.org/pdf/1602.03124#page=5)

## Short moves and their two rewrite rules

An even-neighbor step changes two coordinates and factors through a cube vertex of the opposite color. An even-neighbor component can therefore be read from the paths along bichromatic edges of the cube, restricted to one color and parity. A **short move** joins same-color vertices at distance two when such a path exists in a face with at most three free coordinates. The graph of short moves has the same components as the original even-neighbor graph. Its edges expand to even-neighbor paths, and every original edge is already a short move.

Each short move can be witnessed by a two-edge alternating path with coordinate word $ij$ or a four-edge alternating path with word $kijk$, where $i,j,k$ are distinct. In fact, if either intervening vertex of the base square has the opposite color, use two edges. Otherwise the base square is monochromatic. A simple alternating path in a face on $i,j,k$ must leave at one endpoint in direction $k$ and return at the other in that direction. The other two vertices of the base square have cut degree at most one in the face. On the translated square the path can therefore take the two-edge route via one of its middle vertices. This proves the coordinate-word characterization.

The two local rules are these.

1. If adjacent short moves overlap in their changed coordinates, their endpoints either coincide or are joined by one short move. The direct structural proof establishes the stronger three-face bridge for any two same-component vertices at distance two. It synchronizes a cut path from one endpoint with its translate from the other. [Structural bridge](Overlap.md)
2. If the changed pairs are disjoint, choose any coordinate among the four. Replace the two moves by two short moves with the same endpoints and put the chosen coordinate in the first move. The proof translates both witness paths to start at the zero vertex and normalizes coordinate names by first occurrence. At most six coordinates occur. For each shape, exchange on pairs at distance three or four supplies local implications whose contradiction certifies the rewrite. [Shape proof](CasesQW.md) · [Symbolic proof checker](CaseCertificate.md)

The shape check uses clauses over symbolic colors of vertices. It does not enumerate the Boolean functions on the cube. It proves all 108 two-move cases, including overlap as an independent check. One hundred close by unit propagation. The other eight use 23 additional clauses, each justified by unit refutation under its negation. For a separate kernel check, compact contradictory subsets for all 108 cases are recorded as propositional theorems in Lean. [Kernel-checked clauses](SymbolicCores.md)

There is also a shorter proof for full delta-matroid fibers. Combine synchronization with a local boundary lemma for distance-four pairs. Its 44 normalized cases close by unit propagation alone. The stronger result using only exchange through distance four is sharp for each component property, as shown by the four-coordinate relation with feasible masks 0, 6, and 15. [Boundary exchange proof](BoundaryExchange.md) · [Sharpness example](CasesQW.md#sharpness)

## From two moves to a whole component

Take a shortest walk in the short-move graph from $x$ to $y$. Adjacent changed pairs are disjoint by rule 1. If a coordinate appears twice, choose two consecutive occurrences. Use rule 2 to move the later occurrence left one step at a time. Every rewritten walk remains shortest. In particular its adjacent moves still have disjoint changed pairs. Eventually the later occurrence becomes adjacent to the earlier one, a contradiction. Hence each coordinate in the walk occurs once. Those coordinates are exactly the coordinates where $x$ and $y$ differ.

Choose any coordinate in which $x$ and $y$ differ. Rule 2 moves it to the first step. Its partner also differs between $x$ and $y$, and the new vertex is in the same component. This is even exchange. If $x,y$ differ in exactly two coordinates, the shortest walk consists of one short move, proving the bridge property again. Both requested six-face conclusions follow in particular.

The Lean assembly proves even exchange, parity, and the bridge for arbitrary cubes from the two rewrite rules. It also proves a separate interface taking the original two properties on faces of dimension at most six as hypotheses. The abstract shortest-walk formalization proves that the number of flips of each coordinate is one or zero according as the endpoints differ there or agree. The reduction from cube witnesses to the symbolic clauses is given in the written proof. [Lean local-to-global source](LeanProof.md)

## Consequence for read-two shortlex

Choosing the component as the cover gives an even delta-matroid that contains every tuple reachable by even-neighbor moves and adds no tuple outside the fiber. Breadth-first search computes it in polynomial time from an explicit tuple list. Substituting prefix pins preserves exchange in both fibers since pinned coordinates never differ between two surviving tuples. Thus Boolean edge-CSP feasibility over these fibers, including all prefix trials, takes deterministic polynomial time by the coverability algorithm. Scanning lengths up to the supplied input length and then testing the next bit in order recovers the shortlex representative. This supplies the all-exchange branch of the arbitrary-arity dichotomy. A common Schaefer operation supplies the other polynomial branch. If both tests fail, the accompanying read-two construction proves completeness for exact shortlex under polynomial-time metric reductions with a supplied representative. [Coverability algorithm, Theorem 11](https://arxiv.org/abs/1602.03124) · [Fixed-family hardness](Hardness.md)

