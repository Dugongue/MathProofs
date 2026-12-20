# The sharp asymptotic dimension forced by iterated nonreflexivity

For a real Banach space $X$ put $R X=X^{**}/J_X X$, with $J_X$ the canonical embedding. Let $f(k)$ be the largest integer $N$ such that every $X$ with $R^k X\ne0$ contains almost isometric copies of $\ell_1^N$, meaning copies with distortion arbitrarily close to one.

**Theorem 1.** With logarithms to base two,
$$
 p(k)\le f(k)\le \max\{N:2^{N-1}\le N^k\},
\qquad
 f(k)=k\big(\log k+\log\log k+o(1)\big).
$$
Here $p(k)$ is the permutation parameter of [the lower bound](BidualPrefixes.md). The upper bound holds even if one quantifies only over separable spaces.

The [Liu–Shen construction](https://arxiv.org/pdf/2612.21526#page=2) gives $f(k)\le2^k$. It combines interval variation with a sign obstruction involving two consecutive subfamilies. We instead count all signs attainable on one tuple. A single interval containing a common point permits recovery of all coordinates on one tuple from a list of at most $N$ tuples. The per-step factor $N$ gives the same counting bound that limits the permutation construction.

## 1. Counting nearly maximal sign sums

For a nonzero real Banach space $E$, define $M_N(E)$ to be the largest size of a family $\Sigma\subseteq\{\pm1\}^N$ such that for every $\varepsilon>0$ some $v_1,\ldots,v_N\in S_E$ satisfy
$$
\left\|N^{-1}\sum_i\sigma_i v_i\right\|>1-\varepsilon
\qquad(\sigma\in\Sigma).
$$
In particular $M_N(\mathbb R)=2$. We have $M_N(E)=2^N$ exactly when $\ell_1^N$ is finitely representable in $E$. Indeed a norming functional of each sum takes value above $1-N\varepsilon$ on every corresponding signed vector. For arbitrary coefficients take the signs of the coefficients. Conversely normalize the images of the coordinate vectors under almost isometries.

**Theorem 2.** Given $N\ge2$ and $E$, there is a Banach space $Y$, separable if $E$ is, such that
$$
 E\hookrightarrow R Y\quad\text{isometrically},\qquad
 M_N(Y)\le N M_N(E).
\tag{1}
$$
One may simultaneously impose (1) for any finite list of $N$.

To deduce Theorem 1 fix $N$ violating $2^{N-1}\le N^k$. Starting from $X_0=\mathbb R$, apply (1) successively with $E=X_j$ and $Y=X_{j+1}$. Then $M_N(X_k)\le2N^k<2^N$ and $R^k X_k\ne0$. Indeed $R$ preserves isomorphic embeddings. For a closed subspace $U\subset V$ and $z\in U^{**}=U^{\perp\perp}$, Hahn–Banach gives $\operatorname{dist}(v,U)\le\|J_Vv-z\|$, so $\operatorname{dist}(z,J_U U)\le2\operatorname{dist}(z,J_V V)$. Factor a general embedding through its range. Thus $R^j X_j$ embeds into $R^{j+1}X_{j+1}$. The lower bound and the common asymptotic expansion of the two combinatorial bounds were proved in the accompanying permutation theorem.

## 2. A norm and an estimate uniform in the signs

Here is a quantitative form of (1). For some fixed $0<\delta<1/2$ and $c>0$, the spaces below for all sufficiently small $h>0$ have the following property. On any unit tuple, at most $N M_N(E)$ of the normalized signed sums have norm above $1-ch$. We give the details to allow arbitrary subfamilies of signs.

Put $p=1+h$, $0<h<1$, $\alpha=h/2$, and
$$
\phi_t(s)=(s-t)_+-\delta t^\alpha(s^{1-\alpha}-t^{1-\alpha})_+ .
$$
It is nondecreasing and convex, between $(1-\delta)(s-t)_+$ and $(s-t)_+$. On finite $E$-valued sequences indexed by positive integers set
$$
V_t(x)=\max_{\mathcal F}\sum_{I\in\mathcal F}\phi_t(\|\Delta_I x\|),\qquad
\|x\|_Y^p=\int_0^\infty V_t(x)\,d\mu(t).
$$
Here $\Delta_{[a,b)}x=x_b-x_a$, and $\mathcal F$ ranges over disjoint intervals of positive integer endpoints. Endpoints need only extend one index past the support. Normalize $d\mu(t)=c_0 t^{h-1}dt$ by $\int\phi_t(1)d\mu(t)=1$. Then $\int\phi_t(s)d\mu(t)=s^p$. The norm power is convex, homogeneous of degree $p$, and dominates $\|x\|_\infty^p$. Its unit sublevel set therefore gives the indicated norm. Let $Y$ be the completion.

The initial segments $\mathbf1_{[1,n]}e$ have norm $\|e\|$. A fixed free ultrafilter gives a linear weak-star limit $Te$ of these vectors in $Y^{**}$ of norm at most $\|e\|$. Every coordinate is $J_E e$, and the coordinates of each $y\in Y$ tend to zero. Contractivity of coordinates gives $\|Te-J_Y y\|\ge\|e\|$, yielding the claimed isometry.

Suppose the quantitative assertion fails for every $\delta$. Choose $\delta\downarrow0$, $h\downarrow0$, and a fixed family $\Sigma$ of size greater than $N M_N(E)$ with unit vectors $x_i\in c_{00}(E)$ such that
$$
 y_\sigma=N^{-1}\sum_i\sigma_i x_i,\qquad
 1-\|y_\sigma\|_Y^p=o(\delta h)\qquad(\sigma\in\Sigma).
$$
Indeed choose $c=\delta^2$, approximate by normalized finite sequences and pass to a subsequence, using the finiteness of the possible sign families. For a finite list of dimensions also pass to a subsequence fixing the offending dimension.

Write $A(t)=N^{-1}\sum_i V_t(x_i)$ and $W_\sigma(t)=V_t(y_\sigma)\le A(t)$. For each $\sigma$ choose a maximizing family $\mathcal F_\sigma$ of positive terms, breaking ties in fixed order. Count occurrences separately. On an occurrence $I$ put $a_I=\|\Delta_I y_\sigma\|>t$ and $b_{i,I}=\|\Delta_I x_i\|$. Call $I$ bad if $\min_i b_{i,I}<a_I/2$.

For one sign, abbreviating $a_I$ by $a$, we have
$$
 \sum_{a>\lambda t}a\le4V_{\lambda t/2}(y_\sigma)\qquad(\lambda\ge1)
$$
by using the same intervals. Integrating gives at most $4(2/\lambda)^h$ by scaling. Integrate this bound against $\alpha\lambda^{\alpha-1}d\lambda$ on $[1,\infty)$ and add the bound at one to obtain
$$
 \int\sum a(a/t)^\alpha\,d\mu(t)
 \le 4\cdot 2^h(1+\alpha/(h-\alpha))\le16 .
$$
Also $\phi_{t/2}(a)-\phi_t(a)\ge t/2-\delta a$. Using the maximizing intervals at $t$ to test $W_\sigma(t/2)$ gives $\int t|\mathcal F_\sigma|\,d\mu=O(h+\delta)$.

On a bad interval with $a\ge2t$,
$$
 N^{-1}\sum_i\phi_t(b_{i,I})-\phi_t(a)
 \ge \frac{\delta\alpha(1-\alpha)}{8N}a(t/a)^\alpha .
$$
Indeed the mean argument is at least $a$, and one tangent remainder at $a$ is at least the remainder at $a/2$. The second derivative on $(a/2,a)$ is at least $\delta\alpha(1-\alpha)t^\alpha a^{-1-\alpha}$. All the gaps are nonnegative and sum to at most $A-W_\sigma$, of integral $o(\delta h)$. Consequently $\int\sum_{\rm bad,\ a\ge2t} a(t/a)^\alpha\,d\mu=o(1)$. Cauchy–Schwarz against the preceding moment bound gives $\int\sum_{\rm bad}a\,d\mu=o(1)$, including $a<2t$ by the count estimate.

Since $\int A\,d\mu=1$, averaging these nonnegative errors and dividing by $A(t)$ selects a scale with $A(t)>0$ where the total relative error tends to zero. Divide $t$ and every $x_i$ by that $A(t)$. The maximizing families remain valid and now
$$
 A(t)=1,\qquad
 \sum_{\sigma\in\Sigma}(1-W_\sigma(t))+t\sum_\sigma|\mathcal F_\sigma|
       +\sum_{\rm bad}a_I=o(1).
\tag{2}
$$

## 3. Recovering complete tuples at a common point

Partition the span of all selected endpoints into consecutive cells $P$. On a selected interval $I\in\mathcal F_\sigma$ fix one norming functional of $\Delta_I y_\sigma$ and denote it by $g_{\sigma,P}$ on every cell of $I$. Take $g_{\sigma,P}=0$ off the selected intervals of that sign. Put
$$
 u(P)=N^{-1}\sum_i\|\Delta_P x_i\|,\qquad
 D(P)=\sum_{\sigma\in\Sigma}\big(u(P)-g_{\sigma,P}(\Delta_P y_\sigma)\big)
$$
and extend both by addition over cells. All terms in $D$ are nonnegative. There are at most $2\sum_\sigma|\mathcal F_\sigma|$ cells, so
$$
 \sum_P u(P)\le(1-\delta)^{-1}A(t)+2t\sum_\sigma|\mathcal F_\sigma|
 \le1+o(1).
$$
On the other hand $\sum_P u(P)\ge W_\sigma(t)=1-o(1)$. Telescoping gives
$$
 \sum_P D(P)=|\Sigma|\sum_P u(P)-\sum_I a_I=o(1),
 \qquad 0\le u(I)-a_I\le D(I).
\tag{3}
$$

Choose $\xi\downarrow0$ so slowly that $\sum_P D(P)=o(\xi^2)$. For coordinate $i$ mark the cells $P$ for which $q_{i,P}=\|\Delta_P x_i\|>0$ and $D(P)\le\xi q_{i,P}$. On such a cell any selected functional through it satisfies
$$
 g_{\sigma,P}(\sigma_i\Delta_P x_i/q_{i,P})\ge 1-N\xi .
\tag{4}
$$

Discard the bad intervals, and those with $D(I)>\xi^2 u(I)$. For any one sign their total $u$-mass is $o(1)$ by (2)–(3) and disjointness. Every retained interval $I$ contains a marked cell for every coordinate. Indeed
$$
 \sum_{P\subset I} q_{i,P}\ge b_{i,I}\ge a_I/2\ge(1-\xi^2)u(I)/2,
$$
whereas the unmarked cells for $i$ contribute at most $D(I)/\xi\le\xi u(I)$.

Cells outside the intervals of any one sign have total $u$-mass $o(1)$ by (3). Since $\Sigma$ is fixed and finite we can therefore choose a cell $P_*$ inside a retained interval $I_\sigma$ of **every** sign, with $u(P_*)>0$ and $D(P_*)\le\xi u(P_*)$. For some coordinate $i_*$ we have $q_{i_*,P_*}\ge u(P_*)$, so $P_*$ itself is marked for $i_*$.

For each coordinate keep just the last marked cell at or before $P_*$ and the first marked cell at or after $P_*$, allowing either to be absent. Given $\sigma$, choose the left candidate if it belongs to $I_\sigma$ and the right candidate otherwise. This always succeeds because $I_\sigma$ contains $P_*$ and a marked cell for each coordinate. The choice is controlled solely by the left endpoint of $I_\sigma$. As that endpoint moves to the right, each coordinate can switch at most once and $i_*$ never switches. Thus **at most $N$ complete tuples** of normalized increments occur.

By pigeonholing, one tuple serves more than $M_N(E)$ signs. For each such sign the functional fixed throughout $I_\sigma$ evaluates all its signed entries at least $1-N\xi$ by (4). Along a subsequence the same subfamily of signs recurs. Letting $\xi\to0$ contradicts the definition of $M_N(E)$. This proves Theorem 2 and completes the argument.
