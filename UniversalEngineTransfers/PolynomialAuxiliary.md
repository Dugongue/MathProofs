# Polynomial auxiliary size suffices at the first higher-moment scale

Let the first unequal information moment of fixed finite probability lists $p,q$ have order $d\ge3$ and signed difference $\Delta$. Let $h$ be their common entropy and $V>0$ their common information variance. Use natural logarithms. Write $B_{n,N}$ for the maximum sorted affinity between the two $n$th powers after adjoining the same probability list of length at most $N$.

**Theorem.** There is a constant $C=C(p,q)$ such that whenever $N\ge n^C$ and $\log N=o(\sqrt n)$,

$$
 \lim_{n\to\infty} n^{d-2}(1-B_{n,N})
   =\frac{\Delta^2}{8\,d!\,V^d}.
$$

In particular one can reach the optimal sub-square-root constant with polynomially many auxiliary entries. The exponent of that polynomial is not claimed to be optimal. No arithmetic condition on the information values is needed.

The [Gaussian moment theorem](GaussianMoments.md) gives the lower bound even for shorter lists. Indeed for the Gaussian density $\gamma$ of variance $V$,

$$
 \int\frac{(\gamma^{(d)})^2}{\gamma}
 =\frac{d!}{V^d}.
$$

To see this, $\gamma^{(d)}/\gamma$ is a polynomial of degree $d$ with leading coefficient $(-1/V)^d$. Integrate by parts $d$ times against it. We prove the upper bound with a Gaussian on the unscaled log coordinate of variance proportional to $\log n$. The estimates will be made before truncating that Gaussian.

## A smoothed local estimate

Write $R=\sqrt n$, $\eta=n/R^d$. Let $X$ and $Y$ denote centered information variables and take $Z$ standard normal independent of all summands. Write $G_p$ for the density of

$$
 (X_1+\cdots+X_n+\sigma Z)/R,\qquad \sigma^2=A\log n,
$$

where the $X_i$ are independent copies. Define $G_q$ analogously. Fix any constant $D>0$. For $A$ sufficiently large depending on $D,p,q$, uniformly on $|x|\le 2D\sqrt{\log n}$,

$$
 \begin{aligned}
 G_p(x),G_q(x)&=\gamma(x)\big(1+O(R^{-1}(\log n)^K)\big),\\
 G_p(x)-G_q(x)&=\eta\,\gamma(x)\left(
     \frac{(-1)^d\Delta}{d!}\frac{\gamma^{(d)}(x)}{\gamma(x)}
                      +O(R^{-1}(\log n)^K)\right)
 \end{aligned}
$$

for some fixed $K$. We also have global bounds $G_p,G_q=O(1)$.

Here is a Fourier proof including the accuracy in the tails. For either centered variable let $\chi(t)=\mathbb E e^{itX}$ denote its characteristic function. There is a common $\delta>0$ with $|\chi(u)|\le e^{-Vu^2/4}$ on $|u|\le\delta$ by the variance expansion. In the inversion integral the absolute contribution of $|t|\ge\delta R$ is bounded by

$$
 C (R/\sigma)e^{-\delta^2\sigma^2/4}
$$

using only the Gaussian factor. It is $O(R^{-M})$ for any prescribed fixed $M$ by choosing $A$ large. For $R^{1/10}<|t|<\delta R$ the bound $e^{-Vt^2/4}$ gives the same accuracy, and the small range has bounded integral. This proves the global bounds.

For $|t|\le R^{1/10}$ expand the analytic logarithm of $\chi$ at zero with constant term zero. For fixed integer $M>d+2$, the exponent after removing $-Vt^2/2$ is

$$
 \sum_{j=1}^{M-1}R^{-j}c_{j+2}(it)^{j+2}
 -\frac{A\log n}{2R^2}t^2
 +O(R^{-M}|t|^{M+2}).
$$

The displayed part is uniformly $o(1)$ on this range, bounded by $C R^{-1}(1+\log n)(1+|t|)^3$ by the finite geometric bound. Expand its exponential through power $M-1$ and keep only terms of order less than $M$ in $R^{-1}$, treating logarithms as coefficients. The integrated absolute error after multiplying by $e^{-Vt^2/2}$ is $O(R^{-M}(1+\log n)^{K_M})$. Indeed the exponential remainder is bounded by a constant times the $M$th power of the preceding bound, the omitted polynomial terms have at least $M$ inverse powers, and all polynomial Gaussian moments are finite. One can extend the integrals of retained terms to the full line at smaller error.

