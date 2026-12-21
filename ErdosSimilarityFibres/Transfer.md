# Transferring holes among families of copies

Fix a bounded nonempty pattern $A$ in the line. Let $I=\{t:1\le|t|\le2\}$. Write $C(A)$ for the infimum of the Lebesgue measures of relatively open subsets of $[0,1]$ meeting every contained copy $x+tA$ with $t\in I$. We give a sufficient condition for cheap deletion in terms of missing finite configurations of copies. It uses the affine group with composition
$$
 (b,s)(x,t)=(b+sx,st),\qquad s,t\ne0.
$$
The test is sensitive to the simultaneous arrangements of surviving copies, including arrangements at different scales.

The logarithmic difference test and its single-resolution covering count follow the method of [the scale reduction in Left to Solve, R2.H2.R2](https://lefttosolve.com/p/Erdos120.erdos_120.R2.H2.R2.H2). We extend the comparison to affine copies and to the actual local cost of changing scales.

Let $E\subseteq[0,1]$ be compact, put $p=1-|E|$, and write
$$
 U=\{(x,t):1/2\le |t|\le 2,\ x+tA\subseteq E\},
 \qquad W=[0,1/4]\times[1/2,3/4].
$$
The set $U$ is compact since one fixed element of $A$ bounds $x$. Write $D$ for the projection of $U$ onto its second coordinate and $T=\{\log |t|:t\in D\}$.

**Theorem.** Let $m\ge1$ be an integer. Any one of the following tests suffices to give $C(A)\le (1+2m)p$.

1. The set of tuples $(g_1g_0^{-1},\ldots,g_m g_0^{-1})$ with every $g_i\in U$ does not contain $W^m$.
2. The set of tuples $(z_1-z_0,\ldots,z_m-z_0)$ with every $z_i\in T$ does not contain $[\log(1/2),\log(3/4)]^m$.
3. The Hausdorff dimension of $U^{m+1}$ is below $2m$, or that of $T^{m+1}$ is below $m$.

For the first test choose a missing tuple $h_i=(b_i,s_i)$ in $W^m$. Keep the compact set
$$
 E'=E\cap\bigcap_{i=1}^m h_i^{-1}(E).
$$
All $h_i$ send $[0,1]$ into itself and have slopes at least $1/2$. Thus the complementary deletion costs at most $(1+2m)p$. A surviving copy with $g_0=(x,t)$ and $t\in I$ would give $g_0\in U$ and $g_i=h_i g_0\in U$ for every $i$. These realize the missing tuple. This proves the first assertion. The second follows by taking logarithms of absolute slopes. The third uses the fact that the two tuple maps are Lipschitz on the indicated compact domains, since all denominators are bounded away from zero. $\square$

In particular the upper box dimension bounds $\overline{\dim}_{B}U<2m/(m+1)$ or $\overline{\dim}_{B}T<m/(m+1)$ suffice. Cover the factors at a common resolution and multiply the numbers of covering boxes. The test using the powers avoids replacing product dimensions by the generally invalid upper estimate in terms of Hausdorff dimensions of the factors alone.

## An estimate at a single resolution

For $r>0$ let $N_r(T)$ denote the minimum number of closed intervals of length $r$ covering $T$. If
$$
 N_r(T)^{m+1}(2r)^m < \log(3/2)^m
$$
at even one resolution, the second test holds. Indeed each choice of $m+1$ covering intervals contributes a box of side $2r$ to the difference tuples. No asymptotic dimension estimate is needed.

## Very small changes of scale

The true cost of a shifted test can be much smaller than $2p$. Define, for $0<\delta\le\log2$,
$$
 L(\delta)=\sup_{0\le a\le\delta} |\{y\in E:e^{-a}y\notin E\}|,
 \quad
 D(r,\delta)=\sup_{z\in\mathbb R}
 \frac{|[z-\delta,z]\cap (T+[-r,r])|}{\delta}.
$$
Then
$$
 N_r(T) D(r,\delta)^m<1\quad\Longrightarrow\quad C(A)\le p+mL(\delta).
$$

To prove it, choose $m$ independent uniform $a_i\in[0,\delta]$. For a fixed covering interval with left endpoint $z$, if some $z_0$ there has $z_0-a_i\in T$ for all $i$, then $z-a_i\in T+[-r,r]$ for all $i$. The probability is at most $D(r,\delta)^m$. A union bound supplies a missing tuple of negative shifts, and intersecting $E$ with the inverse images under $y\mapsto e^{-a_i}y$ proves the estimate. If $E$ is a union of $M$ compact intervals, $L(\delta)\le M\delta$ by examination of their left endpoints. For arbitrary measurable $E$ in $[0,1]$, $L(\delta)\to0$ by approximation in measure by such unions, using the uniform bound $e^\delta\le2$ on inverse dilations.

## Using the tests on an infinite pattern

Suppose that for every integer $j$ one can apply any of these estimates to $2^j A$ with upper bounds tending to zero. For each $j$ choose a resulting deletion costing less than $\varepsilon\,2^{-|j|}/4$. The complement of their union in the unit interval is compact, has measure greater than $1-\varepsilon$ and contains no copy of $A$ with nonzero scale, by dyadic decomposition. It suffices even to have the vanishing bounds for arbitrarily negative $j$. Indeed for $i<j$ a test for $2^i A$ pulls back under $y\mapsto 2^{i-j} y$ to a test for $2^j A$ with cost multiplied by at most $2^{j-i}$.

These criteria alone do not give the required estimates for every infinite pattern. In particular a null set of surviving scales can still have a difference set containing an interval after passing to logarithms. The tests quantify which stronger covering or overlap estimates suffice.


## Countable covers, measurable pieces and changing pattern sizes

Here is an extension of the countable compact-piece method of theopavlove, [Left to Solve notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0). It permits Borel pieces that need not be closed, or pattern sizes growing with the actual cost of moving the ambient compact set. It applies to the whole real line of log absolute scales at once.

Let $K\subseteq[0,1]$ be compact of positive measure, and suppose the log absolute scales of copies of $A$ in $K$ lie in a countable union of pieces $B_i\subseteq\mathbb R$. Define
$$
 L_K(a)=|\{y\in K:e^{-a}y\notin K\}|\qquad(a\ge0).
$$
Assume each $B_i$ is Borel. For every $i$ require finite sets $F\subseteq[0,\delta]$ with $0\in F$ for arbitrarily small $\delta>0$ such that no translate of $-F$ lies in $B_i$ and
$$
 \sum_{a\in F} L_K(a)\longrightarrow0
$$
along the choices. No fixed upper bound on the cardinalities is required.

**Conclusion.** For any $\varepsilon>0$ a compact subset of $K$ of measure greater than $|K|-\varepsilon$ excludes all nonconstant copies. In particular any Borel piece missing arbitrarily small patterns of bounded cardinality meets the requirement by continuity of dilations. The statement holds also for analytic pieces.

**Proof.** Schedule each piece infinitely often. At step $j\ge1$ choose $F_j\subseteq[0,2^{-j}]$ for that piece. Put $P_0=\{0\}$ and $P_j=P_{j-1}+F_j$. Impose
$$
 \sum_{a\in F_j}L_K(a)<\varepsilon 2^{-j-1}/(e|P_{j-1}|),
$$
where the finite-set bars denote cardinality. Keep points $y\in K$ for which $e^{-b}y\in K$ at every $b\in P_j$. The sets kept are nested compact sets. Each new loss comes from some $b\in P_{j-1}$ and $a\in F_j$ with $e^{-b}y\in K$ but $e^{-a-b}y\notin K$. Its cost for that pair is bounded by $e^b L_K(a)$ with $b\le1$. The intersection $K'$ therefore has the asserted measure. By closedness $e^{-\sum a_j}K'\subseteq K$ for every choice $a_j\in F_j$.

Suppose a copy in $K'$ has log absolute scale $z$. The continuous map $(a_j)\mapsto z-\sum a_j$ takes the whole compact product into the union of the pieces. Each preimage has the Baire property, also in the analytic case by the classical Baire property theorem for analytic subsets of Polish spaces. Some preimage is nonmeagre and therefore comeagre on a nonempty cylinder fixing a finite prefix. Take a later step assigned to that piece. For each value of this coordinate the corresponding section is comeagre in the same product of the other unfixed coordinates, since the coordinate is finite discrete. The finitely many sections meet by Baire's theorem. Fixing the other coordinates there gives a forbidden translate, as desired. $\square$
