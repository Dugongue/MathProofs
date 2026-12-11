# Doubly exponential coordinates at point-degree three

Status: informal, not independently audited. Proved modulo the constructions of DesarguesForcingAndTheConcurrenceWallAtThree and BoundedDegreeConcurrenceUniversality, which are themselves unaudited.

## Question

How large must the coordinates of a realisation be when every point lies on only 3 lines? For unrestricted incidence configurations and for order types, doubly exponential coordinates are classical, but those constructions use points of unbounded degree.

## Answer

| | Statement | Status |
|---|---|---|
| Lemma 1.1 | Four distinct collinear integral points with entries ≤ H have cross-ratio of absolute value ≤ 4H⁴. | proved |
| Thm 2.1 | For every n there is an explicit configuration with O(n) points, every point on exactly 3 lines and every line with ≤ 7 points. It is realisable over ℚ, but every integral realisation needs coordinates ≥ 2^{(2^n−7)/8}. The dual (3-point lines, point-degree ≤ 7) needs ≥ 2^{(2^n−3)/4}. Over ℝ, every realisation has a declared line with cross-ratio ≥ 2^{2^n−1}. | proved modulo the input constructions |

**How it works.** The concurrence-wall reduction encodes x_0 = 2, x_{i+1} = x_i² at point-degree 3. Soundness forces a difference of two cross-ratios to equal 2^{2^n}. An integral realisation bounds every cross-ratio by 4H⁴.

## Corollary

Rational realisations of point-degree-3 configurations can need exponential bit size, so naive witness-based certificates are exponential even at the degree-3 wall.

## Prior art

Goodman–Pollack–Sturmfels (doubly exponential coordinates for order types), and the von Staudt and Mnëv constructions, both for unbounded degree (cited by name, not opened). The construction used here is from the two source packages named above, with the degree-7 schedule of MinimalCollinearityForcingGadgets.

## Open

- A matching upper bound for real-algebraic realisations. One is expected from general bounds for the existential theory of ℝ, but this was not checked here. Over ℚ no computable upper bound exists, since the problem is Σ⁰₁-complete.
- The same question for bidegree (3, 3).

## Credits

J. E. Goodman, R. Pollack, B. Sturmfels; K. G. C. von Staudt; N. Mnëv; the source packages named above.
