# From Sperner parity to indivisible allocations

The central issue in a topological reduction is how to turn several
nearby choices into **one** legal response. Here the choices are labels
of different vertices. The response must be a single allocation that
works for every valuation profile consistent with those labels. A
matching test with dual certificates checks this implication. A separate
obstruction checker can prove that the labels lose too much information.

All valuations are nonnegative and additive. EFX asks that every
observer value her own bundle at least as highly as every other bundle
after deletion of any one good, even one she values at zero.

## A reusable parity principle

A list of cells consists of tuples of $n$ distinct vertices, with a
fixed label in $\{0,\ldots,n-1\}$ at each vertex. A door is a facet
obtained by deleting one vertex, with labels $0,\ldots,n-2$ each once.
A cell has exactly one door if its labels are all distinct. It has
two doors if all lower labels occur and one repeats. Otherwise it has
none. This includes $n=1$, where the empty facet is a door.

Pair the copies of each door across its incident cells, leaving a
single external port if the incidence is odd. If the total number of
external ports is odd, pair all but one of these ports arbitrarily.
Start at the free port and cross a cell by its other door whenever
possible. This follows a path in a finite graph of maximum degree
two. It terminates at a cell with a single door and hence all labels.
Equivalently the parity of the number of fully labeled cells equals
the parity of the number of external ports.

The function `parity(cells, labels)` accepts any such incidence data.
Vertices must be hashable and `labels[v]` must give the label at each
vertex. Odd parity gives a cell index and the path of visited cells.
Even parity yields an unknown outcome, since there could still be
a positive even number of fully labeled cells.

## Checking the hypotheses from a stock of goods

Fix $n\ge1$ observers and a line of $m\ge1$ goods. Coordinates

$$
0=x_0\le x_1\le\cdots\le x_{n-1}\le x_n=m
$$

describe an $(n-1)$-simplex with barycentric coordinates
$(x_{j+1}-x_j)/m$. Integer cuts delimit $n$ consecutive intervals,
including possible empty ones. Triangulate by unit cubes, dividing
each cube into the simplices that increment its coordinates one at
a time, in each possible order. Keep those inside the ordered region.

To see this is a triangulation, in each cube sort fractional parts
in decreasing order. The resulting region has as vertices precisely
the successive increments in that order. Ties lie in common faces.
On a cube boundary the fixed coordinates have fractional parts zero
or one, leaving the same sorting rule on the free coordinates. For
equal integer starting coordinates the later coordinate must increment
first to maintain the ordering. Thus the order constraints select
whole simplices. Each full cell can be encoded by the word of starting
coordinate values in increment order. The sorted word is the base,
and occurrences of the same value assign increments to the respective
coordinates in reverse index order. Hence there are $m^{n-1}$ cells.

Assign a vertex $x$ to observer $\sum_{j=1}^{n-1}x_j\bmod n$.
Each step within a cell increments this sum by one, so a cell sees
each observer exactly once. At a vertex, label by that observer's
preferred **nonempty** interval. The score can be total value, mean
value, value of the first good or value of the last good. All four
rules meet Sperner's boundary condition because a zero barycentric
coordinate can never label a vertex.

Interior doors have two incident cells and boundary doors one. A
boundary door can only belong to the face opposite label $n-1$,
since every lower label is present. On that face the restricted
triangulation and labels satisfy the same condition in one lower
dimension. Inducting from a point, the parity principle gives an
odd number of fully labeled facets there, and hence an odd number
of external ports here. This proves existence and supplies a path
to a fully labeled cell for every profile.

## Turning a colorful cell into an allocation

Suppose the line contains $d$ types with positive integer multiplicities.
Every good may have its own type. A score of an interval is
$v_i\cdot a/b$, where $a$ is its count vector and $b=1$ for total
value or its length for mean value. For an endpoint rule use its unit
type vector and denominator one. For identical score forms retain only
the smallest interval index. A strict preference between two distinct
forms is a homogeneous integer inequality after clearing denominators.

Consider each cell and each permutation of locally possible labels.
Call this an event. Each observer appears once, so the event describes
one independent strict cone $C_i$ per observer. The cone requires
strictly positive coordinates and all comparisons needed to win at
that vertex. An empty cone eliminates the entire event.

For a remaining event, enumerate unordered partitions of the stock
into $n$ bundle counts $b_j$. For observer $i$ to receive slot $j$,
require for every bundle $b_h$ and every type $t$ present there

$$
 v_i\cdot (b_j-b_h+e_t)\ge0 \quad\text{for all }v_i\in C_i .
$$

An edge is safe precisely when each strict reverse inequality is
infeasible together with $C_i$. This is a homogeneous cone problem.
A nonzero nonnegative combination of the strict rows and coordinate
rows equal to zero certifies infeasibility, since its dot product with
a feasible point would be positive. Direct premises and coordinatewise
nonnegative conclusions need no certificates. A perfect matching of
safe edges gives a common response to this event. Its bundles need
not be consecutive on the line.

For $m>n$ an empty bundle would fail on every positive profile against
a bundle of size at least two. For $m\le n$ the singleton placement
always works. Thus the retained partitions suffice for testing the
existence of a fixed response. A checked response or void certificate
for **every** event establishes universal EFX for this stock. The
checker reconstructs the full list of events, tests each permutation
and verifies each dependence without running a cone or matching search.

For ties and zeros perturb each row by
$(\epsilon,\epsilon^2,\ldots,\epsilon^d)$. At a zero dot product
use the sign of the first nonzero coefficient. This simulates a
single sufficiently small positive perturbation across all vertices.
Any returned allocation remains valid at the original row as the
perturbation tends to zero. The decoder checks the original stock
and comparisons once more.

## Diagnosing a failed descent

