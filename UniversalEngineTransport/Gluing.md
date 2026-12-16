# Gluing exact cost sets across interfaces

Two operations on finite sets of nonnegative integers matter here.
Alternative choices take unions. Independent choices add their costs
by Minkowski sum, with $A+B=\{a+b:a\in A,\ b\in B\}$. The support of a
polynomial with nonnegative coefficients respects both operations,
turning polynomial addition into union and multiplication into Minkowski
sum. This permits changing local multiplicities before using a global
determinant. A different use of the same principle gives a complete
spectrum for a family of cubic braces where several global bounds grow
linearly.

## The replacement rule

A cell has finitely many ports, each carrying a symbol from a finite
alphabet. For each joint setting $s$ it offers a finite set $S(s)$ of
attainable costs. Join ports by requiring equality of their symbols.
Additional constraints can themselves be cells, offering cost zero on
allowed settings and the empty set elsewhere. A global solution chooses
consistent settings and one realization per cell. Costs add.

**Replacement theorem.** For each cell $v$ choose any nonnegative
polynomials $Q_{v,s}$ with supports $S_v(s)$. Then the full attainable
set is the support of

$$
 Z(z)=\sum_{\text{consistent settings }s}
                  \prod_v Q_{v,s|_v}(z).
$$

Indeed, each product gives the sum of the corresponding local sets and
there is no cancellation between products. The same proof with any ports
left open establishes substitution inside every larger network.

A witness requires no faith in the multiplicities. If the method for
taking the sum permits restricting a joined symbol to one value, fix
one symbol at a time while preserving the target coefficient. This costs
at most the sum of the alphabet sizes over the joins in additional
tests. Once the settings are fixed, prefix sums of local cost sets
split a target $k$ among $p$ cells in $O(p(k+1)^2)$ Boolean operations
using direct convolution and predecessors. It remains to realize the
local choices. A supplied realization or a local witness procedure
suffices.

## Four ports and a planar exterior

Consider a bipartite matching problem. A balanced cell has four
distinct terminal vertices labelled $1,2,3,4$ in that cyclic order
on an abstract disc, alternating between the two sides. Its internal
graph need not have a disc embedding. A setting $S$ is the set of
terminals used by exterior edges. Its cost set is the set of red counts
of matchings covering the remaining cell vertices exactly. Only

$$
 \varnothing,\quad 12,\quad 23,\quad 34,\quad 14,\quad 1234
$$

can have nonempty sets, by balance. Write $*$ for $1234$. Suppose the
exterior edges and ordinary vertices admit a supplied plane drawing
outside the mutually disjoint discs, respecting the labelled ports.
Several exterior edges may meet the same port.

**Planar substitution theorem.** Suppose the six cost sets in every
cell admit nonnegative integer polynomial representatives with
$Q_*\ne0$ and

$$
 Q_\varnothing Q_* = Q_{12}Q_{34}+Q_{14}Q_{23}.                 \tag{1}
$$

All attainable red counts are then determined by $N+1$ evaluations of
a plane bipartite matching determinant, where $N$ is the original side
size. This assumes the representatives are available. We give a direct
sufficient test and a class requiring no local matching oracle below.

