# Many strict majorities in large union-closed families of bounded average coheight

Let $\mathcal F$ be a nonempty finite union-closed family of finite sets, $m=|\mathcal F|$, $U=\bigcup\mathcal F$, and $X$ a uniform member. The empty set is allowed. Define

$$
 c(A)=\max\{r:A=A_0\subsetneq A_1\subsetneq\cdots\subsetneq A_r=U,\ A_j\in\mathcal F\},
 \qquad d=\mathbb E c(X).
$$

**Theorem.** Fix any real $D\ge 0$, integer $k\ge1$ and real $L\ge0$. If $d\le D$ and $m$ is sufficiently large in terms of $D,k,L$, at least $k$ distinct elements each belong to **more** than
$$
 m\left(\frac12+\frac{L}{\log m}\right)
$$
members. In fact the entropy of the trace on all such elements tends to infinity uniformly as $m$ grows. Logs are natural.

In particular this proves Frankl's assertion for sufficiently large families at **every fixed height**, even with repetitions of incidence columns allowed. The bound is a tower and gives no claim for arbitrary sizes at each height. For context see [Gilmer on the independent-union entropy method](https://arxiv.org/abs/2211.09055), [Das and Wu on the $k$th frequency](https://arxiv.org/abs/2412.03862), and [Tian on exact low heights](https://arxiv.org/abs/2608.25147).

The proof uses two facts about one observation process. During a scan of a member, every genuinely undecided negative answer moves the largest compatible member strictly down. And a union of two different members near the top lies closer to the top than the farther of the two. The first fact controls an entropy loss. The second forces a loss too large for that budget.

## 1. How much entropy can union destroy?

Order $U$ arbitrarily. Let $X_i$ be the membership bit at position $i$, and put
$$
 a_i=\Pr(X_i=0\mid X_{<i}),\quad p_i=\Pr(X_i=1),\quad
 H_i=H(X_i\mid X_{<i}),\quad r_i=\mathbb E[a_i\,\mathbf 1_{\{a_i<1\}}].
$$

For each prefix realized by $X$, the compatible members have a largest member, their union, since all the prescribed bits are preserved by union. These maxima form a descending chain from $U$ to $X$. If the next bit is zero but a one was possible, the current maximum has a one and the next maximum has a zero. Thus, path by path, at most $c(X)$ such answers occur. In particular
$$
 \sum_i r_i\le d,\qquad \sum_i r_i^2\le d. \tag{1}
$$

Let $Y$ be an independent copy of $X$ and $Z=X\cup Y$. For binary entropy $h$ we use
$$
 b h(a)+a h(b)-h(ab)
 =ab\sum_{j\ge1}\frac{(1-a^j)(1-b^j)}{j(j+1)}
 \le ab\,\mathbf 1_{\{a<1,\ b<1\}}. \tag{2}
$$
Indeed the terms involving $\log a,\log b$ cancel, and
$-(1-t)\log(1-t)=t-\sum_{j\ge1}t^{j+1}/(j(j+1))$.
Endpoints follow by continuity in the identity. Exact vanishing at a forced omission matters here.

Conditioning on the two input prefixes gives at least as much information as conditioning on the union prefix. Given both prefixes, the conditional probability of a zero in the union is $a_i b_i$ with $b_i$ the independent copy of $a_i$ for $Y$. By the chain rule and (2),
$$
 H(Z)\ge\sum_i\mathbb E h(a_i b_i)
 \ge \sum_i 2(1-p_i)H_i-\sum_i r_i^2 .
$$
Write $P$ for the law of $Z$ and $Q$ for the uniform law on $\mathcal F$. Union closure and $\sum H_i=\log m$ give the bound
$$
 D_{\rm KL}(P\Vert Q)=\log m-H(Z)
 \le \sum_i r_i^2 +\sum_i(2p_i-1)H_i . \tag{3}
$$

For $m>1$, put $J=\{i:p_i>1/2+L/\log m\}$. The terms outside $J$ contribute at most $2L$. For the others, conditioning only on earlier bits in $J$ can only increase each $H_i$. Consequently
$$
 D_{\rm KL}(P\Vert Q)\le d+2L+H(X\cap J). \tag{4}
$$
Thus many identical copies of a single popular column cannot account for a large deficit.

## 2. A lower bound forced by the top layers

Let $A_s=\{A:c(A)\le s\}$ and $\alpha_s=Q(A_s)$. For $s\ge1$, two distinct members of $A_s$ have union in $A_{s-1}$. Indeed their union strictly contains at least one of them. Hence
$$
 P(A_{s-1})\ge \alpha_s^2-\alpha_s/m. \tag{5}
$$
For any event $A$ of positive uniform mass, grouping the terms of relative entropy inside and outside $A$ by the log-sum inequality gives
$$
 D_{\rm KL}(P\Vert Q)\ge P(A)\log(1/Q(A))-\log 2.
$$
This uses the upper bound $\log 2$ on binary entropy and drops the nonnegative term involving $\log(1/Q(A^c))$, with the usual endpoint convention.

Suppose $d\le D$ and $H(X\cap J)\le B$ for some $B\ge0$. Define
$$
 s_*=\lceil 2D\rceil,\quad C=D+2L+B+\log 2,\quad
 t_0=\tfrac12,\qquad t_{j+1}=\exp(-2C/t_j^2).
$$
Then
$$
                         m\le 2/t_{s_*}. \tag{6}
$$

To prove this, suppose $m>2/t_{s_*}$. The $t_j$ decrease, and $\alpha_{s_*}\ge1/2$ since $\Pr(c(X)>s_*)\le D/(s_*+1)$. Inductively if $\alpha_s\ge t_j$ for $s=s_*-j\ge1$, then $\alpha_s>2/m$ and (5) gives $P(A_{s-1})\ge t_j^2/2$. By (4) and the event inequality, $\alpha_{s-1}\ge\exp(-2C/t_j^2)=t_{j+1}$. This ends at $\alpha_0\ge t_{s_*}$. But the unique member of coheight zero is $U$, so $\alpha_0=1/m$, a contradiction.

Taking $B=(k-1)\log 2$ proves the frequency conclusion, since at most $k-1$ bits would have entropy at most $B$. Taking arbitrary fixed $B$ proves the trace conclusion. In particular the $k$th largest frequency fraction exceeds $1/2$ by $\omega(1/\log m)$ for bounded average coheight as $m\to\infty$. $\square$

## 3. A version using only part of the family

There is a sharper sufficient test when unusually long chains inflate $d$. For **any** order of the coordinates suppose $\sum r_i^2\le R$ and at least a fraction $\beta>0$ of members have coheight at most $s$. In the recursion take $t_0=\beta$, $C=R+2L+B+\log 2$ and run $s$ steps. If $m>2/t_s$ then $H(X\cap J)>B$. Indeed (3) gives exactly the required upper bound after replacing $d$ by $R$, and the induction starts with the given fraction. This formulation permits a direct test using conditional omissions, with no estimate of the maximum chain length.

For example, bounded average coheight already permits arbitrarily long chains. On an $n$-point set take the top, all $n$ complements of singletons, and a chain of sets obtained by deleting the first $2,3,\ldots,\lfloor\sqrt n\rfloor$ points. Unions with a complement of a singleton give that complement or the top. The single-deletion members have coheight one, and the extra members contribute at most $O(n)$ to the sum of coheights. The same distinction holds for arbitrarily large $n$.
