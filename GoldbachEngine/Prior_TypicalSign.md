# The sign of the shifted prime sum for almost all even targets

For even $n\ge4$ set $D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil$, $z=(D+i)/D^2$ and

$$
C_n=\operatorname{Im}\left((2D-i)
\sum_{p\le n-2}z^{\Omega(n-p)-1}\right),
$$

where $p$ always denotes a prime and $\Omega$ counts prime factors with multiplicity. This is the sign test studied in the [criterion](Prior_Criterion.md). Write

$$
\mathfrak S(n)=2\prod_{p>2}\left(1-\frac1{(p-1)^2}\right)
\prod_{\substack{p>2\\p\mid n}}\frac{p-1}{p-2},
\qquad \lambda=\frac{\log 2}{16}.
$$

**Theorem.** Fix $A>0$. Except for $O_A(X/(\log X)^A)$ even integers $X/2<n\le X$, we have, with $L=\log\log X$,

$$
\frac{C_n(\log n)^2}{n\mathfrak S(n)}
=(2\lambda-1)e^\lambda+O_A\left(\frac{\log(2L)}{L}\right).
$$

In particular the sign is strictly negative off this exceptional set for sufficiently large $X$. All asymptotics here are as $X\to\infty$ and unmarked logarithms are natural. The constants are ineffective. This does not give a uniform sign or control the least possible Goldbach exception.

The main step is the following uniform estimate. For any fixed $H>0$, off $O_{A,H}(X/(\log X)^A)$ targets, simultaneously for every complex $|v|\le H$,

$$
F_n(v):=\frac{(\log n)^2}{n\mathfrak S(n)}
\sum_{p\le n-2}(v/L)^{\Omega(n-p)-1}
=e^v+O_{A,H}\left(\frac{\log(2L)}{L}\right). \tag{1}
$$

Use $0^0=1$. At $v=0$ this is the classical almost-all Goldbach asymptotic. The uniform disk controls the higher coefficients and the small imaginary part needed for the sign. The proof below treats these terms together.

## 1. Mean value and progressions

Put $u=v/L$, $f_u(m)=u^{\Omega(m)-1}$ for $m\ge2$ and $f_u(1)=0$. We work with $X$ large enough that $|u|<1/2$. For any fixed $B$, uniformly for $X/(\log X)^{B+1}\le x\le X$,

$$
\sum_{m\le x}f_u(m)=\frac{x}{\log X}\left(e^v+O_{B,H}(1/L)\right). \tag{2}
$$

Here are details of a short mean-value proof. Set $g(d)=u^{\Omega(d)}$, including $g(1)=1$. Then

$$
\sum_{m\le x}f_u(m)\log m
=\sum_{d\le x}g(d)\sum_{p^k\le x/d}u^{k-1}\log p.
$$

Indeed each prime power dividing $m$ contributes the same factor $u^{\Omega(m)-1}$. The inner sum at argument $y=x/d$ is $O(y)$ and equals $y+O(y/\log y)$ for $y\ge3$ by the prime number theorem. The terms with $k\ge2$ cost $O(\sqrt y\log y)$. By the prime harmonic sum estimate $\sum_{p\le x}1/p=\log\log x+O(1)$,

$$
\prod_{p\le x}(1-|u|/p)^{-1}\ll_H1,\qquad
\prod_{p\le x}(1-u/p)^{-1}=e^v+O_{B,H}(1/L).
$$

In either Euler expansion the absolute mass of terms $d>\sqrt x$ is $O_H(1/L)$. Multiply each such term by $2\log d/\log x$ and use the first product times
$2\sum_{p\le x}|u|\log p/((p-|u|)\log x)=O_H(1/L)$, by partial summation. Thus the log-weighted sum is $x(e^v+O_{B,H}(1/L))$. To remove the weight, discard $m\le x/(\log x)^3$ and replace $\log m$ by $\log x$ on the rest. The weighted absolute sum is $O_H(x)$ by the same proof at $|u|$. The relative scale of the replacement error is $O(L/\log X)$, proving (2).

We use [Siegel–Walfisz in the form recorded by Tao, Notes 2, Exercise 64](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). In particular, prime counts up to $t$ in any two reduced classes modulo $q\le(\log t)^M$ differ by $O_{M,J}(t/(\log t)^J)$ for every fixed $M,J$.

For $q\le(\log X)^B$, the sums of $f_u(m)$ up to any $x\le X$ in two reduced classes differ by $O_{B,H,J}(X/(\log X)^J)$ for every $J$. To see this, set $Y=X^{1/L^2}$. The number of integers up to $X$ with largest prime factor at most $Y$ is at most

