# Affine product patterns at density points of a large compact set

Let $a_i$ be any strictly decreasing positive null sequence. Use the group of affine maps $h(z)=x+t z$ with $t\ne0$, composed from right to left. We use the coefficient coordinates $(x,t)$ and maximum norm for distances. Put $A=\{0,a_1,a_2,\ldots\}$, indexing from one.

We combine the complementary digit tracks of theopavlove, [Left to Solve notes 2494994 and 2495003](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0), with the affine product test of the same author, [notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0). We address the possibility of discarding exceptional points by a density argument, related to the null-deletion question in [note 2892200 by lings520](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0). The periodic estimate is a version of the almost-everywhere method discussed by [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734).

**Theorem.** For every $\varepsilon>0$ there are a compact $E\subseteq[0,1]$ of measure greater than $1-\varepsilon$, a compact set $F\subset E$ of Hausdorff dimension zero and a nonempty compact set $U$ of positive-slope affine maps with all of the following properties.

* Every point of $F$ is a Lebesgue density point of $E$. Every $h\in U$ satisfies $h(A)\subseteq F$.
* For every tail of the sequence, the scales of copies in $E$ are Lebesgue null, indeed null for a common Hausdorff gauge $g$ with $g(r)/r\to\infty$ as $r\to0$. For copies contained in $F$, even the joint set of translation and dilation parameters has Hausdorff dimension zero.
* Given any positive integers $m_j$, there are $\delta_j>0$ with $\sum_j\delta_j<\infty$ such that for any finite nonempty sets $D_j$ of affine maps of cardinality at most $m_j$ at distance at most $\delta_j$ from the identity, there is an affine $h$ satisfying
$$
 \left(\lim_{n\to\infty} d_1\cdots d_n\right)h\in U
 \qquad\text{for every choice }d_j\in D_j.
$$

In particular this works with independent small translations and changes of scale, including tests with sizes prescribed separately at each step. It does not guarantee the property when sizes are allowed to grow in response to the smallness thresholds. The deliberately included family can be removed by deleting a null set, but passage to density points alone preserves all of it. See [Perfect relations](PerfectRelations.md) for the perfect independent sets supported on this example and [Perfect affine families](PerfectAffineFamilies.md) for the complementary test using absolute base coordinates.

## Constructing the parameter set

Work in a fixed closed rectangle $R$ with dyadic rational endpoints of positive area in the positive-slope half-plane with $h(A)\subset (1/4,3/4)$ for all $h\in R$. We can and do take $R\subset[-2,2]^2$. Start a sequence of disjoint binary blocks with tests
$$
 \operatorname{dist}_\infty(h,2^{-N}\mathbb Z^2)\le 2^{-M}
 \qquad (M>N).
$$
Choose successive integer endpoints in advance so that $N/M\to0$, $M-N\ge10$ and the next $N$ exceeds the preceding $M$ by at least $10$. The first $N$ clears their denominators and is large enough that both side lengths of $R$ exceed $100\cdot 2^{-N}$. At stage $k$ use a positive finite run of these blocks, coloured cyclically $1,\ldots,k$, ending at a completed cycle. Require that one of the colours succeed on all its blocks in this run. Let $U$ be the set meeting all stage conditions. All tests are closed.

For now regard the lengths of the runs as arbitrary. At stage $k$ we may also provisionally continue the current cycle forever, keeping its colour fixed, rather than proceeding to stage $k+1$. Call the resulting compact set $U_k$. It is a finite union of compact tracks indexed by the choice of that final colour. Each track $V$ and its square have Hausdorff dimension zero since at its successful blocks we have covers by $O(2^{2N})$ squares of side $2^{1-M}$. Every dyadic grid point of denominator $2^M$ satisfying the stages up to the end of a run succeeds forever after. The constraints up to such an endpoint are unions of closed grid squares of that mesh before intersection with $R$.

All endpoints and all interval constraints in these closed grid squares align with the mesh. Thus each feasible point has a feasible grid vertex within $2^{-M}$, including points of lower-dimensional faces. Consequently $U$ and $U_k$ are at Hausdorff distance at most $2^{-M}$ if $M$ ends run $k$. Both are nonempty by the same grid observation at the start.

## Fitting infinite products

Choose strictly increasing stages $k_j\ge2$ so that $k_j\ge\prod_{l\le j}m_l$. Let $M_j^*$ be the endpoint just before stage $k_j$, with value zero if there is none. Use
$$
 \delta_j=2^{-M_j^*-j-12}.
$$
At stage $k$ call the indices $j$ with $k_j\le k$ active. Assign each possible product of the active factors in order to a distinct colour, including the empty product when none are active. The cardinality bound ensures enough colours.

For any choices of factors, the operation $w\mapsto(d_1\cdots d_n)w$ on coefficient vectors is a translation followed by scalar multiplication, with positive scalar between $1/2$ and $2$. Indeed the scalar is the product of slopes, between $\prod(1-\delta_j)$ and $\prod(1+\delta_j)$. For $w\in R$, appending a factor changes the image by at most $6\delta_j$, since $w$ has norm at most $2$ and preceding slopes are bounded by two. Products converge uniformly. In any block ending at $M$, all inactive factors therefore contribute total error at most $2^{-M}/4$.

