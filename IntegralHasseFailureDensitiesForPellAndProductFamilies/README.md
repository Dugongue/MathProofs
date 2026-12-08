# Integral Hasse failure densities for Pell, product × Pell and quadric families

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

Among everywhere-locally-solvable instances of a Manin family, what proportion has no integer solution, and is the failure an integral Brauer–Manin obstruction? A Bhargava-style census across the families that carry worst-case hardness of bounded bilinear problems.

## Results

| # | Family (distribution) | Relative failure density | Brauer–Manin? | Status |
|---|---|---|---|---|
| 1 | x² − by² = a, any non-square b | – | every failure is integral Brauer–Manin (Br₁) | KNOWN (Harari; Wei–Xu) |
| 2.1 | x² − by² = a, b fixed, \|a\| ≤ A | → 0 | yes | KNOWN (Bernays; Clark–Pollack–Rouse–Thompson); direct sketch with rate (log A)^{−1/(2\|H\|)} |
| 3.2 | x² − by² = −1, squarefree b ≤ B | → α = ∏_{j odd}(1 − 2^{−j}) ≈ 0.419 | yes | PROVED from KNOWN (Koymans–Pagano) |
| 4.1 | x² − by² = a, b ≤ B₀ fixed bound, A → ∞ | → 0 | yes | PROVED from KNOWN |
| 4.2 | x² − by² = a, (a, b) in a growing box | → 0 expected | yes | CONJECTURE (needs Cohen–Lenstra–Hooley-type class-group control) |
| 5.1 | product × Pell pq = r, r² − 2t² = 1, 2^e ‖ t, p ≡ a (mod m); m ≤ X, a a uniform unit | → (1 − 4^{−e})/12 for e ≥ 2 (5/64 at e = 2; limit 1/12) | – | PROVED from the earlier complete decision |
| 5.2 | same with 4 \| t | 5/64 | 4/64 quaternion Brauer–Manin, 1/64 descent–Brauer–Manin (order-4 class on torsors) | PROVED from earlier packages |
| – | ax² + by² + cz² = n, n fixed | → 0 | yes | KNOWN (Mitankin; Santens) |
| – | definite x² + b(z₁² + ⋯ + z₄²) = A, b ≥ A^{1/2+δ} | → 1 | no (Br = Br₀) | PROVED (companion package DefiniteQuadricFamiliesOnAverage) |

Answer to the guiding question: the integral Brauer–Manin obstruction occurs with **positive density** in Manin families, on the negative-Pell slice and in the product × Pell stratum, and with **density zero** in fixed-form and (conjecturally) full two-parameter Pell families. The positive-density cases come from 2-adic mechanisms: the 2-part of the narrow class group, and a reciprocity law on prime divisors of the Pell sequence. The only density-one failures, in definite quadric families, are not Brauer–Manin at all.

## Known versus new

KNOWN and cited: Harari and Wei–Xu (integral Brauer–Manin for tori); Bernays and Clark–Pollack–Rouse–Thompson; Koymans–Pagano (Stevenhagen's conjecture); Fouvry–Klüners; Mitankin and Santens. The complete decision and the Brauer–Manin and descent explanations for product × Pell are earlier packages of this project. Not found in the literature: the density (1 − 4^{−e})/12 and its split into Brauer–Manin and descent parts, the census across these families, and the formulation of Conjecture 4.2 with its precise obstruction.

## Weakest step

Rows 5.1–5.2 inherit the complete decision and the Brauer–Manin and descent attributions from earlier packages, which are written proofs not independently audited. Row 1 is a citation of Harari's theorem in the integral form, not re-derived.

## Open questions

1. Conjecture 4.2 (density zero in the two-parameter Pell box).
2. Failure densities in the general product × Pell stratum r² − dt² = 1, where the reciprocity laws involve non-abelian Kummer fields.
3. A Manin family whose positive-density Brauer–Manin failures do not come from a 2-adic mechanism.

## Credits

P. Bernays; P. L. Clark, P. Pollack, J. Rouse and K. Thompson; D. Harari; D. Wei and F. Xu; J.-L. Colliot-Thélène and F. Xu; P. Koymans and C. Pagano; É. Fouvry and J. Klüners; P. Stevenhagen; V. Mitankin; T. Santens; H. Cohen and H. W. Lenstra; C. Hooley. Announced ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
