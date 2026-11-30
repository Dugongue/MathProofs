# Signed ternary tensor transport using ordinary TI

Here the input is a pair of dense ordered three-tensors over \(\mathbb F_3\). The three determinants are measured in their original bases.

| Proof | What it gives |
| --- | --- |
| [Quotient-pin search](SliceOracle.md) | Polynomial ordinary-TI oracle search, full determinant profiles, and exact counts when an effective slice flag has logarithmic-width steps or an equivariant polynomial-size spanning set of the whole space is available. A small slice mode can have dimension \(O(\log M)\) with the oracle, where \(M\) is input length. |
| [Graded spanning sets](GradedPins.md) | Polynomial ordinary-TI oracle search and exact counts using polynomial-size spanning sets separately on each layer. The unipotent slice kernel contributes no independent determinant bits, and its order is obtained by quotient queries. |
| [Input-only filtration](IntrinsicFiltration.md) | Finds useful flags from iterated sums of strict indecomposable supports, with no bound on long dependencies or on the original widths of the supports. |
| [Odd-multiplicity core compiler](ParityCores.md) | One ordinary TI instance tests all three determinant requirements when the residual characters have eligible small cores or slice determinant lines. It covers a TI-complete family of concise tensors that fails the initial all-even test in every slicing. It also covers explicit ordinary-positive, signed-negative pairs and computes the full determinant profile with at most eight queries. |

The broad results have informal written proofs. The two additive identities in [SignCorrection.lean](SignCorrection.lean) passed an independent Lean kernel and transitive axiom audit. The packet leaves the unrestricted same-field reduction in [Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) open. Priority for the combined results is unverified.
