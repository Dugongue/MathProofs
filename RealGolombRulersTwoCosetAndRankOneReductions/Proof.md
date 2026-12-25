# Real Golomb rulers: rank-one, two-coset and rounding reductions

## Section 1. Definitions

Following Notik [N, Definition 1], a *real ruler* with $n \ge 2$ marks is a sequence $x_0 < x_1 < \dots < x_{n-1}$ of real numbers such that
$$x_j - x_i \ge 1 \ (i < j), \qquad |(x_j - x_i) - (x_l - x_k)| \ge 1 \ \text{ for } (i,j) \ne (k,l),\ i<j,\ k<l .$$
Its *length* is $x_{n-1} - x_0$. An integer real ruler is the same as a Golomb ruler (integers with pairwise distinct differences). Let $G_R(n)$ be the least length of a real ruler with $n$ marks (it is attained [N]) and $G_Z(n)$ the least length of a Golomb ruler with $n$ marks. Clearly $G_R(n) \le G_Z(n)$; Notik proves equality for $n \le 10$ [N], and whether $G_R(n) = G_Z(n)$ for all $n$ is open. A *counterexample* is a real ruler with $n$ marks and length $< G_Z(n)$.

The *indexed distances* of a ruler are the numbers $D_{ij} = x_j - x_i$, $i < j$. The *chamber* of a Golomb ruler $Y$ is the set of real rulers with $n$ marks whose indexed distances are in the same strict order as those of $Y$.

It is convenient to work with finite sets indexed formally. For a finite index set $I$ and real numbers $(x_i)_{i \in I}$ the *formal sums* are $x_i + x_j$ for unordered pairs $\{i, j\}$ with $i = j$ allowed.

**Lemma 1.1 (sum form).** The numbers $(x_i)_{i \in I}$, $|I| = n$, form a real ruler (after sorting) if and only if any two formal sums belonging to different multisets $\{i,j\} \ne \{k,l\}$ differ by at least $1$.

This is stated in [N]; we include the short proof.

*Proof.* Suppose the sums condition holds. Comparing $\{i,i\}$ with $\{i,j\}$ gives $|x_i - x_j| \ge 1$, so the $x_i$ are distinct and at least $1$ apart; sort them as $x_0 < \dots < x_{n-1}$. For pairs $(i,j) \ne (k,l)$ with $i < j$, $k < l$, we have $D_{ij} - D_{kl} = (x_j + x_k) - (x_i + x_l)$, and $\{j,k\} = \{i,l\}$ would force $j = l$, $k = i$; so the two multisets differ and $|D_{ij} - D_{kl}| \ge 1$.
Conversely let $x_0 < \dots < x_{n-1}$ be a real ruler and $\{i,j\} \ne \{k,l\}$. If the multisets share an element, the difference of the sums is $\pm(x_a - x_b)$ with $a \ne b$, of absolute value at least $1$. Otherwise write the difference as $(x_i - x_k) - (x_l - x_j)$. If $x_i - x_k$ and $x_l - x_j$ have the same sign, this is, up to sign, the difference of the distances of the two distinct pairs $\{i,k\}$ and $\{j,l\}$, so it has absolute value at least $1$. If they have opposite signs, its absolute value is $|x_i - x_k| + |x_l - x_j| \ge 2$. ∎

For integers, Lemma 1.1 says that a set is a Golomb ruler if and only if its formal sums are pairwise distinct (the Sidon property).

For $q \ge 1$ write $\Gamma_q = \frac1q \mathbb{Z}$.

## Section 2. Rank-one reduction

**Theorem 2.1.** Let $X = \{a_i + c_i\theta : i \in I\}$ be a real ruler with $n$ marks, where $a_i, c_i \in \mathbb{Z}$, $\theta \in \mathbb{R}$, and $C = \max_i c_i - \min_i c_i \ge 1$. Put $X(u) = \{a_i + c_i u\}$. Then there is a rational $u^*$ such that $X(u^*)$ is a real ruler with $n$ marks, $\operatorname{len} X(u^*) \le \operatorname{len} X$, and $u^* \in \Gamma_m$ for some integer $1 \le m \le 2C$; in particular $X(u^*) \subset \Gamma_m$.

