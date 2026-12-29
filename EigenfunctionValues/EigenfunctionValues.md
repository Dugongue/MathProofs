# Total variation and sparse tests for eigenfunction values

**Scope.** The Gaussian law in [ProofAtlas v36 status 12, rank 364](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json) is an interval probability conjecture about real eigenfunctions. The results below give a quantitative upgrade of that conclusion and equivalent tests on arbitrarily sparse frequencies. The convergence of the tests on generic negatively curved manifolds remains open here.

Let $M$ be any fixed connected closed smooth Riemannian manifold of positive dimension $d$, with normalized volume $\mu$. Let $f$ be a real eigenfunction, $\Delta f=-\lambda f$, $\lambda>0$, with $\int f^2\,d\mu=1$. Write

$$
P_f=f_*\mu,\qquad Q_f=f_*\big(\lambda^{-1}|\nabla f|^2\mu\big),\qquad \gamma=N(0,1).
$$

Both $P_f,Q_f$ are probabilities. Write $D_f$ for the Kolmogorov distance from $P_f$ to $\gamma$, the supremum of the absolute difference of their distribution functions. Total variation distance between probabilities is the supremum over measurable sets. For signed measures $\|\cdot\|_{\rm var}$ denotes the full variation norm.

## Theorem 1. The only possible singularity

If $P_{f_j}\Rightarrow P$ weakly, then $P$ is absolutely continuous off zero and

$$
\lim_j d_{\rm TV}(P_{f_j},P)=P(\{0\}).
\tag{1}
$$

In particular, for every $0<\epsilon<1/3$ there is a constant depending only on $M,\epsilon$ such that

$$
d_{\rm TV}(P_f,\gamma)\le C_{M,\epsilon}\,D_f^{1/3-\epsilon}.
\tag{2}
$$

Thus on a manifold where the conjectured distribution on intervals holds, it also holds uniformly over all Borel sets, even sets varying with the eigenfunction.

## Theorem 2. A common auxiliary distribution and sparse frequencies

Fix **any** sequence $t_m>0$ tending to zero, and any uniformly tight family of probability measures $\eta_j$ on the line. These measures may depend on the eigenfunctions. Define

$$
R_j(t)=\int_M e^{it f_j}\left(\frac{|\nabla f_j|^2}{\lambda_j}-1\right)d\mu,
\qquad
\widehat\eta_j(t)=\int e^{itx}\,d\eta_j(x).
$$

For a sequence of normalized eigenfunctions the following are equivalent.

1. $P_{f_j}\Rightarrow\gamma$.
2. $d_{\rm TV}(P_{f_j},\gamma)\to0$.
3. $\mathbb E_\mu\big|\mathbb E_\mu[|\nabla f_j|^2/\lambda_j\mid f_j]-1\big|\to0$.
4. $d_{\rm TV}(P_{f_j}*\eta_j,Q_{f_j}*\eta_j)\to0$.
5. $\displaystyle\sum_{m\ge1} 2^{-m}|\widehat\eta_j(t_m)R_j(t_m)|^2\to0$.

Condition 5 compares the value law with its energy-weighted version without using the target Gaussian in the test. For instance one may take $t_m=2^{-2^m}$ and $\eta_j=\delta_0$. No convergence or uniform bound on the fourth moments of the eigenfunctions is required.

## Uniform estimates away from zero

We first prove two estimates uniform in $\lambda$. Put $\nu=P_f$. For $a>0$ and every integer $r\ge2$,

$$
\nu(E)\le C_r(1+a^{-1/r})\sqrt{|E|/a}
\quad (E\subset\{|x|\ge a\}),
\tag{3}
$$

where $|E|$ is Lebesgue measure. Fix a smooth cutoff $\chi$ supported where $1\le |x|\le4$, with $0\le\chi\le1$, and let $\chi_a(x)=\chi(x/a)$. For translation by $h$,

