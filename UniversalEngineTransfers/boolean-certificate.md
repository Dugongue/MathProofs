# A Boolean certificate for bounded-degree homomorphism indistinguishability

**Theorem 1.** Let $G,H$ be finite simple graphs and $d\ge4$. The following are equivalent.

1. For all finite simple $F$ of maximum degree at most $d$ one has $\operatorname{hom}(F,G)=\operatorname{hom}(F,H)$.
2. On the disjoint union of their vertex sets, colored red and blue respectively, there is a simple graph $J$ inducing $G$ and $H$ on the two colors such that every set of at most $d$ vertices has equally many red and blue common neighbors.

The empty set is included in the second condition. Only the cross edges of $J$ need to be supplied. This certificate can be verified in deterministic polynomial time even for $d$ supplied in binary. Consequently the decision problem for arbitrary $d\ge4$ is in NP, and it is graph-isomorphism hard already at each fixed such $d$.

**Theorem 2.** The analogous equivalence problem for total counts of independent sets in $\overline G\boxtimes F$ and $\overline H\boxtimes F$ also has a certificate consisting solely of the cross edges. It has deterministic verification time $N^{O(\log N)}$ for $N=|V(G)|+|V(H)|$, polynomial for bounded neighborhood VC dimension of the proposed joint graph. The certificate gives a bijection on codes preserving the size of the fiber at every source vertex. We specify the precise test in Section 4.

