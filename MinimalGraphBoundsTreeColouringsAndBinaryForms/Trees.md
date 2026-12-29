# No finitely dependent three-colouring on regular trees of degree at least thirteen

Let $X$ be an invariant proper colouring of the infinite $d$-regular tree by $\mathbb Z/3$. Invariance under a simply transitive group of tree automorphisms suffices throughout. Fix such a group and regard the tree as its Cayley graph. This includes the fully automorphism-invariant case by using the free product of $d$ groups of order two. Let $P$ be the average of the neighbor shifts on square-integrable observables.

**Theorem.** Suppose $d\ge13$ and on centered local observables

$$
|\langle F,PF\rangle|\le\rho\|F\|^2,\qquad \rho=533/1000 .
\tag{1}
$$

With probability at least $7/10$ the root colour is certified by the colours arbitrarily far away. More precisely there are disjoint remote-tail events $A_i$ on which the root has colour $i$, whose union has probability at least $7/10$. Consequently no invariant proper three-colouring of finite dependence range exists for $d\ge13$.

[Aronesty, Theorem 1](https://arxiv.org/abs/2612.08173) excludes finite dependence at degree at least fifteen and uses binary boundary forcing for short ranges. We combine forcing with the spectral constraint on **two** successive portions of a deletion process. The two portions receive different complex weights.

## 1. The spectral condition

A process has dependence range $R$ if observations on sets at distance greater than $R$ are independent. For a centered local observable $F$ of such a process, the coefficient $c(g)=\langle F,U_g F\rangle$ of the shift action has finite support. Thus the positive kernel $c(x^{-1}y)$ defines a bounded positive operator on the square-summable functions on the group, commuting with left translations. Applying its square root to the identity vector $\delta_e$ gives a vector with the same coefficient in the regular representation. In particular (1) follows from the norm bound $2\sqrt{d-1}/d$ for the tree. Indeed orient the tree toward an end and bound twice the product of absolute values on each edge by the squared parent value divided by $\sqrt{d-1}$ plus the squared child value times $\sqrt{d-1}$. Sum over the edges. The bound decreases for $d\ge13$ and is less than $533/1000$ there.

Independent uniform vertex marks may be added under (1). For any centered local observable split off its conditional expectation given the original field. The two parts have orthogonal shift spans. The residual has finite support covariance by conditional independence of disjoint sets of marks, and so satisfies the regular representation bound just proved. In particular $P+\rho I$ is positive on all local functions, including constants. The spectral argument also applies to weak limits of finite-range dependent laws, since (1) passes to the limit on centered cylinder functions after recentering.

## 2. An ordered deletion process

Orient edges $x\to y$ if $X_y=X_x+1$. In synchronous rounds remove every remaining vertex with at most one outgoing or at most one incoming edge among the remaining vertices. For a removed vertex set $s=1$ if it has at most one outgoing and $s=-1$ otherwise. Call the outgoing type for $s=1$ and the incoming type for $s=-1$ its deficient type. Order by round, breaking ties by independent continuous uniform marks.

Suppose some finite round brings the cumulative removed probability to at least $3/10$. Select two initial segments of respective probabilities $p=3/20$ and $2p$. Use deterministic cuts in the ordered pairs of round and mark, possible by continuity. These are local rules. Let $v$ be $2/5$ on the first segment, $3/10$ on the next portion, and zero elsewhere. Give unselected vertices any sign. In sums over edges involving a selected vertex, order all unselected vertices later.

At a selected vertex write $q$ for the number of earlier neighbors divided by $d$, $a$ for the number of later edges of deficient type divided by $d$, and $c$ for the number of earlier edges of the other type divided by $d$. Then $a\le1/d$, because later vertices were still present at the beginning of its removal round. With $b=(\mathrm{in}-\mathrm{out})/d$ counting all neighbors,

$$
s b=1-2q-2a+2c .
\tag{2}
$$

For either initial segment $S$ of probability $t$,

$$
2\mathbb E[\mathbf1_S q]=\langle\mathbf1_S,P\mathbf1_S\rangle
\le t(\rho+(1-\rho)t).
\tag{3}
$$

Indeed every internal edge contributes at its later endpoint and all earlier neighbors of a member are in $S$. The two endpoint averages agree after reversal by shift invariance and symmetry of the generating set. The inequality applies (1) to the centered indicator.

## 3. The two weights

Set $Z=\exp(2\pi i X_e/3)$, $\delta=\rho-1/2$ and $W=v(1-i\sqrt3\,s)Z$ at the root. Since $PZ=Z(-1/2-i\sqrt3\,b/2)$,

$$
0\le\langle Z-W,(P+\rho I)(Z-W)\rangle
=\delta-\mathbb E[v(2\delta+3s b)]+4\rho\mathbb E[v^2]+\langle W,PW\rangle.
$$

For an edge with earlier endpoint $x$ and later endpoint $y$ both selected, the real part of $\overline{W_x}W_y$ is $-2v_xv_y$ except when the signs differ and the edge has the nondeficient type at $x$. Then it is $4v_xv_y$. This follows by multiplication by the cube root of unity corresponding to the edge direction. In the exceptional case it has nondeficient type at $y$ as well.

Charge to $y$ and count both edge directions. Since $v_x\ge v_y$, the baseline contributes at most $-4\mathbb E[v^2 q]$. The exceptional correction is at most $6\mathbb E[vc]$, using $12v_xv_y\le6v_y$ as $v_x\le1/2$. Terms involving $q,c$ are taken as zero off the selected set. The correction cancels the loss from (2), leaving

$$
0\le\delta+\mathbb E\left[4\rho v^2-3v(1-2/13+2\delta/3)+(6v-4v^2)q\right].
\tag{4}
$$

The coefficient $6v-4v^2$ decreases along the order. Thus the two cumulative bounds (3) suffice. We may replace $2q$ in this upper bound by $J_1=151/250$ on the first portion and $J_2=93/125$ on the second. Indeed $J_1\ge\rho+(1-\rho)p$ and $J_1+J_2\ge2(\rho+(1-\rho)2p)$. Decompose the coefficient into a nonnegative combination of the two initial-segment indicators.

For $v_1=2/5$, $v_2=3/10$, direct substitution gives

$$
(4\rho-2J_i)v_i^2-3v_i(1-J_i-2/13+2\delta/3)
\ \le\
\begin{cases}
-169/1000 & i=1,\\
-53/1000 & i=2.
\end{cases}
$$

Hence the right side of (4) is at most $33/1000-(3/20)(222/1000)<0$. This contradiction proves that the probability of surviving all rounds is at least $7/10$.

## 4. Remote determination

Every surviving vertex has at least two surviving neighbors of each of the other colours by finite degree. Starting at a surviving root, choose a child of each other colour and repeat, always avoiding the parent. This gives at every depth a complete binary subtree whose leaf colours force the root colour. From the leaves upwards two distinct child colours force the third at their parent.

For each $r$ and $i$ let $A_{i,r}$ mean that some such depth-$r$ binary shape has leaves on the sphere of radius $r$ that force root colour $i$ by this rule. It is a sphere event. In a proper colouring the forced colours are the actual ones, so truncating a witness gives $A_{i,r+1}\subseteq A_{i,r}$. Thus $A_i=\bigcap_{r\ge1} A_{i,r}$ belongs to the remote tail modulo null sets. The three events are disjoint and cover the surviving-root event. Each colour has probability at most $1/2$ at the root by equal marginals at neighbors and properness. The tail therefore cannot be trivial. Finite dependence makes every tail event independent of every finite window and hence of itself.

The same finite-round argument on a simple Cayley graph of degree $d\ge13$ with regular neighbor operator norm at most $533/1000$ shows that a finite dependence range $R$ for a proper invariant three-colouring requires girth at most $2R+2$. Otherwise outward paths to depth $R+1$ have distinct endpoints for distinct nonbacktracking paths from the root and these endpoints lie at distance $R+1$. A positive-probability forcing event on that sphere contradicts independence from the root.
