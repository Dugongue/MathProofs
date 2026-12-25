# Shifted prime-factor maxima: a lower bound outside a thin set, and the bounded-shift barrier

## Setting

For an integer $m \ge 1$ let $\omega(m)$ be the number of distinct prime divisors of $m$. For real $k > 1$ put
$$\lambda(k) = \frac{\log\log k}{\log k},$$
and for $n \ge 1$ define
$$F(n) = \sup_{k \ge 3} \omega(n+k)\,\lambda(k).$$
(Shifts $k \le 2$ give a value $\le 0$, and the supremum is finite because $\omega(m) \ll \log m/\log\log m$.) Erdős Problem #1203 asks whether $F(n) \to \infty$. For $K \ge 3$ we also use the truncated maximum
$$F_K(n) = \max_{3 \le k \le K} \omega(n+k)\,\lambda(k).$$

An integer is *$y$-smooth* if all its prime factors are at most $y$; the integer $1$ is $y$-smooth for every $y$.

**Facts about $\lambda$.** Write $\lambda(k) = g(\log k)$ with $g(y) = (\log y)/y$. Since $g'(y) = (1-\log y)/y^2$, the function $g$ increases on $(1,e]$ and decreases on $[e,\infty)$. So $\lambda$ increases on $[3, e^e]$ and decreases on $[e^e, \infty)$, with $e^e = 15.15\ldots$. In particular, on any interval $[a,b] \subset [3,\infty)$ the minimum of $\lambda$ is $\min(\lambda(a), \lambda(b))$, and $\max_{k \ge 3} \lambda(k) \le g(e) = 1/e$.

---

## Theorem 1 (lower bound off a thin exceptional set)

For $n \ge 1$ let $i(n)$ be the unique integer in $\{5, 6, \ldots, 2314\}$ with $i(n) \equiv -n \pmod{2310}$, and put $s(n) = (n + i(n))/2310$. Let
$$\mathcal E = \{ n \ge 1 : s(n) \text{ is } 11\text{-smooth} \}.$$

**Theorem 1.**
1. If $n \notin \mathcal E$, then $F(n) \ge 6\lambda(i(n)) \ge 6\lambda(2314) = 1.58565\ldots$.
2. For $x \ge 1$,
$$\#(\mathcal E \cap [1,x]) \le 2310 \prod_{p \in \{2,3,5,7,11\}} \Bigl(1 + \frac{\log((x+2314)/2310)}{\log p}\Bigr) = O\bigl((\log x)^5\bigr).$$

*Proof.* (1) The set $\{5, \ldots, 2314\}$ consists of $2310$ consecutive integers, so it is a complete residue system modulo $2310 = 2\cdot 3\cdot 5\cdot 7\cdot 11$, and $i(n)$ is well defined. The integer $n + i(n) = 2310\, s(n)$ is divisible by $2, 3, 5, 7, 11$. If $n \notin \mathcal E$, then $s(n)$ has a prime factor $q \ge 13$, which also divides $n + i(n)$. Hence $\omega(n + i(n)) \ge 6$. Since $i(n) \ge 5 \ge 3$, the definition of $F$ gives
$$F(n) \ge \omega(n+i(n))\,\lambda(i(n)) \ge 6\lambda(i(n)).$$
By the facts about $\lambda$, $\lambda(i) \ge \min(\lambda(5), \lambda(2314))$ for $5 \le i \le 2314$. Now $\log 5 < 1.61$ and $\log\log 5 > \log 1.6 > 0.47$, so $\lambda(5) > 0.29$. On the other hand $\log 2314 > 7.74$ (because $e^{7.74} < 2300$), and $g$ is decreasing on $[e,\infty)$, so $\lambda(2314) = g(\log 2314) < g(7.74) = (\log 7.74)/7.74 < 0.265$. Hence the minimum is $\lambda(2314)$, and $F(n) \ge 6\lambda(2314)$. Evaluating, $\lambda(2314) = 0.264275\ldots$ and $6\lambda(2314) = 1.58565\ldots$.

