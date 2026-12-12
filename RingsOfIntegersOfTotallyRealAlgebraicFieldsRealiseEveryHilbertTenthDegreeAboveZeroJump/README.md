# Rings of integers of totally real algebraic fields realise every Hilbert-tenth degree above 0′

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

The earlier package RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump built, for each D ≥_T ∅′, a totally real tower L_D with E(L_D) = E(ℚ) for the curve 37a1, and showed HTP(O_{L_D}) ≡_m D′. It needed ∅′ because it tested diophantine stability directly, a Π⁰₁ condition. So degrees of Root strictly between 𝟎 and 𝟎′, and degrees of HTP strictly between 𝟎′ and 𝟎″, were out of reach.

Here the stability test is replaced by a **decidable certificate**: the vanishing of the Mazur–Rubin relative Selmer group Sel(M/K, E[ℓ]). Mazur–Rubin's Proposition 8.8 shows that vanishing forces rank E(M) = rank E(K), and their Theorem 9.21 shows that vanishing happens for infinitely many cyclic M/K of degree ℓ. We check that their hypotheses hold for **every** large ℓ over every number field, for non-CM curves. So the tower is computable from D alone, uniformly, for **every** D ⊆ ℕ.

## Main results

| # | Statement |
|---|---|
| Thm 4.1 | For every D ⊆ ℕ, one Turing functional computes from D a totally real tower L_D with E(L_D)/E(ℚ) torsion. Root(L_D) ≡_T D and is total; ℤ is Diophantine over O_{L_D} by one system; the Diophantine subsets of ℕ over O_{L_D} are exactly the sets c.e. in D; HTP(O_{L_D}) ≡_m D′; the Σ_n fragments are Σ⁰_n(D)-complete; BLIN(O_{L_D}) ≡_m D′. |
| Cor 4.2 | **The spectrum is the cone.** {deg HTP(O_L) : L totally real algebraic, ℤ Diophantine over O_L} = {𝐚 : 𝐚 ≥ 𝟎′}. |
| Cor 4.3 | Root degrees strictly between 𝟎 and 𝟎′ are attained. For low non-computable D, HTP(O_{L_D}) ≡_T ∅′ while Root(L_D) is not computable. Every degree strictly between 𝟎′ and 𝟎″ is an HTP degree. |
| Lemma 1.1 | For non-CM E and every number field K, hypotheses (H.1)–(H.7) of Mazur–Rubin hold for all large ℓ (not only a positive-density set). |
| Lemma 2.1 | "Sel(M/K, E[ℓ]) = 0" is decidable and implies rank stability. |

## What changed versus earlier packages

- **RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump** (216b1eb): its open question 1 (degrees strictly between 𝟎 and 𝟎′) is answered, and its HTP spectrum {𝟎′} ∪ [𝟎″, ∞) is extended to the full cone [𝟎′, ∞). Its Lemma 1.1 quoted Mazur–Rubin Theorem 1.2 as "all but finitely many ℓ"; that theorem says "positive density", and Lemma 1.1 here supplies the stronger form for non-CM elliptic curves. This package does not overwrite it.
- **AlgebraicFieldsHilbertTenthSpectrum**: the ring-of-integers analogue of its question 2 (is the existential top attained in every degree?) now has a positive answer in every degree.
- **ManinConjectureHoldsOverEveryNumberField**: the Manin bilinear problem now realises every m-degree D′ over rings of integers of totally real fields.

## Open questions

1. Fields: is ℤ Diophantine in the field L_D? Is H10(L_D) ≡ D′?
2. The CM and quadratic case: for F a quadratic extension of L_D, ℤ is Diophantine over O_F, but whether HTP(O_F) ≡ D′ needs a Diophantine bounded-house predicate over O_F.
3. Galois (for example abelian) towers in prescribed degrees.

## Credits

B. Mazur and K. Rubin (diophantine stability, relative Selmer groups); B. Mazur, K. Rubin and A. Shlapentokh (arXiv 2208.09963); J.-P. Serre (open image); E. F. Schaefer, M. Stoll (descent); R. Friedberg (jump inversion); G. Sacks (density). For the number-field comparisons: Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971).
