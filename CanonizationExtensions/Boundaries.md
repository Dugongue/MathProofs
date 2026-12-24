[Proof guide](README.md)

# Dense perturbations over many named classes of a sparse graph

For a vertex-colored simple graph $`G`$ let $`\mathcal A`$ be its nonempty color classes. Assume that some graph $`H`$ on the same vertices excludes a subdivision of $`K_h`$. For **each unordered pair** of classes $`A,B`$, allowing $`A=B`$, suppose the off-diagonal difference between the two adjacency matrices on $`A\times B`$ is a pattern of toggles constant on rectangles of a partition into at most $`k`$ parts on each side. On a square block use one partition and a symmetric pattern. Partitions on the same class for different partners may be unrelated.

Define the color-size parameter $`p`$ to be the least positive integer for which at most $`p`$ classes have more than $`p`$ vertices. The number of smaller classes is arbitrary.

**Theorem.** From $`G`$ alone one can obtain a canonical labeled copy and the full labeling coset in deterministic time

```math
 2^{O(\log^2(p+k+h+2))}(n+2)^{O(1)}.
```

As throughout, this uses the [proposed canonization theorem and its string reduction](../SharpGraphCanonization/Audit.md). The number of colors is unbounded. No single partition of bounded size across all partners, and no degree bound on the hidden graph, are needed. The graph may have arbitrary edges at an additional $`z`$ exceptional vertices at the cost of replacing $`h`$ by $`h+z`$.

In particular the bound is $`2^{O(r^2+\log^2(p+h+2))}(n+2)^{O(1)}`$ when the differences on **individual** blocks each have rank at most $`r`$ over possibly different fields with arbitrary diagonal completion. On a rectangular pair use basis columns to obtain at most $`3^r`$ row types, and basis rows for columns. On a square block use [Corollary 3](DenseGraphs.md) with $`3^r+r`$ types. Symmetry identifies the two partitions there. Every nonzero difference toggles the adjacency bit. The extra exceptional vertices may be absorbed into the hidden graph after undoing the same toggles. Deleting them recovers an induced subgraph of the old hidden graph, so the clique-subdivision bound increases by at most $`z`$.

## An unbounded common boundary

We first prove the following consequence of the [small-orbit record theorem](Records.md), part 3. Suppose a colored graph $`W`$ is given with an invariant marked set $`U`$ whose color classes in $`U`$ have size at most $`a`$. Suppose $`Y=W-U`$ excludes a subdivision of $`K_b`$. Edges inside $`U`$ and between $`U`$ and $`Y`$ are unrestricted. One can canonize $`W`$ including all labelings in time

```math
 2^{O(\log^2(a+b+2))}(|V(W)|+2)^{O(1)}.
```

