# Rational contact along the powers of one rotation

Assume a [Diophantine definition of the integers in the rationals](https://arxiv.org/abs/2611.16130). For any computably enumerable set $S\subseteq\mathbb N$ and any $l\ge2$ there exist over $\mathbb Q$

* one smooth affine hypersurface $P(x)=1$ with $P$ homogeneous cubic,
* one ellipsoid $q(x)=1$ with squared semiaxes $1$ and $1/4$, and
* one orthogonal transformation $A$ consisting of identical plane rotations and an identity block

such that for every $m\ge0$
$$
 \exists x\in\mathbb Q^N\quad P(x)=q(A^m x)=1
 \quad\Longleftrightarrow\quad m\in S.
$$
The rotation uses the pair $(3/5,4/5)$ independently of $S$. In particular, for a suitable fixed pair of hypersurfaces and a fixed rotation the problem with **only the iterate as input** is computably enumerable complete.

The projective closures of these intersections are geometrically integral terminal Fano complete intersections of type $(2,3)$. The singular locus on each and on its affine cone has codimension and minimal log discrepancy at least $l$. Every iterate has real contact and smooth affine points over all finite completions. The projective intersections have index one and nonempty étale Brauer–Manin sets, even after any number-field extension. Nevertheless **no smooth proper birational model has a real point**. At every real contact the analytic equation inside the ellipsoid is a positive definite sum of squares in transverse coordinates, with the remaining coordinates free.

The exact image theorem used below is the only arithmetic input requiring the hypothesis. We give the geometric construction first.

## 1. The rotating subspace

Let $W\to\mathbf P^1$ be any projective family over the rationals. We may present $W$ by fixed quadrics in coordinates
$$
 h=(h_1,h_2)=(a u,b u)
$$
so that the fibre over $p=[a:b]$ is cut out scheme-theoretically by the additional linear equations $b h_1-a h_2=0$. Indeed first embed in a product of projective spaces, then use Segre and a sufficiently high Veronese. The latter gives a quadratic presentation by the argument of [the sphere theorem, §6](../SphereTerminal/README.md). If the Veronese coordinates are $u$, take the graph of the original map in the product with $\mathbf P^1$ and use Segre coordinates as displayed. To see the quadratic claim, each original coordinate ratio is available on charts by ratios of Veronese monomials differing by one factor. More explicitly, for original Segre coordinates $x_{ij}$ with row index $i=1,2$, impose
$$
 b u_{1j,\alpha}=a u_{2j,\alpha}
$$
for every monomial $x^\alpha$ of degree one less than the Veronese degree, where the subscript denotes the monomial $x_{ij}x^\alpha$. These equations become linear in $h$. Include their products with every coordinate, the Segre minors, and all products of two row factors times each quadratic equation on $u$, expressed as quadrics in $h$. On each row chart these recover exactly the graph.

Let $d$ be the total number of coordinates of $h$ and write $y$ for a $d$ by $d$ matrix. Denote its symmetric part by $Y$ and write the quadrics as $H(hh^{\mathsf T})$, for a fixed linear map $H$ on symmetric matrices.


Split the rows of $y$ into equal blocks $y_1,y_2$. Write $x=(y,z)$ with extra coordinates $z$ as in the sphere theorem. Set
$$
 q_p(x)=\|y\|^2+3\,\frac{\|b y_1-a y_2\|^2}{a^2+b^2}+\|z\|^2 .
$$
Here all squared norms are sums of squares. Start at $q=q_{[1:0]}$. For $a_m+i b_m=((3+4i)/5)^m$ take $p_m=[a_m:b_m]$. Then $q_{p_m}(x)=q(A^m x)$ using the rotation with first row $(3/5,4/5)$ and second row $(-4/5,3/5)$ on each row pair in each column. These parameters are distinct, since a coincidence would give a root of unity with nonintegral rational trace $6/5$.

## 2. A fixed cubic with prescribed equality locus

Use the cubic
$$
 P(x)=\operatorname{tr}(Y^3)-\epsilon\operatorname{tr}(Y)\|H(Y)\|^2+G(y,z),
$$
where $G$ satisfies [the sphere theorem, §§2–3](../SphereTerminal/README.md). In particular it has at least two auxiliary factors in each monomial and coefficient absolute sum less than $1/2$. Choose a sufficiently small rational $\epsilon>0$.

On $q_p=1$ one has
$$
 \operatorname{tr}(Y^3)+G\le \|Y\|^3+\tfrac12\|z\|^2
 \le 1-\|y-Y\|^2-3\frac{\|b y_1-a y_2\|^2}{a^2+b^2}-\tfrac12\|z\|^2 .
$$


On the compact real unit ball in $(y,z)$ with $\operatorname{tr}Y\le0$ the left side is strictly below one. Indeed equality in the trace bound at unit norm requires a trace-one projector. Thus small $\epsilon$ keeps $P<1$ there. At positive trace the new term is nonpositive. The inequalities and equality tests transfer to all ordered fields by real closure.

Consequently the maximum possible level one on the ellipsoid is reached exactly at
$$
 z=0,\qquad y=hh^{\mathsf T}/(h^{\mathsf T}h),\qquad [h]\in W_p.
$$
The inverse reads any nonzero column. The projective intersection $X_p$ with homogenizing variable $t$ has no ordered points at infinity. There is also a **closed immersion** over the field of each rational parameter
$$
 W_p\longrightarrow X_p,\qquad [h]\longmapsto[hh^{\mathsf T}:0:h^{\mathsf T}h].
$$
The equations follow by polynomial identities, including at isotropic $h$. This is the second Veronese with redundant coordinates.

Euler's identity gives geometric smoothness of $P=1$. For the projective system use $P-tq_p$ and $q_p-t^2$. The auxiliary Hessian block, derivative conditions at infinity and rank bounds of [the sphere theorem, §§3–4](../SphereTerminal/README.md) are unchanged. Indeed $q_p$ is nondegenerate for every rational $p$, with constant auxiliary block, and the penalty has no auxiliary variable. This proves all geometric bounds and gives smooth affine points at every finite place.


## 3. The transverse equation

Suppose $W_p$ is smooth at a real point. Use its unit projector $Y_0=ee^{\mathsf T}$ with $e$ real of length one. A tangent vector to the ellipsoid has components $(D+K,Z)$ with $D$ symmetric, $K$ skew and $e^{\mathsf T}De=0$. Indeed the row penalty vanishes to second order there. The Lagrange multiplier for $P$ against $q_p$ is $3/2$. The Hessian of $1-P$ on the ellipsoid in this direction is therefore
$$
 3q_p(D+K,Z)-6\|De\|^2
   +2\epsilon\|H(D)\|^2-d^2G[(D+K,Z),(D+K,Z)] .
$$
The final derivative has absolute value at most $\|Z\|^2$ by the coefficient bound. In an orthonormal basis starting at $e$, the difference $\|D\|^2-2\|De\|^2$ is exactly the squared norm of the complementary block. Thus the Hessian is positive semidefinite with kernel precisely
$$
 K=Z=0,\quad D=e w^{\mathsf T}+w e^{\mathsf T},\quad w\perp e,\quad
 H(D)=0,\quad bD_1-aD_2=0 .
$$
The last condition is equivalent to $b w_1-a w_2=0$ since $e$ already satisfies it. This kernel is exactly the tangent space to the embedded $W_p$ by the scheme-theoretic presentation of §1.


Take analytic coordinates along this smooth submanifold and normal coordinates $r$ vanishing on it. Both $1-P$ and its differential vanish along it, so Taylor expansion gives $r^{\mathsf T}B r$ with $B$ analytic symmetric positive definite near the point. Analytic Cholesky decomposition and the inverse function theorem give the asserted squares. In particular the local analytic singular scheme is reduced and equals the embedded fibre. All real points are singular even without smoothness of $W_p$, by the maximum property. If a smooth birational model had a real point, its real points would be Zariski dense by the implicit function theorem. Some would belong to the open mapping isomorphically to a smooth open of the intersection, which is impossible.

## 4. Prescribing the return set

Use the first level of [the exact image theorem](../FixedPlaneImages/README.md) with the computably enumerable set $\{p_m:m\in S\}$. Its projective family is smooth above all real parameters and has precisely the required rational image. Each rational fibre has index one and an adelic point surviving étale Brauer–Manin descent, properties retained after any number-field extension. The closed immersion of §2 carries zero-cycles of degree one and such adelic points into $X_p$. Indeed finite étale torsors pull back, and compatible lifts to their twists push forward with Brauer orthogonality by functoriality. This uses descent on the projective scheme itself. The assertion would be false on a smooth proper resolution by §3.

Finally the parameters $p_m$ never repeat, so the ordered-field bijection over the rationals gives the required equivalence. No computable bound in $m$ on the least height of a rational contact on positive instances can exist when $S$ is undecidable, since bounded height gives a finite test.
