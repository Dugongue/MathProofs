# Parity traces, short subdivisions and the first ambiguities in channel reconstruction

Fix $d\ge4$. For a finite simple graph $G$ consider two kinds of data indexed by all finite simple graphs $F$ of maximum degree at most $d$,
$$
H_G(F)=\operatorname{hom}(F,G),\qquad
C_G(F)=\#\{\text{independent sets of }\overline G\boxtimes F\}.
$$
We call these type 1 and type 2 respectively. The second counts all zero-error codes in a strong product with confusability graph $\overline G$. Thus structural conditions below apply to the graph $G$ of **distinguishable** pairs.

**Theorem A.** Either kind of data determines $G$ up to isomorphism among all finite simple graphs if any of the following holds.

* Fewer than $d+1$ vertices have degree at least $2^{d-1}$.
* For some $1\le s\le d$, the graph contains no $K_{s,2^{d-s}}$ as a subgraph.
* The open neighborhoods have VC dimension less than $d$.
* The graph contains no subdivision of $K_{d+1}$ with every edge replaced by a path of length one or two.

In particular degree-four tests suffice for every planar $G$. The maximum-degree threshold is sharp. In both models there are indistinguishable nonisomorphic pairs of maximum degree $2^{d-1}$ with just $d+1$ vertices of that degree. These examples also show that one cannot replace $K_{d+1}$ by $K_{d+2}$ in the stated one-target criterion.

For the code data there is an additional sufficient condition. Every vertex set $T$ whose neighborhood traces $\{N(v)\cap T:v\in V(G)\}$ include all subsets of one parity can be covered by at most $d$ cliques. In particular a partition of the whole graph into at most $d$ cliques suffices.

**Theorem B.** All nonisomorphic pairs with identical code data and order $n<3\cdot 2^{d-1}$ have the following form, up to interchanging the graphs. Set $h=d+1$.

1. The graphs have the same core on $n-2^d$ vertices. To it add an independent set indexed by the even binary words of length $h$ in one graph and by the odd words in the other.
2. Each core vertex sees all words, no words, or the words with a single prescribed bit value. Use the same rule in both graphs. Every coordinate is used by at least one rule.
3. No two core vertices testing distinct coordinates are adjacent.

