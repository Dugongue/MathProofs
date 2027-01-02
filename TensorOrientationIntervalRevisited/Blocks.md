# Eliminating a determinant on permutable summands

Work over $\mathbb F_3$ with the [palette and flag problems](../TensorDeterminantComparisons/Catalogue.md). There are $j$ ordinary designated determinant tests, $0\le j\le2$, and an extra determinant on a space with a transported decomposition. Arbitrary other bounded-order tensor data can use the same spaces. All constraints in a comparison must use the same maps. A decomposition or hierarchy below is part of the comparison data or is obtained in polynomial time in a way preserved by every comparison. An arbitrary choice of an ordering that could discard some witnesses is insufficient.

## A single-output reduction

Consider a rooted tree of direct sums with the designated space at the root. The children at each vertex may be permuted within types, respecting the tree, and each type there has a common child dimension. Include all type, parent and incidence information. The following two rules may be mixed at different vertices.

1. Each type has at most $k$ children of that type at a vertex.
2. A nonempty list of admissible linear orders of the children is available, and the full list is transported to the corresponding list. The lists have polynomial total explicit length.

If every leaf has dimension at most $d$, the extra determinant can be removed in one $P_j$ comparison of size

$$
                         \operatorname{poly}(N)\,2^{O(\max(d,k))},
$$

where $N$ includes the explicit hierarchy and lists. All unconstrained comparisons extend before the final determinant condition is imposed. Thus $d,k=O(\log N)$ suffice for polynomial time regardless of the depth and total number of leaves. A vertex with a list needs no branching bound. This gives an actual many-one collapse in any variant also containing $P_j$ via a fixed extra summand.

**Proof.** Carry a one-dimensional space at each node. In frames of our choosing its map to the corresponding target line will be exactly the determinant of the induced map on that node. The order in a frame is a coordinate choice. It is not marked as a constraint on the isomorphism.

For each leaf use the exterior powers, with maps $V\otimes\Lambda^i V\to\Lambda^{i+1}V$ given by the wedge product starting with the based unit. These surjections inductively force the exterior maps, even in positive characteristic. Their total dimension is $2^{\dim V}$. Keep only the top line for the next step.

For a bundle of $c$ same-type children of dimension $a$, take the top exterior power of the direct sum of their $c$ lines. Its scalar in the concatenated frames is $\operatorname{sgn}(\pi)\prod_i\det g_i$ for the child permutation $\pi$. The required scalar is $\operatorname{sgn}(\pi)^a\prod_i\det g_i$. For even $a$ tensor by the top exterior line of the coordinate permutation space of the children. This supplies exactly the missing sign. Different types are then combined by tensor products of lines in fixed type order. Include the source and target changes from the concatenated frames to the selected parent frames. Explicitly, a linear arrow from the resulting line to the parent line has coefficient the determinant of the matrix of concatenated child bases in the selected parent basis. Its commutativity gives the target coefficient divided by the source coefficient times the previous scalar. This gives the correct parent determinant.

Under rule 2 take one chain of tensor products of child lines per listed order. Map its final line to the same parent line with precisely the concatenation coefficient for that order. A transported order maps term by term, so every such arrow forces exactly the same parent determinant. No choice of a preferred order and no product of the numbers of choices along a path is required.

Here are details of simultaneous encoding. The coordinate algebra $F^I$ on a finite index set is named with unit and multiplication. Its automorphisms permute its primitive idempotents. A family of spaces is their direct sum with its coordinate module action, so a comparison transports each fiber by its own linear map over the same permutation. Incidence maps of finite sets are marked by the induced maps on coordinate bases. In particular parent, type, order and position maps can be imposed by such arrows. For a space used at multiple incidences, make a fiber copy per incidence and map the sum of the copies to the original family by the identity on each indicated fiber. Commutativity forces each copy map to equal the original fiber map. Local bilinear operations are placed in direct sums with zero mixed terms. This implements all the above operations with bounded-order data, including repeated occurrences of a child in several lists. Partition the data by depth and arity where necessary. For intrinsic subspaces the indicated inclusions are linear arrows. A zero-dimensional leaf has the based unit line.

The construction propagates lines only. The sum of local costs is polynomial times $2^{O(\max(d,k))}$ even after dense tabulation of the bounded-order maps. At the root pin the unit in the chosen determinant frame. This enforces the extra condition. Compile the remaining $j$ tests by the [even-side construction](../TensorDeterminantsOnCubes/Cycles.md) with zero unused rows. This proves the result. The same proof allows a transported ordered filtration instead of a direct sum at a node, by naming subspaces and quotient projections and using adapted frames. The determinant of a block triangular map is the product on the quotients.

