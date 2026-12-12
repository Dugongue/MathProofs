# Group algebras, enveloping algebras and Weyl algebras over every number field have undecidable equations

**Status: written proof, not independently audited.**

## Summary

For a number field K, the Diophantine problem with constants is Σ⁰₁-hard for every infinite-dimensional K-algebra that has one of three features:
- an augmentation;
- a nonzero finite-dimensional representation;
- a finitely generated centre that maps to a number field.

The single lemma behind all three cases detects integers through central or commuting elements. It combines with the rational-witness definition of ℤ that (★) gives in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971).

Consequences:
- D(K[G]) is undecidable for every group G, torsion allowed. This is a number-field case of the Kharlampovich–Myasnikov conjecture, extended to all groups.
- Every enveloping algebra U(g) is undecidable, finite- or infinite-dimensional, Kac–Moody, Virasoro.
- Weyl algebras and quantum tori are undecidable. The first Weyl algebra is undecidable even with integer coefficients only, by Amitsur's centraliser theorem.
- Manin's bilinear problem for multiplication in K[G] and U(g) is Σ⁰₁-hard.

The package also records the Witt ring of a field with a real place (Σ⁰₁-complete, classical) and the Brauer group (existential theory decidable). It reduces the Witt ring of a totally imaginary field to Hilbert-symbol systems, where decidability is open.

## Main theorems

1. **Lemma 1.1 (central detection).** Suppose X ⊆ A is pe-definable, contains ℚ, and maps into a commutative ring with a homomorphism to a number field. Then H10(ℤ) ≤_m D(A).
2. **Theorem 2.1.** Every augmented K-algebra has D(K) ≤_m D(A) and Σ⁰₁-hard D_cf(A).
3. **Corollary 2.2.** This applies to K[G] (every G), U(g) (every g), free algebras, Hopf algebras, U_q(g) and path algebras. BL(K[G]) and BL(U(g)) are Σ⁰₁-hard.
4. **Theorem 3.1.** Every finitely generated K-algebra with a nonzero finite-dimensional representation has Σ⁰₁-hard D.
5. **Theorem 3.2 and Corollary 3.3.** The same holds for every finitely generated K-algebra whose centre maps to a number field, including Weyl algebras A_n(K), quantum tori, simple algebras with centre K, and PI algebras module-finite over the centre.
6. **Theorem 3.4.** D_cf(A_1(K)) is Σ⁰₁-complete.
7. **Proposition 5.1.** D(W(K)) is Σ⁰₁-complete when K has a real place.
8. **Proposition 5.2.** ∃Th(Br(K), +) with constants is decidable for every number field.
9. **Remark 5.3.** For totally imaginary K, D(W(K)) reduces to Hilbert-symbol systems. Its decidability is OPEN.

## What changed versus earlier packages

- **ManinThresholdCompanions/NoncommutativeRings.** Theorem 2.3(a) there gave D(k) ≤ D(k[G]). Over every number field this is now undecidability for all G. The §7 question (a finitely generated infinite ring with decidable bilinear problem) is narrowed in characteristic 0 over number fields: such a ring must have no finite-dimensional representations and a centre with no number-field point.
- **ManinThresholdCompanions/GroupEquations.** K[G] is undecidable even when DP(G) is decidable (for virtually abelian G).
- **FiniteDimensionalAlgebrasOverEveryNumberFieldHaveUndecidableEquationsExactlyWhenTheProductIsNonzero.** That package handles the finite-dimensional case. This one handles the infinite-dimensional algebras.

## Open questions

1. A finitely generated K-algebra with decidable D.
2. Constant-free D(A_n(K)) for n ≥ 2.
3. D(W(K)) for totally imaginary K.
4. The first-order theory of Br(K) with constants and restriction maps.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (2611.16130, 2612.08971); O. Kharlampovich and A. Myasnikov; S. A. Amitsur; J. L. Burchnall and T. W. Chaundy; I. Kaplansky; B. H. Neumann; A. A. Albert, R. Brauer, H. Hasse, E. Noether; Yu. Matiyasevich.
