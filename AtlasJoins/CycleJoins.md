# Choosing compatible joins for dominating cycles

ProofAtlas 433 asks whether every 4-connected line graph is Hamiltonian. We give a sufficient condition for a graph with a 2-factor and a restriction on every 2-factor of a possible cubic counterexample. The [reduction of Broersma and coauthors](https://doi.org/10.1016/j.disc.2007.11.026) makes the case of dominating cycles in snarks of particular interest. Our conditions do not cover all snarks.

In a finite simple graph $G$ let $\mathcal C$ be the cycles of a spanning 2-factor. A **join** between distinct cycles chooses one path on each, of length one or two, and two edges between them matching the four endpoints. Its holes are the interior vertices of the two paths. Require that its own holes are independent in $G$. Fix any collection of joins. Write $X$ for the multigraph on $\mathcal C$ having the joins as edges.

On these same edges form a simple conflict graph $D$. Two joins conflict if their selected paths meet at any vertex, or a hole of one is adjacent in $G$ to a hole of the other. These tests protect the ability to merge the cycles and domination of the unused edges.

For a partition $\pi$ of $\mathcal C$ let $U_\pi$ be the joins crossing between different blocks. A total dominating set gives every vertex a neighbor in the set, including vertices of the set itself. Its minimum size $\gamma_t$ is infinite in the presence of an isolated vertex, and zero on the empty graph.

**Theorem.** Suppose that for each partition into $k\ge2$ blocks,

$$
\gamma_t(D[U_\pi])>2(k-2).
$$

Then $G$ contains a dominating cycle, and $L(G)$ has a Hamilton cycle. In particular if the conflict graph has maximum degree at most $\Delta\ge1$, edge connectivity at least $4\Delta$ of $X$ suffices.

**Obstruction.** If no dominating cycle exists, every collection of joins on every 2-factor admits a partition into $k\ge2$ blocks where a set of at most $2k-4$ crossing joins gives every crossing join a conflict inside the set. In the cubic case, for any collection with all selected paths pairwise vertex-disjoint, some nontrivial cut of $X$ has at most seven edges. If each join has at most one hole, some such cut has at most three.

## Simultaneous selection

For a simplicial complex $K$ let $\eta(K)$ be the first degree of nonvanishing reduced homology over the rationals plus one, with infinity if all vanish. Use augmented chains, so the complex with only the empty face has value zero. For the independence complex $I(J)$ of a graph,

$$
\eta(I(J))\ge \gamma_t(J)/2.
$$

For background see [Meshulam on domination and homology](https://www.sciencedirect.com/science/article/pii/S0097316503000451). Indeed isolated vertices give cones. For an edge $uv$, deleting the edge enlarges the complex by the faces containing both ends together with any independent set outside their closed neighborhoods. Relative chains are the augmented chains for the graph $J'$ outside those neighborhoods shifted by two degrees. The exact sequence gives

$$
\eta(I(J))\ge\min(\eta(I(J-uv)),1+\eta(I(J'))).
$$

Deleting an edge cannot lower total domination number, and adjoining $u,v$ to a total dominating set of $J'$ suffices for $J$. Induction proves the bound.

We use the graphic case of the Aharoni–Berger matroid and complex intersection principle, cf. [Theorem 10 here](https://www.sciencedirect.com/science/article/pii/S0166218X08003429). For clarity we prove directly that $\eta(I(D[U_\pi]))\ge k-1$ for all these partitions forces a conflict-free spanning tree. This hypothesis follows from the strict inequality by integrality.

Let $m=|\mathcal C|\ge2$. In the zero-sum real coordinate space on these $m$ vertices, subdivide the unit sphere by the weak coordinate orderings. This is the spherical triangulation by the braid arrangement. Each chamber is simplicial because the successive coordinate differences are independent coordinates on this space. A face $\sigma$ of dimension $j$ has $j+2$ distinct coordinate levels in its relative interior, defining a partition $\pi$. The crossing edges on a subface form a subset of those on $\sigma$.

Map augmented simplicial chains of the sphere to chains of $I(D)$, preserving augmentation, carrying every face $\sigma$ into $I(D[U_\pi])$. Inductively fill the already mapped boundary there. This works since $\eta\ge j+1$ kills reduced homology in degree $j-1$, including the initial vertex step.

On the image chain of each face, replace each join $uv$ by the coordinate vector $e_v-e_u$ oriented from the lower to the higher level of that face. Extend across each simplex by convex combinations followed by radial projection. The dot product with any point interior to $\sigma$ is positive, so projection is defined. Signs agree on the edges available to every subface, hence we obtain a chain map to singular chains of the sphere (fix one ordering of joins for all simplices).

This map carries the fundamental class to itself. Indeed for each $\sigma$ use as carrier the radial projection of the convex hull of the original spherical vertices of $\sigma$ and **all** oriented edge vectors for that face. They all have positive dot product with a fixed interior point of $\sigma$. For the original vertices use the identity

$$
m\langle x,y\rangle=\sum_{i<j}(x_i-x_j)(y_i-y_j)
$$

on zero-sum vectors. The coordinate orders agree weakly and at least one pair is strict for both. The carrier is contractible by normalized straight lines and contains every subface carrier. Thus the two chain maps, original spherical realization and projected chains, are chain homotopic by filling their difference inductively within each carrier. More explicitly, on each oriented face subtract the homotopy already defined on its boundary from the difference of the two images. This is a cycle there and bounds, giving the next homotopy value.

If every conflict-free edge set were disconnected, each projected simplex would lie in a proper linear subspace, since the coordinates sum to zero separately on each component. The finite union of those subspaces misses a point of the sphere. This contradicts preservation of its top reduced homology, also for the zero-sphere. A connected conflict-free set therefore exists and contains the desired tree.

## Realizing the tree

Process its edges in any order. The endpoints of each next tree edge belong to different components of the processed forest, each currently represented by one cycle. The selected paths are still intact by disjointness. Delete their edges and omit their interiors, then add the matching of endpoints. This makes one cycle, proving the invariant. The final omitted vertices are the holes, independent by construction, so every edge meets the cycle. Insert each unused edge at a chosen incident cycle vertex between the two consecutive cycle edges there, in any order within each inserted list. This cyclic list is Hamiltonian in the line graph. If $m=1$, the initial cycle already suffices.

For the degree criterion, a partition into $k$ blocks has at least $2\Delta k$ crossing edges by summing cut sizes. Each total dominator accounts for at most $\Delta$ such edges, proving the strict inequality. For disjoint paths in a cubic graph each hole has only one neighbor outside its own path, so $\Delta=2$ suffices, or $\Delta=1$ with at most one hole. This proves the stated obstruction.

## Many simultaneous choices

Suppose all paths in the collection are pairwise vertex-disjoint. If $X$ is $4q\Delta$-edge-connected for a positive integer $q$ and $\Delta\ge1$ bounds the conflict degree, there are at least $q^{m-1}$ distinct dominating cycles, and at least as many Hamilton cycles in $L(G)$.

Use the full matroid and complex intersection theorem cited above with the union of $q$ copies of the graphic matroid and the independence complex of $D$. For any subset $Y$ of joins, the matroid union rank formula gives

$$
r_q(Y)=\min_{Z\subseteq Y}\bigl(|Y\setminus Z|+q(m-c(Z))\bigr),
$$

where $c(Z)$ counts components on all $m$ vertices. For a minimizing $Z$ with $k=c(Z)>1$, at least $2q\Delta k$ edges cross the component partition. Hence $U=E(X)\setminus Y$ has size at least $2q\Delta k-|Y\setminus Z|$. By the domination bound,

$$
\eta(I(D[U]))\ge |U|/(2\Delta)\ge q(k-1)-|Y\setminus Z|.
$$

For $k=1$ the last lower bound is automatic. Thus $r_q(Y)+\eta(I(D[U]))\ge q(m-1)$ for every $Y$. The intersection theorem supplies $q$ edge-disjoint spanning trees whose **union** is conflict-free.

To see this last implication directly, represent each edge by a vector of $q$ blocks, each its oriented incidence vector times a separate algebraically independent real scalar for that edge and block. Expanding a minor along the row blocks gives distinct scalar monomials for distinct assignments of columns to blocks, with coefficients products of incidence minors. Thus independence means partitionability into $q$ forests. The vectors span the direct sum of the zero-sum spaces by the displayed inequality for $Y=E(X)$. In its unit sphere triangulate the arrangement of hyperplanes normal to the vectors, refining also by coordinate orthants. On a simplex of dimension $j$ let $Y$ consist of the vectors perpendicular to the whole simplex. Then $r_q(Y)\le q(m-1)-j-1$. The complement has independence complex of conflicts with $\eta\ge j+1$. The preceding chain argument applies verbatim using that complement, signing vectors by positive dot product on the relative interior. The orthant refinement ensures original vertices also have positive dot product with interior points. Hence a conflict-free set spans, and a basis in it splits into the claimed trees.

In this union any forest of $i$ edges has at least $q(m-1-i)$ possible next edges joining different components, by contracting the forest in each tree. Count ordered constructions and divide by $(m-1)!$. Each resulting tree gives a different cycle since the joining edges identify the chosen joins by path disjointness. From an expanded Hamilton cycle in the line graph one recovers the dominating cycle by recording the common endpoint of consecutive edges and compressing cyclic runs of equal vertices. This proves the second count.

## A refinement and an infinite family

For disjoint paths in a cubic graph the edge connectivity threshold eight drops to seven if $D$ has no four-cycle, and to six if $D$ has no cycle of length one modulo three. Indeed every induced conflict graph consists of paths and cycles. A path on $t$ vertices gives $\eta\ge t/3$ by the edge recursion at an end edge, since deleting that edge isolates a vertex and removing the two closed neighborhoods costs at most three vertices. Include the empty path in this argument. For a cycle on $t\ge4$ vertices the recursion leaves a path on $t$ or $t-4$ vertices, giving $\eta\ge\lceil(t-1)/3\rceil$. A triangle gives one directly. The bounds add over components by the reduced chain formula for joins of complexes over a field. Induced cycles were already components of $D$. Thus the respective bounds are $2|U_\pi|/7$ and $|U_\pi|/3$, sufficient by the cut sum.

For a concrete class take any simple 2-vertex-connected graph $X$ with edge connectivity at least eight. Replace each vertex by a cycle made of a separate two-edge path for each incidence, linking successive paths by single edges. For each edge of $X$ join the two corresponding pairs of endpoints by either matching. Pair all the path interiors by an arbitrary perfect matching except that the two belonging to one edge of $X$ may not be paired together. The resulting cubic graph satisfies the theorem. For example $X$ can be any complete graph on at least nine vertices. One may prescribe the conflict cycles by arranging the edges of $X$ in cyclic lists of length at least three and matching one interior to the next edge's interior around each list.

These examples have 4-connected line graphs. A cut of size at most three can split at most one of the original cycles. If none splits, edge connectivity of $X$ rules out a nontrivial cut. If one splits, all intact cycles are on the same side since deleting the split vertex leaves $X$ connected and even one crossing base edge would contribute two more cut edges. The opposite side is one segment of the split cycle. Its two boundary edges leave room for at most one endpoint of a selected path in the segment, since each endpoint has an external edge. Interior vertices are separated by two endpoints, so a segment of size at least two with at most one endpoint consists of one endpoint and one interior. Its matching edge also leaves the segment, again impossible. Thus every such cut isolates only a vertex, so deleting three or fewer edges cannot disconnect the remaining edges in the line graph.

The obstruction is relative to a chosen family of short paths. For instance a graph of girth greater than six admits no such join because the two paths and the two matching edges would form a cycle of length at most six. Longer connections require further control of omitted vertices.
