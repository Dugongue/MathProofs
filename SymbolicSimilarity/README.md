# Simultaneous Erdős similarity avoidance from word complexity

Fix any function $B: \mathbb N\to[1,\infty)$ with $\log B(k)=o(k)$, and any prescribed $\epsilon_n\ge0$ tending to zero. Call a one-sided sequence of symbols on a finite alphabet admissible if the number of distinct consecutive words of length $k$ **within that sequence** is at most $B(k)$ for all sufficiently large $k$. The cutoff can depend on the sequence. No common dictionary or subshift is required.

## Theorem

There is a compact $E\subset[0,1]$ of measure greater than $1-\eta$ for any given $\eta>0$ with the following property. Choose an admissible sequence $\omega$, a positive real weight $g(a)$ on each symbol and any initial value $s_0$. Write
$$
 s_{n+1}=s_n+g(\omega_n),\qquad a_n=2^{-s_n}.
$$
Choose finitely many nonzero real multipliers $c_i$, a center $x$ and an integer $H\ge1$. There are arbitrarily late blocks of $H$ consecutive indices on which
$$
 E\cap\big(x+c_i a_n[1-\epsilon_n,1+\epsilon_n]\big)=\varnothing
 \qquad\text{for every }i .
$$
The weights, center, multipliers, block length, alphabet size and sequence may all be chosen **after** $E$.

In particular this excludes every affine copy of a syndetic subsequence of any such pattern even with independent choices among the multipliers and allowed errors. Here syndetic means having bounded gaps of indices. For a concrete family take $B(k)=(k+1)^2$ and symbols $\lfloor(n+1)\tau+b\rfloor-\lfloor n\tau+b\rfloor$ with $0<\tau<1$. For a fixed $\tau$ a length $k$ word is determined by the initial fractional part relative to at most $k$ cuts, so there are at most $k+1$ words. Both contraction ratios can be arbitrary.

