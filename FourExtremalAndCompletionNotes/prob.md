# Recovering extremal Bernoulli parameters from noisy moments

Let $2\le m\le n$, let $p_j(x)=\sum_i x_i^j$, and let $e_j$ denote the elementary symmetric functions. All lists are sorted in increasing order, allowing ties, and lie in $[0,1]^n$. Call $x$ an endpoint if it minimizes or maximizes $e_m$ among lists with the same $p_1,\ldots,p_{m-1}$ as $x$.

For a sum $S$ of independent Bernoulli variables with success probabilities $x_i$, one has $e_j(x)=\mathbb E\binom Sj$ by counting successful subsets. Thus the first $j$ moments of $S$ determine $p_1,\ldots,p_j$ by Newton's identities. Mani and Mittal identified the endpoints as simultaneous optimizers for higher convex orders. We ask how accurately one can recover the individual parameters from imperfect moment data near either endpoint.

## A uniform inverse bound

**Theorem 1.** For an endpoint $x$ and any list $y$, put

$$
E=\sum_{j=1}^m \binom{m-1}{j-1}\frac{|p_j(y)-p_j(x)|}{j},
\qquad
C_m=m\binom{m-1}{\lfloor(m-1)/2\rfloor}.
$$

Then

$$
\sum_{i=1}^n |x_i-y_i|^m\le C_m E.
$$

If the lower moments agree, $E=|e_m(y)-e_m(x)|$ by Newton's identities. In particular the estimate is independent of the number of trials, and the exponent $1/m$ in the resulting maximum coordinate error bound is optimal even with exact lower moments.

**Proof.** Write $D(t)=\#\{i:x_i\le t\}-\#\{i:y_i\le t\}$. We first adapt the alternating selection argument of Mani and Mittal to arbitrary $y$. Ignoring zero intervals, $D$ has at most $m-1$ changes of sign.

Indeed, if there are at least $m$, we can choose $m$ increasing sample points inside $(0,1)$ away from jumps with alternating nonzero signs, beginning with either prescribed sign. For a minimizing $x$ start negative. Each transition from negative to positive supplies at least two entries of $x$ strictly between the sample points, since $D$ is integral. Select two there, and for odd $m$ select one more after the last sample point, possible since $D(1)=0$. For a maximizing $x$ start positive, select one entry before the first sample point, two at each negative-to-positive transition, and one after the last sample point when $m$ is even.

In either case denote the chosen entries by $a_1\le\cdots\le a_m$ and set $a_0=0$, $a_{m+1}=1$. With $\eta=-1$ for minimization and $\eta=1$ for maximization, every zero gap $a_i=a_{i+1}$ has $(-1)^i=\eta$. Test the polynomial

$$
\prod_{j=1}^m(t-a_j)+(-1)^m\eta\epsilon
$$

at the midpoints of the $m+1$ gaps, including zero gaps. These points are strictly ordered since consecutive zero gaps are impossible. For sufficiently small $\epsilon>0$ the signs are $(-1)^{m-i}$, by continuity in positive gaps and by the perturbation in zero gaps. The roots therefore replace the chosen entries inside the unit interval, preserving the first $m-1$ elementary symmetric functions and changing $e_m$ by $\eta\epsilon$, also for the full list by multiplication of generating polynomials. This contradicts extremality.

Let $r\le m-1$ be the number of changes. Unless $D$ vanishes almost everywhere, choose one separator in each closed gap between successive opposite sign runs, using the jump point for an instantaneous switch. Take $Q$ monic of degree $m-1$ with these roots and $m-1-r$ further roots at zero. Then $QD$ has constant weak sign. As all roots lie in $[0,1]$, the absolute coefficient of $t^{j-1}$ is at most $\binom{m-1}{j-1}$. Hence

$$
\int_0^1 |Q||D|=\left|\int_0^1 QD\right|\le E,
\qquad
\int_0^1 t^{j-1}D(t)\,dt=\frac{p_j(y)-p_j(x)}j.
$$

For the matching intervals $I_i$ with endpoints $x_i,y_i$, sortedness implies that oppositely oriented intervals have disjoint interiors. Thus $|D|=\sum_i\mathbf1_{I_i}$ almost everywhere, and no separator lies inside a nondegenerate matching interval. On $I_i=[u,v]$ of positive length, if $a$ roots are to its left including $u$, then

$$
\int_u^v |Q(t)|\,dt\ge
\int_u^v(t-u)^a(v-t)^{m-1-a}\,dt
=\frac{(v-u)^m}{m\binom{m-1}a}.
$$

Summing proves the assertion, including the trivial case $D=0$ almost everywhere.

For sharpness of the exponent take $n=m$ and $x$ with one zero and $m-1$ distinct entries strictly between zero and one. It minimizes $e_m=0$. Increasing the constant term of the root polynomial by $(-1)^m\epsilon$ moves the simple zero to the right for small positive $\epsilon$, since its derivative there has sign $(-1)^{m-1}$. The remaining simple roots stay interior. Fix this perturbed list $y$. Scaling both lists by $h\downarrow0$ preserves lower moment agreement and minimality, multiplies the maximum error by $h$ and the gap by $h^m$. This excludes every larger exponent. $\square$

## A quadratic bound near separated levels

**Theorem 2.** Let $s$ be the least spacing between distinct entries of $x$, taking $s=1$ if all entries coincide. If $C_m E<(s/4)^m$, then

$$
\sum_i|x_i-y_i|^2\le 2(4/s)^{m-2}E.
$$

If $x$ has no repeated entry, the stronger estimate $\sum_i |x_i-y_i|\le (4/s)^{m-1}E$ holds under the same hypothesis.

**Proof.** Theorem 1 puts every matching interval within $s/4$ of its own level $x_i$. Those at a common level extend either leftward or rightward from that level. Consequently the nonzero signs within a level can change only once, at the level itself. Place a separator there if needed. For sign changes between successive occupied levels use their midpoint. These choices give a monic polynomial $R$ of degree $r$ without the padding roots. Its coefficient bounds still give $\int |R||D|\le E$.

On each matching interval all separators except a possible one at its own level are at distance at least $s/4$. With that exceptional root the integral of $|R|$ on an interval of length $L$ is at least $(s/4)^{m-2}L^2/2$. Without it the integral is at least $(s/4)^{m-1}L$, which suffices since $L<s/4$. A singleton level never has an internal sign change. Summing proves both statements. $\square$

The quadratic regime is necessary in general. At $m=n=2$, the maximizing list $(a,a)$ and its perturbation $(a-h,a+h)$ for $0<a<1$ have gap $h^2$ and squared error $2h^2$.

## References

- W. Hoeffding, [On the distribution of the number of successes in independent trials](https://doi.org/10.1214/aoms/1177728178), *Annals of Mathematical Statistics* 27 (1956), 713–721.
- S. Mani and P. Mittal, *Beyond the Square-Root Barrier: Sharp Coefficient Inequalities and Extremal Rooted Forests* (2026), Section 2 and Corollary 3.2. The selection argument above follows Section 2. The noisy moment bound and the spacing refinement use the matching intervals of the two sorted lists.
