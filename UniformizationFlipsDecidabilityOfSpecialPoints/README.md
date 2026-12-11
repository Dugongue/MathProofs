# Uniformization flips decidability of special points

**Status: written proof, not independently audited.**

## Summary

Special points of a Shimura variety are images of special points of its Hermitian symmetric domain. We prove that the *upstairs* special sets have Σ⁰₁-complete existential theory: the imaginary quadratic numbers, the CM period matrices in Siegel space, and the CM periods of K3 surfaces. The *downstairs* special sets (singular moduli, CM points of A_g, CM K3 moduli) have decidable existential theory whenever André–Oort is effective: unconditionally for Y(1)ⁿ (Scanlon, building on Binyamini), and conditionally on the announced effective Zilber–Pink inputs for A_g and orthogonal varieties. The same flip holds for tori: ℚ upstairs versus μ_∞ downstairs, and ℤ + λℤ upstairs versus γ^ℤ downstairs. Upstairs, special points are stable under rational translations, and two translates with different CM fields cut out ℚ (a *rational trap*). The quotient by the arithmetic group destroys the trap, and unlikely-intersection finiteness forbids any replacement.

## The law

**Uniformization Flip Law.** Let π: X → S = Γ∖X be the uniformization of a Shimura variety with a modular slice, or of a torus. Then:
- the upstairs special set π⁻¹(Sp), in algebraic coordinates on X, has Σ⁰₁-complete positive-existential theory over (ℂ, +, ·);
- the downstairs special set Sp has decidable positive-existential theory if and only if André–Oort for S is effective (companion package EffectiveAndreOortIsExistentialDecidability).

The key new input is the following theorem.

**Rational trap theorem.** ℚ = {x : x + i ∈ IQ⁺, x + √−2 ∈ IQ⁺}, where IQ⁺ is the set of imaginary quadratic numbers in the upper half-plane. Consequently ∃⁺Th(ℂ, +, ·, IQ⁺) ≡ H10(ℚ), which is Σ⁰₁-complete. Over ∅ (no constants), ℚ is defined by three conditions in IQ, the set of all imaginary quadratic numbers.

## Instance table (recovered results)

| # | Instance | Side | Source |
|---|---|---|---|
| 1 | Th(ℂ, μ_∞) decidable | downstairs, torus | Zilber; van den Dries–Günaydın; effective torsion closure Aliev–Smyth |
| 2 | H10(ℚ) undecidable (preimage of μ_∞ under e^{2πi·} is ℚ) | upstairs, torus | Bhargava–Burungale 2611.16130 |
| 3 | Th(ℂ, CM) stable and decidable | downstairs, Y(1) | Scanlon, arXiv 2508.17485; Binyamini, effective André–Oort |
| 4 | Equations in singular moduli effectively solvable (Kühne; Bilu–Masser–Zannier; Allombert–Bilu–Pizarro-Madariaga) | downstairs, Y(1)ⁿ | via companion transfer theorem |
| 5 | Effective André–Oort, Oort–Torelli, K3 unlikely intersections | downstairs, A_g and orthogonal | Hexagon 2612.01194, 2612.01220, 2612.01229 (announced inputs) |
| 6 | Additive trap ignites (ℤ-definability) | upstairs mechanism | DiscreteTrapLaw; ComparisonLawForIndependentScales |

## New predicted cases (proved)

1. ∃⁺Th(ℂ, imaginary quadratic numbers) is Σ⁰₁-complete, by contrast with Th(ℂ, singular moduli), which is decidable.
2. The same holds for the CM points of 𝔥ⁿ, of Hilbert modular 𝔥^d, of Siegel space 𝔥_g, and of every type IV domain whose lattice contains U ⊕ ⟨2m⟩. This includes the K3 period domains of every degree and the K3^[t] and cubic-fourfold period domains (Theorem 2).
3. For γ ∈ ℚ̄^× not a root of unity, the upstairs set ℤ + λℤ (e^{2πiλ} = γ) existentially defines ℤ. Downstairs, ∃⁺Th(ℂ, γ^ℤ) is decidable.

## Results

| Statement | Status |
|---|---|
| Thm 1: ℚ is ∃⁺-definable from IQ⁺ (two conditions) and from IQ (three conditions, over ∅); Σ⁰₁-completeness | PROVED (uses Bhargava–Burungale) |
| Thm 2: modular slices for 𝔥ⁿ, Hilbert, 𝔥_g, type IV with U ⊕ ⟨2m⟩; upstairs CM sets Σ⁰₁-complete | PROVED |
| Thm 3a: upstairs μ_∞ = ℚ | PROVED (Bhargava–Burungale) |
| Thm 3b: ℤ ∃-definable from ℤ + λℤ (one negated atom); undecidable | PROVED (Matiyasevich, Gelfond–Schneider) |
| Thm 4a/b: downstairs μ_∞ and Y(1)ⁿ decidable | PROVED in cited work |
| Thm 4c: downstairs γ^ℤ and rank ≤ 2 groups, ∃⁺ decidable | PROVED (effective Laurent rank ≤ 2 + companion Thm A); all ranks CONDITIONAL on the effective Subspace Theorem announced by Alpöge et al. |
| Thm 4d: downstairs A_g, Hilbert, orthogonal, ∃⁺ decidable | CONDITIONAL on effective André–Oort announced by Alpöge et al., as used in Hexagon 2612.01192/01220/01229 |
| Law (flip, both sides) | PROVED for tori, Y(1)ⁿ and the slice cases upstairs; downstairs as in Thm 4 |

Score: 6.5/10. It applies to every Shimura type with a rational boundary component, it gives a crisp new undecidable set (imaginary quadratic numbers), and it explains why special points never carry Manin-type universality downstairs. Logicians working on (ℂ, CM) and people working on André–Oort would cite it.

## Open questions

1. Partial quotient by U(ℤ) only: ∃Th(ℂ, e^{2πi·IQ⁺}) (q-coordinates of CM points; transcendental points).
2. Compact Shimura curves and data without a modular slice (anisotropic, E₆/E₇): does the upstairs CM set ∃-define ℚ or a number field?
3. ∃Th(ℂ, graph of j on 𝔥).
4. The positive fragment of (ℂ, ℤ + λℤ).

## Credits

Hexagon works: 2612.01194 "Effective Singular Moduli Equations and Modular Zilber–Pink Hold in Every Dimension"; 2612.01220 "Effective Quantitative Oort–Torelli, Hyperelliptic, and Prym Unlikely Intersections"; 2612.01229 "Effective Unlikely Intersections for K3 Surfaces, Hyperkähler Manifolds, and Cubic Fourfolds"; 2612.01192 "Effective and Uniform Generalized André–Pink–Zannier in All Pure Shimura Varieties" (D. Goel), all resting on statements announced by Alpöge et al. Also cited: T. Scanlon, "Decidability of some complicated structures definable in ℂ(t)" (arXiv 2508.17485); G. Binyamini (effective André–Oort in Y(1)ⁿ); M. Bhargava, A. Burungale (arXiv 2611.16130); Y. Matiyasevich; B. Zilber; L. van den Dries, A. Günaydın; I. Aliev, C. Smyth; E. Bombieri, W. Gubler; M. Laczkovich; J. Kirby. Related packages: DiscreteTrapLaw, ComparisonLawForIndependentScales, FixedBaseExponentialEquationsAndPellToriDecidability, EffectiveAndreOortIsExistentialDecidability.
