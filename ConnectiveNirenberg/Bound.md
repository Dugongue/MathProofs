# Projective decay for nonpositive targets

We use the projective quadrics and scores $T_N^{(s)}$ of [Negative](Negative.md), with $s=3,4$. Normalize area on the unit sphere, and write $\Delta=\operatorname{div}\nabla$ and $F(a)=a^2+a\Delta a-|\nabla a|^2$. All implied constants are independent of the excess degree of the polynomial $a$.

**Theorem.** For smooth $K\le0$ put $\Lambda=\sqrt{\log(eN)}$ if $s=3$ and $\Lambda=1$ if $s=4$. Then
$$
 T_N^{(s)}(K)\lesssim_K(\Lambda/N)^{2/3}.
$$

We consider affine points, since the score at infinity is zero. Write
$$
 \Pi_N F(a)=\Pi_N K,\qquad \Pi_N(ab)=1,\qquad
 m^2=1+\|a\|_{H^s}^2+\|b\|_2^2 .
$$
The score is $m^{-2}$. It is enough to treat large $N$ with $m\le N^{1/3}$.

## 1. Local reciprocal costs

Use the nonnegative zonal convolution $J$ from [Negative, Section 1](Negative.md). Its kernel $W_N$ has mean one, degree at most $N$, and is bounded by $C N^2(1+Nr)^{-8}$ for geodesic distance $r$. The localized estimates there imply
$$
 |a|+|\nabla a|\lesssim m,\qquad
 |Da(x)-Da(y)|\lesssim m\Lambda(r+N^{-1}) \tag{1}
$$
in uniformly bounded small charts. For $r<1/N$ use monotonicity of $r\sqrt{\log(4e/r)}$ at small radii. For $s=4$ use the Lipschitz estimate. Taylor's formula and the kernel moments therefore give
$$
 J(a^2)(x)\lesssim |a(x)|^2+|\nabla a(x)|^2/N^2+m^2\Lambda^2/N^4,\qquad
 J(b^2)(x)\ge 1/J(a^2)(x). \tag{2}
$$
For the second inequality use $J(ab)=1$. Also at every zero of $a$,
$$
 |\nabla a(x)|^2=-JK(x)+o(1), \tag{3}
$$
uniformly as $N\to\infty$. The estimate at a zero in [Negative, Section 2](Negative.md) uses only boundedness of $K$ up to this step.

Suppose $a$ has a zero of gradient magnitude $d$. If $d\le C_0 m\Lambda/N$ for a fixed large $C_0$, (2) implies
$$
 N^4/(m^2\Lambda^2)\lesssim J(b^2)(x)\lesssim N^2m^2,
$$
hence $N\lesssim m^2\Lambda$. Otherwise the zeros contain a graph of length comparable to $d/(m\Lambda)$, with slope bounded and gradient magnitude bounded by $2d$. Indeed in tangent projection coordinates oriented along the gradient, use (1) on a square of side $c d/(m\Lambda)$ to keep the first derivatives within $d/4$ of the central values, taking $c$ small and $C_0$ large. Solve along horizontal lines over the middle half of the vertical interval by monotonicity and opposite signs. On this graph (2) gives $J(b^2)\gtrsim N^2/d^2$. At each fixed $y$, the integral of $W_N(x\cdot y)$ in the vertical graph parameter is at most $CN$, since chordal distance dominates the difference of vertical coordinates. Integrating the bound for $J(b^2)$ along the graph yields
$$
 \frac{d}{m\Lambda}\frac{N^2}{d^2}\lesssim Nm^2.
$$
By (3), $d\lesssim_K1$, proving $N\lesssim_K m^3\Lambda$ whenever there is a zero.

## 2. A lower bound in the fixed-sign case

Assume $a$ never vanishes and take $a>0$ by a simultaneous sign change. Write $\eta=m\Lambda/N^2$. Positivity and (1) give
$$
 |\nabla a(x)|\lesssim \sqrt{m\Lambda(a(x)+\eta)}. \tag{4}
