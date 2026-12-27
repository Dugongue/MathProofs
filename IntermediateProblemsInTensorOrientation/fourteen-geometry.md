# Orientation from the generic Jordan type of a moving matrix space

Work over $k=\mathbb F_3$. Let a diagram have a based vertex $X$ of dimension $n$ and a linear subspace $L\subseteq\operatorname{End}(X)$ transported by conjugation. Thus each transporter induces $P:X\to X'$ and $s:L\to L'$ with $Z'(sy)=PZ(y)P^{-1}$, where $Z(y)$ denotes the generic matrix in linear coordinates on $L$. We assume the space is given or obtained by polynomial linear algebra and its inclusion may be marked. An example is the pointwise infinitesimal stabilizer of the alternating space in *Reading orientation from a nilpotent line when the Pfaffian stays irreducible*.

Suppose the generic matrix is nilpotent and all its Jordan sizes are even. The generic type is taken over $k(L)$, not at a random ground-field point. Call a point regular if all powers have generic rank there.

**Theorem.** There is a squarefree polynomial $f_L$ with coefficients in $k$, of degree at most $n(n^2+n)$, such that in fixed ambient frames
$$
f_{L'}(sy)=\det(P) f_L(y).
$$
Its irreducible divisors lie among the codimension-one components where the Jordan type changes. In particular:

* If the irregular locus has codimension at least two, the sign is already determined on any nonempty transporter set. Compute it by comparing Jordan frame determinants at **independently chosen** regular points, which need not correspond. A common odd-degree extension suffices.
* More generally, even a hypersurface of irregular points can disappear from $f_L$. Only odd orders in a Jordan frame determinant survive. If $f_L$ is constant the same comparison rule works.
* If the nonconstant irreducible factors over $k$ of $f_L$ all have bounded degree, the sign reduces to ordinary tensor decisions by polynomial-size factor markings with randomized polynomial preprocessing of arbitrarily small inverse-polynomial error. This bound does not charge the degrees of the even-order factors. All tests retain the original diagram.

These are sufficient hypotheses. Computational claims use the indicated source promise, with an initial ordinary equivalence test to exclude empty transporter sets.

## The determinant class and its divisors

Fix the Jordan matrix $J$ with blocks in decreasing size order and ones above the diagonal. Any commuting invertible matrix has square determinant over every field extension. Indeed on the filtration by powers of $J$, identify the successive layers with quotients of $X/JX$ under successive powers. The increasing kernels on $X/JX$ have successive quotients of dimensions equal to the multiplicities of exact block sizes. The determinant on each multiplicity quotient contributes once per layer up to its block size. All these sizes are even.

Choose a polynomial matrix $B(y)$ with nonzero determinant satisfying $Z(y)B(y)=B(y)J$. For existence and the degree bound, choose spanning lists for the generic kernels of $Z(y)^j$ by solving with a nonzero maximal pivot minor and clearing that denominator. Each column has degree at most $jn$. Project such a list into
$$
\ker Z^j/(\ker Z^{j-1}+Z\ker Z^{j+1})
$$
and choose a basis there for each $j$ occurring. Use these chain tops and their successive images under $Z$ in reverse order within each chain. They give a Jordan frame: modulo $ZX$ the chosen tops form a basis adapted to the increasing images of $\ker Z^j$, so generate all of $X$ under $Z$ by nilpotence, and the total chain length is $n$. Each column has degree at most $n^2+n$.

Put $b(y)=\det B(y)$. Factor it as
$$
b(y)=c\prod_i p_i(y)^{e_i},\qquad
f_L(y)=c\prod_{e_i\text{ odd}}p_i(y),
$$
using a fixed monomial order and monic irreducibles. Constants are retained. Thus $b=f_L u^2$ for a polynomial $u$. Any other Jordan frame differs by a centralizer matrix, so the determinant ratio is a square in $k(L)$. Unique factorization and $k^{\times2}=\{1\}$ give the same $f_L$. In particular for the target frame $B'(sy)$ and transported frame $PB(y)$ the same reasoning gives the asserted exact covariance, since invertible substitution preserves squarefreeness.

At a prime divisor along which all powers have generic rank, choose the kernel pivots and chain tops over the residue field of the generic point of the divisor. The same pivot choices define polynomial kernel columns over $k$ whose specializations span, since none of the chosen denominators vanishes there. Choose the subset giving the frame in that residue field. Its determinant avoids the divisor. Frame independence therefore excludes that prime from $f_L$. This proves the support assertion. The identical pivot argument at any regular extension-field point $a$ gives a polynomial frame defined over $k$ invertible at $a$. Hence $f_L(a)\ne0$ and every Jordan frame determinant there has its square class.

When $f_L$ is constant, over any common odd-degree extension $E/k$ a Jordan frame $B_a$ at any regular point gives
$$
\operatorname{Nm}_{E/k}(\det B_a)=f_L.
$$
Indeed norms of squares are trivial and odd degree preserves the base-field sign. Divide the target result by the source result. In particular no search for the induced map on $L$ occurs. For generic sizes $j$ with multiplicities $m_j$, scalar substitution also gives $\deg f_L\equiv\sum_j m_j j(j-1)/2\pmod2$: the chain pivots above are homogeneous, and scaling the matrix scales the $j$-chain by the successive powers of the scalar, apart from the common scaling of its top which contributes an even exponent.

## Extraction and sign queries

Generic ranks and pivot choices can be obtained with bounded error by evaluating at a random point of a sufficiently large odd-degree extension. More precisely, fix one nonzero maximal minor for each power, of degree at most $n^2$ each. Outside their combined zero set the point is regular. Choosing the pivots and subsets there gives a polynomial frame with a nonzero determinant at that point, described by polynomial-size determinant circuits via Cramer minors. The polynomial root bound gives error at most $n^3/|E|$. Increasing the degree of the extension by an even increment preserves the norm rule. If the generic ranks are supplied, regularity can be checked directly and this sampling step is Las Vegas.

For nonconstant $f_L$ use [Kaltofen's straight-line program factorization theorem](https://kaltofen.math.ncsu.edu/bibliography/89/Ka89_slpfac.pdf) on $b$, as in *Reading three determinants on full-rank cubes*. Keep only factors of odd multiplicity. In characteristic three, powering an irreducible by a characteristic power does not change parity. For retained factors of bounded degree, values of such powers recover the factor values by inverse Frobenius over finite extensions. A bounded-degree grid on small coordinate supports yields all coefficients. If circuits have exceptional denominators, first interpolate along a random line from a regular point, retaining enough regular evaluations for the known polynomial degree. The missing constant $c$ for $f_L$ is obtained by taking the norm of $b/\prod_{e_i\text{ odd}}p_i$ at a point with $b\ne0$ over an odd-degree extension. These operations are polynomial for fixed retained degree, using sufficiently large extensions and independent repetitions for the requested error bound.

For clarity, label every retained monic factor by its two signed copies. A transporter induces a permutation because of the covariance. To test a partial assignment mark the corresponding polynomial vectors in bounded symmetric powers of $L^*$, forcing symmetric powers by the surjective product maps. The vertex $L$ itself is forced by the evaluation action on $X$ through the named inclusion into endomorphisms. These ordinary diagrams can be encoded as in *Joint signs from bounded-degree transporter equations*. A complete permutation determines the product of the signs in factor substitution and hence $\det P$ after including the ratio of constants. Obtain one permitted permutation by successive extension tests. On source self-comparisons fix earlier labels and complete one permutation for every possible next image. The resulting transversals generate the permutation image by successive point stabilizers, and the pointwise kernel has trivial sign. Thus the sign set follows without matrix witnesses. Combine lists before running the argument for simultaneous signs.

## An unbounded pointwise Lie space with no intrinsic line

Let $a,t\ge2$, with $t$ even, $h=at$. Take as independent alternating slices all matrices
$$
\begin{pmatrix}D&I_a\otimes S\\-I_a\otimes S&0\end{pmatrix},
\qquad D\in\operatorname{Alt}_h(k),\quad S\in\operatorname{Sym}_t(k).
$$
Their pointwise infinitesimal stabilizer consists precisely of
$$
Z(B)=\begin{pmatrix}0&B\otimes I_t\\0&0\end{pmatrix},\qquad B\in\operatorname{Sym}_a(k).
$$
Indeed arbitrary $D$ forces the left blocks of a pointwise infinitesimal stabilizer to vanish: the lower left kills every alternating matrix, and the upper left acts trivially by derivation on every basis wedge, hence vanishes since $h\ge3$ and $2\ne0$. Taking $S=I_t$ forces the lower right block to vanish and the upper right to be symmetric. The latter commutes with all $I_a\otimes S$, hence has scalar $t$-square blocks. If using the right multiplier construction, the space of slices does not increase: arbitrary $D$ forces the upper right multiplier block to vanish and the upper left to be scalar, $S=I_t$ forces the same scalar at lower right, and the remaining contribution is an alternating correction in the already arbitrary $D$ block.

The actual congruence group contains $\operatorname{diag}(g\otimes I_t,g^{-t}\otimes I_t)$ for every $g\in\mathrm{GL}_a(k)$, acting on $B$ by congruence. This has no invariant line. The diagonal sign group would force a generator either to be diagonal or to be supported on one off-diagonal pair. In the first case an elementary shear introduces a nonzero off-diagonal entry; in the second a shear introduces a nonzero diagonal entry. Thus the invariant-line criterion cannot be used on this Lie space.

Generically the blocks all have size two. Take the standard bottom vectors as tops. Up to the fixed chain ordering sign the frame determinant is $(\det B)^t$, a square up to that sign. The irregular locus is the determinant hypersurface, yet $f_L$ is constant. Every transporter on the congruence vertex therefore has sign computable by the independent-frame comparison. This works for arbitrary presentations of the space.

## Scope

The method can also use the same label parameters for several spaces, multiplying their frame determinants before deleting squares. The covariance then reads the product of the corresponding signs, provided transporters act on the common parameters in the indicated way. No conclusion is made when the available generic types have odd blocks or when a large odd-order divisor remains without other usable structure.
