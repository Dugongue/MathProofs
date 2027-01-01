# Ordinary graph and tensor isomorphism over computable fields

Throughout, GI compares finite simple graphs. TI compares two explicit arrays under independent general linear changes in three ordered modes. Every decision asks for the existence of an isomorphism. Neither weights nor counts of witnesses are part of the problem.

**Main separation.** Over a particular fixed infinite algebraic extension of $\mathbb F_2$, GI reduces in polynomial time to ordinary TI on binary tensors. The reverse reduction fails even with randomization and adaptive GI queries, although TI over this field is decidable in all dimensions. The extension is constructed by diagonalization. Over a different fixed field, ordered and of characteristic zero with effective univariate factorization, the reverse reduction fails even with unlimited computable time.

| Proof | What is established |
| --- | --- |
| [Characteristic zero](CharacteristicZero.md) | A sharp minimum-side transition from two to three for decidability. A single integer entry at format $3\times3\times4$ suffices for computably enumerable completeness. With growing sides one changed bit suffices, with at most three ones per displayed slice. |
| [Infinite algebraic fields](Algebraic.md) | Decidable strict separation in the bit model, every computably enumerable Turing degree, and complete comparison preorders. The hard pairs are symmetric binary tensors, equivalent over an algebraic closure. |
| [One abstract rational function field](Representations.md) | All pairs of two-cubes, with explicit coefficient representations and polynomial-time arithmetic. Recognition of polynomial reducibility to GI is $\Sigma^0_2$-complete. Every $\Sigma^0_2$ preorder embeds simultaneously for deterministic many-one and randomized adaptive comparison with GI assistance. |
| [Real tensors in one complex orbit](Order.md) | Linear order-comparison lower bounds even with free equality tests and GI queries. |
| [Finite fields with arithmetic access](Schedules.md) | A universal $\Sigma^0_2$ preorder of full cube problems strictly above GI when the designated field varies with dimension and field elements are opaque. This proof also contains the field-independent reduction of GI to TI and the finite-cut argument. |
| [The fixed binary field](Local.md) | An exponential lower bound on the number of possible graph witnesses per basis change for local reductions. The two output graphs may depend jointly on both input tensors. |

## Scope

The unrestricted polynomial-time comparison over a **fixed finite field** with ordinary bit encodings remains open here. Over any fixed finite field exhaustive search decides TI. Binary entries over a larger field permit changes of basis unavailable over the binary field. The characteristic-zero result concerns its specified field and does not imply undecidability over the rationals.

The general tensor isomorphism framework is discussed by [Grochow and Qiao](https://epubs.siam.org/doi/10.1137/21M1441110). The proofs here are informal mathematical arguments with their external inputs identified locally. No priority claim is made. None of these separations assumes a circuit lower bound for the permanent.
