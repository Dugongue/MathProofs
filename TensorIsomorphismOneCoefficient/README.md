# Tensor isomorphism with one changed coefficient

**Ordinary finite-field tensor isomorphism reduces to comparing two multiplication tables that differ by one in a single entry.** Both are associative, unital, of dimension $6n+38$ for total input dimension $n$, with the same unit, a common radical of cube zero and semisimple quotient $K^5$. Their centers are scalar. The two algebra automorphism orders agree, as do their two ordinary tensor orders and their two special-linear tensor orders. The answer is unchanged whether the comparison asks for an algebra isomorphism, a GL transporter or an SL transporter. Any solution recovers an original transporter.

A different pair, still differing in a single coefficient, converts the answer to the sign of an exponentially large order gap. Here the stabilizers have deliberately **different** orders. This gives a sufficient condition for unambiguous isomorphism across five domains. The comparison itself remains open.

## Main proofs

| Chapter | Content |
| --- | --- |
| [One changed coefficient](Cubes.md) | The common algebra, exact transporter counts, one-entry reduction, comparison and residue hardness, and padding to subrank at least $N-N^{1-\theta}$. |
| [Determinant membership](Determinants.md) | Given an ordinary transporter, two nonadaptive exact SL order queries of the same format decide SL equivalence for every rectangular format and finite field. A construction with a prescribed determinant image handles noncyclic quotients. |
| [Amplification](Amplification.md) | Three order estimates without computing decomposition, growth rates, quiver and ring encodings, exact counting consequences and oracle examples. |
| [Window canonization](Windows.md) | Canonization using the largest individual restriction index, selection of a good ordering without being given one, batched defect queries and graph order equivalences. |
| [Triangular normalization](Flags.md) | Under successive pivot conditions, complete flags give deterministic comparison and exact order for GL and SL without a scaling anchor. Stronger arithmetic conditions give canonical copies with transporters. |
| [Orbit characters](Symmetry.md) | Many pairwise nonisomorphic GL and SL stabilizers with a common orbit character, including an explicit pair for every side at least 57, and elementary permutation degree bounds for classical groups. |

## How the implications fit together

Fix $0<\theta<\varepsilon\le1$ and $c\ge0$. Consider a promise on two cubes of side $N$ over $K=\mathbb F_q$.

1. Both are concise with scalar centroid over every extension, have subrank at least $N-N^{1-\theta}$ and admit the same nonzero determinant-one degeneration.
2. Their difference is exactly the fixed coordinate tensor $e_1^*\otimes e_2^*\otimes e_3$.
3. For either chosen group, GL or SL, the binary logarithms of their stabilizer orders differ by more than $N^{1-\varepsilon}(1+\log_2 q)^c$.

**Corollary.** If the question of which order is larger on these pairs has a promise UP verifier for one orientation, ordinary tensor isomorphism, graph isomorphism, explicit hypergraph isomorphism, isomorphism of unital finite-dimensional associative algebras and isomorphism of represented quivers with vertex and arrow relabelings all belong to $\mathsf{UP}\cap\mathsf{coUP}$ in the stated models. This also covers finite unital rings given by operation tables. One can instead use the multiplication tables above without the subrank restriction, and then even the algebra automorphism orders suffice.

**Proof.** [Cubes, Sections 3 and 4](Cubes.md) produce both orientations of the promised comparison by deterministic reductions from ordinary TI and its complement. The orientation can be reversed while preserving the sign of the specified input difference by selecting the common basis afresh. [Amplification, Section 4](Amplification.md) gives the other reductions to ordinary TI. Its Section 5 then recovers exact automorphism and transporter counts for graphs, explicit hypergraphs, represented quivers and ring tables. The field can be held fixed for the combinatorial problems. For algebraic inputs use the same field throughout. The conclusion for arbitrary finite fields requires a uniform hypothesis over those fields.

## Scope and corrections

* The [winner-class placement](../GraphAndTensorIsomorphismRecovery/README.md) of GI and TI follows from NP membership and [Gilboa, Goldberg, Koutsoupias and Nisan](https://arxiv.org/pdf/2510.19084v1#page=8). Recognizing the unique winner can still require a universal check. A two-level score with no valid word on negatives is in NP relative to every oracle. Accepting on the lower score and comparing two positive path counts are different conventions.
* The cyclic determinant criterion needs a transporter and the size of the effective determinant image. Even in dimension one, ordinary equivalence can split into several SL orbits. The two-query result uses **orders** and a **transporter**. It does not reduce SL decision to ordinary decision alone.
* On graph covers, small pointwise kernels on overlaps alone allow arbitrary GI already with two star forests. A quasipolynomial GI time bound supplies no polynomial-time estimate of small defect. The hypotheses on restriction indices, available labelings and recursive states are explicit.
* A faithful permutation action must retain the represented group. A decision reduction may discard it. Neither large permutation degree nor character coincidences settle a complexity separation.
* These are mathematical proofs. No priority claim or unconditional worst-case UP bound for unrestricted GI or TI is made.

See also [Isomorphism, stabilizer orders and orbit characters](../IsomorphismOrdersAndOrbitCharacters/README.md) and [Graph and tensor isomorphism recovery](../GraphAndTensorIsomorphismRecovery/README.md) for the earlier decomposition and counting results.
