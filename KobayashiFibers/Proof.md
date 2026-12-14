# Prescribing all Kobayashi zero classes on a simply connected hypersurface

*Research note. Independent verification is pending.*

## 1. Statements

Suppose $S$ is a reduced projective complex variety, possibly singular, equipped with a holomorphic map $p:S\to B$ to a connected compact Kobayashi hyperbolic complex manifold. Write $d_M$ for the Kobayashi pseudodistance of a complex space $M$.

**Theorem 1.** With $B$ connected as above, after linear enlargement of an embedding of $S$, in every sufficiently large degree there is a smooth simply connected hypersurface $H$ with ample canonical bundle containing $S$ and satisfying

$$
d_B(p(x),p(y))\le C\,d_H(x,y)\qquad (x,y\in S).
$$

Any pair of distinct points not both in $S$ has positive distance. In particular if all fibers of $p$ have identically zero intrinsic Kobayashi pseudodistance, the zero classes in $S$ are precisely the fibers.

A concrete case is $S=B\times\mathbf P^1$ for any connected smooth projective hyperbolic $B$. Then $H$ has Picard number one, its only nonsingleton zero classes are exactly the ruling lines, and the induced distance on their parameter space is bi-Lipschitz equivalent to $d_B$. This holds even though every holomorphic map $H\to B$ is constant. Indeed such a map contracts every ruling line, so the pullback of a very ample line bundle has degree zero on a line and is trivial by Lefschetz. The sections giving the map are therefore constant.

**Theorem 2.** Every connected smooth projective hyperbolic manifold $B$ occurs, up to bi-Lipschitz equivalence for its Kobayashi distance, as the full metric boundary $\widehat U\setminus U$ of a taut smooth affine hypersurface $U$ of arbitrarily high connectivity. The completion is not locally compact at any point of this boundary.

Thus a simply connected affine hypersurface of arbitrarily large dimension can have a metric boundary homeomorphic to a compact Riemann surface of any genus at least two. A different construction in *Every projective Kobayashi quotient occurs as the metric boundary of a taut smooth affine variety* gives isometry and allows arbitrary smooth projective parameter spaces after taking the metric quotient. The present construction retains the hypersurface and connectivity conclusions.

The issue in Theorem 1 is that the map to $B$ may have no holomorphic extension to any neighborhood of $S$. We construct a smooth extension holomorphic to first order along $S$. The derivatives of disks normal to the exceptional locus can be large, but we will control the antiholomorphic error after composing with this extension.

## 2. Making the loss arbitrarily small

Use the construction of *Prescribing the zero class of the Kobayashi pseudodistance on a smooth hypersurface*. Fix a smooth ambient metric and write $\rho(x)$ for the distance to $S$, scaled to be at most one. For each prescribed $a>0$ the construction can be made to satisfy

$$
\|f'(0)\|\le C\,\rho(f(0))^{-a}
\tag{1}
$$

for every holomorphic unit disk $f$ into $H$ with $f(0)\notin S$. Constants may depend on the chosen hypersurface.

We explain the quantifiers behind this strengthening. Keep the projective embedding, the generators and all combinatorial choices of that construction fixed. Write $\sigma$ for the norm of the normalized twisted generators, scaled to be at most one. In (3) of that note let $M$ be the algebraic lower-bound exponent, independent of the large power $r$. The jet scores of Section 5 there have the form

$$
s_I=\eta^m u_I^{B_m}\lambda_I,\qquad
u_I=\sigma\prod_{i\in I}|x_i|,\qquad m=N+1-|I|
$$

on unit homogeneous representatives in $\mathbf P^N$. The $B_m$ are fixed independently of $r$. The numbers $h_0,\eta$ and the positive constants in the inequalities may depend on $r$.

Start with the coordinates of modulus at least $h_0$, which include the largest two. The initial active product is at least a constant times $\sigma$. Whenever the lower-bound condition $\mu_I^r\le c_r u_I^M$ fails, append a largest omitted coordinate, where $\mu_I$ is its modulus. This replaces the product by at least $c_r^{1/r}u_I^{1+M/r}$. In at most $N+1$ steps one has $\lambda_J\ge c_r u_J^M$ for the final set, with $u_J\ge c'_r\sigma^2$ since $(1+M/r)^{N+1}\le2$. Thus

$$
\max_I s_I \ge c''_r \sigma^{2(M+B_{N-1})}.
$$

