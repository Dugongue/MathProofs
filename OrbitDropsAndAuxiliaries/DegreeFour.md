# A unimodular switch in degree four and a sharp radius threshold

All graphs are finite, simple and undirected, with no labels in the tests. Use either homomorphism counts or injective homomorphism counts. Write $s$ for the smallest order of a connected graph distinguishing two graphs by the chosen count, and $r$ for the smallest radius of such a graph. Write $r_0$ for the first radius at which the multisets of isomorphism types of induced rooted balls differ.

**Theorem.** For some explicit constant $\lambda>1$ specified in Section 4, there are families at arbitrarily large orders $N$ of $\exp(\Omega(N))$ pairwise nonisomorphic asymmetric connected four-regular graphs of common order $N$ with the following properties.

* The families have uniform positive edge expansion.
* For every pair $A,A'$ of adjacency matrices there is an integral unimodular matrix $U$ with $UA=A'U$ and $U\mathbf1=U^t\mathbf1=\mathbf1$. The matrices can be chosen with uniformly bounded entries and uniformly bounded numbers of nonzeros in each row and column, also for the inverse.
* For every pair of distinct members and either count,
$$
 s=\Theta(\log N),\qquad
 r=\log_\lambda\log N+O(1),\qquad
 r_0=\log_\lambda\log N+O(1).
$$
A single test graph for the chosen count can attain both upper bounds simultaneously. All implied constants are uniform.

