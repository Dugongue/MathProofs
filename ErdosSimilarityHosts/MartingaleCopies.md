# A sufficient condition for copies when the individual missing fractions are not summable

Take $k_i=2^i$ for $i\ge1$ and $A=\{2^{-k_i}:i\ge1\}$. This note gives a sufficient condition for a compact set to **contain** a copy of $A$. We use the conditional energy estimate in [Depth collisions](../ErdosSimilarityFibres/DepthCollisions.md) to control the loss in a product of normalized dyadic martingales. A family of examples has a divergent sum of marginal losses. We do not prove that the hypotheses hold for all positive-measure compact sets.

Work on the unit circle, with a compact host $E\subset(0,1)$ and periodic indicator $f$. At spatial depth $d\ge0$ write $W_d(y)$ for the supremum, over all intervals of length $2^{-d}$ containing $y$, of the absolute difference of the averages of $f$ on the two halves. These are measurable by continuity of the averages in the left endpoint. Fix $\beta>0$ and assume
$$
 W=\sum_{d\ge0}(1+\log(2+d))^\beta W_d\in L^2.
 \tag{1}
$$

For arbitrarily large positive integers $K$ assume there exist measurable $X_K\subseteq E$ of length at least a fixed $\gamma>0$ with the following property. For $x\in X_K$ let
$$
 y_i=x+2^{-K-k_i}t,\quad 1\le t\le2,
 \qquad h_i^j(x,t)=\mathbb E_t[f(y_i)\mid\text{dyadic depth }j].
$$
Use the dyadic intervals in $[1,2]$ with the usual endpoint convention. Write $q_i(x)=h_i^0(x,t)$ and require $q_i(x)\ge1/2$. Also require a constant $C$ independent of $K$ such that for every $j,x,t$ as above,
$$
 \prod_i\max\{1,h_i^j(x,t)/q_i(x)\}
 \le C(1+\log(2+j))^{\beta}.
 \tag{2}
$$

**Theorem.** For all sufficiently large such $K$, some $x\in E$ and $1\le t\le2$ satisfy $x+2^{-K}t A\subseteq E$ in the real line.

**Proof.** We first record the needed form of the collision estimate. For nonnegative functions $V_d$ with sum in $L^2$, set $l_i=K+k_i$. Then
$$
 \sum_{i<h}\sum_{j\ge0}\iint V_{j+l_i}(y_i)V_{j+l_h}(y_h)\,dx\,dt
 \le384\left\|\sum_{d\ge K}V_d\right\|_2^2 .
 \tag{3}
$$
Here $x$ runs over the circle and $t$ over $[1,2]$. Use the three grids in the actual-intersection argument of [Depth collisions](../ErdosSimilarityFibres/DepthCollisions.md) with cell depths $\max(0,l_i-3)$. On a cell containing the observation arc the two-variable change of variables bounds the integral by $16$ times the cell integral of the product of the two averages. No stopping is needed. Sum by the equal-conditioning version of (1) there applied to the labels $d-K$ and the even mixed radices $k_i=2^i$. The constant is $3\cdot16\cdot8$.

Fix finitely many initial rows, and write $P_j=\prod_i h_i^j/q_i$ on these rows. Expand $P_{j+1}-P_j$ by telescoping over rows, changing one factor at a time. In each term replace all other factors by their parent values by telescoping a second time. The terms linear in a single increment with all other factors at parent values integrate to zero over $t$. The remaining terms have two distinct increment factors, each bounded by $W_{j+l_i}(y_i)$ for its row, since the parent-to-child change is half the difference of child averages and $q_i\ge1/2$. Every unordered pair occurs once. The other factors are products on disjoint subsets at depths $j,j+1$ and by (2) are collectively bounded by
$$
 C^2(1+\log(3+j))^{2\beta}.
$$
Thus summing the absolute integrated drifts over $X_K\times[1,2]$ and over all $j$ costs at most
$$
 384 C^2\left\|\sum_{d\ge K}(1+\log(2+d))^\beta W_d\right\|_2^2
$$
by (3), since $l_i\ge1$. This tends to zero by dominated convergence. As $P_0=1$, the integrals stay above $\gamma/2$ for large $K$, uniformly in the number of rows. For each fixed finite list, martingale convergence and bounded convergence therefore give a positive-measure set of simultaneous hits in $E$. Compactness of $E\times[1,2]$ and the nested finite conditions give the infinite copy. For large $K$ there is no wrap around since $E$ is compact inside the open unit interval. $\square$

## A family with divergent marginal losses

Take $\beta=1/4$, choose a large integer $B$, and start at an integer $n_0$ sufficiently large depending on $B$. For $n\ge n_0$ set
$$
 d_n=3\cdot 2^{n-1},\quad L_n=B+\lceil2\log_2 n\rceil,\quad p_n=2^{-L_n}.
$$
Inside $[1/4,3/4]$ remove all open stripes
$$
 H_n=\{y: \{2^{d_n} y\}\in(0,p_n)\}
$$
and call the compact remainder $E$. The density removed is at most $\sum p_n$. In $[1/3,2/3]$ avoid in addition the closed $2^{1-2^{n+1}}$-neighbourhood of each $H_n$, obtaining a set $X$ of positive length. Indeed the extra losses beyond the stripe lengths are bounded by $\sum_n 2^{d_n+2-2^{n+1}}$, arbitrarily small for large $n_0$.

