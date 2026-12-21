# Compatibility under logarithmically summable deterministic perturbations

Use the motions and random deletions in [Adaptive holes](AdaptiveHoles.md). Suppose also
$$
 M(L)=\sup_{\rho>0}\#\{i: \rho\le a_i<2^L\rho\}
 \le C_0\log(2+L)\qquad(L\ge1).
$$
This includes $a_i=2^{-k_i}$ for positive integer depths with $k_{i+1}\ge\lambda k_i$, $\lambda>1$. The conclusions below use the gauge $g_\eta(r)=r(1+\log(1/r))^\eta$ for small $r$, extended monotonically as a positive gauge. Write $L(h)=1+\log^+(1/h)$.

**Theorem.** In the almost sure conclusion of Adaptive holes one may require a set of parameters of infinite Hausdorff $g_\eta$-measure for every prescribed $\eta>0$ (the sequence of successful bands may depend on $\eta$). This holds even with additional open interval deletions of lengths $h_j$ satisfying
$$
             \sum_j h_j L(h_j)^{1+\sigma}<\infty
 \tag{1}
$$
for any $\sigma>0$. In this statement the extra deletions may be chosen after the random realization. For a **fixed** list of extra intervals independent of the random process it suffices that
$$
             \sum_j h_j(1+\log L(h_j))<\infty
 \tag{2}
$$
In both cases the base must be retained by all tests.

This gives sufficient conditions for exact copies, even for deterministic deletions alone by using no random intervals. Condition (2) can hold when no power below one is summable. For example take $h_j=1/(j(\log j)^{1+2\sigma})$ for $j\ge3$ and any $\sigma>0$. The distinction between uniform and fixed lists in the proof is an order of quantifiers. No sharpness of these log exponents is asserted.

## The mass estimate

Keep the notation of Adaptive holes. We first prove for every $\theta>0$, uniformly over $x,v$ and all sufficiently large cutoffs $N$,
$$
 \mathbb E\sum_{J\in\mathcal D_l}\mu_{N,v}(J)^2
 \le C_\theta 2^{-l}(1+l)^\theta,
 \tag{3}
$$
where $\mathcal D_l$ partitions $[1,2]$ into dyadic intervals of length $2^{-l}$. The endpoint convention is immaterial since the measures almost surely have finite positive-order energy.

In the proof of [Moving capacity](MovingCapacity.md), the event of a match in some amplitude shell $k\ge h$ has area at most $C 2^{-h/2}$ by the inverse Lipschitz bound. Off that event the overlap $D_j$ of two start sets at length $\ell_j$, normalized by $\ell_j$, is at most $C_2+M(h)$, including the base. Take $h=8(l+1)$. On the exceptional event use Cauchy–Schwarz and the uniform exponential tail for $D_j$. On its complement just use the pointwise bound. Thus for small enough $u\ge0$,
$$
 \int_{|s-t|\le 2^{-l}}\exp(u D_j(s,t))\,ds\,dt
 \le C 2^{-2l}+C 2^{-l}(2+l)^{C_3 u}.
$$
Apply Jensen to the weights $w_j/W_N$ as in Adaptive holes, taking $u=4W_N$ and $N$ large enough that $C_3u\le\theta$. This bounds the expected sum in (3) for each finite-stage measure by the pair density estimate. Pass to the limit by Fatou, using the endpoint observation.

Fix a rational $0<\xi<\eta$ and take $\theta=\xi/2$. Write $\mu=\mu_{N,v}$. Let $J_l(s)$ denote the dyadic interval containing $s$. At a depth $m$, form the Lebesgue density $f_m$ constant on its cells with their assigned $\mu$-masses. The earlier densities are the conditional expectations of $f_m$. By Cauchy–Schwarz and Doob's $L^2$ maximal inequality,
$$
 \int\max_{0\le l\le m}2^l\mu(J_l(s))\,d\mu(s)
 \le 2\|f_m\|_2^2 .