$$
X^\sigma\prod_{p\le Y}(1-p^{-\sigma})^{-1}
\le X\exp(-L^2+O(L)),\qquad \sigma=1-1/\log Y.
$$

This follows by summing $(X/m)^\sigma$ and using $p^{-\sigma}\le e/p$ in the logarithm of the product. Write each remaining $m$ uniquely as $dp$ with $p>Y$ its largest prime factor, allowing $p$ also to divide $d$. For fixed $d$ coprime to $q$, $p$ lies in an interval with lower endpoint at least $Y$ and upper endpoint $x/d$, and $f_u(dp)=g(d)$. Apply Siegel–Walfisz at the endpoints with arbitrarily large exponent. Since $\log Y\ge(\log X)^{1/2}$ and $\sum_{d\le X}1/d\ll\log X$, the assertion follows. For a fixed $d\mid q$, the same uniformity holds within the classes with $(m,q)=d$ after writing $m=dh$ and working modulo $q/d$. Use $f_u(dh)=g(d)f_u(h)$ for $h\ge2$ and absorb the at most one omitted term.

## 2. Fourier estimate simultaneous in the parameter

Write $e(t)=\exp(2\pi i t)$,

$$
P(\alpha)=\sum_{p\le X}(\log p)e(p\alpha),\qquad
W_j(\alpha)=\sum_{\substack{2\le m\le X\\\Omega(m)=j+1}}e(m\alpha).
$$

