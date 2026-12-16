# A paired moment problem and the dimension of its separators

Take the single-permutation model. In cyclic order the blue cycle
has vertices $u_0,v_0,u_1,v_1,\ldots,u_{N-1},v_{N-1}$ and the red
chords join $u_i$ to $v_{\pi(i)}$. Chords avoid blue edges. Fix a
positive red target $r\le N$. The target zero uses blue edges alone.

The method below has no width, rank or girth assumption. It transfers
the entire question to a convex polytope all of whose vertices have
the same number of nonzero coordinates. We determine the minimum
dimension for a class of geometric representations. This also explains
a difficulty in replacing the exterior algebra by a low-dimensional
universal covering argument.

## Two descriptions of the same vertices

Number the positions $0,\ldots,2N-1$ and choose strictly increasing
real numbers $t_i$, for example $t_i=i$. Let
$$
 a_i=(-1)^i(1,t_i,\ldots,t_i^{2r-2})^T,\qquad
 P_r=\{w\ge0:\ \sum_i w_i=1,\ \sum_i w_i a_i=0\}.
$$

**Theorem.** These statements are equivalent.

1. There is a perfect matching with exactly $r$ red edges.
2. Some vertex of $P_r$ has support closed under the chord pairing.
3. For some $r$ chords the row points and the column points
   on the moment curve $t\mapsto(t,t^2,\ldots,t^{2r-2})$ have
   intersecting convex hulls.
4. There is a nonzero polynomial of degree at most $2(N-r)$,
   nonnegative at all $2N$ nodes, vanishing at both ends of each
   of $N-r$ chords.

All four descriptions give the same choice of red chords, using the
**nonzeros** in the last one. Each working choice gives one vertex,
one intersection point for those hulls, and one positive ray of
polynomials for those zeros.

**Proof.** Deleting the endpoints of $r$ chosen red edges leaves
paths in the blue cycle. They have even order precisely when the
deleted endpoints alternate between rows and columns. Each such
path has a unique perfect matching. This proves the alternating test.

Any $2r-1$ columns $a_i$ are independent by Vandermonde. A vertex of
$P_r$ has at most $2r$ positive entries because a larger support
admits a nonzero perturbation preserving all equations and both signs
of a small perturbation preserve nonnegativity. Thus every vertex
has exactly $2r$ positive entries. Conversely a nonnegative dependence
on $2r$ columns is unique up to scaling, hence after normalization
gives a vertex. The coefficients of the dependence on the **unsigned**
columns alternate in their sorted order by the cofactor formula,
since all maximal Vandermonde minors in that order are positive.
Restoring the signs $(-1)^i$ permits a positive dependence exactly
when the selected endpoints alternate. The constant coordinate
forces half the mass on each side. Doubling the two sets of weights
gives the convex combination identity in statement 3, and conversely
any such identity has full support by independence.

