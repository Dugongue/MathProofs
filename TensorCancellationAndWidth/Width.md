# An exact contraction threshold that survives tensor products

Fix a finite connected simple $d$-regular bipartite graph $H$ with specified sides and $d\ge2$. We construct two sparse balanced complex three-tensors of equal format. The least treewidth of a separating permutation test, in the convention below, is exactly
$$
 \operatorname{tw}(H).
$$
The equality holds after taking **any common positive power and then multiplying by any common nonzero three-tensor**, with the parties grouped. Neither resulting tensor lies in the orbit closure of the other. Arbitrary test degree is allowed in the lower bound.

For cubic $H$ on $n$ vertices the format before taking products is $(2n,2n,12n)$, with $12n$ nonzero entries. Taking cubic bipartite expanders makes the required width linear in $n$. This concerns a family of invariant tests. It gives no lower bound on general isomorphism algorithms.

## 1. What the tests measure

For a three-tensor $T$ put $R_T=\operatorname{Tr}_3 TT^*$, viewing $T$ as a column. Use the tests $f_{\sigma,\tau}(R_T)$ of [the cancellation note](Tripartite.md). Their **pattern** $F$ has left vertices the cycles of $\sigma$, right vertices the cycles of $\tau$, and one edge for each letter joining its two containing cycles. Treewidth ignores parallel edges. Every bipartite multigraph with specified sides and no isolated vertices occurs, by choosing a cyclic order at each vertex. The cyclic orders matter for general tensors.

For a bipartite graph $G=(L,R;E)$ define
$$
 T_G=\sum_{(i,j)\in E}e_i\otimes e_j\otimes e_{ij}.
$$
The third basis is indexed by the edges. Its reduction is the diagonal projection onto the edges, so each test counts exactly side-preserving homomorphisms $F\to G$. In the trace the left indices must be constant on the cycles of $\sigma$, the right ones on the cycles of $\tau$, and each letter requires an edge. For biregular $G$ with no isolated vertices $T_G/\sqrt{|E|}$ is balanced. Normalization multiplies the test by $|E|^{-s}$ for $s$ letters.

In fact the tests recover the side-preserving graph isomorphism class, given the format. Isolated vertices in a test merely supply side sizes. Group the maps by their two kernel partitions to recover injective counts inductively from homomorphism counts. Thus equality gives a side-preserving injection between the two graphs and equality of sizes and edge counts makes it an isomorphism. For balanced graph tensors the same classification therefore holds under local unitary equivalence, invertible changes, and degeneration even with an arbitrary common nonzero auxiliary tensor, by the cancellation theorem.

## 2. Parity graphs

