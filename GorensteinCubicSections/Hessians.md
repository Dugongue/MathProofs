# Universal rank loci inside smoothable Gorenstein algebras

This construction uses the symmetric matrix space of [Pencil](Pencil.md) directly, before the commuting extension. Use the full array of $m$ labels, including any structural zeros. Denote the affine-linear basis of that space $W\subset\operatorname{Sym}^2 U^*$ by $Q_1,\ldots,Q_d$, where $U$ has dimension $a$ in the notation there. Use $T$ of dimension $d$ with coordinates $t_i$.

**Theorem.** In polynomial size one obtains a standard graded Gorenstein algebra $A$ of socle degree three which is always complex-smoothable. In the first graded piece, the projective scheme of directions whose multiplication to the second graded piece has rank at most one is the disjoint union of $d$ reduced points and the input projective quadratic scheme. All table entries are affine-linear in the coefficients of the input quadrics.

The same statement holds for the rank-one Hessian scheme of the concise cubic

$$
F(x,t)=\sum_i t_i Q_i(x,x).
$$

Thus the decision whether there are more than $d$ geometric directions is NP-hard even on this smoothable family. One can also ask intrinsically whether there is a linearly dependent finite list of distinct projective directions. The $d$ known directions are independent, and all directions lie in their span.

## The support of the squares

The space $W$ has a basis of $d$ squares $p_j^2$, namely the private squares and the extra square of [Pencil](Pencil.md). We check that the $p_j$ span $U^*$ even after deleting any one.

First suppose a functional on the vector columns vanishes on every column. On a private group its evaluation is a linear combination of rows of $X_{ji}$ and $Y$. The chosen hyperbolic pair lifts in the complement are independent modulo the frame rows, and distinct entries in each group use different pairs. Thus every original coordinate appearing in the original symmetric block is killed, as is the extra coordinate from its diagonal. Every difference check appears with a fixed row, and every input check also has a fixed row, including when its coefficient is zero. More explicitly on a check pair the row for the check is the first vector and the only other row on that pair is a multiple of the second vector. These observations force every original, extra and check coefficient of the functional to be zero. Full row rank of $Y$ forces the private coefficients to vanish. This argument used only the private groups, so the extra square may be omitted.

Within any private group the matrix of all vector columns $P$ satisfies $PDY^t=0$. Each column of $Y$ is nonzero. Therefore a functional vanishing on all columns except one in this group must vanish on it too. This proves the assertion.

## The rank-one scheme

The Hessian, up to a common factor, is

$$
\begin{pmatrix}
\sum_i t_i Q_i & (Q_i x)_i\\
(Q_i x)_i^t & 0
\end{pmatrix}.
$$

A rank-one symmetric matrix with zero bottom block has zero cross block at a field point. Hence $x=0$ by the support assertion. The Hessian has no nonzero kernel direction as a linear map into matrices, since the $Q_i$ are independent. Thus the cubic is concise.

For the scheme statement take a nonzero pivot on the upper diagonal near a point with upper block $p^2$. In the rank-one chart all cross columns are proportional to the pivot column by the minors. These are linear equations on $x$ with coefficients depending on $t$. At the given point they say $Q_i x\in\langle p\rangle$ for every $i$, equivalently $p_j(x)p_j\in\langle p\rangle$ for every square of the basis. At most one $p_j$ is proportional to $p$. The remaining vectors span, so these equations have full column rank. A unit minor forces $x=0$ locally, also over a nonreduced base. The residual minors are exactly those of the matrix section in the pencil. This proves the relative scheme statement, with the $d$ known points represented by a projective basis in the $t$-space.

## The Gorenstein algebra and its smoothing

Use $B=\mathbb C\oplus U\oplus T^*$ with radical product the list of $Q_i$, and take $A=B\oplus B^*$ with the trivial-extension product. In the reversed dual grading the first piece is $U\oplus T$ and the second is its dual. The top-degree pairing on three first-degree inputs gives the polarization of $3F$. The preceding support calculation ensures generation in degree one. Thus the Hessian calculation is exactly the multiplication calculation.

Here $B$ is smoothable on **every** input. Change the output basis to the list of independent squares. Take the union in $U^*$ of the first infinitesimal neighborhood of zero (coordinate algebra with square-zero radical of dimension $a$) and the $d$ distinct points $\epsilon p_j$. On polynomials use the evaluation functionals at zero, its first derivatives, and

$$
\epsilon^{-2}\big(\operatorname{ev}_{\epsilon p_j}-\operatorname{ev}_0-
\epsilon\,\partial_{p_j}|_0\big).
$$

On each fixed polynomial these tend to evaluation of its quadratic homogeneous part at $p_j$. They are independent at the limit, so a fixed basis of constant, linear and selected quadratic monomials gives converging structure constants by matrix inversion. The limiting algebra is $B$. The double point itself smooths by the origin and small coordinate points, disjoint from the other points for sufficiently small scales. Thus $B$ is smoothable. Applying the dual-number construction of [Halves](Halves.md) shows $A$ smoothable as well.

## A fully specified cubic of minimum border rank

Use the whole algebra as the variable space of $H(u)=\lambda(u^3)$ with $\lambda$ the fixed top functional. Its symmetric border rank equals $\dim A$ on every input by smoothability and the nondegenerate unit slice. This cubic varies affine-linearly: its polarization is the multiplication table paired with the fixed perfect pairing. Its Hessian at $u$ has the rank of multiplication by $u$.

Write $\mathfrak m$ for the radical. Rank at most two is exactly the linear space $\mathfrak m^2$ as a set. A nonzero class $u_1$ in the first graded piece contributes one leading image from the unit, the rank of multiplication by $u_1$ from degree one to two, and one socle dimension from degree two. These contributions exhaust the image by grading, even for inhomogeneous lifts. The middle rank is positive by conciseness. Units give full rank. On a linear complement of $\mathfrak m^2$ in $\mathfrak m$, the rank-at-most-three minors away from zero reduce to the middle rank-one minors by pivoting on the unit column and the top row with a degree-two column. This is scheme-theoretic in each such chart. Hence the same projective scheme is detected by Hessian rank three modulo the rank-at-most-two space.

The radical is intrinsic here: it is precisely the singular-Hessian locus, since multiplication is invertible exactly for units. No basis identifying the initial summands is needed to formulate the test. The hardness concerns this low-rank locus, while the symmetric border rank of $H$ is constant throughout each format.