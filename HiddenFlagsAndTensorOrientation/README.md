# Hidden flags and tensor orientation

Research notes for review. We study deterministic polynomial-time Turing reductions over $\mathbb F_3$ with ordinary three-tensor isomorphism as a **decision** oracle. The motivating problem is [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). The unrestricted question remains open here.

## Main result

Let $N$ be the explicit input size. On each of the three modes let $H_i$ be the image of the source tensor's actual automorphism group. Take
$$
      d_*=\min_i\left(\binom{\dim V_i}2-\nu_3(|H_i|)\right).
$$
[Theorem C](counting.md) recovers **all attainable determinant triples and one comparison for each** in total deterministic cost
$$
                  3^{O(\sqrt{d_*+1})}\operatorname{poly}(N)
$$
with ordinary TI decisions. The special-linear answer is positive precisely when $(1,1,1)$ occurs. Thus it suffices that **one** mode lose $O(\log^2 N)$ powers of three relative to the full general linear group. [Theorem E](counting.md) also counts every sign fiber exactly and gives a reversible indexing of its comparisons within this bound. The mode, its generators, its order and its invariant spaces need not be given. The loss is a valuation of an index, so the prime-to-three part of that index can be large.

The proof first recovers the action on this mode by finding a large orbit on each successive quotient. Samples inside affine subspaces of the orbit supply generators by an index argument. The other two modes then become a problem about isomorphisms of linear data. Units of an endomorphism algebra supply the missing signs from the kernel. The same method handles two moving quotients above a zero rectangle.

## Proof guide

1. [Index, local cut conditions and descent](counting.md). Theorem A recognizes the index bound and obtains a simultaneous comparison coset for a polynomial list of spaces, using the maximum loss on that list. Theorem B uses a hidden flag with small losses at individual cuts. Section 6 gives actions with this property and no nontrivial full cut. Theorem C gives the minimum over modes for three-tensors. Theorem D descends every cut bound simultaneously from suitable extensions.
2. [Coupled actions and intrinsic flags](algebra.md). Theorem 1 recognizes projections containing the full upper unitriangular radical of some flag with small blocks. Theorem 2 handles matched flags with small or special-linear sections, including coupled actions on many large sections. Sections 3, 4 and the irreducibility argument in Section 6 are used in the index proof. The last theorem also gives an independent route under a stronger numerical bound.
3. [Near comparisons and the auxiliary-query lower bound](circuits.md). A nearby reference suffices for matrix recovery under an all-comparisons rank bound. Low-rank contraction spaces allow a weaker coverage hypothesis for signs. A hidden rank-one reflection, even with extra triangular blocks, gives a lower bound with matching square-root dependence on the index loss in the auxiliary model.
4. [Removing a known group of ambiguities](structure.md). A comparison quotient by compatible finite subgroups can be represented by ordinary diagrams when a bounded tensor power contains the regular module as a summand. It works in modular characteristic. With polynomial automorphism lists and additional hypotheses on centers, fixed determinant products reduce to signs of unique comparisons. This reduction still calls a rigid sign oracle.

## How far this goes

The comparison set for a nonempty ordinary query is a coset. Its signs form an affine binary space. There are two distinct questions even for one product of signs. Can a source automorphism reverse that product? If it cannot, which sign does the cross-comparison have? In the one-mode family we get both answers and can also select the comparison of any specified index.

The [costed reductions](../UniversalEngineReductions/README.md) motivate asking for reversible witness information. Section 9 of the main proof gives an explicit accounting of every lift, using one sign bit per field determinant in a semisimple quotient and a commutator choice of lifts for large perfect factors. This avoids treating arbitrary feasibility or signed counting as an ordinary isomorphism decision. The earlier [parity argument](../TensorIsomorphismParityAndSylowSubgroups/README.md) and [signed counting result](https://hexagonmath.org/pdf/2612.09926v1) have a different scope. Their general decision bounds do not provide the oracle required to count or index witnesses.

A difficult test case is a tensor with only the unavoidable scalar automorphisms and three large modes. Its projected three-parts are trivial. The numerical bounds can then be exponential. After scalar removal the surviving comparison, if it exists, is unique, but its determinant can still be unknown. The auxiliary lower bound concerns methods denied the explicit tensor entries. It leaves open algorithms that derive new information from the entries themselves.

These are mathematical arguments for review. No priority claim or unrestricted equivalence is asserted.
