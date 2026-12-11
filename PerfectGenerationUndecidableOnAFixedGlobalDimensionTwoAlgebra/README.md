# Perfect generation is undecidable on a fixed algebra of global dimension two

**Summary.** Enomoto (Hexagon 2612.00431) disproved the telescope conjecture for a split basic 18-dimensional algebra with three simple modules and global dimension two, by realizing a matrix ring over a finitely presented algebra as a universal localization of a three-vertex quiver algebra (the Neeman–Ranicki–Schofield mechanism). We show that this same mechanism makes the localization theory of such algebras algorithmically wild. There is one fixed connected split basic finite-dimensional algebra Γ_0, with three simple modules and global dimension two, over any field, such that it is undecidable whether a given two-term complex of projectives classically generates per Γ_0, or equivalently whether the compactly generated (smashing) subcategory it generates is all of D(Γ_0). With a suitable group the problem is Σ⁰₁-complete. The proof translates the triviality of the universal localization into derived generation (Proposition 2.1), and turns the word problem of a group into the triviality of a one-element localization of kG ∗ k⟨y, z⟩ through an operator construction (Lemma 3.1).

## Main theorem

**Theorem.** Fix a field k and a finitely presented group G with unsolvable word problem. There is an explicit finite-dimensional k-algebra Γ_0 = kQ/I, where Q has vertices 0, 1, 2 and only arrows 0 → 1 and 1 → 2, all relations are quadratic, and gl.dim Γ_0 = 2, with the following property. For maps σ : P_1^m → P_0^m given by matrices of arrows 0 → 1, it is undecidable whether

E_σ = cone(ĥ_0 ⊕ ĥ_1 ⊕ σ)   (a two-term perfect complex)

satisfies thick(E_σ) = per Γ_0. Equivalent conditions are Loc(E_σ) = D(Γ_0), or that the universal localization of Γ_0 at {ĥ_0, ĥ_1, σ} is the zero ring. If G has Σ⁰₁-complete word problem, the problem is Σ⁰₁-complete.

Ingredients, all proved in Proof.md:
- (Thm 1.3) The universal localization of the three-vertex algebra Γ(Λ) at its two "identity" arrows is M_3(Λ), for any quadratic presentation Λ. This is Enomoto's Prop. 2.3 and Neeman–Ranicki–Schofield's Thm 1.1, written for a general quadratic presentation.
- (Lemma 1.4 + Higman linearization) Inverting a further map P_1^m → P_0^m is the same as inverting a linear matrix over Λ, and inverting any single element is equivalent to inverting a computable linear matrix.
- (Prop 2.1) For any ring Γ and any set Σ of maps of f.g. projectives, Γ_Σ = 0 ⇔ Γ ∈ Loc(cones Σ) ⇔ Γ ∈ thick(cones Σ).
- (Lemma 3.1) In Λ_0 = kG ∗ k⟨y, z⟩, the element y(w − 1)z can be inverted in a nonzero ring iff w ≠ 1 in G.

## Relation to the literature

- Hexagon 2612.00431 (H. Enomoto): telescope counterexample. Its realization of M_3(Λ) as a universal localization is the input to Theorem 1.3. The present result does not bear on the telescope conjecture itself. It shows that the compactly generated part of the smashing lattice of a three-simple gl.dim-2 algebra already has an undecidable membership problem.
- A. Neeman, A. Ranicki, A. Schofield, Math. Proc. Camb. Phil. Soc. 136 (2004), Thm 1.5, prove that the *equality problem* for elements of a universal localization of a fixed finite-dimensional algebra can be unsolvable. Our statement is about *triviality* of the localization, which is a different problem, and about its derived reformulation as classical generation. We also fix the number of vertices at three, whereas their quiver has as many vertices as the maximal relation length plus one.
- A. Neeman, Ann. Sci. ENS 25 (1992), Lemma 2.2 (compact objects of Loc(C) lie in thick(C)). P. M. Cohn, *Free Ideal Rings and Localization* (Higman's trick, universal localization).
- We found no prior statement that classical generation of per of a fixed finite-dimensional algebra is undecidable.

## Results

| Statement | Status |
|---|---|
| Thm 1.3: Γ(Λ)_{h_0,h_1} ≅ M_3(Λ) for any quadratic presentation | PROVED |
| Prop 1.2: Γ(Λ) split basic, 3 simples, gl.dim ≤ 2 | PROVED |
| Prop 2.1: Γ_Σ = 0 ⇔ Loc(cones) = D(Γ) ⇔ thick(cones) = per Γ (any ring) | PROVED |
| Lemma 3.1: (kG ∗ k⟨y,z⟩)_{y(w−1)z} = 0 ⇔ w = 1 in G | PROVED |
| Thm 3.2: generation/triviality undecidable on one fixed Γ_0; Σ⁰₁-complete for suitable G | PROVED |
| Cor 3.3: family version with only the two fixed arrows inverted | PROVED |
| Same for hereditary algebras (gl.dim 1) | OPEN |
| Same with two simple modules | OPEN |

Status: written proof, not independently audited.

**Score: 5.5/10.** The statement is a clean fixed-object undecidability result in the derived category of a single explicit small algebra, the setting of the new telescope counterexample. Its weight is limited because the engine is the known NRS realization together with the word problem. Proposed Top-40 rank ≈ 36.

## Open questions

1. Is classical generation of per A decidable for hereditary finite-dimensional algebras, for instance via rank functions on the universal localization?
2. Is it undecidable with two simple modules? Inverting one arrow of a two-vertex quiver gives M_2 of a free algebra, so the question becomes whether a linear matrix over a free algebra can be inverted in some nonzero ring.
3. For the fixed Γ_0, is it decidable whether a given homological epimorphism Γ_0 → B produces a smashing subcategory generated by perfect complexes, that is, can the telescope property be tested?

## Credits

H. Enomoto (Hexagon 2612.00431); A. Neeman, A. Ranicki, A. Schofield; P. M. Cohn; G. Higman; P. S. Novikov and W. W. Boone (word problem).
