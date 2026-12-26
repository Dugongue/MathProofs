# The sharp starting dimension for long rank filtrations

For a finite or countable matrix $M$ of row width at most two put unit vectors $u_i\in\mathbb R^r$ on its columns. At a common bound $a$ let $Z_r$ be the space of Gram matrices of solutions of
$$
\sup_j\left\|\sum_i M_{ji}u_i\right\|_2\le a .
$$
Take the product topology. Then $Z_r\subseteq Z_{r+1}$. Rank means the dimension of the vector span.

## 1. Results

**Theorem 1.** For $k\ge3$, the least starting dimension $b$ for which
$$
Z_b\subseteq Z_{b+1}\subseteq\cdots\subseteq Z_{b+k}
\tag{1}
$$
can realize every filtration $B_0\subseteq\cdots\subseteq B_k=B$ of a nonempty compact metrizable space by closed subsets is exactly
$$
b=k+1.
$$
Realization means a homeomorphism of the whole top space matching all levels. The same sharp answer holds for finite matrices and filtrations of finite complexes by subcomplexes.

The construction works whenever $k\ge1$ and $b\ge\max(4,k+1)$. It realizes any countable diagram of such filtrations and filtration-preserving continuous maps by one matrix per object and column reindexings respecting identities and compositions strictly. Finite diagrams with finite complexes and simplicial maps admit finite matrices. Every point has rank $b$ plus its first level. We do not determine the optimum for $k=1,2$.

All constructed matrices have Euclidean unit columns with at most seven nonzeros each, at most two nonzeros per row and nonzero entries in $\{3,4,5,6,8,10\}/15$. The common bound is $a=1/3$. At every nonempty level this is the minimum. At an empty level the minimum is strictly larger. The lower bound on $b$ holds without restrictions on entries, widths or column supports for finite rows.

**Theorem 2.** For the same sufficient $b,k$, take the solution space in $\mathbb R^{b+k}$ with a specified orthonormal frame of $b$ columns set to the first $b$ standard vectors. Its residual action is by $O(k)$ on the remaining coordinates. A nonempty compact metrizable space $X$ with continuous $O(k)$-action occurs equivariantly as such a framed space exactly when each stabilizer is the full pointwise stabilizer of some linear subspace $V_x\subseteq\mathbb R^k$. Countable diagrams with continuous equivariant maps can be realized simultaneously by strict column reindexings. The rank at $x$ is $b+\dim V_x$.

The starting frame in *Orthogonal actions and arbitrary rank filtrations in one two-term matrix* had length $2l+1$ for the least even $l>k$. That construction allocated separate axes to comparing two products and to scalar arithmetic. Our replacement uses every ordered pair of distinct axes at once. It works with odd as well as even frame lengths. A projection is read by changing the frame while retaining two axes at each step.

### Necessity for Theorem 1

Prescribe the same discrete two-point space at every level. If $Q,Q'$ are the two Gram matrices at level zero then $(1-t)Q+tQ'$ for $0\le t\le1$ are feasible in dimension $2b$. Indeed use the orthogonal direct sum of the two corresponding lists scaled by $\sqrt{1-t}$ and $\sqrt t$. Squared row norms are the same convex combinations of squared row norms. When $b\le k$ this embeds a nontrivial segment in $Z_{b+k}$, which is impossible.

## 2. Free scalars with no extra rank

We work with units and allow pair tests of orthogonality and nonnegative inner product, as well as lower bounds $1/2,3/5,4/5$ on inner products. We allow signed arguments. Signed combinations of an orthonormal list with absolute coefficients $3/5,4/5$ or four coefficients $1/2$ are forced by lower bounds on the corresponding signed projections, since their squares sum to one.

Let $e_1,\ldots,e_b$ be an orthonormal frame, $H$ its orthogonal complement of dimension $k<b$. Use signed indices $i$ with $1\le |i|\le b$, setting $e_{-i}=-e_i$. In disjointness and distinctness of indices we compare absolute values.

