# Deleting edges from planar rational-distance graphs

Join distinct points at rational distance. For two sets take separate vertex copies and include all rational cross distances, including zero.

**Theorem.** Under the eight-anchor estimate below, deleting $O_E(n^{15/8})$ edges from any such planar graph on $n$ points leaves vertex-disjoint cliques and complete bipartite graphs, allowing isolated vertices. For two sets of size at most $n$ each, the remainder consists of vertex-disjoint complete bipartite graphs respecting the two sides. Each block lies on a single line or circle. For points already on one circle the deletion bound is $O(n^{5/3})$ unconditionally.

This is a written proof. Its sole external hypothesis is the following consequence of [A. Bernhard, Rational Distances Between Two Planar Point Sets, v4, Theorem 1.6(b)](https://certxiv.org/abs/certxiv:2612.00060v4), conditional there on uniform Lang. For eight distinct anchors, all but at most $E$ common rational-distance neighbours lie on lines containing at least four anchors or circles containing at least five. The cited theorem gives the stronger adapted-curve condition and allows $E=2\operatorname{ack}(23,9)+4\operatorname{ack}(23,5)$. No internal distances are prescribed.

## Reduction to single curves

Put $T=\lceil n^{7/8}\rceil$. In the two-set problem treat the union as a set of locations, carrying along both copies where present. Repeatedly remove all remaining locations on a line or circle containing at least $T$ of them. There are at most $2n/T$ rounds.

For $m$ removed locations on a curve, any eight of them have at most $E$ common neighbours outside it, since another line or circle meets it in at most two points. If $d_y$ counts neighbours among these locations of a remaining point $y$, then

$$\sum_y \binom{d_y}{8}\le E\binom m8.$$

Since $(d_y-7)_+^8\le 8!\binom{d_y}{8}$, Hölder gives $O(n+E^{1/8}mn^{7/8})$ crossing edges. Counting both orientations costs at most a factor of two. Summing over rounds gives $O_E(n^{15/8})$.

For the residue count ordered tuples of eight neighbours of each vertex, avoiding three collinear and four concyclic points. At each selection exclude the chosen points, at most 21 lines through pairs and at most 35 circles through triples. At most $63T$ choices are forbidden. Thus a vertex of degree $d$ supplies at least $(d-63T)_+^8$ tuples, and every tuple has at most $E$ common neighbours. Summing and applying Hölder again gives $O_E(n^{15/8})$ edges in the residue. Delete them all.

## A rank-two argument on a circle

On a line partition by cosets of the rationals in a unit coordinate. On a circle of radius $r$, choose one angle per location and use the signed matrix

$$M_{xy}=2r\sin((\theta_x-\theta_y)/2).$$

Absolute values give chord lengths. The sine subtraction formula factors this matrix through two coordinates, and any two distinct rows and two distinct columns give an invertible two-by-two submatrix. Indeed each of the two determinants in the factorization is a nonzero sine of a half-angle difference. This remains true for overlapping row and column locations.

Consider the bipartite relation of rational entries. If rows $i,j$ and columns $k,l$ give a rational rectangle, let $A$ be all rows rational on both columns and $B$ all columns rational on both rows. Then $A\times B$ is complete since

$$M_{ab}=M_{a,\{k,l\}}\,M_{\{i,j\},\{k,l\}}^{-1}\,M_{\{i,j\},b}.$$

It is the unique maximal complete rectangle containing that two-by-two rectangle. Moreover distinct maximal rectangles with at least two rows and two columns share at most one row and at most one column. For example two common rows determine the entire column set by the formula, and that column set determines the rows.

For a block with at most $m$ locations let $t=\max(2,\lceil m^{1/3}\rceil)$. While possible select a maximal rectangle with both sides of size at least $t$ in the current relation. Keep it and remove its rows and columns. Each outside vertex has at most one neighbour on the opposite selected side by maximality and the formula, so each step discards at most $2m$ edges. At most $m/t$ steps occur.

For an ordinary graph use two copies of the same remaining locations including the diagonal. The transpose of a maximal rectangle is maximal. Either $A=B$, giving a clique, or $A,B$ meet in at most one vertex. In the latter case isolate any intersection vertex, keep the complete bipartite graph between the disjoint remainders, and remove the union from both copies. Edges from the union to the outside and extra edges within the parts cost $O(m)$ by the same outside-vertex bound, including at most $m$ edges incident to the isolated vertex.

In either residual relation the number of two-by-two complete rectangles is $O(t^2m^2)$. Group them by maximal rectangle. For each group the smaller side contributes at most $t^2$ pairs, and pairs on the larger side occur in only one maximal rectangle on that side. Conversely a bipartite graph with at most $m$ vertices per side and $e\ge 4m^{3/2}$ edges has at least a constant times $e^4/m^4$ rectangles. Indeed the sum of common-neighbour counts over row pairs is the sum of the binomial coefficients of column degrees taken two at a time, at least $e^2/(4m)$ by Cauchy–Schwarz. Applying the same inequality to the common-neighbour counts gives the claim. Thus deleting all residual edges costs $O(m^{3/2}t^{1/2})$.

Together the costs are $O(m^2/t+m^{3/2}t^{1/2})=O(m^{5/3})$. Sum over the disjoint removed sets of locations to finish.

## A sharp leading term

If each side has at most $n$ points and the largest occupancies of a line or circle on the two sides are $p,q$, the cross-edge count is at most

$$n\min(p,q)+O_E(n^{15/8}).$$

Indeed each remaining block contributes the product of its side sizes and the blocks are vertex-disjoint. The coefficient one is attained for identical sets of $n$ rational points on a line. More generally, put equal groups of $k\ge 3$ rationally spaced points on a fixed number of parallel lines. For sufficiently large $k$ the maximum occupancy is $k$ and the corresponding groups alone contribute $nk$ edges when the two sets coincide.
