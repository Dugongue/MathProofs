# Reducing special-linear tensor isomorphism to one determinant

**Status.** Informal arguments over each fixed finite field. The unrestricted direction in [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135) remains open. All equivalences here use deterministic polynomial-time Turing reductions. The field size is fixed before the input grows. No number-theoretic conjecture is used.

## Main conclusion

For $q>2$, to settle the missing direction it suffices to test **one determinant on one mode** for the pencils in [the residual theorem](Scope.md). Conversely any full solution must handle this family. The other two maps in this test have no determinant restriction. The possible values of the designated determinant belong to one prime-power subgroup of $\mathbb F_q^\times$. Ordinary isomorphism is promised. There are further computable restrictions from the bilinear equations.

A query in this family has an identity slice in its data part. The other generators there have every product of length three zero. Repeated elementary summands distinguish prescribed subspaces of the label space, and their effects on the other two determinants can be ignored. All input tensors in this reduction are concise. The family may still encode an arbitrary bilinear map. The structure of the query alone does not imply tractability.

## Proofs

| Question | Result |
|---|---|
| How can a single label determinant measure a character of three unknown maps? | [One-mode construction](OneMode.md). Matrix multiplication records a bilinear map. Repeating linked label copies gives exactly the prescribed determinant powers. |
| Are the difficult abstract determinant patterns possible for actual tensors? | [Realization theorem](Realization.md). Every nonempty affine subgroup of $(\mathbb Z/(q-1))^3$ occurs in one common format on concise pencils. |
| Which information in the equations can be extracted by linear algebra? | [Transport algebra](Algebra.md). Closing bounded-degree relations under multiplication gives a composition algebra, a reference matrix and a width bound in terms of the independent inverse equations. |
| Which determinants are then recoverable using TI? | [Determinant procedure](Charges.md). Read the exact joint profile for small matrix factors, propagate determinant relations and account for realized self maps. If the computed ambiguity vanishes, all simultaneous triples are determined. |
| What is sufficient to finish and what can a method limitation prove? | [Scope and examples](Scope.md). The remaining one-mode problem is equivalent to the original reduction. An inverse-equation rank of order at most $(\log N)^2$ suffices for recovery, and cancellation works on some families well above this bound. |

The presentation uses both natural tensor actions and bilinear coordinates. Passing between them inverts the appropriate determinants. The demand that a determinant be one is unchanged.

## Two precise answers about methods

1. For the linear relations and determinant readings specified in the proof, the kernel test is necessary and sufficient for inference modulo the available self corrections on all formal solutions. A failure can reflect extraneous formal solutions. New relations, new realized corrections or direct comparison of the actual tensors can still decide the instance.
2. When an algorithm sees only images of the true determinant coset under chosen scalar characters and the format, its worst-case query count for testing whether the identity occurs is exactly
$$
 \max_{\ell^e\Vert(q-1)}\ell^{2(e-1)}(\ell^2+\ell+1).
$$
With queries restricted to prime-power characters replace the maximum by a sum. For example over $\mathbb F_3$ all seven nonzero parity tests can be necessary. This bound holds even with adaptive queries and full knowledge of each projected set. The realization proof is what makes the lower bound apply to genuine tensor pairs. Ordinary TI queries on arbitrary new tensors and inspection of entries give other kinds of information.

The first answer concerns formal inference. The second concerns restricted access to genuine solution sets. Neither is an impossibility theorem for general reductions. The useful transfer from bilinear equation problems is to preserve composition, control the number of independent obstructions, and prove that the configurations used in a lower bound can actually occur.
