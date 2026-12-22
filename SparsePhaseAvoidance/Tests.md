# Tests for a given pattern

Fix any bounded infinite $A\subset\mathbb R$. Call a compact subset of $[0,1]$ an avoider if it contains no $x+tA$ with $t\ne0$. A test consists of a finite $P\subset A$, a real frequency $f>0$ and an open set $U$ on the unit circle. It deletes the points $y$ with $fy\bmod1\in U$. Its cost is the actual measure deleted in $[0,1]$, at most $(1+1/f)|U|$. It wins at $t$ if every translate of $ftP$ on the circle meets $U$. This is open in $t$ by compactness of the circle of translates.

## 6. A weighted tree of tests

**Theorem 6.** Fix a compact slope band $I$ away from zero. Use a finite rooted tree of closed subintervals, with root $I$ and children covering their parent. At each internal vertex $v$ prescribe a finite probability distribution of tests with expected cost $c_v$. For a child $w$ let $q_{vw}$ bound the probability that the test does not win throughout $w$. At a leaf prescribe any open deletion in the line of cost $c_v$ in $[0,1]$ meeting every copy contained there with slope in that leaf. Then all slopes in $I$ can be blocked at cost at most
$$
\sum_v c_v \prod_{(u,w)\text{ on the path to }v} q_{uw}.
$$
Both the frequency and the set of probes can depend on the full path. If the infimum is zero on each signed dyadic band, there are avoiders of measure arbitrarily close to one.

**Proof.** Draw independently at vertices. Visit a child only if its parent was visited and the test failed to win throughout that child. A surviving slope has a visited branch ending at a leaf, where survival is impossible. The probability of visiting a vertex is bounded by its path product and is independent of its own cost. Sum expectations and choose a realization no worse than the mean. Use summable budgets on the countable bands and take the closed remainder. $\square$

## 7. Paying for residual intervals

**Theorem 7.** Let $P$ consist of $M\ge2$ points with minimum gap $d$. On any interval of length at most $r$ with $|t|\ge a>0$ the slopes can be blocked at cost at most
$$
6(1+\log M)/M
$$
provided $r\,\operatorname{diam}P\le ad/8$. In particular for a partition of a band into $J$ such cells and independent finite random tests of total expected cost $C$, if cell $j$ has whole-cell failure bounds $q_{ij}$ for test $i$, the cost is at most
$$
C+\frac{6(1+\log M)}{M}\sum_{j=1}^J\prod_i q_{ij}.
$$
Different residual cells may use different $M,P$ and corresponding costs.

**Proof.** Subtract one probe from all probes, absorbing it into the translation. Set $s=\min(ad/4,1)$ and first consider $ad\le4$. For translations in $[0,1]$ take the midpoints of $\lceil 2/s\rceil$ equal subintervals, with rounding error at most $s/4$. At a representative slope and each grid translation the probes lie in distinct half-open $s$-cells. Mark each relevant cell independently with probability $p=\log M/M$. Delete its open $s$-neighborhood if marked. The expected loss inside $[0,1]$ is at most $3p$ by multiplicity almost everywhere. At each grid translation with no mark delete the open radius $s$ interval around the translated zero probe. The expected repair cost is at most $6/M$ since $(1-p)^M\le1/M$ and there are at most $3/s$ midpoints. Slope variation moves probes by at most $s/2$, so every hit survives both roundings. When $ad>4$ no copy fits. Apply the repair only to cells missed by every random test and average as above. $\square$

## 8. Fourier tests with moving measures

**Theorem 8.** Suppose for every integer $H\ge1$ and $\epsilon>0$ there are a finitely supported probability $\mu$ on $A$ and $f\ge1$ such that
$$
\sup_{1\le |t|\le 2,\ 1\le j\le H}|\widehat\mu(jft)|<\epsilon.
$$
Then there are avoiders of measure arbitrarily close to one. The measure need not persist between tests. It suffices even to have this condition **off** a union of intervals whose total repair cost from Theorem 7 tends to zero for each fixed $H,\epsilon$.

**Proof.** At a given target cost choose a small open arc about zero. Take a continuous nonnegative bump supported there with integral $b>0$. Approximate it uniformly within $b/4$ by a trigonometric polynomial of degree $H$ (for instance by Fejér means). Choose $\epsilon$ so the sum of the absolute nonconstant coefficients times $\epsilon$ is less than $b/4$. Integration after arbitrary translation and scaling by $ft$ now gives bump average at least $b/4$. Thus the probes meet the arc regardless of translation. For $2^k\le|s|\le2^{k+1}$ use frequency $2^{-k}f$. Its cost is at most $(1+2^k)$ times arc length, so choose that length separately for each $k\in\mathbb Z$. Rescale residual intervals by $2^k$, which preserves the repair inequality. Sum the costs. $\square$

A probability on $\overline A$ with Fourier transform tending to zero yields the hypothesis by finite approximation on each bounded frequency window, recovering the compact conclusion of [Iosevich and collaborators](https://arxiv.org/abs/2609.04456). The hypothesis is about the pattern, whereas [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734) control measures on surviving slopes.

## 9. A test using the actual distribution of surviving slopes

**Theorem 9.** For each $i$ let $E_i\subset[0,2]$ be compact, $\sum_i |[0,2]\setminus E_i|<1$. Choose any nonempty $A_i\subset A$. Write $D_i$ for the slopes carrying a translate of $A_i$ into $E_i$, including zero. For each positive integer $m$ partition $1/m\le |t|\le m$ into finitely many closed cells $J$ with midpoint $t_J$ and radius $r_J$. Put
$$
p_{iJ}=\frac{|[t_J,2t_J]^*\cap (D_i)_{2r_J}|}{|t_J|},
$$
where the star orders endpoints and subscripts denote closed neighborhoods. If for every $m$ the infimum over partitions and finite $n$ of $\sum_J\prod_{i\le n}p_{iJ}$ is zero, there is a positive-measure avoider.

**Proof.** Take independent uniform $R_i\in[1,2]$. The compact set $[0,1]\cap\bigcap_i R_i^{-1}E_i$ has positive measure for every outcome by the loss bound. A surviving slope in $J$ implies $R_i t_J\in(D_i)_{2r_J}$ for all $i$. Each $D_i$ is closed since translations are bounded on bounded slope ranges by one fixed probe. The sum in the hypothesis therefore bounds the outer probability of any survivor in the annulus. Take the countable union of null events. $\square$

This test permits a different resolution at each location, different costs and unrelated subpatterns. A null slope set alone gives no estimate of the required products. None of Theorems 6–9 establishes its small-cost hypothesis for every $A$.