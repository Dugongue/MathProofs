# Exterior determination for microscopic Lieb–Oxford limits

Use the joint limit $(u,\xi)$ and conditional law $Q_u$ of [Limiting fields](LimitingFields.md). The row $\xi$ is a simple locally finite point set with conditional intensity $u^3\,dx$. For almost every profile the following hold for any bounded Borel window.

1. Given the exterior configuration and the profile, the interior count and the sum of the interior position vectors are determined almost surely.
2. If $\int_{\mathbb R^3}u^4=\infty$, the **whole interior configuration** is determined almost surely.

A single full conditional measure set works for comparisons of rows for all windows at once. The second result includes profiles bounded below by a positive constant. These informal results require no crystalline order.

## Infinite rows

Let $M(R)=\int_{B_R}u^3$ with balls centered at zero. Almost surely $M(R)\to\infty$ by [Microscopic limits](MicroscopicLimits.md) and $M$ grows at most polynomially by [Expanding windows](ExpandingWindows.md). Fix such a profile and choose dyadic radii tending to infinity with $M(2R)\le K M(R)$ for a sufficiently large fixed $K$. Otherwise iteration contradicts polynomial growth.

For a smooth cutoff $\varphi$ between zero and one, equal to one on the unit ball and zero outside the radius-two ball, set $\varphi_R(x)=\varphi(x/R)$. The [conditional discrepancy estimate](ConditionalInsertion.md) and Hölder give

$$
\mathbb E_{Q_u}\left|\int\varphi_R(d\xi-u^3dx)\right|
\le c R^{-2}\int_{B_{2R}}u\le c M(2R)^{1/3}.
$$

Thus the tested count tends to infinity in probability along those radii, proving that almost every row is infinite.

## Forces at common particles

Compare two infinite rows in the full conditional set where the anchored field construction and force identity of [Limiting fields](LimitingFields.md) hold at all atoms. Suppose their symmetric difference is a finite nonempty set $\{a_1,\ldots,a_n\}$ with signs $\sigma_i$ according to membership. Their potentials differ by a constant plus

$$
H(x)=\sum_i\sigma_i |x-a_i|^{-1},
$$

since the background and common point terms cancel in the cutoffs. At every common atom $x$, subtracting the forces gives $\nabla H(x)=0$.

There are such points arbitrarily far away. For $r=|x|$, $e=x/r$, $b=\sum_i\sigma_i$ and $p=\sum_i\sigma_i a_i$, Taylor expansion gives uniformly in direction

$$
\nabla H(x)=-b e/r^2+(p-3e(e\cdot p))/r^3+O(r^{-4}).
$$

The first term forces $b=0$. The norm of the numerator of the second term is at least $|p|$, so $p=0$. This proves the first assertion.

## An algebraic obstruction to changing any particle

There is a real polynomial vanishing at all common points and nonzero at every changed point. Put $h_i=x-a_i$, $r_i=|h_i|$. For each sign vector $\epsilon\in\{-1,1\}^n$ form

$$
B_\epsilon=\sum_i\prod_{j\ne i}r_j^4+
2\sum_{i<j}\epsilon_i\epsilon_j(h_i\cdot h_j)r_i r_j
\prod_{k\ne i,j}r_k^4 .
$$

Off the poles this equals $\prod_i r_i^4$ times $|\sum_i\epsilon_i h_i/r_i^3|^2$. The product of $B_\epsilon$ over all signs is formally even in each radial variable since changing one radius sign permutes the factors. Substituting $r_i^2=h_i\cdot h_i$ therefore gives a polynomial. It vanishes wherever $\nabla H=0$ away from the poles. At $a_i$ each factor equals $\prod_{j\ne i}|a_i-a_j|^4>0$.

For each integer $d\ge0$ let $E_d(\xi)$ consist of atoms where some polynomial of degree at most $d$ is nonzero while vanishing at all but finitely many atoms of $\xi$. This is a finite set. Indeed the polynomials with finitely supported restrictions form a finite dimensional vector space, so taking a basis reduces the union of supports to a finite union. The construction commutes with translations and positive dilations. It is measurable since membership of an atom is equivalent to its vector of monomials of degree at most $d$ lying outside the span of such vectors of atoms outside some integer radius ball. Ranks can be computed by exhaustion with bounded balls.

If the two rows differ, the polynomial places each deleted atom in $E_d$ of the old row and each added atom in $E_d$ of the new row for some finite $d$.

## Rerooting forbids finite distinguished sets

The origin change in [Gradient moments](GradientMoments.md) extends to the sampled row. Write $T_z u(y)=u(z+y/u(z))/u(z)$ and $T_z\xi=u(z)(\xi-z)$. For nonnegative measurable $h$,

$$
\mathbb E\int h(u,\xi,z)\,dz
=\mathbb E\int u(z)^7 h(T_z u,T_z\xi,-zu(z))\,dz .
$$

Indeed the same finite interchange of centers keeps the original sampled row fixed. The passage with compact displacement and positive bounded scale cutoffs is unchanged since translation and dilation at positive scale act continuously in the vague topology. Exhaustion uses positivity of the limit.

On the invariant event $\int u^4=\infty$ and $E_d\ne\varnothing$, let $h(u,\xi,z)$ be the probability density obtained by averaging uniform ball densities centered at $a\in E_d$ of radii $1/u(a)$. Set it to zero otherwise. Under the change of origin the density at the old origin becomes $u(z)^{-3}h(u,\xi,0)$. Hence the right side is the expectation of

$$
\int u(z)^4 h(u,\xi,0)\,dz .
$$

This random variable is either zero or infinite, whereas the left side is a probability. Thus both sides vanish. Taking the countable union over $d$ excludes every changed particle when $\int u^4=\infty$.

Finally for any fixed window disintegrate over its exterior. Two independent conditional samples agree in the claimed statistics almost surely by the full-set comparisons. Their conditional distribution for those statistics is therefore a point mass.

## A restriction on dependence at large distances

Fix a profile with divergent fourth-power integral. Choose a ball $B$ with $0<\int_B u^3<1$, possible by continuity and positivity. Under $Q_u$ the event $A$ of a particle in $B$ has probability $p$ strictly between zero and one by the first moment. For each sufficiently large $R$ there is an event $A_R$ depending only on the row outside $B_R(0)$ equal to $A$ up to a null set, by applying the result to the larger ball. In particular

$$
|Q_u(A\cap A_R)-Q_u(A)Q_u(A_R)|=p(1-p).
$$

Thus even independence in the limit, uniformly over events in the entire distant exterior, is impossible. This excludes conditional laws with finite range of dependence. It does not exclude decay of correlations between two fixed bounded observables moved far apart.

Infinite mass $\int u^3=\infty$ alone does not imply the divergent fourth-power integral used in the final step. The argument leaves open a nonconstant positive profile with exterior-determined rows.
