# Local realization of every finite pattern in a null set of actual exceptional scales

For a strictly decreasing positive sequence $a_i\to0$ and compact $K\subseteq[0,1]$, call $t\ne0$ an exceptional scale if $x+t a_i\in K$ for all $i$ for some real $x$. We also consider exceptional scales for each tail separately. Use log absolute scales $\log |t|$.

The complementary binary tracks and the initial implantation into a set of actual exceptional scales are due to theopavlove, [Left to Solve notes 2494994 and 2495003](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R2.H2&since=0). The same author's [notes 2496164 and 2496185](https://lefttosolve.com/api/desk/board?problem=Erdos120.erdos_120.R1.H2&since=0) allow a countable covering by pieces, each missing some bounded-size arbitrarily small patterns. We use nested compact approximation to obtain local realization even after allowing such countable decompositions. A feature of the proof is that all new exceptional scales, including those arising from limit points added in later stages, still have Hausdorff dimension zero.

**Theorem.** For every such sequence and every $\rho>0$ there exist compact sets $F\subset[0,\rho]$ and $T\subset\mathbb R$ with the following properties.

1. $F$ has Hausdorff dimension zero. For each tail its set of exceptional scales in $F$ has Hausdorff dimension zero.
2. For every $t\in T$ one has $e^t a_i\in F$ for all $i$.
3. Every nonempty relatively open subset of $T$ contains a translate of every sufficiently small $m$-point pattern, for each finite $m$. The threshold can depend on the subset and on $m$.

In particular $T$ is nonempty and has Hausdorff dimension zero, yet no countable collection of compact pieces each missing arbitrarily small translates of some bounded-size patterns can cover it. More precisely, the missing-pattern condition for a piece $B$ is that for some $m$ and every $\delta>0$ there is a set of at most $m$ numbers of diameter less than $\delta$ having no translate in $B$. If countably many such closed sets covered $T$, Baire's theorem on $T$ would put a relatively open nonempty part in one piece. This contradicts property 3.

## A finite family of tracks

For $m\ge2$ partition the positive integers into consecutive blocks with endpoints $N_j$ satisfying $N_{j-1}/N_j\to0$, cyclically assigning blocks to $m$ colours. Let $C_i\subseteq[0,1]$ consist of binary expansions whose digits of colour $i$ are all zero, allowing either representation at dyadic rationals. More precisely take the image of the compact set of permitted digit strings. At the end of each block of colour $i$, the set $C_i$ is covered by at most $2^{N_{j-1}}$ intervals of length $2^{-N_j}$. Thus each $C_i$ and $C_i\times C_i$ has dimension zero.

For any $m$ shifts in $[0,1]$ one can choose a common $x\in[0,1]$ such that each shifted $x$ belongs to the corresponding $C_i$ modulo one. At finite precision truncate each shift to $L$ binary digits and determine the digits of $x$ from least significant to most significant. At a digit of colour $i$, impose zero in just the $i$th sum. The carry is already known and one of the two choices works. Truncated sums modulo one have the prescribed expansions with trailing zeros. Compactness gives the assertion on passage to a limit. Hence
$$
 B_m=\bigcup_{i=1}^m(C_i\cup(1+C_i))
$$
contains a translate of every pattern of size at most $m$ and diameter less than one. For a residue represented only by $1$ one may need the lift $0$ at a zero sum, so include also $0,1,2$. These are singleton tracks. The same argument applies after an affine rescaling with positive slope.

## Exceptional scales under compact approximation

Choose a compact interval $I$ of positive length with $\max_{s\in I} e^s a_1<\rho$, indexing from $1$. For any nonempty compact $D\subseteq I$, let
$$
 F(D)=\{0\}\cup\bigcup_{i\ge1} a_i\exp(D).
