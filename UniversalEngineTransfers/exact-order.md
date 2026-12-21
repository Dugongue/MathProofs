# The exact order threshold for reconstruction by bounded-degree homomorphism and code counts

For a finite simple graph $G$ and an integer $d\ge4$, consider either of the following collections of observations over finite simple graphs $F$ of maximum degree at most $d$.

1. The numbers $\operatorname{hom}(F,G)$ of graph homomorphisms.
2. The numbers of all independent sets of $\overline G\boxtimes F$, where the bar denotes complement and $\boxtimes$ denotes strong product.

In the second observation model $\overline G$ is the confusability graph of a channel. We count all codes including the empty one.

**Theorem.** In each model the least order of a nonisomorphic indistinguishable pair is exactly
$$
2^d+d+1.
$$
The code observations determine the homomorphism observations without any order bound. For each finite order bound, all the information of the code observations can be obtained from one connected simple $d$-regular test of arbitrarily high girth, even with girth at least a positive constant depending only on $d$ times the logarithm of its order.

**Structure below the next mass threshold.** For the homomorphism observations, every indistinguishable nonisomorphic pair of order $n<3\cdot2^{d-1}$ has the following description. Put $h=d+1$.

* There is a common induced graph on $n-2^d$ vertices, called the core.
* To one copy add the even binary words of length $h$, and to the other add the odd words. The graph on words is either edgeless in both copies, or in each copy two words are adjacent precisely when they differ in a particular fixed coordinate.
* Each core vertex is joined to all words, no words, or precisely the words with one prescribed bit equal to one prescribed value. The rule is the same in both copies. Every coordinate occurs in a core rule of the last type.

Conversely, every pair built by those rules has equal homomorphism observations. The description allows isomorphic pairs. At the least order each coordinate occurs at exactly one core vertex.

