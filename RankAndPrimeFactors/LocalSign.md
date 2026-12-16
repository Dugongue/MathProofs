# The entire prime-factor generating function in short intervals

Let $\Omega(m)$ count prime factors with multiplicity. For even $n$ and $j\ge0$ write $A_j(n)$ for the number of primes $p\le n-2$ with $\Omega(n-p)=j+1$. Thus $A_0$ counts ordered Goldbach representations. Define

$$
\mathfrak S(n)=2\prod_{p>2}(1-(p-1)^{-2})
\prod_{\substack{p>2\\p\mid n}}\frac{p-1}{p-2},
\qquad B_n=\frac{n\mathfrak S(n)}{(\log n)^2}.
$$

The indices $p$ in products are prime. Put $L=\log\log X$.

**Theorem.** Fix $\varepsilon,A,K>0$. In **every** interval $I\subset(X/2,X]$ of length $H\ge X^{8/33+\varepsilon}$, apart from $O_{\varepsilon,A,K}(H/(\log X)^A)$ even targets, simultaneously for all complex $|v|\le K$,

$$
F_n(v)=\frac1{B_n}\sum_{j\ge0}A_j(n)(v/L)^j
=e^v+O_{\varepsilon,A,K}\left(\frac{\log(2L)}{L}\right). \tag{1}
$$

All assertions are asymptotic as $X\to\infty$. The constants are ineffective because we use Siegel–Walfisz. The exponent margin $\varepsilon$ can be arbitrarily small and fixed. We obtain no computable cutoff for this asymptotic.

For the phase put $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, $z=(D+i)/D^2$ and $\lambda=(\log 2)/16$. Then off the same number of exceptions,

$$
\frac{C_n}{B_n}=\operatorname{Im}\big((2D-i)F_n(Lz)\big)
=(2\lambda-1)e^\lambda+O_{\varepsilon,A}\left(\frac{\log(2L)}{L}\right).
$$

Thus every such interval has a vanishing proportion of sign failures with arbitrary logarithmic savings, with no progression removed. The same holds on **any** subset containing at least $H/(\log X)^M$ even targets for fixed $M$, by applying the theorem with $A+M$. This allows the subset to be selected after seeing the values, and includes each compatible residue class of modulus bounded by a fixed power of $\log X$.

The case of prime pairs alone already follows from [Matomäki, Radziwiłł and Tao, Theorem 1.3(iv)](https://arxiv.org/pdf/1707.01315#page=8). We use their local minor arc estimate to treat every coefficient together. The two issues for the full function are simultaneous control of the polynomial on a complex disk, and an arithmetic tail bound valid in each interval.

## Local Fourier estimate

Write $e(t)=\exp(2\pi it)$, $P(\alpha)=\sum_{p\le X}(\log p)e(p\alpha)$. For any fixed $M>0$ take sufficiently large constants $B,B'$ in that order. Set $Q=(\log X)^B$, $T=(\log X)^{B'}$ and delete arcs of radius $T/X$ around all reduced fractions of denominator at most $Q$ on $\mathbb R/\mathbb Z$. Write $\mathfrak m$ for the complement. Then

