# Uniform translations through random intervals

Let $Z_j$ be independent uniform points in $[0,1]$ and let
$$
 E=[0,1]\setminus\bigcup_j(Z_j,Z_j+\ell_j),\qquad
 0<\ell_j<1,\quad \sum_j\ell_j<1 .
$$
The lengths are deterministic. For compact nonempty $K\subset\mathbb R$ write
$$
 X_E(K)=\{x\in[0,1]:x+K\subset E\}.
$$
For patterns containing zero this is the entire set of real translations. We establish a dichotomy for fractal patterns and a uniform embedding result in which even the pattern may be chosen after seeing the random host.

**Examples.**

* Fix a compact Ahlfors $d$-regular pattern $A\subset[0,1]$ with $0\in A$ and $0<d<1$. Write $d_j=\log_2(1/\ell_j)$. If
$$
 \sum_{d_j\le D}\ell_j^{1-d}=O(D),
 \tag{1}
$$
then almost surely every sufficiently small nonzero $t$ admits a translate of $tA$ in $E$, and $\dim_H X_E(tA)\to1$ as $t\to0$. If (1) fails, almost surely there is **no** translate of $tA$ in $E$ for any $t\ne0$. Equality in the order bound belongs to the embedding side.
* Under (1) with $d<1/2$, almost surely for each $s<1$ there is a $\sigma>0$ such that every Lipschitz map $f:A\to[-\sigma,\sigma]$ of Lipschitz constant at most $\sigma$ satisfies $\dim_H X_E(f(A))\ge s$. No injectivity or monotonicity is required.
* For arbitrary summable lengths as above and a fixed $0<r<1$, almost surely there is $\sigma>0$ such that **all** sequences $|b_i|\le\sigma r^i$, chosen even after seeing $E$, satisfy
$$
 \dim_H X_E(\{0,b_1,b_2,\ldots\})=1 .
$$

