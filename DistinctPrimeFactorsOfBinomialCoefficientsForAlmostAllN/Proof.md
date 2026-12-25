# Distinct prime factors of binomial coefficients and shifted smooth numbers for almost all $n$

## Notation

$\omega(m)$ is the number of distinct prime factors of $m$; $p$ always denotes a prime; $P(m)$ is the largest prime factor of $m$ (with $P(1) = 1$). An integer is *$z$-smooth* if $P(m) \le z$. For integers $1 \le k < n$ put
$$S_k(n) = \sum_{k < p < n} \frac1p, \qquad W_{n,k} = (n - k, n] \cap \mathbb Z .$$
Erdős Problem #685 asks whether, for fixed $\varepsilon > 0$ and $n$ large, $\omega\binom nk = (1 + o(1))\,k\,S_k(n)$ uniformly for $n^\varepsilon < k \le n^{1-\varepsilon}$. Erdős Problem #1184 asks whether $f(n,k) := \#\{1 \le i \le k : P(n+i) > k\}$ satisfies $f(n,k) = (1 - \rho(\alpha) + o(1))k$ when $n = k^{\alpha + o(1)}$, $\alpha > 1$, where $\rho$ is the Dickman function.

## Cited results

**(LS) The large sieve, dual form.** Let $\alpha_1, \ldots, \alpha_R \in \mathbb R/\mathbb Z$ satisfy $\|\alpha_r - \alpha_s\| \ge \eta$ for $r \ne s$. Then for all complex $b_r$ and integers $M$, $N' \ge 1$,
$$\sum_{n = M+1}^{M+N'}\Bigl|\sum_{r} b_r e(n\alpha_r)\Bigr|^2 \le (N' - 1 + \eta^{-1})\sum_r |b_r|^2 .$$
This is the dual of the analytic large sieve inequality (H. L. Montgomery and R. C. Vaughan, The large sieve, Mathematika 20 (1973), 119–134), and has the same constant by duality.

**(MR) Matomäki–Radziwiłł.** K. Matomäki and M. Radziwiłł, Multiplicative functions in short intervals, Ann. of Math. 183 (2016), 1015–1056, Theorem 1, gives absolute constants such that for every multiplicative $f : \mathbb N \to [-1, 1]$, every $2 \le h \le X$ and every $\delta > 0$,
$$\Bigl|\frac1h\sum_{x \le j \le x + h} f(j) - \frac1X\sum_{X \le j \le 2X} f(j)\Bigr| \le \delta + C\,\frac{\log\log h}{\log h}$$
for all integers $x \in [X, 2X]$ outside an exceptional set whose size is at most $X$ times a quantity depending only on $\delta$, $h$ and $X$ that tends to $0$ as $h \to \infty$ (with $X \ge h$). We only use the following consequence: *for every $\delta > 0$ there are $H_0(\delta)$ and $X_*(\delta)$ such that for all $X \ge X_*$, all $H_0 \le h \le X$ and all multiplicative $f$ with values in $[-1,1]$, the left side is at most $\delta$ for all but at most $\delta X$ integers $x \in [X, 2X]$.*

**(D) Dickman–de Bruijn.** For fixed $U > 1$, $\Psi(x, x^{1/u}) = \rho(u)x + o(x)$ uniformly for $1 \le u \le U$ as $x \to \infty$, where $\Psi(x,y)$ counts the $y$-smooth integers in $[1,x]$ and $\rho$ is continuous (K. Dickman, Ark. Mat. Astr. Fys. 22A (1930); N. G. de Bruijn, Indag. Math. 13 (1951), 50–60).

We also use Mertens' estimate $\sum_{p \le x} 1/p = \log\log x + B + O(1/\log x)$ and Chebyshev's bound $\pi(x) \le 2x/\log x$ for $x \ge 2$.

---

## 1. The exact reduction

