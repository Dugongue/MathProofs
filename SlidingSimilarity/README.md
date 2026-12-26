# Many missing blocks under an aggregate gap bound

We combine a sliding tree on the index axis with simultaneous requests on its physical grids. The theorem allows long stretches without any reference points, very small gaps elsewhere and varying menus. Compare [the aggregate criterion for individual sequences](https://aixiv.online/abs/2610.02448), [the sliding argument](https://hexagonmath.org/abs/2610.00176), [local word counts](../LocalWordSimilarity/README.md) and [counts of missing blocks](../SimilarityGeometry/Proof.md).

## Theorem

Take a sequence of finite lists $a_1>\cdots>a_m>0$ with $a_1\to0$. All data may depend on the list. Use natural logarithms and set
$$
 L=\log(a_1/a_m),\qquad
 \ell=\log\left(e/\min(1,\min_{i<m}\log(a_i/a_{i+1}))\right).
$$
Prescribe $g=g(m)\ge1$. Suppose
$$
 B=m/(\ell+g)\to\infty,\qquad L=o(m\log\log B).
$$

At each index allow $K$ options $z_{i,k}=a_i f_{i,k}$ where $C^{-1}\le|f_{i,k}|\le C$ for fixed $C\ge2$. A schedule specifies the whole table. Within each column require
$$
 |z_{i,k}-z_{j,k}|\ge C^{-1} e^{-\ell}\min(a_i,a_j)\quad(i\ne j).
$$
For every contiguous interval of $r\ge\sqrt{m(\ell+g)}$ indices suppose the set of restricted multiplier tables admits a sup norm $2^{-t}$-net of log size at most $Dt+o(r)$ uniformly for $t\ge1$, with $D$ fixed. Representatives can be taken from the set by using one extra bit of accuracy.

For every $\eta>0$ one compact $E\subset[0,1]$ of measure greater than $1-\eta$ has this property. For each fixed $H\ge1$, on infinitely many common lists every center $x\in E$ and every allowed schedule have at least $g(m)$ disjoint blocks of $H$ consecutive indices for which
$$
 E\cap [x+z_{i,k}-a_i e^{-(m+L)},\,x+z_{i,k}+a_i e^{-(m+L)}]=\varnothing
$$
for all indices and all options in those blocks. Countably many models may share $E$.

For example take any fixed decreasing positive null sequence with $\log(1/a_n)=O(n)$ and $\ell_n=o(n)$ on its prefixes. Use the last half of each even prefix. For any prescribed $g(n)=o(n)$, $g(n)\ge1$, the hypotheses hold with the requested count $g(2m)$ on the half-list. Every unknown finite menu of fixed nonzero multipliers is covered by countably many bounded bands, since its net costs $O_K(t+1)$ in logarithm and the log gap gives the separation in each column. Thus we get the requested number of missing blocks on selected prefixes, even when the multiplier is chosen separately at every index. Taking $H$ larger than a bound on the index gaps excludes every nonzero affine copy of every syndetic subsequence. For centers outside $E$ the latter conclusion follows by closedness and convergence to the center.

## Proof

Fix $p\in(0,1/10)$, $H$ and a sufficiently late list. We work on the circle using grids of nested dyadic intervals and then take representatives in $[0,1]$. For sufficiently late lists all shifts have magnitude less than $1/8$. Put
$$
 M=\left\lfloor\frac{\log\log B}{2\log4}\right\rfloor,\quad
 d=4^M,\quad Q=(4M)^d,\quad w=\lfloor m/(2Q)\rfloor,\quad N=wQ .
$$
Then $\log Q=o(\log B)$, $w/\sqrt{m(\ell+g)}\to\infty$ and $\ell+g+\log m=o(w)$. Put $T=10(\ell+\log m+\log C)$.

We use a simple disjointness observation on any index segment ending at index $v$. Take mesh between $a_v e^{-\ell}/(200C)$ and $a_v e^{-\ell}/(100C)$. For each of a collection of disjoint $H$-blocks request every option cell and its two neighbors. Each cell occurs for at most one index in any given column by separation. Hence the graph joining blocks whose requests overlap has bounded degree depending only on $K,H$. Greedy selection keeps a fixed positive fraction with pairwise disjoint requests. This remains valid on a refinement when conflicts are tested using the containing coarse cells and their neighbors.

### A crowded segment

If some $w+1$ consecutive indices have log span at most $T$, take the grid above at the last index and mark its cells independently with probability $p$. Use representatives of the multiplier tables on this segment at precision $e^{-2T-2\ell}/(1000C)$. Their log number is $o(w)$. Both the rounding and the prescribed perturbation together move a point less than one cell width, by the span bound and $\ell=o(m)$.

At any fixed center and for a given representative, partition the segment into disjoint $H$-blocks ignoring the remainder and select disjoint requests as above. Each block has all its requests marked with probability at least $p^{3KH}$ independently. A binomial lower tail estimate and a union bound over the representatives give at least $c_{p,K,H}w$ fully marked blocks for every schedule except on a set of centers of expected measure $o(1)$. Delete marks and failed centers. This suffices since $g=o(w)$.

### Sliding the tree

Otherwise every $w+1$ consecutive indices have log span greater than $T$. Choose $J$ uniformly from $0,\ldots,m-N$ and use the next $N$ indices. A vertex with $4Mr$ indices splits into $M$ successive groups of $4r$ indices. Each group gives a tested edge of $2r$ indices, a gap of $r$, and a child subtree of $r$. Repeat to depth $d$, leaving the final child intervals unused. The smallest $r$ is $w$.

Call an edge good when the log span of its entire group is at most $\varepsilon Mr$, where $\varepsilon>0$ will be small and fixed. Each fixed edge has expected span at most $4r L/(m-N+1)$ since a particular gap occurs for at most $4r$ choices of the slide. Therefore for each fixed vertex the probability that fewer than half its edges are good is $O(L/(\varepsilon M m))=o(1)$ by Markov twice.

Each edge uses the grid in the disjointness observation at the last index of the tested part, choosing the largest dyadic mesh allowed by the upper bound. These grids refine in preorder. Between successive tested parts lie at least $w$ skipped indices, including when ascending from a completed subtree. For each new tested part beginning at $u$ remove centers within $4Ca_u$ of the preceding grid boundaries. The total cost is $O_C(Qe^{\ell-T})=o(1)$ by the absence of a crowded segment and the fact that there are at most $Q$ edges.

Put independent fair bits on the cells of each nonlast sibling edge. Route each point down the first edge at its vertex reporting one, taking the last by default if all report zero. Put independent Bernoulli marks of mean $p$ on the incoming grid at each leaf. Delete points marked at their destinations. The expected measure cost is $p$. Also discard centers never defaulting, of expected measure $(1-2^{1-M})^d=o(1)$.

For any fixed center the distribution of its first-default vertex is independent of $J$, since every queried edge uses fresh fair bits. Hence the expected measure defaulting at a vertex with fewer than half good edges is $o(1)$, with no sum of error bounds over the tree. Discard these centers too.

### Simultaneous requests at the first default

Fix the slide and a center outside the boundary deletions. Expose its route only through the first default. At a qualifying vertex take representatives on its entire $4Mr$ indices at precision $e^{-2\varepsilon Mr-2\ell}/(1000C)$. Their log number is $O(D\varepsilon Mr)+o(Mr)$, absorbing additive constants into the error. On each good nonlast edge use disjoint $H$-blocks from the tested part. For each displacement request its translated cell and both neighbors on the finest grid of that edge or its descendants. The rounding and perturbation together move it less than that mesh: the scale ratio to the last descendant is at most $e^{\varepsilon Mr}$ for rounding, and at most $e^L$ for perturbations. Thus marking all requests covers even the indicated intervals.

All earlier required decisions match the center by the boundary margins. The requested cells lie in coarse cells different from that of the center, by the lower displacement bound. Select disjoint requests using the coarse grid on each edge. There are at least $c_{K,H}Mr$ selected blocks over the good nonlast edges for large $M$. Each succeeds if all requested cells activate their own edge and end marked. This has probability at least $(p/2)^{3KH}$, since there are at most $3KH$ requests, and coincident cells reduce the number of bits or marks needed. Conditional on the exposed route the tests for one representative are independent: they use disjoint coarse cells and refinements on one edge, and disjoint tables and subtrees on different edges. Earlier sibling decisions needed by later tests are already known.

A lower tail estimate gives at least $c'_{p,K,H}Mr$ successes except with probability $\exp(-c''_{p,K,H}Mr)$. Choose $\varepsilon$ small enough for the net cost to be absorbed. All representatives succeed with conditional probability $1-o(1)$ uniformly over the vertex. Since $g=o(w)$ this supplies the required number of disjoint blocks. Discard failed centers. Measurability follows from finite lists of representatives and grid decisions.

The expected total deletion is $p+o(1)$. Choose a realization and take a compact subset of the remainder at loss below $2p$ in total. Intersect over the countably many tasks with summable budgets, using arbitrarily late lists for each task. This completes the informal proof. $\square$