We include the parity argument to specify the exact version of the Cai–Fürer–Immerman construction used here. It is the graph homomorphism obstruction of [Roberson](https://arxiv.org/abs/2206.10321) in a side-preserving formulation. See also [Kristjánsson](https://arxiv.org/abs/2607.03405) for weak oddomorphisms and further references.

Choose a distinguished base vertex $v_0$. For $\epsilon=0,1$, make $G_\epsilon$ by replacing each vertex $v$ of $H$ by all bit strings on the incident edges having sum $\epsilon [v=v_0]$ in $\mathbf F_2$. Two strings over adjacent vertices are neighbors precisely if their entries on the common edge agree. Use the inherited sides. Each fiber has size $2^{d-1}$ and each vertex has degree $d\,2^{d-2}$. The two normalized graph tensors have the same singular values across every flattening since they are balanced in the same format.

Fix a side-preserving map $p:F\to H$. Its lifts to $G_\epsilon$ are solutions of a binary affine system. At $x$ there is one variable per edge incident to $p(x)$, with prescribed sum $\epsilon[p(x)=v_0]$. Every edge of $F$ equates the two entries on its image edge. The zero system is homogeneous, so at each $p$ the number of lifts for $\epsilon=1$ is either the same as for zero or strictly smaller. For $F=H$ and the identity map it is strictly smaller, since adding all vertex equations would count each bit twice but give odd sum. Thus the pattern $H$ separates, for any cyclic orders.

Suppose a strict difference occurs. For some $p$, a binary sum of equations has left side zero and right side one. Write $a_x$ for the coefficient of each vertex equation and mark the edges whose equality equations are taken. Then for every neighbor $v$ of $p(x)$ the number of marked edges from $x$ into $p^{-1}(v)$ is $a_x$ modulo two. The sum of $a_x$ over the fiber of $v_0$ is one. Double counting the marked edges over each base edge and using connectedness gives the same odd sum on every fiber.

We recall the bramble argument that these parities imply $\operatorname{tw}(F)\ge\operatorname{tw}(H)$. Choose in $H$ a bramble of order $\operatorname{tw}(H)+1$ by Seymour–Thomas treewidth duality. This is a family of connected sets, pairwise intersecting or joined by an edge, whose smallest hitting set has the indicated size. In a hypothetical narrower decomposition of $F$, the image of every bag misses a bramble set.

At a tree edge let $S$ be the intersection of the bags at its ends. Vertices outside $S$ belong to just one of the two sides of the tree edge, with no graph edge across. All bramble sets avoiding $p(S)$ lie in a common component of $H-p(S)$. In that component the fiber parity contributed by either side is constant, by double counting marked edges between neighboring fibers. Orient the tree edge toward the side with odd contribution. At a sink bag take a bramble set avoiding the image of the whole bag and any vertex in that set. Its fiber lies outside the bag. Every outgoing branch of the underlying tree contributes even parity by the orientation toward the sink, contradicting odd total. This proves the lower bound and identifies the least pattern width without a catalyst.

## 3. Why an arbitrary catalyst cannot increase the least width

Let $A,B$ be the normalized tensors above. On $A^{\boxtimes m},B^{\boxtimes m}$ all tests are powers of the original nonnegative values. Their least separating width is unchanged. Multiplication by a common $C$ cannot make an equal test unequal. The issue is possible vanishing on $C$ of every optimal separating test.

Take any test of pattern $H$ and use $R[t]$ from Section 1 of the cancellation note. For each of the two powers the resulting sequence is a finite sum of positive-base exponentials. Their difference at zero is nonzero, so their difference is nonzero on a tail by comparing the largest remaining bases. On $R_C[t]$ the test is nonzero on a tail by Section 2 of that note. Consequently the test on the transformed reductions of the two products separates for all sufficiently large $t$.

This is an ordinary permutation test on the **original** products of exactly the required width. Indeed every edge in the pattern becomes a path of length $2t+1$ with new internal vertices of degree two and unchanged cyclic orders at the original vertices. To verify this, write the matrix of $\Phi_R$ with row $(a,b)$ and column $(i,j)$ as $R_{ia,jb}$. At the next occurrence along the path the adjoint uses the conjugate entry, equal to $R_{jb,ia}$ by Hermiticity. Thus summation at a shared output identifies the two output index pairs in reverse order, exactly a transposition on that party. The next shared input does the same on the other party. Alternation leaves the original two end index pairs. The internal transpositions and the old cyclic orders give the two new permutations. Subdivision preserves treewidth here. Contraction gives one inequality, and successively adding bags of size three for the path gives the reverse since the original graph contains a cycle.

Finally any degeneration of the products in either direction would force local unitary equivalence of the two balanced powers by part 3 of the cancellation theorem, contrary to the separating test. The argument does not require balancedness of the products themselves.

## 4. Scale and interpretation

For an infinite family of cubic bipartite expanders one can use the bipartite Ramanujan existence theorem of [Marcus, Spielman and Srivastava](https://arxiv.org/abs/1304.4132). A tree decomposition has a bag whose removal leaves components of order at most half the graph order, by assigning vertices to containing bags and taking a weighted tree centroid. Positive uniform edge expansion summed over these components bounds the number of vertices outside the bag by a constant times the bag size, since degree is three. This gives the claimed linear width.

The same construction forces linear treewidth even if one measures the uncollapsed tensor contraction diagram. Use two nodes per letter, for each tensor and its conjugate, and three matchings, with the third matching pairing equal letters. Each left pattern vertex is a connected cycle using the first and third matching, and each right vertex uses the second and third. Replace each diagram vertex in each bag by the two pattern vertices to which it belongs. Connectivity of those cycles gives connected bag sets and each pattern edge is covered. Hence a diagram of treewidth $w$ has pattern treewidth at most $2w+1$.

The graph-to-tensor construction is closely related to the graphical matrix spaces of [Connections between graphs and matrix spaces](https://arxiv.org/abs/2206.04815). The point of retaining the cyclic order at every pattern vertex is that the same width can be attained even when a general auxiliary factor introduces complex phases or zeros in the original test.