$$
Indeed one may replace $d\mu$ by $f_m\,ds$ in this integral. Take $m=2^n$, multiply by $2^{-n\xi}$ and sum over $n\ge0$. By (3) we obtain
$$
 \mathbb E\int\sup_{l\ge0}\frac{2^l\mu(J_l(s))}{(1+l)^\xi}\,d\mu(s)
 \le C_\xi .
$$

## Subsequence and deterministic thinning

For a fixed list in (2), exclude the extra intervals and all endpoints from the set of bases under discussion. For such bases let $P_v(x)$ consist of parameters hitting any extra interval. We claim
$$
 \int |P_v(x)|\,dx\to0
 \tag{4}
$$
over these bases. For one interval of length $h$ and one parameter $s$, the shifts with $v a_i<h$ cost at most $2Ch$ outside that interval, by the displacement bound. Each other shift costs at most $h$ and there are at most $O(1+\log L(h))$ of them by the hypothesis on $M$ and bounded amplitudes. This bound is summable after multiplying by $h$. For each fixed interval the cost tends to zero by uniform convergence of the shifts to zero. Integrate over $s$ to get (4). For (1) skip this step and take $P_v(x)$ empty for the moment.

Along a subsequence of the prescribed $v\to0$, $|P_v(x)|\to0$ almost everywhere. For fixed such $x$ the expected measure $\mathbb E\mu_{N,v}$ is Lebesgue measure by the $L^2$ convergence for continuous tests. Thus the probability of $\mu_{N,v}(P_v(x))>1/16$ tends to zero. As in Adaptive holes, for each large $N$, with probability at least $1-O(W_N)-C_\xi/N$ we have infinitely many $v$ along this subsequence for which
* the total mass is at least $1/2$,
* the mass of $P_v(x)$ is at most $1/16$, and
* the integral of the displayed supremum is at most $N$.

This uses the variance bound on mass, Markov's inequality and the reverse Fatou inequality on indicators. Take the union over $N$ and apply Fubini in $x$. For one such $N$ and each successful $v$ remove $P_v(x)$ and the points where the supremum exceeds $16N$. The mass remaining is at least $3/8$, and on every sufficiently short interval $J$ the restriction has mass at most $C_\xi' N g_\xi(|J|)$ by the dyadic bound and a cover by at most three comparable cells.

## Uniformity over a list chosen afterwards

We still need to treat the heavy intervals of Adaptive holes and, in case (1), the extra list. Combine these lists. Take $\xi<\sigma$ as well in case (1), using the simultaneous probability-one events for countably many rational $\xi$. The combined list satisfies $\sum_j h_j L(h_j)^{1+\xi}<\infty$. For almost every base outside the holes and endpoints, with distances $d_j$ to the intervals, one has on the tail
$$
 h_j<d_j,\qquad \sum_j (h_j/d_j)(1+\log(d_j/h_j))^\xi<\infty.
$$
The first assertion follows by summable lengths. Intersect the base range with a bounded interval. For holes within a bounded distance the second assertion follows by integrating in distance from $h_j$ to a fixed constant, giving $O(h_j L(h_j)^{1+\xi})$. For more distant holes the same bound holds pointwise by boundedness of $d^{-1}(1+\log d)^\xi$ for $d\ge1$. In particular $h_j/d_j\to0$.

Only motions with $v a_i\ge d_j/C$ can hit. The inverse Lipschitz bound and doubling the amplitude starting there give a total cost at most
$$
 C' N \sum_{k\ge0} g_\xi(C^2 h_j 2^{-k}/d_j)
 \lesssim N (h_j/d_j)(1+\log(d_j/h_j))^\xi
$$
for each sufficiently late interval. The tail therefore costs less than $1/8$ uniformly. Finitely many other intervals and the light terms before $N$ are missed for all small $v$ by the retained base condition. A positive mass remains. Since $g_\xi/g_\eta\to0$, summing the interval bound over arbitrarily fine covers gives infinite Hausdorff $g_\eta$-measure. This argument for the combined list works after fixing the realization.
