# Counting graph isomorphisms by transport along matchings

Given two finite simple graphs with integer vertex colors, compute the number of color-preserving isomorphisms and return one if the number is positive. Uncolored graphs use one color. Distinct colors for the two sides of a bipartite graph enforce side preservation.

**Theorem.** Contract same-color twins once and refine colors to stability as below. If every pair of cells is empty, complete, a perfect matching or the complement of a perfect matching, exact counting and witness recovery take deterministic polynomial time. This includes the graph inside each cell, with complementation relative to the complete simple graph. Neither the number of cells nor their sizes need be bounded.

More generally, join cells linked by a matching or complementary matching. Within each resulting block, retain only the distinguished matching edges, including those inside individual cells. Call their connected components *pieces*, counting isolated vertices. A block is active if some cell in it meets a pair outside the four cases of the theorem. Put a constraint edge between any two distinct active blocks sharing such a pair. The algorithm is polynomial for each fixed bound on both

* the number of pieces in each active block, and
* the induced width of the elimination order on this constraint graph.

Inactive blocks may have arbitrarily many pieces. The general algorithm is exact without either bound. Domain construction and elimination can then be exponential.

## Reduction and proof

Two vertices of the same color are twins when their adjacencies agree outside the pair. Equivalently, their transposition preserves the colored graph. This defines an equivalence relation, since conjugating two transpositions sharing a vertex supplies the third. Each class induces a clique or an independent set, and every pair of classes has uniform adjacency. Contract each class to a vertex with its original color, size and internal edge bit, using zero for singletons. Every isomorphism of the resulting colored graphs lifts in exactly

$$
\prod_{P} |P|!
$$

ways, over the classes of the source. Pairing vertices in index order gives one lift.

At each refinement round replace each color by the pair consisting of its old value and its sorted list of neighbor colors. Use common names across both graphs. Any discrepancy in color multiplicities certifies zero. As old colors are retained, stopping when the number of colors ceases to grow yields matching cells and matching neighbor counts per cell. All steps preserve the entire isomorphism set of the contracted graphs.

For a nonuniform pair of cells of equal size, if the degree across the pair is one, mark its edges. If the number of missing neighbors per vertex is one instead, mark its nonedges. Break ties in favor of edges. The same rule within a cell excludes the vertex itself. Stable neighbor counts and equal sizes make the marks a perfect matching in either case. In each graph, a vertex in one of these cells now has a unique marked neighbor of the specified opposite color. Membership in a block of linked cells means that a path of these maps exists between any two cells there. Consequently each piece touches every cell of its block.

Choose an anchor in a piece, in the first cell of the block. Trying each vertex of that color on the other side determines all possible maps of the piece. Follow marked links, respecting colors. Reject inconsistent returns or collisions. Any surviving map is onto a target piece because its image is connected and closed under all marked links. The inverse preserves the links as well. Each map occurs exactly once, since the image of the anchor determines every other image.

In an inactive block, all remaining adjacency information follows from the marks and colors. Take the pieces in order, count the maps to still unused target pieces, and keep any one for a witness. Multiply the successive counts, returning zero when a count vanishes. To justify this greedy step, two possible target pieces are interchangeable by composing the two maps through the source piece. Exchanging the targets via this bijection and its inverse preserves the entire target graph, since all cross-piece pairs in this block have the uniform values determined by their colors away from the marks. Outside the block all relevant cell pairs are uniform. Hence every current choice has the same number of completions, even when that number is zero. Equal cell sizes ensure that a completed injection covers the block.

In each active block, enumerate all combinations of piece maps with disjoint images, testing internal adjacency at each extension. This produces a domain of exactly the valid block bijections. An empty domain certifies zero. For each constraint edge, allow precisely the pairs of domain values preserving the whole rectangular adjacency array between the blocks. All other interblock pairs are uniform by construction. Thus the residual isomorphisms are in bijection with satisfying assignments. Give all assignments zero cost and eliminate the variables. For each assignment on the remaining neighbors of a variable, sum over its possible values the product of the incident constraint indicators and previously computed counts. The summands partition the extensions by the eliminated value. Saving one positive choice per attainable row reconstructs a witness in reverse order. Multiplying the resulting count by the inactive factors and twin factorials proves the formula.

## Accounting

In a block with first cell size $k$ and $t$ pieces, there are at most $k$ choices per anchor. Enumerating options for the separate pieces takes polynomial time. Only active blocks combine options exhaustively, visiting at most $1+k+\cdots+k^t$ partial choices per block. The assignment determines all images in the first cell and conversely, so the final domain size is at most $\min(k!,k^t)$. The pair tables require at most the product of the two domain sizes in adjacency comparisons of polynomial cost.

Let $D_i$ be the domain of variable $i$ and $S_i$ its remaining neighbors at elimination, making those neighbors pairwise adjacent before continuing. The count reported as `work` is exactly

$$
\sum_i |D_i| \prod_{j\in S_i}|D_j|.
$$

Compilation, table construction, per-row operations and verification have separate costs. The supplied engine chooses the smallest current bag product with an index tie-break. Width means $\max_i |S_i|$ for this order. With at most $b$ pieces per active block and width $w$, the displayed sum is at most $n^{1+b(w+1)}$ for $n\ge 1$ original vertices per graph. Counts of partial assignments have polynomial bit length since even independent block permutations contribute at most $n!$ possibilities. This proves the stated polynomial bounds.

## Executable checks

Use Python 3.11 or later. Put the `graphs.py` module extracted according to `EngineArithmetic/Source.md` on the import path, then run `python graph_iso.py` with assertions enabled. The module exposes

~~~python
from graph_iso import solve, verify
A = [[0, 1, 0], [1, 0, 1], [0, 1, 0]]
result = solve(A, A)
assert result["count"] == 2 and verify(A, A, result)
~~~

For two graphs use `solve(A, B, colors_a, colors_b)` and `verify(A, B, result, colors_a, colors_b)` with symmetric zero-diagonal binary adjacency matrices and one integer color per vertex. A positive witness lists the target index of each source vertex, starting at zero. Verification recompiles the reduction, replays the residual count with the engine's separate table checker and tests the lifted witness on the original inputs. It shares the reduction code with the solver. Early rejections carry a null certificate and are checked by recompilation.

The included tests compare all 4,166 ordered pairs of labeled graphs of equal order zero through four with permutation enumeration. Further checks include these families.

* Three cells of size 64 are linked in a triangle by two identity matchings and a cyclic shift. Isomorphisms conjugate the shift in the first cell. Shifts by one and three give 64 maps, since the first image determines the rest along a full cycle. Shifts by one and two give none, since the second shift has two cycles. Two zero shifts give $64!$ maps.
* Replace each vertex of the alternating two-color cycle of length eight by ten independent twins. Four rotations and four reflections preserve colors, giving $8(10!)^8$ maps. The engine examines 600 bag assignments, from two domains of size 24. A changed count in an elimination table fails verification on the original cycle.
* Three cells of size four have consecutive bipartite links given by offsets zero and one modulo four. The closing link uses offsets zero and one in one graph and zero and two in the other. Color refinement leaves the same three cells. The closing links are a cycle of length eight and two disjoint cycles of length four, so no color-preserving map exists. Elimination confirms zero after 14,424 bag assignments.

