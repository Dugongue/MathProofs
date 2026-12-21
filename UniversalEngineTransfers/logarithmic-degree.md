# Logarithmic regular degree suffices to reconstruct every channel from total code counts

Let $A$ be a finite simple graph, viewed as a confusability graph. Write $c_A(X)$ for the number of all independent sets of the strong product $A\boxtimes X$, including the empty set. We use the entire count with no size grading.

**Theorem 1.** For every integer $d\ge4$ there is $\eta_d>0$ with the following property. Suppose $A,B$ each have fewer than $2^d$ vertices and $g_0$ is arbitrary. If $c_A(X)=c_B(X)$ for every connected simple $d$-regular graph $X$ with
$$
\operatorname{girth}(X)\ge\max(g_0,\eta_d\log_2|V(X)|),
$$
then $A$ and $B$ are isomorphic.

**Theorem 2.** For each $k\ge4$ there are two nonisomorphic channels of order $2^k+3(k+1)$ giving equal counts on *every* graph of maximum degree at most $k$. The examples extend to every larger order. Consequently for
$$
2^k+3(k+1)\le n\le 2^{k+1}-1
$$
the least sufficient regular degree for uniform reconstruction up to order $n$ is exactly $k+1$, even with the girth restrictions of Theorem 1.

The proof passes from all code fibers to individual channel letters. There can be exponentially many fibers. Applying a moment bound directly to them would lose the logarithmic degree estimate. We instead construct a common compatibility graph on the two alphabets, cancel higher cliques inside common neighborhoods and transfer the full available moment order to the letters.

