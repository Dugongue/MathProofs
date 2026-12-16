# A signed divisor test supported on composite complements

For a prime summand $p$, put $m=n-p$. The sign used below is the parity of the number of prime factors of $m$ on squarefree integers. Its multiplier is a divisor sum with no term for the divisor one. Every prime complement contributes zero to the observation. There is an exact divisor identity behind the test and an unconditional pointwise estimate for the part above a moving cutoff.

## Statement

Fix $0<\eta<1/2$, $C>0$ and $0<\delta<1/2$. Let $n$ be even, $L=\log n$, $I\subset[\eta n,(1-\eta)n]$ an interval, $q\le L^C$, and $b\bmod q$ a class with $(b(n-b),q)=1$. In all sums over $p$ require that $p$ be prime, $p\in I$ and $p\equiv b\bmod q$. Define
$$
R_{\log}=\sum_{p\colon\,m\ {\rm prime}}\log m,\qquad
\mathcal M=\frac{\mathfrak S(nq)}{\varphi(q)}\int_I\frac{dt}{\log t},
$$
where
$$
\mathfrak S(N)=2\prod_{\ell>2}\left(1-\frac1{(\ell-1)^2}\right)
\prod_{\substack{\ell>2\\\ell\mid N}}\frac{\ell-1}{\ell-2}
$$
has prime indices. For real $y\ge1$ put
$$
U_y=\sum_p\mu(m)\sum_{\substack{e\mid m\\e\le y}}\mu(e),\qquad
C_y=\sum_p\mu(m)\sum_{\substack{e\mid m\\1<e\le y}}\mu(e)\log e.
$$
Here $\mu$ is the Möbius function. On squarefree $m$ it equals the Liouville sign $(-1)^{\Omega(m)}$.

**Theorem.** For each $A>0$ there is $B>0$ such that, uniformly in the indicated data and
$$
\sqrt n\,L^B\le D\le n^{1-\delta},
$$
one has
$$
U_D\ll_A nL^{-A},\qquad
R_{\log}=\mathcal M+C_D+O_A(nL^{-A}). \tag{1}
$$
The implicit constants can also depend on the fixed parameters. In particular for any two cutoffs in the range,
$$
\sum_p\mu(m)\sum_{\substack{e\mid m\\D_1<e\le D_2}}\mu(e)\log e
\ll_A nL^{-A}\qquad(D_1\le D_2). \tag{2}
$$

For large $n$ the cutoff $D$ is below every possible $m$. Thus $C_D$ is supported entirely on squarefree **composites**. For example a squarefree semiprime contributes the negative sum of the logarithms of its two prime factors that are at most $D$. The test admits the equivalent expansion
$$
C_D=\sum_{1<e\le D}\mu^2(e)\log e
\sum_{\substack{p\colon\ e\mid m\\(e,m/e)=1}}\mu(m/e). \tag{3}
$$
This is a single signed average of prime-complement correlations. It does not require absolute bounds on each progression.

If $|I|\ge n/L^C$, choose $A>2C+2$. For any fixed $\epsilon>0$ the inequality $C_D\ge-(1-\epsilon)\mathcal M$ implies $R_{\log}\ge\epsilon\mathcal M/2$ for large $n$. Conversely, a Goldbach failure forces $C_D=-\mathcal M+O_A(nL^{-A})$ simultaneously in every such interval, class and cutoff. The deficit persists even though the corresponding **unweighted** sum including $e=1$ is small. Indeed partial summation gives
$$
C_D=U_D\log D-\int_1^D U_y\,\frac{dy}{y}.
$$
Thus at a failure, for each of these choices there exists a smaller cutoff $y$ with $U_y\ge(1-o(1))\mathcal M/\log D$. Taking the integral form of (1) costs one logarithm in the error.

## 1. Complementing the divisors

If $m>1$ is squarefree then $\mu(m)\mu(e)=\mu(m/e)$ for every divisor $e$. Consequently
$$
\mu(m)\sum_{e\mid m}\mu(e)=0,\qquad
\mu(m)\sum_{e\mid m}\mu(e)\log e
=\mathbf1_{m\ {\rm prime}}\log m.
$$
The second formula follows by inclusion-exclusion on the prime factors, since each logarithm of a factor has coefficient zero when any other factor is present. Both formulas hold for nonsquarefree $m$ with both sides zero. They also give (3) by multiplicativity and the squarefree restriction.

In the tails $e>D$ put $d=m/e$, so $d<m/D$. Write
$$
T_j=\sum_p \mu^2(m)
 \sum_{\substack{d\mid m\\ d<m/D}}\mu(d)\big(\log(m/d)\big)^j,\qquad j=0,1.
$$
The exponent zero means the constant one. Exactly
$$
U_D=-T_0,\qquad R_{\log}=C_D+T_1. \tag{4}
$$
We evaluate the two tails by ordinary distribution of primes. The squarefree factor must be retained through this step.

