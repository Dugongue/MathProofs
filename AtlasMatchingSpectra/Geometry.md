# From fractional slices to arithmetic progressions

Let $P$ be the bipartite perfect matching polytope, let $c$ be
the red indicator and let the red counts of two extremal matchings
$L,H$ be $a,b$ respectively, with $a\le b$. Assume $P$ is nonempty.
The slice $P\cap\{x:c^Tx=k\}$ is nonempty throughout $[a,b]$.
Which of those slices have an integral point?

We give a deterministic polynomial-time solution for **all targets**
when the nonzero red changes of cycles alternating with either of
two chosen extrema are bounded after division by the lattice spacing.
Use supplied extremal matchings, or fix a deterministic tie-breaking
rule for ordinary minimum and maximum assignment and place the
promise on the matchings it returns.
The bound is fixed, while the graph, the lengths of these cycles,
the lattice spacing and the distances of the target from the extrema
can all grow. Intermediate matchings need no cycle bound relative
to one another.

More generally, it suffices to control a remainder after grouping
cycle changes of equal total value. This gives a transfer from
thin regions near the two supporting hyperplanes to the entire
projection. We also prove the transfer for zero-one polytopes
defined by totally unimodular matrices. The bounds need not hold
on unrestricted instances.

## A transfer with two fixed extrema

Consider any finite family with integer score $f$ and fixed
minimizer $L$ and maximizer $H$. Write $a=f(L)$ and $b=f(H)$.
For each member $X$, suppose the change from $L$ to $X$ is a
list of nonnegative integers of sum $f(X)-a$. Any sublist can
be realized by a member whose score is $a$ plus its sum. Suppose
also that the change from $X$ to $H$ has such a list, now starting
at $f(X)$. That is, the upper list sums to $b-f(X)$ and adding
any sublist sum to $f(X)$ gives an attainable score. Lists and
realizations for given endpoints should be available constructively.

Choose a positive integer $p$. Suppose in each list we can group
disjoint sublists of sum exactly $p$ so that the **total** of the
ungrouped entries is at most $R$. Empty lists and zero entries
are permitted.

**Projection theorem.** Obtain one witness for each attainable
score in the two strips
$$
                  [a,a+R],\qquad [b-R,b].
$$
If $b-a\le2R$ these already give the whole support.
For the progression conclusion assume $b-a>2R$.
In each residue modulo $p$ present in the lower strip, let
$l$ be its first score and $h$ its last score in the upper strip.
Both exist. The full support is the union of the progressions
$$
                       l,\ l+p,\ \ldots,\ h .
$$
One can recover witnesses throughout using only the stored witnesses
and the two extrema.

**Proof.** For any attainable score $f(X)$, retain the remainder
of the lower list and discard all groups. This gives a score of
the same residue in the lower strip. Taking all groups of the
upper list starting from $X$ gives a score of that residue in
the upper strip. Thus the two strips see exactly the same residues
and their recorded extremities are genuine global extremities
in each residue.

Start with the stored member of score $l$ and use its list to $H$.
The groups fill every step of size $p$ from $l$ through some score
at least $b-R$. To fill any remaining steps take the lower list
for the witness of score $h$. Retaining its remainder and adding groups
fills the progression from some score at most $a+R$ through $h$.
These two arguments give the claimed filling when the strips
are disjoint. $\square$

## Specialization to exact bipartite matching

For any perfect matching $X$, the symmetric difference with $L$
splits into disjoint alternating cycles. Reversing any subset
preserves perfect matching. Every change from $L$ is nonnegative
by optimality. The same argument with $H$ gives the upper list
by reversing the direction. These are precisely the independent
changes needed for the transfer.

First normalize the score. Label columns so that $L$ is diagonal.
Make each edge $ij$ an arc $i\to j$ of length
$w_{ij}=c_{ij}-c_{ii}$. Discard arcs between different strongly
connected components, since a permutation uses only directed cycles.
Every simple directed cycle changes $L$ to a matching with score
increase its length. Hence the gcd $g$ of cycle lengths in absolute
value is the gcd of all differences of red counts. Here length means
the sum of the labels, and zero lengths contribute zero to the gcd.

To find $g$, choose a root in each component and any directed paths
from that root, writing $d_i$ for their lengths. Take the gcd of
$$
                      w_{ij}+d_i-d_j