Conversely these rules always give equal code data, allowing isomorphic pairs. The first possible order is $2^d+d+1$. At that order the only nonisomorphic pair up to exchange and isomorphism is [Roberson's star pair](https://arxiv.org/pdf/2206.10321), with the channel graphs given by complementation. The corresponding description for the homomorphism data drops rule 3 and additionally allows the words to induce a complete bipartite graph according to one fixed bit.

The proofs use the connection between bounded-degree homomorphism counts and moment tensors. For context see [Cai and Young](https://doi.org/10.4230/LIPIcs.ITCS.2026.32) and [Maehara](https://arxiv.org/abs/2610.09042). We supply the needed argument including the passage from whole codes to single letters.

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


## 3. Neighborhood traces

Call the graphs red and blue in either model. Write $w_s$ for the vector of a letter $s$, using singleton clique vectors in the second model. Map each letter vector $z$ from either list to the Boolean pattern
$$
([w_s,z])_{s\ {\rm red}} .
$$
These patterns distinguish distinct vectors. For the homomorphism model the red vectors span the ambient space and the form is nondegenerate. For the code model the red clique functionals span the dual and their values are products of the corresponding singleton entries.

If the pattern multiplicities agree, matching the vectors gives an isomorphism by the bilinear form. Otherwise take the red counting measure minus the blue counting measure on patterns. It annihilates all monomials through degree $d$. Choose a smallest set $T$ of red coordinates whose squarefree monomial has nonzero sum, possible because all functions on a Boolean cube are multilinear polynomials there. Thus $|T|\ge d+1$. Every proper marginal on $T$ of the difference measure vanishes by minimality. The projected weights on $T$ consequently change sign along every cube edge, so are a nonzero multiple of the parity signs.

Every pattern having the positive sign occurs in the red graph, as the trace on $T$ of an open neighborhood. In the code model $T$ cannot be covered by at most $d$ red cliques. Otherwise its monomial would be a product of at most $d$ clique functionals on the combined letter lists, contradicting their moment equality. This proves the extra code criterion.

Restrict $T$ to any $h=d+1$ of its coordinates. Their neighborhood traces still contain a full parity class, since deleting even one coordinate gives every pattern. In particular $d$ coordinates are shattered, meaning every subset occurs as a neighborhood trace. For any $s\le d$ of the $h$ coordinates, at least $2^{d-s}$ vertices are adjacent to all $s$. None can be among those $s$ vertices by absence of loops. This proves the first three criteria of Theorem A.

## 4. Finding a short subdivision

We prove a purely graph-theoretic fact. Suppose $T$ is an $h$-set with $h\ge5$ and all traces of one parity occur. Then $T$ is the branch set of a $K_h$ subdivision with every path of length one or two.

Retain the existing edges in $T$. For each missing pair we seek a distinct outside vertex whose trace contains the pair. Choose a representative for each available trace, preferring a vertex outside $T$ whenever possible. Representatives inside $T$ will be called lost traces. There are at most $h$ such traces.

**Even traces.** For each missing pair take its exact pair trace if available outside. Suppose $r$ requests remain. At least $r$ lost traces were pairs, so at most $h-r$ four-element traces are lost. For $h\ge6$ every missing pair is in $\binom{h-2}{2}\ge h$ four-element traces, leaving at least $r$ choices each. Distinct choices follow greedily.

For $h=5$, if there is a vertex adjacent to all other members of $T$, no missing pair can have its exact trace represented inside $T$. Indeed such a pair avoids every universal vertex of $G[T]$, while a trace of size two from inside $T$ must contain each universal vertex. Otherwise all four-element traces are external. Each remaining pair has three choices among these five traces. Four distinct requests have at least four choices in union, and five distinct requests have all five choices since no vertex is in five distinct pairs. Hall's theorem applies as $r\le5$.

**Odd traces with $h\ge7$.** For any $q$ requested pairs, their union of options among triples and five-element sets has size at least
$$
q\left(\frac{h-2}{3}+\frac{\binom{h-2}{3}}{10}\right),
$$
by double counting incidences. The factor is at least two. If $q\ge h$, removing at most $h$ lost traces gives Hall's inequality. For $1\le q<h$ just one pair has at least $(h-2)+\binom{h-2}{3}-h\ge h$ external choices.

**Odd traces with $h=6$.** If there is a universal vertex of $G[T]$, choose one such vertex. Every missing pair avoids it and lies in three triple traces avoiding it. All those traces are external. Since a triple contains at most three pairs, this proves Hall's inequality. Otherwise all five-element traces are external. Any single request has four such choices and any two or more distinct requests have at least five in union. For $q\ge6$ requests the union uses all six five-element traces since no vertex is in six pairs. The triple options add at least $4q/3-6$ external choices by incidence counting and the bound on losses. This suffices.

**Odd traces with $h=5$.** The full trace is external. A lost triple must come from a vertex with precisely one nonneighbor among the other four vertices. It is the complement in $T$ of that missing pair. Write $p$ for the number of lost triples. In the graph of missing pairs these give $p$ distinct edges, each with a designated degree-one endpoint. Removing the $p$ designated endpoints removes exactly those $p$ edges, so the total number of missing pairs is at most $p+\binom{5-p}{2}$. In particular $p\le4$, as the designated endpoints cannot be joined to each other.

If $p\le1$, the full trace compensates for the loss. Each requested pair belongs to three triples and each triple serves at most three pairs, so Hall's inequality holds. If $p=4$, all missing pairs form a star. The lost triples avoid its center and hence cannot serve any requested pair, giving the same conclusion.

For $p=2,3$ there are at most five missing pairs. Any $q$ of them have at least $q+2$ incident triples before losses. For $q=1,2$ this follows from three triples per pair and at most one shared triple per two pairs. For $q=3,4$, three pairs already use at least six triples by inclusion and exclusion. For $q=5$ two pairs must be disjoint since a pairwise intersecting edge family on five vertices is contained in a star or a triangle. Their six triples gain at least one more from a third pair. Thus even after losing up to three triples the full trace ensures Hall's inequality.

In each case the matching gives paths with distinct internal vertices outside $T$. This proves the graph-theoretic fact, hence the subdivision criterion. For $d=4$ the subdivision would give a $K_5$ minor and excludes planarity.


## 5. Rigidity of a small signed measure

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


## 6. The core and the parity classes

Now suppose $n<3\cdot2^{d-1}$ and the graphs are indistinguishable and nonisomorphic for the model under consideration. Repeat Section 3 with extra coordinates. Use $[u,z]$ for every vector $u$ of either target, including all monochromatic clique vectors in the code model, while $z$ still ranges over **letters**. The coordinates remain Boolean and the moments through $d$ still agree. Equal pattern multiplicities would yield an isomorphism. The signed difference is thus nonzero and its positive mass is at most $n$. Cancel equal patterns with multiplicity. The cancelled vertices form the same induced core with the same adjacency to every remaining letter because the patterns determine the vectors.

By Section 5 the remaining pattern points are a cube of dimension $h=d+1$, with the two graphs containing opposite parity halves, one vertex per word of the corresponding parity. Hence the core has order $n-2^d$. Each core vertex sees the words by a constant or a single literal since the corresponding coordinate was included in the patterns.

For any two words $x,y$ of either parity let $L(x,y)$ be the value of the bilinear form on their vectors. This Boolean function is symmetric, vanishes on the diagonal and is affine in each word separately, since each word vector also supplied a coordinate. Its multilinear expansion on the two cubes therefore has the form
$$
c+\sum_i b_i(x_i+y_i)+\sum_{i,j}D_{ij}x_i y_j
$$
with symmetric $D$. Substituting $x=y$ and using uniqueness of multilinear expansion gives $c=0$, $D_{ii}=-2b_i$ and $D_{ij}=0$ for distinct indices. Thus
$$
L(x,y)=\sum_i b_i\,\mathbf1_{\{x_i\ne y_i\}}.
$$
Evaluating at words differing in one and then two bits shows every $b_i$ is zero or one and at most one is one.

Any bit unused by the core rules could be flipped on every word to exchange the two graphs isomorphically, even when word adjacency is decided by that bit. Thus the core must use all $h$ bits, proving the order bound.

For the code model, each monochromatic edge supplies a clique coordinate. On the word cube this coordinate equals the product of the two endpoint functions by Section 2. Two literals on distinct bits have product one on precisely a quarter of the cube. This contradicts Section 5, which allows only constants and individual literals. In particular two core vertices testing distinct bits cannot be adjacent. If $L$ were decided by a bit $i$, every word as a vertex would test that bit on the word cube. A core vertex testing a different bit exists, and in its own color it has word neighbors since either parity allows either value of that bit. This would again give an edge between vertices testing different bits. Hence $L$ vanishes and the word sets are independent. This establishes the asserted necessity in both models.

## 7. Sufficiency and extremal pairs

For homomorphism data fix which source sites go to the core and their individual images. All remaining sites go to words. Each core neighbor imposes a constant or one bit condition. An edge between word sites is either forbidden or tests the one bit governing word adjacency. Thus at each word site some bit among $d+1$ is unused by all incident edges. Choose one such bit deterministically from this fixed information and flip it at the site. This exchanges the parity of every word while preserving all constraints, and is reversible. Summing gives equality of the homomorphism data.

For code data a site receives a clique. In the stated construction each clique consists of a core clique and possibly one word. Fix the core clique at each site and which sites receive words. The core requirements are identical on the two sides. Two adjacent sites cannot both receive words, since words are independent and cliques on adjacent sites must be disjoint with clique union.

At a word site its word must be adjacent to the core vertices at that site and at neighboring sites. Each of these core cliques tests at most one bit by rule 3. If the site's own clique tests a bit, all adjacent core cliques can only test that same bit or none, since their union with the site's clique must be a clique. Otherwise at most $d$ bits are tested in total. Any impossible constant or contradictory tests give zero on both sides. In all other cases at least one bit is free. Flipping a free bit at each word site gives the desired bijection of codes.

At order $2^d+d+1$ the core must test each bit exactly once and hence is independent for code data. Complementing individual bit names to make each test require one, exchanging parity halves if needed, gives exactly the star pair. In that pair the even graph has an isolated zero word and the odd graph has no isolated vertex. Every core vertex has degree $2^{d-1}$ and every word has degree at most $d+1<2^{d-1}$. One of the parity halves omits the all-ones word, so in that graph only the $d+1$ core vertices can have degree at least $d+1$. A subdivision of $K_{d+2}$ would require at least $d+2$ such vertices. This proves the sharpness assertions. $\square$
