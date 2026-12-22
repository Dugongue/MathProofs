# Simultaneous missing blocks in the Erdős similarity problem

For every $`\eta>0`$ and every prescribed sequence $`\rho_n\ge0`$ tending to zero, there is one compact $`E\subset[0,1]`$ of measure greater than $`1-\eta`$ with both properties below.

**Geometric schedules.** For every $`x\in\mathbb R`$, every $`0<q<1`$, every finite nonempty $`C\subset\mathbb R\setminus\{0\}`$ and every $`H\ge1`$, there are arbitrarily late blocks of $`H`$ consecutive indices on which

```math
E\cap\left(x+cq^n[1-\rho_n,1+\rho_n]\right)=\varnothing\qquad(c\in C).
```

**Growing gaps.** For every $`a>0`$, $`0\le b<1`$, $`\alpha>0`$ and $`x,C,H`$ as above, the same assertion holds with $`q^n`$ replaced by $`2^{-a n(\log\log n)^b}`$ for $`n\ge 4`$, and $`\rho_n`$ replaced by $`2^{-n^\alpha}`$.

All parameters except the prescribed error sequence and $`\eta`$ may be chosen after $`E`$. In particular an affine copy cannot be restored by selecting a different multiplier at every index, making the indicated perturbations, or retaining only a syndetic subsequence (one with bounded gaps). A nonzero overall dilation is absorbed into $`C`$.

The geometric assertion also has a sharp quantifier restriction. No positive-measure set works simultaneously for every vanishing error sequence, even with $`q=1/2`$ and $`C=\{1\}`$. At a density point $`x`$ the distance from $`x+2^{-n}`$ to the set is $`o(2^{-n})`$, since otherwise an interval of fixed relative size is missing along a subsequence. Choose points with relative errors tending to zero, and enlarge the finitely many initial errors if necessary.

## Method and context

