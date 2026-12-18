# Crossing the December 2026 Selberg-class counterexamples with repository results

Status: informal, for review. Not independently audited. Every result here depends on at least one of three unrefereed December 2026 preprints:

- Qiyuan (Alex) Gu, *Counterexamples to Selberg's orthogonality conjectures* (Zenodo record 25302608).
- Bodi Shaibat, *Real degrees in the Selberg class* (Hexagon 2612.03803).
- Adam Henriksson, *A counterexample to the generalized Riemann hypothesis for the full Selberg class* (Hexagon 2612.03876).

The Riemann hypothesis for ζ and GRH for automorphic L-functions are not assumed. Results that use them are marked CONDITIONAL in the reports.

## Results

| Report | Main theorem | Status |
|---|---|---|
| [GRHFailsInEveryDegreeAboveNine.md](GRHFailsInEveryDegreeAboveNine.md) | For every real d > 9 there are entire members of S of degree d with off-line zeros near any β in an explicit interval R_d ⊂ (1/2, 1). Consequences: GRH fails in every real degree above 9 (previously only degree 25); real parts of zeros are dense in (1/2, 1); the degree conjecture fails for every non-integer d > 9 (a second, independent route); no uniform error term x^ϑ with ϑ < 1 in the prime number theorem for S | PROVED, given the sources |
| [DegreeSpectrumOfTheExtendedSelbergClass.md](DegreeSpectrumOfTheExtendedSelbergClass.md) | The set of degrees of the extended Selberg class S# is exactly {0,1} ∪ [2,∞): every real d > 2 is realised by an entire element with real coefficients, gamma factor Γ(ds/2) and root number +1. In S itself the threshold of 2612.03803 drops from 60/13 to 80/19 (Baker–Harman–Pintz in place of Guth–Maynard); under RH every d > 4; the method stops at max(3, 2/(1−θ)) | PROVED, with the conditional parts marked |
| [StrongMultiplicityOneFailsForThinExceptionalSets.md](StrongMultiplicityOneFailsForThinExceptionalSets.md) | For d ≥ 7 there are many distinct primitive members of S of degree d with one functional equation and identical Euler factors outside a set E of primes with Σ_E 1/p < ∞ and #E(x) ≲ x/(log x)². So strong multiplicity one fails for density-zero exceptional sets (the known positive results need x^{1/2−δ}). In each fixed degree d ≥ 7, the leading prime-sum matrices are exactly the positive semidefinite cone | PROVED, given Gu |
| [LocalGRHIsPiOneComplete.md](LocalGRHIsPiOneComplete.md) | For computably presented members of S with a fixed degree-25 functional equation, "no zero in the box Re s > 9/16, \|Im s\| < h" is Π⁰₁-complete. The same holds in every degree ≥ 25. Selberg's orthogonality conditions are Σ⁰₂, and diagonal orthogonality is Π⁰₁-hard | PROVED (Σ⁰₂-completeness of orthogonality PARTIAL) |

The `.cpp` files are sanity checks only (C++, `g++ -O2 -std=c++17`), not proofs.

## Open questions

- Integer degrees 7, 8 and 9 for GRH failure; degrees of S in (2, 80/19] outside the integers.
- A counterexample to unique factorisation into primitives in S.
- Strong multiplicity one with finitely many exceptions; orthogonality in degrees 2–6.
- A single member of S with infinitely many off-line zeros, or one that fails Lindelöf.
- Π⁰₁-completeness of the full GRH for a fixed functional equation (it seems to need a member known to satisfy GRH).

## Credits

The constructions build on Gu's prime-interpolation method, Shaibat's real-degree construction and Henriksson's GRH counterexample; the classical inputs are Kaczorowski–Perelli, Soundararajan, Farmer, Baker–Harman–Pintz, Huxley and Guth–Maynard, as cited in each report.
