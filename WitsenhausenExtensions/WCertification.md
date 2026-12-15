# Certifying optimal Witsenhausen actions and a discontinuous choice on smooth priors

## Main results

Let $X$ be any real source with finite second moment and let the observation noise be independent standard normal. The weight $k>0$ multiplies squared effort directly. We consider global optimization over measurable controllers. Equality of policies means equality almost surely on the actual inputs.

* For any proposed first state $A$, two scalar optimal values give a certified upper bound on its squared distance to **every** optimal first state. Decreasing the perturbation to zero gives exactly the largest such distance. This test applies also to the single Gaussian problem.
* At fixed $k$, the source distributions with multiple optima form a $\sigma$-porous set in quadratic Wasserstein distance. There is an effective construction of arbitrarily close sources with a certified unique optimal pair. The conclusion about genericity in the full space of distributions gives no genericity conclusion on the one-dimensional curve of centered Gaussian laws.
* Already for equal mixtures of two Gaussians of fixed, positive variance there is a computable parameter at which two separated policies tie globally. Even deciding which of two separated ranges contains the action statistic of **some** optimizer cannot be done uniformly from arbitrary-precision real input. A fixed positive tolerance in cost still precludes continuous selection along the entire family.

The last result concerns uniform selection across sources. It leaves open the computability of one optimal policy at each individual computable source, and uniform selection on the single Gaussian family.

## 1. A common space for changing the source

Fix a probability space carrying $X$ and any auxiliary variables used to describe it. Let $V$ be an independent standard normal on an additional factor. All variables $H$ below are square integrable on the first space, without access to $V$. With $\|\cdot\|$ denoting the $L^2$ norm, write

$$
 R(H)=\inf_g \mathbb E(H-g(H+V))^2,\qquad
 J_{k,X}(H)=k\|H-X\|^2+R(H),\qquad
 M(k,X)=\inf_H J_{k,X}(H).
$$

