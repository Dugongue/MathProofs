# Exact bipartite matching with several quotas after neutral switches

## Result

Let a bipartite multigraph have $n$ vertices on each side. Each edge
$e$ carries a binary-encoded integral vector $w_e\in\mathbb Z^q$.
The score of a matching is the sum of its vectors. We seek the set
of scores of perfect matchings and one witness per score.

A **neutral switch** replaces two disjoint edges by the two crossed
edges, using available choices with the same total vector. An even
cycle has two alternating matchings $A,B$. Call it **irreducible**
here if neither side admits a neutral switch between two edges of
that side. The new edges may be chords. Distinct parallel edges can
give a cycle of length two.

**Theorem 1.** Fix $q$ and $D\ge1$. Suppose every irreducible cycle
satisfies
$$
                 \|w(A)-w(B)\|_\infty\le D.                   \tag{1}
$$
Then all scores and witnesses can be found in deterministic
polynomial bit time. Individual edge labels need no magnitude bound.
The polynomial degree can depend on $q,D$.

Only the cycles surviving the switches are tested in this hypothesis.
There can be alternating cycles of arbitrarily large imbalance, even
cycles alternating against a minimizing perfect matching.

For ordinary Exact Matching, give red edges score one and blue edges
zero. A sufficient hypothesis is that the red adjacency matrix has
bounded **one-fooling number**. This is the maximum size of a set of
one-entries such that no two lie in an all-one rectangle. Two entries
in a common row or column already lie in such a rectangle. Thus the
set is a matching of red edges with no all-red switch. If its maximum
size is $D$, each side of every irreducible cycle has at most $D$
red edges. Blue edges are arbitrary. More generally, use labels
$0,e_1,\ldots,e_q$ for an unrestricted background and $q$ counted
colors. It suffices that the one-fooling number of **each** counted
color be bounded by $D$. This sufficient condition can be tested by
enumerating $(D+1)$-tuples. Theorem 1 itself is a promise result.

## Replacing a pair of matchings

For a finite score set $S$, consider the following property. For any
$x,y\in S$ there is a list $v_1,\ldots,v_l$ of integer vectors of
infinity norm at most $D$ with
$$
       y=x+\sum_i v_i,\qquad
       x+\sum_{i\in I} v_i\in S\quad\text{for every subset }I.  \tag{2}
$$
The list may depend on the pair. The algorithm below does not require
access to it.

Take perfect matchings of scores $x,y$. Their union, with multiplicity,
is a collection of alternating cycles, treating doubled edges as
trivial components. If one side of a component admits a neutral
switch, apply it to that matching. This preserves both scores and
splits the component into two. Indeed, in the permutation of row
vertices obtained by following one matching and returning on the
other, the operation transposes two images or two arguments in the
same cycle. This cuts a permutation cycle in two. The number of
components strictly increases and never exceeds $n$. At termination,
interchanging the two sides independently on any of the surviving
components proves (2) by (1). The same reasoning holds after deleting
any vertices, since the four endpoints needed by a switch are all on
the cycle itself.

**Theorem 2.** The conclusion of Theorem 1 holds whenever (2) holds
for the scores of every vertex-induced subgraph, including the original
one, with common fixed $D,q$. No bound on the list lengths is needed.

The proof below establishes Theorem 2. Two closure facts are important.

* Deleting vertices preserves the hypothesis. Projecting away score
  coordinates preserves it as well.
* Restricting to edges of zero reduced cost for any linear function of
  the scores preserves it. More explicitly, let
  $s_e=c\cdot w_e-u_i-v_j\ge0$ for each edge $e=ij$, and retain only
  edges of slack $s_e=0$. On any induced subgraph of the retained graph
  with a perfect matching, its matchings are precisely the minimizers of
  $c\cdot w$ on the corresponding induced subgraph before restriction.
  The potentials sum to a constant there. Two such minimizers have a
  list in (2) with $c\cdot v_i\ge0$ by the singleton subsets and
  $\sum c\cdot v_i=0$ by equality of the endpoints. Every sublist
  therefore stays on the minimum face.

