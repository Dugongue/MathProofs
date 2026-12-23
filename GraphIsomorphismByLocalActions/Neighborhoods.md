# Graph isomorphism by recursive spectral partitions of neighborhoods

A simple eigenvalue gives a line, so ordering vertices by an eigenvector leaves a choice of direction. These choices need never be enumerated, even when they occur at many levels inside every neighborhood.

## The test and the theorem

Fix an integer $b\ge 2$. In a finite simple graph $G$, start separately at the open neighborhood $N(v)$ of each vertex $v$. An empty neighborhood needs no work. A singleton ends the recursion. On any larger current set $X$, apply the first available rule below, then recurse on all parts. Use the induced graph $G[X]$ throughout.

1. If the degrees vary, partition by degree in increasing order.
2. If there are between $2$ and $b$ connected components, take these components as unordered parts.
3. If a simple adjacency eigenvalue has a nonconstant eigenvector, choose the least such eigenvalue. Partition by equality of the entries of a nonzero eigenvector, taking the parts in increasing order up to reversal.
4. If $|X|\le b$, take unordered singleton parts.

If no rule applies, the test fails. Acceptance means every neighborhood reaches singletons.

**Theorem.** Acceptance is decidable in deterministic polynomial time. On the accepted class, isomorphism, recovery of an isomorphism, exact counting of isomorphisms and canonical labeling are all in deterministic polynomial time. The reduction produces a colored graph of maximum degree at most $\max(4,b+1)$ and size $O(|V(G)|+|E(G)|)$. There is no bound on the depth of successive splits beyond that implied by the input size.

Every split is proper. The direction ambiguity in rule 3 is exact for the purpose of transporting the order. An isomorphism carries the chosen eigenspace onto its counterpart, and multiplying an eigenvector by a nonzero real scalar either preserves or reverses its entry order. Hence every isomorphism transports the entire family of partitions with the specified order conventions.

For exact arithmetic, let $M$ be the adjacency matrix on a current set. Isolate the real roots of $\det(tI-M)$ with their multiplicities. At a simple root $\lambda$, the matrix $\lambda I-M$ has corank one. Any nonzero column of its adjugate spans the kernel. Testing entries and their pairwise differences for sign at $\lambda$ both detects the constant case and orders all parts. The determinant and minors are integer polynomials of polynomial degree and coefficient bit length by the determinant expansion. They can be obtained by integer evaluation and interpolation in polynomial time. Real root isolation and sign evaluation have polynomial bit complexity by [Emiris and Tsigaridas](https://arxiv.org/abs/cs/0512072). Each local calculation uses just one algebraic number at a time. The total number of sets processed is linear in the sum of the neighborhood sizes plus the number of vertices.

## Encoding the choices

Give $v$ a marked root. For a nonempty neighborhood attach the tree of its partition below that root, with a distinct leaf for each incidence $(v,w)$. Use the following realizations of an internal node, attaching its parent by one edge.

- For unordered parts use a node with one child per part.
- For ordered parts, including orders up to reversal, place the children along a path with one position per part. Attach each child by one edge at its position. Attach the parent at the middle vertex, subdividing the middle edge to create that vertex for even length. Mark the first end only for a directed order.

Use distinct colors for roots, leaves and internal roles, including subdivision vertices. Finally join $(v,w)$ to $(w,v)$ through a new vertex for each edge $vw$. Give all these linking vertices the same fresh color. Internal path positions have degree at most four, and unordered nodes have degree at most $b+1$. The path lengths sum to at most a constant times the number of child incidences in the partition trees. This proves the size and degree bounds.

Every graph isomorphism extends through the trees, reversing paths when required, and matches the new vertices on the edges. Conversely deleting the latter vertices recovers exactly the separate rooted trees. Two roots correspond to adjacent vertices precisely when one of the deleted vertices linked their trees. Thus every color-preserving isomorphism restricts to a graph isomorphism. In fact the extension is unique. The images of the roots force the image of each linking vertex by simplicity, then the images of its two incident leaves. Each tree is the union of the paths from its root to its leaves, with isolated roots handled separately.

Apply [Luks's bounded-valence theorem](https://doi.org/10.1016/0022-0000(82)90009-5) and [Babai and Luks's canonical labeling theorem](https://ix.cs.uoregon.edu/~luks/CanLabel.pdf). Colors can be encoded by adding three pendant leaves and one pendant path of length at least two per vertex, with length specifying the color. The original vertices are exactly those of degree at least four. Restrict the canonical order to the marked roots and write the original graph in that order. Matching canonical orders gives a witness. For isomorphic inputs the count is the automorphism group order, obtained by successively fixing vertices and multiplying orbit sizes. Each possible image at each stage is tested by matching corresponding additional colors, keeping earlier vertices fixed. The additional path lengths remain polynomial.

## Scope

For an example with unbounded degree and recursion depth, let $H_0$ be a singleton. Let $D_j$ be two disjoint copies of $H_{j-1}$ and $H_j$ the join of two copies of $D_j$. Write $d_j$ for the regular degree of $H_j$. Each neighborhood in $H_t$ is the join of one copy of each $D_j$ for $1\le j\le t$. Within this neighborhood a vertex in $D_j$ has exactly
$$
2\cdot4^{j-1}-1-d_{j-1}
$$
other nonneighbors. These numbers lie in disjoint intervals $[4^{j-1},2\cdot4^{j-1}-1]$, so the degree classes separate the levels. Each $D_j$ splits into its two components. In $H_j$ the vector with opposite constant signs on the two halves has eigenvalue $d_{j-1}-2\cdot4^{j-1}<-d_{j-1}$. This is simple and least, since on the subspace of zero sums on both halves the join terms vanish and all eigenvalues have absolute value at most $d_{j-1}$. Thus rule 3 splits the regular connected $H_j$ exactly into its halves. The test succeeds with $b=2$.

The same proof allows any polynomial-time isomorphism-invariant rule giving ordered parts, parts ordered up to reversal, or at most $b$ unordered parts. It also applies to complements by testing the complement and reversing the final adjacency convention. Neither orientation of the original test covers all graphs. For example, when $s>b$, each neighborhood in $K_{s,s}$ is an independent set of size $s$, and for $s>b+1$ the complementary neighborhoods are cliques of size $s-1$. Both tests then fail.
