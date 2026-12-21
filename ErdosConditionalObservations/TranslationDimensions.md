# Exact dimensions of translation sets for patterns chosen after the random host

Let
$$
 E=[0,1]\setminus\bigcup_j(Z_j,Z_j+\ell_j)
$$
where the starts $Z_j$ are independent and uniform on $[0,1]$, the lengths are deterministic, $0<\ell_j<1$, and $\sum_j\ell_j<1$. For compact nonempty $K\subset[-1,1]$ write
$$
 X(K)=\{x\in[0,1]:x+K\subset E\},\quad
 W(K,r)=|K+[0,r]|,\quad d_j=\log_2(1/\ell_j).
$$
Let $N(K,r)$ be the least number of intervals of length $r$ covering $K$. The class of patterns in this note consists of **all** compact sets $K$ of upper box dimension zero, or equivalently $N(K,2^{-n})=2^{o(n)}$. The subexponential bounds can differ from pattern to pattern.

Define
$$
 L_K(n)=\frac1{\log 2}\sum_{d_j\le n}W(K,\ell_j),\qquad
 \lambda(K)=\limsup_{n\to\infty}\frac{L_K(n)}n,\qquad
 h_K(D)=\inf_{n\ge D}\{n-L_K(n)\}.
 \tag{1}
$$
The arguments $D,n$ are positive integers. In using $h_K$ we will have $n-L_K(n)\to+\infty$. The cost $L_K(n)$ depends only on the pattern and the hole lengths. The infimum prices a cover at scale $D$ by using a potentially cheaper cover at a later scale $n$.

## 1. Statement

**Theorem.** With probability one, all the following hold simultaneously, even for patterns selected after observing $E$.

1. For every pattern $K$ in the class with $X(K)\ne\varnothing$,
$$
 \dim_H X(K)\le\underline{\dim}_B X(K)\le(1-\lambda(K))_+ .
 \tag{2}
$$
2. For every pattern $A$ in the class such that for some $0<u\le1$,
$$
 \frac{n-L_{uA}(n)}{\log n+\log N(uA,2^{-n})}\longrightarrow+\infty,
 \tag{S}
$$
there exists $t_0>0$ such that for **each** $0<|t|\le t_0$, writing $K=tA$, the set $X(K)$ contains a nonempty perfect subset and
$$
 \log_2 N(X(K),2^{-D})=(1+o(1))h_K(D).
 \tag{3}
$$
Moreover,
$$
 \begin{aligned}
 \dim_H X(K)&=\underline{\dim}_B X(K)=1-\lambda(K),\\
 \dim_P X(K)&=\overline{\dim}_B X(K)=\limsup_{D\to\infty} h_K(D)/D.
 \end{aligned}
 \tag{4}
$$
Condition (S) is automatic if $\inf_{0<u\le1}\lambda(uA)<1$. It also covers some critical cases where the Hausdorff dimension is zero. Here $\dim_P$ denotes packing dimension. The same probability-one event works for all $A$ and all the dilations in the assertion. The error in (3) need not be uniform across patterns.

For instance, take $p>1$ and $A=\{0\}\cup\{2^{-i^{1/p}}:i\ge1\}$. For fixed $t\ne0$, as $d\to\infty$,
$$
 W(tA,2^{-d})=2^{-d}\{d^p+O_{p,t}(d^{p-1}\log d)\}.
$$
Indeed the points through depth $d-C\log d$ are separated by more than $2^{-d}$ for large $C$, by the mean value theorem, and everything beyond depth $d$ fits in a span of length $O_t(2^{-d})$. Thus if
$$
 \lambda=\limsup_{n\to\infty}\frac{\sum_{d_j\le n}\ell_j d_j^p}{n\log 2}<1,
$$
then $\lambda(tA)=\lambda$ by splitting off bounded depths. The dimension of every sufficiently small nonzero dilation's translation set is exactly $1-\lambda$. See [Random intervals and exact dimensions](RandomPhase.md) for the different law when translation and dilation vary jointly.

More generally these exact formulas do not require the pattern to be countable. They strengthen the lower bound for families in [Uniform translations](UniformTranslations.md) in the zero upper box dimension setting by using the individual neighborhood sum at every level. We give the concentration and covering arguments here.

## 2. A countable set of simultaneous estimates

Group holes into levels $n-1<d_j\le n$, using a fixed order inside each level. Put $\delta_n=2^{-n}n^{-2}$. Fix one deterministic rounding rule at each $n$ which assigns to $K$ a finite set $K_n$ of grid points of mesh $\delta_n$ in $[-1,1]$ with Hausdorff distance at most $\delta_n$ from $K$. For instance record one grid endpoint for each occupied grid cell.