The actual first action is $H-X$ and the second estimate is subtracted from $H$. The value is unchanged by allowing the larger class of $H$ above. In fact every global minimizer has the form $f(X)$. We record a compactness argument because this issue matters both for atoms and for our perturbations. The reduction is related to the distributional formulation of [Wu and Verdú](https://www.stat.yale.edu/~yw562/reprints/wasswitz.cdc11.pdf).

For any $H$ the best decoder $g_H$ is the conditional mean. Writing $p_H$ for the density of $H+V$ gives

$$
 g_H(y)=y+(\log p_H)'(y),\qquad
 |g_H(y)|\le 2|y|+\|H\|.
$$

Differentiate the Gaussian kernel for the first identity. For the second, the posterior second moment of $H-y$ is at most its prior second moment because the likelihood decreases in the squared residual. In particular equal posterior functions imply equal normalized output densities and, by Gaussian deconvolution, equal signal laws.

**Compactness lemma.** Every minimizing sequence of first states has a strongly convergent subsequence with a globally optimal limit, even in the larger class.

Indeed the norms of such a sequence $H_n$ are bounded by some $C$ by coercivity. Extract a weakly convergent subsequence of their laws by tightness. The limit law has second moment at most $C^2$. Gaussian convolutions and their derivatives converge locally uniformly, by weak convergence and bounded kernel derivatives. Thus the decoders $g_n$ converge locally uniformly to a continuous $g$ with the same linear bound. For these decoders define

$$
 Q_n(x,t)=k(t-x)^2+\mathbb E(t-g_n(t+V))^2,\qquad m_n(x)=\min_t Q_n(x,t).
$$

Use $Q,m$ for the limit. All minima exist. Comparison with $t=0$ gives $m_n(x)\le kx^2+D$ and $|t|\le 2|x|+\sqrt{D/k}$ for minimizing actions, with $D=8+2C^2$, also for the limit. The Gaussian tails and linear envelope give locally uniform convergence of $Q_n$ and $m_n$. Minimizing actions are ordered as $x$ increases, by adding the two optimality inequalities. Extremal choices are measurable, and the disjoint open spans between distinct extremal choices imply at most countably many tie inputs.

We have

$$
 M(k,X)\le \mathbb E m_n(X)\le J_{k,X}(H_n)\longrightarrow M(k,X).
$$

Dominated convergence gives $\mathbb E m(X)=M(k,X)$. Either extremal choice together with $g$ is therefore optimal. There cannot be a tie at an atom of $X$. Changing just that atom to another minimizing action would give a different signal law while $g$ would remain an optimal decoder for both. Each output has a strictly positive density, so the continuous posterior functions would agree everywhere, a contradiction.

The nonnegative gaps $D_n=Q_n(X,H_n)-m_n(X)$ converge to zero in $L^1$. Pass to a subsequence on which they vanish pointwise almost surely in the limit. Since $k|H_n-X|^2\le kX^2+D+D_n$, the states are pointwise bounded along that subsequence and their squares are uniformly integrable. Every pointwise cluster value minimizes $Q(X,\cdot)$, almost surely uniquely. This proves strong convergence to a function of $X$ and the lemma. Applying the argument to a constant optimal sequence proves the assertion about all minimizers.

Strong convergence of signals also gives strong convergence of the realized posterior means. The same local convergence of decoders gives convergence in probability on the coupled run, and the linear bound gives uniform integrability of the squares. For a quantitative version one may use *Sharp stability of Gaussian estimates and finite changes of Witsenhausen policies*. For a policy with excess loss $e$, the squared distance of its realized estimate to its own posterior mean is at most $e$ by orthogonal projection.

**Effective inputs.** We use computable positive weights and $L^2$ names of sources and proposals, for example rational step approximations on the uniform unit interval with certified errors. Only their joint law is needed. For source distributions one may use quantiles on that interval. Their $L^2$ distance is $W_2$ by monotone matching. Finite rational approximations in $W_2$ therefore give $L^2$ names.

Here is a direct value procedure. For any coupling, the triangle inequality applied to the two loss components gives

$$
 |\sqrt{M(k,X)}-\sqrt{M(k,Y)}|\le\sqrt{k}\|X-Y\|.
$$

Approximate $X$ by a finite rational source. On a finite source with positive masses $p_i$, the compactness lemma allows one state $t_i$ per atom and comparison with zero gives $|t_i|\le 2\|X\|/\sqrt{p_i}$. On any larger rational box the posterior is a ratio of finite Gaussian sums and lies within the largest absolute state bound. To compute the risk uniformly, truncate the noise using this bound, then use compact quadrature. On the remaining box the denominator is bounded below by the smallest Gaussian kernel there, and derivatives have computable bounds by differentiation. A finite mesh also minimizes the resulting continuous cost to arbitrary precision. Thus $M$ is computable. Dense enumeration of simple states and evaluation of their risks gives a state within any prescribed positive cost tolerance. These arguments need no decision about ties.

## 2. An exact test for a ball containing every optimal first state

For a proposal $A$ and $0<a<k$ define

$$
 X_a=\frac{kX-aA}{k-a},\qquad
 B_a(A)=\frac{M(k,X)-M(k-a,X_a)}{a}
             +\frac{k}{k-a}\|X-A\|^2 .
$$

**Theorem 1.** Let $\mathcal O$ be the set of optimal first states for $(k,X)$. Then

$$
 \|H-A\|^2\le B_a(A)+\frac{J_{k,X}(H)-M(k,X)}a,\qquad
 \lim_{a\downarrow0} B_a(A)=\max_{F\in\mathcal O}\|F-A\|^2 .
 \tag{1}
$$

The upper bounds $B_a(A)$ decrease weakly as $a$ decreases. In particular the strict inclusion of $\mathcal O$ in an open ball of computable center and positive rational radius is semidecidable. The center need not be an admissible policy.

**Proof.** Completing the square gives

$$
 J_{k,X}(H)-a\|H-A\|^2=J_{k-a,X_a}(H)-\frac{ka}{k-a}\|X-A\|^2.
$$

Consequently $B_a(A)$ is exactly the supremum over $H$ of $\|H-A\|^2-(J_{k,X}(H)-M(k,X))/a$. This proves the inequality and monotonicity. A maximizing $H_a$ exists by the lemma for $(k-a,X_a)$. For $a<k/2$ its norm is bounded by $2\|X_a\|$, uniformly bounded. Its original excess is at most $a\|H_a-A\|^2$ since the supremum is nonnegative. Along any sequence $a\downarrow0$ take a strongly converging subsequence with limit $F\in\mathcal O$. The upper limit along it is at most $\|F-A\|^2$. Testing each member of $\mathcal O$ in the supremum gives the reverse bound. The maximum exists by compactness. This proves (1).

To certify inclusion in a ball of radius $r$, try $a=k2^{-j}$, $j\ge1$, with increasing precision in parallel, accepting when the upper enclosure for $B_a(A)$ is below $r^2$. Compactness and (1) prove completeness for strict inclusion. A single successful test also bounds all policies of known excess. For example, if $B_a(A)<r^2$ and $e\le ar^2$, then every state of excess at most $e$ lies within $\sqrt{2}r$ of $A$.

Searching simultaneously over dense simple centers yields arbitrary accuracy exactly when the optimizer is unique. For a unique optimum, centers of certified radius $2^{-j}$ compute that first state, and simple-state posterior evaluation and the quantitative posterior estimate compute the second action. For several optima the infimum of certified radii is the radius of the smallest enclosing ball, at least half the diameter. No conclusion about the difficulty of selecting just one member follows from this lower bound.

## 3. Robust uniqueness near every source

**Theorem 2.** Fix $k$. In the space of source laws with metric $W_2$, the laws admitting optimal first states a distance at least $\epsilon>0$ apart form a porous set on each norm bounded piece. Specifically, for $\|X\|\le L$ with $L\ge1$, every ball of radius $0<r\le1$ about that law contains a ball of radius

$$
 b=\frac{r\min(1,\epsilon)}{128 L}
$$

on which every pair of optimal first states is less than $\epsilon$ apart. For computable data the inner ball can be produced effectively, with a single approximate center for all its optimal states on the quantile coupling.

**Proof.** Use quantiles, set $\tau=\min(1,\epsilon)$ and $a=kr/(16L)$. Find a simple state $A$ within $\eta=a\tau^2/64$ of the infimum of

$$
 P(H)=J_{k,X}(H)-a\|H\|^2.
$$

This uses the preceding completion with proposal zero. We can take $A$ nondecreasing by sorting the simple state. This leaves its law fixed and increases or preserves $\mathbb E XA$ by monotone matching. Comparing against zero gives $(k-a)\|A\|^2\le 2kL\|A\|+\eta$, hence $\|A\|\le 3L$.

Set $Y=X+aA/k$, still a quantile, with $\|Y-X\|\le 3r/16$. For every state $H$,

$$
 J_{k,Y}(H)-J_{k,Y}(A)=P(H)-P(A)+a\|H-A\|^2.
$$

For a quantile $Z$ within $b$ of $Y$ and any $H$ of excess at most $e$ for $(k,Z)$, put $d=\|H-A\|$. Comparing with $A$ in the enlarged class gives

$$
 ad^2\le \eta+e+2kbd,\qquad
 d\le \frac{2kb}{a}+\sqrt{\frac{\eta+e}{a}} .
 \tag{2}
$$

For $e=0$ this is at most $3\tau/8$. Thus even the closed inner ball has the required property. With an exact minimizer in place of $A$, the identity at $Y$ gives a global quadratic growth bound $a\|H-A\|^2$ and unique optimality.

Taking $\epsilon=1/n$ and bounded norm pieces gives the claimed countable union of porous exceptional sets. Iterating the construction inside successive closed inner balls with $\epsilon=2^{-j}$ gives a computable nearby law with a unique optimum for any computable starting law and prescribed positive neighborhood. One fixed $L$ larger than the original norm plus two suffices for the iteration. The radii shrink geometrically, and (2) supplies both a computable name for the unique first state and an explicit conversion from excess to distance there. The sources are changed during this construction.

**Continuity at a specified source.** A choice of optimal states over the entire space of laws can be continuous at a given law, in quantile coordinates, if and only if that law has a unique optimum. Indeed if the optimum is unique then any sequence of optimizers at approaching sources minimizes asymptotically at the limiting source by the square-root inequality, also valid with a fixed state. The compactness lemma forces convergence.

Conversely suppose $F\ne G$ are optimal. Choose a bounded Lipschitz function $d$ with $\langle d(X),F-G\rangle\ne0$ by density in $L^2$ of the source law. Put $D=d(X)$. For small $t>0$, $X\pm tD$ are quantiles since $x\mapsto x\pm t d(x)$ is increasing. If $H_t$ is any optimizer for $X+tD$, comparison against any $H\in\mathcal O$ gives

$$
 2kt\langle D,H_t-H\rangle\ge J_{k,X}(H_t)-M(k,X)\ge0.
$$

Every cluster limit therefore maximizes $\langle D,H\rangle$ over $\mathcal O$. The opposite perturbation forces minimization. These requirements are disjoint, so no choice can be continuous at that law.

## 4. A computable transition on a family of smooth sources

Let $B$ be a fair random sign and $Z$ a standard normal independent of $B$, with $V$ independent of both. Set

$$
 X_s=sB+\delta Z,\qquad 0\le s\le10,\qquad \delta=10^{-6},\qquad k=10^{-4}.
$$

Only $X_s$ is observed by the first controller. Each law has an everywhere positive analytic density. Write $T(H)=\mathbb E[BH]$.

**Theorem 3.** There is a unique computable $s_*\in(0,10)$ with the following properties.

* For $s<s_*$ every optimal first state satisfies $T(H)<3/5$.
* For $s>s_*$ every optimal first state satisfies $T(H)>4/5$.
* At $s_*$ both types are optimal, with first states more than $1/5$ apart in $L^2$.
* For every $s$, even a state of excess at most $10^{-8}$ must avoid the closed interval $[3/5,4/5]$ in this statistic.

In particular there is no continuous choice even of policies with excess at most $10^{-8}$ over the entire interval on the common space. This last assertion is about a continuously varying policy. Computing some near minimizer separately for each input name allows discontinuities.

### 4.1. Separation

Write $m_s=M(k,sB)\le ks^2\le1/100$. For any $H$ of excess at most $\xi=10^{-8}$ under $X_s$, the square-root inequality gives

$$
 \sqrt{J_{k,sB}(H)}
 \le\sqrt{(\sqrt{m_s}+c)^2+\xi}+c,\qquad c=\sqrt{k}\,\delta=10^{-8}.
$$

Squaring and using $\sqrt{m_s}\le1/10$ gives $J_{k,sB}(H)<m_s+2\cdot10^{-8}$.

Draw $A_+,A_-$ independently from the two conditional laws of $H$ given the respective signs. Set $D=(A_++A_-)/2$ and $L=(A_+-A_-)/2$. With an independent fair sign, the random pair reproduces the joint law of the sign and its state. Allowing the decoder to know this pair can only lower its loss. Writing $r(l)=R(lB)$ for real $l$ gives

$$
 J_{k,sB}(H)\ge
 \mathbb E\left[kD^2+k(L-s)^2+r(L)\right]
 \ge m_s + k\mathbb E D^2 .
$$

Translation by the known $D$ has no estimation cost. The last bound holds even at $s=0$ by the enlarged-space formulation. Independence gives

$$
 \mathbb E L=T(H),\qquad
 \operatorname{Var}(L)=\operatorname{Var}(D)\le\mathbb E D^2<2\cdot 10^{-4}.
$$

Suppose $T(H)\in[3/5,4/5]$. Chebyshev gives probability at least $199/200$ to $L\in[2/5,1]$. For $l$ in this interval the conditional variance of $lB$ at posterior probability $p$ of a positive sign is $4l^2p(1-p)\ge 2l^2\min(p,1-p)$. The minimum sign error is $\Phi(-l)$ by the likelihood threshold at zero. Consequently

$$
 r(l)\ge 2l^2\Phi(-l)\ge 2(2/5)^2\Phi(-1) > 0.016.
$$

Indeed $\Phi(-1)>\int_1^2\phi(2)\,du>1/20$, with $\phi$ the standard normal density. Averaging gives a lower bound greater than $1/100+2\cdot10^{-8}$, a contradiction.

At $s=0$ the zero state gives cost $k\delta^2$. Thus any such near minimizer has $\|H\|\le\delta+\sqrt{\delta^2+\xi/k}<3/5$. At $s=10$ use the enlarged-space trial state $10B$ and decode by the sign of the observation. Its cost is at most $k\delta^2+400e^{-50}<10^{-14}$ by the Gaussian Chernoff bound. Hence $|T(H)-10|\le\|H-X_{10}\|<1/50$ for any such near minimizer. This proves the endpoint assertions.

### 4.2. Existence, uniqueness and computation of the transition

For $s<t$, adding the optimality inequalities of states $H_s,H_t$ at the two parameters gives $T(H_s)\le T(H_t)$. Both sets of parameters admitting a given type of optimizer are closed. Indeed subsequences of optimizers at converging parameters have further strongly converging subsequences optimal at the limit by the square-root comparison on the common space and the compactness lemma. The forbidden closed interval preserves each type in the limit. The two closed sets cover $[0,10]$ and both are nonempty. They must intersect, and ordering gives at most one point of intersection. Cauchy–Schwarz converts the strict gap in the statistic to the claimed distance.

There is no need to decide equality of optimal costs to compute $s_*$. The function

$$
 C(s)=\frac{k(s^2+\delta^2)-M(k,X_s)}{2k}
 =\sup_H\left(sT(H)+\delta\langle Z,H\rangle-\frac{k\|H\|^2+R(H)}{2k}\right)
$$

is convex and computable. The coupling of the sources is computable in $L^2$, for example by truncating a Gaussian quantile away from its endpoints and bounding its omitted second moment. At $s_*$ the two optimal states supply supporting lines of slopes below $3/5$ and above $4/5$. For $D_*(s)=C(s)-7s/10$ this yields

$$
 D_*(s)-D_*(s_*)\ge |s-s_*|/10.
$$

Every optimal slope has magnitude at most $2\|X_s\|<21$. Thus $D_*$ is 22-Lipschitz by comparison at the two endpoints of each chord. On a grid of spacing $h$ covering the interval, minimizing values with absolute errors at most $h$ locates $s_*$ within $240h$. This proves computability and finishes Theorem 3.

### 4.3. A finite-information obstruction

Supply $s$ by an oracle giving rational approximations with error at most $2^{-n}$ at precision $n$. Suppose a uniform procedure could approximate **some** optimal first state on the common $(B,Z)$ space to $L^2$ error below $1/20$. Then it could decide a valid side of $7/10$ for $T(H)$ by approximating the inner product, allowing an additional error below $1/40$. The test is also available for an $L^2$ policy description on the observed input, since

$$
 T(f(X_s))=\mathbb E[f(X_s)\tanh(sX_s/\delta^2)] .
$$

The bounded factor is computable in $L^2$ by the Gaussian mixture formula. If the first control is supplied instead of the state, add $X_s$.

At $s_*$ choose an input name whose answers are all strictly within the requested tolerances. A terminating test reads only finitely many answers. That same transcript is consistent with parameters on both sides of $s_*$. No answer is valid for both. This is the common-answer criterion for adaptive observations from *The real complexity of adaptive observation*, applied to a two-output decision. It rules out a uniform certified procedure even with arbitrary computation between queries. It also applies if only computable reals are promised, since the central name can be computable and the two alternative parameters can be rational. The argument permits different valid outputs on different names of one real.

The obstruction concerns **exact optimizers** approximated in action distance. For finite excess alone, a search over a dense family of admissible trials can succeed with different near minimizers on different names. The argument does not place the two-component mixture inside the single Gaussian model. Establishing an analogous transition, or proving unique optimality throughout the nonlinear single Gaussian region, would require further work.

## 5. Reproducible checks

The following Python 3 block uses only the standard library. It checks the square completions coefficient by coefficient via evaluation on a quadratic interpolation grid at several weights, the radius constants, and the separation inequalities using rational arithmetic. It uses $\pi<22/7$ and the exponential series. These are local checks of the argument.

~~~python
from fractions import Fraction as Q
from itertools import product
from math import factorial

for k in (Q(1,10000), Q(1,25), Q(7)):
    for a in (k/16, k/3, k*99/100):
        for x, h, u in product((-1,0,1), repeat=3):
            xa = (k*x-a*u)/(k-a)
            assert k*(h-x)**2-a*(h-u)**2 == (k-a)*(h-xa)**2-k*a*(x-u)**2/(k-a)
            y = x+a*u/k
            lhs = k*((h-y)**2-(u-y)**2)
            rhs = k*((h-x)**2-(u-x)**2)-a*(h*h-u*u)+a*(h-u)**2
            assert lhs == rhs
assert Q(2*16,128)+Q(1,8) == Q(3,8)
assert Q(3,16)+Q(1,128) < 1
k = Q(1,10000)
delta = Q(1,10**6)
xi = c = Q(1,10**8)
assert k*delta**2 == c*c
# Upper bound the square root after the first cost perturbation.
assert (Q(1,10)+c)**2+xi < Q(11,100)**2
gap = 2*c*Q(1,10)+2*c*c+xi+2*c*Q(11,100)
assert gap < 2*xi
assert 2*xi/k / Q(1,5)**2 == Q(1,200)
# Bound exp(2) from above with a geometric remainder.
exp2 = sum(Q(2**i,factorial(i)) for i in range(10))
exp2 += Q(2**10,factorial(10))/(1-Q(2,11))
assert exp2**2*Q(44,7) < 20**2
assert Q(199,200)*2*Q(2,5)**2*Q(1,20) > Q(1,100)+2*xi
assert delta**2+xi/k < (Q(3,5)-delta)**2
exp50_lo = sum(Q(50**i,factorial(i)) for i in range(51))
assert k*delta**2+400/exp50_lo < Q(1,10**14)
assert (Q(1,10**14)+xi)/k < Q(1,50)**2
print("Square completions, radii and transition bounds passed.")
~~~