## 2. Distribution of the short divisors

Let $N=nq$ and set
$$
h_N(d)=\mathbf1_{(d,N)=1}\mu(d)
 \sum_{(r,N)=1}\frac{\mu(r)}{\varphi([d,r^2])},
$$
where the brackets denote least common multiple. We claim
$$
T_j=\frac1{\varphi(q)}\int_I
\sum_{d<(n-t)/D} h_N(d)\big(\log((n-t)/d)\big)^j
\frac{dt}{\log t}+O_A(nL^{-A}). \tag{5}
$$

Use $\mu^2(m)=\sum_{r^2\mid m}\mu(r)$ and truncate at $Z=L^K$, choosing $K$ sufficiently large in terms of $A,C$. With $\tau$ the divisor function, the actual tail in absolute value is at most
$$
L\sum_{r>Z}\sum_{v\le n/r^2}\tau(r^2v)
\ll nL^2\sum_{r>Z}\frac{\tau(r)^2}{r^2}
\ll nL^2 Z^{-1/2},
$$
using convergence of the divisor moment series at $3/2$.

For the retained terms $d\le n/D$ and $r\le Z$, put $l=[d,r^2]$. Then $ql\le\sqrt n\,L^{C+2K-B}$. For large $B$, the only possible terms have $(l,N)=1$. A prime of $q$ cannot divide $m$ by admissibility. A common prime of $n$ and $m$ must equal $p\ge\eta n$ and cannot divide $l$. The two congruences prescribe one reduced class modulo $ql$.

We use [Bombieri–Vinogradov in prime-counting form, Harper, Theorem 7.1](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11). For clarity, the following version suffices. For each $F>0$, with $G$ sufficiently large,
$$
\sum_{s\le\sqrt n/L^G}\tau(s)^2
\max_{(c,s)=1}\sup_{J\subset[\eta n,(1-\eta)n]}
\left|\pi(J;s,c)-\frac1{\varphi(s)}\int_J\frac{dt}{\log t}\right|
\ll_F nL^{-F}, \tag{6}
$$
where $J$ ranges over intervals. First take endpoints on a grid of spacing at most $n/L^P$ with $P$ large in terms of $F$. Increase the saving in the theorem to cover all grid endpoints. The maximum discrepancy at any modulus on the grid is trivially $O(n\tau(s)/s)$. Cauchy–Schwarz against the unweighted sum absorbs $\tau(s)^2$ because $\sum_{s\le n}\tau(s)^5/s\ll L^{O(1)}$ by the Euler product. Off-grid endpoint errors are $O(1+n\tau(s)/(sL^P))$ per modulus by counting integers. Their total with the divisor weight is admissible by the same moment bound, choosing $P$ first.

The moving condition $p<n-dD$ merely shortens $I$. The weight in $T_1$ is monotone and bounded by $L$, so partial summation costs $O(L)$ against (6). The number of pairs $(d,r)$ at a fixed modulus is at most $\tau(ql)^2$ because both divide it. Take $B$ after $G,K,C$ to get the required error. The main terms already have the integral form in (5) with the sum in $r$ truncated.

To extend that sum, use $1/\varphi([d,r^2])\le (d,r^2)/(\varphi(d)\varphi(r^2))$. The sum over $d\le n$ of $(d,r^2)/\varphi(d)$ is $\ll L^{O(1)}\tau(r^2)$ by $d/\varphi(d)\ll 1+\log d$ and expansion of the gcd over common divisors. Since $\sum_r\tau(r^2)r^{1/2}/\varphi(r^2)$ converges, the additional error is $\ll nL^{O(1)}Z^{-1/2}$, absorbed by the initial choice of $K$. This proves (5).

## 3. The local factor and the main term

For $\Re s>0$ the Euler product is
$$
\sum_d h_N(d)d^{-s}
=\prod_{\ell\nmid N}\left(1-\frac1{\ell(\ell-1)}-\ell^{-1-s}\right)
=\frac{G_N(s)}{\zeta(1+s)}.
$$
In the first equality the two terms with $\ell\mid d$ contribute
$-\ell^{-s}(1/(\ell-1)-1/(\ell(\ell-1)))=-\ell^{-1-s}$. For $G_N(s)=\sum g_N(k)k^{-s}$ the factors are
$$
\begin{cases}
1-\dfrac{1}{\ell(\ell-1)(1-\ell^{-1-s})},&\ell\nmid N,\\
(1-\ell^{-1-s})^{-1},&\ell\mid N.
\end{cases}
$$
At zero, the factor at two is two since $N$ is even. Comparing the odd factors gives $G_N(0)=\mathfrak S(N)$.

