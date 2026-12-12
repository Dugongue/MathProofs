# Finite-dimensional algebras over every number field have undecidable equations exactly when the product is nonzero

**Status: written proof, not independently audited.**

## Summary

Let K be a number field and A any finite-dimensional K-algebra: associative or not, Lie, Jordan, with or without unit. The Diophantine problem D(A), with constants, is decidable if the product of A is identically zero, and Σ⁰₁-complete otherwise.

The interpretation step is due to Garreta, Miasnikov and Ovchinnikov (arXiv 1805.02573, Theorem 3.10). Every nonzero bilinear map of finite-dimensional K-spaces e-interprets a nonzero finite-dimensional commutative K-algebra Ω. Those authors left the base fields ℚ and number fields open, because Ω has number-field residue fields of uncontrolled shape. The new input is (★): ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971). With the rational-witness lemma of ManinConjectureHoldsOverEveryNumberField, H10(ℤ) reduces to D(Ω), hence to D(A).

Even over K = ℚ the conclusion needs (★) and not only Bhargava–Burungale over ℚ or totally real fields. For example, the residue field for A = ℚ(i) is ℚ(i).

## Main theorems

1. **Theorem 1.1 (dichotomy).** D(A) is decidable if A·A = 0 and Σ⁰₁-complete if A·A ≠ 0.
2. **Corollary 1.2 (Lie algebras).** Every finite-dimensional non-abelian Lie algebra over every number field has Σ⁰₁-complete equations with constants. This includes anisotropic forms such as the rational cross-product algebra, sl_n(K) and the nilpotent and solvable algebras. Abelian ones are decidable.
3. **Corollary 1.3.** D(A) is Σ⁰₁-complete for M_n(K), every central simple algebra and every quaternion algebra over K, the octonions, Jordan algebras, and every nonzero unital finite-dimensional K-algebra.
4. **Propositions 2.1–2.3.** Explicit one- and two-constant interpretations of K in aff(K), sl_2(K) and the Heisenberg Lie algebra.
5. **Theorem 3.1.** Constant-free equations with integer coefficients in every central simple algebra over a number field are Σ⁰₁-complete. Formanek–Razmyslov central polynomials define the centre positively and without constants.
6. **Corollary 4.1.** D(M_n(R)) is Σ⁰₁-hard for every subring R of every number field, and D(O) is Σ⁰₁-complete for orders over every O_{K,S}.
7. **Corollary 4.2.** Manin's bilinear problem for multiplication, BL(A), is Σ⁰₁-complete for every nonzero unital associative finite-dimensional algebra over every number field.

| algebra over a number field K | D with constants |
|---|---|
| zero product | decidable |
| any nonzero product (associative, Lie, Jordan, octonion, nilpotent, …) | Σ⁰₁-complete |
| central simple, constant-free | Σ⁰₁-complete |
| M_n(R), R any subring of K | Σ⁰₁-hard |

## What changed versus earlier packages

- **ManinThresholdCompanions/NoncommutativeRings.** Its undecidability results needed a commutative ring of finite type over ℤ. Over fields, its frame criterion BL = D now meets an undecidable D for every finite-dimensional unital associative algebra over every number field (Corollary 4.2).
- **ManinConjectureHoldsOverEveryNumberField.** That package proved the commutative case (finite-dimensional commutative algebras, Corollary 1.3 there). Theorem 1.1 extends it to all non-commutative and non-associative finite-dimensional algebras.
- **UnitDilationLawOverEveryNumberField and AnisotropicRotationGroupsHaveUndecidableExistentialTheoryOverEveryNumberField.** These treated the groups. Here the corresponding Lie algebras, including anisotropic ones, are settled with no inequations needed.

## Open questions

1. Constant-free equations in unital non-associative algebras (octonions, Jordan algebras).
2. One reduction uniform in K of bounded degree.
3. Infinite-dimensional algebras that have no augmentation, no finite-dimensional representation, and no finitely generated centre.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (2611.16130, 2612.08971); A. Garreta, A. Miasnikov, D. Ovchinnikov (bilinear maps and rings of scalars); O. Kharlampovich and A. Myasnikov; E. Formanek and Yu. Razmyslov (central polynomials); P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; Yu. Matiyasevich.
