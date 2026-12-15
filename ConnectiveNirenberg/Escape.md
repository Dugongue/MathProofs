# Quantitative separation at the projective boundary

Use the notation and normalized area of [the projective criterion](Bands.md). The following bound applies to every affine point, regardless of the degree allowance above $N$. For a smooth nonpositive $K$ we obtain
$$
 T_N(K)\ \le\ C_K\left(\frac{\log(eN)}N\right)^{1/2}.
$$
The rate follows from the scale at which the reciprocal moment equations force a genuine sign.

## 1. The reciprocal equations

Suppose $\Pi_N(ab)=1$ and
$$
 m^2=1+\|a\|_{H^3}^2+\|b\|_2^2 .
$$
Here $a,b$ are real spherical polynomials. We claim that with absolute positive constants,
$$
 N\ge C m^4\sqrt{\log(e m)}\quad\Longrightarrow\quad
 \min|a|\ge c\,m^{-3}/\sqrt{\log(e m)}. \tag{1}
$$

We first record the endpoint modulus of the gradient in any centered normal chart on a fixed small disk. There is a uniform constant $C_0$ such that, with $M=C_0m$,
$$
 |a|+|Da|\le M,\qquad
 |Da(x)-Da(y)|\le M r\sqrt{\log(e/r)},\qquad r=|x-y|\le1/2 .
$$
Indeed multiply in a slightly larger chart by a cutoff equal to one on the disk. The Euclidean $H^3$ norm costs a fixed factor by equivalence with the spectral norm and rotational invariance. Fourier inversion and Cauchy–Schwarz bound the squared gradient difference by a constant times
$$
 m^2\int_{\mathbb R^2}\frac{|\xi|^2\min(4,r^2|\xi|^2)}{(1+|\xi|^2)^3}\,d\xi
 \ \lesssim\ m^2 r^2\log(e/r)
$$
by splitting at $1$ and $1/r$. The suprema follow by the same estimate without the difference factor.

For $0<\epsilon<1$ put $g=(a^2+\epsilon^2)^{-1}$. With an absolute constant we have
$$
 \sqrt{\int g}\le m\left(1+\frac{C M}{N\epsilon}\right). \tag{2}
$$
To prove this, let $J$ be normalized spherical convolution with the nonnegative kernel $P(x\cdot y)^2$, where $k=\lfloor N/2\rfloor+1$ and
$$
 P(t)=\sum_{l<k}(2l+1)(1-l/k)P_l(t)
$$
with $P_l$ the Legendre polynomial normalized at one. The range is in degrees at most $N$. Write $[f]=\frac12\int_{-1}^1 f(t)\,dt$. Orthogonality gives $[P^2]\gtrsim k^2$ by keeping $l<k/2$. From $(2l+1)tP_l=(l+1)P_{l+1}+lP_{l-1}$ one obtains
$$
 [(1-t)P^2]=\sum_{l<k}(l+1)((1-l/k)-(1-(l+1)/k))^2=\frac{k+1}{2k}.
$$
Thus the normalized kernel averages squared chordal distance to $O(N^{-2})$. The commutator $aJ-Ja$ has kernel given by the normalized kernel times $a(x)-a(y)$, whose absolute row and column integrals are at most $CM/N$ by Cauchy–Schwarz and the Lipschitz bound. Schur's test gives that operator norm on $L^2$. Using preservation of the mean, the projected reciprocal, and $L^2$ contractivity,
$$
 \int g=\int ab Jg\le m\|aJg\|_2
 \le m(\|ag\|_2+CM\|g\|_2/N).
$$
Now $|ag|\le\sqrt g$ and $g\le\sqrt g/\epsilon$, proving (2).

Suppose $|a(0)|\le\epsilon$ in a centered chart. Take
$$
 \Lambda=\sqrt{\log(eM/\epsilon)},\qquad
 r=\sqrt{\epsilon/(M\Lambda)},\qquad d=|Da(0)|.
$$
We may assume $\epsilon$ small and $M\ge1$. We claim
$$
 \int g\ \gtrsim\ \frac{r^2}{\epsilon^2}
 =\frac{1}{M\Lambda\epsilon}. \tag{3}
$$
In fact $\sqrt{\log(e/r)}\le 2\Lambda$. If $d\le M r\Lambda$, then on the disk of radius $r$ we have $|a|\le4\epsilon$ by the modulus and the mean value theorem. Otherwise use coordinates with first axis in the gradient direction. Set $R=c_1d/(M\Lambda)$ with a small absolute $c_1$. Then $R\ge c_1r$ and on the disk of radius $R$ the derivative varies from its center value by at most $d/4$. Indeed $\sqrt{\log(e/R)}\le(2+\sqrt{\log(1/c_1)})\Lambda$, and $c_1$ can be chosen before the other parameters. On every horizontal segment with $|x_2|\le R/4$, $-R/2\le x_1\le R/2$, the function crosses its center value $a(0)$ in the middle half by the derivative bounds. The portion on which $|a|\le2\epsilon$ has length at least a constant times $\min(R,\epsilon/d)$. The resulting area is bounded below by a constant times $r^2$ since $R\epsilon/d=c_1r^2$. This proves (3) in either case.

Take $\epsilon=c\,m^{-3}/\sqrt{\log(e m)}$. Then $\Lambda\le C(1+\sqrt{\log(1/c)})\sqrt{\log(e m)}$. Choosing $c$ sufficiently small makes (3) exceed $4m^2$. For $N\ge C m^4\sqrt{\log(e m)}$ with a sufficiently large constant, (2) precludes this. This proves (1).

## 2. Exclusion for nonpositive targets

Suppose also that $\Pi_N F(a)=\Pi_N K$ for $K\le0$ and $N$ meets the hypothesis of (1). Choose the sign so that $a>0$. Let $H=F(a)$, $p=a^{-2}$, $u=-\log a$ and $S=H-K$. We have $\|p\|_\infty\le\epsilon^{-2}$. The $H^3$ bound and the product rule give $\|S\|_{H^1}\le C_K m^2$ since $a,\nabla a$ are bounded by $CM$ and derivatives through order three are bounded in $L^2$ by $Cm$. Thus $\|S\|_2\le C_K m^2/N$ by the missing low modes.

Write $Z=\|\nabla p\|_2$. For smooth $f$ we have $|\int Sf|\le N^{-1}\|S\|_2\|\nabla f\|_2$. Since $Hp=1-\Delta u$,
$$
 1\le\int Sp\le N^{-1}\|S\|_2 Z,\qquad
 \int p^2+Z^2=\int Hp^3\le\int Sp^3
 \le 3N^{-1}\|S\|_2\epsilon^{-4}Z.
$$
The identity follows by integration by parts using $\nabla p=2p\nabla u$. Consequently $N\le\sqrt 3\,\epsilon^{-2}\|S\|_2$ and hence $N\le C_K m/\epsilon$. Including the case in which (1) does not apply, we have in all cases
$$
 N\le C_K m^4\sqrt{\log(e m)}.
$$
If $m\le N$ replace $m$ by $N$ inside the logarithm. If $m>N$ the desired bound for $m^{-2}$ already holds. Since $m^{-2}$ is precisely the projective score in the affine chart and points at infinity have score zero, taking the maximum proves the claim.

The estimate includes targets vanishing on arbitrary sets. For a stronger estimate see [the weighted estimate for nonpositive targets](Bound.md) and [the comparison argument for strictly negative targets](Disk.md).
