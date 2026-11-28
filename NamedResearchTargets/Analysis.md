# Two fourth-moment deficit conjectures in Khinchin inequalities

Section 4 of Jakimiuk, Tang and Tkocz's *Khinchin inequalities for uniforms on spheres with a deficit* asks for a deficit of order \(\sum_i a_i^4\) in the reverse comparison with the Gaussian for \(d\ge3\) and \(0<p<2\). It also asks for a corresponding Gaussian deficit for Rademacher signs above \(p=2\). Jakimiuk's earlier theorem already supplies the latter for \(p\ge3\). The two statements below cover the full requested spherical range and the remaining Rademacher range \(2<p<3\). [Jakimiuk–Tang–Tkocz, §4](https://doi.org/10.1007/s00209-026-04016-5) · [Jakimiuk, Bernoulli 32 (2026)](https://doi.org/10.3150/25-BEJ1965)

In both results, the real coefficients satisfy \(\sum_i a_i^2=1\), and we write \(Q=\sum_i a_i^4\), \(M=\max_i a_i^2\).

**Theorem A.** Let \(U_i\) be independent uniform points on the unit sphere in \(\mathbb R^d\), let \(G_d\sim N(0,I_d/d)\), and fix \(d\ge3,\ 0<p<2\). There are positive constants depending only on \(p,d\) such that
\[
c_{p,d}Q\ \le\ \mathbb E\left|\sum_i a_iU_i\right|^p-\mathbb E|G_d|^p
\ \le\ C_{p,d}Q .
\tag{1}
\]
Along every sequence with \(M\to0\), the gap divided by \(Q\) tends to
\[
\frac{p(2-p)}{4(d+2)}\,\mathbb E|G_d|^p .
\tag{2}
\]
For every fixed \(p\in(0,2)\), if \(c_{p,d}^{\mathrm{opt}}\) is the best lower coefficient in (1), then
\[
\lim_{d\to\infty}d\,c_{p,d}^{\mathrm{opt}}=\frac{p(2-p)}4 .
\tag{2a}
\]

**Theorem B.** Let \(\varepsilon_i\) be independent Rademacher signs and \(Z\sim N(0,1)\). For every \(2<p<4\) there are positive constants depending only on \(p\) such that
\[
c_p Q\ \le\ \mathbb E|Z|^p-\mathbb E\left|\sum_i a_i\varepsilon_i\right|^p
\ \le\ C_p Q .
\tag{3}
\]
Along every sequence with \(M\to0\), the gap divided by \(Q\) tends to \(\frac{p(p-2)}{12}\mathbb E|Z|^p\). The established bounds for \(p\ge3\) together with (3) give the assertion for all \(p>2\). At \(p=2\), both moments are identically one.

## Spherical lower bound by replacing squared radii

First take \(d\ge4,\ 0<p<2\) or \(d=3,\ 1<p<2\). For \(f(x)=|x|^p\),
\[
\Delta^2 f=p(p+d-2)(p-2)(p+d-4)|x|^{p-4}
\]
as a distribution. The expression is locally integrable and the boundary terms on a sphere of radius \(r\) vanish as \(r\downarrow0\) because \(p+d-4>0\). Its sign is strictly negative. For \(d=3,\ p=1\), the corresponding identity is \(\Delta^2|x|=-8\pi\delta_0\), since \(\Delta |x|=2/|x|\) and \(\Delta(1/|x|)=-4\pi\delta_0\).

Replace the spherical summands by Gaussian summands one at a time. In a step with coefficient \(a\), let \(T\) denote the sum of all other, mixed, summands, and let \(J=|G_d|^2\), independent of \(T\) and of a unit sphere direction \(U\). Then \(\mathbb EJ=1\), and \(aG_d\) has the law of \(a\sqrt J\,U\). Let \(f_\epsilon\) be the convolution of \(f\) with a smooth nonnegative even probability density supported in the ball of radius \(\epsilon\). If \(H_\epsilon(x)=\mathbb E f_\epsilon(T+\sqrt{x}\,U)\), two applications of the spherical mean identity give
\[
H_\epsilon''(x)=\frac14\int_0^1\!\int_0^1 u^{d+1}v^{d-1}
\mathbb E\Delta^2 f_\epsilon(T+uv\sqrt{x}\,U)\,dv\,du .
\tag{4}
\]
The first identity follows by differentiating the mean in squared radius and using the divergence theorem. Substituting it again gives (4). The smoothing justifies both derivatives, because derivatives have polynomial growth and all positive moments of the mixed sum are finite. Thus \(H_\epsilon\) is concave.

In the locally integrable cases, \(-H_\epsilon''(x)\ge c_{p,d}>0\) on \(a^2/2\le x\le a^2\) for \(0<\epsilon\le1\). In fact, the integrand in \(-H_\epsilon''\) is a positive constant times the mean of \(|T+uv\sqrt{x}\,U+N_\epsilon|^{p-4}\) for an independent smoothing variable \(N_\epsilon\). Apply Jensen to the negative power \((p-4)/2\) of the squared norm, whose expectation is at most two since \(\mathbb E|T|^2=1-a^2\) and \(x\le a^2\).

On the fixed positive-probability event \(1/2\le J\le3/4\), the loss from the tangent line at \(a^2\) is therefore at least \(c_{p,d}a^4/32\), by Taylor's integral formula. It is nonnegative for the other \(J\) by concavity. The expected linear term vanishes. Passing to \(\epsilon\downarrow0\) by polynomial growth and dominated convergence gives a gain of at least \(c'_{p,d}a^4\) when the spherical moment is compared to its Gaussian replacement. Summing gives (1)'s lower bound in these ranges.

