# Reverse mathematics across Manin extension, games, rays, and stationary laws

These proofs compare four concrete settings. The same fixed locally finite Whitehead pair realizes arbitrary Baire fibres. The same finite-register checkpoint monitor realizes safe strategy tables and time-only reachability policies. Degree-two stable maps on a smooth projective target realize marked disjoint-ray problems. One fixed Hopf observer distinguishes exact support, atomic decomposition, conditioning, and perfect-kernel mass.

| Requested output | Strength or sufficient conclusion |
| --- | --- |
| Integral extension with every variable degree in \(\{0,1\}\), given finite extendibility with that bound | \(\mathsf{WKL}_0\) |
| Least distinguished degree tuple with an explicit extension supplied | \(\mathsf{ACA}_0\) for binary degrees and \(\Pi^1_1\text{-}\mathsf{CA}_0\) for unbounded degrees |
| All attainable degree-one queries on named spheres, even with a default extension | \(\Pi^1_1\text{-}\mathsf{CA}_0\) |
| Second nonextendible boundary parameter in each section, given one such parameter and at most two in each section | \(\Pi^1_2\text{-}\mathsf{CA}_0\), with finite extendibility and extensions after inverting 2 and 3 throughout the family |
| Feasible prefixes of time-only winning policies, or the second-winner bit with binary moves for I, a known default per row and at most one other winner | \(\Pi^1_2\text{-}\mathsf{CA}_0\), with a separate binary-adversary calibration |
| Complete winning region with a single positional policy per player | \(\Pi^1_1\text{-}\mathsf{CA}_0\) for countable reachability arenas |
| Uniform exact ray continuation or finite ray catalogues, even with exact small ray counts supplied | \(\mathsf{ACA}_0\) for the bounded-neighbour graph presentations |
| Reporting all perfect ray cylinders in the free-bit gate construction | \(\Pi^1_1\text{-}\mathsf{CA}_0\), even when an ordinary ray is explicit |
| Simultaneous atomless laws on the degree-three ray graphs or the fixed Whitehead pair with known integral defaults | \(\Sigma^1_1\text{-}\mathsf{AC}_0\) |
| Exact mass of the perfect kernel for one fixed computable atomic population | \(\Pi^1_1\text{-}\mathsf{CA}_0\), as a single real |
| Atomic and diffuse components of a supplied weak law, exact positivity support, or exact conditioning with supplied total mass \(1/2\) | \(\mathsf{ACA}_0\) in the specified presentations |
| Arbitrarily close total-variation approximation of a supplied exact law by a law with a decidable pruned support tree and explicit cylinder mass floors | \(\mathsf{RCA}_0\) suffices |

## Proofs

- [Whitehead fibres](WhiteheadFibres.md) constructs the fixed source and target, gives the finite PL filling algorithm, and transfers branch choice, graph certificates and exact tagged stationary laws to the degree tuples. The local extension statement is classical.
- [Strategy crossovers](StrategyCrossovers.md) constructs a measure-preserving product presentation of binary safety tables, classifies policy choice and feasible prefixes, and gives the positional policy result.
- [Disjoint-ray fibres](DisjointRayFibres.md) gives effective degree-three graph constructions and the classical stable-map realization. The unconditional realization uses a computation subdivision and measures ray histories by their ordered marked vertices.
- [Observable kernels](ObservableKernels.md) gives the one-real reversal, the compact approximation theorem, and the fair-coin and variable-reference calibrations for choosing atomless laws.
- [Clock gates in Lean](ClockGates.md) checks the integral clock iteration and termination and the inactivity of the localization switch over the integers. The topological and reverse-mathematical implications have written proofs.

The reverse-mathematical statements use the finite codes specified in the proofs. The arithmetic-geometric statement is about the induced degree-two stable-map graph on the prescribed rational marks, and the Whitehead results read degrees of integral extensions. Each note credits the standard subsystem results used in its reversals.
