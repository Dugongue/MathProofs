# Disconnected stabilizers and unambiguous tensor comparison

**Status.** Proposed mathematical results for review. Unrestricted membership of TI and special-linear TI in UP remains open. The main reduction identifies a family with particularly simple connected stabilizers that still captures the whole comparison problem in each fixed characteristic.

For a source tuple $x$ of tensors over $k=\mathbb F_q$, let $H$ denote its rational automorphism group under the specified homogeneous conditions. A nonempty comparison set is a coset of $H$. The [prior order certificate](../UnambiguousTensorComparison/counting.md) reports divisors of $|H|$. Exactly one certificate reports $|H|$. This gives a unique best certificate, while UP requires exactly one **accepted** certificate on each positive input and none on each negative one.

## Main reduction

The [single-tensor construction](matrix.md) takes an arbitrary three-tensor $T$ to a concise three-tensor $\widehat T$ over the same field, in polynomial time for each fixed characteristic. The same construction preserves ordinary comparison and special-linear comparison separately. Its ordinary stabilizer scheme is
$$
       \operatorname{Stab}(\widehat T)
           \simeq \mathbb G_m^2\times
              \underline{\operatorname{Stab}(T)(k)} .
$$
Here the first factor consists exactly of the two unavoidable scalar degrees of freedom. The second is a constant finite group. Every geometric component is rational. The special-linear stabilizer scheme of the output is finite étale. The ordinary and special-linear comparison counts on rational inputs each acquire precisely a factor $(q-1)^2$.

In particular, over $\mathbb F_3$ one may concentrate entirely on ordinary instances whose only connected symmetries are scalars and on special-linear instances with zero-dimensional smooth stabilizers. Adapting the [partition removal construction](../TensorOrderAndGroupExtensions/partitions.md) requires forcing auxiliary scalars to agree, treating nilpotents in the comparison scheme and tuning three independent determinant contributions. The exponent bound depends on the characteristic, since the construction uses a symmetric quotient of a tensor power of degree $p$.

## Positive results

| Starting information or structure | Proposed conclusion |
|---|---|
| Full-order record | [Exact linear spans](counting.md) of all transports in specified polynomial-size tensor representations, including mixed moments |
| Uniquely available ordinary stabilizer order | [UP after arbitrary prescribed determinant products](counting.md), even if the successive kernels are disconnected or nonsmooth |
| Smooth connected ordinary stabilizer | UP for both comparisons over all explicit finite fields, using the prior prime-extension argument only on the ordinary system |
| Known starting order and a sequence of markings of small orbit | Exact orders and attainable image lists with one transcript, without the individual indices |
| Polynomially many geometric components, a test excluding proper subquotients, dimension and a separating representation | [The full component multiplication table and Frobenius action](algebra.md), with UP comparison even when the rational component count is unknown |
| Suitable central operators, commutants or Sylow normalizers | [Order-free criteria](structure.md), including unbounded component counts and representations with large indecomposable summands |
| A bounded-index normalizer test or a short list guaranteed to detect the full centralizer | [Discrete group criteria](circuits.md), including graph families, tensor label actions and examples with exponentially large centers |

For example, the central operator result applies to an abelian stabilizer if on each named space its module is a sum of pairwise nonisomorphic indecomposables. The graph criterion applies with boundedly many vertex orbits, bounded generating rank and some point stabilizer of bounded size. These assumptions are genuine. Each theorem distinguishes a promise result from a total language with a guarantee on all positives.

The construction and the graph normalizer result are independent of the earlier frame selectors. The central operator and matrix centralizer criteria use local sections and finite algebra methods. The general span, character and geometric component arguments use the stronger full-order theorem. Their validity depends on the stated earlier proofs as well as the new arguments. No priority claim is made.

## Why the order is still an issue

The new span calculation can check a universal linear identity once the full order has been selected. Applying it to a smaller candidate would check too few symmetries. Similarly, summing the sizes of disjoint comparison fibers forces completeness only if one knows the total or has a separate argument forcing it. The [Universal Engine counting reductions](../UniversalEngineReductions/README.md) preserve those counts up to their specified factors. A direct conversion of each accepting record therefore retains the lower records as well.

For the ordinary outputs of the reduction, the rational orders in degree $j$ are exactly $(q^j-1)^2|H|$. Increasing the field makes the connected factor explicit while retaining the entire original unknown finite order. This explains why simple field growth and smoothness do not by themselves complete the argument. It gives no lower bound against other UP verifiers.

These notes contain pure mathematical arguments. No computational experiments or proof-assistant verification were used.
