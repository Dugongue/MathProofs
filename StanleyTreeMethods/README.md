# Reconstructing trees from two marks and from central cuts

**Stanley’s conjecture remains open here.** The ordinary chromatic symmetric function records proper colorings without designating any vertex. These written proofs give sufficient conditions for it to distinguish a tree from every other tree. They also prove a reconstruction theorem when exactly two vertices carry the same mark. There is no claim of formal verification or priority.

## A consequence for ordinary trees

Take any tree on at least three vertices. Choose two vertices anywhere. Attach $p$ leaves to every other vertex and $q$ leaves to each chosen vertex, for **any distinct positive integers** $p,q$. The ordinary chromatic symmetric function determines the resulting tree even among rivals with no prescribed construction. The two sites can be adjacent or far apart, and neither needs to be a centroid.

The proof first reads the sizes of the stars obtained by separating all the nonleaves. It then distinguishes the terms where the exceptional sites stay together from those where they separate. This recovers a forest polynomial with two indistinguishable marks. To recover the tree, we compute the sum and product of the two endpoint polynomials. Their product needs a correction for connected sets that overlap on the path between the marks.

| Proof | What it recovers |
| --- | --- |
| [Two indistinguishable marks](TwoMarks.md) | A weighted, vertex-colored tree from its component data with an unordered marked pair. The last section proves the leaf result above and allows more general pairs of attached pieces. |
| [Central pieces](Core.md) | A colored forest polynomial from successive layers of the ordinary polynomial. A single exceptional piece can identify the root even when its order equals that of the other pieces. |
| [Two ends of a central edge](Centroid.md) | A pooled set of branches, followed by their assignment to the two ends. The size and multiplicity bounds allow balanced edges. |
| [Differentiating and reversing weights](Derivatives.md) | An arbitrary large branch when the remaining branches are small, and products of several large branches even with the highest weight missing under explicit separation conditions. |

In the two-site example, $p=q$ would eliminate the information distinguishing the exceptional sites. No step above supplies such information for every unmarked tree. The [original question](https://doi.org/10.1006/aima.1995.1020) asks for reconstruction from the ordinary function alone in every case.
