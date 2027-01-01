# How often the degree condition suffices

All logarithms are binary. Fix $\delta>0$. Define
$$
        Q(n)=\sum_p v_p(n)^2\log p,\qquad
        E(n)=Q(n)-\log n=\sum_p v_p(n)(v_p(n)-1)\log p .
$$

**Theorem.** As $X$ tends to infinity,
$$
 \#\{2\le n\le X: Q(n)>(1+\delta)\log n\}
    =\Theta_\delta\left(X\,2^{-\sqrt{\delta\log X}}\right).
$$
Consequently a single unambiguous polynomial-time recovery procedure works at all remaining orders for all graphs or bounded-arity tables with transitive solvable radical. On pairs with this promise one has comparison in both directions by [Recovery](Recovery.md), taking an integer budget at least $1+\delta$. This counts vertex counts, without putting a distribution on graphs. The lower bound concerns failure of this numerical test alone.

**Proof.** First, uniformly in $Y\ge 1$ and $s\ge0$,
$$
                \#\{n\le Y:E(n)\ge s^2\}\le C Y 2^{-s}.
$$
Write $n=2^a m$ with $m$ odd. Let $u$ be the product of the full odd prime powers of $n$ of exponent at least two, with empty product one. Then
$$
          \sqrt{E(n)}\le a+\sqrt{E(u)}.
$$
For fixed $u$, all counted integers are divisible by $u$ times $2^{\max(0,\lceil s-\sqrt{E(u)}\rceil)}$. Hence the desired upper bound follows if
$$
                     C=\sum_u \frac{2^{\sqrt{E(u)}}}{u}<\infty.
$$
By subadditivity of the square root this sum over the indicated odd integers is bounded by
$$
       \prod_{p>2}\left(1+\sum_{j\ge2}
                     \left(\frac{2^{\sqrt{\log p}}}{p}\right)^j\right).
$$
The ratios are strictly less than one for odd primes. For sufficiently large $p$ the ratio is at most $p^{-3/4}$, so the product converges. Isolating the prime two is what permits the exponent one in the tail bound.

Put $s=\sqrt{\delta\log X}$. Discard the at most $X2^{-s}$ integers up to $X2^{-s}$. For the rest the test can fail only if $E(n)>\delta(\log X-s)=s^2-\delta s$, whose square root is at least $s-\delta$ for large $X$. Apply the uniform estimate. Conversely every multiple of $2^{\lceil s\rceil+2}$ up to $X$ fails, since $a(a-1)>s^2$ for these multiples. This gives the matching lower bound. $\square$

For instance $\delta=1$ gives a density-one set with a fixed quadratic budget. The exceptional set can still contain all sufficiently large powers of two. A group satisfying the structural hypotheses of Recovery can be treated even on exceptional orders.
