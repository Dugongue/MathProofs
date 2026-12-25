# Two disjoint intervals with integral harmonic sum: where the far interval must lie

## Setting

For a finite set $I$ of positive integers write $H(I) = \sum_{n \in I} 1/n$, and let $M_b = \operatorname{lcm}(1, \ldots, b)$, so $\log M_b = \psi(b)$. Erdős and Graham asked whether there are only finitely many pairs of intervals $I_1, I_2$ with $H(I_1) + H(I_2) \in \mathbb N$ (Problem #288); an example is $1/3 + 1/4 + 1/5 + 1/6 + 1/20 = 1$.

We study the *disjoint case*: $I_1 = [x+1, b]$ and $I_2 = [c, d]$ with $0 \le x < b < c \le d$, and
$$H(I_1) + H(I_2) = m \in \mathbb Z.$$
Since the sum is positive, $m \ge 1$. Put $h = d - c + 1 = |I_2|$ and $\delta = H(I_2)$. Such a pair is called a *solution*.

Throughout, $p, q$ denote primes. We repeatedly use: *if a finite sum of rationals is an integer, then for every prime $p$ the minimum $p$-adic valuation of its terms is not attained by exactly one term, unless that minimum is $\ge 0$.* Indeed, if exactly one term has valuation $v < 0$ and all others have valuation $> v$, the sum has valuation $v < 0$.

## Cited results

- Bertrand's postulate: for $n \ge 1$ there is a prime in $(n, 2n]$.
- Ramanujan (S. Ramanujan, A proof of Bertrand's postulate, J. Indian Math. Soc. 11 (1919), 181–182): $\pi(x) - \pi(x/2) \ge 2$ for $x \ge 11$.
- Sylvester–Schur (J. J. Sylvester, On arithmetical series, Messenger of Math. 21 (1892)): a product of $h$ consecutive integers, all greater than $h$, has a prime factor greater than $h$.
- Nagura (J. Nagura, On the interval containing at least one prime number, Proc. Japan Acad. 28 (1952), 177–181): for $x \ge 25$ there is a prime in $(x, \tfrac65 x)$.
- Rosser–Schoenfeld (J. B. Rosser and L. Schoenfeld, Approximate formulas for some functions of prime numbers, Illinois J. Math. 6 (1962), 64–94, Theorem 12): $\psi(x) < 1.03883\,x$ for $x > 0$.
- The prime number theorem, in the forms $\pi(b) - \pi(b/2) = (\tfrac12 + o(1))\,b/\log b$ and $\psi(b) = (1 + o(1))b$.

---

## 1. Basic constraints

The lemmas in this section are standard $p$-adic observations; versions of them appear in the public discussion of the problem and in preprints of A. Yuan and Q. Gao (Zenodo records 25368936 and 25552148). We include complete proofs.

**Lemma 1.** In a solution, $I_2$ contains no prime, and $d \le 2c - 3$.

*Proof.* We have $d \ge c > b \ge 1$, so $d \ge 2$. By Bertrand's postulate there is a prime $p$ with $\lfloor d/2\rfloor < p \le 2\lfloor d/2\rfloor \le d$; then $2p \ge 2\lfloor d/2 \rfloor + 2 > d$. Suppose $c \le \lfloor d/2\rfloor + 1$. Then $p \in I_2$, $p$ is the only multiple of $p$ in $[1, d]$, and $p \ge c > b$, so no element of $I_1$ is divisible by $p$. The term $1/p$ is then the unique term of $p$-adic valuation $-1$, all others having valuation $0$: a contradiction. So $\lfloor d/2 \rfloor \le c - 2$, i.e. $d \le 2c - 3$. Now if $p \in I_2$ is prime, then $2p \ge 2c > d$ and $p > b$, and the same argument applies. ∎

**Lemma 2.** In a solution, $h \le b - 1$, every prime power dividing an element of $I_2$ is at most $b$ (so $\operatorname{lcm}(I_2) \mid M_b$), and $h\binom dh \mid \operatorname{lcm}(I_2)$. Hence
$$h\binom dh \le M_b = e^{\psi(b)}.$$

*Proof.* By Lemma 1, $h = d - c + 1 \le c - 2$. Suppose $h \ge b$. The integers $c, \ldots, d$ are $h$ consecutive integers greater than $h$, so by Sylvester–Schur one of them has a prime factor $p > h \ge b$. As $p > h$, exactly one element of $I_2$ is divisible by $p$, and since $p > b$, no element of $I_1$ is. If that element has $p$-adic valuation $e \ge 1$, its reciprocal is the unique term of valuation $-e$: a contradiction. So $h \le b - 1$.

Let $p^e$ be the largest power of $p$ dividing an element of $I_2$ and suppose $p^e > b$. Then $p^e > h$, so exactly one element of $I_2$ is divisible by $p^e$; its reciprocal has valuation $-e$, and the other elements of $I_2$ have valuation $> -e$. Every element of $I_1$ is at most $b < p^e$, so its reciprocal has valuation $> -e$. Again a unique term of minimal negative valuation: a contradiction. So all such prime powers are at most $b$.

For the last claim, the Beta integral gives
$$\sum_{i=0}^{h-1}(-1)^i\binom{h-1}{i}\frac1{c+i} = \int_0^1 t^{c-1}(1-t)^{h-1}\,dt = \frac{(h-1)!}{c(c+1)\cdots(c+h-1)}.$$
Multiplying by $L = \operatorname{lcm}(I_2)$, the left side becomes an integer, so $c(c+1)\cdots d/(h-1)!$ divides $L$. Since $\binom dh = c(c+1)\cdots d/h!$, this quotient equals $h\binom dh$. ∎

**Lemma 3.** In a solution with $b \ge 30$: $\delta < 1/5$, $x < 0.45\,b$, and $h \le \lfloor (b-1)/2\rfloor$.

*Proof.* We have $c - 1 \ge b \ge 30$. By Nagura's theorem there is a prime $p$ with $c - 1 < p < \tfrac65(c-1)$. As $p \ge c$ and $I_2$ contains no prime (Lemma 1), $p > d$, so $h = d - c + 1 \le p - c < \tfrac15(c-1)$. Hence $\delta \le h/c < 1/5$, and $H(I_1) = m - \delta > 4/5$. If $x \ge 1$ then $H(I_1) < \int_x^b dt/t = \log(b/x)$, so $x < b e^{-4/5} < 0.45\,b$; this is trivial if $x = 0$.

Suppose $h \ge b/2$; then $h \ge 15$ and $c > 5h + 1$. Since $h! \le ((h+1)/2)^h$ by the arithmetic–geometric mean inequality,
$$\binom dh = \frac{c(c+1)\cdots d}{h!} \ge \Bigl(\frac{2c}{h+1}\Bigr)^h > \Bigl(\frac{10h+2}{h+1}\Bigr)^h \ge 9^h \ge 9^{b/2} = e^{(\log 9/2)\,b} > e^{1.0986\,b},$$
which exceeds $M_b = e^{\psi(b)} < e^{1.03883\,b}$, contradicting Lemma 2. So $h < b/2$. ∎

**Lemma 4.** In a solution with $b \ge 30$, every prime $p \in (b/2, b]$ divides exactly one element $y_p$ of $I_2$, and
$$y_p = k_p p^2 - p \quad\text{for an integer } k_p \ge 1 .$$
Moreover, if $b/2 < p < q \le b$ are primes, then $k_q < k_p$.

*Proof.* By Lemma 3, $x < b/2 < p \le b$, so $p \in I_1$, and it is the only multiple of $p$ in $I_1$ since $2p > b$. Hence $pH(I_1) \equiv 1 \pmod p$ in the ring of $p$-integral rationals, and since $m$ is an integer, $pH(I_2) = pm - pH(I_1) \equiv -1 \pmod p$. In particular $v_p(H(I_2)) = -1$. Since $h < b/2 < p$, $I_2$ contains at most one multiple of $p$, and it must contain one, say $y_p = pu$. If $p \mid u$, then $1/y_p$ would be the unique term of $H(I_2)$ with negative valuation, of valuation $\le -2$, contradicting $v_p(H(I_2)) = -1$. So $p \nmid u$ and $pH(I_2) \equiv u^{-1} \pmod p$, whence $u \equiv -1 \pmod p$. Write $u = k_pp - 1$ with $k_p \ge 1$.

Let $p < q$ be primes in $(b/2, b]$ and suppose $k_q \ge k_p$. Then
$$y_q - y_p = k_q q^2 - q - k_p p^2 + p \ge k_p(q^2 - p^2) - (q - p) \ge (q - p)(q + p - 1) \ge q + p - 1 > b > h,$$
which is impossible since $y_p, y_q \in I_2$ differ by at most $h - 1$. ∎

---

## 2. A lower bound for the far interval in terms of prime spacing

**Theorem 5.** In a solution with $b \ge 30$, let $b/2 < p < q \le b$ be primes. Then
$$d > \Bigl(\pi(q) - \pi(p) - \frac1p\Bigr)\frac{p^2q^2}{q^2 - p^2}.$$

*Proof.* Let $r = \pi(q) - \pi(p)$. The primes $p = p_0 < p_1 < \cdots < p_r = q$ all lie in $(b/2, b]$, and by Lemma 4 the integers $k_{p_i}$ strictly decrease, so $k_p - k_q \ge r$. Since $c \le y_p, y_q \le d$,
$$k_p = \frac{y_p + p}{p^2} \le \frac{d + p}{p^2}, \qquad k_q = \frac{y_q + q}{q^2} \ge \frac{c + q}{q^2} = \frac{d - h + 1 + q}{q^2}.$$
Hence
$$r \le d\Bigl(\frac1{p^2} - \frac1{q^2}\Bigr) + \frac1p - \frac{q - (h-1)}{q^2} < d\Bigl(\frac1{p^2} - \frac1{q^2}\Bigr) + \frac1p,$$
because $h - 1 < b/2 < q$ by Lemma 3. Rearranging gives the claim. ∎

**Corollary 6.** In a solution with $b \ge 30$:
1. (Consecutive primes.) If $p < q$ are consecutive primes in $(b/2, b]$ with gap $g = q - p$, then
$$d > \Bigl(1 - \frac1p\Bigr)\frac{p^2q^2}{g(p+q)} > \Bigl(1 - \frac1p\Bigr)\frac{p^3}{2g} > \frac{b^3}{17\,g}.$$
2. (Extreme primes.) Let $p_0$ be the least prime $> b/2$. Then
$$d > \frac{b^2}{3}\Bigl(\pi(b) - \pi(b/2) - 1 - \frac{1}{p_0}\Bigr) = \Bigl(\frac16 + o(1)\Bigr)\frac{b^3}{\log b} \qquad (b \to \infty).$$

*Proof.* (1) Here $\pi(q) - \pi(p) = 1$ and $q^2 - p^2 = g(p+q)$. Since $p + q < 2q$, $p^2q^2/(p+q) > p^2q/2 > p^3/2$. Finally $p > b/2$ and $1 - 1/p \ge 1 - 1/17$ (as $p > 15$), so $(1 - 1/p)p^3/(2g) > (16/17)(b^3/8)/(2g) = b^3/(17g)$.

(2) By Ramanujan's theorem there are at least two primes in $(b/2, b]$, so $p_0 < P$ where $P$ is the largest prime $\le b$, and $\pi(P) - \pi(p_0) = \pi(b) - \pi(b/2) - 1 \ge 1$. Apply Theorem 5 with $(p, q) = (p_0, P)$: since $1/p_0^2 < 4/b^2$ and $1/P^2 \ge 1/b^2$, we have $1/p_0^2 - 1/P^2 < 3/b^2$, i.e. $p_0^2P^2/(P^2 - p_0^2) > b^2/3$. The asymptotic form follows from the prime number theorem. ∎

**Corollary 7.** In a solution, as $b \to \infty$,
$$h \le \Bigl(\frac12 + o(1)\Bigr)\frac{b}{\log b} \qquad\text{and}\qquad 0 < m - H([x+1, b]) = \delta < \frac{3 + o(1)}{b^2}.$$

*Proof.* Since $\binom dh = \prod_{i=0}^{h-1}\frac{d - i}{h - i} \ge (d/h)^h$, Lemma 2 gives $h\log(d/h) \le \psi(b) = (1 + o(1))b$. By Lemma 3, $h < b/2$, and by Corollary 6(2), $d/h \ge (\tfrac13 + o(1))\,b^2/\log b$, so $\log(d/h) \ge (2 + o(1))\log b$. This gives the bound on $h$. Next, $\delta = H(I_2) \le h/c$ and $c = d - h + 1 > d - b/2$, so by Corollary 6(2)
$$\delta < \frac{(\frac12 + o(1))\,b/\log b}{(\frac16 + o(1))\,b^3/\log b} = \frac{3 + o(1)}{b^2}.$$
Positivity is clear. ∎

So in any disjoint solution with $b$ large, the far interval has length $O(b/\log b)$, lies beyond $(\tfrac16 + o(1))b^3/\log b$, and, whenever $(b/2, b]$ contains two primes at distance $g$, beyond $b^3/(17g)$; and the harmonic sum of the near interval falls short of an integer by less than $(3 + o(1))/b^2$.
