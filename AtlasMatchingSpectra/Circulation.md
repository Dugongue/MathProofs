# From matching to a positive sum over closed walks

We give an alternative use of the exterior algebra. The surviving
objects will be balanced flows with distinct endpoints. This lets a
region have many exposed vertices, arbitrary internal crossing rank
and no useful common order. We will use just two properties of the
interior, its ability to absorb deletions and its cost after doing so.

## The transfer

Partition the two sides into corresponding blocks of equal sizes
$h_v$. Within each block designate a set of ordinary edges. All other
edges are special, including edges between blocks. Think of a special
edge from a row of $v$ to a column of $w$ as an arc $v\to w$, retaining
both endpoint identities. Loops and parallel arcs are allowed. Assume

* On the ordinary edges of a block the cost has the form
  $c_{ij}=a_i+b_j$ with integral potentials.
* Removing any $s\le\min(p,h_v)$ rows and as many columns leaves a
  perfect matching of ordinary edges. At size zero the empty
  matching suffices.

For red and blue costs there is a deterministic
$49^p\operatorname{poly}(n)$ procedure for the whole spectrum with
**at most $p$ special edges**, with witnesses. The number of blocks
and the size of every block are unrestricted. The first assumption
can be weakened to a common table of residual cost sets described
below. The second can be certified by cuts.

Put $c_0=\sum_i a_i+\sum_j b_j$ and give a special arc $e=ij$ weight
$w_e=c_{ij}-a_i-b_j$. Then every full matching has cost
$c_0+\sum_{e\text{ selected special}}w_e$. The selected arcs are
balanced at each block, since ordinary edges cover equal numbers on
the two sides. No two arcs share an original row or column. Conversely
any balanced set of at most $p$ arcs with distinct endpoints extends
to a full matching by the second assumption. The cardinality of a
flow, the number of its cycles and its weight are different quantities.
Only the cardinality enters the exponent here.

## Positive weights without tracking the visited vertices

Fix the arc count $j$ between one and $\min(p,n)$. In two independent
copies of a $2j$-dimensional space use the vectors
$v(s)=(1,s,\ldots,s^{2j-1})^T$ at distinct integer positions from
one to $2n$ for the original vertices. Write $v_1,v_2$ for the two
copies. Work in the even exterior algebra of their direct sum. For
a special arc with positions $r,c$ give it weight

$$
 W_e=z^{w_e}
 (v_1(r)\wedge v_1(c))\wedge(v_2(r)\wedge v_2(c)).
$$

Let $A$ be the matrix on blocks whose entries sum these weights on
the corresponding arcs. Put
$$
 D=\sum_{\ell=1}^{j}\operatorname{tr}(A^\ell),
 \qquad Z_j=\text{top exterior coordinate of }\sum_{q=1}^j D^q .
$$

In the top basis take all coordinates of the first copy before those
of the second. A term is an ordered list of rooted nonempty closed
walks. Total length below $j$ has insufficient grade. Larger totals
vanish. Any repeated endpoint gives zero. At exactly $j$ arcs with
distinct endpoints, moving the first-copy pairs together gives no
sign. The two Vandermonde determinants then have identical signs,
so their product is strictly positive. In particular even two walks
visiting the same block do no harm if their ports are distinct.

The union of the walks is balanced. Conversely every such nonempty
balanced set has a decomposition into directed cycles, by removing
a cycle at a time. It therefore occurs. The possible costs are
exactly $c_0+\operatorname{supp}(Z_j)$. Use $c_0$ for the empty
selection. Rootings, orderings and different decompositions all
contribute positively. There is no need for an inclusion-exclusion
over coincident blocks.

The arithmetic in [Straightening](Straightening.md) costs
$7^{2j}$ times a polynomial per multiplication in dimension $4j$.
The scalar costs may be negative, so use Laurent polynomials. The
potentials can be obtained, or inconsistency found, by propagating
from zero at one vertex of each ordinary connected component. Their
magnitudes are at most $2n$ for red and blue. All degrees encountered
are polynomially bounded. The exterior algebra kills products using
over $j$ arcs. Even expansion into walks gives at most
$2^{\operatorname{poly}(n)}$ terms, with products of polynomially many
polynomial-bit coordinates. Thus intermediate coefficients have
polynomial bit length. The number of algebra operations is polynomial
by ordinary matrix products and powering. Summing over $j$ gives the
claimed time.

For each requested cost delete special edges when possible without
losing feasibility. The final surviving special set is forced.
Complete the ordinary parts independently. The separate bound on
the number of special edges can be discharged, for example, by
maximizing their total over the fractional target slice, as in
[Algebra](Algebra.md).