For the dual description put $Q(t)=\prod_i(t-t_i)$. The kernel before
normalization consists exactly of vectors
$$
                 w_i=\frac{f(t_i)}{|Q'(t_i)|},
             \qquad \deg f\le 2(N-r).
$$
Indeed $Q'(t_i)$ has sign $(-1)^{i+1}$. The coefficient of
$t^{2N-1}$ in Lagrange interpolation of any polynomial $h$ of
degree at most $2N-2$ gives $\sum_i h(t_i)/Q'(t_i)=0$.
Apply this to $t^j f$ for $0\le j\le2r-2$. Evaluation is injective
on the stated polynomial space, whose dimension $2N-2r+1$ equals
the kernel dimension. Vanishing on $N-r$ pairs exhausts the root
budget. Thus the polynomial is determined up to scale and gives
the required vertex after normalization. This proves the theorem.

## A linear filling certificate for a negative answer

Now choose $t_i=i$. The polytope has dimension $d=2(N-r)$ and is
simple when $d>0$. Indeed the constant polynomial one gives an
all-positive point after normalization. At a vertex exactly $d$
coordinate inequalities are tight and their restrictions are
independent, since fixing those coordinates to zero gives just
one solution of the equalities. In particular each tight inequality
is a facet there. Ignore redundant inequalities. For $r=N$ the only
possible answer is affirmative.

Write $s_e(w)$ for the sum of the two coordinates on chord $e$.
A negative answer is equivalent to
$$
 \forall w\in P_r\quad
     |\{e:s_e(w)\ge\epsilon\}|\ge r+1                          \tag{1}
$$
with the single rational threshold
$$
 \epsilon=\frac{1}{(2N-1)!\,(2N)^{2N+2}} .
$$

To prove it, every vertex has at least $r$ occupied chords, with
equality precisely for a paired vertex. Every positive coordinate
at a vertex is at least $2N\epsilon$. In the dual description take
the polynomial with leading coefficient $1$ or $-1$ and the prescribed
integer zeros. Its nonzero absolute evaluations lie between one and
$(2N)^{2N}$, and $1\le |Q'(i)|\le(2N-1)!$. Normalization divides by a
sum bounded by $(2N)^{2N+1}$.
Every point is a convex combination of at most $d+1\le2N$ vertices
by affine dependence elimination. One coefficient is at least
$1/(2N)$. In the negative case each of at least $r+1$ occupied
chords of this vertex retains at least $\epsilon$ in the combination.
Conversely a paired vertex defeats (1).

Give chord $e$ a distinct integer $\xi_e$ and label
$a'_e=(1,\xi_e,\ldots,\xi_e^r)^T$. Choose a further distinct
integer for a target $b$ of the same form. By Vandermonde,
(1) asserts that at every point the available labels span $b$,
where the availability region is $s_e(w)\ge\epsilon$ in $P_r$.
This is exactly the universal span problem.

Here are the explicit columns, using the polynomial filling argument
of *Universal Engine · Transferring existence proofs across fields*.
Work over the rationals and choose coordinates with $b$ first basis
vector. Let $\lambda=(1,Y_1,\ldots,Y_r)$ be a formal functional.
Form the nerve of the availability regions together with the facets
of $P_r$. A simplex is a collection with nonempty common intersection.
Write $z$ for the oriented boundary cycle of the polar polytope, on
the facet vertices. For each oriented $d$-simplex $\sigma$, let
$J$ be its chord indices. Offer columns
$$
       \partial[\sigma]\ Y^\alpha
                  \prod_{e\in J}(\lambda a'_e),
             \qquad |\alpha|\le d+1-|J|.
$$
Expand in oriented faces and formal monomials. **The constant vector
$z$ lies in the span exactly for a negative answer.**

For sufficiency, if (1) fails then it fails at some interior point,
since success is closed. Specialize $\lambda$ to annihilate the active
labels there while keeping $\lambda b=1$. A proposed filling would
then use only sets missing that point. Map the subdivided nerve to
their union by assigning each simplex a common point and extending
affinely on nested flags. Choose face barycenters on the facet
subcomplex. This maps its subdivision homeomorphically to the
boundary of $P_r$. A filling there avoiding an interior point is
impossible by radial projection.

For necessity subdivide $P_r$ by all availability hyperplanes. On
each cell not contained in the boundary, write $b$ as a linear
combination of labels active throughout the cell, using its relative
interior. Replace each coefficient by its product with the corresponding
$\lambda a'_e$. These polynomial weights sum identically to one.
On a boundary cell choose a containing facet with weight one.
Map a flag of cells to the alternating multilinear combination of
simplices choosing one label or facet from each cell, using products
of weights. The smallest cell lies in every chosen set. Repeated
vertices give zero. This map commutes with boundary since each set
of weights has mass one. Applying it to the fundamental chain gives
precisely the allowed columns in top dimension. The boundary map
has degree one up to orientation. Indeed after the face-barycenter
map, each boundary flag and its image lie in the union of facets
containing the smallest cell. That union contracts to a point in the
cell, and these carriers shrink on subflags. Extend a homotopy to
the identity over flags in increasing dimension. The facet complex
has dimension $d-1$, so the resulting top cycle equals $z$ after
orienting consistently. This proves necessity.

There are at most $\binom{3N}{d+1}\binom{r+d+1}{d+1}$ columns.
This provides a linear certificate format with a polynomial bound
at fixed blue deficit. For middle targets the bound is exponential.
The fractional point from the constant polynomial alone says
nothing about the existence of a paired vertex.

## Why two natural dimension reductions stop

A failed alternating test on $2r$ endpoints is equivalent to
strictly separating their row and column point sets. In the moment
model the space of separating functionals on the signed columns
has dimension $2r-1$. Each chord imposes two strict linear
inequalities. We give bounds even allowing general convex constraints.

**One convex constraint per chord.** Suppose in a fixed permutation
each chord is assigned a convex set in $\mathbb R^D$ and exactly
the alternating selections of size $r$ have empty intersection.
For $r\ge4$ take $N=2r$ and $\pi(i)=i+2$ modulo $N$. All even
rows give an alternating selection. Remove the chord of any even
$i$ and insert that of $i+1$. In the gap from $v_{i-2}$ to $v_i$
there is now no selected row. Both columns are still selected.
Thus every deletion from the even selection extends to a failing
selection of size $r$. Its remaining $r-1$ constraints must intersect.
Helly's theorem now gives $D\ge r-1$.

**Separate endpoint points, independent of the permutation.** In
this model the $2N$ points must be fixed once for all simple chord
permutations on that cycle. Their selected row and column hulls must
intersect exactly for alternating selections of size $r$. On the same
sizes one needs dimension at least $2r-2$, attained by the moment
curve. Indeed take all even-indexed rows and all even-indexed columns.
They alternate. If one endpoint is removed it can be replaced by
an odd-indexed endpoint on the same side outside the vacated gap,
destroying alternation. Every such choice of endpoint sets is
realizable. Between any specified $r$ rows and $r$ columns, each
vertex has at most two forbidden blue partners, so the allowed
minimum degree is at least $r-2\ge r/2$. Hall gives a bijection,
and the same holds on the complements. Combining them gives a
simple chord permutation.

It follows that the two hulls on the even endpoints intersect but
become disjoint upon any one deletion. In dimension $D$, any such
intersection has a witness using at most $D+2$ points in total.
Take a vertex of the polytope equating the two convex combinations,
with one normalization per side and $D$ coordinate equations.
Therefore $2r\le D+2$. This argument concerns representations
using ordinary convex hulls. It gives no lower bound for algorithms
that change the representation or allow other kinds of proof.

## The boundary itself can be exponentially large on a negative instance

The preceding column count is an upper bound. In the displayed
filling format one can also prove an exponential **lower** bound
on the number of individual columns used, even with the best choice
of coefficients. The cycle $z$ has one nonzero facet-only simplex
for every vertex of $P_r$. Each column has at most one such boundary
face, since no $d+1$ facets intersect. There are at least
$\binom Nr$ vertices. Select the endpoints of any $r$ blue pairs
$u_i,v_i$ to get a distinct alternating support, without imposing
any chord pairing in the definition of $P_r$.

Take $N=4h+1$, $r=2h$ with $h\ge1$, and diametrically opposite
chords, namely $\pi(i)=i+2h$ modulo $N$. Every two chords cross.
For a selected chord in an alternating support, the number of
selected endpoints strictly inside its interval is even since its
endpoints have opposite sides. Each other selected chord would
contribute exactly one. This is impossible when $r$ is even.
Thus these are negative instances. Any filling in the stated
coordinate format requires at least $\binom{4h+1}{2h}$ columns.
The short parity proof shows why this is a lower bound on the
explicit representation only. It does not exclude implicit
descriptions of whole families of simplices.
