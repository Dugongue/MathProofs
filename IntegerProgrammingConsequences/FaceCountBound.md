# Deterministic integer programming with a bound in terms of the face count

This addendum to [Deterministic mixed-integer programming](DeterministicMixedInteger.md) uses its projected moment recurrence, Gaussian cutoff and lattice search. Numbered references below refer to that proof, which builds on the [Letwin–Reis–Rothvoss integer programming preprint](https://hexagonmath.org/2612.01564v1).

For a bounded rational polytope $P$ given by inequalities, let $f(P)$ be its total number of nonempty faces, including $P$ itself. The same method gives a further bound. For any rational affine image $K$ of $P$ in $\mathbb R^n$, deciding if $K$ meets a given full rational lattice, finding a point, and optimizing a rational linear objective on the lattice points take deterministic time

$$
2^{O(n)}\operatorname{poly}(L,f(P)).
$$

The exponent uses the dimension of the image ambient space, independent of the lift dimension. The number of faces need not be provided. In particular the integer program can have arbitrarily many inequalities when the polytope has at most $2^{O(n)}$ faces and the remaining dependence on input length is polynomial.

Here are the required changes. Enumerate faces of a bounded polyhedron by beginning with the whole polyhedron and intersecting each face with the supporting equality of each input row. For each nonempty result determine the full set of tight rows by linear programming, and process a tight set only on its first appearance. Every face occurs because it is the intersection of its tight equalities with the polyhedron. All vertices are obtained as zero-dimensional faces. The rest of Section 1 works in time $2^{O(d+D)}\operatorname{poly}(L,f(P))$ since the number of entries uses the face count, and the recurrence depth uses only the dimension of the image and the degree. Image vertices have polynomial bit length by rational minors, even when the list of vertices is long.

An affine section of $P$ has at most $f(P)$ faces. Indeed every face of the section is obtained by intersecting it with a face of $P$ by considering tight rows. An image has at most as many faces as its lift by the inverse-image correspondence used above. Adding $h$ inequalities multiplies the face count by at most $2^h$, since each resulting face is specified by an old face and a subset of the new rows made tight, together with the new inequalities. These bounds handle the affine sections, projections and objective or witness searches. Each node can be described afresh from the original data and the current equations, without storing descriptions derived from earlier moment integrations.

One complication is that the multiplier variables of (3) might give a lift with too many faces. Instead work with the current full-dimensional image body $B$ in coordinates $(y,x)$, after the inner-ball test. For its face $F$ use the variables

$$
(y,x)\in F,\qquad (a,b)\in N_B(F),\qquad b=G(z-x),
$$

where $N_B(F)$ is the cone of linear functionals maximized throughout $F$. This describes the same region. At fixed $y$, the normal cone to the fiber at a relative interior point of $F$ is the projection to the $x$-component of the normal cone of $B$, by restricting a facet description to that fiber. The same orthogonality and null-overlap arguments apply. Both $F$ and $N_B(F)$ have at most $f(P)$ faces, the latter by the correspondence with faces of $B$ containing $F$. One may write $F$ by the affine equations of its span and the facet inequalities of $B$, and $N_B(F)$ by comparisons with the vertices of $B$. All this data is available from the face enumeration. Each row has polynomial bit length using minors of the original image vertices.

The product of $F$ and its normal cone has at most $f(P)^2$ nonempty faces. Free additional variables and linear equations do not increase this bound. Use the cutoff of Section 2 with $N=n+1+\lceil\log_2(1/\varepsilon)\rceil$, adding only $O(n)$ inequalities. Bound $a$ in a coordinate box of polynomial bit length by the small-solution bound for the feasible linear system at fixed bounded $b$. To see uniformity even when $b$ is real, split $a$ into positive and negative parts and take a vertex of the resulting feasible pointed polyhedron. Each basic value is linear in the entries of $b$ with coefficients bounded by rational minors in $O(n)$ variables. Thus the cutoff gives a bounded lift with at most $2^{O(n)}f(P)^2$ faces. Applying the projected moment algorithm proves the claimed dependence throughout the recursion.

If $B$ has ambient dimension below $n$ at some node, these arguments use the intrinsic coordinates of that node as in Section 3. In particular all newly introduced coordinate bounds use $O(n)$ inequalities even for large input lifts. The proof does not require exact volume computation efficiently in arbitrary dimension without the face-count term.
