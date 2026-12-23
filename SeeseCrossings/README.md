# Crossing ladders and recursive linear descriptions in Seese's problem

**Status.** Informal proofs for review. The unrestricted implication from decidability of the common ordinary vertex-set MSO theory to bounded clique-width remains open here. No priority claim is made.

## A three-point characterization

[The determinant response theorem](Response.md) uses just one bit for three internal points. Toggle an edge and ask whether toggling a diagonal entry as well changes the determinant of the mixed terminal matrix. In a nonuniversal class, bounded clique-width is equivalent to supplying these bits in ordinary MSO with unary advice, even allowing a linear number of omitted vertices in the terminal order. A connected spanning subgraph of each nonempty positive link suffices. The proof recovers directions of transmission from the unoriented tests and then extracts terminal matchings.

## Main result

A counterexample would supply distant bipartite minimal linkages with two properties simultaneously, at every sufficiently large surviving terminal order.

* [Every maximal packing must be crossed](Packing.md). Even after a number of internal deletions linear in the terminal order, any maximal packing of disjoint ladders above a fixed length admits arbitrarily prescribed finite numbers of disjoint crossings of prescribed length. At least one shore of each crossing uses distinct packs. Different crossings need not agree on which shore does so.
* [Recursive systems must have large error](Calculus.md). Even allowing unbounded derivation depth, ambiguous outputs, a fixed number of dualizations and local choices renewed at each occurrence, the specified linear descriptions cannot approximate the internal adjacency within an arbitrarily prescribed constant times the terminal order. A [symplectic formulation](Geometry.md) gives the analogous conclusion for the strictly triangular pairing matrix associated with the minimum cuts.

More precisely fix the distance, packing thresholds, number and length of crossings and a finite menu of the stated descriptions with their bounds. In any nonuniversal class of unbounded rank-width there is a rank bound on the edge deletion in the [simultaneous linkage reduction](../SeeseLinks/Tower.md). For every positive integer $h$ there is a threshold $k_0$ such that one can take initial order arbitrarily large and impose both properties on **every** induced minimal sublinkage on inherited shores of order $k\ge k_0$. The deletion allowance in the first assertion is $hk$. The lower bound on error in the second is strictly greater than $hk$ on the internal set before those optional deletions. Each maximal chain deletion with terminal trimming lowers order by one, so these orders all occur.

Indeed the subfamily violating the crossing assertion has a uniform width bound by the packing theorem, which can be included in the one-bag test of the simultaneous reduction. For the linear assertion include the matching procedures of [the error theorem](Errors.md) and [the pairing argument](Geometry.md), using the generator construction of the calculus theorem. These are fixed before selecting the common failure size by [terminal synchronization](../SeeseTransfer/Terminals.md). For the chosen distance all induced distant sublinkages use only boundedly many unary marks. The matching formulas work for all fixed error coefficients, with thresholds depending on the coefficient. This proves simultaneity with the stated order of quantifiers.

Thus for decidable classes it suffices to force either a packing with bounded crossings or a successful linear approximation from a fixed menu on some inherited sublinkage whose order tends to infinity. The proofs give no such unconditional choice. Many crossings can use the same ordering convention. The [two-observation theorem](Interactions.md) explains how two independent comparisons would instead give a grid.

## Further sufficient results

1. [Component compression](Compression.md) supplies a spanning forest in the fourth power. A representative per component suffices for comparing rows when differences can be covered by boundedly many bounded-width column strips and individually orderable sets.
2. [External chains](Chains.md) recovers pieces from one-sided neighborhood comparisons with these errors, without supplied part names or a supplied choice of direction.
3. [External ladders](Ladders.md) treats an arbitrary partition into ladder shores excluding a three-row transversal ladder, and arbitrary transversal bounds under a stable sample condition.
4. [Recursive derivations](Derivations.md) converts finite derivations into a test for the annihilator of their span. [The linear calculus](Calculus.md) preserves supplied bases after taking orthogonal complements and gives an exact characterization with bounded error.

## Conventions and dependencies

A supplied object is given by fixed ordinary MSO formulas with finitely many unary parameters and bounded copying. The formulas need to work on appropriate parameter choices. Matrices are viewed as bipartite graphs with distinguished shores. A nonuniversal host is a class from which such transductions cannot produce every finite graph. Universality implies undecidable common theory by backward translation and undecidability of finite graph satisfiability. Bounded clique-width and bounded rank-width are equivalent by the inequalities of Oum and Seymour.

A ladder of length $n$ is a submatrix $[i\le j]$ on two lists of $n$ distinct points. A transversal on a partition means at most one point from each part. A stable family is one of bounded Littlestone dimension, equivalently with a uniform bound on ladder length in its incidence matrix. A strip retains one specified subset of one shore and the entire opposite shore. Bounds are uniform over the indicated instances.

We use [joint width](../SeeseOneSided/Covers.md) for fixed interpretations of finitely many simultaneously supplied bounded-width graphs in a nonuniversal host. We use the ordinary MSO expression decomposer with leaf origins of [Siebertz, Theorem 2.2](https://arxiv.org/abs/2611.36387) in the two-mark linear tests. Other dependencies are linked at their points of use.
