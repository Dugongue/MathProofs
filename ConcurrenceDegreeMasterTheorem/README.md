# A concurrence-degree filtration of the master theorem: resolution-conditional decidability is exactly the sub-threshold stratum

**Status: written synthesis proof, not independently audited.** Recombination of two
2026-12-07 crossover packages with a fresh master-theorem argument. The resolution step is
CONDITIONAL on char-`p` embedded resolution (as in its source `d9e82e5`); flagged throughout.

The master theorem (arXiv:2612.00484; Manin Conjecture 7.2 / Q-BLIN solvability, formalized
unconditionally as `ManinKP.Manin72Unconditional.manin72`) equates a Manin-type
projective-scheme decision problem with Hilbert's Tenth over the base ring. It answers
*whether* the problem is as hard as HTP, but not **where, geometrically, the HTP-hardness
enters**. This note stratifies the solvability predicate by **concurrence degree** (=
point-degree) and pins the hardness to a single place.

## Inputs combined

| id | package | role here |
|---|---|---|
| `d9e82e5` | ResolutionConditionalSemistableDecidability | `EmbRes_p ⇒ Th_∃(F_q((t)))` decidable ⇒ Manin decision solvable |
| `63180ad` | AlgebraicMatroidLineSchemeBoundary | point-degree is the parameter; degree-3 floor, two char faces |
| `3efa3e5` | LineSchemeRecognitionDichotomy | degree-`≤ 2` island realisable with rational coordinates |
| — | master theorem (arXiv:2612.00484) | the solvability predicate being stratified |

## Results

Let `MT_{≤d}` be the master-theorem solvability predicate restricted to projective schemes
whose incidence presentation has concurrence degree `≤ d`.

| # | Statement | Status |
|---|---|---|
| 1 | `MT_{≤2}` is decidable over every base whose relevant local existential theory is decidable: number-field/`p`-adic bases by conic + lattice arithmetic; `F_q((t))`, `F_q[[t]]` by Denef–Schoutens. | proved; `F_q((t))` case CONDITIONAL on `EmbRes_p` |
| 2 | `MT_{=3}` is HTP-complete over the base: three concurrent incidences implement von Staudt arithmetic, embedding an arbitrary Diophantine system. The **minimal undecidable fibre**. | proved (ℚ face uncond.) |
| 3 | The resolution hypothesis of `d9e82e5` buys decidability **exactly** up to concurrence degree 2 and provably **no further**: even granting `EmbRes_p`, the degree-3 stratum stays HTP-hard because the hardness is *intrinsic* (von Staudt), not a resolution failure. | proved |
| 4 | **Geometric location of HTP-hardness.** The master theorem's HTP-hardness enters precisely at point-degree 3 (the first concurrence / von Staudt threshold) and nowhere below; the concurrence-degree filtration is a genuine graded refinement with the jump between strata 2 and 3. | proved |

**Upshot.** "Where does the master theorem become as hard as HTP?" has an exact geometric
answer: at the first concurrence, point-degree 3. The resolution-decidable tier of
`d9e82e5` is identified as *precisely* the concurrence-degree-`≤ 2` stratum — resolution
settles the linear-quadratic incidence geometry and provably cannot reach the cubic
concurrence stratum, which is HTP-hard for a reason orthogonal to resolution.

## Open questions

1. Is `MT_{≤2}` decidable *uniformly* in the base ring, or does the decision procedure's
   complexity blow up along the arithmetic of the base?
2. Does `EmbRes_p` decide a strictly larger stratum than degree 2 for *special* (e.g.
   toric / low-codimension) schemes, shifting the effective wall upward in a restricted
   class?
3. Is there a concurrence-degree-`2.5` analogue — a presentation with a single forced
   cubic but no full von Staudt chain — that is decidable, sharpening "minimal" from
   degree to number-of-concurrences?

See `Proof.md` for the stratification, the resolution-extent argument, and the conditional map.

## Credits

Combines: ResolutionConditionalSemistableDecidability `d9e82e5`;
AlgebraicMatroidLineSchemeBoundary `63180ad`; LineSchemeRecognitionDichotomy `3efa3e5`;
and the bilinear master theorem (arXiv:2612.00484, companion work; Manin 7.2 formalized as
`ManinKP.Manin72Unconditional`). Denef–Schoutens decidability of `Th_∃(F_q((t)))`;
von Staudt coordinatisation; Boege–Yashfe (arXiv:2607.14907) for the char-`p` face;
Matiyasevich/HTP over `ℚ`.

Co-Authored-By: Claude Opus 4.8 &lt;noreply@anthropic.com&gt;