Identity (1) is the four-vertex relation of
[graphical condensation](https://arxiv.org/abs/math/0304090).
Here it is imposed on representatives of the **sets**. To prove the
claim, replace each cell by the boundary four-cycle. Give its edge
$ij$ weight $Q_{\{1,2,3,4\}\setminus\{i,j\}}/Q_*$ and apply a common
factor $Q_*$ once for that cell. When all terminals are used externally
the internal matching is empty. When exactly two are used, the
remaining edge gives the required weight, or there is no matching.
When none is used the two opposite-edge products sum to
$Q_\varnothing$ after the common factor, by (1). Exterior red edges
have weight $z$ and blue edges weight one. The replacement rule proves
the assertion once the plane sum is evaluated.

For completeness, take each connected component separately, returning
zero for unequal sides. In a connected plane bipartite graph assign
signs to edges so that the product around a bounded face of boundary
length $2l$ is $(-1)^{l-1}$, counting boundary occurrences. Choose
a spanning tree in the dual rooted at the outside face. Fix all
non-tree signs arbitrarily and solve for each parent sign from the
leaves up. A bridge occurs twice on its face and does not affect the
constraint.

The product around a simple cycle of length $2h$ with $I$ strictly
interior vertices is $(-1)^{h-1+I}$. Indeed, multiply the bounded face
equations inside it. Each interior edge occurs twice, and Euler's
formula for the closed disc gives the exponent modulo two. On an
alternating cycle of two perfect matchings, $I$ is even because the
interior vertices are matched among themselves. The sign product
therefore cancels the permutation sign change $(-1)^{h-1}$. Decomposing
the difference of two matchings into such cycles proves that the
absolute determinant of the signed row-column matrix gives the desired
sum at every positive evaluation point. Parallel choices, if present,
add in the corresponding entry.

Take $z=1,\ldots,N+1$, where the denominators are positive. Multiply
by the common cell factors before interpolation. The polynomial has
degree at most $N$ by the original cost sets. If the reduced graph
has side size $n$ and $e$ exterior edges, the arithmetic cost with
expanded representatives is

$$
 O\big((N+1)(n^3+e+N)+(N+1)^2\big).
$$

Indeed the total lengths of the six coefficient lists per cell sum
to $O(N)$ over all cells. Interpolation at consecutive points uses
successive differences and basis conversion in quadratic time.
Polynomial coefficient bit lengths suffice for polynomial bit cost.
At each evaluation one can clear denominators by the product of all
$Q_*$ values. Its bit length is bounded by the sum of their bit
lengths. The expansion of any minor into at most $n!$ products bounds
the bit lengths for exact elimination using ratios of minors.
Successive differences grow by at most a factor two per order, and
the binomial basis has denominators dividing $N!$.

For witness recovery try deleting each exterior edge and keep the
deletion whenever feasibility survives. This preserves the drawing and
every local representative. The surviving edges occur in every
remaining solution. They fix all terminal settings, so the replacement
rule finishes recovery with at most $e$ additional determinant tests
for the deletion stage, each using the same interpolation bound.

### Recognizing usable cost sets

Suppose each of the six sets has the form

$$
 S_j=a_j+\{0,d,2d,\ldots,b_j d\}
$$

with a common positive step within the cell. If the three sums of
opposite sets in (1) are identical, the offsets and the sums of the
$b_j$ agree across the three pairs. Take

$$
 Q_j=2^{[j=\varnothing]} z^{a_j}(1+z^d)^{b_j}.
$$

These representatives satisfy (1) coefficient by coefficient. More
generally use any fixed list of primitive finite sets and express each
$S_j$ as a sum of copies of them. If the vector of combined
multiplicities is the same for the three pairs, take products of the
corresponding support polynomials, again doubling the empty setting.
This criterion allows sets with gaps.

For an explicit family put a complete $h$ by $h$ bipartite graph in
each disc. Choose $u$ nonterminal rows and $v$ nonterminal columns
with $u+v\le h-2$. Color their rectangle red. Independently color
all edges in any designated terminal rows red. All other edges are
blue. An allowed terminal deletion leaves side size $h'\ge h-2$.
The chosen $u$ rows can hit precisely $j$ of the chosen columns for
every $0\le j\le\min(u,v)$, since $h'-v\ge u$. Choose those images
first and complete by an arbitrary bijection. The surviving designated
terminal rows contribute a fixed offset. Thus every setting gives the
same interval shifted by this offset, and opposite offsets add to the
number of designated rows. The test applies and also gives local
witnesses directly.

For $h>2$ the true counting polynomials of these cells fail (1)
already at $z=1$, since $h!(h-2)!\ne2((h-1)!)^2$. The support change
is essential to this particular substitution. Both the number of
discs and the sizes of their complete bipartite interiors are
unrestricted. The exterior can itself have arbitrarily large grids.

## Two simultaneous scans of a single permutation

Here is a second transfer, from a matching question to a product of
two-state matrices. It gives the entire spectrum of the simultaneous
obstruction in *Finding a prefix order and testing the limits jointly*
and allows unequal private block sizes.

Let $m$ be odd and positive. Each $T_i$ is a string of $\ell_i$ distinct
private letters, with $\ell_i$ odd and positive. Use the cyclic word

$$
 U\,V\,T_1\cdots T_m\,U\,V\,T_m\cdots T_1 .
$$

Each string is written in its original internal order both times.
Consecutive positions give the blue cycle and equal letters give the
red chords. Write $L=\sum_i\ell_i$ and $N=L+2$. Rows and columns
alternate beginning with a row at the first $U$. Equal letters are
on opposite sides, since the special letters are $N$ positions apart
and the intervening complete private strings between two copies of
a block occur in pairs. The two separating $UV$ pairs prevent
adjacent copies of a private letter.

**Spectrum theorem.** Every odd count from one through $N$ occurs.
The even counts form $\{0,2,\ldots,E\}$, with $E$ given by a product
of $m$ two-state matrices over the maximum-plus semiring below.
In particular, when every private string has a common odd length $l$,

$$
 E=(m-1)l .
$$

For triples the only impossible red counts between zero and $3m+2$
are therefore $3m-1$ and $3m+1$. This settles all targets on that
family, including the central target $m+2$ where the earlier length,
switch-rank and prefix bounds grow linearly.

### The local calculation

Choose a bit per letter to indicate a selected red chord. A scan
has a state in $\{0,1\}$. At a selected row it must increase by one,
at a selected column decrease by one, and elsewhere stay fixed.
It must return to its initial value. Indeed, selected endpoints must
alternate between sides for the remaining blue paths to have even
orders, and then those paths have unique matchings. With no selected
letters there are two constant scans and two blue matchings. Thus
counting cyclic scans counts matchings exactly.

Scan the first private string sequence forwards and the second
**backwards**, so both encounter blocks $1,\ldots,m$ in that order.
The second state is the same original scan state on each gap, read
backwards. Reversing the traversal negates each increment and the
opposite colors of equal letters negate it a second time. Each block
therefore applies the same list of selected increments to the two
states in reverse orders. In particular the difference of the two
states is conserved at block boundaries.

Let $\epsilon_i=+$ for odd $i$ and $-$ for even $i$. These are the
first signs on the forward private blocks. For selected increments
to be legal they must alternate. If their number $j$ is odd the first
and last signs coincide, so both input states must coincide, and both
states switch. If $j>0$ is even the first and last signs differ, so
the two input states differ and each returns to its own value.
The empty subsequence fixes every state.

Write $a_i$ for the polynomial counting odd alternating subsequences
starting with $+$, and $b_i$ for those starting with $-$, using
weight $z^j$ for length $j$. Their supports are

$$
 \operatorname{supp}(a_i),\ \operatorname{supp}(b_i)
 =
 \begin{cases}
  \{1,3,\ldots,\ell_i\},\quad\{1,3,\ldots,\ell_i-2\}
      & \epsilon_i=+,\\
  \{1,3,\ldots,\ell_i-2\},\quad\{1,3,\ldots,\ell_i\}
      & \epsilon_i=- .
 \end{cases}
$$

An upper endpoint below one means the empty set. Contiguous segments
starting at the first or second position realize all listed lengths,
and only the first sign can start a full-length segment. Let $c_i$
count the empty subsequence and even alternating subsequences beginning
with $+$. Reversal inside the odd-length alternating string exchanges
the two starting signs on nonempty even subsequences, so the same
polynomial works for either unequal input.

For explicit coefficients, an odd $j$ gives
$\binom{(\ell_i+j)/2}{j}$ subsequences starting with $\epsilon_i$
and $\binom{(\ell_i+j)/2-1}{j}$ starting with the other sign.
For even $j$, the coefficient in $c_i$ is
$\binom{(\ell_i+j-1)/2}{j}$. Indeed the $j-1$ gaps between selected
positions must have even sizes. For odd $j$ the two outside gaps
must be both even or both odd according to the starting sign. For
positive even $j$ exactly one specified outside gap is odd. After
removing the compulsory odd units, distribute pairs of omitted
positions among the $j+1$ gaps. The empty choice has weight one.

The equal states $00,11$ have transition matrix $P_i$ below, with
input indexing rows. Each unequal state has scalar transition $c_i$.
Put

$$
 P_i=\begin{pmatrix}1&a_i\\ b_i&1\end{pmatrix},\qquad
 P=P_1\cdots P_m,\qquad C=\prod_i c_i .
$$

The full counting polynomial is

$$
 Z=\sum_{x,y=0}^1 P_{xy} + z^2P_{01} + 2zC.                 \tag{2}
$$

To check the boundary terms, write the paired inputs as $(h,k)$ and
outputs as $(h',k')$. The first $UV$ carries $k$ to $h$ by increments
$+,-$ on the chosen letters. The second carries $h'$ to $k'$ by
increments $-,+$. Choosing neither permits arbitrary equal inputs and
equal outputs. Choosing both forces input $00$ and output $11$.
Choosing just one forces a particular unequal state throughout,
one for each choice. This proves (2).
All coefficients together require $O(N^2)$ arithmetic operations by
Pascal's rule and elementary polynomial multiplication. A partial
product of degree at most $s$ times the next block of size $\ell_i$
costs $O((s+1)(\ell_i+1))$ operations. Integers have $O(N)$ bits
since for each fixed input each subset gives at most one scan.

### Reading off every attainable count

A path through $P$ with $j$ switches has degrees of parity $j$.
When feasible it realizes every degree from $j$ up to its maximum
in steps of two, by adding the odd progressions of its switches.
For every $0\le j\le m$ the path beginning at zero and switching on
the first $j$ blocks is feasible, since its state follows the
alternating first signs. Thus every possible minimum $j$ occurs.
Switching on all $m$ blocks gives the full odd progression from $m$
to $L$ in $P_{01}$. Its shifted copy in (2) reaches $L+2$. Together
these facts give all odd degrees.

Only the first term of (2) can contribute even degrees. Every even
minimum from zero through $m-1$ occurs, so a path achieving the
greatest even degree $E$ fills the rest of that parity progression.
To obtain $E$, replace each entry of $P_i$ by its greatest degree,
using $-\infty$ for zero. Multiply these matrices with maximum for
addition and ordinary addition for multiplication, taking
$-\infty+x=-\infty$. The larger diagonal entry of the result is
$E$, since exactly the even-switch paths finish where they began.
This costs $O(m)$ operations on integers of $O(\log(N+1))$ bits.
For equal lengths $l$, an even path switches at most $m-1$ times,
and switching on the first $m-1$ blocks attains $(m-1)l$.

A desired degree on a maximizing path is obtained by decreasing
individual switch lengths by twos. For smaller degrees use the
appropriate initial string of switches, and for $N$ choose all chords.
Reading the corresponding contiguous segments and filling the residual
blue paths gives a witness in $O(N)$ steps. The two-state product
depends on the paired traversal and the odd alternating blocks.
Arbitrary single permutations need not admit that structure.

## Scrambling a block while retaining the spectrum

The support argument persists far beyond the ordered strings. Let the
second copy of each private block permute its letters while preserving
the parity of each position within the block. Suppose each block has
a **common deletion sequence**. Starting with its two strings, delete
two letters adjacent in both current strings, in either relative
order, repeatedly until one letter remains. Suppose also that the
last block has minimum length $d=\min_i\ell_i$.

**Theorem.** All odd degrees through $N$ and all even degrees through
$L-d$ occur. If $d=3$, the only additional possible even degree is
$L-1$. It occurs precisely when block $1$ starts in its first string
with the letter ending its second string, or block $m$ ends in its
first string with the letter starting its second. Given the block
boundaries, recognition of the deletion condition and construction
of witnesses for the asserted degrees take linear time.

To recognize the condition, always delete any available pair.
All maximal deletion sequences end at the same length. This follows
by induction on length, comparing two possible first moves. Disjoint
deletions commute, giving a common continuation. If the pairs share
a letter, their union occupies three consecutive positions in each
string, with the shared letter in the middle. Either deletion leaves
the same pair of shorter strings up to renaming the one surviving
letter. For the time bound maintain predecessor and successor links
in both orders, indexed by letter, and a list of candidate common
adjacencies. A deletion creates at most two new adjacencies to check.
Stale entries are discarded once. A witness uses the appropriate
initial segment of each recorded deletion sequence.

Indeed the two scans still apply the same signed increments,
possibly permuted, so their difference is conserved. For an odd
number of selected increments each legal scan must switch. For
an even number each must stay because the net increment lies in
$\{-1,0,1\}$. A single special letter forces unequal states throughout,
hence no odd block selection. Both special letters force an odd
number of switches in the equal sector. Therefore an even red count
requires neither special letter.

In either string deleting two adjacent positions preserves alternation
and the first sign, as long as something remains. Each odd length from
one through $\ell_i$ thus occurs for a switch starting in the state
favored by $\epsilon_i$. In the second string the reversal preserves
the first sign of an odd alternating selection. Use the first $j$
blocks as before. Taking $j=m$ gives all odd counts from $m$ through
$L$, and selecting both special letters also gives $N$. Taking
$j=m-1$ gives the even counts from $m-1$ through $L-d$. Smaller
degrees follow by using just one letter in each switching block.

For $d=3$, an even degree above $L-3$ requires exactly one omitted
private letter and no special letters. In the exceptional block the
remaining even string must alternate in both orders. Thus the omitted
letter was at an end in each. The two starting signs before reversal
must be opposite, since the two states are equal and reversal flips
the starting sign of an even alternating string. So the omitted
letter must occupy opposite ends. If this happens in an interior
block, however, the full blocks on either side cannot both start in
their required states. Skipping one switch puts the subsequent full
blocks out of phase.

In block $1$ the starting sign must be opposite the favored sign
to align the subsequent full blocks. This means deleting its first
letter in the first string. In block $m$ the starting sign must agree
with the preceding full-block progression, so delete its last letter
in the first string. Each stated condition therefore suffices as well.
When $m=1$ there are no other blocks constraining the sign and either
choice works.

### A family with a large grid inside the obstruction

For any $p\ge2$ take $m=2p^2+1$, use ordinary triples in blocks
$2,\ldots,m$, and use $p^2$ ordered pairs followed by a singleton in
block $1$. Index the pairs by the cells of a $p$ by $p$ grid. Write
them in row order in the first string and column order in the second,
preserving the order within each pair and keeping the singleton last.
The pairs themselves give a common deletion sequence. Neither endpoint
condition holds, so the only missing degrees are $N-4$ and $N-2$.
Contracting the two copies of each pair to one vertex gives a grid
minor, since each pair is connected by blue and red edges and both
row and column adjacencies survive.

These are still cubic bipartite braces. A row set of size at most
$N-2$ in at least two runs has at least two extra blue neighbors.
For a nonempty single run, failure of the same expansion would give
an odd interval from its first to last neighboring blue column with
just one chord leaving. The shorter of this interval and its complement
has length at least three and at most $N$. It cannot contain both
copies of a special letter, which are $N$ apart. If it contains a
whole $UV$ pair then at least two chords leave. Otherwise it meets at
most one private string sequence and all its letters are distinct.

To compare with the earlier joint obstruction, take blue volume
$2(m-1)$ by using the first two positions in both copies of each
ordinary triple for blue edges, keeping the remaining chords red.

* These give $m-1$ disjoint directed two-cycles after red contraction.
  Any certificate charging at least one per cycle charges at least
  $m-1$ on this matching. With blue as the minimum-red optimum, all
  blue edges lie in one alternating component and each red chord is a
  positive loop after contraction. The charge is at least $N-2(m-1)$.
* Restrict the binary switch matrix to the ordinary triples. All
  crossing and interior indicators there are exactly those for nested
  triples, so the row-difference argument of *Exact counts by switching
  chord endpoints* gives rank at least $m-2$ at the displayed cut.
  Moving the cut changes the matrix by rank at most two.
* In the distance-two adjacency test of *Finding a prefix order and
  testing the limits jointly*, distinct ordinary triples still have
  unsigned interval differences $6|i-j|$ or $2N-6|i-j|$, both at
  least six. Within an ordinary triple at most one adjacency is
  possible. Only a bounded number of adjacencies to the outside can
  meet the ends of the two contiguous sequences of ordinary triples,
  since each requires endpoints at distance two. Hence there are
  at least $2(m-1)-O(1)$ components, forcing linearly many prefix
  blocks by the factor-three bound there.

Thus the three parameters still grow linearly in $N$. The paired
scan and the common deletions exploit information inside a region
whose grid minor can be arbitrarily large.
