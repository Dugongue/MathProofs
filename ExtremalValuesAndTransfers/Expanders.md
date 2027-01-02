# The full bidirected cut gap on one sequence of cubic expanders

Let $\Gamma_r$ denote the metric Steiner-tree integrality gap of the bidirected cut relaxation with at most $r$ terminals, as in the [finite universal metric theorem](Steiner.md). For a finite connected graph $G$ use the unweighted shortest-path metric on **all** its vertices. Write $\gamma_r(G)$ for the greatest ratio over choices of root and between two and $r$ distinct terminals, and $\gamma(G)$ for the maximum with no upper bound on their number.

**Theorem.** There exists a sequence of finite connected simple cubic graphs $G_j$ for integers $j\ge3$, specified independently of any extremizing instance, with girth at least $j$ and edge expansion at least $1/1000$, such that simultaneously for $2\le r\le j$
$$
  \Gamma_r-2^{-j}\le\gamma_r(G_j)\le\Gamma_r .
$$
In particular
$$
  \lim_{j\to\infty}\gamma(G_j)=\sup_r\Gamma_r .
$$
Even restricting the terminals to be pairwise at distance at least $j$ gives the same conclusions. The convergence bound is for a prescribed terminal limit. We give no bound on the terminal count required to approach the unrestricted gap.

The proof uses two different features of the bidirected relaxation. The flow dual controls the number of required nonterminals through the finite universal metric theorem. The primal then controls the price of replacing its high-degree vertices. Neither step needs an upper bound on the number of nonterminals of a given initial instance.

## 1. A simultaneous unweighted metric

Fix $j\ge3$ and $\epsilon=2^{-j-1}$. For each $2\le r\le j$ take the single grid $P_m$ of [the theorem](Steiner.md) with its prescribed mesh for tolerance $\epsilon$, using the least admissible integer $m$. Join grid points whose maximum-norm distance is $1/m$. The graph is connected and its metric is exactly $m$ times that norm. Indeed for endpoints at distance $h/m>0$ divide their segment into $h$ equal steps. Round every point on this segment coordinatewise up to the grid. The subadditivity inequalities still hold, and successive rounded points differ by at most one grid step in each coordinate. The triangle inequality gives the reverse bound.

Join these graphs by identifying their origins. Denote the resulting connected graph by $H$. Each piece is a 1-Lipschitz retract, by collapsing all other pieces to the origin. Consequently the Steiner cost for a terminal choice in the piece is unchanged. Its BCR cost cannot increase since the old arcs and capacities are available. For each $r$ some terminal set of size at most $r$ therefore gives ratio at least $\Gamma_r-\epsilon$ on $H$.

In any graph metric both costs can be evaluated on the edges alone. Replace metric edges by shortest paths and discard redundant edges in the integral problem. For the relaxation route each capacity down its path, adding capacities on shared arcs. This preserves feasibility by the separate unit-flow description. The opposite inequalities are by inclusion.

## 2. Making a subcubic graph

Replace each vertex of $H$ by a cycle of length at least $j$ and at least three times the vertex degree, using the smallest such length. Designate one port per incident edge with at least two intermediate vertices in each consecutive gap. Mark one representative per cycle for terminal placement. Let $C$ be the sum of the cycle lengths. Replace each edge of $H$ by a path of length $L$ between its ports, with distinct interiors. Choose the least integer $L\ge j$ with $8C/L\le\epsilon$. Call the resulting core $K$. It has girth at least $j$, and degrees two and three. Each degree-three vertex has a distinct degree-two neighbor on its cycle, by using the next vertex in a fixed orientation.

For terminals at the marked representatives of distinct vertices, write $A,B$ for the original Steiner and BCR costs on $H$. The corresponding costs on $K$ satisfy
$$
 A_K\ge LA,\qquad B_K\le LB+2C .
$$
Indeed prune a spanning tree of the terminals so no unmarked leaf remains. Each connecting path is then used entirely or not at all, and contracting the cycles gives the lower bound. For the upper bound use the original directed capacities along the paths and give both directions of all cycle edges capacity one. Each individual unit demand is a mixture of simple paths, each visiting any cycle at most once, so the extra capacities suffice.