This order of operations matters. Arbitrary edge deletions need not
preserve (2).

## A bounded list argument

We use the Steinitz lemma in the form reviewed by
[Eisenbrand and Weismantel](https://arxiv.org/abs/1707.00481).
A zero-sum list in $\mathbb R^d$, with each vector of infinity norm
at most $B$, can be ordered with every partial sum of norm at most
$dB$. For integer vectors, a minimal nonempty zero-sum list therefore
has length at most
$$
                         H(d,B)=(2dB+1)^d
$$
for integral $B\ge1$. Otherwise among the partial sums starting at
zero and excluding the final sum there is a repetition, giving a
proper nonempty zero-sum sublist. Use $H(0,B)=1$. A list of norm
bounds $D$ whose total has norm at most $E$ can be shortened, keeping
the same total, to length at most $H(d,\max(D,E))$ by deleting
zero-sum sublists. Indeed, after no further deletion is possible,
adjoining the negative of its total gives a minimal zero-sum list.

Write scores as $(a,b)$ with $a\in\mathbb Z^d$, $d=q-1$, and
$b\in\mathbb Z$. For fixed $a=t$ write $S_t$ for the attainable
last coordinates. If $x,y\in S_t$, take (2) between the corresponding
scores and partition the increments into minimal groups summing to
zero in the first $d$ coordinates. Each group has at most $H(d,D)$
terms. Thus $S_t$ itself satisfies (2) in one dimension with bound
$$
                         J=D H(d,D).
$$

Assume $S_t$ nonempty, with minimum $l$ and maximum $h$. Put
$p=\operatorname{lcm}(1,\ldots,J)$ and
$R=\sum_{j=1}^J(p-j)$. The entire set is recoverable from its two
strips
$$
                   [l,l+R],\qquad [h-R,h].                     \tag{3}
$$
If these overlap they suffice directly. Otherwise, between $l$ and
any $x\in S_t$ the scalar increments are nonnegative by minimality,
and likewise from $x$ to $h$ by maximality. Group copies of each
$j>0$ in batches of $p/j$, leaving total at most $R$ outside batches.
From the first list keep the remainder alone. From the second take all
batches alone. This exhibits the residue of $x$ modulo $p$ in both
strips. For each such residue, take its first value $l'$ in the lower
strip and its last value $h'$ in the upper strip. The list from $l'$
to $h$ fills that residue in steps of $p$ through a point at least
$h-R$. The list from $l$ to $h'$ fills the same residue from a point
at most $l+R$ through $h'$. Together they give exactly the progression
from $l'$ to $h'$.

## Proximity to a supporting face

We now show how to compute the strips without knowing $l,h$.
Assume $S_t$ nonempty for now. In the convex hull of the score set
$S$, minimize $b$ at $a=t$, with fractional optimum $\beta$. This is
a rational linear program over the bipartite assignment polytope with
the first $d$ equalities added. The underlying assignment polytope
before adding equalities is integral, so this gives exactly the stated
convex hull problem.

There are integers $L>0$ and $u\in\mathbb Z^d$, bounded in magnitude
by a function of $d,D$ alone, such that
$$
                 z(a,b)=Lb+u\cdot a
$$
is minimized on the score hull at $(t,\beta)$. To see this, linear
programming duality first gives a rational multiplier $\lambda$
supporting this point for $b+\lambda\cdot a$. Choose a score $s_0$
on the minimizing face. The condition for $s_0$ to minimize any such
functional is equivalent to testing just differences $s-s_0$ of norm
at most $D$ with $s\in S$. Necessity is immediate and sufficiency
follows by applying the singleton subsets in (2) from $s_0$ to every
other score. To retain the original minimizing face also impose
equality on all those short differences tied under the original
functional. Every tied score is preserved because its list consists
entirely of tied differences. There are only a bounded number of
possible systems of these inequalities and equalities, all with
bounded integral coefficients. Each feasible system has a rational
solution, so a finite computable bound suffices after clearing
denominators. For instance enumerate those systems and solve each
feasible rational system once. Then try all resulting multipliers,
testing by ordinary minimum-cost assignment whether the value at
$(t,\beta)$ is minimal. This argument also handles lower-dimensional
score hulls.

Let $z_*=L\beta+u\cdot t$. There is a minimizing **integral** score
$Y$ whose first coordinates have distance at most
$$
                     E=(d+1)(2D+1)^q D
$$
from $t$ in infinity norm. Indeed, write $(t,\beta)$ as a convex
combination of at most $d+1$ minimizing scores by Carathéodory's
theorem in the first $d$ coordinates. The last coordinate is affine
on this face since $L>0$. To mix two minimizing scores with fraction
$\theta$ toward the second, group their increments in (2) by vector
type $v$. Take $\lfloor\theta m_v\rfloor$ of the $m_v$ copies of
each type. The result is minimizing and differs from the desired
mixture by at most $(2D+1)^qD$. Mix in the positive-weight scores
one by one using their relative weights in the running combination.
Earlier errors are multiplied by a factor in $[0,1]$ at each step.
This gives the asserted bound.

Take any score with first coordinates $t$ and use (2) from $Y$ to
that score. Shorten the list in the first $d$ coordinates by the
bounded list argument. The retained sublist realizes some score
$(t,b')$ and every retained increment has $z$-value between zero
and $D(L+\|u\|_1)$, since $Y$ minimizes $z$. Consequently
$$
   0\le L(l-\beta)\le L(b'-\beta)\le
   C=H(d,\max(D,E))D(L+\|u\|_1).                               \tag{4}
$$
This bound concerns score slack. The number of edges separating two
optimizers can be large.

## The induction and the running time

We decide attainability of a single score by induction on $q$. At
$q=0$ use ordinary bipartite perfect matching. At positive $q$,
first use the induction hypothesis on the projected labels to decide
if the first coordinates $t$ occur at all. If they do, use (4).
Take integral optimal assignment dual potentials for the integral
edge costs $z(w_e)$. The slacks $s_e$ are nonnegative integers,
and their sum in any perfect matching is its $z$-value minus $z_*$.

Every matching realizing the lower strip uses at most $C+LR$
positive-slack edges. Enumerate every matching $F$ of positive-slack
edges of total slack at most $C+LR$. Delete their endpoints and
allow only zero-slack edges on the remaining vertices. Use induction
with $q-1$ coordinates to ask whether the residual graph can realize
$t-w(F)_{\rm first}$. The closure facts justify the induction.
On success the resulting last coordinate is forced to be
$$
                       \beta+\frac{\sum_{e\in F}s_e}{L}.
$$
All values obtained are genuine, and every value in the lower strip
is obtained. The minimum of this list is $l$, so the strip can now
be read off exactly. Negating the last coordinate supplies $h$ and
the upper strip. Formula (3) finishes the decision.

The recursion depth and enumeration exponents depend only on $q,D$.
All linear programs, assignments and arithmetic have polynomial bit
complexity, including for binary weights.

For completeness the support has polynomial diameter even in
Theorem 2. Let $m$ be the number of edges. Property (2) implies
connectivity of any induced score set by steps of norm at most $D$,
by taking prefixes of a list. Applied to a single pair of vertices,
this bounds the diameter of its $r$ parallel labels by $(r-1)D$.
On the vertices of a chordless cycle of length at least four in the
underlying simple graph there are two underlying perfect matchings.
Each gives a sum of sets of parallel labels. The sum of the diameters
of the two resulting score sets is at most $mD$, since their vertex
pairs are distinct. Their union is connected by steps of size $D$,
so its diameter is at most $(m+1)D$.

A cycle with a chord splits along that chord into two even cycles,
and its alternating difference is the signed sum of theirs, using
the same edge label on the chord so it cancels. For a cycle with
$s\ge2$ rows, the two new row counts $s_1,s_2$ satisfy
$(s_1-1)+(s_2-1)=s-1$. Hence the difference has norm at most
$(s-1)(m+1)D$ by induction. Including two-edge cycles separately
and summing over the alternating components of any two matchings
gives the bound $n(m+1)D$. Thus when an ordinary matching exists,
enumerate the integral box of this radius about its score. Its size
is polynomial for fixed $q,D$. Under Theorem 1 the switch argument
already gives radius $nD$.

For witness recovery, choose an arbitrary row and try each incident
edge by fixing it, subtracting its score and deleting both endpoints.
A positive decision for the remaining graph permits continuing.
Heredity justifies every call. Handle unequal initial side sizes by
returning empty support and the empty graph by returning score zero.
This proves both theorems.

## A separate scalar consequence of fixed-group optimization

The next consequence uses an external algorithmic statement and is
independent of the proofs above. Suppose one can minimize and maximize
a scalar integral assignment score in each residue modulo any fixed
integer. This is the specialization of the fixed-group result stated
by [Bodine and Kerger](https://hexagonmath.org/2612.04119v2) to
bipartite assignment and cyclic groups.

Suppose (2) holds in the scalar case just on the original score set.
Set $p=\operatorname{lcm}(1,\ldots,D)$ and $m=Dp$. Within each residue
modulo $m$ the score set is a full progression of step $m$. Indeed,
given $x<y$ in that residue with $y-x\ge2m$, the positive increments
in (2) have total at least $2m$. Group equal increments into batches
of sum $p$, losing less than $m$ in total outside the batches. Taking
$D$ batches shows $x+m$ attainable. Repeat until reaching $y$.
The two optimizations per residue therefore suffice for membership
without hereditary assumptions. If (2) comes with constructive lists
and realizations, each intermediate point can also be realized by
this argument in a number of steps bounded by the score span.
Theorems 1 and 2 require no fixed-group optimization result.

## Scope and examples

* Take the complete red bipartite graph off the diagonal, with a blue
  diagonal. For $n\ge3$ the all-blue matching and a cyclic red shift
  differ on one cycle of gain $n$. A red fooling set of size $s$
  requires at least $\binom{s}{2}$ missing red entries on its rows
  and columns, since each conflicting pair needs a different missing
  cross entry. There are at most $s$ such entries, so $s\le3$.
  The red rectangle cover number grows unboundedly, because $h$
  rectangles can yield at most $2^h$ distinct row neighborhoods.
* More generally, start with any red relation whose complement on
  its active rows and columns has no $K_{2,2}$. A red fooling set of
  size $s$ forces at least $s(s-1)/2$ missing entries there. With $d_i$
  missing entries per selected row in those columns, one has
  $\sum_i\binom{d_i}{2}\le\binom{s}{2}$, since a column pair can
  be simultaneously missing in at most one row. Convexity gives
  $s\le7$ for $s\ge3$. One can use any fixed number of such red
  blocks with no red edges between blocks, summing their bounds.
  All blue edges remain unrestricted, even among additional vertices
  on which no red edge is present.
* One cycle with one side all red and the other all blue, with no
  other edges, has just scores $0,n$. It violates (2) for $D<n$.
  A large imbalance can therefore obstruct this hypothesis even
  when the instance itself is easy.

For comparison, [El Maalouly, Haslebacher and Wulf](https://arxiv.org/abs/2401.03924)
study several dense graph classes for Exact Matching.
[Cong](https://hexagonmath.org/2612.10078v1) reports an unrestricted
quasipolynomial algorithm for the bipartite problem. Neither result is
needed for Theorems 1 and 2. The bounds here leave open deterministic
polynomial time for unrestricted bipartite Exact Matching.