**Lemma.** A finite system of the allowed tests has solutions, uniquely parametrized by $p\in[-1,1]$, consisting of the units
$$
T_{ij}(p)=p e_i+\sqrt{1-p^2}\,e_j
\qquad (|i|\ne|j|)
\tag{2}
$$
and uniquely determined auxiliaries. All lie in the frame span.

**Proof.** Introduce units $T_{ij}$ perpendicular to all frame axes outside $i,j$. Set $T_{-i,-j}=-T_{ij}$ by definition. Require $T_{ij}\perp T_{j,-i}$ and $e_j\cdot T_{ij}\ge0$. Require orthogonality between any two $T$'s with disjoint index pairs. For four distinct signed indices $i,j,m,n$ require, for both signs $\sigma=\pm1$,
$$
\frac{T_{ij}+T_{mn}+\sigma T_{j,-i}+\sigma T_{n,-m}}{2}
=
\frac{T_{in}+T_{mj}+\sigma T_{n,-i}+\sigma T_{j,-m}}{2}.
\tag{3}
$$
Each side is a combination of four orthonormal vectors. Impose both sets of projection bounds on one common unit. Finally require
$$
4T_{ij}-3T_{mn}\ \perp\ 3e_i+4e_m,\qquad
4T_{ij}-3T_{mn}\ \perp\ 3e_j+4e_n ,
\tag{4}
$$
using the normalized combinations. Formula (2) satisfies all tests.

Adding (3) for the two signs gives $T_{ij}+T_{mn}=T_{in}+T_{mj}$. Subtract its version with $i$ negated. It follows that $u_i=(T_{ij}-T_{-i,j})/2$ is independent of $j$. Indeed one can compare two distinct second indices using a fourth index, and negating the second index leaves this expression unchanged by simultaneous sign reversal. Likewise $v_j=(T_{ij}-T_{i,-j})/2$ is independent of $i$. Thus $T_{ij}=u_i+v_j$ with both lists odd in their indices.

The projection of $u_i$ to the frame lies on the $i$th axis, by varying the second index. Similarly the projection of $v_j$ lies on the $j$th axis. By (4) the two lists of projections are $p e_i$ and $s e_j$ for common $p$ and $s\ge0$. The unit norms of $u_i\pm v_j$ give
$$
u_i\perp v_j,\qquad \|u_i\|^2+\|v_j\|^2=1\quad (|i|\ne |j|).
$$
Consequently all $\|u_i\|$ are equal, and likewise for the other list. Distinct positive indices $i,m$ give orthogonal $u_i,u_m$ by taking their defining differences on disjoint pairs. The same holds for $v_j,v_n$.

Thus the hidden parts $u_i-p e_i$ for positive $i$ are $b$ pairwise orthogonal vectors of equal length in $H$. They must vanish. So must the hidden parts of the $v_j$. This proves $p^2+s^2=1$ and (2), with uniqueness throughout. $\square$

Call (2) the block for $p$. A block can be based on any orthonormal frame of the same span. When a frame changes in two axes only, transport a scalar by equating the two units (2) on an unchanged ordered pair. Such a pair exists since $b\ge4$. This forces the same parameter, including at the endpoints.

For any equality $A=C$ used with $A$ from (2), take a frame axis $B$ outside its two indices, hence perpendicular to $A$. Require $C\perp B$ and one common unit with products at least $3/5$ against both $A,C$ and at least $4/5$ against $B$. It must equal both $(3A+4B)/5$ and $(3C+4B)/5$, giving the required equality with no extra choice.

## 3. Arithmetic by changes of frame

The block permits a free plane rotation taking axes $E,F$ to
$$
\sqrt{1-z^2}\,E+zF,\qquad -zE+\sqrt{1-z^2}\,F
\quad(-1\le z\le1).
$$
Use the units in (2) with exchanged indices and appropriate signs. We may instead use $pE+\sqrt{1-p^2}\,F$ as the first new axis with the corresponding orthogonal mate.

**Reading a projection.** Suppose $U$ is a constructed unit in the frame span with $U\cdot e_4>0$. We can force a scalar block with parameter $U\cdot e_1$, with unique additional choices. Keep $e_1$ fixed. Rotate the current fourth axis against each of the other axes except the first and fourth in turn, using the first rotation formula. Each step replaces the current fourth axis $E$ by $\sqrt{1-z^2}\,E+z e_j$ for a fresh $j$. Transport a single free parameter $p$ through these frames by the preceding rule. In the last frame require $T_{1,4}(p)=U$.

