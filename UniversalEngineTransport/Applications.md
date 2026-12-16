# From local algebra to a proof for a continuum of instances

Here is a way to use the other transfers together. A graph can acquire
or lose edges as parameters vary. At each point we want a perfect
matching with a specified number of red edges. Both the selected edges
and the intermediate algebraic witnesses may change with the point.

**Theorem.** Let the parameter domain be a rational simple polytope
$P$ of fixed dimension. Each edge of a given bipartite graph is present
on a specified closed rational polytope in $P$. There is a polynomial
size reduction of universal exact matching on this family to one span
membership over a rational function field. One can use ordinary
rational linear algebra instead in either of these settings.

* The fixed graph has a supplied edge signing under which all perfect
  matchings contribute with the same determinant sign.
* The input includes the disc presentation and polynomial size support
  representatives in [Gluing](Gluing.md). Only exterior edges switch.
  The internal representatives are fixed.

Below we also allow combinations of local formulas corrected by
[Signs](Signs.md). The rational function field in the general assertion
matters. Testing symbolic rank can itself involve polynomial identity
testing. Already a constant family contains the original exact matching
question.

## A switch for a linear calculation

A weighted directed acyclic graph with source $s$ and sink $t$
represents the sum, over paths from $s$ to $t$, of products of arc
weights. Additions and products use parallel and serial composition
with separate copies. A weight can be a field constant or a constant
times an input bit or its complement.

Write $A$ for the weighted adjacency matrix, $B=I-A$. Since $A$ is
nilpotent, the represented scalar is $e_s^T B^{-1} e_t$. It is
nonzero exactly when the equations

$$
 Bu=e_t v,\qquad e_s^T u=1
$$

are consistent in $u,v$. This is span membership with constant target.
For a product of a bit $\delta$ and an unknown $u_j$, use a new
unknown $w$. Introduce a private equation with right side zero, coefficient $-1$ on
$u_j$ and coefficient one on either of two copies of the column for
$w$. The on-copy contributes the desired multiplier at the original
equation, the off-copy contributes zero there. With exactly one
copy available this forces the required contribution. Equivalently
one has the two possible columns of the equation system, selected
by a literal. For a complement exchange the two modes. All other
constant columns are always available.
Apply this construction separately to every occurrence.

For a bit indicating membership in a polytope
$\{x:l_j(x)\ge0\ \forall j\}$, use the polytope itself as the on
region. Give the off column identical copies on the closed halfspaces
$l_j(x)\le0$ intersected with $P$. Delete identically true tests on
the affine hull before doing this. Away from a finite union of proper
hyperplanes exactly one mode is present, possibly with repeated
identical columns. On the hyperplanes both modes can be available.

There is an exact reason to allow the overlap. For a fixed target,
success of the span test is closed because the regions are closed.
So is existence of a matching, by the finite union over matchings
of the intersections of their edge regions. Two closed success loci
agreeing on the dense generic part of $P$ need not be equal, but one
is all of $P$ precisely when the other is. Hence the universal question
is unchanged. At a tie one must recover a matching by using actual
edges, or take a nearby generic chamber with the point in its closure.
Any matching there extends to that point. Individual linear solutions
using both switch modes need not decode at ties.

Now [Filling](Filling.md) eliminates the common real parameter from
this system, preserving the field. The columns for all switches use
the **same** point. No splitting into independent parameter copies is
valid here.

## Getting the scalar from the graph

For side size $n$, give each edge $e$ a distinct formal variable
$y_e$, a presence bit $\delta_e$ and a color $\rho_e\in\{0,1\}$.
Put $\delta_e y_e z^{\rho_e}$ in its matrix entry, adding contributions
of parallel edges. Work over $\mathbb Q(y_e:e\in E)$. The coefficient
of $z^k$ in the determinant is nonzero exactly when the required
matching exists. Its monomials are distinct even for matchings of
opposite permutation sign.

Here are polynomial size path representations of the steps in this
assertion. Discard impossible $k$ first. Interpolate a determinant
of degree at most $n$ in $z$ from $n+1$ fixed distinct positive integer
values. For each value the matrix $D$ has entries that are sums of
switched constants. To represent $\det D$, let
$d_j=[u^j]\det(I+uD)$. Logarithmic differentiation gives

