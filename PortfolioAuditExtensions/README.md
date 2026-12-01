# Thirteen extensions of tensor and quiver isomorphism results

[Audit of the ten-result assessment](Assessment.md) identifies the published questions already addressed, compares the exact hypotheses, and records the broader claims left open. The following thirteen results have written proofs. Their priority beyond the overlap reviewed in the audit remains provisional.

| Result | Scope |
| --- | --- |
| [Cyclic special-linear closure comparison](QuiverExtensions.md#1-cyclic-special-linear-closure-comparison-by-doubling) | Fixed vertex bound, arbitrary cycles, and a fixed-dimensional mixer. Deterministic geometric comparison and constructive circuit separation. |
| [Cyclic affine fixed-weight comparison](QuiverExtensions.md#2-cyclic-fixed-weight-comparison-and-circuit-witnesses) | Unrestricted vertex count, a specified numerical weight template, arbitrary characteristic, and a separating circuit. |
| [Cyclic projective quotient comparison](QuiverExtensions.md#3-cyclic-projective-quotients-with-bounded-arrow-mixing) | Unrestricted vertex count and fixed-dimensional mixing. Deterministic semistability, equality in the projective quotient, and equal-weight circuit witnesses for distinct points. |
| [All-characteristic three-slice encoding](QuiverExtensions.md#4-entire-quiver-orbit-closures-in-three-slices-in-every-characteristic) | Full ordinary quiver closures and transporter schemes, with preservation of directed orbit order and shortest cocharacter chains. |
| [Arithmetic determinant-one quiver transport](QuiverTransport.md#binary-coded-extension-queries) | Polynomial bit time over varying finite fields, with unrestricted vertex count and binary-coded extension degree. |
| [Geometric determinant-one quiver charts](QuiverTransport.md#geometric-transporter-charts-with-several-constrained-vertices) | Explicit charts and actual geometric transporters for fixed numbers of constrained vertices and parameters. |
| [Sharp infinitesimal stabilizer probability](FiniteStabilizers.md#1-the-sharp-infinitesimal-stabilizer-law) | Exact leading term for random concise tensors over each fixed finite field, with a typical one-dimensional exception. |
| [Sharp finite local ring stabilizer probability](FiniteStabilizers.md#2-the-sharp-stabilizer-law-over-finite-local-rings) | Exact leading term for free tensors over any finite commutative local nonfield, conditioned on concise reduction. |
| [Typical exceptional local-ring stabilizer](FiniteStabilizers.md#3-the-typical-exceptional-group-over-square-zero-and-principal-local-rings) | Additive exceptional group for square-zero local rings and finite chain rings, including mixed characteristic. |
| [Exact cluster-graph multiplicity threshold](FiniteStabilizers.md#4-exact-filtered-multiplicity-degree-for-cluster-graphs) | For the stated clique-size range, the first separating edge degree is the smaller clique count, including the previously bounded family at \(n=6m^2\). |
| [Geometry of the infinitesimal exception locus](FiniteStabilizers.md#5-the-maximal-components-of-the-geometric-infinitesimal-stabilizer-locus) | Exact codimension and three maximal-dimensional components over an algebraic closure for \(n\ge 34\). |
| [Conjugacy with only a right inverse](ProofComplexity.md#longest-chain-detection-for-one-sided-conjugacy) | Exact PC degree on longest-chain-detected instances over every field, including the stated square-zero pairs. |
| [Congruence with only a left inverse](ProofComplexity.md#exact-congruence-degree-with-the-reverse-inverse-alone) | Exact PC degree for symmetric and alternating forms, including characteristic two. |

The degree needed to derive a missing inverse equation also lies in a one-degree interval. This bound is additional to the thirteen theorems listed above. [Missing-inverse bound](ProofComplexity.md#a-sharper-bound-for-recovering-missing-inverse-equations)

The theorem proofs are mathematical prose. The [Lean companion](Core.lean) independently verifies the modular quotient identity used in the extension query, with only the standard Lean axioms. The exact arithmetic controls exercised 22,066 small cyclic root tests and one 4,097-bit extension degree. The graph restriction controls cover 29 small cases. The quiver checks cover 49,344 marker choices, 1,212 frame and tangent ranks, and 2,737 Schur determinant cases. Neither set of computations is used to infer the general theorems.
