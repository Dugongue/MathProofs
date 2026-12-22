# Sharp exponential degree from fourth-order observations of determinants

Let $Z$ be the complex variety of limits of homogeneous determinants of order $k$ on $2k^2$ variables. For a fixed choice of point $e$ retain arbitrary linear combinations of Taylor coefficients through order four, constants included. Take the Zariski closure of this linear image. We call the result an observed variety. This convention permits arbitrary changes of variables in the representing matrix. It differs from the determinant orbit closure on exactly $k^2$ variables.

**Theorem.** The worst degree required for set-theoretic equations of an observed variety is $2^{\Theta(k^4)}$. In the lower bound a single uniform rational observation map works for each size, with polynomially many scalar outputs and polynomial bit cost. It has an explicit injective affine slice on which

* pointwise recognition on a specified integer family is NP-complete and multiplicity of the reduced slice is #P-complete,
* every positive point lifts to an actual determinant,
* at **every** negative point in the slice, every separating polynomial has degree at least $2^{k^2\lfloor k/2\rfloor^2}$.

In particular even border formulas and affine-edge branching programs need this many leaves or edges. Division-free binary circuits need at least $k^2\lfloor k/2\rfloor^2$ multiplications even with reuse, cancellation, limits and free affine operations. These bounds use degree. The last is polynomial in the matrix order.

## Upper bound

Assume $k\ge4$. On a dense set of representations the matrix at $e$ is invertible (the case $e=0$ is immediate from homogeneity, using the quartic parametrization when $k=4$). Normalize by left multiplication by its inverse. The Taylor coefficients are now those of
$$
 c\det(I+\sum_i h_i M_i)
$$
with $c$ the original value and $\sum e_i M_i=I$. Conversely any such data with nonzero $c$ occur, by scaling one row back. The map from these affine parameters has degree at most five in at most $2k^4+1$ parameters. Its image closure has degree at most $5^{2k^4+1}$ by affine Bézout.

Indeed cut the image by general linear equations to its degree many points in the actual image and intersect the preimages by general complementary slices to isolate at least one point over each. A variety of degree $\delta$ is cut out set-theoretically in degrees at most $\delta$ here. For an exterior point of an irreducible variety of dimension $d$, a general projective projection to dimension $d+1$ maps its projective closure to a hypersurface of degree at most $\delta$ avoiding the projected point. The fiber through the point misses the closure by dimension, and the center misses it, making the projection finite on the closure. Pull back the equation.

## A chart for the hidden matrices

Name the first $k^2$ coordinates $X$ (a matrix), the other $k^2$ coordinates $y_p$, and use $e=(I,0)$. Observe all anchor Taylor data through order three on $y=0$ and prescribe those of $\det X$.

For any sequence of representing forms $P$ approaching these pins, the restrictions $P(X,0)$ converge coefficientwise to $\det X$. Indeed write the anchor matrix map as $A(X)$ and normalize at $I$. For large indices the value is nonzero and the negative logarithmic Hessian at $I$ is nonsingular, so $A$ is injective and hence bijective. The regular trace-log recovery identity in [Determinant sections, Section 1](../ObservationGeometry/Determinant.md) now gives convergence in all orders. Explicitly the first three log derivatives give trace, trace pairing and symmetrized matrix multiplication transported by $A(I)^{-1}A$. Traces of successive powers recover all terms of the determinant by exponentiating the trace-log series through order $k$.

Consequently the full forms have the shape
$$
 P(X,y)=F(X+\sum_p y_p D_p),\qquad F\longrightarrow\det.
$$
Here $D_p$ is the preimage of the matrix coefficient of $y_p$ under $A$. There is no assumption of boundedness on these matrices.

## Parallel squares

There are fixed linear observations, homogeneous of degree one or two in a chosen $D_p$ when evaluated on this chart, which for $F=\det$ read respectively any matrix entry or any two-row two-column minor of $D_p$. In the first case take the coefficient of $u$ in $\det(I+uD_p)$ and that of $uv$ in $\det(I+uD_p+vE)$ for matrix units $E$. These are $\mathrm{tr}(D_p)$ and $\mathrm{tr}(D_p)\mathrm{tr}(E)-\mathrm{tr}(D_p E)$.

For the second case take the coefficient of $u^2 v s$ in
$$
 \det(B)\, F(B^{-1}+uD_p),\qquad B=I+vR+sS.
$$
This is a fixed linear combination of jets through order four, expanding the inverse only modulo $(v^2,s^2)$. At $F=\det$ the expression before extraction is $\det(I+u B D_p)$. For $R=E_{ia},S=E_{jb}$ with $i<j,a<b$, the requested coefficient is exactly the minor with rows $a,b$ and columns $i,j$, by expanding the sum of principal two-minors. All these observation functionals have polynomial bit cost. On nearby forms their coefficients as linear and quadratic functions of $D_p$ converge to the claimed ones.

Write $l=\lfloor k/2\rfloor$. Use the entry observations to prescribe zero outside the first two diagonal $l$-blocks of each $D_p$, and equality of corresponding entries in the two blocks. On the limiting chart the two blocks then equal one matrix $W_p$. For each $i,j\le l$ record the minor on rows $i,l+i$ and columns $j,l+j$. Prescribe the value $a_{pij}$. Finally record the sum of all first-block entries over all $p$ with value $b$. Thus we have an affine slice with
$$
 M=k^2 l^2
$$
square observations and a single sum.

If a sequence of observations tends to these values, the $D_p$ stay bounded. Otherwise pass to a subsequence and divide all of them by their largest absolute entry tending to infinity. A nonzero limit exists after further passage. The homogeneous linear pins give two equal blocks and zeros elsewhere. The normalized quadratic pins force the square of every block entry to vanish, a contradiction. Now take ordinary limits along a subsequence. This proves necessity even for the closed image since the actual parametrized image is constructible and Euclidean dense in its complex closure.

Conversely any choice of square roots summing to $b$ gives an actual representation with $F=\det$ by filling the blocks. Thus the reduced slice has equation
$$
 \prod_{\epsilon\in\{\pm1\}^M}
 (b-\sum_{j=1}^M\epsilon_j\sqrt{a_j})=0,
$$
flattening the indices. This is irreducible of degree $2^M$ by the independent sign argument in [Projection](Projection.md). Every separator restricts to a nonzero multiple. Take $a_j=w_j^2$ for positive integers $w_j$ and $b=2B-\sum w_j$. Then local multiplicity counts subsets summing to $B$ by the simple local factors, as in [Counting](Tangent.md). Padding by weights larger than $B$ gives the required sizes. These complexity statements concern the indicated integer slice.

## Quadratic observations in parallel

In fact one may add any list of affine quadratic outputs in the roots at a constant-factor reduction of capacity. For distinct positions $(p,i,j),(q,h,f)$ use the preceding minor on rows $i,l+h$ and columns $j,l+f$. For $p=q$ this gives the desired product. For distinct matrices polarizing the minor would give a symmetric sum, so instead reserve two independent sets of matrices. Use $\lfloor k^2/2\rfloor$ pairs and put the first block only in the first matrix of each pair and the second block only in the second, equating their entries by pins. The minor of the sum of the first matrix of pair $p$ and the second of pair $q$ gives exactly the ordered product, including the square when $p=q$. Such readings use the same jets by taking directional derivatives. The same normalized argument applies with all square observations retained and unused matrices pinned to zero. This version has $\lfloor k^2/2\rfloor l^2$ independent roots.
