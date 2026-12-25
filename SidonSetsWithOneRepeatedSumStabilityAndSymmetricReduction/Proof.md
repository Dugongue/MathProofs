# Sets with at most one repeated sum: stability near $\sqrt2$, reduction to symmetric sets, and a modular transfer

## Notation and conventions

For a finite set $A$ of integers, a *representation* of $s$ is an unordered pair $\{a,b\}$ with $a, b \in A$ and $a + b = s$; the case $a = b$ is allowed. $A$ is a *Sidon set* if every integer has at most one representation. $A$ is *admissible* if at most one integer has two or more representations; if such an integer exists we call it the *repeated sum* of $A$. Let
$$F(N) = \max\{|A| : A \subseteq [1,N] \text{ admissible}\}.$$
Erdős Problem #864 (Erdős and Freud) asks whether $F(N) \le (1+o(1))\frac{2}{\sqrt3}\sqrt N$. Erdős and Freud proved $F(N) \ge (\frac{2}{\sqrt3} - o(1))\sqrt N$.

Let $h(Y)$ be the largest size of a Sidon set contained in an interval of $Y$ consecutive integers. Since the Sidon property is translation invariant, Lindström's inequality gives
$$h(Y) < Y^{1/2} + Y^{1/4} + 1. \tag{0.1}$$
Conversely $h(Y) \ge (1 - o(1))\sqrt Y$ (Singer's difference sets together with the density of primes).

Every subset of an admissible set is admissible.

---

## 1. Basic decomposition

**Lemma 1.** Let $A$ be admissible with repeated sum $n$, and let $X = \lfloor n/2 \rfloor$.
1. If $a + b = c + d$ with $a,b,c,d \in A$ and $\{a,b\} \ne \{c,d\}$, then $a + b = n$.
2. $L := A \cap [1, X]$ and $U := A \cap [X+1, \infty)$ are Sidon sets.
3. A subset of $A$ containing no pair $\{x, n-x\}$ with $x \ne n/2$ is a Sidon set.
4. Let $P = \{x \in L : n - x \in A,\ x \ne n/2\}$. Then $n - P \subseteq U$, $P \cap (n-P) = \emptyset$, and $Q := A \setminus (n - P)$ is a Sidon set containing $P$.

*Proof.* (1) is the definition. (2) Two representations by elements of $U$ have sum $\ge 2X + 2 > n$, so by (1) they coincide. Two distinct representations by elements of $L$ have common sum $n$ by (1); but $a + b = n$ with $a, b \le X \le n/2$ forces $a = b = n/2$, so both pairs equal $\{n/2, n/2\}$, a contradiction. (3) Two distinct representations of the same sum have sum $n$, and they cannot both be $\{n/2,n/2\}$, so one of them is a pair $\{x, n-x\}$ with $x \ne n/2$ inside the subset. (4) If $x \in P$ then $x < n/2$, so $n - x > n/2$ and $n - x \ge X + 1$; hence $n - P \subseteq U$, and $P \cap (n-P) \subseteq L \cap U = \emptyset$. Thus $P \subseteq A \setminus (n-P) = Q$. If $Q$ contained a pair $\{x, n-x\}$ with $x < n/2$, then $x \in L$ and $n - x \in A$, so $x \in P$ and $n - x \in n - P$, contradicting $n - x \in Q$. By (3), $Q$ is Sidon. ∎

From (2) and (0.1), with $\sqrt{X} + \sqrt{N - X} \le \sqrt{2N}$,
$$F(N) \le h(X) + h(N - X) \le \sqrt{2N} + 2N^{1/4} + 2. \tag{1.1}$$
So $\frac{2}{\sqrt 3} \le \liminf F(N)/\sqrt N \le \limsup F(N)/\sqrt N \le \sqrt 2$.

---

## 2. A window inequality

For a finite set $E \subset \mathbb Z$, an integer $u \ge 1$ and $j \in \mathbb Z$, let $n_j(E) = |E \cap [j, j+u)|$ and
$$W_u(E) = \sum_{\substack{a, b \in E\\ 0 < a - b < u}} \bigl(u - (a - b)\bigr).$$

**Lemma 2.** Let $E$ lie in an interval of $Y$ consecutive integers.
1. $\sum_j n_j(E)^2 = |E|u + 2W_u(E)$, and $\sum_j n_j(E)^2 \ge |E|^2u^2/(Y+u)$.
2. If $E$ is Sidon, then $W_u(E) = \sum_{0<d<u}(u-d)\,\mathbf 1[d \in E - E]$ and $W_u(E) \le u^2/2$.

*Proof.* (1) $\sum_j n_j^2$ counts triples $(a, b, j)$ with $a, b \in E$ and $a, b \in [j, j+u)$. For fixed $a, b$ with $|a - b| < u$ there are exactly $u - |a-b|$ such $j$, and none if $|a-b| \ge u$. The pairs with $a = b$ contribute $|E|u$, and the ordered pairs with $a \ne b$ contribute $2W_u(E)$. Next, $\sum_j n_j = |E|u$, and $n_j \ne 0$ for at most $Y + u - 1$ values of $j$, so Cauchy–Schwarz gives $\sum_j n_j^2 \ge (|E|u)^2/(Y+u-1)$. (2) In a Sidon set each positive difference $d$ arises from at most one ordered pair, since $a - b = a' - b'$ implies $a + b' = a' + b$. Hence $W_u(E) = \sum_{0<d<u}(u-d)\mathbf 1[d\in E-E] \le \sum_{d=1}^{u-1}(u-d) \le u^2/2$. ∎

---

## 3. Stability near $\sqrt 2$

**Theorem 3.** Let $\delta_0 = 10^{-4}$. For every $0 < \delta \le \delta_0$ there is $N_0(\delta)$ such that the following holds for $N \ge N_0(\delta)$. If $A \subseteq [1,N]$ is admissible and $|A| \ge (\sqrt2 - \delta)\sqrt N$, then $A$ has a repeated sum $n$, and with $P$ as in Lemma 1(4) the set
$$A' = P \cup (n - P) \subseteq A$$
satisfies $A' = n - A'$ and $|A'| = 2|P| \ge (\sqrt 2 - 9\delta^{1/4})\sqrt N$.

*Proof.* Throughout, "$N$ large" means $N \ge N_0(\delta)$ for a suitable $N_0(\delta)$, and $o(1)$ denotes a quantity tending to $0$ as $N \to \infty$ with $\delta$ fixed. Put $R_N = 2N^{1/4} + 2$.

*Step 0.* By (0.1), a Sidon subset of $[1,N]$ has fewer than $\sqrt N + R_N < (\sqrt 2 - \delta)\sqrt N$ elements for $N$ large. So $A$ is not Sidon and has a repeated sum $n$. Two distinct representations of $n$ by elements of $[1, N]$ force $4 \le n \le 2N - 1$, so $X = \lfloor n/2\rfloor$ satisfies $2 \le X \le N - 1$. Let $L, U, P$ be as in Lemma 1, and put $X_L = X$, $X_U = N - X$. Then $L$ lies in $X_L$ consecutive integers and $U$ in $X_U$ consecutive integers.

*Step 1 (balance).* Write $X_L = N(\tfrac12 + \tau)$, so $X_U = N(\tfrac12 - \tau)$. Then
$$\sqrt{X_L} + \sqrt{X_U} = \sqrt N\,\sqrt{1 + \sqrt{1-4\tau^2}} \le \sqrt{2N}\,(1 - \tau^2/2),$$
using $\sqrt{1 - 4\tau^2} \le 1 - 2\tau^2$ and $\sqrt{1 - \tau^2} \le 1 - \tau^2/2$. By Lemma 1(2) and (0.1),
$$(\sqrt2 - \delta)\sqrt N \le |L| + |U| \le \sqrt{2N}(1 - \tau^2/2) + R_N,$$
so $\tau^2 \le \sqrt2\,\delta + o(1) \le 2\delta$ and $|\tau| \le 1.5\sqrt\delta$ for $N$ large. Consequently
$$X_L, X_U \in \bigl[N(\tfrac12 - 1.5\sqrt\delta),\ N(\tfrac12 + 1.5\sqrt\delta)\bigr] \subseteq [N/3,\ 2N/3]. \tag{3.1}$$
Moreover, since $\sqrt{X_L} + \sqrt{X_U} \le \sqrt{2N}$,
$$|L| \ge |A| - |U| \ge (\sqrt2 - \delta)\sqrt N - \sqrt{X_U} - R_N \ge \sqrt{X_L} - \delta\sqrt N - R_N, \tag{3.2}$$
and likewise $|U| \ge \sqrt{X_U} - \delta\sqrt N - R_N$.

By (3.1), $\sqrt{X_L} \ge \sqrt{N/2}\sqrt{1 - 3\sqrt\delta} \ge 0.98\sqrt{N/2}$, so (3.2) gives $|L| \ge (1 - \theta)\sqrt{X_L}$ with $\theta = (\delta\sqrt N + R_N)/\sqrt{X_L} \le 1.45\delta + o(1) \le 2\delta$. Hence $|L|^2 \ge (1 - 2\theta)X_L \ge (1 - 4\delta)X_L$. The same holds for $U$.

*Step 2 (many small differences).* Let $u = \lceil \sqrt\delta\, N\rceil$; by (3.1), $u \le X_L$ and $u \le X_U$ for $N$ large. By Lemma 2(1),
$$\frac{W_u(L)}{u^2/2} \ge \frac{|L|^2}{X_L + u} - \frac{|L|}{u} \ge (1 - 4\delta)\Bigl(1 - \frac{u}{X_L}\Bigr) - \frac{|L|}{u} \ge 1 - 4\delta - \frac{u}{X_L} - \frac{|L|}{u}.$$
Here $u/X_L \le 3(\sqrt\delta N + 1)/N = 3\sqrt\delta + o(1)$ by (3.1), and $|L|/u \le (\sqrt N + R_N)/(\sqrt\delta N) = o(1)$. Since $4\delta \le 0.04\sqrt\delta$ for $\delta \le \delta_0$, we obtain, for $N$ large,
$$W_u(L) \ge \frac{u^2}{2}(1 - \eta), \qquad W_u(U) \ge \frac{u^2}{2}(1-\eta), \qquad \eta := 4\sqrt\delta. \tag{3.3}$$

*Step 3 (common small differences come from mirror pairs).* For $0 < d < u$ let $\ell(d) = \mathbf 1[d \in L - L]$ and $m(d) = \mathbf 1[d \in U - U]$. By Lemma 2(2) and (3.3), using $\ell m \ge \ell + m - 1$,
$$\sum_{0<d<u}(u-d)\,\ell(d)m(d) \ge W_u(L) + W_u(U) - \frac{u^2}{2} \ge \frac{u^2}{2}(1 - 2\eta).$$
Suppose $\ell(d)m(d) = 1$: $d = a - b = c - e$ with $a, b \in L$ and $c, e \in U$. Then $a + e = b + c$. The pairs $\{a, e\}$ and $\{b, c\}$ are distinct: $a = b$ would give $d = 0$, and $a = c$ is impossible since $L \cap U = \emptyset$. By Lemma 1(1), $a + e = n = b + c$. So $n - a = e \in U \subseteq A$ and $n - b = c \in A$; also $a, b \ne n/2$, because $a = n/2$ would give $e = a \in L \cap U$. Hence $a, b \in P$ and $d \in P - P$. As $P \subseteq L$ is Sidon, Lemma 2(2) gives
$$W_u(P) = \sum_{0<d<u}(u-d)\mathbf 1[d \in P-P] \ge \frac{u^2}{2}(1 - 2\eta). \tag{3.4}$$

*Step 4 ($P$ is almost all of $L$).* Let $R = L \setminus P$. Since $n_j(L) = n_j(P) + n_j(R)$ with nonnegative terms, $n_j(R)^2 \le n_j(L)^2 - n_j(P)^2$. Summing and using Lemma 2(1) for $L$ and $P$, then $W_u(L) \le u^2/2$ and (3.4),
$$\sum_j n_j(R)^2 \le |R|u + 2\bigl(W_u(L) - W_u(P)\bigr) \le |R|u + 2\eta u^2.$$
Lemma 2(1) for $R$ (which lies in $X_L$ consecutive integers) gives $|R|^2u^2/(X_L + u) \le |R|u + 2\eta u^2$, hence, as $u \le X_L$,
$$|R|^2 \le 2X_L\Bigl(\frac{|R|}{u} + 2\eta\Bigr).$$
If $x^2 \le \beta x + \gamma$ with $\beta, \gamma \ge 0$ then $x \le \beta + \sqrt\gamma$. Therefore
$$|R| \le \frac{2X_L}{u} + 2\sqrt{\eta X_L} \le \frac{2}{\sqrt\delta} + 2\sqrt{\eta N}.$$

*Step 5 (conclusion).* By (3.2), (3.1) and Step 4,
$$2|P| = 2|L| - 2|R| \ge 2\sqrt{X_L} - 2\delta\sqrt N - 2R_N - \frac{4}{\sqrt\delta} - 4\sqrt{\eta N}.$$
Now $2\sqrt{X_L} \ge \sqrt{2N}(1 - 3\sqrt\delta)$ and $4\sqrt{\eta N} = 8\delta^{1/4}\sqrt N$. Hence
$$2|P| \ge \sqrt N\bigl(\sqrt2 - 3\sqrt2\,\sqrt\delta - 2\delta - 8\delta^{1/4}\bigr) - o(\sqrt N).$$
For $\delta \le 10^{-4}$ we have $\delta^{1/4} \le 0.1$, so $3\sqrt2\sqrt\delta \le 0.43\,\delta^{1/4}$ and $2\delta \le 0.002\,\delta^{1/4}$; the $o(\sqrt N)$ term is at most $0.5\,\delta^{1/4}\sqrt N$ for $N$ large. This gives $2|P| \ge (\sqrt2 - 9\delta^{1/4})\sqrt N$.

Finally $A' = P \cup (n-P) \subseteq A$ because $n - P \subseteq A$ by the definition of $P$; it is a disjoint union by Lemma 1(4), so $|A'| = 2|P|$; and $n - A' = (n - P) \cup P = A'$. ∎

---

## 4. Symmetric sets

Let $S(N)$ be the largest size of an admissible $A \subseteq [1,N]$ with $A = n - A$ for some integer $n$. Clearly $S(N) \le F(N)$, and $S$ is nondecreasing.

**Corollary 4.** If $S(N) \le (\sqrt2 - \varepsilon)\sqrt N$ for all large $N$, where $0 < \varepsilon \le 1$, then $F(N) \le (\sqrt2 - \delta)\sqrt N$ for all large $N$, with $\delta = \min(\delta_0, (\varepsilon/10)^4)$. In particular
$$\limsup_{N\to\infty}\frac{F(N)}{\sqrt N} = \sqrt2 \iff \limsup_{N\to\infty}\frac{S(N)}{\sqrt N} = \sqrt 2.$$

*Proof.* With this $\delta$, $9\delta^{1/4} \le 0.9\varepsilon < \varepsilon$. If $F(N) \ge (\sqrt2 - \delta)\sqrt N$ with $N \ge N_0(\delta)$, Theorem 3 yields a set $A'$ counted by $S(N)$ with $|A'| > (\sqrt 2 - \varepsilon)\sqrt N$. For the equivalence: $S \le F$ gives one direction, and (1.1) with the first statement gives the other. ∎

**Proposition 5 (symmetric admissible sets).** Let $A = n - A \subseteq [1,N]$ with $|A| \ge 3$. Put $C = \{2a - n : a \in A\}$ and $C^+ = C \cap (0, \infty)$. Then $C = -C$, all elements of $C$ have the parity of $n$, $C^+ \subseteq [1, N-1]$, and $|A| = 2|C^+| + \mathbf 1[n/2 \in A]$. Moreover $A$ is admissible if and only if

1. $C^+$ is a Sidon set and the equation $b_1 + b_2 + b_3 = b_4$ has no solution with $b_i \in C^+$ (repetitions allowed); and
2. if $n/2 \in A$, then also $C^+ \cap (C^+ + C^+) = \emptyset$.

*Proof.* $C = -C$ because $A = n - A$, and $|A| = 2|C^+| + \mathbf 1[0 \in C]$ with $0 \in C \iff n/2 \in A$. If $a \in A$ then $n - a \in A$, so $n - N \le a \le N$ and $1 \le a \le n - 1$; thus $|2a - n| \le \min(n - 2,\ 2N - n) \le N - 1$.

Since $|A| \ge 3$, the elements of $A$ fall into at least two classes $\{a, n-a\}$, so $n$ has at least two representations. Hence $A$ is admissible iff no integer other than $n$ has two representations. The bijection $a \mapsto 2a - n$ maps a representation of $s$ in $A$ to a representation of $2s - 2n$ in $C$, so $A$ is admissible iff all pair sums of $C$ other than $0$ are distinct, i.e. distinct unordered pairs from $C$ with the same sum have sum $0$.

The unordered pairs of $C$ and their sums are: $\{x, y\}$ with $x \le y$ in $C^+$, sum $x + y > 0$; $\{-x, -y\}$, sum $-(x+y) < 0$; $\{x, -y\}$ with $x, y \in C^+$, sum $x - y$ (zero iff $x = y$); and, if $0 \in C$, the pairs $\{0, \pm x\}$ with sums $\pm x$ and $\{0,0\}$ with sum $0$. Positive and negative sums never coincide, and the negative sums are the negatives of the positive ones, pair for pair. So $A$ is admissible iff the following positive values are pairwise distinct (as values attached to distinct pairs): the sums $x + y$ ($x \le y$ in $C^+$), the differences $x - y$ ($x > y$ in $C^+$), and, if $0 \in C$, the elements $x \in C^+$.

Distinctness among the sums is the Sidon property; distinctness among the differences is equivalent to it, since $x + y = x' + y'$ with $\{x,y\} \ne \{x',y'\}$ is the same as $x - x' = y' - y$ with $(x, x') \ne (y', y)$. A sum equals a difference iff $x + y = z - w$, i.e. $x + y + w = z$, for some $x, y, z, w \in C^+$ (and any solution of $b_1 + b_2 + b_3 = b_4$ automatically has $b_4 > b_3$). If $0 \in C$: an element $x$ equals a sum $y + z$ iff $x \in C^+ + C^+$, and equals a difference $z - w$ iff $x + w = z$, i.e. again $z \in C^+ + C^+$. This is exactly conditions 1 and 2. ∎

**The two parities.** If $n$ is even, then $C^+ = 2B$ with $B \subseteq [1, \lfloor (N-1)/2\rfloor]$, and condition 1 for $C^+$ is the same condition for $B$. If $n$ is odd, then $C^+ = 2B' - 1$ with $B' \subseteq [1, \lfloor N/2 \rfloor]$; the map is affine, so $C^+$ is Sidon iff $B'$ is, and $b_1 + b_2 + b_3 = b_4$ in $C^+$ becomes $b'_1 + b'_2 + b'_3 = b'_4 + 1$ in $B'$. Define
$$g_0(M) = \max\{|B| : B \subseteq [1,M] \text{ Sidon, no solution of } b_1 + b_2 + b_3 = b_4\},$$
$$g_1(M) = \max\{|B| : B \subseteq [1,M] \text{ Sidon, no solution of } b_1 + b_2 + b_3 = b_4 + 1\},$$
and $\beta_i = \limsup_{M\to\infty} g_i(M)/\sqrt M$ for $i = 0, 1$. By (0.1), $\beta_i \le 1$.

**Theorem 6 (exact reduction).**
$$\limsup_{N\to\infty}\frac{S(N)}{\sqrt N} = \sqrt2\,\max(\beta_0, \beta_1).$$
Consequently:
1. $\limsup_N F(N)/\sqrt N < \sqrt 2$ if and only if $\max(\beta_0, \beta_1) < 1$.
2. Erdős's conjecture implies $\beta_0, \beta_1 \le \sqrt{2/3}$. Conversely, the conjecture restricted to symmetric sets, $S(N) \le (\frac{2}{\sqrt3} + o(1))\sqrt N$, is equivalent to $\max(\beta_0,\beta_1) \le \sqrt{2/3}$.
3. $\beta_0 \ge \sqrt{2/3}$ and $\beta_1 \ge \sqrt{2/3}$.

*Proof.* Upper bound. Let $A$ be counted by $S(N)$ with $|A| \ge 3$. By Proposition 5 and the discussion of parities, $|A| \le 2g_0(\lfloor (N-1)/2\rfloor) + 1$ if $n$ is even and $|A| \le 2g_1(\lfloor N/2\rfloor)$ if $n$ is odd (the extra condition 2 only shrinks the family). Hence $S(N) \le \max\bigl(2g_0(\lfloor (N-1)/2 \rfloor) + 1,\ 2g_1(\lfloor N/2\rfloor),\ 2\bigr)$.

Lower bound. If $B \subseteq [1,M]$ is counted by $g_0(M)$, let $n = 2M + 2$ and $A = \{M + 1 \pm b : b \in B\} \subseteq [1, 2M+1]$. Then $C^+ = 2B$ and Proposition 5 (with $n/2 = M + 1 \notin A$) shows that $A$ is admissible; for $|A| \le 2$ admissibility is trivial. So $S(2M+1) \ge 2g_0(M)$. If $B' \subseteq [1,M]$ is counted by $g_1(M)$, let $n = 2M + 1$ and $A = \{M + b,\ M + 1 - b : b \in B'\} \subseteq [1, 2M]$, for which $C^+ = 2B' - 1$; so $S(2M) \ge 2g_1(M)$. As $S$ is nondecreasing, $S(N) \ge \max\bigl(2g_0(\lfloor (N-1)/2\rfloor),\ 2g_1(\lfloor N/2 \rfloor)\bigr)$.