For each $K$ we have
$$
 \# K_n\le C n^2 N(K,2^{-n})=2^{o(n)}
$$
by subdividing an interval cover into mesh intervals. Consider strings of rounded sets starting at any level $N\ge10$ and satisfying
$$
 \# K_n\le 2^{n/4}\qquad (n\ge N).
 \tag{5}
$$
Every pattern in the class has this property from some level onward, as do all contractions $tK$ with $|t|\le1$, uniformly for fixed $K$. For any finite string ending at $n$ let $m_n$ be the largest number of grid points at any level of the string. There are at most $\exp(Cn^2 m)$ strings through level $n$ with $m_n=m$, because each grid point uses $O(n+\log n)$ bits and there are at most $n$ levels.

The gap formula for $W$ is $r$ plus the sum over gaps in the convex hull of the gap lengths truncated at $r$. In particular $W(K,r)/r$ is nonincreasing in $r$ and $W(tK,r)$ is nondecreasing in $|t|$. Approximating $K$ by $K_n$ changes neighborhood lengths at radius $\ell_j$ in level $n$ by a relative factor $1+O(n^{-2})$. To check this, inclusion in the other set's $\delta_n$-neighborhood bounds each length by the other at radius $\ell_j+2\delta_n$. Apply the gap formula. The same comparison holds if we first increase or decrease the radius by at most $8\delta_n$ at large $n$.


At level $n$ make one of the following two choices throughout the construction.

* For a lower bound, test $x+K_n$ against each open hole enlarged on both sides by $\delta_n$.
* For an upper bound, test $x+K_n$ against each hole trimmed on both sides by $3\delta_n$.

Let $w_j$ be $W(K_n,\ell_j+2\delta_n)$ or $W(K_n,\ell_j-6\delta_n)$ respectively for the current hole. These are bounds on the failure probabilities for fixed $x$ and also on the lengths of the failed translation sets at fixed starts. Since $n\ge10$ and (5) holds, we have
$$
 w_j\le 3m_n2^{-n}<1/2,\qquad
 \sum_{j\text{ in level }n} w_j^2\le 9m_n^2 2^{-n}\le 9\cdot2^{-n/2},
 \tag{6}
$$
using the bound $2^n$ on the number of holes in the level. Define for the given string and test type
$$
 A_n=\frac1{\log2}\sum_{j: \ N-1<d_j\le n}w_j,\qquad
 B_n=n^{10}m_n^4 2^{A_n-n}.
$$

Start with Lebesgue measure on $[0,1]$ for the upper tests. For the lower tests choose deterministic $\sigma_N>0$ so small that, regardless of the earlier starts, the closed set $I_N$ remaining after the holes before level $N$ enlarged by $\sigma_N$ on each side and the endpoint margins of width $\sigma_N$ has length at least $b/2$ with $b=1-\sum_j\ell_j$. This is possible by finiteness of the initial holes. Start with Lebesgue measure on $I_N$. In both cases at each hole multiply the density by its passing indicator divided by its pointwise passing probability. This defines a martingale when integrated on any fixed interval, by independence of the next start. The density through level $n$ is at most
$$
                  C_3 2^{A_n}
 \tag{7}
$$
since $\sum w_j^2$ is uniformly bounded by (6).

Write $M_n(J)$ for the mass on $J$ after the completed level, with the initial mass indexed by $N-1$. Almost surely there exists a level $n_0$ such that, for **all** $n\ge n_0$, all starting levels $10\le N\le n$, both test types, all strings satisfying (5), and all dyadic intervals $J\subset[0,1]$ through depth $n$,
$$
 |M_n(J)-M_{n-1}(J)|
 \le n^{-2}\max\{M_{n-1}(J),B_n\}.
 \tag{8}
$$

Indeed fix these choices and condition on the history at the start of the level. Write $H=\max\{M_{n-1}(J),B_n\}$. Stop the increments in this level after the first crossing of the asserted bound. With current mass $m$ before this crossing, $m\le 2H$. A single mass increment $\Delta$ satisfies
$$
 |\Delta|\le C_4 2^{A_n}w_j,\qquad
 \mathbb E(|\Delta|\mid\text{past})\le C_4 w_j m .
$$
The first bound uses (7) on both the removed set and the normalization term. The second integrates the absolute conditional deviation of a Bernoulli variable divided by its success probability. By (6), the sum of conditional variances of the stopped process is at most $C_5 m_n^2 2^{A_n-n}H$ and the increments are at most $C_5 m_n 2^{A_n-n}$. The probability of a crossing is consequently at most
$$
             2\exp\{-c n^6 m_n^2\}.