## Certifying the blocks

In a block of side $h$ the deletion condition is equivalent to
$$
 |N(X)|\ \ge\ \min(h,|X|+p)
$$
for every nonempty row set $X$. For necessity delete
$s=\min(p,h-|X|)$ rows outside $X$ and as many neighbors of $X$ as
possible among $s$ column deletions. Hall's inequality gives the bound.
Conversely for any surviving nonempty $X$ the bound retains at least
$|X|$ neighbors after the deletions, proving sufficiency.

To test the inequalities, consider any row $i$ and column $j$ with
no ordinary edge between them. Minimize $|N(X)|-|X|$ with $i\in X$
and $j\notin N(X)$. Use a network from a source to rows with unit
capacities, from rows to ordinary neighbors with capacity $3h+1$,
and from columns to a sink with unit capacities. Force $i$ onto the
source side and $j$ onto the sink side by extra arcs of capacity
$3h+1$ in the respective directions. A minimum cut has value
$h+\min_X(|N(X)|-|X|)$ since a feasible finite choice costs at most
$2h$. Every nonempty set missing a neighbor is tested this way.
All minima must be at least $p$ after subtracting $h$. A complete
block needs no tests. Thus both hypotheses can be certified in
polynomial time.

For example a block of minimum degree at least $(h+p)/2$ on both
sides suffices. After deleting $s\le p$ pairs its minimum degree is
at least $(h-s)/2$, which gives Hall by testing small row sets and
then using the column degrees for larger sets. For sufficiently
large $h$ one can delete a whole diagonal from a complete block.
No two orders then satisfy the inversion condition for ordinary
edges. Indeed a missing diagonal entry in an interior row must be
forced by two inverted present edges, using the preceding or the
following row and an adjacent column on the corresponding side.
For explicitness, at a missing position $(i,j)$ with $1<i<h$, if
$j<h$ use $(i,j+1),(i+1,j)$, and otherwise use $(i,j-1),(i-1,j)$.
This uses the fact that there is just one hole per row and column.

## Passing from a strip to the full range

Use the two extreme assignments in [Geometry](Geometry.md). Work in
the original integer cost units and write $a,b$ for their costs.
Suppose the grouping hypothesis there holds with common period $P$
and lower and upper remainder bounds $R_L,R_H$ satisfying
$R_L+R_H\le b-a$. Suppose also that each of the two strips admits
its own partition as above, with at most $p$ special edges needed
by at least one witness at every attainable score in that strip.
Then **all** targets are decidable in $49^p\operatorname{poly}(n)$
time, assuming polynomial-time construction of the groups for witness
recovery. There is no bound on the number of special edges used in
the middle.

Indeed the positive walk sums give the two strips with witnesses.
The minimum in each residue must lie in the lower strip since
otherwise one group could be dropped. Likewise the maximum lies
in the upper strip. Starting at the recorded minimum and adding
groups towards the global maximum reaches at least $b-R_H$.
Working down from the recorded maximum reaches at most $a+R_L$.
These progressions meet or overlap, as they have the same residue.

A useful way to certify the load is to take the reduced costs from
an optimal assignment. If all special edges have reduced cost at
least $g>0$ and ordinary edges have reduced cost zero, any matching
in the lower strip uses at most $\lfloor R_L/g\rfloor$ special edges.
Use the negated objective at the upper end. More generally the
fractional bound can be imposed on a whole strip by two inequalities.
These tests address the load hypothesis. Grouping is a separate
hypothesis, as explained in Geometry.

## Offers and limits

For a block $v$, suppose that after any admissible equal-size port
deletions the exact internal cost set consists of the sum of the
remaining endpoint potentials plus the same finite set $D_v$.
Then the transfer works unchanged, adding the Minkowski sum of all
$D_v$ to the external result. This follows by independence after
fixing the ports. Use polynomially bounded integer offers for the
time bound, with local realization procedures for recovery. In
particular the construction composes with the support substitutions
in [Gluing](Gluing.md).

For a plain red and blue problem take the connected components of
the entire blue graph when each has equally many rows and columns.
If the deletion condition holds there for $p=k$, put all red edges
in the special set. The result is a deterministic
$49^k\operatorname{poly}(n)$ test, even with arbitrarily many
components and arbitrary red edges between or within them.
This includes $k$ up to a constant times $\log n$ in polynomial time.
Unbalanced components or failures of robust Hall can invalidate that
construction. A feasible flow in such a quotient might delete the
wrong ports for completion. A general reduction must deal with this
obstruction or replace the internal tests.
