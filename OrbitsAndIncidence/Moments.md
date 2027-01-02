# A curvature obstruction to semidefinite lifts of quadratic moments

For a compact subset $X$ of a finite-dimensional real affine space let

$$
M_k(X)=\operatorname{conv}\{(1,p,p^{\otimes2},\ldots,p^{\otimes k}):p\in X\}.
$$

A finite semidefinite lift is an affine image of an affine slice of a real positive semidefinite cone of finite order. No equivariance is required. Call an affine copy of a unit sphere in its own affine hull an ellipsoid surface.

**Theorem 1.** Let $X$ be a connected orbit of a linear action of a compact Lie group. Suppose its real dimension is at least three. For every $k\ge2$ the following are equivalent.

1. $M_k(X)$ has a finite semidefinite lift.
2. $M_k(X)$ is a spectrahedron.
3. $k=2$ and $X$ is an ellipsoid surface.

This includes arbitrary real representations, with any number of irreducible constituents. It applies to orbits of tuples, including the matrix image of a connected compact group under a representation, by left multiplication. In particular the joint means and all pairwise second moments of two unit vectors in $\mathbb R^a,\mathbb R^b$ have no finite semidefinite lift if $a,b\ge2$ and $a+b\ge5$. The cross moments are essential.

**Theorem 2.** Let $X$ be a compact connected real analytic semialgebraic submanifold without boundary of dimension $d\ge3$ in its affine hull of dimension $m$.

* If $m\ge d+2$, then $M_2(X)$ has no finite semidefinite lift.
* For every $m$, $M_3(X)$ has no finite semidefinite lift.

The only case left by this test at order two is a hypersurface in the affine hull. We do not assert that all such hypersurfaces are quadrics. The negative statements also hold for the cone of polynomials of the corresponding degree bound nonnegative on $X$. Indeed it is the dual of the cone over the moment body. The latter is closed by compactness and the constant coordinate, and liftability of the dual passes back by duality and taking the constant-one slice, as detailed below.

Two independent normal curvatures, one definite, already suffice. We give a test in three tangent directions. A family of intersections of two quadrics loses an isolated real point while a whole arc survives. Values of quadratics on the arc still control their values at the lost point, which obstructs a sum of squares.

## 1. What a lift gives locally

