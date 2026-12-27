# Microscopic limits of maximizing Lieb–Oxford densities

This informal note gives a weaker target than vanishing total gradient and a compactness alternative if the uniform gas conjecture fails. It uses the [stopped-plane estimates](GradientComparison.md), the [Neumann comparison](DensityBounds.md) and the [row Hessian bounds](RowHessians.md).

Let $C=C_{\rm LO}$ and $U=-e_{\rm UEG}$. For a finite-count law with summed density $\rho$, let $H$ denote its Euclidean gain, $g=\rho^{1/3}$ and $F=\int g^4$. Sample a point $x$ with probability $g(x)^4\,dx/F$ and form the random function

$$
u_x(z)=g(x+z/g(x))/g(x).
$$

Thus a unit distance in the new coordinates corresponds to a distance $1/g(x)$ in the original coordinates. All functions are taken modulo null sets. A maximizing sequence means $H/F\to C$. Assume the laws have compact support, allowing the support to grow along the sequence. This includes exact fixed-count optimizers by [Rosenzweig](https://arxiv.org/pdf/2608.17155) and [Di Marino and Lelotte](https://arxiv.org/pdf/2607.11440).

**Theorem.** Suppose $K/F$ is bounded along a maximizing sequence, where $K=\int|\nabla g|^2$. Then the laws of $u_x$ are tight in strong $L^4_{\rm loc}(\mathbb R^3)$. Every subsequential limit $\nu$ satisfies

$$
\nu\left\{u \mid \int_{\mathbb R^3}u^3=\infty\right\}=1,\qquad
(C-U)\,\nu\{u\equiv1\}=0.
$$

The only possible constant profile is one. Conversely if $C=U$ there exists such a sequence with $\nu$ concentrated on one. Thus **positive probability of a constant profile in a single limit suffices for equality**. We do not prove that positivity.

For exact fixed-count optimizers, along any subsequence with a limiting profile law, the following three assertions are equivalent.

1. The law is concentrated on one.
2. $K/F\to0$.
3. $\mathbb E M/F\to4\pi$ for the row semidefinite maximum of [Row Hessians](RowHessians.md).

## Compactness

Use the centered maximal operator $\mathcal M$ and define

$$
e(x)=\frac{(\mathcal M(|\nabla g|^{12/7})(x))^{7/12}}{g(x)^2}.
$$

The strong maximal inequality gives $\mathbb E_x e^2\le cK/F$. Sobolev–Poincaré and telescoping ball averages at a Lebesgue point, as in [Gradient comparison](GradientComparison.md), give simultaneously at all radii

$$
\left(\frac1{|B_R|}\int_{B_R}|u_x-1|^4\right)^{1/4}\le c R e(x). \tag{1}
$$

To gain compactness at the critical exponent in (1), also use

$$
q(x)=\sup_{s>0}\frac{\int_{B_s(x)}|\nabla g|^2}{\int_{B_s(x)}g^4}.
$$

By the Besicovitch covering theorem for centered balls, $\Pr(q>L)\le cK/(LF)$. Indeed cover a bounded portion of the superlevel set with witnessing balls of bounded radii, extracting a cover of bounded multiplicity, and exhaust. In normalized coordinates $\int_{B_R}|\nabla u_x|^2\le q(x)\int_{B_R}u_x^4$. Except on arbitrarily small probability both $e,q$ are bounded by fixed constants. The resulting simultaneous local $H^1$ bounds give precompactness in $L^4_{\rm loc}$ by Rellich and a diagonal argument. For each large bound on $e$, the set satisfying (1) with that bound is closed in this topology. Passing to the limit and exhausting shows (1) with some finite constant almost surely. This excludes every constant other than one, and guarantees positive mass on a ball.

## A strict finite-mean gap

Write $C_{\rm gc}(M)$ for the supremum over random finite counts of mean at most $M$, allowing unbounded count support. We claim

$$
C_{\rm gc}(M)<C\qquad(0<M<\infty). \tag{2}
$$

The non-strict bound follows from the bounded-count replication argument of [Periodic optimizers](PeriodicOptimizers.md), then conditioning on counts at most $k$ and taking $k\to\infty$ by domination. Suppose equality and dilate a maximizing sequence to $F=1$. Its Hartree energies $D(\rho)$ are uniformly bounded by the one-particle bound $C_1 M^{2/3}$ and bounded away from zero since $D\ge H$. Hence after translations a fixed ball contains a fixed positive mass. Indeed the Hartree tail beyond distance $R$ is at most $M^2/(2R)$, and below distance $s$ it is $O(s^{1/2})$ by Young's inequality with the kernel in $L^2$. The middle part is at most $M\sup_y\int_{B_R(y)}\rho/(2s)$.

Take weak $L^{4/3}$ limits of densities and vague distributional limits of the point processes (counting measures with multiplicity). Tightness follows from the mean count bound by Markov and vague compactness on bounded-mass sets. The expected pair energies are uniformly bounded. On a ball of radius $R$ they control $\mathbb E[n_R(n_R-1)]/(4R)$, so local counts are uniformly integrable. Testing by continuous compactly supported functions identifies the limiting intensity with the nonzero weak limit. The limiting count has mean at most $M$, and the pair cost is lower semicontinuous by continuous compact cutoffs and truncation, subtracting the finite diagonal before removing the truncation.

The limit attains $C$. For a fixed ball and its complement, the interior deficit $CF_{\rm in}-H_{\rm in}$ is bounded by the total deficit plus the cross Hartree integral, since the exterior deficit and cross pair cost are nonnegative. The interior deficit is lower semicontinuous. Indeed the sphere has zero intensity, the restricted densities converge weakly, and the restricted Hartree form is continuous by the same small-distance estimate and bounded continuous kernel approximation on compact regions. The cross Hartree integral converges by the same argument and the uniform mass bound for the distant tail. Its limit tends to zero as the ball exhausts space since the limiting Hartree energy is finite. Passing first in the sequence and then in the radius gives zero deficit for the limiting law.

Let $m=\int\rho$ for that law. It is optimal among all finite-mean laws because it attains the universal bound. Insert one point with infinitesimal probability on any measurable subset of rows, using any bounded compactly supported insertion density. Differentiating $H-CF$ and using a countable collection of uniform rational balls yields for almost every row and almost every $y$

$$
\tfrac43 Cg(y)\ge (|\cdot|^{-1}*\rho)(y)-\sum_i |y-X_i|^{-1}.
$$

For a row of count $n<m$ choose an origin-centered ball containing density mass greater than $n$. The right side is then bounded below by a positive multiple of $1/|y|$ for all sufficiently large $|y|$, contradicting $g\in L^3$. Hence the count is at least its mean almost surely and is constant. This contradicts strict fixed-count monotonicity in [Rosenzweig](https://arxiv.org/pdf/2608.17155), proving (2).

## Ruling out finite microscopic mass

Let $\ell_m(x)$ denote the least centered radius enclosing mass $m$, with infinity if unavailable. For $0<\delta<M$, $r\ge2$ and $1<p<4/3$ put $A=\{x \mid \ell_\delta(x)<\infty,\ \ell_M(x)\ge r\ell_\delta(x)\}$. Then

$$
(C-C_{\rm gc}(M))\Pr(x\in A)
\le C-H/F+c_p\delta^{-1/3}r^{-(1-1/p)}. \tag{3}
$$

Use the dyadic-time plane cuts of [Gradient comparison](GradientComparison.md), freezing cells missing a fixed compact subset of $A$ or having mass at most $M$. Use closed cells for intersection tests. If the whole mass is at most $M$, the result is immediate. Otherwise the rule starts unambiguously on the bounded support, and a cell of small enough diameter has mass below $M$. Each terminal cell meeting the compact subset has bound $C_{\rm gc}(M)$, the others have bound $C$.

At any dyadic test where the cell at $x$ stays active, it has diameter $D$ and contains $y\in A$ with $D\ge\ell_M(y)\ge r\ell_\delta(y)$. The radius $D/r$ ball about $y$ contains mass at least $\delta$ and lies in $B_{2D}(x)$. Hölder gives

$$
\mathcal M(\rho^p)(x)\ge c_p\delta^p r^{3(p-1)}D^{-3p}.
$$

The exponential diameter tail and dyadic summation thus bound the expected stopping time by $c_p\delta^{-1/3}r^{-(1-1/p)}\mathcal M(\rho^p)(x)^{1/(3p)}$. Integrate against $\rho/2$ using Hölder and the strong maximal inequality at $4/(3p)>1$. This bounds the cut loss and proves (3) by inner regularity.

For fixed positive $\delta<M$ and fixed $s>0$, the open event $\int_{B_s}u^3>\delta,\ \int_{B_{rs}}u^3<M$ implies the event in (3) for the sampled profiles. By the open-set inequality for weak convergence its limiting probability is bounded by the right side of (3) with the deficit removed, divided by the strictly positive gap in (2). Let $r\to\infty$ and take a countable union over rational $\delta,M,s$. Since some ball has positive mass, finite total mass has probability zero.

## A positive fraction suffices

Fix $r\ge2$. By (2), eventually the total mass exceeds $r^3$. Use the original adaptive cuts with the radius enclosing $r^3$ from [Gradient comparison](GradientComparison.md). Define the open event

$$
E_r=\left\{u \mid \left(|B_r|^{-1}\int_{B_r}|u-1|^4\right)^{1/4}<\varepsilon_0 r^{-2}\right\}
$$

with a sufficiently small absolute $\varepsilon_0>0$. On this event the normalized mass radius lies between $r/4$ and $r$. Write $B$ for the terminal cell in normalized coordinates and $J$ for its face count. It lies inside $B_r$. The filler argument of the companion note gives

$$
(H_B-UF_B)_+\le c((1+J)^p r^2 + (\varepsilon_0 r^{-2})^2 r^5).
$$

Indeed the augmented density differs from one in $L^{4/3}$ by at most $c\varepsilon_0 r^{-2}r^{9/4}$ by Hölder. Here $p$ is the fixed face-count exponent of the filler construction. If $F_B<|B|/16$, the reverse triangle inequality gives $|B|\le c(\varepsilon_0 r^{-2})^4 r^3$, and the ordinary bound suffices. Otherwise divide by $F_B$. In either case the expected positive excess divided by $F_B$ is at most $c/r$ by the inverse-volume estimate (2) of the companion note. The ratio is unchanged by rescaling.

At all other sampled points use $H_B/F_B\le C$. Integrating these pointwise bounds against $g^4/F$ counts each cell's contribution with its correct weight, even if the event varies within a cell. Including the cut loss gives

$$
(C-U)\Pr(E_r)\le C-H/F+c/r. \tag{4}
$$

Pass to the subsequential limit by openness, then let $r\to\infty$, using $1\in E_r$ for every $r$. Conversely if $C=U$, the smoothed cube trials of [Gradient comparison](GradientComparison.md) have $K/F\to0$, so (1) forces convergence to one.

## Recovering gradient convergence from local flatness

For exact optimizers the only remaining implication is from concentration on the constant profile to matrix saturation. Use the dyadic functions $\theta_j$ of [Row Hessians](RowHessians.md), $f_j=g^2\theta_j(g)$, $t_j=A2^{-j}$ with $A>0$ fixed. Keep the translation error in that proof in exact form. With $L_t(z)=e^{-|z|^2/(2t^2)}/(t^2|z|)$ it gives

$$
4\pi F-\mathbb E M\le c A^{-2}F+
\tfrac12\sum_j\iint (f_j(x)-f_j(y))^2L_{t_j}(x-y)\,dx\,dy.
$$

By symmetry integrate only over $x$ where $f_j(x)\ne0$ and $f_j(x)\ge f_j(y)$, dropping the half. Then $g(x)t_j\in[A/2,2A]$ and at most three indices occur at each $x$. After $z=g(x)(y-x)$, divide the squared difference by $g(x)^4$. The result is bounded by $c\min(1,|u_x(z)-1|^2)$ since $s\mapsto s^2\theta_j(g(x)s)$ has uniformly bounded Lipschitz constant on this range of indices. Thus the normalized error is at most

$$
c\,\mathbb E_x\int \min(1,|u_x(z)-1|^2)
\frac{4e^{-|z|^2/(8A^2)}}{A^2|z|}\,dz .
$$

The integral defines a bounded continuous functional in local $L^4$ by truncating the integrable weight near zero and infinity. It tends to zero in expectation under the claimed convergence. Send $A\to\infty$ after taking the sequence limit. The row Hessian upper bound now gives $K/F\to0$. The converse follows by (1), and the matrix equivalence also follows directly from the two-sided estimates of the companion note.

The remaining possibility under a strict gap is a limiting law supported on nonconstant profiles with infinite total mass. None of these estimates excludes it.

