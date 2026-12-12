# Unitriangular groups over every subring of a number field have Diophantine problem equivalent to the ring

**Status: written proof, not independently audited.**

## Summary

For n ≥ 3 the centraliser in U_n(R) of the elementary matrices u_kn(1) and u_1k(1), 3 ≤ k ≤ n − 1, is exactly the Heisenberg group on the indices (1, 2, n). The commutator interpretation of R in U_3(R) then works by equations alone. Conversely, unitriangular and triangular groups are matrix groups whose operations are integer polynomials, so their equations translate back to polynomial systems over R.

Over every subring of a number field, the Diophantine problem of U_n(R) (n ≥ 3), B_n(R) (n ≥ 3) and every Heisenberg group H_{2m+1}(R) is therefore many-one equivalent to the Diophantine problem of R itself. Combined with the subring-uniform definition of ℤ and with (★) (ℤ Diophantine in every number field: Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971), these are Σ⁰₁-hard over every subring, including O_{F,S} for infinite S, and Σ⁰₁-complete over F and over every computable subring. Over subrings of ℚ the many-one degree is exactly that of HTP(ℤ[S^{-1}]).

## Main theorems

1. **Lemma 1.2.** C_{U_n(R)}({u_kn(1), u_1k(1)}) ≅ U_3(R) for every commutative ring R and n ≥ 3.
2. **Theorem 3.2.** DP(U_n(R)) ≡_m DP(B_n(R)) ≡_m D(R) for n ≥ 3, and DP(H_{2m+1}(R)) ≡_m D(R) for m ≥ 1. This holds for every commutative ring R and is uniform in R.
3. **Corollary 4.1.** Over every subring R of every number field F these problems are Σ⁰₁-hard. They are Σ⁰₁-complete for computable R and for R = F.
4. **Corollary 4.2.** DP(U_n(ℤ[S^{-1}])) ≡_m HTP(ℤ[S^{-1}]), the e-jump of S. So the degrees realised by unitriangular groups over subrings of ℚ form exactly the cone above 0′.

## What changed versus earlier packages

- RotationGroupsOfEveryQuadraticFormOfDimensionThreeOrAtLeastFiveHaveUndecidableExistentialTheoryOverEveryNumberField, open item 4 ("U_n(R), n ≥ 4: the block trick fails in the unipotent group"): answered. A double-centraliser of elementary unipotents replaces the diagonal block trick.
- TriangularGroupsOverEverySubringOfANumberFieldHaveUndecidableEquationsAndCongruenceBianchiGroupsDoNot: the lower bounds for U_3 and B_3 become equivalences, and extend to all n ≥ 3 and to Heisenberg groups.
- GroupEquations (Manin threshold companions) and VirtuallyNilpotentExtension cover finitely generated virtually nilpotent groups. This package covers the non-finitely-generated groups U_n(F), U_n(O_{F,S}) with S infinite, and every intermediate ring, and it gives exact degrees.

## Open questions

1. Unipotent radicals of parabolics in other Chevalley types.
2. Coefficient-free equations in U_n(F).
3. D(O_{F,S}) with constants versus HTP(O_{F,S}) with integer coefficients for F ≠ ℚ.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano; A. Garreta, A. Miasnikov and D. Ovchinnikov; V. Diekert and M. Muscholl.