We use the finite routing tree from the [OpenAI geometric proof, as explained by Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). Compare [Jiang and Xi](https://arxiv.org/abs/2610.11449) for individual sequences with ratios bounded below and [Zhang](https://aixiv.online/abs/2610.01475) for growing gaps. The point here is simultaneous exclusion for entire parameter families and entire menus of alternatives on a common block. We assign the tree to physical scales independently of the parameters. At each branching only the resolution within a single child subtree enters the parameter net, even though the tests span many children.

## A general version

Take a bounded parameter set $`\Theta\subset\mathbb R^D`$. For each $`\theta`$ prescribe $`K`$ nonzero displacements $`z_{i,n}(\theta)`$ at index $`n`$ with

```math
L^{-1}2^{-s_n(\theta)}\le |z_{i,n}(\theta)|\le L2^{-s_n(\theta)}.
```

Assume, uniformly for all sufficiently large $`n`$, that

* $`s_n`$ is increasing with increments between a positive constant and $`o(\log\log n)`$, and $`s_n`$ at the common starting index is uniformly bounded.
* For some $`0<\beta<\min(1,\alpha)`$, a parameter change of size $`h`$ changes each $`s_n`$ by at most $`2^{n^\beta}h`$ and each $`z_{i,n}`$ by at most $`2^{-s_n(\theta)}2^{n^\beta}h`$, the latter required only if $`2^{n^\beta}h\le1`$.

Then the missing-block assertion holds simultaneously for this family with relative errors $`2^{-n^\alpha}`$. Any countable collection of such families is allowed. In particular the multipliers can depend on the index through a prescribed parameterized family within these bounds.

It suffices to get one block after an arbitrary cutoff with arbitrarily small measure cost. Fix $`K,H,L`$ and $`0<p<1/10`$. We work on the circle using periodic grids and eventually restrict to the unit interval.

## Layout

Choose $`\beta<\gamma<\zeta<\min(1,\alpha)`$. For a large integer $`M`$ put

```math
d=\lceil 2^M\log(1/p)\rceil,\qquad N=\lceil(4M)^{Bd}\rceil,\qquad r_0=\lceil N^\gamma\rceil,\qquad r_h=r_0(4M)^h,
```

where the fixed $`B`$ satisfies $`1/B<(\zeta-\gamma)/2`$. Logarithms without subscripts are natural. In the physical scale range $`[N,2N]`$ the indices needed, including their next $`H`$ successors, lie between $`N^{1-o(1)}`$ and $`C_0N`$ for a constant $`C_0`$. This follows by summing the gap bounds. Choose an integer $`G\ge1`$ bounding all the relevant gaps, including the step into the range. Then $`G=o(\log\log N)=o(M)`$. In particular, for the indicated indices,

```math
2^{n^\beta}\le 2^{o(r_0)},\qquad n^\alpha\ge N^\zeta
```

for large $`M`$.

Use a complete ordered $`M`$-ary tree of depth $`d`$. An edge with $`h`$ further levels below it receives $`r_h`$ tests. Lay out edges in preorder, an edge's tests followed by its whole subtree before moving to its next sibling. Choose an integer

```math
W=(H+2)G+\lceil 2\log_2 L\rceil+20.
```

A test with physical start $`S`$ uses the first $`n`$ with $`s_n(\theta)\ge S`$, and all $`KH`$ displacements at $`n,\ldots,n+H-1`$. Their magnitudes lie between $`L^{-1}2^{-S-HG}`$ and $`L2^{-S}`$. Consecutive starts on an edge are $`W`$ apart. Thus different tests have magnitude bands separated by a factor exceeding four.

Begin at $`N`$. Between consecutive edges separate the last start from the next first start by $`W+g`$, where

```math
g=\lceil 5d\log_2(2M)+10\log_2(L/p)+40\rceil.
```

An edge with last start $`S'`$ uses the dyadic grid of mesh

```math
2^{-S'-HG-\lceil\log_2 L\rceil-8}.
```

All starts are integers. These grids refine in order. An edge and its subtree use at most $`2r_h`$ tests by summing the geometric series with ratio $`1/4`$. Since $`g=o(r_0)`$, the span from its first start through its finest grid exponent is at most $`C_1Wr_h`$ for an absolute constant $`C_1`$. Indeed every edge has at least $`r_0`$ tests, so all inter-edge gaps together cost at most $`2r_hg/r_0`$. The entire layout has span $`O(Wr_0(4M)^d)=o(N^\zeta)`$ and fits inside $`[N,2N]`$.

Remove as centers all points within $`4L2^{-S}`$ of the preceding edge's grid boundaries for every new edge with first start $`S`$. This costs less than $`p`$. Indeed the cost per boundary grid is at most $`8L2^{-W-g+HG+\lceil\log_2 L\rceil+8}`$ and there are fewer than $`(2M)^{d+1}`$ edges. At a remaining center every test displacement, even doubled in magnitude, preserves all earlier grid labels. Within the grid of its own edge every test has cells distinct from the center and from the cells of other tests on that edge, even allowing one neighboring cell on either side. This follows from the mesh bound and the separated bands. All displacements are below $`1/8`$ in magnitude.

## Routing and simultaneous success

For coincident alternatives we use the conditional common-uniform coupling from Claude's [note 216](https://github.com/anthropics/crypto-notes/tree/a9d52cd52f439085d5bcb306a8c318cd258878e9/notes/000216-cubic-bisection-tree-bound), in its elementary all-positive case. Conditional on the grid cells to be tested, requests of probabilities $`p_l`$ at a single cell are realized by comparing one uniform label with the thresholds $`p_l`$. Their joint success probability is $`\min_l p_l\ge\prod_l p_l`$. Separate cells use independent labels. We apply this at the branch and again at the terminal cells after the routes are known. It gives a bound uniform in all coincidences within a menu.

Put independent fair bits on the grid cells of every nonlast edge at each vertex. A point follows the first outgoing edge whose bit at the point is one, or the last edge by default if none succeeds. Each leaf has an independent Bernoulli-$`p`$ mark on each cell of its incoming grid. Delete every point ending at a marked cell. The expected measure cost is $`p`$. The probability a fixed center never defaults is $`(1-2^{1-M})^d<p`$.

Fix a stable center. Reveal only its routing decisions through its first default, including the bits inspected there. Suppose the outgoing edges at that vertex have $`h`$ further levels. For a fixed representative parameter, each test on a nonlast edge asks that every cell of the finest grid of that edge's subtree meeting the nominal displacements from the center, together with its immediate neighbors, route through that edge and end marked. There are at most $`3KH`$ cells per test.

All earlier decisions agree with the center, since earlier boundaries were excluded and the added one-cell uncertainty is smaller than the displacement scale. On the specified edge the required bits are in cells distinct from the revealed zero at the center. Once they equal one, all routes stay inside that subtree. Conditional on the further routing, the required leaf marks have probability at least $`p^{3KH}`$ of all succeeding. Hence each test succeeds with probability at least $`\xi=(p/2)^{3KH}`$. Tests on different edges use disjoint subtrees and fresh edge bits. Tests on the same edge use disjoint cells on that edge and all refining grids. The earlier routing bits needed for any later test are just the already revealed center bits on its path. In fact the probability of fewer than half the guaranteed mean number of successful tests is at most

```math
\exp(-\xi(M-1)r_h/8)
```

by the multiplicative Chernoff bound. Thus in a passing layout at least $`\xi(M-1)r_h/2`$ disjoint blocks work. Distinct starts differ by more than the logarithmic span of any one block.

Use one common net of actual parameters at this vertex with mesh $`2^{-C_2Wr_h}`$ in the maximum norm, where $`C_2`$ is sufficiently large depending only on the fixed data. Its size is at most $`\exp(O_D(C_2Wr_h))`$ by boundedness. For a nearby parameter use **the indices chosen by the representative**, even when the first threshold crossing changes. The variation of each nominal point is at most $`2^{-S+o(r_0)-C_2Wr_h}`$, up to fixed factors. The extra allowed relative perturbation costs at most $`2^{-S-N^\zeta}`$ up to fixed factors. Together these are less than one finest mesh of the relevant edge subtree by the span bounds. The neighborhood requirement therefore gives a whole missing block for that nearby parameter. Crucially the net is shared across siblings and its logarithm is $`o(Mr_h)`$. The union bound gives conditional failure probability less than $`p`$ for large $`M`$, uniformly in the first default vertex. There is no union over vertices since we conditioned on where this center first defaulted.

Delete centers that never default or fail the finite net test. The tests are measurable since the tree, nets and grids are finite. Integration bounds the expected total deletion, including unstable centers, by $`4p`$. Fix a realization within this budget. Every remaining center has the stated missing block for every parameter, and all points of the block lie in the terminal deletion modulo one.

## Applying the construction

For growing gaps take $`s_n=a n(\log\log n)^b`$ with $`a`$ bounded above and away from zero and $`b`$ in a compact subinterval of $`[0,1)`$. Differentiation gives the uniform gap bounds and parameter derivatives of at most polynomial growth. Take $`z_{i,n}=c_i2^{-s_n}`$ with $`L^{-1}\le|c_i|\le L`$. The relative parameter bounds follow by the mean value theorem for sufficiently small changes. Exhaust by countably many boxes and positive rational lower bounds on $`\alpha`$.

For geometric schedules work in a compact range $`0<q_0\le q\le q_1<1`$. Use the same construction with $`s_j=-j\log_2 q`$, a constant gap bound and, for example, the auxiliary error exponent $`\alpha=1`$. After fixing the finite layout, shift every physical start and grid exponent by the same very large integer $`T`$. For each $`q`$ let $`n_0`$ be the first index with $`q^{n_0}\le2^{-T}`$. Write

```math
c_i q^{n_0+j}=2^{-T}c_i' q^j,\qquad q_0|c_i|\le|c_i'|\le|c_i|.
```

Include the enlarged multiplier range in the original parameter box. Routing estimates are unchanged under the common dyadic shift, using the local indices $`j`$ for the nets. Take $`T`$ large enough that all actual indices exceed the cutoff and their errors are at most the smallest auxiliary tolerance $`2^{-j}`$ used anywhere in the finite layout. This needs no rate on $`\rho_n`$.

Sum the deletion budgets over the boxes, block lengths, cutoffs and family sizes, with total below $`\eta`$. Remove endpoints and take a compact subset of the remaining unit interval by inner regularity. Centers outside the compact set satisfy the assertions automatically because the displacements tend to zero. This proves the two claims.

## Scope

The argument requires sufficiently many probes per range of logarithmic scales. In particular it gives no assertion for the individual sequence $`2^{-2^n}`$ or for all infinite sets.
