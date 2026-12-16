# Near-transversals in ternary extensions of Latin squares

A Latin square of order $n$ has $n$ rows, $n$ columns and $n$ symbols,
each symbol occurring once in every row and column. A partial transversal
is a set of cells with no repeated row, column or symbol. The target is
$n-1$ cells for every order. [Montgomery's large-order theorem](https://arxiv.org/abs/2310.19779)
gives this for all sufficiently large orders. We prove a result with
no size threshold and a prescribed projection, under structural
hypotheses. The unrestricted question remains open here.

## The theorem

Let $L$ have order $m$. In every cell $e=(i,j)$ put a block of order
three, with arbitrary offset $t_e$ in $F=\mathbb F_3$. The new square is

$$
 ((i,x),(j,y))\longmapsto (L(i,j),\,x+y+t_e),\qquad x,y\in F .
$$

It is Latin by first solving on the base and then in the fiber.
A **3-plex** $P$ consists of $3m$ distinct base cells, three on each
line, where lines mean rows, columns and symbol classes. It is connected
if one can move between any two of its cells by steps along these
lines within $P$. Define the ternary space

$$
 K=\{f:P\to F\mid \sum_{e\in v\cap P}f(e)=0
                  \text{ for each line }v\}.
$$

It contains the constant functions.

**Theorem.** Suppose $P$ is connected and $\dim_F K\le5$. For every
choice of the offsets and every prescribed cell $e_0\in P$ the extension
has a partial transversal of size $3m-1$ projecting once onto each cell
of $P-\{e_0\}$. The omitted row and column within the fibers over $e_0$
can be prescribed independently. If $\sum_{e\in P}t_e=0$, there is
even a full transversal projecting bijectively onto $P$.

The dimension limit can be replaced by either of two conditions. Put
$d=\dim K-1$. If $d>0$, let $\delta$ be the least number of lines on
which a nonconstant $f\in K$ is nonconstant. The same conclusions hold
whenever $3^d-1<2^\delta$. Alternatively they hold if the span of
the constants and the functions nonconstant on just three lines has
codimension at most three in $K$.

The projected problem has a useful binary precedent in the
[connected 2-plex construction](https://itsdavis.com/solved-conjectures/results/ryser-brualdi-stein/).
In a ternary fiber, permuting the three labels requires an offset
and a nonzero slope. Eliminating the offsets leaves a sum of signs
in a quotient space. Controlling this sum is the main issue.

## A linear interface for the choices

On each line $v$ number its three cells of $P$ arbitrarily by
$r_{ve}=0,1,2$. By a change of sign in the symbol coordinate,
the required equation at each cell is that its three incident labels
sum to $-t_e$. To make each line use all three labels its assignment
must be

$$
 b_v+a_v r_{ve},\qquad b_v\in F,\qquad a_v\in\{1,-1\}.
$$

Indeed these are the six permutations. Given a desired right hand
side $q\in F^P$, the offsets $b_v$ solve the equations with fixed
slopes if and only if

$$
 \sum_v a_v g_v(f)=\sum_{e\in P}q_e f(e)\quad(f\in K),\qquad
 g_v(f)=\sum_{e\in v\cap P} r_{ve}f(e).                  \tag{1}
$$

This follows by taking the annihilator of the span of the line
indicators. On constants each $g_v$ is zero. Hence $\sum q_e=0$ is
necessary. We prove it is sufficient under the theorem's hypotheses.
For the prescribed deletion take $q_e=-t_e$ except at $e_0$, where
we add $\sum_P t_e$. Discard that cell after solving. All other cells
have the correct labels and no repeats. Translating all row labels
by $u$, all column labels by $w$, and the negated symbol labels by
$-u-w$ preserves every equation. This realizes any prescribed missing
row and column in the indicated fibers. When the total offset vanishes
no deletion is needed.

The coordinate list $g(f)=(g_v(f))_v$ gives a linear code $C$ of
dimension $d$. In fact a triple of elements of $F$ summing to zero
is constant or contains all three values. Its corresponding $g_v$
is zero exactly in the first case. Connectivity now identifies the
kernel with the constants. Equation (1) asks that **every** linear
functional on $C$ have the form $x\mapsto\sum_v a_v x_v$ with all
$a_v$ nonzero.

We record three properties of this particular code.

1. On a given line with values $f_0,f_1,f_2$ we have
   $g_v(f)=f_1-f_2$. For $f,h\in K$,
   $g_v(f)g_v(h)=-\sum_{e\in v\cap P} f(e)h(e)$, by expansion.
   Summing over each of the three types of lines gives the **same**
   bilinear form $-\sum_P f(e)h(e)$. Summing over all types gives
   zero in $F$. Thus $C$ is self-orthogonal and every weight (number
   of nonzero coordinates) is a multiple of three.
2. For any list $f_1,\ldots,f_r$ in $K$, label a cell by its vector
   of values in $F^r$. The three labels on a line are either identical
   or the three distinct points of an affine line of direction
   $(g_v(f_1),\ldots,g_v(f_r))$. This follows by subtracting the
   second and third labels and using the zero sum.
3. For each point in $F^r$, count the nonconstant lines of each type
   whose three labels include that point. These three counts are
   congruent modulo three. Indeed each type partitions the same
   multiset of cell labels, and a constant line contributes three
   copies or none.

## Two restrictions on the words of weight three

Write $T$ for the support of a word of weight three. A projective
word means the pair of nonzero scalar multiples of one word.

**Lemma 1.** Distinct projective words of weight three have disjoint
supports.

An intersection of size one violates orthogonality. For equal supports
orthogonality forces proportionality, because three signs sum to zero
in $F$ only when all three are equal. Suppose two supports intersect
in two positions. The words span a plane on four coordinates. Every
nonzero word there has weight three by divisibility. The four
coordinate functionals on this plane are nonzero and have distinct
kernels, since a common kernel would give a word of weight at most two.
Hence the four active lines have four distinct directions in the
two-dimensional label space of property 2.

For each of the four positions there is a word supported on the other
three. Its weights within the three types are congruent modulo three
by property 1. Comparing two such omissions forces the omitted
positions to be of the same type. Indeed moving one unit from one
type to another changes the three residues by a permutation of
$(1,-1,0)$, which are not equal. Thus all four lines are of one type.
By property 3 every point they cover is covered at least three times.
On the three points of one of these lines the other lines must supply
at least six incidences. Each intersects it only once, a contradiction.

**Lemma 2.** If $T$ has one position of each type, the restriction of
every word to $T$ is proportional to the word supported on $T$.

Take the product with that word in property 1. The three individual
products are equal. The conclusion follows since every nonzero entry
is its own inverse. The only other distribution for $T$ is three
positions of one type, again by property 1.

## Removing the short words

Let $x_1,\ldots,x_s$ represent all projective words of weight three,
with disjoint supports $T_i$. They are independent. Delete all these
coordinates from the code, calling the image $C'$ and the projection
$\pi$. For a word outside their span subtract multiples of the $x_i$
so as to minimize its weight on each $T_i$. After multiplication
coordinatewise by $x_i$ on $T_i$ the three entries sum to zero by
orthogonality. They are constant or all distinct. The minimized
weight on that triple is therefore zero or two. If the projected
weight is $w$ and $j$ triples retain two entries, then

$$
 w+2j\ \text{is divisible by three and at least six}.         \tag{2}
$$

Indeed the minimized word still lies outside the span, which contains
every word of weight three.

We will show that all these short words can be removed at once
without losing more dimensions than their number.

**Lemma 3.** The kernel of $\pi$ is exactly the span of the $x_i$,
and every nonzero word of $C'$ has weight at least four.

Fix a minimized word $y$ as in (2). Restrict attention to the $j$
triples where its entries are nonzero somewhere, relabelling them
$T_1,\ldots,T_j$. For $j=0$ the claim follows from (2). Otherwise
each of these triples belongs to a single type by Lemma 2, and on
each triple the three ratios $y_v/(x_i)_v$ are distinct.

Lift $x_1,\ldots,x_j$ to cell functions in $K$. In the $j$-dimensional
label space the three lines indexed by $T_i$ are parallel to axis
$i$. In fact they coincide as geometric lines. To see this, project
onto axes $i,k$ with $i\ne k$. Only $T_i,T_k$ remain active.
At point $(a,b)$ the counts of the two parallel families are $u(b)$
and $v(a)$, respectively, where each function sums to three over its
argument. If their types differ, the third type has zero count, so
property 3 forces both functions to be zero modulo three. If the
types agree, $u(b)+v(a)=0$ modulo three for all $a,b$. Each is then
constant modulo three, and the only possible constant residues are
zero and one since three nonnegative entries sum to three. Both
must be zero. Thus all three lines in $T_i$ have one common
$k$-coordinate. Varying $k$ proves coincidence. For $j=1$ this
is automatic.

Call these geometric lines $D_1,\ldots,D_j$. The incidence graph
with one node per line and one per point on their union is a forest.
A simple cycle would walk between distinct points on successive
lines, taking a nonzero step in each of several different coordinate
directions exactly once. Such steps cannot sum to zero.

Append a final label function lifting $y$. The three lines over $D_i$
have last coordinates given by affine functions of its free coordinate,
with slopes $y_v/(x_i)_v$. These are distinct. Each of the $w$ active
positions outside the triples gives a vertical line over a single
point of $F^j$. All remaining positions are constant.

We claim that over each point of $D_i$ its three last coordinates
are either identical or all distinct. Three affine functions with
distinct slopes either meet at one common argument and give three
distinct values at both other arguments, or their three pairwise
intersections occur at distinct arguments. In the second case their
multiplicities at **every** argument are $2,1,0$ in some order.

Suppose some lines have this second behavior. In the subfamily of
just those lines, one meets the others in at most one distinct point.
Indeed, discard point nodes of degree one in its incidence forest.
Every remaining point node has degree at least two, so there is a
line node of degree at most one. Take a point on that line shared
by no other line of the second kind. At this point every vertical
line contributes equally to the three possible last coordinates.
Every triple of the first kind also contributes equally modulo three
within its type, either once each or three times at one value.
The remaining triple contributes $2,1,0$ in a single type, contradicting
property 3 in the enlarged label space. This proves the claim.

Each $D_i$ therefore supplies two points at which its triple
contributes one of each last coordinate. These $2j$ incidences
touch at least $j+1$ different points by the forest property.
At each such point the number of contributing triples plus vertical
lines is at least three. In fact their counts in the three types must
be congruent modulo three by property 3, and at least one is positive.
Hence

$$
 2j+w\ge3(j+1),\qquad w\ge j+3\ge4 .
$$

This rules out both an extra kernel vector and any smaller positive
projected weight, proving Lemma 3.

To represent a prescribed functional, first assign signs on each
$T_i$ realizing its value on $x_i$. Sums of three signs attain all
three residues. Subtracting their contribution leaves a functional
vanishing on the kernel of $\pi$, hence a functional on $C'$. It
suffices to realize the latter by signs on the remaining coordinates.

## Fourier bound and the last cases

For any ternary code $B$ of dimension $b$ and functional $\phi$,
choose independent uniform signs on all coordinates. The probability
that their dot product realizes $\phi$ on $B$ is

$$
 3^{-b}\sum_{x\in B}
       \omega^{-\phi(x)}(-1/2)^{\mathrm{wt}(x)},
       \qquad \omega=\exp(2\pi i/3).
$$

Indeed averaging the character of the difference over $B$ tests
whether that difference is zero. Each nonzero coordinate averages to
$(\omega+\omega^{-1})/2=-1/2$. The zero word contributes one to
the unnormalized sum. This already proves the distance criterion
by bounding the absolute values of all its other terms for $B=C$.

Pairing $x$ and $-x$ gives the multiplier $2$ or $-1$ on
$(-1/2)^{\mathrm{wt}(x)}$, according as $\phi(x)$ is zero or nonzero.

* If $s=0$ and $d\le4$, every nonzero weight is at least six and
  divisible by three. Even weights give pair contributions at least
  $-1/64$ and odd weights are at least nine. There are at most
  $(3^4-1)/2=40$ pairs, so the sum is positive.
* Whenever $d-s\le3$, use $C'$. Its dimension is $d-s$ by Lemma 3
  and every nonzero weight is at least four. Each pair contributes
  at least $-1/16$, using weight at least five in the odd case.
  There are at most 13 pairs, so again the sum is positive.

Together these cases include every $d\le4$ and prove all the stated
criteria.

## A family reaching the dimension bound

Let $m$ be odd and divisible by nine. Use the addition table of
$\mathbb Z/m\mathbb Z$ and choose the cells $(i,i+a)$ for
$a\in\{0,1,3\}$. Each of the three diagonals meets every symbol
once since doubling is invertible. The first two diagonals alone
connect the rows through shared columns, and all cells are reached.
Thus this is a connected 3-plex.

Write the three values of a kernel function in row $i$ as
$x_i,y_i,z_i$. Set $(Tf)_i=f_{i-1}$ and $2h=1$ modulo $m$.
After substituting $y=-x-z$ the column and symbol equations, the
latter indexed by symbol $2i$, are

$$
 (1-T)(x-(T+T^2)z)=0,\qquad
 (1-T^h)(x-(T^h+T^{2h})z)=0 .
$$

Both shifts generate the same cyclic group. Thus $x=(T+T^2)z+c$
for a constant $c$ and $(T^2-T^h)z$ must be constant. The last
condition prescribes one common increment of $z$ under the shift
$2-h$. This shift has three orbits since $2(2-h)=3$ modulo $m$.
Each has length $m/3$, divisible by three. Every increment in $F$
is consistent, with one freely chosen initial value per orbit.
The three initial values, common increment and $c$ give dimension
exactly five. The theorem therefore permits independent offsets
in all $m^2$ blocks even in this boundary case.

## Packing with prescribed block projections

For every odd $m$ divisible by three, every such extension of the
cyclic addition table of order $m$ has **$3m$ pairwise cell-disjoint
partial transversals of length $3m-1$**. Moreover, if the offsets
sum to zero on each triple of diagonals specified below, the square
has an orthogonal mate with these triple projections. The projection
requirement is essential to the interest of this example. Without it,
every offset choice already admits an orthogonal mate. Indeed each
single base diagonal is a transversal, and inside each block the
three parallel choices $y=x+c$ partition it into full transversals.
Combining these within a diagonal uses three cells per block.
The construction below uses one cell per visited block, and allows
the omitted block to be chosen anywhere in the triple.

Partition the base diagonals into triples with offsets
$3a,3a+1,3a+2$ for $0\le a<m/3$. Each is a connected 3-plex.
Translating columns and symbols reduces its kernel calculation to
offsets $0,1,2$. With the previous notation the two equations become

$$
 (1-T)(x-Tz)=0,\qquad (1-T^h)(x-T^h z)=0 .
$$

Thus $x=Tz+c$ and $(T-T^h)z$ is constant. The shift $1-h=h$
generates the group, so $z$ is determined by one starting value
and one increment. This gives dimension at most three.

For each triple choose one omitted block and one near-transversal
from the theorem. Apply all nine translations $(u,w)$ of the fiber
labels from the proof of (1). In every used block the selected
row-column pair visits all nine cells exactly once. Thus the nine
translates are disjoint. Different triples use disjoint blocks, giving
$9(m/3)=3m$ near-transversals. The unused cells are exactly the
chosen omitted blocks.

When the offset sums vanish, start with a full transversal on each
triple instead. The same translations give a partition into $3m$
full transversals. Assign one new symbol to each part. Every row
and column contains each new symbol once, and every combination
of old and new symbols occurs once, proving orthogonality.

[Cavenagh and Wanless](https://arxiv.org/abs/1609.03001) establish
that for every even order greater than four there are base squares
with a 3-plex and no transversal. Existence of a 3-plex alone does
not verify the connectivity and code hypotheses used here. The
argument leaves open both their removal and the treatment of
arbitrary Latin squares without a ternary block presentation.

## Arbitrary Latin blocks of order three

The linear interface also gives a theorem when **every** block may
be an independently chosen Latin square of order three on its
prescribed symbol fiber. Keep the connected 3-plex $P$. At its cell
$e$ write the condition on the three actual fiber labels $l_{ve}$ as

$$
\sum_{v\ni e} c_{ve}l_{ve}=q_e,\qquad c_{ve}\in\{1,-1\}.
$$

Indeed, the first row is a permutation of $F$, hence affine.
The other two rows are its two fixed-point-free translates in the
output alphabet, because the only derangements of three symbols are
the two nonidentity translations. The translation amounts as a
function of row index again form a permutation, hence are affine.

Replace $K$ by $K_c$ given by $\sum_{e\in v}c_{ve}f(e)=0$ on
every line of the plex and use
$g_v(f)=\sum_{e\in v}r_{ve}c_{ve}f(e)$.
The derivation of (1) is unchanged with these coefficients.
The image $C=g(K_c)$ is still self-orthogonal by property 1,
applied locally to the values $c_{ve}f(e)$, since $c_{ve}^2=1$.

**Block theorem.** If $\dim K_c\le3$ there is a partial transversal
of length $3m-1$ projecting onto distinct cells of $P$. This also
holds for dimension four unless $C$ contains two disjoint copies
of the ternary tetracode described below. In that exceptional case
we give an exact test for the specified projection with one deletion.

First, if $g$ has a nonzero kernel vector $h$ in $K_c$, the values
$c_{ve}h(e)$ on a line are a constant $s_v$. By connectivity no
$h(e)$ or $s_v$ vanishes. Multiply each equation by $h(e)$ and use
$s_v l_{ve}$ as the line label. This gives the original offset
problem after negating the symbol label. The ordinary kernel is
isomorphic to $K_c$ by multiplying functions by $h$, so the earlier
theorem applies. Henceforth $g$ is injective. Then $q$ specifies a
functional $\phi$ on $C$ by $\phi(g(f))=\sum_e q_e f(e)$.
Deleting a block $e$ permits replacing $\phi$ by
$\phi+t E_e$ for any $t\in F$, where $E_e(g(f))=f(e)$.
This is exact since the missing label on each of the three
affected lines is forced by the two labels already used.


A ternary tetracode here means a self-orthogonal plane supported
on four coordinates. Every nonzero vector on it has weight three
and the coordinate forms give all four projective directions, as
in Lemma 1. Any two distinct projective weight-three words with
overlapping supports generate such a plane by the first part of
that lemma. On those coordinates the plane is its own orthogonal
complement. Thus restriction of any word belongs to the plane,
and subtraction splits off a direct summand on disjoint coordinates.
Repeat until there is no such summand. On one plane the sums of
signed coordinate forms give exactly the eight nonzero functionals.
Up to signs and a choice of basis the forms are $X,Y,X+Y,X-Y$.
The last two signed terms give either sign of one basis vector,
so combining with the first two gives precisely the stated set.

We need a small general fact. On **any** self-orthogonal ternary
code of dimension at most three without a tetracode, signs realize
all functionals. The weight-three supports are disjoint. With none,
use the preceding Fourier bound for minimum weight six. Otherwise
remove the $s$ disjoint triples as before. If they span the code,
assigning signs on them suffices. If not, $s\le2$ and (2), which
uses only orthogonality and disjointness, rules out additional
kernel vectors. For $s=1$ the remaining dimension is at most two
and the minimum nonzero weight at least four, sufficient by Fourier.
For $s=2$ the remaining dimension is one and the minimum weight at
least two by (2). Two nonzero coordinates realize all residues.

If $C$ has no tetracode and dimension four, choose any $e$ with
$E_e\ne0$. Solve on $\ker E_e$ by the small fact. The error is a
multiple of $E_e$, which that deletion permits. In dimension at
most three without a tetracode we even get a full transversal.
If one plane splits off and the remaining code has dimension at
most three with no plane, choose $e$ with $E_e$ nonzero on the
plane. At most one value of $t$ is forbidden there, and the
remaining code accepts every functional.

More generally, whenever the residual dimension after splitting
off all planes is at most three, a deletion at a given $e$ works
exactly when **some** $t\in F$ makes $\phi+tE_e$ nonzero on every
split plane. This includes the exceptional two-plane case. It also
decides the projected problem for arbitrarily many such planes.
This test concerns only the specified plex and does not rule out
other projections when it fails.
