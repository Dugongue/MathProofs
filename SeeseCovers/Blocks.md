# A uniform bound on the internal complexity of most blocks

All partitions, matrices and transductions are as in [Theorem 1](Transversals.md). In particular the host is nonuniversal for ordinary vertex-set MSO with fixed finite copying and unary parameters. A matrix $M$ has supplied partitions $\mathcal P,\mathcal Q$ on its two shores. We name each part by an arbitrary unary transversal. Call $M[P,Q]$ a block.

**Theorem 2.** There is a constant $r$ such that the graph on the part names joining $P$ to $Q$ whenever their block has more than $r$ distinct rows or more than $r$ distinct columns has uniformly bounded treewidth.

There is no hypothesis on ladders, on widths of strips, on the number of parts, or on their sizes. The conclusion concerns the number of distinct words in a block. The number of different row words on an entire strip can be arbitrarily large.

## Ordered arrays

We use the following observation. Suppose for arbitrarily large $n$ one can choose distinct parts $P_1,\ldots,P_n$ and distinct parts $Q_1,\ldots,Q_n$ and points
$$
 x_{ij}\in P_i,\qquad y_{ij}\in Q_j .
$$
Suppose $M(x_{ih},y_{\ell j})$ depends only on the comparisons of $h$ with $j$ and $\ell$ with $i$, the same table of nine bits for arbitrarily large arrays. Then the nine bits are equal.

Here are the details of the order argument. A family of points in each of many disjoint source parts giving arbitrary long chains of cuts on the same marked target points would give universality. For definiteness suppose there is a point for each cut between successive targets, giving a fixed bit on the left and its opposite on the right. One extra source part, using its cut points marked separately, orders the targets by inclusion of their traces, reversing the convention if needed. In every other source part mark arbitrary cut points. The first target with the right bit at a marked cut is now definable. This permits arbitrary neighbor sets on the targets omitting the first one. We obtain every bipartite graph on source part names and target points. In particular the vertex-edge incidence graphs encode every graph by sharing edge objects. No order is assumed in the input.

Fix a strict comparison of $\ell$ with $i$. Take a single extreme $\ell$ and many $i$ all on the required side. If the two strict comparisons of $h$ with $j$ give different bits, take the $y_{\ell j}$ for even $j$ as targets and the $x_{ih}$ for odd intervening $h$ as cut points. This is exactly the preceding encoding. The targets must be distinct because the cuts distinguish them. If the strict comparisons give the same bit but equality gives a different one, the points $x_{ij}$ already detect individual targets by the exceptional bit, which gives the same encoding directly. Thus all three bits for this fixed strict comparison are equal. Interchange the roles to obtain the same assertion with the other comparison fixed and strict. The four strict-strict entries link these equalities, so eight entries agree.

If the remaining entry differs, in each $Q_j$ mark all $y_{\ell j}$ of the array. For each $x_{ih}$ there is a marked target with the exceptional bit in exactly the part $Q_h$. Indeed only $\ell=i$ and $j=h$ can give that bit. By marking the $x_{ih}$ for desired pairs we again encode arbitrary bipartite graphs on part names. This proves the observation. Repetitions of a point within one part are harmless, since any distinction used in a marking is witnessed by different traces.

## Lifting a fixed matrix pattern

For any fixed finite matrix $H$ the following implication holds. If arbitrarily large complete rectangles of parts have a copy of $H$ in each block, one can find arbitrarily large rectangles with **one list of rows per row part and one list of columns per column part** reproducing $H$ simultaneously in every block.

Indeed, choose witnesses $x_{ij}^u,y_{ij}^v$ at each cell with $u,v$ indexing the rows and columns of $H$. Thin to arbitrarily large arrays on which for every $u,v$ the entries $M(x_{ih}^u,y_{\ell j}^v)$ depend only on the two comparisons above. This uses just finite Ramsey on pairs. Color each choice of two row indices and two column indices by the whole finite table of these entries using those indices in their various roles. Fix enough rows for pair Ramsey with the table colors. Thin the columns by pair Ramsey with the vector over row pairs as color, then thin the rows. Reserve a larger index on either side to handle equalities by padding. Pass to fixed tables along a subsequence. The observation gives equality of all nine entries for each $u,v$, with their common value $H(u,v)$. Taking any one column index for the row witnesses and one row index for the column witnesses now proves the implication.

## No common set of many distinguishable columns

We recall the [common-column argument](../SeeseBranching/Contacts.md). There is a bound $m$ such that no $m$ different row parts distinguish the same $m$ individual columns, meaning that in each part all their column traces are pairwise different.

Otherwise fix as many row parts as needed, starting with sufficiently many common columns in any external order. In one part choose a row distinguishing each pair of columns. By pair Ramsey make the ordered pair of endpoint bits constant, with the two bits different. By triple Ramsey the bits at a column strictly to the left and strictly to the right of the witnessing pair are each constant. Repeat for the prescribed parts on the same shrinking list. The initial length may be chosen by composing the finite bounds backwards.

Use disjoint successive pairs of columns. If the exterior bits agree, the endpoint with different bit gives a singleton detector when one such endpoint per pair is retained. If they differ, keep the endpoint carrying the right bit to obtain cuts. To make the choice of endpoint simultaneous, first thin the parts to a common table of endpoint and exterior bits by pigeonhole. Then use the common endpoint selection. The singleton or cut encoding from the first section gives universality, a contradiction.

## Proof of Theorem 2

Take the common-column bound $m$. A block with at least $m$ distinct columns contains a submatrix with $m$ distinct columns and at most $\binom m2$ rows, using one witness per pair. If such blocks contained arbitrarily large complete rectangles of parts, finite bipartite Ramsey would give arbitrarily large rectangles with one fixed such pattern. The lifting implication would put the same $m$ distinguishable columns of one column part against $m$ distinct row parts. This contradicts the bound. The transpose gives the analogous assertion for distinct rows. A union of two relations excluding fixed bicliques again excludes a fixed biclique by finite bipartite Ramsey. The resulting exceptional graph is supplied since testing the threshold requires just bounded witnesses. The [sparse graph lemma](../SeeseOverlap/Foundations.md) gives bounded treewidth, proving the theorem.

## Restoring the exceptional blocks

Suppose in addition that $M[P,C]$ and $M[B,Q]$ have uniformly bounded width for all individual parts. Then the matrix agreeing with $M$ on the exceptional blocks and zero elsewhere has bounded width.

For clarity, the incidence graph of points to their part names is a star forest, and the exceptional graph has bounded treewidth. Use [joint interpretation](../SeeseOneSided/Covers.md) to include any fixed choice of colors on these structures. As in the [star argument](../SeeseResidual/Parts.md), a bounded-treewidth graph has a bounded proper coloring in which every two colors induce a star forest. One proof fills the bags of a width-$w$ tree decomposition into cliques and orders vertices by decreasing depth of their highest bag. Later neighbors form a clique of size at most $w$. In reverse order distinguish each vertex from vertices reached by one or two increasing steps in the filled graph. This takes at most $1+w+w^2$ colors. A two-color path on four vertices could neither have an internal minimum nor have two consecutive steps in one direction, an impossibility.

For each two colors the corresponding exceptional blocks form a disjoint union of submatrices supported on stars. A star is contained in one strip of its center, restricted to the other parts on its leaves. Its graph thus has bounded width. The disjoint union has bounded width, and finitely many such supplied relations combine by joint interpretation on tagged copies. This proves the restoration claim.
