# Fewer sign conditions in product thresholds for Hilbert's tenth problem

**Status: written proof, not independently audited.** All bounds stay CONDITIONAL on the universal system of
Z.-W. Sun (arXiv:2609.01594v3, §8), whose statement is used and whose proof was not audited, exactly as in the
earlier package `MultiplicativeComplexityThresholds`.

Three of the 19 positivity conditions imposed by hand on Sun's system are redundant or can be merged:
λ > 0 follows from the other equations; i needs no condition, because i = 0 is impossible and i ↦ −i is a symmetry;
and the three conditions L, η, s > 0 are equivalent to L ≥ 2 together with one interval product
(η − 1)(2L − 2 − η) ≥ 0.

## Results

| statement | before | now | status |
|---|---|---|---|
| H_n (n product constraints l·l' = l'') undecidable | n ≥ 107 | n ≥ **99** | CONDITIONAL on Sun's system; count PROVED (written) |
| Q_k (k quadratic equations) undecidable | k ≥ 54 | k ≥ **51** | same |
| Q_k with the input in one right-hand side | 55 | **52** | same |
| CP² extension with s relative 6-cells undecidable | s ≥ 40 | s ≥ **39** | same |
| λ > 0 is a consequence of the other conditions (Lemma 1) | — | — | PROVED (written) |
| i needs no sign condition (Lemma 2) | — | — | PROVED (written) |
| (L, η, s ≥ 1) ⟺ L ≥ 2 and (η − 1)(2L − 2 − η) ≥ 0 (Lemma 3) | — | — | PROVED (written) |
| Two sign conditions with a free positive sum cost τ_+ + 1, not 2τ_+ | — | — | PROVED (written) |
| In the straight-line model (affine combination of two products, no auxiliary equations) the set N is not definable, so positivity costs exactly 3 there (Prop. B) | — | — | PROVED (written) |

The gaps are now 3 ≤ m*(H) ≤ 99 and 2 ≤ m*(Q) ≤ 51 (lower bounds as in the earlier packages).

## Open questions

1. τ_+ ∈ {2, 3} in general: can two product constraints with genuine (non-definitional) equations cut out N?
   Proposition B shows any such encoding must use auxiliary equations.
2. Further redundant conditions in Sun's system: the remaining 14 plain conditions (c, D_0, ℓ, μ, α, Δ, ε, φ, F,
   j, o, k, w, r) were not derivable by the sign chase; deciding which of them can be weakened to "≠ 0" or dropped
   would need Sun's proof, not only his statement.
3. The same bookkeeping for the published route (Mishchenko–Treier's quadratic form of Jones's system).

## Credits

Z.-W. Sun (the universal quadratic system); J. P. Jones and A. Mishchenko–A. Treier (published route, not
revisited); Gauss–Legendre (three squares); P. Bernays and E. Landau (density of values of binary forms). The
transcription, sign chase and earlier counts are from the package `MultiplicativeComplexityThresholds`.
No novelty is claimed beyond the explicit counts and the three lemmas.

Full proofs: [Proof.md](Proof.md).
