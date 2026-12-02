# Unsolved Science crossovers II

This collection combines records from the pinned Unsolved Science database with proof methods from the MathProofs portfolio. Each numbered item states a separate proved conclusion. The mathematical arguments are written proofs. The linked checkers replay finite instances and exact identities. [Database snapshot](https://github.com/Okidoki9903/unsolved-science/tree/3924a870f2e90afc335a10e943d37cfaca94fcdc)

## Tensor models

1. **Uniqueness for the finite quartic tensor bootstrap.** Full invariant positivity and summed Dyson–Schwinger identities determine the Gibbs moments for every finite tensor size and nonnegative pillow coupling. [Proof](tensor/FiniteTensorBootstrap.md)
2. **Convergent bounds on each Gibbs moment.** The finite semidefinite relaxations are compact, and their upper and lower bounds converge to the same expectation. [Proof](tensor/FiniteTensorBootstrap.md)
3. **Exact and border membership across a bridge.** A rank bound and coordinate compressions give a complete membership test using the two partial networks. [Proof](tensor/TensorNetworkBlockIdeals.md)
4. **Full ideal generators across a bridge.** In characteristic zero, determinantal minors and linear substitutions into the partial ideals generate the entire vanishing ideal. [Proof](tensor/TensorNetworkBlockIdeals.md)
5. **Degree bounds determined by biconnected blocks.** An articulation splitting construction propagates degree bounds from the blocks, with bounds independent of the number of cycles for bounded cactus formats. [Proof](tensor/TensorNetworkBlockIdeals.md)

## Quantum measurements

6. **Weighted generalized-noise compatibility.** The affine-net measurement families have an exact region for independent visibility weights. [Proof](quantum/AffineNetMeasurements.md)
7. **Compatibility under jointly measurable noise.** Every subset with at least two bases has a sharp common visibility, attained by an explicit parent. [Proof](quantum/AffineNetMeasurements.md)
8. **The weighted white-noise region for real affine-plane families.** A second parent from a dual oval attains the weighted spectral bounds for every subset of the parallel classes. [Proof](quantum/AffineNetMeasurements.md)
9. **Stable tomography with logarithmically many masks.** Two affine-net bases, selected-sum spectral measurements, and binary phase masks give stable informationally complete measurements. [Proof](quantum/AffineNetMeasurements.md)

## Graphs and finite fields

10. **Sharp matching counts at fixed deficiency.** A single extremal graph attains the complete coefficientwise profile, with equality cases for intermediate and maximum matchings. [Proof](combinatorics/MatchingDeficiency.md)
11. **Sharp expected principal Pfaffian counts.** The same extremal graph minimizes the expected counts over every finite field. [Proof](combinatorics/MatchingDeficiency.md)
12. **Exact signed subdivision minimax for two through four core rows.** The table covers every column count and every allowed bundle multiplicity and leaf count. [Proof](combinatorics/SignedSubdivision.md)
13. **Threshold rigidity in arbitrary size.** Attainment is equivalent to partial Hadamard completion and there are explicit gaps when the threshold fails. [Proof](combinatorics/SignedSubdivision.md)

## Exact population regression

14. **Sharp factorial ambiguity.** Minimal responses can have the maximum of $m!$ magnitude vectors, even after quotienting by coordinate permutations. [Proof](regression/PROOF.md)
15. **Generic fiber classification.** Outside a finite hyperplane arrangement, only permutations among equal normalized shapes survive in the magnitude fiber. [Proof](regression/PROOF.md)
16. **Recovery with one adaptive variance.** A finite gap in the initial law gives an integer-multiplier intervention with explicit noise tolerance. [Proof](regression/PROOF.md)
17. **NP-completeness from exact population moments.** A separated-run construction reduces 3-PARTITION to fit with independent known Rademacher-block predictors. [Proof](regression/PROOF.md)
18. **Polynomial-time fiber counting for a fixed number of lengths.** A path tiling recurrence counts all labeled fits exactly, including the sign multiplicity. [Proof](regression/PROOF.md)

## Verification

The [regression arithmetic](regression/MaskGap.lean) passed fresh Lean 4.33.0 verification with the standard axioms. It certifies the rational weighted-gap argument behind the adaptive variance. The [regression replay](regression/replay.py), [tensor replay](tensor/check_crossover_controls.py), [measurement replay](quantum/verify_affine_measurements.py), and [graph replay](combinatorics/check.py) use finite exact arithmetic. The written proofs establish the universal statements.
