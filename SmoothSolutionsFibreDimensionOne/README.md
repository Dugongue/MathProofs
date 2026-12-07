# Smooth solutions in one complex variable: fibre dimension at most one

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over C^∞(C) (smooth complex-valued functions of one complex variable, with the constant z). The package SmoothSectionsHolomorphicGermCriterion proved that the holomorphic-germ criterion (HG) is necessary and decidable, and sufficient for generically smooth systems. Sufficiency in general was reduced to a stratified smoothing statement (Lemma R): a continuous section that must cross strata of the fibres should be replaceable by a smooth one with the same boundary behaviour.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Lemma R holds when the generic fibre has dimension ≤ 1 (singular, reducible fibres allowed) | proved |
| Thm 2 | For such systems: solvable in C^∞(C) ⇔ (HG); hence H10 over C^∞(C) is decidable on systems with generic fibre dimension ≤ 1 | proved (with the cited criterion package) |

Method. With fibre dimension ≤ 1, every change of stratum is a passage between a curve piece and a point stratum X, which is a finite covering of the regular region. Near the set where the given continuous section meets X, replace it by the nearest branch of X on a smooth subsurface N. On a collar of ∂N, leave that branch along the unique local branch of the normalisation in which the old section lies, with a flat radial factor, then interpolate to the old section and smooth relative to N. Winding numbers around the branch point are absorbed by letting the direction of departure rotate.

## Open questions

- Lemma R in fibre dimension ≥ 2, where chains of strata X ⊂ cl(Y₁) ⊂ cl(Y₂) and junctions of three regions occur. The natural route is a version of the collar construction using Mather's control data.
- Real-analytic solutions: is (HG) for one horizontal irreducible component sufficient for C^ω?
- C^k for finite k.

## Credits

Thom and Mather (isotopy lemmas, control data), H. Whitney (approximation), Sard. Builds on the repository packages SmoothSectionsHolomorphicGermCriterion and ContinuousComplexFunctionsOneVariable. No priority is claimed for the smoothing technique, which is elementary.

Proofs: [Proof.md](Proof.md).
