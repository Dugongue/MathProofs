# Hidden generators in finite and robust continuous systems

A visible Boolean pattern is useful for computation only if its inputs can be prepared and its output can be used again. These notes give a classifier for specified families of succinct trees, an order recovery test when the states have no supplied interpretation, and a method for extracting a finite realization from uniformly robust continuous operations.

## How to apply the results

1. Fix the allowed constants, gates, root observation and input representation. Use an address circuit for a tree of polynomial depth. This is an internal computation with no external moves.
2. For compact semialgebraic gates, [bound the all-depth noise margin](Margin.md). On positive-margin libraries, [quantization](Robust.md) yields an exact finite model. On a finite library start directly at step 3.
3. Minimize by [observable contexts](Contexts.md). Use the resulting quotient for tensor tests and port-preserving simulations.
4. If the states already form a chain with ordered adapters, use [the square test](Spectrum.md). Otherwise inspect [the graph of ordered state pairs](Recovery.md). This can reconstruct an order or expose a reversible bit using the library's own operations.
5. For a deletion, redo the tests on what survives. The minimal support rule in Contexts accounts for alternate implementations. See [Transfer](Transfer.md) for examples, depth restrictions and a relational certificate.

## Classification on a finite chain with ordered adapters

| Detectable structure | Classification |
|---|---|
| Every table depends on at most one port | P |
| Checkerboard section and no odd square | Parity polynomial time complete |
| Monotone with OR sections only among odd squares | NP-complete |
| Monotone with AND sections only among odd squares | coNP-complete |
| Both monotone directions of aggregation, or an odd square with a decreasing section | PSPACE-complete |

Squares are taken after output thresholding. A checkerboard has opposite equal corners and different neighboring entries. An odd square has one or three true entries. The two last mechanisms in the final row can come from distinct gates. A single nonmonotone nonlinear gate may suffice. These conclusions require the interface in the theorem and assume no complexity-class separations.

## Scope and sources

The five Boolean outcomes and finite-valued local acceptance models have direct historical precedents. [Prior work](PriorWork.md) identifies those results, compares the model with broader succinct circuits, and explains what is and is not claimed about priority. The notes contain mathematical proofs only. No machine verification, experimental evidence or general classifier for arbitrary programs is claimed. Outside the complete cases the criteria may give just an upper bound, a simulation or no classification.
