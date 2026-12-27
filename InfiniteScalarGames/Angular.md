# A necessary endpoint condition for rotational scalar games

Write $K$ for the real Grothendieck constant. On a fixed sphere $S^{d-1}$, $d\ge2$, let $M_t$ average over the latitude of inner product $t$ with the argument, including the deterministic endpoints. Use uniform probability on the sphere. For a finite real signed Borel measure $\mu$ on $[-1,1]$, put
$$
 T=\int M_t\,d\mu(t),\quad
 S=\sup_{|f|,|g|\le1}\langle f,Tg\rangle,\qquad
 V=\int t\,d\mu(t).
$$
The supremum is over real measurable functions. Each $M_t$ is a self-adjoint contraction by rotational symmetry. Call $\nu=(\mu-\check\mu)/2$ the odd part, where the check denotes reflection at zero.

**Theorem.** If $V>0$ and for some $c>0$
$$
 \int_{|t|<1}\exp\!\left(c\,\frac{|t|}{\sqrt{1-t^2}}\right)d|\nu|(t)<\infty,             \tag{1}
$$
then $V<KS$. This covers arbitrary measures supported away from parallel and antiparallel directions, with arbitrary endpoint atoms added. Equality with the score of the identity vector assignment would require interior mass approaching the endpoints with no such exponential moment.

This is a statement about a fixed input sphere and the displayed vector assignment. It does not exclude minimizers in the infinite-dimensional Gaussian dual problem, distributional spherical multipliers, or equality for measures failing (1). The proof extends a finite-matrix sign-boundary argument to a continuum of latitudes. All necessary details are given below.

## 1. Equality forces conditional sign inequalities