$$
in absolute value. The displayed numbers telescope on cycles.
Conversely each is a difference of two closed walk lengths by using
the same return path from $j$ to the root. Closed walks split into
simple cycles, proving equality. If $g=0$ all scores coincide.
Otherwise reject off-lattice targets and give each arc the integer
score $(w_{ij}+d_i-d_j)/g$. This realizes the normalized score
$(c^TX-a)/g$ on every matching. Use normalized units from now on.

**Bounded changes theorem.** Suppose each cycle alternating with
$L$ or $H$ has absolute normalized score change at most $D$, for
a fixed positive integer $D$. Put
$$
                 p=\operatorname{lcm}(1,\ldots,D),
       \qquad R=\sum_{j=1}^D(p-j).
$$
For entries equal to $j>0$, take groups of $p/j$ entries. At most
$p/j-1$ remain, of weight at most $p-j$. This proves the transfer
hypotheses with fixed parameters. For example $D=2$ gives period
two and strip width one. The whole argument also works with any
specified set of positive changes, using its least common multiple
and summing only over that set.

To solve a lower strip directly, reweight the integral arc scores
by shortest path potentials, adding a new source with zero arcs
to all vertices. No negative cycle exists by optimality. The new
scores are nonnegative integers and all matching sums are unchanged.
A matching in the strip uses at most $R$ strictly positive arcs.
For each possible choice of these arcs, require their use and allow
only zero arcs elsewhere. Ordinary bipartite matching on the remaining
vertices gives a witness if possible. Record the score, determined
entirely by the required arcs. Negating the scores and centering
on $H$ gives the upper strip. This takes $(|E|+1)^{O(R+1)}$ times
a polynomial in the bit length. One need only record residues
actually found. In the projection step, choosing a specified number
of groups means flipping their constituent cycles simultaneously.

The bounded changes theorem is a promise result. One can always
check the witnesses it produces. Inferring absence of a residue from
its absence near the minimum requires the grouping hypothesis or a
separate justification.

## Large remainders supported on few constraints

There is an alternative that avoids a bound on the numerical size
of the period or the strips. We give it in the more general setting
$$
 P=\{x\in[0,1]^m:Ax\le u\},
 \qquad f(x)=c^Tx ,
$$
where $A$ is totally unimodular and $u,c$ are integral. Assume $P$
is nonempty. Members are its integral points. Include the box rows
in $A$ from now on. Negating a row or adjoining unit rows preserves
total unimodularity. All vertices are integral by taking independent
tight rows and using their determinant $\pm 1$.

**Compatible changes are automatic.** Introduce slacks $s=u-Ax$.
Given two integral members including their slacks, let $v$ be their
difference in the kernel of $[A\ I]$. Split $v$ into integral kernel
vectors with entries $0,\pm1$, each sign agreeing with $v$ wherever
nonzero. Choose a nonzero real kernel vector with these sign
restrictions and minimum support under inclusion, using only
coordinates of the current difference. The kernel restricted to
that support has dimension one. Otherwise a motion in an independent
direction could be extended to the first coordinate vanishing
without changing any sign. For a minimal support, solve for all but
one coordinate by independent rows after setting that coordinate
to $1$ or $-1$. Cramer's rule and total unimodularity give the
required entries. Subtract and repeat until the difference vanishes.

Each sublist sum added to the first point stays coordinatewise
between the endpoints, including the slacks, hence is feasible.
There are at most $m$ vectors since each uses a changing original
coordinate and these change only once. A minimal support can be
found by dropping coordinates while feasible in the sign cone
intersected with the hyperplane of unit signed sum. These are
ordinary rational linear programs. For the two directions involving
extrema, the induced scores are nonnegative by optimality.

**Sparse remainders theorem.** Take integral optimal dual prices
$y^L,y^H\ge0$ for maximizing $-c^Tx,c^Tx$ respectively. They exist
by total unimodularity of the transposed system. The distances are
$$
 f(x)-a=(y^L)^T(u-Ax),\qquad b-f(x)=(y^H)^T(u-Ax).
$$
Fix $p>0$ integral and a constant $K$. Suppose the lower list from
$L$ to every $X$ has groups of sum $p$ leaving a remainder of score
at most $R_L$. Require that applying just this remainder to $L$
gives a member with at most $K$ slack rows of positive lower price.
Here a slack row has strictly positive slack. Require the analogous
property from $H$ downwards with $R_H$ and the upper prices. Assume
$$
                    R_L+R_H\le b-a .