This forces $p=U\cdot e_1$ and the last fourth axis to be the normalization of $U-p e_1$. It has positive original fourth coordinate. Every intermediate cosine must therefore be positive. The last sine is the coordinate on the last fresh axis. Remove that coordinate and normalize to recover the previous fourth axis. Repeating determines all sines uniquely and proves existence, since every normalized remainder still has positive fourth coordinate. This procedure works also in a frame obtained by a fixed plane rotation, transporting the answer back in the same way.

**Product.** For scalar parameters $x,y$ with $|x|\le1$, $|y|\le3/5$, put $P=x e_1+\sqrt{1-x^2}\,e_2$. Rotate axes one and two so that $P$ is the first axis. Transport $y$ and form $U=yP+\sqrt{1-y^2}\,e_4$ by (2). Reading its first projection in the original frame gives $xy$ since its fourth coordinate is positive.

**Weighted sum.** For $|x|,|y|\le3/5$, use $P$ as above and $Q=y e_3+\sqrt{1-y^2}\,e_4$. Form $U=(3P+4Q)/5$. Read its projection on $(4e_1+3e_3)/5$ using a fixed rotation in axes one and three. The fourth coordinate remains positive. The result is $12(x+y)/25$, still in $[-3/5,3/5]$.

The parameter $3/5$ is fixed by requiring the two projections of (2) at a positive pair to be at least $3/5,4/5$. Negation uses signed axes and zero uses orthogonality. Scale each raw scalar by $3/5$ by the product operation. To test any rational polynomial in the raw scalars, substitute the scaled variables with the inverse rational change and clear denominators. Form each monomial starting from the constant $3/5$, multiplying successively by scaled variables. Repeat signed monomials according to the integer coefficients and pad by zeros to a power of two. Combine by a balanced tree of the weighted sums. The final value is the desired polynomial times a common strictly positive factor. This gives sign and zero tests, with no division by an input.

**Products involving hidden vectors.** Logical input units will lie in $\mathbb R e_1+H$. To read the product of two such units $U,V$ into a free scalar block require
$$
3U+4e_2\ \perp\ 4V-3T_{23}(p).
$$
Both sides normalize by five and exist by the allowed projection constraints. The mixed terms vanish by (2), so the test forces $p=U\cdot V$. This includes reading a product with $e_1$. The construction thus evaluates all rational polynomial tests in scalar parameters and these logical inner products, with unique auxiliary units. Their only components outside the frame come from the given logical units.

## 4. Spaces and diagrams

We spell out how the improved scalar construction gives both theorems. This step uses the invariant coordinates and orthogonal lifts of *Orthogonal actions and arbitrary rank filtrations in one two-term matrix*.

For necessity in Theorem 2 take $V_x$ to be the span of projections of the units to $H$. Its pointwise stabilizer fixes the configuration and conversely. The fixed subspace of this stabilizer is $V_x$ since it includes negation on the orthogonal complement.

For sufficiency put $G=O(k)$ and identify $H$ with $\mathbb R^k$. A vector $v\in V_x$ in the unit ball gives an equivariant map on the orbit of $x$ by $gx\mapsto gv$. Extend continuously into the ball on $X$ by scalar extension followed by radial projection. Average this extension $f$ as
$$
y\longmapsto\int_G g^{-1} f(gy)\,dg
$$
with normalized Haar measure. This gives an equivariant extension. These maps separate distinct points in an orbit by the stabilizer hypothesis. Invariant scalars in $[-1,1]$ separate distinct orbits by averaging a continuous separation of two disjoint orbits. Second countability of the complement of the diagonal in $X^2$ gives a countable separating family. Thus $X$ embeds equivariantly as a compact subset of a product of scalar intervals and unit balls.

