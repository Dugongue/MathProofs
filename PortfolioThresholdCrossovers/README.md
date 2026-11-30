# Sphere thresholds, tensor growth, and arithmetic witness transfer

This package contains twelve hand-proof results from four research routes. The audit used the full tree inventory of the pinned repository, targeted GitHub proof and local Lean source reads, and read-only DAG queries. Novelty comparisons are to the inspected portfolio. [Pinned MathProofs snapshot](https://github.com/Dugongue/MathProofs/tree/a5bbaad81c50355d78cf34408ab97bb4e411aaa0) · [Top-30 benchmark](https://github.com/Dugongue/MathProofs/blob/a5bbaad81c50355d78cf34408ab97bb4e411aaa0/PortfolioTop30/README.md)

## Sphere extension

1. **Every even sphere has an exact ambient-dimension threshold.** For \(S^n\) with \(n\) even, extension on compact PL manifold sources is decidable through dimension \(2n\). At dimension \(2n+1\), one fixed smooth source with fixed marked \(n\)-spheres and one varying degree encodes halting.
2. **There is a decision criterion with no dimension bound.** On any finite pair with finite \(H^{2n}(X,A;\mathbb Z)\), extension into the even sphere is decidable. The proof also specifies a more general sufficient vanishing condition on rational cup products.
3. **Simple connectivity and low-dimensional marks shift the exact threshold.** For simply connected smooth sources and \(\dim A\le 2n-2\), the first undecidable dimension is \(2n+2\). This holds for closed sources and compact sources with connected nonempty boundary.
4. **The marking dimension is itself a sharp threshold.** In ambient dimension \(2n+1\), allowing marks of dimension \(2n-1\) restores halting-completeness even for simply connected sources. The harder families retain individual extendability after inverting 2 and 3, with halting-complete compatibility. [Sphere proofs](Topology.md)

## Alternating tensors

5. **One nested flag computes the slice rank of any alternating tensor.** This gives a linear-factor criterion for minimum nonzero slice rank and a closed formula below rank \(2d-2\) in arity \(d\).
6. **Tensor-power slice growth on the minimum border partition locus has an exact formula.** For a product of a \(b\)-dimensional volume form and a divided power of a symplectic form of rank \(R\), the arity-\(d\) asymptotic slice rank is \(d(R/(d-b))^{(d-b)/d}\) in every characteristic. Pure divided powers have slice rank \(R^m\) in every \(m\)-th power. On the top cup tensor of \(T^{d-2}\times\Sigma_g\), single-copy slice rank \(d\) grows at rate \(d\,g^{2/d}\). The existing Pfaffian rigidity and border partition-rank theorems are upstream inputs. [Slice-rank proofs](AlternatingSlices.md)

## Integer rank-two geometry

7. **Exact unit-determinant supports are precisely chordal outerplanar graphs.** Every graph in that class has a polynomial-bit realization as an induced graph of primitive integral lines.
8. **Partial edge signs admit exact counts in polynomial time.** The formula uses sign constraints within polygon blocks and glues witnesses at articulation vertices.
9. **The signed edge scheme has a product presentation.** For a connected support with \(b\) blocks, its edge equations give \(\mathrm{SL}_2\times\mathbb A^{b-1}\) over \(\mathbb Z\). Nonedge restrictions determine the induced realizations inside its integral points.
10. **Every modulus has an exact lifting test.** Primitive residues lift to an induced integer realization exactly when their edge determinants match the specified signs modulo that modulus. The algorithm does not require prime factorization. [Integer rank-two proofs](LatticeTensor.md)

## Smooth affine rational points

11. **The degree-eight rational-point reduction preserves witnesses and supplies local points.** Every input rational solution gives exactly one rational point on the smooth geometrically integral output. The output has integral points at every finite prime and a real point, with a fixed partial derivative equal to one at those points.
12. **Every global function field has an exact smooth affine restriction.** Existence of a point on an arbitrary affine system reduces to a smooth geometrically integral affine hypersurface finite étale of degree \(p\) over affine space in characteristic \(p\). The output can have adelic points on every input. Each global solution gives exactly \(p\) output points. [Arithmetic proofs](Arithmetic.md)

## Portfolio assessment

The sphere package is the strongest candidate. It upgrades the existing dimension-five result into a classification indexed by the sphere, the ambient dimension and the dimensions of the marks, and adds a cohomological decision criterion without a dimension cap. It belongs with the prior manifold entry when the overall ranking is updated. The arithmetic package is a direct upgrade of the existing smooth rational-point entry: it adds prescribed local solvability, exact finite witness fibers, and the positive-characteristic global-field endpoint. The tensor-power theorem extends the alternating/Pfaffian branch beyond single-copy partition and border rank. The exact integer graph results extend the rank-two witness construction with a full support and lifting theory.

All new proofs are informal. Formal verification and external priority are unassessed.