$$
\sup_{J : \ |J|\le1/H}\int_{J\cap\mathfrak m}|P(\alpha)|^2\,d\alpha
\ll_{\varepsilon,M,B,B'} X(\log X)^{-M}. \tag{2}
$$

Here $J$ ranges over arcs. We spell out the use of [Matomäki, Radziwiłł and Tao, Proposition 3.4, equations (62) and (63)](https://arxiv.org/pdf/1707.01315#page=35). Replace primes by von Mangoldt weights $\Lambda$ and split into blocks $(Y,2Y]$ down to $X/(\log X)^{M+10}$. The discarded initial segment and the prime-power correction have full squared Fourier norm $O(X/(\log X)^{M+5})$ by Parseval. There are $O_M(\log\log X)$ blocks and $\log Y\sim\log X$ uniformly.

For each block use the proposition with the $\Lambda$ choice, $k=2$, saving exponent $M+5$, and a sufficiently small fixed $0<\eta<\varepsilon$ as its exponent margin. Choose its denominator exponent $b$ large enough for those parameters and then its inner cutoff exponent $b'$ large enough. We take $B>b+1$ and $B'>b'+M+14$ as well as $B'>2B+10$. For the center $\alpha_0$ of $J$ use Dirichlet approximation $\alpha_0=a/q+\beta$ with $(a,q)=1$, $q\le Q_Y=(\log Y)^b$ and $|\beta|\le1/(qQ_Y)$. This follows by using $\lfloor Q_Y\rfloor$ and the bound $1/(q(\lfloor Q_Y\rfloor+1))$.

* If $|\beta|\ge Y^{-1/6-\eta}$, equation (63) at $\sigma=8/33$ bounds the whole arc by $O(Y(\log Y)^{-M-5})$, since $H^{-1}\le Y^{-8/33-\eta}$.
* Otherwise every point of $J$ lies within $2Y^{-1/6-\eta}$ of $a/q$. Those in $\mathfrak m$ have distance at least $T/X\ge Y^{-1}(\log Y)^{b'}$. Equation (62) bounds this portion by the same quantity.

This proves (2) by Cauchy–Schwarz. Increasing $B,B'$ further in this order preserves (2).

For $j\ge0$ put $W_j(\alpha)=\sum_{2\le m\le X,\ \Omega(m)=j+1}e(m\alpha)$. Let $E_j(n)$ be the frequency-$n$ Fourier coefficient of $\mathbf 1_{\mathfrak m}PW_j$. For a polynomial $U=\sum_{n\in I}b_ne(n\alpha)$ with $\sum|b_n|^2=1$, partition the circle into $\lceil H\rceil$ equal arcs $J$. Then $\sum_J\sup_J|U|^2\ll H$. Indeed shift the frequencies into $[0,H]$ without changing the modulus, bound each supremum by the local mean plus the integral of the absolute derivative of $|U|^2$, and use $\|U'\|_2\le2\pi H$. By (2),

$$
\int_{\mathfrak m}|PU|^2\ll HX(\log X)^{-M}.
$$

Duality and Cauchy–Schwarz against $W_j$ give
$\sum_{n\in I}|E_j(n)|^2\ll HX(\log X)^{-M}\|W_j\|_2^2$.
Since $\sum_j\|W_j\|_2^2\le X$, taking $M>A+12$ gives, outside $O(H(\log X)^{-A})$ targets,

$$
\sup_{|u|\le1/2}\left|\sum_j u^j E_j(n)\right|\ll X(\log X)^{-5}.
$$

Here we used $\sum_{j\ge0}4^{-j}=4/3$. This duality argument also works for arbitrary partner sequences whose total squared norm is at most $X$.

## Arithmetic on the deleted arcs

We give the details to keep the dependence on interval length clear. Put $u=v/L$ and $f(m)=u^{\Omega(m)-1}$ for $m\ge2$, $f(1)=0$, with $0^0=1$. For large $X$, $|u|\le 1/2$. We need two estimates.

First, for $X/(\log X)^{B+1}\le x\le X$,

$$
\sum_{m\le x} f(m)=\frac{x}{\log X}(e^v+O_{B,K}(1/L)). \tag{3}
$$

Indeed $\sum_{m\le x}f(m)\log m=\sum_{d\le x} u^{\Omega(d)}\sum_{p^k\le x/d}u^{k-1}\log p$ by unique factorization. The inner sum at $y=x/d$ is $O(y)$ and equals $y+O(y/\log y)$ for $y\ge3$ by the prime number theorem, as higher powers contribute $O(\sqrt y\log y)$. The Euler product $\prod_{p\le x}(1-u/p)^{-1}$ equals $e^v+O_{B,K}(1/L)$ by the prime harmonic sum estimate. Its absolute expansion has bounded mass and the portion $d>\sqrt x$ has mass $O_K(1/L)$. For the latter multiply terms by $2\log d/\log x$, obtaining the absolute product times
$2\sum_{p\le x}|u|\log p/((p-|u|)\log x)=O_K(1/L)$. This proves the log-weighted version with main term $xe^v$. Discard $m\le x/(\log x)^3$ and remove the logarithm on the rest at relative scale cost $O(L/\log X)$ using the same estimate at $|u|$. This gives (3).

Second, for $q\le Q$ sums of $f(m)$ up to $x\le X$ in two residue classes having the same gcd with $q$ differ by $O_{B,K,J}(X(\log X)^{-J})$ for arbitrary $J$. Remove the common gcd $d$ and work in unit classes modulo $q/d$, using $f(dh)=u^{\Omega(d)}f(h)$ except at $h=1$. Put $Y_0=X^{1/L^2}$. Integers through $X$ with all prime factors at most $Y_0$ number at most

$$
X^s\prod_{p\le Y_0}(1-p^{-s})^{-1}\le X\exp(-L^2+O(L)),
\qquad s=1-1/\log Y_0.
$$

This follows by summing $(X/h)^s$ and using $p^{-s}\le e/p$ in the product. Otherwise write $h=ap$ with $p>Y_0$ its largest prime factor, allowing ties. For fixed $a$ coprime to $q/d$, $p$ lies in an interval with lower endpoint at least $Y_0$ in a prescribed unit class, and $f(ap)=u^{\Omega(a)}$. Apply [Siegel–Walfisz, as stated in Tao's Notes 2, Exercise 64](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/) at the endpoints. Since $\log Y_0\ge(\log X)^{1/2}$, a modulus exponent $2B+2$ and saving exponent $2J+6$ suffice after summing $1/a$. This is the source of ineffectivity.

Write $c_q(t)=\sum_{a\bmod q,\,(a,q)=1} e(at/q)$ and use $\mu$ and $\phi$ for the Möbius function and Euler totient. On a deleted arc $\alpha=a/q+\gamma$, Siegel–Walfisz and partial summation give

$$
P(\alpha)=\frac{\mu(q)}{\phi(q)}\int_0^X e(\gamma t)\,dt
+O_{J,B,B'}(X(\log X)^{-J}).
$$

The factor $1+X|\gamma|$ is absorbed by increasing the saving. With $J>2B+B'+10$ the integrated error against $\sum_{m\le X} f(m)e(\alpha m)$ is $O(X(\log X)^{-5})$. In the integral against $e((m-n)\gamma)$ over $|\gamma|\le T/X$, replacing the Fourier integral of $\mathbf 1_{[0,X]}$ by $\mathbf 1_{m<n}$ costs $O(1+X\log X/T)$ summed over $m$. Indeed each endpoint at distance $d>0$ gives sine-integral error $O(\min(1,X/(Td)))$ by integration by parts, with $O(1)$ at distance zero. Summing over fractions costs at most a factor $Q$.

The main term for $\sum_{p\le n-2}(\log p)f(n-p)$ is consequently
$\sum_{q\le Q}\mu(q)\phi(q)^{-1}\sum_{m<n} f(m)c_q(m-n)$.
For squarefree $q$ average the Ramanujan factor within each group of classes having fixed gcd with $q$. The second estimate above permits this with total error $O(X(\log X)^{-5})$, using $J>4B+10$. At a prime $p\mid q$ the average is $c_p(n)$ if $p\mid m$, and $-c_p(n)/(p-1)$ otherwise because the sum over all classes vanishes. Including $\mu(q)/\phi(q)$, the weight becomes

$$
a_q(n)\sum_{d\mid(q,m)}\mu(d)d,\qquad
a_q(n)=\frac{\mu(q)^2 c_q(n)}{\phi(q)^2}.
$$

For $d\le Q$, equation (3) gives

$$
d\sum_{m<n,\ d\mid m} f(m)
=\frac{n}{\log X} u^{\Omega(d)}(e^v+O_{B,K}(1/L))+O(d).
$$

Consequently the principal expression is
$(ne^v/\log X)\sum_{q\le Q} a_q(n)(1-u)^{\omega(q)}$,
where $\omega$ counts distinct prime factors. The total $O(d)$ errors cost only powers of $\log X$. The mean-value errors cost $O_{B,K}(n\mathfrak S(n)/(L\log X))$, since
$\sum_q|a_q(n)|(1+|u|)^{\omega(q)}\ll_K\mathfrak S(n)$.
Indeed the Euler factors away from $p\mid n$ are $1+(1+|u|)/(p-1)^2$ with bounded product, and at $p\mid n$ the factors are $(1+1/(p-1))(1+|u|/p)$. We have $\sum_{p\mid n}1/p=O(\log(2L))$ by splitting at $\log X$. Subtracting the corresponding positive product at $u=0$ shows that replacing $(1-u)^{\omega(q)}$ by 1 costs $O_K(\mathfrak S(n)\log(2L)/L)$ in the sum.

## The tail in each interval

The full product $\sum_qa_q(n)$ equals $\mathfrak S(n)$. For the omitted terms, $|c_q(n)|\le\sum_{d\mid(q,n)}d$ gives

$$
\frac1H\sum_{n\in I}\sum_{Q<q\le X}|a_q(n)|
\le\sum_{Q<q\le X}\frac{\tau(q)}{\phi(q)^2}(1+q/H)
\ll Q^{-1/2}+\frac{X^{1/10}}{H},
$$

since there are at most $H/d+1$ multiples of $d$ in $I$, and the divisor count $\tau(q)$ dominates $q/\phi(q)$ and is $O_\eta(q^\eta)$ for every $\eta>0$. For $q>X$ the absolute tail is uniformly at most
$X^{-1/4}\prod_p(1+p^{1/4}|c_p(n)|/(p-1)^2)\ll X^{-1/8}$.
The factors away from $n$ have bounded product and each factor at a sufficiently large $p\mid n$ is at most $p^{1/8}$. Taking $B>2A+10$, the combined tail is at most $1/L$ off $O(H(\log X)^{-A})$ targets.

This proves the log-weighted formula with main term $n\mathfrak S(n)e^v/\log X$ and error on that scale $O_{\varepsilon,A,K}(\log(2L)/L)$. For $p>X/(\log X)^5$ replace $\log p$ by $\log n$ at relative scale cost $O(L/\log X)$, using the same estimate at $|u|$ for absolute values. The smaller primes cost $O(X/(\log X)^4)$ with either logarithm. This proves (1).

Finally take $K=2$. The analytic error $F_n(v)-e^v$ is real on the real axis and its derivative on $|v|\le1$ is $O_{\varepsilon,A}(\log(2L)/L)$ by Cauchy's estimate. Write $a=L/D=\lambda+O(1/L)$, so $Lz=a+ia/D$. The imaginary part of the error at $Lz$ therefore gains a factor $1/D$. Projecting the main term gives
$e^a(2D\sin(a/D)-\cos(a/D))=(2\lambda-1)e^\lambda+O(1/L)$.
This proves the sign asymptotic. An isolated positive phase is consistent with all the interval bounds here.
