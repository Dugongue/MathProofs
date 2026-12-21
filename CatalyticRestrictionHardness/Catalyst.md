# NP-hardness of exact tensor restriction with an arbitrary catalyst

**Theorem.** Over the complex numbers it is NP-hard to decide, for explicit binary three-tensors $T,Q$, whether
$$
                  T\otimes C\ \ge\ Q\otimes C
$$
for some nonzero finite three-tensor $C$ of unrestricted format. Here restriction uses three independent linear maps and products group corresponding legs. The proof works over any algebraically closed field.

In the yes case $T\ge Q$. In the no case even $T^{\otimes j}\otimes C\ge Q^{\otimes j}\otimes C$ is impossible for every positive $j$ and every such $C$. Both inputs have identical ordinary rank, border rank and asymptotic rank. The target depends only on the size parameter and has third dimension two. The problem is NP-complete on the constructed graph family. We assert no general membership in NP.

## A capacity bound from indecomposables

Write $D(v)=\sum_{i=1}^n e_i\otimes e_i\otimes v_i$ for a list of nonzero vectors. Let $Q=D(w)$ where the $w_i$ are basis vectors, the most frequent occurring $b$ times. Suppose a sublist $I$ of $m$ positions of $v$ has this property. Every linear map taking those vectors to nonzero multiples of basis vectors in any finite coordinate space uses only one coordinate on the sublist.

**Claim.** Exact catalytic restriction from $D(v)$ to $Q$ forces $m\le b$.

Trim the catalyst to its flattening supports. Its slices are arrows from the dual second space to the first, indexed by a basis of the dual third space. Use the Krull–Schmidt decomposition of this finite-dimensional quiver representation, counting repeated copies separately. A decomposition uses simultaneous direct sums on the two spaces and all arrows. Its indecomposable summands are unique up to permutation and isomorphism. No summand has all arrows zero, since that would give an unused direction on the first or second leg. Let $h$ be the largest sum of the two vertex dimensions of a summand and $M$ the number of summands of size $h$.

In a restriction after tensoring with $C$, the first and second maps must be invertible since the corresponding flattening ranks on both sides are equal and full. Thus, after applying the third map alone, the resulting representation is isomorphic to the target representation. Before that map, each diagonal position contributes one copy of the representation of $C$ with arrows indexed by a larger space, by contraction with its nonzero vector. This reindexing surjects onto the old arrow parameter space, preserving indecomposability of each old summand. This holds on the target side as well.

The third map replaces arrows by linear combinations and preserves every direct sum decomposition, though individual summands might split. There are exactly $nM$ summands of size $h$ on the target. Smaller source summands cannot contribute any, and each size-$h$ source summand can contribute at most one. Consequently each maximal source summand stays indecomposable and is isomorphic to a maximal target summand, with multiplicities respected.

Fix one maximal summand $B$ of $C$. Apply the third map to the copy $v_i\otimes B$ with legs reordered. The result is nonzero and supported on a single output label tensored with the catalyst's third space. Indeed this holds for its isomorphic target summand and changes of basis on the first two spaces preserve third support. The result depends linearly on $v_i$. Contract all factors other than the output label by one common generic functional, avoiding the finitely many annihilating hyperplanes. This gives a linear map with nonzero coordinate images and exactly the assigned labels.

Reuse the same catalyst $k$ times, leaving all other factors untouched at each step. The preceding counting applies with $n^k$ diagonal positions and label words of length $k$, each occurring at most $b^k$ times. For one fixed maximal summand the resulting linear map on vector products is monochromatic on $I^k$. Indeed fixing all but one position gives the assumed property in that position, and any two tuples can be joined by single-position changes. The $m^k$ source summands so obtained must fit into at most $M b^k$ output summands of that label. Taking $k$th roots proves the claim. Starting with a conversion at power $j$ uses $k$ divisible by $j$.

## From a graph to two labels

Use the NP-complete problem of a surjective two-edge-coloring with no cycle having exactly one edge of either color, called a NAC-coloring. See [Garamvölgyi, Theorem 3.5](https://egres.elte.hu/tr/egres-20-14.pdf). Let $G$ have $m\ge2$ edges. Add a separate path of $m-2$ edges. Orient each edge and use $e_v-e_u$ for an edge from $u$ to $v$. This is the source list. Take $m-1$ copies of each of two basis vectors as target list.

If the original graph admits the coloring, extend it to have $m-1$ edges of each color. The path creates no cycles. Assign the first coordinate of a vertex by its blue connected component, giving distinct values to distinct components, and the second by its red connected component, including isolated vertices. A red edge joins distinct blue components since otherwise a blue path would complete a forbidden cycle. Its difference is therefore a nonzero multiple of the first basis vector. The blue case is symmetric. Mapping the vertex basis to these pairs gives the required third map. Absorb nonzero scalars on the first leg and permute the first two bases together.

Conversely, if a linear image of the original incidence vectors uses two or more coordinate labels with every image nonzero on its axis, no cycle can have a unique occurrence of any one label. Its signed differences sum to zero. Merging all labels except one gives a NAC-coloring. Thus a negative instance has the sublist property on the original $m$ positions. The capacity bound contradicts $m>m-1$ even for a conversion at any positive power.

For binary inputs order the vertices and orient forward. Replace $e_j$ by $\sum_{i\le j}e_i$, an invertible change of basis. Every difference becomes an interval of ones. The construction has polynomial explicit size. A coloring certifies the affirmative case on this family. Each list tensor and every grouped power has rank equal to the list length or its corresponding power by the displayed decomposition and the first flattening, which also lower bounds border rank.

The argument uses exact isomorphism after recombining arrows. It does not assert the same hardness for catalytic degeneration. The graph problem supplies the combinatorial hardness. The capacity bound protects it against arbitrary catalysts.

## Sparse binary version

The source can alternatively be required to have a bounded number of ones in every slice along every leg. Start with the maximum-degree-five hardness of [Laštovička and Legerský](https://arxiv.org/abs/2412.13721). The extra path preserves that bound. Greedily color the vertices with six colors and orient from lower to higher. Replace each $e_v$ by the indicator of the set of vertices reaching $v$, including $v$ itself. This is a unit triangular change in a topological ordering. Along each oriented edge the first set is contained in the second, so each difference is binary. Every directed path has length at most five. Thus each ancestor or descendant set has size at most $D=\sum_{j=0}^5 5^j$. The first and second slices have at most $D$ ones apiece, and any third slice has at most $5D$, since the head of every edge counted there must be a descendant of its index. The target is unchanged.
