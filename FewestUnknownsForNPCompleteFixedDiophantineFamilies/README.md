# FewestUnknownsForNPCompleteFixedDiophantineFamilies

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

NP = D (J. Yu, hexagon 2612.00279; second proof, verified in Lean: [ShortProofNPEqualsD](../ShortProofNPEqualsD/)) gives, for every NP language, one fixed polynomial F(x, w_1, …, w_k) whose short integer zeros certify membership of the single input x. The known constructions use many unknowns. **How few unknowns can an NP-complete fixed family have?** This is the complexity analogue of Matiyasevich's question about the number of unknowns for undecidability.

We settle the question over N up to one value: three unknowns suffice and one does not. We locate the open case of two unknowns exactly, using the statements announced by L. Alpöge and coauthor (December 2026, alpo.ge/statements_only.tar.gz; full proofs not yet public). A two-unknown NP-complete family must be fibred over the input line in curves of genus ≤ 1, on a surface that is not of log general type.

## Results

ν(R) = least k such that some F ∈ Z[x, w_1..w_k] and polynomial p make L_{F,p} = {x ∈ N : ∃ w ∈ R^k, |w_i| < 2^{p(ℓ(x))}, F(x, w) = 0} NP-complete. More generally, the cell (r, k) asks for r input parameters and k unknowns. μ(R) = least m such that the value set P(R^m) ∩ N of some polynomial P is NP-complete.

| # | Statement | Status |
|---|---|---|
| 1 | One unknown is easy: for every r and every F(x_1..x_r, w), L_{F,p} ∈ P, over N and over Z | PROVED, unconditional (classical: integer roots of a univariate polynomial in polynomial time) |
| 2 | **Two parameters, two unknowns.** {(β, γ) ∈ N² : ∃ y₁, y₂ ∈ N, (β+1)y₁² + βy₂ = γ} is NP-complete | PROVED, unconditional (reduction from Manders–Adleman) |
| 3 | **One parameter, three unknowns.** With γ := (β+1)y₁² + βy₂, the family x = (β+γ)² + γ, unknowns β, y₁, y₂ ∈ N, is NP-complete. Hence 2 ≤ ν(N) ≤ 3 and 2 ≤ μ(N) ≤ 3 (if P ≠ NP). The value set of P(β, y₁, y₂) = (β+γ)² + γ on N³ is NP-complete | PROVED, unconditional |
| 4 | Over Z, using Gauss's three-triangular-number theorem for positivity: cell (2, 4) is NP-complete, ν(Z) ≤ 7, and μ(Z) ≤ 7 | PROVED, unconditional |
| 5 | **The two-unknown cell (1, 2): necessary geometry.** Let F(x, w₁, w₂) with L_{F,p} NP-complete. (a) Unless NP ⊆ SPP, the generic fibre of {F = 0} → A¹_x has a geometric component of genus ≤ 1. (b) Unless P = NP, {F = 0} has a component S with Zariski-dense integral points that is not of log general type (κ̄(S) ≤ 1). Combined: S is a special affine surface fibred over the input line in curves of genus 0 or 1 | (a) PROVED using UniformBombieriLang.lean `Count`; (b) PROVED using BombieriLangConjecture.lean `LangVojtaGenerated` |
| 6 | Examples in the open cell (1, 2): x = y₁² + y₂² (genus 0, two places; in NP ∩ coNP); x = y₁² − y₂³ (Mordell curves, genus 1; in NP using the announced Lang–Hall bound; P / NP-hard unknown); x = y₁⁴ + y₂⁴ and x = y₁² + y₂⁵ (genus ≥ 2; in UP_{≤c}, so not NP-hard unless NP ⊆ SPP) | assembled; the genus ≥ 2 case uses `Count` |

Complexity table (over N; "OPEN" means neither P nor NP-hardness known):

| unknowns k \ parameters r | 1 | 2 | 3 |
|---|---|---|---|
| 1 | P | P | P |
| 2 | OPEN (geometry forced by Result 5) | NP-complete (Result 2) | NP-complete (Manders–Adleman) |
| 3 | NP-complete (Result 3) | NP-complete | NP-complete |

## Known versus new

KNOWN: Manders–Adleman (αy₁² + βy₂ = γ over N, three parameters, NP-complete); Putnam-style coding of several inputs into one; Gauss (every natural number is a sum of three triangular numbers); integer root finding in polynomial time. Earlier packages in this series: IntegralPointsThueMahlerAndTwoUnknownComplexity (two unknowns with input coefficients), ConstantAmbiguityBarrierForHyperbolicDiophantineProblems and FixedDiophantineFamiliesAndLogSpecialLoci (used for Result 5).

New here: the substitution α = β + 1, which removes one Manders–Adleman parameter (Result 2), and with it the bounds ν(N) ≤ 3 and μ(N) ≤ 3 for single-input families. A literature search found no statement of the least number of unknowns of an NP-complete one-parameter Diophantine family. Result 5, the geometric shape of any two-unknown example, is new. These are simple constructions, and parts may be folklore.

## Weakest step

Result 5(a) needs that all but finitely many fibres inherit the genus of the generic fibre. This is the standard constancy of geometric genus on an open set of the base (Proof.md §5), applied through a resolution of the total surface. The rest of Result 5 is inherited from the two companion packages, with their weakest steps: the readings of the Lean predicates `GeneralType` and `IsLogGeneralType`.

## Open questions

1. Is ν(N) = 2? That is: is there one polynomial F(x, y₁, y₂) with an NP-complete language? By Result 5 it must be a fibration in genus-0 or genus-1 curves over the input line, on a surface of κ̄ ≤ 1. Natural test cases: one-parameter Manders–Adleman families A(x)y₁² + B(x)y₂ = C(x), and Mordell-type families y₁² = y₂³ + x.
2. Is the set of sums of two cubes, or of values y₁² − y₂³, NP-hard under randomised reductions? Is it in P given factoring?
3. Close the gap 2 ≤ ν(Z) ≤ 7. Positivity costs three unknowns per variable here, and a fixed-sign Diophantine encoding of the Manders–Adleman bound with fewer unknowns would lower it.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz: UniformBombieriLang.lean (`Count`), BombieriLangConjecture.lean (`LangVojtaGenerated`), EffectiveMordellSharp.lean (`AllDegrees.Siegel`, for the Mordell example). J. Yu (NP = D); K. Manders and L. Adleman; C. F. Gauss; Yu. Matiyasevich; H. Putnam; S. Fenner, L. Fortnow and S. Kurtz (SPP).
