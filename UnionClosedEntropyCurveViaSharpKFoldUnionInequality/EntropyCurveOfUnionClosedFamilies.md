# The residual entropy curve of union-closed families: exact values and the small-frequency limit

We use the notation of [Sharp k-fold union inequality](SharpKFoldUnionInequality.md): $h$ is the binary entropy
in nats, $x^*_k$ is the root in $(0,1)$ of $x^k + x = 1$, $\alpha_k = (x^*_k)^{k-1}$, and
$c_k(x_0) = x_0^{k-1}\psi_k(\max\{x_0,x^*_k\})$ with $\psi_k(x) = h(x^k)/(x^{k-1}h(x))$.

## Section 1. The curve

An *alphabet* is a nonempty finite union-closed family $S$ of subsets of a finite set $V$. For a probability law
$P$ on $S$ and $i \in V$ put $p_i(P) = P(\{A \in S : i \in A\})$. Following *The residual entropy curve of
union-closed families* (Hexagon 2612.07043), for $0 < u < 1$ define
$$E(u) = \sup\Big\{ \frac{H(P)}{\log |S|} \;:\; S \text{ an alphabet},\ |S|\ge 2,\ P \text{ a law on } S,\ p_i(P) \le u \text{ for all } i \Big\}.$$
Here $H(P)$ is the Shannon entropy in nats, and members of $S$ of probability zero still count in $|S|$.

Two elementary facts:

* $E$ is nondecreasing, because the set over which the supremum is taken grows with $u$; and $E(u) \le 1$,
  because $H(P) \le \log|S|$.
* *One-bit lower bound.* The alphabet $S = \{\emptyset, \{1\}\}$ with $P(\{1\}) = u$ gives
  $$E(u) \ge \frac{h(u)}{\log 2} \qquad (0<u<1). \tag{1}$$

The paper cited above proves $h(u)/\log 2 \le E(u) \le \min\{1, \alpha_k (1-u)^{1-k}\}$ for each $k \ge 2$, so
that the ratio $E(u)/(u\log(1/u))$ stays between $1/\log 2$ and $e + o(1)$ as $u \to 0$. In its closing section
it asks whether the one-bit bound (1) is an equality on $(0,1/2)$ (this would imply Frankl's union-closed sets
conjecture), and for the value of $\lim_{u\to0} E(u)/(u\log(1/u))$. We answer the second question and settle the
first at an infinite sequence of points accumulating at $0$.

## Section 2. The upper bound

**Theorem 3.** For every $0 < u < 1$ and every integer $k \ge 2$,
$$E(u) \le \frac{1}{c_k(1-u)} = \begin{cases} \dfrac{h(u)}{h((1-u)^k)}, & \text{if } (1-u)^k \ge u,\\[8pt]
\alpha_k\,(1-u)^{1-k}, & \text{if } (1-u)^k \le u. \end{cases}$$

*Proof.* Let $S$ be an alphabet with $|S|\ge2$ and $P$ a law on $S$ with $p_i(P) \le u$ for all $i$. Let $A$ have
law $P$ and let $A_1,\dots,A_k$ be independent copies. Since $S$ is union-closed, $A_1\cup\cdots\cup A_k \in S$,
so $H(A_1\cup\cdots\cup A_k) \le \log|S|$. Theorem 2 of the companion file gives
$H(A_1\cup\cdots\cup A_k) \ge c_k(1-u) H(P)$. Hence $H(P)/\log|S| \le 1/c_k(1-u)$. The two expressions follow
from the definition of $c_k$, using $h(1-u) = h(u)$ and the fact that $(1-u)^k \ge u$ is equivalent to
$1-u \ge x^*_k$. ∎

So $E(u) \le \min_{k\ge2} 1/c_k(1-u)$. In the range $(1-u)^k \le u$ this recovers the bound of the cited paper,
and in the range $(1-u)^k > u$ it is strictly smaller than that bound, by Lemma 2 of the companion file.

**Remark 3.** By the sharpness part of Theorem 2, no better constant than $c_k(1-u)$ can be obtained from an
inequality of the form $H(A_1\cup\cdots\cup A_k) \ge c\,H(A)$ valid for all random sets with frequencies at most
$u$. Improving Theorem 3 therefore requires using union-closure beyond the single step
$H(A_1\cup\cdots\cup A_k)\le\log|S|$, or a different coupling of the samples.

