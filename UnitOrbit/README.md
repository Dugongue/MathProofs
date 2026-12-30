# Unit spheres whose centres move on one fixed circle

Fix the standard unit circle in a coordinate plane of affine space. For every projective family $W\to\mathbf P^1_{\mathbb Q}$ there is a fixed homogeneous cubic $P$ such that the smooth affine hypersurface $P=1$ stays **outside the interior of every unit ball centred on this circle**. At the centre
$$
 c(p)=\left(\frac{a^2-b^2}{a^2+b^2},\frac{2ab}{a^2+b^2}\right),\qquad p=[a:b],
$$
its points of contact with the unit sphere correspond bijectively to $W_p$ over every ordered field, by rational maps on charts. Thus the only variable coefficients in the pair of equations are **two linear coefficients** of the sphere.

For rational $p$ the projective intersections are geometrically integral terminal Fano complete intersections of type $(2,3)$ with smooth affine points at every finite completion. One can prescribe an arbitrary lower bound $l\ge2$ on the codimension and minimal log discrepancy of the singular locus, also on the affine cones. The projective intersection contains a closed copy of the entire fibre, including its scheme structure.

## 1. A cubic with a circular family of support conditions

Take the graph embedding of [the rotation construction, §1](../Rotation/README.md) with homogeneous coordinates $h=(a u,b u)$. Apply [the reflection inequality](../SphereTerminal/README.md) to the fixed quadrics defining the **total** graph, without imposing the fibre equations. This gives a fixed cubic $P^0(v)$ with $v=(y,j)$ consisting of a square matrix and auxiliary variables, satisfying
$$
 P^0(v)\le\|v\|^3 .
$$
For $v\ne0$ equality holds precisely when $j=0$ and $y$ is a positive multiple of $hh^{\mathsf T}$ for a graph point $[h]$.

For the two row blocks of $y$ put
$$
 J(y)=(\|y_1\|^2-\|y_2\|^2,\ 2\langle y_1,y_2\rangle).
$$
Cauchy–Schwarz gives $\|J(y)\|\le\|y\|^2$. On the nonzero equality locus just described one has $J(y)=\|y\|^2 c(p)$ where $p$ is the graph parameter.

Add a plane with coordinates $w$ and extra variables $z$. Set
$$
 s_0=7/25,\quad r_0=24/25,\quad
 \lambda=\frac{3s_0 r_0}{r_0^2-2s_0(1+s_0)}>0,\qquad
 M=r_0^3+\lambda(1+s_0)r_0^2 .
$$
Take
$$
 M P=P^0(v)+\lambda\langle w,J(y)\rangle+G(v,w,z).
$$
As in [the sphere construction, §3](../SphereTerminal/README.md), $G$ has at least two factors in $z$ in each monomial. Choose its coefficient absolute sum below $\lambda/4$. In each closed ball
$$
 \|v\|^2+\|z\|^2+\|w-c(p)\|^2\le1
$$
we have $\|w\|\le2$, so $|G|\le(\lambda/2)\|z\|^2$.

Put $s=\|w-c(p)\|$ and $r=\sqrt{1-s^2}$, passing to a real closure when necessary. Then
$$
 M P\le\|v\|^3+\lambda(1+s)\|v\|^2+\tfrac{\lambda}{2}\|z\|^2
 \le r^3+\lambda(1+s)r^2 .
$$


The right side has a unique maximum $M$ at $s_0$. Its derivative divided by $r^2$ for $0\le s<1$ is
$$
 \lambda-3s/r-2\lambda s/(1-s),
$$
strictly decreasing with zero at $s_0$. This real algebraic inequality transfers to every real closed field. Equality throughout requires $s=s_0$, $z=0$, $\|v\|=r_0$ and $\|w\|=1+s_0$, so $w=(1+s_0)c(p)$. Equality for the reflection and the inner product now gives exactly
$$
 y=r_0\,hh^{\mathsf T}/(h^{\mathsf T}h),\qquad
 [h]\in W_p,\qquad j=0.
$$
Indeed the parameter of the graph point must have the same circle image as $p$, and $c$ is injective with inverse $[1+c_1:c_2]$ away from $(-1,0)$, where the inverse is $[0:1]$. Conversely all these points give equality. They lie on the sphere. Taking the image line of $y$ proves the ordered-field assertion without extending the field.

## 2. Projective and local properties

Write $t$ for the homogenizing coordinate. The projective equations are
$$
 Q_p=\|v\|^2+\|z\|^2+\|w\|^2-2t\langle c(p),w\rangle=0,\qquad
 P=t^3 .
$$
The quadric is nondegenerate by translation. There are no ordered points at infinity. The closed immersion of the fibre is given by
$$
 y=r_0 hh^{\mathsf T},\quad t=h^{\mathsf T}h,\quad
 w=(1+s_0)c(p)t,\quad z=j=0.
$$


