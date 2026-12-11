# q-coordinates already flip, and the graph of j defines ℤ

**Status: written proof, not independently audited.**

## Summary

Along the modular tower 𝔥 → 𝔻* (q = e^{2πiτ}) → Y(1) (j), we locate where the decidability of CM points flips, and we settle the graph of j.

1. **Graph of j.** ℤ = {x : j(i + x) = 1728 and j(ρ + x) = 0}. This is a quantifier-free positive definition with algebraic constants. So ∃⁺Th(ℂ, graph of j) is undecidable by Matiyasevich alone, and the full theory interprets arithmetic. The proof is short: both CM conditions force x ∈ ℚ(i) ∩ ℚ(√−3) = ℚ, and the imaginary-part identity |ci + d| = 1 then forces x ∈ ℤ.
2. **q-coordinates.** On the partial quotient by U(ℤ), the CM set Q_CM = e^{2πi·IQ⁺} has decidable positive-existential theory, assuming Schanuel's conjecture. A sentence is true iff some maximal torsion coset of the relevant variety has a positive cocharacter direction and leaves the excluded set. This is a linear program plus Laurent's theorem. "True" answers are unconditional. Even with transcendental parameters, the rational trap now yields only μ_∞ = ℚ/ℤ.

So the flip from Σ⁰₁-complete to decidable already happens at the first unipotent quotient, not at the arithmetic quotient.

## The law

**Unipotent flip law.** In the modular tower, the CM set has:
- Σ⁰₁-complete ∃⁺-theory upstairs (IQ⁺), because the rational trap defines ℚ;
- decidable ∃⁺-theory on U(ℤ)∖𝔥 (Q_CM), conditional on Schanuel, because the trap only reaches ℚ/ℤ;
- decidable ∃⁺-theory downstairs (singular moduli), unconditionally.

The *graph* of the uniformization is undecidable at every level where integer translates are visible (Γ_j defines ℤ). On a fundamental domain it is tame (o-minimal).

## Instance table (recovered results)

| # | Instance | Source |
|---|---|---|
| 1 | ∃⁺Th(ℂ, IQ⁺) Σ⁰₁-complete | round-1 package UniformizationFlipsDecidabilityOfSpecialPoints, via Bhargava–Burungale 2611.16130 |
| 2 | Th(ℂ, singular moduli) decidable; effective singular moduli equations in every dimension | Scanlon arXiv 2508.17485 with Binyamini; Hexagon 2612.01194 (announced input) |
| 3 | Th(ℂ, μ_∞) decidable; torsion cosets computable | Zilber; Laurent; Aliev–Smyth |
| 4 | j on a fundamental domain is definable in ℝ_{an,exp} | Peterzil–Starchenko |
| 5 | Schanuel used only to certify absence of solutions (Th(ℝ, exp) ≤_T 0′ under Schanuel) | our Schanuel campaign; Macintyre–Wilkie |
| 6 | Graph of exp defines 2πiℤ | classical (Laczkovich, Kirby for existential hardness) |

## New cases predicted and proved

1. ∃⁺Th(ℂ, graph of j) is undecidable, and ℤ is quantifier-free definable (Theorem 1). The same holds for every congruence uniformization (Corollary 2d). This answers round-1 open question 3.
2. ∃⁺Th(ℂ, e^{2πi·IQ⁺}) is decidable under Schanuel, with an explicit procedure whose positive answers are unconditional (Theorem 5). This answers round-1 open question 1, conditionally.
3. With transcendental parameters e^{−2π} and e^{−2π√2}, the trap defines exactly μ_∞ (Lemma 4).

## Results

| Statement | Status |
|---|---|
| Thm 1: ℤ = {x : j(i+x) = 1728, j(ρ+x) = 0} | PROVED |
| Cor 2: ∃⁺Th(ℂ, Γ_j) undecidable; Th(ℂ, Γ_j) not arithmetical; congruence Γ too | PROVED |
| Lemma 4: trap on Q_CM yields μ_∞ | PROVED |
| Thm 5a: witness criterion sufficient | PROVED |
| Thm 5b–c: criterion necessary; ∃⁺Th(ℂ, Q_CM) decidable | CONDITIONAL on Schanuel's conjecture |
| Cor 6: flip already at U(ℤ) | CONDITIONAL on Schanuel (middle step); other steps PROVED |
| Upper bound for ∃⁺Th(ℂ, Γ_j) | OPEN |

Score: 6/10. This is a clean answer to two natural questions about modular functions in model theory: where along the tower decidability is lost, and the graph of j. Theorem 1 is short enough to be quoted widely. The q-coordinate result is conditional, and parts of the graph-of-j statement are likely folklore in universally quantified form (x ∈ ℤ iff j(τ + x) = j(τ) for all τ). The quantifier-free positive form with algebraic constants appears to be new.

## Open questions

1. Siegel q-coordinates: decidability of ∃⁺Th(ℂ, q(CM points of 𝔥_g)) under Schanuel.
2. An unconditional version of Theorem 5, which needs algebraic independence of e^{π√d₁} and e^{π√d₂}.
3. Is ∃⁺Th(ℂ, Γ_j) in Σ⁰₁, for example under a modular Schanuel conjecture?
4. Is the full first-order theory of (ℂ, CM points of A_g) decidable, via Scanlon's method and the uniform bounds of 2612.01192/01220?

## Credits

Hexagon works: 2612.01194 "Effective Singular Moduli Equations and Modular Zilber–Pink Hold in Every Dimension" (D. Goel); 2612.01192 and 2612.01220 (D. Goel), all resting on statements announced by Alpöge and a collaborator.

Also cited: T. Scanlon (arXiv 2508.17485); G. Binyamini; M. Bhargava, A. Burungale (arXiv 2611.16130); Y. Matiyasevich; A. Gelfond, Th. Schneider; S. Schanuel; Y. Peterzil, S. Starchenko; M. Laurent; I. Aliev, C. Smyth; B. Zilber; M. Laczkovich; J. Kirby; A. Macintyre, A. Wilkie.

Related packages: UniformizationFlipsDecidabilityOfSpecialPoints, UpstairsSpecialSetsAreH10OfTheTrapField, EffectiveAndreOortIsExistentialDecidability.
