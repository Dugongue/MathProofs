# Uniform screening for bounded microscopic profiles

Consider a joint microscopic limit $(u,\xi)$ of Euclidean fixed-count Lieb–Oxford optimizers as in [Conditional insertion](ConditionalInsertion.md). Here $u$ is the normalized cube root of the density and $\xi$ is the counting measure of the sampled points. Given $u$, its intensity is $u^3\,dy$. Write $\alpha=4C_{\rm LO}/3$ and use the anchored Coulomb potential $\Phi$ and insertion threshold $I=\inf_{y\notin\xi}(\Phi(y)+\alpha u(y))$ of [Limiting fields](LimitingFields.md). We also use $\xi$ for the point set.

**Theorem.** For almost every profile with $M=\|u\|_\infty<\infty$, almost every conditional configuration satisfies

$$
-\alpha u(y)\le \Phi(y)-I
\le cM+\sum_{a\in\xi}\frac{1_{\{|y-a|<r_0/M\}}}{|y-a|}
\qquad(y\notin\xi).
\tag{1}
$$

Here $c,r_0>0$ are universal, and distinct points have distance at least $4r_0/M$. In particular at most one summand is nonzero. The estimate yields uniform discrepancy bounds. With a positive global lower bound on $u$ it also gives a covering radius. No periodicity or translation invariance is assumed. This informal proof leaves open whether the profiles are constant or even globally bounded.

## The field near a point

Fix a bounded profile for which the conditional conclusions of the companion notes hold. All expectations below are conditional on this profile. Put $P=\Phi-I$. Then

$$
P\ge-\alpha u,\qquad
\Delta P=4\pi(u^3\,dy-\xi),\qquad
\lim_{y\to a}(P(y)-|y-a|^{-1})\le-\alpha u(a)
\quad(a\in\xi).
\tag{2}
$$

The last inequality follows from the one-point rearrangement bound. Also $\mathbb E P=-\mathbb E I\le0$ almost everywhere. Indeed the cutoff potentials have zero conditional mean by the intensity identity. The expected local supremum bounds for the differences of successive cutoffs in [Limiting fields](LimitingFields.md), summed by Tonelli, allow passage to the limit when paired with compactly supported tests for almost every profile. The threshold is integrable conditionally by the bounds there and $I\le\alpha u(0)$.

Since $u(0)=1$, we have $M>0$. Use coordinates $z=My$ and divide both $u$ and $P$ by $M$, sending the points to $Ma$. This preserves (2) and the conditional mean inequality. We work with $M=1$ until rescaling at the end. The local separation bound of [Gradient moments](GradientMoments.md) applies with uniform data on every fixed-radius ball. It passes to the limit under locally uniform profile and vague point convergence by testing on slightly larger balls, then using a countable cover. Thus we can choose $0<r_0<1$ so distinct points are separated by at least $4r_0$.

For $a\in\xi$ set $p_a(y)=P(y)-|y-a|^{-1}$, using the regular value at $a$. On $B_{2r_0}(a)$ this continuous function has $\Delta p_a=4\pi u^3\le4\pi$ and $p_a(a)\le0$. Applying the mean-value inequality to $p_a(y)-(2\pi/3)|y-a|^2$ gives

$$
\frac{1}{|B_{2r_0}|}\int_{B_{2r_0}(a)}(P+\alpha)
\le \alpha+\frac{3}{4r_0}+\frac{2\pi}{3}(2r_0)^2.
$$

The nonnegative function $P+\alpha$ is subharmonic off the points. On the sphere of radius $r_0$ about $a$, use its mean-value inequality on balls of radius $r_0/2$ and the preceding integral bound. This gives $P\le B-1$ there for a universal $B>1$. Since $p_a$ is subharmonic even at $a$, the maximum principle gives $P(y)\le B+|y-a|^{-1}$ in the punctured ball of radius $r_0$.

## The exterior bound

Define $h=(P-B)_+$ outside the union of these balls and set $h=0$ inside. The strict gap on each boundary sphere and local finiteness make this a continuous patch. By convex truncation of the subharmonic function outside the balls,

$$
\Delta h\ge4\pi u^3\,1_{\{h>0\}}
$$

in distributions. Moreover $0\le h\le P+\alpha u$ almost everywhere, so $\mathbb E h\le\alpha u$. Almost surely $\sup h$ is finite. Indeed for every $y$, for all sufficiently large integers $R$ the ball $B_{R/2}(y)$ is contained in $B_R(0)$. The mean-value inequality gives the common upper bound

$$
\sup_y h(y)\le 8\liminf_{R\to\infty}\frac1{|B_R|}\int_{B_R(0)}h.
$$

The expectation of the right side is at most $8\alpha$ by Fatou's lemma.

For each integer $K\ge1$ set $w_K(y)=\mathbb E[h(y)1_{\{\sup h\le K\}}]$. This is bounded, nonnegative and at most $\alpha u$ almost everywhere. Integrating the distributional inequality on the indicated event yields

$$
\Delta w_K\ge \frac{4\pi}{K}u^3 w_K
\ge \frac{4\pi}{K\alpha^3}w_K^4.
$$

There is no nonzero bounded nonnegative entire function satisfying this inequality. To see this, mollify with a nonnegative smooth probability kernel. Jensen's inequality preserves the inequality. If the mollification is positive at one point, its spherical means about that point are nondecreasing and their radial Laplacian is bounded below by a positive constant by Jensen's inequality again. Integration forces at least quadratic growth, contradicting boundedness. Hence $w_K=0$ for every $K$. Exhausting the events and using continuity gives $h\equiv0$ almost surely. This proves the exterior bound. Restoring the original scale gives (1).

## Discrepancy and covering

For $\eta\in C_c^2(\mathbb R^3)$, integrate (2) against $\eta$ and use (1). The integral of $1/|z|$ on a ball of radius $r_0/M$ is $2\pi r_0^2/M^2$. Thus

$$
\left|\int \eta\,(d\xi-u^3dy)\right|
\le cM\|\Delta\eta\|_1
+cM^{-2}\sum_{a\in\xi}
\sup_{B_{r_0/M}(a)}|\Delta\eta|.
$$

For $\eta((\cdot-y)/R)$ with fixed $\eta$, $R\ge1/M$, this is at most $c_\eta MR$ uniformly in the center. Indeed the first norm scales by $R$ and separation bounds the number of contributing points by $O_\eta((MR)^3)$, each supremum being $O_\eta(R^{-2})$.

For ordinary balls we obtain

$$
\left|\xi(B_R(y))-\int_{B_R(y)}u^3\right|\le c(MR)^2
\qquad(R\ge1/M).
$$

Convolve the indicator with a smooth probability kernel supported in a ball of radius $1/(4M)$, scaling a fixed kernel. The Laplacian is $O(M^2)$ on a boundary layer of volume $O(R^2/M)$ and vanishes elsewhere. Separation bounds the point count in the layer enlarged by $r_0/M$ by $O((MR)^2)$. This proves the bound for the smoothed test and controls the point count error from smoothing. The density error has the same bound since $u^3\le M^3$.

Finally suppose $m=\inf u>0$. If $B_r(y)$ is empty and $r\ge2r_0/M$, then $\Delta P\ge4\pi m^3$ throughout the ball. Its spherical mean at radius $r/2$ exceeds its central value by at least $(2\pi/3)m^3(r/2)^2$. Every point on that sphere is at least $r_0/M$ from the configuration, so (1) bounds this difference above by $cM$. Smaller radii obey the same resulting estimate since $m\le M$. The covering radius is therefore at most $c\sqrt{M/m^3}$.
