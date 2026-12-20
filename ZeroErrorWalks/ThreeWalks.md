# Three walks beat the optimal return rule for zero-error codes

**Result.** There is an absolute $x_0<u_*$ for which the first improving length of the fair channels of Chapter 16 of [D. Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, version 1](https://hexagonmath.org/pdf/2612.02558v1) satisfies
$$
 \limsup_{\delta\downarrow0}\delta n_*\le x_0
$$
in the regime $\delta\lambda\to0$ of Theorem 16.2. Here $u_*$ is the positive solution of
$$
 \frac12\int_0^1(e^{u_*s}-1)s^{-3/2}\,ds=1.
$$
The same absolute improvement holds for the upper bound in (21.3) of that preprint. This answers the first question of Chapter 24 affirmatively. The exact optimum over unrestricted codes remains undetermined.

We first prove an independent statement about partial sign strings. We include the translation to the fair graphs, the comparison to prefix rules and the extension to integer walks with small variance. These are informal proofs.

## The combinatorial assertion

A pattern fixes some coordinates of a length-$n$ string of fair independent signs. Two patterns conflict if they prescribe opposite signs somewhere in their common support. Write $r$ for the number of fixed coordinates and call a pattern balanced if their sum is zero.

There are constants $0<x_0<u_*$ and $\epsilon,\eta>0$ such that for all large $n$ there is a family of pairwise conflicting balanced patterns, each with $r\ge\epsilon n$, satisfying
$$
 \sum_{\text{patterns}}2^{-r}\exp(x_0r/n)>1+\eta. \tag{1}
$$
Thus the gain persists after removing every short pattern. The probabilities $2^{-r}$ are disjoint cylinder probabilities. In contrast, requiring each pattern to be an initial segment makes even a strict gain impossible for large $n$ at this value of $x_0$.

### Construction

Split the positions into three consecutive blocks with lengths differing by at most one. In each start a walk at zero. Use the first hit of either $+h$ or $-h$, for a positive integer $h$ to be chosen.

* For each directed edge $1\to2$, $2\to3$, $3\to1$, use the two first-hit prefixes if the first exits at $+h$ and the second exits at $-h$. Specify only those prefixes. The third block is immaterial, even if it never exits.
* For three exits with the same sign specify all three prefixes. Concatenate the unused coordinates in their original order. Also specify a prefix of this remaining string, stopping on its first cancellation of the total imbalance $\pm3h$. If it never cancels there is no pattern of this kind.

Different directed edges require opposite exits at their shared block. A monochromatic triple disagrees with every directed edge on at least one required exit. Two distinct first-hit strings cannot be proper extensions of one another, so incompatible exits force a conflict on the common part, and different strings at identical exits conflict as well. With all three prefixes fixed, the order on the unused coordinates is identical and the final first-hit strings are again prefix-free. This proves pairwise conflict and every pattern is balanced.

A simple illustration uses $h=1$ and three single positions. The patterns are $+-*$, $*+-$ and $-*+$, where $*$ is unspecified. Every two have a conflict, but no coordinate is common to the three. For the asymptotic gain it is essential also to use the fourth possibility of continuing after three equal exits.

### Limiting expression

Take $h$ nearest to $a\sqrt n$ with $a>0$ fixed. For a Brownian motion of variance parameter one let $T$ denote its first exit time from $(-1,1)$. Write $T_i$ for independent copies and $S_j=T_1+\cdots+T_j$. The exit sign is fair and independent of the exit time by reflection. Let $\tau_z$ be the first hit of $z>0$ by another independent Brownian motion and put
$$
 U(z,t)=\mathbb E[e^{x\tau_z}\mathbf1_{\tau_z\le t}].
$$

Before truncating short patterns the limit of the left side of (1), with $x$ in place of $x_0$, is
$$
 \begin{aligned}
 V(a,x)={}&\tfrac34\mathbb E[\mathbf1_{\max_{i\le2}a^2T_i\le1/3}\ e^{xa^2S_2}]\\
 &+\tfrac14\mathbb E[\mathbf1_{\max_{i\le3}a^2T_i\le1/3}\ e^{xa^2S_3} U(3a,1-a^2S_3)] .
 \end{aligned} \tag{2}
$$
In the second term evaluate $U$ only on the indicated event. Indeed Donsker's invariance principle applies in the individual blocks. The exit functionals are almost surely continuous at the limiting paths, since the paths cross immediately after hitting and hitting times have no atom at the cutoff. Conditional on any three observed prefixes the unused coordinates are fresh independent signs. The final hit therefore converges by the same argument using an independent walk, at a horizon determined by the prefixes. Scaling gives the factors $a^2$. Rewards are bounded by $e^x$. The first coefficient counts three possible pairs with probability $1/4$ each and the second counts two triples with probability $1/8$ each.

## The fifth-order gain

Everything below is at fixed $x=u_*$ until indicated otherwise. Write $D=\partial_t-x$, acting on functions of the remaining time $t$. By the Brownian reflection principle,
$$
 U(z,t)=\int_0^t e^{xs}\frac{z}{\sqrt{2\pi}s^{3/2}}\exp(-z^2/(2s))\,ds.
$$
Extend by $U(0,t)=1$ for $t>0$. Subtract the unweighted integral over $(0,\infty)$, equal to 1. Dominated convergence in the resulting two integrals yields the right derivative
$$
 g(t)=U_z(0,t)=\frac{1}{\sqrt{2\pi}}\left[
 \int_0^t(e^{xs}-1)s^{-3/2}\,ds-\frac2{\sqrt t}\right].
$$
Thus $g(1)=0$ by definition of $u_*$ and
$$
 g'(t)=\frac{e^{xt}}{\sqrt{2\pi}t^{3/2}},\qquad
 (D^2g)(1)=-(x+3/2)g'(1)<0. \tag{3}
$$

The hitting density satisfies the heat equation in $z$. Integration by parts gives $U_{zz}=2DU$ for $z>0$. The expansion, uniform for $1/2\le t\le1$, is
$$
 U(z,t)=1+zg(t)+z^2D1+\tfrac13z^3Dg(t)+\tfrac16z^4D^2\mathbf{1}+\tfrac1{30}z^5D^2g(t)+O(z^6). \tag{4}
$$
Indeed the time derivatives of positive order are smooth at $z=0$ by the formula for the upper endpoint of the integral. The differential equation gives a bounded second derivative and hence the first derivative extends to the boundary with the value just computed. Iteration gives the displayed derivatives and bounds the sixth by boundedness of $8D^3U$. The notation $D^2\mathbf{1}$ denotes $D^2$ applied to the constant function one.

The exit time $T$ has an exponential tail, since in each successive unit interval there is a fixed positive probability of an increment of magnitude greater than two. Its Laplace transform is $\operatorname{sech}(\sqrt{2s})$ by stopping the martingale $e^{-st}\cosh(\sqrt{2s}\,B_t)$ at exit. Hence $\mathbb ET=1$, $\mathbb ET^2=5/3$.

For the expansion of (2) we may restrict both expectations to $a^2 S_j\le1/4$ in their respective terms, losing $O(e^{-c/a^2})$ by the tail bound. On these events the individual cutoffs are automatic and (4) applies. Acting on any coefficient $f(t)$ of (4), the expectation of $e^{xa^2 S_j}f(1-a^2S_j)$ on this restricted event is
$$
 \left[\left(1-ja^2D+\tfrac12(j^2+2j/3)a^4D^2\right)f\right](1)+O(a^6)
$$
by Taylor's theorem with the third moment. Replacing truncated moments by full moments has exponentially small error.

For clarity the two expansions before their weights $3/4,1/4$, evaluated at $t=1$, are
$$
 \begin{aligned}
 &1-2a^2D1+\tfrac83 a^4D^2\mathbf{1}+O(a^6),\\
 &1+3ag+6a^2D1-8a^4D^2\mathbf{1}-\tfrac{12}5a^5D^2g+O(a^6).
 \end{aligned}
$$
In the second line the cubic coefficient is $9-9=0$, and the fifth-order coefficient comes from $243/30-27+33/2=-12/5$. Therefore
$$
 V(a,u_*)=1-\tfrac35 a^5(D^2g)(1)+O(a^6)>1
$$
for all sufficiently small fixed $a>0$. This is where the use of the three positions in a cycle matters.

Fix such an $a$. By continuity in $x$ there is $0<x_0<u_*$ with $V(a,x_0)>1$. All successful limiting times are strictly positive almost surely. Thus one can remove patterns with $r<\epsilon n$ at a loss arbitrarily small for sufficiently small fixed $\epsilon>0$, by convergence of the time distributions at continuity points. This proves (1) with some $\eta>0$.

## Comparison with prefix rules

Here is the finite criterion from Ganz, Theorem 16.2, in the fair case. Let $M=\lfloor n/2\rfloor$, $z=e^{2x/n}$ and $a_k=\binom{2k}k/4^k$. The probability $f_k$ of first return at time $2k$ equals $a_k/(2k-1)=a_{k-1}-a_k$ for $k\ge1$, by the first-return decomposition of the generating function $(1-w)^{-1/2}$.
At any return with $2m$ or $2m+1$ positions left the expected reward ratio on waiting for the next return is $\sum_{k\le m} f_k z^k$. If the ratio at $m=M$ is at most one, it is at most one at every later decision, so backward induction proves the bound one for every prefix rule including discards. At $m=M$ the excess is
$$
 \sum_{k=1}^M f_k(z^k-1)-a_M.
$$
After multiplication by $\sqrt{\pi M}$ this tends to
$\frac12\int_0^1(e^{xs}-1)s^{-3/2}\,ds-1$ by Stirling's formula and Riemann sums. The part with $k\le bM$ of the scaled sum is $O(\sqrt b)$ by $z^k-1=O(k/M)$. Thus the excess is strictly negative at $x=x_0$, also along sequences tending to $x_0$. For $x>u_*$ it is positive and the first return alone gives a strict improvement.

## The fair channel

Write $+$ for disjoint union, $\vee$ for complete join, juxtaposition for strong product and $E_R$ for $R$ isolated vertices. Let $G,H$ be complementary graphs on the same 63 vertices. Let $F$ have a positive parameter $\lambda$ with $\alpha(F^r)/\lambda^r\to1$ uniformly for $\epsilon n\le r\le n$ at the horizons below, where $\alpha$ is independence number. Consider
$$
 J=E_R\vee((63G+64H)F),\qquad \delta=1008\lambda/R-1>0 .
$$
Take $n=\lfloor x_0/\delta\rfloor$ as $\delta\to0$. At a fixed plus sign use any of the 63 summands of type $G$ and at a minus sign any of the 64 of type $H$. At unspecified positions use arbitrary letters of $E_R$. For each balanced pattern pair up all $G,H$ positions and use the 63 diagonal words of $GH$ on each pair, independent by complementarity. Use an independent set of size $\alpha(F^r)$ on the other components.

Different patterns conflict in a common position, and different summand choices at the same pattern are also distinguished. Thus the code size divided by $R^n$ is
$$
 \sum_{\text{patterns}} 2^{-r}(1+\delta)^r\frac{\alpha(F^r)}{\lambda^r},
$$
since $\sqrt{63\cdot64\cdot63}=504$. This is greater than one by (1), as $n\log(1+\delta)\to x_0$. For $F=E_M$, $\lambda=M$, no outside estimate is needed. For the arithmetic factors of Chapter 16 the uniform ratio follows from Theorem 14.2 there since $\delta\lambda\to0$. The conclusion about first improvement follows with the same benchmark $R^n$ as in that chapter.

## Bounded integer steps and the number field construction

For clarity we justify the passage from an exit by crossing to an exit by an **exact** hit. For each $n$ take independent identically distributed centered integer steps, bounded by a fixed constant, of variance $w=w_n>0$, with $nw\to\infty$ and
$$
 |\mathbb E e^{iuZ}|\le e^{-cw u^2}\qquad (|u|\le\pi)
$$
for fixed $c>0$. More generally one may prescribe the actual letters of a finite alphabet with this step map, using their product probabilities in place of $2^{-r}$ in (1). The conclusion is the same, with the same $x_0$.

Use $h$ nearest to $a\sqrt{nw}$. The scaled polygonal walks converge to standard Brownian motion by the functional central limit theorem for triangular arrays. Indeed the steps after scaling are bounded by $O((nw)^{-1/2})$, satisfy Lindeberg's condition and their cumulative variance tends uniformly to the time parameter. Equivalently finite-dimensional convergence follows by Taylor expansion, and tightness follows by the fourth-moment maximal inequality on intervals of length $\lceil bn\rceil$. The fourth moment of each scaled block sum is $O(b^2+b/(nw))$ for fixed $b$ and large $n$, so summing over $O(1/b)$ blocks and then sending $b$ to zero suffices.

At a crossing the overshoot is bounded. From any bounded integer offset the walk hits zero within $\lceil bn\rceil$ further steps with probability tending to one, for each fixed $b>0$. To see this write $p_j(k)$ for the probability of sum $k$ at time $j$. For bounded $k$,
$$
 p_j(k)\sim(2\pi jw)^{-1/2}\quad(jw\to\infty),\qquad
 p_j(k)\le C(1+jw)^{-1/2}.
$$
Fourier inversion gives both claims. Scale the integral by $u=v/\sqrt{jw}$, use the displayed Gaussian domination, and expand the characteristic function at zero with error $O(w|u|^3)$ by bounded steps. For $m=\lceil bn\rceil$ the sum of these probabilities over $0\le j\le m$ is therefore asymptotic to $\sqrt{2m/(\pi w)}$, independently of bounded $k$. The initial range $jw\le A$ contributes $O(1+A/w)$ for any fixed $A$. By conditioning on the first visit to $k$, the hitting probability by $m$ is at least the ratio of the sum for $k$ to that for zero.

Consequently after first crossing either threshold we may continue to the exact value crossed at additional time $o_{\Pr}(n)$, discarding if the block ends. This is a prefix decision. The same reasoning applies to the exact cancellation in the unused coordinates. The cutoff times have no limiting atoms, so (2) is unchanged. The procedure with a fixed target after crossing is still prefix-free, including across different targets since the first crossing determines its target. This proves the extension.

Apply this to [Ganz, proof of Theorem 21.1, pp. 82–84](https://hexagonmath.org/pdf/2612.02558v1#page=86). We spell out the inputs used from that construction. Put $\delta=\Delta/R$ and $n=\lfloor x_0/\delta\rfloor$. Sampling a summand label proportionally to its price gives the centered bounded imbalance steps of (19.3) with $nw\to\infty$. In a balanced pattern the total number of $G$ and $H$ factors agrees.
 Use the same diagonal pairs as above. Within a fixed pattern, for each of the finitely many types $i$ of arithmetic factors, group its $L_i$ occurrences and use a maximum code. The normalized contribution is the product probability of the pattern times
$$
 (1+\delta)^r\prod_i\frac{\alpha(F_i^{L_i})}{\lambda_i^{L_i}}.
$$
The indices here distinguish the occurrences of types in the formula for the graph, as in the preprint. Distinct specified labels distinguish at their common position by the disjoint sum.

Each required type has probability bounded below by a fixed positive constant by (21.5). Every retained pattern has $r\ge\epsilon n$ and uses prefixes in three blocks followed possibly by a prefix of the ordered remainder. Thus the final specified positions are themselves prefixes in the three blocks. One of the three block prefixes has length at least $\epsilon n/3$. With probability $1-o(1)$ all three initial segments of that length have at least a fixed positive multiple of $n$ occurrences of each type, by the variance bound for binomials. This estimate uses the original product measure on full strings, with no conditioning. Since $n\ge x_0 R-1$ for $0<\Delta<1$, the cited estimate (21.6) then gives a product $1-o(1)$. Disjointness and bounded rewards make the loss on the exceptional set $o(1)$. This proves the claimed uniform improvement in (21.3) along every admissible sequence.

The comparisons with Chapters 16 and 21 use the channel parameters and arithmetic estimates of the cited preprint. The balanced-pattern inequality (1) and the case of isolated $F$ are independent of those estimates.
