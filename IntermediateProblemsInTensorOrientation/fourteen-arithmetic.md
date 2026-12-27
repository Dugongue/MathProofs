# Hidden alternating groups in large tensor blocks

Work over $k=\mathbb F_3$. Consider trilinear forms with matched direct sums in their three ordered modes. Transporters are blockwise invertible. We do not assume knowledge of a transporter, a generating set, or a basis revealing the following group actions.

Call a block large if it is designated as such. Other blocks have dimensions at most $b$. Write
$$
D_n=\{x\in k^n: \sum_i x_i=0\}/(k{\bf1}\cap\{\textstyle\sum_i x_i=0\})
$$
for the fully deleted permutation module. Assume that on each large block the projection of the **derived subgroup of the source stabilizer** is, in some basis, the natural image of $A_n$ on $D_n$, with $n\ge7$. Degrees may vary and the identifications are unknown. In particular this hypothesis holds if each large projection lies between the alternating image and the scalar times symmetric image. Require $|\mathrm{GL}_b(k)|<|A_n|$ for each such degree.

**Theorem.** The full determinant triple image is recoverable by polynomially many ordinary three-tensor decisions of size $2^{O(b)}\operatorname{poly}(N)$, with the same bound on work outside the oracle. Here $N$ includes the explicit table and block data. No independence of the large projections is required. In particular the bound is polynomial for logarithmic small blocks.

There are two different ways the determinant is read. Some large blocks have a polynomial-size intrinsic set of directions. Other large blocks can actually have a full orthogonal symmetry, with no such frame needed. The procedure below uses the projection hypothesis only to prove its structural tests succeed.

## Unknown couplings

Restrict the derived group successively to the kernel of each small projection. The large projections survive since each is nonabelian simple and the index at each step is too small to kill it. Here we use the classical simplicity of $A_n$ for $n\ge5$. The action on $D_n$ is faithful by simplicity and the nontrivial action on coordinate differences.

The resulting group is a subdirect product of alternating groups, so is a product of diagonally linked classes. Indeed on adding a final factor the kernel over the previous product projects normally into that simple group. It is either the whole factor, giving independence, or trivial, making the new factor a quotient of the preceding product. In the latter case precisely one of the commuting normal images of the preceding simple factors is nontrivial. Orders imply that linked degrees are equal.

For completeness the identifications in a class differ only by relabelings. An automorphism of $A_n$ preserves single three-cycles: among order-three elements their centralizers are strictly largest. For $s$ disjoint three-cycles the centralizer order is $3^s s!(n-3s)!/2$, since either two fixed points or two cycles can be exchanged oddly. For $s=2$ compare at $n=7$ and for $s\ge3$ use $3^{s-1}s!<(3s-3)!$, immediate by induction. Thus cyclic subgroups give the triples of letters. Distinct triples are disjoint exactly when their subgroups commute, and meet in one point exactly when a product of generators has order five. The automorphism therefore preserves adjacency by two common letters. Maximal cliques of size greater than four are precisely all triples containing a fixed pair: given two adjacent triples, any third avoiding the common pair must lie in their four-letter union, and then the whole clique lies there. Pair stars have size $n-2>4$. Two stars intersect when their pairs meet. The maximal families of pairwise intersecting pairs of size greater than three recover the letters. After relabeling, the automorphism fixes every triple. Comparing conjugation on triples then fixes every permutation since the action on triples is faithful.

Within each linked class use these common hidden coordinates. If $3\mid n$ restrict the common alternating group to the stabilizer of one letter. Every coset in $D_n$ has a unique representative with that coordinate zero, giving the ordinary sum-zero space on $n-1$ letters. Consequently in either case we have an independent simultaneous alternating action per class on copies of
$$
U=\{x\in k^m: \sum_i x_i=0\},\qquad m\ge7,\quad 3\nmid m.
$$
The coordinates in different classes need not be related.

## What survives in a trilinear form

Extend invariant forms on $U$ to the permutation space by the equivariant projection along $k{\bf1}$. On up to three indices the alternating orbits are precisely equality patterns, since parity can be corrected on unused letters. Expanding pattern indicators by inclusion-exclusion, any term with a singleton block vanishes on restriction by the sum-zero relation. Thus an invariant linear form is zero, a bilinear form is a multiple of the dot product, and a trilinear form is a multiple of
$$
\gamma(x,y,z)=\sum_i x_i y_i z_i .
$$
Independence between classes implies that a nonzero block with large arguments has either two in the same class or three in the same class. In the former case its slices by the small argument are multiples of a common perfect pairing. This argument only uses the subgroup acting trivially on all small blocks.

Form a graph on large blocks. Join two by an edge whenever some nonzero block uses them and a small argument. Pick any nonzero pairing slice in each such span. Mark every vertex participating in a nonzero all-large triple.

## Extracting the hidden directions from a marked vertex

Use any witnessing triple and contract in the marked mode. In the hidden coordinates the contraction by $x$ is the restriction of $\operatorname{diag}(x)$ to $U\times U$, up to a nonzero scalar. If the support is proper, the projection of $U$ onto the support is onto, so the rank is exactly the support size. For full support the rank is at least $m-2$ by restriction. Consequently the nonzero rational vectors of rank at most two are exactly
$$
\{e_i-e_j:i\ne j\}.
$$
These span. They are obtained in polynomial time without knowing the coordinates as follows.

