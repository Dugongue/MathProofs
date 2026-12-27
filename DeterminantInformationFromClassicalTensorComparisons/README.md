# Determinant information from classical tensor comparisons

Research notes for review. The unrestricted special-linear reduction to ordinary three-tensor decision over the ternary field remains open. The target is the containment direction of [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135).

## Where the bit resides

[Classical changes of group](twelve-oracles.md) compares symplectic, orthogonal and quadratic-extension unitary lifts. On a common family made from even-dimensional local algebras, the same orientation problem appears on symmetric trilinear forms, alternating trilinear forms and formal cubics. On the doubled orthogonal space it becomes a prescribed spinor class on a simultaneous isometry. Ambient determinant one is automatic there.

The graph proof separates one transporter sign from the sign subgroup of the automorphisms. In general one need not recover either a witness or generators if an ordinary query can certify a proposed sign directly. The notes below give sufficient conditions.

## Direct tests

* [Coupled classical blocks](twelve-classical.md) handles a graph of perfect pairings, including loops and odd cycles. A symmetric pairing allows a simultaneous reflection. An alternating pairing determines the missing bit by Pfaffian congruence. The certificate is checked on the tables. A separate group argument explains when it must occur.
* [Extension-linear projections](twelve-arithmetic.md) permits arbitrary common finite extensions and unknown correlations between large special linear projections. Scalar norms supply the edge equations. The forms themselves may be only ternary-trilinear.
* [Moving Pfaffians](twelve-geometry.md) uses formal ratios after cancellation. A bounded sum of ternary digits in the exponents allows a small query even for large ordinary degree. Finding a regular label is randomized unless suitable labels are supplied.
* [Balanced products](twelve-algebra.md) targets the [single cubic reduction](../JointDeterminantRecoveryAndASingleCubicKernel/ten-cubic.md). Each output layer has several presentations obtained by moving powers of the adjoint radical between the two inputs. The determinant can be measured on the image or recovered by removing the kernel contribution.

## Boundary

The first two direct tests assume the block matches, or require a way of covering all relevant matches. The third needs low weight after cancellation. The last can leave a single large multiplicity space. Ordinary equivalences between classical tensor problems do not ensure any one of these properties. In particular a trivial stabilizer may leave an unknown sign between two presentations even though its own sign subgroup is known.