For the endpoint \(d=3,p=1\), proceed in nondecreasing order of \(a_i^2\) until the already replaced Gaussian squared coefficient mass first reaches \(1/10\). The preceding replacements are nonnegative by (4) and the delta identity. If reaching this threshold takes all summands, the largest coefficient \(a_{\max}\) satisfies \(a_{\max}^2>9/10\). Jensen conditioning on that summand gives \(\mathbb E|\sum_i a_iU_i|\ge |a_{\max}|\), strictly greater by a fixed amount than \(\mathbb E|G_3|=\sqrt{8/(3\pi)}\). This suffices since \(Q\le1\).

Otherwise the threshold-crossing coefficient has square at most \(1/2\), since one remaining coefficient is at least as large. The remaining squared mass is thus at least \(2/5\), and so is the fraction of \(Q\) still remaining. The latter follows by comparing the weighted averages of the squared coefficients on the removed and remaining indices. In every remaining replacement, \(T\) is the sum of a centered Gaussian of total variance between \(1/10\) and one and an independent spherical sum of second moment at most one. The sphere part has probability at least \(3/4\) to have norm at most two. On this event, for \(0\le x\le1\) and \(\epsilon\le1\), the Gaussian density at the negative of that sphere part plus the signed shifts from \(uv\sqrt{x}U\) and the smoothing variable is bounded below by a positive absolute constant, since the argument has norm at most four. Equation (4) and the delta identity therefore give \(-H_\epsilon''(x)\ge c>0\) on \([a^2/2,a^2]\) for every remaining step. The same Jensen error argument and the remaining fraction of \(Q\) prove the endpoint.

