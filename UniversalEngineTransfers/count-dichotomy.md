# A counting dichotomy with a fixed channel and an explicit optimum

For a fixed nonempty finite simple graph $A$, consider the number of maximum independent sets of $AX$, where juxtaposition means strong product. Allow only connected bipartite auxiliary graphs $X$ with at least one edge, a perfect matching and every edge contained in a perfect matching. The two sides have common order $l$. Require also girth at least any prescribed constant $g\ge3$.

The optimum is always $l\alpha(A)$. Yet counting the optima can already be hard for a four-vertex path. We give an exact dichotomy for all fixed channels and a direct one-count reduction for that path.

## 1. The fixed target

Form a graph $Q$ with vertices the independent subsets of $A$, including the empty set. Join two sets when disjoint and anticomplete with union of size $\alpha(A)$. Let $D$ be its bipartite double cover, with two copies of the vertex set and edges across the copies exactly where $Q$ has an edge.

**Theorem.** If every nontrivial connected component of $D$ is complete bipartite, counting optimal codes on the stated tests is in polynomial time. Otherwise it is #P-complete under polynomial-time Turing reductions.

For any edge of $X$, the two code fibers in $A$ are disjoint and anticomplete, hence have total size at most $\alpha(A)$. Summing over a perfect matching gives the asserted upper bound, attained by repeating a largest independent set on one side. A maximum code saturates each edge since each belongs to a perfect matching. Conversely saturation suffices. Therefore its count is $\operatorname{hom}(X,Q)=\operatorname{hom}(X,D)/2$, because a map from the connected bipartite graph has two lifts. Membership in #P follows by guessing a subset and checking independence and its known optimum size. For complete bipartite components the formula follows by summing $2(ab)^l$ over components of side sizes $a,b$ and dividing by two.

