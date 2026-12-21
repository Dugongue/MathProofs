# Near-endpoint and logarithmic estimates for affine averaging

Use the setup of [Quantitative Fourier cancellation](AffineOperator.md). Let
$$
 \omega(s)=\sup_{|u|,|d|\le s}|K\setminus h_{u,d}^{-1}K|
$$
for $s>0$. We keep the same marginal bound and replace the decay factor in (2) there as follows, with $R=2+|v|$.

* If $\omega(s)=O(s^\alpha)$ with $0<\alpha\le1$, one law works with factor $R^{-\alpha/2}(\log R)^2$. In particular one obtains all the subcritical powers at once.
* If $\omega(s)=O((\log(1/s))^{-1-\delta})$ for some $\delta>0$ at zero, one law works with factor
$$
                (\log R)^{-\delta/2}(1+\log\log(2R)) .
$$
* More generally a common operator with decay tending to zero exists under
$$
                \sum_{j\ge1}(2^j\omega(2^{-2^j}))^{1/3}<\infty.
$$

Here a common operator means a probability on affine maps all sending one retained subset of $K$ into $K$, for which (3) of that note holds with the indicated bound. The discarded part of $K$ has length less than $c/2$. Consequently one gains uniform estimates against all source laws with the required bounded marginals. This additional operator assertion differs from the qualitative conclusion already available for arbitrary compact hosts.

## Variable scales

Use square widths $s_n=r2^{-l_n}$ with strictly increasing nonnegative integer depths $l_n$, $l_0=0$. Take $M_0=1$ and nondecreasing powers of two $M_n$ as the counts at level $n$. At each step choose $M_{n+1}/M_n$ children per node, independently with replacement among the subcells at the next depth. The cost of the edge deletions is bounded by
$$
              C\sum_{n\ge0}M_{n+1}\omega(C s_n).
 \tag{1}
$$
This includes levels with only one child per node.

For the increment in operator norm, with $M=M_{n+1}$, $s=s_{n+1}$ and $l=l_{n+1}$, the following holds almost surely for every sufficiently late level, provided $M/l\to\infty$:
$$
 \|T^{(n+1)}_v-T^{(n)}_v\|\le C\sqrt{l/M}\min(1,1/(s |v|)),\qquad |v|\le 2^{4l}.
 \tag{2}
$$
For the count in the trace proof, a word of length $2k$ using $a\le k$ distinct labels has at most $\binom{M}{a}a^{2k}$ possibilities. When $M\ge k$, this is at most
$$
 e^a M^a a^{2k-a}\le e^k M^k k^k
$$
since $a\le k\le M$. Thus the factor $(Ck)^{2k}$ in the moment estimate may be replaced by $(Ck)^k$. Set $k=l$ and choose the constant in (2) sufficiently large that the tail estimate at any one frequency is at most $C_r2^{-20l}$. Use the mesh of spacing $2^{-8l}$ as before. In the schedules below $M\le C 2^l$, so the mesh errors fit (2).

For the power case use $l_n=n$ and $M_n$ within a factor two of
$$
         \max_{0\le i\le n}2^{\alpha i}/(1+i)^2.
$$
Round up to powers of two. The cost (1) tends to zero with $r$ by summability, and (2) gives increments bounded by
$$
 C_r(1+l)^{3/2}2^{-\alpha l/2}\min(1,2^l/|v|).
$$
Beginning at depth $\lceil\log_2 R/4\rceil$ and summing the two geometric ranges as in the companion note proves the first assertion.

For the logarithmic case let $l_n=2^{n-1}$ for $n\ge1$. At level $n+1$ take the rounded-up running maximum of one and $l_{n+1}^{1+\delta}/(1+n)^2$. The summands of (1) for large $n$ are bounded by $C/(1+n)^2$ uniformly for $r$ sufficiently small, so dominated convergence gives arbitrarily small cost. Start at the first depth $l_n\ge\log_2 R/4$, which is at most $\log_2 R/2$ for large $R$. The initial operator has norm $O_r(R^{-1/2})$. For subsequent steps sum the bounds $C(1+i)l_{i+1}^{-\delta/2}$ for $i\ge n$ obtained by discarding the minimum in (2). Their sum has the claimed order.

For the final criterion keep these same depths. For $n\ge1$ take $M_{n+1}$ to be $l_{n+1}$ times the rounded-up power of two comparable to
$$
 \max\{1,\ \min(n^4,(l_n\omega(2^{-l_n}))^{-2/3})\},
$$
interpreting a zero modulus as infinite reciprocal. To ensure monotonicity of the entire count, observe that $l_{n+1}=2 l_n$ and $l_n\omega(2^{-l_n})$ increases by at most a factor of two from the preceding value. Thus the rounded factor can drop by at most two. Take $M_1=1$. The hypothesis makes $M_{n+1}/l_{n+1}$ tend to infinity and bounds the sum of the square roots of the inverse ratios by a constant times
$$
 \sum_{n\ge1}\big(n^{-2}+(l_n\omega(2^{-l_n}))^{1/3}\big).
$$
For $Cr\le1$, the summands of (1) are eventually bounded by $C'(l_n\omega(2^{-l_n}))^{1/3}$. Again the total cost tends to zero. Beginning at the same initial depth, the remaining norm bound is the tail of a convergent series and therefore tends to zero. In every case the transfer to conditional cancellation follows by the last step of the companion argument.
