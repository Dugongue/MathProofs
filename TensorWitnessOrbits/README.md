# Reducing the number of witnesses for tensor isomorphism

Informal mathematical proofs for review. The inputs are dense three-tensors on named spaces over an explicit finite field. Ordinary comparison uses three independent general linear groups. Special-linear comparison requires all three determinants to be one. Every polynomial bound in a promise has its exponent fixed before the verifier is chosen.

**The index can be factorial even on absolutely indecomposable tensors.** If $G$ is the ordinary stabilizer, $K_i$ its kernel on slot $i$, and $D=K_1K_2K_3$, the index $[G:D]$ bounds the ambiguity of the [three-adjoint verifier](../TensorAmbiguityAndWidths/Dimension.md). It need not bound the ambiguity of a problem from below. We give verifiers that divide out further actions, sometimes leaving just one word.

## What happens on all inputs?

* [Permutations, Theorem 1](Permutations.md) replaces the index bound by $|R|/\prod a_{ij}!$ on positives. Here $R$ is the group of feasible homogeneous records. The factorials arise from transpositions verified inside this group and then inside successive actions on blocks. A version for prescribed determinants uses the homogeneous determinant kernel throughout. No group generators are supplied.
* [Incidence, Sections 1–4](Incidence.md) realizes $G/D$ and the analogous special-linear quotient as the full automorphism group of any graph. This holds over every field in the construction, even with split commutative semisimple adjoints and multiplicity one. Complete graphs give $n!$ records and a refinement using a smaller set of factors gives one word on the same examples.
* [Incidence, Section 5](Incidence.md) reduces ordinary comparison to GI when all three adjoint algebras are semisimple and every multiplicity space has polynomially many vectors. The simple matrix sizes are unbounded. Exact counting for both determinant conventions uses polynomially many GI queries. On the incidence family both decisions reduce directly to GI.

The first statement is a bound for every input. The latter two concern specified families. In particular, **unrestricted FewP for TI and for special-linear TI remains open here**. Either placement would imply GI in FewP by a direct reduction.

## Further sufficient conditions

| Argument | What it removes |
|---|---|
| [Alternating groups and signs](Permutations.md#3-removing-alternating-actions-including-linked-signs) | Successive alternating products with arbitrary sign dependencies. Under the stated field, width or semisimplicity hypotheses, only the terminal permutation image contributes words. Section 4 gives unambiguous exact counts on a further class without bounding that image order. |
| [Simultaneous multiplicities](Multiplicity.md) | Arbitrarily many coupled multiplicity actions, including large linear groups. Under its field and individual Sylow-index bounds one word per feasible triple of center maps suffices. Square-zero coefficient algebras give examples with unique counts and index at least the order of an arbitrarily large general linear group. |
| [One label space](OneMode.md) | Only the two incident centers and a projective action on one slot enter the bound. A normal Sylow contributes a factor of one, subject to conditions on the augmentation filtration. The other two slots have no multiplicity restrictions. |
| [Direct sums](Sums.md) | Polynomial lists of candidate records per indecomposable comparison give exact counts with unique transcripts for arbitrary repetitions, including prescribed determinants over fields of arbitrary size. |
| [Diagram action](Diagram.md) | Under the geometric hypotheses the component count can be replaced by the actual action on the Dynkin diagram of the connected semisimple quotient. |
| [Combined bounds](Combined.md) | Transposition reduction applies to the one-mode verifier. For the diagram verifier the exact original word count is the order of the diagram image, which can be further reduced using its action on weight spaces. |

For a comparison verifier one word on positives gives promise UP, and a polynomial number gives promise FewP. A unique transcript for an exact count **including zero** gives both promise UP and promise coUP. A bound on the number of feasible records does not by itself provide a list covering them.

## Dependencies

The arguments specify their prerequisites separately. The all-input transposition bound uses the earlier record count. Sharp width estimates use [Qiao and Zhang, Theorem 8.10](https://arxiv.org/pdf/2612.33273#page=97) through [filtered transport](../TensorAmbiguityAndWidths/Widths.md). The one-mode proof uses the earlier [bounded-block label theorem](../TensorDeterminantsBeyondTriangularLabels/Blocks.md). The diagram results additionally depend on the earlier informal [geometric and Lie frame arguments](../TensorAmbiguityAndWidths/Certificates.md). The incidence construction and the numerical obstruction do not require any of those algorithmic results. No unique-maximum complexity hypothesis is assumed.