Take $K=2^N$ for $N\ge n_0$ and $x\in X$. On row $i$ put $m=\max(i,N)$. Its observation arc misses all $H_n$ with $n<m$, by the extra margins. Put $b=m$ for $i\ne N$ and $b=m+1$ for $i=N$. In the latter case $l_i=2^{m+1}$ so the extra margin also excludes $H_m$. The remaining indicator is periodic of period $2^{-d_b}$. Since $l_i\le d_b$, the integral over a whole number of periods gives
$$
 q_i=\prod_{n\ge b}(1-p_n).
$$
Indeed the deleted events use disjoint blocks of digits, ignoring endpoints. For $|i-N|\ge2$ one has $l_i\le 5\cdot2^{m-2}$, hence $h_i^j=q_i$ for $j\le2^{m-2}$, by integration over full periods. Otherwise use $h_i^j\le1$. We have $-\log q_i\le4\cdot2^{-B}/m$ and $1-q_i$ is bounded below by a positive constant depending on $B$ times $1/m$, by comparison with $\sum_{n\ge m}1/n^2$. Thus the sum of $1-q_i$ diverges. But the product in (2) has nontrivial factors only at the three possible exceptional indices $|i-N|<2$ and at $i<2+\log_2 j$ for $j\ge1$. Its logarithm is therefore bounded by $3\log 2+4\cdot 2^{-B}(1+\log(2+\log_2 j))$. This gives (2) by taking $B$ large.

We check (1) because ordinary derivative bounds are unavailable here. Compare the averages on two halves by pairing points differing by $2^{-d-1}$. The difference of the products of indicators is at most the sum of the differences of the individual indicators. The fixed cutoff to $[1/4,3/4]$ costs only a summable sequence of weighted $L^2$ norms, since its contribution at depth $d$ is supported within distance $2^{-d}$ of two endpoints. Each $H_n$ with $d<d_n$ is unchanged by the pairing and contributes nothing.

At $d=d_n+s$ with $s\ge0$, the contribution is bounded by
$$
 4\min(1,2^{s-L_n})
 {\bf 1}_{\{\operatorname{dist}_{\mathbb T}(2^{d_n}y,\{0,p_n\})\le 2^{-s}\}} .
$$
In fact the interval must meet a stripe endpoint and the stripe length inside an interval no longer than a period is at most $p_n 2^{-d_n}$. Enlarge the indicated set of circle phases to the dyadic cells of depth $s$ meeting it, of total length at most $8\cdot2^{-s}$. Endpoints are immaterial. For $0\le s\le2L_n$, the sum of these bounds multiplied by the weights in (1) is a random variable $Z_n$ depending only on the digits from $d_n+1$ through $d_n+2L_n$ of a uniform $y$. The variables are independent. The weights there are $O(n^\beta)$, so
$$
 \mathbb E Z_n=O(n^\beta (1+L_n)2^{-L_n}),
 \qquad \|Z_n\|_2=O(n^\beta 2^{-L_n/2}).
$$
For the second bound sum the individual norms by splitting the geometric series at $s=L_n$. The means and the squared norms are summable over $n$, so independence gives $L^2$ convergence. The terms $s>2L_n$ have summable individual weighted norms across all $n,s$, by the bound $O((n+s)^\beta 2^{-s/2})$. This verifies (1). The theorem thus applies even though the direct sum of individual failure probabilities is infinite.


## Many bases and scales

In fact for each sufficiently large admissible $K$, a set of bases $x$ of measure at least $\gamma/2$ admits a set of successful $t$ of Hausdorff dimension one. For each such base the successful scales have positive Hausdorff measure for the gauge
$$
 r\longmapsto r(1+\log(2+\log_2(1/r)))^\beta
$$
near zero. To see this, at each dyadic node $I$ of depth $j$ give capacity $|I|P_j(x,I)$ for a finite initial list of rows. Charge the positive part of the parent capacity minus the sum of its two child capacities at every node. The same estimate in the proof applies to the sum of all charges integrated over $X_K$, since cancellation of the linear terms took place on **each parent**. Thus that integral is below $\gamma/4$ for sufficiently large $K$, uniformly in the length of the row list.

On a finite tree the maximum flow through these capacities is at least one minus the sum of charges. This follows by induction, since each subtree accepts the minimum of its own capacity and the sum of the two children's accepted flows. For each list length at least $\gamma/2$ in measure of the bases have total charge at most $1/2$. The limsup of these base sets has length at least $\gamma/2$. At each such base, using a sequence of list lengths tending to infinity and trees truncated at their respective list lengths, extract a diagonal limit of flows of mass $1/2$. These give a measure on paths with each depth-$j$ cylinder of mass at most $C2^{-j}(1+\log(2+j))^\beta$ by (2). A path violating any row leaves the compact host at that row, hence some sufficiently fine prefix has zero capacity for every list containing that row. The pushed-forward measure thus lives on successful $t$. Counting at most three dyadic intervals at the comparable scale proves the gauge assertion.
