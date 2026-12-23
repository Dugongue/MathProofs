# Strong colouring by two partitions and small palettes

The [strong colouring conjecture](https://mathworld.wolfram.com/StrongChromaticNumber.html) asks whether a graph of maximum degree $\Delta\ge1$, partitioned into blocks of at most $2\Delta$ vertices, always admits a proper $2\Delta$-colouring rainbow on each block. We give a sufficient condition at the conjectured bound. The general conjecture remains open here.

## Graphs with groups

**Theorem 1.** Fix $d\ge1$. Suppose the vertices of a finite simple graph can be partitioned into groups of size at most $d$ so that each vertex has neighbours outside its own group in at most two other groups. Then every partition into blocks of size at most $4d$ admits a proper $4d$-colouring rainbow on each block.

In particular the conjecture holds for this class when $\Delta=2d$. The groups can be chosen independently of the blocks. Different vertices of one group can see entirely different pairs of groups. Edges within groups are arbitrary. For example, one may replace each vertex of any disjoint union of paths and cycles by $d$ independent vertices and put all edges between consecutive groups. This includes chains of arbitrarily many overlapping complete bipartite graphs of order $2d$ with maximum degree $2d$.

**Proof.** Split each block into at most four pieces of size at most $d$. Represent each vertex by an edge between its group and its piece, using a bipartite multigraph. By König's edge-colouring theorem assign indices from $1$ through $d$ so that they are distinct in each group and each piece.

Each index occurs at most four times in a block. On vertices of one index every vertex has degree at most two, because each other group supplies at most one neighbour and the vertex's own group supplies none. Use the degree-two strong four-colouring theorem of [Heddon, Theorem 1.2](https://hexagonmath.org/pdf/2612.03958v1) separately for each index, padding short blocks with isolated vertices. Disjoint four-colour palettes give the result. $\square$

For path and even-cycle blow-ups this proof can be made elementary. The graph on one index is a union of paths and even cycles. Split its edges into matchings $M,N$. Split each padded four-block into two pairs, forming a perfect matching $P$. A two-colouring of $P\cup M$ gives two vertices of each colour per block, since alternating cycles are even. Within each colour the only remaining edges belong to $N$. Two-colour these together with the matching pairing the two same-coloured vertices per block, again possible by even cycles. The two bits give the required four colours.

## A criterion allowing edges between layers

The following generalization lets us use both sides of the bipartite representation to control neighbourhoods. It also allows edges to earlier layers that are unrestricted in their distribution. Fix a partition into blocks and a partition of those blocks into ordered layers. Work with the graph $G$ obtained by deleting all edges internal to blocks. These edges will be handled by the rainbow requirement.

Use disjoint palettes $P_1,\ldots,P_m$ of sizes $b_i\in\{2,4\}$ with $\sum_i b_i=2\Delta$. Each vertex $x$ has a set $I_x$ of permitted palette indices. In each layer take two partitions of its vertices, into rows and columns. A cell means a whole row or a whole column. Order each row and each column independently. Let $p_x$ and $q_x$ count the vertices preceding $x$ in its row and column, respectively. Let $e_x$ count neighbours in earlier layers.

**Theorem 2.** The following conditions suffice for a proper colouring rainbow on each block, with the colour of $x$ in a permitted palette.

1. At every $x$ we have $p_x+q_x+e_x<|I_x|$.
2. In every block the vertices permitting index $i$ can be covered by $b_i$ cells.
3. For each $x$ and $i\in I_x$, consider the same-layer neighbours of $x$ permitting $i$, excluding those in its row or column. They can be covered by $b_i/2$ cells.

Only upper bounds on the numbers of cells are intended. The sets of cells can vary with the vertex and the index. For odd $\Delta=2d+1$ one can use $d$ palettes of four and one palette of two. The smaller palette imposes the tighter cover requirements only where it is permitted.

**Proof.** Process layers in order, assigning indices. Remove from $I_x$ every index already used by an earlier neighbour. At least $1+p_x+q_x$ choices remain. We show that we can assign distinct indices within each row and within each column.

Again vertices represent edges in the bipartite multigraph of rows and columns. Each end prefers earlier edges in its given order. Consider one remaining index and all unassigned edges listing it. Take a stable matching among these edges, allowing parallel edges and ranking any available partner edge above being unmatched. To see existence, have free rows propose successively along their most preferred untried edge. Each column retains its favourite proposal so far, releasing any previous one if necessary. The process terminates, and each unchosen edge was either passed over in favour of a better final row partner or rejected in favour of a better final column partner.

Assign this index to the matched edges and remove it from consideration. Each unassigned edge losing a choice also loses at least one predecessor among unassigned edges at its ends, by stability. Thus the strict inequality between available choices and the sum of the remaining predecessor counts persists. When all indices have been processed no edge remains unassigned.

For each index $i$ every cell now supplies at most one vertex. No edge between layers joins two vertices assigned the same index. By conditions 2 and 3 its blocks have size at most $b_i$ and its graph has maximum degree at most $b_i/2$. For $b_i=4$ apply the same degree-two theorem as before. For $b_i=2$ the graph is a matching, and adding a matching of block pairs results in a bipartite graph. Colour each index using its own palette. This proves the theorem. $\square$

When there is just one layer, every vertex permits every index and all cells have size at most $m$, the required orders in condition 1 are automatic. Properly edge-colour the incidence multigraph with $m$ labels. Order rows by increasing label and columns by decreasing label. An edge of label $j$ has at most $j-1$ row predecessors and $m-j$ column predecessors. This also recovers Theorem 1 directly.

For a list version with all palettes of the four-colour type, replace them by disjoint colour pools of any size and allow a vertex to list a different set of at least four colours in each permitted pool. The index argument is unchanged and Heddon's list theorem supplies the final colourings.
