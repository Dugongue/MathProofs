# From linear dependencies to graphs, and a family invisible to local tests

*Research note with informal proofs*

The decision reduction in *Local ranks, linear dependencies and graph comparison of tensors* leaves a colored relational structure with one vector tag $d_i$ per vertex. The tags span their ambient space. A match must preserve the relations and carry the tags by a single invertible linear map. Equivalently it must carry the row space $C$ of the matrix of tag columns by the same permutation. This follows because two full-row-rank matrices with equal row spaces differ by an invertible row operation. We work directly on this problem before duplicating any columns to remove colors.

## 1. Two sufficient tests

**Auxiliary pairing.** Let $G$ have row space $C$ and full row rank. Compute, equivariantly under valid matches, an auxiliary code of the same dimension with row basis $D$, and a polynomial list of matrices $A_0,\ldots,A_r$ on the vertex coordinates transforming by simultaneous permutation of rows and columns. For example take $D=G$ and diagonal masks for vertex colors, or adjacency matrices of pair relations. Require the ordered list of names to agree. With $A(t)=\sum_{j=0}^r t^j A_j$ test whether $G A(t)D^{\mathsf T}$ is invertible over $k(t)$. If so use the ordered pair colors
$$
 M=D^{\mathsf T}(G A(t)D^{\mathsf T})^{-1}G.
$$
This is independent of both row bases and equivariant. Its row space over $k(t)$ is the extension of $C$, since the left multiplier has full column rank. Intersecting with $k^n$ recovers $C$, for instance by echelon form. Thus matching these colors together with the original records is necessary and sufficient. Determinants and minors have polynomial degree, so reduced rational functions with monic denominators give polynomial-size color names. This specializes to the ordinary orthogonal projector of [Bardet, Otmani and Saeed-Taha](https://arxiv.org/abs/1905.00073) when $D=G$ and $A=I$. Extra record colors can supply matrices unavailable from coordinate symmetry alone.

For example, take any full-row-rank $G=[I\ I]$ in characteristic two with its two halves distinguished. The ordinary hull is the whole code. A mask on the first half gives the identity Gram matrix. More generally an invariant subset carrying a basis suffices. This test does not require finding a basis equivariantly inside that subset.

**Subspace arrangements.** Compute a polynomial-size family of subsets of vertices carried as a family by valid matches, for example neighborhoods of all vertices or all color classes. Let $U_j$ be the span of the tags of the $j$-th subset and solve for
$$
 A=\{a\in\operatorname{End}(\operatorname{span}\{d_i\}):aU_j\subseteq U_j\text{ for every }j\}.
$$
Every tag match conjugates these algebras and permutes the primitive idempotents of their centers. Compute the centers by commutation and decompose the commutative quotient modulo its radical by [Ivanyos and Qiao, Theorem 18](https://arxiv.org/pdf/1708.03495#page=18). Lift its factor idempotents by raising arbitrary representatives to a power $q^h$ exceeding the nilpotence index. Indeed the difference of the square and the element then vanishes by Frobenius, the residue is unchanged, and two idempotents agreeing modulo the radical coincide by the same powering. This gives orthogonal idempotents summing to one.

If their images all have dimension $O(\log N)$ for explicit length $N$ over a fixed field, enumerate each image, with its addition and scalar tables. Attach every tag vertex to its projection in every image by records identifying the image and the vector. Valid matches extend. Conversely a matching of these tables assembles a linear map of the direct sum carrying all tags. The original subset rule need not choose individual subspaces in a fixed order.

For instance on a cyclically indexed basis take the spans of all consecutive windows of fixed length strictly between half the cycle and its full size. Their dimensions and intersections can grow linearly. A map preserving each window sends each basis vector into the intersection of the windows containing it, which is its own line. Thus the algebra is diagonal and the recovered images are lines. Arbitrary extra dense tags are allowed if the window family is still supplied by the relations.

For both tests encode ordered records by colored incidence vertices, with position-colored intermediate vertices linking to their arguments. Remove colors by attaching paths of lengths $1,2,3+i$ for color $i\ge0$. This gives a single ordinary graph pair. On a domain accepted by either test, use the first successful test in a fixed order. Test success is invariant under valid matches.

## 2. A simultaneous obstruction for local rank data

Fix a small positive $\delta$ with binary entropy $H_2(\delta)<1/2$. For arbitrarily large $m$ there are at least
$$
 2^{m^2/2-O(m\log m)}
$$
inequivalent indecomposable binary self-dual codes of length $n=2m$ and minimum distance greater than $\delta n$. Here indecomposable excludes a direct sum on two nonempty disjoint coordinate sets.

To count, every self-dual code contains the all-ones vector and lies in its orthogonal complement. Modulo that vector the latter space is symplectic of dimension $2m-2$. Self-dual codes correspond to Lagrangians there. Their number is $L_m=\prod_{i=1}^{m-1}(2^i+1)$: count pairs of a Lagrangian and a nonzero vector in it, using the symplectic quotient by a line in its perpendicular to count the Lagrangians through that line. Thus a given even vector other than zero and one has probability $1/(2^{m-1}+1)$ of membership. The union bound over weights up to $\delta n$ tends to zero by the entropy choice.

A direct summand of a self-dual code on disjoint coordinates is self-dual there. With the distance condition each part has length at least $\delta n$. For a split of lengths $2a,2(m-a)$ the ratio $L_a L_{m-a}/L_m$ is $2^{-a(m-a)+O(1)}$ by the product formula. Summing over all such coordinate splits still gives a vanishing proportion. Dividing by at most $n!$ proves the estimate.

Every subset of at most $\delta n$ columns of a generator matrix is independent by dual distance. Its complement has full rank by distance. This holds equally for the dual. Thus even the entire tables of these local and complementary ranks and of supported linear dependencies distinguish none of the examples. Every permutation-equivariant matrix computed solely from these tables is fixed by the symmetric group, hence of the form $\alpha I+\beta J$ for all-ones matrix $J$. Both terms give zero upon compression by $G$ and $G^{\mathsf T}$ since $GG^{\mathsf T}=0$ and $G\mathbf1=0$.

Even the higher coordinatewise products collapse. The orthogonal complement of the span $C*C$ of products is exactly the space of $z$ satisfying $\operatorname{diag}(z)C\subseteq C$, by self-duality. Over the binary field any nonconstant such $z$ would give a nontrivial coordinate splitting. Hence $C*C=\mathbf1^\perp$. The triple products span all coordinates: a vector orthogonal to them has $z*c$ constant for every $c\in C$. Each pair of coordinates admits all four projections by dual distance, forcing every $z_i=0$. Higher powers stay full since $\mathbf1\in C$.

Finally the generator columns are nonzero and distinct. Use their linear forms in $\sum_i d_i(x)y_i z_i$. As in the rank-one pencil proof, the last two modes recover the column lines, and over the binary field these are actual columns. The two adjoints incident to the first mode are scalar: any dual operator preserving all lines gives a diagonal multiplier preserving $C$, hence a constant. Thus the obstruction occurs already at local rank one. It limits exactly the listed statistics. It does not exclude extracting other information from the full code or reducing the decision problem to GI.