$$
 d_0=1,\qquad
 d_j=\sum_{i=1}^j
 \frac{(-1)^{i-1}}{j}\operatorname{tr}(D^i)d_{j-i}.
$$

Make vertices $0,\ldots,n$ with one path module from $j-i$ to $j$
for each multiplier in this recurrence. Use $i$ layers of transitions
of $D$, with a separate copy for each starting index and only its own
return admitted, to represent the trace. The total path sum from zero
to $n$ equals $d_n$. The construction shares the previously reached
vertex without expanding all paths to it. It works over characteristic
zero fields with a polynomial number of vertices, arcs and bits in
the rational constants. All formal coefficients in the final linear
test can be given as arithmetic expressions of polynomial size.
The switch equations can use the last unit vector as target, so no
symbolic basis search is needed in Filling.

For a common-sign signing, replace the formal edge variables by the
signs. Every subgraph inherits that signing. In the disc case, replace
the cells as in Gluing. Sign the **full** plane graph once, retaining
the signs when exterior edges are disabled. At each interpolation
point include the cell factors. All matchings now have the same
sign over the entire family, so interpolation without taking absolute
values gives the desired polynomial up to one global sign. If the
full graph has no perfect matching its determinant is identically
zero. Parallel alternatives can be represented by parallel paths.
The bit bounds follow from the bounds on representatives and the
determinant construction.

This proves the theorem. Even at one parameter point the two terms
of the all-ones two by two determinant cancel. A symbolic answer
cannot in general be read by setting all its variables to one.

## Many local sign corrections and parity constraints

Suppose the full graph has the ordered pieces, bit constraints,
diagonals and binary tree of Signs. Allow arbitrary edges to switch.
For fixed parameter dimension we obtain a rational linear test of
polynomial size whenever the local character request bounds are
polynomial and the cut state counts are bounded by a constant.
If the joins just accumulate a sequence of single pieces, polynomial
cut state counts suffice as well. This includes the family in Signs
with unbounded global switched rank, now with changing edge sets.

To see this, first represent a local Pfaffian of even order $2h$ by
paths. Use the block diagonal skew matrix $J$ with $h$ consecutive
standard pairs, upper entry one. For the switched matrix $C$,

$$
 f(u)=\operatorname{Pf}(J+uC),\quad f(0)=1,\quad
 f(u)^2=\det(I+uJ^{-1}C).
$$

The square identity follows by simultaneous row and column elimination
into skew pairs, under which the determinant and the Pfaffian squared
transform alike. The top coefficient is $\operatorname{Pf}(C)$.
The trace recurrence above applies with $D=J^{-1}C$ and an extra
factor $1/2$ in every multiplier, by taking the logarithmic derivative
of the square. Products of mark sums in an entry need only two
successive path modules. All constants here lie in $\mathbb Q(\mathrm i)$.

The character inversion and leaf sums are linear combinations. Each
tree join has a constant tensor of coefficients with three state
indices multiplying two child messages. The root has a singleton
output index. To obtain a polynomial path description even for a
deep tree of bounded states, choose a vertex whose removal leaves
components with at most half the vertices each. Such a vertex exists
by moving into any component larger than half until there is none.
Expand over its at most three incident indices. For each choice,
multiply its entry and the component contractions with those indices
fixed. Repeat inside the components. Each original vertex is copied
at most a constant factor per level at logarithmically many levels.
This yields a polynomial expression of sums and products of path
modules and therefore a polynomial path module. For successive
single-piece joins use a layer per join with transitions indexed by
old and new state, summing over the added piece's state on each
transition. This uses polynomial size even with polynomial layer width.

Use these modules at each interpolation point. The nonzero test is for
the actual coefficient, after correcting all signs and imposing all
parities. Replace every complex rational equation by its two rational
coordinate equations, enabling both real columns of each complex
unknown together. All constants have polynomial bit length under the
bounds in Signs. Filling now applies.

## A composite theorem for fair division with exact quotas

There are $2n$ goods and $n$ agents. A preparation pairs up the goods
along edges of a fixed graph. It must use exactly $k$ distinguished
edges and obey given affine binary conditions on the edge indicators.
Assume at least one legal preparation exists. Valuations are
nonnegative and additive, with the value of each good affine on a
common parameter polytope $P$. The problem is

