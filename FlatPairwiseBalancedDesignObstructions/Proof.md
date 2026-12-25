# Obstructions to flat pairwise balanced designs

## 1. Setting

A *pairwise balanced design* (PBD), or *linear space*, on an $n$-set $V$ is a family $\mathcal D$ of subsets of $V$ (*blocks*), each of size at least $2$, such that every pair of points lies in exactly one block. It is *non-trivial* if no block equals $V$. For $t \ge 2$ let $m_t = m_t(\mathcal D)$ be the number of blocks of size $t$, and put
$$ M(\mathcal D) = \max_{t\ge2} m_t, \qquad b = \sum_t m_t, \qquad r_x = \#\{B \in \mathcal D : x \in B\}. $$
Erdős [Erd81] asked (Erdős Problem #734) for non-trivial PBDs on $n$ points, for all large $n$, with $M(\mathcal D) = O(\sqrt n)$. We call $\mathcal D$ *$C$-flat* if $M(\mathcal D) \le C\sqrt n$. By the de Bruijn–Erdős theorem [dBE48], a non-trivial PBD has $b \ge n$; hence some block size occurs at least $n/(\text{number of sizes})$ times, and $O(\sqrt n)$ would be optimal.

We prove that several natural families cannot be flat (Theorems 3.1, 5.1, 6.2), and that the best exponent within restrictions of planes is exactly $3/4$ (Theorem 3.1 with Proposition 4.2). None of this decides Problem #734.

## 2. Basic facts

**Lemma 2.1.** Let $\mathcal D$ be a non-trivial PBD on $n$ points.

1. If some block $B$ has $2n/3 \le |B| \le n-1$, then $m_2 \ge n/3 + 1$. In particular, if $\mathcal D$ is $C$-flat and $n > 9C^2$, every block has fewer than $2n/3$ points.
2. If $\mathcal D$ is $C$-flat and $n \ge 4$, then $\sum_t t\,m_t = \sum_x r_x \le (1 + 2C)\,n^{3/2}$.

*Proof.* (1) Let $k = |B|$ and $x \notin B$. For each $y \in B$ the block through $x$ and $y$ meets $B$ only in $y$ (two points of $B$ determine $B$, and $x \notin B$). These $k$ blocks are distinct and pairwise meet only in $x$, so at most $n - k - 1$ of them contain a point outside $B \cup \{x\}$. Hence at least $k - (n-k-1) = 2k - n + 1$ of them are $2$-blocks $\{x, y\}$. Each $2$-block meeting $B$ in one point is counted for exactly one $x$, so $m_2 \ge (n-k)(2k-n+1) \ge 1\cdot(n/3 + 1)$. If $\mathcal D$ is $C$-flat then $m_2 \le C\sqrt n < n/3 + 1$ when $n > 9C^2$.

(2) Fix $s \ge 2$. The blocks through $x$ of size at least $s$ are disjoint apart from $x$, so there are at most $(n-1)/(s-1)$ of them. Also $\sum_x \#\{B \ni x : |B| < s\} = \sum_{t<s} t\,m_t \le C\sqrt n \cdot s^2/2$. Hence $\sum_x r_x \le n(n-1)/(s-1) + C\sqrt n\, s^2/2$. Take $s = \lceil\sqrt n\rceil + 1$; then $n(n-1)/(s-1) \le n^{3/2}$ and $s^2 \le (\sqrt n + 2)^2 \le 4n$ for $n \ge 4$. ∎

## 3. Restrictions of Steiner systems: a variance obstruction

For a $2$-$(v,K,1)$ design $S$ (a Steiner system $S(2,K,v)$) and a set $X$ of $n$ of its points, the *restriction* $S|_X$ is the PBD on $X$ whose blocks are the sets $B \cap X$ with $|B \cap X| \ge 2$. Distinct blocks of $S$ meet in at most one point, so distinct blocks of $S$ give distinct blocks of $S|_X$.

**Theorem 3.1.** Let $S$ be a $2$-$(v,K,1)$ design with more than one block, and let $X$ be a set of $n \ge 100$ points with $\mu := nK/v \ge 8$. Then some block size $t \ge 3$ occurs in $S|_X$ at least $n^{3/4}/10$ times.

*Proof.* Let $r = (v-1)/(K-1)$ be the replication number, so $b = vr/K = v(v-1)/(K(K-1))$, and let $k_B = |B \cap X|$. Counting incidences and ordered pairs of distinct points of $X$,
$$ \sum_B k_B = nr, \qquad \sum_B k_B(k_B - 1) = n(n-1). $$
So the mean of $k_B$ over the $b$ blocks is $nr/b = nK/v = \mu$, and the variance is
$$ \sigma^2 = \frac{n(n-1)}{b} + \mu - \mu^2 . $$
Now
$$ \frac{n(n-1)}{b} - \mu^2 = \frac{nK}{v}\cdot\frac{(n-1)(K-1)v - nK(v-1)}{v(v-1)} = -\mu\,\frac{n(v-K) + v(K-1)}{v(v-1)} \le 0, $$
so $\sigma^2 \le \mu$. By Chebyshev's inequality at most $b/4$ blocks have $|k_B - \mu| \ge 2\sqrt\mu$. The remaining at least $3b/4$ blocks have $k_B$ in the open interval $(\mu - 2\sqrt\mu, \mu + 2\sqrt\mu)$, which contains at most $4\sqrt\mu + 1 \le 5\sqrt\mu$ integers (as $\sqrt\mu \ge 2\sqrt2$). Since $\mu - 2\sqrt\mu$ is increasing for $\mu \ge 1$ and exceeds $2.3$ at $\mu = 8$, all these $k_B$ are at least $3$, so these sets are blocks of $S|_X$. By the pigeonhole principle some size $t \ge 3$ occurs at least $3b/(20\sqrt\mu)$ times.

Put $w = v/K$. Then $b = rw$ and $\mu = n/w$, so $b/\sqrt\mu = r\,w^{3/2}/\sqrt n$. Since $v \ge K$, $r = (v-1)/(K-1) \ge v/K = w$, so $b/\sqrt\mu \ge w^{5/2}/\sqrt n$. By Fisher's inequality $r \ge K$, i.e. $K(K-1) \le v - 1$, so $K < \sqrt v + 1$ and
$$ w = \frac{v}{K} > \frac{v}{\sqrt v + 1} > \sqrt v - 1 \ge \sqrt n - 1 \ge 0.9\sqrt n \qquad (n \ge 100). $$
Hence $b/\sqrt\mu \ge 0.9^{5/2} n^{3/4} > 0.768\,n^{3/4}$, and some size occurs at least $\frac{3}{20}\cdot 0.768\,n^{3/4} > n^{3/4}/10$ times. ∎

**Corollary 3.2.** Let $\Pi$ be a projective plane of order $Q$ (Desarguesian or not) with $Q + 1 \le n/8$, or an affine plane of order $Q \le n/8$, and let $X$ be a set of $n \ge 100$ of its points. Then $M(\Pi|_X) \ge n^{3/4}/10$. In particular no restriction of a plane of order $O(n)$ with constant below $1/8$ is flat.

*Proof.* For a projective plane, $v = Q^2+Q+1$, $K = Q+1$ and $\mu = n(Q+1)/(Q^2+Q+1) \ge n/(Q+1) \ge 8$. For an affine plane, $v = Q^2$, $K = Q$ and $\mu = n/Q \ge 8$. Apply Theorem 3.1. ∎

## 4. The exponent $3/4$ is attained

**Lemma 4.1.** Let $Y \sim \mathrm{Bin}(N,\alpha)$ with $0 < \alpha < 1$, $p_t = \Pr(Y = t)$ for $t \in \mathbb Z$, and $\beta = \alpha(1-\alpha)N > 0$. Then
$$ \max_t p_t \le \sqrt{\frac{\pi}{8\beta}}, \qquad \sum_{t\in\mathbb Z} (p_t - p_{t-1})^2 \le \frac{\pi^{5/2}}{32}\,\beta^{-3/2} < 0.55\,\beta^{-3/2}. $$

*Proof.* Let $\varphi(\theta) = \sum_t p_t e^{it\theta} = (1 - \alpha + \alpha e^{i\theta})^N$. Then $|1-\alpha+\alpha e^{i\theta}|^2 = 1 - 2\alpha(1-\alpha)(1-\cos\theta)$, so $|\varphi(\theta)| \le \exp(-\beta(1-\cos\theta))$. For $|\theta| \le \pi$ we have $2\theta^2/\pi^2 \le 1 - \cos\theta \le \theta^2/2$. By Fourier inversion,
$$ p_t \le \frac{1}{2\pi}\int_{-\pi}^{\pi}|\varphi| \,d\theta \le \frac{1}{2\pi}\int_{-\infty}^{\infty} e^{-2\beta\theta^2/\pi^2}d\theta = \sqrt{\frac{\pi}{8\beta}} . $$
The sequence $p_t - p_{t-1}$ has Fourier series $(1 - e^{i\theta})\varphi(\theta)$, and $|1 - e^{i\theta}|^2 = 2(1-\cos\theta) \le \theta^2$. By Parseval,
$$ \sum_t (p_t - p_{t-1})^2 = \frac{1}{2\pi}\int_{-\pi}^{\pi}|1-e^{i\theta}|^2|\varphi|^2 d\theta \le \frac{1}{2\pi}\int_{-\infty}^\infty \theta^2 e^{-4\beta\theta^2/\pi^2}\,d\theta = \frac{1}{2\pi}\cdot\frac{\sqrt\pi}{2}\Big(\frac{\pi^2}{4\beta}\Big)^{3/2} = \frac{\pi^{5/2}}{32}\beta^{-3/2}. \;∎ $$

**Proposition 4.2.** For every $n \ge 256$ there is a non-trivial PBD on $n$ points with $M \le 210\,n^{3/4}$, obtained by restricting a Desarguesian projective plane.

*Proof.* Let $Q$ be the power of $2$ with $2\sqrt n \le Q < 4\sqrt n$; then $Q \ge 32$. In $\Pi = \mathrm{PG}(2,Q)$ fix a line $\ell_0$. There are $Q^2$ points off $\ell_0$, and each of the $Q^2+Q$ lines $\ell \ne \ell_0$ has exactly $Q$ points off $\ell_0$. Let $\alpha = (n - (Q+1)/2)/Q^2$. Then $\alpha \le n/Q^2 \le 1/4$, and $\alpha > 1/16 - (Q+1)/(2Q^2) \ge 1/32$ because $Q \ge 17$; hence $\alpha(1-\alpha) \ge 3/128$.

Let $X'$ contain each point off $\ell_0$ independently with probability $\alpha$.

*Size.* $|X'| \sim \mathrm{Bin}(Q^2, \alpha)$ has mean $n - (Q+1)/2$ and variance at most $3Q^2/16$. By Chebyshev's inequality, $\Pr\big(\,\big||X'| - n + \tfrac{Q+1}{2}\big| > \tfrac{Q+1}{2}\big) \le \frac{3Q^2/16}{(Q+1)^2/4} < \frac34$. So with probability more than $1/4$, $n - Q - 1 \le |X'| \le n$.

*Line sizes.* For $t \ge 0$ let $m_t$ be the number of lines $\ell \ne \ell_0$ with $|\ell \cap X'| = t$. Each $|\ell\cap X'|$ is $\mathrm{Bin}(Q,\alpha)$; with $\beta = \alpha(1-\alpha)Q \ge 3Q/128$, Lemma 4.1 gives
$$ \mathbb E\, m_t \le 2Q^2\sqrt{\pi/(8\beta)} \le 2Q^2 \cdot 4.1\,Q^{-1/2} \le 9\,Q^{3/2}. $$
Write $m_t = \sum_\ell \mathbf 1_\ell$ with $\mathbf 1_\ell = \mathbf 1[|\ell\cap X'| = t]$. Then $\sum_t\sum_\ell \operatorname{Var}\mathbf 1_\ell \le \sum_t \mathbb E\,m_t = Q^2 + Q$. For distinct $\ell, \ell' \ne \ell_0$: if they meet on $\ell_0$, their parts off $\ell_0$ are disjoint, and $\mathbf 1_\ell, \mathbf 1_{\ell'}$ are independent. If they meet at a point $P$ off $\ell_0$, write $|\ell\cap X'| = \xi + Y$, $|\ell'\cap X'| = \xi + Y'$ with $\xi = \mathbf 1[P \in X']$ and $Y, Y' \sim \mathrm{Bin}(Q-1,\alpha)$, all independent. With $q_s = \Pr(Y = s)$,
$$ \operatorname{Cov}(\mathbf 1_\ell, \mathbf 1_{\ell'}) = \alpha q_{t-1}^2 + (1-\alpha)q_t^2 - (\alpha q_{t-1} + (1-\alpha)q_t)^2 = \alpha(1-\alpha)(q_t - q_{t-1})^2 . $$
There are at most $Q^2 (Q+1) Q \le 2Q^4$ ordered pairs of lines meeting off $\ell_0$. By Lemma 4.1 with $N = Q - 1 \ge Q/2^{2/3}$,
$$ \sum_t \operatorname{Var} m_t \le Q^2 + Q + 2Q^4\,\alpha(1-\alpha)\cdot 0.55\,(\alpha(1-\alpha)(Q-1))^{-3/2} \le 2Q^2 + 1.1\cdot\sqrt{128/3}\cdot 2\,Q^{5/2} \le 16\,Q^{5/2}. $$
By Chebyshev's inequality and a union bound over $t$,
$$ \Pr\big(\exists t : m_t > \mathbb E\,m_t + 4Q^{3/2}\big) \le \frac{16\,Q^{5/2}}{16\,Q^3} = Q^{-1/2} \le \frac{1}{4}. $$

*Conclusion.* With positive probability both events hold; fix such an $X'$. Add $j = n - |X'| \in [0, Q+1]$ points of $\ell_0$ to obtain $X$ with $|X| = n$. Each line $\ell \ne \ell_0$ meets $\ell_0$ in one point, so $|\ell \cap X| \in \{|\ell\cap X'|, |\ell \cap X'| + 1\}$. Hence in $\Pi|_X$ the number of blocks of size $t$ is at most $m_t + m_{t-1} + 1$ (the $1$ accounting for $\ell_0$), and
$$ M(\Pi|_X) \le 2\cdot 13\,Q^{3/2} + 1 \le 26\cdot 8\,n^{3/4} + 1 \le 210\,n^{3/4}. $$
Every block has at most $Q + 1 < n$ points (as $n \ge Q^2/16 > Q+1$), so the PBD is non-trivial. ∎

Together with Corollary 3.2: among restrictions of projective planes of order $Q \le n/8 - 1$, the least possible value of $M$ is $\Theta(n^{3/4})$.

## 5. No flat realisation over a field of characteristic zero

**Theorem 5.1.** Let $C > 0$ and $n \ge 100(1+C)^2$. Let $F$ be a field of characteristic $0$ and $P$ a set of $n$ points of the projective plane over $F$, not all on one line. Then the linear space of lines spanned by $P$ is not $C$-flat: for some $t \ge 2$, more than $C\sqrt n$ lines contain exactly $t$ points of $P$.

*Proof.* The coordinates of $P$ generate a finitely generated field of characteristic $0$, which embeds in $\mathbb C$. Collinearity of three points is the vanishing of a $3\times3$ determinant, so the embedding preserves the incidence structure, and we may assume $F = \mathbb C$. Let $\mathcal D$ be the PBD on $P$ whose blocks are the sets $\ell \cap P$ with $|\ell\cap P| \ge 2$; it is non-trivial. Suppose $\mathcal D$ is $C$-flat.

Dualise: $P$ becomes an arrangement of $n$ lines in $\mathbb{P}^2(\mathbb C)$, and a line through exactly $t$ points of $P$ becomes a point where exactly $t$ lines of the arrangement meet. So the numbers $t_r$ of $r$-fold points of the arrangement are $t_r = m_r(\mathcal D)$. Since $n > 9C^2$, Lemma 2.1(1) shows $t_r = 0$ for $r \ge 2n/3$. Bojanowski's inequality (see [Pok21, Theorem 3.1]) states that an arrangement of $d \ge 6$ complex lines with $t_r = 0$ for $r > 2d/3$ satisfies
$$ t_2 + \tfrac34\, t_3 \;\ge\; d + \sum_{r \ge 5}\Big(\frac{r^2}{4} - r\Big)t_r . $$
The coefficient $r^2/4 - r$ is $\le 0$ for $r \le 4$, and $\sum_r r^2 m_r = \sum_r r(r-1)m_r + \sum_r r\,m_r = n(n-1) + \sum_r r\,m_r$. Hence, by Lemma 2.1(2),
$$ \sum_{r\ge5}\Big(\frac{r^2}{4}-r\Big)m_r \ge \sum_{r\ge2}\Big(\frac{r^2}{4}-r\Big)m_r = \frac{n(n-1)}{4} - \frac34\sum_r r\,m_r \ge \frac{n(n-1)}{4} - \frac34(1+2C)n^{3/2}. $$
The left side of Bojanowski's inequality is at most $\frac74 C\sqrt n$. So $\frac{n(n-1)}4 \le \frac34(1+2C)n^{3/2} + \frac74C\sqrt n$, i.e. $(n-1)/\sqrt n \le 3(1+2C) + 7C/n$. But $\sqrt n \ge 10(1+C)$ gives $(n-1)/\sqrt n \ge 10(1+C) - 0.1 > 3 + 6C + 7C/n$, a contradiction. ∎

*Remark.* Over $\mathbb R$ a weaker input suffices: by Csima and Sawyer [CS93], $n \ge 8$ non-collinear real points span at least $6n/13$ ordinary lines, so $m_2 \ge 6n/13 > C\sqrt n$ for large $n$. Over fields of positive characteristic no such inequality holds (the whole plane $\mathrm{PG}(2,q)$ has only one block size), and Corollary 3.2 is the relevant obstruction there.

## 6. Designs with an abelian point-regular group

**Lemma 6.1.** Let $G$ be a finite abelian group and $H_1, \dots, H_m$ ($m \ge 2$) non-trivial subgroups with $H_i \cap H_j = 0$ for $i \ne j$ and $\bigcup H_i = G$. Then $G$ is an elementary abelian $p$-group for some prime $p$.

*Proof.* Let $x \in H_i \setminus 0$ and $y \in H_j \setminus 0$ with $i \ne j$, and $z = x + y$. Then $z \ne 0$, and $z \in H_l$ with $l \ne i$ (else $y \in H_i$) and $l \ne j$. If $c$ is an integer with $cx = 0$, then $cy = cz \in H_j \cap H_l = 0$; symmetrically $cy = 0$ implies $cx = 0$. So $x$ and $y$ have the same order. Two nonzero elements of the same $H_i$ both have the order of a nonzero element of some $H_j$, $j \ne i$. Hence all nonzero elements of $G$ have a common order $e_0$. If $e_0 = ab$ with $a, b > 1$, then for $u \ne 0$ the element $au$ is nonzero of order $b \ne e_0$, which is impossible. So $e_0$ is a prime $p$. ∎

(This is the abelian case of the Kontorovich–Suzuki classification of groups with a partition; see Zappa [Zap03].)

**Theorem 6.2.** Let $\mathcal D$ be a non-trivial PBD on $n \ge 2$ points admitting an abelian group $G$ of automorphisms acting regularly on the points. Then $M(\mathcal D) \ge n/\log_2 n$.

*Proof.* Identify the points with $G$, written additively, so $G$ acts by translation. If some block $B$ has trivial stabiliser, its orbit consists of $|G| = n$ distinct blocks of size $|B|$, and $M \ge n$.

Otherwise every block $B$ has a non-trivial stabiliser $S = \{g : g + B = B\}$, and $B$ is a union of $k$ cosets of $S$. For $d \ne 0$, a translate $g + B$ contains $0$ and $d$ if and only if $-g \in B$ and $d - g \in B$; so the number of $g$ with this property is $N_B(d) = \#\{u \in B : u + d \in B\}$, and since each translate equals $g + B$ for exactly $|S|$ values of $g$, the number of blocks in the orbit of $B$ containing $\{0,d\}$ is $N_B(d)/|S|$. For $d \in S \setminus 0$ we have $N_B(d) = |B|$, so $\{0, d\}$ lies in $|B|/|S| = k$ blocks. As $\mathcal D$ is a PBD, $k = 1$: every block is a coset of its stabiliser.

In particular every block through $0$ is a subgroup. Let $H_1, \dots, H_m$ be the blocks through $0$. Two blocks meet in at most one point, so $H_i \cap H_j = 0$; every $d \ne 0$ lies in the block through $0$ and $d$, so $\bigcup H_i = G$; and $m \ge 2$ because $\mathcal D$ is non-trivial. By Lemma 6.1, $G$ is elementary abelian of order $n = p^e$, and each $H_i$ has order $p^{e_i}$ with $1 \le e_i \le e - 1$. Every block is a coset $a + S$, and its translate $S$ is a block through $0$, so every block size lies in $\{p, p^2, \dots, p^{e-1}\}$. There are at most $e - 1 < \log_2 n$ block sizes, and $b \ge n$, so some size occurs at least $n/\log_2 n$ times. ∎

*Remark.* More generally, if any group $G$ acts semiregularly on the points of $\mathcal D$, a block orbit with trivial stabiliser has $|G|$ blocks of one size, so $|G| \le M(\mathcal D)$. Hence a flat design built by developing a base structure over a group needs a group of order $O(\sqrt n)$ and $\Omega(\sqrt n)$ point orbits; Theorem 6.2 rules out the case of a single orbit under an abelian group, which includes all cyclic PBDs.

## References

- [CS93] J. Csima and E. T. Sawyer, There exist $6n/13$ ordinary points, *Discrete Comput. Geom.* 9 (1993), 187–202.
- [dBE48] N. G. de Bruijn and P. Erdős, On a combinatorial problem, *Indag. Math.* 10 (1948), 421–423.
- [Erd81] P. Erdős, On the combinatorial problems which I would most like to see solved, *Combinatorica* 1 (1981), 25–42.
- [Pok21] P. Pokora, Hirzebruch-type inequalities viewed as tools in combinatorics, *Electron. J. Combin.* 28(1) (2021), P1.9; arXiv:1808.09167.
- [Zap03] G. Zappa, Partitions and other coverings of finite groups, *Illinois J. Math.* 47 (2003).