## A graph condition giving the required lists

Suppose the labels of the leaf summands carry a connected graph of fixed maximum valence which every comparison must preserve. If $d=O(\log N)$, the extra sign reduces to a single $P_j$ test. The graph can have arbitrarily many vertices. This applies even when arbitrary tensor constraints couple the leaf maps.

First use [Luks's bounded-valence algorithm](https://ix.cs.uoregon.edu/~luks/iso.pdf) on the graph alone to reject failure, find a graph identification and compute generators of its automorphism group $G$. The search and generator tasks also follow by individualizing vertices, extending a partial assignment one image at a time, and computing the possible images and representatives at each stabilizer level. Use the colored version for marked colors. The identification is used to copy auxiliary data to the target, not to fix the actual comparison. Include graph adjacency in the diagram.

Use all roots. For a representative root $v$ in each $G$-orbit take $G_v$ acting on the leaves. Every subgroup of $G_v$ has nonabelian composition factors of bounded order. Indeed the pointwise stabilizers of increasing balls give a series with factors embedded in products of symmetric groups of bounded degree, by the actions on neighbor sets of fixed vertices. Intersect the series with any subgroup and project away one product coordinate at a time.

Order the distinct $G_v$-orbits arbitrarily and keep each orbit as a child. Within each transitive orbit choose a maximal proper invariant equivalence relation, allowing equality, and take its blocks as the next children. The action on these children is primitive by maximality. Such a partition can be obtained by starting with equality, repeatedly merging two classes and taking the invariant equivalence closure when it remains proper. Closure by generators and testing all pairs cost polynomial time. Recurse under a block stabilizer acting transitively inside one block and copy by transport to all other blocks. Block stabilizers here are point stabilizers for the induced action on the explicitly listed blocks, computable by the orbit and Schreier generator algorithm. Use generating-set reduction at each step. Stop at singleton labels. The tree has polynomial size since each genuine partition splits into at least two parts.

Each primitive child permutation group is a quotient of a subgroup of $G_v$. By [Babai, Cameron and Pálfy](https://www.sciencedirect.com/science/article/pii/0021869382903234) its order is polynomial in its degree, with exponent depending only on the valence bound. List the orbit of one ordering under this group, by traversing generator edges. These lists and the recursively copied trees are invariant under the whole root stabilizer, so copying them along root orbits is independent of transporter choices. Use the graph identification to copy to the target. Every graph isomorphism now transports these families, since any two identifications differ by a graph automorphism.

Apply the list construction simultaneously to all roots, identifying their top lines with one common line in the original frame via the indicated frame determinants. This forces the same determinant in every tree. Every allowed permutation extends to all the metadata by construction. No step needs generators for the generally smaller group preserving the additional tensors.

## The twelve palette colors

Write $l=\lceil\log_2(N+2)\rceil$, $a_i=i+1$, $c_i=26-i$ for $1\le i\le12$. In each of three intervals the additional role has individual block dimensions bounded by $l^{a_i}$ and total dimensions bounded by $l^{c_i}$ for each allowed color $i$. A palette permits arbitrary empty colors. There are $2^{12}-1$ nonempty palettes per interval.

For source palette $S$ and nonempty target palette $T$ in the same interval, a single-output reduction is possible with

$$
 \log_2(N'+2)=O(l^\rho),\qquad
 \rho=\max\left(1,\max_{i\in S}\min_{k\in T}
             \max\{a_i/a_k,c_i/c_k\}\right).
$$

Assign each source color to a minimizing target color. Keep the old color as additional marked data to forbid new exchanges. A constant multiple of $l^\rho$ in the output logarithm absorbs the sum of at most twelve contributions. Pad by fixed independent based data to the required length. The bound is constructive using integer powers and ceilings. In particular every palette can be sent to color 8 at exponent at most $13/9$, since $13/9>25/18$. This is a quasi-polynomial size bound.

One can instead eliminate the entire extra role by an exterior construction at total dimension $O(l^{\max_{i\in S} c_i})$. Thus every palette is equivalent to its lower endpoint under quasi-polynomial many-one reductions. This does not establish polynomial many-one equivalence for unrestricted palettes. Under the tree or graph hypotheses the polynomial result above may apply even where the total-dimension bound alone is too large. Separate restrictions on visible lifts in the [earlier work](../TensorDeterminantComparisons/ArbitraryLifts.md) do not imply unrestricted separations.
