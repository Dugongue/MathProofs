# A sparse sequence of planar tests that detects quantum isomorphism

For graphs $F,G$ write $h(F,G)$ for the number of homomorphisms from $F$ to $G$. All graphs in the statement are finite, simple and undirected. Write $G\sim H$ for quantum isomorphism in the commuting-operator model.

## Theorem

Let $f$ be any nondecreasing unbounded computable function from positive integers to positive integers. There is an effective sequence $F_j$ of planar graphs of strictly increasing orders $N_j$, together with an effective transformation $G\mapsto T(G)$, with the following properties.

* Each $F_j$ is asymmetric, bipartite and 2-connected, with degrees two and three. It is a subdivision of a simple 3-connected cubic planar graph. The ratio of longest to shortest subdividing path tends to one.
* Its girth is at least $N_j/f(N_j)$, its treewidth is at most $f(N_j)$, and it has at most $f(N_j)$ vertices of degree three.
* $T(G)$ is connected, regular of degree $|V(T(G))|/2-1$, and of diameter three. Its adjacency matrix is invertible. For inputs of equal order the targets have equal order.
* For every fixed pair $G,H$ of equal order there is a dichotomy.

$$
\begin{aligned}
G\sim H &\implies h(F_j,T(G))=h(F_j,T(H))\quad\text{for every }j,\\
G\not\sim H &\implies h(F_j,T(G))\ne h(F_j,T(H))\quad\text{for all sufficiently large }j .
\end{aligned}
$$

Thus **every infinite subsequence** gives an undecidable equality problem, even on these transformed pairs. For each infinite computably enumerable set of indices, equality of counts throughout the selected sequence is complete for co-computably enumerable sets under many-one reductions. This holds even when restricted to cospectral connected regular targets of equal order and diameter three. The threshold in the second implication has no computable upper bound in the target order.

