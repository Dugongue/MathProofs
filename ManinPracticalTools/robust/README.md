# Check whether two controls can meet two targets

Use this checker when you can vary two settings and measure two responses. It answers three practical questions. Can one setting meet both tolerances across the full error envelope? Can a feedback search reach the targets despite that uncertainty? Are the tolerances impossible throughout the tested control range?

## Try the lighting example

The example models a scan jig with two independently controlled light panels. Adjust both panels to get brightness 50 at each of two reference patches. The data are synthetic. Run from this folder with Python 3.10 or later. The checker uses the standard library and runs offline.

```powershell
python calibration_check.py lighting_example.json --localize
python calibration_check.py lighting_example.json --localize --json
python -m unittest -v
```

The example starts with both panel commands between 20% and 80%. The declared full-surface errors are ±6 and ±8 brightness units. The checker proves that every continuous response surface in that envelope has an exact hit with both controls between 30% and 70%. The optional scan bounds give a schedule of at most 225 settings. Starting at 30% on each axis, take 14 equal steps of $20/7$ percentage points. Accept when the meter reads within 1.9 and 2.8 brightness units of 50, respectively.

## Enter a measured control grid

1. Copy the example JSON. Give each control a name and two or more increasing settings. Finite decimals and quoted fractions such as `"1/10"` are accepted.
2. Replace `readings` with the measured response pairs. Each row corresponds to one second-axis setting and each column to one first-axis setting. Every entry is in output-list order. The checker interpolates linearly on two triangles per cell, using the bottom-left to top-right diagonal.
3. Enter a `target`, acceptable deviation `tolerance`, and a positive `error` for each response, in that response's original units. Each error must bound the difference between the actual settled response and the interpolated grid uniformly over the whole domain. A meter error or a fit residual alone only measures part of that quantity.
4. If you have independently established actuator-space Lipschitz bounds on the actual response and meter error bounds, enter them as `actual_lipschitz` and `meter_error` for **both** outputs. Lipschitz bounds here use distance in the maximum of the two control-coordinate differences. The steps of an optional scan must be achievable at the stated resolution.

If you have a uniform meter error $m_i$ for the grid readings and a valid Lipschitz bound $L_i$ for the actual response, one conservative model envelope on a cell of maximum-coordinate diameter $d$ is $m_i+L_i d$. Take the maximum of this bound across cells. This follows by comparing the actual value at a point to every vertex value in its barycentric interpolation. A tighter justified bound can give more informative certificates. The model presupposes a single continuous response over the run, including settle time and a controlled operating state.

## Read the result

| Result | Action |
| --- | --- |
| `fixed_setting` | Use the returned setting. The printed per-response intervals give its worst-case outcomes under the model. |
| `adaptive_exact_hit` | Search the displayed rectangle with feedback. At least one setting reaches both exact targets on the actual surface, and its location may move with the error field. If a verified scan plan is supplied, its meter guard bands certify the actual responses. |
| `impossible_under_envelope` | A search inside these control limits cannot succeed for any response surface in the envelope. Reconsider the target window or measure a wider permitted control range. |
| `unresolved` | The printed setting is consistent with at least one admissible response surface. The full model uncertainty can prevent an exact hit, and the checker found no setting that meets tolerance uniformly. The question of adaptive reachability of the tolerance window stays open in this case. |

`--json` emits exact rational settings, coordinate ranges, and any closed loop used for the winding certificate. `--localize` uses extra exact calls to trim full grid strips before reporting a certificate rectangle. The trim is greedy and its outcome can depend on side order.

## What the mathematics certifies

Write $f$ for the interpolated two-channel residual after subtracting the requested targets, $e_i>0$ for the channel error bounds and $t_i\ge0$ for the tolerances. The possible actual residuals are continuous maps $h$ with $|h_i(x)-f_i(x)|\le e_i$ everywhere in the controlled rectangle $Q$.

