# Perfect generation on Kronecker algebras: finite witnesses up to two arrows, Leavitt witnesses from three

**Summary.** The repository package PerfectGenerationUndecidableOnAFixedGlobalDimensionTwoAlgebra proves that classical generation of per Γ by a perfect complex is undecidable on one fixed algebra with three simple modules and global dimension 2. It builds on the telescope counterexample of Enomoto (Hexagon 2612.00431). That package leaves open the hereditary case and the two-simple case. We treat their intersection: the n-Kronecker algebras K_n, which are hereditary with two simple modules.

Results:
- **Decidable for n ≤ 2.** Over every computable field, when generation fails there is always a finite-dimensional perpendicular module. It is either the exceptional complement of an exceptional summand, or a regular simple module from an unused tube.
- **Decidable for n ≥ 3 when a summand is preprojective or preinjective.** This holds for every n.
- **No finitary witness for n ≥ 3.** There are two explicit regular modules over K₃ whose sum does not generate, yet no finite-dimensional module, rank function, map to a field, or K₀ computation detects this. The universal localization is M₂ of the Leavitt algebra L(1, 2).
- **An exact reformulation.** On K_n the problem is equivalent to deciding whether a finite set of affine matrices, possibly rectangular, over a free algebra can be inverted in a nonzero ring.

## Main theorems

- **Theorem 1.1 (all n).** If M has a preprojective or preinjective summand E, then thick(M) = per K_n, unless M ∈ add E. In that case the exceptional complement F of E satisfies F ⊥ M.
- **Theorem 2.1 / Cor 2.2 (n ≤ 2).** Non-generation always has a finite-dimensional witness over k. Hence perfect generation on K₁ and K₂ is decidable over every computable field.
- **Theorem 3.1 (n ≥ 3).** For M = coker(x₁) ⊕ coker(x₂, x₃) we have (K_n)_Σ ≅ M₂(F_{(y₂ y₃)}). For n = 3 this is M₂(L_k(1, 2)), with L_k(1, 2) the Leavitt algebra, which is nonzero. So thick(M) ≠ per K_n. However:
  - no nonzero finite-dimensional module is perpendicular to M;
  - every ring receiving a Σ-inverting map satisfies S ≅ S², so there is no map to any IBN ring and no rank function;
  - the K₀ test passes.
- **Prop 4.1.** Once one arrow is inverted, perfect generation on K_n is equivalent to universal-localization vanishing for affine matrices over the free algebra k⟨y₂, …, y_n⟩.

## Relation to the literature

- Hexagon 2612.00431 (H. Enomoto) and the package PerfectGenerationUndecidableOnAFixedGlobalDimensionTwoAlgebra, whose Prop. 2.1 (Γ_Σ = 0 ⇔ generation) and Thm 1.3 (localization at an arrow) are reused.
- A. Neeman, A. Ranicki, A. Schofield (2004): matrix rings over free algebras as universal localizations of finite-dimensional algebras.
- W. Geigle, H. Lenzing (1991) and A. Schofield (1991): perpendicular categories. A. Bondal (1989): admissible subcategories.
- Kronecker–Weierstrass, and V. Dlab and C. M. Ringel (1976): tubes for tame hereditary algebras.
- W. G. Leavitt (1962): the algebras L(1, n).
- P. Ara, M. Brustenga (2007): Leavitt path algebras as universal localizations of path algebras. That result concerns the infinite-dimensional path algebra of a quiver with cycles; here the source is the finite-dimensional K₃.
- P. M. Cohn: the free field and fullness. G. Ivanyos, Y. Qiao, K. V. Subrahmanyam: non-commutative rank in deterministic polynomial time.
- H. Krause, J. Šťovíček (2010): telescope conjecture for hereditary rings, which is the hereditary contrast to Enomoto.

The decidability for n ≤ 2 is close to folklore (thick subcategories of D^b(P¹) and of A₂). We state it to fix the threshold. As far as we found, the Leavitt obstruction on a finite-dimensional hereditary algebra is not recorded.

## Results

| Statement | Status |
|---|---|
| Thm 1.1: non-regular summand ⇒ generation or a finite witness (all n) | PROVED |
| Thm 2.1, Cor 2.2: perfect generation decidable on K₁, K₂ over computable fields | PROVED |
| Thm 3.1: (K₃)_Σ ≅ M₂(L(1, 2)) ≠ 0; no finite-dimensional, IBN, rank-function or K₀ witness | PROVED |
| Prop 4.1: K_n generation ⇔ affine-matrix localization vanishing over a free algebra | PROVED |
| Decidability of perfect generation on K_n, n ≥ 3, regular M | OPEN (equivalent to Leavitt-type localization vanishing) |
| Hereditary algebras with ≥ 3 simples; two simples with gl.dim 2 | OPEN |

Status: written proof, not independently audited.

**Score: 4/10.** This is a clean threshold statement and a no-go for every finitary decision strategy at three arrows. It does not decide the wild case. Not Top-40.

## Open questions

1. Is it decidable whether a finite set of affine, possibly rectangular, matrices over a free algebra is invertible in some nonzero ring? This is equivalent to perfect generation on wild Kronecker algebras.
2. Does undecidability already appear for two simple modules with global dimension 2? The obstruction found here suggests encoding through Leavitt-type relations rather than through group presentations.
3. For hereditary algebras with three or more simples, do Leavitt witnesses already occur with only one non-exceptional summand?

## Credits

H. Enomoto (Hexagon 2612.00431); A. Neeman, A. Ranicki, A. Schofield; W. Geigle, H. Lenzing; A. Bondal; V. Dlab, C. M. Ringel; W. G. Leavitt; P. Ara, M. Brustenga; P. M. Cohn; G. Ivanyos, Y. Qiao, K. V. Subrahmanyam; H. Krause, J. Šťovíček.
