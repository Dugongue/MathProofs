# Joint determinant recovery and a single cubic kernel

Research notes for review. The unrestricted deterministic polynomial-time reduction from special-linear to general-linear three-tensor isomorphism over the ternary field is open here.

## Main result

[One cubic kernel](ten-cubic.md) gives a constant-query equivalence between unrestricted special-linear decision and a prescribed sign on the kernel of ordinary multiplication from $V\otimes Q$ onto $S^3V$. Here $Q$ is a subspace of quadrics, the dimension of $V$ is one modulo four and the codimension of $Q$ is even. The sign must be realized by a map on $V$ carrying the original quadratic space to its partner. The construction uses [the output-only character gadget](ten-algebra.md), which also gives a separate single-map quartic replacement for the earlier degree-six transfer.

## Recovery and its limits

* [Joint signs from transporter equations](ten-joint.md) constructs a linear category from degree-bounded consequences of the actual equations in both directions. It counts multiplicities across all selected modules before testing signs. Polynomial-depth adaptive marking is permitted under explicit list and feasibility hypotheses.
* [Restriction to arbitrary tensor subquotients](ten-arithmetic.md) bounds the size of the simple matrix factors after aligning the ambient spaces and restricting to the subquotients. In the cubic construction one can also work directly with the degree-two quotient and retain the original transporter equations.
* [Flag and linear-span obstruction](ten-geometry.md) exhibits an unavoidable step of order $n^6$ for the four-space transfer and of order $n^3$ for the cubic transfer. The latter example forces a large surviving factor even with the exact unmarked linear span. Recovering its permutation action first does solve the example.

## Remaining question

On the cubic test, can one identify affordable markings from the entries of the two instances whenever the surviving sign factors are large? A sufficient result would provide a polynomial sequence of such markings with polynomial candidate lists, ending with logarithmic surviving matrix sizes at fixed truncation degree. The signed-permutation example shows why improving the truncation degree alone cannot prove this criterion. It gives no lower bound against unrestricted ordinary decision queries.
