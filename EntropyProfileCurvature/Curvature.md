# Curvature of the entropy profile before cutoff

Let $P$ be simple random walk on a connected vertex-transitive graph of order $n$ and degree bounded by a fixed $D$. Write $K_s=\exp(s(P-I))$, let $\pi$ be uniform, and take natural logarithms. Put $L=\log n$. For any vertex $x$ set
$$
 d_n(t)=\|K_{tL}(x,\cdot)-\pi\|_{\rm TV},\qquad
 H_n(t)=\frac1L\sum_y K_{tL}(x,y)\log\frac1{K_{tL}(x,y)}.
$$
Both functions are independent of $x$. Take any sequence with $n\to\infty$ and spectral gap of $I-P$ at least $\gamma>0$. Set $g=2\gamma$.

**Theorem.** From every subsequence one can pass to a further subsequence with a limiting mean entropy $H$ and a random variable $T$ such that

* $H_n(t)\to H(t)$ for every $t\ge0$. The limit is concave with $h=H'(0+)\in[g,\log D]$.
* $1/h\le T\le1/g$. At every continuity point of its distribution, $d_n(t)\to\Pr(T>t)$.
* The positive curvature measure of the entropy, meaning the negative distributional second derivative, satisfies
$$
 -H''\ \ge\ g\,\mathcal L(T) \quad\text{on }(0,\infty).
 \tag{1}
$$

If $h>g$, write $A(t)=\Pr(T\le t)$. Then for $0<u<v$,
$$
 \Pr(u<T<v)\ \ge\
 \frac{v-u}{h-g}\left(\frac g u+\frac h v\right)
 A(u)(1-A(v-)).
 \tag{2}
$$
In particular the law has no open gaps in its support. More precisely its absolutely continuous part has density at least
$$
 \frac{h+g}{h-g}\frac{A(t)(1-A(t))}{t}\quad\text{almost everywhere}.
 \tag{3}
$$

**Cutoff criterion.** Suppose for every limiting mean entropy $H$ the measure $-H''$ fails to dominate a positive constant times Lebesgue measure on any nonempty open interval. Then the walks have total variation cutoff. In particular it suffices that the limiting curvatures are singular, including piecewise linear profiles with arbitrarily many slope changes. Only the mean entropy is used in this test.

