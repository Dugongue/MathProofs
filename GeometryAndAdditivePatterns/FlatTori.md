# Holonomy rank and stationary submanifolds near a flat torus

Burago, Chen, Lu and Qiu asked whether a totally geodesic flat torus in a nonnegatively curved four-manifold can be isolated, including for torus-invariant metrics [1]. Burago answered the isolation question using a product of ellipsoids [2]. Here a suspension gives a free torus action and a dimension criterion covering even stationary rectifiable varifolds.

## The criterion

Let $\rho \colon \mathbb Z^k\to O(m)$ be a homomorphism. On the product of Euclidean space with the unit sphere, take the quotient

$$
M=(\mathbb R^k\times S^m)/\mathbb Z^k,\qquad
a\cdot(x,v,z)=(x+a,\rho(a)v,z),\qquad |v|^2+z^2=1.
$$

This is a compact smooth manifold of nonnegative sectional curvature since the action is free, properly discontinuous, cocompact and isometric. The north pole gives a totally geodesic flat torus $T$. Fix $0<b<1$ and put $U=\{z>b\}$. For $v\ne0$ write

$$
s(v)=\operatorname{rank}_{\mathbb Z}\{a\in\mathbb Z^k \mid \rho(a)v=v\}.
$$

**Theorem.** For each positive integer $d$ the following conditions are equivalent.

1. Some nonzero vector has $s(v)\ge d$.
2. There is an embedded totally geodesic flat $d$-torus in $U$ disjoint from $T$.
3. There is a closed minimal immersion of dimension $d$ into $U$ with image meeting $U\setminus T$.
4. A stationary rectifiable $d$-varifold compactly supported in $U$ has positive mass outside $T$.

Here closed means compact without boundary. Stationarity uses all compactly supported vector fields in $U$.

**Proof.** Scale the vector in (1) to have small positive norm, and put $p=(v,\sqrt{1-|v|^2})$. Take the real span $L$ of $d$ independent integral vectors fixing $p$. The horizontal plane $L\times\{p\}$ descends modulo the full lattice $L\cap\operatorname{Stab}(p)$. Two points on it have the same image exactly when their difference lies in this lattice. This proves (2). The next implications follow by minimality and the first variation formula.

For (4) let $V$ be such a varifold. Use the gradient of $1-z$ as test field, cut off outside a neighborhood of its support. On the product the Hessian is $z$ times the spherical metric on the vertical summand and zero elsewhere. Its trace on a plane is $z$ times the sum of the squared vertical lengths of an orthonormal basis. Stationarity forces the planes to be horizontal almost everywhere. In particular $d\le k$.

Lift $V$ to the product over the cap by repeating it on local sheets. The lift is locally finite, stationary and deck invariant. Write $\mu$ for its weight. Rectifiability gives a point $(x,p)$ off the pole with positive finite $d$-density $\theta$. Fix a transverse ball $B_\epsilon(p)$ compactly inside the cap. Restrict the lift to this transverse ball and project its horizontal planes unchanged to $\mathbb R^k$. This gives a stationary Euclidean varifold. Indeed, test upstairs with $\phi(y)X(u)$ for spherical coordinate $y$ and horizontal coordinate $u$. Derivatives of $\phi$ disappear from the horizontal divergence. Approximation from below by smooth cutoffs gives the assertion for the open ball.

The projected lower density at $x$ is at least $\theta$, since every sufficiently small product-metric ball about $(x,p)$ projects inside the horizontal ball of the same radius. Euclidean stationary monotonicity [3] therefore gives

$$
\mu(B_R(x)\times B_\epsilon(p))\ge \theta\omega_d R^d
$$

for every $R>0$, where $\omega_d$ is the volume of the unit $d$-ball. Continuity from above gives the same bound for $B_R(x)\times\{p\}$.

Tile by translates of $Q=[0,1)^k$. The mass on $(Q+a)\times\{p\}$ equals that on $Q\times\{a^{-1}p\}$, where the action on the sphere is understood. For cubes meeting $B_R(x)$ any single orbit point occurs at most $O((1+R)^{s(v)})$ times. Indeed the corresponding vectors belong to one coset of the stabilizer lattice, and their differences have length at most $2R+2\sqrt k$. The sum of the masses for distinct orbit points in the base cube is finite by compact support downstairs. Comparison as $R\to\infty$ gives $d\le s(v)$. This proves (1). $\square$

## A four-dimensional example

Take $k=m=2$ and rotate by $2\pi(a_1\alpha+a_2\beta)$, with $1,\alpha,\beta$ linearly independent over $\mathbb Q$. Every nonzero vector has trivial stabilizer. Consequently every stationary rectifiable varifold of positive dimension compactly supported in the tube is supported on $T$. In particular this excludes other closed minimal surfaces and also closed geodesics outside the core. The formula for the action extends to real translation parameters, and the resulting isometric action of $\mathbb R^2/\mathbb Z^2$ is free by projection onto the base. The same construction works in any base dimension with the corresponding rational independence assumption.

## Diffuse measures

For dimension $k$, all compactly supported stationary varifolds here lift to horizontal planes with weight $dx\otimes\nu$, where $\nu$ is a finite invariant measure compactly supported in the spherical cap. To see this, test the lift against scalar multiples of each constant horizontal basis vector. The horizontal distributional derivatives of the weight vanish. Equivalently, integrals of translated smooth test functions are constant by differentiation. Translation invariance and uniqueness of Lebesgue measure up to scale give the product decomposition, with $\nu(E)=\mu(Q\times E)$. Deck invariance gives invariance under the orthogonal maps. Conversely such products descend and are stationary by horizontal integration by parts. Uniform angular measure on a nonpolar latitude in the four-dimensional example gives a stationary varifold outside $T$ with zero two-dimensional density everywhere.

## References

1. D. Burago, D. Chen, J. Lu and H. Qiu, [Some open problems of geometric origin](https://doi.org/10.4171/GGD/1020), §12.
2. D. Burago, [An isolated totally geodesic flat torus in nonnegative curvature](https://arxiv.org/abs/2611.39260).
3. L. Simon, *Lectures on Geometric Measure Theory*, Australian National University, 1983, §17.

