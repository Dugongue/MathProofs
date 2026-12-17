# Complex special-linear tensor orbits

[Open Question 1.9 of Chen, Grochow, Qiao, Tang and Zhang](https://arxiv.org/abs/2306.03135) asks about reducing special-linear tensor isomorphism to ordinary tensor isomorphism. The unrestricted reduction remains open. These results concern complex changes of basis.

## A polynomial decision theorem

[Low-rank slices and Gale configurations](Star.md) gives a deterministic polynomial bit-time test on an intrinsically recognizable class, including general sums of n+k simple tensors on cubes of side n for every fixed positive k and n at least 2k+2. The algorithm takes Gaussian-rational tensor entries and tests actual complex orbits. No summands are supplied. All three dimensions can grow. Section 6 treats the first overcomplete case separately.

## Three structural theorems

* [Bell-pair cancellation](ComplexInvariants.md) computes the exact scalar ambiguity after tensoring any complex core with a labelled graph of Bell pairs. It identifies the normalization of the quotient image and exhibits arbitrarily many missing degrees.
* [Smooth determinantal nets](ComplexGeometry.md) bounds the extra scalar period by n−1 for smooth n by n plane determinantal presentations of degree n at least four. The bound is sharp in every degree.
* [Prescribed stabilizer periods](ComplexStructure.md) realizes every positive integer as the order of the determinant-product image of a closed-orbit complex cube with nonnegative integral entries. For period m at least four, side length 2(m+1)² suffices.

The scalar period counts scalars preserving a special-linear orbit. The determinant-product period counts determinant products of ordinary stabilizers of a cube. For a cube of side n with finite determinant-product period m the scalar period is nm.

These written proofs are for review. No independent formal verification, implementation of the full decision algorithm or priority claim is asserted.
