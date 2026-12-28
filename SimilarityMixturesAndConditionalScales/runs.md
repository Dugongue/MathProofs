# Growing runs of simultaneous misses in geometric and lacunary sequences

The finite routing argument for [geometric sequences](https://arxiv.org/abs/2611.02454) gives more than a single missing term. We quantify how fast both a run of consecutive misses and a menu of simultaneous alternatives may grow, while requiring many disjoint runs. The menu may be chosen anew on every tested interval. The choice within it may change at every index.

We use the simultaneous block tests of *Sharp counts of missing blocks for families of contracting trajectories*. The distinction here is a growing test size. A qualitative result for every fixed block length does not prescribe that length in terms of the actual indices. Compare also [growing logarithmic gaps](https://aixiv.online/abs/2610.01475) and [simultaneous power asymptotics](https://aixiv.online/abs/2610.01480).

## Geometric consequence

Fix $0<\eta<1$ and a positive integer function $f(N)=o(\log\log\log N)$. There is a compact $E\subset[0,1]$ of measure above $1-\eta$ with the following property. For every $0<q<1$ and $B\ge 1$, for arbitrarily large integers $N$, every $x\in E$ and every menu of $K$ real numbers $B^{-1}\le |u_j|\le B$ admit at least
$$
                       \left\lfloor N\exp(-\sqrt{\log N})\right\rfloor
$$
disjoint blocks of $H$ consecutive indices in $[N,2N]$, simultaneously missing $E$ in the sense that
$$
 E\cap\left(x+q^n\left(u_j+[-e^{-N},e^{-N}]\right)\right)=\varnothing
$$
for every index of each block and every $j$. Here $K,H$ are arbitrary positive integers with $KH\le f(N)$, and the blocks may depend on the menu. For the larger errors $e^{-\sqrt N}$ one can instead require $\lfloor\sqrt N\exp(-\sqrt{\log N})\rfloor$ blocks.

For example, fix a nondecreasing unbounded $h(n)=o(\log\log\log n)$. The same compact set, chosen for $f(N)=2h(2N)$ with $h$ integer valued, excludes all affine copies of $\{q^n:n\in I\}$ for all $q$ and all infinite $I$ whose successive gaps starting at $n$ are eventually at most $h(n)$. Indeed every sufficiently late such block of length $2h(2N)$ meets $I$, by considering the last index of $I$ before the block. The center must belong to $E$ by closedness. Even arbitrary switching among a fixed finite menu of nonzero coefficients is excluded by using $f(N)=\lceil\sqrt{h(2N)\log\log\log N}\rceil$ instead. The same statement permits finitely many coefficient options on $[N,2N]$ growing with $N$ whenever their count times $2h(2N)$ stays within the prescribed budget.

## General form

Take a fixed nondecreasing sequence $s_n$ of positive numbers. Along an unbounded set of integers $N$, assume for fixed $c>0$ and $A\ge1$ that
$$
 s_N\ge cN,\qquad s_{2N}\ge(1+c)s_N,\qquad s_{2N}\le N^A,
 \qquad \max_{N\le i<2N}(s_{i+1}-s_i)\le b_N,\quad b_N\ge1.
$$
All asymptotics below are along this set. Choose integer functions $T,g,f$ with
$$
 (\log N)^2\le T\le N,\qquad 1\le g=o(T),\qquad
 R=T/g,\qquad 1\le f=o(\log\log\log R).
$$
Assume $b_N\le(\log\log R)^{1-\delta}$ for some fixed $0<\delta\le1$.

For any fixed dimension $d$ and $\eta>0$ there exists a compact $E\subset[0,1]^d$ of volume above $1-\eta$ such that for every $\lambda>0$ and $B\ge1$ there are arbitrarily large $N$ on which the following assertion holds. For every $x\in E$, every $K,H\ge1$ with $KH\le f$ and every $K$ vectors with $B^{-1}\le\|u_j\|_\infty\le B$, there are at least $g$ disjoint $H$-blocks inside $[N,2N]$ satisfying
$$
 E\cap\left(x+e^{-\lambda s_n}
       (u_j+[-e^{-T},e^{-T}]^d)\right)=\varnothing
 \quad\text{for all their indices and every }j.
$$
Taking $s_n=n$ and $T=N$ or $T=\lfloor\sqrt N\rfloor$ proves the first consequence. Indeed $\log\log\log R=\log\log\log N+O(1)$ for these counts. Another example is $s_n=n(\log\log n)^\alpha$ eventually, for any fixed $0<\alpha<1$.

## Proof

It suffices to work with one bounded band $a\le\lambda\le a(1+c/4)$ for $a>0$, one fixed $B$, and a fixed deletion budget $4p$ with $0<p<1/10$. We construct one arbitrarily late successful $N$. Countably many bands and bounds cover the parameters. Repeat each task infinitely often with increasing $N$ and summable budgets totaling less than $\eta$, taking a compact subset after each deletion and then intersecting. Countably many prescribed data sets may thus share $E$.

Work on physical logarithmic scales $\lambda s_n$. The interval
$$
 [a(1+c/2)s_N,\ a(1+c/2)s_N+\gamma T]
$$
lies inside the scale range for every parameter in the band when $0<\gamma<\min(1/10,ac^2/4)$. The gaps are at most $C b_N$ for fixed $C=\max(1,a(1+c/4))$. Use a full ordered tree with
$$
 M=\lfloor(\log\log R)/(2\log 4)\rfloor,\quad
 D=4^M,\quad Q=(4M)^D,\quad w=\lfloor\gamma T/Q\rfloor.
$$
Here $M\to\infty$, $\log Q=o(\log R)$, $w\ge T^{1-o(1)}$, and $w/g=R^{1-o(1)}$. In particular $\log N=o(w)$.

Give each vertex $M$ children until depth $D$. The root gets the first $Qw$ units of the scale interval. At a vertex divide its interval into $M$ groups of length $4r$. In each group use the first $r$ units for tests, and assign the last $r$ units to the child for recursion. Thus $r\ge w$. For a test interval $[l,l+r]$ use a half-open dyadic cube grid of mesh $2^{-\lceil(l+r)/\log 2\rceil}$. Earlier edges in depth-first order have coarser grids, and all descendant meshes are at least $e^{-l-4r}/2$.

Each edge has an independent fair bit on each grid cube. A point goes down the first edge reporting one, or down the last edge when all report zero. In the latter case call the vertex a stop for the point, although routing continues to a leaf. At each leaf independently mark each cube of its incoming grid with probability $p$. Delete the points marked at their final destinations, at expected cost $p$. Only cubes meeting $[-2,3]^d$ are needed. Discard also centers within $e^{-w/8}$ times the mesh of any grid boundary. The cost is $O_d(Qe^{-w/8})=o(1)$ since the number of edges is at most $Q$. For any fixed remaining center expose the bits in its own cubes on all edges. The probability of never stopping is $(1-2^{-M})^D=o(1)$.

Condition on this exposure and a first stop. All $M$ edges there have test intervals of the same length $r$. Fix $K,H$ with $KH\le f$. Take a net of the admissible parameters $(\lambda,u_1,\ldots,u_K)$ in maximum norm at precision $e^{-7r}N^{-A}$ with centers in the parameter set. Its log cardinality is $O_{a,c,B,d}((K+1)r)$ because $\log N=o(r)$. All comparisons below are uniform in the net points.

For a representative and each edge $[l,l+r]$, place targets starting at $l+r/3$ in steps
$$
                       F=10(C b_N H+\log(2B)+1)
$$
up to $l+r/2$. At each target take the first index whose representative scale reaches it and the following $H-1$ indices. These blocks exist, are disjoint, and have scales in $[l+r/3,l+3r/4]$ because $F=o(w)$. The maximum displacement norm on any later block of this edge is less than one quarter of the minimum on the preceding block. Indeed the gap between those blocks in scale is at least $F-Cb_NH$. Consequently different blocks use disjoint grid cubes, none belonging to the center, since every displacement norm is at least $B^{-1}e^{-l-3r/4}$.

All representative points $x+e^{-\lambda s_n}u_j$ tested on this edge follow the center through its earlier necessary decisions, including rejection by earlier siblings. Those grids have mesh at least $e^{-l}/2$ and the shifts are at most $Be^{-l-r/3}$, within the boundary margins. Require the points of each block to activate its edge and end marked. The conditional probability is at least
$$
                          \alpha=(p/2)^f.
$$
Indeed at most $KH$ fresh bits must be one, and after routing at most $KH$ independent marks must be present. Descendant grids refine the edge grid and hence avoid the center's exposed cubes. Distinct blocks on one edge use disjoint cubes from that edge on, and distinct edges at this vertex use disjoint subtrees. Thus for each representative the block tests are independent.

There are at least $Mr/(6F)$ tests. The probability of fewer than $\alpha Mr/(12F)$ successes is at most $\exp(-\alpha Mr/(48F))$ by the binomial lower tail bound. The parameter balance is
$$
 \frac{\alpha M}{F(K+1)}
 \ \gg_{a,c,B}\ \frac{(p/2)^f M}{b_N(f+1)^2}
 \ \ge\ (\log\log R)^{\delta-o(1)}
$$
up to a fixed positive factor. This tends to infinity. Hence a union bound over all nets and at most $f^2$ pairs $K,H$ costs $o(1)$ uniformly at the exposed stop. The promised number of successes exceeds $g$ since $r\ge w$ and $w/g\to\infty$. Averaging over the exposure costs no factor depending on the number of possible stops. Discard centers without a stop or failing a net test. These events are measurable by the finite grids and finite nets.

Finally expand the marked regions to accommodate errors. The net errors can straddle a leaf boundary even when the center is away from it. For each leaf separately, take the union of its incoming cubes routed there and marked. Enlarge each such cube in maximum norm by $e^{-w}$ times its side length. The extra volume inside the unit cube is $O_d(e^{-w})$ since before enlargement all these cubes across all leaves are disjoint and contained in a fixed bounded box. Routing on each incoming cube is constant by refinement. For a successful point on the edge beginning at $l$, changing to the actual parameters and including the allowed perturbation moves it by at most
$$
                    O_B(e^{-l}(e^{-7r}+e^{-T})).
$$
Here $s_n\le N^A$ and $4r\le\gamma T$. This bound is less than $e^{-w}e^{-l-4r}/2$, so the enlarged deletion covers the entire required box. Thus no regularity of the selected menu across indices is needed when switching among its options.

The expected total cost is $p+o(1)$. A realization and inner regularity give the required compact remainder at cost below $4p$. This proves the theorem.

The growing run length is prescribed in advance. The result gives neither a positive constant times $\log\log\log N$ nor a single bound simultaneously dominating every smaller rate. Very sparse scales such as $s_n=2^n$ are outside the hypotheses.
