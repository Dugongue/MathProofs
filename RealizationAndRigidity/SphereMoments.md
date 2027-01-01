# Exactly which truncated moment bodies of round spheres have semidefinite lifts?

For the unit sphere $S^d\subset\mathbb R^{d+1}$ let $M_{d,k}$ be the convex hull of the vectors of all monomials of total degree at most $k$ evaluated at a point of $S^d$. Thus $M_{d,k}$ is the body of moments through order $k$ of probability measures on the sphere.

**Theorem.** For nonnegative integers $d,k$, a finite semidefinite lift exists exactly when

$$
d\le1,\qquad\text{or}\qquad k\le2,\qquad\text{or}\qquad (d,k)=(2,3).
$$

The key boundary case is the third moment body of $S^3$. A degeneration of the stereographic metric produces a quartic of Choi–Lam type. Although only cubics are available on the sphere, there is room for this quartic in a local chart. We give the obstruction directly using the rescaling method of [Fawzi, *The set of separable states has no finite semidefinite representation except in dimension 3 by 2*, Sections 2–3](https://arxiv.org/abs/1905.02575).

## 1. A local consequence of a lift

Use stereographic coordinates $u\in\mathbb R^d$, $r^2=u\cdot u$, with

$$
\sigma(u)=\frac{(2u,1-r^2)}{1+r^2}.
$$

The polynomials $(1+r^2)^k f(\sigma(u))$ for $f$ of degree at most $k$ form the space $E_k$ spanned by products of at most $k$ factors from $1,u_1,\ldots,u_d,r^2$. Indeed after clearing one denominator affine functions on the sphere span the indicated factors. This space is invariant under translation and scalar dilation of $u$.

Suppose $M_{d,k}$ has a lift. We claim every globally nonnegative polynomial $P\in E_k$ of degree $2e$ is a sum of squares of ordinary polynomials of degree at most $e$.

Write the lift as $T(Z)$ on $Z\succeq0,\ \mathcal A Z=b$, compressing to a strictly feasible slice as in [Section 5 of the Grassmannian argument](CalibrationFaces.md). Choose $Z(u)$ above the moment vector at $\sigma(u)$ and a real matrix $B(u)$ with $Z(u)=B(u)B(u)^t$, semialgebraically. For example take the unique minimum Frobenius norm lift and its positive semidefinite square root. Existence follows from closedness and coercivity, and the graphs are semialgebraic by real quantifier elimination. There is a nonempty open ball on which $B$ is smooth by semialgebraic cell decomposition (equivalently one can use $C^{e+1}$ cells).

Every polynomial $f$ of degree at most $k$ nonnegative on the sphere is a linear functional of its moment coordinates. The minimum is attained and nonnegative. Strict-feasibility duality gives on that ball

$$
f(\sigma(u))=c+\operatorname{tr}(D B(u)B(u)^t),\qquad c\ge0,\quad D\succeq0.
$$

Conversely a nonnegative polynomial in $E_k$ comes from such an $f$, by density of the chart and positivity of its denominator. Thus these polynomials have representations on the ball as sums of squares in the fixed finite-dimensional space spanned by $(1+r^2)^{k/2}$ times $1$ and the entries of $B$.

Fix an interior point $a$. For $0<\tau<1$ use the representations for

$$
P_\tau(u)=\tau^{2e}P((u-a)/\tau).
$$

They are nonnegative members of $E_k$ with coefficients uniformly bounded. In a basis of the fixed function space on the ball, the positive semidefinite Gram matrices of these representations are uniformly bounded. Indeed choose finitely many evaluations whose basis value vectors span the coordinate space. The sum of the outer products of those vectors is positive definite, and its pairing with each Gram matrix is a bounded sum of evaluations of $P_\tau$. Factoring the matrices, we have a fixed number of squares $g_{j,\tau}^2$ whose functions have uniformly bounded basis coefficients.

At $u=a+\tau v$ divide each function by $\tau^e$. The sum of squares equals $P(v)$, so each function after scaling is uniformly bounded for $|v|\le1$. Taylor expansion at $a$ through order $e$ gives polynomials in $v$ with uniformly vanishing remainder there, since the basis has bounded derivatives through order $e+1$ near $a$. Thus the Taylor polynomials are uniformly bounded on the unit ball, hence coefficientwise bounded by finite dimensionality. Extracting a common subsequence gives a polynomial sum of squares for $P$ on the unit ball and therefore everywhere. This proves the claim.

## 2. Failure in dimension three at order three

The nonnegative quartic

$$
P_0(x,y,z)=(x^2+y^2)(x^2+z^2)+1-4xyz
$$

is not a sum of squares. Nonnegativity follows by applying arithmetic-geometric mean to $x^2y^2,x^2z^2,y^2z^2,1$ and keeping the extra $x^4$. For the second assertion homogenize by $t$. If it were a sum of squares of quadratics, write the list of quadratics as one vector polynomial. The coefficient vectors of $y^2,z^2$ vanish because the pure fourth powers are absent. Now the absence of $y^2t^2,z^2t^2$ forces the $yt,zt$ vectors to vanish. The $x^2,t^2,yz$ vectors all have norm one. The coefficient of $x^2t^2$ forces the squared norm of the $xt$ vector to be at most two, since the only other contribution is twice the inner product of the $x^2,t^2$ vectors. Therefore the absolute coefficient of $xyzt$ is at most $2\sqrt2$, coming only from $xt$ against $yz$. It is four, a contradiction.

For $\epsilon>0$ let

$$
P_\epsilon=(x^2+y^2+\epsilon^2 z^2)(x^2+z^2)+1-4xyz .
$$

These are nonnegative. In coordinates $u=(x,y,\epsilon z)$ they belong to $E_3$, as the quartic part is $r^2$ times a quadratic. A lift of $M_{3,3}$ would make each a sum of squares by Section 1 and invertible linear substitution. Passing to the limit gives the impossible representation for $P_0$. Here the cone of sums of squares of bounded degree is closed by the same finite evaluation bound on Gram matrices, using a monomial basis and taking a convergent subsequence.

## 3. The remaining cases

For $d=2$, the sphere identifies affinely with trace-one Hermitian rank-one projectors $P$ on $\mathbb C^2$ by

$$
(x,y,z)\mapsto \tfrac12\begin{pmatrix}1+z&x-iy\\x+iy&1-z\end{pmatrix}.
$$

Consequently $M_{2,k}$ is linearly equivalent on its span to the convex hull of $P^{\otimes k}$. Products of entries give all the moments by affine inversion and $\operatorname{tr}P=1$. [The two-dimensional complex case in the symmetric tensor proof](EightDimensions.md) gives a lift through order three and excludes one at order four. Larger $k$ map onto smaller orders by truncation. For $k\ge2$, a lower-dimensional sphere is imposed by setting the sum of the omitted second moments to zero, giving an exposed face. Thus the two failures $(3,3)$ and $(2,4)$ propagate to all the claimed negative cases.

For every sphere the order-two body consists of exactly the matrices

$$
\begin{pmatrix}1&m^t\\m&Q\end{pmatrix}\succeq0,\qquad\operatorname{tr}Q=1
$$

in the evident moment coordinates. This spectrahedron is compact. Any point of rank at least two admits a nonzero symmetric perturbation supported on its range and satisfying the two homogeneous constraints, by dimension. Both signs of small perturbations are feasible, so all extreme points have rank one and are sphere moments. This also gives all lower orders.

For $d=0$ there are only two points. For $d=1$ use Fourier moments $c_j$ through $k$, with $c_0=1$ and $c_{-j}=\overline{c_j}$. These are linearly equivalent to the real moment coordinates by expanding in $z,\bar z$ with $z\bar z=1$. The Hermitian Toeplitz condition $(c_{j-i})_{0\le i,j\le k}\succeq0$ is necessary and sufficient. For sufficiency realize this matrix as a Gram matrix of vectors $v_0,\ldots,v_k$ with the inner product linear in the second variable. The shift $v_i\mapsto v_{i+1}$ on the first $k$ vectors preserves all inner products, so it extends to a unitary. Its spectral measure at $v_0$ gives the required moments. Hermitian positivity can be expressed by real symmetric positivity using real and imaginary parts. In fact every positive case is a spectrahedron in the moment coordinates themselves. The two-sphere case at order three uses linear matrix inequalities on the linearly equivalent symmetric state space. The order-one ball is given by positive semidefiniteness of $\left(\begin{smallmatrix}1&m^t\\m&I\end{smallmatrix}\right)$, and points and segments need only linear constraints. This completes the classification.
