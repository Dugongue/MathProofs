# Complexity Lens quadratic reductions

The main result excludes a Halting-complete tier for two concrete structural promises inside an undecidable family. It uses an exact translation that recovers the individual witnesses and their counts.

| Proof | Scope |
| --- | --- |
| [Single-quadratic reduction](Heisenberg.md) | Class-two nilpotent equation systems with free residual quadratic rank at most one are decidable. This includes all integral Heisenberg systems of exponent-sum corank at most two. An explicit no instance has solutions in every finite quotient. |
| [Linear and finite-congruence branches](Arithmetic.md) | Central absorption gives polynomial-time solvability and a witness bijection with a linear lattice. The torsion-only branch is NP-complete in the fixed integral Heisenberg group, with parsimoniously #P-complete counting of horizontal residue classes. |
| [Four-dimensional sphere extension](Topology.md) | Extension to \(S^2\) is decidable when the rational relative cup-product image has rank at most one. Relative primary classes correspond bijectively to integral quadratic witnesses. The proof also computes their exact counts and the third Postnikov-stage class count. |
| [Tensor division](Tensor.md) | Bounded incidence treewidth after a specified column merge gives polynomial-time decision, reconstruction and exact counting, including marked identifying isomorphisms. The examples allow unbounded width before merging. |

For both the Heisenberg and sphere problems, a fixed rank bound \(r\) is equivalent, for uniform decidability, to solvability of systems of at most \(r\) integral quadratic equations. The forward comparison uses a finite disjunction and the reverse comparison uses one instance.

The general theorems have written proofs. The [supporting Lean theorem](HeisenbergExample.lean) concerns the integer nonexistence assertion in the specific Heisenberg example.
