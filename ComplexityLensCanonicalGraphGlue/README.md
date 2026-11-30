# Polynomial-time exposure of structured graph glue

These four proofs derive useful comparison data directly from an input graph. A hidden sparse graph, local frame, or low-rank decomposition is never required as input.

| Proof | Polynomial-time scope |
| --- | --- |
| [Short words and sparse frames](Pivots.md) | Graphs with a bounded-degree representative under independent binary changes of coordinates at each vertex, and a larger explicitly recognizable class. A second test covers representatives which become bounded-degree after deleting a fixed number of sites. Actual frame recovery works for degree at most two, or for fixed degree with a bounded-treewidth constraint graph. |
| [Symplectic correction](Defect.md) | Sparse short-word incidence with few canonically detected anchors. For a connected reduced incidence graph, logarithmic short-span defect is allowed, as are up to order log n / log log n anchors. |
| [Hidden low-rank perturbations](Partitions.md) | A graph obtained by adding a symmetric bounded-rank binary matrix to a matrix of bounded row weight. The algorithm exposes a partition and sparse residual. Large near-row components allow rank of order the square root of log n at fixed row weight. |
| [Selected primary projections](Primary.md) | Bounded-size vertex fibers exposed by retained binary primary factors of canonical operators. Arbitrarily large discarded factors are allowed. The uniform result for raw adjacency gives a modular route on a subclass covered by classical spectral methods. |

All four proofs give ordinary graph-isomorphism decisions, witnesses and exact counts on their stated classes. The short-word sparse-frame and hidden low-rank proofs also include canonization. The general GI problem remains open. Claim scope and relevant prior work are recorded in each proof.

The graph and complexity arguments are written proofs. The independent Lean kernel and axiom audit covered [the elementary quotient comparison lemma](QuotientCorrection.lean), which depends on `propext` and `Quot.sound`.