Represent a scalar by its block. Represent a ball vector $v_i$ by a logical unit
$$
U_i=s_i e_1+v_i,\qquad s_i=\sqrt{1-\|v_i\|^2},
$$
using orthogonality to the other frame axes and nonnegative first coordinate. Scalars and products $v_i\cdot v_j=U_i\cdot U_j-s_i s_j$ distinguish orbits since equal vector Gram matrices give an isometry of spans extending to all of $H$. In these invariant coordinates the image is compact. Exclude its complement by countably many open rational balls on finite coordinate projections. The weak polynomial tests forbidding these balls have just been constructed. Their inverse image is exactly the original embedded space by invariance. Every lift is unique in frame coordinates and is equivariant. Compactness and continuity give the equivariant homeomorphism.

Treat graphs of equivariant maps by the same invariant tests, with cross inner products between the two lists of vectors. At object $p$ use one frame and one block of input and calculation variables for each outgoing arrow $h:p\to q$, representing the object $q$. For each composable arrow $g$ impose the graph tests between the blocks $h,gh$. Label the extra calculation variables by $(h,g)$ even if both inputs come from one block. The identity block determines all data uniquely and the diagram laws ensure consistency. Precomposition on block indices preserving internal labels gives strict reindexings.

To prove Theorem 1 choose continuous functions $d_i:B\to[0,1]$ vanishing exactly on $B_{i-1}$, $1\le i\le k$, using truncated distances or one for the empty set. Over each $x\in B$ take all lists of pairwise orthogonal $v_i\in H$ of lengths $d_i(x)$. This compact $G$-space has one orbit per base point and the required stabilizers. The span dimension is the first level of $x$. A filtration-preserving map lifts by replacing each vector length with the corresponding target length while preserving direction, with zero output for zero input. This is continuous at zero since there the target length vanishes. Once a vector vanishes it remains zero, so the rule composes exactly.

The resulting full Gram quotient in dimension $b+k$ is $B$. Indeed every frame can be standardized and the remaining equivalence is precisely by $G$. Rank equals $b$ plus the span dimension just computed, so the smaller dimensions give (1) exactly. For finite simplicial diagrams use barycentric coordinates, unit total, nonnegativity and vanishing products on nonfaces. For a proper nonempty subcomplex use as $d_i$ the average of products over faces missing from the subcomplex. For the whole complex or the empty subcomplex use zero or one respectively. The graph of a simplicial map uses the sums of coordinates over inverse vertex images. For the lifted vectors impose $v_i\cdot v'_i=d_i(x)d'_i(x')$ in addition to the length equations. Equality in Cauchy–Schwarz gives precisely the lifted graph when the lengths are positive. When either length vanishes the zero vector already has its prescribed value. Thus finitely many polynomial tests suffice.

## 5. Matrix bounds

Use the sign-copy construction of *Three is the least universal dimension for two-term Gram minima*, Section 2. Before scaling, at bound five, use $\|3U-4V\|\le5$ for nonnegative products and both signs for orthogonality. Use $\|5U-aV\|\le5$ for a lower bound $a/10$ with $a=5,6,8$.

Give each variable an alternating cycle of positive and negative copies or a doubly infinite alternating sequence, with directed consecutive rows $\|10U+5V\|\le5$ forcing opposition. Each copy then has squared norm contribution $125$. Use absolute coefficients on separate copies of required sign for every occurrence. Each copy receives at most one coefficient $a\in\{3,4,5,6,8\}$ in addition to the cycle or sequence rows. Pad the remaining squared norm $100-a^2$ by private singleton rows of weights at most five, using $a=0$ for unused copies. For $a=0,3,4,5,6,8$ respectively use the lists
$$
(5,5,5,5),\ (5,5,5,4),\ (5,5,5,3),\ (5,5,5),\ (4,4,4,4),\ (3,3,3,3).
$$
Include one singleton of weight five as an occurrence to attain the bound on every solution. Divide by fifteen. This gives exactly the stated bounds. Use one common even cycle length sufficiently large for all occurrences in a finite diagram, or doubly infinite sequences in the countable case. Column maps keep the copy index. They act on exact solutions and respect all compositions strictly. Attainment of minima follows by compactness and lower semicontinuity. This completes both proofs. $\square$
