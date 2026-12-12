# Every affine scheme is the scheme of affine lines on a smooth affine hypersurface

**Status: written proof, not independently audited.** Theorem A is PROVED (unaudited). The corollaries transfer earlier results through Theorem A and inherit their status.

## Summary

For a closed subscheme X ⊂ 𝔸^N_K, let F°(X) be its scheme of affine lines: the lines {a + τb} of 𝔸^N that lie in X, as a functor on K-algebras. It is the open part of the Fano scheme of the projective closure consisting of lines not contained in the hyperplane at infinity.

Hexagon 2612.00619 (D. Ganz), Theorem 2.1, shows that every projective scheme is the Fano scheme F(H) of a smooth projective hypersurface. We add one observation. In Ganz's model the hyperplanes of the ambient space cut out on F(H) exactly the common zero loci of two arbitrary forms of degree a. Removing a hyperplane therefore removes any such locus from the line scheme. This gives the affine version, and with it the affine results of the Top-20 transfer to lines.

**Theorem A.** Let K be an infinite field, W ⊂ ℙ^m_K a closed subscheme, a ≥ 2, and g₁, g₂ forms of degree a. Then there is a smooth affine hypersurface X ⊂ 𝔸^N_K with

  F°(X) ≅ W ∖ V(g₁, g₂)

scheme-theoretically. In particular:
- every affine K-scheme of finite type is F°(X) for a smooth affine hypersurface X, including empty, non-reduced and reducible ones;
- some quasi-affine schemes that are not affine also occur, for example 𝔸² ∖ {0}.

The construction is effective over ℚ, ℚ̄, number fields and ℚ(t).

**Theorem B (shape).** For every closed X ⊂ 𝔸^N, F°(X) is the complement in the projective scheme F(X̄) of the zero scheme of one section of the rank-two bundle U^∨. Sending a line to its point at infinity gives an affine morphism F°(X) → ℙ^{N−1}.

## Corollaries (transfers)

| # | Statement | Source item | Status |
|---|---|---|---|
| C1 | Over ℚ, ℚ̄ and ℂ (inputs over ℚ̄): deciding F°(X₁) ≅ F°(X₂) for smooth affine hypersurfaces is undecidable. For one fixed smooth affine hypersurface X₀, "F°(X) ≅ F°(X₀)" is c.e.-complete | Top-20 #14 (Hexagon 2612.00860, isomorphism to a fixed affine variety c.e.-complete over ℚ, ℚ̄, ℂ) | PROVED given the cited theorem |
| C2 | "Does a smooth affine hypersurface over ℚ contain a line {a + τb} with a, b ∈ ℚ^N?" is Σ⁰₁-complete. No compactification step is needed. Over every number field K, the same holds using (★) | (★) Bhargava–Burungale 2611.16130; 2612.08971 for K | PROVED given (★) |
| C3 | One fixed smooth affine hypersurface X/ℚ and one fixed linear subspace Λ, such that for every c.e. set W_e, W_e = {n : X contains a ℚ-line meeting Λ at a point whose first two Λ-coordinates are (e, n)}. Fixed-object universality, with no compactification | Top-20 #10 with (★) | PROVED given (★) |
| C4 | Sandwich: for every ring R with ℚ[z₁,z₂] ⊆ R ⊆ C(ℂ², ℂ), existence of an R-family of affine lines in a fixed computable family of smooth affine hypersurfaces X_G/ℚ, meeting Λ at points with two prescribed coordinates z₁, z₂, is equivalent to solvability of the integer system G. Uniform in R, so undecidable for every such R | Top-20 #5 (Hexagon 2612.00860 sandwich theorem) | PROVED given the cited theorem |
| C5 | Motivic: every class in K₀(Var_K) is [F°(X₁)] − [F°(X₂)] for smooth affine hypersurfaces X_i | Top-20 #2 (context only) | PROVED, immediate |

## Which Top-20 items it combines
- #6, the lines universality (Ganz 2612.00619 Thm 2.1, the model W × ℙ¹).
- #14, isomorphism of affine schemes.
- #5, the sandwich theorem.
- #10, fixed-object universality.
- (★) for the arithmetic rows.

The point of the affine form is that the affine results (#5, #14), which concern affine schemes, can now be read as statements about lines. The projective form of #6 cannot see them.

## Honest assessment and score

Theorem A is a short observation on top of Ganz's construction: the hyperplane at infinity cuts the model in V(g₁, g₂). The corollaries are transfers. Prior-art search found no affine-line universality statement, with these queries:
- arXiv and web: "scheme of lines affine hypersurface every affine scheme";
- "affine lines contained in affine hypersurface universality";
- the full text of 2612.00619, which treats only projective F₁ and conics.

**Self-score: 6.** The isomorphism row C1 is the most citable. The new content of the theorem itself is small.

## Open questions
1. Which quasi-projective schemes are F°(X)? Theorem B gives a necessary shape. Is 𝔸³ ∖ {0} one of them?
2. An integral version: lines {a + τb} with a, b ∈ ℤ^N on a hypersurface over ℤ. Ganz's construction needs a field.
3. Affine lines through a moving affine point, the affine analogue of the moving-point theorem, which would give a relative sandwich theorem: continuous or holomorphic line fields on families of hypersurfaces over ℂ².

## Credits
- D. Ganz, Hexagon 2612.00619 (lines universality) and 2612.00860 (sandwich theorem, affine isomorphism).
- M. Bhargava and A. Burungale, arXiv 2611.16130 and 2612.08971.
- Davis–Putnam–Robinson–Matiyasevich.
