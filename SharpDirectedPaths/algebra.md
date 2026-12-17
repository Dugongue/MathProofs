## Path polynomials at the sharp degree threshold

Brukhman's paper (arXiv:2612.09406) singles out paths of length $2d$. In a regular tournament on $2d+1$ vertices these visit every vertex. Write $P_T$ for the sum over all such ordered paths of the product of their arc variables. We study the entire witness set. The constructions below use no assertion about paths in general oriented graphs.

### 1. A regular completion preserving the entire path polynomial

Every oriented graph $G$ on $m$ vertices admits an explicit regular tournament $T$ on $2m+1$ vertices whose $P_T$ projects to the Hamiltonian path polynomial of $G$ by setting variables to zero or one. Each surviving path has a unique lift.

**Proof.** Complete $G$ arbitrarily to a tournament $A$. Make two copies of $A$, labelled original and primed. Put $i\to j'$ when $i=j$ or $j\to i$ in $A$, orient the other cross pairs oppositely, and add a vertex $z$ with all $i'\to z\to i$. An original of score $r$ in $A$ now has score $r+1+(m-1-r)=m$. Its copy has score $r+(m-1-r)+1=m$, as does $z$.

Fix a Hamiltonian path in the primed tournament. Such a path is obtained by inserting each next vertex immediately before the first vertex it beats, or at the end if there is none. Retain its arcs, the arc from its last vertex to $z$, and every arc from $z$ to the originals, giving these weight one. Keep the variables of $G$ and zero all remaining arcs. The first primed vertex has no incoming arc, so the path must begin there and follow the whole prefix through $z$. The suffix is precisely an arbitrary Hamiltonian path of $G$. This proves the assertion even over a commutative semiring.

### 2. VNP completeness on a fixed family of regular tournaments

Over every field there is a polynomial-time constructible family of regular tournaments for which $P_T$ is VNP-complete under polynomial projections. The reduction from directed Hamiltonian cycles on $n\ge2$ vertices needs just $4n+1$ tournament vertices.

