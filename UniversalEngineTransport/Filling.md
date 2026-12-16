# Eliminating a universal quantifier by a polynomial filling

## The transfer

Let $P$ be a simple convex polytope of dimension $d\ge1$ in its affine
hull. Simple means exactly $d$ facets meet at every vertex. Let $C_i$
be finitely many closed polytopes in $P$, including possibly empty or
lower-dimensional ones. Give each a vector $a_i$ over a field $F$ in
a common space of dimension $r$ and fix a nonzero target $b$.
Some indices can be disabled. For every choice of the enabled set $S$
we will encode

$$
 \forall x\in P\quad b\in
 \operatorname{span}_F\{a_i:i\in S,\ x\in C_i\}.                 \tag{1}
$$

The coefficients expressing membership may depend on $x$. Even a
continuum of choices is allowed. For $a_i=b=1$ this asks if the
enabled regions cover. For incidence vectors it can ask for a
connection or a flow. Linear codes, interpolation and the matrix
constructions in [Applications](Applications.md) use the same statement.

**Theorem.** There is one finite linear span test over the **same field**
for (1). Each new column requires at most $d+1$ original indices to be
enabled. Its geometry uses only nonempty intersections of at most $d+1$
sets, counting facets as sets. With $m$ regions and $f$ facets, the
number of columns is at most

$$
 \binom{m+f}{d+1}\binom{r+d}{d+1},
$$

and the row count is at most $\binom{m+f}{d}\binom{r+d}{d+1}$.
The test can be made before $S$ is known. In dimension zero just keep
columns present at the point. A zero target needs no test.

