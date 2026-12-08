# The concurrence-two stratum is field-free, first-order and feasibly provable

**Status: informal, not independently audited.** All results unconditional; no
AI-produced input is used.

Extends `ConcurrenceDegreeMasterTheorem` (`aa09927`) and `RealisabilityRecognitionDichotomy`
(`f85aaa9`), which show that realisability of point-line configurations (and the
master-theorem solvability predicate it stratifies) is decidable when every point lies on
at most two prescribed lines (concurrence degree `≤ 2`), using conic/Hasse arithmetic over
number fields and, over `F_q((t))`, a conditional embedded-resolution hypothesis. This
package determines the **exact complexity** of that stratum, gives an **explicit integral
witness**, removes every arithmetic hypothesis, and proves the decidability in **bounded
arithmetic**.

The key device is the tangent-line realisation: lines `ℓ_a = (1, a, a²)`, points
`p_{xy} = (xy, −(x+y), 1)`, with the identity `p_{xy} · ℓ_a = (a − x)(a − y)`.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Incidence model.** A configuration with all points on `≤ 2` prescribed lines is realisable over a field `K` if it is a partial linear space and `|K| ≥ N = #lines + #(degree-1 points) + 2·#(degree-0 points)`; the partial-linear-space axiom is also necessary. Over every infinite field: realisable ⟺ partial linear space, independent of `K`. Over `ℚ`: integer coordinates of absolute value `≤ N²`, logspace computable. The realisation space is an irreducible `K`-rational open subset of an explicit tower, of dimension `2·#lines + n_1 + 2n_0`. | proved |
| B | **Matroid model.** Every simple rank-3 matroid with every point on `≤ 2` lines is realisable over every field with more than `N + n³` elements, in particular over every infinite field; polynomial-time integral witness of height `≤ (N + n³)²`. | proved |
| C | **Complexity.** The stratum is first-order definable (DLOGTIME-uniform `AC⁰`) uniformly over all infinite fields; finite-field sufficient and necessary size bounds. No arithmetic of the base field is consulted: `ℚ, ℝ, ℂ, ℚ_p, F_q((t)), F_q(t), ℚ^ab, ℚ^tr` all give the same answer. | proved |
| D | **Feasible proof.** `PV_1` (hence `S¹₂`) proves "partial linear space ⟺ rationally realisable" on the stratum, with the explicit polynomial-time realiser as witness. | proved (sketch at the level of standard bounded-arithmetic formalisation) |
| E | **Corrections to the base.** (a) "Residual equations of degree `≤ 2` ⇒ decidable" is false in general (Skolem: every Diophantine system is equivalent to a system of quadrics); the island is rationality of the realisation space, not low equation degree. (b) The embedded-resolution hypothesis for `F_q((t))` is unnecessary at degree `≤ 2`. (c) Maximal concurrence degree does not create hardness; the number of concurrence points does (companion package). | proved |

## Open questions

1. Exact finite-field threshold: for a partial linear space with all point-degrees `≤ 2`,
   what is the least `q` with a realisation over `F_q`? (Here: `N ≤ q` suffices;
   `q² + q + 1 ≥ #lines` is necessary.)
2. Is the matroid-model witness constructible in logspace (an explicit Sidon-type choice of
   tangent parameters avoiding all involution relations `αxy + β(x+y) + γ = 0`)?
3. Does the bounded-arithmetic statement go down to `V⁰` / `AC⁰`-reasoning, matching the
   `AC⁰` decision procedure?

See `Proof.md`.

## Credits

Extends ConcurrenceDegreeMasterTheorem (`aa09927`) and RealisabilityRecognitionDichotomy
(`f85aaa9`); companion to TriplePointSlicewiseRealisability. Cited: Skolem's reduction of
Diophantine systems to degree 2; Cook's `PV` and Buss's `S¹₂`; Nazir–Yoshinaga,
arXiv:1009.0202 (inductively connected line arrangements), for the related connectivity
literature.

Co-Authored-By: Claude Opus 5.5 &lt;noreply@anthropic.com&gt;