Since $2g(M)/\sqrt{2M + O(1)} = \sqrt 2\, g(M)/\sqrt M + o(1)$ and $\lfloor (N-1)/2\rfloor$, $\lfloor N/2\rfloor$ range over all large integers, the two bounds give the identity.

(1) follows from the identity and Corollary 4. (2) follows from $S \le F$ and the identity. (3) Let $B$ be a Sidon set of size $(1 - o(1))\sqrt{2M/3}$ in $(M/3 + 1, M]$. Then $b_1 + b_2 + b_3 > M + 3 > b_4 + 1$ for all $b_i \in B$, so $B$ is counted by both $g_0(M)$ and $g_1(M)$. ∎

The lower bound in (3), read through Theorem 6, is the Erdős–Freud construction: $A = \{M+1 \pm b\}$ with $B \subseteq (M/3, M]$ Sidon gives $F(2M+1) \ge (\frac{2}{\sqrt3} - o(1))\sqrt{2M+1}$.

So, near the trivial bound $\sqrt 2$, everything reduces to a single question about Sidon sets: can a Sidon set $B \subseteq [1,M]$ of size $(1 - o(1))\sqrt M$ avoid all solutions of $b_1 + b_2 + b_3 = b_4$ (or of $b_1 + b_2 + b_3 = b_4 + 1$)?