$$
In detail, for centered increments bounded by $L$ with summed conditional variances bounded by $V$, use $e^{uY}\le1+uY+2u^2Y^2$ for $|Y|\le L$ and $0\le u\le1/L$. Iterating conditional expectations with variance compensation bounds the upper tail at $r$ by $\exp(-ur+2u^2V)$. Use $u=\min(1/L,r/(4V))$ and both signs, with $r=n^{-2}H$. The inequality $H\ge n^{10}m_n^4 2^{A_n-n}$ gives the stated exponent. A zero variance case is immediate. The union bound over $m_n$, at most $\exp(C n^2 m_n)$ strings for this count, at most $n$ initial levels, two choices and fewer than $2^{n+1}$ intervals is summable, proving (8).

Work on the resulting probability-one event for the remainder of the proof. No further probabilistic choices of patterns are required.


## 3. The upper estimate at every resolution

Fix a pattern $K$ with nonempty $X(K)$ and take $N$ sufficiently large for (5) and (8) throughout. In the upper construction, iteration of (8) on $J=[0,1]$ gives
$$
 M_n([0,1])\le C_6\max\{1,\max_{N\le r\le n}B_r\}.
 \tag{9}
$$
Indeed the multiplicative factors $1+r^{-2}$ have bounded product and the additive errors are bounded by $\sum r^{-2}$ times the displayed maximum.

If $y\in[0,1]$ is within $\delta_n$ of $X(K)$, then for each earlier or current tested level $r\le n$ the set $y+K_r$ lies within $2\delta_r$ of a genuine surviving translate. Thus $y$ passes all trimmed tests through $n$. Moreover $y+K_r\subset[-2\delta_r,1+2\delta_r]$, so the probability of failing test $j$ at this $y$ is at least $w_j-C_7\ell_j$. This follows by intersecting its real start set with $[0,1]$, losing at most $O(\ell_j)$ at the two ends. Hence the density there after level $n$ is at least $c\,2^{A_n}$ by $-\log(1-u)\ge u$ and summability of the lengths. By (9) the length of the $\delta_n$-neighborhood of $X(K)$ inside $[0,1]$ is at most
$$
 C_8 2^{-A_n}\max\{1,\max_{N\le r\le n} B_r\}.
$$
A maximal $\delta_n$-separated subset gives a cover by intervals of radius $\delta_n$ and has disjoint intervals of radius $\delta_n/2$ about its points, each of length at least $\delta_n/2$ inside $[0,1]$. We obtain
$$
 \log_2 N(X(K),2^{-n})\le n-A_n+
 \max\left(0,\max_{N\le r\le n}\log_2 B_r\right)+O(\log n).
 \tag{10}
$$

By the neighborhood comparison in Section 2, $\limsup A_n/n=\lambda(K)$, also when infinite. If $\lambda(K)<\infty$ then actually
$$
                         A_n=L_K(n)+O(1),
 \tag{11}
$$
for either test type, since $L_K(r)=O(r)$ implies $\sum_r r^{-2}(L_K(r)-L_K(r-1))<\infty$ by partial summation. Constants may depend on $K,N$.

If $B_n$ is unbounded, take successive record values. At these depths (10) is at most $O(\log n+\log m_n)=o(n)$, giving lower box dimension zero. If $B_n$ stays bounded, (10) gives lower box dimension at most $1-\lambda(K)$ directly, with $\lambda(K)\le1$ in this case. This proves (2).

If $K$ satisfies (S) at $u=1$, then $\lambda(K)\le1$, and by (11) and the estimate $m_n\le C n^2 N(K,2^{-n})$,
$$
             \log_2 B_n=-(1+o(1))(n-L_K(n)).
$$
In particular $B_n$ is bounded. For each large $D$, the infimum in (1) for $h_K(D)$ is attained at some $n\ge D$, since $r-L_K(r)\to\infty$. Applying (10) at this $n$ proves
$$
                   \log_2 N(X(K),2^{-D})\le (1+o(1))h_K(D),
 \tag{12}
$$
since $\log n=o(n-L_K(n))$.


## 4. The lower estimate and common dilations

Fix $A$ and $u$ as in (S). For $K=tA$ with $|t|\le u$, we have
$$
 L_K(n)\le L_{uA}(n),\qquad N(K,2^{-n})\le N(uA,2^{-n}).
$$
All these patterns satisfy (S) at unit scale, and (5) uniformly from some level. In the lower construction the estimate $A_n\le L_K(n)+O(1)$ from (11) is uniform in these $t$ and in $N$, by the same partial summation with $L_K(r)\le L_{uA}(r)=O(r)$. Hence
$$
 \log_2 B_n\le L_{uA}(n)-n+O(\log n+\log N(uA,2^{-n}))