For hardness use [Dyer and Greenhill, *The complexity of counting graph homomorphisms*](https://pages.cs.wisc.edu/~jyc/880/Dyer-Greenhill.pdf). In the other case counting homomorphisms to $D$ on general input graphs is #P-complete. It suffices to treat connected bipartite input graphs with edges, since nonbipartite components give zero and disconnected counts multiply. We show how to remove the auxiliary restrictions by exact interpolation. The argument applies to any fixed bipartite target $D$.

## 2. Removing the girth restriction

For a connected balanced bipartite graph with every edge in a perfect matching and at least two vertices per side, every edge is also omitted by some perfect matching. Indeed a vertex of degree one would force its sole neighbor to have no other incident edges, contradicting connectedness. Replace each edge by a path of odd length $2r+1$. The resulting graph remains balanced, connected and has each edge in a perfect matching. A path corresponding to a matched edge takes alternate edges covering both endpoints. A path corresponding to an omitted edge takes the other alternating edges covering only the interior. For large $r$ this gives allowed tests.

If $M$ is the adjacency matrix of $D$, the homomorphism count on this subdivision is a homogeneous polynomial of degree $m$, the original edge count, in the entries of $M^{2r+1}$. This follows by filling each path independently. The count at $r=0$ can be recovered from polynomially many consecutive large $r$ by rational linear recurrence. Indeed the columns of $M^{2r+1}$ lie in the image of $M$, on which $M^2$ is invertible by real symmetry. In a fixed rational basis of that image the update is a fixed invertible rational map. On degree-$m$ monomials in these column coordinates the induced linear update is invertible and has dimension polynomial in $m$, since $D$ is fixed. Its characteristic polynomial supplies the recurrence with nonzero constant coefficient. The update is obtained by multinomial expansion in fixed dimension, with polynomial bit sizes. Characteristic polynomial computation and backward recurrence for the fixed number of omitted indices use polynomial bit complexity. The queried graphs also have polynomial size. This removes the girth restriction.

## 3. Making all edges extendable to perfect matchings

Index the nontrivial components of $D$ with both possible side orientations by $j$, and let $h_j(F)$ be the number of side-preserving homomorphisms from a bipartite graph with specified sides to that oriented component. Even when $F$ is disconnected, this notation uses one fixed component and orientation throughout.

For every balanced simple bipartite $F$ on at least two vertices per side we can recover
$$
\sum_j h_j(F).
\tag{1}
$$
Choose an odd integer $b\ge3$ greater than all component diameters of $D$. Between every left-right pair of vertices of $F$, add $t\ge1$ new paths of length $b$ with separate interiors, keeping all old edges. The result is connected and balanced. Each new path may be chosen as a matched link of a complete bipartite pairing of the old sites or left unchosen. An old edge may also be chosen instead of a new link for that pair. Alternating matches along paths as above show that every edge is in a perfect matching. Thus Section 2 supplies its count.

Each old assignment landing in one oriented component contributes $c_f^t$, where $c_f$ is the product over all pairs of the numbers of length-$b$ walks between their images. These numbers are positive by connectedness, parity and extension by a backtrack. No other assignment can extend. All possible bases $c_f$ can be listed with polynomially many entries, since they are products of a fixed finite set of positive integers with total exponent equal to the number of pairs. Deduplicate the list. Vandermonde inversion from consecutive positive $t$ gives the sum at zero, which is (1). All bases, queried counts and linear systems have polynomial bit size. This construction also works with isolated vertices in $F$.

## 4. Separating orientations and removing balance

Group the indices $j$ by equality of $h_j$ on all balanced tests. For every two distinct classes choose one balanced graph distinguishing them. These finitely many markers are constants depending only on the fixed target. Let $P_j$ be the vector of marker counts. By adjoining disjoint copies of the markers to any balanced $F$ in (1), we can obtain
$$
\sum_j h_j(F)\,p(P_j)
$$
for any fixed polynomial $p$ by linear combinations. For each class use a polynomial equal to one at its marker vector and zero at the others. Such polynomials are obtained by multiplying one separating affine coordinate factor per other vector. This recovers $h_j(F)$ for each class after division by its number of indices. The markers need not depend on the input size, since the target is fixed.

Given an arbitrary connected bipartite input with specified sides, add isolated vertices on the smaller side to make it balanced, and if necessary add one isolated vertex to each side to reach two per side. For each $j$ these additions multiply $h_j$ by known positive powers of the side sizes. Divide to recover the individual counts before padding, then sum over $j$. This supplies the general homomorphism count to $D$ and proves the theorem.

## 5. One count suffices for the path on four vertices

For $A=P_4$ the only maximum independent sets are the three nonedges. In $Q$, the empty set and these three sets form a star, while the singleton sets induce the complement of the path, itself a four-vertex path. On a connected balanced bipartite $X$ the star contributes $2\cdot3^l$. In each orientation of the path target only one pair across the sides is forbidden. Choosing which vertices use the corresponding two labels therefore amounts exactly to an independent set of $X$. Thus the optimal code count is
$$
2\cdot3^l+2i(X),
$$
where $i$ counts all independent sets, including the empty one. The optimum size is always $2l$.

Here is a direct reduction from counting independent sets of arbitrary bipartite graphs, equivalently counting vertex covers by complementation, a #P-complete problem by [Provan and Ball](https://epubs.siam.org/doi/10.1137/0212053). Given a bipartite graph, make the two sides equal by isolated vertices, recording the power of two by which the count increases. Call the resulting graph $F$ with $b$ vertices per side. Add $a=b+2$ new vertices to each side, joining each to the whole opposite side to obtain $H$. Every edge lies in a perfect matching since after prescribing it one can match remaining old vertices to new ones and pair the unused new vertices. Every edge can also be omitted. The independent sets meeting a new vertex must lie entirely in its side. Hence
$$
i(H)=i(F)+2(2^a-1)2^b .
$$

Subdivide every edge of $H$ into a path of odd length $q\ge g$, obtaining an allowed $X$. Write $F_j$ for Fibonacci numbers starting with $F_0=0,F_1=1$. Along an edge the two possible membership indicators have compatibility matrix
$$
M=\begin{pmatrix}1&1\\1&0\end{pmatrix}.
$$
Summing over interior indicators replaces it by $M^q=F_qM+F_{q-1}I$. Therefore
$$
i(X)\equiv F_q^{|E(H)|}i(H)\pmod{F_{q-1}} .
$$
Choose $q$ linear in $|V(H)|+g$ large enough that $F_{q-1}>2^{|V(H)|}$. Consecutive Fibonacci numbers are coprime, so one residue recovers $i(H)$ exactly. Subtract the displayed padding correction and remove the isolated-vertex factor. This requires only one optimal-code count and integer arithmetic with polynomial bit lengths.

The test graph in this last reduction can even have girth at least $|V(X)|^{1-\epsilon}$ for any fixed $0<\epsilon<1$. Indeed $|V(X)|\le 2q |V(H)|^2$ and girth is at least $q$, so one can choose a sufficiently high fixed polynomial for $q$. Every such subdivision is also 2-degenerate, since a subgraph containing an interior vertex has a vertex of degree at most two and the old vertices induce no edges.
