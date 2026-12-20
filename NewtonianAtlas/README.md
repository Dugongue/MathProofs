# Newtonian prediction and control

## One specified orbit

For a collision-free three-body trajectory the two closest bodies can be much nearer to each other than either is to the third. The analysis separates the scale of a binary passage from that of a simultaneous three-body approach.

* [Second separation](Separation.md) gives an input bound on the latter scale from nonzero centered angular momentum.
* [The encounter atlas](Atlas.md) switches between ordinary evolution and regularized close-pair equations. It bounds bit time polynomially in normalized physical parameters and requested precision, with no supplied bound on the minimum binary distance.
* [Hardness on the same promise](LowerBound.md) puts a gap version of nonzero-angular-momentum prediction at fixed time between PSPACE-hardness and deterministic singly exponential time. It uses the forward reduction of [Ilan Doron-Arad and Elchanan Mossel](https://arxiv.org/abs/2612.22767v1).
* [Transport tensors](Transport.md) give a sufficient polynomial-space condition and an exact comparison of linear perturbation responses under composition.

For zero angular momentum the atlas adaptively discovers a sufficient budget on inverse second separation. The proofs do not give a polynomial-space bound for unrestricted prediction or a complete partition of arbitrary orbits into complexity classes.

## Choosing the launch

[One transverse impulse](Impulse.md) gives an exact P, NP-complete, universal-first two-block complete and PSPACE-complete table for a control protocol. It uses three unequal fixed masses, one moving body initially, one trial and one endpoint measurement. Total actuator amplitude and interaction width give separate tractable regimes.

[Scattering arithmetic](Arithmetic.md) realizes multiplication with affine launch data in a scalene triangle. Quantified systems of such trials span the arithmetic hierarchy. Both constructions distinguish complexity of choosing settings from complexity of observing one specified launch.

[Checks](Checks.md) gives the Lean algebra and reproducible finite tests. The main results are informal proofs. No priority, separation of complexity classes or independent formal verification of the underlying three-body hardness reduction is claimed.
