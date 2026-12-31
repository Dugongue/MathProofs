# Prime fields and tensor stabilizer orders

These are informal, AI-assisted proofs for review. No claim of priority or formal verification. The inputs are dense three-tensors over explicitly presented finite fields, with independent changes of basis on the named spaces. GL refers to ordinary comparison and SL to determinant-one comparison in every slot. A total $\mathsf{FUP}$ computation has exactly one accepting polynomial-time transcript on each input. A promise version requires this only on the stated domain.

**Unrestricted $\mathsf{UP}\cap\mathsf{coUP}$ remains open in these notes for both actions.** The following distinctions are important.

## Reductions with no complexity hypothesis

* [One extension](Base.md) recovers the exact base-field order from a single polynomial-degree extension order. It works for arbitrary Frobenius-stable subgroups of products of general linear groups, including SL and determinant fibers in the comparison statement.
* [Connected counts](Polynomial.md) recovers the dimension and fixed component count from that one suitably large order. At most $n$ orders give a short formula for the connected counts over **every** extension, where $n$ is the sum of the dimensions.
* [Scalar adjoints](Components.md) reduces arbitrary ordinary comparison parsimoniously to SL comparison over prime fields, with output dimensions three consecutive integers with even middle dimension. All three pairwise adjoint algebras are scalar. A different construction handles SL inputs over their original fields with a known count multiplier. In bounded characteristic one can additionally force finite étale SL stabilizers.
* [Powers](Powers.md) proves an equivalence between total unambiguous computation of arbitrary ordinary orders and **one-sided** unambiguous recognition of proper powers of ordinary orders on the consecutive prime-field formats above. For ordinary comparison alone, even distinguishing squares from twice squares on the same formats with a one-sided verifier suffices. Neither verifier is constructed here.

## Restricted algorithms and quantitative bounds

* [Jets and dimension](Dimension.md) proves a joint bound on the number of geometric components and the lengths of infinitesimal directions. It gives a deterministic list containing the binary order level with $O(\min(n^2\log q,n^2+n^4/\log(2+N)))$ entries for bit length $N$. Via the prior full-order result this bounds smart Unique-SAT queries and globally unambiguous alternating blocks. A separate linear bound on a recognizable family with two filtrations into field lines avoids that full-order result.
* [Unknown lines](Transfer.md) gives exact comparison counts with determinant conditions for a promise family where a decomposition of one mode into lines need only exist. The local tests allow full symmetric permutation actions. A larger domain needs ordinary TI in $\mathsf{UP}\cap\mathsf{coUP}$. The proofs use the prior projective slice algorithm.

## Sufficient conditions for both actions

[Amplification](Amplification.md) combines a prime extension with two different repetition counts. On the consecutive prime-field formats it suffices to estimate the logarithm of the fixed component count plus the dimension divided by a small power of the total dimension. Even a common format-dependent bias is allowed. [Dimension, Theorem 2](Dimension.md) gives domains where one can omit the dimension term under its approximation hypothesis.

The transfers from exact ordinary orders or those estimates to unrestricted determinant counts invoke [full-order records](../TensorUniqueMaxima/FullOrder.md), including the frame arguments and the [structural preprint](https://hexagonmath.org/pdf/2612.11552v1), and the [successive character procedure](../DisconnectedStabilizersAndTensorComparison/counting.md). Those dependencies are separate from the arithmetic reductions, exact descent and diagram constructions.