$$
\|\tau_h(\chi_a\nu)-\chi_a\nu\|_{\rm var}
\le C_r(1+a^{-1/r})\sqrt{|h|/a}.
\tag{4}
$$

Constants can depend on the metric and the cutoff. We prove both by averaging along short geodesics.

### Selecting a direction

Take a random orthonormal frame with uniform base point and uniform frame conditional on the point. Put $U=f$ and $H_k=\lambda^{-1}\nabla^2 f(e_k,e_k)$ for its frame vectors. Since $\sum_k H_k=-U$, some $|H_k|\ge a/d$ whenever $|U|\ge a$. Take a smooth function $\eta$ with values between zero and one, vanishing for $|x|\le1/(2d)$ and equal to one for $|x|\ge1/d$. Define

$$
w_i=\frac{\eta(H_i/a)}{\max(1,\sum_k\eta(H_k/a))}.
$$

The sum of these weights is one on $|U|\ge a$.

For the $i$th term move the frame along the geodesic in direction $e_i$ by distance $s/\sqrt\lambda$, parallel transporting the entire frame, for $0\le s\le1$. This preserves frame measure for each $s$, by invariance of Liouville measure on the unit tangent bundle and preservation of the uniform orthogonal completion by parallel transport. Thus we may average each term along its own geodesic before taking expectation. Along it $U''(s)=H_i(s)$.

For fixed $r$, the random variable

$$
A=\max_{g=U,H_1,\ldots,H_d}\ \sup_{0\le s\le1}|g^{(r)}(s)|
$$

has bounded expectation independent of the eigenfunction. Indeed the derivatives of order $m$ are bounded respectively by the tensor norms of $\lambda^{-m/2}\nabla^m f$ and $\lambda^{-(m+2)/2}\nabla^{m+2} f$ at the transported point. Their spatial $L^2$ norms are bounded for fixed $m$. To see this, integration by parts for $\nabla^k f$ gives
$$
\|\nabla^{k+1} f\|_2^2\le
\lambda\|\nabla^k f\|_2^2+C_k\|\nabla^k f\|_2 \sum_{j\le k}\|\nabla^j f\|_2 .
$$
Commuting the rough Laplacian past the $k$ derivatives leaves only contractions of bounded curvature derivatives with derivatives of $f$ of orders at most $k$, by the covariant derivative commutator. Induct and use the positive first eigenvalue. Finally bound the supremum on the arc by the integral of the absolute values of the derivative of order $r$ and the next derivative, and use frame invariance.

### Controlling variation on the arc

Partition $[0,1]$ into $N$ equal intervals of length $\ell=1/N$, choosing $N$ the least positive integer with $A\ell^r\le a/(16d)$. Then $\mathbb EN\ll_r 1+a^{-1/r}$. On each interval each $g$ above has a Taylor polynomial $p_g$ of degree at most $r-1$ with

$$
|g-p_g|\le a/(16d),\qquad |g'-p_g'|\le a/(16d\ell).
$$

The total variation of every $\eta(H_k/a)$ and of $\chi_a(U)$ on the interval is $O_r(1)$. Indeed the derivative of either cutoff is bounded by $C|g'|/a$ and vanishes unless $|g|\le4a$. On the latter set $|p_g|\le5a$, and the integral of $|p_g'|$ there is at most $10ra$ by splitting the polynomial into monotonicity intervals. The derivative approximation contributes at most $a/(16d)$ to the integral. Sums, products and division by the bounded denominator separated from zero give $O_r(1)$ variation for $w_i$ and $w_i\chi_a(U)$.

Where $w_i$ is positive, $|p_{H_i}|>a/(3d)$. The latter set consists of $O_r(1)$ intervals, on each of which $U''=H_i$ has fixed sign and absolute value at least $a/(4d)$. All integrals carrying $w_i$ can therefore be restricted to these intervals.

### Two one-dimensional estimates