The convergence needed here is uniform in $N$. For $\beta=1/\log L$ and large $n$,
$$
\sum_k |g_N(k)|k^\beta\ll L^{O(1)}. \tag{7}
$$
Away from primes dividing $N$ the absolute local sums are at most $1+O(\ell^{-2})$ since $\beta<1/2$ and $\ell>2$. At divisors of $N$ the product is bounded by $\exp(O(\sum_{\ell\mid N}\ell^{-1+\beta}))$. Below $L$ use $\ell^\beta\le\exp(1)$ and the harmonic sum. Above $L$ there are at most $O(L/\log L)$ prime divisors since $N\le nL^C$, and each term is at most $\exp(1)/L$. This proves (7).

By the prime number theorem with log savings, for every $F>0$ and $Y\ge2$,
$$
\sum_{v<Y}\frac{\mu(v)}v\ll_F(\log Y)^{-F},\qquad
\sum_{v<Y}\frac{\mu(v)\log v}v=-1+O_F((\log Y)^{-F}).
$$
For example, use [Davenport's estimate as stated by Huang, equation (1.1)](https://arxiv.org/pdf/1412.2237#page=1) at frequency zero, followed by partial summation. The limits follow from the value and derivative of $1/\zeta(1+s)$ at zero, taking $s$ down to zero by convergence of the tails.

Now $h_N=g_N*(\mu(v)/v)$ by the series identity. For $y=(n-t)/D\ge\eta n^\delta$ and $t\in I$, restrict first to $k\le\sqrt y$ in this convolution. The inner sums have cutoff $Y=y/k\ge\sqrt y$, so the preceding estimates and (7) yield, uniformly,
$$
\sum_{d<y}h_N(d)\ll_A L^{-A},
\qquad
\sum_{d<y}h_N(d)\log d=-\mathfrak S(N)+O_A(L^{-A}).
$$
Indeed split $\log(kv)=\log k+\log v$, increasing $F$ to absorb all fixed log losses. For $k>\sqrt y$ use (7) and the factor $y^{-\beta/2}$, which absorbs every fixed log power even with the trivial bounds $O(L^2)$ on the inner sums. This also permits completion of the $g_N$ sum to $G_N(0)$. Substituting in (5) gives $T_0\ll_A nL^{-A}$ and $T_1=\mathcal M+O_A(nL^{-A})$. Equation (4) proves (1) and subtraction proves (2).

## 4. The remaining sign problem

There is a direct mean-square check for the signed statistic. Fix $D\le X^{1-\delta}$ and an integer interval $J$ in $[\eta X,X]$. Write
$$
g(m)=\mathbf1_J(m)\mu(m)\sum_{\substack{1<e\le D\\e\mid m}}\mu(e)\log e .
$$
For every $F>0$,
$$
\sup_\alpha\left|\sum_m g(m)\exp(2\pi i\alpha m)\right|\ll_{F,\delta,\eta} X(\log X)^{-F}. \tag{8}
$$
Indeed by (3) sum over $e$ first and write $m=ev$. For a fixed $e$ remove $(v,e)=1$ by the identity
$$
\mathbf1_{(v,e)=1}\mu(v)=
\sum_{\substack{h\mid v\\\ell\mid h\ \Rightarrow\ \ell\mid e}}\mu(v/h),
$$
where $\ell$ runs over primes. This follows from the Euler factors. Put $Y=X/e\ge X^\delta$. For $h\le\sqrt Y$ apply Davenport's estimate to the inner variable at frequency $\alpha eh$ and interval endpoints comparable to $Y/h$. The sum over $h$ costs at most $\prod_{\ell\mid e}(1-1/\ell)^{-1}\ll\log(2e)$. For $h>\sqrt Y$ use the trivial bound $Y/h$ and
$$
\sum_{\substack{h>\sqrt Y\\\ell\mid h\ \Rightarrow\ \ell\mid e}}h^{-1}
\le Y^{-1/4}\prod_{\ell\mid e}(1-\ell^{-1/2})^{-1}
\ll Y^{-1/4}\tau(e)^2 .
$$
Summing against $\log e$ costs only log powers against the $X/e$ scale, proving (8). For a fixed prime interval and progression, Parseval now bounds the sum over targets of squared convolution coefficients by $O_F(X^3(\log X)^{-F})$ for every $F$. These are the signed counts with the additional fixed restriction $m\in J$. This estimate allows individual exceptions.

The complementary-divisor approach is related to [Huang and Li, *On the connection between the Goldbach conjecture and the Elliott-Halberstam conjecture*](https://arxiv.org/abs/2005.03811), who combine ordinary and Möbius-twisted distribution hypotheses. Here the pointwise estimate on the large-divisor side uses ordinary Bombieri–Vinogradov and a squarefree weight. The surviving sum (3) involves a single moving target and a range reaching **above** the square root by a log power. The unrestricted log savings in (2) hold only when both endpoints are above the specified boundary. They give no estimate of the initial segment by telescoping down to one. A lower bound for that initial segment with a strict fraction of $\mathcal M$ to spare would give sufficiently large Goldbach. Neither (2) nor (8) proves this, and a finite initial range would also remain.