**Proof.** Split vertex 1 into a source $s$ and sink $t$. Replace every other vertex $i$ by $a_i\to b_i$ of weight one. Route each non-loop arc $ij$ from $b_i$ (or $s$ for $i=1$) to $a_j$ (or $t$ for $j=1$), with its original variable. This graph is oriented even when both $ij$ and $ji$ occurred. A Hamiltonian path starts at $s$, ends at $t$, and uses every pair consecutively. Identifying the endpoints and contracting the pairs is a weight-preserving bijection to directed Hamiltonian cycles counted once, with no division by $n$. Apply result 1 to the complete input digraph with formal weights, fixing all arbitrary choices by label order. Hardness follows from the directed Hamiltonian cycle completeness theorem of Valiant, *Completeness Classes in Algebra* (1979), also summarized in [Testing Equivalence to the Hamiltonian Cycle Polynomial](https://arxiv.org/abs/2606.26653).

For membership sum over Boolean matrices $B$ of order $N=|T|$, with positions indexing rows and vertices indexing columns. Multiply by the exact-one indicator for every row and column, using $\sum_i b_i\prod_{j\ne i}(1-b_j)$ on each vector. The remaining factor is
$$
\prod_{k=1}^{N-1}\left(\sum_{u\to v} B_{ku}B_{k+1,v}x_{uv}\right).
$$
The summand has polynomial size and degree. Each permutation contributes exactly its path weight or zero, establishing membership.

### 3. A parsimonious permanent projection with quadratic overhead

For $n\ge2$, the permanent of order $n$ is a projection of $P_T$ on a regular tournament of order $16n^2+8n-1$ using only zeros, ones and distinct surviving variables. This construction works over every commutative semiring.

**Proof.** First allow opposite arcs. Use $2n+1$ gates $g_0,\ldots,g_{2n}$. Each cell $(i,j)$ has a triple $a,b,c$ with both directions on $ab$ and $bc$. The following list gives all external arcs.

* Row $i$ allows $g_{i-1}\to a_{ij}$ of weight $x_{ij}$ and $c_{ij}\to g_i$ for every $j$.
* Column $j$ has separators $q_{ij}$ immediately after cells $(i,j)$ in cyclic row order. Use arcs $c_{ij}\to b_{ij}\to a_{ij}$ already present in the triple, with links $q_{i-1,j}\to c_{ij}$ and $a_{ij}\to q_{ij}$ (indices cyclic modulo $n$). Add $g_{n+j-1}\to q_{ij}$ and $q_{ij}\to g_{n+j}$ for every $i$.

Unmarked weights are one. The only possible endpoints are $g_0,g_{2n}$ since they have indegree and outdegree zero respectively. Thus each middle vertex $b$ forces its triple to occur consecutively, in one of the two orders. Forward traversal enters and exits by the row ports, reverse traversal by the column ports. The first $n$ stages therefore select one cell per row. A column stage traverses a consecutive interval of the cyclic list of alternating separators and reverse triples. It must visit every separator of that column, since no other stage can reach them. Two selected cells would split the separators into at least two components, impossible in a single interval. Every column has at most one selection and hence exactly one. Once its missing cell is specified, the stage must begin immediately after it and finish immediately before it. This proves uniqueness, and any permutation supplies all the required traversals.

There are $4n^2+2n+1$ vertices including separators. To orient the graph, split each vertex except the source and sink into an input and an output joined by a unit arc, redirecting incoming and outgoing arcs accordingly. These pairs are forced as in result 2. Applying result 1 gives order $16n^2+8n-1$.

### 4. A face affinely equivalent to the Birkhoff polytope

The convex hull of the arc incidence vectors of the threshold paths in result 3 has a face integrally affinely isomorphic to the convex hull of the permutation matrices of order $n$.

**Proof.** Minimize the sum of the arc coordinates killed by the projection. The minimum is zero, attained by every permutation lift. On this face read off the coordinates of the row entry arcs as $X_{ij}$. These give the permutation matrices on the surviving paths. An affine inverse exists even before taking convex hulls. On a lifted path the forward triple arcs and the two row links have value $X_{ij}$, while the reverse triple arcs and their two cyclic links have value $1-X_{ij}$. The column gate enters $q_{ij}$ and exits from $q_{i-1,j}$ exactly when $X_{ij}=1$. All splitting arcs are fixed at one. In the regular completion the prefix and its link to the original source are fixed as well. All other coordinates are zero. These integral affine formulas invert the coordinate projection on vertices and hence on the whole face. In particular its dimension is $(n-1)^2$, since the row and column sums determine the last row and column, and the uniform matrix has a relative neighborhood of doubly stochastic matrices in this affine space by the Birkhoff–von Neumann theorem.

### 5. Simultaneous lower bounds for every row flattening

In the tournament of result 3, leave all arc weights except the row entry variables as independent parameters. Each threshold path uses at most one entry from each row, since those arcs share a tail. Take the component of degree one in each row. Over the rational function field of the parameters, its coefficient tensor has flattening rank at least $\binom nk$ across **every** split of $k$ rows against the other $n-k$. One common specialization attains equality in all these bounds. The generic geometric Segre border rank is therefore at least $\binom n{\lfloor n/2\rfloor}$.

**Proof.** Specialize as in result 3. The coefficient tensor is one on bijective column assignments and zero elsewhere. In the flattening, repeated columns on either side give zero rows or columns. Group the remaining assignments by their image sets. Each $k$-set pairs only with its complement, forming a nonempty all-ones block of rank one. Taking a representative per block gives an identity minor up to permutation. This minor remains nonzero as a polynomial in the parameters, over every field. The product over all splits is still nonzero at the same specialization. Finally all flattening minors of size $r+1$ vanish on sums of $r$ simple tensors and therefore on their Zariski closure.

The same specialization transfers any independently established lower bound for geometric Segre or partition border rank of the row permanent, because membership in either border-rank locus is closed. The flattening proof alone gives 20 at $n=6$. A bound of 32 would transfer if the corresponding six-row lower bound were established in the chosen characteristic. These statements concern the extracted tensor and do not give circuit lower bounds for the original polynomial.