$$
 \forall x\in P\quad\forall\text{ legal preparations }\mathcal B
 \quad\exists\text{ an EFX assignment of }\mathcal B .
$$

No agent needs to know the assignment before the values and preparation
are revealed. The graph itself and its legality constraints stay fixed.

Suppose the agents are divided into $h$ lists. Within each list,
order them so that for every parameter the set of pairs acceptable
to an agent contains the set acceptable to the preceding agent.
Here a pair $e=\{g,g'\}$ is acceptable exactly when

$$
 v_i(g)+v_i(g')\ge v_i(f)\qquad\text{for every good }f .
$$

This follows from the two-good argument in [Geometry](Geometry.md).
Identical valuation types are one way to obtain such lists. More
generally it suffices that the **acceptable sets** nest as stated.
For affine valuations a proposed inclusion can be tested by asking
whether the earlier agent's weak inequalities and any one strict
failure for the later agent can hold together.

**Corollary.** For fixed $h$ and parameter dimension, under the
piece and cut bounds of the preceding section, the displayed
assertion has a polynomial size rational linear test. The pairing
graph need not be bipartite. Without the parity constraints the same
conclusion holds for a bipartite graph with a common-sign signing.

**Proof.** For a nonempty coalition $S$ let $F_S(x)$ consist of
the edges rejected by every member. Hall's criterion from Geometry
requires fewer than $t=n-|S|+1$ such pairs in each legal preparation.
Enlarge $S$ to the union of the prefixes ending at its last member
in each represented list. This leaves $F_S(x)$ unchanged and can
only decrease $t$. Thus at most $(n+1)^h$ prefix choices suffice,
independently of the number of preparations.

For such a coalition give each edge the weight

$$
 z^{[e\ \mathrm{distinguished}]}\,w^{[e\in F_S(x)]}.
$$

Apply the corrected matching sum of Signs, or the common-sign
determinant in the stated special case. Use interpolation at
$(n+1)^2$ positive integer pairs. Sum the coefficients at $z^k w^j$
over $j\ge t$. All have one sign, so the resulting scalar vanishes
precisely when there is no violating preparation for this coalition.
Weights use only the acceptance bits above. In fact the second factor
is $1+(w-1)\prod_{i\in S}(1-\delta_{ie})$, where $\delta_{ie}$
is the acceptance bit. Serial composition represents this product.

To test **zero** of a path sum, impose $Bu=e_t$ and $e_s^Tu=0$
in the switch construction. Stack these systems independently for
all the prefix coalitions with their targets concatenated. On the
generic part of $P$ the resulting span test is exactly the desired
one. Success of the allocation assertion is closed, being a finite
intersection over preparations of finite unions over assignments of
closed comparison sets. Consequently the earlier density argument
and Filling prove the claim over the entire domain. $\square$

Under the given structural bounds a preparation can be obtained
by checking the exact cost sum alone
and deleting unnecessary edges. For any realized values and any
legal preparation, ordinary matching between agents and pairs returns
an EFX assignment. Even when each of the two graph problems is simple,
their roles differ. The first chooses pairs of goods under global
restrictions. The second chooses agents for those pairs. Confusing
their quantifiers would lose the guarantee for every preparation.

### A sharp threshold with a changing assignment

Take $n=2m$ agents and a graph consisting of $m$ disjoint four-cycles
of goods. In each cycle put two adjacent gold goods and two adjacent
silver goods. Mark only the gold-gold edge distinguished. A local
pairing gives one pair of each pure color or two mixed pairs. Hence
a legal preparation at count $k$, for $0\le k\le m$, has $k$ pairs
of each pure color and $2(m-k)$ mixed pairs.

Let $s$ agents value each gold good at $x$ and each silver good at
$1-x$, for a common $x\in[0,1]$. The remaining agents value every
good at one. At $x=1$ exactly $2m-k$ pairs can serve the first group.
At $x=0$ the same number can serve them, with the opposite pure
color. At intermediate values every mixed pair and every pair of
the more valuable color serves them. Thus the exact threshold for
universal relabeling is

$$
                       s\le 2m-k .
$$

For $k>0$ and equality, no fixed assignment to a given preparation
works at both endpoints. Yet every such preparation works after
relabeling, and changing the exact quota can destroy that guarantee.
