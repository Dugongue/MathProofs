# The sharp edge count for reconstruction by bounded-degree graph tests

Let $d\ge4$, $h=d+1$, $D=2^{d-1}$. For every finite simple graph $G$ consider either of two sets of observations as the finite simple test graph $F$ ranges over maximum degree at most $d$.

1. The homomorphism counts $\operatorname{hom}(F,G)$.
2. The total numbers of independent sets in $\overline G\boxtimes F$ including the empty set. Here the channel is $\overline G$ and we count edges of the graph $G$ of distinguishable pairs.

**Theorem.** Either set of observations determines $G$ among all finite simple graphs if
$$
|E(G)|<(d+1)2^{d-1}.
$$
At equality the only ambiguity, up to isomorphism and interchange, is [Roberson's star pair](https://arxiv.org/pdf/2206.10321) padded to a common order by isolated vertices. Thus the bound is sharp regardless of any order restriction on the rival graph.

More generally, if $G$ has at most $D$ vertices of degree at least $D$ and admits any ambiguity, it contains one of the star graphs below with its possible isolated word omitted. In particular each nonempty trace in that construction has a separate representative outside the $h$ distinguished vertices.

The star graphs have $h$ coordinate vertices and the binary words on $h$ bits of one parity. Join each word to exactly the coordinates where it has a one, with no other edges. We prove the bound by separating high-degree vertices from the support of a difference of Boolean counting measures. For background on bounded-degree observations see [Cai and Young](https://doi.org/10.4230/LIPIcs.ITCS.2026.32) and [Maehara](https://arxiv.org/abs/2610.09042).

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


## 3. High-degree vertices and signed support

By Section 2 we need only consider ordinary homomorphism counts. Apply Section 1 to the two simple graphs giving equal observations. They have common order $n$. Call the graph $G$ red and its rival blue. For any vertex vector $z$ of either list form the pattern
$$
\Phi(z)=([u_s,z])_{s\ {\rm red}}.
$$
These entries are Boolean, and the pattern identifies the vector because the red rows span and the bilinear form is nondegenerate. If the red and blue pattern multiplicities agree, matching the vectors gives an isomorphism.

Assume the graphs are nonisomorphic. Subtract the blue counting measure on patterns from the red, obtaining a nonzero integer signed measure $\mu$. It vanishes on monomials of degrees at most $d$ by the alignment. Select a smallest coordinate set $T_0$ whose squarefree monomial has nonzero sum against $\mu$. Such a set exists by expanding point indicators as polynomials. Its size $k$ is at least $d+1$. Every proper marginal on $T_0$ vanishes by minimality, since every function on a proper coordinate subset is a linear combination of monomials on that subset. Therefore the projected signed measure changes sign along every cube edge and is a nonzero multiple of the parity signs.

Choose any $h$ coordinates $T$ of $T_0$. There exist $2^d$ distinct red vertices, one for each trace of one parity on $T$, whose patterns have strictly positive mass in $\mu$. Indeed every positive cell on $T_0$ contains at least one such vertex, and if $k>h$ the positive cells project onto every trace on $T$. Denote a chosen set of representatives by $P$. It follows also that each member of $T$ has degree at least $D$, by counting the patterns containing its coordinate.

Write $B$ for the set of red vertices of degree at least $D$. Every neighbor of every member of $P$ belongs to $B$. To prove this, suppose $s$ is such a neighbor and restrict $\mu$ to patterns with coordinate $s$ equal to one. This is a nonzero signed measure since the pattern of the chosen representative has positive mass. It annihilates all monomials of degree at most $d-1$ by multiplication by the coordinate $s$.

Any nonzero signed measure on a finite Boolean cube annihilating degrees through $j$ has support at least $2^{j+1}$. For $j=0$ this is the zero-total condition. For $j>0$, split along a coordinate taking both values on the support. Both slices are nonzero and annihilate degrees through $j-1$, by multiplication by the coordinate or its complement. Apply induction. For our restricted measure, integrality and zero total therefore give positive mass at least $2^{d-1}=D$. This mass is bounded by the number of red vertices with coordinate $s$ equal to one, which is $\deg_G(s)$. This proves the assertion.

If $|B|\le D$, then $P\cap B=\varnothing$. Indeed a member of the intersection would have at least $D$ distinct neighbors all in $B$ other than itself. In particular $P$ and $T$ are disjoint, giving the promised star subgraph, even with a separate vertex for the zero word if the parity is even. The number of edges between $P$ and $T$ is exactly $hD$.

## 4. The edge threshold

Suppose $|E(G)|\le hD$. The degree sum gives $|B|\le2h$. For $d\ge5$ we have $2h\le D$, so Section 3 applies. For $d=4$ we have $h=5$, $D=8$ and $|B|\le10$. If $|B|=10$ then all vertices outside $B$ are isolated, impossible since $P$ has sixteen distinct traces and at most one is empty. If $|B|=9$ the degree sum outside $B$ is at most eight. But at least seven members of $P$ lie outside $B$. For even parity at least six of them have degree at least two. For odd parity all seven have degree at least one and at least two have degree at least three since there are only five singleton traces. Both cases are impossible. Thus $|B|\le D$ again.

All $hD$ edges of the star must now occur and no others are possible under the assumed bound. This proves the strict reconstruction criterion. At equality the rival graph has the same edge count by the single-edge test in the first model, which is available also from the second model by Section 2. Applying the same argument with colors exchanged shows that both graphs are the stated parity graphs padded to the common order. They must have opposite parities since otherwise they are isomorphic.

## 5. Attainment

The even star has an isolated zero word while the odd star has no isolated vertex. For any test of maximum degree at most $d$, fix the sites sent to coordinate vertices and their particular images. All remaining sites must map to words. Edges within one type are impossible. Each word site has at most $d$ bits specified by incident edges, leaving at least one free bit. Flipping one free bit at each site bijects the assignments of opposite parities. Summing proves homomorphism equality. Adding equally many isolated vertices preserves it by treating connected source components separately.

Both graphs are triangle-free. For the clique targets in Section 2 the states are therefore the empty clique, singletons inducing the original graph and edge states adjacent only to the empty clique. Partition the sites by these three types. If an edge site has a nonempty neighbor the contribution vanishes. Otherwise each edge site contributes $hD$ choices and the singleton sites contribute the homomorphism count of their induced source graph. These contributions coincide, proving equality also in the second model. $\square$
