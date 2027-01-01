# A sufficient condition allowing smooth bias in Möbius signs

Fix a nonzero nonnegative smooth function $w$ compactly supported in $(1/3,1/2)$. For even $N$ write $L=\log N$, $c_w=\int w$, $m=N-p$, $a_p=w(p/N)\log p$ for prime $p$, and

$$
S=\prod_{\ell\mid N}\frac{\ell}{\ell-1}
\prod_{\ell\nmid N}\left(1-\frac1{(\ell-1)^2}\right)
$$

with prime products. Thus $S\asymp N/\varphi(N)$. For squarefree $q$ coprime to $N$ set

$$
A_q=\sum_{p\equiv N\bmod q}a_p\mu(m),\qquad
B_q=\sum_{p\equiv N\bmod q}a_p\mu^2(m).
$$

The two rows measure the signed and total masses of squarefree complements in a single residue class. Only primes on the support are summed. Such primes are coprime to $N$ since $2<N/p<3$.

**Sufficient condition.** Fix $\epsilon>0$. For any sufficiently small fixed $\delta>0$ depending on $w,\epsilon$, put $\theta=1/2-\delta$ and $K=N^\theta$. Suppose that for all sufficiently large even $N$ there are real $F_N$ on $[0,1/2]$ of uniformly bounded $C^2$ norm such that

$$
F_N(0)-\theta F_N'(0)\le 1-\epsilon,\qquad
\sum_{q<K}^{*}|A_q-F_N(\log q/L)B_q|
=o(SN/L).
\tag{1}
$$

A star restricts to the moduli above, including one. Then every sufficiently large even $N$ has $\gg_{w,\epsilon} SN/L^2$ ordered representations by two primes, the first in $(N/3,N/2)$.

For example the condition allows a fixed constant bias strictly below one, or a uniformly smooth bias vanishing to second order at zero even if it is large in the interior. The estimate on the deviations is an open hypothesis. The result gives no finite threshold and does not settle binary Goldbach.

