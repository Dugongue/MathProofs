# Eleven theorems combining results across MathProofs

Local normal forms, determinant characters, and finite counting methods recur across the repository. The results below use those common structures to widen the input classes, replace multiple tests by one, or retain information that individual results discard.

| Result | Scope |
| --- | --- |
| [Rational determinant-constrained tensor isomorphism](RationalSemisimpleReduction.md) | One ordinary tensor-isomorphism instance for rational semisimple multiplication isotopes with normal centers, arbitrary real ramification, and any prescribed determinant triple. A supplied tower also covers the stated nonnormal centers. |
| [Graphical residues over finite local rings](GraphicalFiniteLocalRings.md) | Graph isomorphism equivalence and exact transporter recovery for the graphical-residue class over explicitly presented finite local rings, including mixed characteristic and nonprincipal maximal ideals. |
| [Binary-degree extension tests](SemisimpleExtensionSpectra.md) | Decide all three determinant constraints for semisimple finite-field multiplication isotopes in time polynomial in the input and the bit length of the extension degree. |
| [Projective compression over finite rings](FiniteBaseProjection.md) | Compress an entire finite projective scheme using only residue-field width bounds. Every lift retains the full scheme, including its nilpotent structure. |
| [Inversion on infinitesimal grids](InfinitesimalGridInversion.md) | Replace inversion steps by ordinary Polynomial Calculus on thickened finite grids, using the defect rank at the underlying grid points. |
| [Center interfaces for epimorphism counts](EpimorphismCounts.md) | Count maps onto perfect groups with products of simple factors modulo their centers, using bounded intersections of factor centers along a supplied decomposition. |
| [Unanchored Walsh MUB equivalence](WalshEquivalence.md) | A cross-Gram invariant recovers the computational basis intrinsically and reduces unanchored equivalence to extended-affine equivalence. An infinite maximal family meets the criterion. |
| [Robust joint measurements](JointMeasurements.md) | Approximate polynomial moments certify exact joint measurability after a quantified visibility correction, for any number of projective measurements and arbitrary ranks. |
| [Local graph edit and routing profiles](GraphOptimization.md#bounded-width-locality-for-joint-graph-edit-profiles) | Joint profiles are determined by bounded-dimensional Weisfeiler–Leman equivalence when the anchor scopes have bounded treewidth, even with arbitrarily many anchors. |
| [Graphon limits for local edit sensitivity](GraphOptimization.md#graphon-limits-for-mixed-local-edits) | The scaled mixed finite differences for vertex and edge edits have explicit joint limit laws under cut convergence. |
| [Directed routing with prescribed abelian voltage](GraphOptimization.md#directed-rural-postman-with-prescribed-finite-abelian-voltage) | Single-exponential dependence on required components for directed rural postman, with a prescribed finite abelian label sum and approximation for rational costs. |

## Sources and verification

The source review used the only public branch of MathProofs at commit [f3a4a45](https://github.com/Dugongue/MathProofs/tree/f3a4a45de00d931eaa44dacf868eeb8b39df19af). The snapshot contained 6,169 tracked files across 613 top-level directories and 35 root files. All snapshot files matched the Git blob inventory. The review indexed headings and declarations across the repository and read the full arguments behind the combinations above. Each proof links to its specific inputs.

The eleven results have written proofs. The Mathlib-only [finite-algebra lifting lemma](FiniteSubalgebraLift.lean) used in the projective compression proof passed an independent Lean 4.33.0 kernel and transitive-axiom audit. Its dependencies are `propext`, `Classical.choice` and `Quot.sound`. The other parts of the compression theorem and the ten other theorems are proved in prose. Publication priority remains unestablished.
