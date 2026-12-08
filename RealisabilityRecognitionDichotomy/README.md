# The Realisability Recognition Dichotomy: one invariant for three decidable/undecidable islands

**Status: written synthesis proof, not independently audited.** Recombination of four
packages from the 2026-12-07 crossover runs. One input (the Fermat–Hodge compression)
is CONDITIONAL on an unaudited hexagon result; every step using it is flagged.

This note shows that three apparently unrelated "can this combinatorial datum be realised
geometrically / is this class algebraic?" decision problems are governed by a **single
integer-valued structural invariant** — the *concurrence degree* of the defining incidence
system — and that the decidable/undecidable dividing line is **universally at degree 3**
(three objects through one point: the von Staudt coordinatisation threshold).

## Inputs combined

| id | package | role here |
|---|---|---|
| `85b8ffa` | FermatFourfoldHodgeAlgebraicityDecidable | the Hodge-algebraicity island (degenerate `d ≤ 1`) |
| `3efa3e5` | LineSchemeRecognitionDichotomy | the line-scheme island + degree-3 hardness axis |
| `63180ad` | AlgebraicMatroidLineSchemeBoundary | point-degree (not rank) is the parameter; char-0/char-p faces |
| `7b509dc` | ProductAutomorphismRigidityEncodings | the product-rigidity no-collapse island (degenerate `d ≤ 1`) |

## The invariant

A *geometric realisability/algebraicity predicate* `P` is presented by a uniform recursive
map `x ↦ Σ_x`, where `Σ_x` is a finite polynomial system over a base field `k` whose
`k`-solutions of the prescribed type are exactly the realisations of `x`, so
`P(x) ⟺ Σ_x` is solvable. Its **concurrence degree** `d(x)` is the degree of the first
incidence relation that cannot be removed by a linear substitution. In incidence geometry
`d(x)` is literally the **point-degree**: a point forced onto `≤ 2` prescribed lines gives
a *linear* coordinate relation; a point on `3` prescribed lines gives the first
*concurrence determinant* `det = 0`, a genuinely multilinear/cubic relation. Von Staudt's
theorem of projective coordinatisation says degree 3 is exactly where field `+` and `×`
become constructible inside the configuration.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Island.** If `d(x) ≤ 2` uniformly, `P` is decidable: over any infinite field the realisation locus is rational or a conic bundle with an effective `k`-point / emptiness test. | proved (from inputs) |
| 2 | **Degenerate sub-island.** Lattice membership (Hodge-algebraicity, `85b8ffa`) and permutation rigidity (product no-collapse, `7b509dc`) are the `d ≤ 1` floor of the island — finite linear algebra, always decidable. | proved; Hodge compression CONDITIONAL on hexagon 2612.00772 |
| 3 | **Wall.** If the family attains `d = 3`, `P` is HTP-hard over `k`: von Staudt coordinatisation embeds an arbitrary Diophantine system. Unconditionally undecidable for `k = ℚ`; for `k = 𝔽_p(x)` via Boege–Yashfe matroid undecidability. | proved (ℚ face uncond.); char-p face cited |
| 4 | **Threshold.** `d = 3` is minimal: there is **no** undecidable realisability family of concurrence degree `≤ 2`. The jump sits at the first concurrence (three objects, one point). | proved |

**Upshot.** The Hodge island, the line-scheme/matroid dichotomy, and the product-rigidity
no-collapse are *one* phenomenon. Hodge and rigidity are decidable not by luck but because
their natural presentations are concurrence degree `≤ 1`; the incidence predicate is
decidable on its `≤ 2` stratum and undecidable above, by the *same* invariant, with the
dividing line universally at 3.

## Open questions

1. Is every realisability predicate of concurrence degree exactly 2 decidable *uniformly*
   in `k`, or only field-by-field? (Conic arithmetic is uniform over `ℚ`; higher
   genus-0 bundles?)
2. Does the `𝔽_p(x)` char-p face of the wall match the char-0 (`ℚ`) face in *degree*
   of the embedded Diophantine system, or only in undecidability?
3. Is the Fermat–Hodge compression (`d ≤ 1` conditional on 2612.00772) matched by an
   unconditional `d ≤ 2` bound through the effective Aoki–Shioda lattice alone?

See `Proof.md` for the invariant, all four proofs, and the conditional map.

## Credits

Combines, by slug/commit: FermatFourfoldHodgeAlgebraicityDecidable `85b8ffa`;
LineSchemeRecognitionDichotomy `3efa3e5`; AlgebraicMatroidLineSchemeBoundary `63180ad`;
ProductAutomorphismRigidityEncodings `7b509dc`. Cited inputs: Boege–Yashfe
(arXiv:2607.14907); the bilinear master theorem (arXiv:2612.00484); Heavy Sack integral-Hodge
hexagon (arXiv:2612.00772, AI-produced, unaudited); von Staudt coordinatisation; Lindström
(linear = algebraic on the island). Matiyasevich/HTP over `ℚ` for the degree-3 face.

Co-Authored-By: Claude Opus 4.8 &lt;noreply@anthropic.com&gt;
