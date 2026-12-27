# A decay barrier for Hermite games supporting nonlinear thresholds

Let $q=(q_d)_{d\ {\rm odd}}$ be a real Hermite multiplier with $q_1=1$ and $|q_d|\le1$. We show that if a certain nonlinear threshold is a best response, then at every sufficiently large cutoff $n$ at least one coefficient satisfies
$$
 d\ge n,\qquad |q_d|\ge\exp(-C\sqrt n\,d). \tag{1}
$$
In particular the multiplier cannot have finite support or even satisfy $|q_d|\le\exp(-d^{3/2+\epsilon})$ eventually for any $\epsilon>0$. The result allows arbitrary signs and gaps in the multiplier.

## Statement and relation to Grothendieck duality

Use finitely many independent standard Gaussian coordinates $(X,Y)$, each with a positive integer grade, and give $X$ grade one. Oddness is with respect to negating precisely the odd-grade coordinates. A Hermite product has grade equal to the sum of its indices weighted by coordinate grades. Denote the orthogonal projection to grade $d$ by $\Pi_d$. For an odd function $f$ put
$$
 Qf=\sum_{d\ {\rm odd}}q_d\Pi_d f.
$$
An odd sign $g$ is a best response to $f$ if it maximizes $\mathbb E[g Qf]$ over odd signs, equivalently $gQf\ge0$ almost everywhere.

**Theorem.** Suppose the two odd signs have the form
$$
 f=\operatorname{sgn}\left(X+\sum_i U_i B_i(Z)\right),\qquad
 g=\operatorname{sgn}(X-P(Y)),\qquad Y=(U,Z).
$$
Here $B_i$ are arbitrary finite almost everywhere measurable functions, and $P$ is a polynomial of weighted degree $k>1$, odd under the graded sign transformation. The sum may be empty. If $g$ is a best response to $f$, then (1) holds for every sufficiently large integer $n$. The constant $C$ can be chosen absolute. The starting cutoff can depend on the functions and grades.

For example one may take opposite cubic shifts by a product of three independent grade-one coordinates. The theorem also allows the first threshold to have random conditional variance bounded **away** from zero in its auxiliary shift. For arbitrary odd $f$ bounded by one with polynomially large pure $X$ coefficients, the same conclusion holds. Precisely, it suffices in this alternative that all odd indices have $|\mathbb E[f\psi_d(X)]|\ge c d^{-a}$ with $c>0$, $a\ge0$ and normalized Hermite polynomials $\psi_d$.

