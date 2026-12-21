# Dini continuity suffices for uniform affine Fourier cancellation

Use the notation and hypotheses on the pattern, compact host $K$, positive cost $c$ and scale bands in [Quantitative Fourier cancellation](AffineOperator.md). Write
$$
   h_{u,d}(y)=u+\exp(d)y,\qquad
   \omega(s)=\sup_{|u|,|d|\le s}|K\setminus h_{u,d}^{-1}K|.
$$

**Theorem.** Suppose
$$
                       \int_0^1\omega(s)\,\frac{ds}{s}<\infty .
                       \tag{1}
$$
For every sufficiently small square of map parameters $[0,r]^2$ there exists a probability $\rho$ supported in the square and an open deletion of length less than $c/2$ from $K$ such that all maps in $\operatorname{supp}\rho$ take the retained part of $K$ into $K$. For the bounded interval $B$ of the cited note we have
$$
 T_v F(y)=\int e^{2\pi i v d}F(u+\exp(d)y)\,d\rho(u,d),\qquad
             \|T_v\|_{L^2(\mathbb R)\to L^2(B)}\to0
                          \quad(|v|\to\infty).
 \tag{2}
$$
Thus a single family of maps gives cancellation uniformly against all input tests of unit $L^2$ norm. The same operators apply simultaneously to every compatible source law.

This improves the summability condition in [Near-endpoint and logarithmic estimates](AffineModuli.md). If the host is obtained by deleting open gaps of lengths $a_j$ from a compact interval, it suffices that $\sum_j a_j\log(e/a_j)$ converge, omitting any finitely many lengths above one from this sum. Indeed the modulus is then bounded by $C(s+\sum_j\min(a_j,s))$ for small $s$, by tracking the two endpoints of each gap under the affine changes. Integrating this bound gives (1).

We shall also obtain, when $\omega(s)=O((\log(1/s))^{-1-\delta})$ for some $\delta>0$, the norm estimate for every prescribed $\epsilon>0$
$$
       O_\epsilon\left((\log R)^{-\delta/2}
                          (1+\log\log R)^{1/2+\epsilon}\right),
       \qquad R=2+|v|.
 \tag{3}
$$
The key is to work separately on spatial frequency bands. At a given band only boundedly many generations of the random construction need a probabilistic bound.

## 1. Choice of the tree

Use the affine tree of [Near-endpoint and logarithmic estimates](AffineModuli.md) with $l_0=0$, $l_n=2^{n-1}$ for $n\ge1$, and square widths $s_n=r2^{-l_n}$. By monotonicity of the modulus, (1) implies
$$
                   \sum_{n\ge1} l_n\omega(2^{-l_n})<\infty ,
$$
as seen by integrating between $2^{-l_n}$ and $2^{-l_{n-1}}$ for $n\ge2$. Choose nondecreasing $A_n\to\infty$ with $1\le A_n\le n$ such that the series remains convergent after multiplying its terms by $A_n$. For example increase the weight to $j$ on a sufficiently late tail of sum less than $2^{-j}$, taking the successive thresholds strictly increasing and at least $j$.

Take $M_0=M_1=1$ and $M_{n+1}$ equal to $l_{n+1} A_n$ rounded up to a power of two for $n\ge1$. For the quantitative alternative (3) instead use the rounded running maximum, at step $n+1$, of one and
$$
                    \frac{l_{n+1}^{1+\delta}}{(1+n)^{1+2\epsilon}} .
$$
In both cases $M_n/l_n\to\infty$, $M_n=O(2^{l_n})$, and
$$
                   \sum_{n\ge0} M_{n+1}\omega(C s_n)\longrightarrow0
                   \quad(r\downarrow0).
$$
Indeed for $Cr\le1$ use the preceding weighted sum or the summable bound $O((1+n)^{-1-2\epsilon})$, respectively, and dominated convergence.

Use the stated numbers of squares, taking $M_{n+1}/M_n$ children per node uniformly with replacement and independent futures. Let $\rho_n$ be the average of normalized area on these squares and $\rho$ the limiting map law. The edge argument in [Quantitative Fourier cancellation](AffineOperator.md) gives the required open deletion for sufficiently small $r$. Let $T_v^{(n)}$ denote the operators with $\rho_n$. Take a smooth real cutoff $\chi$ of compact support equal to one on $B$. The estimates below have constants allowed to depend on $\chi,r$.

The increment estimate (2) of [Near-endpoint and logarithmic estimates](AffineModuli.md), on an interval containing the support of $\chi$ and restricting inputs to a bounded interval containing every relevant image, gives almost surely
$$
 \|\chi (T_v^{(n+1)}-T_v^{(n)})\|_{2\to2}
        \le C\sqrt{l_{n+1}/M_{n+1}}
                 \qquad (|v|\le2^{4 l_{n+1}})
 \tag{4}
$$
for all sufficiently late $n$. Only the count assumptions $M_n/l_n\to\infty$ and $M_n=O(2^{l_n})$ enter that estimate. Fix a realization satisfying (4).

## 2. A band sees only a bounded number of generations

