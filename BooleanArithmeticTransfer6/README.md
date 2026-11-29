# Optional layer transfers, canonical cuts, and finite-domain proof search

The uniform Boolean P versus NP question remains open. This pass establishes further sufficient conditions for exact formal arithmetic compilation and explicit algebraic refutations.

- [Optional layer transfers](OptionalLayerCompiler.md) allow unequal cyclic layers and arcs that skip layers. They give division-free circuits of size \(O(m27^w)\) over any field when the expanded layers have width \(w\). An aperiodic family has \(4k\) usable skips on \(3k\) vertices and a linear-size circuit. Lean verifies the [signed principal-minor identity](OptionalLayerMinors.lean) and the [optional state count and root exclusion](OptionalLayerFlags.lean). The [finite controls](check_optional_layers.py) reproduce comparisons with direct Hamiltonian-cycle enumeration.
- [Canonical matching cuts](CanonicalMatchingCuts.md) find compatible matching blocks from the host without a supplied Hamiltonian reference or a \(P=NP\) assumption. Bounded block size and reference-cut width give a single-exponential compiler through a host tree decomposition.
- [Sparse fiber corrections](SparseFiberCompiler.md) give exact symbolic compilation when a baseline differs from the target only on a polynomial number of quotient labels and the specified baseline and fiber circuits are available. The explicit example includes fibers containing exponentially many corrections and separates the compiler from monotone witness formulas.
- [Finite-domain IPS certificates](TreewidthIPSCertificates.md) construct a solution or an explicit division-free refutation from a bounded-width primal tree decomposition. For CNFs the refutation uses only clause polynomials and is syntactically multilinear.

The graph, counting, and proof-search results are written proofs with independently checked finite controls and the indicated Lean sublemmas. Their width and representation hypotheses have not been derived for unrestricted directed Hamiltonicity.
