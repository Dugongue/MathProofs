# Optimal slice subspaces and witness complexity

Four proof notes on Boolean verification, tensor geometry, signed recovery, circuit complexity and equivalence relations. They continue [the earlier work on sparse tensor ranks and symmetry](../BooleanComplexityAndSymmetry/). The unrestricted P versus NP question remains open. The results are proposed proofs for independent review, without a priority claim.

## A verifier at one known optimum

For a Boolean verifier write $N(x)$ for the number of accepting witnesses on input $x$. The earlier transfer preserved this count by counting subsets of coordinate slices. [The new geometric construction](algebra.md) identifies all optimal subspace tuples in the relevant fiber, over every field. It also gives a different realization in which both the rank and one specified optimum stay fixed.

At this optimum of a sparse three-tensor, let $\mathfrak m$ be the maximal ideal in the local ring of the scheme of optimal slice subspaces. There is an explicitly known positive integer $s$ with
$$
 \mathfrak m^{s+1}=0,\qquad \mathfrak m^{s-1}\ne0,\qquad
 \dim_F\mathfrak m^s=N(x).
$$
The dimension is an integer, including in small characteristic. Thus deciding between two adjacent nilpotency indices on a single constructible family is NP-complete. Section 7 gives the relative statement over the integers with each varying coefficient in its own superdiagonal position.

For graph tensors of order three with a supplied optimum, the entire Hilbert function is computable in polynomial time when the maximum graph degree is at most three. At degree four, a single coefficient can already encode the count above. The graphs witnessing hardness have a known rank certified by disjoint triangles.

The [local ring calculation](algebra.md#2-the-exact-local-ring-in-order-three) explains why looking only at geometric points misses the phenomenon. Every optimal point of a graph tensor is coordinate, yet triangles can produce nilpotent directions. The total scheme length is at most $d^k$ for graph tensors of order $d$ and slice rank $k$. Equality in order three allows disjoint unions of edges and triangles, ignoring isolated vertices. In higher orders only disjoint edges are needed and allowed. This is a statement about the graph-tensor family, with no such bound asserted for arbitrary tensors.

## What the other routes add

| Note | Principal conclusion | Limit |
|---|---|---|
| [Signed recovery](counting.md) | Polynomially many nonparallel affine flats with polynomially many erroneous points admit signed recovery when the field exceeds the list bound or the directions meet the stated separation condition. | A specified bit of the union size is PP-hard even for explicit, separated binary coordinate flats with no errors. |
| [Boolean circuits](circuits.md) | At every scale $2\le s\le cm$, a connected set of $\Omega(m/s)$ gates must each have relabelling rank at least $D^s$. The fixed-orbit argument extends to constant-factor gap CLIQUE. | The matching size and aggregate upper bounds on these orbit promises are polynomial. The exponential size consequence requires a symmetry condition. |
| [Equivalence relations](structure.md) | A short pairwise probe test that stays transitive under simultaneous data changes admits small local sets protecting the partition. This gives complete invariants under a one-change promise. | A sparse oracle separates robust balanced comparison from arbitrary length-preserving comparison. The unrestricted kernel question remains open. |

Combining the first row with the geometric transfer gives a family where every affine restriction of the original witnesses has easy feasibility, yet a specified bit of the top local dimension is PP-hard. Likewise the geometric note realizes a perfect matching polytope with exponential extension complexity and polynomial-time optimization. These examples separate the proof obligations behind counting, convex descriptions and Boolean decision.

## Reading guide

The geometry note uses the explicit verifier graph from [the earlier witness construction](../BooleanComplexityAndSymmetry/algebra.md#5-a-version-preserving-the-number-of-witnesses). The circuit note uses [the earlier charge and incidence constructions](../BooleanComplexityAndSymmetry/circuits.md) and recalls the relevant transfer arguments. The counting and equivalence notes can be read independently. None of the new conclusions requires an arithmetic lower bound on the Hamiltonian-cycle polynomial.