$$
It is compact by uniform convergence of the layers to zero and depends continuously on $D$ in the Hausdorff metric. For integers $n,r\ge1$ let $S_{n,r}(D)$ be the exceptional scales for the tail starting at $n$ in $F(D)$ restricted to $1/r\le |t|\le r$. This is compact and upper semicontinuous in the following sense. Whenever it lies in an open set $V$, all sufficiently close compact $D'$ satisfy $S_{n,r}(D')\subseteq V$. Otherwise take convergent subsequences of violating scales and witnessing translations, which are bounded by the band and the first tail condition. All individual containment conditions pass to the limit and the limiting scale remains outside $V$, a contradiction.

If $D$ is a finite union of translated and rescaled tracks and singletons, all $S_{n,r}(D)$ have dimension zero. Indeed a witness $x+t a_i$ converges to $x$. For $x=0$ one term bounds the possibilities for $t$ by a rescaling of $F(D)$, a countable union of zero-dimensional compact sets. For $x\ne0$ sufficiently late terms belong to a finite union of tracks mapped by $s\mapsto a_j e^s$. Two distinct terms must occur in one such image. Their difference divided by $a_k-a_l$ for the corresponding two indices expresses $t$ in a Lipschitz image of a square of a single track. These possibilities form a countable union of sets of dimension zero.

## The limit construction

Start with one point in $I$. At stage $j$ take a finite $1/j$-net in the current compact set. In a $1/j$-neighbourhood of each net point place a translated copy of a sufficiently small positive multiple of $B_{\max(j,2)}$ inside $I$. Retain the old set as well. Denote this finite union of tracks and singletons by $D_j$. The Hausdorff displacement from the preceding set can be taken arbitrarily small.

For every $n,r\le j$ cover $S_{n,r}(D_j)$ by finitely many open intervals of diameter below $1/j$ with sum of the diameters to power $1/j$ below $2^{-j}$. This is possible by dimension zero and compactness. By upper semicontinuity these covers remain valid if $D_j$ is changed by Hausdorff distance less than some $\eta_j>0$. In each subsequent stage $k>j$ require the displacement to be less than $2^{j-k-1}\eta_j$, enforcing all earlier bounds together. Thus the closure $T$ of the increasing union has distance less than $\eta_j$ from every $D_j$. For fixed $n,r$ the covers prove $S_{n,r}(T)$ has dimension zero. Their countable union gives property 1 for scales, and property 2 holds with $F=F(T)$. In particular $T$ has dimension zero by local Lipschitz inversion of the exponential. So $F$ also has dimension zero. Finally every relatively open nonempty part of $T$ contains an entire newly placed copy for arbitrarily large $j$ by density of the union and the net construction. This proves property 3. $\square$

## Positive-measure sets and deletion of whole layers