The span of the cubic minors equals the span on $U$ of the squarefree cubics $x_i x_j x_l$ for distinct indices. One inclusion follows by expanding through the diagonal matrix. For the other, choose two distinct letters $a,b$ outside the triple and use the three row vectors $e_s-e_a$ and the three column vectors $e_s-e_b$ for $s=i,j,l$. The resulting determinant is the desired monomial and is a linear combination of minors.

In given coordinates on $U$ take the cubic minors and the field equations $x^3-x$ for coordinate variables. In polynomials through degree four take the span of these equations and their linear multiples, closing under multiplication by variables whenever the input has degree below four. This procedure commutes with linear coordinate changes over $k$. In the quotient the hidden coordinates satisfy
$$
x_i^2=-\sum_{j\ne i}x_i x_j,\qquad
x_i^2 x_j=-x_i x_j^2,\qquad
x_i= x_i^3=-\sum_{j\ne i} x_i^2 x_j .
$$
The latter two identities use the sum relation and vanishing of squarefree cubics. In degree four we also have $x_i^2x_j^2=-x_i^3x_j=-x_i x_j$ for distinct indices. Thus the truncated quotient is spanned by one, the $x_i x_j$ and the $x_i^2x_j$ with $i<j$. These are independent on zero and the ordered differences: after evaluation at zero, each unordered pair gives two independent values on its two directions. Hence the quotient is exactly the function space on this finite set. All representatives can be taken of degree at most three. Multiplication by any coordinate is therefore computable by reduction in degree four. Joint eigenspaces recover the points by successive splitting over $k$. No rank-locus search over exponentially many vectors is used.

## Components and signs

For each connected component containing a marked vertex choose one such root. Use its recovered vector list as a permutation set for pinned ordinary queries. A prescribed image of one vector is just a pair of vector pins. Across all these lists obtain a realizable comparison permutation and generators of the projected source group by fixing prefixes and completing each feasible image of the next point. This uses polynomially many queries. Realizable complete permutations determine the root matrices because the lists span. If comparison feasibility fails the answer is empty. On a positive comparison the target lists can be extracted by the same method from the same block triples, since the blockwise isomorphism carries the loci exactly.

For every edge let $A_e,A'_e$ be chosen nonzero source and target slice matrices. Include a ternary multiplier line so the form arrow forces
$$
f_i^t A'_e f_j=c_e A_e.
$$
This adds no restriction since each span is one-dimensional. Introduce free line multipliers $s_i$ on the large blocks and impose just
$$
s_i s_j=c_e^{\dim U}\det(A_e)/\det(A'_e).
$$
On rooted components pin $s_i$ at the root to the determinant read from its prescribed permutation. On small blocks use the actual determinant via sequential exterior products. Multiply all signs in each mode and pin the desired output, correcting any frame changes.

For any diagram witness the ratios $s_i/\det f_i$ are constant on each component and equal to one on rooted components. An unrooted component meets no all-large triple. On that component simultaneously apply a transposition of the hidden letters in each copy of $U$. This preserves every pairing, including on odd cycles, and has sign $-1$ on every vertex since the complementary constant line is fixed. There is no other incidence to spoil. Isolated unmarked vertices are included. Such independent source corrections prove sufficiency of the sign equations without having to find the transpositions. Necessity follows from actual determinants.

Equivalently, the unrooted correction has a directly testable certificate without hidden coordinates. Identify the vertices along tree pairings with a root space and its dual alternately. Each pairing between opposite parities should be a scalar evaluation. Within a parity it must be a scalar multiple of a common nonsingular symmetric form on the root or its inverse on the dual, if any such edges occur. These tests hold by the hidden dot products. A reflection on the root and its inverse transpose on the dual then supply the flip. If no same-parity edges occur any ground-field determinant-minus-one map suffices. Together with the finite spanning lists at chosen roots, the zero pattern and one-dimensional perfect edge spans, this is enough for the algorithm independently of the original group hypothesis.

For each prescribed permutation use the constant eight tests to recover its attainable signs. The identity fiber and one sign triple over each projected generator generate the full source sign image, by the kernel and image formula. Translate by one triple over the comparison permutation. This requires neither full transporter search nor generators on the original spaces.

The small exterior spaces cost at most $2^b$ per block. Sign products and constants use line multiplications and pins. List spaces are fixed by a shift and a first vector, allowing one list of projection operators onto all vertices and another of linear arrows. For bilinear arrows use a single map on direct sums with separate output copies tied back by identities. Trilinear forms are encoded by bilinear maps to dual spaces with evaluation. The resulting fixed signature reduces to ordinary tensor isomorphism by [Chen, Grochow, Qiao, Tang and Zhang, Theorem 4.1](https://arxiv.org/pdf/2306.03135).

This addresses hidden coordinates and arbitrary diagonal couplings within the stated permutation-module class. It does not give a method to recognize an arbitrary large irreducible representation as such a module or to force the initial block matching.
