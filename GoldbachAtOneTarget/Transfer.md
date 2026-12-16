# Aligned classes and fluctuations in Goldbach counts with a small summand

For even $N$ write $R(N;H)$ for the number of primes $p\le H$ such that $N-p$ is prime. Let $R(N)=R(N;N)$ count ordered representations. Set
$$
\mathfrak S(N)=2\prod_{\ell>2}\left(1-\frac1{(\ell-1)^2}\right)
\prod_{\substack{\ell>2\\\ell\mid N}}\frac{\ell-1}{\ell-2},\qquad
B_X(N;H)=\frac{\mathfrak S(N)H}{(\log X)\log H},
$$
where $\ell$ runs over primes. All logarithms are natural.

Alignment gives two results about the cutoff $H=c\log^2 N$.

* A sufficiently strong power bound on the number of zeros of the restricted count implies a pointwise lower bound of order $\sqrt n/\log n$ for $R(n)$.
* A power bound on the exceptions to a relative asymptotic at this cutoff is **impossible**. There are $X^{1-o(1)}$ exceptions in each direction. This leaves the zero-count question open.

## 1. Propagation of small counts

Fix $0<c<1$ and put
$$
E_c(X)=\#\{N\le X\colon\ N\text{ even},\ N\ge4,\ R(N;c\log^2 N)=0\}.
$$
For each sufficiently large even $n$, let
$$
X=\exp\sqrt{(n-3)/c},\qquad Q=\prod_{\ell\le\sqrt{n-3}}\ell.
$$
Then
$$
\frac{Q E_c(X)}X
\ \ge\ 1-o(1)-
\frac{2 Q\,R(n)}{\varphi(Q)\log(X/Q)}. \tag{1}
$$
Consequently, if $E_c(X)\ll X^\alpha$ for $\alpha<1-\sqrt c$, then at **every** sufficiently large even $n$,
$$
R(n)\ \ge\ \big(e^{-\gamma}(c^{-1/2}-1)-o(1)\big)
\frac{\sqrt n}{\log n}. \tag{2}
$$
Here $\gamma$ is Euler's constant. An upper bound of the same power on every dyadic shell also suffices by summation, increasing $\alpha$ slightly if necessary.

**Proof.** Consider $X/\log X<N\le X$ in the class $n\bmod Q$. These $N$ are even. Any successful small summand is odd and at most $n-3$. If $n-p$ were composite, a prime factor at most $\sqrt{n-3}$ would divide the strictly larger prime $N-p$. So the same $p$ represents $n$ and $n-p$ is prime to $Q$, since even a small prime $n-p\mid Q$ is impossible.

