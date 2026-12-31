# What can one velocity reading determine?

A single observation of a regular three-dimensional fluid can encode arbitrary finite Taylor data in the amplitudes of its initial velocity. This observation also gives an explicit setting where a free group of continuum rank appears. Its generators are all readings of the same component at the same place, with just the sampling time changing.

These are informal proofs. The arguments draw on four series in [OpenAI's December 31 release](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#december-31-2026). The results that require the deeper preprint claims are identified below and in the proofs. No independent verification of those preprints is assumed.

## Regular solutions and formal series

1. [Fluid observations and first singular times](Fluid.md). Sections 2 and 3 give the regular solution argument. Theorem 2B allows any finite list of prescribed positive times, places and time derivatives. One sensor at successive times can realize every finite-dimensional commutative local real algebra with real residue field, including its nilpotents.
2. [Moving subspaces](Subspaces.md). A single homogeneous derivative at one point and time realizes exactly the closed systems of subspace tests that contain the zero plane and descend along flags. This holds on points over arbitrary real algebras.
3. [A differential dimension bound](Composition.md). For series with jointly independent coefficients, evaluating at $n$ distinct labeled inputs gives at least $n$ degrees of differential transcendence among inputs and outputs together. Even inputs depending on the outputs are allowed.
4. [A free group from one fluid](OneSensor.md). Combine the preceding analytic and formal arguments. At a Cantor set of times the scalar amplitude germs freely generate under composition. All nonidentity words, including those using inverses, are jointly differentially algebraically independent. The group operation composes scalar readings.

## Other applications

* [Singular times](Fluid.md). Conditional on the stable profile and fitting results of Navier–Stokes V, a single deadline on a linear section realizes every finite connected homotopy type represented by a finite simplicial complex. Simultaneous lifetime equations realize all the local algebras above.
* [Zeta germs](Composition.md). Conditional on the coefficient theorem of Arithmetic Tensor Curve XXIX, the centered zeta functions at all integers at least two freely generate with the same independence of words. They can even be [mixed with the fluid readings](OneSensor.md).
* [Exact multipartite state conversion](Extraction.md). A sharp order of magnitude for extracting a maximally entangled pair to every other party from one copy follows from matching local measurements. The tensor theorem is independent of dynamics. The semiclassical application assumes the Newtonian signal and propagation results of Papers IV and V.
* [Clock records at a vacuum singularity](Clocks.md). A hyperbolic tracking argument characterizes the records up to bounded logarithmic error. In the family of Vacuum Gravitational Collapse VI, every countable union of closed sets that is a quasiorder on Cantor space can be encoded at any fixed exponent. Even an individual prescribed record with convergent increments retains the full dimension of its exponent stratum.
