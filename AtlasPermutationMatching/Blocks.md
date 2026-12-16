# A deterministic algorithm near a tied extremum

Let $a$ be the least red count of any perfect matching, and $a+g$ the
next **distinct** attainable count. Discard inputs without perfect
matchings first. The following theorem allows arbitrarily many ties at
either count.

**Theorem.** For every fixed $K$ there is a deterministic polynomial-time
algorithm deciding exact bipartite matching and returning a witness when

$$
  0\le k-a\le K g .
$$

The same holds from the maximum by interchanging colors. Both gaps
can be found in polynomial time. If there is only one attainable count,
ordinary optimization suffices. This gives a uniform XP bound in the
smaller of the two normalized distances, allowing growing gaps.

We give a stronger test below using linear programming. The proof uses the
weighted diagram summation in [Algorithms](Algorithms.md). We explain
the extension from vertex-disjoint cycles to local matching tests because
permitting only one visit per contracted component can lose solutions.

## Extracting the gap

Take a minimum-red assignment $M$, index columns by matched rows and
write $c_{ij}$ for edge color in $\{0,1\}$. Use reduced costs

$$
 w_{ij}=c_{ij}-c_{ii}+p_i-p_j\ge 0 .
$$

The lengths $c_{ij}-c_{ii}$ on arcs $i\to j$ have no negative cycle by
optimality, so shortest distances from a new source with zero arcs to all
vertices give integer potentials $p$. Diagonals have cost zero. The reduced
cost of any perfect matching is its red count minus $a$ by cancellation.

Contract the strongly connected components of the zero arcs into
blocks of matched pairs. Retain as external arcs **all** edges except
zero edges internal to a block. In particular positive internal edges
become loops. Each arc remembers its actual row and column. The quotient
has no cycle of cost zero.

Its minimum cycle cost is exactly $g$. A perfect matching projects to
a balanced external edge set because internal edges consume equal numbers
of rows and columns. A nonempty projection decomposes into cycles of
positive cost. Conversely a simple quotient cycle lifts by linking its
incoming column index to its outgoing row index in each visited block by
a simple zero path, possibly empty. These links and external edges form
a permutation cycle. All remaining indices use the diagonal. Thus the
cheapest cycle, computable by shortest paths, realizes the first gap.
An acyclic quotient permits only the minimum.

In the single-permutation model take blue as the cost. The minimum
assignment is the red permutation, all blocks are singletons, and the
quotient is precisely the blue digraph after contracting the red edges.
Here $k-a$ in the theorem becomes the requested blue volume $N-r$.

## A stronger length certificate

Put $t=k-a>0$. Seek a nonnegative length $L_e$ on each external arc,
with every directed cycle of length at least one. Let $P$ be the
fractional perfect matching polytope with the extra equation
$\sum_e w_e x_e=t$. Reject immediately if $P$ is empty. Minimize

$$
 B=\max_{x\in P}\sum_{e\ \mathrm{external}} L_e x_e .
$$

The choice $L=w/g$ gives $B=t/g$. The optimum can be smaller. If
every quotient cycle uses an arc departing from one of $b$ specified
original rows, charge one on such departures and zero elsewhere.
This gives $B\le b$ independently of $t$.

This optimization is an ordinary polynomial-size rational LP. Introduce
unrestricted row and column variables $u_i,v_j$ and a scalar $\lambda$,
require $u_i+v_j+\lambda w_{ij}\ge L_{ij}$ on every original edge
(extending $L$ by zero), and minimize $\sum_i(u_i+v_i)+\lambda t$.
This is the assignment LP dual for the inner maximum. For each quotient
source $s$ use potentials $d^s_s=0$,
$d^s_y\le d^s_x+L_e$ on every arc $e:x\to y$, and
$d^s_x+L_e\ge1$ for each arc $e:x\to s$. These impose precisely the
cycle inequalities by telescoping. Conversely shortest distances work
on reachable vertices, and a sufficiently large common value works
elsewhere. One may cap each $L_e$ at one without increasing the objective
or violating a cycle inequality.

Use integer lengths $h_e=\lceil n L_e\rceil$ for side size $n$.
The new girth is at least $n$ and every desired projection has length
at most $H=\lfloor n(B+1)\rfloor$ since it has at most $n$ arcs.
We prove the theorem with **any fixed bound on $B$**. Rounding keeps
all counters polynomial even with large rational denominators.

## What to count

For a block $v$ with equal-size lists $I,O$ of incoming and outgoing
arc occurrences, define $F_v(I,O)$ to be zero for repeated incoming
columns or repeated outgoing rows. Otherwise delete those columns and
rows inside the block. Set $F_v$ to one exactly if the remaining
internal zero graph has a perfect matching, tested by ordinary bipartite
matching. In particular $F_v(\varnothing,\varnothing)=1$.

A balanced external set extends if and only if all its tests pass, since
the remaining choices are on disjoint vertex sets. Count each extendible
external set once. The multiplicity of its internal completions is
irrelevant to decision.


Sum over $q$ ordered, rooted, nonempty closed walks on the quotient,
with specified arc counts $\ell_1,\ldots,\ell_q$ of sum at most $n$,
total cost $t$ and total rounded length at most $H$. Here
$q\le\lfloor H/n\rfloor$. For a tuple, let $d_v$ be its number of visits
to block $v$, each visit carrying one incoming and one outgoing arc.
Its contribution is