## Section 3. Exact values

**Corollary 4.** For every integer $k \ge 1$ and $u_k := 1 - 2^{-1/k}$,
$$E(u_k) = \frac{h(u_k)}{\log 2}.$$
The points $u_1 = 1/2 > u_2 > u_3 > \cdots$ decrease to $0$, and $u_k \sim (\log 2)/k$.

*Proof.* For $k = 1$, $u_1 = 1/2$ and both sides equal $1$ by (1) and $E \le 1$. For $k \ge 2$ we have
$(1-u_k)^k = 1/2 \ge u_k$, so Theorem 3 gives $E(u_k) \le h(u_k)/h(1/2) = h(u_k)/\log 2$. The reverse inequality
is (1). ∎

At these points the one-bit alphabet is optimal. So is the full cube $2^{\{1,\dots,n\}}$ with independent
coordinates of probability $u_k$, which has $H(P)/\log|S| = n\,h(u_k)/(n\log 2)$.

## Section 4. An explicit second-order bound and the limit

**Corollary 5.** For $0 < u \le u_2 = 1 - 2^{-1/2}$,
$$\frac{h(u)}{\log 2} \;\le\; E(u) \;\le\; \frac{h(u)}{\log 2 - \dfrac{u^2}{2(1-2u)}} .$$
For $u_2 < u < 1/2$ the right-hand side, whenever its denominator is positive, is at least $1$, so the
displayed upper bound holds trivially there as well.

*Proof.* Let $0 < u \le u_2$ and let $k = \lfloor \log 2/(-\log(1-u)) \rfloor$. Then $(1-u)^k \ge 1/2$ and
$(1-u)^{k+1} < 1/2$; since $u \le u_2$ means $(1-u)^2 \ge 1/2$, we have $k \ge 2$. Write $(1-u)^k = \tfrac12 + \delta$.
Then $\delta \ge 0$, and $(\tfrac12+\delta)(1-u) < \tfrac12$ gives $\delta < \dfrac{u}{2(1-u)}$. Also
$(1-u)^k \ge 1/2 > u$, so Theorem 3 applies: $E(u) \le h(u)/h(\tfrac12 + \delta)$.

For $0 \le a < 1$, expanding $(1+a)\log(1+a) + (1-a)\log(1-a) = \sum_{n\ge1} \frac{2a^{2n}}{2n(2n-1)}$ gives
$$h\Big(\frac{1+a}{2}\Big) = \log 2 - \sum_{n\ge1}\frac{a^{2n}}{2n(2n-1)} \;\ge\; \log 2 - \frac12\sum_{n\ge1}a^{2n}
= \log 2 - \frac{a^2}{2(1-a^2)}. \tag{2}$$
Apply this with $a = 2\delta < u/(1-u) < 1$. Since $a \mapsto a^2/(1-a^2)$ is increasing on $[0,1)$,
$$\frac{a^2}{1-a^2} \le \frac{u^2/(1-u)^2}{1 - u^2/(1-u)^2} = \frac{u^2}{(1-u)^2 - u^2} = \frac{u^2}{1-2u}.$$
Hence $h(\tfrac12+\delta) \ge \log 2 - \frac{u^2}{2(1-2u)}$. This is positive: $u \le u_2 < 3/10$ and
$1 - 2u \ge \sqrt2 - 1 > 2/5$ give $\frac{u^2}{2(1-2u)} < \frac{9/100}{4/5} < \frac12 < \log 2$. This proves the
upper bound for $u \le u_2$.

For $u_2 < u < 1/2$, apply (2) with $a = 1 - 2u$, noting $1 - a^2 = 4u(1-u)$:
$h(u) \ge \log 2 - \frac{(1-2u)^2}{8u(1-u)}$. Now $\frac{(1-2u)^2}{8u(1-u)} \le \frac{u^2}{2(1-2u)}$ is equivalent
to $(1-2u)^3 \le 4u^3(1-u)$. At $u = u_2$ both sides equal $(\sqrt2-1)^3$: indeed $1 - 2u_2 = \sqrt2 - 1$,
$u_2 = (\sqrt2-1)/\sqrt2$ and $1 - u_2 = 1/\sqrt2$, so $4u_2^3(1-u_2) = 4(\sqrt2-1)^3/(2\sqrt2\cdot\sqrt2) = (\sqrt2-1)^3$.
On $[u_2, 1/2)$ the left side decreases and the right side increases (its derivative is $4u^2(3-4u) > 0$).
Hence $h(u) \ge \log 2 - \frac{u^2}{2(1-2u)}$ there, and the right-hand side of the corollary is $\ge 1 \ge E(u)$
whenever its denominator is positive. ∎

