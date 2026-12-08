# Approximate tensor isomorphism by field

Status: written proof, not independently audited.

AppTI_K asks, given 3-tensors T, S over K and k, whether some g ∈ GL(K)^3 makes rank_K(T − g·S) ≤ k. It is NP-hard because S = 0 gives tensor rank (Håstad). This package records its exact class over every field and over Z. Details in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For every field F, AppTI_F is polynomial-time many-one equivalent to the existential theory of F. | PROVED (corollary of Schaefer–Štefankovič) |
| 2 | F_q: NP-complete. ℝ: ∃ℝ-complete. ℂ: ∃ℂ-complete. ℚ: equivalent to Hilbert's tenth problem over ℚ. | PROVED (corollaries) |
| 3 | Over Z: Σ⁰₁-complete. | PROVED, given Shitov (weakest step: reduction type in Shitov's integral-domain theorem) |
| 4 | Fixed k ≥ 1 over F_q: TI-complete, NP-complete, or in between? | OPEN |
| 5 | Gap version in coAM; bounded integral version NP-hard? | OPEN |

## Known versus new

Known: tensor rank over F_q is NP-complete (Håstad); tensor rank over a field is equivalent to its existential theory (Schaefer–Štefankovič); tensor rank over Z is undecidable (Shitov). The statements here are immediate consequences once the upper bound (an existential sentence without determinants) is written down; we did not find them stated for approximate isomorphism.

## Weakest step

Theorem 3's lower bound depends on reading Shitov's integral-domain result as a many-one reduction from the existential theory of Z. Without that reading the conclusion is "undecidable and computably enumerable".

## Credits

J. Håstad; M. Schaefer, D. Štefankovič; Y. Shitov; P. Koiran; Y. Matiyasevich, M. Davis, H. Putnam, J. Robinson; J. A. Grochow, Y. Qiao.
