# Problem classes over a common domain

Problems that share their inputs, such as counting maps from a probe into a fixed target, form one class. The note makes this precise: each problem is a character of the monoid of probes, distinct targets give linearly independent characters, and the character values are the variables that distinguish the problems. Finite mixtures decompose into their constituents by a constant number of queries for an exact observer, and can fail to for a modular one. Evaluation and comparison are separated: comparison is the isomorphism problem of targets. Restricting the domain along a functor replaces the target by its image under the adjoint operation, so the information lost is a cancellation problem. For finite homotopy types, counting homotopy classes of maps is shown equivalent to the weighted counting problems of the free loop components.

**Status:** written proofs, not independently audited. No Lean formalization. The independence and separation theorems are classical arguments in a general form; the homotopy instances and the free-loop change of domain are the new content.

- [Proof.md](Proof.md)

Credit: homomorphism vectors and their independence are due to László Lovász; the component interpolation for graph targets is due to Dyer and Greenhill; exponent cancellation for graphs is studied by Richard Hammack.