**Corollary 6.** 
$$\lim_{u \to 0^+} \frac{E(u)}{u \log(1/u)} = \frac{1}{\log 2}.$$
More precisely, for $0 < u \le u_2$,
$$0 \le E(u) - \frac{h(u)}{\log 2} \le \frac{h(u)}{\log 2}\cdot\frac{\varepsilon(u)}{1 - \varepsilon(u)},
\qquad \varepsilon(u) = \frac{u^2}{2(1-2u)\log 2},$$
so $E(u) = \frac{h(u)}{\log 2}\big(1 + O(u^2)\big) = \frac{u\log(1/u) + u - u^2/2}{\log 2} + O\big(u^3\log(1/u)\big)$.

*Proof.* Corollary 5 can be written as $h(u)/\log2 \le E(u) \le (h(u)/\log 2)/(1-\varepsilon(u))$, which gives the
displayed estimate, and $\varepsilon(u) = O(u^2)$. Since
$h(u) = u\log(1/u) + (1-u)\big(u + u^2/2 + O(u^3)\big) = u\log(1/u) + u - u^2/2 + O(u^3)$, we have
$h(u)/(u\log(1/u)) \to 1$, and the limit follows. ∎

Thus the upper constant $e$ in the asymptotic bound of the cited paper can be replaced by $1/\log 2$, which is
the lower constant: the one-bit bound is asymptotically exact, with relative error $O(u^2)$.

## Section 5. A consequence for finite union-closed families

For a finite union-closed family $\mathcal F$ of subsets of $V$ with $|\mathcal F| = m \ge 2$, let $Y$ be uniform on
$\mathcal F$, let $q_i = \Pr(i \in Y)$ be the frequency of $i$, and for $0<u<1$ let $L_u = \{ i \in V : q_i \le u\}$.
The quantity $H(Y \mid Y \cap L_u)$ is the entropy that remains after all coordinates of frequency at most $u$ are
revealed.

**Corollary 7.** For every such $\mathcal F$, every $0<u<1$ and every $k \ge 2$,
$$H(Y \mid Y\cap L_u) \;\ge\; \big(1 - E(u)\big)\log m \;\ge\; \Big(1 - \frac{1}{c_k(1-u)}\Big)\log m .$$
In particular $H(Y \mid Y\cap L_{u_k}) \ge \big(1 - h(u_k)/\log 2\big)\log m$ for every $k\ge1$, and
$H(Y \mid Y \cap L_u) \ge \Big(1 - \dfrac{h(u)}{\log 2 - u^2/(2(1-2u))}\Big)\log m$ for $0<u\le u_2$.

*Proof.* The family $S = \{A \cap L_u : A \in \mathcal F\}$ is union-closed, since
$(A\cap L_u)\cup(B\cap L_u) = (A\cup B)\cap L_u$, and $|S| \le m$. The random set $Y \cap L_u$ takes values in $S$
and contains each $i \in L_u$ with probability $q_i \le u$ (and no element outside $L_u$). If $|S| \ge 2$, the
definition of $E$ gives $H(Y\cap L_u) \le E(u)\log|S| \le E(u)\log m$; if $|S|=1$, then $H(Y\cap L_u) = 0$.
Since $Y\cap L_u$ is a function of $Y$, $H(Y\mid Y\cap L_u) = H(Y) - H(Y\cap L_u) \ge (1-E(u))\log m$. The
remaining inequalities follow from Theorem 3 and Corollaries 4 and 5. ∎

## References

*The residual entropy curve of union-closed families* (Hexagon 2612.07043).

W. Sawin, *An improved lower bound for the union-closed sets conjecture*, arXiv:2211.11504 (v3, 2023).
