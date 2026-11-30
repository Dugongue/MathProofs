# Target Window

Open [index.html](index.html) in a modern browser. The checker runs on this device and works without a network connection. It helps technicians and process engineers decide whether a two-output target deserves a calibration search within an approved two-control range.

1. Choose an example or download the model template and import a fitted quadratic model. Put each output's six coefficients in order: constant, x, y, x squared, x times y, y squared. Use decimal strings.
2. Enter both targets in the reported output units. Enter a uniform error allowance. At every setting, each possible response value may differ from the fit by at most the allowance multiplied by that output's scale.
3. Check the target and download the result for review. A guaranteed target can be searched for inside the certified window. A ruled-out target should lead to a revised target or a different calibrated range. An inconclusive result calls for calibration evidence or a smaller uncertainty allowance supported by measurements.

The guarantee assumes a fixed continuous actual response over the setting range and a valid error allowance throughout that range. Different actual responses can hit the targets at different settings. Use controlled measurements to locate the settings. Repeated observations, measurement uncertainty, hysteresis, or unmodeled constraints can change the decision model.

## A published response model

The built-in example uses NIST's reported coefficient estimates for a wafer experiment, with coded settings restricted to the rectangle from −0.70 to 0.70. At the fitted center's simultaneous targets (5.9273 and 7.73410), the tool certifies a hit for normalized allowances strictly below approximately 0.0893412. Its default 0.10 allowance is inconclusive, while 0.05 passes as a mathematical scenario. With unit output scales, the forecast error in a recorded center observation alone reached 0.9273 percentage points for nonuniformity. The recorded sample cannot justify a bound of 0.05 on individual responses. The source also reports wafer peeling as a separate response omitted from this model. This is a reuse of published model coefficients, with no redistribution of the experimental data table. [NIST/SEMATECH e-Handbook case](https://itl.nist.gov/div898/handbook/pri/section4/pri473.htm)

The synthetic folded example gives a second control. The two sides of the setting range map around the same target with opposite windings. The full boundary has winding zero. The local search finds a certified window and an exact strict allowance limit of 2279/6400, about 0.35609.

## Certificate

Normalize the residuals by subtracting the two targets and dividing each response by its scale. All model decimals and comparisons in the core use exact rational arithmetic. The plots use floating-point approximations for display.

Triangulate a rectangular grid. For a scalar quadratic with coefficients $a,b,c$ on the squared x, mixed, and squared y terms, the affine interpolation error on a triangle is bounded by

$$
(|a|h_x^2+|b|h_x h_y+|c|h_y^2)/4,
$$

where $h_x,h_y$ bound the coordinate spans. In barycentric weights the difference between the interpolated value and the quadratic at the weighted point is $a\operatorname{Var}(x)+b\operatorname{Cov}(x,y)+c\operatorname{Var}(y)$. The variance of a variable in a range of width $h$ is at most $h^2/4$, and Cauchy–Schwarz bounds the covariance. On a horizontal or vertical edge the other coordinate is constant. Along the four sides of any grid rectangle the sharper bound is $\max(|a|h_x^2, |c|h_y^2)/4$. Scale each of these bounds by its output scale and take the maximum over the two outputs.

For each grid rectangle, compute the winding of its interpolated boundary around the target and the minimum scaled infinity-norm distance from that boundary to the target. The norm along a segment can change slope only at endpoints or at a zero of a coordinate, its sum, or its difference. Evaluate those finitely many candidates exactly. If the winding is nonzero and the distance exceeds the sum of the boundary interpolation bound and the declared response error, the straight-line homotopy from the interpolated boundary to the actual boundary avoids the target. An actual response without a target hit would extend that loop to the rectangle in the punctured plane, where every extendable loop has winding zero. The nonzero degree is a finite, checkable form of the robust-extension obstruction.

For exclusion, every interpolated output lies in an image triangle. Compute the minimum distance to their union by exact point-in-triangle and edge tests, including degenerate triangles. If this distance exceeds the global interpolation bound plus the declared response error, every allowed response misses the target. Both tests use strict inequalities. The rectangle search and the exclusion bounds can return inconclusive.

The browser searches all grid rectangles at a resolution of 16 intervals per axis. Bounds precompute in polynomial time, and the exhaustive rectangle pass uses at most a constant number of exact interval queries per rectangle. The saved record includes the exact margins, input model, candidate window, and winding for reproduction. The method does not require a numerical nonlinear solver.

## Verification

```powershell
node --test test_certifier.js
```

The tests cover exact radius boundaries, exclusion, scaled units, folded cancellation, the published case, degenerate maps, oblique faces, and invalid inputs. These are numerical and software checks of a written argument. Model selection and bounds for a physical process must be established independently.
