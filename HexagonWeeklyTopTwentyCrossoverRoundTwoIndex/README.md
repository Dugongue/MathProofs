# Hexagon weekly top twenty crossover, round two: index (2026-12-11)

This is the second round on the open questions left by [HexagonWeeklyTopTwentyCrossoverIndex](../HexagonWeeklyTopTwentyCrossoverIndex/). It produced five packages. The strongest gives a better unknown count: Hilbert's tenth problem over ℚ is Σ⁰₁-complete for every n ≥ 27 unknowns. Round one had 83, and the previous best was a Turing reduction at 27. No package reaches 7.

Status: written proofs, not independently audited.

## Ranked results

| Score | Package | Main statement | Status |
|---|---|---|---|
| 5.5 | [HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns](../HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns/) | HTP_n(ℚ) is Σ⁰₁-complete (creative, computably isomorphic to K) for n ≥ 27: the cutoff in Sun's reduction is bounded by a computable function. BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 28, and HTP_{r−1}(ℚ) ≤ BLIN_r(ℚ) ≤ HTP_r(ℚ) | PROVED given Sun arXiv 2610.20691 |
| 5 | [NoLoopFailsOverEveryFiniteFieldOfCharacteristicTwo](../NoLoopFailsOverEveryFiniteFieldOfCharacteristicTwo/) | Tang's construction works over every cyclic cubic extension in characteristic 2. Strong no loop fails over every characteristic-2 field with a Galois group of order divisible by 3, which includes every finite field of characteristic 2 | PROVED (Tang 2612.01270 §§4–5 as input) |
| 5 | [KronheimerExteriorHasExoticBoundaryAction](../KronheimerExteriorHasExoticBoundaryAction/) | The filling slopes of Kronheimer's torus exterior are homeomorphically but not diffeomorphically equivalent. A form-theoretic unknotting criterion for ℤ-tori in S⁴ shows the known invariants cannot decide unknottedness. No manifold homeomorphic to CP²#(−CP²) double covers a homotopy sphere branched along an orientable surface | PROVED (Kronheimer 2612.00992 as input) |
| 4 | [PerfectGenerationOnKroneckerAlgebrasHasOnlyLeavittWitnessesFromThreeArrows](../PerfectGenerationOnKroneckerAlgebrasHasOnlyLeavittWitnessesFromThreeArrows/) | Perfect generation is decidable on K₁ and K₂. On K₃ there is a non-generating module that no finite-dimensional or rank invariant detects, with localization M₂(L(1,2)). On K_n the problem is equivalent to an invertibility problem over free algebras | PROVED |
| 4 | [KernelPiecesActLikeAtomsForPositiveTransitiveOperators](../KernelPiecesActLikeAtomsForPositiveTransitiveOperators/) | A transitive positive operator that dominates a kernel piece has r_ess = r > 0, so it cannot be quasinilpotent. Hence no transitive positive kernel operator is quasinilpotent, including on Lᵖ[0,1] | PROVED; partly close to Ando–Krieger, de Pagter, Drnovšek |

## Supersedes
NoLoopFailsOverEveryFiniteFieldOfCharacteristicTwo supersedes NoLoopFailsOverEveryCharTwoFieldNotContainingF8. HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns supersedes the count of 83 in ManyOneHilbertTenthOverQWithEightyThreeUnknowns.

## Still open
- Is Kronheimer's Σ topologically unknotted? This needs the actual equivariant form of the exterior. Is any X_n the standard S⁴? Does every solution of ββ̄ = 1 + Nαδ have an isotropic basis vector? A yes would prove the genus-one unknotting conjecture.
- HTP_n(ℚ) for n ≤ 26. A sign gadget for elliptic indices would give 23. Other open targets: a definition of ℤ^m in ℚ^m with o(20m) unknowns, and primes as the positive values of a polynomial on ℤ⁵.
- Positive transitive operators on ℓ², on L²[0,1]⊕ℂ, on Lᵖ⊕L^q and on Lᵖ(L^q) for p ≠ q. Is there a transitive positive kernel operator on L²[0,1]?
- No loop in characteristic 0, in odd characteristic, and over characteristic-2 fields whose Galois group order is prime to 3.
- Perfect generation on wild Kronecker algebras, on hereditary algebras with three or more simples, and on two-simple algebras of global dimension 2.
- Γ₄(4), Γ₄(8), and Ivanov's conjecture in genus 3 and genus ≥ 5 (not attempted this round).

## Credits
Z.-W. Sun; Z.-W. Sun and J. Xie (2612.00568); P. Kronheimer (2612.00992); A. Conway and M. Powell; A. Juhász and M. Powell; Z. Szabó (2612.01009); Q. Tang (2612.01270); H. Enomoto (2612.00431); A. Neeman, A. Ranicki, A. Schofield; W. G. Leavitt; P. Tradacete (2612.00658); T. Ando, H. J. Krieger, B. de Pagter, R. Drnovšek; M. Christ.