We use the local sums of squares method of [Scheiderer](https://arxiv.org/abs/1612.07048) and [Fawzi](https://arxiv.org/abs/1905.02575). See also [Blekherman, Smith and Velasco](https://arxiv.org/abs/1308.0751) on sums of squares of linear forms and [Sanyal, Sottile and Sturmfels](https://arxiv.org/abs/0911.5436) on orbitopes.

Write $J$ for the moment map. Suppose $M_k(X)=T(S)$ for an affine map $T$ and $S=\{Z\succeq0:\mathcal B Z=b\}$. Compress to the range of a feasible matrix of maximum rank. The kernel of a midpoint of positive semidefinite matrices is the intersection of their kernels, so this loses nothing. The compressed problem has a strictly positive feasible matrix (for a point use a fixed scalar one).

For an affine functional $f$ nonnegative on $T(S)$ write $f(T(Z))=\alpha+\langle H,Z\rangle$ with trace pairing. Strict primal feasibility and finite infimum give dual attainment by semidefinite programming duality, for example [Boyd and Vandenberghe, Section 5.2](https://web.stanford.edu/~boyd/cvxbook/bv_cvxbook.pdf). Thus there is $y$ with

$$
D=H-\mathcal B^* y\succeq0,\qquad c=\alpha+\langle b,y\rangle\ge0,
\qquad f(T(Z))=c+\langle D,Z\rangle\quad (Z\in S).
$$

Such a certificate also suffices. These are linear matrix constraints on the coefficients and auxiliary variables, proving the duality assertion above for linear functionals as well. Free real variables can be differences of nonnegative variables.

For each $p$ choose the minimum Frobenius norm preimage of $J(p)$ in $S$. It exists by closedness and coercivity, and is unique by strict convexity of the squared norm. This selection and its positive semidefinite square root $B(p)$ are semialgebraic by real quantifier elimination. On a dense relatively open part of $X$ its entries are smooth through order three by semialgebraic stratification (see [Bochnak, Coste and Roy](https://doi.org/10.1007/978-3-662-03718-8)). On such a patch the constant one and these entries span a fixed space giving every nonnegative polynomial on $X$ of degree at most $k$ as a sum of squares, by $c+\|D^{1/2}B(p)\|_F^2$.

Center a smooth chart $p(u)$ at any point of this open part. Suppose $f_t$ are such nonnegative polynomials with bounded coefficients as $t\downarrow0$. If

$$
t^{-4} f_t(p(tv))\longrightarrow P(v)
$$

uniformly on the unit ball for a polynomial $P$, then $P$ is a sum of squares of polynomials of degree at most two. Indeed, in a basis column $\phi$ of the fixed space, write $f_t=\phi^T G_t\phi$ with $G_t\succeq0$. Finitely many evaluation vectors span the coordinate space. The sum of their outer products is positive definite and has bounded pairing with $G_t$. Thus $G_t^{1/2}$ stays bounded. Taylor expansion through degree two of the fixed functions $\phi(p(u))$ expresses $t^{-2}G_t^{1/2}\phi(p(tv))$ as a vector polynomial of degree at most two plus a uniform $O(t)$ error. Its norm is bounded on the ball by the limit assumption. Hence all polynomial coefficients are bounded by equivalence of norms. Pass to a subsequence and square to get the identity, first on the ball and then everywhere. The same finite evaluation argument with the monomial basis shows closedness of the cone of sums of squares of quadratics.

## 2. A quartic for every definite pencil

Let $q$ be a quadratic form in dimension $d\ge3$ which is not a multiple of $|v|^2$. We claim that after replacing $q$ by a linear combination of it and $|v|^2$ there are an affine function $L$, a polynomial $Q$ of degree at most two and $\epsilon>0$ for which

$$
P(v)=(|v|^2-1)^2+(q(v)+L(v))^2+\epsilon Q(v)
\tag{1}
$$

is strictly positive everywhere and is not a sum of squares.

Choose three orthonormal eigendirections including two distinct eigenvalues. In case of a repeated eigenvalue on this three-space, change sign if needed to put the repeated value on top. Subtract the middle eigenvalue times the identity and rescale. In coordinates $(x,y,z)$ on this three-space the form becomes $\beta y^2-z^2$ for some $\beta\ge0$. We first work just on this space. Put $A=x^2+y^2+z^2-1$ and $Q_0=1/2-z$.

### Three distinct eigenvalues

For $\beta>0$ put $B=\beta y^2-z^2+z+\delta$ with $\delta>0$. On $A=B=0$ one has

$$
 y^2=Y_\delta(z)=(z^2-z-\delta)/\beta,\qquad
 x^2=X_\delta(z)=1-z^2-Y_\delta(z).
$$

Every real point has $z<0$, so $Q_0>0$. There is a fixed interval just to the left of zero, with closure strictly inside $(-1,0)$, on which both squares are positive for all sufficiently small $\delta$. This follows by first setting $\delta=0$ and choosing a small negative $z$.

For all sufficiently small $\delta>0$ the restriction of $Q_0$ to this intersection cannot be a sum of squares of quadratics. Otherwise take a sequence $\delta\downarrow0$ with such representations. We can always take ten summands by factoring a Gram matrix in the ten monomials of degree at most two. Reduce each quadratic using the two equations to $a(z)+xb(z)+yc(z)+e xy$ of coefficient degrees at most $2,1,1,0$. Average the squares over all four signs on the fixed interval. This gives a polynomial identity, valid for every real $z$,

$$
 1/2-z=\sum (a^2+X_\delta b^2+Y_\delta c^2+X_\delta Y_\delta e^2).
$$

At three fixed distinct interior nodes every coefficient polynomial has bounded values because the weights are uniformly positive there. Interpolation bounds their coefficients. Set $z=1$. Both weights tend to zero and the sum of the $a^2$ is nonnegative, contradicting the left side $-1/2$.

### Repeated eigenvalue

If $\beta=0$, fix $h=1/8$ and put

$$
 B=-z^2+z+hx+\delta,\qquad
 \delta_*=\max_{1/2\le z\le1}\{h\sqrt{1-z^2}-z+z^2\}.
$$

This maximum is positive by approaching $1$ from below, and is strictly less than $h$. The expression is negative at $1/2$ and zero at $1$, so take a maximizing $z_*\in(1/2,1)$. For $\delta>\delta_*$ the intersection $A=B=0$ avoids $z\ge1/2$. Thus $Q_0$ is positive on it. Write

$$
 x=X(z)=(z^2-z-\delta)/h,\qquad
 y^2=Y(z)=1-z^2-X(z)^2 .
$$

For $\delta$ near $\delta_*$ the weight $Y$ stays uniformly positive on a fixed small interval around $0$ since $\delta_*<h$. If there are representations as before for a sequence $\delta\downarrow\delta_*$, substitution reduces each summand before squaring to $a(z)+yb(z)$ of coefficient degrees at most four and two. Averaging over the signs gives the polynomial identity $1/2-z=\sum(a^2+Y b^2)$. Five fixed nodes again bound the coefficients. At $z_*$ the weight tends to zero, which is impossible since $1/2-z_*<0$. The transverse linear term $hx$ was needed to retain an interval of real parameters in this case.

### Strict positivity and extra directions

Fix an admissible $\delta$ in either case. Take $L$ to be the affine part of $B$ and extend it by ignoring the remaining coordinates $w$. On the compact zero set of $|v|^2-1$ and $q+L$ choose $Q=Q_0+C|w|^2$ strictly positive. This works for large $C$ because $Q_0$ is positive wherever $w=0$ on that set. Now take $\epsilon>0$ small. The first square in (1) dominates all possible negative terms at infinity uniformly for $\epsilon\le1$. On a fixed large ball use positivity of $Q$ near the common zeros and compactness off that neighborhood. This proves strict positivity. A sum of squares representation of (1) could use only quadratics by inspection of highest degrees. Setting $w=0$ and restricting to $A=B=0$ would then represent $Q_0$ by squares of quadratics after division by $\epsilon$. This proves the claim.

## 3. Geometry of a supporting height

There is a nonempty open part of $X$ where each point admits an affine function $H$ with unique minimum zero there and positive definite Hessian along $X$. Indeed, take a point $p$ farthest from a fixed center $c$ and use $H(x)=\langle p-c,p-x\rangle$. Then $2H(x)\ge |p-x|^2$. At nearby points use the orthogonal projection of $p-c$ to their normal spaces as the new supporting vector. Positive definiteness persists uniformly on a small convex coordinate ball, giving a unique local minimum there, and strict separation off that ball persists by compactness.

If $m\ge d+2$, some open subset here has at least two independent normal Hessians. Otherwise on a small chart $p(u)$ the normal components of the second derivatives have the form $b_{ij}\nu$ for a smooth unit normal $\nu$ and a nonsingular symmetric matrix $b$. Indeed the span is a line, locally generated by the normal component of $p_{11}$ since there is a definite normal Hessian. Pairing with the supporting vector gives a nonzero scalar multiple of $b$.

Let $E$ be the varying space spanned by the first derivatives and $\nu$. Differentiate $p_{ij}$ in direction $k$, project perpendicular to $E$, and commute the derivatives in $i,k$. Derivatives of tangent terms lie in $E$ by definition. With $w_k$ the projection of $\partial_k\nu$ to $E^\perp$ this gives

$$
 b_{ij} w_k=b_{kj} w_i.
$$

Contract in $i,j$ with the inverse of $b$ to get $(d-1)w_k=0$. Thus the derivatives of the whole frame stay in $E$. Along each coordinate segment the frame solves a linear system within its initial span, so $E$ is constant on a small box. The box lies in a fixed affine space of dimension $d+1$. By the real analytic identity theorem the affine equations hold everywhere on the connected $X$, a contradiction.

## 4. From curvature to a global test

Assume a lift at order two with $m\ge d+2$. Choose a point in the last open set that is also regular for Section 1. Use affine linear tangent coordinates $u$ centered there, obtained by projecting to the tangent space and making a linear change. These give a chart by the inverse function theorem. Normalize $H$ and choose a second affine function $K$, also zero and stationary there, so that

$$
 H(p(u))=|u|^2+O(|u|^3),\qquad K(p(u))=q(u)+O(|u|^3)
$$

with $q$ as in (1). Take the corresponding $L,Q,\epsilon$ and set

$$
 f_t=(H-t^2)^2+(K+t^2 L(u/t))^2+\epsilon t^4Q(u/t).
$$

This is an ambient quadratic with bounded coefficients. There is a constant $C$ with $|u|^2\le CH$ globally by the local expansion, compactness and the unique minimum. If $f_t\le0$, then

$$
 (H-t^2)^2\le C'(t^4+t^2 H),
$$

so $H=O(t^2)$. Along any putative counterexample sequence $t\downarrow0$ we are therefore in the chart, with $u/t$ bounded. On each bounded set of $v$, $t^{-4}f_t(p(tv))$ tends uniformly to the strictly positive polynomial (1). This rules out that sequence. Section 1 now makes (1) a sum of squares, a contradiction.

For order three only the supporting height is needed. Use the quartic test from the [Jordan orbit argument](../ExtremalStructures/JordanOrbits.md), now in an arbitrary definite chart. For fixed $\eta>0$ normalize the quadratic part of $H$ to

$$
 D(v)=x^2+y^2+\eta^2 z^2+|w|^2,\qquad v=(x,y,z,w).
$$

Here $x,y,z,w$ also denote the corresponding affine coordinate functions. For $\lambda>0$ take the ambient cubic

$$
 f_t=H(x^2+z^2)+\lambda H^2+t^4-4txyz,
$$

where the first term is a product. Nonpositivity implies $\lambda H^2\le C t H^{3/2}$ since $|u|^2\le CH$. Again $H=O(t^2)$. The scaled limit is

$$
 D(v)(x^2+z^2)+\lambda D(v)^2+1-4xyz.
$$

It is strictly positive by arithmetic-geometric mean on $x^2y^2,x^2z^2,y^2z^2,1$ and the strictly positive regularization away from zero. Hence the same localization proves global positivity for small $t$ at fixed $\eta,\lambda$. A lift would give sums of squares. Restrict to $w=0$ and let both positive parameters tend to zero. Closedness forces

$$
 (x^2+y^2)(x^2+z^2)+1-4xyz
$$

to be a sum of squares. Homogenize with $s$ and regard the summands as a vector of quadratic forms. Missing $y^4,z^4$ force zero coefficient vectors for $y^2,z^2$. Missing $y^2s^2,z^2s^2$ then exclude $ys,zs$. The vectors for $x^2,s^2,yz$ have norm one. The zero coefficient of $x^2s^2$ bounds the squared norm for $xs$ by two. The coefficient of $xyzs$ must therefore have magnitude at most $2\sqrt2$, a contradiction. This finishes Theorem 2.

## 5. Compact linear orbits

Average an inner product over the group and translate the origin to the barycenter of the orbit. The orbit lies on a sphere in its affine hull. It is an embedded analytic submanifold by the compact Lie group orbit theorem (the exponential chart on a complement to the stabilizer algebra gives the local parametrization). It is also real algebraic as a set. Indeed, for each outside point its compact orbit is disjoint from $X$. Approximate a continuous function separating the two orbits by a polynomial on their union and average over the group. This produces an invariant polynomial taking distinct constants on the two orbits. Subtract its value on $X$ and use the Hilbert basis theorem for the resulting family of polynomials.

If the sphere and orbit have equal dimensions, the orbit is open in the sphere by the inverse function theorem and closed by compactness, so fills it. Otherwise the codimension in the affine hull is at least two and Theorem 2 applies. All orders above three project onto order three.

For the unit sphere the exact order-two description in mean and second moment coordinates is

$$
 \begin{pmatrix}1&m^T\\m&Q\end{pmatrix}\succeq0,\qquad \operatorname{tr}Q=1 .
$$

The slice is compact. A matrix of rank at least two admits a nonzero symmetric perturbation supported on its range annihilating the two constraint forms, by dimension. Both sufficiently small signs are feasible, so all extreme points have rank one and come from the sphere. An invertible affine coordinate change induces an invertible affine change on moments through any prescribed order by substitution. This proves Theorem 1.

The product example follows by using the two orthogonal groups independently. Components of dimension one cause no problem provided the total dimension is at least three. Without cross moments the body would simply be a product of two spectrahedra.