The matching example in the first model is [Roberson's star construction, Lemma 4.3 and Theorem 4.6](https://arxiv.org/pdf/2206.10321). We prove the order bound by analyzing signed Boolean measures after aligning the target graphs. The alignment is related to [Cai and Young's work on Holant signatures](https://doi.org/10.4230/LIPIcs.ITCS.2026.32) and [Maehara's characterization for subcubic tests](https://arxiv.org/abs/2610.09042). We include all the arguments used here.

## 1. Alignment by moments

We allow a target with loops in this section. Suppose two symmetric zero-one adjacency matrices give equal homomorphism counts from every multigraph of maximum degree at most $d$, counting loops twice in the degree. For simple targets, equal observations of type 1 suffice since a source loop gives zero and parallel edges can be identified.

The matrices have the same order by the one-vertex test and the same eigenvalues by traces of powers on cycles, using a loop and a double edge in lengths one and two. For both matrices write
$$
M=U\Lambda U^\top
$$
with the same diagonal of nonzero eigenvalues, repeated with multiplicity, and with orthonormal columns of $U$. Regard the rows as vectors $u_x$ in one Euclidean space, writing $[p,q]=p^\top\Lambda q$.

**Alignment lemma.** Bases within the eigenvalue blocks can be chosen so that the two lists of vectors have equal sums of every polynomial of degree at most $d$.

For a proof take the moment tensors $T_j=\sum_x u_x^{\otimes j}$ for $0\le j\le d$. In any tensor product of these, pair the slots and contract each pair over a prescribed eigenvalue block. The result is a graph sum with the corresponding spectral projector on each edge of the pairing. Each such projector is a polynomial in $M$ with zero constant term, by interpolation including zero. Expanding gives counts from graphs with the edges replaced by paths of positive lengths. The degree bound is preserved, so these contractions all agree.

To see that this suffices, transform the tensor tuple by a random orthogonal matrix in each block, independently between blocks. Generate its rows successively, uniformly on the unit sphere perpendicular to the preceding rows. The distribution has full support, as also follows by orthogonalizing independent standard Gaussian rows. Every polynomial moment of the transformed tuple is a linear combination of the contractions just described. Indeed expand a monomial and integrate the last sampled row first. For a uniform unit vector in a subspace, odd coordinate moments vanish and even ones are a constant times the sum over pairings of products of entries of the orthogonal projection. This follows by polarizing the corresponding moment of a linear functional, a constant times a power of its squared projected norm by rotation invariance. The projection here is the identity minus the sum of the outer products of earlier rows. Substitution and backward integration leave only pairings within the same blocks.

The two random tuples consequently have identical polynomial moments. If the first tuple $T$ were outside the second compact orbit, the polynomial $L-\|Z-T\|^2$, made positive on both orbits by large $L$, would have strictly larger maximum on the first orbit. This contradicts equality of moments of all powers, since the $m$-th root of a nonnegative function's $m$-th moment tends to its maximum on a compact support for a continuous function. This proves the lemma.

A consequence used throughout is that $[u_x,z]$ is Boolean even when $z$ belongs to the other list. For fixed $u_x$ sum the nonnegative degree-four polynomial $[u_x,z]^2(1-[u_x,z])^2$. The sum on its own list is zero, hence so is the other sum.

## 2. Passing from codes to homomorphisms

For a graph $G$ form the graph $Q(G)$ on all cliques including the empty clique, adjacent when disjoint with union a clique. Its only loop is at the empty clique, which is universal. A code in $\overline G\boxtimes F$ is equivalent, by its fibers, to a homomorphism from $F$ to $Q(G)$.

Equal observations of type 2 give equal counts into the two such targets from multigraphs of maximum degree at most $d$. Indeed, subdivide every edge to a path of common length $l\ge3$, making a cycle for a loop. These are simple graphs of the allowed degree. The resulting count uses $M^l$ on each original edge, so for positive $l$ the difference of counts is a finite sum of exponentials $\rho^l$ with nonzero real bases by symmetry. Its vanishing for $l\ge3$ implies vanishing at one by Vandermonde inversion.

Apply the alignment lemma to the two clique targets, coloring the underlying graphs red and blue. For a monochromatic clique $C$ write $u_C$ for its vector. On the list of the same color the following identities hold whenever $C\cup D$ is a monochromatic clique of that color,
$$
[u_{C\cup D},z]=[u_C,z][u_D,z],\qquad [u_\varnothing,z]=1.
$$
Summing the square of each difference transfers the identities to the other list. Form a graph on all letters of both colors, joining $s,t$ when $[u_{\{s\}},u_{\{t\}}]=1$. This gives the original graphs within their respective colors. By symmetry and the identities, for any two monochromatic cliques, even of distinct colors, $[u_C,u_D]$ equals the product of the entries between their letters.

Suppose $T$ is the union of at most $d$ monochromatic cliques $C_i$, allowing empty cliques, with both colors represented. Write $N(T)$ for the common neighborhood of $T$. The numbers of all red and all blue cliques in $N(T)$ agree, counting the empty clique once per color, by summing $\prod_i[u_{C_i},z]$ on the two lists.

In fact the numbers of letters of each color there agree. Induct on $|N(T)|$, with the empty case immediate. For every nonempty clique $J$ in $N(T)$, possibly mixed, $T\cup J$ still has the required presentation by adding the letters of $J$ to existing slots of their own colors. Its common neighborhood is strictly smaller. Thus $J$ has equally many red and blue one-letter extensions in $N(T)$. If $b_{r,s}$ counts cliques there with $r$ red and $s$ blue letters, summation gives
$$
(r+1)b_{r+1,s}=(s+1)b_{r,s+1}\qquad(r+s\ge1).
$$
Telescoping at fixed $r+s$ gives $b_{j,0}=b_{0,j}$ for $j\ge2$. Cancelling these sizes and the empty clique in the equality of total counts proves the assertion for size one.

Consequently every product of at most $d$ red clique functionals has equal sums on the two **singleton** lists. With fewer than $d$ factors add empty slots as needed. With $d$ factors, express one red vector as a linear combination of blue clique vectors, possible because those vectors span the full space. All resulting products have both colors represented. Since red clique functionals span the dual, the singleton lists have identical moments through degree $d$. Expanding the product of the bilinear forms over the edges of a test graph now gives equal homomorphism counts to the original graphs, since each vertex uses a moment of order its degree. This proves the transfer.


## 3. Rigidity of a small signed measure

Let $\mu$ be a nonzero integer signed measure on a finite Boolean cube, annihilating all monomials of degree at most $d$ and having positive mass less than $3\cdot2^{d-1}$. Put $h=d+1$. We show that $\mu$ is the alternating measure on an embedded $h$-cube. More precisely, some $h$ coordinates take all binary patterns $x$, exactly one point of the support lies over each $x$, its weight is $\pm(-1)^{\sum_i x_i}$ with one global sign, and every remaining coordinate on the support is a constant, an $x_i$, or a $1-x_i$.

First, any nonzero signed measure annihilating degrees through $j$ has support at least $2^{j+1}$. For $j=0$ this is the zero-total condition. For $j>0$, split along a coordinate taking both values on the support. Both slices annihilate degrees through $j-1$, by multiplying by that coordinate or its complement, so induction applies.

Since $\|\mu\|_1<3\cdot 2^d<2^{d+2}$, integrality shows that some degree-$h$ monomial has nonzero sum. Project onto its $h$ coordinates. The projected measure has zero sums on every pair differing in one coordinate, by testing indicators of the other $h-1$ coordinates. It is thus a nonzero integer multiple of the alternating measure. The mass bound makes the multiple $\pm1$. Change the global sign if necessary and set $\epsilon(x)=(-1)^{\sum_i x_i}$.

For any further coordinate $t$ define
$$
a_t(x)=\epsilon(x)\sum_{z\ {\rm over}\ x} \mu(z)z_t.
$$
This is affine in the bits of $x$. Indeed its inner product with a parity character on any set of at least two of the $h$ bits is zero, since multiplying that character by $\epsilon$ leaves a parity character on at most $h-2$ bits, and the extra factor $z_t$ raises degree by at most one. The parity characters form an orthogonal basis, giving the assertion.

In every cell over $x$ the sum of absolute masses is an odd integer at least one. The number of cells where it exceeds one is strictly less than $2^{h-2}$, by $\|\mu\|_1<3\cdot2^{h-1}$. Everywhere else $a_t(x)$ is Boolean. An affine function with two nonzero variable coefficients fails to be Boolean on at least one corner of every two-dimensional face in those variables. Indeed adding each nonzero coefficient to the value at the base corner would have to flip its bit, and adding both would then leave the Boolean range. A non-Boolean affine function with at most one variable fails on at least half the cube. Hence each $a_t$ is Boolean everywhere and is a constant or a single literal.

Form the candidate measure $\mu_0$ having one point over each $x$ with the further coordinates $a_t(x)$ and mass $\epsilon(x)$. It annihilates degrees through $d$ by affine substitution. It agrees with $\mu$ on all cells of absolute mass one. In a cell of mass norm $1+2r$ with $r\ge1$, the difference has norm at most $2+2r\le4r$. Therefore
$$
\|\mu-\mu_0\|_1\le 2(\|\mu\|_1-2^h)<2^h.
$$
The support bound and integrality force equality of the measures.

## 4. The structure of all pairs below the threshold in the statement

Apply Section 1 directly to two simple graphs with equal homomorphism observations. Their common order is $n$. For each vector $z$ on either aligned list form its Boolean pattern
$$
\Phi(z)=([u,z])_{u\ {\rm on\ either\ list}}.
$$
These patterns distinguish distinct vectors because the rows of one list span the space and $\Lambda$ is invertible there. The rank-zero case simply gives two edgeless graphs. The difference of the two counting measures of patterns annihilates all monomials through degree $d$ by alignment. If this difference is zero, matching equal patterns gives a graph isomorphism by the form $[\ ,\ ]$.

Assume the graphs nonisomorphic and $n<3\cdot2^{d-1}$. Cancel equal patterns between the two lists with multiplicity. The cancelled vertices give identical induced graphs and identical adjacency to every vector, by injectivity of the patterns. They form the common core. By Section 3 the remaining vertices are exactly the even and odd halves of a cube of dimension $h=d+1$, up to interchanging the lists. In particular the core has size $n-2^d$. Each core vertex sees the cube by a constant or a single literal since its entry is one of the pattern coordinates.

For words $x,y$ of either parity let $L(x,y)$ be the bilinear form on their associated vectors. This Boolean function is symmetric, is zero on the diagonal and is affine in each word separately by the same pattern description. Its unique multilinear expansion thus has the form
$$
c+\sum_i b_i(x_i+y_i)+\sum_{i,j}D_{ij}x_i y_j
$$
with symmetric $D$. To see the separate degree restriction one can fix the other word and use uniqueness of multilinear expansion on the Boolean cube. Setting $x=y$ gives $c=0$, $D_{ii}=-2b_i$ and $D_{ij}=0$ for distinct indices. Thus
$$
L(x,y)=\sum_i b_i\,\mathbf1_{\{x_i\ne y_i\}}.
$$
Taking words differing in one and then two bits shows that every $b_i$ is zero or one and at most one is one.

If any bit were unused by the core rules, flipping that bit on every word would interchange the parity halves while preserving all edges, including the possible coordinate-difference rule between words. This would give an isomorphism fixing the core. Thus at least $h$ core vertices are necessary. We have proved $n\ge 2^d+d+1$ in the stated range. Larger orders already satisfy this inequality for $d\ge4$.

For the converse fix the subset of source vertices assigned to the core and their individual images, with all other vertices assigned to words. If word edges are forbidden, any edge between word sites makes the contribution zero. Otherwise each such edge uses just the one distinguished bit at each endpoint. Each edge from a word site to a core site imposes at most one bit condition, or else is always allowed or impossible. Thus every word site has at least one bit unused by its incident edges. Flip one such bit there, chosen deterministically from the fixed data. This bijects the extensions of the two parities. Summing proves the converse.

## 5. Attainment in both models

Use the star pair of Roberson cited above, writing the incidence rule in terms of bit values. The core is an independent set of $h$ coordinate vertices. Words are independent and coordinate $i$ sees the words with $x_i=1$. The even half contains the isolated zero word and the odd half has no isolated vertex. The converse in Section 4 proves equality of homomorphism observations.

Both graphs are bipartite. In any triangle-free graph $G$, the states of $Q(G)$ are the empty clique, the singletons inducing $G$ and the edge states adjacent only to the empty clique. Partition the source sites by these three types. If an edge site has a nonempty neighbor the contribution is zero. Otherwise every edge site contributes $|E(G)|$ choices, and the singleton sites give the homomorphism count into $G$ of their induced graph. The edge counts agree by testing a single edge. Thus the code observations coincide too, completing the threshold proof. The examples extend to every larger order by adding equally many isolated vertices to the graphs before complementation.


## 6. One regular test for a fixed order bound

Consider the finitely many targets $Q(G)$ up to a fixed order bound on $G$. All homomorphism counts into them are positive by the universal looped vertex. For each distinguishable pair choose a connected simple witness of maximum degree at most $d$, using multiplicativity over components. We can require at least two spare incidences, meaning that the sum of degree deficits from $d$ is at least two. For a singleton this holds immediately. Otherwise subdivide every edge to a common length $l\ge3$. By the Vandermonde argument in Section 2 some such length remains distinguishing, and the new sites give the deficits.

List the witnesses as $F_1,\ldots,F_t$, using a single one-vertex graph if the list is empty. For each distinguishable pair of targets $Q,Q'$ the polynomial
$$
\sum_{i=1}^t z^{i-1}\log\left(\frac{\operatorname{hom}(F_i,Q)}{\operatorname{hom}(F_i,Q')}\right)
$$
is nonzero. Choose a positive integer $z$ avoiding the finitely many roots over all pairs. The disjoint union of $z^{i-1}$ copies of each $F_i$ then distinguishes every distinguishable pair.

Order all copies along a path. For each consecutive pair send one spare incidence of each to the same new vertex. For even $d$ add $(d-2)/2$ loops there. For odd $d\ge5$ add $(d-3)/2$ loops and an edge to a private vertex carrying $(d-1)/2$ loops. Fill the remaining deficits for odd $d$ by attaching one new vertex per incidence with $(d-1)/2$ loops. For even $d$ the remaining deficit is even. Pair the missing incidences and send each pair to its own vertex with $(d-2)/2$ loops. All new vertices are forced to the universal looped image. This gives a connected $d$-regular multigraph $H$ retaining exactly the same counts.

### Restoring simplicity and girth

For large $g$ take a simple $d$-regular graph of girth at least $g+2$ on at most $\exp(C_d g)$ vertices. Here is a short existence argument. Set $h=g+2$ and take an even number $N$ just above $4d^{h+2}$. Maximize the edge count among simple graphs of order $N$, maximum degree at most $d$ and girth at least $h$. If there are two spare incidences, say at $x,y$ possibly equal, choose a vertex $z$ farther than $h$ from both, by the elementary bound on the sizes of balls. This vertex has full degree by maximality, since otherwise the edge $xz$ could be added. Pick a neighbor $w$ of $z$. Delete $zw$ and insert $xz,yw$. A cycle using one inserted edge is long by the old distances. One using both either contains an old path from $z$ to $w$ avoiding the deleted edge, of length at least $h-1$, or connects the two distant groups through old paths. This increases edge count without creating a short cycle. Since the total deficit is even, maximality proves regularity.

In one component remove a vertex and add an edge between two of its former neighbors. The remaining $d-2$ former neighbors are terminals of degree $d-1$. Distances between former neighbors before the insertion were at least $g$, so the resulting graph has girth and pairwise terminal distances at least $g$. Discard any components without terminals. Denote the result by $D_g$.

Subdivide each edge of $H$ to a path of length $l\ge g$, making each loop a cycle. Attach a private copy of $D_g$ to every internal site by joining that site to all terminals. The result is simple, connected and $d$-regular. It has girth at least $g$ by the subdivision lengths and terminal distances.

For each target with adjacency matrix $M$ use a diagonal matrix $W$ whose entry at $x$ is the number of fillings of one attached copy when its site maps to $x$. All these entries are positive by the looped universal vertex. The new count is the sum over assignments on $H$ using the edge matrix
$$
W^{-1/2}(W^{1/2}MW^{1/2})^l W^{-1/2}.
$$
Indeed each internal site receives precisely its extension weight. At $l=1$ this matrix is $M$.

For fixed $g$ multiply the differences of the new counts over all distinguishable pairs. An empty product is one. For positive $l$ the product is a finite linear combination of powers $\rho^l$ with nonzero bases by the spectral theorem, because sums and products preserve this form. The number of bases is bounded by a constant $b\ge1$ depending only on $H$ and the target family, independently of $g$. At $l=1$ this product is nonzero. Thus by the Vandermonde determinant at least one $l$ in $g,\ldots,g+b-1$ gives a nonzero product. That single graph distinguishes all distinguishable pairs. Indistinguishable pairs remain equal since the graph itself meets the degree bound.

Its order is at most a fixed multiple of $(g+b)\exp(C_d g)$. For sufficiently large $g$, the fixed factor and polynomial factor are absorbed by $\exp(g)$, proving the logarithmic girth assertion. $\square$
