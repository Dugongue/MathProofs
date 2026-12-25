# Overlap of posterior traces and a finite-dimensional entropy bound

Let $c$ be the infimum, over finite union-closed families of at least two distinct sets, of the largest element frequency under the uniform law. Put $q=1-c$. A single independent bit gives $q\ge1/2$. We work at $q<z<1$, where the prescribed upper bound on frequencies is $p=1-z$. No assertion that $q=1/2$ is needed.

Write $b(u)=\ln(1/u)$, use natural logarithms, and define

$$
f_q(z)=b(z)\int_q^z\frac{1-q/u}{u b(u)^2}\,du .
$$

Suppose $\mathcal S$ is union-closed, contains the empty set, has $m\ge2$ rows, and has $n$ distinct nonzero incidence columns after repetitions are removed. Let $L=\ln m$, $r=L/n$. If $X$ is any random member with all element frequencies at most $1-z$, then

$$
1-\frac{H(X)}L \ \ge\
f_q(z)+ b(z) K(q,z)\frac{r f_q(z)^2}{z-q+r f_q(z)}, \tag{1}
$$

where the positive constant $K(q,z)$ is specified in Section 4. This improves the integrated bound $f_q$ uniformly for $n\le C\ln m$ with fixed $C$, and gives a positive correction at every finite size. The correction has cubic order as $z$ decreases to $q$ for fixed positive $r$. More generally one may substitute any upper bound on $1-c$ below $z$ for $q$. Families without the empty set can be treated by adjoining it and using the resulting size in (1).

We prove a more detailed differential bound. It keeps three terms discarded by the linear entropy comparison, arising from repeated independent traces, dependence between marked positions and the nonlinear information of one mark.

