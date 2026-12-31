# Projective schemes, local observations and scaling limits

The same arbitrary projective scheme over the rationals can be realized in two ways. It can be the full space of projective 3-planes on a smooth Fano complete intersection of quadrics. It can also be the full space of Galois-invariant subspaces of a specified rank in the first positive cohomology of a smooth rational affine cubic, after extension to each coefficient field. Both descriptions preserve nilpotents.

These are informal mathematical proofs. They use ideas from four series in [OpenAI's December 31 release](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/history.md#december-31-2026). The applications to vacuum modes and exploding Newtonian ensembles assume the specific dynamical inputs cited in the notes.

## Algebra and geometry

* [Invariant Grassmannians of affine cubics](Cubics.md). In a fixed format even the complex homotopy type, good point counts and all rational local representations at primes different from the coefficient prime can be kept fixed. A separate construction gives local invariant planes at every place with no global plane, even after base changes of any preassigned bounded degree.
* [Planes on smooth intersections of quadrics](Planes.md). Projective 3-planes give universality over every infinite field. This dimension is minimal among smooth Fano complete intersections of quadrics. For finite schemes the proof gives exact criteria one dimension lower. The final application interprets these schemes as compatibility conditions on second-order periodic vacuum perturbations.
* [Planes everywhere locally with arbitrary global index](Index.md). For every $M>1$ a smooth Fano variety containing a rational line has a 3-plane through that line over every completion, yet every closed point of its plane scheme has degree exactly $M$.

## Analysis

* [Universal large-time limits of regular Navier–Stokes flows](Sampling.md). A sharp sampling criterion determines when one global solution can exhibit every smooth velocity history on a plane after rescaling, for every power above the energy threshold. The proof also determines the Hausdorff dimension of the successful exponents under sparse sampling and characterizes all limiting total energy histories. It requires no blowup result.
* [Spectral profiles of exploding ensembles](Energy.md). Conditional on propagation and local calculus in Newtonian Paper V, one can characterize all limiting energy profiles on the semiclassical scale, with realization by pure states. The full phase law determines a sharp variance bound even when its lifetime distribution alone gives no such answer.
