# Counting through coloring and sparse graph thresholds

The [Boolean](Boolean.md) and [finite-domain](Finite.md) compilers give
one CNF model per source solution. The following constructions can follow
either one. They use simple undirected graphs. Size here counts vertices
and edges, or variables, clauses and literal occurrences. All indices
fit in logarithmically many bits in the expanded instance size.

## A functional OR in two triangles

For every CNF on $n$ variables there is a graph whose labeled proper
3-colorings number exactly **six times** the number of models. After
fixing the colors of a distinguished triangle the correspondence is
bijective. This includes free variables and repeated literals.

Use the palette triangle $F,T,B$, Boolean literal pairs, unit pins and
empty-clause obstruction of the [decision construction](Coloring.md).
For two Boolean vertices $x,y$, introduce fresh $a,b,c,z$. Make triangles
$(x,a,b)$ and $(b,c,z)$, and add edges $Fa,Tb,yc,Bz$.

| $x$ | $y$ | $a$ | $b$ | $c$ | $z$ |
| --- | --- | --- | --- | --- | --- |
| F | F | T | B | T | F |
| F | T | T | B | F | T |
| T | F | B | F | B | T |
| T | T | B | F | B | T |

The first triangle and its two pins force the first two new colors.
When $x=F$, the second triangle has $b=B$ and $c$ must be opposite $y$,
so $z=y$. When $x=T$, it has $b=F$ and the base pin forces $z=T$,
leaving $c=B$. This proves existence and uniqueness in each row.
Chain gates in clause order and join the last output to $F$. Exactly the
satisfying assignments extend. Each has one extension for each permutation
of the palette. The table remains valid for equal or opposite inputs.

Write $g=\sum_{k\ge2}(k-1)m_k$, $h=\sum_{k\ge2}m_k$ for clause
multiplicities $m_k$, $u$ for the number of distinct signed unit clauses,
and $e$ for the indicator of any empty clause. The construction uses
$3+2n+e+4g$ vertices and $3+3n+3e+u+10g+h$ edges.
Each gate adds ten different edges, all involving fresh vertices.
Only the unit pins need deduplication.

For lists contained in $\{0,1,2\}$ a shorter construction suffices.
Keep the original vertices and distinct edges and attach each vertex
to the palette colors absent from its list. A fixed palette gives exactly
one extension of each valid list assignment. A loop is an immediate
contradiction represented by a four-clique. The same factor of six holds.

## A bijection for independent sets and vertex covers

First reduce every clause of width $w>3$ to width at most three.
Replace its first two literals $x,y$ by a fresh $z$ and conjoin
$(\neg x\lor z),(\neg y\lor z),(x\lor y\lor\neg z)$.
Repeat on the shortened clause. The new bit equals $x\lor y$, so every
model extends uniquely. This costs $w-3$ fresh bits and $3(w-3)$ extra
clauses. Use a triangle with independent-set threshold two for any
formula containing an empty clause. Both counts are then zero.

Otherwise let $N,M,L$ be the numbers of variables, clauses and occurrences
after shortening, and put $P=2N+L$. For a variable with $t$ occurrences
arrange $t+2$ consecutive pairs of vertices around an even cycle, each
pair ordered false then true. Two starting pairs ensure a simple cycle
even for an unused variable. Assign the other pairs to occurrences.

For each clause of width $w$ make a clique of $w$ choice vertices.
Choice $j$ is joined to the vertex making occurrence $j$ false and to
each vertex making an earlier occurrence in this clause true. The
threshold is $K=P+M$. Each pair contributes at most one vertex and each
clique at most one. At threshold every pair is occupied. Around a cycle,
a true choice prohibits the next false choice, so all choices agree.
Hence the only possible clause vertex is the first true literal. Such a
vertex exists precisely when the clause holds. Conversely, each model
selects these vertices and the corresponding alternating cycles without
conflict, proving the bijection.

With $J=\sum_{\text{clauses}}\binom{w}{2}$, the graph has $2P+L$ vertices
and $2P+2J+L$ edges. The two copies of $J$ count clique edges and the
earlier-occurrence tests. Each cycle vertex has two cycle neighbors and at
most two choice neighbors. Each choice vertex has at most two clique
neighbors and three tests. Thus maximum degree is at most five, and the
size is linear even for long original clauses. Complementation gives a
bijection to vertex covers of size at most $|V|-K$. Each feasible cover
has exactly that size.

## Verification and cost

For signed parity equations each negation flips the right-hand bit and
two occurrences of a variable cancel. Elimination adds pivot equations
modulo two, preserving the solution set. A zero row with right side one
proves inconsistency. Otherwise assigning free bits and solving pivots
in increasing order of their highest index satisfies every row.

For clauses of width at most two, an empty clause rejects. Duplicate a
unit literal to make a pair. Each pair $(a,b)$ gives the implications
$\neg a\to b$ and $\neg b\to a$. Mutual reachability of a literal and its
negation is impossible in a model. Otherwise choose the later of each
opposite pair of strongly connected components in topological order.
A true-to-false implication would give
$\neg a<a\le b<\neg b\le\neg a$ for its endpoints $a\to b$ and the
contrapositive, a contradiction. Two depth-first passes compute the
components in linear graph time. For wider formulas the reference solver
propagates forced literals and explores both values of a fresh variable
on branching. Every step fixes a variable or backtracks, and only violated
clauses close a branch. This proves completeness and permits exponential
running time. Negative standalone answers use deterministic replay.

The optional Engine counter translates short clauses to tables of at
most eight binary assignments, pins the palette in counted coloring, or
minimizes the number of unselected vertices in the independent-set graph
under binary edge exclusions. In the last case every feasible optimum
under budget $|V|-K$ corresponds to exactly one model. If the minimum
exceeds the budget the source count is zero, even if smaller independent
sets exist. The other two translations use zero costs. The Engine checks
each elimination table, including multiplicities, and the decoded witness.

For domain sizes $d_i$ and remaining neighbors $S_i$ in the filled graph
of the chosen order, the forward pass enumerates
$W=\sum_i d_i\prod_{j\in S_i}d_j$ local assignments. Each separator
assignment fixes the shared variables. Conditional on it, independent
eliminated subproblems multiply their counts and add their costs.
Alternative choices of equal minimum cost add counts. Induction over
elimination proves the rule, including disconnected components. The
planner compares this exact work measure for its candidate orders.
Planning, table checks, arithmetic on counts and the cost of evaluating
individual rules are additional work.