These are Veronese coordinates followed by a linear embedding. The equations hold even scheme-theoretically. The reflection fixes $(y,0)$ since the graph quadrics vanish, and the cubic trace is $r_0^3t^3$. The row relations give $J(y)=r_0^2t^2 c(p)$, proving the other required identity without division by $t$.

Euler's identity proves smoothness of the affine level. For the intersection replace the homogenized cubic by $P-t^3-tQ_p$. Its auxiliary Hessian block is the block of $G/M$ minus $2tI$, independently of $p$. Thus one may choose $G$ as in [the sphere proof, §§3–4](../SphereTerminal/README.md) with the original variables there now $(v,w)$, meeting the smallness condition of §1. Exactly the same incidence bound and the five-square isotropic subspace give the stated terminality, discrepancy and finite-place results. At the local points at infinity used there $w=0$, so the new term linear in $t$ in $Q_p$ contributes zero to the differential. Every real contact is singular on the intersection since the level is maximal on the ball.

## 3. The nearest-point problem

Under the integer-definition hypothesis of [the exact image theorem](../FixedPlaneImages/README.md), take any computably enumerable subset of the rational unit circle. Apply that theorem to its inverse image under $c$ and use the resulting family. For **each** real centre on the circle there is real contact. Therefore the real distance to the fixed affine cubic is identically one along the entire circle. The rational centres admitting a rational nearest point are exactly the prescribed set. Each rational centre also gives a projective intersection of index one with nonempty étale Brauer–Manin set after every number-field extension, by the closed immersion and [descent functoriality](../Rotation/README.md).


We can further require that **the fixed smooth affine cubic is rational**, and that its rational points are dense in its real points. Thus one is testing attainment of an infimum over rational points whose value is known exactly.

To see this, single out one auxiliary coordinate $u$ outside the first five and require $G$ to be at most linear in $u$. Use the Hessian block on the remaining auxiliary coordinates outside the first five. At any vector with $(v,w,z)\ne0$ this block still varies freely. A nonzero coordinate outside the block multiplies an arbitrary quadratic in the block, or one uses cubics on the block when only block coordinates are nonzero. At the pure $t$ direction the block is invertible as before. The same codimension argument therefore works, enlarging the block as necessary. The derivative condition on the first five directions uses only the remaining block. Require additionally that the coefficient $B$ of $u$ in $P$ be a nonzero quadratic, an open condition compatible with these choices.

On $B\ne0$ the level equation solves uniquely for $u$. This open is dense since $B$ cannot share a factor with the constant term in $u$ of $P-1$. Indeed all nonconstant irreducible factors of $B$ are homogeneous of positive degree and the latter polynomial has constant term $-1$. Thus $P-1$ is geometrically irreducible by primitivity and linearity. Every nonempty real open subset of the smooth level is Zariski dense by the implicit function theorem, hence meets the rational chart. Approximating its free coordinates by rationals proves density. This argument works over each completion and simultaneously over finitely many by weak approximation in affine space.


## 4. Uniform height for approximate minimizers

In fact we can arrange the following quantitative contrast. Write $H(x)$ for the ordinary projective height of $[1:x]$. For every real centre $c$ on the circle and every integer $L\ge1$ there is a rational point $x$ of $P=1$ with
$$
 H(x)\ll L^7,\qquad 1\le\|x-c\|^2\le1+O(L^{-2}),
$$
where the centre has zero coordinates off the plane. Both constants depend only on the construction. For a nonrecursive prescribed set there is **no computable bound** in the rational centre height on the height of an exact rational minimizer when one exists.

For the first assertion let $z_1$ be the first of the five isotropic-block coordinates of the sphere construction. In addition to linearity in $u$, prescribe
$$
 G(v,w,z_1 e_1+u e_u)=\delta u z_1^2
$$
for a small nonzero rational $\delta$. This is compatible with all open requirements. The freely varying Hessian block excludes the first five and $u$, so none of its variations is lost. For the derivative condition use $\delta u z_1^2$ together with four terms $z_i^2 z_{j_i}$ for $2\le i\le5$ with distinct complementary indices $j_i$ outside those six coordinates and small nonzero coefficients. Thus for each sufficiently small fixed $\delta$ the required opens meet the small real coefficient neighbourhood.


Take any real minimizer and round its $(v,w)$ coordinates to multiples of $L^{-3}$. All minimizers lie in a fixed compact ball, so the value of $M P$ at the rounded point with auxiliary coordinates zero differs from $M$ by $O(L^{-3})$. Set $z_1=1/L$, all other auxiliary coordinates except $u$ zero and solve for $u$ by multiplying this signed deficit by $L^2/\delta$. Then $u=O(L^{-1})$. These two auxiliary coordinates contribute $O(L^{-2})$ to squared distance and rounding contributes $O(L^{-3})$. As the original polynomial has degree three, the resulting $u$ has denominator dividing a fixed integer times $L^7$, a common denominator also for all the other coordinates. Boundedness gives the asserted height.

Finally a computable bound for exact attainment would reduce membership at a rational centre to checking finitely many bounded-height points. This contradicts the choice of the prescribed set.