The density $P$ of Section 6 there is this maximum times a product of normalized Wronskian norms. By (6) of that note this product is bounded below by a positive constant times $\|f'\|^D$, where $D=b d_k+\sum_{j=1}^{k-1}d_j$ and $d_j=j(j+1)/2$. In that proof the exponent $b$ of the last Wronskian can be **any** integer greater than all the resultant degrees $b'_I$. Indeed the residual power $b-b'_I$ still contributes at least one unit of the last positive curvature term, and the increased negative contribution to the first curvature term is exactly the change in $k(k+1)b$. Choose $r$ afterwards to meet the resulting bound $r>C_*+2$ of that proof. The smoothing errors and comparison of scores are unchanged. Thus $P(0)$ is bounded above independently of the disk, with $D$ as large as desired and the exponent of $\sigma$ fixed.

Finally $\sigma\ge c\,\rho^L$ for some fixed $L>0$ by the Łojasiewicz inequality for the homogeneous generators on the unit sphere. The metric can be taken to be the restriction of projective ambient distance, uniformly comparable on the fixed compact smooth $H$ to its intrinsic smooth distance. The exponent $L$ may be chosen in the fixed projective space before $H$. Choosing $D$ large gives (1). The derivative bound is trivial at critical points. The finitely many residue choices of the coefficient degree allow the same argument in every sufficiently large degree.

## 3. Controlling an almost holomorphic projection

Take $0<a<1$, for example $a=1/4$. There exists a smooth map $\pi$ from a neighborhood of $S$ in $H$ to $B$, extending $p$, such that $\bar\partial\pi$ vanishes at every point of $S$. To construct it embed $B$ smoothly into a Euclidean space and take a smooth tubular retraction there. Locally near each point of $S$ the map $p$ extends holomorphically by lifting its coordinate functions in a target chart. Average these local maps after embedding in Euclidean space using a smooth partition of unity, then retract near $S$. On $S$ all maps have the same value. Differentiating there cancels the derivatives of the weights, and the derivative of retraction acts as the identity on tangent vectors. The derivative of $\pi$ on the ambient tangent space there is therefore a real weighted average of complex linear maps and is complex linear. In particular

$$
\|\bar\partial\pi(x)\|\le C\rho(x)
$$

in a fixed smaller neighborhood, with uniformly bounded smooth derivatives through order two in local charts.

For a holomorphic disk $f$ in $H$, set $r(z)=\rho(f(z))$. On compact subdisks the functions $r^{1+a}$ are uniformly Lipschitz. Indeed off their zero set the bound follows from (1) and disk automorphisms, using Lipschitz continuity of distance. It extends across the zero set by continuity and integration on the complementary intervals of any segment. Consequently there are a fixed radius $R>0$ and a fixed neighborhood of $S$ such that every unit disk centered there has $g=\pi\circ f$ defined on $|z|<2R$.

In smooth local coordinates chosen from finite atlases we obtain the following uniform estimates on $|z|\le R$.

$$
|\bar\partial g|\le C r^{1-a},\qquad
|\nabla\bar\partial g|\le C r^{-2a}\quad (r>0).
\tag{2}
$$

For the second inequality take a parameter disk of radius $c r(z)^{1+a}$ with $c$ small. There $r$ remains comparable to $r(z)$ by the Lipschitz estimate, and the image under $f$ stays in a common chart, by integrating (1). The Cauchy estimate for $f'$ gives $|f''(z)|\le C r(z)^{-1-2a}$. In the derivative of $\bar\partial g$ the terms are bounded by constants times $|f'|^2$ and $r|f''|$, proving (2). At $r=0$ the antiholomorphic derivative vanishes, including when the disk is entirely in $S$.

In a target chart with bounded first and second coordinate derivatives, (2) gives a uniform Hölder bound for $\bar\partial g$ of exponent $\theta=(1-a)/(1+a)$ on any convex subdisk mapping into that chart. Indeed let two parameters have separation $s$. If the larger value of $r^{1+a}$ is at most twice the Lipschitz constant times $s$, use the first bound at both points. Otherwise $r$ is comparable along the segment and the second bound gives $Cs\,r^{-2a}\le C' s^\theta$. Constants can be chosen uniformly using relatively compact smaller charts. The same proof works directly for the coordinate expressions of $g$ since the extra term is bounded by $C|dg|\,|\bar\partial g|$.