(2) The map $n \mapsto (i(n), s(n))$ is injective, since $n = 2310\, s(n) - i(n)$. If $n \le x$ then $s(n) \le (x + 2314)/2310 =: Y$. Hence $\#(\mathcal E \cap [1,x])$ is at most $2310$ times the number of $11$-smooth integers $s \le Y$. Such an $s$ equals $2^{a}3^{b}5^{c}7^{d}11^{e}$ with $p^{(\text{exponent})} \le Y$, so each exponent at $p$ takes at most $1 + \log Y/\log p$ values. This gives the stated product, which is $O((\log x)^5)$. ∎

**Corollary 1.** $\liminf_{n \to \infty,\ n \notin \mathcal E} F(n) \ge 6\lambda(2314) = 1.58565\ldots$, where $\mathcal E$ has only $O((\log x)^5)$ elements up to $x$. More precisely, for $n \notin \mathcal E$ the bound is $6\lambda(i(n))$, which depends only on $n \bmod 2310$, and the value $6\lambda(2314)$ is reached only for $n \equiv -4 \pmod{2310}$.

**Remark (comparison).** The preprint *Small Values and Large Deviations of Shifted Prime-Factor Maxima* (Hexagon 2612.05318) proves, by combining the Chinese remainder theorem with the finiteness of solutions of $S$-unit equations, that $F(n) \ge 7\lambda(30033) = 1.58406\ldots$ for all sufficiently large $n$. Theorem 1 is elementary and gives the larger constant $6\lambda(2314)$, at the cost of the thin exceptional set $\mathcal E$. The two statements together say that
$$F(n) \ge 6\lambda(2314) \ \ (n \notin \mathcal E), \qquad F(n) \ge 7\lambda(30033) \ \ (n \in \mathcal E,\ n \text{ large}).$$
The same argument with the window $\{5, \ldots, 214\}$ modulo $210$, or $\{5, \ldots, 30034\}$ modulo $30030$, gives only the constants $5\lambda(5) = 1.478\ldots$ and $7\lambda(30034) = 1.5840\ldots$ respectively; the modulus $2310$ is the best of these three.

---

## Theorem 2 (bounded shifts cannot force $F(n) \to \infty$)

**Theorem 2.** For every fixed $K \ge 3$ there is a constant $C_K$ and infinitely many $n$ such that $\omega(n+k) \le C_K$ for all $3 \le k \le K$. In particular $\liminf_{n\to\infty} F_K(n) < \infty$ for every fixed $K$.

So no argument that only looks at a bounded window of shifts can prove $F(n) \to \infty$: any proof must use shifts $k$ that grow with $n$. The statement itself is a classical type of consequence of Brun's sieve; we give the deduction in full.

**The construction.** Fix $K \ge 3$ and put $\kappa = K - 2$. For each prime $p \le K$ let $a_p$ be the least integer with $p^{a_p} > K$, and let $M = \prod_{p \le K} p^{a_p}$. For an integer $t \ge 1$ set $n = Mt - 2$.

Let $3 \le k \le K$ and $j = k - 2 \in [1, \kappa]$. Every prime factor of $j$ is at most $K$, and $v_p(j) < a_p$ for each $p \le K$ because $j < K < p^{a_p}$. Hence $j \mid M$ and
$$n + k = Mt + j = j\, L_j(t), \qquad L_j(t) := \frac{M}{j}\,t + 1 .$$
If $p \mid j$ then $p \le K$ and $v_p(M/j) = a_p - v_p(j) \ge 1$, so $L_j(t) \equiv 1 \pmod p$. Thus $\gcd(j, L_j(t)) = 1$ and
$$\omega(n + k) = \omega(k-2) + \omega(L_j(t)). \tag{1}$$

