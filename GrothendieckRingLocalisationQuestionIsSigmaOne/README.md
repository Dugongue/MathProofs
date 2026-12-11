# GrothendieckRingLocalisationQuestionIsSigmaOne

**Summary.** Consider a pair of abelian varieties (A_I, A) defined over ℚ̄ whose difference x = [A_I] − [A] is a nonzero square-zero element of K₀(Var), as in D. Ganz, Hexagon 2612.01162. The question "is x·𝕃ⁿ = 0 for some n?" is one Σ⁰₁ sentence, and it has the same answer over ℚ̄ and over ℂ. Hence:

- If the localisation question for such a pair is independent of ZFC, then x𝕃ⁿ ≠ 0 for all n. In that case K₀(Var_ℂ)[𝕃⁻¹] and K₀(Var_ℚ̄)[𝕃⁻¹] are both non-reduced.
- If the answer is "x𝕃ⁿ = 0 for some n", then that equation has a proof in PA.

Along the way:
- K₀(Var_Ω) → K₀(Var_Ω′) is injective for algebraically closed fields Ω ⊂ Ω′ of characteristic 0.
- Equality in K₀(Var_ℚ̄) is c.e.
- Decidability of equality in K₀(Var_ℚ̄)/(𝕃) is equivalent to decidability of stable birationality for smooth projective varieties over ℚ̄.

A *hypoworld* (hypothesis world) is an open hypothesis H together with everything already proved. We ran the H- and ¬H-worlds of the open questions about K₀(Var) listed below. Most of their pair-world fallout is already in 2612.01162; we list those items as killed.

## Worlds used
- **LOC**: K₀(Var_k)[𝕃⁻¹] is reduced. **¬LOC** is the alternative.
- **LE**: x𝕃ⁿ = 0 for some n, for a fixed persistent witness pair. **¬LE** is the alternative.
- **LD_ab**: 𝕃-equivalent abelian varieties are derived equivalent. This is an expectation modelled on Kuznetsov–Shinder for K-trivial varieties.
- **KF**: Kimura finite-dimensionality.
- **DEC_SB**: stable birationality of smooth projective ℚ̄-varieties is decidable.
- **LLC**: the Larsen–Lunts cut-and-paste question.
- Pairs: LOC ∧ LD_ab, KF ∧ (Nil ↦ nonzero in K₀(CHM)), DEC_SB × word problem.

## Results

| # | Statement | Type | Status | Score |
|---|---|---|---|---|
| 1 | K₀(Var_Ω) → K₀(Var_Ω′) is injective for algebraically closed Ω ⊂ Ω′ of characteristic 0 | A | PROVED (spreading out, written in full; likely folklore) | 3 |
| 2 | For explicit X, Y over ℚ̄ (or over any explicit algebraically closed field), "[X] = [Y] in K₀(Var)" is Σ⁰₁. For a fixed pair, "∃n x𝕃ⁿ = 0" is Σ⁰₁, with the same truth value over ℚ̄ and over ℂ | A | PROVED | 4 |
| 3 | Case-split harvest. For a persistent witness pair defined over ℚ̄: LE ∨ ¬LE, where LE is PA-provable if true, and independence of LE from ZFC implies ¬LOC over both ℚ̄ and ℂ | A | PROVED | 4.5 |
| 4 | Decidability of the word problem of K₀(Var_ℚ̄)/(𝕃) ⇔ DEC_SB. Both problems are c.e. | C | PROVED (Larsen–Lunts plus constructive resolution) | 3.5 |
| 5 | LOC ∧ LD_ab is inconsistent | B | KILLED (2612.01162, open-problems section: A_I and A are not derived equivalent) | — |
| 6 | KF ⇒ every nilpotent of K₀(Var_k) dies in K₀(CHM_ℚ) | D | KILLED (2612.01162: K₀(CHM_ℚ) is reduced under KF) | — |
| 7 | The Bondal–Larsen–Lunts measure detecting x ⇒ x ∉ (𝕃 − 1) | D | KILLED (2612.01162, remark on (𝕃−1)) | — |
| 8 | LLC: [X] = [Y] ⇒ X and Y are piecewise isomorphic | — | KILLED (false: Borisov 2018, via 𝕃 a zero divisor) | — |
| 9 | ¬LE ⇒ 𝕃^{nm}σ^m(x) = 0 for all m (Kapranov zeta) | D | KILLED (2612.01162, remark on σ and 𝕃) | — |

Status: written proof, not independently audited.

## Open questions
- Is equality in K₀(Var_ℚ̄) Σ⁰₁-complete? Equivalently, can the programme's fixed-object universality be realised inside K₀(Var)?
- Is DEC_SB true for threefolds? Rationality of explicit threefolds is Σ⁰₁, as shown in the companion package VeryGeneralStableRationalityAndKimuraAreSigmaOne.
- The main question of 2612.01162 remains open: is x𝕃ⁿ ≠ 0 for all n?

## Credits
- Larsen–Lunts, Moscow Math. J. 3 (2003).
- Bittner, Compos. Math. 140 (2004).
- Nicaise–Shinder, Invent. Math. 217 (2019), for the group-homomorphism form of the stable-birational map.
- Borisov, J. Algebraic Geom. 27 (2018).
- Kuznetsov–Shinder, Selecta Math. 24 (2018).
- Bondal–Larsen–Lunts, IMRN 2004.
- Constructive resolution of singularities: Villamayor; Bierstone–Milman; Encinas–Villamayor.
- Non-reducedness and the witness pairs: D. Ganz, Hexagon 2612.01162.
