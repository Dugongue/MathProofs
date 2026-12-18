# Crossing recent Hexagon preprints with ranked repository results, II

Four written reports. They follow up [HexagonCrossingsWithTopResults](../HexagonCrossingsWithTopResults/) using new Hexagon preprints of December 2026, in particular the resolution and weak-factorization theorems in positive characteristic (Hexagon book 2612.02076 and companion 2612.03957, which write out a Lean development made public by Bhatt and Kollár).

**Status:** written proofs, not independently audited. Every conditional input is named in its file. The C++ programs are sanity checks only and are not part of any proof.

| File | Main result | Status |
| :--- | :--- | :--- |
| [GrothendieckRingNotReducedInCharacteristicP.md](GrothendieckRingNotReducedInCharacteristicP.md) | **K₀(Var_F) is not reduced for every field F of characteristic p, for every prime p ∉ {2, 3, 5, 7, 11, 13, 17, 29}**, including F_p and imperfect fields. There is an explicit x ≠ 0 with x² = 0 and x ∉ 𝕃·K₀. For p ∈ {11, 17, 29} the same holds over every field containing F_{p²}. Along the way: Bittner's presentation and the Larsen–Lunts isomorphism K₀(Var_k)/(𝕃) ≅ Z[SB_k] over every perfect field of characteristic p. Gladden's theorems (Hexagon 2612.03907) become unconditional, and the universal-homeomorphism ideal is never nil. | Proved from resolution (book Thm 215.1) and weak factorization (book Thm 130.20, Thm 132.17) in characteristic p, and from Waterhouse 1969 Thm 3.13 |
| [ErdosWoodsFiveShifts.md](ErdosWoodsFiveShifts.md) | If c < rad(abc)^3 (Ju, Hexagon 2612.03879), then the **Erdős–Woods conjecture holds with k = 5**: rad(x+i) = rad(y+i) for 0 ≤ i ≤ 4 forces x = y. The key step is 864·P^6 > n^7 for P = rad(n(n+1)⋯(n+4)), obtained by weighting three abc identities. Packing criterion: k = 3, 4, 5, 6 follow from any explicit abc with exponent below 2, 5/2, 7/2, 4 respectively. A Mason–Stothers barrier shows this method cannot reach k = 4 at exponent 3. | Proved from Ju's inequality (unrefereed, computer-assisted) |
| [ExtVanishingAndSkolem.md](ExtVanishingAndSkolem.md) | For every integer linear recurrence u_n there is an explicit finite-dimensional Q-algebra and modules M, N with dim Ext^n(M, N) = [u_n = 0] + [u_{n−1} = 0]. So deciding Ext-orthogonality is Skolem-hard, and exactly Skolem-equivalent on twisted dual-number extensions of hereditary algebras. Over F_p(t), the Ext-support is {p^k, p^k + 1}. The Auslander–Reiten condition is Π⁰₁, and it is decidable for monomial algebras. Context: Hexagon 2612.03868 and 2612.03852. | Proved; decidability of the Auslander–Reiten condition itself open. Two classical citations are given without theorem numbers |
| [WeightMonodromyAndSchemesOfLines.md](WeightMonodromyAndSchemesOfLines.md) | Over a p-adic field, the weight-monodromy conjecture for all smooth projective varieties is equivalent to its middle-degree case for smooth schemes of lines of smooth hypersurfaces (via LinesOnCompleteIntersections). The expected-dimension schemes covered by Goel (Hexagon 2612.03664) are all subcanonical, so they never reach a non-subcanonical variety. The lines theorems hold over every infinite field. Orbit dichotomy: orbit membership is decidable over algebraic extensions of F_p and c.e.-complete over every other field. | Proved; undecidability of isomorphism in characteristic p open |

## Credits

Bhatt–Kollár (resolution and weak factorization in positive characteristic; Hexagon 2612.02076, 2612.03957); Ju (Hexagon 2612.03879); Gladden (Hexagon 2612.03907); Goel (Hexagon 2612.03664); Liang (Hexagon 2612.03852); the Auslander–Reiten counterexample preprint (Hexagon 2612.03868); Tang (Hexagon 2610.00143); Bittner; Larsen–Lunts; Annala–Satriano–Sundbo; Waterhouse; Derksen (Skolem–Mahler–Lech in positive characteristic); Størmer; Shorey–Tijdeman (arXiv 1612.05438, Thm 9.1: Erdős–Woods for k ≥ 3 under the explicit abc conjecture, which is Proposition F of ErdosWoodsFiveShifts.md). Repository notes used: GrothendieckRingNotReduced, LinesOnCompleteIntersections, ManinGanzOrdinaryIsomorphism, HexagonCrossingsWithTopResults.

## Open questions

- K₀(Var_F) for p ∈ {2, 3, 5, 7, 13}, and for p ∈ {11, 17, 29} over fields not containing F_{p²}.
- Erdős–Woods with k = 3 or 4 from exponent-3 abc, which needs a new method.
- Is the Auslander–Reiten condition decidable for finite-dimensional algebras?
- Undecidability of isomorphism of smooth projective varieties in characteristic p.