The starting point is [Long's trace comparison and marking argument](https://hexagonmath.org/abs/2612.06955v1), also given in [The residual entropy curve of union-closed families, Sections 5–6](https://hexagonmath.org/abs/2612.07043v1). Two useful perspectives are the separation of active coordinates from blanks in [The arithmetic of Shannon capacity and the delay of zero-error gains](https://hexagonmath.org/abs/2612.02558v1) and comparison of conditional actions under shared observations in [Optimal strategies and exact costs in Witsenhausen's counterexample](https://hexagonmath.org/abs/2612.02440v1). Here the observations are discrete. We prove the needed estimates below.

## 1. A comparison using all orders of mixed unions

Let $\mathcal A$ be a random nonempty union-closed subfamily of $\mathcal S$. Draw a uniform row conditional on $\mathcal A$, and suppose its unconditional absence probabilities are all at least $u>q$. For independent copies $\mathcal A_i$, define

$$
M_j=\mathbb E\ln|\{A_1\cup\cdots\cup A_j:A_i\in\mathcal A_i\}|.
$$

Then

$$
M_1\le \sup_{j\ge2}(q/u)^{j-1}M_j. \tag{2}
$$

Indeed, if this failed, $M_1>0$ and there would be a rational $\lambda$ slightly above $q/u$ with $\lambda^{j-1}M_j<M_1$ for every $j\ge2$. Only finitely many orders matter locally since $M_j\le L$ and $\lambda<1$. With probability $\lambda$ use the given subfamily and otherwise use the one-row family consisting of the top $\bigcup\mathcal S$. The latter choice acts as a blank, suppressing every distinction in a mixed union that uses it. Thus the new expected log sizes are $\lambda^j M_j$, all strictly below $\lambda M_1$ for $j\ge2$. Each absence probability is strictly above $q$.

Take a long finite list approximating the original law by empirical frequencies and insert blanks in exact proportion $1-\lambda$. For every fixed $j$ the expected log size for $j$ distinct indices sampled uniformly without replacement converges to $\lambda^j M_j$, since the probability of a repeated index under independent sampling tends to zero. For all larger $j$ the expectation is at most $L\lambda^j$ by the falling-factorial probability of avoiding blanks. Thus a single list of length $t$ has all the strict comparisons, for sampling without replacement up to $t$, and still has every mean absence above $q$.

Write the list as $\mathcal B_1,\ldots,\mathcal B_t$. In disjoint coordinate blocks indexed by permutations $\sigma$ of the list indices, form the products $\prod_\sigma\mathcal B_{\sigma(i)}$ for $1\le i\le t$. Raise each product to the same positive integer power $N$ on disjoint copies and call the resulting families $\mathcal C_i$. They have a common size $D_N$. For each subset of at least two distinct indices, the set of mixed unions taking one member from each corresponding $\mathcal C_i$ has size $o(D_N)$ as $N\to\infty$. Indeed its log size is $N t!$ times the appropriate without-replacement mean, strictly less than the corresponding one-index expression.

The union of all these families of mixed unions, including singleton index sets, is union-closed, since repeated uses of any index can be merged in its own family. Also intersections of two different $\mathcal C_i$ lie among the corresponding mixed unions. Hence its size is $tD_N+o(D_N)$ and the absence frequencies differ uniformly by $o(1)$ from the list means, by permutation symmetry in each coordinate block. It has at least two rows for large $N$ and all absence probabilities strictly above $q$, a contradiction. This proves (2).

## 2. Uniform posterior families

Let $D(u)$ be one minus the maximum entropy divided by $L$ over laws on $\mathcal S$ with all absence probabilities at least $u$. This function is nonnegative, nondecreasing and convex by mixing laws. It is absolutely continuous on closed intervals inside $(0,1)$.

At a differentiability point $q<u<1$ choose nonnegative multipliers $t_i$ so the optimal row $Y$ has probabilities proportional to $\exp(-\sum_{i\in Y}t_i)$. A positive multiplier forces the corresponding absence probability to equal $u$. For completeness, minimize the log partition function plus $(1-u)\sum_i t_i$ on the nonnegative orthant. This is coercive since the empty row contributes one, and the coordinate derivatives give the stated conditions. Relative entropy gives optimality. Keeping the multipliers fixed at other caps gives a supporting line to $D$, so $T=\sum_i t_i=LD'(u)$.

Given $Y$, independently mark each absent $i$ with probability $1-e^{-t_i}$, obtaining a random set $K$. For a set $B$ define $\mathcal S_B=\{A\in\mathcal S:A\cap B=\varnothing\}$. The conditional law of $Y$ given $K=B$ is uniform on $\mathcal S_B$, since the joint mass there is proportional to

$$
\exp\left(-\sum_{i\notin B}t_i\right)\prod_{i\in B}(1-e^{-t_i}).
$$

For two independent marks $K,K'$ from independent experiments, put

$$
C_2=\mathbb E\ln\frac m{|\mathcal S_{K\cap K'}|}.
$$

The two posterior families can form unions only in $\mathcal S_{K\cap K'}$. Thus (2) applied to these posterior families gives

$$
H(Y\mid K)\le \max\left\{\frac qu(L-C_2),\left(\frac qu\right)^2 L\right\}. \tag{3}
$$

The second branch bounds all orders at least three. The overlap in the first branch is strictly positive if $T>0$, since for each positive multiplier, both mark sets contain that coordinate with probability $u^2(1-e^{-t_i})^2$, and its presence in a row has positive probability.

There is also an expression by paired conditional estimation. Let $J=K\cap K'$ and, given $J$, sample $A,A'$ independently from the common uniform posterior on $\mathcal S_J$ (this is a fresh experiment). Give the $m$ rows independent fair signs $\epsilon_A$, independent of $J$, and reveal the signs and $J$ to both estimators. The conditional least-squares estimate of $\epsilon_A$ is the posterior mean of the signs. Its mean square over signs at fixed $J$ equals $\Pr(A=A'\mid J)=1/|\mathcal S_J|$. Hence the mean log ratio of this squared norm to the corresponding unconditional-uniform norm $1/m$ is exactly $C_2$. This identity uses the same sign assignment for the two observations. With independent assignments the cross term would vanish.

An explicit lower bound requiring only one-column counts is available. Write $d_i=\ln(m/|\mathcal S_{\{i\}}|)$ and $a_i=1-e^{-t_i}$. Then

$$
C_2\ge u^2\sum_i d_i a_i^2\prod_{j\ne i}(1-a_j^2).
\tag{4}
$$

Use the disjoint events $K\cap K'=\{i\}$. Conditional on both rows missing $i$, the two marks there occur with probability $a_i^2$. Given the rows, each other coordinate avoids a double mark with probability at least $1-a_j^2$, independently over coordinates. Terms with $t_i=0$ vanish.

## 3. The differential inequality

Let $h$ denote binary entropy, $K_i$ the mark indicators, and introduce

$$
g_u(t)=h(u(1-e^{-t}))-u h(1-e^{-t}),\qquad
R_u(t)=u b(u)t-g_u(t),\qquad
\mathcal I=\sum_i H(K_i)-H(K).
$$

In particular $\mathcal I\ge0$ by subadditivity. Conditional independence of the marks gives the exact identity

$$
H(Y)-H(Y\mid K)=\sum_i g_u(t_i)-\mathcal I .
$$

Equations (3) and $T=LD'(u)$ therefore imply

$$
\begin{aligned}
D(u)+u b(u)D'(u)
&\ge 1-q/u+\frac{\mathcal I+\sum_i R_u(t_i)}L\\
&\quad+\frac qu\min\left\{\frac{C_2}{L},1-\frac qu\right\}. \tag{5}
\end{aligned}
$$

All added terms are nonnegative. Indeed $R_u(0)=R'_u(0)=0$, using right derivatives, and with $v=(1-u)e^t/u$,

$$
g'_u(t)=ue^{-t}\ln(1+v),\qquad
R''_u(t)=ue^{-t}\left(\ln(1+v)-\frac{v}{1+v}\right)>0.
$$

For a check on the strength of (3), on a Boolean cube with optimal independent Bernoulli entries of probability $1-u$ the mark indicators have probabilities $2u-1$. The mixed union support of two posterior subcubes is the full subcube avoiding the intersection. Thus $C_2=(2u-1)^2L$ and $H(Y\mid K)=2(1-u)L$. At $q=1/2$ the first branch of (3) exactly equals this conditional entropy. In general it is important to keep the higher-order branch.

## 4. A uniform finite-dimensional correction

One explicit choice for the constant in (1) is

$$
K(q,z)=\min\left\{\frac1{b(q)},\
\frac{q}{2\exp(1)b(q)^2}\left(b(z)-(1-z)\right)\right\}.
$$

Indeed, for $q\le u\le z$, $0\le t\le1$ we have $R''_u(t)\ge A$, where

$$
A=\frac q{\exp(1)}(b(z)-(1-z))>0.
$$

This follows since $\ln(1+v)-v/(1+v)$ increases in $v$, whose minimum here is $(1-z)/z$. Hence $R_u(t)\ge A t^2/2$ on this interval. For $t\ge1$ the supporting line at one gives $R_u(t)\ge A(t-1/2)$. Together these bounds give $R_u(t)\ge A t^2/(2(1+t))$ everywhere on the nonnegative axis. By convexity of $R_u$,

$$
\frac1L\sum_i R_u(t_i)\ge\frac nL R_u(T/n)
\ge\frac A2\frac{rD'(u)^2}{1+rD'(u)}.
$$

Since $(D/b)'=(D+u b D')/(u b^2)$, integrating (5), using $u b(u)^2\le b(q)^2$, gives

$$
\frac{D(z)-f_q(z)}{b(z)}\ge
\frac{D(q)}{b(q)}+ K(q,z)\int_q^z\frac{r D'(u)^2}{1+rD'(u)}\,du .
$$

By Cauchy–Schwarz the integral is at least $\nu(D(z)-D(q))$, where $\nu(x)=rx^2/(z-q+rx)$. This function is increasing and $1$-Lipschitz on $x\ge0$, as follows by differentiation. Because $K(q,z)\le1/b(q)$ the right side is at least $K(q,z)\nu(D(z))$. In particular $D(z)\ge f_q(z)$, so substitution yields (1).

For fixed $q$, expansion of the defining integral gives $f_q(q+\delta)\sim \delta^2/(2q^2 b(q))$. Thus the extra term in (1) is asymptotic to $K(q,q) r\delta^3/(4q^4 b(q))$ for fixed $r>0$, with $K(q,q)$ given by continuity. The gain above $f_q$ is uniform over a bounded ratio of the number of distinct columns to log size. This argument alone does not identify $c$ or settle the unrestricted sharp entropy law.
