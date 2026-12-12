# Computable definitions of the integers across number fields are equivalent to computable Pheidas predicates along one tower

**Status: written proof, not independently audited.** Equivalence and transfer theorems. Whether K ↦ (a Diophantine definition of ℤ in K) is computable **remains open**. This package gives the accurate statement behind TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField, whose title overstates its result: that package shows every step is computable *given* a Pheidas predicate.

## Summary

A Pheidas predicate over F is a Diophantine set containing ℤ with no negative odd valuations outside a finite set. Bhargava–Burungale (2612.08971) build a definition of ℤ in K from such a predicate over M_K = K(ζ₃, √ℓ). The construction is effective in K except for the predicate, which they cite from the unpublished [BB26-Th, Thm. A].

- **Theorem 1 (descent).** Pheidas predicates pass from any finite extension F′ down to F by Weil restriction. The exceptional set grows only by the places all of whose extensions have even ramification.
- **Theorem 2 (one tower).** K ↦ φ_K is computable iff Pheidas predicates are computable along one computable chain F₁ ⊆ F₂ ⊆ ⋯ in which every number field embeds, for example splitting fields of f₁⋯f_i. Galois fields containing ζ₃ suffice.
- **Theorem 3 (∅′ choice).** If Pheidas predicates with computable witness bounds exist, a definition of ℤ in K can be chosen computably in ∅′. Unconditionally the choice is ≤ ∅″. The gap is exactly witness growth for rational integers.
- **Propositions 4.1 and 4.2.** Every formula G(c)∏(x_i⁴ − λ_i h_i(c)²) = z², with G and h_i of odd degree, satisfies (Ph2) over every valued field. No formula satisfying (Ph2) has a rational section, so completeness over ℤ always needs arithmetic input.
- **Proposition 4.3.** The published equation contains 0, 1, ±m² and 2. Integer n lies in it if (n − 1)Y² = X⁴ − n² has a rational point. Full coverage of ℤ is a Π⁰₂ statement about a genus-one fibration, not settled here.

## What changed versus earlier packages

- **TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField (title overstated).** Its Theorem 2 needed Pheidas predicates over all fields M_K. Now one cofinal computable chain suffices (Theorem 2), with descent proved (Theorem 1). A ∅′ route via witness bounds is added. The reference statement is now: "computable from a Pheidas predicate; unconditional computability open".
- **UniformDiophantineIntegersAcrossNumberFields.** Its choice bound ∅″ is unchanged unconditionally. It improves to ∅′ under computable witness bounds.

## Open questions

1. Is ℤ ⊆ P(ℚ) for the published Pheidas equation, or for any formula in the parity class? That would make K ↦ φ_K computable outright.
2. Computable witness bounds for any Pheidas predicate, which would give a ∅′ choice.
3. Is the predicate of [BB26-Th, Thm. A] one integer formula?

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2611.16130, 2612.08971, and [BB26-Th] as cited there). T. Pheidas (the equation); Tian–Yuan–Zhang (genus points). Koymans–Pagano (rings of integers).
