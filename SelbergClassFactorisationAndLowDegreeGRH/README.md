# Selberg class: non-unique factorisation, GRH failure above degree 80/19, and the logic of orthogonality

Status: informal, for review. Not independently audited. This follows the repository package SelbergClassCounterexampleCrossings. Everything rests on at least one of three unrefereed December 2026 preprints:

- Qiyuan (Alex) Gu, *Counterexamples to Selberg's orthogonality conjectures* (Zenodo record 25302608).
- Bodi Shaibat, *Real degrees in the Selberg class* (Hexagon 2612.03803).
- Adam Henriksson, *A counterexample to the generalized Riemann hypothesis for the full Selberg class* (Hexagon 2612.03876).

## Results

| Report | Main theorem | Status |
|---|---|---|
| [UniqueFactorisationFailsInTheSelbergClass.md](UniqueFactorisationFailsInTheSelbergClass.md) | No element of S of positive degree is prime: for every such F there are G, H ∈ S with F \| GH, F ∤ G and F ∤ H. Explicitly ζ²M₁M₂ = ζ·(ζM₁M₂) = (ζM₁)(ζM₂), where each M_i is a degree-7 Euler product with a functional equation and a single prescribed simple pole pair placed at a zero of ζ. Hence factorisation into primitive elements of S is not unique (the Conrey–Ghosh question), unlike the automorphic L-functions, which form a free monoid | PROVED, given Gu's Sections 4–6 adapted to a pole-prescribing target (checked step by step) |
| [GRHFailsInEveryDegreeAbove80Over19.md](GRHFailsInEveryDegreeAbove80Over19.md) | GRH fails in S in every real degree d > 80/19, including the integer degrees 5–9, with off-line zeros at every real part in (1/2, 1/2 + 1/d). If RH holds for ζ, it fails in every degree above 4. Lindelöf fails in the conductor aspect. A positive proportion of low-lying zeros lie off the line | PROVED, given Shaibat's construction as checked in SelbergClassCounterexampleCrossings |
| [SelbergOrthogonalityIsSigma2Complete.md](SelbergOrthogonalityIsSigma2Complete.md) | For d ≥ 7, on computably presented primitive degree-d members of S with a fixed functional equation, Selberg's diagonal orthogonality (O(1) form) is Σ⁰₂-complete and the asymptotic form is Π⁰₃-complete. Mixed orthogonality is Σ⁰₂-complete. The key step makes Gu's random sign choice computable. Barrier: any Π⁰₁-completeness proof for full GRH would prove GRH for some computable member of positive degree | PROVED, given Gu |
| [RamanujanBoundedRealDegreesAndTheDegreeThreeBarrier.md](RamanujanBoundedRealDegreesAndTheDegreeThreeBarrier.md) | The extended class S# has entire elements with \|a(n)\| ≤ 1 in every real degree d > 1+√2. In S, if [x, x+x^θ] always contains ≫ x^θ/log x primes for some θ < 1/3, there are primitive elements of every non-integer degree in (D(θ), 3). Contrapositively, the Kaczorowski–Perelli degree conjecture on that range forces such prime-deficient intervals. Every single gamma factor Γ(ds/2+μ) with Re μ ≥ 0 and every root number occur | PROVED, with the conditional parts marked |

The `.cpp` files are sanity checks only (C++, `g++ -O2 -std=c++17`), not proofs.

## Corrections and cautions

- The repository note SelbergClassCounterexampleCrossings (LocalGRHIsPiOneComplete.md, open question 2) proposed a coefficient bound along Henriksson's family. SelbergOrthogonalityIsSigma2Complete.md, item 6.3, shows that bound is false.
- SelbergOrthogonalityIsSigma2Complete.md, item 4.5, applies the strong multiplicity one theorem of M. R. Murty and V. K. Murty (1994) to coefficients a(p) agreeing at all but finitely many primes. StrongMultiplicityOneFailsForThinExceptionalSets.md in the earlier package lists the a(p)-only finite-exception case as open and the full-local-factor case as known. The exact hypothesis of the Murty–Murty theorem should be checked before relying on 4.5.

## Open questions

- An all-primitive four-term counterexample P·Q = R·T to unique factorisation.
- GRH failure and non-integer degrees in S on (2, 80/19] unconditionally; Ramanujan-bounded S# elements on (2, 1+√2].
- One member of S with infinitely many off-line zeros; Lindelöf in the t-aspect.
- Π⁰₁-completeness of full GRH for a fixed functional equation.

## Credits

Built on Gu's prime-interpolation method, Shaibat's real-degree construction and Henriksson's GRH counterexample. The classical inputs (Conrey–Ghosh, Kaczorowski–Perelli, Murty–Murty, Jacquet–Shalika, Baker–Harman–Pintz, Littlewood's lemma, Kleene, Shoenfield) are cited in each report.