This strengthens [the integral permutation construction](../InvariantCutsAndIntegralGraphs/IntegralSwitches.md) in the degree and radius parameters using a different switch. The results for exact degree thirty and for cubic covers remain separate. The new switch uses an elementary integral identity on doubled copies of the incidence matrix of a tetrahedron. Its signs are related to the rational reflections in [Godsil–McKay switching](https://cs.anu.edu.au/~Brendan.McKay/papers/GodsilMcKayCospectral.pdf). The simultaneous radius and order estimates use the exact growth rate of a tree with specified passage lengths.

## 1. Integral switch

Let $M$ be the $4\times6$ zero-one incidence matrix of the vertices and edges of a tetrahedron. Its complement $\bar M$ is also an incidence matrix with the same parameters, since replacing each edge by the opposite edge interchanges them. For $j\ge1$ let $P_j$ denote the $j\times j$ matrix with all entries $1/j$. Put
$$
 D=\begin{pmatrix}5&12\\12&29\end{pmatrix},\qquad
 T_j(F)= I_2\otimes P_j + F\otimes(I_j-P_j).
$$
The matrix $D$ has determinant one, and
$$
 D\equiv I_2\pmod4,\qquad -D\equiv I_2\pmod6.
$$
Thus $T_4(D),T_2(D),T_6(-D)$ and their inverses are integral. Indeed $T_j(F)^{-1}=T_j(F^{-1})$, and integrality follows from $F\equiv I_2\bmod j$. Each preserves the two separate constant lines pointwise, as does its transpose.

Since $M,\bar M$ have the same constant row and column sums, they agree on constants and are negatives on the zero-sum subspaces. It follows that
$$
 T_4(D)(I_2\otimes M)=(I_2\otimes\bar M)T_6(-D),
\qquad
 T_6(-D)(I_2\otimes M^t)=(I_2\otimes\bar M^t)T_4(D).
$$
We also use the $2\times4$ matrix $J$ for membership in two prescribed pairs partitioning the four indices. For $J$ and $J^t$ the corresponding intertwining identities hold with $T_4(D)$ and $T_2(D)$, without sign or incidence changes. Indeed $J$ carries constants to constants and zero-sum vectors to zero-sum vectors, and likewise for $J^t$. Finally identical permutations of the $j$ indices in the two copies commute with $T_j(F)$.

## 2. Blocks and sites

We need rigid four-valent blocks with six or eight ports of degree three. Start with $C_m\square C_4$ using coordinates $(i,h)$ modulo $m$ and four. Delete a few edges from $(i,h)$ to $(i+1,h)$ and call their endpoints ports. For the six-port block $K$ take $m=27$, cyclic gaps $8,9,10$ between the deleted indices $i$ and respective $h$ values $0,1,0$. For the eight-port block $L$ take $m=38$, gaps $8,9,10,11$ and $h$ values $0,1,0,1$. In both cases start at $i=0$.

Each block is connected. Every surviving edge is in a square. This is immediate for the four-cycles at a fixed $i$, and each remaining longitudinal edge has two potential adjacent squares at least one of which survives. Two ports paired by a deletion are now at distance three, and ports from different deletions are at distance at least seven. Thus one recovers the deleted edges by distances. In the restored product the edges along the four-cycles belong to three squares, and the others to two, by listing the cycles of length four. Hence automorphisms preserve the layers with fixed $i$ and act by a dihedral symmetry on the $i$ indices and a common dihedral symmetry on the $h$ indices. Preservation of the distinct cyclic gaps fixes each deleted index and gives the identity on the first factor. Preservation of the two adjacent $h$ values then gives the identity on the other. Both blocks are rigid. Also $K$ has an odd cycle in an untouched row whereas $L$ is bipartite.

For definiteness, order the ports in each block by the listed deletions, taking $(i,h)$ before $(i+1,h)$. All roles below use this order.

Use the set $Q$ of $q$ sites with permutations $s,t$ from Section 1 of the integral permutation construction. Thus the graph with generator edges is simple, four-regular and connected, has uniform positive edge expansion and girth $\gg\log q$, and its directed labelled automorphism group is trivial. These properties follow from the elementary generators of congruence actions as in [the cubic cover construction](../GraphProfilesAndTensorSums/CubicCovers.md). Choose a binary label independently at each site. The following construction uses constant size $b_0$ per site, so $N=b_0 q$.

At a site take one $L$ and two copies of the following arrangement.

* Put four vertices on the left and six vertices on the right, joined by $M$ for site label zero and $\bar M$ for label one. Fix a common ordering of the tetrahedron edges. Both copies use the same label.
* Give each of these ten vertices a separate $K$ block. In each $K$ use ports one to four for two permutations on the blocks of its side, in the order outgoing, incoming for each permutation. On $j=4$ or $6$ indices use the cycles
$$
 (1\,2\,\ldots\,j),\qquad (1\,2\,\ldots\,j-2\,\,j\,\,j-1).
$$
Join each outgoing port to the corresponding incoming port of the image. Use the fifth port to join each block to its own vertex. On the right use also the sixth port to this same vertex.
* Add a triangle with one apex and two base vertices. On the left join each base vertex to the sixth ports of the two blocks in one pair, using the partition $\{1,2\},\{3,4\}$.

Use the first two ports of $L$ for edges to the apex of the first copy and the next two for edges to the apex of the second copy. Use the last four for the outgoing and incoming roles of $s,t$, respectively, in that order. Join the outgoing ports to matching incoming ports at the image sites. All degrees are four, and the resulting graph is simple. Each site is internally connected.

## 3. Isomorphisms and intertwiners

The graphs have uniform positive expansion. A set of at most half the vertices containing $f$ whole sites and touching $h$ other sites has boundary at least $h$ by internal connectivity and at least $\delta f-4h$ by site expansion $\delta>0$. Together these give a fixed positive multiple of the size of the set.

Switching a single site from zero to one gives an integral similarity. At that site apply $T_4(D)$ to the left vertices in the two copies jointly, and the same matrix separately at each corresponding internal position in their $K$ blocks. Use $T_6(-D)$ in the same way on the right. Use $T_2(D)$ for the two pairs of base vertices and the identity everywhere else. The incidence and permutation intertwinings of Section 1 handle the tetrahedron, the two block permutations and the edges from base vertices to ports. The base-to-base matching commutes with $T_2(D)$ and the two base sum vectors connecting to the apices are unchanged on both sides. All internal block edges and the identical connection rules for the fifth and sixth ports respect the asserted change of basis. This proves the similarity. Since sites are disjoint, all switches or their inverses can be made at once. The simultaneous maps and their inverses have the stated bounds, since they are direct sums of a fixed list of matrices.

Consider an embedding into such a graph of a union of entire sites of another constructed graph, with their internal edges and any selected joining edges. We only ask that edges be preserved. The edges occurring on squares are precisely the internal block edges. Indeed a cycle passing through and leaving a block uses an internal path between distinct ports of length at least three and at least two external edges. Outside all blocks there are just triangles and incidence graphs of the tetrahedron, which contain no squares.

Thus each block maps within a block, and the type is forced by size and bipartiteness. Equality of edge counts forces the unique block isomorphism. In particular the role of each port is preserved. The $L$ block determines the images of the two apices. Their other neighbors force the corresponding pairs of base vertices. Hence the four left $K$ blocks in each copy go onto the four left blocks in the indicated target copy. Each generator role is fixed, so the permutation of indices commutes with the two displayed cycles and is the identity. Indeed it must be a power of the first and stabilize the support of the inverse first times the second, a proper interval of three consecutive cyclic indices.

The fifth ports now determine the images of the left vertices. The incidence edges determine the set of six right vertices in that copy, since every left vertex has just three other neighbors. Their incident $K$ blocks are therefore carried onto the six right blocks. The same permutation argument identifies each index separately and hence each right vertex by its fifth port. It follows that $M$ cannot be interchanged with $\bar M$. Once the indices are known the base vertices are fixed by the port pairs to which they attach.

We conclude that the embedding takes distinct sites to distinct sites, preserves the binary labels and the directed roles of every selected joining edge, and has no freedom within the sites. For isomorphisms of whole graphs this forces the identity on $Q$, proving asymmetry and pairwise nonisomorphism for different labelings.

## 4. Weighted site balls

Write $\Sigma=\{s,s^{-1},t,t^{-1}\}$ for the four directions. Associate to each direction its departure port from $L$, using the incoming port to depart in the inverse direction. Let $d_{ij}$ be the internal site distance between ports $i,j$. It is independent of the label. In fact it is the distance using just $L$ and the two apices with their incident edges to $L$, since the remaining attachments meet this graph only at individual apices.

Consider the tree of reduced words in the four directions, written in order of travel. Give a word $w=i_1\cdots i_k$ cost
$$
 c(w)=1+\sum_{a=1}^{k-1}(d_{i_a^{-1},i_{a+1}}+1)
$$
for $k\ge1$ and give the empty word cost zero. This is the shortest length for travel along these site edges, starting at the first departure port and ending at the last arrival port. Let $\mathcal W_R$ be the set of words of cost at most $R$.

Define $\lambda>1$ by requiring that the matrix indexed by $\Sigma$
$$
 B(x)_{ij}=
 \begin{cases}
 x^{-(d_{i^{-1},j}+1)} & j\ne i^{-1},\\
 0 & j=i^{-1}
 \end{cases}
$$
have spectral radius one at $x=\lambda$. It is irreducible, has row sums three at one, and decreases strictly on its support to zero as $x$ increases. Perron–Frobenius and continuity give existence and uniqueness.

Then
$$
 |\mathcal W_R|=\Theta(\lambda^R).
 \tag{1}
$$
Indeed let $v>0$ be a right eigenvector at $\lambda$ for eigenvalue one. Each nonempty word of terminal direction $i$ has mass $\lambda^{-c(w)}v_i$, which is the sum of its three children's masses. The first words of cost above $R$ therefore have constant total mass for $R\ge1$. Their costs exceed $R$ by a bounded amount, so there are $\Theta(\lambda^R)$ such words. Their count is comparable to the number of internal nodes by the fixed branching degrees.

At a site $x$, write $xw$ for the destination of $w$ in travel order. For $R=O(\log\log q)$ the words in $\mathcal W_R$ give distinct destinations from $x$ by the girth bound, and their induced site graph is the labelled tree above up to the cutoff. Any radius-$R$ ball around a vertex of that site lies inside the union of those whole sites. Indeed a shortest path projects to at most $R$ steps among sites. Its projected walk cannot immediately reverse a joining edge, which would revisit a vertex. Thus it is reduced and has cost at most the path length. The rooted ball itself can be determined using that union, since no shortest path of the required length leaves it.

## 5. Many graphs agreeing at small sizes and radii

Use the list of Section 4 of the integral permutation construction. For
$k=\lfloor\eta\log q\rfloor$ with $\eta$ sufficiently small, record for every type of directed generator-labelled, binary vertex-labelled tree of order at most $k$ how many site subsets induce it. All connected subsets of that size induce trees. There are at most $C_0^k$ types for a fixed $C_0$, by encoding rooted ordered trees and then labeling vertices and edges. The counts are at most $q^k$, so there are $\exp(o(q))$ possible lists. Equality of lists implies equality for every connected injective test of order at most $k$ by grouping the embeddings by their site images. The same holds for homomorphisms by grouping by kernel partition, since loopless quotients remain connected and parallel edges may be merged.

Take $R_-=\lfloor\log_\lambda\log q\rfloor-C_1$ for a sufficiently large fixed $C_1$. By (1) the whole union in Section 4 has at most $k$ sites. For each assignment of labels to $\mathcal W_{R_-}$ the list therefore gives its number of occurrences based at a site. Indeed each such occurrence is the embedding of that labelled tree, preserving edge directions and generator names. The root determines the embedding uniquely and each induced subset of the requisite type contributes the same number of embeddings, its labelled automorphism count. Consequently the multiset of all rooted balls of radius $R_-$ agrees, by taking each internal position at each root site.

For either test count, equality of the rooted ball multisets implies agreement on **all** connected tests of radius at most $R_-$, regardless of order. Fix a central vertex in the test, sum over its possible images, and use that the image stays inside the respective ball.

## 6. Sharp upper bounds

Take $R_+=\lceil\log_\lambda\log q\rceil+C_2$ with $C_2$ sufficiently large that $|\mathcal W_{R_+}|\ge 8\log_2 q$. Choose the site labels independently and uniformly. With probability tending to one, all the vectors
$$
 W_x=(\epsilon(xw))_{w\in\mathcal W_{R_+}}
$$
are distinct. For distinct $x,y$, draw an edge for each constraint $\epsilon(xw)=\epsilon(yw)$. These form a loopless multigraph of maximum degree two, since each of the two lists of sites has distinct entries and each word acts as a permutation. In a path of $l$ edges the equality probability is $2^{-l}$, and in a cycle of $l\ge2$ edges, including a doubled edge, it is $2^{1-l}$. Thus the probability that $W_x=W_y$ is at most $2^{-|\mathcal W_{R_+}|/2}$ and a union bound suffices.

Among these labelings with distinct vectors take all those in a largest class with the same list of Section 5. There are $\exp((\log 2-o(1))q)$ members. They give the required family.

To verify the upper bounds take at each site $x$ the entire sites reached by $\mathcal W_{R_+}$ and the joining edges of the word tree. This uncoloured test has order $O(\log q)$ and radius at most $R_++O(1)$, by the cost formula and bounded site diameter. The same bounds hold for the union of two such tests at $x$ and $xg$, for $g=s,t$, joined by the generator edge, allowing overlaps. Indeed the two root sites are adjacent, so one may use a centre in the first root site with only constant extra cost.

If all these tests of one member embed into another, Section 3 gives a match for each $W_x$. Distinctness of the vectors on both sides defines a bijection of sites. The two-root tests force the match to respect $s,t$. The site action has no nontrivial equivariant automorphism, so the entire labelings agree. Thus for distinct family members some such test distinguishes them by the injective count. By the kernel partition identity the homomorphism count differs on that test or one of its connected loopless quotients, which cannot increase either order or radius. This also bounds $r_0$ from above by Section 5. Since $N=b_0 q$, these estimates give all three conclusions.
