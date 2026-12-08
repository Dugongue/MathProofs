# PowerfulPolynomialValuesDecidabilityBoundary

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

When is F(t) m-full (every prime exponent 0 or ≥ m) for some t in O_{K,S}? Over Z this is Hilbert's tenth problem for the family of equations

  F(t) = x_m^m · x_{m+1}^{m+1} ⋯ x_{2m−1}^{2m−1}  (for m = 2: F(t) = x² y³).

This package gives a complete decidability map for this family. The only input beyond classical tools is the abc inequality over number fields with explicit constants, announced in December 2026 by L. Alpöge and a coauthor (AbcInequalityFields.lean, released without proof).

## Results

Write F = c ∏ (t − θ_i)^{e_i} with distinct roots, μ_i = ⌈m/e_i⌉. The **type** is the multiset of μ_i ≥ 2. The orbifold (P¹, [∞] + Σ(1 − 1/μ_i)[θ_i]) is of general type iff Σ(1 − 1/μ_i) > 1. The only other types are ∅, (μ), and (2, 2).

| # | Statement | Status |
|---|---|---|
| Thm 1 | General-type types: the set of t with F(t) m-full is finite, with an explicit height bound; decidable | CONDITIONAL on AbcInequalityFields.lean; for m = 2, F squarefree of degree ≥ 3 over Z, finiteness under abc is KNOWN (Granville 1998) |
| Ex 1.1 | m = 3, F separable quadratic ("F(t) = x³y⁴z⁵"): fully explicit bound from abc at ε = 1/3, no Belyi map needed | CONDITIONAL on AbcInequalityFields.lean |
| Thm 2 | Types ∅ and (μ): decidable by finitely many local conditions; infinitely many solutions when non-empty | PROVED, unconditional |
| Prop 3 | Type (2, 2) (e.g. m = 2, F quadratic): equivalent to solvability in the Pell family X² − (4a y³) x² = D with a congruence on X and y free; both solvable and locally obstructed instances exist | reformulation PROVED; decidability OPEN |
| §4 | Map: for m = 2 and squarefree F, degree 1 decidable, degree 2 open, degree ≥ 3 decidable (cond.); for m ≥ 3, every squarefree F is decidable (cond. for degree ≥ 2) | as above |

## Known versus new

Known: abc ⇒ finitely many powerful values of a separable polynomial of degree ≥ 3 (Granville; quoted by Subburam–Tanti, arXiv:1902.03734); abc ⇒ Orbifold Mordell (Smeets).

New here:
- effectivity from the announced constants;
- general m and multiplicities, over number fields with S-integers;
- the unconditional treatment of the non-hyperbolic types;
- the identification of the single remaining Euclidean case (2, 2) as a discriminant-parameter Pell family, parallel to the product × Pell stratum of three-product systems.

## Weakest step

For types needing a Belyi map (e.g. m = 2 with three simple roots), the explicit height comparison is inherited from the companion package EffectiveOrbifoldMordellAndNonSpecialSurfaces and its constants are not written out. Example 1.1 is fully explicit.

## Open questions

1. Type (2, 2): is "∃ t: at² + bt + c is powerful" decidable? Equivalently, does some member of the family X² − 4a y³ x² = D (y free) have a solution with X ≡ b mod 2a?
2. Is there an unconditional proof of finiteness for one general-type type (e.g. cube-full values of quadratics)?

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. A. Granville; S. Subburam and J. Tanti; F. Campana; A. Smeets; G. V. Belyi. Companion package: EffectiveOrbifoldMordellAndNonSpecialSurfaces.