*Proof.* For multisets $\pi = \{i,j\} \ne \pi' = \{k,l\}$ the difference of the formal sums of $X(u)$ is $f_{\pi\pi'}(u) = K + mu$ with $K = a_i + a_j - a_k - a_l \in \mathbb{Z}$ and $m = c_i + c_j - c_k - c_l \in \mathbb{Z}$, $|m| \le 2C$. By Lemma 1.1, $|f_{\pi\pi'}(\theta)| \ge 1$ for all such pairs. Let $\sigma_{\pi\pi'} = \operatorname{sign} f_{\pi\pi'}(\theta)$ and
$$J = \{u \in \mathbb{R} : \sigma_{\pi\pi'} f_{\pi\pi'}(u) \ge 1 \text{ for all } \pi \ne \pi'\}.$$
$J$ is an intersection of closed half-lines and of sets that are $\mathbb{R}$ (constraints with $m = 0$, which hold at $\theta$ and hence everywhere), so $J$ is a closed interval containing $\theta$, and $X(u)$ is a real ruler for every $u \in J$ by Lemma 1.1.

The constraints for $\{i,i\}$ versus $\{i,j\}$ say $\sigma\,(x_i(u) - x_j(u)) \ge 1$, so on $J$ no two marks cross; the indices of the smallest and largest marks are constant, and $\operatorname{len} X(u)$ is an affine function of $u$ on $J$. Since $c$ is not constant, some such constraint has $c_i \ne c_j$ and bounds $J$ on one side, so $J \neq \mathbb{R}$. Lengths of real rulers are positive, so if the length has negative (positive) slope, $J$ is bounded above (below). Let $u^*$ be an endpoint of $J$ in a direction in which the length does not increase (if the slope is $0$, any endpoint). Then $\operatorname{len} X(u^*) \le \operatorname{len} X(\theta)$, and some constraint with $m \ne 0$ is tight at $u^*$: $K + mu^* = \pm 1$, so $u^* = (\pm 1 - K)/m \in \Gamma_{|m|}$ with $1 \le |m| \le 2C$. ∎

**Corollary 2.2.** If a counterexample lies in $\alpha + \mathbb{Z} + \mathbb{Z}\theta$ for some $\alpha, \theta \in \mathbb{R}$, with integer coefficients of $\theta$ spanning a range $C \ge 1$, then there is a counterexample contained in $\Gamma_m$ for some $1 \le m \le 2C$. ∎ (Translate by $-\alpha$ and apply Theorem 2.1.)

## Section 3. The two-coset lemma

**Theorem 3.1.** Let $q \ge 1$, let $A, B \subset \Gamma_q$ be finite, and let $X_u = A \cup (B + u)$, indexed formally by the disjoint union of $A$ and $B$. Suppose $X_\theta$ is a real ruler for some $0 < \theta < 1/q$. Then:

1. $X_{1/(2q)}$ is a real ruler.
2. If $\theta < 1/(2q)$, then $X_0$ is a real ruler; if $\theta > 1/(2q)$, then $X_{1/q}$ is a real ruler.
3. $u \mapsto \operatorname{len} X_u$ is affine on $[0, 1/q]$ with slope in $\{-1, 0, 1\}$.

Consequently, if $\theta \ne 1/(2q)$, then either $X_0$ or $X_{1/q}$ (both contained in $\Gamma_q$) is a real ruler of length at most $\operatorname{len} X_\theta$, or $X_{1/(2q)}$ is a real ruler of length strictly less than $\operatorname{len} X_\theta$.

*Proof.* The formal sums of $X_u$ have the form $\gamma + eu$ with $\gamma \in \Gamma_q$ and $e \in \{0,1,2\}$ the number of $B$-indices in the pair. The difference of two formal sums is $\delta + e u$ with $\delta \in \Gamma_q$ and $e \in \{0, \pm1, \pm2\}$; by Lemma 1.1 we must show $|\delta + eu| \ge 1$ at the relevant $u$. For $e = 0$ this does not depend on $u$.

*$|e| = 1$.* The condition fails exactly on an open interval $(c - 1, c + 1)$ with $c \in \Gamma_q$. It does not contain $\theta \in (0, 1/q)$. If $c + 1 \le \theta$, then $c + 1 \in \Gamma_q$ and $c + 1 < 1/q$ force $c + 1 \le 0$; if $c - 1 \ge \theta$, then $c - 1 > 0$ forces $c - 1 \ge 1/q$. Either way the interval misses $[0, 1/q]$.

*$|e| = 2$.* The condition fails exactly on $(c - \frac12, c + \frac12)$ with $c = k/(2q)$, $k \in \mathbb{Z}$. If $c + \frac12 \le \theta$, then $(k+q)/(2q) < 2/(2q)$, so $k + q \le 1$ and $c + \frac12 \le 1/(2q)$; if moreover $\theta < 1/(2q)$, then $k + q \le 0$ and $c + \frac12 \le 0$. If $c - \frac12 \ge \theta$, then $k - q \ge 1$ and $c - \frac12 \ge 1/(2q)$; if moreover $\theta > 1/(2q)$, then $k - q \ge 2$ and $c - \frac12 \ge 1/q$.

So every forbidden interval misses $1/(2q)$, which proves (1); if $\theta < 1/(2q)$ every forbidden interval misses $0$, and if $\theta > 1/(2q)$ every forbidden interval misses $1/q$, which proves (2).

For (3) we may assume $A, B \ne \emptyset$. Since $\max A - \max B \in \Gamma_q$, either $\max A - \max B \ge 1/q$ and $\max X_u = \max A$ for all $u \in [0, 1/q]$, or $\max A - \max B \le 0$ and $\max X_u = \max B + u$ for all such $u$. The same holds for the minimum.

For the last statement, suppose $\theta < 1/(2q)$ (the other case is symmetric). If the slope in (3) is $\ge 0$, then $\operatorname{len} X_0 \le \operatorname{len} X_\theta$; if it is $-1$, then $\operatorname{len} X_{1/(2q)} < \operatorname{len} X_\theta$ since $1/(2q) > \theta$. ∎

For $q = 1$ and $A, B \subset \mathbb{Z}$, the rulers $X_0 = A \cup B$ and $X_1 = A \cup (B+1)$ are the roundings $\lfloor X_\theta + t \rfloor$ for $t \in [0, 1 - \theta)$ and $t \in [1 - \theta, 1)$ respectively.

**Corollary 3.2 (two residues).**

1. If a counterexample has its marks in two cosets $\alpha + \mathbb{Z}$ and $\alpha + \theta + \mathbb{Z}$ with $\theta \notin \frac12\mathbb{Z}$, then there is a strictly shorter counterexample of the form $\alpha + (A \cup (B + \frac12))$ with $A, B \subset \mathbb{Z}$ and $B \ne \emptyset$.
2. If $G_R(n) < G_Z(n)$, then every real ruler of length $G_R(n)$ whose marks lie in exactly two cosets of $\mathbb{Z}$ is a translate of a half-integral ruler (its two cosets differ by $\frac12 + \mathbb{Z}$).
3. More generally, if a counterexample lies in $\alpha + (\Gamma_q \cup (\Gamma_q + \theta))$ with $\theta \notin \Gamma_{2q}$, then there is a counterexample in $\alpha + \Gamma_q$ or a strictly shorter one in $\alpha + \Gamma_{2q}$.

*Proof.* (1) Translate by $-\alpha$ and replace $\theta$ by its fractional part, which lies in $(0,1) \setminus \{\frac12\}$; write the marks as $A \cup (B + \theta)$ with $A, B \subset \mathbb{Z}$ nonempty. Apply Theorem 3.1 with $q = 1$. The ruler $X_0$ or $X_1$ is integral, hence a Golomb ruler, so it cannot have length $< G_Z(n)$. Hence the second alternative holds: $X_{1/2}$ is a real ruler strictly shorter than the counterexample. (2) follows from (1) by minimality of $G_R(n)$. (3) is the same argument with general $q$, after translating and reducing $\theta$ modulo $1/q$ into $(0, 1/q) \setminus \{1/(2q)\}$. ∎

## Section 4. Rounding

For a real ruler $X$ and $t \in \mathbb{R}$ let $Y_t = \{\lfloor x + t \rfloor : x \in X\}$, indexed like $X$.

**Lemma 4.1 (rounding).** Let $X$ be a real ruler with $n$ marks and length $L$. If $Y_t$ is a Golomb ruler with $n$ marks, then $X$ lies in the chamber of $Y_t$ and $\operatorname{len} Y_t \le \lceil L \rceil$. Consequently, if $X$ is a counterexample, then $Y_t$ is an optimal Golomb ruler (of length $G_Z(n)$) whose chamber contains a real ruler shorter than $G_Z(n)$.

*Proof.* For $x < x'$ with $d = x' - x$ we have $\lfloor x'+t \rfloor - \lfloor x+t \rfloor \in \{\lfloor d \rfloor, \lceil d \rceil\}$. In particular rounded distances are $\ge 1$, so the rounded marks are in the same order as the marks of $X$, and $\operatorname{len} Y_t \le \lceil L \rceil$. If two indexed distances of $X$ satisfy $e \ge d + 1$, the rounded value of $e$ is at least $\lfloor e \rfloor \ge \lfloor d \rfloor + 1 \ge \lceil d \rceil$, which is at least the rounded value of $d$. So the rounded distances are weakly ordered as the distances of $X$; since they are pairwise distinct ($Y_t$ is Golomb), they are strictly ordered in the same way, i.e. $X$ lies in the chamber of $Y_t$. If $L < G_Z(n)$, then $\lceil L \rceil \le G_Z(n) \le \operatorname{len} Y_t \le \lceil L \rceil$. ∎

**Corollary 4.2 (short arc).** If the fractional parts of the marks of a counterexample $X$ lie in a closed arc of $\mathbb{R}/\mathbb{Z}$ of length $w < \frac12$, then some $Y_t$ is a Golomb ruler; hence $X$ lies in the chamber of an optimal Golomb ruler.

*Proof.* Choose $t$ so that every $x + t$ has fractional part in $[0, w]$. Then each formal sum of $Y_t$ equals the corresponding formal sum of $X + t$ minus a number in $[0, 2w]$, so two formal sums of $Y_t$ differ from the corresponding difference for $X$ by less than $2w < 1$ in absolute value. By Lemma 1.1 the differences for $X$ are at least $1$ in absolute value, so the integer differences for $Y_t$ are nonzero, and $Y_t$ is a Golomb ruler by Lemma 1.1. Apply Lemma 4.1. ∎

## Section 5. Half-integral rulers

**Lemma 5.1.** Let $A, B \subset \mathbb{Z}$ be finite and $X = A \cup (B + \frac12)$ (formally indexed). Write $S \hat{+} S$ for the multiset of formal sums of $S$. Then $X$ is a real ruler if and only if

* **(R1)** each of $A \hat+ A$, $B \hat+ B$ and $A + B$ consists of pairwise distinct formal sums;
* **(R2)** $(A \hat+ A) \cap (B \hat+ B + 1) = \emptyset$;
* **(R3)** $A + B$ is disjoint from $A \hat+ A$, $A \hat+ A - 1$, $B \hat+ B$ and $B \hat+ B + 1$.

*Proof.* The formal sums of $X$ are $A \hat+ A$ and $B \hat+ B + 1$ (integers) and $A + B + \frac12$. Two integers are at least $1$ apart iff they differ, which gives (R1) for the first two families and (R2). Two elements of $A + B + \frac12$ are at least $1$ apart iff distinct, which is (R1) for $A + B$. Finally, for an integer $s$, $|a + b + \frac12 - s| \ge 1$ iff $a + b - s \notin \{0, -1\}$; with $s$ ranging over $A \hat+ A$ and $B \hat+ B + 1$ this is (R3). Apply Lemma 1.1. ∎

**Corollary 5.2.** Let $X = A \cup (B + \frac12)$ be a real ruler with $A, B \subset \mathbb{Z}$. Then $A \cup B$ is a Golomb ruler (with $n$ marks) if and only if $(A \hat+ A) \cap (B \hat+ B) = \emptyset$, and $A \cup (B+1)$ is a Golomb ruler if and only if $(A \hat+ A) \cap (B \hat+ B + 2) = \emptyset$.

Consequently, if $\alpha + X$ is a counterexample, then

* either $(A \hat+ A) \cap (B \hat+ B) \neq \emptyset$, or $A \cup B$ is an optimal Golomb ruler whose chamber contains $X$; and
* either $(A \hat+ A) \cap (B \hat+ B + 2) \neq \emptyset$, or $A \cup (B+1)$ is an optimal Golomb ruler whose chamber contains $X$.

*Proof.* The formal sums of $A \cup B$ are $A \hat+ A$, $B \hat+ B$, $A + B$. By (R1) each family has distinct sums, and by (R3) $A + B$ meets neither of the other two. So the only possible coincidences are between $A \hat+ A$ and $B \hat+ B$. For $A \cup (B+1)$ the formal sums are $A \hat+ A$, $B \hat+ B + 2$ and $A + B + 1$, and (R3) (with $A \hat+ A - 1$ and $B \hat+ B + 1$) shows that $A + B + 1$ meets neither of the other two. Golomb rulers are characterised by distinct formal sums (Lemma 1.1).
For the consequence: $A \cup B = \lfloor X + t \rfloor$ for $t \in [0, \frac12)$, and $A \cup (B+1) = \lfloor X + t \rfloor$ for $t \in [\frac12, 1)$; apply Lemma 4.1 (translation by $\alpha$ changes nothing). ∎

Combining Corollary 3.2 with Corollary 5.2: if some counterexample has its marks in two cosets of $\mathbb{Z}$, then there is a half-integral counterexample $A \cup (B + \frac12)$ for which each of the two roundings $A \cup B$, $A \cup (B+1)$ either has a coincidence of formal sums of the stated form or is an optimal Golomb ruler that is not the shortest point of its own chamber.

## References

* [N] E. Notik, *Golomb rulers with real marks: the real and integer optima agree up to ten marks*, arXiv:2611.22656 (Definition 1; existence of shortest real rulers; the sum formulation).