For background, [Cai and Young, Corollary 39](https://doi.org/10.4230/LIPIcs.ITCS.2026.32) give a characterization by orbit closure and decidability for the first problem. [Maehara](https://arxiv.org/abs/2610.09042) gives a real isometry characterization in the subcubic case. Our argument uses the fourth moment to force all cross entries to be Boolean. We make no claim about the same certificate at degree three.

## 1. From source graphs to simultaneous moments

We use finite undirected targets with adjacency entries zero or one, allowing loops. Suppose their homomorphism counts agree on simple graphs of maximum degree at most $d$. They then agree on multigraphs of the same degree bound, loops counting twice. Indeed subdivide every edge to a path of common length $l\ge3$, making a cycle for a loop. These are allowed simple graphs. Summing over interior vertices puts $M^l$ on every edge, where $M$ is the target adjacency matrix. For positive $l$ the difference of counts is a finite sum of powers $\rho^l$ with nonzero real bases by symmetry. Equality for all $l\ge3$ gives equality at $l=1$ by the Vandermonde determinant.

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


## 2. The common-neighbor certificate

Use the notation of Section 1 with the two target vertex lists distinguished by color. For each two vertices on either list join them when their vectors have pairing one. This defines the graph $J$ in Theorem 1 by the Boolean assertion and the loopless targets. The common-neighbor totals of a set $S$ are the sums, over their respective lists, of the polynomial
$$
\prod_{s\in S}[u_s,z].
$$
They agree for $|S|\le d$, proving necessity.

Conversely, fix $F$ of maximum degree at most $d$, and color its sites in any way. Count homomorphisms to $J$ respecting colors. Recoloring one site does not change the count. For each assignment of the other sites respecting their edges, the available images of the site are the common neighbors of its neighbors' images in the chosen color. The certificate equates these two numbers. With fixed orderings of the two color classes, match available images by their ranks. This gives a bijection whose inverse recolors the site back using the same neighbor images. Recolor all vertices one at a time, taking the all-red count to the all-blue count.

## 3. Polynomial verification and hardness

For each vertex $s$ in $J$ let $f_s$ be its neighborhood indicator as a column vector on all vertices. Take the rational span $W_0$ of the constant one vector. Recursively form
$$
W_{i+1}=W_i+\sum_s f_s\circ W_i,
$$
where $\circ$ means entrywise multiplication. By induction this is the span of all common-neighbor indicators using at most $i+1$ vertices. Stop at $d$ or upon stabilization, whichever comes first. Equality at one step gives equality forever. There are at most $N$ strict increases. Test that the sign vector, one for red and minus one for blue, is orthogonal to the final space.

This is a polynomial-time procedure. At each stage retain an independent subset of the actual Boolean columns by rational elimination. At most $N$ retained columns produce at most $N^2+N$ candidates at the next step, and the relevant minors have polynomial bit length by the determinant bound. Empty targets are immediate. The procedure uses no enumeration of $d$-tuples or integers up to a possibly very large $d$.

For graph-isomorphism hardness, replace an arbitrary simple graph by its corona, adding one private leaf per vertex. The resulting adjacency matrix in the natural order is
$$
\begin{pmatrix}A&I\\ I&0\end{pmatrix}
$$
and has zero kernel. Isomorphism of coronas recovers isomorphism of the graphs. Components consisting of single edges account for isolated original vertices, and in the other components deleting all leaves gives the nontrivial original components.

For clarity, on nonsingular targets equal observations force isomorphism by Section 1. With order $n$, the aligned rows are orthonormal bases of $\mathbb R^n$. For any vector $u$ in the first basis, write its coordinates in the second basis as $a_i$. The degree-three and degree-two moments give $\sum_i a_i^3=\sum_i a_i^2=1$ by testing the Euclidean functional with vector $u$. Each $a_i\le1$, so equality forces $a_i$ equal to zero or one. The bases agree up to permutation, preserving the adjacency pairing. This proves the hardness assertion, in agreement with the nonsingular result of Cai and Young.


## 4. A second exact certificate for channel observations

Take $G,H$ as graphs of distinguishable pairs. As before, seek a joint simple graph $J$ on their disjoint union inducing both graphs. For the code data in Theorem 2 impose this condition,
$$
\#\{\text{red letters in }N(T)\}=\#\{\text{blue letters in }N(T)\}
\quad\text{whenever }T\text{ is a union of at most }d\text{ cliques of }J.
\tag{1}
$$
Here $N(T)$ is the common open neighborhood, with $N(\varnothing)=V(J)$. A clique may be mixed in color. The certificate is the existence of such a $J$.

**Sufficiency.** A code is a choice of a clique at every site with the cliques at adjacent sites disjoint and completely joined. The empty clique is allowed. Prescribe a size at each site, give the letters in each site an order, and initially require all letters to be red. Recolor the individual positions one at a time. At a given position the other letters at that site form a clique, and they are joined completely to each of the at most $d$ neighboring cliques. Their union with those neighboring cliques can therefore be covered by $d$ cliques. Indeed add the other letters of the site to any one neighbor clique, or use a single clique for an isolated site. All images available at the position are exactly the common neighbors of this union in the chosen color. Condition (1) equates their numbers. Rank matching as before gives a bijection of the ordered assignments, leaving all other positions unchanged.

At the end divide both counts by the product of factorials of the site sizes. This proves equality for each size prescription separately. A bijection on unordered codes can also be made directly. To recolor one whole site, fix all others and use the argument just given at its positions. The numbers of unordered choices of that size are equal by dividing by its factorial. Match these unordered choices by their ranks under fixed orders, then continue to the next site. This preserves all sizes.

**Necessity.** For each graph use as target the graph of all its cliques with an edge between disjoint cliques whose union is a clique. The empty clique is looped and universal. Code data are the homomorphism counts to this target. Apply Section 1, writing $u_C$ for the aligned vector of a monochromatic clique and $w_s=u_{\{s\}}$ for each letter. Form $J$ by joining letters $s,t$ when $[w_s,w_t]=1$.

For a monochromatic clique union $C\cup D$ in one color the identity
$$
[u_{C\cup D},z]=[u_C,z][u_D,z]
$$
holds on the list of that color by adjacency. Summing the square of the difference transfers the identity to the opposite list. Likewise $[u_\varnothing,z]=1$ for all states. Thus by symmetry $[u_C,u_D]$ for any two monochromatic cliques is the product of the entries between their letters, including for opposite colors.

First take $T$ to be the union of at most $d$ monochromatic cliques $C_i$, requiring both colors to appear, using empty slots if needed. Summing $\prod_i [u_{C_i},z]$ over the two lists shows that the numbers of all red and all blue cliques in $N(T)$ agree. We claim equality of the counts of individual letters there. Induct on $|N(T)|$. For each nonempty clique $K$ in $N(T)$, possibly mixed, extend the presentation to $T\cup K$ by adding the letters of $K$ to existing slots of their respective colors. The common neighborhood becomes strictly smaller. By induction $K$ therefore has equally many red and blue extensions. If $b_{r,s}$ counts cliques in $N(T)$ with $r$ red and $s$ blue letters, summation over such cliques gives
$$
(r+1)b_{r+1,s}=(s+1)b_{r,s+1}\qquad(r+s>0).
$$
Telescoping gives $b_{j,0}=b_{0,j}$ for $j\ge2$. Cancel these sizes and the empty clique in the two totals to obtain the claim, including the empty base case.

The claim handles products of $d$ monochromatic clique indicators with both colors present. If all $d$ factors are red, express one of their vectors as a linear combination of blue clique vectors. This is possible since the rows of either spectral matrix $U$ span the ambient space. Now every term has both colors present. The all-blue case is identical, and products with fewer factors are padded by empty cliques. We have established (1) for all presentations by monochromatic cliques.

It remains to allow mixed cliques **within** a slot. Induct on the number of mixed slots. Write one such clique as a red part $C$ and a blue part $D$. Let $b_s$ be the indicator that letter $s$ is adjacent to all letters in the other slots, and let $\epsilon_s$ be one on red and minus one on blue. Form the linear functional
$$
L(z)=\sum_s \epsilon_s b_s [u_C,w_s][z,w_s].
$$
For any red clique $E$ compatible with $C$, the value $L(u_E)$ is zero by induction, since the chosen slot can now use the red clique $C\cup E$. Consequently the sum of
$$
[u_C,z]L(z)^2
$$
over the red **clique** list vanishes. This polynomial has degree three. Its sum over the blue list also vanishes. Every summand there is nonnegative since the bracket is Boolean. In particular $[u_C,u_D]=1$ because the mixed slot was a clique, so $L(u_D)=0$. This is precisely the required balance. This proves necessity.

## 5. Checking the second certificate

Let $N\ge2$ be the combined order. For a clique $C$ of $J$, let $f_C$ be the indicator of $N(C)$ on the combined vertices. The span of all such columns is generated by columns of cliques of size at most $\lfloor\log_2 N\rfloor$. Indeed if $C$ is larger, some trace $U\subseteq C$ fails to occur as $N(v)\cap C$. The entrywise identity
$$
\prod_{s\in U} f_s\prod_{s\in C\setminus U}(1-f_s)=0
$$
expresses $f_C$ in terms of the columns of proper subcliques by expansion. Induct on size. The same argument uses the VC dimension of the open neighborhoods of $J$ in place of the logarithmic bound, since every set above that dimension has a missing trace.

Take a basis of the indicated clique columns and apply the iteration of Section 3 with these columns in place of the individual $f_s$. Multilinearity gives exactly the span of common-neighbor indicators for unions of at most $d$ cliques. Again testing orthogonality to the sign vector suffices. Listing the short cliques gives the claimed $N^{O(\log N)}$ verification bound. If supplied with a valid constant upper bound on VC dimension the verification is polynomial. This bound can itself be checked by testing all sets one larger for missing traces. The cases $N<2$ are immediate.

Since (1) implies the certificate of Theorem 1, equality of the code data implies equality of the ordinary homomorphism data. Applying the corona construction to the distinguishability graphs gives graph-isomorphism hardness also for the code problem. $\square$
