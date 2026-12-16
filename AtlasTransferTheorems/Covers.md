# Berge–Fulkerson covers across a pentagon

A Berge–Fulkerson cover is a list of six perfect matchings using
each edge twice. Equivalently, label every edge by a two-element
subset of six colors so that at each vertex the three labels
partition the colors. This convention permits repeated matchings.

Take a cubic graph fragment $H$ with five numbered dangling edges
called ports. A cover of $H$ satisfies the local rule at each vertex,
including its incident ports. A pentagon cap joins the five ports to
distinct vertices of a new cycle of length five. Its order is the
undirected cycle $P$ on the port names. There are twelve orders.

**Theorem.** Suppose $H$ has a cover, but the graph obtained with
the order $P$ has none. Every other order extends at least
$4/37$ of the labeled covers of $H$. More precisely the full matrix
of boundary counts has rank at most two, with a nonnegative
decomposition determined by just five numbers. Under small cap
hypotheses there are at most four support patterns up to symmetry.

The point is to count before forgetting the colors. Splitting the
six colors into two triples gives two independent coloring problems
once their edge multiplicities have been fixed. A forbidden cap
then constrains each product in a sum of nonnegative products.

The unrestricted conjecture for finite bridgeless cubic graphs
remains open here. For background, [Máčajová, Mazzuoccolo and
Tabarelli](https://iris.unimore.it/handle/11380/1411494) study sets
of boundary types on separating five-edge cuts. [Hongmin Li's
preprint announcement](https://rstation.ai/r/math/posts/11) reports
a further restriction using compatibility of switches. The argument
below is independent of those classifications. It treats a specified
pentagon obstruction and retains multiplicities.

## Boundary data

The number of vertices of $H$ is odd by summing degrees. Each color
therefore occurs on an odd number of ports. The ten occurrences
have one of two distributions.

* One color occurs five times and five colors once. Call this type $W$.
* Two colors occur three times and four once. For the two frequent
  colors record the pairs $e,f$ of ports **missed** by each. Each
  port needs as many singleton colors as its multiplicity in $e,f$.

Hence an unordered pair of edges of $K_5$, allowing repetition,
specifies the second type up to color permutation. Gluing two
fragments works precisely when they share a type, since a single
color permutation on one side can align the port labels.

Type $W$ always extends across a pentagon. Each singleton color
matches the four remaining vertices along the cycle and these five
near-perfect matchings use each cycle edge twice by symmetry. A
second type extends exactly when $e,f\in P$. Necessity follows
because each frequent color must join its two missed vertices.
For sufficiency, group each frequent color with one singleton at
each of its missed vertices. For adjacent missed vertices the edge
between them and the two near-perfect matchings of the singletons
partition the five cycle edges, as seen by traversing the cycle.
Both groups together give the result. All these extensions are
unique for a fixed labeled boundary.

For ordered $e,f$ let $Z_{ef}$ be the number of covers with one
specified labeled boundary of that type. Any specification gives
the same number by permutation of the six colors. In particular
$Z_{ef}=Z_{fe}$. In the situation of the theorem, type $W$ is
absent and $Z_{ef}=0$ for every $e,f\in P$.

## A product formula

In specifying the boundary for $Z_{ef}$, use colors $1,2,3$ for
the group missing $e$ and $4,5,6$ for the group missing $f$.
In each group, the first color misses the given pair and the
other two colors take its two ports in a fixed order.

Prescribe an edge multiplicity $b$ with values $0,1,2$, equal
to one on every port and with incident sum three at every vertex.
Let $F_b(e)$ count assignments of subsets of the first three colors
of the prescribed sizes, using each color once at every vertex
and realizing the specified first-group boundary for $e$.
The second group has the same rule after renaming. Then
$$
                    Z_{ef}=\sum_b F_b(e)F_{2-b}(f).
$$
Indeed every cover determines $b$, and its two assignments combine
freely. No factor is charged for an edge of multiplicity two since
an edge receives a set of colors.

**Switch lemma.** In the graph on ports with edges $e$ for which
$F_b(e)>0$, every nonisolated vertex has degree at least two.
If the support is nonempty and lies in a five-cycle $D$, then
$F_b$ is constant and positive on $D$.

To prove this let $e=ij$. Follow the alternating path of the
frequent color and the singleton at $i$, starting at $i$.
Their symmetric difference has degrees zero or two internally,
and its four terminal ports are all except $j$. Thus the path
ends at a port $k$ outside $ij$. Interchanging these two colors
on it gives the pair $kj$, retaining the singleton at $j$.
This proves the degree claim at $j$, and either endpoint can
play that role. Within a cycle the alternative neighbor is forced.
The switch is a bijection with inverse starting at $k$, keeping
the singleton color at $j$ fixed in both specifications. Renaming
the two singletons does not change the counts. This proves equality
around the cycle.

## Five coefficients determine the count matrix

Let $D=K_5\setminus P$, also a five-cycle. Write $u$ for its
indicator vector on the ten port pairs. In each nonzero product
of the displayed sum at least one factor has support in $D$.
Otherwise some entry indexed by two edges of $P$ is positive.
The switch lemma makes this factor a multiple of $u$. Collect
the products and average with the transpose. For some nonnegative
vector $v$ this gives
$$
                       Z=uv^T+vu^T .
$$

Number ports modulo five around $D$. Put $d_i=\{i,i+1\}$,
$s_i=\{i-1,i+1\}$ and $x_i=v(d_i)=Z_{d_i d_i}/2$.
The remaining coordinates satisfy
$$
                      v(s_i)=x_{i+1}+x_{i-2}.
$$

For the proof, consider the four ports other than $i$. Their
three partitions into pairs consist of two edges of $D$, two of
$P$, or the mixed pair consisting of $s_i$ and the middle edge
of the path $D-i$. The first partition is $d_{i+1},d_{i-2}$.
For a cover with disjoint missed pairs, the two frequent colors
differ at exactly these four ports. Switch them on the alternating
path beginning at a fixed one of the four ports. If it ends at
the other port missing the same color, the result has type $W$.
Otherwise the switch changes the partition to one of the other
two. Type $W$ and the two-$P$ partition are forbidden. Thus the
switch bijects the two-$D$ and mixed types. Its inverse uses the
same two frequent colors and the same starting port. The two
types have equal numbers of boundary labelings, so their $Z$
entries agree. Substitution gives the identity.

Let $T_i$ be the three edges of the triangle on $i,i+1,i+3$.
These are three consecutive vertices in the order $P$. The last
identity says exactly that
$$
 v=\sum_i x_i\mathbf1_{T_i},\qquad
 Z=\sum_i x_i\bigl(u\mathbf1_{T_i}^T+\mathbf1_{T_i}u^T\bigr).
$$
The five coefficients are nonnegative half-integers. At least
one is positive by the existence of a cover.

## The fraction that a new order extends

In a sum over **ordered** port pairs $e,f$, multiply $Z_{ef}$
by $w(e,f)$ equal to $90$ for equal pairs, $180$ for pairs
meeting once and $360$ for disjoint pairs. Indeed the equal case
has $\binom62$ choices of frequent colors and $\binom42$ ways
to place singletons. The other cases have $6\cdot5$ choices of
frequent colors and respectively $4!/2$ or $4!$ ways to place
singletons. Their types occur twice in the ordered sum.

Each triangle contributes, per unit of $x_i$, a total of
$$
 2\sum_{e\in D,\ f\in T_i} w(e,f)
 =2\bigl((90+2\cdot180+2\cdot360)+2(4\cdot180+360)\bigr)
 =6660 .
$$
Here the triangle has one edge in $D$ and two outside it.
In particular the number of labeled covers of a fragment that
fails even one pentagon order must be divisible by $37$, since
$6660/2=90\cdot37$. Divisibility here is a necessary condition
on the uncapped fragment.

There is a further lower bound when the fragment admits ordinary
proper three-edge-colorings, counted with labeled colors. Their
number $B$ satisfies $B=30q$ with $q$ the common value of
$F_{\mathbf1}$ on $D$. Indeed the product with $b=\mathbf1$
uses this same factor twice, so if it is nonzero the switch lemma
forces precisely that support. There are five missed pairs and
six ways to assign the three colors. Hence $2x_i\ge q^2$ for
every $i$. In fact $2x_i\equiv q^2\pmod 2$, since all other
products on the diagonal occur in pairs under $b\leftrightarrow2-b$.
Thus a positive $B$ forces all five coefficients to be positive
and at least $(37/2)B^2$ labeled six-color covers in total.

For an order $P'\ne P$ the contribution to the number of covers
it extends is exactly
$$
               2\sum_{e\in D\cap P',\ f\in T_i\cap P'} w(e,f).
$$
The second index set is nonempty, since three vertices cannot
be independent in a five-cycle. The first has at least two edges,
since a single edge replacement cannot preserve every degree.
When it has exactly two they are disjoint. Indeed, replacing two
incident edges would have to restore the two incidences at their
common vertex and one at each other endpoint, forcing the same
two edges. For any fixed $f$, two disjoint edges give weight
at least $360$ in total. Either both have weight at least $180$,
or one equals $f$ and the other has weight $360$. Three or more
edges give at least $90+2\cdot180$. Thus every triangle contributes
at least $720$ and the ratio is at least $720/6660=4/37$.

## Four necessary patterns at a minimal pentagon obstruction

Assume that each of the following smaller closures admits a cover.

1. Join two ports directly and terminate the remaining three at
   a single new vertex, for every choice of the two.
2. Terminate the ports on a three-vertex path, two at each end
   and one at the middle vertex, for every such placement.

Let $I=\{i:x_i>0\}$ and $U=\bigcup_{i\in I}T_i$ as a set of port
pairs. The supports determined above are exactly the unordered
types with one missing pair in $D$ and the other in $U$.

Every three ports span an edge of $U$. Indeed close the other
two by a direct join. Each frequent color occurs exactly once
at the new vertex and thus on both directly joined ports. Its
missed pair lies in the specified three. Consequently $U$ cannot
be one triangle or two triangles sharing an edge. In the latter
case the two private vertices and the unused vertex are independent.
If two triangles share only one vertex, place that vertex at the
middle of the path closure and the two private pairs at opposite
ends. Each frequent color occurs on at most one port at each end.
It must therefore use the middle port and one at each end, so
its missed pair crosses between the two ends. No such pair lies
in $U$, a contradiction. This proves $|I|\ge3$.

Thus up to pentagon symmetry the missing indices are empty, a
singleton, an adjacent pair or a nonadjacent pair. This gives
four necessary patterns without assuming any is realizable.

To see when the closure assumptions apply, suppose a smallest
counterexample among loopless bridgeless cubic graphs contains
a separating five-edge cut with one side a pentagon and the
other side $H$ connected and internally bridgeless. Each smaller
closure is cubic and bridgeless. Every new edge lies on a cycle
using the connectivity of $H$ and the attachment of each branch
of the cap to $H$. Thus minimality gives the two assumptions
and also a cover of $H$ by restriction.

## A gluing consequence beyond cycle caps

Under the two closure assumptions, if another covered fragment
$J$ cannot be glued to $H$, its labeled boundary counts must be
a **single positive integer multiple** of those of the pentagon
$P$. To see this, use the product formula
for $J$, retaining type $W$ separately. In any nonzero product
both factor supports meet $U$. Indeed the complement of $U$
contains no triangle since every triple spans an edge of $U$.
It has at most three edges. At most two edges of $D$ are absent,
and an edge $s_i$ is absent only if both indices $i+1,i-2$
are absent from $I$. The five unordered index pairs of that form
are distinct. A graph with at most three edges and no triangle
cannot satisfy the switch lemma's degree condition unless empty.

If either factor meets $D$, the other meets $U$ and the fragments
glue. Thus both factors are supported on $P$ and are constant
positive there. At least one such product exists. If $J$ initially
has only a type $W$ cover, switching the five-port color with a
singleton on a path joining two of their four differing ports
gives disjoint missed pairs. Therefore every pair of edges in $P$
is realized in $J$, and no second type outside this list occurs.
Each nonzero product is constant on $P\times P$, so the number
of covers per labeled boundary there is some fixed $c>0$.
Finally, from disjoint missed pairs in $P$, switching the two
frequent colors as before must give $W$, since both alternative
partitions use an edge of $D$.

Fix the unique port where these two frequent colors coincide
and a starting port elsewhere. On the $W$ side use the color
occurring everywhere and the singleton at the fixed port.
Switching from the same starting port is inverse to the preceding
operation. Indeed the resulting partition is forced to be the
unique pair of disjoint edges of $P$ avoiding the fixed port.
Both types have $720$ labeled boundaries. Therefore each labeled
$W$ boundary also has count $c$. Since a pentagon extends each
of its allowed labeled boundaries uniquely, replacing $J$ by $P$
in **any** gluing divides the number of labeled covers by $c$.

The conclusions address the boundary of a potential obstruction.
They do not show that a fragment with these forced multiplicities
is impossible, or settle graphs without a separating pentagon.