For the sharper dependence on large \(d\), put \(\delta=d^{-1/8}\) and repeat the locally integrable argument on the event \(|J-1|\le\delta\). Along the corresponding interval between \(a^2\) and \(a^2J\), the second moment in the Jensen estimate is at most \(1+\delta+\epsilon^2\). The exact coefficient in (4) after integrating the powers of \(u,v\) is
\[
K_{p,d}=\frac{p(2-p)(p+d-2)(p+d-4)}{4d(d+2)} .
\]
Thus the gain per step is at least
\[
\frac12 a^4 K_{p,d}(1+\delta+\epsilon^2)^{(p-4)/2}
\mathbb E[(J-1)^2\mathbf1_{\{|J-1|\le\delta\}}].
\]
For \(J=\chi_d^2/d\) we have \(\mathbb E(J-1)^2=2/d\) and \(\mathbb E(J-1)^4=12/d^2+48/d^3\). The discarded second moment is at most \(\delta^{-2}\mathbb E(J-1)^4=o(1/d)\). Passing to the unsmoothed quantities and summing gives \(\liminf_{d\to\infty}d\,c_{p,d}^{\mathrm{opt}}\ge p(2-p)/4\). The reverse bound comes from the diffuse limit (2), by taking flat coefficients as their number tends to infinity at each fixed \(d\), and then using \(\mathbb E|G_d|^p\to1\).

## Dimension three below the endpoint

In dimension three the first coordinate of \(U_i\) is uniform on \([-1,1]\). Rotational invariance implies that the spherical and Gaussian radial moments are respectively \(p+1\) times their first-coordinate absolute moments. Work with the coordinate distributions \(V_i\sim\operatorname{Unif}[-1,1]\) and \(Z/\sqrt3\).

For \(0<p<1\), the cosine integral representation of \(|x|^p\) and weighted arithmetic–geometric mean give
\[
\mathbb E\left|\sum_i a_i V_i\right|^p-\mathbb E|Z/\sqrt3|^p
\ge \sum_{a_i\ne0}a_i^2 D_p(a_i^{-2}),\qquad
D_p(s)=k_p\int_0^\infty
\left(e^{-t^2/6}-|\operatorname{sinc}(t/\sqrt{s})|^s\right)\frac{dt}{t^{p+1}},
\tag{5}
\]
where \(k_p>0\). Indeed the product of the coordinate characteristic functions is at most the weighted mean of their absolute values raised to the respective reciprocal weights. The strict integral inequalities of Chasapis, Gurushankar and Tkocz give \(D_p(s)>0\) on \(s\ge2\) for every \(0<p<1\), and on \(s\ge1\) for \(3/5<p<1\). These are their Theorems 5 and 6 with strictness at the left endpoint given by their Claims A and B. [Chasapis–Gurushankar–Tkocz, §§2 and 4](https://arxiv.org/pdf/2105.14079)

For each such \(p\), \(D_p(s)\ge c_p/s\) for large \(s\). On \(0<t<\pi\sqrt{s}\), the sinc power is at most the corresponding Gaussian by Euler's product for sine. On a fixed interval such as \([1,2]\), the fourth-order term of \(\log\operatorname{sinc}(u)=-u^2/6-u^4/180+O(u^6)\) gives a positive integrated difference of order \(1/s\). Beyond \(\pi\sqrt s\), the absolute sinc contribution is at most \(\pi^{-s}\int_{\pi\sqrt{s}}^\infty t^{-p-1}dt\), negligible. Also \(D_p(s)\) is continuous in \(s>0\) by locally uniform cancellation at zero and an integrable tail bound. Compactness therefore gives \(D_p(s)\ge c'_p/s\) on any of the strictly positive compact-to-infinite ranges just identified. In particular, (5) handles all coefficients if \(p>3/5\). When \(p\le3/5\), strict positivity at \(s=2\) extends to a short interval to its left. This handles all lists with \(M\le b_p\) for some \(b_p>1/2\).

