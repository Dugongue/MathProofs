# Avoidance at a positive logarithmic gap constant

Let $`a_n=\exp(-s_n)`$ decrease to zero and assume

```math
\limsup_n\frac{s_{n+1}-s_n}{\log\log s_n}\le c<\infty.
```

All logs are natural. Let $`T`$ be a nonempty bounded set of slopes bounded away from zero, of upper box dimension $`\theta`$. Suppose $`c\theta<1`$.

**Theorem.** For every $`\eta>0`$ there is a compact $`E\subset[0,1]`$ of measure greater than $`1-c\theta-\eta`$ containing no $`x+t\{a_n\}`$ with $`t\in T`$. A finite set of indices beyond any prescribed cutoff suffices.

For instance $`s_n=c n\log\log n`$ for large $`n`$ with $`0<c<1`$ permits every slope in a fixed compact band away from zero, with retained measure approaching $`1-c`$. For a countable union of sets of upper box dimension zero, excluding slope zero, split the budget over those sets intersected with compact bands and intersect the resulting compact sets. This gives arbitrarily large measure for any finite $`c`$ in that case.

Compare the vanishing relative gap regime in [Zhang](https://aixiv.online/abs/2610.01475) and the [exposition by Iosevich and Yavicoli](https://arxiv.org/abs/2611.02454). The point here is a quantitative tradeoff at a positive constant. The fixed cost for a full band cannot simply be summed over infinitely many bands.

## Choosing the scales

Pass to the closure of $`T`$ and fix $`L\ge 2`$ with $`1/L\le |t|\le L`$. Greedily thin the sequence so the log gaps are at least $`10+\log(100L^2)`$. This preserves the displayed upper bound. Indeed the last skipped log scale is within this fixed distance of the current retained scale, and the final jump obeys the original bound. Relabel the sequence. Then $`s_n=O(n\log\log n)`$, first using the eventual bound $`s_{n+1}-s_n\le\sqrt{s_n}`$ to obtain $`O(n^2)`$ and then summing the original bound.

Choose $`c\theta<p<1`$ with $`p<c\theta+\eta/3`$. Choose $`c'>c,\theta'>\theta`$ and then $`\tau>0`$ small enough that

```math
b=-\log(1-\tau),\qquad a=-\log(1-\tau p),\qquad a>b c'\theta'.
```

This works because $`a/b\to p`$. Fix $`C`$ large with $`e^{-C}<\eta/3`$. For a large integer $`M`$ take a complete ordered $`M`$-ary tree of depth $`d`$ with

```math
d=\lceil C\exp(b(M-1))\rceil,\qquad r_h=d^2 M^{2h}.
```

Assign consecutive blocks of indices to edges in depth-first preorder, after both the prescribed cutoff and $`d^2`$. An edge with $`h`$ levels below it receives $`r_h`$ indices. Before each block skip

```math
g=\lceil 10d\log M+100\log(2L)\rceil
```

unused indices. The final index is $`O(d^2M^{2d+1})`$ for large $`M`$, so $`\log\log s_n\le bM+o(M)`$ throughout the construction. Every log gap used is at most $`c'bM`$ for large $`M`$, by using an intermediate constant between $`c`$ and $`c'`$.

From the first index of an edge to the last index of its descendants the span is at most $`(1+o(1))r_h`$ uniformly. Indeed $`g/r_0=o(1)`$ and descendants $`j`$ generations down have aggregate block length $`r_h M^{-j}`$. The leading constant one in this estimate matters.

## Routing on the circle

Work modulo one with normalized length. Give each edge its own dyadic grid of mesh between $`a_{\rm last}/(200L)`$ and $`a_{\rm last}/(100L)`$ using its last assigned index. These grids refine all earlier grids. For every edge except the first exclude centers within $`2La_{\rm first}`$ of any boundary of the immediately preceding grid, using the first index on the current edge. The total excluded length is $`o(1)`$ since each cost is $`O(L^2 e^{-g})`$ and there are at most $`2M^d`$ edges. Thus for each remaining center $`x`$ the probes $`x+t a_i`$ on an edge preserve every earlier grid cell of $`x`$. On their own grid they are in mutually distinct cells, all different from the center cell, by the minimum gap, the mesh choice and the fact that all displacements are eventually below $`1/4`$.

Give every cell on every nonlast sibling edge an independent Bernoulli bit of mean $`\tau`$. At a vertex a point takes the first edge whose bit is one at that point, using the last edge by default if all bits vanish. At each leaf assign independent marks of mean $`p`$ on the incoming grid, independently of routing. Delete all points marked at their destination. Expected deletion length is $`p`$.

Also discard centers whose path never uses a default. Their expected length is at most

```math
(1-(1-\tau)^{M-1})^d\le e^{-C}.
```

For a fixed remaining geometric center expose its routing only through the first default, if any. At this vertex consider the $`(M-1)r_h`$ probes on all nonlast outgoing edges, each tested on its own edge. For fixed $`t`$ they reach this vertex and pass all prior sibling tests with zeros by preservation of earlier cells. Each succeeds if its own bit is one and its final mark is one. The bits are fresh since the center read only a distinct cell there. For probes on the same edge, distinct cells persist under every refinement. Probes successful on different edges use disjoint subtrees. Consequently the tests are independent conditional on the exposed center history, each with success probability $`\tau p`$. A success puts a probe in the deletion. The probability of no success is

```math
\exp(-a(M-1)r_h).
```

## Uniformity in slope

For each tested edge let $`\Delta`$ be the finest mesh on that edge or its descendants. By the span estimate there is a common bound

```math
2a_{\rm first}/\Delta\le D_h=\exp((1+o(1))c'bM r_h)
```

uniform over siblings and heights. Cover $`T`$ by at most $`D_h^{\theta'}`$ intervals of length $`D_h^{-1}`$ for large $`M`$, by upper box dimension. Within each interval every probe crosses at most one boundary of its corresponding finest grid, which records all cells needed for its test. Thus the joint records have only $`O(Mr_h)`$ values, counting endpoints too. Take one actual slope per record meeting $`T`$. The records are geometric and independent of the unrevealed random variables.

The conditional probability that any slope fails is at most

```math
O(Mr_h)D_h^{\theta'}\exp(-a(M-1)r_h)=o(1)
```

uniformly in the first default, by the strict inequality for $`a`$. Conditioning avoids a union bound over vertices. Discard these bad centers as well. All sets used are measurable. For example for each fixed realization a failure is a finite union of grid records described by half-open linear inequalities in bounded $`(x,t)`$ coordinates with $`t`$ in a compact set. These are countable unions of compact sets, as are their projections.

Integrating in the center, some realization has total discarded length at most $`p+e^{-C}+o(1)`$. Take a compact subset of the remaining points in $`(0,1)`$ by inner regularity. If a copy of the whole sequence lay there, its limit $`x`$ would also belong to it and the finite tests would force a deleted point. To obtain a finite obstruction even without requiring the center to belong to the set, use compactness of the slope set and boundedness of translations once a single probe lies in $`[0,1]`$. If every finite prefix after the cutoff had a copy, a convergent subsequence would give a copy of the whole tail, which the same limit argument excludes.