---

## 5. A modular transfer

**Lemma 7.** Let $m \ge 2$ and let $C \subseteq \mathbb Z/m\mathbb Z$ be such that any two distinct unordered pairs $\{c, c'\}$, $\{e, e'\}$ from $C$ (with $c = c'$ and $e = e'$ allowed) with $c + c' \equiv e + e' \pmod m$ satisfy $c + c' \equiv 0$. Then $F(m) \ge |C|$.

*Proof.* Let $C' = C - 1$. Two distinct pairs from $C'$ with congruent sums have sum $\equiv -2 \pmod m$. Represent $C'$ by integers in $[0, m-1]$. Two distinct pairs from $C'$ with the same integer sum have congruent sums, so that sum is $\equiv -2$ and lies in $[0, 2m-2]$; hence it is $m - 2$ or $2m - 2$. The sum $2m - 2$ has the single representation $\{m-1, m-1\}$. So only $m - 2$ can be a repeated sum, $C'$ is admissible, and so is $C' + 1 \subseteq [1, m]$, which has $|C|$ elements. ∎

**Proposition 8 (a modular Erdős–Freud set).** Let $q$ be a prime power with $q \not\equiv 1 \pmod 3$, let $r = q^2 + q + 1$ and $m = 3r$. Then there is $C \subseteq \mathbb Z/m\mathbb Z$ with $|C| = 2q + 2$ satisfying the hypothesis of Lemma 7. Hence $F(3(q^2+q+1)) \ge 2q + 2$, and $|C|/\sqrt m \to 2/\sqrt 3$.