Use separate roles for $`U`$ and the remaining vertices. The sizes give $`a`$ directly with a floor of two. Apply the invariant [piece search](../FixedParameterCanonization/Graphs.md#lem-core-search) to $`Y`$ only. Write $`l=O(b)`$ for the resulting boundary bound, and $`t=\max(2,l^5,a)`$. Keep the original splitting threshold $`l^5`$ for the decomposition and numbering of $`Y`$.

For each piece $`(P,S)`$ of $`Y`$ use the actual induced graph on $`P\cup U`$, distinguishing $`S`$ and $`U`$ separately. For each core trial on $`D\subseteq P`$ take the product of its numbering family with all color-respecting numberings of $`U`$ into separate intervals. Its target group belongs to $`\widehat\Gamma_t`$ by [Lemma 7.17](../FixedParameterCanonization/Graphs.md#lem-core-trials) and the color size bound. The core now is $`D\cup U`$. Impose the actual graph on this core with colors and marks by strings on vertices and ordered pairs. For each component $`Z`$ of $`P-D`$ let $`S_Z=N_P(Z)`$. Its already canonized piece is on $`Z\cup S_Z\cup U`$ with marks distinguishing $`S_Z`$ and $`U`$. Keep **all** of $`U`$ in that piece, including vertices with no neighbors in $`Z`$.

Take the actual canonical marked child graph as its type. Its record injects its ordered $`S_Z\cup U`$ positions into the enlarged core, up to the group induced by child automorphisms. Every orbit on positions has size at most $`\max(l,a)`$ since $`S_Z`$ has size at most $`l`$ and positions of $`U`$ retain their individual colors. Orbit sizes on $`U`$ remain bounded even if the automorphism group couples many of these orbits. The small-orbit theorem therefore canonizes the whole multiset under the remaining core group with the asserted parameter cost.

These records are sufficient. Equality after a core map determines one prescribed bijection on the overlap of each matched pair of children. The definition of a record gives a lift of this bijection to an isomorphism of the marked children. The lifts agree on every intersection because they restrict to the same core map. Every edge is in the core or one child. Conversely every isomorphism respecting the cores maps the outside components and gives exactly such record equalities. Hence one can order the canonical records, glue using their least representatives and recover all maps by extending core generators and including independent child kernels and exchanges of identical records. This is [the extension argument](../FixedParameterCanonization/Graphs.md#lem-core-extension) with extra common positions. Combining tied core trials restores all maps by covariance.

Above the connected components of $`Y`$ use a final core $`U`$ alone, treating the components with their copies of $`U`$ as children with empty $`S_Z`$. This also handles empty $`Y`$ or empty $`U`$. The recursion tree is that of $`Y`$ with at most one additional node. Each occurrence of $`U`$ costs polynomial size, the children are solved before the trials, and [the original time calculation](../FixedParameterCanonization/Graphs.md#thm-graph) now uses parameter $`t`$. This proves the common boundary assertion.

## Blockwise recovery

Compute $`p`$ from the sizes. Take $`U`$ to be the union of all classes of size at most $`p`$. All remaining classes are called large. For each pair of large classes use the invariant correction of [Lemma 2](DenseGraphs.md) on the graph on their union retaining just the edges of that pair. For a square use only the class itself. For two distinct classes use the bipartite graph with all within-side entries zero. The hidden witness for this graph is a subgraph of $`H`$, hence $`O(h^2)`$-degenerate, with at most $`2k`$ flip parts since the parts on the two sides can be given separate names. All the corrections use only the observed colored graph.

Keep the corrected adjacencies on the designated pair only. Retain the auxiliary groups and incidence vertices of Lemma 2 with distinct role colors including the class pair, so the original adjacencies of that pair can be recovered. There is no need to retain corrected within-side entries during a bipartite calculation, because decoding an entry only uses the votes for that pair of vertices. Keep $`U`$ and every original edge with an endpoint in $`U`$. The transformations commute with all isomorphisms. Conversely an isomorphism of the resulting graph preserves all encoded roles, recovers the original graph, and its action on the auxiliary vertices is forced by membership and incidence. The total size is polynomial in $`n+2`$.

There are at most $`p(p+1)/2`$ corrected blocks. In the graph outside $`U`$ delete all group vertices and all original vertices exceptional for at least one of the blocks in the proof of Lemma 2. The number deleted is

```math
 O\big(p^2(k+h^2+1)^3\log(n+2)\big).
```

All remaining original edges agree exactly with $`H`$ on their endpoints. The auxiliary vertices left have degree at most one. This graph excludes a subdivision of $`K_h`$ for $`h\ge3`$, since leaves cannot be used. Restoring $`z'`$ deleted vertices costs at most $`z'`$ more branch names, by discarding one endpoint of each subdivided edge hit internally and every deleted branch vertex. Thus the unbounded common boundary result applies with $`a=\max(2,p)`$ and $`b=h+z'`$. The extra $`\log^2\log(n+4)`$ term in the exponent is absorbed in polynomial time. Decoding and restricting generators proves the theorem.

**Why the parameter occurs.** A vertex in a large class can have a different hidden type for each other large class. A simultaneous refinement could incur exponentially many types. Here only the number of pairs is charged. The exceptional sets in Lemma 2 are existential and need not be invariant. Treating them as individually identified members of the common boundary would be unjustified. It is the union of the small **named** classes that may have unbounded size without a charge for its cardinality.