$$
 \frac{1}{q!\prod_i\ell_i}
 \prod_{v:d_v>0}\frac{F_v(I_v,O_v)}{d_v!}.
$$

Indeed surviving tuples have distinct external arcs by the endpoint
tests. Each valid set admits $\prod_v d_v!$ local bijections of incoming
arcs to outgoing arcs. Each system of bijections gives a unique unordered
decomposition into cyclic arc lists. Ordering and rooting them gives
$q!\prod_i\ell_i$ choices. This proves the formula after summing over
all length lists and $q$.

## Removing equality tests between distant positions

Let $U$ consist of the visit positions in the ordered rooted lists.
At a common image $v$ of a nonempty set $A$ of positions use the local
weight $f_v(A)=F_v(I_A,O_A)/|A|!$. Define

$$
 b_v(A)=\sum_{\tau\in\Pi(A)}
 (-1)^{|\tau|-1}(|\tau|-1)!\prod_{D\in\tau} f_v(D),
$$

where $\Pi$ denotes set partitions. Then
$\sum_{\tau\in\Pi(A)}\prod_{D\in\tau} b_v(D)=f_v(A)$.
For instance, take the logarithm of
$1+\sum_{\varnothing\ne D\subseteq A} f_v(D)\prod_{i\in D} X_i$
in commuting variables with $X_i^2=0$. Its coefficient on each nonempty
subset is the displayed $b$, and exponentiating proves the identity.

Thus sum over partitions of $U$, identify each part to a pattern
vertex, and sum **unrestricted** homomorphisms to the quotient. Keep arc
occurrences distinct in the pattern, allowing their images to coincide.
At each pattern vertex $A$ mapped to $v$, insert $b_v(A)$ on its incident
host arcs. For fixed host walks only refinements of the true image
partition occur. Summing them gives exactly the product of $f$ by the
identity. This covers parallel arcs, loops and repeated host vertices.


## Complexity and finding a matching

Apply the canonical strand sum of [Algorithms](Algorithms.md), using
$n$ as the bound on the number of positions even if there are fewer
blocks. Subdivide each pattern arc of rounded length $h_e$ into
$(n+1)h_e+1$ arcs for the cut proof only. The number of arcs is at most
$(n+1)H+n$ and girth at least $(n+1)n$. Their ratio is at most $B+2$.
Consequently the number of strands is bounded in terms of $B$ alone.
A letter has at most one visit per strand. Its incident arc identities
can be recorded exactly as in the local-factor variant of that sum.
This makes the partition formula for $b_v$ a bounded number of ordinary
matching tests per transition for fixed $B$. Charge both $w$ and $h$ at
the tail and track them with two counters, requiring final cost $t$
and rounded length at most $H$.

The denominator of each term in $b_v(A)$ divides $|A|!$ by the
multinomial formula. Products over letters therefore have denominator
dividing $n!$. Including ordering and roots, $(n!)^3$ is a common
denominator, and the absolute numerator sizes have polynomial bit
length for fixed $B$ by the same counting bound as for the strand sum.
With $p=\lceil B\rceil+2$, the time is
$f(p)(n+2)^{O(1+p\log^2(p+2))}$ for a computable function $f$.

To recover a witness, keep the blocks, costs and lengths fixed. Try
forbidding external arcs one at a time, keeping a prohibition exactly
when the test still succeeds. This only restricts the summation. Each
remaining external arc is now indispensable, so take them all and
solve the independent internal matching problems. Reoptimizing after
each deletion could lose the parameter guarantee.


## How far the bound goes

Take four directed cycles of lengths $2,m,2m-1,2m$ with $m\ge4$,
all sharing one common vertex and otherwise disjoint. Give arcs cost
one and add cost-zero diagonals. The achievable counts are exactly
$0,2,m,2m-1,2m$. The target $m$ is far from both extrema in gap units,
but charging only departures from the common vertex gives $B\le1$.

Conversely let $N=2m$ for even $m\ge4$, with $\pi(i)=i+m$ modulo $N$.
The contracted blue arcs add $m$ or $m-1$. The first give $m$ disjoint
two-cycles. Taking $m/2$ of these realizes blue volume $m$ and forces
$B\ge m/2$ for **every** length certificate with the red base. Uniform
length $1/2$ attains this bound. These are braces. In the contracted
digraph the classes modulo $m$ are two-cycles and between successive
classes in decreasing order are two parallel routes on disjoint
endpoints. After deleting one vertex the surviving classes are each
strongly connected and still link cyclically. Hence a nonempty set
of at most $N-2$ vertices has at least two distinct out-neighbours
outside it (otherwise delete the sole exit, or one outside vertex
if there is none). Together with the red diagonal this is strict Hall.

There is a cost to applying the permutation reduction indiscriminately.
In the binary-tree construction of the single-permutation reduction,
take an input with all blue diagonals. Each diagonal alone gives a
cycle of length $2d$ through its own gadget. They are pairwise disjoint,
survive completion and realize the translated volume $2nd$ together.
Thus $B\ge n$ there even for source target zero. The source extremal
test should run before amplification of the graph.
