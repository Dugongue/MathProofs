# Sharp size and degree for graph actions

Consider a monoid $M$ of transformations of a finite set $V$ with at least two elements, multiplying by $fg=f\circ g$. Act faithfully on the right on a nonempty finite connected simple graph by vertex maps carrying edges to edges or points. Measure the number of vertices and the maximum degree.

Let $\mathcal B$ be a family of subsets of $V$ containing $\varnothing,V$, separating points and closed under inverse images by $M$. Suppose there is a set of ordered pairs $(i,j)$ of distinct elements forming a connected graph on $V$ after forgetting orientations. For each such pair and every $A\in\mathcal B$ require that $M$ contain the map $f_A^{ij}$ equal to $j$ on $A$ and $i$ off it.

Put $m=|\mathcal B|-2$ and let $t$ be the number of unordered nontrivial cuts represented in $\mathcal B$.

**Theorem.** A pair of upper bounds on size and maximum degree is feasible exactly when it dominates one of
$$
(m+2,m+1),\qquad (m+2+t,\max\{t+1,3\}).
$$
Trees of radius at most two suffice.

The first cost alone for full transformations agrees with the $2^{|V|}$ minimum in [Margolis and Steinberg](https://doi.org/10.1016/j.jalgebra.2023.06.032), see also [Margolis's description](https://sites.fct.unl.pt/tca2023/pages/stuart-margolis). The joint bound gives the exact cost in vertices of decreasing the maximum degree.

## Proof

The constants $c_i$ all belong to $M$. Write $\lambda_x(i)=x c_i$ for each vertex $x$. Every such value is fixed by $M$. The fixed subgraph contains at least two vertices by faithfulness and is connected, since each constant retracts the graph onto it.

Abbreviate $f_A^{ij}$ by $f_A$ for a chosen ordered pair. If $A$ is nontrivial, some ordered pair $(u,v)$ crosses its cut. If $v\in A$, precomposing $f_A$ by $f_B^{uv}$ produces $f_B$ for any $B\in\mathcal B$. Otherwise the inverse image of $A$ under $f_B^{uv}$ is the complement of $B$, so all complements belong to the family and precomposition using the complement of $B$ gives $f_B$. This also shows that one complementary pair of nontrivial tests implies closure under complements, by using the member with the reverse crossing. Hence $m=t$ or $m=2t$.

Starting at a fixed vertex follow a path to a vertex with nonconstant $\lambda$, which exists by faithfulness. Let $x$ be the first vertex with nonconstant $\lambda$ and $y$ its predecessor. Choose an ordered pair $(i,j)$ on which $\lambda_x$ differs. The $m+2$ vertices $x f_A$ are distinct, since $\lambda_{x f_A}$ takes the two different values $\lambda_x(i),\lambda_x(j)$ according to membership in $A$. Of these vertices only the two fixed ones have constant $\lambda$.

Let $z$ be the common value of $\lambda_y$. Every $y f_A$ has constant $\lambda$ with value $z$. If all equal $z$, then $z$ has the $m$ nonfixed neighbors $x f_A$ for the nontrivial tests, as well as a fixed neighbor. This gives the first pair.

Otherwise every $y f_A$ with $A$ nontrivial is nonfixed, since fixedness at one would imply constancy on all tests by precomposition. Images for different unordered cuts differ. Indeed some ordered pair crosses exactly one cut, since the sum modulo two of the membership indicators is nonconstant and the ordered pairs connect $V$. Precomposition by a two-valued map onto this pair would identify a fixed and a nonfixed image if equality held. Thus there are at least $t$ further vertices disjoint from the list for $x$.

Now take a path from a fixed vertex to $y$ and consider its first vertex $w$ with varying $w f_A$. The preceding vertex has a common fixed image on all tests. The same precomposition argument gives at least $t$ nonfixed neighbors of this common image, and it also has a fixed neighbor. This proves the bound when $t\ge2$ and always suffices when $m=t$. If $t=1,m=2$, separation gives $|V|=2$, and the transposition belongs to $M$. Its nonidentity graph automorphism fixes the two ends of an edge pointwise. This is impossible in a connected graph of maximum degree two by propagation from the edge.

For the first construction take a star on vertices $s_A$ indexed by the tests, centered at $s_\varnothing$. Inverse image gives an action, faithful by separation. For the second keep the edge $s_\varnothing s_V$, attach to $s_\varnothing$ one vertex $p_c$ for each nontrivial unordered cut, and attach each remaining $s_A$ to $p_{[A]}$ for its cut $[A]$. Act on cuts by inverse image, interpreting the trivial cut as $s_\varnothing$. Composition holds since a collapsed cut stays collapsed. Edges between cuts and their tests map to such edges, the fixed edge, or a point. The remaining edges also obey the required rule. The root has $t+1$ neighbors and every other vertex has at most three. $\square$

## Examples

* For any finite connected graph take all graph maps allowing edge collapse. Use all subsets and both orientations of each edge, since any map into an edge is allowed. For $n\ge3$ vertices the minimal pairs are
  $$
  (2^n,2^n-1),\qquad(3\cdot2^{n-1}-1,2^{n-1}).
  $$
  The complete graph gives the full transformation monoid. Even a path has the same frontier.
* On a finite poset of size at least two with connected comparability graph take monotone maps, increasing pairs and all upsets. Upsets separate points and no nontrivial upset has an upset complement. With $h$ upsets the minimum is $(h,h-1)$.
* For the lattice of downsets of a finite nonempty poset $P$ take all maps preserving binary meets and joins without imposing preservation of the bounds. Use increasing pairs and tests of membership of individual elements of $P$, together with constants. Each indicated two-valued map preserves both binary operations. For inverse image closure, a nonconstant homomorphism to the two-element chain has a least downset mapping to one by intersection. This downset is nonempty and cannot be a union of two proper downsets by preservation of joins. Hence it has just one maximal element and the test is membership of that element. The minimum is $(|P|+2,|P|+1)$.
* On the Boolean cube $\{0,1\}^k$ take all self-maps preserving coordinatewise ternary majority. Use the two oriented sides of each coordinate cut and constants. A map to any two points defined by a test preserves majority. The fibers of a binary majority homomorphism contain the interval between any two of their points, since that interval consists of the majorities with arbitrary third point. Each nonempty fiber is therefore a subcube, by changing one coordinate at a time to any value occurring in the fiber. Two nonempty complementary subcubes have equal size since each occupies at most half the cube. Thus the tests are closed under inverse images. For $k\ge2$ the minimal pairs are $(2k+2,2k+1)$ and $(3k+2,k+1)$.

## Equality for full transformations

For the full transformation monoid on $n\ge3$ letters consider equality at the second pair. We classify the edge sets up to equivariant relabeling. Use all subsets as tests, and put $D=2^{n-1}$.

The lower bound exhausts the vertices. We have $s_A=x f_A$ and one $p_{[A]}=y f_A$ per nontrivial unordered cut. These labels carry exactly the inverse image action because $f_A h=f_{h^{-1}A}$. The common value $z$ of the predecessor on constants is one of the two fixed vertices. Complementing subset labels if necessary gives $z=s_\varnothing$. Each edge between $p_{[A]}$ and $s_A$ is forced by applying maps to the predecessor edge, and the fixed edge is forced by connectedness of the fixed subgraph.

Neither fixed vertex can neighbor a nonfixed $s_A$, since inverse images would then give $2^n-2>D$ such neighbors. An edge between vertices over two different nontrivial cuts with at least one endpoint of type $s$ would force this forbidden adjacency. Indeed map onto a pair separating the cut of that $s$ endpoint and lying on one side of the other cut. Such a pair exists since two distinct bipartitions cannot refine one another. Hence edges from fixed vertices to cut vertices are required by connectedness. For each fixed vertex there are either all these edges or none by inverse images. Likewise, among nonfixed subset vertices the only possible additional edges are complementary pairs, all present or all absent.

There can be no edge between cut vertices over distinct cuts. Indeed two distinct nontrivial cuts have at least three nonempty intersections of sides. By inverse images one obtains every pair of cuts having exactly three nonempty intersections. To see this, orient the sides so that the same intersection can be omitted, and send each of the three occupied regions of the desired pair to a point in the corresponding source region. A singleton cut together with any different nontrivial cut has exactly three such regions. Thus its vertex would neighbor the $D-2$ other cut vertices, its two subset vertices and at least one fixed vertex, exceeding $D$.

This leaves six choices. Use any nonempty subset of the two fixed vertices as universal neighbors of the cut vertices, and choose whether to include the complementary pairs of nonfixed subsets. All work, since these edge sets respect inverse image including degeneracies, and every cut vertex has at most four neighbors, which is at most $D$. They are inequivalent. Cut vertices are characterized as the nonfixed vertices with constant $\lambda$. This also determines $s_\varnothing$ as their common image under constants, fixing both fixed labels. The remaining subset labels are then distinguished by their $\lambda$ functions.