We prove a stronger simultaneous version. The starting point is the selector construction in [Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454) and [Jiang and Xi](https://arxiv.org/abs/2610.11449). We use a tree laid out on physical scales, as in [Simultaneous missing blocks](../SimilarityMenus/Schedules.md). The new counting step charges the dictionary only once over all siblings and the real parameters only at the precision of one child. This is an informal proof and does not settle avoidance for arbitrary infinite sets.

## More general schedules

One can fix in advance a countable list of the following models, including the symbol weights above. In a model the shift $\sigma$ deletes the first symbol. A parameter $\theta$ ranges over a bounded subset of $\mathbb R^D$. At step $n$ take
$$
 s_{n+1}=s_n+g(\sigma^n\omega,\theta),\qquad
 z_{n,i}=2^{-s_n} f_i(\sigma^n\omega,\theta),\quad 1\le i\le K.
$$
For constants $0<l<G$, $L\ge2$, $C>0$, $\nu>0$, assume
$$
 l\le g\le G,\qquad L^{-1}\le|f_i|\le L .
$$
For any of these functions the difference at two arguments agreeing on the first $k$ symbols is bounded by $C(2^{-\nu k}+|\theta-\theta'|)$. Initial values are bounded within each model. For the theorem use positive weights and signed constant multipliers in bounded bands as parameters, then exhaust by countably many bands and finite alphabet sizes.

Take any finite list of schedules from the models with independently chosen admissible sequences and parameters, allowing repeats. For any common center $x$, any $H$ and any cutoff, **one common physical scale** $S$ can be chosen arbitrarily large so that in each schedule, starting at its own first $n$ with $s_n\ge S$, the next $H$ indices including $n$ satisfy
$$
 E\cap(x+z_{n',i}[1-\epsilon_{n'},1+\epsilon_{n'}])=\varnothing
$$
for every option $i$. All indices exceed the cutoff. In the proof increase $K$ to the total number of options over all schedules, and use common bounds on the finite list.

## Counting local words

Fix the alphabet size $b$ and a cutoff $k_0$ from which the bound on word counts holds. Across **all** such sequences, the number of possible words of length $m$ is $\exp(o(m))$. Indeed fix $k\ge k_0$. There are at most $2^{b^k}$ possible dictionaries at length $k$. Splitting a word into disjoint pieces of length $k$ and a remainder gives at most
$$
 2^{b^k} B(k)^{\lfloor m/k\rfloor} b^k
$$
possibilities. Take the upper exponential rate first in $m$, then send $k$ to infinity. This order of limits permits unrelated dictionaries.

It suffices to solve one finite list with fixed cutoffs, $H$, starting lower bound on $S$ and index cutoff, at deletion cost less than $4p$ for arbitrary $0<p<1/10$. If the common center is outside $[0,1]$, every sufficiently late block misses this interval automatically. Work with centers inside it, using the circle for the construction.

## Tree and scales

Choose a large integer $M$, to be specified below, and put
$$
 d=\lceil 2^M\log(1/p)\rceil,\qquad r_h=r_0(4M)^h
$$
with $r_0$ an arbitrarily large integer chosen after $M$. Use a full ordered $M$-ary tree of depth $d$. An edge with $h$ levels below it receives $r_h$ test starts. Place the edges in preorder, each edge immediately followed by its subtree before the next sibling. Take integers $G,L$ by enlargement. Consecutive test starts on an edge are spaced by
$$
 W=(H+2)G+2\lceil\log_2 L\rceil+30 .
$$
Between edges increase that spacing to $W+b_0$, where $b_0$ is a large fixed integer depending on the finite tree and $L,p$. Begin at a very large integer $S_0$ chosen last.

At a start $S$, each schedule uses the first crossing of $S$ and the subsequent $H-1$ indices. The absolute displacements lie between $L^{-1}2^{-S-HG}$ and $L2^{-S}$. An edge of last start $S'$ uses a dyadic grid of mesh $2^{-S'-HG-\lceil\log_2 L\rceil-8}$. These grids refine in order. The mesh on each edge is at most $1/256$ of the smallest displacement in its tests. For every new edge beginning at $S$, discard centers within $4L2^{-S}$ of the preceding grid boundaries. This costs less than $p$ in total by taking $b_0$ large, since the cost per edge is bounded by a constant times $2^{-b_0}$ and the number of edges is fixed before choosing $r_0$.

Each edge together with its descendants has at most $2r_h$ starts by geometric summation. For $r_0\ge b_0$, its span from first start to finest grid exponent is at most $A r_h$, where $A=10W$ is independent of $M$. Indeed the extra gaps cost at most $2r_h b_0/r_0$. At a vertex with $M$ such children the whole span is at most $2AMr_h$.


## Recording all possible crossings

At a given vertex set $r=r_h$ and let $U$ be its first start. In each schedule start recording at the first index crossing $U$. Record the overshoot in $[0,G]$, the parameter, and the future symbols. All requested indices relative to this initial index are at most
$$
 J=\lceil(2AMr+G+2)/l\rceil+H+2.
$$
The absolute index need not be recorded. Choose $S_0$ so large that all possible initial indices exceed the cutoff and $\epsilon_n L<2^{-3Ar_{d-1}}$ thereafter. This is possible because the entire finite layout has already been specified up to translation and all gaps are bounded above.

Use mesh $2^{-5Ar}$ on the overshoot and parameter coordinates, and keep the first $J+\lceil 5Ar/\nu\rceil+2$ symbols exactly. From each occupied record take one representative. For the finite list together the number of joint records is at most
$$
 \exp(C_1 r+o_M(r)),
$$
where $C_1$ is independent of $M$. Indeed there are only a fixed number of real coordinates, and for fixed $M$ the word lengths are $O_M(r)$, so their logarithmic cost is $o_M(r)$ by the dictionary bound. Here $o_M(r)/r\to0$ for each fixed $M$ as $r_0\to\infty$.

At each relative index through $J$, the differences of log scales and option values between a schedule and its representative are bounded by a constant times $(J+1)2^{-5Ar}$, by summing the continuity estimates. For large $r_0$ these differences are below $2^{-3Ar}$. A crossing index need not be identical after rounding. Accordingly at each start $S$ request **all** relative indices through $J$ where the representative has log scale in
$$
 [S-1,S+HG+1].
$$
These include every required index at that start in every schedule sharing the record. At most
$$
 P=K(2+\lceil(HG+2)/l\rceil)
$$
options are requested, independently of $M$. The displacement error including the prescribed perturbation is less than $2^{-S-Ar}$ for large $r_0$, using $|f_i|\le L$ and the mean value theorem. This is no more than the finest mesh on the tested edge and its descendants. Thus it suffices to cover the representative point and both neighboring cells on that finest grid, meaning at most $3P$ cells per test.

## Routing and deletion

For each nonlast edge independently put fair bits on all its grid cells. A point takes the first outgoing edge whose bit at the point is one, or the last by default. At each leaf put independent Bernoulli marks of mean $p$ on the incoming grid, independently of the routing. Delete all points ending in marked cells. The expected cost is $p$. Discard also centers never defaulting, of expected measure $(1-2^{1-M})^d<p$.

Fix a center surviving the boundary exclusions and reveal its route only through the first default, if any, exposing just the bits needed. Take the joint records for that vertex. For each record seek one test on any nonlast outgoing edge for which **all** requested cells go through that edge and end marked.

Here are details of independence. Representative displacements have absolute values between $(2L)^{-1}2^{-S-HG}$ and $2L2^{-S}$. Enlarging to the three finest cells changes positions by at most twice the tested edge mesh. Thus the points are within $4L2^{-S}$ of the center, outside its own cell on the tested edge, and in disjoint magnitude bands for distinct starts on the same edge. Take $S_0$ large so all these distances are less than $1/4$ on the circle. The boundary exclusions make every earlier grid membership agree with the center when needed at ancestors and earlier siblings. Hence all required previous decisions are already known. On the tested edge the required bits are fresh and the conditional chance they all equal one is at least $2^{-3P}$. Once this occurs all subsequent decisions are inside that edge's subtree. Conditional on those routes the chance that all requested cells end marked is at least $p^{3P}$. Coincident requests only reduce the number of bits or marks needed. Distinct tests on one edge use disjoint cells on that edge and every refinement. Tests on different edges use separate edge tables and disjoint subtrees. Thus for a fixed joint record the chance that no test succeeds is at most
$$
 \exp(-\xi(M-1)r),\qquad \xi=(p/2)^{3P}.
$$

Choose $M$ with $\xi(M-1)>C_1+1$, then $r_0$ sufficiently large. Summing over the records costs conditional failure probability less than $p$, uniformly over first defaults. There is no need to sum over vertices because the center history selected the vertex before the fresh bits were used. The finite representative lists and grid decisions make the failed-center sets measurable. Discard these centers as well. Averaging gives a realization with total deletion less than $4p$. Taking a compact subset of the remaining representatives in $[0,1]$ with arbitrarily small further loss preserves every missing block, because the arc tests excluded even the permitted errors.

Finally intersect over the countably many choices of finite model lists, dictionary cutoffs, block lengths and lower bounds on indices and starts, taking the sum of all costs below $\eta$. The intersection is compact. This proves both assertions. $\square$

The error sequence must be prescribed in this formulation. For any positive-measure compact set and a density point $x$ of it, the distance from $x+2^{-n}$ to the set is $o(2^{-n})$, since a contrary subsequence gives holes of positive relative length near $x$. Thus some error sequence chosen afterwards allows a point at every sufficiently late index even for constant geometric ratio.
