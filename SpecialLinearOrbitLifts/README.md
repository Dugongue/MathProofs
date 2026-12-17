# Special-linear tensor orbits and ordinary isomorphism

[Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135) remains open in unrestricted polynomial complexity. These results concern actual complex orbits.

* [One scalar on every ordinary orbit](OrbitLift.md) separates the special-linear orbits even on the null cone. For orbit closure degree D the least positive overlap gap equals the finite scalar period and is realized in degrees at most 2D². The coefficient matrices can be very large.
* [Marking algebraic summands](Marking.md) gives a polynomial-time Turing reduction to ordinary TI for identifiable framed lists with split labels or a bounded permutation base. For general sums on cubes of side n it applies from tensor entries with n+3 through ⌊4n/3⌋ summands. Section 5 realizes the signed path and prefix predicates inside one ordinary orbit.
* [Arbitrary matrix nets](GeometryLift.md) gives a sharp quadratic bound on the additional finite period after accounting for the centers. It applies even when the determinant vanishes identically. The examples attaining the bound in infinitely many sizes are polystable with irreducible determinant.
* [Tripartite cancellation](PeriodLift.md) determines the character ambiguity from diagonal configurations on arbitrary cores. Two explicit auxiliary tensors jointly preserve the original special-linear test. The enlarged tests are still special-linear.

The common quantity is the scalar stabilizer. When it is finite its order is the least common multiple of the mode sizes times the order of the stabilizer character image. The first proof detects that order by degrees, the second recovers transporter characters on a promised class, the third bounds the image for nets and the fourth computes how it changes under tensor products.

These written proofs extend [Complex special-linear tensor orbits](../ComplexSpecialLinearTensorOrbits/README.md). They have not been formally verified. No priority claim is made.
