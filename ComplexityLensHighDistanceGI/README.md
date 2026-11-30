# High glue distance and graph isomorphism

For every fixed real exponent between zero and one, arbitrary graph isomorphism reduces in deterministic polynomial time to graph isomorphism on connected, modularly prime graphs with glue distance at least the order raised to that exponent. The outputs can simultaneously defeat all fixed-parameter short-word, hidden-rank plus sparse, and selective-primary criteria studied in the earlier Complexity Lens work. The selective-primary obstruction holds even after any fixed number of marked vertices, when each operator is equivariant on the rooted input.

- [Prime Cartesian construction and simultaneous exclusion](PrimeReduction.md) proves the result and decodes witnesses from the exposed factor layers. It gives an exact formula for isomorphism counts.
- [Reed–Solomon padding](ReedSolomon.md) is a second deterministic reduction with biconnected-block decoding, and transfers isomorphism witnesses, exact counts, and canonization.
- [Cauchy padding](Cauchy.md) proves another deterministic reduction, with lexicographic modules as the intrinsic decoder.
- [Paley glue and rooted operators](Paley.md) gives explicit one-cell examples for the unrooted primary rule and a rooted polynomial-time comparison for the already tractable class of prime-order circulants.

The proofs are informal. [Cartesian support accounting](CartesianSupport.lean) passed an independent Lean kernel and axiom audit for the finite-set lemma used in the product estimate. A fixed positive relative support promise is outside the reduction, and unrestricted graph isomorphism remains open. The proof notes credit the use of known graph and coding results. Priority for the combined reductions is unverified.
