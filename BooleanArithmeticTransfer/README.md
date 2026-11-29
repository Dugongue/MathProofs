# Transferring arithmetic lower bounds to Boolean decision circuits

The open target is uniform Boolean P versus NP. Directed Hamiltonicity supplies a route from Boolean decision directly to the formal Hamiltonian-cycle polynomial. The first accepting layer is the cycle polynomial. The [Lean certificate](WitnessLayer.lean) verifies the coefficient identity underlying that step.

- [First accepting layer and repeated input passes](FirstLayerCompiler.md) proves an arithmetic compiler for block-oblivious branching programs and a tradeoff with errors on the exact Hamming layer.
- [Boolean circuit width](HamiltonianBooleanWidth.md) gives two compilers, one based on wire treewidth and the other on propagated input overlap, plus a version for sparse unambiguous verifiers.
- [Hamiltonicity restriction profiles](HamiltonicityProfileCompiler.md) gives a compiler under a cut rank condition. Assuming P = NP, it finds the required rank bases in polynomial time. A sufficient structural promise allows exponentially many realized signatures.
- [Affine matching certificates](AffineMatchingCertificates.md) and [semantic weight orbits](SemanticWeightOrbits.md) give exact aggregation algorithms under their stated certificate and orbit conditions.
- [Modular counting scope](TransferScope.md) identifies the original permanent evaluation requirement as a modular counting collapse.

The Boolean circuit lower bounds use the cited formal arithmetic lower bound. The compilers are written proofs, and the first-layer coefficient identity passed a separate Lean and axiom check. The missing implication is from P = NP to a representation for unrestricted directed Hamiltonicity that meets a compiler's size bound.
