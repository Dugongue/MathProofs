# Unique maxima and hidden symmetries in tensor comparison

Informal mathematical proofs for review. We study dense three-tensors over explicitly presented finite fields with independent changes of basis on named spaces. Ordinary TI uses GL in each slot. Special-linear TI uses SL. The unrestricted reduction in [Chen, Grochow, Qiao, Tang and Zhang, Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) and unrestricted membership of both problems in $\mathsf{UP}\cap\mathsf{coUP}$ remain open here. There is no priority or formal verification claim.

A promise $\mathsf{FUP}$ count here includes zero. On every promised input precisely one polynomial-time computation accepts and returns the count. Keeping this computation only for a positive count, or only for zero, gives the two unambiguous decision procedures. No recognition of a promise is implied unless specified.

## Direct algorithms

| Hypothesis on the ordinary projection to one pencil mode | Result |
| --- | --- |
| It contains an unknown Singer cycle on each input. | [Singer](Singer.md) gives exact unambiguous counts for both actions over every finite field. Recognition of this group property is in $\mathsf{UP}$. With polynomial intrinsic field size, ordinary decision queries alone suffice for deterministic exact counting. |
| It lies between the derived orthogonal group and the semisimilitudes of an unknown form over a hidden field of given degree. | [Forms](Forms.md) gives exact unambiguous counts in odd characteristic and label dimension at least six over that field. For fixed odd base field, supplied embeddings and label dimension at least ten over the extension, the algorithm is deterministic polynomial time. |
| It contains independent natural linear or symplectic groups on hidden summands of specified distinct dimensions and obeys the stated upper containment. | [Blocks](Blocks.md) gives exact unambiguous counts in all characteristics. A single symplectic group needs no upper containment assumption. |

These algorithms allow simultaneous equations on products of powers of determinants. Each uses [the projective slice count](../TensorComparisonBySliceRankAndSymmetry/Projective.md) on a spanning list. The proofs specify where they use earlier diagram and triangular transport arguments. They are independent of the proposed unrestricted maximum certificates.

For Singer cycles, the structural input is [Kantor's theorem](https://pages.uoregon.edu/kantor/PAPERS/Singercycle.pdf). An independence test over the hidden field uses ordinary TI queries with up to three-term sums of basis vectors as proposed images. Its complexity is polynomial even for a large hidden field. The subsequent traversal to recover the embedded field uses time polynomial in the cardinality of that field.

## What can be done with maxima

In $M$ every negative input has no valid words and every positive input has exactly one word of highest score in a polynomial range. This allows arbitrarily many lower words.

* [Two hyperplane sections](Sections.md) uses only this definition. It represents the answer by the larger rank-one population of two equal-dimensional sections of one binary symmetric matrix space. Both populations are powers of two, separated by a factor at least $2^{D^{1-\epsilon}}$ in matrix side length $D$, for any fixed $0<\epsilon<1$. Both have explicit points. A one-sided unambiguous comparison of these populations would give both decisions in $\mathsf{UP}\cap\mathsf{coUP}$ under their $M$ placements.
* [One exact order](Orders.md) uses the stronger property that every reported order divides the actual order and exactly one record reports it. A single affirmative test at one specified order per format, against promised exponentially larger multiples, suffices to select that record. A separate valuation version works without the record assumption.
* [Frobenius orbits](Orbits.md) shows how to force a polynomial batch of full records using just the aggregate dimension and a single aggregate count of orbits of geometric components, under a bound on cycle lengths. A second version uses weighted short cycles of a specified Frobenius power without a period bound.

The last two transfer results identify exactly when they use [full-order records](../TensorUniqueMaxima/FullOrder.md) and [successive determinant calculations](../DisconnectedStabilizersAndTensorComparison/counting.md). Those results depend on earlier structural and frame proofs. The unrestricted one-sided tests and the aggregate data are not supplied by membership in $M$.
