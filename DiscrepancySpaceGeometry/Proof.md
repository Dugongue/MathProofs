# Orthogonal actions and arbitrary rank filtrations in one two-term matrix

Let $u_j\in S^{r-1}$ be unit vectors on the columns of a real matrix $M$ and let
$$
D_M(u)=\sup_i\left\|\sum_j M_{ij}u_j\right\|_2 .
$$
Use the product topology. Rank means the dimension of the span of the units. A marked frame of length $b$ consists of specified columns forced to be orthonormal on the minimum space. Fixing these columns at the first $b$ standard vectors in dimension $b+k$ leaves an action of $O(k)$ on the resulting **framed minimum space**.

We give a classification for this action and a simultaneous realization theorem for consecutive dimensions. Throughout, the matrices can be finite or countable with at most two nonzeros per row and at most $67$ per column, all columns of Euclidean norm one. The entries can be taken in one fixed finite set of nonnegative rational numbers and the designated minimum is $1/4$.

## 1. Theorems

Fix $k\ge1$, let $l$ be the least even integer greater than $k$ and set
$$
b=2l+1 .
$$

**Theorem 1.** A nonempty compact metrizable $O(k)$-space $X$ with continuous action is equivariantly homeomorphic to a framed minimum space in dimension $b+k$ exactly when for every $x\in X$ there exists a linear subspace $V_x\subseteq\mathbb R^k$ such that
$$
G_x=\{g\in O(k)\mid gv=v\ \text{for all }v\in V_x\}.
\tag{1}
$$
Here $G_x$ is the stabilizer. In this case $V_x$ is unique and the point has rank $b+\dim V_x$. These realizations can be made simultaneously for a countable diagram of such spaces and equivariant continuous maps, with all maps given by reindexing columns respecting compositions and identities strictly.

In particular every free action is allowed. For a closed subgroup $J\le O(k)$ the subspace $X^J$ is obtained simply by requiring all columns to lie in the frame plus the subspace of $\mathbb R^k$ fixed by $J$.

For a fixed matrix let $Z_r$ denote the configurations at cost at most $1/4$ in dimension $r$, modulo the entire orthogonal group. Inclusions of Euclidean spaces give natural inclusions of these quotients by equality of Gram matrices.

**Theorem 2.** Let $B$ be any nonempty compact metrizable space with a finite increasing filtration by closed subsets
$$
B_0\subseteq B_1\subseteq\cdots\subseteq B_k=B .
$$
There is one matrix of the above type for which the inclusions
$$
Z_b\subseteq Z_{b+1}\subseteq\cdots\subseteq Z_{b+k}
$$
are homeomorphic as a diagram to the prescribed filtration. Each nonempty $Z_r$ is the minimum space modulo orthogonal transformations. If it is empty the minimum is strictly larger. For a filtration of a finite simplicial complex by subcomplexes the matrix can be finite.

Any countable diagram of filtrations of this length and filtration-preserving continuous maps can be realized simultaneously by such matrices and column reindexings. This includes noninjective maps. For finite diagrams of finite filtered simplicial complexes and simplicial maps, the matrices can be finite.

Equivalently, these are spaces of correlation matrices of bounded rank subject to pairwise interval constraints. Indeed the squared norm of a row is affine in a single Gram entry or constant, and a correlation matrix of rank at most $r$ has a unit-vector realization unique up to $O(r)$. This holds for countable index sets by taking the span of formal vectors with the prescribed positive semidefinite form and dividing by its null space. Compactness makes the resulting bijection a homeomorphism.

