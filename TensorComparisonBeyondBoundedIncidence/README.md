# Tensor comparison beyond bounded incidence

These informal proofs study exact comparison counts, including zero. The field is finite and explicitly presented. Tensor systems may have named spaces, repeated slots and duals. Ordinary and special-linear comparisons are abbreviated GL and SL. Individual theorems specify any additional restrictions on arity, field size and stabilizers.

**The main distinction is between arbitrary incidence and unrestricted tensors.** For smooth stabilizer schemes with one-dimensional maximal-torus weight spaces, the first two results below impose no incidence bound. The corresponding polynomial-time statements use further sufficient hypotheses. These proofs do not place unrestricted graph isomorphism or tensor isomorphism in $\mathsf{UP}\cap\mathsf{coUP}$.

## Arbitrary incidence

* [Compressing multiplicative equations to small permutation actions](Compression.md) reduces exact counts to permutation String Isomorphism and finite-field factorization. This gives unambiguous quasipolynomial time, deterministic at polynomially bounded characteristic. A simultaneous matrix projection turns potentially enormous prime-power precisions into ordinary colors and one polynomial-size cyclic coordinate per relevant prime. No automorphism generators are needed to produce the projection.
* [The graph reduction](Compression.md) replaces the string oracle by ordinary GI under an arithmetic condition on the torsion of the coefficient exponent matrix. It holds in particular for a connected geometric diagonal stabilizer of the tensor equations. On this family, both GL and SL membership in $\mathsf{UP}\cap\mathsf{coUP}$ are equivalent to GI membership there. The two directions are proved separately. The reduction to GI uses a graph coset followed by an abelian calculation for determinant restrictions. An answer from the GI oracle is an additional input to that procedure.
* [Detecting connected reflections without tangent curves](Contractions.md) proves the geometric step also works for nonsmooth stabilizer equations whenever the line decomposition is supplied or found and passes the distinct-weight test. Taking rational points of opposite contraction groups over a different field for each direction avoids a common splitting field. This result applies to all the geometric comparisons in these notes.

## Polynomial time with a unique successful computation

| Proof | Sufficient conditions and conclusion |
| --- | --- |
| [Support decomposition and rescaling](Support.md) | Exclusion of any fixed topological clique on the incidence graph suffices for exact unambiguous counts, with deterministic polynomial time at polynomially bounded characteristic. The test is on the graph **before** adding Frobenius arrows. The recursive algorithm accepts further dense examples. |
| [Hidden normal subgroups](Graph.md) | A bound on the number of orbits and the represented augmentation rank of each local projection of the normal $p$-core gives two-sided promise unambiguity for graphs. The note proves direct finite-field tensor versions, and a geometric variant that can use the group of permutations admitting actual scalar lifts. |
| [Rational matrix algebras and chambers](Weights.md) | A test using small multiplicities in a rational matrix algebra gives deterministic GI and unambiguous GL and SL counts on passing inputs. The tensor cases include controlled repetitions of simple root systems with bounded central rank. Section 9 gives a hidden family of concise three-tensors with arbitrarily many factors of type $A_1$ on which GL and SL decisions are each many-one equivalent to GI over every fixed field. |

The geometric results start with the line decomposition and weight calculations of [Descent](../TensorStabilizersByFlagsAndWeights/Descent.md), with the correction described below. The graph and direct tensor theorems of [Graph, Sections 1–6](Graph.md) and the hidden three-tensor construction of [Weights, Section 9](Weights.md) are independent of that descent. No proof here assumes a general unique-maximum theorem.

### Correction in positive characteristic

The original version of Descent used first-order entries to order the weight lines and then used that order to triangularize polynomial curves. In small characteristic a higher coefficient may move a line in a direction absent from the derivative. The corrected [Sections 3 and 8](../TensorStabilizersByFlagsAndWeights/Descent.md) include every positive-degree coefficient when testing for directed cycles. The quadratic binary form example there exhibits the problem in characteristic two. [Contractions](Contractions.md) gives an independent way to decide the same root question, using common unitriangularity of two finite groups.

### Reading the complexity statements

A total count with a default of zero on failed tests gives a language of passing pairs with positive count. The default makes no assertion about the actual isomorphism type outside the tested domain. On a promise the claimed uniqueness applies on the promise. When a count has one successful computation for each input in scope, testing that count for positivity or zero gives the two respective unambiguous verifiers. None of these conclusions requires an unambiguous guess of an arbitrary isomorphism.
