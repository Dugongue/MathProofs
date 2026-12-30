# Selecting scalar fields for determinant-constrained tensor isomorphism

These notes give sufficient conditions and limitations for [Chen, Grochow, Qiao, Tang and Zhang, Open Question 1.9](https://arxiv.org/pdf/2306.03135#page=10). The unrestricted containment of special-linear tensor isomorphism in ordinary tensor isomorphism remains open. The main setting here is the four-element field and the [last determinant on a balanced cube](../SpecialUnitaryTensorDescent/OneCube.md).

For a unitary comparison of a cube $B$ to its coefficient conjugate, let $D(B)$ be the set of possible first determinants. The single-cube promise supplies existence of a binary presentation, fixes the other two determinants and identifies a positive answer with existence of a special binary presentation. A comparison itself is unavailable. The decision question is $1\in D(B)$.

## What can be selected

* [Field products](FieldProducts.md) proves existence of one algebra preserving the entire profile, with at most twelve fields of each degree. With a smaller algebra the largest field rank is at most four and there are at most three factors of any given degree. The proof uses a hidden descent. It does not give an input algorithm to select that algebra.
* [Intrinsic fields](IntrinsicFields.md) extracts one field by linear equations on fourth minors. On an infinite family of promised cubes all three singleton profiles occur. Every equivariant output with at most two ordinary tensor indices takes identical values across the three cases. Pair adjoints are scalar and nonzero invariant subspaces have dimension at least a third of the side.
* [Modules from slice ideals](SliceModules.md) allows an overcomplete field space. Two consecutive homogeneous pieces supply an algebra. A small annihilator can read the determinant without any restriction on the factor permutation group. An explicit family uses second minors and a single extra geometric point.
* [Quadratic recovery](QuadraticRecovery.md) recovers the original tensor hidden inside two embeddings that suppress information from usual contraction or adjoint tests. It calculates the change of determinant, including the frame factors on the same comparison.

## What to do with other algebras

* [Comparison algebra](ComparisonAlgebra.md) uses linear constraints on forward and inverse comparisons, then a common radical filtration. The largest simple rank still contributing to the answer cannot increase under refinement. Its last section shows why retaining one witness per answer can be much cheaper than retaining every comparison.
* [Matrix factors](MatrixFactors.md) retains a transported noncommutative algebra. The determinant weights on a natural module can cancel across all radical layers while the multiplicity modules still matter. The relative-copy construction allows any simultaneous correction by algebra units with trivial joint character.
* [Hidden blocks](HiddenBlocks.md) sums scalar shifts on moving labels, using a bounded number of anchors at a time even for trees of unbounded depth. This removes the logarithmic factor-count restriction for groups excluding a fixed alternating section, including all solvable groups. This is a sufficient group hypothesis. The construction does not test whether an unknown group satisfies it.

## What these methods cannot assume

* [Equivariant lists](EquivariantLists.md) rules out one universal strategy even for cubes with scalar pair adjoints. A short list invariant under the special unitary stabilizer need not contain any flag with small ranks over its layer fields. On these examples the matrix factors can instead be cancelled.
* [Fixed markers](MarkerBounds.md) gives matching logarithmic thresholds for active parameters when ordinary attachments must lift all and only the determinant-kernel automorphisms of bare semisimple module data. Extra tensor constraints or a decision reduction can escape this model.

## Combining the tests

Keep the original comparison and any extracted spaces as named roles. Each occurrence of a determinant has a frame ratio and a weight modulo three. Use multiplication of determinant lines for direct sums and filtrations, inversion for duals and the opposite dimension as exponent for tensor products. In particular a square-zero operator identifies two layer maps and makes the weight twice the original one. Three identical occurrences disappear. A field module need only pay for an exterior algebra in its rank over that field.

For tests using guessed marks, verify the algebraic shape and constrain all comparisons in that branch to carry the marks. A polynomial disjunction is sound if each branch imposes the true requested determinant. One successful branch retaining a desired witness suffices. In contrast, a promise about an unknown group cannot be used in an arbitrary disjunction unless it holds on every relevant branch or has an independent soundness check.

The remaining problem is to produce such a covering family, or an equivalent ordinary comparison, on arbitrary inputs. A large field degree is harmless in the tests here. Large uncancelled ranks, missing transported structure, and unconstrained permutations of equally placed factors can still defeat them. None of the size bounds excludes a general polynomial-time decision reduction.