For a realizable event with no safe matching in any partition, record
one positive point in each $C_i$. For every retained partition give
a row set $H$ and slot set $S$ with $|S|<|H|$. For every pair
$i\in H$, $j\notin S$ give a point of $C_i$ at which some deletion
inequality for slot $j$ fails. All safe neighbors of $H$ therefore
belong to $S$. This is a Hall deficit in the graph of edges that
work **uniformly** over the event. These witnesses may differ by
edge. The result rules out a single response to that event.
A more informative label, a different choice of colorful cell or
an allocation depending on the actual values could still work.

For example, take two observers, three distinct goods $A,B,C$ in
order, and total scores. The adjacent cuts after $A$ and after $B$
admit the opposing labels $BC$ and $AB$. The row constraints are

$$
 v_1(B)+v_1(C)>v_1(A),\qquad v_0(A)+v_0(B)>v_0(C).
$$

Neither observer has a forced most valuable good. In fact $B$ can
be uniquely best for either one, $C$ can be uniquely best for the
first displayed row, and $A$ can be uniquely best for the second.
Any singleton holder needs a most valuable good. No fixed allocation
works on this event. The sorted crossing argument below gives a
solution for every individual profile.

## Two dimension-independent arguments

### Sorted load crossings

For two observers and any number of distinct goods, sort by decreasing
value to the first observer. Place each good on the side with lower
current value to her, breaking ties consistently. When a step changes
the sign of the load difference, the new heavier side exceeds the other
by at most the last good's value. That good is a minimum on its side.
Until the next crossing the discrepancy can only decrease and the
heavier side stays unchanged. From a tie the same bound holds on the
first step. Hence either side is EFX for the first observer, including
at zero values. The second observer chooses a preferred side. This is
a direct one-dimensional invariant, independent of the interval labels.

### One exceptional good across arbitrary populations

There are $M\ge0$ ordinary copies and one exceptional good. Observer
$i$ values an ordinary copy at $a_i$ and the exceptional good at $b_i$.
For $n=1$ give everything to the only observer. Otherwise choose a
holder $h$ with maximum ratio $r_i=b_i/a_i$, taking it to be infinity
if $a_i=0<b_i$ and zero when both values vanish.

Give $h$ the exceptional good and $x$ ordinary copies, with
$0\le x\le\lfloor M/n\rfloor$. Balance the other $M-x$ copies among
the remaining observers. The holder's condition is ensured by
$r_h\ge L(x)$, where

$$
 L(x)=\left\lceil\frac{M-x}{n-1}\right\rceil-1-x .
$$

For $x>0$ a nonholder's condition against the holder after deleting
an ordinary copy is ensured by $r_i\le U(x)$, where

$$
 U(x)=\left\lfloor\frac{M-x}{n-1}\right\rfloor+1-x.
$$

After deleting the exceptional good, every nonholder has at least
$x$ ordinary copies. Comparisons among nonholders follow from balance.
For $x=0$ the holder's bundle is a singleton and imposes no restriction.
Rows with both entries zero automatically pass.

The useful identity is **$U(x)=L(x-1)$ for every $x\ge1$**, since
$\lceil(z+1)/d\rceil=\lfloor z/d\rfloor+1$ for integers $z$ and
positive integers $d$. The decreasing threshold $L$ is nonpositive
at $\lfloor M/n\rfloor$. Choose the first $x$ with $L(x)\le r_h$.
If $x>0$ then $r_i\le r_h<L(x-1)=U(x)$ for every nonholder.
If $r_h$ is infinite the search stops at zero. Thus a single threshold
crossing certifies every required comparison, with no bound on $n$
or $M$. The implementation uses integer comparisons and binary search.

## Running the checks

~~~python
import topology as t
p = dict(kind="efx_sperner", n=3, supply=[3,1])
r = t.solve(p)
assert t.verify(p,r) and r["rule"] == "mean"
assert len(r["leaves"]) == 21
x = t.apply(p,r,[[0,0],[2,1],[1,4]])
assert sorted(x["labels"]) == [0,1,2]

bad = dict(kind="efx_sperner", n=2, supply=[1,1,1])
assert t.verify_obstruction(bad,t.solve(bad))

two = dict(kind="efx_crossing", n=2)
assert t.apply(two,t.solve(two),[[8,7,1],[1,3,6]])["bundles"]

one = dict(kind="efx_exception", ordinary=100)
assert t.apply(one,t.solve(one),[[0,5],[4,1],[0,0]])["bundles"][0] == [0,1]
~~~

For `efx_sperner` the optional `order` lists zero-based types, one
per copy. The default groups copies in type order. Set `rule` to
`total`, `mean`, `first`, `last` or `auto`. Automatic search tries
them in that order. Positive evidence covers all events of the
selected rule. An obstruction result covers every requested rule.
Exhaustion yields an unknown result without an obstruction claim.

`solve(p,limit=100000)`, `verify(p,r,limit=100000)`,
`verify_obstruction(p,r,limit=100000)` and
`apply(p,r,values,limit=100000)` use separate budgets per rule and per
cone call. The triangulation has $m^{n-1}$ cells, with up to $n!$
label permutations per cell. The work counters charge for dimensions,
cells, vertex score tables, label permutations, distinct cone queries
and partition graphs. They do not bound bit complexity, time or memory.

The two uniform routes use named mathematical theorems with explicit
hypothesis checks. Their proof tags select the deductions above. They
do not encode separate formal derivations or require the finite search
budget. The crossing route returns lists of zero-based good indices.
The other two return bundle counts in type order. Inputs for execution
use integer rows. For the exceptional-good route every row has two
entries in ordinary, exceptional order. Each theorem concerns all
nonnegative real profiles in its stated class. None establishes
unrestricted additive EFX.
