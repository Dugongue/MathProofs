# Consistency audit of the number-field Hilbert-tenth packages, and the unconditional rational counts

**Status: written proof, not independently audited.** The corrections are to labels and citations. No theorem of an audited package is withdrawn.

## Summary

The fifty content packages that follow from (★) (ℤ is Diophantine in every number field: Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971) were read against each other and against the counting convention: over ℚ the unconditional count is 27, the count 22 holds only under the premises of the external 3k+8 selector, and the quadratic counts (54, 101, 114, 102, 115) rest on retained external inputs.

No problem is labelled both decidable and hard anywhere. Four packages state a count without its premise, and one overstates a computability result. One citation needed repair. Five apparent conflicts turn out to be differences of scope.

## Corrected statements

- **Proposition 1.1.** ν(ℚ) ≤ 27 unconditionally, where ν is the least number of unknowns of an equation whose unsolvability over ℚ the theory T cannot prove. The bound ν(ℚ) ≤ 22 holds under the selector premises. This corrects OneEquationIndependentOverEverySubringOfANumberField, Corollary 2.2.
- **Proposition 1.2.** BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 28 unconditionally, and for r ≥ 23 under the selector premises. This corrects the "what changed" table of FewLeftUnknownsOverEveryNumberField, which contradicts its own main theorem 4.
- **Proposition 1.3.** The least undecidable dimension satisfies d(ℚ) ≤ 26 unconditionally (21 under the selector premises). d(K) and d(O_{K,S}) are finite for every K and S, and the explicit quadratic bounds (53, 100/101, 113/114) carry the retained premises. This corrects TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField, Theorem 3.1(c).
- **Item 4.** HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField: its README states 102/115 as if they were unconditional. Its Proof keeps the retained inputs, and the README should be read that way.
- **Item 6.** TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField: K ↦ φ_K is computable only under computable Pheidas predicates. Unconditionally the choice is ≤ ∅″. This was already corrected by ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower.
- **Item 7.** RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, Lemma 1.1, should cite Mazur–Rubin Prop. 8.8 and Thm. 9.21 rather than Thm. 1.2. RingsOfIntegersOfTotallyRealAlgebraicFieldsRealiseEveryHilbertTenthDegreeAboveZeroJump already does this.

## Scope clarifications (Items 8–12)

These pairs look like conflicts but are not:

- smooth projective points, which may be disconnected and of unbounded dimension, against one smooth projective geometrically integral variety in bounded dimension;
- the O_K/K flip, stated within the known decidable classes, against Sol lattices being open;
- BLIN_2 over ℤ, over O_{K,S} and over K;
- H10(F(t)) undecidable, unconditionally, against ℤ being Diophantine in F(t), which is conditional;
- one defining system over O_L, against no uniform formula along a large field.

## What changed versus earlier packages

This package supersedes the count tables named above and does not overwrite them. The decidability atlas, H10EveryNumberFieldDecidabilityAtlas, uses the corrected values.

## Open questions

1. An unconditional explicit count for any K ≠ ℚ.
2. An unconditional count below 27 over ℚ.
3. An independent audit of the retained inputs behind the quadratic counts.

## Credits

Alpöge et al.; Bhargava–Burungale; Z.-W. Sun; Mazur–Rubin; Poonen; Brox and the ℤℚ Diophantine Project.