On any such interval the portion with $|U'|\le v$ has length at most $8dv/a$. Its complement consists of at most two intervals on which $U$ is monotone and $|U'|\ge v$. Consequently the time spent in $E$ is at most $8dv/a+2|E|/v$. Choosing $v=\sqrt{a|E|}$, or taking a limit for null sets, gives (3) after summing and averaging.

For (4), test against a continuous function $g$ with $|g|\le1$. The function $g(x+h)-g(x)$ has a primitive bounded by $|h|$, namely $\int_x^{x+h}g(u)\,du$. On the low derivative part estimate the weighted integral trivially. On each remaining interval integrate the primitive composed with $U$ by parts against the weight $w_i\chi_a(U)/U'$. This weight has supremum and variation $O_r(1/v)$, since $1/U'$ is monotone there. The bound is $O_r(v/a+|h|/v)$. Take $v=\sqrt{a|h|}$. The number of intervals costs $O_r(N)$ per direction. Averaging proves (4) by duality for finite Borel measures.

## From interval tests to total variation

Fix a smooth nonnegative mollifier $\rho$ of integral one supported in $[-1,1]$, and put $\rho_h(x)=h^{-1}\rho(x/h)$ for $h>0$. By (4) the variation error in replacing $\chi_a\nu$ by its convolution with $\rho_h$ is $O_r((1+a^{-1/r})\sqrt{h/a})$.