**Lemma 1.** Let $1 \le k < n$ and let $p > k$ be prime. Then
$$v_p\binom nk = \sum_{j \in W_{n,k}} v_p(j),$$
and $p \mid \binom nk$ if and only if $p$ divides some $j \in W_{n,k}$, if and only if $(n \bmod p) < k$. Each prime $p > k$ divides at most one element of $W_{n,k}$. Consequently, writing $\omega_{>k}$ for the number of prime factors exceeding $k$,
$$\omega_{>k}\binom nk = \#\{p > k : p \mid j \text{ for some } j \in W_{n,k}\}, \qquad 0 \le \omega\binom nk - \omega_{>k}\binom nk \le \pi(k).$$

*Proof.* $\binom nk = \prod_{j \in W_{n,k}} j\,/\,k!$ and $v_p(k!) = 0$ for $p > k$. Two multiples of $p$ differ by at least $p > k - 1$, so $W_{n,k}$ (an interval of $k$ consecutive integers) contains at most one multiple of $p$; it contains one, namely $n - (n \bmod p)$, iff $n \bmod p \le k - 1$. ∎

---

## 2. Almost all $n$ for a fixed window length

**Theorem 2.** Fix $0 < \varepsilon < 1/2$ and $0 < \delta < 1$. There is $X_1 = X_1(\varepsilon, \delta)$ such that for all $X \ge X_1$ and all integers $K$ with $X^\varepsilon \le K \le X^{1-\varepsilon}$,
$$\#\Bigl\{n \in (X, 2X] : \Bigl|\omega\binom nK - K S_K(n)\Bigr| > \delta\, K S_K(n)\Bigr\} \le \delta X .$$

*Proof.* Let $y = \sqrt{2X}$ and $z = \max(K, y)$. Throughout, $C$ denotes an absolute constant, possibly different at each occurrence. For $n \in (X, 2X]$ split the prime factors of $\binom nK$ into three groups:
$$\omega\binom nK = A_1(n) + A_2(n) + A_3(n),$$
where $A_1$ counts primes $p \le K$, $A_2$ primes $K < p \le z$, and $A_3$ primes $p > z$. Let $\delta_1 \in (0, 1)$, to be fixed at the end.

*Small primes.* $A_1(n) \le \pi(K) \le 2K/\log K$.