**The local densities.** Let $\rho(p)$ be the number of residues $t \bmod p$ with $p \mid \prod_{j=1}^{\kappa} L_j(t)$.
- If $p \le K$, then $v_p(M/j) = a_p - v_p(j) \ge 1$ for every $j$, so $L_j(t) \equiv 1 \pmod p$ for every $j$ and $t$, and $\rho(p) = 0$.
- If $p > K$, then $p \nmid M/j$, so $L_j(t) \equiv 0 \pmod p$ for exactly one residue $t$, and $\rho(p) \le \kappa < p$.

**Sieve input.** We use the fundamental lemma of sieve theory in the following standard form (see H. Iwaniec and E. Kowalski, *Analytic Number Theory*, AMS Colloquium Publications 53 (2004), Chapter 6, the Fundamental Lemma 6.3; or H. Halberstam and H.-E. Richert, *Sieve Methods*, Academic Press 1974, Chapter 2). Let $\mathcal A = \bigl(\prod_j L_j(t)\bigr)_{T < t \le 2T}$, and for squarefree $d$ let $\mathcal A_d$ be the subsequence of terms divisible by $d$. By the Chinese remainder theorem $|\mathcal A_d| = T\rho(d)/d + r_d$ with $\rho$ extended multiplicatively and $|r_d| \le \rho(d) \le \kappa^{\omega(d)}$. The sieve has dimension $\kappa$: $\rho(p) \le \kappa$, $\rho(p) < p$, and by Mertens' theorem $\prod_{w \le p < z}(1 - \rho(p)/p)^{-1} \le C(\log z/\log w)^{\kappa}$ for $2 \le w < z$, with $C$ depending only on $K$. The fundamental lemma then gives, for $z \ge 2$, a level $D = z^{s}$ with $s \ge 9\kappa + 1$,
$$S(\mathcal A, z) = T\,V(z)\,\bigl(1 + O_K(e^{-s})\bigr) + O\Bigl(\sum_{d < D,\ d \mid P(z)} |r_d|\Bigr), \qquad V(z) = \prod_{p < z}\Bigl(1 - \frac{\rho(p)}{p}\Bigr),$$
where $S(\mathcal A, z)$ counts the $t \in (T,2T]$ for which $\prod_j L_j(t)$ has no prime factor $< z$, and $P(z) = \prod_{p<z} p$.

Choose $s$ so large (depending on $K$) that the factor $1 + O_K(e^{-s})$ is at least $1/2$, put $u = 2s$, $z = T^{1/u}$ and $D = z^s = T^{1/2}$. Then $V(z) \gg_K (\log T)^{-\kappa}$, while $\sum_{d < D} \kappa^{\omega(d)} \ll_K D(\log D)^{\kappa - 1} = o(T(\log T)^{-\kappa})$. Hence $S(\mathcal A, z) \gg_K T(\log T)^{-\kappa} > 0$ for all large $T$.

**Conclusion.** For such $t \in (T, 2T]$, no $L_j(t)$ has a prime factor below $T^{1/u}$. For large $T$ we have $L_j(t) \le 2MT + 1 < T^2$, so $L_j(t)$ has fewer than $2u$ prime factors counted with multiplicity. By (1), for every $3 \le k \le K$,
$$\omega(n+k) \le \omega(k-2) + 2u \le \frac{\log K}{\log 2} + 2u =: C_K .$$
As $T \to \infty$ we obtain infinitely many such $n = Mt - 2$. Finally $F_K(n) \le C_K \max_{k\ge 3}\lambda(k) \le C_K/e$ for these $n$. ∎

**Remark.** The identity (1) shows more: along $n = Mt - 2$ the values $\omega(n+k)$, $3 \le k \le K$, are $\omega(k-2)$ plus the number of prime factors of $\kappa$ linear forms in $t$. If all these forms were simultaneously prime infinitely often (as the prime $k$-tuples conjecture predicts), one would get $F_K(n) = \max_{3 \le k \le K} (\omega(k-2) + 1)\lambda(k)$ infinitely often. We do not use or claim this.