**Fixed setting and impossibility.** A setting works against every admissible map exactly when $|f_i(x)|\le t_i-e_i$ for both channels. The pointwise intervals show sufficiency, and a constant shift of an offending coordinate shows necessity. There exists some admissible map that works at some setting exactly when $|f_i(x)|\le t_i+e_i$ for both channels at one setting. Sufficiency again uses a constant shift, this time to the nearest accepted residual at that setting. The code finds points in these closed regions by exact affine clipping on every triangle. Closed boundaries and singleton intersections are included.

**Complete exact-target decision.** Normalize channel $i$ by $e_i$, and call the resulting map $g$. Let $A=\{x\in Q\mid\|g(x)\|_\infty\ge 1\}$. The nominal direction on $A$ is a map to a square circle. If an admissible residual avoids zero, its normalized map on $A$ is homotopic to the nominal direction by straight-line interpolation. Before the endpoint the norm is at least $1-s$, where $s$ is the interpolation parameter, and the endpoint avoids zero by hypothesis. Thus the nominal direction must extend up to homotopy over $Q$. Conversely, if that direction extends to a continuous unit direction $u$ over $Q$, define the replacement normalized residual by

$$
G(x)=\big(\max(\|g(x)\|_\infty-1,0)+\varepsilon\big)u(x).
$$

It avoids zero. On $A$ its uniform distance from $g$ is $1-\varepsilon$ when $0<\varepsilon<1$. On the closed set $\{\|g\|_\infty\le1\}$, a sufficiently small positive $\varepsilon$ also gives an error at most one. Otherwise compactness gives points with $\varepsilon\to0$ and a limiting offending coordinate of magnitude one. At that limit $u$ agrees with the nominal direction. Near the limit the offending coordinate and its directional correction have the same sign, so subtracting the small correction reduces its magnitude. This contradicts error greater than one. Finally, extension up to homotopy can be made exact on $A$ by homotopy extension for the polyhedral pair.

The rectangle is contractible. The nominal direction extends exactly when it has winding zero on every graph cycle of the threshold subdivision of $A$. To see completeness, split each triangle by the four threshold lines $f_i=\pm e_i$. All cells are convex. Their cut points on a shared triangle edge agree because the grid function is continuous. The graph contains the high one-dimensional edges and vertices incident to them. Every loop in $A$ is homotopic to an edge loop, and isolated vertices contribute no loops. Maps into a circle are classified by their induced homomorphism on first homology, separately on each connected component. A spanning forest with integer ray-crossing potentials tests all graph cycles. An inconsistent edge gives a closed walk of nonzero winding. The walk's smallest coordinate-aligned bounding rectangle must contain a zero of every admissible map. A root-free map there would give a zero-winding loop, contradicting straight-line homotopy on the walk. All threshold intersections and ray crossings are computed with exact rational arithmetic. The number of arrangement edges per triangle is bounded by an absolute constant.

This is the two-output contractible-domain version of the sphere-extension criterion underlying the Manin project. It uses classical winding in place of a sphere homotopy algorithm and yields an explicit physical search rectangle. [Franek and Krčál, Lemma 3.3](https://arxiv.org/html/1402.0858#S3) · [Manin project's fixed-domain reduction](https://github.com/Dugongue/MathProofs/blob/6ac8a360b14af45687c9c1dd5e942fa5f156b7ad/ManinExtensionComplexity/FirstUnstableTrichotomy.md#robust-zeros-of-rational-piecewise-linear-maps)

**Finite verified scan.** Suppose a certified rectangle contains a true exact hit. Let $L_i$ bound the actual response's Lipschitz constant and $m_i$ bound its meter error. Choose a rectangular grid including both endpoints of each axis with maximum spacing $s$ such that $L_i s/2+2m_i\le t_i$ for both channels. The nearest grid point to the hit has true residual at most $L_i s/2$, so its reading lands inside $t_i-m_i$. Every point with a reading inside $t_i-m_i$ has actual response within $t_i$. The reported mesh meets these requirements where the supplied positive search margin permits it.

The reference implementation was tested on synthetic data, including closed-boundary equality, rank-deficient responses, conflicting targets, and 50 generated affine comparisons against independent rectangle containment. The mathematical argument is written and the implementation is exercised by tests. The example assumes its entered bounds and uses no field-validation data.