$$
Then the full support, as a list of progressions with endpoint
witnesses, is obtainable in deterministic polynomial time for
fixed $K$. Assume the requisite prices are supplied or obtained by
linear programming. For witness recovery require polynomial-time
grouping on the lists used in reconstruction.

Indeed, enumerate choices of at most $K$ positively priced rows on
each side and their positive integral slacks, forcing all other
positively priced rows to be tight. For each row its possible slacks
lie in an interval of at most $2m+1$ integers around its right hand
side since the matrix entries have absolute value at most one.
Feasibility and an integral witness follow by linear programming
with the same rows, and the selected slacks determine the score.
This takes polynomial time even with binary-encoded right hand
sides and costs.

In each attainable residue, the minimum-score member can have
no lower group, since dropping it would preserve the residue and
decrease the score. Thus its entire list is a remainder and the
enumeration captures the minimum. The symmetric statement captures
the maximum. As before the groups from the recorded minimum to $H$
fill through at least $b-R_H$, and the groups from $L$ to the
recorded maximum fill down through at most $a+R_L$. These reach or
overlap. A query uses one of these two lists and the indicated number
of groups. No scan of an enormous residue space is needed.

The numerical strip argument also extends to this setting without
the separation assumption. If the strip width is a fixed $R$, at
most $R$ positively priced rows can be slack anywhere in that strip.

## Two families and a limit

**A connected brace with a long range.** Take $m\ge3$ disjoint
two-by-two complete bipartite blocks. Add two special vertices on
each side and all bipartite edges having at least one special
endpoint. In each ordinary block color the diagonal red and
everything else blue. This graph has the strict Hall bound
$|N(S)|\ge |S|+2$ for nonempty row sets of size at most the side
size minus two. A row set meeting the special rows reaches every
column. Otherwise its ordinary neighbors already number at least
$|S|$, and it also sees both special columns.

The range is $0$ to $2m$. Both next-to-extreme counts $1$ and
$2m-1$ are attainable. Use one diagonal edge in a block and send
the remaining row and column of that block to special vertices,
pairing the remaining special vertices directly. Use either all
ordinary blue pairs or all ordinary red pairs in the other blocks.
Thus the first gaps are one and the center recedes from both ends.
Yet every simple cycle avoiding the special vertices stays in one
block. A cycle meeting special vertices has at most four ordinary
segments, each inside one block. At most eight red edges can occur
on it, giving a constant change bound. The center is covered by
the projection theorem.

**Large spacing within a residue.** Let $p\ge3$ be odd. Use at
least two disjoint even cycles of length $2p$ and one of length
$2(p-1)$, alternating red and blue around each. Each component
contributes zero or its half-length, so the global lattice spacing
is one and the cycle bound grows. Use period $p$. Each list leaves
at most the short component as remainder, giving $R_L=R_H=p-1$.
On each component the reduced costs can be placed on one arc of
the contracted directed cycle. Integrate its arc lengths along
the path left after removing one arc to make all path lengths zero.
The remaining arc takes the entire score. These reduced costs are
prices on the lower bounds of the edge variables. Indeed the
potential terms cancel by the assignment equations, which are
always tight. This works from either end with signs reversed, so
$K=1$ suffices. Even the nonzero remainder grows without bound.

**Why interpolation alone does not finish the problem.** For
$s\ge3$ take $s$ disjoint alternating cycles of half-lengths
$2,4,8,\ldots,2^s$, and a final one of half-length $2^s+1$.
The lattice spacing is one and the fractional slice at $1$ is
nonempty, yet $1$ is impossible. More importantly, for every
period $p$ at least $s-1$ of the power-of-two components together
can form a remainder with no group of sum $p$. Among subsets of
those $s$ components at most one sums to $p$, by uniqueness of
binary expansion. Omit one of its components if such a subset
exists. Flip all the retained components from the minimum. Every
retained component must contribute a positive priced slack, for
any dual prices in the ordinary assignment formulation with box
bounds. Indeed flipping that component alone has positive cost,
and only its own slacks change. Thus $K\ge s-1$ for the natural
cycle lists in this formulation. The example is easy by splitting
components. It shows why a uniform bound on the parameters of this
transfer cannot be assumed from fractional feasibility.
