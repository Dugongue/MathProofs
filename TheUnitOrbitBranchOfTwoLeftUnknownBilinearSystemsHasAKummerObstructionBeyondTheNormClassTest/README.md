# The unit-orbit branch of two-left-unknown bilinear systems has a Kummer obstruction beyond the norm-class test

**Status: PARTIAL. Written proof, not independently audited.** The unit-orbit branch of BLIN_2(O_{K,S}) is still not decided.

## Summary

BLIN_2(O_{K,S}) is decidable on every branch except the unit-orbit branch (UO) (TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch). This package sharpens what is known about (UO).

- **Lemma 1.1 / Theorem 1.2 (full-part test).** The class of the whole prime-to-Σ₁′ part 𝔅′(P) equals −m·c(P) − Σ β_p(P)[p], computed from local data alone. The classes of divisors of 𝔅′(P) are symmetric under t ↦ τ − t. This gives a new decidable sufficient condition: target class = full-part class.
- **Proposition 2.1.** When Cl(R) has order 2, (UO) is exactly a Frobenius-conditioned two-variable Artin question (FTA): is there a prime q of the nontrivial class with z_j⁻¹θ_i ∈ ⟨Γ₀ mod q⟩?
- **Example 3.1 / Theorem 3.2.** Over ℚ(√−5) with Γ₀ = ⟨(3+2√−5)²⟩ and a = −1, the norm-class test passes (Λ = Cl), yet no nonprincipal prime ever divides γᵏ + 1: such a prime would make −1 a square, so it would split in the Hilbert class field ℚ(√−5, i). So the existing necessary test is incomplete, and Kummer information is needed.
- **Proposition 4.1 / Theorem 4.2.** For each n there is a decidable necessary condition N_n in Gal(H_R(ζ_n, Γ₀^{1/n}, a^{1/n})/K). If the Frobenius two-variable Artin principle (FTAP: all N_n ⇒ a witness) holds, (UO) is decidable for class number two. GRH is available (Alpöge statement 1, confirmed). FTAP with class conditions over number fields is not known.

## What changed versus earlier packages

- **TwoLeftUnknownBilinearSystemsOverEveryRingOfSIntegersAreDecidableOffTheUnitOrbitBranch**, §4 and open question 1. A new sufficient test (full part), the exact equivalence with FTA for class number two, a proof that its norm-class test B(3) is incomplete, and a conditional decision procedure.
- **TwoLeftUnknownBilinearSystemsOverAFixedRingOfSIntegersHavePolynomialWitnessesOffTheUnitOrbitBranch.** No change to NP membership on 𝓤.

## Open questions

1. FTAP: under GRH, do the level conditions N_n imply a prime witness, with class conditions in H_R and finitely generated Γ₀? This would decide (UO) for class number two.
2. Products of several classes when |Cl(R)| > 2.
3. Does Example 3.1 arise from an actual BLIN_2 input? Not checked.

## Credits

Alpöge et al. (Dec 2026, confirmed), statement 1; Bhargava–Burungale (2612.08971) for the surrounding programme. P. Moree, P. Stevenhagen (two-variable Artin conjecture); H. W. Lenstra Jr. (Artin's conjecture in number fields); class field theory; Hensel; Chebotarev.