*Proof.* By Singer's theorem there is a set $D \subseteq \mathbb Z/r\mathbb Z$ of $q + 1$ residues such that every nonzero residue is a difference $d - d'$ of elements of $D$ in exactly one way. Then the sums $d + d'$ ($\{d, d'\}$ unordered, $d = d'$ allowed) are pairwise distinct: if $d_1 + d_2 = d_3 + d_4$ with $d_1 \ne d_3$, then $d_1 - d_3 = d_4 - d_2$ forces $d_1 = d_4$, $d_3 = d_2$.

Since $q \not\equiv 1 \pmod 3$, $3 \nmid r$, and by the Chinese remainder theorem $\mathbb Z/m\mathbb Z \cong \mathbb Z/r\mathbb Z \times \mathbb Z/3\mathbb Z$. Let $X = D \times \{1\}$ and $C = X \cup (-X)$; then $-X = (-D) \times \{2\}$ is disjoint from $X$, and $|C| = 2q + 2$. Pair sums from $X$ lie in $\mathbb Z/r \times \{2\}$, pair sums from $-X$ in $\mathbb Z/r \times \{1\}$, and mixed pair sums $\{(d,1), (-d', 2)\}$ equal $(d - d', 0)$. Sums in different components never coincide. Within the first two components the sums are distinct by the Sidon property of $D$. In the third component the pair $\{(d,1),(-d',2)\}$ corresponds to the ordered pair $(d, d')$, its sum is $0$ iff $d = d'$, and for $d \ne d'$ the values $d - d'$ are distinct. So distinct pairs with equal sums have sum $0$. Lemma 7 applies, and $(2q+2)^2/(3(q^2+q+1)) \to 4/3$. ∎

**Corollary 9 (Lee-sphere packings).** Let $\Lambda \subseteq \mathbb Z^k$ be a lattice such that $\mathbb Z^k/\Lambda$ is cyclic of order $m$ and the translates $\lambda + B_k$, $\lambda \in \Lambda$, of the Lee ball $B_k = \{x \in \mathbb Z^k : \sum|x_i| \le 2\}$ are pairwise disjoint. Then $F(m) \ge 2k$. Consequently, if Erdős's conjecture holds, then every sequence of such cyclic packings with $k \to \infty$ has density $|B_k|/m = (2k^2 + 2k + 1)/m$ at most $\frac23 + o(1)$.

*Proof.* Disjointness of the translates means that the quotient map $\pi : \mathbb Z^k \to \mathbb Z/m$ is injective on $B_k$ (if $\pi(b) = \pi(b')$ with $b \ne b'$, then $b - b' \in \Lambda \setminus\{0\}$ and $b \in (b - b') + B_k$). Let $a_i = \pi(e_i)$ and $C = \{\pm a_i\}$; these $2k$ residues are distinct. Each unordered pair from $C$ has as sum the image of a vector $\pm e_i \pm e_j \in B_k$, and distinct pairs give distinct vectors unless both vectors are $0$, i.e. both pairs are of the form $\{a_i, -a_i\}$. By injectivity, distinct pairs with equal sums have sum $\pi(0) = 0$. Lemma 7 gives $F(m) \ge 2k$. If the conjecture holds, $4k^2 \le F(m)^2 \le (\frac43 + o(1))m$, so $(2k^2+2k+1)/m \le \frac23 + o(1)$. ∎

Lattice packings of Lee spheres are a classical topic in coding theory (Golomb and Welch); Corollary 9 says that Erdős's constant $2/\sqrt3$ and the packing density $2/3$ for radius-$2$ cyclic Lee packings are tied together.
