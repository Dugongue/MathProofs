# Atlas 452 · Finite support for a hidden subset in online matching

The target is the optimal worst-case expected fraction of a maximum matching on a fixed bipartite graph with uniformly ordered online vertices. We resolve an extremal question for a family of upper bounds. The optimum over all graphs remains open.

Write $\Psi(x)=x+(1-x)\log(1-x)$ on $[0,1]$ by continuity and $r=1-\exp(1-e)$. The known-law benchmark $r$ comes from [Chierichetti et al.](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2025.58) and [Dütting, Feldman and Molina (DFM)](https://arxiv.org/abs/2610.19866v2). We use DFM's known-law guarantee, exponential representation (Theorem 3.1) and hidden-subset example (Appendix J). See also the [three-pool construction and nested policy analysis](https://itsdavis.com/solved-conjectures/results/random-order-online-matching/). No numerical certificate is used here.

## The extremal question

Among $n$ offline labels hide a uniform set $H$ of size $\lfloor an\rfloor$, $0<a<1$. Independently conditional on $H$, each of $n$ requests is universal with probability $p$ or draws $j$ independent uniform neighbors in $H$ with probability $f_j$, for $j\ge1$. Reveal the type and draws at arrival. Put

$$
F(x)=\sum_{j\ge1}f_j x^j,\quad F(1)=1-p,\quad
c=1-a,\qquad d=F'(1)/a<\infty.
$$

Let $R$ be the limiting ratio of optimal expected online size with this information to expected offline size. Every such $R$ upper bounds the Atlas optimum. Indeed, shuffling the requests independently preserves the experiment, and a guarantee on every fixed graph averages to the same guarantee against the expected optimum. Extra information can only help.

**Theorem.** The infimum of $R$ is attained, and every minimizer uses finitely many degrees. More precisely, if $k$ is the number of interior maximizers of $F-a\Psi$, at most $2k+1$ degrees have positive mass. Even restricted to asymptotically perfect offline matching, the minimum is attained with finite support. The DFM scaled laws $F(x)=\Psi(sx)$, $a=s^2$, $0<s<1$, all admit strict improvements at fixed $a,p,d$ and perfect limiting offline fraction.

## Joint online and offline comparison

Define

$$
\delta=\max_{0\le x\le1}(F(x)-a\Psi(x)),\quad
B(t)=c+a e^{-dt},\quad I(t)=c\min\left(1,p\int_0^t B(u)^{-1}\,du\right).
$$

Then $R=z(1)/(1-\delta)$ where

$$
z(0)=0,\qquad z'=1-F((z-I)/a).
$$

For the offline assertion first replace the horizon by a Poisson variable of mean $n$. Coupling by prefixes changes expected optimum by at most $\sqrt n$. Conditional on $H$, DFM's representation gives expected maximum flow from request types of deterministic capacities equal to their expected counts into labels of independent unit-mean exponential capacities. By cuts, deficiency from $n$ is the maximum over sets $T$ of labels of total mass of requests supported in $T$ minus capacity of $T$. The full set contributes $o(n)$ in absolute mean. For proper sets one may discard labels outside $H$, then use the cheapest fraction $x$ of $H$. The normalized request mass is $F(x)$ and normalized cost tends uniformly in mean to

$$
a\int_0^x-\log(1-u)\,du=a\Psi(x).
$$

Indeed the integrated absolute quantile error equals the integrated absolute distribution-function error by slicing the area between graphs. On a bounded interval the latter tends to zero by the binomial variance bound, and the expected tail is bounded by twice the exponential tail integral. The grid mesh tends to zero, proving the formula.

For the online assertion call labels unseen until drawn by a restricted request, regardless of universal matches. At time $t$ after $\lfloor nt\rfloor$ arrivals the unseen count $U$ satisfies $U/n\to B(t)$ uniformly in probability. For $m=1,2$ specified insiders the probability all remain unseen is

$$
\left[p+F(1-m/|H|)\right]^{\lfloor nt\rfloor}\to e^{-mdt}.
$$

This gives pointwise convergence by second moments and uniform convergence by monotonicity and a finite grid.

Conditional on observed history, outsiders form a uniform subset of the unseen labels, since the likelihood is constant on compatible hidden sets. Hence at any step the expected outsider increment is at most $p(n-|H|)/U$. Summing and capping by outsider supply gives expected normalized outsider matches at most $I(t)+o(1)$ uniformly. Write $Z,L$ for normalized total and outsider matches, and $a_n=|H|/n$. Conditional on the full past including $H$, expected total increment in counts is at most $1-F((Z-L)/a_n)$. Jensen's inequality gives the same upper bound evaluated at the means. Thus the mean total is at most $z(t)+o(1)$ by scalar Euler comparison. Here and below extend $F$ constantly outside $[0,1]$ for comparisons. Its Lipschitz constant is $F'(1)$, so the Euler update is increasing in the total for large $n$, and uniform drift errors $o(1)$ accumulate to $o(1)$ after normalization.

For attainment always match when possible, choosing uniformly among free unseen labels at universal arrivals whenever possible. Conditional on the observed history the free outsider count is hypergeometric with mean equal to the free unseen count times $(n-|H|)/U$. The bounded-sampling concentration inequality and a union bound over all steps give uniform error $o_P(n)$. Consequently, until fewer than $\epsilon n$ outsiders remain free, the conditional outsider drift given the full past including $H$ is $pc/B(t)+o_P(1)$ uniformly, by dividing by the free unseen count. Bounded martingale differences have maximal normalized partial sum $o_P(1)$ by the second-moment maximal inequality. Integrating to this stopping time and using monotonicity and the supply cap thereafter gives $L\to I$ uniformly in probability as $\epsilon\downarrow0$. Total drift now attains the preceding conditional bound at every step before the horizon. The same martingale estimate and Lipschitz Euler stability give $Z\to z$ uniformly. In particular $0\le z-I\le a$.

If $H$ is known, replace $I$ by $J(t)=\min(pt,c)$ to obtain $z_K$. Indeed this is the supply bound attained by prioritizing outsiders, by the uniform law of large numbers for universal arrivals. DFM gives $z_K(1)\ge r(1-\delta)$. By monotonicity of $F$, the difference $z_K-z$ cannot increase when above $\sup(J-I)$, so

$$
0\le z_K(1)-z(1)\le\sup(J-I)
\le\min\{c,p,(p/d)\log(1/c)\}.
$$

For the last bound integrate $pa e^{-dt}/B(t)$ to infinity, omitting this bound for $d=0$.

## Strict separation and attainment

For the DFM family $\delta=0$ by $\Psi(x)=\sum_{j\ge2}x^j/[j(j-1)]$. Put $X(t)=1-\exp(1-e^t)$ and $y(t)=sX(t/s)$. Then $y'=1-\Psi(y/s)$, while $z'=1-\Psi((z-I)/s)$. As $s\uparrow1$, $d=-\log(1-s)/s$ and $p=(1-s)(1-\log(1-s))$. For each $t<1$,
$I(t)/c\le p\int_0^t e^{du}\,du/a\to0$, hence $\int_0^1 I=o(c)$. Convexity at $y/s$ gives

$$
0\le z(1)-y(1)\le \sup_{t\le1}\Psi'(y(t)/s)\int_0^1 I(t)\,dt/s=o(c)
$$

by scalar comparison, since the supremum stays bounded. Now $y(1)=r-(1-s)(r-X'(1))+o(1-s)$ and $X'$ is strictly decreasing on positive times. Thus both infima lie strictly below $r$.

On any minimizing sequence $a,p$ stay away from the boundary and $d$ stays bounded. To see this, the offline fraction is at least $\max(p,a(1-e^{-(1-p)/a}))$ by using universal requests alone or the first draws of restricted requests alone. Thus for $a$ bounded below the comparison with $z_K$ excludes $c\to0$, $p\to0$, and then $d\to\infty$ with $c$ bounded below. Also $z(1)\ge p$ excludes $p\to1$. If $a\to0$ with $p$ bounded below, use $R\ge p/(p+a)$. If both vanish, $I(1)\ge p-(p/d)\log(1/c)$ with $d\ge(1-p)/a$, and

$$
z(1)-I(1)\ge a(1-e^{-(1-p)/a})
$$

since $I'\le p$ and $F(x)\le(1-p)x$. Dividing the combined bound by $p+a$ gives limit one.

Take a subsequence with converging parameters and coefficients. Bounded first moments give uniform tail control of the masses, hence uniform convergence of $F$ and convergence of $\delta$. The limiting law may have a smaller first moment than the limiting moments. Using the actual smaller $d$ only decreases $I$ and hence $z$. With the limiting parameter before this correction the trajectories converge by uniform Lipschitz stability. Thus the limiting law attains the infimum, including under the constraint $\delta=0$.

## Perturbing all tight cuts at once

The contact set where $F-a\Psi=\delta$ is finite. The derivative is negative near one, and analyticity elsewhere including at zero excludes accumulation unless the difference is constant, impossible by that derivative. Denote the interior contacts by $x_1,\ldots,x_k$.

Suppose there are $k+1$ supported degrees at least two separated by gaps of at least two. Interleave them with $k+2$ positive integer exponents, one before, between each pair and after. On these $2k+3$ exponents choose a nonzero polynomial $h$ vanishing doubly at all $x_i$ and at one, possible by linear dimension. Descartes' rule forces all coefficients nonzero with alternating signs and all prescribed positive roots exactly double, with no other positive roots. Choose the leading sign positive. Then $h$ is positive away from its roots on the positive axis and negative coefficients occur only at the chosen supported degrees.

For sufficiently small $\eta>0$, $F+\eta h$ is admissible with unchanged $p,d,I$. The change in $\delta$ is $o(\eta)$ since every limit of perturbed maximizers is a contact and $h$ vanishes on all contacts including zero if present. Yet with $x(t)=(z(t)-I(t))/a$ the endpoint derivative is

$$
-\int_0^1 h(x(t))\exp\left(-\int_t^1 F'(x(u))/a\,du\right)dt<0.
$$

This follows by subtracting the two ODEs and using the continuous divided difference of $F$ on $[0,1]$ as integrating-factor coefficient. Strictness follows from $x'(0)=(1-pc)/a>0$. Thus $R$ decreases. Taking alternate supported degrees among those at least two proves the claimed support bound.

For the perfect-offline constraint, let $m$ be the order of vanishing of $a\Psi-F$ at zero and $2b_i$ its orders at interior contacts. If support is infinite, use the same interleaving with $1+\sum b_i$ supported degrees larger than $m$, starting the interleaved list at $m$. Prescribe multiplicities $2b_i$ and a double zero at one. The same sign argument applies and $h/(a\Psi-F)$ is bounded off the contacts by the prescribed orders. Small perturbations therefore preserve $\delta=0$, again a contradiction.

Finally for every scaled DFM law take $h=x^3(1-x)^2$. The only negative coefficient is at degree four, and $s^2\Psi(x)-\Psi(sx)\ge s^2(1-s)x^3/6$ by the series. The perturbation preserves perfect offline matching in the limit and strictly lowers the online endpoint. This comparison concerns individual scaled laws. It supplies neither a comparison against the best multi-pool construction nor a matching algorithm for arbitrary graphs.
