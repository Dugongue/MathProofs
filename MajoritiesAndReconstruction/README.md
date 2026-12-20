# Strict majorities, tree reconstruction, invariant subspaces and derived equivalence

Four informal proofs. Each result concerns the stated class. The arguments have not been formally verified, and no claim of priority is made.

## Results

* **[Strict majorities in union-closed families](Majorities.md).** Fix an upper bound on the average length of a longest chain from a member to the top, counting strict inclusions. For every fixed $k$ and $L\ge0$, every sufficiently large such family of $m$ sets has at least $k$ distinct elements with frequency fraction greater than $1/2+L/\log m$. The proof gives an explicit tower bound. It leaves the unrestricted union-closed sets conjecture open.
* **[Stanley's tree conjecture with repeated branches](Combinatorics.md).** A tree with a unique centroid is distinguished from all rival trees by its chromatic symmetric function if a largest rooted branch occurs at least three times. The proof also covers four copies of a branch larger than half the maximum order and a criterion using two pairs of largest branches.
* **[Quasinilpotent operators on vector-valued function spaces](Analysis.md).** For each nonzero separable Banach space $E$, one operator works simultaneously on all order-continuous rearrangement-invariant spaces $X(E)$ on the unit interval. Every nonzero vector is cyclic. The operator can be positive when $E$ is an order-continuous Banach lattice or $C(K)$ for compact metrizable $K$. This concerns spaces of functions with values in $E$. It gives no such conclusion on $E$ alone.
* **[Recovering blowup centers from derived equivalence](Geometry.md).** For specified blowups of products of K3 surfaces over a curve, derived equivalence, $K$-equivalence and isomorphism coincide. A separate undecidability corollary assumes the stated universal action on marked K3 surfaces from an earlier preprint. The general implication from $K$-equivalence to derived equivalence remains open.

## What transfers between these arguments?

A useful question is which information survives *every* allowed continuation of a construction. Two proof strategies emerge.

**Control what can still change.** In the union-closed problem, record the largest set compatible with each sequence of answers. A genuine negative answer spends one strict descent. This controls the total entropy lost when taking a union, even though there may be many more questions than descents. For operators, measure each polynomial approximation in the finite coordinates where it is introduced. The estimate holds for every later subdivision, so one can sum errors without a bound on the norms of the coordinate projections.

**Recover structure from the ambiguity.** For trees, the unknown part of the polynomial lies in a short interval of weights. At the first discrepancy, the possible leading polynomials have too few terms to accommodate a repeated root. For blowups, a derived equivalence may initially give a correspondence with large fibres. Its behavior at the marked levels would force a moving curve of intersection number zero to specialize to a positive multiple of a curve of negative self-intersection. This forces the correspondence to be a graph at the generic point.

The useful step in each argument is a specific estimate or rigidity statement. The four conclusions have separate proofs and no conjectural common theorem is used.
