# Exact support by induced cycles and conditioning

A bipartite perfect matching can be used as the exterior of a network
of local choices. This note allows arbitrary exterior topology. It
gives a sharp description of when every induced subproblem has an
unbroken arithmetic progression of costs. It also gives an adaptive
exact algorithm when that description fails on a small part of the
graph. There is no bound here on the size of that exceptional part
for unrestricted exact matching.

## Local cost offers

A simple bipartite graph has $n$ rows and $n$ columns. Each edge $e$
has a finite nonempty set $S_e$ of integral costs. A perfect matching
chooses a cost independently on each of its edges. Ordinary red and
blue edges have sets $\{1\}$ and $\{0\}$. Repeated alternatives for
the same pair of vertices can be merged by taking unions.

For example, insert a private balanced bipartite graph between a row
and a column, with one internal column connected to the exterior row
and one internal row connected to the exterior column. By balance every
completion uses both connecting edges or neither. Suppose the unused
case has just one attainable cost $a_e$. In the used case subtract
$a_e$ from each attainable cost, including the two connections.
This gives $S_e$. Add $\sum_e a_e$ back at the end. An impossible
used case deletes the exterior edge. A forced used case can be fixed
first, accounting for its choices separately. Both transformations
preserve support by independence of the interiors, irrespective of
local multiplicities. We assume offers are supplied or account for the
cost of deriving them. A local realization is needed for a witness
inside each cell.

For an edge set $F$, write $S(F)$ for the Minkowski sum of its offers,
with $S(\varnothing)=\{0\}$. For a graph $H$, write
$\mathcal S(H)=\bigcup_M S(M)$ over its perfect matchings.

## A sharp hereditary test

Fix a positive integer $d$. A nonempty set is **aligned** if its
elements are congruent modulo $d$. Its gap is the greatest difference
between consecutive elements, zero for a singleton. For a simple
induced cycle $C$ let $A_C,B_C$ be the two alternating sets of edges,
and define

$$
 U_C=S(A_C)\cup S(B_C).
$$

**Theorem.** Fix a gap bound $D\ge d$. The following conditions are
equivalent.

1. For every vertex-induced subgraph $H$ admitting a perfect matching,
   $\mathcal S(H)$ is aligned and has gap at most $D$.
2. Every edge offer and every $U_C$ is aligned and has gap at most $D$.

In particular, taking $D=d$ characterizes precisely when every
nonempty induced spectrum is a full progression of step $d$, allowing
a singleton. For ordinary costs the test at $D=d$ says that on each
induced cycle the two alternating red counts differ by $0$ or $d$ in
absolute value. With $d=1$, the largest induced alternating imbalance
is the sharp worst-case gap over induced subproblems, interpreting the
maximum of an empty family as zero.

**Proof.** Induce on the endpoints of one edge or on the vertices of
an induced cycle to obtain necessity. For sufficiency, a finite set
has gap at most $D$ exactly when its elements are connected by steps
of size at most $D$ within the set. Such connectivity is preserved
under sums by changing one summand at a time. Sums of aligned sets
are aligned as well.

Any two perfect matchings are connected by flips on induced cycles.
First separate their symmetric difference into alternating cycles.
For a desired flip on a cycle with a chord, the chord joins opposite
sides, cutting the cycle into two odd paths. One starts and ends with
matched edges. Flip that path closed by the chord, then flip the other
path closed by the now matched chord. The chord is restored to its
unused state and the two shorter flips have the desired net effect.
Iterate. For a cycle of length $2s$ the two shorter half-lengths add
to $s+1$, so the sum of half-length minus one is preserved. The
entire path between two perfect matchings therefore needs at most $n$
induced flips and is found by elementary chord searches.

For consecutive matchings sharing edges $F$ and differing on $C$,
the union of their offers is $S(F)+U_C$. It is aligned and connected
by the required steps. Along a flip path these unions overlap on the
whole offer of the intermediate matching. This proves the two
properties for the full spectrum. Every induced cycle of an induced
subgraph is still induced in the original graph, completing the proof.
The same argument works for gap zero when all tested sets are
singletons. $\square$