*Middle primes.* By Lemma 1, $A_2(n) = \sum_{K < p \le z}\mathbf 1[n \bmod p < K]$ (an empty sum if $z = K$). For $K < p \le z$, the function $\epsilon_p(n) = \mathbf 1[n \bmod p < K] - K/p$ is $p$-periodic with mean $0$, so $\epsilon_p(n) = \sum_{a=1}^{p-1}\hat c_p(a)e(an/p)$ with, by Parseval,
$$\sum_{a=1}^{p-1}|\hat c_p(a)|^2 = \frac1p\sum_{r \bmod p}|\epsilon_p(r)|^2 = \frac Kp\Bigl(1 - \frac Kp\Bigr) \le \frac Kp .$$
The points $a/p$ ($K < p \le z$, $1 \le a < p$) are distinct modulo $1$ and $z^{-2}$-spaced, since $|a/p - a'/p'| \ge 1/(pp')$ for distinct fractions. If $z > K$ then $z = y$ and $z^{-2} = 1/(2X)$, so (LS) gives
$$\sum_{X < n \le 2X}\Bigl|A_2(n) - K\sum_{K<p\le z}\frac1p\Bigr|^2 \le 3X\cdot K\sum_{K < p \le z}\frac 1p \le 3XK\Bigl(\log\frac1\varepsilon + 1\Bigr),$$
using Mertens and $\log z/\log K \le (\log X)/(\varepsilon\log X) + o(1)$. Hence the number of $n \in (X, 2X]$ with $|A_2(n) - K\sum_{K<p\le z}1/p| > \delta_1K$ is at most $3X(\log(1/\varepsilon) + 1)/(\delta_1^2K) \le 3X^{1-\varepsilon}(\log(1/\varepsilon)+1)/\delta_1^2$, which is at most $\delta_1X$ for $X$ large.

*Large primes.* Every $j \le 2X$ has at most one prime factor $> z \ge \sqrt{2X}$, and every prime $p > z \ge K$ divides at most one element of $W_{n,K}$ (Lemma 1). By Lemma 1 again,
$$A_3(n) = \#\{j \in W_{n,K} : P(j) > z\} = K - \sum_{j \in W_{n,K}} g(j), \qquad g = \mathbf 1_{z\text{-smooth}} .$$
The function $g$ is completely multiplicative with values in $\{0,1\}$. The long average is
$$\mu := \frac1X\sum_{X \le j \le 2X} g(j) = 1 - \frac1X\sum_{z < p \le 2X}\#\{j \in [X, 2X] : p \mid j\} = 1 - \sum_{z < p \le 2X}\frac1p + O\Bigl(\frac{1}{\log X}\Bigr),$$
because each $j \in [X,2X]$ with $P(j) > z$ has exactly one prime factor exceeding $z$, each count is $X/p + O(1)$, and $\pi(2X) \ll X/\log X$. Apply (MR) with $f = g$, $h = K - 1$ and $\delta_1$ in place of $\delta$; this is allowed for $X$ large since $K - 1 \ge X^\varepsilon - 1 \ge H_0(\delta_1)$. With $x = n - K + 1$ the window $[x, x + h]$ is $W_{n,K}$. All $n \in (X, 2X]$ except the at most $K$ values $n < X + K - 1$ have $x \in [X, 2X]$; hence for all $n \in (X,2X]$ outside a set of size $\le \delta_1X + K$,
$$\Bigl|\frac1{K}\sum_{j \in W_{n,K}} g(j) - \mu\Bigr| \le \delta_1 + \frac1{K-1},$$
the term $1/(K-1)$ accounting for the normalisation $1/h$ versus $1/K$. For such $n$,
$$A_3(n) = K\sum_{z < p \le 2X}\frac1p + O\Bigl(\delta_1K + \frac{K}{\log X}\Bigr).$$

*Combination.* Outside a set of at most $2\delta_1X + K$ integers $n \in (X, 2X]$,
$$\omega\binom nK = K\sum_{K < p \le 2X}\frac1p + O\Bigl(\delta_1 K + \frac{K}{\log K}\Bigr).$$
Since $n > X$, $K\sum_{n \le p \le 2X} 1/p \le K\sum_{X < p \le 2X}1/p \le CK/\log X$, so the main term may be replaced by $KS_K(n)$ at the same cost. Finally $S_K(n) \ge \log(\log n/\log K) - C/\log K \ge \log\frac{1}{1-\varepsilon} - C/\log K \ge \varepsilon/2$ for $X$ large, because $K \le X^{1-\varepsilon} < n^{1-\varepsilon}$. Therefore
$$\Bigl|\omega\binom nK - KS_K(n)\Bigr| \le C\Bigl(\delta_1 + \frac1{\log K}\Bigr)\frac{2}{\varepsilon}\,KS_K(n).$$
Choose $\delta_1 = \min(\delta/3,\ \delta\varepsilon/(4C))$; then for $X$ large the right side is at most $\delta KS_K(n)$, and the exceptional set has at most $2\delta_1X + K \le \delta X$ elements. ∎

---

## 3. Almost all $n$ for $k = \lfloor n^\theta\rfloor$

**Corollary 3.** Fix $\theta \in (0,1)$ and $\delta > 0$, and let $k(n) = \lfloor n^\theta\rfloor$. The set of $n$ with
$$\Bigl|\omega\binom n{k(n)} - k(n)S_{k(n)}(n)\Bigr| > \delta\, k(n)S_{k(n)}(n)$$
has natural density $0$. Thus the asymptotic of Problem #685 holds for almost all $n$ in every range $k = \lfloor n^\theta\rfloor$, $0 < \theta < 1$.

*Proof.* Let $\varepsilon = \min(\theta, 1-\theta)/2$ and fix $\eta \in (0,1)$; we show that the exceptional set has at most $\eta X$ elements in $(X, 2X]$ for $X$ large. Let $\lambda \in (0, 1/4)$ and $\delta' \in (0,1)$ be small parameters, chosen below in terms of $\theta, \delta, \eta$ only.

Cover $(X, 2X]$ by at most $2/\lambda$ blocks $B = (X_0, (1+\lambda)X_0]$ with $X/2 \le X_0 \le 2X$. Fix a block and let $K_0 = \lfloor X_0^\theta\rfloor$; for $X$ large, $X_0^{\varepsilon} \le K_0 \le X_0^{1-\varepsilon}$, and for $n \in B$ we have $K_0 \le k := k(n) \le (1+\lambda)^\theta X_0^\theta \le (1 + 2\lambda)K_0$.

*Changing the window.* Let $\mathcal P_1$ be the set of primes $p > k$ dividing an element of $W_{n,k}$ and $\mathcal P_0$ the set of primes $p > K_0$ dividing an element of $W_{n,K_0} \subseteq W_{n,k}$. A prime in $\mathcal P_1 \setminus \mathcal P_0$ divides an element of $W_{n,k} \setminus W_{n,K_0}$, a set of $k - K_0 \le 2\lambda K_0$ integers, each $\le n$ and each having fewer than $2/\theta$ prime factors exceeding $k \ge n^\theta/2$ (for $n$ large). A prime in $\mathcal P_0 \setminus \mathcal P_1$ lies in $(K_0, k]$. With Lemma 1 this gives
$$\Bigl|\omega\binom nk - \omega\binom n{K_0}\Bigr| \le \frac{4\lambda K_0}{\theta} + 3\pi(2K_0) \le \frac{4\lambda K_0}{\theta} + \frac{CK_0}{\log K_0}.$$
*Changing the main term.* $S_{K_0}(n) \le \log(\log n/\log K_0) + o(1) \le \log(2/\theta)$, so
$$\bigl|kS_k(n) - K_0S_{K_0}(n)\bigr| \le (k - K_0)S_{K_0}(n) + K_0\sum_{K_0 < p \le 2K_0}\frac1p \le 2\lambda K_0\log\frac2\theta + \frac{CK_0}{\log K_0}.$$
*Applying Theorem 2* with $X_0$, $K_0$, $\varepsilon$ and $\delta'$: outside at most $\delta'X_0$ integers $n \in (X_0, 2X_0] \supseteq B$ we have $|\omega\binom n{K_0} - K_0S_{K_0}(n)| \le \delta'K_0S_{K_0}(n) \le \delta' K_0\log(2/\theta)$.

Since $kS_k(n) \ge K_0(\log(1/\theta) - o(1)) \ge K_0\log(1/\theta)/2$, the relative error for non-exceptional $n \in B$ is at most
$$\frac{2}{\log(1/\theta)}\Bigl(\delta'\log\frac2\theta + \frac{4\lambda}{\theta} + 2\lambda\log\frac2\theta\Bigr) + o(1).$$
Choose $\lambda$ and then $\delta' \le \lambda\eta/8$ so small that this is less than $\delta$ for $X$ large. The total number of exceptions in $(X, 2X]$ is at most $(2/\lambda)\cdot\delta'\cdot 2X \le \eta X/2 < \eta X$. Summing over dyadic ranges shows the exceptional set has upper density at most $2\eta$; as $\eta$ is arbitrary, its density is $0$. ∎

---

## 4. Shifted smooth numbers (Problem #1184) for almost all $n$

**Theorem 4.** Fix $\alpha > 1$ and $\delta > 0$, and let $k(n) = \lfloor n^{1/\alpha}\rfloor$. Then the set of $n$ with
$$\bigl|f(n, k(n)) - (1 - \rho(\alpha))k(n)\bigr| > \delta k(n)$$
has natural density $0$.

*Proof.* By definition $f(n,k) = k - \#\{1 \le i \le k : n + i \text{ is } k\text{-smooth}\}$. Fix $\eta \in (0,1)$ and small $\lambda, \delta' \in (0,1)$. As before, cover $(X, 2X]$ by at most $2/\lambda$ blocks $B = (X_0, (1+\lambda)X_0]$ with $X/2 \le X_0 \le 2X$, and let $K_0 = \lfloor X_0^{1/\alpha}\rfloor$, so $K_0 \le k := k(n) \le (1 + 2\lambda)K_0$ for $n \in B$ and $X$ large.

*Changing $k$ to $K_0$.* Let $N_k(n)$ be the number of $k$-smooth integers in $(n, n+k]$ and $N_0(n)$ the number of $K_0$-smooth integers in $(n, n + K_0]$. They differ by at most $(k - K_0)$ plus the number of $j \in (n, n+k]$ with $K_0 < P(j) \le k$, which is at most $\sum_{K_0 < p \le k}(k/p + 1) \le Ck/\log K_0 + \pi(k)$. So $|N_k(n) - N_0(n)| \le 2\lambda K_0 + CK_0/\log K_0$.

*Short versus long averages.* Apply (MR) to $g = \mathbf 1_{K_0\text{-smooth}}$ with $X_0$ in place of $X$, $h = K_0 - 1$ and $\delta'$ in place of $\delta$; this is allowed for $X$ large. With $x = n + 1 \in [X_0, 2X_0]$ (true for $n \in B$), the window $[x, x+h]$ is $(n, n + K_0]$. So for all $n \in B$ outside at most $\delta'X_0$ exceptions,
$$\Bigl|\frac{N_0(n)}{K_0} - \frac1{X_0}\sum_{X_0 \le j \le 2X_0} g(j)\Bigr| \le \delta' + \frac1{K_0 - 1}.$$
*The long average.* By (D), with $u_1 = \log X_0/\log K_0$ and $u_2 = \log(2X_0)/\log K_0$, both tending to $\alpha$,
$$\frac1{X_0}\sum_{X_0 \le j \le 2X_0} g(j) = \frac{\Psi(2X_0, K_0) - \Psi(X_0, K_0)}{X_0} + O\Bigl(\frac1{X_0}\Bigr) = 2\rho(u_2) - \rho(u_1) + o(1) = \rho(\alpha) + o(1),$$
by continuity of $\rho$.

*Conclusion.* For non-exceptional $n \in B$,
$$f(n,k) = k - N_k(n) = k - K_0\rho(\alpha) + O\bigl((\delta' + \lambda)K_0\bigr) + o(K_0) = (1 - \rho(\alpha))k + O\bigl((\delta' + \lambda)k\bigr) + o(k),$$
using $k - K_0 \le 2\lambda K_0$. Choosing $\lambda$ small, then $\delta' \le \lambda\eta/8$ small, the error is below $\delta k$ for $X$ large, and the number of exceptions in $(X, 2X]$ is at most $(2/\lambda)\delta' \cdot 2X < \eta X$. As in Corollary 3, the exceptional set has density $0$. ∎

**Remark.** For $1 < \alpha \le 2$ one has $1 - \rho(\alpha) = \log\alpha$. Theorem 4 needs neither $\alpha < 2$ nor any information about primes in short intervals for individual $n$; it is a direct application of (MR), recorded here because it answers the almost-all form of Problem #1184 for every $\alpha > 1$.

---

## 5. Remarks on the full problems

1. Theorem 2 controls one window length $K$ at a time. Problem #685 asks for all $n$ and, for each $n$, uniformly in $k \in (n^\varepsilon, n^{1-\varepsilon}]$. Neither the "all $n$" nor the "uniformly in $k$" part follows from the arguments above.
2. For $k \le \sqrt n$, Lemma 1 gives the exact decomposition
$$\omega_{>k}\binom nk = \sum_{k < p \le \sqrt n}\mathbf 1[n \bmod p < k] + \bigl(k - \#\{j \in W_{n,k} : j \text{ is } \sqrt n\text{-smooth}\}\bigr).$$
The second term is a count of smooth numbers in an interval of length $k \le \sqrt n$; its asymptotic for every $n$ is not known, which is the main obstacle to the full problem below $\sqrt n$.
3. Asymptotics for smooth numbers in all short intervals $[x, x + x^\theta]$ with $\theta > 17/30$ are proved in K. Younis, *Asymptotics for smooth numbers in short intervals*, arXiv:2409.05761. Through Lemma 1 (and the observation that for $k > \sqrt n$ every element of $W_{n,k}$ has at most one prime factor above $k$), results of this type bear on Problem #685 for $k \ge n^{17/30 + \delta}$ and on Problem #1184 for $\alpha < 30/17$; we do not pursue this here.