$$
In fact, move a distance $h=\sqrt{(a(x)+\eta)/(m\Lambda)}$ opposite the gradient. When $h$ is small, Taylor's formula gives $h|\nabla a(x)|\le a(x)+C m\Lambda(h^2+h/N)$, with $h\ge1/N$. When $h$ exceeds a fixed small constant the global derivative bound suffices. Consequently (2) implies
$$
 \int(a+\eta)^{-2}\lesssim\int J(b^2)\le m^2.
$$
Put $\alpha=\min a$. On the disk about a minimum of radius $c\sqrt{(\alpha+\eta)/(m\Lambda)}$, with $c$ a small absolute constant, we have $a+\eta\lesssim\alpha+\eta$ by (1) and the vanishing central gradient. Here the radius is bounded by a fixed small constant since $\|a\|_\infty\lesssim m$. Integrating over this disk gives $\alpha+\eta\gtrsim m^{-3}/\Lambda$.

We may assume $N\ge C m^3\Lambda$ with sufficiently large fixed $C$, since otherwise the claimed estimate holds already. Then $\eta$ is at most half the preceding lower bound. Thus
$$
 \alpha\gtrsim m^{-3}/\Lambda,\qquad
 \|1/a\|_2\lesssim m,\qquad
 W=\sqrt{a/m}\gtrsim m^{-2}/\sqrt\Lambda .
$$
By (4), $|\nabla a|\lesssim m\sqrt\Lambda\, W$ and $|\nabla W|\lesssim\sqrt\Lambda$. Hence at distance $r$,
$$
 W(x)/W(y)\lesssim 1+m^2\Lambda r\lesssim 1+Nr . \tag{5}
$$

## 3. A weighted estimate for the curvature error

Let $S=F(a)-K$, $p=a^{-2}$. We have
$$
 \|W^{-1}\nabla S\|_2\lesssim_K m^2\sqrt\Lambda,\qquad
 \|W\nabla p\|_2\lesssim m^4\Lambda^{3/2}. \tag{6}
$$
Indeed $a/W=mW=O(m)$ and $|\nabla a|/W\lesssim m\sqrt\Lambda$, while the derivatives through order three are bounded in $L^2$ by $C m$. Differentiating $F$ gives the first inequality, using the lower bound on $W$ for the term from $K$. For the second,
$$
 |W\nabla p|=2W|\nabla a|/a^3\lesssim \sqrt\Lambda/a^2
$$
and $\|a^{-2}\|_2\le\alpha^{-1}\|a^{-1}\|_2$.

Since $F(a)p=1+\Delta\log a$ and $K\le0$, we have $\int Sp\ge1$. On the other hand $JS=0$, so symmetry and normalization give
$$
 \int Sp=\frac12\iint W_N(x\cdot y)
 \big(S(x)-S(y)\big)\big(p(x)-p(y)\big)\,d\sigma(x)d\sigma(y).
$$
At distance $r$, integrate each difference along the same shortest geodesic. For any two positions on the arc, inserting the two weights from (6) costs at most $C(1+Nr)$ by (5). Averaging ordered endpoint pairs at this distance amounts to rotating a fixed pair by uniform Haar measure. Each intermediate point is uniformly distributed. Cauchy–Schwarz over rotations, followed by integration over the two arc positions, bounds the average absolute product of differences by
$$
 C r^2(1+Nr)\|W^{-1}\nabla S\|_2\|W\nabla p\|_2 .
$$
The radial expectation of $r^2(1+Nr)$ against the normalized kernel is $O(N^{-2})$ by its eighth-power decay. We obtain $1\lesssim_K m^6\Lambda^2/N^2$. This proves the same bound $N\lesssim_K m^3\Lambda$ as in the zero case and completes the theorem.
