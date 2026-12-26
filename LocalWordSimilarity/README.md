# Local word counts and large individual gaps in Erdős similarity

We give a simultaneous avoidance criterion with no global restriction on the dictionary of a sequence and no pointwise small upper bound required on every logarithmic gap. The hypotheses use long windows starting at the current index. The proof builds on [symbolic schedules](../SymbolicSimilarity/README.md), the selector tree of [the geometric case](https://arxiv.org/abs/2611.02454) and its [bounded-ratio extension](https://arxiv.org/abs/2610.11449). Compare also [the aggregate growth criterion for individual sequences](https://aixiv.online/abs/2610.02448). Our focus is a single set for a whole class with menus and prescribed perturbations.

## Statement

Take constants $0<\beta<\min(\alpha,1)$, $0\le b<1$. Let $\Omega$ be a family of infinite words on a fixed finite alphabet. For lengths $n^\beta\le m\le n$ assume that the number of possible length-$m$ words beginning at position $n$, **across the whole family**, is at most $\exp(o(m))$ uniformly as $n\to\infty$.

With bounded initial log scales and a parameter $\theta$ in a bounded subset of a fixed finite-dimensional real space, put
$$
 s_{n+1}=s_n+g_n(\sigma^n\omega,\theta),\qquad
 z_{n,i}=2^{-s_n} f_{n,i}(\sigma^n\omega,\theta),\qquad 1\le i\le K
$$
where $\sigma$ drops the first letter and indices start at zero. Assume uniformly $g_n\ge l>0$, $L^{-1}\le|f_{n,i}|\le L$, and for all large $n$ and integers $n^\beta\le m\le n$,
$$
 s_{n+m}-s_n\le C m(\log\log n)^b .
$$
Require a uniform bound on the scales at the start of this range. Changes of $g_n,f_{n,i}$ when the input words agree for $k$ symbols and the parameters differ by $t$ are at most $C2^{n^\beta}(t+2^{-\nu k})$ for some $\nu>0$.

**Theorem.** Given $\eta>0$, one compact $E\subset[0,1]$ of measure greater than $1-\eta$ works simultaneously for every schedule, every center $x$ and every positive integer $H$. There are arbitrarily late runs of $H$ consecutive indices on which
$$
 E\cap(x+z_{n,i}[1-2^{-n^\alpha},1+2^{-n^\alpha}])=\varnothing
 \qquad(1\le i\le K).
$$
One may prescribe countably many models. In particular, nonzero real dilations may be included by taking them as an extra parameter in countably many bounded bands away from zero, increasing the constants as needed. This excludes affine copies even after independent choices from each menu and restriction to any index set of bounded gaps.

## An example with a full global dictionary

Take
$$
 g_n=(\log\log(n+10))^b w(\omega_n)+n^{\beta/2}\mathbf1_{\{n=2^j,\ j\ge1\}}
$$
with symbol weights in fixed positive bounded bands and take the options to be fixed nonzero constants. Start with a constant word or a family with a common subexponential dictionary. Allow arbitrary edits on the intervals $[2^j,2^j+j]$ for $j\ge1$. A window of length at most $n$ starting at $n$ sees only $O(\log n)$ edited positions, and for $m\ge n^\beta$ their logarithmic cost is $o(m)$. Such a window also meets at most two powers of two, so the jumps cost $O(n^{\beta/2})=o(m)$. The edits can put every finite word somewhere in one sequence. Thus the theorem permits both a full global dictionary and unbounded polynomial-sized individual gaps.

## The layout

Fix $0<p<1/10$, $H$ and a cutoff. Enlarge $L$ to an integer at least two. Choose
$$
 \beta<\gamma<\zeta<\min(\alpha,1),\qquad B>0,\quad 2/B<\zeta-\gamma .
$$
For a large integer $M$ set
$$
 d=\lceil2^M\ln(1/p)\rceil,\quad N=\lceil(4M)^{Bd}\rceil,\quad
 r_h=\lceil N^\gamma\rceil(4M^2)^h.
$$
Use the ordered $M$-ary tree of depth $d$. In preorder give each edge with $h$ further levels below it a physical log-scale interval of integer width $r_h$, starting the layout at $N$. Separate consecutive intervals by a gap of
$$
 g=\lceil10d\log_2(2M)+20\log_2(L/p)+100\rceil .
$$
An edge ending at $V$ uses the dyadic grid of exponent $V+\lceil\log_2 L\rceil+10$ on the circle. The grids refine in order. For an edge of width $r$ the total width of its descendant edges is at most $r/(4M-1)$ by geometric summation. Gaps cost at most $(g/r_0)$ times total interval width within a subtree, up to one extra gap, and $g/r_0=o(1/M)$. Hence each edge and subtree span at most $2r$ for large $M$, and the whole layout spans $O(r_0(4M^2)^d)=o(N^\zeta)$.

All indices needed in the range $[N,2N]$ have $N^{1-o(1)}\le n\le C_0N$. Indeed summing the upper bound over doubling intervals gives $s_n=O(n(\log\log n)^b)$ uniformly, and the lower gap gives the other direction. Put $G=C_1(\log\log N)^b=o(M)$ with $C_1$ sufficiently large. A step entering an edge overshoots by at most $O(N^\beta G)$ by applying the upper bound to the next $\lceil n^\beta\rceil$ steps from its predecessor. This is $o(r_0)$. Every edge of width $r$ has at least $r/(3G)$ indices in it, since $\lfloor r/(2G)\rfloor$ subsequent steps have total width at most $r/2$. Their number lies in the permitted window range by the choices of exponents.

## Counting a whole sibling group

At any vertex let $r$ be the width of each outgoing edge. Denote the left endpoint of the first edge by $U$ and the right endpoint of the penultimate edge itself by $V$. Record the first index $a$ reaching $U$ and the number $m$ of consecutive indices starting there with $s_n\le V$, **including** those in all intervening gaps and subtrees. We have
$$
 (M-1)r/(3G)\le m=O(Mr),\qquad r=o(m).
$$
Record also $s_a,\theta$ at mesh $2^{-10r}$ and the next $m+\lceil 10r/\nu\rceil+2$ symbols starting at $a$. This length lies between $a^\beta$ and $a$ for large $M$, since the whole span is $o(N^\zeta)$ and $\gamma>\beta$. For fixed $m$ there are at most
$$
 \exp(O(r+\log N)+o(m))=\exp(o(m))
$$
records. This bound is uniform in the vertex. Take an actual representative for each occupied record. The continuity assumptions, summed over at most $m$ steps, keep all scale and multiplier discrepancies below $2^{-6r}$ since $N^\beta=o(r)$. The prescribed relative errors are smaller still since $n^\alpha\ge N^\zeta$ for large $M$.

Of the total width from $U$ through $V$, the portion outside the $M-1$ nonlast edge intervals is $O(r)$ by the descendant estimate. By the lower gap, at most $O(r+M)=o(m)$ indices of the representative lie there. This is the reason to use the factor $4M^2$ in the layout. Ignore indices within two scale units of each endpoint and the last $H-1$ remaining indices on each edge as possible starts. These losses are $O_H(M)$. Within each nonlast edge choose available starts at an index stride of
$$
 H+\lceil(2\log_2 L+10)/l\rceil
$$
reading $H$ consecutive original indices each time. Thus we have at least $c_H m$ tests for a fixed positive constant depending also on $l,L$. Different tests on one edge have disjoint magnitude bands separated by a factor greater than four. The complete chosen blocks are inside that edge. At each tested index the actual displacements with perturbations differ from the representative ones by less than one finest mesh of that edge and its descendants: the absolute error is $O_L(2^{-s_n-6r})$ while the finest grid exponent exceeds $s_n$ by at most $2r+O_L(1)$. No agreement of exact crossing indices at intermediate edges is needed.

## Routing and conclusion

Use the circle and exclude centers within $4L2^{-S}$ of the preceding grid boundaries whenever a new edge starts at $S$. The total cost is below $p$ since there are fewer than $2M^d$ edges and each exclusion costs at most $2^{15}L^2 2^{-g}$. On the cells of each nonlast edge place independent fair bits, routing each point to the first successful outgoing edge, or the last by default. At each leaf independently mark the incoming grid cells with probability $p$. Delete points ending at a marked cell and discard centers never defaulting. These have expected costs $p$ and $(1-2^{1-M})^d<p$ respectively.

For a fixed stable center, expose only the routing bits needed through its first default. Use the records at that vertex. For each test of a representative require every finest cell containing a translated option and its two neighbor cells to route through the test edge and end marked. At most $3KH$ cells are requested. Each earlier decision agrees with the center because the perturbation including these cells is below $4L2^{-S}$ and the earlier grids are coarser. All requested cells project away from the center on their own edge grid by the margin in its exponent. The bands keep tests on one edge disjoint even after enlargement. The fresh bits and subsequent leaf marks therefore give success probability at least $(p/2)^{3KH}$, with independent tests within a fixed record. Indeed distinct edges use separate subtrees, and distinct tests on one edge have disjoint cells in every refinement. Repeated requests within a test only lower the number of required marks.

The conditional probability that any record fails to have a successful test is bounded by
$$
 \sum_m \exp(o(m)-c_H(p/2)^{3KH}m)<p
$$
for large $M$ by the uniform estimates and the diverging minimum $m$. Discard failed centers too. All lists of representatives are finite, so the grid tests are measurable. Integration gives a realization with deletion cost less than $4p$. Passing to a compact subset of the remainder in $[0,1]$ costs arbitrarily little more. Centers outside the interval already have the eventual property by convergence. Intersect over all cutoffs, lengths and prescribed models with summable costs below $\eta$. This completes the informal proof. $\square$