$$
tends uniformly to minus infinity. Choose one sufficiently large $N$ so that $B_n\le1$ and (5), (8) hold for $n\ge N$. Set $t_0=\min(u,\sigma_N)$.

For each $0<|t|\le t_0$ use the lower construction with $K=tA$. The masses on $[0,1]$ stay bounded and at least $b/4$ by (8) and a sufficiently large choice of $N$. Indeed the lower iteration uses factors $1-n^{-2}$ with tail products tending to one and additive errors at most $n^{-2}$. Take a weak limit point $\mu$ of the completed measures. Every support after a given step passes that enlarged open-hole test, whose passing set in $x$ is closed. Each such test implies the corresponding test for $K$ since the distance to $K_n$ is at most $\delta_n$. The initial margin handles all earlier holes and ensures that all translations stay in $[0,1]$. Thus $\mu$ is supported on $X(K)$.

For an interval of length $2^{-D}$ apply (7) at level $D$, then (8) to dyadic neighbors at all later levels. Taking an open neighborhood made of a bounded number of adjacent depth-$D$ intervals before passing to the weak limit gives
$$
 \sup_{|J|=2^{-D}}\mu(J)
 \le C_9\left(2^{A_D-D}+\sup_{n\ge D} B_n\right)
 \le 2^{-(1-o(1))h_K(D)}.
 \tag{13}
$$
The last step uses $\log_2 B_n=-(1+o(1))(n-L_K(n))$ for the lower string as well. In particular $\mu$ is nonatomic since $h_K(D)\to\infty$, and its support is a nonempty perfect set.

Positive total mass and (12) prove (3). Also $\liminf h_K(D)/D=1-\lambda(K)$ by taking $n=D$ for the upper estimate and using $h_K(D)\ge(1-\lambda(K)-\varepsilon)D$ eventually when $\lambda(K)<1$. For $\lambda(K)=1$ use $h_K(D)\ge0$ eventually. The bound (13) gives the Hausdorff lower bound in (4) by the mass distribution principle, with the upper bound already in (2). For packing, let $s<\limsup h_K(D)/D$. Every subset of positive $\mu$ outer measure requires at least $2^{h_K(D)-o(D)}$ intervals of length $2^{-D}$ to cover it. Thus at infinitely many depths it has disjoint balls centered on the subset of diameter comparable to $2^{-D}$ with total $s$-power of the diameters arbitrarily large. This follows by taking a maximal separated subset and using the covering by doubled balls. The packing premeasure at exponent $s$ is infinite for each such subset. In every countable cover of $X(K)$ some member has positive outer measure, so the packing measure of $X(K)$ at this exponent is infinite as well. This gives the lower bound. The reverse inequality follows from the upper box bound, or by summing the packing counts over dyadic size ranges at any strictly larger exponent. This proves (4).

The nonempty lower estimates use only the margin hypothesis (S) in part 2. The zero-dimensional upper bound at $\lambda(K)\ge1$ allows exceptional individual translates.


## 5. A critical family with perfect zero-dimensional sections

Use the stretched exponential $A$ from Section 1, choose $n_1$ sufficiently large and put $n_{j+1}=n_j^4$. At depth $n_j$ take
$$
 \left\lfloor(\log2)(1-n_j^{-1/2})\,2^{n_j}n_j^{1-p}\right\rfloor
$$
holes of length $2^{-n_j}$. The total length can be made arbitrarily small. For every fixed $0<|t|\le1$,
$$
 L_{tA}(n_j)=n_j-\sqrt{n_j}+O_{p,t}(n_j^{1/4}+\log n_j).
$$
Indeed earlier contributions sum to $O_{p,t}(n_j^{1/4})$ and the neighborhood estimate in Section 1 gives the current contribution. Between these levels $L_{tA}$ is constant. Since $\log N(tA,2^{-n})=O(\log n)$, (S) holds with $u=1$ although $\lambda(tA)=1$.

Almost surely **every** sufficiently small nonzero $t$ gives a translation set containing a perfect subset, of Hausdorff dimension zero and packing dimension one. In fact (3) gives
$$
 \log_2 N(X(tA),2^{-n_j})\sim\sqrt{n_j}
$$
since the later minima of $n-L_{tA}(n)$ are much larger. At $D=\lfloor n_j^{3/2}\rfloor$ the value $D-L_{tA}(D)$ is asymptotic to $D$, still below all subsequent minima starting at $n_{j+1}$. This gives packing dimension one by (4). The gap between these behaviors at different resolutions is retained by the future infimum in (1).