For background, [Roberson](https://arxiv.org/abs/2206.10321) studied bounded-degree homomorphism indistinguishability, and [*Vanishing Signatures, Orbit Closure, and the Converse of the Holant Theorem*](https://doi.org/10.4230/LIPIcs.ITCS.2026.32) gives a characterization using signatures. Our use of eigenspaces and moments is closely related to [Maehara's subcubic characterization](https://arxiv.org/abs/2610.09042). We include the moment argument, with loops and general degrees, to make clear which mixed constraints are available.

## 1. From regular tests to unrestricted tests of bounded degree

Let $Q_A$ be the graph on independent subsets of $A$ with adjacency when the two subsets are disjoint and anticomplete in $A$. It has a unique looped vertex, the empty set, which is adjacent to all vertices. Code fibers give
$$
c_A(X)=\operatorname{hom}(X,Q_A).
$$
The same definition applies to $B$. We show that the hypothesis gives equal homomorphism counts into these two targets from all multigraphs of maximum degree at most $d$, with loops contributing two to the degree.

First, for every large integer $g$ there is a connected simple $d$-regular graph of girth at least $g+2$ and order at most $\exp(C_d g)$ for some constant $C_d$ depending only on $d$. Here is an elementary construction. Put
$$
U=\begin{pmatrix}1&2\\0&1\end{pmatrix},\qquad
V=\begin{pmatrix}1&0\\2&1\end{pmatrix},\qquad S_i=U^iVU^i
\quad(1\le i\le d).
$$
A nonempty reduced word in $S_i^{\pm1}$ expands to alternating nonzero powers of $U,V$ starting and ending with powers of $U$, since cancellation of adjacent boundary powers requires adjacent inverse letters. Nonzero powers of $U$ take $|y|>|x|$ into $|x|>|y|$ on column vectors and powers of $V$ reverse the roles. Thus the word is nonidentity. Reduce modulo $2L^{g+2}+1$ for a fixed integer $L\ge2$ bounding the maximum absolute row sum of each letter and inverse. The row sum bound precludes any new relation shorter than $g+2$. Join the left copy of each generated group element $x$ to the right copies of $xS_i$. A short cycle would yield such a reduced relation. Take a component, using the fourth power of the modulus as an upper bound for the group order.

Delete a vertex and join two of its former neighbors by an edge. The other $d-2$ neighbors are terminals, each deficient by one. In the deletion graph any two former neighbors are at distance at least $g$, allowing infinite distance. The new edge therefore preserves girth at least $g$ and all pairwise terminal distances at least $g$. Discard components without terminals. Call this graph $D_g$.

Fix a connected $d$-regular multigraph $F$. Replace each edge by a separate path of length $l\ge g$, a cycle for a loop. At each new interior site attach a fresh $D_g$ by joining the site to all its terminals. The result is simple, connected, $d$-regular and of girth at least $g$. The latter follows from the terminal distances and the path lengths.

In either target with adjacency matrix $M$, let $W$ be diagonal with entry at $x$ equal to the number of extensions into one attached copy when the site maps to $x$. Every entry is positive because the universal looped vertex is available. Summing along paths supplies the effective edge matrix
$$
W^{-1/2}(W^{1/2}MW^{1/2})^l W^{-1/2}.
$$
For fixed $g$, the resulting count for positive $l$ is a linear combination of powers $\rho^l$ with $\rho\ne0$, by real symmetry. The bases are products of $|E(F)|$ eigenvalues, so the number of distinct bases in the difference of the two counts is bounded by a constant $b$ independent of $g$. For $g\le l<g+b$, graph orders are at most a fixed multiple of $(g+b)\exp(C_d g)$. Choosing $\eta_d$ sufficiently small depending only on $C_d$, all these graphs meet the test condition for large $g$. The resulting consecutive equalities imply equality at $l=1$ by the Vandermonde determinant. This recovers the homomorphism counts on $F$ itself. Disjoint unions follow by multiplication.

Finally, for a multigraph of maximum degree at most $d$, fill each missing incidence by an edge to a new vertex with $(d-1)/2$ loops when $d$ is odd. For even $d$, pair the missing incidences arbitrarily and send each pair to its own vertex with $(d-2)/2$ loops. The total deficit is even in this case. The added vertices have forced image at the universal looped vertex, so the regular counts give the original counts exactly.

## 2. A common system of coordinates for the two targets

We prove a general implication of equal homomorphism counts on the multigraphs just obtained. The target adjacency matrices have equal orders by the one-vertex test and equal spectra by traces of powers using cycles, including a loop and a double edge. Diagonalize each as
$$
M=U\Lambda U^\top,
$$
where $\Lambda$ lists just the nonzero eigenvalues with multiplicities in the same order for both targets, and $U$ has orthonormal columns. Regard each row as a column vector $u_x$ in the resulting Euclidean space. Define
$$
T_j=\sum_x u_x^{\otimes j}\qquad(0\le j\le d).
$$
After a choice of basis within each eigenspace, all these tensors can be made identical for the two targets.

To see this, take any product of these tensors, pair its slots and prescribe a nonzero eigenvalue for every pair. Sum matching indices within that eigenvalue block for each pair. This complete contraction is a homomorphism sum on the multigraph of the pairing with each edge carrying the corresponding spectral projector. Each projector is a polynomial in $M$ with zero constant term by interpolation including zero. Expansion therefore expresses the contraction by subdividing edges into positive lengths, which keeps maximum degree at most $d$. All these contractions agree.

Here are details of why agreement gives the asserted bases. Independently in each eigenvalue block choose a random orthogonal transformation by sampling its rows successively and uniformly on the unit sphere perpendicular to the preceding rows. The resulting distribution has full support, as is also seen by orthogonalizing independent standard Gaussian rows. Every polynomial moment of the transformed tuple of tensors is a linear combination of the complete contractions above. Indeed, expand a monomial and integrate the last sampled row in each block first. For a uniform unit vector in a subspace with orthogonal projection $P$, odd moments vanish and an even moment of coordinate entries is a dimension-dependent constant times the sum over pairings of the products of entries of $P$. This follows by polarizing the moment of a single linear functional, proportional by rotational symmetry to the corresponding power of its squared projected norm. Substitute $P=I-\sum_i r_i r_i^\top$ over the earlier rows $r_i$ and continue backwards. Only pairings of input indices in the same block remain.

Thus the two random tuples have equal polynomial moments. Their orbits are compact. If the first tuple $T$ were outside the second orbit, the nonnegative polynomial $L-\|Z-T\|^2$ for sufficiently large $L$ would have strictly larger maximum on the first orbit. Taking high powers contradicts equality of moments, since the root of the moment of order $m$ tends to the maximum by full support. Hence the two tuples can be aligned as claimed.

## 3. A compatibility graph on both alphabets

Write the aligned vectors as $u_S$ for independent subsets $S$ of $A$ and $v_R$ for those of $B$. Use the symmetric bilinear form $[x,y]=x^\top\Lambda y$. The sums of every polynomial of degree at most $d$ over the two lists of vectors agree, counting multiplicities.

For a fixed $u_S$, the linear functional $f(z)=[u_S,z]$ is Boolean on the first list by the adjacency factorization. The sum of $f^2(1-f)^2$ is zero and hence also zero on the second list. Thus all cross values are Boolean. Moreover, for $S_1\cup S_2$ independent in $A$,
$$
[u_{S_1\cup S_2},z]=[u_{S_1},z][u_{S_2},z]
$$
on the first list by the definition of $Q_A$. Summing the square of the difference transfers this identity to the second list. The functional for the empty set is identically one on both lists by the same argument. All assertions hold with the roles reversed. These transfers use $d\ge4$.

Form a simple graph $H$ on the disjoint union of the letters of $A$ and $B$, colored red and blue respectively. For a letter $s$ let $w_s$ be its singleton vector in the appropriate list. Join $s,t$ when $[w_s,w_t]=1$. Within each color this is the complement of its channel graph. Consequently the red cliques index the first list and the blue cliques index the second. Denote by $w_C$ the vector of a monochromatic clique $C$, specifying its color also for the empty clique. The transferred identities and symmetry imply
$$
[w_C,w_D]=\prod_{s\in C,\ t\in D}[w_s,w_t]
$$
for arbitrary monochromatic cliques $C,D$, including different colors.

Let $N(T)$ be the common neighborhood of a set $T$ of letters in $H$, with $N(\varnothing)=V(H)$. If $T$ is a union of at most $d$ monochromatic cliques $C_i$, then the numbers of red and blue cliques contained in $N(T)$ agree, counting the empty clique once per color. Indeed these are the two sums of the polynomial $\prod_i[w_{C_i},z]$.

## 4. Cancelling all larger cliques

Call a presentation of $T$ by at most $d$ monochromatic cliques admissible if it reserves a slot for each missing color. Equivalently one can include empty cliques so that both colors appear and the total number is at most $d$. If $J$ is any clique in $N(T)$, possibly mixed, the presentation extends to $T\cup J$ by adding the vertices of $J$ to a slot of their respective color. This works because they are adjacent to all of $T$ and to one another.

**Claim.** For any such $T$, the numbers of red and blue letters in $N(T)$ agree.

Induct on the size of $N(T)$, with empty case immediate. For any nonempty clique $J$ in this neighborhood the common neighborhood $N(T\cup J)$ is strictly smaller, so its two letter counts agree. For $r+s\ge1$ write $a_{r,s}$ for the number of cliques inside $N(T)$ having $r$ red and $s$ blue vertices. Summing the just-proved equality of extension counts over these cliques gives
$$
(r+1)a_{r+1,s}=(s+1)a_{r,s+1}.
$$
For every $j\ge2$ this yields $a_{j,0}=a_{0,j}$ by telescoping along $r+s=j-1$. The total numbers of monochromatic cliques agree by Section 3. Cancelling the empty clique and every size at least two proves $a_{1,0}=a_{0,1}$.

The claim gives equality of sums over the two lists of *singleton* vectors of each product of at most $d$ clique functionals having an admissible presentation. In particular every product of two clique functionals is allowed, since $d\ge4$. The red clique vectors span the entire ambient space by orthonormality of the columns of $U$, and $\Lambda$ is invertible. Hence the clique functionals span its dual. We conclude
$$
\sum_{s\ {\rm red}} w_s w_s^\top
=\sum_{s\ {\rm blue}} w_s w_s^\top.
$$
Taking images shows that red and blue **singleton** vectors span the same subspace.

It follows that all products of at most $d$ red singleton functionals have equal sums on the two singleton lists. For fewer than $d$ factors this follows directly from the claim. With exactly $d$ factors, express one red singleton vector as a linear combination of blue singleton vectors by the span identity. Each resulting product has both colors present, so the claim applies without an extra slot. This step preserves the last available moment order.

## 5. Boolean moments identify all letters

Map each singleton vector $z$ of either list to the Boolean vector
$$
\Phi(z)=([w_s,z])_{s\ {\rm red}}.
$$
The map is injective on the set of distinct singleton vectors in the union. Indeed these coordinates determine $[u_C,z]$ for every red clique by multiplication. Such functionals span the dual.

The difference of the two counting measures on these Boolean vectors annihilates every monomial of degree at most $d$ by Section 4. Any nonzero signed measure on a finite Boolean cube annihilating all monomials of degree at most $j$ has support of size at least $2^{j+1}$. For $j=0$ this is the zero total mass condition. Otherwise there is a coordinate taking both values on the support. Restricting to either slice gives a nonzero measure annihilating all monomials of degree at most $j-1$, by multiplication with the coordinate or its complement. Induction gives the bound.

There are fewer than $2^{d+1}$ letters across the two lists, so the difference vanishes. Injectivity gives a bijection of the two alphabets matching singleton vectors exactly, including multiplicities. The form $[\ ,\ ]$ then preserves their compatibility graphs and hence the channel graphs. This proves Theorem 1.

## 6. Examples at the degree threshold

Fix $k\ge4$, put $h=k+1$, and construct two bipartite graphs $C_0,C_1$. Both have literal vertices $(i,b)$ with $1\le i\le h$, $b\in\{0,1\}$, and one private leaf attached to each $(i,1)$. In $C_j$ add a row vertex for each binary word of length $h$ with parity $j$, adjacent to the $h$ literals $(i,x_i)$ specified by the word $x$. There are $2^k+3(k+1)$ vertices. The degrees distinguish leaves, rows and the two literal types, since the literal degrees are $2^{k-1}$ and $2^{k-1}+1$. A row adjacent to no higher-degree literal exists precisely for parity zero. Thus the graphs are nonisomorphic.

Every simple source graph of maximum degree at most $k$ has the same number of homomorphisms to $C_0,C_1$. Fix the set of source vertices sent to rows and assign every other vertex to a literal or leaf. The constraints among already assigned vertices are identical. Adjacent row sites are impossible, as is a row adjacent to an assigned leaf. Otherwise each row site has at most $k$ specified coordinates from its neighbors. Contradictory specifications give zero for both targets. Consistent specifications leave at least one coordinate free, so either parity has the same number of completions. Multiply over row sites and sum over the fixed data.

Take the channel graphs $A_j=\overline{C_j}$. Since $C_j$ is triangle-free, the vertices of $Q_{A_j}$ are the empty set, singletons and edges of $C_j$. The empty set is universal and looped. Each edge state is adjacent only to the empty state, and the singletons induce $C_j$. In any test graph partition sites by these three types. A site of edge type must have only empty neighbors, and then has $|E(C_j)|$ choices, the same for both targets. Singleton sites supply precisely the homomorphism count to $C_j$ from their induced graph. Hence all the stated code counts agree. Adding the same number of isolated vertices to the two $C_j$ preserves nonisomorphism and the argument, giving arbitrary larger orders. This proves Theorem 2. $\square$

## 7. Recovering every fiber size without a bound on channel order

There is a further conclusion independent of the size cutoff. For an arbitrary graph $F$ define the polynomial
$$
P_A(F;\mathbf z)=\sum_{I\ {\rm independent\ in}\ A\boxtimes F}
\prod_{v\in V(F)}z_v^{|I_v|},
$$
where $I_v$ is the fiber over $v$.

**Theorem 3.** For any finite channels $A,B$, any $d\ge4$ and any $g_0$, the following observations have exactly the same distinguishing power.

* Total code counts on connected simple $d$-regular tests with the girth restrictions of Theorem 1.
* The entire polynomials $P_A(F;\mathbf z)$ on all simple graphs $F$ of maximum degree at most $d$.

In particular the first observations determine the number of homomorphisms into $\overline A$ from every such $F$, as the coefficient of $\prod_v z_v$.

**Proof.** Suppose the first observations agree. The alignment and cancellation arguments in Sections 1–4 use no bound on order. They show that for every admissibly presented $T$, the numbers of red and blue cliques of *each* fixed size in $N(T)$ are equal. For size zero this is automatic, for size one it is the claim, and for larger sizes it is the telescoping equality in its proof.

Fix a size $j$. Consider a product of $l\le d$ red clique functionals $[u_C,z]$ and sum over red clique vectors of size $j$, or over blue ones of size $j$. For $l<d$ these sums coincide by the preceding paragraph, adding empty slots where needed. For $l=d$, express one red clique vector as a linear combination of blue clique vectors. This is possible since the blue clique vectors span the ambient space. Every resulting product has both colors represented, hence its sums also agree. Since the red functionals span the dual, the moment tensors through order $d$ of each fixed size class agree in full.

For any prescription of sizes $j_v$ on $F$, the corresponding coefficient is the sum over clique vectors of these sizes of the product of $[w_C,w_D]$ over edges. Expand each bilinear form in coordinates. Every vertex contributes a moment entry of its size class of order equal to its degree. The equality just obtained proves equality of coefficients. The reverse implication follows by setting all variables to one. $\square$