The last result is an assertion for random hosts. For a deterministic construction avoiding a fixed geometric sequence see [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). For background on uniform estimates in parameterized random constructions see [Shmerkin and Suomala](https://arxiv.org/abs/1409.6707). In our argument a single interval can affect translations in many different regions. We expose one interval at a time and use its total influence, without assuming independence between spatial regions.

## 1. A uniform estimate for compact families

For $r>0$ put
$$
 W(K,r)=|K+[0,r]|.
$$
This is also the length of the set of possible starts of an open interval of length $r$ hitting a fixed translate of $K$, ignoring endpoints. Replacing closed neighborhoods by open ones changes no length, since gaps in $K$ of length at least $r$ are finite in number inside its convex hull.

Let $\mathscr K$ be a deterministic family of nonempty compact subsets of $[-1,1]$. At every sufficiently large integer $n$, suppose the family admits a finite Hausdorff-distance net of radius $\delta_n=2^{-n}n^{-2}$ with centers in the family and log cardinality at most $C2^{\gamma n}$, where $\gamma>0$. In this section the starts can be more general. Expose them in increasing order of $d_j$ with deterministic tie breaking. Assume that given the preceding starts, the conditional density of $Z_j$ on the line is bounded by a deterministic $B_j\ge1$. Put
$$
 b_j=B_j\sup_{K\in\mathscr K}W(K,\ell_j),\qquad
 \lambda=\limsup_{D\to\infty}\frac{\sum_{d_j\le D}b_j}{D\log2}.
$$
Here $D$ runs over positive integers. Suppose that for some $0<\rho\le1$,
$$
 b_j\le C2^{-\rho d_j},\qquad \lambda+\gamma<\rho .
 \tag{2}
$$

**Theorem 1.** Almost surely for every
$$
 0<s<1-\frac{\lambda}{\rho-\gamma}
$$
there is $\sigma>0$ such that $\dim_H X_E(K)\ge s$ for all $K\in\mathscr K$ contained in $[-\sigma,\sigma]$. If $\lambda=0$ the conclusion holds with $s=1$ and a single $\sigma$.

The quantifier over the family follows from estimates on finite lists of deterministic approximations. No measurability of the eventual choice of $K$ is needed.


### Preparing a common initial interval set

Write $b=1-\sum_j\ell_j>0$. Level $n$ contains the finitely many holes with $n-1<d_j\le n$. For a large integer $N$ choose $\sigma_N>0$ so small that removing the holes before level $N$ enlarged by $\sigma_N$ on each side, together with endpoint margins $\sigma_N$, always leaves a closed subset $I_N$ of $[0,1]$ of length at least $b/2$. Such a choice is deterministic by the length bound. An $x\in I_N$ passes the early tests for every $K\subset[-\sigma_N,\sigma_N]$.

Fix a finite string of net centers $K_n$, one at each level from $N$ through $D$. Start with Lebesgue measure restricted to $I_N$. At level $n$ test $x+K_n$ against each interval enlarged by $\delta_n$ on the two sides. This ensures that every compact set at distance at most $\delta_n$ from $K_n$ passes the original test if the enlarged one is passed.

Given the past, the failure probability $p_j(x)$ satisfies
$$
 p_j(x)\le B_j W(K_n,\ell_j+2\delta_n)
       \le(1+2n^{-2})b_j=:\widetilde b_j.
 \tag{3}
$$
Indeed $W(K,r)/r$ is nonincreasing. For a finite ordered set this follows by writing the neighborhood length as $r$ plus the sum of the gaps truncated at $r$, and the compact case follows by approximation. Use jointly measurable versions of the probabilities from the conditional distribution kernels. The histories are finite lists of real variables, so such kernels exist. The density bound can be imposed off a single null set for the countably many steps.

At each step multiply the measure's density by the indicator of passing divided by $1-p_j(x)$. For large enough $N$ the denominators exceed $1/2$. The masses on fixed subintervals are martingales, including the total mass. Fix numbers
$$
 \alpha>\lambda,\qquad \beta>0,\qquad
 \alpha+\beta+\gamma<\rho .
 \tag{4}
$$
Through any part of level $n$, the current density is bounded by
$$
 \prod_{\substack{j: \ N-1<d_j\le n}}(1-\widetilde b_j)^{-1}
 \le C_\alpha 2^{\alpha n}.
 \tag{5}
$$
This is uniform in $N$ and the string of net centers. For the logarithm, $\sum_{d_j\le n} b_j=O(n)$ and the higher-order error $\sum b_j^2$ is finite by (2), summing over levels. The extra factors $1+2n^{-2}$ in (3) alter the sum by $o(n)$, by splitting at a fixed large cutoff. In case $\lambda=0$, (5) holds for every $\alpha>0$.

### A conditional concentration bound

Fix a dyadic interval $J\subset[0,1]$, including the possibility of the whole interval. Write $M$ for its mass just before a given test in level $n$, and $\Delta M$ for the increment. The measure of the set of base points removed by the new test is at most $W(K_n,\ell_j+2\delta_n)$ in Lebesgue measure, for **each** choice of the new start. Therefore (3) and (5) imply
$$
 |\Delta M|\le C 2^{\alpha n} b_j,\qquad
 \mathbb E(|\Delta M|\mid\text{past})\le C b_j M.
 \tag{6}
$$
For the second bound integrate the conditional absolute deviation of the Bernoulli variable from its mean divided by $1-p_j(x)$. Thus the conditional second moment is at most $C 2^{\alpha n}b_j^2 M$.

Let $m$ be the mass on $J$ at the start of this level and $H=\max(m,2^{-\beta n})$. Condition on the history at that time. Stop taking increments after the first time the change from $m$ has absolute value greater than $n^{-2}H$. Before that crossing $M\le2H$. For the stopped process the increments are bounded by $C2^{-(\rho-\alpha)n}$ and the sum of the conditional second moments is at most
$$
 Cn 2^{-(\rho-\alpha)n} H,
$$
using $\sum_{n-1<d_j\le n}b_j=O(n)$. The resulting crossing probability is at most
$$
 2\exp\{-c n^{-5}2^{(\rho-\alpha)n}H\}
 \le 2\exp\{-c n^{-5}2^{(\rho-\alpha-\beta)n}\}.
 \tag{7}
$$
For completeness, if centered martingale increments $Y$ are bounded by $L$ and the sum of their conditional second moments is at most $V$, then for $0\le u\le1/L$ use $e^{uY}\le1+uY+2u^2Y^2$. Iteration with the compensating factor $\exp(-2u^2\mathbb E(Y^2\mid\text{past}))$ at each step gives an upper-tail bound $\exp(-u a+2u^2V)$ at height $a$. Use $u=\min(1/L,a/(4V))$ and both signs for the stopped sum. This yields (7), with zero variances handled directly.


### Uniform passage to the limit

At level $n$ there are fewer than $2^{n+1}$ dyadic intervals through depth $n$, and the number of possible strings of centers through that level has logarithm $O(2^{\gamma n})$. The union bound in (7) is summable by (4). With probability tending to one as $N\to\infty$, every string from that $N$ onward and every $J$ of depth at most $n$ satisfy, at every $n\ge N$,
$$
 |M_n(J)-M_{n-1}(J)|\le n^{-2}\max\{M_{n-1}(J),2^{-\beta n}\}.
 \tag{8}
$$
Here $M_n$ denotes mass after the completed level and $M_{N-1}$ denotes the starting measure. Consequently, almost surely at least one sufficiently large $N$ works. Fix a realization and one such $N$.

For each $K$ in the assertion with $\sigma=\sigma_N$, use an infinite string of net approximations to $K$. By (8) the total mass stays bounded above and bounded below by $b/4$ for large $N$, since the factors $1\pm n^{-2}$ have tail products tending to one and the additive errors are summable. Take a subsequential weak limit. Every passing set for an enlarged open hole is closed in $x$, and every member of the string through sufficiently late levels passes that test in the support of its measure. The limit is thus supported on $X_E(K)$ by the approximation property and the initial margins.

For a dyadic interval $J$ of depth $j$ and $D\ge\max(j,N)$, (5) and (8) bound the masses after every later level by
$$
 C\left(2^{\alpha D-j}+2^{-\beta D}\right).
$$
The same bound holds up to a constant for the limit by taking the relative interior of a union with the two adjacent intervals. Choose $D=\lceil j/(\alpha+\beta)\rceil$ for large $j$, which is at least $j$ by (4). This gives a nonzero measure with interval bound $C' |J|^{\beta/(\alpha+\beta)}$. The dimension conclusion follows by the mass distribution principle, taking $\alpha$ down to $\lambda$ and $\beta$ up to $\rho-\gamma-\lambda$ through countably many choices. If $\lambda=0$, first obtain (8) with a single pair $\alpha,\beta$ satisfying (4). Then (5) can be used with arbitrarily small positive exponents while keeping this same $\beta$ and $N$ in the interval bound. This gives dimension one for every indicated $K$ with the same $\sigma_N$. This proves Theorem 1.

## 2. A criterion for full dimension of the set of copies

Return to independent uniform starts. Let $A\subset[0,1]$ be nonempty compact with $0\in A$ and upper box dimension $d<1$. Write
$$
 \theta_\sigma=
 \limsup_{D\to\infty}
 \frac{\sum_{d_j\le D}W(\sigma A,\ell_j)}{D\log2},
 \qquad
 \theta=\lim_{\sigma\downarrow0}\theta_\sigma.
$$
The limit exists by monotonicity of $W(\sigma A,r)$ in $\sigma$ using the gap formula. Write $\mathcal C_A=\{(x,t):t\ne0,\ x+t A\subset E\}$.

**Theorem 2.** Almost surely,
$$
 \dim_H\mathcal C_A=2\quad\Longleftrightarrow\quad\theta=0 .
$$
More precisely, $\theta>2$ implies emptiness, and for $0\le\theta\le2$ one has $\dim_H\mathcal C_A\le2-\theta$. If $\theta<1-d$, then
$$
 \liminf_{t\to0,\ t\ne0}\dim_H X_E(tA)\ge1-\frac{\theta}{1-d}.
 \tag{9}
$$
In particular the lower bound is uniform over every sufficiently small dilation for any strict decrease of its right side.

**Proof of the upper estimates.** Restrict $t$ to a compact band with $|t|\ge\sigma>0$. Cover the possible parameter region by $O(D^2 2^{2D})$ squares of side $2^{-D}/D$, taking one representative in each square for which the geometric condition $x+tA\subset[0,1]$ is possible, chosen to satisfy this condition. Every point moves by at most $2\cdot2^{-D}/D$ throughout its square. At length $\ell_j\ge2^{-D}$ the set of starts hitting a point of the representative copy with margin $2\ell_j/D$ on both sides has length at least
$$
 (1-4/D)W(\sigma A,\ell_j)-\ell_j
$$
inside $[0,1]$. In fact the trimmed length is $(1-4/D)\ell_j$, before translation and taking all points of the copy. Use monotonicity in $|t|$ and the gap formula again. At most $\ell_j$ is lost at the left boundary and none at the right. These starts exclude the entire square. Thus the expected number of surviving squares is at most
$$
 C D^2 2^{2D}\exp\left(-(1-4/D)\sum_{d_j\le D}W(\sigma A,\ell_j)\right)
$$
by independence and the total length bound. Along a subsequence realizing $\theta_\sigma$ this proves emptiness if $\theta_\sigma>2$ and an upper bound $2-\theta_\sigma$ otherwise, by taking expected covering costs and Fatou's lemma. Exhausting all nonzero dilations by countably many bands gives the claims.


**Proof of the lower estimates.** For each $\sigma\in(0,1]$ take $\mathscr K=\{tA: |t|\le\sigma\}$. Its nets satisfy the required bound for every $\gamma>0$, by using a grid of $t$ values. By the upper box dimension, for every $0<\rho<1-d$ one has $W(A,r)\le C_\rho r^\rho$ for $0<r<1$, using a cover by intervals of length $r$. Thus (2) holds whenever $\theta_\sigma+\gamma<\rho$, with $\lambda=\theta_\sigma$. For any fixed such $\sigma$ Theorem 1 yields the corresponding uniform bound for all sufficiently small $t$. Let $\sigma$ decrease to zero, $\rho$ increase to $1-d$ and $\gamma$ decrease to zero through countably many choices. This gives (9).

If $\theta=0$, all sufficiently small nonzero $t$ have translation dimension at least $s$ for each fixed $s<1$, the size of the band depending on $s$. Hence $\dim_H\mathcal C_A\ge1+s$. Indeed, if its $(1+s)$-dimensional Hausdorff measure were zero, covers by balls with diameters tending to zero and summably small $(1+s)$-cost would give slice covers with $s$-cost tending to zero for almost every $t$, by integration. Use a strictly smaller exponent than the uniform slice bound to get a contradiction. Letting $s\uparrow1$ completes the proof.

## 3. A full or empty dichotomy, and simultaneous Lipschitz images

Let $N(A,r)$ denote the maximal cardinality of a subset whose distinct points are separated by more than $r$. Assume for some $\delta>0$ that
$$
 N(A,r)\ge c(R/r)^\delta N(A,R)
 \qquad(0<r<R\le1).
 \tag{10}
$$
This holds, for example, under a positive lower Assouad dimension bound. Indeed take an $R$-separated set and use the lower covering estimate in the balls of radius $R/4$ centered there, combining separated subsets and treating $r$ comparable with $R$ by monotonicity. Ahlfors $d$-regular sets have $N(A,r)\asymp r^{-d}$ by disjoint small balls and the cover from a maximal separated set, so satisfy (10) directly.

**Corollary.** Under (10) and $d=\overline{\dim}_B A<1$, there are exactly two possibilities.

* If $\sum_{d_j\le D}W(A,\ell_j)=O(D)$, then almost surely $\dim_H X_E(tA)\to1$ as $t\to0$ through nonzero values.
* Otherwise almost surely no affine copy occurs.

In fact $rN(A,r)\le W(A,r)\le3rN(A,r)$, using disjoint intervals for the first bound and maximality for the second. Thus $W(\sigma A,r)\le C\sigma^\delta W(A,r)$ for $r\le\sigma\le1$, by (10). At each fixed $\sigma$ only finitely many $r=\ell_j$ exceed it. Hence $\theta_1<\infty$ implies $\theta=0$. Conversely $W(\sigma A,r)\ge\sigma W(A,r)$ by scaling and monotonicity in $r$. If $\theta_1=\infty$ then $\theta=\infty$. Theorem 2 gives the dichotomy, including (1) for regular sets.

**Lipschitz images.** For any compact $A\subset[0,1]$ of upper box dimension $d<1/2$ containing zero, the following holds even without (10). If $\theta<1-2d$, then almost surely for each
$$
 s<1-\frac{\theta}{1-2d}
$$
there is $\sigma>0$ such that every Lipschitz map $f:A\to[-\sigma,\sigma]$ with Lipschitz constant at most $\sigma$ satisfies $\dim_H X_E(f(A))\ge s$.

To prove it, fix $0<\sigma_0\le1$ and take the family of images for the bounds $\sigma_0$. Each such image has
$$
 W(f(A),r)\le W(\sigma_0 A,r).
$$
For a finite ordered source set, append the image points in source order. Each new interval contributes at most $r$ or the distance from the preceding image point, whichever is smaller. The distance is bounded by $\sigma_0$ times the source gap. Sum and approximate the compact set by a nested sequence of finite nets, using the open neighborhoods for passage to the limit. This proves the inequality without assuming that $f$ is monotone.

For any $\gamma>d$ this family has nets with the logarithmic bound in Theorem 1. Take a $\delta_n/8$-net of the source of cardinality $O(\delta_n^{-d'})$ with $d<d'<\gamma$. Round the images on it to a grid of step $\delta_n/8$ and choose one actual map for each realized code. The uniform distance between two maps with the same code is at most $\delta_n$ by the Lipschitz bound, and the log cardinality is $O(\delta_n^{-d'}\log(1/\delta_n))=O(2^{\gamma n})$. Apply Theorem 1 with $\rho<1-d$ and $\lambda\le\theta_{\sigma_0}$ and take countable limits as before. Restricting both the range and Lipschitz constant to the smaller final $\sigma$ yields the assertion.

## 4. An entire family of sequences after observing the host

Fix $p\ge1$ and suppose
$$
 \sum_{d_j\le D}\ell_j(1+d_j)^p=o(D).
 \tag{11}
$$
Almost surely there exists $\sigma>0$ such that all sequences $|b_i|\le\sigma 2^{-i^{1/p}}$ have
$$
 \dim_H X_E(\{0,b_1,b_2,\ldots\})=1.
$$
Indeed take the full family $|b_i|\le 2^{-i^{1/p}}$. For length $r=2^{-d}$ only the first $O((1+d)^p)$ terms have to be counted separately and the rest fit in $[-r,r]$. Thus $W(K,r)\le C r(1+d)^p$ uniformly. The net at radius $\delta_n$ uses only $O((1+n)^p)$ entries, each rounded at comparable precision, with log cardinality $O((1+n)^{p+1})$. Conditions (2) hold with $\lambda=0$, so the simultaneous conclusion follows from Theorem 1. The same proof permits any fixed positive constant multiplying $i^{1/p}$ in the exponent. For $p=1$, (11) follows from summability of the lengths by splitting at a fixed depth. This proves the geometric assertion at the start.

For $p>1$, combine this result with [Random intervals and exact dimensions](RandomPhase.md). In the example there satisfying (11) but with $\sum_j\ell_j(1+d_j)^{p-1}=\infty$, almost surely all sufficiently small dilations of $A_p$ have translation sets of dimension one, yet even the union of those translation sets has Lebesgue measure zero.
