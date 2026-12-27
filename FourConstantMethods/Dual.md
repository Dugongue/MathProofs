# A boundary test for graded halfspaces in the real Grothendieck problem

An exactly optimal Hermite projection game would have to support each positively weighted component of any sharp rounding mixture. We show that several natural graded linear thresholds cannot be such components. In particular, truncating a sine lift after any odd degree at least five produces a forbidden sign pattern, independently of how one adjusts the positive magnitudes. The full alternating series is excluded as well.

Let $K$ be the real Grothendieck constant and $I=1/K$. For odd Gaussian correlations $H(z)=\sum_{l\ {\rm odd}}c_l z^l$ use the objective
$$
 L(H)=c_1-\sum_{l>1}|c_l|.
$$
Call a law sharp if $L(H)=I$. We allow the closed convex hull in coefficient norm of correlations of pairs of odd measurable functions bounded by one, across all finite Gaussian dimensions. The input coordinates on each side are independent standard Gaussians with corresponding coordinates correlated by $z$.

## The obstruction

Fix a finite set $S\subseteq\{0,\ldots,m\}$ containing $0,m$, with $m\ge1$. Give coordinate $j\in S$ **grade** $2j+1$, meaning that its correlation across the two sides is $z^{2j+1}$. Choose $\lambda_j>0$ summing to one and signs $s_j$ with $s_0=1$. Use the two halfspaces with unit normals
$$
 a_j=\sqrt{\lambda_j},\qquad b_j=s_j\sqrt{\lambda_j}.
$$
Their correlation is
$$
 H(z)=\frac2\pi\arcsin p(z),\qquad
 p(z)=zP(z^2),\qquad P(u)=\sum_{j\in S}\lambda_j s_j u^j.
$$

**Theorem.** The following graded pairs have strictly suboptimal score against **every** optimal dual game.

1. $S=\{0,1,\ldots,m\}$, $m\ge2$, and $s_j=(-1)^j$.
2. The space $W=\operatorname{span}\{u^j-s_j:j\in S,\ j>0\}$ has some product power $W^k$ equal to all polynomials of degree at most $km$. Here $W^k$ denotes the linear span of products of $k$ members of $W$.
3. $S=\{0,1,\ldots\}$, all weights strictly positive with sum one, and $s_j=(-1)^j$. In this extra case take the correlation by its displayed series formula.

Consequently no sharp mixture can put positive mass on these pairs. Moreover, against a dual game of finite support, **any** of the displayed graded pairs with $m\ge1$ and at least one negative sign falls strictly short of maximizing the score. In the latter assertion only $q_1=1$ is needed, with no requirement of dual optimality.

These are restrictions on attaining the value. They give no evaluation of $K$ and no uniform gap as the grades or magnitudes change.

## Duality and graded tests

