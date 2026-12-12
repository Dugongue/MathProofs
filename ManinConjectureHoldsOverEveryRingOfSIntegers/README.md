# Manin's bilinear conjecture holds over every ring of S-integers, by one reduction

Status: written proof, not independently audited.

## Summary

Manin's Conjecture 7.2 (arXiv:2007.10632): for a fixed nonzero integral bilinear map B, systems Σ a_{ij} B(u_i, v_j) = c with integer coefficients and integer right sides have undecidable solvability. It was known over ℤ, over ℤ[1/N] and O_{K,S} with S finite (finitely generated rings), and over ℚ and number fields in special cases. Rings with infinitely many inverted primes, such as ℤ[1/p : p ≡ 1 mod 4] or a density-one localisation of ℤ[i], were not covered: they are not finitely generated, and their H10 was not known to be undecidable.

Using that ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971) and the subring-uniform definition of ℤ in the companion package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, we prove the conjecture over every O_{K,S}, for arbitrary S, in the literal reading, with **one reduction for all S**. Over the subrings of ℚ we also determine the exact degree: it equals that of H10.

## Main theorems

1. **(Theorem 1.1)** For every number field K and nonzero integral B there is a computable map P ↦ Σ(P), independent of S, with: P has an integer zero ⟺ Σ(P) is solvable over O_{K,S}, for every set S of finite places of K. So the literal problem is Σ⁰₁-hard over every O_{K,S}, and Σ⁰₁-complete for c.e. S.
2. **(Corollary 1.2)** Manin's conjecture holds over every subring of ℚ, all 2^{ℵ₀} of them, by one reduction.
3. **(Corollary 1.3)** It holds over every integrally closed subring of every number field.
4. **(Theorem 3.1)** Over ℤ[S⁻¹], for every nonzero B, Manin's problem is many-one equivalent to H10 over ℤ[S⁻¹], hence to the enumeration jump of S. The choice of B never changes the degree.
5. **(Lemma 2.1)** Frame normalization works over every Dedekind ring in a number field: a frame preserving the pairing has unit determinant, by a valuation argument that needs no finite generation.

## What changed versus earlier packages

| Earlier package | Before | Now |
|---|---|---|
| ManinBilinearBaseRingTable, row ℤ[1/N] | finite S | every set S of primes (Corollary 1.2), exact degree (Theorem 3.1) |
| ManinBilinearBaseRingTable, row O_K, O_{K,S} | finite S; literal reading open for general B | every S, literal reading, every B ≠ 0 (Theorem 1.1) |
| BilinearDiophantineUndecidability (Conjecture 7.2 over ℤ) | unimodularity by determinant growth over ℤ | same argument over every O_{K,S} (Lemma 2.1) |
| DiophantineSetsOverSubringsOfQ | degree of H10 over ℤ[S⁻¹] | the same degree for Manin's problem, every B ≠ 0 |

Before today the same method gave the theorem only when some residue field of the centre of B ⊗ K has a real place in which ℤ was known Diophantine (Bhargava–Burungale, Proposition 4.3).

## Open questions

1. The number-field analogue of Theorem 3.1 (Manin's problem ≡ H10 over O_{K,S}); the proof is sketched in Remark 3.2.
2. Non-integrally-closed subrings with infinitely many inverted primes, where frame normalization may fail.
3. A topological counterpart: extension problems into Y localised away from S.

## Credits

F. Manin (Conjecture 7.2, frame normalization). L. Alpöge et al. (the 41 statements, Dec 2026, confirmed). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (rings of integers). R. Miller; K. Kramer and R. Miller (subrings of ℚ). M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich (DPRM).
