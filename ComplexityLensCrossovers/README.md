# Complexity Lens crossovers

Ten conclusions across arithmetic descent, graph and lattice isomorphism, topology, and group actions. The order reflects the size of the extension over the pinned project results and the strength of the new conclusion.

| Rank | Result | Exact scope |
| --- | --- | --- |
| 1 | [Rational determinant-one tensor isomorphism hides GI at every completion](BurnsideDescent.md#rational-graph-isomorphism-hidden-at-every-completion) | For each graph order \(n\ge3\), all of the constructed unmarked tensors are special-linearly equivalent at every completion of \(\mathbb Q\). Rational equivalence, even with unrestricted invertible maps in the modes, is exactly graph isomorphism. The tensors are absolutely indecomposable. |
| 2 | [GI-hard lattices with identical short vectors through \(N^\alpha\)](LatticeShells.md#2-gi-hard-isometry-with-common-shells-through-any-fixed-power-below-one) | Every fixed \(\alpha<1\) works for rank \(N\) with exact embedded configurations, improving the previous exponent below one half. Orientation-preserving isometry is GI-hard on the same outputs. |
| 3 | [One suspension erases a c.e.-complete retraction problem](Suspension.md) | All embeddings in the fixed nilmanifold family acquire continuous left inverses after one suspension. The unsuspended retraction problem is computably enumerable complete. |
| 4 | [Arbitrary nested Galois profiles for unmarked tensors](BurnsideDescent.md) | The Burnside marks realize every conjugacy-invariant nested color partition allowed by subgroup restriction. Ordinary and determinant-one transport recover exactly the corresponding graph witnesses, with exact finite-field lift counts. |
| 5 | [Rank-metric codes prescribe which subgroup tests detect torsor classes](LocalCoherence.md#exact-subgroup-detection-through-rank-metric-codes) | The surviving classes are dual to the quotient by the span of low-rank codewords. All linear rank-metric codes of minimum rank at least two occur, giving any detection rank up to the smaller mode dimension. |
| 6 | [Full-rank \(D_m^n\) lattice classification by graph pivots](LatticeShells.md) | For \(8\mid m\), \(m\ge16\), even unimodular rank-\(mn\) lattices with these roots correspond to true-twin-free graph charts up to pivot and relabeling. Feasible pivot sets give a complete invariant and an exact isometry count. |
| 7 | [Integral cup products recover the unsuspended obstruction](Suspension.md#integral-cup-products-recover-the-unsuspended-obstruction) | Lifting two degree-one classes with vanishing product is equivalent to a retraction onto the Heisenberg nilmanifold. The integral cohomology ring section problem stays c.e.-complete on the same family where all generalized additive cohomology sections exist. |
| 8 | [Sharp local-to-generic torsor defect](LocalCoherence.md#a-sharp-theorem-for-local-affine-witnesses) | With operator dimension \(e\) and target dimension \(u\), \(p^{eu-\max(e,u)}\) is the sharp maximum number of locally inhabited affine torsor classes for these transvection actions. Finite-field marked tensors realize the bound with equal witness counts in every finite fiber. |
| 9 | [Coherent modular actions with identical cyclic restrictions](LocalCoherence.md#coherent-lifts-for-modular-actions) | The split Postnikov shear problem with trivial action in degree eight has lift classes \(H^4(G;M)\times H^5(G;M)\) even for modular coefficient actions. Examples give arbitrarily many distinct lifts that restrict to the strict class on every cyclic subgroup. |
| 10 | [Exact subgroup-rank counts of invisible coherent actions](LocalCoherence.md#exact-counts-when-the-prescribed-action-is-trivial) | For trivial representations of elementary abelian groups, the rank-one through rank-five detection counts are explicit. Rank five is sharp in the stated family. |

The proofs also give the first squared norm of disagreement between the two framed graph lattices, equal finite-extension counts for arbitrary prescribed color coalescences, and an exact local-to-global criterion for the full rectangular operator space.

## Verification

The ten results have written mathematical proofs. Three supporting statements passed independent kernel and transitive-axiom audits in Lean 4.33.0.

- [Framed graph code](ComplexityLensFramedDisagreement20261130.lean) proves the exact two-port membership criterion and the site-cost inequality.
- [Local transvection cocycles](ComplexityLensTransvection20261130.lean) proves the reduction of a locally trivial transvection cocycle to an additive range-compatible map.
- [Axiom and source audit](Verification.json) records the exact Lean files and named results checked.

The proofs use deduction from the pinned MathProofs results and standard mathematical tools. The priority of the new combinations beyond the audited project sources remains unassessed. [Pinned MathProofs revision](https://github.com/Dugongue/MathProofs/tree/f14aec0aa60cc3d05e8069dcf9bc599f2ea57531)