Since there are at least two distinct marked terminals, $B\ge1$ by any one demand. Since $A/B\le2$ by the cut comparison in the linked proof,
$$
 \frac{A_K}{B_K}\ge\frac AB-4C/L .
$$
The representatives are pairwise separated by at least $L$.

## 3. Expanding the complement

Let $a$ be an integer greater than the number of edges of $K$ plus $j$. At every degree-two core vertex attach one binary tree via one new edge. Its first vertex is at distance one from that vertex, and each new vertex has two children until the leaves at distance $a$. Let $t$ be the total number of leaves. We next connect these by a cubic graph, using each leaf as an edge subdivision vertex.

Take a simple cubic graph $B_0$ of girth at least $j$, edge expansion at least $1/20$, and sufficiently large to select $t$ edges with the endpoint sets of different edges at distance at least $j$. This last requirement follows by greedy selection and a degree-three ball bound. Such graphs exist at arbitrarily large orders. By [Friedman's theorem as stated and proved by Bordenave, Theorem 1](https://arxiv.org/abs/1502.04482), a uniform simple cubic graph has second adjacency eigenvalue below $2.9$ with probability tending to one. Applying its Laplacian to centered set indicators gives expansion at least $1/20$. For each fixed $j$, girth at least $j$ has limiting probability strictly positive by [McKay, Wormald and Wysocka](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v11i1r66). Only existence is used. Choices can be fixed by taking the first suitable labelled graph and edge list in order of size and lexicographic order.

Subdivide the selected edges once and identify their subdivision vertices bijectively with the leaves. Denote the subdivided graph by $B_1$ and the whole graph by $G_j$. It is simple and cubic. A cycle using both the added graph and a tree must traverse $B_1$ between distinct leaves, costing at least $j$. All other cycles meet the girth requirement as well. A pruned minimum terminal tree for marked representatives stays in $K$, since reaching even one leaf costs more than the entire core and any shorter excursion lies in a pendant tree. The same applies to shortest paths between marks. The BCR value cannot increase under inclusion. Thus all the required ratios survive.

## 4. Uniform expansion

For any cut of $G_j$ let $b$ count crossing edges. Choose the side $S$ containing at most half of the original vertices of $B_0$, regardless of its total size. Let $p$ count its original vertices, $l$ its leaves in $B_1$ and $u$ its new tree vertices other than leaves. Then
$$
 p\le20b,\qquad l\le p+b,\qquad u\le l+b.
$$
The first follows because every crossing original edge accounts for a distinct crossing edge after subdivision. For the second, selected edges are disjoint, and any leaf without an original endpoint in $S$ contributes a crossing edge. For the third, the $2u$ child edges have distinct children, at most $u+l$ in $S$.

The number of degree-two core vertices in $S$ is at most $u+b$ using their first tree edges. The number of degree-three core vertices in $S$ is at most $u+2b$ by the distinct neighbors from §2. Consequently
$$
 \min(|S|,|S^c|)\le |S|\le p+l+3u+3b\le 110 b .
$$
This proves the asserted expansion with room to spare. The two approximations lose at most $2\epsilon$, and the upper bound is by the definition of $\Gamma_r$. Taking each fixed $r$ in the lower bound and then the supremum proves the limit. The same proof applies when the terminal sets in the maxima are restricted to the indicated separated ones.

In fact one can compute the lower witnesses using only the finite placement tests on the grids. For instance let $b_j$ be the greatest reciprocal of the placement BCR minima on the grids in §1, in their original scale. Then $b_j\le\Gamma_j\le b_j+2^{-j-1}$. The running maxima $a_j=\max_{3\le i\le j} b_i$ give the nonnegative rational series
$$
  \sup_r\Gamma_r = a_3+\sum_{j\ge3}(a_{j+1}-a_j).
$$
The approximation on a single grid is the effective part of this statement. A convergence modulus for this last series does not follow from the error at fixed terminal count.
