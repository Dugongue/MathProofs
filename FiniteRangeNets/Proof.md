# Finitely dependent nets in every dimension

A net of scale $m>0$ will mean a set whose distinct points have distance strictly greater than $m$ and whose closed $m$-balls cover the space. A point process is $R$-dependent if its restrictions to any two Borel sets at distance greater than $R$ are independent.

**Theorem.** For every $d\ge 1$, every norm on $\mathbb R^d$ and every $m>0$, there is a simple point process invariant under all isometries of the normed space which is almost surely a net of scale $m$. It is $C_d m$-dependent for a finite constant depending only on dimension.

**Corollary.** For every $0<a<b<\infty$ there is a stationary, reflection-invariant, finitely dependent simple point process on the line all of whose consecutive gaps lie strictly between $a$ and $b$.

These give affirmative answers to [Holroyd, Question 4, suggested by Ken Alexander](https://arxiv.org/pdf/2305.13980#page=13) and [Chandgotia and Thorat, Question 9.4, attributed to Yinon Spinka](https://arxiv.org/pdf/2605.02226v2#page=63). In particular the independence holds for separated sets even when they interlace.

The construction starts from isolated Poisson points at a very small scale. Each doubling costs a dependence distance proportional to the current scale. Thus after arbitrarily many doublings the cost is bounded in terms of the final scale alone. A limit eliminates all large holes, and one last local filling gives the exact net inequalities.

## 1. Coloring random proximity graphs

We give the coloring argument to make explicit how the law on a window depends on the input geometry. For bounded-degree graph colorings see [Timár, Finitely dependent random colorings of bounded degree graphs](https://arxiv.org/abs/2402.17068). The input used below is the stationary 1-dependent proper 4-coloring of the integer line of [Holroyd and Liggett](https://arxiv.org/abs/1403.2448).

Let $P$ be an $R$-dependent point process with mutual distances at least $s>0$. Connect points at distance at most $L$, where $L\ge s$. Degrees are at most $\Delta=\lceil(1+2L/s)^d\rceil$ by packing disjoint open balls of radius $s/2$. There is an isometry-equivariant random marking by a proper coloring with $Q=4^{\Delta^2}$ colors for which the marked point process is $(R+2L)$-dependent. Equivariance here and below means equivariance of the probability kernel.

Condition on $P$ and give its points independent uniform labels in $(0,1)$. Orient edges from smaller to larger label. Classify an edge by two numbers, the rank of its head among the neighbors of its tail and the rank of its tail among the neighbors of its head, in increasing label order. In one class each vertex has at most one entering and one leaving edge. There are no cycles because labels increase. Each class is therefore a disjoint union of directed paths, with isolated vertices included.

Independently for each class and each of its paths, use the law of the integer coloring restricted to an interval of the corresponding length in the path direction. This also makes sense on rays and two-sided paths by stationarity. The tuple of colors is proper. Crucially, conditional on geometry and labels, the color law on a finite vertex set in a single class is a product over the runs of the **induced** paths there. Indeed distinct runs on the same path have index distance at least two, so 1-dependence separates any run from the union of the others. The law of a run uses only its length and orientation. These finite laws also give measurability of the marking kernel, by enumerating the locally finite points measurably and using consistency.

Consequently the conditional coloring law in a bounded window needs only the positions and labels in its $L$-neighborhood, to determine the edge ranks for internal edges. For windows farther apart than $L$ the two conditional laws factor because there is no edge across them. If their distance exceeds $R+2L$, the labeled input neighborhoods are independent, proving the asserted dependence. Passing from bounded sets to general Borel sets follows by exhaustion. No measurable global choice of path origins is required.

## 2. Doubling the separation

Use the coloring with $L=2s$. In color order keep all points of the current color having no already kept neighbor. Each step is simultaneous, giving a maximal independent set. Kept points have mutual distances greater than $2s$, and every former point is within $2s$ of a kept point. The rule reads marked points out to radius at most $QL$. Therefore the new process is at most

$$
R+2L+2QL=R+4(1+Q)s
$$

dependent. Here $Q$ depends only on dimension. The new law inherits every isometry invariance of the old law.

For $n\ge1$ put $s_0=2^{-n}m$. Start with homogeneous Poisson points of intensity $1/\operatorname{vol}(B(0,s_0))$ and retain those with no other point within $s_0$. This is $2s_0$-dependent, invariant under all isometries, and has separation greater than $s_0$. Indeed norm isometries preserve volume, for instance by the affine isometry theorem and preservation of the unit ball by the linear part.

For every fixed nonempty open ball the probability that it contains a retained point tends to one. It contains a number tending to infinity of disjoint balls of radius $2s_0$. In each, the event of exactly one Poisson point in the concentric ball of radius $s_0/2$ and none elsewhere in the larger ball suffices. The events are independent with common probability $2^{-d}\exp(-2^d)$.

Apply the doubling step $n$ times at scales $s_j=2^j s_0$, $0\le j<n$, and denote the result by $P_n$. It has separation greater than $m$ and dependence range at most

$$
2s_0+4(1+Q)\sum_{j=0}^{n-1}s_j\le (6+4Q)m.
$$

Each initial retained point has a final point within $\sum_{j=0}^{n-1}2s_j<2m$. For every fixed $x$ and $\eta>0$, the probability that $P_n$ meets the closed ball $B(x,2m+\eta)$ thus tends to one.

## 3. A limit with bounded holes

Take a subsequential weak limit $P$ of the laws in the vague topology on locally finite counting measures. Here the space of configurations of mutual distances at least $m$, including the empty one, is compact. Indeed packing bounds the number in each bounded ball uniformly. Extract converging finite configurations on successively larger closed balls by a diagonal argument. On the interiors the limits are consistent, as seen by continuous tests supported in those interiors. The separation persists and the resulting configuration gives vague convergence. The topology is metrizable by a countable family of compactly supported tests, so the laws have a convergent subsequence by weak compactness on a compact metric space.

Isometry invariance passes to the limit. The event of hitting a fixed closed ball is closed, since a sequence of witnessing points has a convergent subsequence there. The limiting probability is therefore one for each of the balls $B(x,2m+\eta)$ above. Use a countable dense set of $x$ and positive rational $\eta$, then continuity of distance to a closed set, to conclude that the closed $2m$-balls about $P$ cover the space almost surely.

The uniform dependence bound also passes to the limit. For two Borel sets farther apart than $(6+4Q)m$, enlarge them to open neighborhoods still farther apart than this bound. For nonnegative continuous functions $f,g$ compactly supported in the respective neighborhoods, the factorization of the expectation of

$$
\exp\left(-\int f\,dP_n-\int g\,dP_n\right)
$$

passes to the limit by bounded continuity. Such Laplace transforms determine the joint laws of all finite collections of test integrals by taking nonnegative linear combinations. These integrals generate the restriction sigma fields on the open neighborhoods, giving the required independence.

## 4. Exact covering and strict separation

Use $P$ as a set of centers only. Color as in Section 1 with $s=m$ and $L=5m$. Start an empty output. In color order process the closed $2m$-balls around all centers of the current color simultaneously. Two such balls in one round have distance strictly greater than $m$ since their centers are farther apart than $5m$.

In each ball use an independent sequence of uniform volume samples in that ball. In sequence order accept a sample when it is farther than $m$ from every point of the previous rounds and every previously accepted sample of the same ball. Uniform sampling on these balls is isometry-equivariant, and the random sequences can be assigned independently conditional on the centers and colors. Packing bounds the number of acceptances in each ball, so there is a final finite accepted set there. Almost surely every sample sequence is dense in its ball. If a point of that ball were still farther than $m$ from the output, a relatively open neighborhood of it would have the same property, and a sample in that neighborhood would have been accepted. Thus all processed balls are covered by the closed $m$-balls of the output. They cover the whole space by Section 3. Every pair of output points has distance strictly greater than $m$.

This last operation has bounded spatial range despite using whole random sequences. The choices in a ball can be affected only by previous balls whose centers are within $5m$ of its center. There are $Q'=4^{\lceil 11^d\rceil^2}$ rounds. Hence the output in a window uses centers with their colors and sequences within radius $(2+5Q')m$. Attaching the independent sequences preserves the marked dependence bound. The initial bound of Section 3, the $10m$ increase for coloring, and twice this reading radius give a constant $C_d m$ as claimed.

## 5. Arbitrarily narrow gap intervals

On the line choose $m$ so large that $m(1/a-1/b)>1$. In the net just constructed each consecutive gap $u$ satisfies $m<u\le 2m$. The open interval $(u/b,u/a)$ contains an integer. Choose its least integer $k$ and divide the gap into $k$ equal parts. Each new length is strictly between $a$ and $b$. The rule respects reflections and translations and uses only the points within distance $2m$ of the observation window. It therefore preserves finite dependence. This proves the corollary.
