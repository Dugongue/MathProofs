# Finitely dependent nets with nearly quadratic dependence on dimension

A strict $m$-net in a metric space $X$ is a set whose distinct points have distance greater than $m$ and whose closed $m$-balls cover $X$. A random locally finite set has range $R$ if its restrictions to any two Borel sets at distance greater than $R$ are independent. The sets may interlace.

**Theorem 1.** Suppose $X$ is complete and each closed ball can be covered by $D$ balls of half its radius. Put $d=1+\log_2 D$. For every $m>0$ there is a random strict $m$-net invariant under every surjective isometry of $X$, of range at most

$$
C m d^2\log^b(2+d)
$$

for absolute constants $C,b$. In particular, for any norm on $\mathbb R^k$ one can take range $O(m(1+k)^2\log^b(2+k))$, uniformly in the norm.

The second conclusion follows by the volume bound $D\le 5^k$, packing disjoint open balls of radius one quarter of the given radius around a maximal set separated by more than half that radius.

David Ganz, [Finitely dependent nets in every dimension](https://hexagonmath.org/pdf/2612.08166v1#page=2), Theorem 1.1, obtained range $O(D^3m)$. We retain the multiscale construction of Sections 2 and 3 while replacing the sweep through individual colors by a partition into small connected pieces. A quantitative version also applies when the effective dimension increases at small scales.

**Theorem 2.** Let $X$ be proper, $m>0$, and $s_j=2^{-j}m$ for integers $j\ge0$. Suppose that for each $j$ there is $d_j\ge1$ such that every set of mutual distances at least $s_j$ in a closed ball of radius $t s_j$ has size at most

$$
(32t)^{d_j} \qquad(t\ge1).
$$

Then an isometry-invariant random strict $m$-net exists with range at most

$$
C m\left[d_0^2\log^b(2+d_0)
 +\sum_{j\ge1}2^{-j}d_j^{5/3}\log^b(2+d_j)\right]
$$

whenever the series converges. The constants are absolute.

For Theorem 1, completeness and iterated ball covers give properness. Taking $\lceil\log_2(4t)\rceil$ subdivisions bounds the packing number by $D^{\lceil\log_2(4t)\rceil}$, so one may take $d_j=d$ throughout.

## Local structure on random sets

We use two finite graph theorems of Mohsen Ghaffari and Christoph Grunau, [Near-Optimal Deterministic Network Decomposition and Ruling Set, and Improved MIS](https://arxiv.org/abs/2410.19516), Theorems 1.1 and 1.3. We state the consequences we need in terms of labeled balls. On every $N$-vertex simple graph with distinct identifiers from $1,\ldots,N$ there are deterministic rules, fixed for that $N$, giving either of the following.

* A maximal independent set, with membership determined by the rooted labeled ball of radius $H_{5/3}(N)$.
* A partition into at most $h(N)$ colors such that each monochromatic connected component has diameter at most $h(N)$ within that component. The color is determined by the rooted labeled ball of radius $H_2(N)$.

Here, for some absolute $a,c$ and $N\ge3$, we may take

$$
h(N)=\lceil c\log N\rceil,\qquad
H_\alpha(N)=\left\lceil c(\log N)^\alpha
 (\log(2+\log N))^a\right\rceil .
$$

Indeed, in a deterministic LOCAL rule each round enlarges the input neighborhood by at most one edge. An extra two layers, absorbed in $c$, supply boundary degrees and any port numbers, which we choose by increasing neighbor identifier. Thus these are isomorphism-invariant rules on rooted labeled balls.

Let $P$ be a random $R$-dependent set with separation at least $s$ and with the packing bound of Theorem 2 at scale $s$ and parameter $d$. Let $G$ join its points at distance at most $L$, where $s\le L\le7s$. Write

$$
T_\alpha(d)=\left\lceil A d^\alpha\log^b(2+d)\right\rceil .
$$

We prove that the first marking of $G$ above is available with added range $O(LT_{5/3}(d))$. The second is available with added range $O(LT_2(d))$ and with $h(N)^2\le T_2(d)$ for the $N$ used below. The bounds hold for the joint law of the points and their marks. The kernels commute with isometries.

### Distinct labels in every large ball

Fix either $\alpha$, put $T=T_\alpha(d)$, and join points at metric distance at most $U=10TL$ in an auxiliary graph. Its degrees are at most

$$
M=\lceil(2240T)^d\rceil .
$$

We first recall the path marking from Section 2 of Ganz. Give the points independent continuous uniform priorities. Direct each auxiliary edge in increasing order and classify it by the ranks of its head and tail in the priority lists of the neighbors of its tail and head respectively. In each of the $M^2$ classes there is at most one incoming and one outgoing edge at each point. Increasing priorities exclude cycles.

On each directed path, independently for all paths and classes, put a restriction of the stationary 1-dependent proper four-coloring of the integers of Alexander Holroyd and Thomas Liggett, [Finitely dependent coloring](https://arxiv.org/abs/1403.2448). Include isolated vertices. Stationarity removes any choice of origin. The resulting color tuple is proper on the auxiliary graph. Conditional on points and priorities, the color law on a finite subset is a product over the runs of its induced paths in each class. Distinct runs are separated by at least two steps, so 1-dependence gives precisely this product. Consequently the conditional law on a bounded window needs only the input within distance $U$ of it, and conditional laws factor for windows farther than $U$ apart. The marked process has range at most $R+2U$. All these conditional laws are measurable, as one can enumerate points in successive bounded shells in a fixed Borel order and use the consistent finite distributions. Proper metric spaces are separable by compact exhaustion. Bounded-window independence extends by exhaustion to arbitrary Borel sets.

To reduce the label count, take a power of two $q$ with $2M^3<q\le4M^3$. Assign the $4^{M^2}$ tuples distinct polynomials of degree at most $2M^2$ over the field of order $q$, using binary coefficients. Each vertex takes the first argument in a fixed field order where its polynomial differs from all its neighbors' polynomials, and uses the argument and value as its new label. At most $2M^3$ arguments are excluded by the polynomial root bound. These labels are proper, since neighbors choosing the same argument have different values. The new range is at most $R+4U$, by reading one auxiliary neighborhood. We have at most $N=q^2$ labels.

### Transfer from finite graphs

Choose $b>a+3$, then $A$ sufficiently large that

$$
H_\alpha(N)\le T,\qquad h(N)\le T,\qquad
h(N)^2\le T\quad\text{if }\alpha=2.
$$

Indeed $\log N=O(d\log(2T))$, and $\log(2T)=O_b((1+\log A)\log(2+d))$. Substitution bounds the ratios of the required quantities to $T$ by a fixed polynomial in $1+\log A$ divided by $A$, uniformly in $d\ge1$.

Every graph ball of radius $4T$ in $G$ has distinct labels, since its metric diameter is at most $8TL$. It therefore has at most $N$ vertices. Use the finite rule at every root with parameter $N$. To verify it, take the induced ball of graph radius $4T$ at a vertex $v$ and pad it to $N$ vertices by isolated points with unused identifiers. Its outputs coincide with the original outputs throughout the ball of radius $2T$ at $v$, by locality. This proves independence and maximality for the first rule by inspecting the closed neighborhood of $v$.

For the second rule, if two vertices of a monochromatic component had internal distance greater than $h(N)$, there would be an internal shortest path of length exactly $h(N)+1$ between some two of its vertices. Use its first vertex as $v$. The path survives in the padded graph. An internal shortcut of length at most $h(N)$ in that graph lies entirely within the region of agreement and would also shorten the original path. This contradiction proves the diameter bound, including on infinite graphs. Reading the labels adds at most $2TL$ to the range. This completes the transfer.

## Proof of Theorem 2

Assume $X$ nonempty. We use an isometry-invariant Radon measure $\lambda$ with full support. For completeness, the isometry group with the topology of uniform convergence on compacta is locally compact. The set of elements moving a fixed basepoint by at most $r$ is compact by simultaneous diagonal extraction on a countable dense set for the maps and their inverses. Properness bounds their images in compact sets and isometry extends convergence uniformly to each compact set, giving inverse limits. Push left Haar measure forward under evaluation at each member $x_i$ of a dense sequence. Each resulting measure $\lambda_i$ is finite on compact sets by the displacement bound. With $B_i$ the closed ball of radius $i$ at the basepoint, take

$$
\lambda=\sum_{i\ge1}2^{-i}\lambda_i/(1+\lambda_i(B_i)).
$$

This is locally finite, and every nonempty open set contains some $x_i$ and so has positive measure.

### Coarse centers

For each $n\ge1$, start with an empty set and take $n$ independent Poisson processes of intensity $\lambda$ in succession. At each stage add every arrival with no other arrival of that stage at distance at most $s_n$, counting multiplicities, and no previously kept point within that distance. The result has separation greater than $s_n$ and range at most $2ns_n$ by tracing the neighborhoods backwards. For every fixed open ball of radius $r>0$ the probability of a hit tends to one. Indeed in one stage there is a fixed positive probability of exactly one arrival in the concentric ball of radius $r/3$ and none elsewhere in the original ball. For $s_n<r/3$, either it is kept or a previous point in the original ball blocks it.

For $j=n,n-1,\ldots,1$, retain a maximal independent set by the first marking at scale $s_j$ with $L=2s_j$. Each previous point lies within $2s_j$ of a survivor, and the new separation exceeds $s_{j-1}$. The total displacement is less than $2m$. The ranges are uniformly bounded by

$$
2ns_n+C\sum_{j=1}^n s_j T_{5/3}(d_j).
$$

Pass to a subsequential weak limit of the point process laws in the vague topology. The class of configurations of separation at least $m$ is compact by the uniform packing bound on compact sets and diagonal extraction, and its limits remain simple with that separation. The limit $P$ is isometry-invariant. The common range bound passes to the limit by factoring joint Laplace functionals of nonnegative continuous compactly supported tests on two open sets separated by more than that bound. Such tests generate the restriction sigma fields, and Borel sets at strictly greater distance admit such open neighborhoods.

For each fixed $x$ and $\eta>0$, the closed ball of radius $2m+\eta$ about $x$ has a hit with probability tending to one, by the initial hit estimate and displacement bound. Hitting this compact ball is a closed event, so it has probability one in the limit. Use a countable dense set of $x$ and rational $\eta>0$. Continuity of distance to a closed set gives covering by the closed $2m$-balls of $P$.

### Strict filling

Use the second marking on $P$ with $s=m$ and $L=7m$. Independently given the marked set, attach to each point a fresh continuous priority and an infinite independent sample from normalized $\lambda$ on its open $3m$-ball. These independent marks preserve the range. In increasing color order, handle all monochromatic components of that color in parallel. Each is finite by local finiteness and the diameter bound. Within a component, take the centers in order of priority. In each ball accept successive samples precisely when farther than $m$ from every point already accepted, starting the entire filling from the empty set. Each ball admits only finitely many acceptances by compactness of its closure, so its final accepted set is a measurable limit. Balls of different components of the same color are more than $m$ apart pairwise because the center distances exceed $7m$.

The output has strict separation. Almost surely every sample sequence is dense in its ball by second countability and full support. If some point were farther than $m$ from the output, it would have an open neighborhood still farther than $m$ in one of the processing balls, since those balls cover $X$. A sample there would have been accepted, a contradiction.

To read the output on a window start from centers within $3m$ of it. Each color requires exploring a whole component and its immediate neighbors, at most $h(N)+1$ graph steps. Earlier decisions that can block a sample come only from adjacent centers or its own component. Following dependencies through at most $h(N)$ colors thus costs metric radius at most

$$
3m+7m h(N)(h(N)+1)=O(mT_2(d_0)).
$$

Adding twice this radius and the marking cost to the coarse range proves the claimed bound. Each operation preserves isometry invariance. $\square$

## A weaker summability criterion

**Theorem 3.** Under the packing assumptions of Theorem 2, an isometry-invariant random strict $m$-net of finite dependence range exists whenever

$$
\sum_{j\ge1}2^{-j}d_j<\infty .
$$

**Proof.** We can afford a larger displacement at sufficiently fine scales. At a step $j$ use the graph joining points at distance at most $L=2s_j$. In the construction of distinct labels take the auxiliary graph to be this graph itself, so $U=L$ and $M=\lceil64^{d_j}\rceil$ bounds the degrees. The same path marking and polynomial reduction give a proper labeling with at most $q^2$ labels, at a cost of at most $4L$ in range. Encode the labels by binary strings of common length $\ell=\lceil\log_2(q^2)\rceil=O(d_j)$.

Scan the bits in a fixed order. At each bit delete simultaneously all remaining vertices having bit one and a remaining neighbor having bit zero. The final set is independent, since two adjacent survivors would have differed at some bit. Every deleted vertex has a neighbor surviving that round. Following such neighbors gives displacement at most $\ell L$ to a final survivor. Membership is determined within $\ell$ graph steps of the labeled input, so the added range, including labeling, is at most $(4+2\ell)L$. Thus both displacement and range increment are bounded by $C_1s_jd_j$ for an absolute $C_1$. The surviving points still have separation greater than $s_{j-1}$.

Choose $J$ so that $C_1\sum_{j>J} s_jd_j<m/2$. Starting with the same initial processes for $n>J$, use this thinning for $n\ge j>J$ and the original maximal independent sets for $J\ge j\ge1$. The total displacement is less than $5m/2$, and the range is uniformly bounded in $n$. The limit argument gives covering by closed balls of radius $5m/2$. The open $3m$-balls therefore still cover, so strict filling works unchanged. The resulting range is at most

$$
C m\left[d_0^2\log^b(2+d_0)
+\sum_{j=1}^J2^{-j}d_j^{5/3}\log^b(2+d_j)
+\sum_{j>J}2^{-j}d_j\right].
$$

This proves the assertion. $\square$

## An unbounded non-doubling example

Let $X=\mathbb R\times\prod_{i\ge1}\mathbb S^1_i$ with the supremum metric, where circle $i$ has geodesic diameter $i^{-p}$ and $p>1$. The product of circles is compact because its tail diameters tend to zero. Thus $X$ is proper and homogeneous. It fails doubling since a ball of sufficiently small radius $r$ contains, in any prescribed number $k$ of initial coordinates, the $2^k$ simultaneous choices of displacement $\pm r$. For $2r$ below all their diameters these points are pairwise $2r$ apart.

At scale $s$ only the first $\lfloor s^{-1/p}\rfloor$ circles can contribute to separation at least $s$. On each such circle the projection of a ball of radius $ts$ lies in an arc of length at most $2ts$ or the whole circle of at most that length. On the real line the projected interval has length $2ts$. Each can be covered by at most $6t$ sets of diameter at most $s/2$. The product cells, including unrestricted tails, have diameter strictly less than $s$. Hence one may take $d_j=1+\lfloor s_j^{-1/p}\rfloor$. The series in Theorem 3 converges because $1/p<1$, giving finite dependence for every such $p$. For $p>5/3$ the series in Theorem 2 also converges because $5/(3p)<1$. In that case the range is

$$
O_p\!\left(m(1+m^{-1/p})^2\log^b(3+m^{-1/p})\right),
$$

and invariance holds for the full isometry group.