Take $V=|v|$ large. Consider either the input space with Fourier support $|\xi|\le V$, putting $R=V$, or a band $w<|\xi|\le2w$ with $w\ge V$, putting $R=w$. Write $F$ for an input in that space. All operators without an output cutoff are contractions on $L^2(\mathbb R)$ by Minkowski's inequality since our maps expand length.

Let $a$ be the first index with $l_a\ge(\log_2 R)/4$ and $b$ the first with $l_b\ge2\log_2 R$. Thus $l_a\le(\log_2 R)/2$, $l_b\le4\log_2 R$ for large $R$, and $b-a$ is absolutely bounded. We show
$$
 \|\chi T_vF\|_2
        \le C\left(R^{-1/2}+
                 \sum_{a<n\le b}\sqrt{l_n/M_n}\right)\|F\|_2 .
 \tag{5}
$$

**Early average.** For the low input space, (4) of [Quantitative Fourier cancellation](AffineOperator.md) bounds $\chi T_v^{(a)}$ by $C/(s_a V)$ in operator norm, by averaging the estimates of its square operators. In the high input band average first in the translation variable $u$ in each such square. The Fourier multiplier of a uniform interval of length $s_a$ is bounded on the band by $C/(s_a w)$ by elementary integration. The remaining dilation and modulation averaging still costs at most one in global norm. In either case the bound after cutoff is $O(R^{-1/2})$.

**Late approximation.** Couple the limiting map and the normalized area at level $b$ by choosing a random branch and sampling area in its level-$b$ square. Corresponding parameters differ in each coordinate by at most $s_b$. Along the segment joining them, differentiating
$$
                   e^{2\pi i v d}F(u+\exp(d)y)
$$
in either parameter costs at most $C R\|F\|_2$ in $L^2$ after cutoff, by $\|F'\|_2\le4\pi R\|F\|_2$, boundedness of $y$ on the support and change of variables. The band-limited functions used here have smooth representatives. Integrating along the segment and over the coupling gives
$$
          \|\chi (T_v-T_v^{(b)})F\|_2
              \le C s_b R\|F\|_2\le C R^{-1}\|F\|_2 .
$$
The intervening increments satisfy (4) because $V\le R\le 2^{4 l_a}$. This proves (5).

## 3. Summing the bands

The supremum $\epsilon_V$ of the coefficient on the right of (5) over $R\ge V$ tends to zero. Use the low input space in one piece and decompose the rest into the bands at $w=2^j V$ for $j\ge0$. If $F_w$ is the corresponding component, then $T_vF_w$ before cutoff has Fourier support in
$$
                        w\le|\xi|\le2e^r w.
$$
Indeed each affine substitution multiplies frequencies by $\exp(d)$ in this range of factors. The support assertion follows first for individual maps and then by integration in $L^2$. Let $P_w$ be Fourier projection to $w/2\le|\xi|\le4e^r w$. By bounded overlap, Plancherel and (5),
$$
      \left\|\sum_w P_w(\chi T_v F_w)\right\|_2
                  \le C\epsilon_V \left(\sum_w\|F_w\|_2^2\right)^{1/2}.
$$
The discarded contribution for one $w$ has norm at most
$$
   \|(1-P_w)(\chi T_v F_w)\|_2
     \le \|\widehat\chi\,1_{\{|\xi|\ge w/2\}}\|_1\,\|T_vF_w\|_2
     \le C w^{-2}\|F_w\|_2
$$
by the frequency gap, the convolution inequality and rapid decay. These errors sum by Cauchy–Schwarz to at most $C V^{-2}\|F\|_2$. First taking finite sums and then using continuity proves (2).

For the logarithmic alternative, the boundedly many depths appearing in (5) are comparable to $\log R$ and their indices are $O(1+\log\log R)$. Thus the coefficient has the bound in (3) with this $R$. Its supremum over $R\ge V$ has the same order as an upper bound evaluated at $V$, by eventual monotonicity. This proves (3).

## 4. Application to conditional cancellation

As in [Quantitative Fourier cancellation](AffineOperator.md), take old copies with scales in the original interval avoiding the open deletion. Their remaining cost exceeds $c/2$. Use the probability $\sigma$ there with densities of the observations $Y_a=x+at$ bounded by $4/(c w_a)$, $w_a$ the prescribed positive anchor weights. Composing on the left by a random map with law $\rho$ yields a law $\mu$ on copies in $K$ at scales in the enlarged band, retaining those marginal estimates. Writing $L=\log|t|$, for every test $F$ we have
$$
       \int e^{2\pi i v L} F(Y_a)\,d\mu
          =\int e^{2\pi i v L} (T_v F)(Y_a)\,d\sigma .
$$
Thus the density of $(Y_a)_*(e^{2\pi i v L}\mu)$ has $L^2$ norm at most
$$
                    \frac{4|B|^{1/2}}{c w_a}\,
                       \|T_v\|_{L^2(\mathbb R)\to L^2(B)} .
$$
In particular the common cancellation estimate holds for all such source laws $\sigma$, with the same averaging operator chosen before the law. $\square$
