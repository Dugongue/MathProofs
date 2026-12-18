# Crossing recent Hexagon preprints with ranked repository results

Four written reports. Each combines results already in this repository with one new Hexagon preprint of December 2026.

**Status:** written proofs, not independently audited. Every conditional input is named in its file. The C++ programs are sanity checks only and are not part of any proof.

| File | Main result | Status |
| :--- | :--- | :--- |
| [ErdosWoodsFromExplicitABC.md](ErdosWoodsFromExplicitABC.md) | If c < rad(abc)^3 for every coprime triple a + b = c (Ju, Hexagon 2612.03879, Thm 1.1), then the **Erdős–Woods conjecture holds with k = 7**: rad(x+i) = rad(y+i) for i = 0..6 forces x = y. The proof uses the identity (y+2)^3(y+6) = y(y+4)^3 + 16(y+3), and any explicit abc with exponent below 4 suffices. The same input also gives polynomial bounds for S-unit equations, Fermat–Catalan with 1/p+1/q+1/r < 1/3, Pillai with 1/p+1/q < 1/3, and n! + A = y^m (m ≥ 4), plus a table of the abc exponent each standard deduction needs. | Proved from Ju's inequality, which is itself an unrefereed, computer-assisted preprint |
| [SquareZeroInCharacteristicP.md](SquareZeroInCharacteristicP.md) | For p ≡ 3 (mod 4) with p ≥ 43, or p ≡ 1 (mod 4) with p ≥ 137, and **every** field F of characteristic p (F_p and imperfect fields included): an explicit x ∈ K₀(Var_F), a difference of two non-isomorphic abelian surfaces with Frobenius √p, satisfying x² = 0. x ≠ 0 among varieties of dimension ≤ 2. After Gladden (Hexagon 2612.03907): the universal-homeomorphism ideal is not nil and contains square-zero elements. | x² = 0 proved; x ≠ 0 in K₀(Var_F) conditional on the Larsen–Lunts map in characteristic p (resolution plus weak factorization) |
| [BooleanSectionRanks.md](BooleanSectionRanks.md) | On Boolean sections (the class containing every instance of the border-rank NP-hardness reduction in GeometryForecasts), complex rank, rational rank and cactus rank coincide and are NP-complete. Border rank is NP-hard there but strictly smaller: an explicit 5×5×8 tensor has border rank 8 and rank 9. Degree barrier: any polynomial or Kronecker/occurrence obstruction for the NP-hard family has degree above r. Context: the Kronecker-vanishing preprint (Hexagon 2612.03886). | Proved; NP membership of border rank on this class open |
| [ProjectiveIsomorphismHierarchy.md](ProjectiveIsomorphismHierarchy.md) | For smooth projective varieties over number fields or Q̄, isomorphism, stable isomorphism and linear derived equivalence of D^b(coh) have c.e. positive instances against every fixed target. So the "neither side c.e." phenomenon of Liang (Hexagon 2612.03852, Thm D) cannot occur for them. On one fixed simply connected target of Kodaira dimension 0 (from ManinGanzOrdinaryIsomorphism), isomorphism and the stable-isomorphism and cancellation problems are exactly Σ⁰₁-complete. | Proved; derived-equivalence hardness open |

## Credits

Ju (Hexagon 2612.03879); Gladden (Hexagon 2612.03907); the Kronecker-vanishing preprint (Hexagon 2612.03886); Liang (Hexagon 2612.03852); Ikenmeyer–Mulmuley–Walter (arXiv 1507.02955) for the NP-hardness of Kronecker positivity; Waterhouse (1969) for endomorphism rings of abelian varieties over finite fields; Iitaka–Fujita for cancellation. Repository notes used: GrothendieckRingNotReduced, GeometryForecasts, ExactGenericBorderSubrank, ManinGanzOrdinaryIsomorphism, ManinGanzProjectiveMorphisms, ABCLogicalStrengthAndDecisionBarrier.

## Open questions

- Erdős–Woods with k = 3 or fewer shifts, assuming only exponent-3 abc. The method needs exponent 2 for length 3.
- Larsen–Lunts in characteristic p without resolution. This would make x ≠ 0 unconditional.
- NP membership of border rank on Boolean sections.
- Undecidability of derived equivalence for smooth projective varieties.