For \(p\le3/5\) and \(M\ge b_p\), use the reflected strengthening in Theorem 21 of the same paper, applicable because \(p<0.69\). In its notation write \(\phi(x)=(1+x)^{p/2}\), \(\Phi(x)=2\phi(1)-\phi(2-x)\) on \(0\le x\le1\). Taking the largest coefficient out by homogeneity gives the lower bound
\[
\mathbb E\left|\sum_i a_iV_i\right|^p
\ge \mathbb E|Z/\sqrt3|^p M^{p/2}\Phi((1-M)/M).
\]
Strict concavity of \(\phi\) gives \(\Phi(x)-\phi(x)>0\) for \(x<1\). Its minimum on the compact interval \([0,(1-b_p)/b_p]\) is positive. Since \(M^{p/2}\phi((1-M)/M)=1\), this gives a fixed positive Gaussian gap in the heavy case and completes the lower bound. [Chasapis–Gurushankar–Tkocz, Theorem 21](https://arxiv.org/pdf/2105.14079)

## Missing Rademacher range

Write \(m_p=\mathbb E|Z|^p\) and fix \(2<p<4\). Use Haagerup's weighted Fourier envelope
\[
\mathbb E\left|\sum_i a_i\varepsilon_i\right|^p
\le \sum_{a_i\ne0} a_i^2 F_p(a_i^{-2}),\qquad
m_p-F_p(s)=k_p\int_0^\infty
\left(e^{-t^2/2}-|\cos(t/\sqrt{s})|^s\right)\frac{dt}{t^{p+1}},
\tag{6}
\]
with \(k_p>0\). The moment representation uses the kernel \(\cos(tx)-1+t^2x^2/2\) in this exponent range. Its identical constant and quadratic terms cancel between variance-one variables. The weighted product bound in (5) applies again. Haagerup's Lemmas 4.13–4.15 give \(F_p(s)<m_p\) for \(s\ge\sqrt2\). The strict form follows from the strictly increasing normalized central integral in the proof of Lemma 4.14, the decreasing tail integral, and their nonnegative difference at exponent two from Lemma 4.13. [Haagerup, §4](https://bibliotekanauki.pl/articles/1388864.pdf)

The difference \(m_p-F_p(s)\) is at least a positive constant times \(1/s\) for large \(s\). On \(0<t<\pi\sqrt{s}/2\), \(\cos(t/\sqrt{s})^s\le e^{-t^2/2}\), and on a fixed interval the fourth-order term of \(\log\cos u=-u^2/2-u^4/12+O(u^6)\) gives a gain of order \(1/s\). For the tail outside this first region,
\[
\int_{\pi\sqrt{s}/2}^\infty |\cos(t/\sqrt{s})|^s t^{-p-1}dt
\le C_p s^{-(p+1)/2}.
\tag{7}
\]
Indeed change variables \(t=\sqrt{s}u\), split the domain into the intervals of radius \(\pi/2\) about \(k\pi\), \(k\ge1\), and bound the integral of \(|\cos u|^s\) on each by a Gaussian integral of order \(s^{-1/2}\). The lower bounds on \(u\) on these intervals give a convergent sum of weights. The right side of (7) is \(o(1/s)\). Compactness and continuity now give \(m_p-F_p(s)\ge c_p/s\) for all \(s\ge\sqrt2\). Thus (6) gives (3)'s lower bound when \(M\le1/\sqrt2\).

When \(M>1/\sqrt2\), \(Q>1/2\), so \(\mathbb E|\sum_i a_i\varepsilon_i|^4=3-2Q<2\). Interpolation with the second moment gives the uniform upper bound \(2^{(p-2)/2}<m_p\), exactly the heavy-coefficient comparison in Haagerup's Lemma 4.6. The strict inequality follows from strict convexity of the gamma function and its equal values at \(3/2\) and \((1+p_0)/2<3/2\), with \(p_0\) Haagerup's lower-moment transition. This gives a fixed positive gap, and division by \(Q\le1\) proves the remaining lower bound.

## Exact diffuse asymptotics and global upper bounds

The following argument gives the upper bounds in (1) and (3) and sharp normalization in the diffuse limit. For a spherical sum, use its first-coordinate projection scaled to variance one. A single such projection \(X=\sqrt d\langle U,e_1\rangle\) has fourth moment \(3d/(d+2)\), so its characteristic function \(\chi\) obeys
\[
\log \chi(t)=-t^2/2-\kappa t^4+O(t^6),\qquad \kappa=\frac{1}{4(d+2)}
\]
near zero. For a Rademacher sign the same formula holds with \(\kappa=1/12\). Uniformly for \(|t|\le c/\sqrt M\) with fixed small \(c>0\), this yields
\[
0\le e^{-t^2/2}-\prod_i\chi(a_it)\le C Q t^4 e^{-t^2/2}.
\]
For fixed \(t\), the difference divided by \(Q\) tends to \(\kappa t^4e^{-t^2/2}\) as \(M\to0\), since \(\sum_i|a_i|^6\le M Q\). Dominated convergence applies on this expanding region with weight \(t^{-p-1}\).

For spherical projections, \(|\chi(t)|\le (1+c_0t^2)^{-s_0}\) for some \(c_0,s_0>0\). This follows from its variance-one Taylor expansion, strict modulus less than one for \(t\ne0\), and the polynomial decay of the sphere characteristic function. By concavity of \(x\mapsto\log(1+c_0t^2 x)\) on \([0,M]\), the product is at most \((1+c_0Mt^2)^{-s_0/M}\). Integrating beyond \(c/\sqrt M\) with weight \(t^{-p-1}\) gives \(O(M^{p/2}e^{-c'/M})=o(Q)\), since \(Q\ge M^2\).

For Rademacher sums the product of absolute cosines is at most \(\sum_i a_i^2|\cos(a_i t)|^{a_i^{-2}}\). For each nonzero \(a_i\), its term on \(c/\sqrt M\le t\le\pi/(2|a_i|)\) is bounded by \(e^{-t^2/2}\). Beyond its own first region the weighted integral has the bound \(C_p |a_i|^{p+1}\) from (7). The weighted sum of these last bounds is at most \(C_pM^{(p-1)/2}Q=o(Q)\). The Gaussian term itself has an exponentially small tail in both settings.

For \(0<p<2\), one integration by parts in the Gaussian cosine formula shows
\[
\frac{k_p\int_0^\infty e^{-t^2/2}t^{3-p}dt}{\mathbb E|Z|^p}=p(2-p).
\]
For \(2<p<4\), integrate the adjusted cosine formula twice to obtain \(p(p-2)\) in place of \(p(2-p)\). Combined with the local expansion and the tail bounds, these give the asserted diffuse limits. Passing from variance-one projections to the spherical radial moments preserves the relative normalization by the matching Gaussian moment, by rotational invariance. The diffuse limits bound the gap by a constant times \(Q\) for all sufficiently small \(M\). For the remaining \(M\), use \(Q\ge M^2\), the variance bound on the spherical \(p\)-th moment for \(p<2\), and the fixed Gaussian upper moment for the Rademacher gap. This proves the global upper bounds.

## Scope and prior results

- The earlier portfolio Hanner proof addresses exactly the Steinhaus range \(1<p<2\) left open in Jenkins and Tkocz §3.2. Their separate Rademacher many-function Hanner conjectures concern the curvature of a different functional. The two deficit theorems here leave that separate question open. [Jenkins–Tkocz, §3.2](https://arxiv.org/html/2207.09122v2#S3.SS2)
- The earlier bounded-noise LP result applies to arbitrary uniform convex-body perturbations, including cubes, and gives polynomial expected pivots. Its polynomial dependence on the number of rows differs from the polylogarithmic bounds for Gaussian perturbations. Dadush and Huiberts describe the open direction as a broader perturbation theory, including bounded noise. [Dadush–Huiberts, §§1.3 and 5](https://ir.cwi.nl/pub/27180/main.pdf)
- The \(d=2\) negative-moment question from the 2024 polydisc paper has a published-preprint solution by Rapaport, Tkocz and Wu. It is separate from the positive-moment stability conjectures proved here. [Rapaport–Tkocz–Wu](https://arxiv.org/abs/2512.09077)

Theorem A and the missing Rademacher range of Theorem B are complete informal proofs. They use strict prior sharp comparison estimates in dimension three and for Rademacher signs, with quantitative extraction and the stated new endpoint and asymptotic arguments. Priority for these stability proofs remains provisional. No Lean verification is claimed.