This combines the span-program viewpoint of
[Karchmer and Wigderson](https://www.math.ias.edu/~avi/PUBLICATIONS/MYPAPERS/KW93/proc.pdf)
with homological coverage, as in the sensor problem of
[de Silva and Ghrist](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/ghristvin.pdf).
The issue here is that there may be exponentially many ways of spanning
the target and even infinitely many separating functionals. The proof
does not enumerate either family.

## Build the columns

Change basis so $b$ is the first coordinate vector. Put
$\lambda=(1,Y_2,\ldots,Y_r)$, a formal row, and $L_i=\lambda a_i$.
Work in the ordinary polynomial ring, even for a finite field.
No identification of polynomial functions on the field is needed.

Include the facets of $P$ as additional, always enabled regions, with
label $L=1$. The nerve $N$ has a vertex per region or facet and a
simplex for every nonempty intersection. Indices distinguish coincident
sets. Its facet-only subcomplex $D$ is the boundary complex of the
polar polytope, after translating an interior point to the origin in
the affine hull. Let $z$ be its oriented fundamental cycle. In dimension
one use the difference of the two endpoints. Fix coherent signs once.

For each oriented $d$-simplex $\sigma$ of $N$ (one orientation per
simplex), let $J_\sigma$ be the set of its nonfacet indices. Offer the
following vector-valued polynomials as columns

$$
 \partial[\sigma]\,
 \Big(\prod_{i\in J_\sigma}L_i\Big)Y^\alpha ,
 \qquad |\alpha|\le d+1-|J_\sigma|.                           \tag{2}
$$

Enable this whole list exactly when $J_\sigma\subseteq S$. Expand in
the basis of oriented $(d-1)$-simplices times monomials of total degree
at most $d+1$. The target is $z$ at degree zero with all other
coefficients zero. Counting simplices and monomials gives the bounds.

Equivalently, ask for a chain $c$ supported on enabled simplices with
$\partial c=z$. Require each coefficient to be a multiple of its label
product with the indicated bound on the remaining degree. All its
unknowns enter linearly.

## From a filling to coverage

Suppose (1) fails at some point. The success locus is closed, being
a finite union over spanning subfamilies of their closed intersections.
Thus there is a failure point $p$ in the relative interior of $P$.
Choose a functional $\lambda_0$ equal to one on $b$ and zero on all
enabled vectors at $p$. Evaluate (2) there. The resulting filling uses
only facets and enabled regions with $\lambda_0 a_i\ne0$. Their union
$U$ misses $p$.

Map the barycentric subdivision of their nerve into $U$. For each
nonempty simplex choose a point of its common intersection as the
image of the corresponding subdivision vertex. Extend affinely on
flags of nested simplices. The image of a flag belongs to every
region in its smallest simplex by convexity. On facet-only simplices
choose the barycenter of the corresponding face of $P$. On the
subdivided $D$ this is a homeomorphism onto $\partial P$, since the
face orders are reversed. Consequently the evaluated chain would
bound the fundamental class of $\partial P$ inside $P$ minus $p$.
Radial projection from $p$ onto $\partial P$ rules this out, using
reduced homology in dimension one. This proves sufficiency.

## From coverage to a bounded-degree filling

Cut $P$ along the defining hyperplanes of every region and take the
resulting polyhedral subdivision, including boundary faces. Each
region is a union of closed cells. For an interior cell $\tau$
(meaning one not contained in the boundary), apply (1) at a relative
interior point. Every region used at that point contains all of
$\tau$. Choose coefficients $q_{\tau i}$ supported on such enabled
regions with $\sum_i q_{\tau i}a_i=b$. Attach to $\tau$ the formal
zero-chain

$$
 u_\tau=\sum_i q_{\tau i} L_i[i].
$$

Its coefficients sum to one as a polynomial identity. For a boundary
cell use the vertex of any facet containing the cell, also of total
mass one.

In the barycentric subdivision a simplex is a flag
$\tau_0\subsetneq\cdots\subsetneq\tau_j$. Send it to the alternating
multilinear expansion of

$$
 [u_{\tau_0},\ldots,u_{\tau_j}] .
$$

This means choose one vertex from each formal sum and multiply the
coefficients. Repeated vertices give zero and permutations carry
their signs. Every chosen set contains $\tau_0$, so the image lies
in the nerve. Deleting a factor in the boundary sums its coefficients
to one. Hence the expansion commutes with boundary, including when
repetitions cancel. In degree $d$ every term has the required label
product, with no further polynomial multiplier needed.

The oriented sum of top simplices of $P$ now maps to a chain whose
boundary is supported on $D$. To check its sign and multiplicity,
send the boundary back to $\partial P$ by the face-barycenter map
above.
Both the original boundary flag and the image of that flag after
mapping back lie in the **union** of the facets containing $\tau_0$.
This union contracts by straight lines to any point of $\tau_0$.
On subflags the corresponding unions can only shrink. Thus the two
maps are homotopic. Explicitly, extend the homotopy one flag at a
time in order of increasing dimension, filling the boundary of each
flag times an interval in its contractible union. The boundary map
has degree one for the corresponding orientations. The complex $D$
has no $d$-simplices, so equality of top homology classes gives
equality of cycles. Choose the orientation of $z$ accordingly, or
rescale by the sign. This finishes necessity.

The subdivision establishes completeness. To verify a proposed
filling one only needs intersection points for the simplices actually
used, the degree conditions and the coefficient identity. There is
no need to describe the subdivision. Over the rationals, standard
basis selection and minors give polynomial bit lengths relative to
the expanded system and its coefficients. Rational polytopes have
rational intersection witnesses of polynomial bit length by the
same minor bounds on a basic feasible solution.

## A degree obstruction

Even a simplex can need degree $d+1$ in this construction. For
barycentric coordinates $x_0,\ldots,x_d$ use the $d+1$ regions where
$x_i$ is a largest coordinate. Give each two identical copies with
vectors $(0,1)$ and $(1,-1)$, and set $b=(1,0)$. The pair always
spans at a point of its region. All response labels have degree one.

Any filling must include a simplex with no facet vertices. To see
this, choose the barycenter $p$ of $P$. A simplex using a facet omits at least one of the $d+1$
types of response region, since all types together meet only at $p$.
It also lies in a subcomplex where all intersections can be mapped
away from $p$, as follows.

On every simplex having a nonempty proper set of response types
take the average of the corresponding vertices of $P$. These
vertices avoid the coordinates forced to zero by its facet indices.
Keep the face-barycenter choice on facet-only simplices. In a flag
omitting a type at its largest simplex, all averages involving
responses have zero in that coordinate. If the flag starts with
facets only, every chosen point lies in an initial facet. Either
way the affine image avoids $p$. This would contradict the boundary
argument for a filling using only simplices missing a type. Apply
this after any evaluation of the polynomial identity. Some coefficient
on a simplex with all $d+1$ types must therefore be nonzero. It
contains $d+1$ nonconstant factors, giving the degree lower bound
in the formal polynomial ring. This bound is specific to the product
requirement in (2).

## Independent parameters and quantifier order

If each column has a product of polytopes as its availability region,
eliminate one parameter polytope at a time. A new column's remaining
region is the intersection of the remaining regions of its required
indices. This stays a product. The theorem holds pointwise in the
other parameters, so iteration is exact. Alternatively, a product
of simple polytopes is simple and can be handled in one step. Shared
parameters must stay shared across every use. For homogeneous weak
tests on a nonnegative vector, normalization to a simplex is valid
when replacing a zero vector by any normalized one can only remove
available columns.

The same construction handles a stronger order of choices. Suppose
the required representation after a parameter is revealed must also
induce a **fixed linear output chosen before revelation**. Use columns
$(a_i,h_i)$ and ask to span $(b,y)$ with $y$ independent of $x$.
A first attempt would substitute $y$ into a change of basis,
making the new system nonlinear. The next theorem avoids this.

## All targets at once in finite characteristic

Over $\mathbb F_p$ put $q$ equal to the smallest power of $p$
at least $d+1$. In particular $q<p(d+1)$. Use $r$ formal variables
$X$ and write $\ell_v=X^Tv$. Use the same boundary columns as in
(2), replacing $L_i$ by $\ell_{a_i}$ and taking monomials of
degree **exactly** $q-|J_\sigma|$. Denote the resulting matrix by
$M$. It is independent of the target. Let $T$ be the linear map

$$
 Tv=z\sum_{j=1}^r v_j X_j^q .
$$

Then for every enabled set $S$, with $M_S$ restricted accordingly,

$$
 \bigcap_{x\in P}\operatorname{span}\{a_i:i\in S,\ x\in C_i\}
 =\{v: Tv\in\operatorname{im}M_S\}.                            \tag{3}
$$

Indeed, the homogeneous target $z\ell_v^q$ equals $Tv$ by Frobenius.
If $v$ fails somewhere, specialize $X$ to a separating functional
equal to one on $v$ and repeat the puncture proof. Conversely, for
$v\ne0$ use the first theorem with target $v$ in adapted coordinates.
Homogenize its polynomial identity to degree $q$ using the homogenizing
variable $\ell_v$. Every term with $j$ response factors acquires a
homogeneous multiplier of degree $q-j$ and keeps the prescribed
factors. Undo the coordinate change. Zero is automatic. This proves
(3). Equivalently, in the flag proof use $\ell_v$ as the common mass
including on boundary vertices and multiply top chains by
$\ell_v^{q-d-1}$.

There are $\binom{r+q-1}{q}$ monomials of degree $q$. For fixed
dimension and fixed prime the representation has polynomial size.
The matrix $T$ is injective. The whole subspace, its dimension, or
a restriction to an affine family of targets now follows by linear
elimination. For $(b,y)$ one simply imposes $M_S u=T(b,y)$ with
unknowns $u,y$. This preserves the order of choices.

## Removing simplicity and reducing dimension

For any compact full-dimensional polytope in its affine hull, take a
simplex of the same dimension containing it. Keep each original
availability set clipped to the original polytope. For each defining
facet give an entire always enabled basis of columns on the **closed
outer halfspace** intersected with the simplex. The test then holds
automatically outside and on the original boundary. In the interior
nothing changed. For each proposed target, success on the interior
extends to the boundary by closedness of the original success set.
This proves the equivalence for all targets, adding at most $r$ columns
per facet and using only $d+1$ simplex facets. For rational data a
bounding box in affine coordinates fits inside a rational simplex.

There is also an exact dimension reduction. Suppose all availability
tests on $P$ use only a linear image $Ax$. Replace $P$ by $AP$ and
use those same tests there. Every point of the image has a preimage
with exactly the same active columns, so both the universal property
and the whole intersection of attainable spaces agree. After this
step the dimension charged is the affine dimension of $AP$. A
projection can have many facets. Charge their description explicitly
if using the simplex construction on that image.

## Recovering a failure

A negative span test proves existence of a bad parameter. To recover
one without interpreting an arbitrary dual vector of the expanded
matrix, keep a full-dimensional closed search polytope where the test
fails. Take in turn the hyperplanes used in the region descriptions.
If one cuts the current interior, at least one of its two closed
pieces still fails, since they cover the current polytope. Use the
general polytope version to retain one failing piece. If it does not
cut the interior, keep the current polytope. After all hyperplanes
the interior has a constant set of active indices, and it contains a
failure by closedness of success. Thus any interior point works.
A separating functional for its original columns and the target
certifies the counterexample directly.

Each step adds at most one inequality, so in fixed dimension and over
the rationals this uses only polynomially many tests of polynomial
size. For a finite field the geometry remains rational and only the
span operations change fields. In the switch application one can
include all switch hyperplanes, so the reported interior point is
also a failure of the original predicate.
