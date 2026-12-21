# Joint phase entropy at a fixed base

Use the notation $S_y(E,I)$ of [the fibre removal theorem](FibrePowers.md), with $I=[1,2]$. Suppose $A-a$ contains positive probes $b_i$ with $b_{i+1}\le b_i/16$. Fix any sequence of integers $N\to\infty$. For nonempty $B\subset I$ let $H_N(B,r)$ be the logarithm of the number of different arrays obtained from $t\in B$ by binning the phases
$$
 t b_i/(8 b_j)\pmod1,\quad N\le i\le j<2N,\quad j-i\le 2r
$$
into $N^3$ equal half-open arcs. Call $B$ thin for this test if
$$
 \max_{\lceil\sqrt N\rceil\le r\le N}
 \frac{H_N(B,r)}{r\log\log N}\longrightarrow0.
$$
Include the empty set as thin.

**Theorem.** From any compact $E\subset[0,1]$ one can remove arbitrarily little measure retaining a compact $E'$ such that every nonempty $S_y(E',I)$ lies in a compact subset of $S_y(E,I)$ having no nonempty relatively open thin part. In particular, one may eliminate all copies over bases whose original fibre is thin. The result applies simultaneously to countably many prescribed probe sequences and index schedules, by intersection of compact hosts with summable losses.

**Proof.** We first remove all copies whose scales lie in a given measurable family $B_y$ of thin subsets of $I$. Here we need only Borel hit tests for the finitely many phase bins at each $N,r$. These hold for compact-valued families with Borel open hit tests restricted to relatively open intervals, since a joint bin is a finite union of intervals and points and such intersections are countable unions of compact sets.

Use the tree and parameters of [Theorem 2](JointEntropy.md), with a fixed small loss budget. Replace the grid ending at index $j$ by the joint address of
$$
 z/(8b_\ell)\pmod1,\quad N\le \ell\le j,
$$
in 64 equal half-open arcs. Delete the points of $[0,1]$ within circle distance $2N^{-3}$ of a boundary in any of these coordinates. This costs $O(N^{-2})$ by periodicity for sufficiently large $N$. Earlier grids are stable at remaining centers under later displacements $t b_i$ by the gap $g$. In a window, distinct probes and the center occupy distinct addresses on every grid ending at or after that window. For two probes take the earlier one's own coordinate, where the phase difference has magnitude between $15/128$ and $1/4$.

At a first default of height $h$, put $r=r_h$. Take one scale representative in each joint bin met by $B_y$ at this $r$. For $i$ in the tested window, all descendant coordinates with $\ell\ge i$ differ in phase between a scale and its representative by at most $N^{-3}$ since the subtree span is at most $2r$. For $\ell<i$ the phase difference is also at most $N^{-3}$ when $i-\ell\ge g$. For the remaining backward differences we additionally bin $t$ itself into $N^3$ equal intervals, increasing log cardinality by at most $3\log N$. Thus a successful representative forces actual deletion, since an actual surviving point is away from the boundaries.

Use a fixed representative in each nonempty ambient refined bin, so choices are measurable even if this representative lies outside $B_y$. The same conditional independence calculation gives the upper bound
$$
 \exp(H_N(B_y,r)+3\log N-(M-1)r\tau/2)
$$
for failure at this vertex for nonempty $B_y$, with zero failure if empty. Truncate at one. Uniformly in height this tends to zero at each base by thinness. Integrate by dominated convergence and complete the deletion as in Theorem 2. The surviving compact host may be intersected with any prior compact host at the same additional cost.

Apply the countable derivative stabilization argument of [the fibre removal theorem](FibrePowers.md). Explicitly, from each compact fibre delete all its intersections with relative rational basis intervals for which the intersection is thin, using the local step for each basis interval separately. The resulting fibres are compact-valued with Borel open hit tests by the same finite subcover argument. The thinness predicate is Borel by the finite hit tests above. Iterate by intersection at countable limits. The measures of all basis hit sets stabilize at a common countable ordinal, so outside a null set of bases no further relative open piece is removed. Use summable budgets over the countably many preceding steps and remove these exceptional bases by inner regularity. This proves the assertion.

## A full-dimensional example with many distinct histories

Take $b_i=2^{-4^i}$. Choose $N=4^m$ for sufficiently large $m$. Set $L_N=\lfloor\exp(\sqrt{\log\log N})\rfloor$. In the binary fractional digits of $t\in[1,2)$ impose the following constraints at all these blocks. For every $N\le i<j<2N$ prescribe the first $d_N=\lceil 6\log_2 N\rceil$ digits following position $4^j-4^i-3$ to encode, in ordinary padded binary, the integer
$$
 \lfloor 2^{d_N} c_{j-i}/L_N\rfloor,\qquad 0\le c_{j-i}< L_N.
$$
The symbols $c_s$ are integers chosen independently per lag and per block. Also require that the next digits put the entire corresponding phase inside a single $N^{-3}$ bin independent of the free tail. To do so choose a subinterval of the prescribed binary interval by appending two bits, taking a closed quarter avoiding bin boundaries. This is possible since the binary interval has length at most $N^{-6}$. Interpret digits using the expansion not eventually all ones.

The digit intervals do not overlap. Within a block the differences are distinct by their 2-adic valuations and separated by at least $4^N$. Across blocks the smallest new difference exceeds the largest previous difference by more than the required length. These constrained positions have density zero, as only $O(N^2\log N)$ positions through a block can be constrained while its first position is of order at least $4^N$. Even fixing all symbols to zero leaves a set of Hausdorff dimension one. Indeed independent fair bits in free positions give each length-$q$ binary cylinder mass at most $2^{-q+o(q)}$, and every interval of that length scale meets at most three cylinders.

For the set $B$ allowing all symbols, the diagonal contributes at most $O(\log N)$ to log cardinality since its phases coincide. Thus
$$
 H_N(B,r)\le 2r\log L_N+O(\log N).
$$
The set is thin. Yet $H_N(B,N)\ge(N-1)\log L_N$ because distinct symbols are separated by more than a bin width. This gives superlinear full-block log cardinality. The theorem eliminates every copy at these scales for the indicated probes, with arbitrarily small loss, despite the full Hausdorff dimension. No comparison of optimality over all possible alternative probes is intended.