For context see [Mostow on equivariant embeddings](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/mostow.pdf), [King on linkage spaces](https://arxiv.org/abs/math/9811138) and [Eisenberg-Nagy, Laurent and Varvitsiotis on low-rank correlation matrices](https://www.sciencedirect.com/science/article/pii/S0095895614000367). The two-axis comparison for involutions in *Arbitrary involutions and rank strata of two-term vector discrepancy* relied on a single unframed dimension. We use orthogonal blocks longer than the dimension left unframed.

## 2. Encoding inner products with no rank leakage

Start with constraints on pairs of units, using a fixed finite list of rational bounds and equalities. Use a frame named
$$
e_0,\ldots,e_l,\ P_1,\ldots,P_l
$$
and write $H$ for its $k$-dimensional orthogonal complement. We work with the frame fixed. Logical units are perpendicular to all the $P_i$.

We first explain a block construction. Given an orthonormal $l$-tuple $A_i$, take another orthonormal $l$-tuple $T_i$ constrained to its span plus $H$, with $A_i\perp H$. In our applications this constraint just requires orthogonality to the other frame axes. Pair the indices consecutively. For each pair $a,b$ ask that the matrix with entries $A_i\cdot T_j$ be block diagonal with blocks
$$
\begin{pmatrix}c&-s\\ s&c\end{pmatrix}
$$
with common $c,s$ and $s\ge0$. The entries outside these blocks are forced zero by orthogonality. If every diagonal is set to the same $c$, set the inner product of
$$
(3A_a+4A_b)/5,\qquad (3T_a+4T_b)/5
$$
to that same $c$ to force antisymmetry within the block. To identify the parameters $s$ from pairs $a,b$ and $a',b'$, impose
$$
(3A_b+4A_{b'})/5\ \perp\ (4T_a-3T_{a'})/5 .
$$
Use $A_b\cdot T_a\ge0$ for the sign. All linear combinations displayed are unit vectors forced by their two projections onto orthonormal vectors. We describe separately how the entries with common value $c$ are imposed.

The Gram matrix of the $H$ components of the $T_i$ is now
$$
(1-c^2-s^2)I_l .
$$
Its rank is at most $k<l$, so it vanishes. Thus any $c\in[-1,1]$ gives a unique solution with $s=\sqrt{1-c^2}$. This is the key to retaining the rank of a configuration even when all its free coordinates vanish.

**Comparison.** We can impose $u\cdot v=w\cdot z$ for any logical units with unique continuous auxiliaries. Use the block construction with $A_i=P_i$ and all $T_i$ perpendicular also to the four inputs. At each pair $A,B$ requiring common value $c$ impose
$$
(3u+4A)/5\ \perp\ (3v+4B)/5,\qquad
(3w+4A)/5\ \perp\ (3z+4B)/5 .
$$
These units are again forced by orthogonal projections. The tests say exactly that
$$
A\cdot B=-(9/16)u\cdot v=-(9/16)w\cdot z.
$$
The block argument proves uniqueness and existence when the input products agree, because the final $T_i$ lie in the $P$-space. All mixed auxiliary units of the comparison are outside the logical language. No comparison of their inner products is used.

**Representing scalars.** For a scalar $p\in[-1,1]$ given by any logical inner product, use the block construction with $A_i=e_i$ for $1\le i\le l$ and require all $T_i$ perpendicular to $e_0$ and the $P$ axes. This time prescribe the common value $p$ using the comparison just proved, since all the relevant combinations are logical. The first column of the block is $p e_1+\sqrt{1-p^2}\, e_2$. Taking the opposite sign condition on $s$ in a second block gives the version with the negative square root. Their inner product is $2p^2-1$. We can similarly introduce a free scalar by using the first diagonal entry for $p$ itself. The frame axes can be permuted for any prescribed pair of them, using $l$ of the $l+1$ available $e$ axes.

**Three-coordinate arithmetic.** To force a logical unit $U$ into the first three frame axes, require it perpendicular to the other frame axes. Write $p,q,s$ for its first three coordinates. Introduce two such units with prescribed first three coordinates $(p,-q,-s)$ and $(-p,q,-s)$ by comparisons. Signs use opposite units. All three hidden components have equal norms. Each pair formally agrees in one position. For its coordinate $a$ require their inner product to equal $2a^2-1$, available as above. If the hidden parts are $h,h'$ the actual product is $2a^2-1+\|h\|^2+h\cdot h'$. Thus every pair of hidden parts is opposite, forcing all three to vanish. Conversely if $U$ lies in the first three axes all extra choices exist uniquely.

We can now multiply scalars $p,q$ using the inner product of $p e_1+\sqrt{1-p^2}\,e_2$ and $q e_1+\sqrt{1-q^2}\,e_0$. To average them put $R_\pm=(3e_1\pm4e_2)/5$. Take a unit $U$ forced in the first three axes with $U_0\ge0$, and set its products with $R_+,R_-$ to $3p/5,3q/5$ respectively, using the products of $R_+$ with the scalar representatives on $e_1,e_0$. This forces $U_1=(p+q)/2$ and $U_2=3(p-q)/8$ with a unique solution since $U_1^2+U_2^2\le1$. Thus we can test signs and vanishing of rational polynomials in logical inner products and free scalars. Compute monomials, clear denominators and average signed terms with multiplicities, padding by zeros to a power of two. Only bounded scalar calculations and the fixed list of rational constants occur.

## 3. Which orthogonal actions occur?

Necessity in Theorem 1 is immediate. The stabilizer fixes pointwise the span of all projections of the units to $H$, and consists of precisely the orthogonal transformations fixing that subspace pointwise. This span is also the fixed subspace of the stabilizer, since the group includes negation on its orthogonal complement. This gives uniqueness and the rank assertion.

For sufficiency identify $H$ with $\mathbb R^k$ and put $G=O(k)$. Every point $x$ and every vector $v\in V_x$ of norm at most one give a continuous equivariant function on its orbit by $gx\mapsto gv$. Extend it to a continuous function $f$ on $X$ with values in the closed unit ball by scalar extension and radial projection. Average
$$
y\longmapsto\int_G g^{-1}f(gy)\,dg
$$
with normalized Haar measure to obtain an equivariant extension taking the prescribed value at $x$.

Such vector functions separate distinct points in one orbit. Indeed if $gx\ne x$, then $g$ moves some vector of $V_x$ by (1). Continuous invariant functions to $[-1,1]$ separate distinct orbits since the quotient is compact metrizable. For example one can average a continuous separation of two disjoint compact orbits. By second countability of the complement of the diagonal in $X^2$ a countable family of vector and scalar functions separates all points. This embeds $X$ equivariantly into a product of closed balls and scalar intervals.

For the vector inputs $v_i$ use logical units $O_i$ perpendicular to $e_1,\ldots,e_l$ with nonnegative $e_0$ coordinate. These have the form
$$
O_i=s_i e_0+v_i,\qquad s_i=\sqrt{1-\|v_i\|^2},\qquad v_i\in H .
$$
Use the free scalars of Section 2 for scalar inputs. The scalars and all the numbers $v_i\cdot v_j$ separate orbits in the product. Indeed equal Gram data give an isometry of the spans by matching the vectors, extendible to an orthogonal transformation. The image of $X$ in these invariant coordinates is compact. Forbid its complement using countably many open rational balls on finite sets of coordinates. The squared distance bounds are rational polynomial conditions after substituting
$$
v_i\cdot v_j = O_i\cdot O_j-s_i s_j .
$$
Use symbolic substitution before taking the signed averages. The preimage is exactly the embedded copy of $X$ because that copy is invariant. Every auxiliary choice is continuous and unique, with the hidden components of mixed units determined equivariantly. Thus the framed solution space is exactly the prescribed $G$-space.

For a countable diagram use the same invariant-coordinate procedure for each graph of an equivariant map, using also cross inner products of the two lists of vector inputs. The graph is compact and invariant under the diagonal action. At each object $p$ use one frame and one block for each arrow $h:p\to q$, with the system at $q$ as its template. For each composable arrow $a:q\to s$ impose the graph condition on blocks $h,ah$, allocating the extra variables in the first block with label $a$. Composition makes these choices consistent and the identity block determines everything uniquely. For $c:p'\to p$, read the block labelled $h$ at $p$ from $hc$ at $p'$, keeping the internal labels. This preserves the calculations because $(ah)c=a(hc)$. Keep auxiliary labels even if the two input blocks in a calculation coincide. The reindexings compose literally. This is the exact-solution version of indexing by arrows in *Persistent planar minima over finite categories*.

## 4. Pairwise rows and lower dimensions

We include the conversion to nonnegative normalized columns. For rational $|c|<1$ choose rational $s$ close to $-c$ and put
$$
b'=-2(s+c)/(1+s^2+2sc),\qquad a'=1+sb'.
$$
Then $a'^2+b'^2+2ca'b'=1$. On either side of $-c$ one can arrange $a'>0$, either sign of $b'$ and both magnitudes at most two. Hence $\|a'X+b'Y\|\le1$ imposes the desired inequality at threshold $c$ on $X\cdot Y$. Use both sides for equality. Equal and opposite vectors use $\|2X\mp Y\|\le1$. Fix choices once for the absolute finite list of constants. Include a singleton of weight one.

Give every variable a common number of positive and negative copy pairs, one pair per occurrence with any others spare. For finite diagrams use the maximum of all occurrence counts and one. For countable diagrams take countably many per variable if necessary. Use $\|2X+Y\|\le1$ to force opposite values within a pair and between the positive copy of one pair and the negative copy of the next. Use absolute coefficients on the appropriate copies. Each column occurs at most three times. Its deficit in squared norm from $16$ is a sum of four rational squares by clearing denominators and applying the four-square theorem. For each summand $h^2$ add sixteen private singletons of weight $|h|/4$, omitting zeros. These weights are at most one and there are only finitely many deficits, so only finitely many choices are needed. Divide everything by four. The required bounds and minimum follow, and copies are forced. All column maps preserve the copy index and sign. They act on exact solutions and no behavior at larger slack is assumed.

The identification with the framed minimum space is a homeomorphism by continuity, compactness and the Hausdorff property. The subgroup assertion follows by fixing all individual vectors. For $0\le j\le k$ take the subgroup $O(k-j)$ acting on the last $k-j$ coordinates and fixing the other coordinates pointwise. Then
$$
Z_{b+j}\ \cong\ X^{O(k-j)}/O(j).
$$
Indeed one first standardizes the marked frame in $\mathbb R^{b+j}$, after which exactly $O(j)$ acts. All these spaces embed naturally in $X/G$ by their Gram matrices, and their images consist of the orbits with $\dim V_x\le j$. This also proves the stated functoriality for all these ranks.

## 5. Arbitrary closed filtrations

For $i=1,\ldots,k$ choose a continuous $d_i:B\to[0,1]$ vanishing exactly on $B_{i-1}$, for example truncated distance, or one for an empty set. Take the compact $G$-space over $B$ whose fibre at $x$ consists of lists $v_1,\ldots,v_k\in H$ with
$$
v_i\cdot v_j=0\quad(i\ne j),\qquad
\|v_i\|=d_i(x).
$$
Act trivially on $B$ and in the standard way on all vectors. There is exactly one orbit over each point and its span dimension is the first index $j$ with $x\in B_j$. Theorem 1 and the last formula of Section 4 prove the first assertion of Theorem 2. The singleton forces a lower bound $1/4$ in every dimension, and compactness and lower semicontinuity give attainment, so absence of such configurations gives a strict increase.

A filtration-preserving map $f:B\to B'$ lifts equivariantly by sending $x$ to $f(x)$ and changing each vector length to $d'_i(f(x))$ without changing its direction, with zero output at zero length. A zero input always has zero output and continuity there follows from continuity of the output length. Once a vector becomes zero it stays zero, so these maps compose exactly.

For finite simplicial complexes use barycentric coordinates as free scalars. Nonnegativity, unit total and vanishing products on nonfaces describe the complex. For a nonempty proper subcomplex take $d_i$ to be the average of the products of the coordinates on its missing faces that are faces in the original complex. This is a nonnegative rational polynomial, zero precisely on the subcomplex. Use zero for the whole complex, one for the empty subcomplex. The vector conditions then require only finitely many polynomial tests. For a simplicial map the target barycentric coordinates are sums over inverse images of vertices. For the vector part impose
$$
v_i\cdot v'_i=d_i(x)d'_i(f(x))
$$
for each $i$. Equality in Cauchy–Schwarz forces the indicated common direction when both lengths are positive. At zero lengths the desired rule is automatic. Thus the entire graph is described by finitely many tests, with no need to choose compatible subdivisions of maps that collapse faces. The same block construction applies and proves Theorem 2. $\square$
