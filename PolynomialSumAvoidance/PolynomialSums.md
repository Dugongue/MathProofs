# Avoiding polynomial images of a sum of $d+1$ infinite sets

**Theorem 1.** Let $d\ge 1$ be an integer and $X_0,\ldots,X_d$ any infinite subsets of $\mathbb R$. For every $\eta>0$ there is a compact $E\subset [0,1]$ of measure greater than $1-\eta$ such that

$$
P(X_0+\cdots+X_d)\not\subset E
$$

simultaneously for every nonconstant real polynomial $P$ of degree at most $d$. Here $+$ denotes the Minkowski sum. More generally, one can replace the argument of $P$ by $c_0X_0+\cdots+c_dX_d$ for **all** tuples of nonzero real coefficients using the same $E$.

In particular, three arbitrary infinite summands suffice for all nonconstant quadratic and linear images. The result for affinely transformed two-fold sums is the case $d=1$. No bound on the ratios of successive distances to a limit point is required.

[Burgin and Yip, Theorem 1.8](https://arxiv.org/pdf/2611.19824) prove a polynomial avoidance theorem for $d+3$ copies of a single set accumulating at zero, building on Bourgain's approach. Theorem 1 reduces the number to $d+1$ and allows unrelated summands. For the affine background see [Mora Cuellar, Iosevich, Kulkarni, Rojas Aravena and Yavicoli](https://arxiv.org/abs/2607.03584), the [reciprocal frequencies in the two-summand argument in Cinna Davis's collection](https://itsdavis.com/solved-conjectures/results/erdos-120-similarity/), and [Iosevich and Yavicoli's exposition of the OpenAI geometric case](https://arxiv.org/abs/2611.02454). This is a partial result around the Erdős similarity conjecture. It does not resolve the arbitrary single-set problem or prove that $d+1$ is optimal.

The proof separates two roles. The first summand lets us force a choice among finitely many frequencies. The other $d$ summands let us remove all the lower-degree terms by mixed differences. The number of frequencies needed is independent of the scales of those $d$ summands. That independence permits us to arrange the frequencies in reverse order of scale while keeping a single final deletion of small measure.

## 1. A mixed difference criterion

For a real array $G$ on a product of $d$ sets define

$$
\Delta G(y,y')=
 \sum_{\omega\in\{0,1\}^d}(-1)^{|\omega|}
 G(y_1^{\omega_1},\ldots,y_d^{\omega_d}),
 \qquad y_j^0=y_j,\quad y_j^1=y'_j.
$$

Use $\|a\|$ for distance to the nearest integer and $e(a)=\exp(2\pi i a)$.

**Lemma 2.** Fix $d\ge1$, $C\ge1$ and $0<p<1/8$. There are integers $k,m$ depending only on these parameters with the following property. For any sets $V_1,\ldots,V_d$ of $k$ distinct real numbers each, put $V=\prod_j V_j$. One can choose $m$ nonnegative frequencies $B_1,\ldots,B_m$ such that the following holds.

Suppose real arrays $G_1,\ldots,G_m$ on $V$ have identical mixed differences $D(y,y')$ and for all pairs with $y_j\ne y'_j$ for every $j$,

$$
 C^{-1}L(y,y')\le |D(y,y')|\le C L(y,y'),
 \qquad L(y,y')=\prod_{j=1}^d|y_j-y'_j|.
 \tag{1}
$$

Then for any real $A$ and any real offsets $\gamma_i$ there are $i$ and $y\in V$ with

$$
 \|(A+B_i)G_i(y)+\gamma_i\|<p/2.
 \tag{2}
$$

Thus all terms missing at least one variable may vary arbitrarily between rows. In particular, they may depend on the chosen frequencies.

*Proof.* Choose an integer $N\ge2$ with $N\sin^2(\pi p/2)>2$. Put $\epsilon=(8N)^{-2^d}/2$, and take $k\ge d/\epsilon$ and an integer $R\ge NC^2/\epsilon$. Let $\mathcal S$ be the set of ordered pairs $\sigma=(y,y')$ differing in every coordinate. Enumerate, with repetitions allowed in the values, all frequencies

$$
 B=\sum_{\sigma\in\mathcal S}\frac{b_\sigma}{2NC L(\sigma)},
 \qquad 0\le b_\sigma<R,\quad b_\sigma\in\mathbb Z.
$$

Their number $m=R^{(k(k-1))^d}$ is independent of the spacings. For $1\le n<N$ and $\sigma\in\mathcal S$,

$$
 \left|\mathbb E_i e(n B_iD(\sigma))\right|\le\epsilon,
 \tag{3}
$$

where all finite averages are uniform. In fact, fixing all digits except $b_\sigma$, the absolute step in this geometric progression lies between $1/(2NC^2)$ and $1/2$. The normalized geometric sum has modulus at most $NC^2/R$ by $|\sin(\pi t)|\ge2\|t\|$.

Write $a_{i,n}=\mathbb E_{y\in V}e(n(A+B_i)G_i(y))$. The box Cauchy–Schwarz inequality gives

$$
 |a_{i,n}|^{2^d}\le
 \mathbb E_{y,y'\in V}e(n(A+B_i)D(y,y')).
 \tag{4}
$$

Indeed, square the absolute average and use Cauchy–Schwarz on all variables other than the first, introducing an independent second copy of the first variable and conjugating its factor. Repeat with the second variable, then each remaining variable, retaining the previously duplicated variables among the ones averaged by Cauchy–Schwarz. This gives the alternating product of the $2^d$ corner phases. At the last step it is an average of squared moduli, hence real and nonnegative.

Averaging (4) in $i$, the pairs outside $\mathcal S$ cost at most $d/k$. On $\mathcal S$ the common difference makes $e(nAD)$ independent of $i$, so (3) applies. Consequently

$$
 \mathbb E_i |a_{i,n}|\le(d/k+\epsilon)^{1/2^d}\le1/(8N).
$$

Some $i$ therefore has $\sum_{n=1}^{N-1}|a_{i,n}|<1/8$. The Fejér kernel

$$
 K_N(t)=N^{-1}\left|\sum_{r=0}^{N-1}e(rt)\right|^2
 =1+2\operatorname{Re}\sum_{n=1}^{N-1}(1-n/N)e(nt)
$$

has average greater than $3/4$ on the values $(A+B_i)G_i(y)+\gamma_i$, for every $\gamma_i$. But $K_N(t)\le1/(N\sin^2(\pi p/2))<1/2$ if $\|t\|\ge p/2$. This proves (2). $\square$

## 2. From arrays to large compact sets

**Theorem 3.** Let $U,V_1,\ldots,V_d\subset(0,\infty)$ each accumulate at zero. For every $\eta>0$ there is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ with the following property. For any real-valued function $F(u,y_1,\ldots,y_d)$ defined near the origin in the nonnegative orthant and satisfying the conditions below, no product of tails of $U,V_1,\ldots,V_d$ has its entire image in $E$.

We require continuity at points $(u,0)$ near the origin and, for some constants $c>0$, integer $a\ge1$ and $C\ge1$, the estimates

$$
 c u^a\le |F(u,0)-F(0,0)|\le 2c u^a,\qquad
 |F(u,y)-F(u,0)|\le C\max_j y_j
 \tag{5}
$$

for all sufficiently small arguments. Finally, $\Delta F(u,\cdot)(y,y')$ must be independent of $u$ and satisfy (1) on sufficiently small boxes.

For example, the mixed difference requirement follows if $\partial_{y_1}\cdots\partial_{y_d}F$ exists with continuous intermediate derivatives, is independent of $u$ and is continuous and nonzero at the origin. Integrate this derivative over the rectangle with corners $y,y'$.

*Proof.* It suffices to treat a countable collection of classes. Use a bound $r=1/s$ with positive integer $s$ on all coordinates, take $C$ an integer by rounding up, and replace the first inequality of (5) by

$$
 c_0u^a\le |F(u,0)-F(0,0)|\le 4c_0u^a,
 \qquad c_0=2^b,\quad b\in\mathbb Z,
 \tag{6}
$$

choosing $c_0\le c<2c_0$. The countable choices of $r$ also handle all tails, by restricting every coordinate to $(0,r)$. Fix one class and $0<p<1/8$. We construct a measurable deletion $H\subset[0,1]$ of measure less than $4p$.

### The first coordinate

Use $k,m$ from Lemma 2. Take $J$ so large that $(1-16^{-m})^J<p$. Order the $M=Jm$ pairs $(h,i)$, $1\le h\le J$, $1\le i\le m$, by increasing $h$ and then increasing $i$. Choose $u_{h,i}\in U\cap(0,r)$ successively so that, writing $s_n=c_0u_{h,i}^a$ for position $n$,

$$
 s_1<1,\qquad s_{n+1}<\frac{p}{1000 M}s_n.
$$

Add one positive auxiliary scale $s_{M+1}$ obeying the same bound. Give each position an independent uniform translate of a periodic union $M_n$ of half-open intervals of length $s_n/2$ and period $8s_n$. For a point $z$ let $I_h(z)$ be the first $i$ in stage $h$ with $z\notin M_n$, or zero if there is no such $i$.

A fixed $x$ has probability $16^{-m}$ of receiving label zero in each stage, independently. By integration we may fix translates so that points of $[0,1]$ receiving no zero label have total measure less than $p$. Include these points in $H$. Also delete the points of $[0,1]$ within $5s_{n+1}$ of any endpoint of $M_n$ for every $n$. This costs at most $100\sum_{n=1}^M s_{n+1}/s_n<p$, as at most $10/s_n$ endpoints per position can contribute.

Suppose $x=F(0,0)$ and $w_{h,i}=F(u_{h,i},0)$ all survive. Choose $h$ with $I_h(x)=0$. For each $i$, writing $w=w_{h,i}$,

$$
 I_\ell(w)= I_\ell(x)\quad(\ell<h),\qquad I_h(w)=i.
 \tag{7}
$$

In fact $|w-x|\le4s_n$ preserves all earlier tests by the endpoint deletions at $x$. At position $n$ the displacement is between $s_n$ and $4s_n$, larger than an interval and smaller than the gap between successive intervals. Also any perturbation of $w$ by at most $s_{M+1}$ preserves all its labels by the endpoint deletions at $w$.

### The remaining coordinates

Construct boxes in reverse stage order $J,J-1,\ldots,1$. When treating stage $h$, assume nonnegative frequencies $B_{\ell,i}$ have been fixed for $\ell>h$. Choose $\rho_h\in(0,r)$ so small that

$$
 C\rho_h\le s_{M+1},
 \qquad C\rho_h\sum_{\ell>h}\max_i B_{\ell,i}<p/2.
 \tag{8}
$$

Take $k$ points in each $V_j\cap(0,\rho_h)$ to form a product $W_h$. Apply Lemma 2 to this box, obtaining the frequencies $B_{h,i}$, $1\le i\le m$. Put $B_{h,0}=0$.

Set $B(z)=\sum_{\ell=1}^J B_{\ell,I_\ell(z)}$. Include in $H$ the points of $[0,1]$ satisfying

$$
 \|B(z)z+\gamma\|<p.
 \tag{9}
$$

Averaging over $\gamma\in[0,1]$ gives a choice with cost at most $2p$. All deletions together cost less than $4p$.

Suppose every $x,w_{h,i}$ and every $F(u_{h,i},y)$ for $y\in W_h$ belongs to $[0,1]\setminus H$. Use the stage $h$ from (7). Apply Lemma 2 to

$$
 G_i(y)=F(u_{h,i},y)-w_{h,i},\qquad
 A=\sum_{\ell<h}B_{\ell,I_\ell(x)},\qquad
 \gamma_i=B(w_{h,i})w_{h,i}+\gamma .
$$

Their mixed differences meet the hypotheses because subtracting a constant has zero mixed difference. Choose $i,y$ as in (2). Put $w=w_{h,i}$ and $z=F(u_{h,i},y)$. By (5) and (8), $|z-w|\le C\rho_h\le s_{M+1}$, so $B(z)=B(w)$. By (7),

$$
 B(z)z+\gamma
 =
 \gamma_i+(A+B_{h,i})G_i(y)
 +G_i(y)\sum_{\ell>h}B_{\ell,I_\ell(w)}.
$$

The last term has modulus less than $p/2$ by (8). The first two terms together have distance less than $p/2$ to an integer. This implies (9), a contradiction.

Finally use one such deletion for each countable class with the sum of the costs less than $\eta$. Inner regularity gives a compact $E$ of measure greater than $1-\eta$ in their common complement. If an entire product of tails maps into $E$, choose a class with $r$ small enough for the given tails. The points $x,w_{h,i}$ are also in $E$ by continuity and closedness, contradicting the finite argument. $\square$

## 3. Polynomial images

*Proof of Theorem 1.* If any summand is unbounded, its translates under the other summands and all the indicated nonconstant polynomial images are unbounded. Suppose all summands are bounded. Choose a limit point $x_j$ of each $X_j$ and a sign $\sigma_j$ so that

$$
 U_j=\{u>0:x_j+\sigma_j u\in X_j\}
$$

accumulates at zero. For every $1\le e\le d$ use Theorem 3 with the first set $U_0$ and $e$ further sets $U_1,\ldots,U_e$, intersecting the finitely many compact sets so that the sum of measure losses is less than $\eta$.

For $P$ of degree $e$ with leading coefficient $a_e\ne0$ and $c_j\ne0$, set $b=\sum_{j=0}^d c_jx_j$ and

$$
 F(u,y)=P\left(b+c_0\sigma_0u+\sum_{j=1}^{e}c_j\sigma_j y_j\right).
$$

The first nonzero term of $P(b+c_0\sigma_0u)-P(b)$ gives (5) for some $a\in\{1,\ldots,e\}$, even at a critical point. The other estimate follows from bounded derivatives near the origin. In the mixed difference the only contributing monomial contains each of the $e$ variables once. Hence

$$
 \Delta F(u,\cdot)(y,y')=
 e!\,a_e\prod_{j=1}^e c_j\sigma_j(y_j-y'_j),
$$

independent of $u$ and satisfying (1). If the full polynomial image were contained in $E$, then by closedness we could let the unused summands tend to their limit points. This would give the inclusion forbidden by Theorem 3. $\square$

The same argument gives a nonpolynomial example. For arbitrary continuously differentiable functions $H_j(u,y_1,\ldots,\widehat y_j,\ldots,y_d)$, where the hat omits a variable, consider

$$
 F(u,y)=G(y)+\sum_{j=1}^d H_j(u,y_1,\ldots,\widehat y_j,\ldots,y_d).
$$

If $G$ is $C^d$ with nonzero full mixed derivative at the origin, and the restriction $F(u,0)$ has a first nonzero increment of finite order as in (5), the **same** compact set of Theorem 3 works for all these maps. The terms of the sum disappear exactly under the mixed difference. No bound on the number of parameters needed to describe these functions enters the proof.
