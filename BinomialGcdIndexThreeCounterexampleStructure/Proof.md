# Structure of counterexamples to the Erdős–Szekeres binomial gcd question for $i = 3$

## 1. Setting

Erdős and Szekeres [ErSz78] asked (Erdős Problem #699; Guy [Guy04, B31]) whether for all $1 \le i < j \le n/2$ there is a prime $p \ge i$ dividing both $\binom{n}{i}$ and $\binom{n}{j}$. We study the case $i = 3$.

**Definition.** A *counterexample for $i=3$* is a pair of integers $(n,j)$ with $4 \le j \le n/2$ such that no prime $p \ge 3$ divides both $\binom n3$ and $\binom nj$.

Throughout, $v_p$ is the $p$-adic valuation, $p^e \,\|\, m$ means $v_p(m) = e \ge 1$, and $u \bmod q$ is the least non-negative residue of $u$ modulo $q$.

We shall use a weaker hypothesis than being a counterexample.

**Definition.** Let $n \ge 8$. Let $\mathcal P(n)$ be the set of triples $(p,e,r)$ with $p$ an odd prime, $r \in \{0,1,2\}$, $p^e \,\|\, (n-r)$, and $p \ge 5$ or $e \ge 2$. A pair $(n,j)$ with $4 \le j \le n/2$ is *admissible* if
$$ j \bmod p^e \;\le\; r \qquad \text{for every } (p,e,r) \in \mathcal P(n). $$
For $r \in \{0,1,2\}$ put
$$ Q_r \;=\; \prod_{(p,e,r)\in\mathcal P(n)} p^e . $$
Thus $Q_r$ is the odd part of $n-r$, divided by $3$ when $3 \,\|\, (n-r)$.

**Theorem 1.** Let $(n,j)$ be admissible (in particular, by Lemma 3 below, let $(n,j)$ be a counterexample for $i=3$). Write $n = 2^a h$ with $h$ odd, $g = \gcd(n,j)$, $x = j/g$, $y = (n-j)/g$ and $N = x + y = n/g$. Then:

1. $4 \mid n$ and $2j < n$. In particular $n = 2j$ is impossible, and so are $n$ odd and $n \equiv 2 \pmod 4$.
2. $Q_0 \mid g$, and $N^3 \ge \sqrt 3\,(n-1)(n-2)$. Consequently $g < n^{1/3}$ and $h \le 3g < 3n^{1/3}$; equivalently $2^a > n^{2/3}/3$.
3. $N = 2^c$ or $N = 3\cdot 2^c$ for some $c \ge 1$.
4. $Q_0 \mid j$, $Q_1 \mid j(j-1)$, $Q_2 \mid j(j-1)(j-2)$, $Q_1 \mid xy$ and $Q_1Q_2 \mid xy(y-x)$. Every prime power $p^e \,\|\, Q_1Q_2$ satisfies $p^e \le j$, and
$$ j(j-1)(j-2) \;\ge\; \frac{(n-1)(n-2)}{6}. $$

**Corollary 2.** In the situation of Theorem 1 we have $N > 4$. Let $\delta_1 = 1$ if $3 \,\|\, (n-1)$ and $\delta_1 = 0$ otherwise, and let $k$ be the least non-negative residue of $3^{\delta_1}x^2$ modulo $N$. Then $1 \le k < N$, $\gcd(x,N) = 1$, and
$$ n - 1 \;=\; \frac{3^{\delta_1}\,x\,(N-x)}{k}. $$
So $n$ is determined by $N \in \{2^c, 3\cdot 2^c\}$, the residue class $x$ (coprime to $N$, $1 \le x < N/2$) and $\delta_1$.

## 2. Lemmas

**Lemma 1.** Let $p$ be a prime, $0 \le k \le n$, and suppose $p \nmid \binom nk$. Then for every $e \ge 1$,
$$ (k \bmod p^e) + ((n-k) \bmod p^e) \;=\; n \bmod p^e. $$
In particular $k \bmod p^e \le n \bmod p^e$.

*Proof.* By Kummer's theorem [Kum52], $v_p\binom nk$ is the number of carries when $k$ and $n-k$ are added in base $p$. If there is no carry, then the base-$p$ digits of $k$ and $n-k$ add digit by digit to those of $n$. Summing digit times $p^t$ over the positions $t < e$ gives the identity. Both summands on the left are non-negative. ∎

**Lemma 2.** Let $p$ be a prime. If $p \ge 5$ then $p \mid \binom n3$ if and only if $p \mid n(n-1)(n-2)$. Moreover $v_3\binom n3 = v_3(n(n-1)(n-2)) - 1$. An odd prime divides at most one of $n, n-1, n-2$.

*Proof.* $\binom n3 = n(n-1)(n-2)/6$, with $v_p(6) = 0$ for $p \ge 5$ and $v_3(6) = 1$. Two of $n,n-1,n-2$ differ by $1$ or $2$, which are prime to an odd prime. ∎

**Lemma 3.** Every counterexample $(n,j)$ for $i=3$ is admissible.

*Proof.* We have $n \ge 2j \ge 8$. Let $(p,e,r) \in \mathcal P(n)$. If $p \ge 5$, then $p \mid n-r$ and Lemma 2 give $p \mid \binom n3$. If $p = 3$, then $e \ge 2$, so $9 \mid n - r$ and $v_3\binom n3 \ge 1$ by Lemma 2. In both cases $p \ge 3$ divides $\binom n3$, so $p \nmid \binom nj$. Since $p^e \ge 5 > r$ and $p^e \mid n - r$, we have $n \bmod p^e = r$, and Lemma 1 gives $j \bmod p^e \le r$. ∎

## 3. Proof of Theorem 1

Let $(n,j)$ be admissible and put $X = j$, $Y = n - j$. Then $g = \gcd(X,Y)$, $X = gx$, $Y = gy$, $\gcd(x,y) = 1$ and $1 \le x \le y$, since $j \le n/2$.

**Step 1 ($Q_0 \mid g$ and $Q_0 \mid j$).** For $(p,e,0) \in \mathcal P(n)$ we have $j \bmod p^e \le 0$, so $p^e \mid j$; also $p^e \mid n$, so $p^e \mid g$. These prime powers belong to distinct primes, so $Q_0 \mid g$ and $Q_0 \mid j$.

**Step 2 (the factor $n-1$).** Let $(p,e,1) \in \mathcal P(n)$. Since $p \mid n - 1$ and $g \mid n$, $p \nmid g$. By admissibility $X \bmod p^e \in \{0,1\}$. If it is $0$, then $p^e \mid X = gx$, so $p^e \mid x$. If it is $1$, then $Y = n - X \equiv 1 - 1 = 0 \pmod{p^e}$, so $p^e \mid y$. Hence $p^e \mid xy$, and $p^e \mid X(X-1)$. Taking the product over the distinct primes, $Q_1 \mid xy$ and $Q_1 \mid j(j-1)$.

**Step 3 (the factor $n-2$).** Let $(p,e,2) \in \mathcal P(n)$. If $p \mid g$ then $p \mid n$ and $p \mid n-2$, so $p \mid 2$, which is false; hence $p \nmid g$. Now $X \bmod p^e \in \{0,1,2\}$:

* if it is $0$, then $p^e \mid x$;
* if it is $2$, then $Y \equiv 2 - 2 = 0$, so $p^e \mid y$;
* if it is $1$, then $X \equiv Y \equiv 1$, so $p^e \mid Y - X = g(y-x)$ and $p^e \mid y - x$.

So $p^e \mid xy(y-x)$ and $p^e \mid X(X-1)(X-2)$, whence $Q_2 \mid xy(y-x)$ and $Q_2 \mid j(j-1)(j-2)$. Since $\gcd(n-1,n-2) = 1$, $Q_1$ and $Q_2$ are coprime. As $Q_1 \mid xy \mid xy(y-x)$ and $Q_2 \mid xy(y-x)$, we get $Q_1Q_2 \mid xy(y-x)$. Likewise $Q_1 Q_2 \mid j(j-1)(j-2)$.

If $p^e \,\|\, Q_1Q_2$, then $j \equiv s \pmod {p^e}$ for some $s \in \{0,1,2\}$, and $j \ge 4 > s$, so $j \ge s + p^e \ge p^e$.

**Step 4 ($n \ne 2j$).** Suppose $x = y$. Since $\gcd(x,y) = 1$, $x = y = 1$ and $n = 2j$. Then $n - 1 \ge 7$ is odd, so $n - 1 = 3^{\delta}Q_1$ with $\delta \in \{0,1\}$. By Step 2, $Q_1 \mid xy = 1$, so $n - 1 \le 3$, a contradiction. Hence $y > x$ and $2j < n$.

**Step 5 ($n$ is even).** Suppose $n$ is odd. Then $Q_0 \in \{n, n/3\}$. By Step 1, $Q_0 \mid g$, and $g \le X < n/2$ by Step 4. So $Q_0 \ne n$; thus $3 \,\|\, n$, $Q_0 = n/3$, and $g$ is a multiple of $n/3$ below $n/2$, i.e. $g = n/3$. Then $N = 3$ and $(x,y) = (1,2)$, so $xy(y-x) = 2$. The number $n-2$ is odd and prime to $3$, so $Q_2 = n-2$. Step 3 gives $n - 2 \mid 2$, so $n \le 4$, a contradiction.

**Step 6 ($n \not\equiv 2 \pmod 4$).** Suppose $n = 2m$ with $m$ odd. By Step 4, $g \le X < m$. If $Q_0 = m$, then $m \mid g$, which is impossible. Hence $3 \,\|\, m$ and $Q_0 = m/3$. The divisors of $2m$ that are multiples of $m/3$ and smaller than $m$ are $m/3$ and $2m/3$, so $N \in \{6, 3\}$ and $(x,y) \in \{(1,5),(1,2)\}$, giving $xy \in \{5, 2\}$. Since $3 \mid n$, $n - 1 \equiv 2 \pmod 3$, and $n-1$ is odd, so $Q_1 = n - 1$. Step 2 gives $n - 1 \mid 5$ or $n - 1 \mid 2$, so $n \le 6$, a contradiction.

Thus $4 \mid n$, proving item 1. Since $j \ge 4$ and $n > 2j$, we have $n \ge 12$.

**Step 7 (size).** As $4 \mid n$, $n - 1$ is odd and $n - 2 \equiv 2 \pmod 4$. So $Q_1 = (n-1)/3^{\delta_1}$ and $Q_2 = (n-2)/(2\cdot 3^{\delta_2})$ with $\delta_1,\delta_2 \in \{0,1\}$, and $\delta_1 + \delta_2 \le 1$ because $3$ divides at most one of $n-1,n-2$. Therefore
$$ Q_1 Q_2 \;\ge\; \frac{(n-1)(n-2)}{6}. $$
Put $d = y - x \in (0, N)$. Then $xy = (N^2 - d^2)/4$ and
$$ xy(y-x) = \frac{d(N^2-d^2)}{4} \le \frac{N^3}{6\sqrt3}, $$
because the function $d \mapsto d(N^2 - d^2)$ on $[0,N]$ is maximal at $d = N/\sqrt3$, with value $2N^3/(3\sqrt 3)$. Since $0 < Q_1Q_2 \le xy(y-x)$ by Step 3,
$$ \frac{(n-1)(n-2)}{6} \le \frac{N^3}{6\sqrt 3}, \qquad\text{i.e.}\qquad N^3 \ge \sqrt3\,(n-1)(n-2). $$
With $N = n/g$ this reads $g^3 \le n \cdot \dfrac{n^2}{\sqrt3 (n-1)(n-2)}$. The factor $n^2/((n-1)(n-2))$ decreases for $n \ge 3$ and equals $144/110$ at $n = 12$, so $g^3 \le \frac{144}{110\sqrt3}\, n < 0.76\,n < n$. Hence $g < n^{1/3}$. Finally $Q_0 \le g$ by Step 1 and $h \le 3Q_0$, so $h \le 3g < 3n^{1/3}$ and $2^a = n/h > n^{2/3}/3$. This proves item 2.

**Step 8 (shape of $N$).** Write $g = 2^b g'$ with $g'$ odd. Since $Q_0$ is odd and divides $g$, $Q_0 \mid g'$; since $g \mid n$, $g' \mid h$. As $h / Q_0 \in \{1,3\}$ and $Q_0 \mid g' \mid h$, also $h/g' \in \{1,3\}$. Hence $N = n/g = 2^{a-b}\,(h/g') \in \{2^c, 3\cdot 2^c\}$ with $c = a - b \ge 0$. If $c = 0$, then $N \in \{1,3\}$; but $N = x + y \ge 3$ with $x < y$ coprime, so $N = 3$ and $(x,y) = (1,2)$. Then $Q_1 \mid 2$ by Step 2, so $Q_1 = 1$ and $n - 1 \le 3$, a contradiction. So $c \ge 1$, proving item 3.

**Item 4** collects Steps 1–3. Since $j \ge 4$, $j(j-1)(j-2) > 0$ is a positive multiple of $Q_1Q_2 \ge (n-1)(n-2)/6$. ∎

## 4. Proof of Corollary 2

By item 3, $N$ is even, so $N \ne 3$. If $N = 2$ then $x = y = 1$, contradicting Step 4. If $N = 4$ then $(x,y) = (1,3)$ and $Q_1 \mid 3$, so $n - 1 = 3^{\delta_1}Q_1 \le 9$, contradicting $n \ge 12$. Hence $N > 4$ (in fact $N \ge 6$).

By Step 2, $xy = kQ_1$ for some integer $k \ge 1$, that is, $3^{\delta_1}xy = k(n-1)$. Since $N \mid n$ and $y = N - x$, reducing modulo $N$ gives $-3^{\delta_1}x^2 \equiv -k$, i.e. $k \equiv 3^{\delta_1}x^2 \pmod N$. Moreover $n \ge N$, so
$$ k = \frac{3^{\delta_1}xy}{n-1} \le \frac{3\,N^2/4}{N-1} < N \qquad (N > 4). $$
Thus $1 \le k < N$, and $k$ is the least non-negative residue of $3^{\delta_1}x^2$ modulo $N$. We have $\gcd(x,N) = \gcd(x,y) = 1$; and if $\delta_1 = 1$ then $3 \mid n - 1$, so $3 \nmid n$ and $3 \nmid N$. Hence this residue is nonzero, consistent with $k \ge 1$. Finally $n - 1 = 3^{\delta_1}x(N-x)/k$. ∎

## 5. Remarks

1. Only the conditions "$j \bmod p^e \le n \bmod p^e$" for the prime powers $p^e \,\|\, n(n-1)(n-2)$ (with the convention for $p = 3$) are used, that is, only the lowest $e$ base-$p$ digits. The full strength of Kummer's theorem is not needed.
2. The bound $j(j-1)(j-2) \ge (n-1)(n-2)/6$ says that a counterexample needs $n \le (1+o(1))\sqrt6\, j^{3/2}$. A bound of this shape is already recorded for this problem. The new content of Theorem 1 is items 1–3: a counterexample must have $n$ divisible by $4$, its odd part below $3n^{1/3}$, and $n/\gcd(n,j)$ of the form $2^c$ or $3\cdot 2^c$.
3. For $n = 2^a$ (so $h = 1$ and $g$ a power of $2$, $g < n^{1/3}$), the conditions say that $j$ lies in one of at most $2^{\omega(Q_1)}3^{\omega(Q_2)}$ residue classes modulo $Q_1Q_2 \approx n^2/6$, while $j < n/2$. So the residue conditions alone do not seem to force a contradiction, and settling the case $i = 3$ probably needs a different idea.

## References

- [ErSz78] P. Erdős and G. Szekeres, Some number theoretic problems on binomial coefficients, *Austral. Math. Soc. Gaz.* 5 (1978), 97–99.
- [Guy04] R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Springer, 2004, Problem B31.
- [Kum52] E. E. Kummer, Über die Ergänzungssätze zu den allgemeinen Reciprocitätsgesetzen, *J. Reine Angew. Math.* 44 (1852), 93–146.