The input theorem of [Mančinska and Roberson](https://arxiv.org/abs/1910.06958) identifies $\sim$ with equality of all planar homomorphism counts. [Maehara](https://arxiv.org/abs/2610.09042) shows, among other results, how the family of all subdivisions of suitable cubic graphs recovers subcubic homomorphism counts. Here we change the targets and take one specific subdivision per stage. The mechanism that permits taking just one is a separation estimate for spectral expansions with algebraic coefficients.

## 1. Regular targets

Let $B$ be $G$ with two additional isolated vertices, put $m=|V(B)|$, and take $L=10(m+1)^2$ new indices called anchors. On the original $m$ indices and the anchors form a signed double cover $R(G)$ of the complete graph. Its vertices are $(v,\pm)$. Between distinct indices use the matching of equal signs if at least one index is an anchor or if the two indices are adjacent in $B$. Otherwise use the opposite-sign matching. There are no edges over a single index.

This graph has degree $m+L-1$. Vertices of the same sign have distance at most two using anchors. For opposite signs and two original indices, use an opposite-sign neighbor of the first and then a same-sign path of length at most two. Every original index has a distinct nonneighbor in $B$. This also covers pairs with exactly one anchor by starting at the original index. Between opposite-sign anchors use two nonadjacent original indices as intermediaries. Opposite signs above one index have no common neighbor, giving diameter three.

For equal-order inputs,

$$
G\sim H\quad\Longleftrightarrow\quad R(G)\sim R(H).
$$

For the forward implication, adjoining isolates preserves equality on planar tests by multiplication over components. Fix the signs of the images of a planar source and which vertices go to which anchors. On the remaining vertices each edge has weight $A$ or $J-I-A$ where $A$ is the adjacency matrix of $B$, $I$ is the identity and $J$ is all ones. Terms involving anchors give only constant factors. Expand the products. Each term uses edge deletions, contractions for equality, and ordinary adjacency conditions. The resulting graphs are planar, with adjacency loops giving zero and duplicate edges redundant. Summation proves the implication.

For the converse, the open neighborhood of an anchor misses at most $\binom m2$ pairs from a clique. That of any original vertex misses at least $L$, since it has an opposite-sign original neighbor nonadjacent to all its anchor neighbors. Hence a polynomial in the number of triangles at a vertex selects the original vertices, with values one on them and zero on anchors. A common polynomial works for the two targets by interpolation using the common degree. Attaching one triangle at a source vertex multiplies the weight of its image by twice its triangle count. Independent triangles realize powers, so this selection can be made at every source vertex by a linear combination of planar tests.

Among edges between original vertices the equal-sign edges have at least $L$ common neighbors and the opposite-sign edges have at most $2m$. Another polynomial selects the former. Its powers of the common-neighbor count are realized by adding internally disjoint two-edge paths parallel to the given source edge, retaining that edge. All vertex and edge attachments fit simultaneously in a plane drawing by using narrow edge strips and small free sectors at the vertices. The filtered counts are those for two disjoint copies of $B$. On connected sources divide by two, then remove the two isolates by correcting the single-vertex count. This recovers equality for $G,H$.


## 2. Removing spectral ambiguities

Put $T(G)=R(G)[K_3]$, replacing every vertex by a triangle and every edge by the full bipartite graph between the two triangles. The order triples, the degree becomes three times the old degree plus two, and the diameter stays three.

For any graph $X$, expand a homomorphism to $X[K_3]$ according to the set $S$ of source edges whose endpoints use the same base vertex. If $F/S$ contracts all these edges while retaining the others, then

$$
h(F,X[K_3])=\sum_{S\subseteq E(F)} h((V(F),S),K_3)\, h(F/S,X).
$$

The same loop and duplicate conventions apply. The empty-set term has coefficient $3^{|V(F)|}$ and every other nonzero term has fewer base vertices in the source. Induction recovers equality on all planar sources from equality after this replacement. The forward implication follows from the same formula. Thus $T$ preserves and reflects $\sim$.

The eigenvalues on the triangle-constant space are $3\lambda+2$ for adjacency eigenvalues $\lambda$ of $R(G)$, and on its complement they are $-1$. They are nonzero and no two eigenvalues are negatives of each other, even across two such targets. Otherwise one of $\lambda=-2/3$, $\lambda=-1/3$ or $\lambda+\mu=-4/3$ would violate algebraic integrality.

For two targets of the same order write $A_X$ for their adjacency matrices, $X$ denoting either target. Let $S$ now be the union of the **squared** eigenvalue sets. For $s\in S$ let $P_{X,s}$ be the corresponding orthogonal spectral projector of $A_X^2$, or zero if absent. There are common coefficients for both targets expressing $I,A_X,J$ as linear combinations of the $P_{X,s}$. For $I$ use ones. For $A_X$ use the unique signed eigenvalue of square $s$. For $J$ use the target order times the projector for the squared degree, by connectivity and regularity.

## 3. A single subdivision separates every nonzero coefficient array

For a graph $D$ with $m$ ordered edges define the multilinear form

$$
Z_D(W_1,\ldots,W_m)=
\sum_{\phi:V(D)\to [q]}\prod_{i=1}^m W_i(\phi(u_i),\phi(v_i)),
$$

where $u_iv_i$ is edge $i$ and the matrices are symmetric of size $q$. Take $q$ to be the common target order. For $\mathbf s=(s_1,\ldots,s_m)\in S^m$ put

$$
c_{\mathbf s}=Z_D(P_{X,s_1},\ldots,P_{X,s_m})
             - Z_D(P_{Y,s_1},\ldots,P_{Y,s_m}).
$$

Suppose $D$ has at most $2m$ vertices. For an integer $M\ge 2^{m^3}$ replace edge $i$ by a path of length

$$
\ell_i=2(M+m^{2i}),\qquad 1\le i\le m.
$$

We claim that for all sufficiently large $m$ depending only on the fixed target pair, any nonzero projector array $c$ defined above gives unequal counts from this one subdivision. Summing the internal vertices of each path replaces its matrix by $A_X^{\ell_i}$ or $A_Y^{\ell_i}$. The difference is exactly

$$
\sum_{\mathbf s} c_{\mathbf s}\exp(E_{\mathbf s}),\qquad
E_{\mathbf s}=M\log\left(\prod_i s_i\right)+\sum_i m^{2i}\log s_i.
$$

All nonzero $c_{\mathbf s}$ have absolute values between $\exp(-Cm)$ and $\exp(Cm)$ for a constant depending only on the two targets. Indeed the projectors have algebraic entries by interpolation. Work in a fixed number field containing all entries and eigenvalues. One positive integer $d$ clears the algebraic denominators of every entry. Then $d^m c_{\mathbf s}$ is integral, and all its conjugates have size at most exponential in $m$ since each sum has at most $q^{2m}$ terms, each a product of $m$ bounded factors. The nonzero norm has absolute value at least one. The same norm argument for two distinct products of $m$ members of $S$ bounds their difference below by $\exp(-C'm)$, since eigenvalues are algebraic integers. Each product is at most exponential, so the mean value theorem gives the same type of lower bound for the difference of their logarithms.

Consequently distinct products give exponents separated by at least $M\exp(-C''m)-O(m^{2m+1})$, greater than $m^2$ eventually. For equal products choose the largest index $i$ where the two tuples differ. Its term differs by at least $\delta m^{2i}$ where $\delta>0$ is the minimum spacing of distinct logarithms of elements of $S$. Lower indices together contribute at most $O(m^{2i-2})$. Thus distinct exponents are separated by at least a fixed positive multiple of $m^2$ for large $m$. The singleton spectrum case needs no spacing argument.

The term of greatest exponent with nonzero coefficient dominates the sum of all the others in absolute value, since their total relative contribution is bounded by $|S|^m\exp(2Cm-\Omega(m^2))$. This proves the claim.


## 4. A fixed sequence of cubic cores

Start with the square grid of side $j\ge 3$, triangulate each cell by the same diagonal and add one vertex outside joined to the boundary cycle. In this plane triangulation replace each vertex by a cycle on its incident edge ends in circular order and join corresponding ends along old edges. The resulting $D_j$ is simple, cubic and planar. It is 3-connected. Indeed deleting one original vertex leaves the triangulation connected because its neighbors are linked cyclically. Deleting any two original edges also leaves it connected, since each edge has two triangular detours with disjoint edge sets. If two deletions in $D_j$ hit different cycles, the surviving cycles or paths are connected via all but at most two original edges. If both hit one cycle, the unaffected cycles are connected and each surviving part of the damaged cycle still attaches to one of them. The one-deletion case follows as well.

Every fixed planar graph is a minor of every sufficiently late $D_j$. Contract the cycles to recover a graph containing the grid. To recall grid universality, draw the finite planar graph with polygonal edges, choose disjoint small vertex neighborhoods and disjoint thin strips along the edge interiors between neighborhoods. On a sufficiently fine square mesh route each edge by a grid path in its strip, connecting the ends belonging to each vertex by a connected mesh set in its neighborhood. Such routes exist by tracing the finitely many segments with mesh steps at distance tending to zero and reserving separate boundary intervals for the ends. Contracting the connected sets and paths gives the minor, after deletion of unused edges and vertices. A larger grid contains this same finite mesh.

Order the edges of each core in any fixed effective manner. With $m=|E(D_j)|$ take $M$ at least $2^{m^3}$ and larger than the preceding test order, with $f(M)\ge 4m$, using the least admissible value. The subdivision in Section 3 is $F_j$. Its size $N_j$ is between $M$ and $4mM$. Every cycle traverses a whole replacement path, giving the girth bound. A tree decomposition takes a central bag of all original vertices, and for each path attaches a chain of bags with its two endpoints and successive pairs of path vertices. This gives the treewidth bound. Even lengths give bipartiteness, subdivision preserves 2-connectivity, and distinct lengths fix every core edge setwise under an automorphism. As core vertices are determined by incident edges, every vertex is fixed. The length ratio tends to one since $m^{2m}/M$ tends to zero.

If $G\sim H$, the transformations in Sections 1 and 2 preserve planar equivalence and hence all the tests agree. Otherwise pick a planar distinguisher for $X=T(G),Y=T(H)$. Model it as a minor in every sufficiently late core. Put $I$ on edges of a spanning tree in each branch set, adjacency on one representative edge for each required adjacency, and $J$ everywhere else. The two values of $Z_D$ differ, since they are the desired counts times the same power of $q$ for unused vertices. Expanding these matrices using Section 2 shows that some $c_{\mathbf s}$ is nonzero. Section 3 gives disagreement at every sufficiently late stage.

## 5. Completeness and cospectrality

For precision about the degree of undecidability, start with a computably enumerable complete set $U$. In the recursively presented group

$$
\langle a,b,t\mid [a,t^n b t^{-n}]=1\ (n\in U)\rangle
$$

the indicated commutator vanishes exactly for $n\in U$. To prove the reverse implication take generators $a_i,b_i$ indexed by integers with just the relations $[a_i,b_j]=1$ for $j-i\in U$, and extend by the shift. Map $a,b$ to $a_0,b_0$ and $t$ to the shift. For $n\notin U$ the subgroup on $a_0,b_n$ in the base is free, by killing all other base generators. By [Higman's embedding theorem](https://www.jstor.org/stable/2414348) we may fix a finitely presented group containing this finitely generated group and fix words for its three generators.

The construction in [Slofstra, proof of Corollary 3.3](https://arxiv.org/pdf/1606.03140) takes a word and gives a binary linear system game admitting a perfect commuting strategy exactly when the word is nontrivial. The reduction of [Atserias et al., Theorem 6.5](https://arxiv.org/pdf/1611.09837) gives a pair of graphs quantum isomorphic in the commuting model exactly in this case. Unequal orders, if encountered, can be replaced by a fixed equal-order negative instance. Hence planar equivalence is co-computably enumerable hard, and it belongs to that class by enumerating planar tests. The dichotomy transfers hardness to any infinite subsequence. For computably enumerable indices membership follows by searching for a disagreement. A computable upper bound in target order for the onset of universal disagreement in the negative case would decide planar equivalence by using a single stage past this bound.

Finally positive pairs have cospectral targets since the planar cycles give all traces of powers of degree at least three, and the first two follow from order, simplicity and degree. One may replace any noncospectral transformed pair by a fixed cospectral negative pair in the range of $T$. We verify existence explicitly.

Take the four-by-four rook graph and the graph on $(\mathbb Z/4)^2$ with steps $\pm u,\pm v,\pm w$ where $u,v$ are the two coordinate vectors and $w=-u-v$. Both have degree six and adjacency square $4I+2J$. For the rook graph this follows by counting common neighbors. For the step graph the fifteen nonzero elements consist of the six steps, three doubles and six differences of distinct members of $\{u,v,w\}$. Each is an ordered sum of two steps in two ways, by the relation $u+v+w=0$, by the two signs of a double, or by exchanging the two summands of a difference. These exhaust the nonzero sums. Thus the graphs are cospectral by the common degree, square and trace. The first contains a four-clique, while the neighbors of zero in the second induce a six-cycle, with each positive step joined to the two negative steps other than its opposite. Hence the planar graph $K_4$ distinguishes them.

An orthogonal intertwiner of their adjacency matrices fixing the all-ones vector exists by the spectral theorem. Extend it by identity on the isolates and anchors. In the spaces constant and alternating on each pair of signs the cover adjacency acts respectively by $J-I$ and the signed adjacency with entries $+1$ on equal-sign matchings and $-1$ on opposite-sign matchings. On original indices this latter block is $2A_B-J+I$, and the cross blocks are all ones. The extended intertwiner thus intertwines both blocks. Triangle replacement preserves cospectrality by Section 2, and the reflection result retains the negative instance. Comparing characteristic polynomials and making the indicated replacement completes the promise reduction.

