# Ordinary and special-linear tensor comparison

These are informal mathematical proofs. We use three independent changes of basis unless a simultaneous substitution is specified. Ordinary comparison is denoted by $G$ and determinant-one comparison by $S$.

**Unrestricted computability.** Over every computably presented field there is a computable bijection of instances taking $G$ to $S$ that preserves the answer over every field extension at once. It can increase the format exponentially or more. This is compatible with a strict separation at a fixed format. The unrestricted polynomial-time reverse reduction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) is not proved here.

| Proof | Main conclusion |
| --- | --- |
| [Changing the format](Unrestricted.md) | Computable equivalence, joint predicates over extensions and a reduction of point existence on affine torsors to tensor comparison in any characteristic. The intermediate systems preserve the entire point functor even for nonreduced group schemes. |
| [Two comparisons in one alternating pair](Scalar.md) | In odd characteristic and over each fixed finite field of size greater than two, two ordinary bits $x,y$ give $(G,S)=(x,x\wedge y)$. With the first bit fixed true, the second question can be asked of one form against a scalar multiple of itself. Conversely a single ordinary query suffices on this family even after six independent basis changes. The proof classifies joint extension spectra over every finite base. |
| [Ordered algebraic fields](Fields.md) | A family with exact many-one degrees for unrestricted comparison and for determinant-one two-cubes. For one field there are strict increases at arbitrarily large formats. The determinant-one problem at side six is already strictly harder than at side two. |
| [Frobenius algebras and spanning lists](Determinant.md) | Over growing finite fields, deterministic polynomial-time Turing reductions to ordinary TI for multiplication tensors of associative Frobenius algebras in characteristic two, and for two small-dimensional intrinsic spanning lists in any characteristic. The proof gives further odd-characteristic cases and one-query regimes. |
| [Counting with one flag](Transports.md) | Exact counts with determinant equations and a matched complete flag on one mode. The proof uses the earlier basic label algebra calculation. The deterministic cost is polynomial for polynomially bounded characteristic. For general finite fields it gives Las Vegas and total unambiguous polynomial-time algorithms. |

The arithmetic construction in the third proof uses a tower of totally real number fields. It is independent of the function-field construction giving the [earlier sharp thresholds](../TensorIsomorphismAndFieldSpectra/Zero.md). The extension-preserving bijection in the first proof applies to both constructions.