This criterion depends on the coloring. For comparison, the
[work of El Maalouly, Haslebacher and Wulf on dense graphs](https://arxiv.org/abs/2401.03924)
uses structural conditions on the underlying graph. The criterion
here is necessary for the stated hereditary support property only.
A single graph can have interval support even when many of its
induced subgraphs have holes.

## Producing a proof or a local obstruction

The number of induced cycles need not be small. We give a procedure
that either returns the exact spectrum as a progression or exhibits
one violated test at $D=d$. A successful return certifies this
particular graph. It need not decide the hereditary property.

First report any individual edge failing the test. Otherwise write
$S_e=[l_e,u_e]\cap(l_e+d\mathbb Z)$. Find a minimum matching using
$l$ and a maximum matching using $u$ by ordinary weighted assignment.
If infeasible, return the empty spectrum.

### Checking the residue of every matching

Fix a perfect matching $M$, number columns by their matched rows,
and form an arc $i\to j$ for each edge $ij$ with length

$$
 w_{ij}=l_{ij}-l_{ii}\pmod d.
$$

Every matching decomposes into disjoint directed cycles relative to
$M$. Conversely each simple directed cycle can be used alone. All
perfect matchings have a common cost residue exactly when every
directed cycle has length zero in $\mathbb Z/d\mathbb Z$.

Within each strongly connected component choose a root, a path from
it to each vertex, and a return path from each vertex. Let $p_i$ be
the length of the chosen outward path. Check $p_i+w_{ij}=p_j$ on every
internal arc. Success proves the claim by telescoping. On failure the
walk from the root to $i$, through $ij$ and back from $j$ differs in
residue from the walk to $j$ and back using the same return path.
One is a nonzero closed walk. Split it at repeats to find a nonzero
simple cycle. Flip its matching against $M$ by the shorter induced
flips above. At least one changes the residue and hence yields a
violating $U_C$.

### Filling the interval

With the common residue established, connect the minimizing and
maximizing matchings by induced flips. Each matching along the path
offers the entire progression between the sums of its lower and
upper costs. If each successive pair overlaps or is separated by at
most $d$, the full progression between the two extrema is attained.
It is exact by the residue check. Store the path to realize any desired
value by distributing increments of $d$ on one matching.

If a successive pair has a larger gap, the corresponding $U_C$ must
also have a larger gap. Adding back the common edges could only
reduce the separation between two progressions. This gives the
required obstruction. One can also check the union of **all** path
progressions first and return success whenever it already fills the
span.

Two optimizations, strongly connected components, and a path of at
most $n$ flips suffice. Searching for chords by all pairs at every
recursive node costs $O(n^3)$ elementary adjacency tests. The number
of internal recursion nodes is at most the number of leaves. All
integer operations have polynomial bit cost in the original data.

## Adaptive conditioning on exceptional edges

For a chosen step $d$ let $h$ be the smallest number of edges one
can delete so that the remaining graph passes the hereditary test at
$D=d$. This definition tests the graph **after** deletion, including
any cycles exposed by removing their chords. Let $\lambda$ be the
largest length of an induced cycle in the original graph, or four in
a forest. We do not need the deletion set or $\lambda$ as input.

**Theorem.** For red and blue costs the entire exact spectrum, with
witnesses, is obtainable in deterministic time

$$
 \big(2\min\{2n,(h+1)\lambda\}\big)^{O(h)}
     \operatorname{poly}(n).
$$

In particular this is polynomial for fixed $h$ even with arbitrary
cycle lengths, and fixed-parameter tractable in $(h,\lambda)$ even
with unbounded degree. One may minimize $h$ over all steps by trying
$d=1,\ldots,n$ at each depth. If only zero imbalances remain then
$d=1$ suffices, and any nonzero imbalance determining a step is at
most $n$. The empty input is immediate.

**Proof.** Try increasing depth budgets starting from zero. At a node
run the preceding procedure. A spectrum is a completed answer. If it
produces a violation and the budget is exhausted, declare this trial
inconclusive. Otherwise take the edge of a failed individual test or
all edges of the exhibited induced cycle as candidates.

For one candidate $e=uv$ the identity

$$
 \mathcal S(G)=
 \mathcal S(G-e)\ \cup\
       \big(S_e+\mathcal S(G-\{u,v\})\big)                       \tag{1}
$$

is exact. Request both smaller spectra at one less budget. If both
requests succeed, return (1). Otherwise try the next candidate. Failure
of all candidates makes this budget inconclusive. Thus a returned
spectrum is always correct, even when reached by a guess unrelated to
an optimal deletion set.

Suppose a deletion set $F$ within the budget exists. It must meet the
candidate list, because the exhibited obstruction is already induced
and cannot disappear by deleting unrelated edges. Take a candidate
$e\in F$. In the exclusion branch $F-\{e\}$ suffices. In the inclusion
branch its surviving edges suffice because deleting the two endpoints
leaves an induced subgraph of the repaired graph after the remaining
deletions. By induction both requests succeed. This proves termination
by budget $h$.

For the branching bound consider a cycle induced at any node of depth
at most $h$. Among its surviving vertices it has at most $h$ chords
in the original graph. Split it recursively on original chords until
the pieces are induced there. Each split removes one available chord
and the child vertex sets share only the endpoints of that chord.
Consequently there are at most $h+1$ final pieces. Their lengths sum
to at least the original cycle length and each length is at most
$\lambda$. This establishes the claimed branching bound without
having to recognize the longest induced cycle.

For ordinary red and blue costs every spectrum in (1) is a subset of
$\{0,\ldots,n\}$. Recording a predecessor for each attainable integer
suffices for recovery. The same argument works for finite offers in a
polynomially bounded range with polynomial-time Minkowski sums.
For unrestricted binary magnitudes one should keep the no-branch
progression theorem separate, since a list of all costs could be too
large.

### Two further forms of conditioning

If the exceptional edges are supplied, condition on all of them at
once. For each of the at most $2^h$ selected subsets, discard
nonmatchings, add the selected offers and use the repaired graph
induced outside the selected endpoints. In particular the cost
labels of the exceptional edges themselves may be arbitrary.

Alternatively let $a$ vertices suffice for repair by **vertex**
deletion. Guess a vertex of the obstruction and branch over the edge
matching it, taking the union over all partners. No edge exclusions
are needed inside a partner branch. The surviving graph is always
induced, so the branching factor per level is at most
$\lambda\Delta$ for maximum degree $\Delta$, with a harmless lower
bound of two on the factor. The same budget induction applies, since
at least one guessed vertex belongs to a repairing set and its removal
decreases the required budget in every partner branch. A vertex with
no partner certifies infeasibility. This variant allows one exceptional
row to touch arbitrarily many bad cycles.

## Flexible edges absorb arbitrary perturbations

There is a useful closure property. Start with integral costs $b_e$
for which every induced cycle has absolute alternating imbalance at
most one. Perturb each edge by **arbitrary** integers $0\le a_e\le R$
and offer

$$
 S_e=b_e+a_e+\{0,1,\ldots,R\} .
$$

Then every induced subproblem admitting a matching still has interval
support. On a cycle of length $2s$ the two lower costs differ by at
most $1+sR$ and the two offered intervals each have width $sR$. Thus
they overlap or are adjacent. Apply the hereditary test with $d=D=1$.
The perturbations need no common order and the exterior needs no
embedding. The proof also works with a different width per row,
since every alternating set on the cycle uses those same rows once.

Here is a family entirely within simple red and blue matching. On
an arbitrary bipartite exterior with no induced cycle longer than four,
order the columns and let the base red entries in each row be a prefix
in that order restricted to the present edges. A four-cycle has
base imbalance at most one, since its two shared columns have the
same order in both rows. Choose arbitrary bits $a_{ij}$ on the edges.
Realize the offers

$$
 S_{ij}=\{b_{ij}+a_{ij},\, b_{ij}+a_{ij}+1\}
$$

by a private gadget on each edge. Take rows $r_0,r_1,r_2$ and columns
$c_0,c_1,c_2$. Use all four edges on indices $1,2$, with just
$r_1c_1$ red. Add blue edges $r_0c_1,r_1c_0$. Connect the exterior row
to $c_0$ and $r_0$ to the exterior column, coloring exactly
$b_{ij}+a_{ij}$ of these two connections red. In the unused case the
two added blue edges are forced and $r_2c_2$ completes at zero cost.
In the used case the remaining square supplies the optional one.
The graph therefore reduces exactly to the interval system above.
Ordinary assignment on the exterior and the flip path give every red
count and witnesses.

Even a common overlap of all matching intervals is unnecessary. Take
a complete exterior, $b_{ij}=[j\le i]$ and $a=b$. The diagonal gives
$[2n,3n]$ and the cyclic forward shift gives $[2,n+2]$, disjoint for
$n>2$. The intermediate counts are forced by local overlaps.

## Repeated contractions with many possible exits

The edge offers also handle a different interface, where a whole
region chooses exactly one of many possible exits. This permits a
polynomial bound in terms of the **largest local** repair requirement
even if the whole graph requires linearly many repairs.

Take a proper vertex set $X$ with one more row than column, all
crossing edges incident to rows in $X$. Every perfect matching uses
exactly one crossing edge by balance. For each possible exit row $u$
obtain $P_u=\mathcal S(G[X-\{u\}])$. Contract $X$ to one row. Give
its edge to an outside column $v$ the offer

$$
 \bigcup_{u\in X\mid uv\in E} \big(P_u+S_{uv}\big),
$$

omitting empty offers. The exterior matching fixes which column uses
this row, and each chosen cost on that edge lifts by one recorded
choice of $u$ and an internal matching. This proves exactness in both
directions. The transposed operation handles a surplus column.

Apply any sequence of such contractions, always removing at least
one row-column pair. At every stage use the preceding exact
procedure on the balanced exit subproblems with the **current**
offers. Solve the final graph the same way. Starting from an ordinary
instance of side size $n$, there are at most $n^2+1$ balanced calls.
All intermediate attainable costs remain bounded by $n$. Indeed,
the current vertices represent disjoint original regions, and a
chosen offered edge pays for covering its two regions exactly once,
including the connection between them. Induction gives this invariant
after every contraction. The union and sum operations therefore have
polynomial cost. Saved local witnesses expand in reverse order.
In particular a fixed bound on the repair number **per call** suffices
for deterministic polynomial time. The step may vary from call to
call. This statement applies to a given or constructed sequence.

One way to find such regions starts with a perfect matching, naming
each column by its matched row. Direct the available edges from row
indices to column indices. Delete an index $i$ temporarily and take
a nonempty proper sink strongly connected component $T$ of the
remaining digraph. The pairs indexed by $T$ together with column
$i$ form a region with one extra column. No row in the region can
reach a column outside it. The transposed construction uses a source
component. Trying each $i$ takes polynomial time. This search gives
no guarantee that an arbitrary choice minimizes future repair costs.

For a concrete separation, take an arbitrary red and blue bipartite
exterior. Replace every row by a private $K_{3,2}$ with rows
$A,B,C$, columns $X,Y$, and just $AX,BY$ red. Route each original
edge through either $A$ or $B$, allowing both versions at its original
cost. Each permitted exit leaves a square with attainable counts
$\{0,1\}$. Thus the contracted edge offers are
$\rho_e+\{0,1\}$ for the original coloring $\rho$. The flexible-edge
theorem applies with $b=0$ and $R=1$, regardless of the exterior.
In particular if its original minimum and maximum are $a,b'$,
the resulting spectrum is the whole interval $[a,b'+n]$ for exterior
side size $n$ and at least one exterior perfect matching.

Inside each copy the square on $A,B$ has imbalance two and the
square on $A,C$ has imbalance one. For every step there is at least
one violating induced square per copy. Thus the uncontracted graph
needs at least $n$ exceptional edges and at least $n$ exceptional
vertices for the respective hereditary promises. Every local call
above succeeds without any repair.

## Limits of this route

The conditioning parameter can be large for every choice of step.
Take a complete $6s$ by $6s$ graph. Split the rows into types $A,B$
of size $3s$ each and columns into types $X,Y,Z$ of size $2s$ each.
Make precisely $A$ to $X$ and $B$ to $Y$ red. Pair the rows across
types and index the columns within each type. Each row pair and
each index $j$ give a square on $X_j,Y_j$ of imbalance two and
another on $X_j,Z_j$ of imbalance one.

For $d=1$ all the first squares fail. For $d>1$ all the second
squares fail. Within either family these $6s^2$ squares are edge
disjoint and induced, so at least $6s^2$ edge deletions are required
by the corresponding hereditary guarantee. This is a limitation on
the parameter. A successful path may finish early and other methods
apply on complete graphs. In particular the proof gives no
polynomial bound for unrestricted red and blue bipartite matching.