Replacing $\mu$ by $\nu$ keeps $V$ and cannot increase $S$, since it amounts to taking the odd part of a test. We use [Heilman, Jones and Malavolta, Lemma 3.5(ii)](https://arxiv.org/pdf/2610.10477). It supplies a probability mixture of graded Gaussian odd signs $f,g$ with averaged correlation $t/K$. The inputs are countably many independent standard Gaussian coordinates, with positive integer grades $r_a$. Reversal negates precisely the odd-grade variables. For a unit vector $w$ use
$$
 Z(w)_a=\langle G_a,w^{\otimes r_a}\rangle
$$
with independent standard Gaussian tensors on $(\mathbb R^d)^{\otimes r_a}$. Corresponding inputs have correlation $\langle w,w'\rangle^{r_a}$. Thus the sphere tests $f(Z(w)),g(Z(w))$ attain $V/K$ in expectation. All integrations can be made with measurable representatives, and changing them on Gaussian null sets has no effect by Fubini. This proves the weak bound and permits assuming $\mu=\nu$ in an equality case.

Assume equality. Almost every pair attains $S$ almost surely over the tensors. Changing either output to a best response gives a pointwise sign inequality almost surely for almost every central direction. By rotational invariance it holds almost surely at any one fixed direction $u$. Fix such a pair, and write $X=Z(u)$. Put $a_0=\mu(\{1\})-\mu(\{-1\})$. The inequalities are
$$
 f(X)(a_0g(X)+R_g)\ge0,\qquad
 g(X)(a_0f(X)+R_f)\ge0 .                                  \tag{2}
$$
Here $R_g$ integrates $g(Z(v))$ over the open latitudes, with
$$
 v=tu+\sqrt{1-t^2}e.
$$
Take one representative $e$ of each line in $u^\perp$, with uniform projective probability $\sigma$, using a hemisphere whose boundary has measure zero. This gives the same integral as uniform oriented directions, since $(t,e)\mapsto(-t,-e)$ negates the argument and $\mu$ is odd. For $d=2$ there is just one line. The interior measure is nonzero, since otherwise the positive score $V$ equals $S$, whereas $K\ge\sqrt2$ by the sign matrix with rows $(1,1),(1,-1)$.

## 2. Freezing finitely many variables

Call a sign a ridge if it is a measurable function of one linear grade-one standard Gaussian variable, allowing square-summable unit coefficients. Pad with unused coordinates as necessary. We will prove the following boundary assertion for a non-ridge $g$.

Keep the tail of $X$ beyond a finite initial block of $m$ coordinates fixed and call the first block $x$. The remaining perpendicular tensors $W_a$ are independent standard Gaussians on the complements of $u^{\otimes r_a}$. At a neighbor the first-block inputs have the form
$$
 t^{r_a}x_a+s_a\langle W_a,E_a\rangle,\quad
 s_a=\sqrt{1-t^{2r_a}},\qquad
 E_a=\frac{v^{\otimes r_a}-t^{r_a}u^{\otimes r_a}}{s_a}.
$$
For any fixed constant $b$ consider a set $D$ of $x$ for which $R_g=b$ almost surely over the perpendicular tensors. **Boundary assertion.** For all sufficiently large $m$ on a set of central tails of probability tending to one, every bounded portion of $D$ can, for every sufficiently large integer $N$, be covered by $N^2$ intersections of two slabs of widths $O(N^{-4})$ with unit normals making an angle bounded away from zero and $\pi$. Constants may depend on the portion and the frozen data. The empty set qualifies.

Here are the details of the freezing. At fixed tails, the integral is continuous in $x$ in $L^1$ of the perpendicular randomness. Indeed each finite slice is bounded and translations are continuous against a nondegenerate Gaussian density. Integrate by dominated convergence, since $s_a>0$ in the interior. This works also after freezing the perpendicular tail. We may thus arrange the identities on a countable dense subset of $D$ simultaneously and extend by continuity once the perpendicular tail has been frozen.

If some coordinate of grade at least two is active in $g$, include one such index $a$ and require that the slice at a neighbor still depends on this coordinate. Otherwise $g$ uses only grade-one inputs by the product Hermite basis. In that case require that the slice is not a function of a single linear coordinate, and use at least two grade-one variables. Either requirement holds with probability tending to one at a random neighbor, with respect to the normalized product $|\mu|$ on the interior times $\sigma$ and all Gaussian randomness. Indeed at every fixed direction the entire marginal is standard product Gaussian. The expected squared distance of a slice ignoring the tail from the original function is twice the expected conditional variance given the first block, tending to zero. Functions ignoring a fixed coordinate form a closed subspace. Functions of a single linear coordinate also form a closed set in Gaussian $L^2$. In fact for a nonconstant limit choose a positive Hermite level $l$ with nonzero projection. The normalized projections of an approximating sequence are signed unit Hermite polynomials of their respective directions. Their pairings tend to one, so absolute inner products of the directions tend to one by the $l$th power formula. After choosing signs they converge to a unit direction, and at every level the limiting projection lies in its one-dimensional Hermite span.

By averaging, for a set of central tails of probability tending to one we can freeze the perpendicular tail so that the required property holds on a set of neighbors of positive product measure, while retaining the identities on $D$. Use bounded Borel representatives depending only on grade-one variables when applicable. Denote the resulting slices by $h_{e,t}$.

## 3. Fourier localization

Take the distributional Fourier transform in the finite array $W=(W_1,\ldots,W_m)$. A summand with fixed $e,t$ is a function of the $m$ coordinates $\langle W_a,E_a\rangle$. Put $H_{e,t}(y)=h_{e,t}((s_a y_a)_a)$. Apart from a common normalization the Fourier transform is the pushforward of
$$
 \exp\left(i\sum_a \xi_a t^{r_a} x_a/s_a\right)\widehat H_{e,t}(\xi)
 \quad\text{by}\quad
 \xi\longmapsto(\xi_a E_a)_a .                              \tag{3}
$$
This follows by orthogonal splitting into the displayed coordinates and their complements. The integrated transform vanishes off zero, since the sum is constant. Testing and integration commute directly by boundedness in physical space. On any compact frequency region the transforms of all $H_{e,t}$ have a common finite order bound, since the $L^1$ norm of the inverse transform of a test there is controlled by finitely many uniform derivatives by integration by parts.

Suppose first that an active grade $r_a\ge2$ was selected. On $\xi_a\ne0$ the image in (3) recovers the parameters $e,t,\xi$ smoothly in local charts. Indeed project the $a$th tensor onto $(u^\perp)^{\otimes r_a}$ to get a nonzero multiple of $e^{\otimes r_a}$. This recovers the line and its locally chosen representative. The ratio of its component along $u\otimes e^{\otimes(r_a-1)}$ to the component along $e^{\otimes r_a}$ is $t/\sqrt{1-t^2}$. This determines $t$, then all $\xi_j$ by scalar products. These recovery maps extend smoothly to neighborhoods of the image, for instance recovering the line locally by contracting all but one factor with a fixed nearby direction and projecting to $u^\perp$.

Consequently on compact subcharts away from the hemisphere seam, endpoints and $\xi_a=0$, one may test (3) by arbitrary smooth compactly supported functions of $(e,t,\xi)$. Compose with the local recovery maps and insert ambient cutoffs equal to one near the compact support, using a finite partition of unity. No other image sheets enter locally by the same recovery formulas. At even one $x\in D$, cancel the smooth nonvanishing phase this way. Testing by products of parameter and frequency functions forces $\widehat H_{e,t}=0$ on $\xi_a\ne0$ for almost every neighbor with respect to $\sigma\times|\mu|$. Here and below use a countable dense family of frequency tests and countably many charts. A bounded function with this support restriction ignores that variable. Indeed smooth it by convolution with Schwartz approximate identities of compact Fourier support. The smooth functions restricted to lines parallel to that axis have spectrum at zero by Fourier inversion for compactly supported distributions. They are bounded polynomials, hence constant, and local $L^1$ convergence gives the same independence in the limit. This contradicts the chosen slices. So $D$ is empty in this case.

## 4. Continuous families of translations

It remains to handle $g$ using grade one alone. Suppress unused coordinates in $W$ and write $x'$ for the grade-one block inside $x$. In (3) all $E_a=e$. Away from zero the frequency array determines the line of $e$ and the frequency vector $\xi$, though no longer $t$. The local recovery argument, now using any nonzero component, gives for almost every $e$
$$
 \int e^{i\lambda(t)\xi\cdot x'}\widehat H_{e,t}(\xi)\,d\mu(t)=0
 \quad(\xi\ne0),\qquad
 \lambda(t)=t/\sqrt{1-t^2},                                 \tag{4}
$$
as a distribution, with the integral over the open interval only. Take a dense countable subset of $D$ and extend to every $x\in D$ by continuity against frequency tests, using (1). Fix one such $e$ for which a positive measure of slices are not functions of any one coordinate. Write
$$
 B(w)=\int e^{i\lambda(t)w}\widehat H_{e,t}\,d\mu(t)
$$
as a distribution on nonzero frequencies. It is holomorphic on $|\operatorname{Im}w|<c$ by (1), with uniform finite order bounds on compact subsets.

The union of its frequency supports over this strip contains two linearly independent vectors. Otherwise every frequency test off some fixed line gives a finite complex measure in $\lambda$ with Fourier transform zero. By uniqueness and injectivity of $\lambda$, the test pairs to zero against $\widehat H_{e,t}$ for almost every $t$. A countable dense set of tests gives support on that line almost everywhere. The bounded-function argument at the end of Section 3 in every perpendicular direction contradicts the slice choice. Choose small bounded open balls $U_1,U_2$ around the two frequencies, away from zero and with all pairs of directions uniformly transverse. Neither restriction of $B$ is identically zero.

### Interpolating with moving nodes

Fix a bounded portion of $D$ and partition it into finitely many pieces of diameter at most $\delta$, where $\delta$ is so small that $\delta |\xi|<c/32$ throughout both balls. For one such piece $E$ choose $x_0\in E$. Translate it by $-x_0$ and multiply the integrand defining $B$ by $\exp(i\lambda(t)\xi\cdot x_0')$. Write $\widetilde B$ for this modified family. Its bounds still hold on smaller strips by (1), since differentiation in $\xi$ costs only powers of $\lambda$. It is still nonzero on both balls by the same uniqueness argument, cancelling the phase at fixed $t$.

Fix either ball $U$. For every sufficiently large $N$ there must exist a $\xi_*\in U$ for which
$$
 \{\xi_*\cdot(x'-x_0'):x\in E\}
$$
does not contain $N$ points separated by at least $N^{-4}$. To prove this, suppose instead that for arbitrarily large $N$ every $\xi_*\in U$ admits such points. Select the $N$ corresponding vectors and write their linear forms as $u_j(\xi)=\xi\cdot(x_j'-x_0')$. They remain distinct in the ball of radius $N^{-4}/(4(1+\delta))$ about $\xi_*$ within $U$.

There, for $|w|<c/16$, we have the distribution identity
$$
 \widetilde B(w)=\frac1{2\pi i}\int_{|\zeta|=c/2}
 \frac{\widetilde B(\zeta)}{\zeta-w}
 \prod_{j=1}^N\frac{w-u_j(\xi)}{\zeta-u_j(\xi)}\,d\zeta .           \tag{5}
$$
Indeed apply the ordinary holomorphic interpolation remainder formula to $e^{i\lambda w}$ before integration. Each interpolation term vanishes by (4) multiplied by the corresponding smooth Lagrange coefficient. This works even though the nodes depend on frequency. All operations can be tested against smooth compactly supported functions in the small ball using (1). No estimates on the Lagrange coefficients are needed.

Every factor in the product has modulus at most $1/5$ since $|u_j|<c/32$. Derivatives of each factor up to any fixed order are uniformly bounded. The product through derivative order $L$ is therefore bounded by $C_L(1+N)^L5^{-N}$ for fixed $L$. For any test compactly supported in $U$, split it by a smooth partition at the indicated scale. This costs only polynomial factors in $N$ in the number of pieces and all derivatives through the common distribution order. For example use a grid of mesh a fixed dimension-dependent fraction of the radius, with translates of a rescaled smooth bump divided by their sum. The support stays away from the boundary of $U$ for large $N$. Formula (5) on each piece thus forces the pairing with $\widetilde B(w)$ to vanish as $N$ grows. Holomorphic uniqueness gives zero on the whole strip, a contradiction.

A maximal separated subset at the resulting frequency gives a cover by at most $N$ intervals of radius $N^{-4}$. Doing this in both balls puts $E$ in at most $N^2$ intersections of transverse slabs of widths $O(N^{-4})$ in the original $x$ space. Summing over the fixed number of pieces proves the boundary assertion with $O(N^2)$ intersections, equivalently the stated version by decreasing $N$ by a fixed factor.

## 5. Why the boundary condition is impossible

A finite union of such exceptional sets cannot separate the space. Indeed inside any bounded ball each slab intersection in the cover has volume $O(N^{-8})$, so these sets have measure zero. Given two points outside the closed separating set in a ball, connect each to a random uniformly chosen intermediate point in the same ball. For either fixed endpoint at positive distance from the closed set, a segment hitting the set has parameter bounded below by a positive constant measured from that endpoint on the unit time interval. Discretize this interval at mesh $N^{-4}$. The segment at a nearby grid time then hits one of the slab intersections enlarged by a constant factor in width. At each of these times the random point on the segment has bounded density. A union bound costs $O(N^4 N^2 N^{-8})$, which tends to zero. Thus some broken segment avoids the closed set.

If $a_0=0$, suppose $g$ is not a grade-one ridge. Choose the central tail as in Section 2 with both signs of $f$ occurring on sets of positive slice measure. This additional property has probability tending to one by the same conditional variance argument. Take closures of the two sign sets after discarding the null set of $x$ where (2) fails to hold almost surely. They cover the space. By $L^1$ continuity their common boundary forces $R_g=0$ almost surely there, impossible by nonseparation. Hence $g$ is a grade-one ridge for almost every pair.

If $a_0\ne0$, replace $\mu,g$ by their negatives together if needed to make $a_0>0$ in (2), using these inequalities alone. We claim $f=g$ almost surely after this fixed orientation. First suppose neither sign is a grade-one ridge. If the state $(+,-)$ has positive probability, so does $(-,+)$ by oddness. Choose a tail satisfying both boundary assertions with both states of positive slice measure, by applying the slice approximation also to state indicators. Take closures of the four states as before. On the closure of $(+,-)$ we have $R_g\ge a_0$ and $R_f\le-a_0$. Intersection with $(-,+)$ is impossible. Intersection with $(-,-)$ forces $R_g=a_0$, and with $(+,+)$ forces $R_f=-a_0$, almost surely at every point of intersection. The closure of $(+,-)$ and the union of the other three closures would have to meet in a separating set, impossible by the covering estimates.

If $g$ is a grade-one ridge, choose that coordinate as the first by orthogonal invariance. The first response in (2) depends only on this scalar $x$ and a finite perpendicular Gaussian vector. If both signs of $f$ occur conditionally at $x$, this response must vanish almost surely for almost every such $x$. Average it under centered perpendicular Gaussians of growing variance, equivalent in each case to the original Gaussian. For each interior neighbor the translated univariate odd sign has expectation tending to zero since translation by $tx$ changes a Gaussian of diverging variance by vanishing total variation. Dominated convergence leaves $a_0g(x)\ne0$, impossible. Thus $f$ uses the very same scalar. Exchange the roles if only $f$ was initially known to be a ridge. Repeat the four-state argument in one dimension. The forced nonzero constants for interior responses are impossible by the same growing-variance average. A mismatched state would have closure disjoint from the other three, contradicting connectedness. This proves the claim in all cases.

The fixed orientation would make the original averaged correlation at one equal to $1$ or $-1$, whereas it is $1/K$. This excludes $a_0\ne0$.

Finally when $a_0=0$, condition $f$ on the grade-one coordinate of $g$. This preserves all correlation coefficients. For two odd one-coordinate tests bounded by one their linear and cubic coefficients satisfy $c_1-c_3\le 5/(3\pi)$. Here are details. Write $A=\mathbb E|Z|=\sqrt{2/\pi}$ for a standard normal $Z$, $x=\mathbb E[Z f(Z)]/A$, $u=\mathbb E[(3Z-Z^3)f(Z)]/A$, and $s,v$ for the other test. Then $c_1-c_3=A^2(xs-uv/6)$ by Hermite expansion. We have $|x|\le1$, $|3x-u|\le2$, and $|u|\le1+4e^{-3/2}<2$ by integrating the absolute moment. Change signs independently to take $u,v\ge0$ and bound the absolute score. Then $x,s\ge-2/3$. For the upper bound only $xs>5/6$ matters, so $x,s>2/3$. The bilinear expression $xs-(3x-2)(3s-2)/6$ is at most $5/6$ by checking the corners of $[2/3,1]^2$. For the lower bound $xs\ge0$ is immediate. For $x<0<s$, $-xs+uv/6\le-x+(3x+2)/3=2/3$, and likewise after exchange.

Averaging would give $1/K\le5/(3\pi)$, contradicting $1/K\ge2\log(1+\sqrt2)/\pi$. The latter follows by realizing the sine of $t\log(1+\sqrt2)$ by signed tensor powers (absolute coefficient sum one) and applying common random hyperplane signs. This completes the proof.