By [Heilman, Jones and Malavolta, Theorem 2.2 and Section 3](https://arxiv.org/pdf/2610.10477), an optimal dual game for the real Grothendieck constant $K$ has supremum $1/K$ on graded Gaussian sign pairs. Every mixture attaining that score is supported almost surely on maximizing pairs. In particular this applies to a mixture giving correlation $t/K$, since $q_1=1$. Thus (1) is necessary for any optimal game if such a mixture gives positive mass to the indicated pairs. Existence of that mass is not asserted. The theorem does not evaluate $K$.

## Controlling the other Hermite coefficients

Write $\psi_j=\mathrm{He}_j/\sqrt{j!}$ with the probabilists' convention. For $\beta$ indexing the $Y$ coordinates, let $|\beta|_w$ denote weighted degree. Set
$$
 a_{j,\beta}=\mathbb E[f\psi_j(X)\psi_\beta(Y)],\qquad b_d=a_{d,0}.
$$
We first prove $b_d\ne0$ for odd $d$ and, for $1\le h\le d$, $|\beta|_w=h$,
$$
 |a_{d-h,\beta}|\le |b_d|(C_0 d)^{C_0 h}. \tag{2}
$$
Here and in coefficient estimates constants may depend on the data. Under the alternative hypothesis this follows from $|a_{j,\beta}|\le1$.

For the stated conditional linear form let
$$
 w=(1+\|B(Z)\|^2)^{-1/2},\qquad M_j=\mathbb E w^j,\qquad
 h_j=\mathbb E[\operatorname{sgn}(X)\psi_j(X)].
$$
Conditioning on $Z$ gives $b_d=h_d M_d$. Indeed the conditional threshold is a halfspace with unit normal $(w,wB)$, so its Hermite coefficient at $(j,\eta)$ in $(X,U)$ is
$$
 h_{j+|\eta|}\sqrt{\frac{(j+|\eta|)!}{j!\eta!}}\, w^j(wB)^\eta
$$
by the Hermite generating function. Gaussian integration by parts gives
$$
 |h_{2l+1}|=\sqrt{\frac2\pi}\frac{\sqrt{\binom{2l}{l}}}{2^l\sqrt{2l+1}}
 \ge\frac{\sqrt{2/\pi}}{2l+1}.
$$
For $\beta=(\eta,\gamma)$, $j=d-h$, the absolute value of $a_{j,\beta}$ is therefore bounded by
$$
 d^{h/2}\mathbb E[w^j|\psi_\gamma(Z)|].
$$

Here is a bound for this last average even when $M_j$ is exponentially small. Put $p=\max(2,d)$ and $\mu=\mathbb E w>0$. Gaussian Hermite polynomials satisfy
$$
 |\psi_l(t)|\le e^{3l/2}(1+|t|)^l,
$$
by Cauchy's estimate in $\exp(tz-z^2/2)$ on the circle of radius $\sqrt l/(1+|t|)$ for $l>0$. Thus $\|\psi_\gamma\|_p\le(C_1 d)^h$ by independence and the Gaussian moment bound $\|Z_i\|_r\le 2\sqrt r$ for $r\ge1$. Hölder's inequality and $w\le1$ yield
$$
 \mathbb E[w^j|\psi_\gamma|]\le M_j^{1-1/p}(C_1d)^h
 \le M_j\mu^{-1}(C_1d)^h.
$$
We used $M_j\ge\mu^j$. Also $M_d\ge M_j\mu^h$ by nonnegative covariance of increasing powers of $w$ and Jensen's inequality. This proves (2).

## Two tests at the same large first coordinate

Choose $v$ with the top weighted homogeneous part of $P$ greater than two at $v$. This is possible by oddness and graded dilation. Write $v^+$ for $v$ and $v^-$ for its graded sign transform. For $L=e^x$ consider the points
$$
 X=L,\qquad Y_i=L^{r_i/k}v_i^\pm,
$$
where $r_i$ is the grade of $Y_i$. For all large $x$, the values of $g$ at the two points are opposite and locally constant. For $d\le x^2$ odd we have at either point
$$
 \left|\Pi_d f-b_d\frac{L^d}{\sqrt{d!}}\right|
 \le e^{-x/3}|b_d|\frac{L^d}{\sqrt{d!}}. \tag{3}
$$
To check this, the explicit Hermite expansion gives, for $j\le d$,
$$
 \left|\frac{\sqrt{j!}\psi_j(L)}{L^j}-1\right|
 \le \exp(d^2/(2L^2))-1.
$$
The preceding Cauchy estimate gives $|\psi_\beta(Y)|\le C_2^h L^{h/k}$ at weighted degree $h$. There are at most $C_3^h$ such indices for $h\ge1$ in fixed dimension. Using (2) and $\sqrt{d!/(d-h)!}\le d^{h/2}$, the relative contribution for $h\ge1$ is bounded by a geometric sum with ratio $(C_4d)^{C_4}e^{-(1-1/k)x}$. Since $k\ge2$ and $d\le x^2$, this and the pure term error yield (3). For unrestricted $d$, the crude bound
$$
 |\Pi_d f|\le (C_5 L)^d \tag{4}
$$
follows from the same Cauchy estimate and $|a_{j,\beta}|\le1$. It holds also on small neighborhoods of the two points, by doubling the coordinate bounds.

Let $A\ge1$ be an absolute constant to be chosen, $T=A\sqrt n$, and suppose
$$
 |q_d|< e^{-3Td}\quad\text{for every odd }d\ge n. \tag{5}
$$
Then on $T\le x\le 2T$ the tail in $Qf$ is bounded by $2e^{-nT/2}$ by (4), for large $n$. The series converges locally uniformly there around the test points and agrees almost everywhere with the $L^2$ multiplier. Continuity and the best response condition imply opposite weak signs at the two points.

Put
$$
 F(z)=\sum_{d<n,\ d\ {\rm odd}}\frac{q_db_d}{\sqrt{d!}}\,e^{dz},
 \qquad M(x)=\max_{d<n,\ d\ {\rm odd}}
 \frac{|q_db_d|}{\sqrt{d!}}\,e^{dx}.
$$
Both test values differ from $F(x)$ by at most $ne^{-x/3}M(x)+2e^{-nT/2}$. Since $M(x)\ge |b_1|e^x$, the opposite signs require
$$
 |F(x)|\le e^{-T/4}M(x)\qquad(T\le x\le2T). \tag{6}
$$

## An exponential polynomial cannot sustain this cancellation

Fix $R=10^5$. The convex piecewise linear function $m=\log M$ has nondecreasing slopes in $[1,n]$. There is an $x_0\in[T+R,2T-R]$ at which the variation of slopes throughout $[x_0-R,x_0+R]$ is at most $4Rn/T$ for $T\ge4R$. Indeed integrate the slope variation over the possible centers. Each jump is counted for length at most $2R$, and the jumps sum to at most $n$.

Choose an active index $d_0$ at $x_0$ and normalize
$$
 G(z)=F(x_0+z)e^{-d_0z}/M(x_0).
$$
For $|z|\le R$ we have
$$
 |G(z)|\le n e^{4R^2 n/T},
$$
since $m(x_0+t)-m(x_0)-d_0t\le4R^2 n/T$ for $|t|\le R$. On $[-1,1]$ equation (6) improves the bound to $e^{-T/4+4R^2 n/T}$. Choose $A$ so large that $4R^2/A^2<10^{-3}$. For large $n$ the disk bound is at most $e^{0.002T}$ and the segment bound at most $e^{-0.24T}$.

Let $s=\lfloor T/32\rfloor$ and $B$ be the degree-$s$ Taylor truncation of $G$ at zero. Cauchy's estimates bound the error for $|z|\le\pi$ by
$$
 2e^{0.002T}(\pi/R)^{s+1}\le e^{-0.30T}
$$
for large $T$. Hence $|B|\le2e^{-0.24T}$ on $[-1,1]$. Interpolating at $s+1$ equally spaced nodes there gives
$$
 \max_{|z|\le\pi}|B(z)|
 \le 2e^{-0.24T}(\pi+1)^s(s/2)^s
 \sum_{j=0}^s\frac1{j!(s-j)!}
 \le 2e^{-0.24T}\big(e(\pi+1)\big)^s .
$$
This tends to zero. Thus $|G(it)|<1$ on $[-\pi,\pi]$ for large $T$, which is impossible because the constant Fourier coefficient of $G(it)$ has magnitude one by the choice of $d_0$.

This rules out (5), proving (1) with $C=3A$. The proof constrains how rapidly a supporting game can decay. It permits exponential decay, and does not show that every exact optimizer must use the indicated graph components.
