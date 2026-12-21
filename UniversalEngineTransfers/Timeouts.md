# A strict improvement over the optimized three-block return rule

A partial sign pattern on $n$ positions fixes signs on some of them, leaving the rest free. It is balanced when the specified sum is zero. Require each two patterns in a family to specify opposite signs somewhere in their common domain. Equivalently their cylinders in the binary cube are disjoint. For $x>0$ the objective is

$$
 \sum_P 2^{-|P|}e^{x|P|/n},
$$

where $|P|$ counts specified positions. The empty pattern gives one. We compare two rules in the regime of the first strict gain, following the question on return rules in [Ganz, The arithmetic of Shannon capacity and the delay of zero-error gains, Chapters 16 and 24](https://hexagonmath.org/pdf/2612.02558v1).

## Two rules and the comparison

Split the positions into three blocks, of any lengths adding to $n$. In each, take the first exit of its sign walk to $+h$ or $-h$, for a common positive integer $h$. Call the block unfinished if it never exits. Use the directed cycle of the three blocks.

1. If an edge has exit signs $(+,-)$, specify just the two first-exit prefixes. Leave everything else free. No two edges qualify together.
2. If all three exit with equal signs, specify their prefixes. Read unused positions in a fixed order up to the first cancellation of the specified sum. Discard on failure.

The **two-case rule** uses only these patterns. Its optimized limiting threshold $x_3$ is the infimum of $x$ admitting objective bounded strictly above one along some sequence $n\to\infty$, allowing arbitrary splits and heights varying with $n$.

Add a third case. If exactly one block is unfinished and the other two exit but give no qualifying edge, specify the **entire unfinished block** and both exit prefixes. Read unused positions in order until cancellation, stopping immediately if already balanced. Discard on failure.

**Theorem.** There exist $x<x_3$ and positive constants $\eta,\epsilon$ such that for every sufficiently large $n$ the enlarged rule, even after deleting every pattern of size below $\epsilon n$, gives objective at least $1+\eta$. Moreover $x_3<u_*$, where $u_*$ is the optimal limiting prefix threshold of the cited Chapter 16. Thus the gain here is strict even against joint optimization of all three block lengths and the exit height. We do not determine the unrestricted optimum.

The third case is useful because an unfinished block certifies a conflict with **either** possible exit in that block. In detail every string extending an accepted pattern forces the same case and the same pattern. In case one this follows from uniqueness of the edge. In the other cases the whole exit status of each block is fixed, and cancellation is a first occurrence. Thus the family is compatible with the disjointness requirement. Under independent fair signs its objective is the expected exponential of the used fraction times $x$, with reward zero on failure.

## The continuum optimization

Let $p=(p_1,p_2,p_3)$ be the limiting proportions and $a$ the limiting $h/\sqrt n$, with $0<a<\infty$. Use independent standard Brownian motions in each block, run for time $p_i$ with barriers $\pm a$. Exit signs are fair and independent of their times. In a cancellation step use an independent Brownian motion starting at the current sum, for the remaining time up to a total budget of one. Write $V(a,p,x)$ for the two-case expected payoff, giving reward $e^{xt}$ at successful total time $t$ and zero on failure.

This is the limit of the discrete two-case objective. Indeed the first-exit paths converge by [Donsker's invariance principle](https://pages.cs.wisc.edu/~cs809-1/lectures.pdf#page=151). Brownian paths cross immediately after hitting and the hitting times at positive levels have no atoms, by reflection and the strong Markov property. First hits and their signs therefore converge also for varying positive barriers and varying block lengths, with zero-length blocks contributing no exits in the limit. Unused signs after stopping are independent fair signs given the revealed prefixes. For cancellation the walk has unit steps so crossing zero entails hitting it. The remaining-time comparisons have null boundaries, and rewards are bounded. The same proof works for the third case, since a surviving terminal position in a block of positive length has an atomless law. In particular the limiting two-case expression is continuous in its displayed parameters for $a>0$.

No strict limiting gain is lost by taking $a$ finite and positive. For $h/\sqrt n\to\infty$ exit probabilities vanish by the maximal inequality. For $h/\sqrt n\to0$ all successful lengths are dominated by the sum of three unrestricted exit times and an independent first passage from $3h$ to zero. Dividing by $n$ gives convergence to zero in probability. Indeed the unrestricted exit times have means $h^2$ and the reflection principle bounds the probability of a passage taking more than $m$ steps by $O((3h+1)/\sqrt m)$. Discards can only decrease the resulting upper bound with reward capped at $e^x$. Hence the limiting upper bound is one. Taking subsequences now gives

$$
 x_3=\inf\{x>0:\ V(a,p,x)>1\text{ for some }a,p\}.                   \tag{1}
$$

The key is to show that the critical value occurs away from the degenerate parameters. We give the analysis, including the strict comparison to the prefix threshold.

## An exit transform with a vanishing first moment

Drop the three individual block deadlines but keep the total budget of one. This gives an upper bound $V_\infty(a,x)$, since case one does not test the unused third block. For equal thirds the approximation error is $O(e^{-c/a^2})$ as $a\downarrow0$ for bounded $x$. Indeed the difference requires at least one exit time above $1/3$, and the exit time from $(-1,1)$ has an exponential tail by independent unit-time increments.

In the unrestricted experiment let $T$ be the total time to success before imposing the total deadline. With probability $3/4$ it is a sum of two independent exit times and with probability $1/4$ it is the sum of three such times and a first passage from $3a$ to zero. Writing $z=a\sqrt{2s}$, its Laplace transform $H(s)$ satisfies

$$
 H(s)=\tfrac34\operatorname{sech}^2 z+
             \tfrac14\operatorname{sech}^3 z\,e^{-3z},\qquad
 1-H(s)= z\,\frac{\tanh z}{z}\left(1-\tfrac14\operatorname{sech}^2 z\right).
$$

The exit transform from starting location $au$ is $\cosh(zu)/\cosh z$ by stopping the exponentially discounted hyperbolic cosine martingale. The passage transform follows by stopping the discounted decreasing exponential at zero. Both stopped processes are bounded. The last identity follows from $e^{-z}/\cosh z=1-\tanh z$.

In unit spatial scale let $D$ be the exit time from a uniform starting point in $(-1,1)$ and $E_1,E_2$ independent exit times from zero, all independent. Define the finite signed measure

$$
 \mu=\mathcal L(D)-\tfrac14\mathcal L(D+E_1+E_2).
$$

Averaging the exit transform gives exactly

$$
 \int e^{-s a^2 v}\,d\mu(v)
 =\frac{\tanh z}{z}\left(1-\tfrac14\operatorname{sech}^2 z\right)
 =\tfrac34-\tfrac3{20}z^4+O(z^6).
$$

In particular the first moment vanishes and the second moment is $-6/5$.

For $t>0$ put

$$
 g_x(t)=\frac1{\sqrt{\pi t}}-
          x\int_0^t\frac{e^{-x(t-u)}}{\sqrt{\pi u}}\,du .
$$

Its Laplace transform is $\sqrt s/(s+x)$. Since the transform in $t$ of $e^{-xt}(\mathbb E[e^{xT}\mathbf1_{T\le t}]-1)$ is $(H(s)-1)/(s+x)$, convolution gives

$$
 V_\infty(a,x)-1=
 -a\sqrt2\,e^x\int_{a^2v<1}g_x(1-a^2v)\,d\mu(v).                 \tag{2}
$$

For precision, the exit laws used in $\mu$ have bounded densities with exponential decay for times above one. For passage to either endpoint, the free first-hit density at distance $b$ is $b e^{-b^2/(2t)}/\sqrt{2\pi t^3}$ by reflection. The killed exit law is bounded by the sum of the two such densities. Conditioning one unit earlier and using exponential survival gives the tail estimate. The estimate persists for the finite convolution by splitting according to which time is largest. On compact positive time intervals the same density bound away from zero applies. Thus the convolution with the integrable square-root singularity is continuous at positive times, justifying evaluation of the transform identity at one.

Taylor expansion for $a^2v\le1/2$, using the exponential density bound on the remaining portion, gives uniformly on bounded nonnegative $x$ intervals

$$
 V_\infty(a,x)-1=
 -a\sqrt2\,e^x\left(\tfrac34 g_x(1)-\tfrac35 a^4 g_x''(1)+O(a^6)\right). \tag{3}
$$

The derivatives are in time. The error uses only the absolute third moment and bounded third derivatives away from zero. Integration by parts gives

$$
 \sqrt\pi e^x g_x(1)=
 1-\tfrac12\int_0^1(e^{xu}-1)u^{-3/2}\,du .
$$

This vanishes at $u_*$ by the prefix formula in Chapter 16, and is strictly positive for $0\le x<u_*$. Also $g_x'(t)=-1/(2\sqrt\pi\,t^{3/2})-xg_x(t)$, so $g_{u_*}''(1)=(3/4+u_*/2)/\sqrt\pi>0$. It follows from (3) that equal thirds give a strict gain for a sufficiently small fixed $a$ at $x=u_*$, even after restoring deadlines. Hence by continuity $x_3<u_*<1$, the last inequality following from the integral.

## Optimization and recovery of discarded paths

Choose $x_3<x_0<u_*$. For all $0\le x\le x_0$ small enough heights are uniformly excluded from strict gain by (3), and large heights by vanishing exit probabilities. On this compact height interval and the closed simplex of splits, if one block has zero length, at most one edge is available and its probability is at most $1/4$. Hence the payoff there is at most $e^{x_0}/4<1$. At $x=0$ the payoff is strictly below one throughout the compact domain, since there is positive probability that no block exits. By continuity, $x_3>0$. A convergent subsequence of parameters with strict gains approaching the infimum gives an interior split $p$ and finite positive $a$ with $V(a,p,x_3)=1$. Strict inequality above one here would contradict (1) by continuity.

At these same parameters require the first block to stay inside the barriers, the second to exit negatively before half its budget and the third to exit positively before half its budget. This event has positive probability. No edge qualifies, yet there remains time at least $(p_2+p_3)/2$ to cancel a displacement of magnitude at most $a$. The conditional probability of success is bounded below by the probability of Brownian passage over distance $a$ within that time, strictly positive by reflection. Thus the third case raises the payoff strictly above one at the optimizer. Continuity in the exponent gives a fixed $x<x_3$ with a strict margin.

Round the split and $a\sqrt n$ to integer lengths and height. Convergence proved above transfers the strict margin to all sufficiently large $n$. Every successful limiting duration is positive almost surely. Removing successes of duration below a sufficiently small positive continuity point $\epsilon$ retains a fixed strict margin $\eta$. This proves the theorem.

## Fair-channel consequence

For completeness let $G,H$ be complementary graphs on 63 vertices and let

$$
 J=E_R\vee((63G+64H)F),\qquad \delta=1008\lambda/R-1>0,
$$

using disjoint sums, strong products and complete join. Assume $\alpha(F^r)/\lambda^r\to1$ uniformly for $\epsilon n\le r\le n$ at $n=\lfloor x/\delta\rfloor$ as $\delta\downarrow0$. This includes the fair regime of the cited paper by its Theorem 14.2 under $\delta\lambda\to0$.

For a pattern with $r$ specified signs, choose summands of the indicated types at those positions, and pair opposite signs. Each pair admits the 63 diagonal words by complementarity. Use an independent set of $F^r$ on the extra components and arbitrary letters of $E_R$ elsewhere. Different patterns distinguish in a shared position of opposite signs, and different summand choices at the same pattern also distinguish. The resulting total normalized by $R^n$ is

$$
 \sum_P 2^{-|P|}(1+\delta)^{|P|}\alpha(F^{|P|})/\lambda^{|P|},
$$

since $\sqrt{63\cdot64\cdot63}=504$. As $n\log(1+\delta)\to x$, this exceeds one. Hence the first length $n_*$ with $\alpha(J^{n_*})>R^{n_*}$ satisfies $\limsup\delta n_*\le x<x_3$.
