# Two obstructions to sharp Gaussian rounding by halfspaces

Let $K$ be the real Grothendieck constant and $I=1/K$. For a pair of odd measurable functions $f,g$ bounded by one on $\mathbb R^n$, define
$$
 H(t)=\mathbb E f(X)g(tX+\sqrt{1-t^2}Y)=\sum_{j\ {\rm odd}}c_jt^j,
$$
where $X,Y$ are independent standard Gaussian vectors. Allow mixtures by averaging the correlations. Write
$$
 L(H)=c_1-\sum_{j\ge3}|c_j|.
$$
The Gaussian duality theorem of [Heilman, Jones and Malavolta](https://arxiv.org/abs/2610.10477) gives $\sup L(H)=I$ over finite-dimensional mixtures, with no common dimension bound. Call equality **sharpness**. Here a test of a halfspace means reading the sign of a linear or affine form. The output can be any function of the resulting signs in $[-1,1]$, subject to oddness almost everywhere.

**Theorem.**

1. For each $m$ there is $\delta_m>0$ such that $L(H)\le I-\delta_m$ for every mixture using at most $m$ homogeneous halfspace tests per side. The dimension and the size of the mixture are unrestricted.
2. For each $m,r$ there is $\delta_{m,r}>0$ with the same conclusion for affine tests and mixtures of at most $r$ pairs. In particular no finite mixture of finite polyhedral partitions with outputs constant on each cell is sharp.
3. More generally, if a sharp law is a mixture of arbitrary degree-zero homogeneous functions in fixed Gaussian dimension $n$, then $H$ is a polynomial of degree strictly below $n/2$. Here degree-zero homogeneity means invariance under positive scalar dilation. Consequently there is no such law in dimensions one or two.

The gaps are existential. The theorem concerns sharpness of the specific coefficient functional above. It does not exclude general nonlinear threshold functions, and it does not determine $K$.

## 1. Rotational symmetry forces a polynomial

We need the following consequence of [the support argument](Support.md). If $H$ is sharp, either it is linear or there is an even integer $h\ge4$ for which all nonzero coefficients have indices $1\bmod h$. Only the exclusion of gcd two is needed here, so no numerical bound on $K$ is required.

For clarity, the argument uses the limiting moment games of [the contact theorem](Contact.md). In every such game $q$, $q_1=1$, $|q_j|\le1$ and $\sum_j q_jc_j\le I$. Equality $L(H)=I$ forces each nonlinear index with nonzero coefficient to have a common endpoint value $q_j=-\operatorname{sign}c_j$ across all games. The endpoint substitution argument adds their offsets $j-1$ and multiplies the signs. If the gcd is two, all sufficiently large even offsets have the prescribed signs $s^{(j-1)/2}$ for a fixed $s\in\{-1,1\}$. To recover the entire profile, choose $b=1\bmod4$ sufficiently large. Then $q_b=1$, so the tensor substitution $t\mapsto t^b$ makes $(q_{bj})_j$ a limiting game. It has the constant or alternating endpoint profile on every odd index. The first is ruled out by halfspace signs and the second by [Xie and Zhang's König theorem](https://arxiv.org/abs/2608.14817), as in the contact theorem. This also covers any law in the closure in coefficient norm since each game acts continuously there.

Put $\Omega=\mathbb C\setminus((-\infty,-1]\cup[1,\infty))$. Suppose $H$ extends analytically to $\Omega$ and on each closed sector separated from the real axis satisfies $H(z)=O((1+|z|)^n)$. If sharp and nonlinear, take $\omega=\exp(2\pi i/h)$. The identity $H(\omega z)=\omega H(z)$ holds in the disk. The two definitions $H(z)$ and $\omega^{-1}H(\omega z)$ agree throughout $\Omega\cap\omega^{-1}\Omega$ by connectedness, since the intersection is star-shaped about zero. The domains cover the plane, and at every point one can use a direction separated from the real axis by a fixed positive angle. Thus the continuation is entire of polynomial growth and is a polynomial by Cauchy's estimates.

## 2. Homogeneous laws

For homogeneous $f,g$, let $(U,V)$ be uniform on the unit sphere in $\mathbb R^{2n}$. The joint Gaussian density in polar coordinates gives
$$
 H(z)=(1-z^2)^{n/2}\mathbb E\frac{f(U)g(V)}{(1-2z\,U\cdot V)^n}.
$$
Indeed for real $|z|<1$ the radial integral is proportional to $((1-z^2)/(1-2z\,U\cdot V))^n$, with the normalization fixed at zero. Take the branch positive at zero. Since $|2U\cdot V|\le1$, the formula extends to $\Omega$, with the required growth on sectors uniformly over all inputs. This holds for arbitrary probability mixtures by local domination.

We record the imaginary-axis formula also used below for nonhomogeneous inputs. It follows by analytic continuation of the Gaussian density to $|\operatorname{Re}z|<1$ and rescaling both variables by $a=\sqrt{1+y^2}$ at $z=iy$. The continuation is justified by the positive real parts of $1/(1\pm z)$ in the strip, as in [Braverman, Makarychev, Makarychev and Naor](https://arxiv.org/abs/1103.6161). With $\widehat F(\xi)=\int F(x)e^{-i x\cdot\xi}\,dx$, one obtains
$$
 H(iy)=\frac{a^n}{(2\pi)^n}\int g(av)e^{-|v|^2/2}\widehat F_a(-yv)\,dv,
 \qquad F_a(x)=f(ax)e^{-|x|^2/2}. \tag{1}
$$

For homogeneous $f$, $F_a$ is fixed. Plancherel and Cauchy–Schwarz give $H(iy)=O_n(y^{n/2})$ for $y\ge1$. In fact this is $o(y^{n/2})$. On $|yv|\le R$, the integral is $O_R(y^{-n})$ since $\widehat F_a$ is bounded. On the complement the bound after division by $y^{n/2}$ is at most a constant times the $L^2$ norm of $\widehat F_a$ outside the radius-$R$ ball, tending to zero. The uniform big-O bound permits averaging the little-o result over a fixed mixture. Section 1 now proves assertion 3.

## 3. Finite affine partitions have the same continuation

We verify the growth hypothesis of Section 1 separately for finite mixtures of affine partitions. Up to null sets the Gaussian integral is a finite linear combination of integrals over full-dimensional polyhedra $P\subset\mathbb R^{2n}$. The joint density is
$$
 (2\pi)^{-n}(1-z^2)^{-n/2}\exp(-Q_z(w)/2),
 \quad Q_z(w)=\frac{w_+^2}{1+z}+\frac{w_-^2}{1-z},
 \quad w_\pm=(x\pm y)/\sqrt2.
$$
Squares here are bilinear sums of squares, with $w=(x,y)$.

Cut $P$ by coordinate orthants to make the pieces pointed. Each resulting piece is a finite union up to boundaries of domains
$$
 w=v(t)+R u,\qquad t\in\Delta,\quad u\in[0,\infty)^k,
$$
where $v$ is affine on a bounded simplex $\Delta$ of dimension $2n-k$, the columns of $R$ are independent and the Jacobian is constant and nonzero. Indeed homogenize the inequalities with a nonnegative height variable. In a fixed orthant, height plus the sum of the absolute coordinates (linear on the orthant) is positive on all nonzero cone points. Intersect at value one and triangulate this bounded polytope. In each full simplicial cone rescale its positive-height rays to height one and then slice at height one. Their coefficients are simplex coordinates, while the zero-height rays give the free nonnegative coordinates.

Set $\beta(z)=(1-z^2)^{1/4}$ with the branch positive at zero. For real $|z|<1$, change $u$ to $\beta(z)u$ in the integral, multiplying the density by the Jacobian factor $\beta(z)^k$. The resulting real-parameter integral is analytic on $\Omega$. In fact the quadratic coefficients in the ray variables are controlled by
$$
 \frac{\beta(z)^2}{1\pm z}=\sqrt{\frac{1\mp z}{1\pm z}},
$$
with positive real parts on $\Omega$. These give uniform Gaussian domination on compact subsets after absorbing the bounded linear terms.

For $|z|=r\ge2$ in a sector separated from the real axis, the displayed real parts are at least $c/r$ for some $c>0$. Indeed the fractions under the roots have bounded modulus and imaginary part of magnitude $2|\operatorname{Im}z|/|1\pm z|^2$. The linear coefficients are $O(r^{-1/2})$ because the base is bounded. Injectivity of $R$ therefore bounds the integrand's exponential in modulus by
$$
 C\exp(-c'|u|^2/r+C'|u|/\sqrt r).
$$
Integration costs $O(r^{k/2})$, the Jacobian factor costs $O(r^{k/2})$, and the density prefactor is $O(r^{-n})$. Since $k\le2n$, the sector bound follows. The constants may depend on the cells. This is why the affine continuation here applies to finite mixtures.

## 4. A uniform logarithmic Fourier bound

Let $P$ be a polyhedron in $\mathbb R^n$ with at most $m$ bounding halfspaces and $G$ the standard unnormalized Gaussian. Uniformly in all its offsets and directions,
$$
 \int_{|\xi|\le R}|\widehat{1_P G}(\xi)|\,d\xi
 \le C_{n,m}(1+\log R)^n,\qquad R\ge2. \tag{2}
$$
We prove this also for $G$ multiplied by a polynomial of bounded degree and bounded coefficients, allowing constants to depend on these bounds. In dimension zero it is immediate.

For $|\xi|\ge1$, integrate by parts in the unit direction $\xi/|\xi|$ a total of $n+1$ times, at each step continuing only with the volume term. Decay permits truncation at infinity. The last volume term is bounded by $C|\xi|^{-n-1}$. Each boundary term is bounded by $C|\xi|^{-1}$ times a finite sum of absolute Fourier transforms on the facet hyperplanes at the tangential projection of $\xi$. Indeed expand each directional derivative into coordinate derivatives, whose scalar coefficients are bounded independently of direction. On a facet at signed distance $b$, in orthonormal tangential coordinates the resulting weight is a polynomial times a Gaussian with uniformly bounded coefficients, since every factor $b^j e^{-b^2/2}$ is bounded. The normal translation contributes a phase of modulus one. Each facet has at most $m$ defining inequalities in its own hyperplane.

For fixed tangential frequency $\eta$, the integral of $|\xi|^{-1}$ in the normal coordinate over $1\le|\xi|\le R$ is $O(1+\log R)$ uniformly. Use the bound one for normal coordinate of modulus at most one and its reciprocal otherwise. Induction in dimension gives (2), with the unit ball handled by the uniform mass bound.

A function given by $m$ halfspace tests is a sum over at most $2^m$ cells. Dilation by $a$ changes the offsets but preserves the bound. Substituting $\xi=-yv$ in (1) and using (2) first on $|\xi|\le y$ and then on dyadic shells with the Gaussian factor gives
$$
 |H(iy)|\le C'_{n,m}(1+\log y)^n,\qquad y\ge2 .
$$
This bound uses only the partition on the first side. A nonzero odd polynomial cannot satisfy it. Sections 1–3 therefore exclude sharpness for both types of mixtures in assertions 1 and 2.

There is a further consequence even when the affine mixture has unbounded size. With at most $m$ tests per side we still have the same imaginary-axis estimate in dimension $2m$. Indeed the original strip integral is uniformly dominated on compact subsets and (2) is uniform. Thus an exactly linear nonzero correlation is impossible. If a nonlinear sharp law exists in this class, some nonlinear coefficient must satisfy $(-1)^{(j-1)/2}c_j>0$. Otherwise
$$
 c_1 y-H(iy)/i=\sum_{j\ge3}|c_j|y^j
$$
near zero. This nonnegative series would have infinite radius, since its left side is analytic near every positive real $y$ and a nonnegative series of finite radius has a singularity at its positive radius. For the latter fact, take derivatives approaching that radius from below and use monotone convergence. If analytic there, the Taylor expansion a little to the right would sum the original nonnegative series there by the binomial formula. Infinite radius contradicts the logarithmic estimate because a single nonzero term of degree at least three eventually dominates every linear function.

## 5. Uniformity of the gaps

Each pair using $m$ tests per side needs at most $2m$ Gaussian coordinates by taking the joint span of its normals and padding if necessary. In this fixed space the pairs form a compact family in $L^2\times L^2$. Normalize normals to unit length, allow thresholds in the extended real line to include constant tests, and use compact output tables in $[-1,1]^{2^m}$. Almost-everywhere convergence away from finitely many limiting hyperplanes proves continuity by dominated convergence. Oddness is closed.

The correlation map is continuous into $\ell^1$ of coefficients. Indeed the Hermite expansion and Cauchy–Schwarz bound the coefficient distance by $\|f-f'\|_2+\|g-g'\|_2$. Thus mixtures of bounded size form a compact set, proving the affine gap. For the homogeneous case the closed convex hull of the compact coefficient family is compact too, since convex hulls of finite nets approximate it uniformly. Every point in that hull closure is a probability mixture by weak compactness of probabilities on the compact parameter space and coordinatewise continuity. Hence the arbitrary-mixture exclusion applies. Continuity of $L$ proves the stated uniform gaps.

These arguments bound the complexity of a sharp rounding law in two concrete models. They allow limits with unboundedly many tests or increasing dimension and impose no general exclusion on nonlinear tests. In particular, eliminating bounded hyperplane tests does not select a unique optimal law or a value of $K$.
