# Witsenhausen’s counterexample
## Optimal controls, exact value and a finite rational algorithm

### Audit verdict

Lean 4.36.0 checked 60 modules, 664 named theorem and lemma declarations by source count, and 1,910 declarations including generated ones. The only axioms found were propext, Classical.choice and Quot.sound. The source scan found no placeholders, custom axioms or native decision shortcuts. The main theorem takes only positive parameters. The finite algorithm takes positive rational parameters and a positive integer precision.

The executable solver has a proof connecting its output directly to the control problem. The optimality test characterizes every admissible optimal pair up to null sets. The complexity proof establishes an exponential quadratic upper bound for an explicit padded bit budget. One part of the complexity claim remains unverified. See the last section.

The frozen source comments describe individual stages of the proof. In particular, Theorem2_1.lean assembles analytic results under its stated assumptions. ExecutableSolution.lean establishes correctness for the computed tables. The operation count remains a separate obligation.

### Which theorem to read

| Claim | File and declaration |
|---|---|
| Positive real effort coefficient and source scale, exact value and attainment | OptimalStrategiesAndCost.lean · Witsenhausen.optimal_strategies_and_cost |
| All optimal admissible controls modulo null sets | AllOptimalControls.lean · Witsenhausen.all_optimal_controls |
| Executable rational solver | AdaptiveSolver.lean · Witsenhausen.Numeric.solve |
| Correctness of that exact solver | ExecutableSolution.lean · Witsenhausen.Numeric.solve_correct |
| Classification using computed finite tests | ExecutableSolution.lean · Witsenhausen.Numeric.all_solutions |
| Search with actual prefix count returns the solver output | BitSchedule.lean · Witsenhausen.Numeric.counted_eq |
| Exponential quadratic bound for the padded budget | BitBudget.lean · Witsenhausen.Numeric.bitBudget_positive_precision |

### Mathematical scope

Write X = σU, with U and V independent standard Gaussians. The first control moves X to f(X) = X + u₁(X). The second observes f(X) + V and adds u₂, with g = −u₂. The objective is the expectation of k u₁² + x₂². The infimum is over measurable policies satisfying the square-integrability requirements. The effort coefficient here is k.

For each p ≥ 1, the computed rational value differs from the infimum by at most 2⁻ᵖ. The returned policies are admissible and have excess cost at most 2⁻ᵖ. The telescoping value series converges absolutely. The entire sequence of policies converges to an attaining pair, with countably many possible first-control exceptions, locally uniform second-control convergence, and both controls converging in mean square along the coupled runs.

The classification is an equivalence for every admissible pair. A passing string must pass at every stage. The first state agrees with the least conditional minimizer under the source law and the second control equals the negative coded decoder Lebesgue almost everywhere. PosteriorRepresentation.lean proves that the nonnegative gap from conditional minimization has integral zero. PolicyUniqueness.lean uses the squared-loss midpoint identity. AllOptimalControls.lean uses equivalence of shifted Gaussian and Lebesgue null sets. The result does not assert uniqueness of the optimum or of its encoding.

### Running the code

Use PowerShell 7 and Lean 4.36.0 with a compatible prebuilt Mathlib and its dependencies. The package does not include a Mathlib build. From a compatible Lake project, run `lake env pwsh -File <package>/verify.ps1` with the package path substituted. Alternatively, run `./verify.ps1 -Lean <lean-executable> -Packages <packages-directory>` from this folder. The packages directory should contain mathlib, batteries and the other built Lake dependencies. Add `-Smoke` to run the small executable examples. The verifier checks each module hash before and after compilation. The transcript records the toolchain commit, source hashes and audit output. The clean build produced one unused section variable warning in a private auxiliary lemma in ScheduledGrid.lean.

Import Witsenhausen.ExecutableSolution and open Witsenhausen.Numeric. The expression solve k σ p returns an Answer with a rational cost, a list of first-state row values, and the finite rectangle and decoder parameters. Import Witsenhausen.FirstControl to use Answer.firstControl on rational inputs. Answer.secondControl returns a rational interval enclosing the second control at the requested Taylor order. The proof interprets the finite description as real-valued policies using Answer.first and Answer.second. At internal grid boundaries firstControl uses the row on the right. The left convention is available as firstState, and first_boundary_finite proves that the difference is confined to a finite set at each stage.

The smoke test deliberately uses two source cells, two actions and a small rectangle family. It exercises arithmetic, selection and control evaluation. Its cost is not an estimate for the original benchmark. The certified grids are far too large for practical enumeration. No full-size benchmark was run.

### From rational inputs to optimality

* RationalCutoffs, CutoffBounds, OrderBounds and Growth control the finite searches. MeshGrowth proves exponential grid sizes and linear dyadic precision.
* GaussianCells and GaussianWidth enclose cell masses using integrated Taylor series, Machin’s formula and integer square roots. PolynomialDecoder computes the representative polynomial and derivative exactly. NoisePrecision and MassPrecision select sufficient degrees. NoiseGrowth proves uniform linear growth of these degrees for fixed positive rational inputs.
* AdaptiveSolver assembles the complete tables directly. It uses a separate sufficient degree for each entry. The optional trial routine in NumericalSolver is not used by solve. LeastAction implements least-index ties. The search uses Lean’s Nat.pair ordering, which can select a different optimizer from a diagonal ordering.
* ScheduleTransfer supplies all the hypotheses of Schedule directly from computed data. ScheduledTruncation, ScheduledGrid and ScheduledSolution generalize the analytic proof over all such schedules. TableTransfer and ExecutableSolution identify the result with the computed answer. The fallback schedule only fills unused parameter pairs in the proof. It is absent from the executable.
* This is an implementation of the construction with verified choices of precision and ordering. Equality to every intermediate number in the manuscript is not claimed. Arbitrary real inputs retain the mathematical result. The executable interface uses rationals.

### Exact status of the bit-complexity proof

The target is a bound of 2^(K p²) bit operations for each fixed positive rational pair. Lean verifies the growth bounds on the actual stages and degrees, a bound on the prefix search and rectangle counts, fixed-denominator integer scores with linear bit lengths, and correctness lemmas for arithmetic primitives. IntegerEvaluation connects the schoolbook arithmetic to the row and pass tests. BitSchedule counts prefixes and proves the counted answer equals solve.

BitBudget defines a padded charge for each source/action/noise triple. The theorem slot_fits proves arithmetic expression width and charge bounds for formulas within formulaSlots. The theorem bitBudget_positive_precision proves the total defined budget is at most 2^(K p²). The outstanding obligation is to exhibit a costed implementation or evaluation derivation for each table-building and search step and prove that its formula size and bit work fit those slots. In particular, the constants in formulaSlots are model allowances. The present Lean proof does not derive their adequacy by traversing the full solver. Thus the actual end-to-end bit-operation count remains open in this formalization.