This gives a necessary form of entropy curvature for any negative answer to [ProofAtlas 417](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The unrestricted question remains open. See [Salez's varentropy criterion on expanders](https://www.numdam.org/articles/10.5802/ahl.199/). The proof combines the smoothing step of *Cutoff for walks with commuting edge colours* with a likelihood-ratio bound on four ordered times. It does not assume a decomposition into commuting walks.

## 1. A random function of two times

Use a stationary two-sided sample path $X$ on each graph. For $a\le b$ put
$$
 Z_n(a,b)=-L^{-1}\log K_{(b-a)L}(X_{aL},X_{bL}).
$$
The value at equal times is zero. The upper tail beyond $1+\eta$ is at most $n^{-\eta}$ by counting endpoints. Thus the variables are uniformly integrable. Pass to a common subsequence giving joint convergence in distribution for all rational time pairs, using tightness in the countable product. Write $Z$ for a realization of the limit. It takes values in $[0,1]$.

The joint distribution is stationary under translations of both times, and invariant under time reversal with the arguments reordered, by reversibility. Restrictions to intervals with disjoint interiors are independent, even for adjacent intervals. Indeed a function of any finite list of such entries within one interval has conditional distribution given its starting state independent of that state by transitivity. Apply the Markov property at successive starts. All these properties pass to the limit.

For each fixed $a<b$ we have
$$
 Z(a,b)\le(b-a)\log D .
$$
To see this, with probability tending to one there are at most $(b-a+\eta)L$ jumps, by the Poisson law. The number of reachable vertices with that many jumps is at most a constant times $D^{(b-a+\eta)L}$. On this set the total probability of endpoints with mass less than $D^{-(b-a+\eta)L}n^{-\eta}$ tends to zero. Let $\eta\downarrow0$.

For $a<b<c$ we claim
$$
 \min\{1,Z(a,b)+g(c-b)\}\le Z(a,c)\le Z(a,b)+Z(b,c).
 \tag{4}
$$
The second bound holds already before taking limits by keeping one intermediate vertex in the semigroup product. For the first fix the starting vertex and at $b$ retain the part $\nu$ of its transition law on vertices of mass at most $n^{-r}$, $0\le r\le1$. The counting-measure norm satisfies $\|\nu\|_2\le n^{-r/2}$. At $c$ consider the set of vertices with full transition mass greater than $n^{-s}$, of size at most $n^s$. Separating the constant mode and using the spectral gap gives
$$
 \Pr\{Z_n(a,b)\ge r,\ Z_n(a,c)<s\}
 \le n^{s-1}+n^{(s-r)/2-\gamma(c-b)}.
$$
This tends to zero whenever $s<\min(1,r+g(c-b))$. Use rational thresholds, first with strict inequalities in the event for passage to a weak limit, and use $r=0$ without the first condition at the endpoint. This proves (4).

By reversal the same holds for extensions at the left. In particular the rational values extend almost surely to a Lipschitz function on the closed half-plane $a\le b$. All inequalities, stationarity and independence properties extend to real times by continuity. The finite-dimensional convergence extends there as well. Indeed we could adjoin any finite set of real times to the countable set before further extraction. The same bounds force the new limiting entries to be the unique continuous extension of the rational entries. Uniform integrability now gives
$$
 H_n(t)\longrightarrow H(t)=\mathbb E Z(0,t).
$$

## 2. Four times and the curvature

For $a<b<c<d$ consider the four stationary vertices at these scaled times. Abbreviate the transition mass between two of them by $K_{ab}$ and so on. Then
$$
 \mathbb E\frac{K_{ac}K_{bd}}{K_{ad}K_{bc}}=1.
$$
Indeed conditional on the outer two vertices this is the ratio of the product of the two conditional marginals of the inner vertices to their conditional joint mass. The entries at positive times are strictly positive. We use the likelihood-ratio cancellation of [GLn, Gibbs inequality, theorem `expect_ratio_le`](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/GaussianModel/FiniteCovers/Entropy/Shannon/GibbsInequality.lean). Under a joint law, integrating a candidate conditional mass divided by the actual conditional mass cancels the latter and leaves at most total mass one. Here equality holds. The logarithmic version in expectation gives ordinary conditional mutual information. We need the exponential tail before taking logarithms.

Markov's inequality bounds the probability of a ratio exceeding $n^\eta$ by $n^{-\eta}$. Passing to the limit, first on the countable set and then by continuity, gives for $F=1-Z$ the simultaneous inequalities
$$
 F(b,c)-F(a,c)\ \ge\ F(b,d)-F(a,d)
 \quad (a\le b\le c\le d).
 \tag{5}
$$
In expectation this says that increments of $H$ over a fixed length decrease as the initial time increases. Thus $H$ is concave. By (4) its initial slope $h$ is at least $g$ and at most $\log D$.

We can now sharpen the pathwise upper bound to $Z(a,b)\le h(b-a)$. Partition the interval into $j$ equal parts. The sum of their $Z$ values dominates $Z(a,b)$ by (4), has mean $jH((b-a)/j)\to h(b-a)$ and variance at most $(b-a)^2(\log D)^2/j$ by independence. Apply this first to rational pairs. In particular each one-sided extension of an interval increases $Z$ at speed between $g$ and $h$ until it reaches one, where it stays.

Define
$$
 \tau(a)=\inf\{b\ge a:F(a,b)=0\},\qquad T(a)=\tau(a)-a,\qquad T=T(0).
$$
Then $1/h\le T(a)\le1/g$. For any small $\delta>0$, $F(a+\delta,\tau(a))$ lies between $g\delta$ and $h\delta$ by the left extension bounds, provided $a+\delta<\tau(a)$ and with the lower bound justified below.

To verify the lower bound directly, first use an endpoint $b<\tau(a)$ close to $\tau(a)$. By (4) and its reversal we have $F(a+\delta,b)\ge F(a,b)+g\delta$ there. Pass to $b=\tau(a)$ by continuity. The right extension bounds now give
$$
 \frac gh\,\delta\le \tau(a+\delta)-\tau(a)
 \le\frac hg\,\delta .
 \tag{6}
$$
Subdivision gives this for every $\delta>0$.

To prove (1), take $0<u<v$ at differentiability points of $H$. The random variable
$$
 \frac{F(\delta,u)-F(0,u)-F(\delta,v)+F(0,v)}{\delta}
$$
is nonnegative for $0<\delta<u$ by (5). On $u<T<v$ its lower limit as $\delta\downarrow0$ is at least $g$. Indeed the first difference is at least $g\delta$, and the second is zero for small $\delta$ by (6). By stationarity the limit of the expectations is $H'(u)-H'(v)$. Fatou's lemma proves
$$
 H'(u)-H'(v)\ge g\,\Pr(u<T<v).
$$
Approximate any open interval from within by such intervals. This proves (1), including possible interior atoms, by countable additivity on open sets and regularity.

## 3. Crossing an interval of durations

If $h=g$, the bounds force $T=1/g$. Otherwise $T(a)$ is a stationary Lipschitz process with almost everywhere derivative between $-K_-$ and $K_+$, where
$$
 K_-=1-g/h,\qquad K_+=h/g-1 .
$$
The event $T(0)\le u$ depends only on the interval $[0,u]$ by testing $F(0,u)=0$. The event $T(u)\ge v$ depends only on $[u,u+v]$, by testing positivity of $F(u,u+s)$ for a sequence of $s\uparrow v$ from below. The events are therefore independent.

On their intersection the path crosses from at most $u$ to at least $v$ in time $u$. Thus
$$
 \int_0^u \mathbf 1_{\{u<T(a)<v\}}(T'(a))_+\,da\ge v-u,
$$
by the fundamental theorem applied to the function clipped to $[u,v]$. The expected amount of time spent in that open range with strictly positive derivative is consequently at least
$$
 \frac{v-u}{K_+}A(u)(1-A(v-)).
$$
Reversing the roles, use the independent events $T(0)\ge v$ and $T(v)\le u$. During time $v$ the expected amount spent in that range with strictly negative derivative is at least $(v-u)A(u)(1-A(v-))/K_-$. By stationarity the two expected times divided by the respective lengths sum to at most $\Pr(u<T<v)$. Here derivatives can be defined by difference quotients with zero assigned on failure, since differentiability almost everywhere and Fubini suffice. This proves (2). Lebesgue differentiation gives (3).

## 4. Total variation and the cutoff criterion

Fix $t>0$. For each $0<\eta<1$ the set of vertices with mass greater than $n^{-1+\eta}$ at time $tL$ has uniform measure at most $n^{-\eta}$. Consequently
$$
 \liminf_n d_n(t)\ge\Pr\{Z(0,t)<1-\eta\}.
$$
For the upper bound choose $0<\delta<t$ small. At time $(t-\delta)L$, discard vertices with mass greater than $n^{-1+\gamma\delta}$. As in (4), at time $tL$ the retained subprobability is within total variation $\tfrac12 n^{-\gamma\delta/2}$ of the uniform measure scaled to its mass. Charge the discarded part by its mass. Weak convergence gives
$$
 \limsup_n d_n(t)\le\Pr\{Z(0,t-\delta)\le1-\gamma\delta\}.
$$
Letting $\eta,\delta$ tend to zero yields
$$
 \Pr(T>t)\le\liminf_n d_n(t)\le\limsup_n d_n(t)\le\Pr(T\ge t).
 \tag{7}
$$

If $T$ is nonconstant, every closed interval in the interior of the convex hull of its support has the density lower bound in (3) bounded away from zero. By (1), $-H''$ then dominates a positive constant times Lebesgue measure there. This proves that under the criterion $T$ is constant along each resulting subsequence. Equation (7) and monotonicity in time force both mixing times at levels $\epsilon$ and $1-\epsilon$, divided by $L$, to converge to that same positive constant. The ratio therefore tends to one on the original sequence, since every subsequence has such a further subsequence.

One further consequence quantifies the obstruction. Whenever $h>g$ and $0<A(u)\le A(v)<1$, (3) implies
$$
 \frac{A(v)}{1-A(v)}
 \ \ge\
 \frac{A(u)}{1-A(u)}
 \left(\frac vu\right)^{(h+g)/(h-g)}
 \qquad(0<u<v).
$$
Indeed the logarithm of the odds is increasing and its almost everywhere derivative is at least $(h+g)/((h-g)t)$. Any singular part of its derivative measure is nonnegative. Thus even in a potential counterexample the limiting profile cannot have an intermediate plateau.
