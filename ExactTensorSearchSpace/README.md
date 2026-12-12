# Exact square-root tensor search with polynomial working space

These research drafts study exact listing, including negative instances and every automorphism. Throughout, $q$ is fixed, the source is uniform, the maximum over its presentations and the target precedes averaging, and output is streamed.

| Model | Guarantee in mean time $q^{n/2}\operatorname{poly}_q(n)$ |
| --- | --- |
| [Uniform quantum, zero error](ExactQuantum.md) | All transporters on all pairs, polynomial quantum and classical working space |
| [Classical with fixed advice per dimension](Advice.md) | All transporters on all pairs, polynomial working space, $O_q(n^3)$ advice bits |
| [Uniform classical, zero error](Advice.md) | One witness on isomorphic pairs. The algorithm remains correct on negative inputs but the same mean-time bound is restricted to isomorphic targets. |

The first two results treat balanced ordinary tensors, cubic polynomials, symmetric and alternating trilinear forms and the corresponding ordinary matrix-space problem. For ordinary tensors there is also a uniform classical test of whether the projective automorphism group has even order in the same space and mean time.

The [prime-power predicate theorem](../TensorGroupCounts/PrimeMarks.md) is the step that makes the quantum search exact without an exponential table. A reference computation can rule out a proposed number of solutions by interference. A small total search cost suffices to cover all possible nontrivial symmetry groups. The proof uses no exact arbitrary-angle gates. A failed attempt can only send the algorithm to more work.

[Three-way matching of shared keys](SharedKeys.md) applies a recent arithmetic tensor bound conditionally to a specific alternative representation of a join. Neither search theorem depends on this observation.

The uniform classical all-target result with polynomial workspace remains open in these papers. The classical advice construction does not include the cost of generating the advice in its search bound. No external verification of these proof drafts is claimed.
