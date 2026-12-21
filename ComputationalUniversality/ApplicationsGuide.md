# Universality and its applications

These are proposed proofs for review. The most substantial assertion is [Murphy’s Law for the full Gorenstein locus](GorensteinLaw.md). It concerns all infinitesimal deformations of a finite quotient, even though the chosen algebra is homogeneous. The comparison is by smooth pointed morphisms over the integers. Neither ambient dimension nor length is fixed.

## How the geometry works

Start with a surface realizing the desired singularity. Preserve its equations as the quadratic kernel of a single quintic. There are three genuinely different checks.

1. [Detection](QuinticDetection.md) uses a finite incidence design to recover the old relations after adding variables. Invertible minors eliminate the extra parameters even over nonreduced rings.
2. [Tangent control](QuinticKernel.md) uses exchanges of monomials to show that every infinitesimal deformation lowering degree comes from translation. This makes it possible to pass to the full Hilbert scheme.
3. [Squares of embedding ideals](EmbeddingSquare.md) shows that the remaining fourth-degree choices form a vector bundle. Without this step the construction could introduce new singularities.

The proofs of [saturation for squares](SquareSaturation.md), [fixed-degree powers](EmbeddingPowers.md) and [uniform saturation for powers](UniformPowers.md) develop the third step for smooth projective varieties. For each fixed exponent $s$ and sufficiently high embedding, the ordinary power agrees with its saturation in **every degree at least $2s$**.

The [tensor application](TensorSingularities.md) transfers the result to schemes cut out by commutation and 111 equations. It does not imply hardness of smoothability or a result about the singularities of a reduced secant variety. The [one-layer theorem](NegativeTangents.md) addresses Jelisiejew’s Conjecture 1.6 for homogeneous ideals and gives a separate [shorter construction for unrestricted points](MurphyLaw.md) with quotient zero above degree three. The [single catalecticant theorem](CatalecticantLaw.md) gives an independent route to the graded Gorenstein statement, including square middle flattenings.

## Small tangent spaces

For the Iarrobino–Kanev problem the asserted ranges are as follows.

* [Cubics](CubicTangent.md) in six or at least eight variables, including an explicit nine-variable example.
* Odd degrees at least five in [six or more variables](StarTangents.md). In five variables see [degrees at least nine](FiveTangents.md), [degree seven](SevenTangents.md) and quintics in [characteristic different from two](QuinticTangents.md) and [characteristic two](BinaryCharacteristic.md).
* [Four variables](FourTangents.md) in all sufficiently large odd degrees. This leaves a finite range without an explicit cutoff in that argument.
* Common zero-one examples over all fields in large dimension by [unique completions](OddTangent.md) or [multiple completions](SparseTangents.md), the latter with a polynomial dimension threshold.

## Finite representability

[Permutation prefixes](BidualPrefixes.md) give a lower bound for the dimension of almost isometric copies of $\ell_1$ forced by nonzero iterated bidual quotients of real Banach spaces. The [third quotient](ThirdQuotient.md) forces exactly eight. The [dimension argument](BidualDimension.md) and [counterexamples](ExponentialPrediction.md) contradict the exponential prediction discussed by Bernal and Sullivan for every $k\ge5$. See [sign counts](ExtremalSigns.md), [cyclic cancellation](CutCount.md) and [adaptive thresholds](AdaptiveDimension.md) for the sharp deficit. For $B_k$ the larger solution of $B_k=k\log_2 B_k$, the forced dimension is
$$
                       B_k-\frac{(1+o(1))k}{\ln k}.
$$

## Zeros and analytic realization

[Fractional eta derivatives](FractionalEta.md) addresses Caparatta–Pauli–Saidak Conjecture 7.1 for every positive real order. [High eta derivatives](HighEta.md) gives Conjecture 7.2 for sufficiently large integer orders. The [zeta curve and count](ZetaCurve.md) gives the Farr–Pauli–Saidak bound for sufficiently large orders, with [strip](ZetaStrip.md), [symmetry](ZetaSymmetry.md), [endpoint](LowestZero.md) and [integer count](IntegerCount.md) refinements. See also [periodic coefficients](PeriodicZeros.md) and [inverse results](InverseZeros.md). These claims concern derivatives and do not prove the Riemann hypothesis.

At positive real parts, [motion](DerivativeMotion.md), [gaps](DerivativeGap.md) and [height scales](DerivativeHeights.md) describe where isolated zeros persist. [Polynomial limits](DerivativePackets.md) let a block of zeros simulate a prescribed polynomial. The [braid theorem](DerivativeBraids.md) uses complex variation of the order to realize every braid on that block. A separate [heat equation limit](DerivativeHeat.md) yields [prescribed trajectories](DerivativePaths.md) after rescaling and removing drift. See the [velocity distribution](VelocityLaw.md).

## Tensor costs and set systems

[Equality under monotone promises](MonotoneEquality.md) computes rates in a specified spectral cost model. [Sunflower cores](SunflowerCores.md) bounds a uniform family by an exponential factor times the size of a shadow. These applications use external tensor results as identified in the proofs.

