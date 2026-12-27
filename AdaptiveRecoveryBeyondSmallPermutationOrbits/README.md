# Adaptive recovery beyond small permutation orbits

Research notes for review. The unrestricted deterministic polynomial-time reduction of special-linear tensor isomorphism over the ternary field to ordinary tensor isomorphism remains open. The [single cubic reduction](../JointDeterminantRecoveryAndASingleCubicKernel/ten-cubic.md) permits working with the sign on the output quotient of a symmetric product. All comparisons retain the original transporter conditions.

## The obstruction

[Exponential marking orbits](eleven-geometry.md) gives a cubic family on which successive small orbits of exactly enforceable markings cannot shrink a large general linear action. Even the exact linear span and valid determinant cancellations can leave large factors. The width argument uses the prior finite-field theorem for fixed tensors. This disproves universal coverage by that specific combination. The sign on the example itself is easy.

## Four ways to make progress

* [One-sided triangular actions](eleven-triangular.md) need only a verified family of shears on the target. Their positive lifts split an unknown flag into a small list of positions at each step. The resulting subgroup calculation recovers all signs even though it omits most of the original orbit.
* [Line and plane probes](eleven-planes.md) recognize projected groups containing the special linear, symplectic or special orthogonal group in dimension at least seven over the ternary field. Ordinary queries on the quotient by a specified plane recover hidden perpendicular spaces. A separate extension-field procedure uses positive lifts of elementary matrices.
* [Syzygy summands](eleven-algebra.md) supply actual finite permutation data from cubic kernels on the quadratic space and its annihilator. The example admits a positive-dimensional geometric family of rank-two quadrics, but its syzygy summands yield small steps.
* [Saturation and factor removal](eleven-arithmetic.md) use sparse diagonal weights and an order comparison to isolate independent factors. The determinant calculation identifies when one large factor can change the sign and when its action can be removed.

## What remains

One can now handle the counterexample by probing its projection or by triangular normalization. On a general input the size of a surviving matrix algebra does not imply a large projected group of either kind. Coupled actions can also become small after the first projection is fixed. In particular, if the true projected group is trivial, every orbit is a singleton but its image in a second presentation is still unknown. The next missing step is a constructive source of correspondences or a direct sign calculation for these remaining cases.