## 4. Reparametrization

We claim $\|dg(0)\|$ is uniformly bounded for all the disks just considered. Suppose it is not. For a sequence of such $g$ take a point $z_0$ maximizing $(R-|z|)\|dg(z)\|$ on the closed radius-$R$ disk. Write $T=\|dg(z_0)\|$. Passing along the sequence, $(R-|z_0|)T\to\infty$. Rescale by $z=z_0+w/T$. The resulting maps have derivative norm one at zero, norm at most two on disks of radii $(R-|z_0|)T/2$, and values in compact $B$.

By Arzelà–Ascoli and extraction on compact sets there is a continuous limit on $\mathbf C$. In local holomorphic coordinates the antiholomorphic derivatives tend to zero uniformly, so the limit is holomorphic, for instance by Morera's theorem. The limit is nonconstant. To see the derivative assertion directly, take a small fixed disk about zero mapping into one target chart for all sufficiently late terms. In this chart the rescaled antiholomorphic derivatives have supremum norm $O(1/T)$ and Hölder seminorm $O(T^{-1-\theta})$ by (2). For each coordinate subtract the Cauchy–Green integral of its antiholomorphic derivative on that disk. The correction tends uniformly to zero on the half disk. Its derivative at zero tends to zero too. In the singular integral for the holomorphic derivative subtract the value of the integrand at zero, using the vanishing angular integral of $1/w^2$. The remaining absolute integral is bounded by the Hölder seminorm times a constant times $\int_0^{R_0} s^{\theta-1}\,ds$ for the fixed chart radius $R_0$. The constant part has zero holomorphic derivative there. Thus the derivatives at zero converge by the ordinary Cauchy formula for the corrected holomorphic functions. The limit has derivative norm one, contradicting hyperbolicity of $B$.

Embed $B$ smoothly in Euclidean space as above, compose this embedding with $\pi$ and multiply by a cutoff equal to one near $S$ and zero away from the neighborhood. This gives a smooth Euclidean-valued map on $H$ with uniformly bounded center derivatives on all unit disks. Near $S$ use the preceding claim and elsewhere (1). Integrating after disk automorphisms, the Euclidean distance between the images of any two points is bounded above by $C d_H$ between them. On a compact embedded smooth manifold ordinary intrinsic Riemannian distance is bounded above by a fixed multiple of Euclidean chord distance, by local coordinates and compactness. The Kobayashi distance is in turn bounded above by a constant times ordinary Riemannian distance by coordinate disks. This proves Theorem 1. In the product case the opposite bound with constant one follows by inclusion of a section $B\times\{o\}$ and the zero distance along each ruling.

## 5. A highly connected affine realization

Take $S=B\times\mathbf P^1$ embedded by a Segre embedding in $\mathbf P^q$. Choose a hyperplane $L$ containing $\mathbf P^q$ in the enlarged space, with $N-1-q>\dim S$. As in Section 2 of *Every projective Kobayashi quotient occurs as the metric boundary of a taut smooth affine variety*, require $H\cap L$ smooth. The ample supply of normal derivatives on $S$ and Bertini off it permit this extra condition. Set $U=H\setminus L$.

The tautness argument of Section 3 of that note applies directly to this $U$, since the twisted generators can include the equation of $L$ times all monomials of the complementary degree. By the smooth transverse deformation to a Fermat pair in Section 2 of *Testing affine hyperbolicity on simply connected smooth hypersurfaces*, $U$ has the homotopy type of a wedge of $(N-1)$-spheres.

The completion argument of Sections 4 and 5 of the metric boundary construction now works with $H$ itself. Each ruling line in the smooth divisor $H\cap L$ gives a single Cauchy limit by the polynomial disk perturbation and normal-coordinate comparison. No Cauchy sequence can approach $(H\cap L)\setminus S$ by the local punctured-disk bound there. These limits therefore exhaust the added points. Perturbing disks in $B\times\{o\}$ transversely off $H\cap L$ gives the upper bound by $d_B$ for distances between the limits. For the lower bound use $d_U\ge d_H$ and continuity of $d_H$, then apply Theorem 1. Thus distinct rulings give distinct limits and the parameterization is bi-Lipschitz. In every neighborhood of each limit there are sequences approaching nearby points of $(H\cap L)\setminus S$ with no Cauchy subsequence, proving the last assertion.