Take $0<\rho<1/2$ and any positive-measure compact $K\subseteq[2\rho,1]$. In $K'=K\cup F$ every exceptional scale for a tail is an exceptional scale for a possibly later tail in $K$ or in $F$. Indeed the copy converges and the two compact sets are separated. Thus if the exceptional sets of $K$ for all tails are null for a Hausdorff gauge bounded by a positive power near zero, that property is preserved in $K'$. One can use a witness with arbitrarily large measure in the unit interval by taking $\rho$ small and trimming the left end. For availability of gauge estimates see [Kulkarni and Mora Cuéllar](https://arxiv.org/abs/2611.15734). In signed log coordinates use countable localization to bands where logarithms of absolute values are Lipschitz.

The additional exceptional configurations are all removable at once, at zero measure cost, by deleting the compact set $F$. This distinction between all witnesses and those persisting under null deletions is relevant even when a countable decomposition is allowed. The construction makes no assertion of universality for any sequence.


## A single compact set that also defeats bounded-size Borel decompositions

We now strengthen the construction. One can arrange all three properties above together with the following. For **every** sequence of finite positive integer bounds $m_j$ there are thresholds $\delta_j>0$ with $\sum_j\delta_j<\infty$ such that, whenever $F_j\subseteq[-\delta_j,\delta_j]$ are nonempty finite sets of size at most $m_j$, some translate of the whole sum set
$$
 \left\{\sum_{j\ge1} f_j:f_j\in F_j\right\}
$$
lies in $T$. In particular even countably many Borel or analytic pieces missing arbitrarily small patterns of bounded size cannot cover $T$. Indeed, schedule each piece repeatedly and use the indicated cardinality bounds, then choose the missing patterns at the permitted diameters. On the product of these finite sets, the preimage of some piece under the translated sum map is comeagre on some cylinder by the Baire property. All the sections at a later coordinate for that same piece meet since there are finitely many of them, yielding the contradiction. This does not address patterns whose required cardinalities grow with the desired diameter.

Here is the construction. An affine rescaling of log coordinates lets us use a variable $y\in[0,1]$ with $s=a+b y$ carrying $[0,1]$ onto $I$ with $b>0$. Use binary blocks of digits from $N+1$ through $N+L$ with successive endpoints growing so quickly that $N/(N+L)\to0$, starting after the first four digits. Require $L\ge4$. Call a block successful for $y$ if
$$
 \|2^N y\|_{\mathbb R/\mathbb Z}\le 4\cdot 2^{-L}.
$$
This is closed. A set requiring success on infinitely many fixed blocks has lower box dimension zero, by covers at their endpoints by $O(2^N)$ intervals of length $8\cdot2^{-N-L}$. Here the same infinite list of required blocks is used throughout the set.

In stage $k$ use a finite run of blocks cyclically coloured by $1,\ldots,k$. Require success on all blocks of **one** colour throughout the stage, allowing a different choice at each stage. To determine the run length, provisionally continue this stage forever, using the same colour for all its successive cycles. This gives a compact set $D_k$ of log coordinates, a finite union of tracks with both the track and its square of Hausdorff dimension zero. The argument for $S_{n,r}(D_k)$ therefore applies unchanged. Choose open covers and a permitted Hausdorff distance $\eta_k$ as before.

End this stage at a complete cycle, after at least one cycle and sufficiently late that the final set will lie within that distance of $D_k$. To verify this, at an endpoint $M$ the finitely many constraints so far are a union of closed dyadic grid cells of length $2^{-M}$. Indeed each constraint is a union of such cells, and endpoints of the success intervals inside $(0,1)$ have exact denominator $2^{N+L-2}$ in lowest terms, different for different blocks. Thus intersections do not introduce isolated points. Every feasible cell endpoint continues successfully forever because all later tests see integers there. Both the eventual set and the provisional set therefore contain the feasible cell endpoints and are within $b 2^{-M}$ in log coordinates. This proves the required approximation and hence properties 1 and 2 for the new set.

Fix now the bounds $m_j$ and choose strictly increasing stages $k_j$ so large that $k_j\ge\prod_{i\le j}m_i$. Let $M_j$ be the last digit before stage $k_j$. Take $\delta_j=b 2^{-M_j-j-5}$. At stage $k$ call index $j$ active if $k_j\le k$. Assign each possible active prefix sum $\sum f_j/b$ a distinct colour, possible since there are at most $k$ such sums. Before the first activation the only prefix is zero.

Choose the first four binary digits of a common $y$ to represent $1/2$. In a block assigned to a prefix sum $v$, choose the $L$ digits of $y$ to match the first $L$ digits of the fractional part of $-2^N v$. For unused colours choose zeros. For every completion of the digits one has $\|2^N(y+v)\|\le 2^{-L}$. All inactive indices together contribute at most $2^{-N-L}$ before multiplication by $2^N$, by the definition of $\delta_j$. Thus the block succeeds for the final shifted point for every continuation of the choices. The initial digits and the small total shift ensure that the points stay in $[0,1]$. This proves the asserted sum property with common translate $a+b y$.

The same construction works inside any feasible prefix cell at a stage boundary. Begin with the prefix of its left endpoint of length $N$ and use digits representing the integer $2$ in the next block of length $L$. Postpone the first activation until after that block and until the sum of absolute shifts is smaller than $b2^{-N-L}$. Success in the first new block is preserved since the zero prefix then has error at most $3\cdot2^{-L}$ before the inactive shifts. This puts the whole sum in the prescribed cell. Every nonempty relatively open part contains the intersection with such a cell, proving property 3. $\square$
