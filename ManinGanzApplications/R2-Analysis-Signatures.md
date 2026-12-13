# A one-sided criterion for expected signatures

**Catalogue 696 has an affirmative answer.** Let $B$ be standard Brownian motion in $\mathbb R^d$ and let $\tau$ be a stopping time with $\mathbb E e^{\delta\tau}<\infty$ for some $\delta>0$. Equip the stopped path with its Stratonovich signature $S$. Suppose $T$ is the signature of a random continuous geometric rough path of any fixed finite roughness, each level is integrable, and $\mathbb E T^n=\mathbb E S^n$ for every $n$. Then $S$ and $T$ have the same law on the countable product of tensor levels.

The theorem covers [Lyons and Ni's exit problem](https://arxiv.org/pdf/1101.5902#page=3). If the domain has diameter $D<\infty$, a Brownian increment of length greater than $D$ over one time unit forces exit for any path still inside at the beginning of that unit. Independent increments give a geometric tail at integer times.

[Chevyrev and Lyons, §6.2](https://arxiv.org/pdf/1307.3580#page=20) give a determinacy argument within an analytic class. [Liu, Lyu and Ni, Remark 3.31](https://arxiv.org/pdf/2609.06980#page=40) explicitly discuss the restriction on competing laws for stopped Brownian motion. The key step here is to continue the **random matrix entries in $L^2$**. Their Taylor coefficients have matching Gram matrices by the shuffle identity. This transports the continuation from one law to the other without any assumed analyticity of the competing expectations.

## 1. Two deterministic facts about signatures

Denote the real coordinate indexed by a word $w=i_1\cdots i_n$ by $S_w$, including $S_\emptyset=1$. For real skew-symmetric matrices $A_1,\ldots,A_d$ of common size $m$, let $A_w=A_{i_1}\cdots A_{i_n}$ and $A_\emptyset=I$. Write

$$
U_S(z)=\sum_{n\ge0}z^n\sum_{|w|=n}S_w A_w,\qquad z\in\mathbb C.
$$

For each geometric rough path this series is entire by the factorial bound of the Lyons extension theorem, as recalled in [Liu, Lyu and Ni, equations (6)–(7)](https://arxiv.org/pdf/2609.06980#page=6). At real $z$ the matrix is orthogonal. For smooth paths this follows by differentiating $UU^{\mathsf T}$ in $dU=z\sum_i UA_i\,dX^i$. For geometric rough paths it follows by smooth approximation and continuity of signature evaluation in the entire-series topology cited above.

Products $S_v S_w$ are sums of the coordinates of all shuffles of $v,w$, counting multiplicities. For smooth paths this is the decomposition of a product of two ordered integration simplices by the combined ordering. Continuity at each level gives the general identity. These facts also apply to the canonical Brownian lift, almost surely on each finite interval, hence up to a finite stop.

## 2. An analytic estimate on the Brownian side

Put $K=\sum_i\|A_i\|_{\rm op}^2$ and $Q=\sum_i A_i^2$. For fixed $z$, the development at time $t$ satisfies

$$
dU_t=z\sum_i U_t A_i\,dB_t^i+\tfrac12 z^2 U_t Q\,dt,\qquad U_0=I .
\tag{1}
$$

For completeness, if $V_n(t)=\sum_{|w|=n}S_w(t)A_w$, then $V_0=I,V_{-1}=0$ and for $n\ge1$ the Stratonovich recursion converted to Itô form gives

$$
V_n(t)=\sum_i\int_0^t V_{n-1}(s) A_i\,dB^i_s
+\tfrac12\int_0^t V_{n-2}(s) Q\,ds.
$$

On $[0,L]$ write $b_n(t)=\mathbb E\sup_{s\le t}\|V_n(s)\|_F^2$ using Frobenius norm. By Doob's inequality, the Itô isometry and Cauchy–Schwarz,

$$
b_n(t)\le C_L\int_0^t (b_{n-1}(s)+b_{n-2}(s))\,ds
$$

for a constant depending also on the matrices. Iterating down to $b_0=m$ gives at most $2^n$ summands of size $m(C_L L)^j/j!$ with $\lceil n/2\rceil\le j\le n$. Thus $\sum |z|^n\sqrt{b_n(L)}<\infty$. Summation under the integrals is valid and gives (1), with the signature series agreeing as a continuous process, including at $\tau$ by exhaustion over integer $L$.

Let $H=\|U\|_F^2$ and $b=\operatorname{Im} z$. Use the complex Frobenius inner product linear in the second argument. The numbers $\langle U,UA_i\rangle$ are imaginary, and $\langle U,UQ\rangle=-\sum_i\|UA_i\|_F^2$. Itô's formula therefore gives

$$
dH=2\sum_i\operatorname{Re}(z\langle U,UA_i\rangle)\,dB^i
+2 b^2\sum_i\|UA_i\|_F^2\,dt.
$$

The drift is bounded by $2Kb^2H$ and the quadratic variation rate by $4Kb^2H^2$. Consequently $e^{-8Kb^2t}H_t^2$ is a nonnegative local supermartingale. Stop after localization at $\tau\wedge L$ and use Fatou twice to get $\mathbb E(e^{-8Kb^2\tau}H_\tau^2)\le m^2$. By Cauchy–Schwarz,

$$
\mathbb E\|U_S(z)\|_F^2\le m\big(\mathbb E e^{8Kb^2\tau}\big)^{1/2}.
\tag{2}
$$

This bound holds uniformly throughout a horizontal strip $|\operatorname{Im} z|<a$ with $8Ka^2<\delta$. The zero-matrix case is immediate. The estimate depends on the imaginary part alone, even at very large real centers.

## 3. Transporting the continuation

Let $\mathcal H_S$ be the closed complex linear span of the $S_w$ in $L^2$ and define $\mathcal H_T$ similarly. All coordinates belong to $L^2$ because their squares are finite sums of integrable coordinates by shuffling. The same identity and equality of expectations give

$$
\mathbb E[S_v S_w]=\mathbb E[T_v T_w].
$$

Thus $S_w\mapsto T_w$ extends to a linear isometry $J\colon \mathcal H_S\to\mathcal H_T$. In particular it respects null linear combinations. It preserves expectations since $J1=1$.

Fix an entry of the developments, denoted by $f(z)$ for $S$ and $g(z)$ for $T$. For real $x$ let $f_{x,k}$ denote the pathwise Taylor coefficient of order $k$ about $x$, and similarly for $g$. Fix $0<\rho<a$. Cauchy's formula on $|z-x|=\rho$, Cauchy–Schwarz on the circle and (2) give

$$
\|f_{x,k}\|_2\le C\rho^{-k}
$$

uniformly for all real $x$. At $x=0$ we know $f_{0,k}\in\mathcal H_S$ and $Jf_{0,k}=g_{0,k}$ by the defining series.

Suppose these two assertions hold at $x$ for every $k$. For any real $|h|<\rho$ and every $l\ge0$,

$$
f_{x+h,l}=\sum_{k\ge l}\binom{k}{l}h^{k-l}f_{x,k}.
\tag{3}
$$

This holds pathwise by entireness, and the norm bound makes the series absolutely convergent in $L^2$. Its limit belongs to $\mathcal H_S$. Applying $J$ gives the same series with $g_{x,k}$ in place of $f_{x,k}$, again convergent in $L^2$. The latter series also converges pathwise to $g_{x+h,l}$ by deterministic entireness. Uniqueness of the limit in probability identifies the two. This proves both assertions at $x+h$.

Finitely many steps suffice for each real $x$. Taking $l=0$ and expectations now gives $\mathbb E U_S(x)=\mathbb E U_T(x)$ for every real $x$ and every list of real skew-symmetric matrices. No expected Taylor series of $T$ was continued by assumption.

## 4. Recovering the whole law

Given finitely many developments at real scales, absorb each scale into its matrices. Their tensor product is a single development at scale one with generators

$$
\widetilde A_i=\sum_j I\otimes\cdots\otimes A_i^{(j)}\otimes\cdots\otimes I .
$$

They are again real skew-symmetric. The identity follows from the product rule for smooth paths and then by approximation. Repetitions are allowed, so we get all mixed moments of every finite family of real entries. Those entries lie in $[-1,1]$. Polynomial approximation on a compact cube identifies each joint distribution.

Finally fix any nonempty word $w=i_1\cdots i_n$. On indices $0,\ldots,n$ let $A_i$ have entry $+1$ at $(j-1,j)$ and $-1$ at $(j,j-1)$ for each $j$ with $i_j=i$, and zero elsewhere. In exactly $n$ steps a matrix product can get from index $0$ to index $n$ only by taking every successive forward edge. Hence the $(0,n)$ entry of $U_S$ vanishes to order at least $n$ at zero and its coefficient of order $n$ is precisely $S_w$. In particular

$$
S_w=\lim_{k\to\infty} k^n (U_S(1/k))_{0,n}.
$$

The same formula holds for $T$. For every finite collection of words, take these limits jointly. Equality of distributions before the limit gives equality afterwards. Cylinder sets then identify the claimed product-space law. $\square$