Construct nested closed squares for $h$, starting in $R$. In each block let $P$ be the prefix assigned to its colour, using the identity for an unused colour. The image of the current square or rectangle under $w\mapsto Pw$ has side lengths at least $4\cdot2^{-N}$ by the padding between blocks. Choose a grid point of mesh $2^{-N}$ at least $2^{-N}$ inside this image on all sides. Take the new square centred at its inverse image with side $2^{-M-2}$. It fits inside the parent and every $h$ in it has $Ph$ within $2^{-M}/4$ of the grid point. The next padding guarantees the asserted size bound inductively. At the limiting $h$, for each choice of factors all blocks assigned to its active prefix succeed, including the error due to inactive factors. Only the identity was used in the first block. The margin there and the choice $k_1\ge2$ ensure all final images stay in $R$. This proves the product assertion.

## Choosing the run lengths

For compact $V\subseteq R$ put $F(V)=\{h(a):h\in V,\ a\in A\}$, compact by continuity. We will take $F=F(U)$. At stage $k$, the provisional $U_k$ is independent of where the current run will end, since the cycle is continued provisionally forever. The set $F(U_k)$ is a countable union of Lipschitz images of the $k$ individual tracks. Fix any finite list of distinct probe values among the $a_i$. If at least $k+1$ of the points $x+t a_i$ from that list lie in $F(U_k)$, two of them are images from the same track under possibly different evaluations at elements of $A$. These two values determine $(x,t)$ by an invertible linear map. The set of parameters is thus contained in a countable union of Lipschitz images of track squares and has dimension zero.

We need two applications of this observation. First, consider parameters $(x,t)$ with $x\in[-k,k]$ and $1/k\le |t|\le k$ for which $k+1$ specified consecutive probes all lie in $F(U_k)$. This is a compact set of dimension zero. For each starting index from $1$ through $k$, choose a finite open cover of these parameters by balls of diameter below $1/k$ with sum of diameters to power $1/k$ below $2^{-k}$. Second, we will specify a larger finite list shortly and use a small-length open cover of the projection onto $t$ of the compact set where at least $k+1$ of that list are in $F(U_k)$, with the same bounds on $(x,t)$.

For the second application take $p_k>0$ with $p_k<1/10$ and $\sum_k 4p_k<\varepsilon$. Choose $n_k$ so large that
$$
 (k+1)(4/p_k)(1-p_k/8)^{n_k}\cdot 2k<2^{-k}.
$$
Choose $k+1$ disjoint groups of $n_k$ sequence values with indices beyond $k$, having successive ratios below $1/2000$ within each group. Their union is the larger finite list. Choose the indicated open cover of projected parameters by finitely many open intervals of total length below $2^{-k}$.

All the chosen covers stay valid if $F(U_k)$ is replaced by its closed $2r_k$-neighbourhood for sufficiently small $0<r_k<2^{-k}$. Otherwise compactness of the parameter box and finiteness of the probes give a limiting violation. End the current run late enough that the Hausdorff distance of $F(U)$ from $F(U_k)$ is below $r_k$ regardless of future run lengths, by the grid bound and the uniform Lipschitz bound $1+a_1$ for evaluation. Thus the same covers work whenever the tested points belong to the closed $r_k$-neighbourhood of $F(U)$.

The first covers for arbitrarily large $k$ give dimension zero for all joint parameters of copies of each tail in $F$, by restriction to fixed bounded boxes and then countable union. Since $U$ is among those parameters, it has dimension zero, and so does $F$ as a countable union of Lipschitz images of $U$.

## Keeping the implanted points at density one

For each $k$ take $q_k$ sufficiently large that $q_k r_k\ge1/p_k$ and every selected probe $a_i$ at stage $k$ satisfies $q_k a_i\ge100$. Delete only
$$
 \{y\in[0,1]:\operatorname{dist}(y,F)>r_k,\ \|q_k y\|_{\mathbb R/\mathbb Z}<p_k\}.
$$
The full periodic deletion has measure at most $2p_k+2/q_k\le4p_k$. The surviving set $E$ is compact and has the required measure. At a point of $F$, in a centred interval of small radius $r$, only stages with $r_k<r$ contribute. For each such stage the deleted proportion is at most $2p_k+1/(q_k r)\le3p_k$. The sum tends to zero as $r\downarrow0$, proving density one.

For each selected group, the set of $t\in[-k,k]$ for which $\{q_k t a_i\bmod1\}$ misses an open arc of length $2p_k$ has length at most $(4/p_k)(1-p_k/8)^{n_k}2k$. Indeed apply the single periodic test of [Moving patterns](MovingPatterns.md) on $[-k,k]$ with phases $q_k t a_i$ ordered by increasing slope. Thus the union of bad scales from the $k+1$ groups lies in a finite collection of intervals of total length below $2^{-k}$.

For any other $t$ every translation of each group meets the full periodic deletion when contained in the unit interval. A copy surviving in $E$ must therefore have at least $k+1$ probes within distance $r_k$ of $F$, one in each group. The second cover applies. Consequently the scales of copies in $E$ of the tail beginning at index $l$ with $1/k\le|t|\le k$ lie, for every $k\ge l$, in finitely many intervals of total length below $2^{1-k}$. Here the translation is inside $[0,1]$ by taking limits.

To obtain the common gauge choose from these covers one at each $k$ and subdivide into intervals of a common length $s_k$ so small that the total length is at most $2^{2-k}$. Take $s_{k+1}<s_k/4$. Interpolate linearly from $g(s_k)=2^{k/2}s_k$, with $g(0)=0$ and increasing continuation above $s_1$. Then $g(r)/r\to\infty$ and the costs tend to zero. Exhaust the nonzero scales by fixed bands and take a countable union over starting indices. $\square$