The coefficient of frequency $n$ in $P\sum_{j\ge0}u^jW_j$ is the desired prime sum with weight $\log p$. Take $M>A+20$. By [Tao, Notes 8, Proposition 18](https://terrytao.wordpress.com/2015/03/30/254a-notes-8-the-hardy-littlewood-circle-method-and-vinogradovs-theorem/), deleting prime powers of exponent at least two, we have $|P|\ll X/(\log X)^M$ outside arcs

$$
|\alpha-a/q|\le T/X,\qquad
q\le Q=(\log X)^B,\quad (a,q)=1,\quad T=(\log X)^{3B},
$$

for sufficiently large fixed $B>4M$. Distances are taken modulo one and these arcs are disjoint for large $X$. Write $E_j(n)$ for the frequency-$n$ coefficient of $PW_j$ restricted to the complement. Parseval gives

$$
\sum_{n\in\mathbb Z}\sum_j|E_j(n)|^2
\ll X^3/(\log X)^{2M}
$$

since $\sum_j\int_0^1|W_j|^2\le X$. By Cauchy–Schwarz, $\sup_{|u|\le1/2}|\sum_j u^jE_j(n)|^2\le(4/3)\sum_j|E_j(n)|^2$. Hence, off $O_A(X/(\log X)^A)$ targets, the complement costs $O(X/(\log X)^5)$ simultaneously.

On an arc write $\alpha=a/q+\beta$. Siegel–Walfisz and partial summation give

$$
P(a/q+\beta)=\frac{\mu(q)}{\phi(q)}
\int_0^X e(\beta t)\,dt+O_{J,B}(X/(\log X)^J)
$$

for arbitrary fixed $J$. Here $\mu$ is the Möbius function and $\phi$ Euler's totient. The sum of $e(ar/q)$ over reduced classes is $\mu(q)$. The factor $1+X|\beta|$ from partial summation is absorbed by increasing the exponent, and the initial segment up to $\sqrt X$ is harmless. Taking $J>6B+10$ and using $|\sum_j u^jW_j|\le X$ makes the integrated error $O(X/(\log X)^5)$.

For each $m$ the remaining integral is

$$
\int_{-T/X}^{T/X}e((m-n)\beta)\int_0^X e(\beta t)\,dt\,d\beta.
$$

Replacing it by $\mathbf 1_{m<n}$ costs $O(X\log X/T+1)$ summed absolutely over $1\le m\le X$. Indeed integration of the exponential first gives two sine integrals at distances $|n-m|$ and $|X-n+m|$ from the endpoints. Their errors are $O(\min(1,X/(T\,\mathrm{distance})))$ by integration by parts, using $O(1)$ at zero. Summing and paying at most $Q$ for the fractions gives $O(X/(\log X)^5)$. Consequently the main term is

$$
\sum_{q\le Q}\frac{\mu(q)}{\phi(q)}
\sum_{m<n}f_u(m)c_q(m-n),\qquad
c_q(t)=\sum_{a\bmod q,\,(a,q)=1}e(at/q). \tag{3}
$$

## 3. The local factors

For squarefree $q$ average $c_q(m-n)$ within the residues with fixed $(m,q)$. At a prime $\ell\mid q$, the average is $c_\ell(n)$ if $\ell\mid m$, and $-c_\ell(n)/(\ell-1)$ otherwise. Indeed the sum over all residues vanishes. Multiplication by $\mu(q)/\phi(q)$ and the Chinese remainder theorem give the averaged weight

$$
\frac{c_q(n)}{\phi(q)^2}
\prod_{\ell\mid(q,m)}(1-\ell)
=\frac{c_q(n)}{\phi(q)^2}
\sum_{d\mid(q,m)}\mu(d)d .
$$

Section 1 justifies the replacement in (3) with error $O(X/(\log X)^5)$, since the number of residues and the weights are bounded by fixed powers of $\log X$ and the saving is arbitrary. For $d\le Q$, (2) gives

$$
d\sum_{\substack{m<n\\d\mid m}} f_u(m)
=\frac{n}{\log X}u^{\Omega(d)}
\left(e^v+O_{B,H}(1/L)\right)+O(d),
$$

including the possible term $m=d$ in the last error. Write $a_q(n)=\mu(q)^2c_q(n)/\phi(q)^2$ and $\omega(q)$ for the number of distinct prime factors. The main sum becomes

$$
\frac{n}{\log X}e^v
\sum_{q\le Q}a_q(n)(1-u)^{\omega(q)}.
$$

The mean-value errors are $O_{B,H}(n\mathfrak S(n)/(L\log X))$. Indeed the $O(d)$ errors together cost at most a power of $\log X$, and

$$
\sum_{q\ge1}|a_q(n)|(1+|u|)^{\omega(q)}\ll_H \mathfrak S(n).
$$

To verify this, the factors at $\ell\nmid n$ are $1+(1+|u|)/(\ell-1)^2$, with bounded product. Those at $\ell\mid n$ differ from $1+1/(\ell-1)$ by a relative factor $1+|u|/\ell$. We have $\sum_{\ell\mid n}1/\ell=O(\log(2L))$ by splitting at $\log X$, using the prime harmonic sum below and $\omega(n)\le\log_2 X$ above. This also shows that replacing $(1-u)^{\omega(q)}$ by 1 costs $O_H(\mathfrak S(n)\log(2L)/L)$ in the sum, by expanding the positive Euler product with weights $(1+|u|)^{\omega(q)}-1$ via subtraction.

Finally $\sum_{q\ge1}a_q(n)=\mathfrak S(n)$ by multiplication of the local factors. For the discarded tail use $|c_q(n)|\le\sum_{d\mid(q,n)}d$ and the divisor count $\tau(q)$. Then

$$
\frac1X\sum_{n\le X}\sum_{q>Q}|a_q(n)|
\le\sum_{q>Q}\frac{\tau(q)}{\phi(q)^2}\ll Q^{-1/2}.
$$

For example $\tau(q)\ll_\epsilon q^\epsilon$ and $q/\phi(q)\le\tau(q)$. Thus the tail is at most $1/L$ off $O_A(X/(\log X)^A)$ targets. We obtain

$$
\sum_{p\le n-2}(\log p)f_u(n-p)
=\frac{n\mathfrak S(n)}{\log X}
\left(e^v+O_{A,H}\left(\frac{\log(2L)}{L}\right)\right).
$$

For $p>X/(\log X)^5$ replace $\log p$ by $\log n$ at relative cost $O(L/\log X)$ on the scale of this estimate, using the same formula at $|u|$ to bound the absolute sum. Smaller primes cost $O(X/(\log X)^4)$ even with either logarithm. This proves (1).

## 4. Taking the imaginary part

Take $H=2$ in (1). Write $B_n(v)=F_n(v)-e^v$ and $\eta=\log(2L)/L$. This analytic error is real on the real axis and has derivative $O_A(\eta)$ on $|v|\le1$ by Cauchy's estimate. Set $a=L/D=\lambda+O(1/L)$, so $Lz=a+ia/D$. Hence $\operatorname{Im} B_n(Lz)=O_A(\eta/D)$. This step avoids losing the factor $D$ in the projection. It follows that

$$
\operatorname{Im}((2D-i)F_n(Lz))
=e^a\big(2D\sin(a/D)-\cos(a/D)\big)+O_A(\eta)
=(2\lambda-1)e^\lambda+O_A(\eta).
$$

This proves the theorem. More generally, taking coefficients in (1) shows that for every fixed $j\ge0$ the count of $p$ with $\Omega(n-p)=j+1$ is asymptotic to $\mathfrak S(n)nL^j/(j!(\log n)^2)$ outside the indicated exceptional set. These estimates leave room for isolated sign failures.
