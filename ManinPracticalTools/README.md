# Practical tools from the Manin extension project

These tools turn extension and obstruction tests into decisions about calibration, rotary work instructions, and scan preparation. Each runs offline and produces a specific answer or a reason the data are insufficient.

| Situation | Start here | What the tool returns |
| --- | --- | --- |
| You have measurements on a grid of two settings. | [Calibration checker](robust/README.md) | A fixed setting guaranteed within tolerance, a smaller rectangle for a feedback search, an infeasible target, or an unresolved case. With an independently bounded meter error and response slope, it also generates a finite scan plan. |
| You have two fitted quadratic response models. | [Target Window](target-window/index.html) · [Instructions and proof](target-window/README.md) | A certified operating window for hitting both targets, exclusion over the modeled range, or an inconclusive result. Import your model and save an exact record of the calculation. |
| An inspection fixture or turntable should sweep through related headings. | [Rotary setup audit](planning/README.md) | One continuous home-based rule, a least-cost set of approved handoffs, or an exact winding or travel witness. |
| Unoriented surface normals need consistent directions before meshing. | [Scan orientation preflight](cloud/README.md) | An oriented CSV, a loop of links whose orientations cannot agree, or the exact uncertainty in a pair that needs review. |

## What the examples establish

- The synthetic lighting calibration narrows the settings from 20–80% per panel to 30–70%. The declared response and meter bounds give a worst-case scan of 225 readings. The tool also gives two guard bands for accepting a reading.
- On NIST's published wafer response equations, the browser tool certifies hit existence for normalized model error strictly below approximately 0.0893412 at the fitted center's targets. An allowance of 0.05 passes and 0.10 is inconclusive. One observed center response differs from the fit by 0.9273 percentage points. The hypothetical positive certificate therefore does not justify a production decision for that process. [NIST/SEMATECH engineering handbook](https://itl.nist.gov/div898/handbook/pri/section4/pri473.htm)
- The simulated rotary inspection ring needs a handoff. The least-cost feasible choice covers 40–60% of the South-to-West transition and leaves 36 degrees of minimum modeled travel margin. Its overlap is covered by two routes from the specified home. [Rotary model and proof](planning/THEORY.md)
- On two reconstructions of Stanford's laser scan of a drill bit, the checker locates five-link and three-link conflicts. Setting aside 14 weak links in the denser mesh lets it certify all 5,802 remaining links under the chosen error scenario. The coarser mesh still has a conflicting loop after the same screen. [Scanned drill benchmark](cloud/SCANNED-DRILL.md)

## Where the mathematics contributes

The calibration tests use the two-output version of robust extension on the boundary of the high-residual set. An exact winding witness localizes an unavoidable target hit. The browser tool proves a separate analytic bound on the cost of turning a fitted quadratic into a finite piecewise-linear input. The rotary tool restricts local planning rules to a graph of allowed tasks and a single periodic orientation, so a lift to the unwrapped command interval can be audited exactly. The scan tool looks for a section of the two possible normal directions over each trusted link. An inconsistent loop prevents a global choice. The latter two use elementary graph or covering-space tests in operational cases with small certificates. [Extension classification and robust zeros](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/FirstUnstableTrichotomy.md)

## What to measure in a pilot

The most direct pilot is a bench calibration with two controllable knobs and two noncritical outputs. Establish an error envelope independently of the fitting data, reserve a few runs near the predicted window boundary, and compare the returned search window with the current manual procedure using the same tolerance and measurement protocol. Record the number of adjustments, the time to a guarded acceptance, and the cases returned as unresolved. For the rotary audit and normal orientation preflight, the first useful comparison is with a planner's approved travel data or a scan with known reference normals, respectively.

The software checks and written proofs cover the stated models. Evidence includes simulation, published fitted coefficients and reconstructions of a public laser scan. Field performance and the input assumptions still need to be checked against the actual equipment. The application proofs have no new Lean certificates.
