# Triangular groups over every subring of a number field have undecidable equations, and congruence Bianchi groups do not

**Status: written proof, not independently audited.**

## Summary

This package settles two cells left open by UnitDilationLawOverEveryNumberField (its §5 items 1–2 and the B_n row of its Corollary 3.3).

The first cell is the triangular groups. Two constants a = u_{12}(1) and c = u_{23}(1) suffice to interpret the ring R in B_3(R) and in the Heisenberg group U_3(R) by commutator equations. The diagonal entries of the variables are removed by requiring commutators to land in the centraliser of {a, c}. H10 is Σ⁰₁-hard over every subring of every number field (HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, which rests on Alpöge et al., Dec 2026, confirmed, and Bhargava–Burungale 2612.08971). So DP(B_3(R)) and DP(U_3(R)) are Σ⁰₁-hard for every such R. In particular B_3 does not flip over any number field.

The second cell is the Bianchi groups. Torsion-free congruence subgroups Γ(m) ≤ SL_2(O_K), for K imaginary quadratic and m ≥ 5, are fundamental groups of finite-volume hyperbolic 3-manifolds. They are hyperbolic relative to ℤ² cusp groups, so Dahmani's theorem makes their existential theory with constants decidable. Their Zariski closure SL_2 has Σ⁰₁-complete equations over K. This gives a congruence-level flip for SL_2.

## Main theorems

1. **Theorem 1.3.** For every commutative domain R, (R, +, ·) is e-interpretable in B_3(R) and in U_3(R), with explicit formulas.
2. **Corollary 1.4.** For every number field K and every subring R ⊆ K, DP(B_3(R)) and DP(U_3(R)) are Σ⁰₁-hard. They are Σ⁰₁-complete for R computable, for example O_{K,S} or K.
3. **Corollary 2.1.** For every number field K, B_3 has Σ⁰₁-complete DP over both O_K and K, so there is no flip. Over imaginary quadratic K the flip list is exactly Aff, B_2 and G_a^m ⋊ G_m.
4. **Theorem 3.2 / Corollary 3.3.** For K imaginary quadratic and m ≥ 5, Γ(m) is torsion-free (Lemma 3.1), and DP(Γ(m)), even with inequations, is decidable. DP(SL_2(K)) is Σ⁰₁-complete.

| group | integral side | field side |
|---|---|---|
| U_3, B_3 | Σ⁰₁-hard over every subring of every K | Σ⁰₁-complete |
| Γ(m), m ≥ 5, K imaginary quadratic | decidable | SL_2(K) Σ⁰₁-complete |
| SL_2(O_K), K imaginary quadratic | OPEN (torsion) | Σ⁰₁-complete |
| Aff(O_K), O_K^× infinite | OPEN | Σ⁰₁-complete |

## What changed versus earlier packages

- UnitDilationLawOverEveryNumberField, Corollary 3.3: the row "B_n, n ≥ 3: open" is now "B_3: Σ⁰₁-complete (no flip)". Its §5 item 2 is answered for n = 3, and item 1 is answered for torsion-free congruence subgroups.
- For R = ℤ, undecidability for U_3(ℤ) and T(3, ℤ) was known (Garreta–Miasnikov–Ovchinnikov). The extension to every subring of every number field is unconditional here.

## Open questions

1. DP(SL_2(O_K)) and DP(PSL_2(O_K)) for the full Bianchi groups, which have torsion. This needs twisted equations in relatively hyperbolic groups.
2. DP(Aff(O_K)) and Sol lattices ℤ² ⋊_A ℤ when O_K^× is infinite. The interpreted structure is (O_K, +, x ↦ εⁿx), and its existential theory is open.
3. B_n for n ≥ 4 by the same method (the centralisers of a and c are larger there), and SL_n(O_{K,S}) for n ≥ 3.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (2611.16130, 2612.08971); P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman; F. Dahmani; V. Guirardel; B. Farb; B. Bowditch; A. Garreta, A. Miasnikov, D. Ovchinnikov; L. Bianchi.
