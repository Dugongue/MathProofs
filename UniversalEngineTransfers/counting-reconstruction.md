# Reconstructing a channel by counting codes with highly connected auxiliaries

For nonempty finite simple graphs $A,X$, write $AX$ for the strong product and $Z_A(X)$ for the total number of independent sets in $AX$, including the empty set. This is one unweighted count. There is no requirement to distinguish the sizes of the codes.

**Theorem.** Fix arbitrary integers $g\ge3$ and $k\ge1$. Two finite nonempty graphs $A,B$ are isomorphic if and only if $Z_A(X)=Z_B(X)$ for every $k$-vertex-connected auxiliary $X$ of girth at least $g$.

The proof converts the count to a graph homomorphism problem, removes restrictions on the testing graphs, and recovers the original channel from the homomorphism target. The last step accounts for independent sets with identical compatibility neighborhoods.

## 1. The target of the counting problem

Form a graph $Q_A$ whose vertices are the independent sets of $A$, including the empty set. Join two vertices when their sets are disjoint and have no edge between them. This graph permits loops, and the empty set is its only looped vertex. It is adjacent to every vertex. For a simple graph $X$,
$$
Z_A(X)=\operatorname{hom}(X,Q_A).
$$
Indeed the fiber above each site of $X$ is independent, and the condition on adjacent sites says precisely that their two fibers are compatible. This correspondence is bijective.

## 2. Removing connectivity constraints

For any required number $m$ of terminals there is a finite $k$-vertex-connected graph $D$ of girth at least $g$ with $m$ vertices pairwise at distance at least $g$. We include an existence proof. For a large integer $h>2mg+g$, a random graph on $n$ vertices with edge probability $n^{-1+1/(2h)}$ has expected edge count of order $n^{1+1/(2h)}$ and expected number of cycles of length below $h$ of order at most $O_h(\sqrt n)$. Deleting an edge from each short cycle in a suitable realization gives a graph with more than $2kn$ edges and girth at least $h$.

Choose an induced subgraph of minimum order $v\ge2k$ having more than $2k(v-k)$ edges. The complete-graph bound excludes $v=2k$ and $v=2k+1$, so minimality implies minimum degree greater than $2k$. If it had a separation of order less than $k$, each side including the separator would have more than $2k$ vertices by the degree bound. Applying minimality to the two sides and adding gives at most $2k(v+|S|-2k)\le2k(v-k)$ edges, with $S$ the separator. This is impossible. On a shortest cycle choose $m$ vertices spaced at least $g$ apart around the cycle. They have distance at least $g$ since a shorter path than the shorter arc would give a shorter cycle. This proves the assertion.

Now let $X$ have girth at least $g$ and $m\ge k$ vertices. Glue $t\ge1$ copies of such a $D$ onto $X$, identifying their terminals with all vertices of $X$ in the same fixed order. Keep all nonterminal vertices separate between copies. The result is simple and has girth at least $g$, because any cycle crossing from one part to another through a copy must travel between different terminals. Deleting fewer than $k$ vertices leaves each copy connected and at least one common terminal, so the result is $k$-vertex-connected.

For a homomorphism $f:X\to Q_A$ let $b_f$ be the number of extensions of its terminal assignment to one copy of $D$. One has $b_f\ge1$ by assigning the looped universal vertex to every nonterminal. The count on the glued graph is
$$
\sum_{f:X\to Q_A} b_f^t.
$$
Equality of these sums for $A,B$ for all positive $t$ implies equality at $t=0$ by Vandermonde inversion on the union of their distinct positive bases. Thus the original counts agree on all such $X$. Taking $X$ edgeless of order $k$ gives $|V(Q_A)|=|V(Q_B)|$. Adding isolated vertices then removes the order restriction.

## 3. Removing girth constraints

Allow any finite test multigraph $F$, with loops. Replace each edge by a path of common length $l\ge g$, using separate new internal vertices. A loop becomes a cycle of length $l$. The resulting graph is simple of girth at least $g$. If $M$ is the adjacency matrix of the target $Q$, its homomorphism count on this subdivision is
$$
\sum_{f:V(F)\to V(Q)}\prod_{uv\in E(F)}(M^l)_{f(u),f(v)}.
$$
Edges are repeated according to their multiplicity. The formula follows by independently filling each path. A real symmetric matrix has a spectral decomposition, so for positive $l$ this expression is a finite linear combination of powers $\lambda^l$ of nonzero real numbers, including possibly negative numbers. Zero eigenvalues contribute nothing. Equality for all consecutive $l\ge g$ implies equality at $l=1$ by the same Vandermonde argument. This gives all homomorphism counts, including tests with loops.

For completeness these counts determine $Q$. Partition maps by the equality partition of the source vertices. The total count is the sum, over all partitions, of the injective homomorphism counts from the corresponding quotient multigraphs. Induction on order recovers every injective count. Taking the two targets as tests gives injective homomorphisms in both directions, which must be bijections preserving all edges and loops by equality of the edge counts. Thus $Q_A\cong Q_B$.

## 4. Extracting the original vertices

In $Q_A$ group vertices by their identical open neighborhoods, including a vertex itself when looped. The empty set has its own class and is recognizable by its loop. For every other neighborhood $U$ let $m_U$ count all vertices with that neighborhood, and let $n_U$ count just those arising from singletons. We show how to recover $n_U$ from $Q_A$.

If an independent set $S$ has size at least two, then
$$
N_{Q_A}(S)=\bigcap_{v\in S}N_{Q_A}(\{v\}),
$$
and this intersection is strictly smaller than each participating neighborhood. Indeed another singleton from $S$ belongs to that singleton's neighborhood and does not belong to the intersection. Distinct singleton vertices with identical neighborhoods cannot be adjacent because they have no loops. Between distinct classes adjacency is uniform.

Process neighborhoods in decreasing order of size. For a given $U$, enumerate all sets $\mathcal T$ of at least two pairwise adjacent nonlooped classes of strictly larger neighborhoods whose intersection equals $U$. Singleton multiplicities in those classes are already known. Then
$$
n_U=m_U-\sum_{\mathcal T}\prod_{V\in\mathcal T} n_V.
$$
Every term counts a choice of one singleton in each class, exactly one independent set of size at least two, and the intersection identity proves that all subtracted sets have the correct neighborhood. Conversely every nonsingleton of neighborhood $U$ occurs once. This proves the recursion. Copies of the singleton classes with these multiplicities, with adjacency inherited from $Q_A$, give precisely $\overline A$. Taking the complement finishes the reconstruction.

## 5. What is lost by observing only optimal codes

For any $r\ge2$ take the complete join of $E_r$ and a nonempty clique. In a product with an arbitrary auxiliary $X$, the codewords using clique letters project to an independent set of sites $S$ in $X$. For each of the $r$ independent letters, its own site set together with $S$ is independent. Consequently a code with $b$ clique words has size at most
$$
r\alpha(X)-(r-1)b.
$$
Thus every optimal code and every code of deficit less than $r-1$ uses only the common $r$ letters, no matter the size of the clique. The theorem shows how the unweighted total count restores the omitted information.