There are $(1+o(1))X/Q$ integers in the class by the prime number theorem, since $Q=X^{\sqrt c+o(1)}$. Each of the at most $R(n)$ possible summands accounts for at most $2X/(\varphi(Q)\log(X/Q))$ of them, by the [Montgomery–Vaughan Brun–Titchmarsh inequality](https://arxiv.org/pdf/1201.1777#page=2) on the prime $N-p\equiv n-p\bmod Q$. This proves (1). The hypothesis gives $Q E_c(X)/X=o(1)$, and [Mertens' product formula](https://terrytao.wordpress.com/2013/12/11/mertens-theorems/) gives $\varphi(Q)/Q\sim 2e^{-\gamma}/\log n$. Rearranging proves (2).

## 2. A barrier to proving a relative asymptotic

Fix any $c>0$, let $X<N\le2X$ be even, and write $H_N=c\log^2 N$. For every fixed $\epsilon>0$, each of the inequalities
$$
\begin{aligned}
R(N;H_N)&\le (e^\gamma/2+\epsilon) B_X(N;H_N),\\
R(N;H_N)&\ge \big(e^\gamma(1+\log 2)/3-\epsilon\big) B_X(N;H_N)
\end{aligned} \tag{3}
$$
holds for at least $X^{1-o(1)}$ targets as $X\to\infty$. The first limiting constant is below one and the second above one. The two populations may be chosen separately. The same statements hold with $\log N$ replacing $\log X$ in $B_X$.

The argument adapts [Maier's matrix method](https://doi.org/10.1307/mmj/1029003189). We average over residue classes with small even representatives and keep the local factors of the Goldbach count. A related recent study of the least Goldbach summand is [Aquila, *Small prime summands in binary Goldbach representations*](https://hexagonmath.org/pdf/2612.01859v1). We use no results from that preprint.

### Selecting the modulus

First use a fixed cutoff $H\sim c\log^2 X$ throughout the shell. Take either
$$
(u,z)=(2,\sqrt H/\log H)
\quad\text{or}\quad
(u,z)=(3,(2H)^{1/3}).
$$
Let $Q_0=\prod_{\ell\le z}\ell$. There is an even $Q$, equal to $Q_0$ or obtained by removing a single prime $r\to\infty$, such that uniformly for $(m,Q)=1$ and $0\le p\le H$,
$$
\#\{q\text{ prime}: X-p<q\le 2X-p,\ q\equiv m\bmod Q\}
=(1+o(1))\frac{X}{\varphi(Q)\log X}. \tag{4}
$$

Indeed $\log Q_0\sim z=o(\log X)$. Use the zero-free region preceding [Thorner and Zaman, Theorem 1.1](https://arxiv.org/pdf/2108.10878#page=1) for modulus $Q_0$. If the exceptional real zero occurs, remove the largest prime factor $r$ of the conductor of its character. Along any such sequence the conductor tends to infinity, since the zero approaches one and each fixed nonprincipal character has nonzero $L$-value there. The conductor is squarefree, hence $r\to\infty$. In particular $Q$ stays even and $\log Q\sim\log Q_0$. A character modulo $Q$ inducing a real zero in the original region would give one modulo $Q_0$ with the same primitive character, contrary to the removal and uniqueness. Thus any possible exceptional zero for $Q$ is bounded above by $1-c_0/\log Q$ with an absolute $c_0>0$. The theorem and [Remark 1.3](https://arxiv.org/pdf/2108.10878#page=2) give (4), since $X/\varphi(Q)=X^{1-o(1)}$, the interval length is $X$, and the weights $\log q$ are uniformly asymptotic to $\log X$.

### Counting the small differences

Uniformly for $0\le v\le 2H$ we have
$$
\#\{1\le m\le v:(m,Q)=1\}
=\frac{v}{\log H}\big(1+\log(u-1)\big)+o(H/\log H). \tag{5}
$$
First use $Q_0$. Since $z^3\ge 2H$ eventually, the eligible integers besides one are primes above $z$ and products of two such primes. The prime count has main term $v/\log H$ by the prime number theorem. At $v=\lambda H$ with fixed $0<\lambda\le2$ the product count is
$$
\sum_{z<\ell\le\sqrt v}(\pi(v/\ell)-\pi(\ell-1)).
$$
The subtractions cost $O(H/\log^2 H)$. The other sum, by the prime number theorem uniformly at $v/\ell\ge\sqrt v$ and partial summation of reciprocal primes, is
$$
\frac{v}{\log H}
\left(\int_{1/u}^{1/2}\frac{ds}{s(1-s)}+o(1)\right).
$$
Indeed $s=\log\ell/\log H$ has reciprocal prime measure tending to $ds/s$ on fixed intervals away from zero, and $\log(v/\ell)/\log H=1-s+o(1)$. This also handles the shrinking interval for $u=2$. The integral is $\log(u-1)$. Monotonicity and a finite mesh in $\lambda$ give the asserted uniform additive error down to zero.

If $r$ was removed, the extra integers are $r^j m'$ with $j\ge1$, $(m',Q_0)=1$. For $V\le 2H$ the count of eligible $m'\le V$ is $O(1+V/\log H)$, by counting primes above $z$ and prime pairs with the smaller factor in $(z,\sqrt{2H}]$, whose reciprocal prime sum is bounded. Thus the extra cost is $O(\log H+H/(r\log H))=o(H/\log H)$.

### Averaging the restricted count and its prediction

Let $\mathcal A$ be the union, in $(X,2X]$, of the classes $N\equiv a\bmod Q$ for even $H<a\le 2H$. These classes are disjoint since $Q>2H$ eventually. For each odd prime $p\le H$ put $m=a-p$. As $a$ varies, the permitted $m$ coprime to $Q$ are exactly the coprime integers in $(H-p,2H-p]$, since $Q$ is even. Nonunits contribute nothing, since $N-p$ would be a large prime sharing a divisor with $Q$. The summand two is impossible. By (4), (5) and the prime number theorem,
$$
\sum_{N\in\mathcal A} R(N;H)
=(1+o(1))\frac{X}{\varphi(Q)\log X}
\frac{H^2}{\log^2 H}\big(1+\log(u-1)\big). \tag{6}
$$

To average the prediction, put $C_2=\prod_{\ell>2}(1-1/(\ell-1)^2)$, and let $g$ be supported on odd squarefree integers, multiplicative there with $g(\ell)=1/(\ell-2)$. Thus
$$
\mathfrak S(N)=2C_2\sum_{d\mid N} g(d),\qquad
\sum_{d\ge1}g(d)/d=1/C_2,\qquad
\sum_{d\le 2X} g(d)\ll\log X.
$$
The last bound follows by expanding an Euler product and using Mertens' estimate. Write $F_Q(a)=\sum_{e\mid (Q,a)}g(e)$. For one class the Chinese remainder theorem on the remaining part of each divisor gives
$$
\sum_{\substack{X<N\le 2X\\ N\equiv a\bmod Q}}\mathfrak S(N)
=2C_2 F_Q(a)
\left(\frac X Q \sum_{\substack{d\le2X\\(d,Q)=1}}\frac{g(d)}d+O(\log X)\right).
$$
The sum inside tends to one by absolute convergence since every fixed prime eventually divides $Q$. Also
$$
\sum_{\substack{H<a\le2H\\2\mid a}} F_Q(a)
=\frac H2\sum_{\substack{e\mid Q\\e\le 2H}}\frac{g(e)}e+O(\log H)
\sim \frac H{2C_2},
$$
by counting even multiples of each odd $e$. Therefore
$$
\sum_{N\in\mathcal A}B_X(N;H)
\sim\frac{X}{Q\log X}\frac{H^2}{\log H}.
$$
The ratio of (6) to this last sum tends to $e^\gamma(1+\log(u-1))/u$, since $Q/\varphi(Q)\sim e^\gamma\log z$.

Both sums have size $X^{1-o(1)}$ and each individual summand is $O(H)$ by the bounds above. For $u=2$, subtract the actual count from the prediction multiplied by $e^\gamma/2+\epsilon$. The sum of the differences is positive of size $X^{1-o(1)}$, so at least $X^{1-o(1)}$ differences are positive. For $u=3$ subtract the prediction multiplied by $e^\gamma(1+\log 2)/3-\epsilon$ from the actual count and argue identically. Finally use the larger shell cutoff $c\log^2(2X)$ for the first assertion and the smaller $c\log^2 X$ for the second, starting with $\epsilon/2$. The predictions change by a uniform relative $o(1)$ and the counts are monotone. This proves (3).

The aligned progression of a hypothetical failed parent has relative density $X^{-\sqrt c+o(1)}$ at the scale in (1). The classes used for (3) have much larger combined density $X^{-o(1)}$. Their fluctuations rule out a power-saving exceptional set for relative errors tending to zero. They do not show that any of the restricted counts vanish, and they do not resolve binary Goldbach.

## 3. Between existence and the full prediction

For a fixed $0<c<1$, suppose for some fixed $\eta>0$ that
$$
R(N;H_N)\ge\eta B_N(N;H_N)
$$
except for $O(X^\alpha)$ even $N\le X$, with $\alpha<1-\sqrt c$. Then for every sufficiently large even $n$,
$$
R(n)\ge\left(\eta e^{-\gamma}(1-\sqrt c)-o(1)\right)
\frac{\mathfrak S(n)n}{\log^2 n}. \tag{7}
$$
To see this use exactly the progression in Section 1. Uniformly there, $H_N\sim n$ and $\mathfrak S(N)\ge(1-o(1))\mathfrak S(n)$ because all prime divisors of $n$ through $\sqrt{n-3}$ divide $N$ and those above this threshold contribute $1+o(1)$ in total. The hypothesized exceptions cost $o(X/Q)$ indices. Summing the counts in the progression therefore gives
$$
(\eta-o(1))\frac XQ\frac{\mathfrak S(n)n}{\log X\log n}
\le \sum_{\substack{X/\log X<N\le X\\N\equiv n\bmod Q}} R(N;H_N)
\le R(n)\frac{2X}{\varphi(Q)\log(X/Q)}.
$$
The same product estimate as in (2) proves (7). Section 2 excludes every $\eta>e^\gamma/2$ in this hypothesis, even with any fixed $\alpha<1$. Whether a small positive $\eta$ is available with the required power saving remains unresolved.
