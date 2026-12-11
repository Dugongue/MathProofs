# The unit dilation law over every number field

**Status: written proof, not independently audited.**

## Summary

The package UnitDilationLaw explained the ℤ/ℚ reversal for equations in matrix groups by one invariant, the *scale group* by which a torus stretches a unipotent coordinate. If a group G satisfies the scalar dilation condition (SD), then G(k) interprets the field k by equations. Undecidability of DP(G(k)) was then stated only for k = ℚ and k totally real, because Hilbert's tenth problem was known to be undecidable only there.

Since ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971), the law now holds over every number field. This package also proves the integral side over number fields: scales on G(O_{K,S}) are S-units. It then finds where a ring-of-integers/field reversal can occur by the known integral-side tools: only over ℚ and imaginary quadratic fields.

## Main theorems

1. **Dilation law (Theorem 1.1).** For every number field K and every linear algebraic group G over K satisfying (SD), DP(G(K)) is Σ⁰₁-complete. In particular DP is Σ⁰₁-complete for Aff(K), B_2(K), SL_2(K), GL_2(K), PGL_2(K), every quasi-split absolutely almost simple group of positive K-rank, SL_n(D) and GL_n(D) (n ≥ 2), and isotropic SO(q)(K), for every number field K (Corollary 1.2). The cases with a complex place are new.
2. **Integral obstruction (Proposition 2.1).** For R = O_{K,S}, an element of G(R) that acts on a commutative unipotent subgroup by a scalar acts by an S-unit.
3. **Number-field flip (Theorem 3.1).** If G(O_K) is hyperbolic, virtually free, virtually abelian, or a product of such groups, and G satisfies (SD) over K, then DP(G(O_K)) is decidable and DP(G(K)) is Σ⁰₁-complete.
4. **Where the flip can live (Theorem 3.2).** For K ≠ ℚ, Theorem 3.1 applies only when K is imaginary quadratic. If [K : ℚ] ≥ 2, G(O_K) contains ℤ², so it is neither hyperbolic nor virtually free. If O_K^× is infinite, G(O_K) contains a lattice ⋊ (infinite-order unit) and is not virtually abelian, nor a product of hyperbolic, virtually free and virtually abelian groups.
5. **Imaginary quadratic flip list (Corollary 3.3).** For every imaginary quadratic K, DP(Aff(O_K)) and DP(B_2(O_K)) are decidable, while DP(Aff(K)) and DP(B_2(K)) are Σ⁰₁-complete.

## Results

| Statement | Status |
|---|---|
| Thm 1.1 / Cor 1.2: (SD) ⇒ DP(G(K)) Σ⁰₁-complete, every number field | PROVED |
| Prop 2.1: scales on G(O_{K,S}) are S-units | PROVED |
| Cor 2.2: inert fields (O_K^× finite): scales are roots of unity | PROVED |
| Thm 3.1: number-field flip criterion | PROVED |
| Thm 3.2: the criterion applies over K ≠ ℚ only for imaginary quadratic K | PROVED |
| Cor 3.3: O_K/K flip for Aff, B_2, G_a^m ⋊ G_m, K imaginary quadratic | PROVED |
| Cor 3.4: O_K^× infinite: field side Σ⁰₁-complete, integral side outside known decidable classes | PROVED (field side); integral side OPEN |
| DP(SL_2(O_K)), K imaginary quadratic (Bianchi groups) | OPEN |
| Anisotropic G(K), e.g. SL_1(D)(K) | OPEN |

## What changed versus earlier packages

- UnitDilationLaw, Theorem 3.2 and Corollary 3.5: "for k totally real" is replaced by "for every number field k". SL_2(K) and GL_2(K) are Σ⁰₁-complete for every K, imaginary quadratic and cyclotomic fields included.
- UnitDilationLaw, Proposition 4.1 (subrings of ℚ) is extended to O_{K,S}, and the trichotomy row "inert: ℤ, imaginary quadratic O_K" now has a proved field side.
- ZVersusQFlipCatalogue and ZQFlipLawsIndex: the ℤ/ℚ flip has an O_K/K analogue exactly over imaginary quadratic fields (within the known decidable classes).

## Open questions

1. Is DP decidable for the Bianchi groups SL_2(O_K), K imaginary quadratic? If so, SL_2 joins the imaginary-quadratic flip list.
2. Is DP(Aff(O_K)) decidable for some K with infinite unit group (Sol lattices for real quadratic K)?
3. Do anisotropic groups G(K) (no unipotent elements) interpret K by equations?

## Score

5.5/10. A clean promotion with a new integral-side theorem and a sharp statement of where the reversal can occur. The field side is a direct consequence of the new input.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano; F. Dahmani and V. Guirardel (arXiv 0901.1830); E. Bunina, A. Myasnikov and E. Plotkin (arXiv 2304.06259); A. Myasnikov and M. Sohrabi; Yu. Ershov, N. Romanovskii, G. Noskov; Y. Matiyasevich. D. Ganz, Hexagon 2612.00484 (decidability frontier framework in which the ℤ/ℚ flip laws are placed).

Related packages: UnitDilationLaw, ZVersusQFlipCatalogue, ZQFlipLawsIndex, ScaleSetsAndTheMasterFlipLaw.

Proofs: [Proof.md](Proof.md).
