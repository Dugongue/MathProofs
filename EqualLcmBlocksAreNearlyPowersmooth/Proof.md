# Disjoint blocks with equal least common multiple: separation, alignment and smoothness

## 1. Setting and notation

For integers $x \ge 0$ and $k \ge 1$ let
$$ I_x = \{x+1, \dots, x+k\}, \qquad P(x) = \prod_{z \in I_x} z, \qquad M(x,k) = \operatorname{lcm} I_x . $$
Erdős asked (Erdős Problem #677; Guy [Guy04, B35]) whether $M(n,k) \ne M(m,k)$ whenever $m \ge n + k$. For $k \le 2$ this is trivial, since $n+1$ and $(n+1)(n+2)$ are strictly increasing in $n$.

Throughout, $(n,m,k)$ denotes a **counterexample**: integers with $k \ge 3$, $n \ge 0$, $m \ge n + k$ and
$$ L := M(n,k) = M(m,k). $$
We write $K = (k-1)!$, $\Lambda_N = \operatorname{lcm}(1,\dots,N)$, $\delta = m - n$, and
$$ J = \left[\frac{m+1}{n+k}, \frac{m+k}{n+1}\right], \qquad |J| = \frac{(k-1)(m+n+k+1)}{(n+1)(n+k)} . $$
Every ratio $y/x$ with $x \in I_n$, $y \in I_m$ lies in $J$. A pair $(x,y) \in I_n \times I_m$ is called a *cross pair*. An integer is *$B$-powersmooth* if every prime power exactly dividing it is at most $B$.

We use two explicit prime estimates:

* (Rosser–Schoenfeld [RS62, Thm. 12]) $\psi(x) < 1.03883\,x$ for all $x > 0$; hence $\Lambda_N < e^{1.03883 N}$.
* (Dusart [Dus18, Prop. 5.4]) for every real $x \ge 89693$ there is a prime $p$ with $x < p \le x\,(1 + 1/\ln^3 x)$.

## 2. Preliminaries (standard)

**Lemma 2.1 (defect).** For $x \ge 0$ and $k \ge 1$ put $D_x = P(x)/M(x,k)$. Then $D_x$ is an integer with
$$ \frac{k!}{\Lambda_k} \;\Big|\; D_x \;\Big|\; (k-1)! . $$
In particular $P(x)/(k-1)! \le M(x,k) \le P(x)\,\Lambda_k/k!$.

*Proof.* Fix a prime $p$ and let $c_j$ be the number of multiples of $p^j$ in $I_x$. Then $v_p(P(x)) = \sum_{j \ge 1} c_j$, while $v_p(M(x,k))$ is the largest $j$ with $c_j \ge 1$, which equals $\#\{j : c_j \ge 1\}$. So $v_p(D_x) = \sum_{j : c_j \ge 1}(c_j - 1)$. For $p^j \ge k$ we have $c_j \le 1$. For $p^j \le k$ we have $\lfloor k/p^j\rfloor \le c_j \le \lfloor (k-1)/p^j\rfloor + 1$. Hence
$$ v_p(k!) - \#\{j : p^j \le k\} = \sum_{p^j \le k}\Big(\Big\lfloor \frac{k}{p^j}\Big\rfloor - 1\Big) \le v_p(D_x) \le \sum_{p^j \le k-1}\Big\lfloor\frac{k-1}{p^j}\Big\rfloor = v_p((k-1)!), $$
and $\#\{j : p^j \le k\} = v_p(\Lambda_k)$. ∎

**Lemma 2.2.** In a counterexample:

1. for every prime power $q > k$, $q$ divides an element of $I_n$ if and only if it divides an element of $I_m$;
2. $I_m$ contains no prime;
3. $L \ge (m+1)^k / K$ and $m + 1 \le (k-1)(n+k)$.

*Proof.* (1) $v_p(M(x,k))$ is the largest $e$ such that $p^e$ divides an element of $I_x$, and every prime power $q \le k$ divides an element of every block of $k$ consecutive integers. (2) A prime $p \in I_m$ satisfies $p \ge m+1 > n+k \ge k$ and $p \mid L = M(n,k)$, but every element of $I_n$ is positive and smaller than $p$. (3) By Lemma 2.1, $L = M(m,k) \ge P(m)/K \ge (m+1)^k/K$. Also $L = M(n,k) \le P(n) \le (n+k)^k$, so $(m+1)^k \le K (n+k)^k \le (k-1)^{k}(n+k)^k$. ∎

## 3. Separation

**Theorem 3.1.** In a counterexample,
$$ m - n \;\ge\; 0.35386\,\sqrt{k(m+1)} \;-\; (k-1). $$
Moreover $m + 1 > (k-1)\ln^3(m+1)$ whenever $m + 1 \ge 89693$, and then
$$ m - n \;\ge\; 0.35386\,\sqrt{k(k-1)}\,\ln^{3/2}(m+1) \;-\; (k-1). $$

*Proof.* Let $p^e \,\|\, L$. Then $p^e$ divides some $x \in I_n$ and some $y \in I_m$, so $p^e \mid y - x$. Now $y - x$ lies in
$$ \Omega = \{\delta - k + 1, \dots, \delta + k - 1\}, $$
a block of $2k - 1$ consecutive positive integers (as $\delta \ge k$). Hence $L \mid \operatorname{lcm}\Omega$. Applying Lemma 2.1 to $\Omega$ (a block of length $N = 2k-1$) gives
$$ \operatorname{lcm}\Omega \le \frac{\Lambda_{2k-1}}{(2k-1)!}\prod_{z\in\Omega} z = \Lambda_{2k-1}\binom{\delta+k-1}{2k-1} \le \Lambda_{2k-1}\,\frac{(\delta+k-1)^{2k-1}}{(2k-1)!} . $$
Combining with Lemma 2.2(3) and $\Lambda_{2k-1} < e^{1.03883(2k-1)}$,
$$ (m+1)^k\,\frac{(2k-1)!}{(k-1)!} \;\le\; e^{1.03883(2k-1)}\,(\delta+k-1)^{2k-1}. $$
Since $(2k-1)!/(k-1)! = k(k+1)\cdots(2k-1) \ge k^k$, taking $(2k-1)$-th roots gives
$$ \delta + k - 1 \;\ge\; e^{-1.03883}\,(k(m+1))^{k/(2k-1)} \;\ge\; e^{-1.03883}\sqrt{k(m+1)}, $$
and $e^{-1.03883} > 0.35386$. This is the first claim.

Now let $m + 1 \ge 89693$ and suppose $(m+1)/\ln^3(m+1) \le k - 1$. Dusart's theorem with $x = m+1$ gives a prime $p$ with $m + 1 < p \le m + 1 + (m+1)/\ln^3(m+1) \le m + k$, so $p \in I_m$, contradicting Lemma 2.2(2). Hence $m+1 > (k-1)\ln^3(m+1)$, and substituting into the first claim gives the second. ∎

## 4. Alignment of large common factors

**Theorem 4.1 (single ratio).** Let
$$ Q_0 = \sqrt{\frac{(k-1)(m+n+k+1)(n+k)}{n+1}} = (n+k)\sqrt{|J|}. $$
In a counterexample, all cross pairs $(x,y)$ with $\gcd(x,y) > Q_0$ have one and the same reduced ratio $y/x = s/t$, with $s \ge 2$, and there are at most $1 + \lfloor (k-1)/s\rfloor \le \lceil k/2\rceil$ of them. Consequently:

* all but at most $\lceil k/2\rceil$ elements of $I_m$ are $Q_0$-powersmooth, and the exceptional elements of $I_m$ are multiples of $s$, so no two of them are consecutive;
* all but at most $\lceil k/2\rceil$ elements of $I_n$ are $Q_0$-powersmooth.

If $n \ge k - 2$, then $Q_0 < 2\sqrt{(k-1)(m+1)}$.

*Proof.* Let $(x_1,y_1)$ and $(x_2,y_2)$ be cross pairs with $g_i = \gcd(x_i,y_i) > Q_0$, and write $y_i/x_i = s_i/t_i$ in lowest terms, so $t_i = x_i/g_i < (n+k)/Q_0$. If $s_1/t_1 \ne s_2/t_2$, then, both lying in $J$,
$$ |J| \;\ge\; \Big|\frac{s_1}{t_1} - \frac{s_2}{t_2}\Big| \;\ge\; \frac{1}{t_1t_2} \;>\; \frac{Q_0^2}{(n+k)^2} = |J|, $$
a contradiction. So all such pairs have a common ratio $s/t$. Each of them is $(tz, sz)$ with $z = \gcd(x,y)$, and $z$ determines the pair. Since $y > x$ (as $y \ge m+1 > n+k \ge x$) we have $s > t \ge 1$, so $s \ge 2$. The numbers $sz$ are distinct multiples of $s$ in $I_m$, an interval of $k$ consecutive integers, so there are at most $1 + \lfloor (k-1)/s\rfloor \le 1 + \lfloor (k-1)/2\rfloor = \lceil k/2\rceil$ of them.

Let $y \in I_m$ and suppose $q = p^{v_p(y)} > Q_0$ for some prime $p$. Since $y \mid M(m,k) = L = M(n,k)$, some $x \in I_n$ satisfies $q \mid x$. Then $\gcd(x,y) \ge q > Q_0$, so $y = sz$ for one of the at most $\lceil k/2\rceil$ values $z$ above. The same argument with the roles of the blocks exchanged shows that a non-$Q_0$-powersmooth $x \in I_n$ equals $tz$ for one of these $z$.

Finally, $m + n + k + 1 < 2(m+1)$ because $n + k \le m$, and $(n+k)/(n+1) \le 2$ when $n \ge k-2$; hence $Q_0^2 < 4(k-1)(m+1)$. ∎

**Theorem 4.2 (height lemma).** In a counterexample, every fraction $s/t \in J$ in lowest terms satisfies
$$ m + 1 \;\le\; (k-1)^2\, e^{2.07766\,(s+t)} . $$
More precisely $L \le \Lambda_{(s+t)(k-1)}\cdot\prod_{z \in Z} z$, where $Z = \{z \ge 1 : tz \in I_n,\ sz \in I_m\}$.

*Proof.* Since $s/t \in J$ we have $s(n+k) - t(m+1) \ge 0 \ge s(n+1) - t(m+k)$. So for every cross pair $(x,y)$,
$$ sx - ty \in [\,s(n+1) - t(m+k),\; s(n+k) - t(m+1)\,], $$
an interval containing $0$ of length $(s+t)(k-1)$; hence $|sx - ty| \le (s+t)(k-1)$.

Let $p^e \,\|\, L$. Since $L$ is the lcm of $I_n$ and also of $I_m$, there are $x \in I_n$ and $y \in I_m$ with $p^e \mid x$ and $p^e \mid y$; fix such a cross pair. If $sx \ne ty$, then $p^e$ divides the nonzero integer $sx - ty$, so $p^e \le (s+t)(k-1)$ and $p^e \mid \Lambda_{(s+t)(k-1)}$. If $sx = ty$, then, as $\gcd(s,t) = 1$, $x = tz$ and $y = sz$ with $z \in Z$, and $p^e \mid \gcd(x,y) = z$. Hence every prime power exactly dividing $L$ divides $\Lambda_{(s+t)(k-1)}$ or some element of $Z$, and
$$ L \;\le\; \Lambda_{(s+t)(k-1)}\prod_{z\in Z} z . $$
Since $s > t \ge 1$, $s \ge 2$. The elements $sz$ ($z \in Z$) are distinct multiples of $s$ in $I_m$, so $a := |Z| \le 1 + \lfloor (k-1)/s\rfloor$, and each $z \le (m+k)/2 \le m+1$. With Lemma 2.2(3) and the Rosser–Schoenfeld bound,
$$ \frac{(m+1)^k}{(k-1)!} \le e^{1.03883(s+t)(k-1)}\,(m+1)^a, \qquad\text{so}\qquad (m+1)^{k-a} \le (k-1)!\; e^{1.03883(s+t)(k-1)} . $$
Now $k - a \ge k - 1 - \lfloor (k-1)/2 \rfloor \ge (k-1)/2$, and the right-hand side is at least $1$, so
$$ m+1 \le \big((k-1)!\big)^{2/(k-1)}\,e^{2.07766(s+t)} \le (k-1)^2 e^{2.07766(s+t)}. \qquad ∎ $$

**Corollary 4.3.** In a counterexample,
$$ \frac{n+k}{k-1} + \frac{k(n+k)}{n+1} \;\ge\; \frac{\ln(m+1) - 2\ln(k-1)}{2.07766}. $$
In particular $n \ge \dfrac{(k-1)\big(\ln(m+1) - 2\ln(k-1)\big)}{2.07766} - k^2(k-1) - k$, so for fixed $k$ the smaller block starts at least at height of order $k\ln m$.

*Proof.* Let $T = \lceil 1/|J| \rceil$. The closed interval $J$ has length at least $1/T$, so it contains a fraction $a/T$; write it in lowest terms as $s/t$ with $t \le T$. Since $s/t \le (m+k)/(n+1)$,
$$ s + t \le t\Big(1 + \frac{m+k}{n+1}\Big) \le \Big(\frac{1}{|J|} + 1\Big)\frac{m+n+k+1}{n+1} = \frac{n+k}{k-1} + \frac{m+n+k+1}{n+1}. $$
By Lemma 2.2(3), $m + n + k + 1 \le (k-1)(n+k) + n + k = k(n+k)$. Now apply Theorem 4.2 to $s/t$. For the last claim, use $k(n+k)/(n+1) \le k^2$ and multiply by $k - 1$. ∎

## 5. Cofactor congruence and full smoothness for huge $m$

**Theorem 5.1.** In a counterexample, let $x = n + i \in I_n$ and $y = m + j \in I_m$ ($1 \le i,j \le k$), $d = \gcd(x,y)$, and $U_i = \prod_{1 \le h \le k,\, h \ne i}(h - i)$. Then
$$ d \;\Big|\; D_n U_j\,\frac{y}{d} - D_m U_i\,\frac{x}{d} . $$
Consequently either $d \le K\sqrt{x+y}$, or $y/x = D_mU_i/(D_nU_j)$ exactly. If
$$ m + 1 > (k-1)^2 \exp(4.1554\,K^2), $$
the second alternative is impossible for every cross pair, and every element of $I_n \cup I_m$ is $K\sqrt{2(m+k)}$-powersmooth.

*Proof.* Write $P(n) = xA$ and $P(m) = yB$ with $A = \prod_{h \ne i}(n+h)$ and $B = \prod_{h\ne j}(m+h)$. Since $n \equiv -i \pmod d$, $A \equiv U_i \pmod d$; similarly $B \equiv U_j \pmod d$. From $P(n) = D_nL$ and $P(m) = D_mL$ we get $D_m\,xA = D_n\,yB$, and dividing by $d$,
$$ D_m\,\frac{x}{d}\,A = D_n\,\frac{y}{d}\,B . $$
Reducing modulo $d$ gives the stated divisibility. Call the integer on the right $E$.

If $E \ne 0$, then $d \le |E|$. By Lemma 2.1, $D_n, D_m \le K$, and $|U_i| = (i-1)!\,(k-i)! \le K$; so $|E| \le K^2 (x+y)/d$, whence $d^2 \le K^2(x+y)$.

If $E = 0$, then $y/x = D_mU_i/(D_nU_j)$, a positive fraction whose reduced form $s/t$ has $s, t \le K^2$. It lies in $J$, so Theorem 4.2 gives $m + 1 \le (k-1)^2 e^{2.07766 \cdot 2K^2} < (k-1)^2 e^{4.1554 K^2}$.

Assume now $m + 1 > (k-1)^2 e^{4.1554K^2}$, so every cross pair has $\gcd(x,y) \le K\sqrt{x+y} \le K\sqrt{2(m+k)}$ (note $x + y \le n + k + m + k \le 2(m+k)$). Let $z \in I_n \cup I_m$ and $q = p^{v_p(z)}$. Then $q \mid L$, and since $L$ is also the lcm of the other block, $q$ divides an element of the other block. Thus $q$ divides the gcd of a cross pair, and $q \le K\sqrt{2(m+k)}$. ∎

## 6. Remarks

1. The window divisibility $L \mid \operatorname{lcm}\Omega$ in Theorem 3.1 and the cofactor congruence in Theorem 5.1 are simple and have appeared in informal discussion of the problem. The explicit constants, the alignment Theorem 4.1, the height lemma 4.2 with its corollary, and the smoothness conclusion of Theorem 5.1 are, to our knowledge, new.
2. Theorem 4.2 excludes fractions of height $s + t < (\ln(m+1) - 2\ln(k-1))/2.07766$ from $J$; in the same spirit, Kapre [Kap26] excludes small-height ratios by different means. The bound here grows with $m$.
3. For each fixed $k$ there are only finitely many counterexamples; this is noted on the problem page as a consequence of the Thue–Siegel theorem, and it is ineffective. Nothing above uses it.

## References

- [Dus18] P. Dusart, Explicit estimates of some functions over primes, *Ramanujan J.* 45 (2018), 227–251.
- [Guy04] R. K. Guy, *Unsolved Problems in Number Theory*, 3rd ed., Springer, 2004, Problem B35.
- [Kap26] S. Kapre, *Separation and prime powers in disjoint blocks with equal least common multiples*, Hexagon 2612.05245.
- [RS62] J. B. Rosser and L. Schoenfeld, Approximate formulas for some functions of prime numbers, *Illinois J. Math.* 6 (1962), 64–94.
