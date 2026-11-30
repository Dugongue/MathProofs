# Determinant signs of local centroid-ring isomorphisms over F3

For raw ordered multiplication tables of even-length commutative local rings over \(\mathbb F_3\), ask for a ring isomorphism of specified ground-field determinant. The odd self-automorphism test is the self-comparison with determinant \(-1\). The relative-orientation test is the comparison with determinant \(+1\) on ordinarily isomorphic pairs whose automorphisms are all even. These tests give the signs of the induced centroid maps in the rank-two dot-product reduction.

| Proof | Sufficient scope |
| --- | --- |
| [Complete intersections](CompleteIntersections.md) | One ordinary TI comparison if the associated graded is a complete intersection. With exactly two even relation degrees, at most two dimensions of minimal relations carry the sign. |
| [Gorenstein rings](Gorenstein.md) | One ordinary TI comparison for even residue degree, for radical fourth power zero at any residue degree, and for small intrinsic annihilator defect. |
| [Cubic Frobenius pairing](CubicFrobeniusPairing.md) | One ordinary TI comparison on scalar-residue socle-degree-four rings with small quadratic relations and the specified alternating-form defect. Gives unbounded sign-rigid non-complete-intersection examples. |
| [Principal ideals](PrincipalIdeals.md) | One ordinary TI comparison with recursively small odd Jordan multiplicity spaces from intrinsic principal ideals. Even multiplicity ranks need no bound. |
| [Slice ratios and search](SliceRatiosAndSearch.md) | Deterministic polynomial-time algorithms for field-valued ratios of slices, and a separate polynomial-query ordinary TI algorithm when a small intrinsic tangent configuration spans the tangent space. |
| [Free centroid modules](FreeCentroidModules.md) | Exact cancellation of arbitrary inner-centroid signs at even total relative rank under the stated freeness conditions, and exact smaller-ring transfer at odd rank. |

The arbitrary even-length centroid-ring sign test remains open here. In particular the results do not cover arbitrary scalar-residue cube-zero rings, where the additive Frobenius kills the radical and both radical layers can be large. That class already occurs as the centroid in the rank-two reduction. [Background on the ordinary versus special-linear TI question](https://arxiv.org/html/2306.03135v2#S1.SS5)

The reductions are written proofs. [FourthPower.lean](FourthPower.lean) passed an independent Lean kernel and transitive axiom audit for the square-class lemma in the Gorenstein result. Publication priority is unverified.