Use the Gaussian duality theorem of [Heilman, Jones and Malavolta, Theorem 2.2](https://arxiv.org/pdf/2610.10477). For a dual optimum $q$, the functional
$$
 q(H)=\sum_{l\ {\rm odd}} q_l c_l,\qquad q_1=1,\quad |q_l|\le1
$$
has supremum $I$ on Gaussian correlations. Existence also follows from compactness in the product topology and lower semicontinuity of the supremum, since each correlation has absolutely summable coefficients. As $L(H)\le q(H)$, a sharp mixture must give score $I$ almost surely. This applies also to probability mixtures of laws in the closure by bounded linearity. In applying the cited theorem, bounded odd tests reduce to odd sign tests by independent randomization on each side, assigning signs on one measurable half of each antipodal pair by a uniform threshold and extending oddly.

Graded tests are allowed in this closure. Replace an input of grade $r$ by $N^{-1/2}$ times the sum of $N$ independent products of $r$ independent standard Gaussians, using separate coordinates for different inputs. On the opposite side use the corresponding correlated variables. The joint central limit theorem gives the specified grades. For bounded continuous odd tests this proves pointwise convergence of correlations on $[-1,1]$. The Hermite expansions have coefficient norm at most one by Cauchy–Schwarz and Parseval. Hence the coefficients converge individually by subsequence extraction and uniqueness on $(-1,1)$. For each autocorrelation the coefficients are nonnegative with sum equal to the value at one. Thus their tails are uniformly small as the cutoff grows. Cauchy–Schwarz applied to these tails gives convergence in coefficient norm for the cross correlation. Approximation in Gaussian $L^2$ by bounded continuous odd functions gives the assertion for measurable tests, using the same coefficient bound for differences. This argument works for any fixed bounded dual sequence, including nonoptimal ones.

## A necessary boundary identity for finite supports

Write $d=2m+1$ and
$$
 D(u)=1-uP(u)^2.
$$
We assume here that at least one sign is negative. This holds in case 2 since otherwise every product vanishes at $u=1$. Then $D$ has no zero in the closed unit disk. Indeed equality in the triangle inequality at $|u|=1$ would require $P(u)=1$ because the constant term is positive. This would force $u=1$, which fails. Write $A(z)=\sqrt{D(z^2)}$ with branch one at zero, analytic and nonzero on a disk of radius greater than one.

Suppose the pair attains the supremum against $q$. For each odd $r\ge1$ we claim
$$
 q\left(\frac{z^r B(z^2)}{A(z)^r}\right)=0
 \qquad (B\in W^r). \tag{1}
$$
Here and below $q$ acts on the Taylor series. To prove this, keep the first halfspace fixed and write the second input as $Y=bT+V$, where $T$ is standard Gaussian and $V$ is an independent standard Gaussian on $b^\perp$. The operator multiplying each multivariate Hermite basis element of weighted degree $l$ by $q_l$ (zero at even degrees) sends the first sign to a real odd function $F$ in $L^2$. Weighted degree is the sum of the individual Hermite degrees times the respective grades. By the graded correlation expansion the score against any odd second test $g$ equals $\mathbb E[F(Y)g(Y)]$. Optimality forces
$$
 \operatorname{sgn}(T) F(bT+V)\ge0
 \quad\text{almost surely},
$$
by choosing the sign of $F$ and assigning odd values on its zero set.

For each polynomial $R$ on $b^\perp$, the function
$$
 t\longmapsto \mathbb E_V[R(V)F(bt+V)]
$$
has a continuous version. To see this let $U$ be the scalar first linear form before taking its sign. For real $|z|<1$, its covariance with $T$ is $p(z)$ and its covariance vector with $V$ is
$$
 w(z)=\operatorname{proj}_{b^\perp}(a_j z^{2j+1})_{j\in S}.
$$
For a unit $v\in b^\perp$ and probabilists' Hermite polynomial $\mathrm{He}_r$, Gaussian exponential tilting gives
$$
 \mathbb E[\mathrm{He}_r(v\cdot V)\operatorname{sgn} U\mid T=t]
 =
 \left(\frac{v\cdot w(z)}{A(z)}\right)^r
 h^{(r)}\left(\frac{p(z)t}{A(z)}\right),
 \qquad h(x)=2\Phi(x)-1,
$$
where $\Phi$ is the standard Gaussian distribution function. Indeed tilting by $\exp(\tau v\cdot V-\tau^2/2)$ shifts the conditional mean of $U$ by $\tau v\cdot w(z)$ without changing its variance. Include $r=0$ and use polarization for all polynomials.

The right side is analytic in $z$ on a larger disk, with uniform bounds on a circle of radius greater than one for $t$ in any compact interval, since $h$ extends to an entire function. Applying $q$ coefficientwise gives the desired continuous version. For precision, integrating first against any bounded test of $t$ of compact support identifies each coefficient by the weighted Hermite expansion, and the uniform bounds justify interchanging integration and summation. The bounded multiplier then gives the stated $L^2$ pairing.

For nonnegative $R$ this continuous version must vanish at zero by its opposite signs on the two half lines. The same follows for every polynomial by writing it as a difference of squares. At $t=0$ each odd $r$ has $h^{(r)}(0)\ne0$. The linear forms $v\cdot w(z)$ span $z W(z^2)$, since their coefficients are $v_j a_j$ subject only to $\sum_j v_j a_j s_j=0$. Polarizing their powers proves (1).

If $q$ has finite support with highest nonzero index $r$, choose $B=(u^m-s_m)^r$. The lowest term in (1) has degree $r$ and nonzero coefficient, a contradiction. This proves the finite support assertion.

## Using all the boundary identities

Use $C(u)=1+u$ in case 1 and $C(u)=1$ in case 2. Put $e=\deg C$, $b_0=1+2e$,
$$
 N(u)=u C(u)^2,\qquad R(u)=N(u)/D(u),\qquad
 J(z)=z C(z^2)/A(z).
$$
For all sufficiently large integers $k$,
$$
 W^k=C^k\mathbb R[u]_{\le k(m-e)}. \tag{2}
$$
In case 1, division of the generators by $1+u$ gives a basis in degrees zero through $m-1$. In case 2 the property propagates from any successful $k$ to $k+1$. Indeed $W$ has no common complex root, so two degree-$m$ members $f,g$ can be chosen coprime, by taking $f=u^m-s_m$ and avoiding a finite union of proper linear subspaces when choosing $g$. For any polynomial of degree at most $(k+1)m$, match its remainder modulo $f$ by $g$ times a polynomial of degree below $m$, then divide the difference by $f$.

From (1) and (2), for every sufficiently large $n$,
$$
 q\big(J(z) R(u)^n B(u)\big)=0,\qquad
 u=z^2,\qquad \deg B\le n(d-b_0). \tag{3}
$$
Indeed use $r=2n+1$ and discard the extra $m-e$ degrees. We have $d>b_0$ and $\gcd(N,D)=1$, as $D$ has no zeros on the closed disk.

Fix $a_0\ge1$ so large that (3) holds for $n\ge a_0$ and $a_0(d-b_0)\ge d-1$. The linear span of the rational factors after $J$ in (3) contains, for every $n\ge a_0$,
$$
 \frac{N^{a_0} B}{D^n},\qquad \deg B\le nd-a_0 b_0. \tag{4}
$$
At $n=a_0$ this is (3). For larger $n$, match $B$ modulo $D$ by $N^{n-a_0} B_1$ with $\deg B_1\le d-1$. Subtract $R^n B_1$. The remaining numerator after removing $N^{a_0}$ is divisible by $D$, and the quotient has degree at most $(n-1)d-a_0 b_0$. This proves (4) by induction.

Take any complex root $\alpha$ of $D$ and use complex linearity. Formula (4) permits every factor
$$
 N^{a_0}(u-\alpha)^{-j},\qquad j\ge a_0 b_0,
$$
by taking $n\ge\max(j,a_0)$ and cancelling the other factors. The powers $(u-\alpha)^{-j}$ in this tail span a dense subspace for approximating polynomials in coefficient norm. In fact choose $1<\rho<|\alpha|$. The image of $|u|\le\rho$ under $v=1/(u-\alpha)$ is a closed disk avoiding zero. A polynomial in $u=\alpha+1/v$ divided by $v^{a_0 b_0}$ can be approximated uniformly there by Taylor polynomials around the center. After multiplying back, the uniform approximation on $|u|\le\rho$ implies coefficient norm approximation by Cauchy's estimates.

Thus $q$ annihilates $J N^{a_0}$ times every polynomial in $u$, and hence times every absolutely summable power series in $u$. Multiplying by $A(z)$, itself such a series in $u$, yields
$$
 q\big(z u^{a_0} C(u)^{2a_0+1}u^j\big)=0\qquad(j\ge0).
$$
In case 2 this forces finite support, already excluded. In case 1 the bounded sequence $(-1)^j q_{2j+1}$ has vanishing differences of order $2a_0+1$ on a tail. It is eventually constant by the finite difference formula for polynomials and boundedness. Thus $q_l$ equals a multiple of the alternating sequence $(-1)^{(l-1)/2}$ plus a finitely supported error.

In case 1 the alternating sequence acts by evaluation at $i$ divided by $i$. It vanishes on all tests in (1) because $W$ vanishes at $-1$. Consequently the finitely supported error also annihilates them, which forces it to vanish by the highest-index argument. Normalization $q_1=1$ now gives the full alternating sequence.

## Counting the sign patterns covered by case 2

On full support through $2m+1$, $m\ge4$, at least $2^m-8$ of the $2^m$ normalized sign patterns already satisfy case 2 with $k=2$.

Indeed if $W^2$ is deficient choose a nonzero functional $\ell$ on polynomials of degree at most $2m$ annihilating it. The nonzero Hankel matrix $H_{ij}=\ell(u^{i+j})$ for $0\le i,j\le m$ vanishes as a bilinear form on $s^\perp\times s^\perp$. By symmetry it has form $sc^\top+cs^\top$ for some nonzero vector $c$. Write subscripts $+$ and $-$ for deleting the first and last entry respectively. Equality of the two one-step shifts gives
$$
 s_+\wedge c_-+c_+\wedge s_-=0.
$$
If $s_+,s_-$ are dependent the successive ratios are constant. Otherwise wedge separately with each of them. Both $c_+,c_-$ belong to their span, and the displayed equation gives
$$
 c_-=A s_-+B s_+,\qquad c_+=D s_--A s_+.
$$
Their overlapping entries imply $B s_{j+2}+2A s_{j+1}-D s_j=0$ for $0\le j\le m-2$. If $B=0$, necessarily $A\ne0$ and the first $m-1$ ratios are constant. Otherwise each ratio determines the next. A deterministic sequence of two possible symbols is constant, alternating or constant after the first term. Altogether this gives at most eight sequences (constant, alternating, first exception or last exception, each with two starting signs). The ratios recover $s$ because $s_0=1$.

## Gaps in the higher grades

There is a further finite-support case. Suppose $0,1,2\in S$, $s_2=1$, and at least one sign anywhere is negative. Then the same strict suboptimality holds, **with arbitrary omissions and signs above grade five**. We give an independent argument using (1).

Set $C=u-s_1$, $N=u C^2$, $R=N/D$ and $J=zC/A$ as before, now with this choice of $C$. Since $C$ and $u^2-1$ belong to $W$, so does $uC$. Consequently (1) says
$$
 q(JB)=0\qquad\text{for every }B\in\mathbb C[R,uR].
$$
Indeed a monomial of total degree $n$ in the two generators requires $2n+1$ factors from $W$, with at most $n$ of them equal to $uC$ and the rest $C$.

Choose any root $\alpha$ of $D$. It has modulus greater than one, so $N(\alpha)\ne0$. Put $t=1/(u-\alpha)$. The identity
$$
 t^d\big[N(\alpha+1/t)-R D(\alpha+1/t)\big]=0
$$
has degree $d=2m+1$ in $t$ with leading coefficient $N(\alpha)$, a nonzero constant. Therefore every $t^j$ for $j\ge0$ is a linear combination of $1,t,\ldots,t^{d-1}$ over $\mathbb C[R]$. Multiply by $V=R^d(u-\alpha)^d$. Each $Vt^i$ for $0\le i<d$ belongs to $\mathbb C[R,uR]$ by binomial expansion. It follows that $q(JVt^j)=0$ for every $j\ge0$.

The disk approximation above shows that polynomials in $t$ approximate every polynomial in $u$ in coefficient norm. Thus $q$ annihilates $JV$ times every absolutely summable series in $u$. Cancel the invertible factors by multiplying by $A D^d/(u-\alpha)^d$. This gives
$$
 q\big(z u^{d+j}(u-s_1)^{2d+1}\big)=0\qquad(j\ge0).
$$
As before, boundedness implies $q_{2j+1}=c s_1^j$ eventually. To see that the finite error vanishes, use (1) with $B=C^r$ at the highest odd index $r$ of any nonzero error. The geometric sequence acts on $zG(u)$ by $cG(s_1)$ and kills this test, while the lowest term of the test has degree $r$ and nonzero coefficient. Hence there is no error and $c=1$. For $s_1=1$ identical sign functions attain score one. For $s_1=-1$ use the alternating game argument below. Both contradict optimality.

## Infinite alternating support

In case 3 the series $\arcsin p$ converges in coefficient norm by the absolute summability of the arcsine coefficients at one. Truncating the weights and renormalizing shows that the law is in the required closure. Put $w=p(z)^2$ and let $\|\cdot\|$ denote coefficient norm. Then $\|w\|=1$. To handle differentiation we use the factorization
$$
 1-w=(1-w/2)\left(1-\frac{w}{2-w}\right).
$$
The series $w/(2-w)=\sum_{k\ge1}2^{-k} w^k$ has norm strictly less than one. At degree four the contribution of $w$ is strictly negative and that of $w^2$ is strictly positive, giving strict cancellation in the triangle inequality. Both factors therefore have square roots and inverse square roots with absolutely summable coefficients, by binomial series. The same construction works continuously for sufficiently small perturbations in coefficient norm.

For each $j>0$ transfer a small signed weight between $0$ and $j$. Both directions are feasible and the arcsine correlation is differentiable in coefficient norm, with derivative given by the scalar chain rule. Indeed the candidate derivative involves the continuous inverse square root just constructed, so integrating it along the weight segment gives the correct difference by evaluation for $|z|<1$ and uniqueness of coefficients. Stationarity gives
$$
 q\left(\frac{z(u^j-(-1)^j)}{\sqrt{1-p(z)^2}}\right)=0,\qquad u=z^2.
$$
Thus the functional on absolutely summable series $B(u)$ given by $q(zB(u)/\sqrt{1-p(z)^2})$ is a multiple of evaluation at $u=-1$. Taking $B(u)=u^j\sqrt{1-p(z)^2}$ and using $q_1=1$ again gives $q_{2j+1}=(-1)^j$.

## Excluding the alternating game

This last sequence has Gaussian sign supremum one by [Xie and Zhang, Theorem 1.1](https://arxiv.org/pdf/2608.14817). Indeed its pairing is $\operatorname{Im} H(i)$, obtained by approaching $i$ radially in the joint Gaussian density. The limit is justified by Gaussian domination near $i$ and absolute summability of the Hermite coefficients. Changing variables $x=\sqrt2\,u$, $y=\sqrt2\,v$ in dimension $n$ gives the kernel
$$
 (\sqrt2\,\pi)^{-n}\exp(-(\|u\|^2+\|v\|^2)/2)\sin(u\cdot v)
$$
against the rescaled tests. The cited sign pairs are odd. This contradicts $I<1$, which follows already from the two-by-two sign matrix with rows $(1,1),(1,-1)$ and vector value $2\sqrt2$ versus scalar value two.

The argument leaves open general nonlinear responses and supports outside the cases proved here. It tests exact optimality even when the dimension used to implement a graded coordinate tends to infinity.