The coefficients of $\log\chi$ through degree $d-1$ agree between the two laws, and $c_d(p)-c_d(q)=\Delta/d!$ since all lower raw moments agree, including after centering. Thus the first difference after exponentiation is $R^{2-d}\Delta(it)^d/d!$. Inverting the Fourier transform sends $(it)^j e^{-Vt^2/2}$ to $(-1)^j\gamma^{(j)}$, a polynomial times $\gamma$. All later retained terms cost an additional $R^{-1}$ up to powers of $\log n$ on the stated interval. Choose $M$ large enough that $R^{-M}(1+\log n)^{K_M}=o(R^{-1}\eta\min_{|x|\le2D\sqrt{\log n}}\gamma(x))$, possible since the minimum is a fixed inverse power of $n$. Then take $A$ as required for that $M$. This proves both estimates.

## Matching ranks on a growing interval

Use the continuous list with quantities $e^s$ times the normal probability of variance $\sigma^2$ and mean zero in log coordinate $s$, at price $e^{-s}$. As in the [Gaussian moment proof](GaussianMoments.md), the mass density of the product is $F_p(s)=G_p((s-nh)/R)/R$ and its cumulative rank is $C_p(s)=\int_{-\infty}^s e^uF_p(u)\,du$.

Choose $D$ large enough that the probability outside $|x|\le(D/2)\sqrt{\log n}$ under either $G$ is $o(\eta^2)$. Such a fixed choice works for any subsequently fixed $A$. Indeed the centered bounded summands have moment generating functions bounded by $e^{Ct^2}$ for $|t|\le1$ by Taylor's formula. Markov's inequality with $t$ proportional to $\sqrt{\log n}/R$ gives any desired polynomial decay by taking $D$ sufficiently large. The extra Gaussian factor $e^{\sigma^2 t^2/2}$ is $1+o(1)$ there.

Uniformly for $|x|\le D\sqrt{\log n}$, $s=nh+Rx$, put $P(x)=(-1)^d\Delta\gamma^{(d)}(x)/(d!\gamma(x))$. We get

$$
 \frac{R e^{-s}(C_p-C_q)(s)}{\eta\gamma(x)}
 =P(x)+O(R^{-1}(\log n)^{K'}).
$$

Indeed integrate the scaled density difference at $x-v/R$ against $e^{-v}\,dv$ for $v\ge0$. Beyond $(\log n)^2$ the global bound gives negligible error even after dividing by the small denominator. In the remaining part the ratio of Gaussian densities is $1+O(R^{-1}(\log n)^3)$ by their explicit formula, and shifting the polynomial costs $O(R^{-1}(\log n)^{K'})$ after enlarging $K'$.

Solve $C_q(s+\delta)=C_p(s)$ by integrating $e^v F_q(s+v)$ from zero to $\delta$. For $|v|\le1$, $RF_q(s+v)/\gamma(x)=1+O(R^{-1}(\log n)^{K'})$. Thus there is a unique solution there, first bounded by $O(\eta(\log n)^{K''})$ and then satisfying $\delta/\eta=P(x)+O(R^{-1}(\log n)^{K''})$ by expanding $e^v$ and using $\eta\le R^{-1}$. The central loss is

$$
 \tfrac12\int_{|x|\le D\sqrt{\log n}}
 G_p(x)(1-e^{-\delta/2})^2\,dx
 =\frac{\eta^2}{8}\left(\int_{\mathbb R} P^2\gamma+o(1)\right).
$$

All uniform errors after scaling cost at most $R^{-1}$ times fixed powers of $\log n$ against the Gaussian. Both products have mass $o(\eta^2)$ outside these ranks, since the matched cutoffs differ by at most one log unit. This includes any unmatched ranks. Hence the continuous result has exactly the asserted constant.

## Truncation and discretization

Discard auxiliary entries with $|s|>K_0\log n$, choosing $K_0$ large relative to $A,d$. Their probability mass is at most $2 n^{-K_0^2/(2A)}=o(\eta^2)$. Zero them out and renormalize. This costs $o(\eta)$ in square-root norm, and the cost remains at most this after taking products and sorting. Translate log prices by $(K_0+2d+4)\log n$, multiplying quantities by the reciprocal price factor to preserve mass and overlap. The length is now at most $n^{2K_0+2d+4}$ and the maximum entry at most $2n^{-2d-4}$ for large $n$. The upper step approximation on unit rank intervals and normalization in [the moment law](InformationMoments.md) give another $o(\eta)$ error in square-root norm. The list fits the stated polynomial bound with a fixed increase of the exponent. By the triangle inequality these errors preserve the leading loss. $\square$

The use of smoothing on the log coordinate is essential to this proof. The Fourier estimate makes no demand on the characteristic function away from zero except its absolute bound by one.
