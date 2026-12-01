# Exact special-linear tensor isomorphism with a fixed slice dimension

For each fixed slice dimension, exact special-linear tensor orbit equality over the complex numbers on Gaussian-rational rectangular matrix slices is in deterministic polynomial bit time. Both endpoint dimensions can grow. The theorem includes singular and nonclosed orbits. The worked six-by-six pencil pair has intersecting orbit closures and is ordinarily isomorphic, while its two special-linear orbits are distinct. [Written proof and example](Proof.md)

An independent Lean 4.33.0 replay verified the squared-distance implication for the multiplicity counts and the consecutive-power implication used in the algorithm. The first theorem uses three standard Lean axioms, `propext`, `Classical.choice`, and `Quot.sound`. The second uses no axioms. The two declarations are in the [Lean companion](Core.lean). The algebraic algorithm and its bit complexity are established by the written proof.

The fixed-field growing-cube reduction in Open Question 1.9 remains open.