If $\nu_j\Rightarrow P$, at each fixed $a,h$ the mollified measures for $\chi_a\nu_j$ converge in variation to those for $\chi_a P$, by pointwise convergence and bounded convergence on a compact interval. The uniform error bound shows that $\chi_a\nu_j$ is Cauchy in variation, hence converges in that norm to $\chi_a P$. Thus $P$ is absolutely continuous off zero by (3), using cutoffs covering that open set. On each compact subinterval away from zero the restrictions converge in variation. Tails are uniformly small by the second moment bound. Each $\nu_j$ gives zero mass to zero by the nodal set theorem of [Logunov](https://arxiv.org/abs/1605.02587). In dimensions below three one can apply that theorem on the product with a flat torus of sufficient dimension, lifting $f$ constantly on the torus. For a set inside $[-a,a]$, the absolute difference of the two probabilities is at most the larger of $\nu_j([-a,a])$ and $P([-a,a])$, which tends to $P([-a,a])$ for fixed $a>0$. Now send $a$ down to zero. The reverse inequality follows by testing $\{0\}$, proving (1).

To prove (2), take the cutoff so its dyadic dilates sum to one off zero. For instance put $\chi(x)=\psi(x/2)-\psi(x)$ where $\psi$ is smooth, even, nonincreasing on the positive line, one on $[-1,1]$ and zero outside $[-2,2]$. Write $D=D_f$. Distribution function control gives

$$
\|(\chi_a(\nu-\gamma))*\rho_h\|_{\rm var}\ll D(1+a/h).
$$

Indeed for a bounded test of norm at most one, the convolved test has supremum at most one and derivative $O(1/h)$. Multiplication by $\chi_a$ produces a test of variation $O(1+a/h)$. Integrate by parts against the distribution function difference. The smoothing error for $\chi_a\gamma$ is $O(h)$, since the derivative of its density has bounded integral uniformly in $a$. Thus with $h=aD^{2/3}$,

$$
\|\chi_a(\nu-\gamma)\|_{\rm var}
\ll_r (1+a^{-1/r})D^{1/3}+aD^{2/3}.
$$

It suffices to consider small $D>0$. Sum over dyadic $D^{1/3}\le a\le D^{-1/6}$. The omitted inner region costs $O(D^{1/3}+D)$ by the Gaussian interval bound and the outer tail $O(D^{1/3})$ by the second moments. The sum is $O_r(D^{1/3}\log(1/D)+D^{1/3-1/(3r)}+D^{1/2})$. Taking $r$ sufficiently large proves (2).

## The conditional gradient test

Write $P=P_f$, $Q=Q_f$. Integration by parts gives

$$
\int g'(x)\,dQ(x)=\int xg(x)\,dP(x).
\tag{5}
$$

In particular $Q$ has density $q(x)=\int_{(x,\infty)}y\,dP(y)$. Indeed $P$ has mean zero, so the same formula is $-\int_{(-\infty,x]}y\,dP(y)$. This gives nonnegativity, and integrating on each half-line gives total mass $\int y^2\,dP(y)=1$. The density satisfies (5) by Fubini and (5) determines the measure by taking primitives of smooth compactly supported functions.

In fact $\|Q-\gamma\|_{\rm var}\ll D_f\log(e/D_f)$. To see it, for $t>0$ let $S_\pm(t)$ be $P\{\pm x>t\}-\gamma\{\pm x>t\}$. On each half-line the difference between $q(\pm t)$ and the Gaussian density is $tS_\pm(t)+\int_t^\infty S_\pm(v)\,dv$ almost everywhere. Thus the variation norm is bounded by $2\int_0^\infty t(|S_+|+|S_-|)\,dt$. The corresponding signed integral vanishes by equality of second moments. The negative parts are bounded by $\min(D_f,e^{-t^2/2})$. Splitting at $\sqrt{2\log(1/D_f)}$ proves the estimate.

The conditional discrepancy in Theorem 2 is exactly $\|Q_f-P_f\|_{\rm var}$ by the definition of conditional expectation. Weak convergence to the Gaussian gives $D_f\to0$ by continuity of the limit distribution function. Theorem 1 and the estimate on $Q$ now yield conditions 2 and 3. Convolution contracts variation, so 3 implies 4. Fourier testing and the summable weights give 5 from 4.

## Why arbitrarily sparse tests suffice

Assume condition 5. Uniform tightness gives $|\widehat\eta_j(t)|\ge1/2$ for all $j$ on some fixed neighborhood of zero. Indeed truncate at a common large radius and use $|e^{itx}-1|\le |tx|$ on the retained interval. Thus $R_j(t_m)\to0$ for every sufficiently large fixed $m$.

Take any subsequential weak limit $P$ of the value laws. Such limits exist by the uniform second moments. First moments are uniformly integrable, so for $\phi(t)=\int e^{itx}\,dP(x)$, equation (5) applied to the exponential and convergence of the residual give

$$
\phi'(t_m)+t_m\phi(t_m)=0
\tag{6}
$$

at all those frequencies. Even though the higher moments of the approximating laws may grow, (6) forces exponential integrability of $P$.

Indeed the real part of (6) gives
$$
\int x\sin(tx)\,dP(x)=t\int\cos(tx)\,dP(x)
$$
at $t=t_m$. Put $C_k(u)=\sum_{j<k}(-1)^ju^{2j}/(2j)!$ and $S_k(u)=\sum_{j<k}(-1)^j u^{2j+1}/(2j+1)!$. The signed remainder $(-1)^k(\cos u-C_k(u))$ is nonnegative and bounded above by $u^{2k}/(2k)!$ for $k\ge1$. For $k=1$ this is $0\le1-\cos u\le u^2/2$, and integration twice proves the next case. Its integral from zero to $u$ is $(-1)^k(\sin u-S_k(u))$, of the sign of $u$ and bounded in absolute value by $|u|^{2k+1}/(2k+1)!$.

Dividing by $t$ and using the finite second moment gives $\int x^2dP=1$. Inductively assume the standard Gaussian even moments through $2k$. The already matched moments give $\int xS_k(tx)\,dP=t\int C_k(tx)\,dP$. Subtract this identity, multiply by $(-1)^k$ and divide by $t^{2k+1}$. The left integrand is nonnegative and tends to $x^{2k+2}/(2k+1)!$, and the right integral tends to $\int x^{2k}\,dP/(2k)!$ by domination. Fatou first proves finiteness of the next even moment. Domination on both sides then gives

$$
\int x^{2k+2}\,dP=(2k+1)\int x^{2k}\,dP.
$$

Consequently $\int\cosh(Rx)\,dP=\exp(R^2/2)$ for every $R>0$ by monotone convergence. Now $\phi$ is entire. On each complex disk arbitrary derivatives under the integral are justified by $|x|^k e^{R|x|}\le k!e^{(R+1)|x|}$. The identity theorem extends (6) to all complex arguments, hence $\phi(t)=e^{-t^2/2}$ from $\phi(0)=1$. This proves condition 1 and completes Theorem 2.

Some control on the auxiliary measures is essential. On the standard circle, $f_j(x)=\sqrt2\cos(jx)$ all have the same bounded, non-Gaussian value law. Both value and energy laws are supported on $[-\sqrt2,\sqrt2]$. Convolution of each with uniform measure on $[-j,j]$ gives variation distance tending to zero between them, since translating this uniform measure by any bounded shift costs $O(1/j)$. Thus unrestricted auxiliary measures would destroy the criterion.

## Theorem 3. A criterion for an entire random eigenbasis

Take real subspaces of individual eigenspaces of positive eigenvalue on the fixed manifold, with dimensions $m\to\infty$. For any orthonormal basis $u_1,\ldots,u_m$ of such a subspace let

$$
V(x)=m^{-1}\sum_k u_k(x)^2,\qquad b=\int |V-1|\,d\mu.
$$

The diagonal function $V$ is independent of the chosen basis. For a Haar random real orthonormal basis $\mathcal B$ of the subspace, the following properties are equivalent along the sequence.

* $b\to0$.
* The first basis vector has Gaussian value law in the limit, weakly in probability.
* $\max_{f\in\mathcal B}d_{\rm TV}(P_f,\gamma)\to0$ in probability.

More precisely, with probability tending to one,

$$
\max_{f\in\mathcal B}d_{\rm TV}(P_f,\gamma)
\le C_{M,\epsilon}\left(b+(\log m/m)^{1/4}\right)^{1/3-\epsilon}.
\tag{7}
$$

At the same time, for every member of the basis,

$$
\int \left||\nabla f|^2/\lambda-1\right|\,d\mu
\ge 2(1-c_d)-o(1),\qquad c_d=\mathbb E|G_d|/\sqrt d<1,
\tag{8}
$$

where $G_d$ is a standard Gaussian vector in $\mathbf R^d$. Thus this family separates the conditional and unconditioned gradient tests. For example on the round two-sphere the full degree-$l$ eigenspaces have dimension $2l+1$ and constant normalized diagonal by rotational invariance. This example illustrates the distinction and imposes no conclusion on generic negatively curved metrics.

**Proof.** For a standard Gaussian vector $g$ in $\mathbf R^m$ write $F_g=m^{-1/2}\sum g_k u_k$. Then $F_g/\|F_g\|_2$ has the distribution of an individual member of $\mathcal B$. The norm $\|F_g\|_2=|g|/\sqrt m$ tends to one in probability. If that member has asymptotically Gaussian value law then $\mathbb E\int e^{iF_g}d\mu\to e^{-1/2}$ by bounded convergence in probability and Cauchy–Schwarz for the normalization error. This expectation equals $\int e^{-V/2}d\mu$. Since $\int Vd\mu=1$, subtract the tangent line to $v\mapsto e^{-v/2}$ at one. The nonnegative remainder is positive away from one and grows linearly at infinity. Its integral tending to zero implies $b\to0$.

Conversely the average law of $F_g$ is a mixture of centered normals of variance $V(x)$, with distribution function within $O(b)$ of the standard normal uniformly. Indeed on $|V-1|\le1/2$ the derivative in the variance of the normal distribution function is uniformly bounded, and the complementary set has measure at most $2b$.

We use the Gaussian concentration bound $\Pr(|H(g)-\mathbb EH(g)|>u)\le2\exp(-c u^2/L^2)$ for $L$-Lipschitz functions. For a quick proof take an independent copy $g'$ and rotate along $g_\theta=g\cos\theta+g'\sin\theta$, $0\le\theta\le\pi/2$. The derivative is an independent standard Gaussian at each fixed angle, independent of $g_\theta$. For smooth $H$, Jensen first in $g'$ and then in the normalized angle integral bounds the centered exponential moment at $t$ by $\exp(\pi^2 L^2 t^2/8)$, by integrating $\nabla H(g_\theta)\cdot g_\theta'$ along the arc. Smooth approximation and optimization give the bound.

Let $\delta=(A\log m/m)^{1/4}$ for a sufficiently large fixed $A$. On a grid of Gaussian quantiles with consecutive probabilities at most $\delta$, use upper and lower linear ramps of width $\delta$ to bound half-line indicators. Each integrated ramp of $F_g$ is $1/(\delta\sqrt m)$-Lipschitz in $g$ by orthonormality. Its expectation differs from the target distribution function at the threshold by $O(b+\delta)$. Concentration and a union bound over $O(1/\delta)$ thresholds give Kolmogorov error $O(b+\delta)$ except with probability $o(1/m)$, extending between thresholds by monotonicity. Also $|\|F_g\|_2-1|=O(\delta)$ with the same probability bound by concentration and $\mathbb E|\|F_g\|_2^2-1|\le\sqrt{2/m}$. Such a rescaling changes the target normal distribution function by $O(\delta)$ uniformly. A union bound over the $m$ marginally uniform vectors, with no independence assumption, and (2) prove (7).

Finally $H(g)=\int|\nabla F_g|/\sqrt\lambda\,d\mu$ is $1/\sqrt m$-Lipschitz by the energy identity. At each point the Gaussian vector $\nabla F_g/\sqrt\lambda$ has a covariance matrix of trace $w(x)$ with $\int w\,d\mu=1$. Its expected norm is at most $c_d\sqrt{w(x)}$. Indeed the expectation of the square root of the sum of independent squared normals weighted by the covariance eigenvalues is symmetric and concave in those eigenvalues, so averaging over permutations gives the bound. Hence $\mathbb EH\le c_d$, strictly below one by strict concavity applied to $|G_d|^2$. Concentration, normalization and the same union bound give $\int|\nabla f|/\sqrt\lambda\,d\mu\le c_d+o(1)$ for every basis vector. Apply $|v^2-1|\ge(v-1)^2$ to $v=|\nabla f|/\sqrt\lambda$ and integrate to obtain (8).

## Relation to the sources

* [Han](https://arxiv.org/abs/1511.01195) uses concentration for random eigenbases to study small-scale spatial mass. Theorem 3 concerns the law of the scalar value under volume sampling.
* [Meckes, Theorem 1](https://arxiv.org/abs/0705.1342) gives a sufficient condition from fluctuations of the full squared gradient. The conditional discrepancy in Theorem 2 can vanish even when the unconditioned fluctuations do not give a useful upper bound.
* [The GLn source, AnalyticNumberTheory.hasDerivAt_integral_mul_pow_mul_cexp](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/ForMathlib/Analysis/SpecialFunctions/GaussianMoments.lean#L10-L34) supplies the exponential domination argument for differentiating moments. [Science.Edgeworth.fejerKernel_eq](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/ForMathlib/Probability/Edgeworth/Proof/FejerKernel.lean#L8-L22) gives the initial positive cosine remainder in the form $2(1-\cos u)/u^2=\operatorname{sinc}^2(u/2)$. The sign argument above extends that input to all even orders before invoking analyticity.
* The common auxiliary measure in Theorem 2 has a moment analogue. Adding the same independent random variable to either of two laws preserves the first unequal moment whenever the relevant moments exist, by the binomial formula. Here the auxiliary distribution can vary and need have no moments at all. The local Fourier lower bound and the positivity argument handle those two changes.