The proof uses the central divisor estimates from [Wakid, Sections 1 and 5](https://hexagonmath.org/pdf/2612.04274v1). Restricting to squarefree complements lets us use the same sign $\mu(N-p)$ for every modulus. We then evaluate the contribution of a varying bias against the actual masses $B_q$. For background on twisted distribution see [Huang and Li](https://arxiv.org/abs/2005.03811).

## The squarefree mass

Write $\log_+ x=\max(\log x,0)$,

$$
H_T(m)=\sum_{d\mid m}\mu(d)\log_+(T/d),\qquad
I_v(T)=\sum_p v(p/N)(\log p)\mu^2(m)H_T(m)
$$

for a fixed smooth weight $v$ on the same support. For a sufficiently large constant $B$, let $D_0=\sqrt N/L^B$. We prove

$$
I_v(T)\ll_v SN\quad(1\le T\le D_0),\qquad
I_v(T)=c_v SN+O_v(N/L)\quad(e^{\sqrt L}\le T\le D_0), \tag{2}
$$

where $c_v=\int v$. With $H_T$ replaced by $\sum_{d\mid m,\ d\le T}\mu(d)$ the second estimate has main term zero.

Expand $\mu^2(m)=\sum_{r^2\mid m}\mu(r)$ and truncate to $r\le R=L^{10}$. The tail costs at most

$$
O\left(L^2\sum_{r>R}\sum_{j\le N/r^2}\tau(r^2 j)\right)
\ll NL^3\sum_{r>R}\tau(r^2)/r^2\ll NL^3 R^{-1/2}
$$

by the divisor bound and the elementary mean of $\tau$. The progression modulus is $u=[d,r^2]\le D_0R^2$. Only moduli coprime to $N$ contribute. At fixed $r,u$ there are at most $\tau(r^2)$ choices for $d$ by prime valuations. Apply the classical Bombieri–Vinogradov theorem for prime log weights with saving $L^{-40}$, taking $B$ at least 20 larger than the required logarithmic exponent. Partial summation costs a constant depending on $v$, and the multiplicity and logarithmic weight cost $O(R^3L)$. Thus we may replace the prime sum by $c_v N/\varphi(u)$ within $O_v(N/L)$ in total.

Extend the main term back to all $r$. Indeed $u/\varphi(u)\ll\log(2u)$ and $\sum_{d\le T}(d,r^2)/d\ll L\tau(r^2)$ by summing over divisors of $r^2$. The tail is bounded by a constant times $NL^2\sum_{r>R}(L+\log(2r))\tau(r^2)/r^2\ll N/L$. Consequently

$$
I_v(T)=c_v N\sum_{d\le T}c(d)\log(T/d)+O_v(N/L),
$$

with the same replacement for the indicator version. The Dirichlet series of $c(d)$ for $\Re s>0$ is

$$
\sum_d c(d)d^{-s}
=\prod_{\ell\nmid N}\left(1-\frac1{\ell(\ell-1)}-\ell^{-1-s}\right)
=\frac{H(s)}{\zeta(1+s)}.
$$

Indeed the two local terms with $\ell\mid d$ sum to $-\ell^{-s}/\ell$ after accounting for $\ell\mid r$. Write $H(s)=\sum_a h(a)a^{-s}$. Its factors are $(1-\ell^{-1-s})^{-1}$ for $\ell\mid N$ and $1-1/(\ell(\ell-1)(1-\ell^{-1-s}))$ otherwise. Hence

$$
H(0)=S,\qquad \sum |h(a)|\ll S,\qquad
\sum |h(a)|a^{1/4}\le \exp(O(L^{1/4})).
$$

For the last bound the factors away from $N$ converge absolutely. Bound $\sum_{\ell\mid N}\ell^{-3/4}$ by splitting at $L$ and using at most $L/\log L$ larger prime divisors.

The classical prime number theorem with its zero-free region gives, for arbitrary fixed $A>0$ and $x\ge1$,

$$
\sum_{j\le x}\frac{\mu(j)}j\log(x/j)=1+O_A(\log^{-A}(2x)),\qquad
\sum_{j\le x}\frac{\mu(j)}j=O_A(\log^{-A}(2x)).
$$

These follow by partial summation from the Mertens function bound and the simple zero with derivative one of $1/\zeta(1+s)$ at zero. Convolve with $h(a)$ using $x=T/a$. Boundedness gives the first part of (2). For $T\ge e^{\sqrt L}$ use the asymptotics up to $a=\sqrt T$ and the $1/4$ moment beyond, taking $A$ large and using $S\ll\log L$. This proves (2) and its indicator version.

## Moving the cutoff

Put $D=N/K$, $U=\log(D/D_0)=\delta L+B\log L$ and $\rho=3/2-\sqrt2$. We use the following two bounds of Wakid for

$$
\sum_p a_p\left|\sum_{d\mid m}\mu(d)g(\log d-L/2)\right|.
$$

For interval indicators supported in $[-L/20,L/20]$ this is $\ll_w SN L^{-\rho}$ by Theorem 1.1 after scaling the variation. For $g(x)=(U-|x-c|)_+$ with $U\ge1$ and $|c|+U\le L/20$ it is $\ll_w SN(U/L)^\rho$ by Proposition 4.1 and Lemma 5.1(b), as stated on page 5. Both bounds survive insertion of $\mu^2(m)$ outside the divisor sum.

Take $0<\delta\le1/100$. The second difference

$$
H_D-2H_{D_0}+H_{D_0 e^{-U}}
$$

uses exactly this triangular weight with $c=-B\log L$. The support condition holds for large $N$ and the two smaller cutoffs lie in the asymptotic range of (2). Hence $I_w(D)=c_w SN+O_w(SN(U/L)^\rho)$.

Replace $D$ by $m/K$ inside the sum. Since $m/K=D(1-p/N)$, the change in $H$ is

$$
\log(1-p/N)\sum_{d\mid m,\ d\le D_0}\mu(d)
-\int_{\log(m/K)}^{\log D}
\sum_{d\mid m,\ D_0<d\le e^u}\mu(d)\,du .
$$

The first term costs $O_w(N/L)$ by the indicator version of (2) for $v(x)=w(x)\log(1-x)$. For the second, take absolute values and enlarge the integration interval to $[\log D-\log2,\log D]$. The indicator bound above applies at each $u$, giving $O_w(SN L^{-\rho})$.

For squarefree $m>1$, pairing $d$ with $m/d$ in the omitted tail of the full logarithmic divisor identity gives

$$
\mu^2(m)\Lambda(m)=\mu^2(m)H_{m/K}(m)-\mu(m)H_K(m).
$$

Both sides vanish for nonsquarefree $m$. Thus the weighted prime-pair count satisfies

$$
R_w=\sum_{p+q=N\atop p,q\ \mathrm{prime}}a_p\log q
=c_w SN-\sum_{q<K}^{*}\mu(q)\log(K/q) A_q
+O_w(SN(U/L)^\rho). \tag{3}
$$

## What remains of a smooth bias

Let $F=F_N$ and $g(s)=(\theta-s)F(s)$. For $0\le x\le\theta$, Taylor's formula at the right endpoint gives

$$
g(x)=-g'(\theta)(\theta-x)+\int_x^\theta(s-x)g''(s)\,ds.
$$

Multiply by $L\mu(q)B_q$ at $x=\log q/L$ and sum. The contribution of the smooth part of $A_q$ in (3) is exactly

$$
-g'(\theta)I_w(K)+\int_0^\theta g''(s)I_w(N^s)\,ds.
$$

For fixed $\delta>0$ we have $K\le D_0$ eventually. The portion $s<L^{-1/2}$ is $o(SN)$ by (2) and uniform smoothness. Applying (2) to the rest gives $-c_w SN g'(0)+o(SN)=c_w SN(F(0)-\theta F'(0))+o(SN)$. The error in (1) costs $o(SN)$ after multiplying by the logarithmic weight. Consequently

$$
\frac{R_w}{c_w SN}
=1-F_N(0)+\theta F_N'(0)+O_w((\delta+B\log L/L)^\rho)+o(1).
$$

Choose $\delta$ sufficiently small compared to the fixed margin, then take $N$ large. This gives $R_w\ge c_w\epsilon SN/2$. Each term is at most $\|w\|_\infty L^2$, proving the assertion.
