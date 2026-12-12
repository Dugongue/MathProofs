# Anisotropic rotation groups have undecidable existential theory over every number field

**Status: written proof, not independently audited.**

## Summary

The dilation law (UnitDilationLawOverEveryNumberField) makes DP(G(K)) Σ⁰₁-complete for every group with a scalar dilation on a unipotent subgroup. It says nothing about K-anisotropic groups, which have no unipotent elements. Its Proposition 4.1 left SL_1(D)(K) and SO(q)(K), q anisotropic, open.

This package covers the quaternion and ternary rotation case. In D^×, for D a quaternion division algebra over K, the equation v w v^{-1} w^{-1} = −1 holds exactly when v and w are orthogonal nonzero pure quaternions. So D^× interprets, by equations alone, the projective plane ℙ(V_0) ≅ ℙ²(K) with incidence given through the polarity of the anisotropic norm form. Hilbert's segment arithmetic on the affine part of a line then interprets K. We check every construction step for nondegeneracy. Since H10(K) is Σ⁰₁-complete for every number field (Alpöge et al., Dec 2026, confirmed, with Bhargava–Burungale 2612.08971), the existential theory is Σ⁰₁-complete.

## Main theorems

1. **Theorem 2.2.** For every number field K and every quaternion division algebra D over K, the existential theory with constants of D^× and of PD^× ≅ SO(q_D)(K) is Σ⁰₁-complete. The same holds for SO(q)(K) for every anisotropic ternary quadratic form q over K. Over ℚ this includes the rational rotation group SO(3)(ℚ).
2. **Corollary 3.1.** The only inequation used is "x is an affine point". DP(D^×) is Σ⁰₁-complete as soon as that set is Diophantine in D^×. In PD^× it suffices that the nontrivial elements are Diophantine.

| Statement | Status |
|---|---|
| existential theory of D^×, PD^×, anisotropic ternary SO(q)(K), every K | Σ⁰₁-complete, PROVED |
| DP (equations only) of these groups | OPEN; reduced to one affine predicate |
| SL_1(D)(K) | OPEN |
| anisotropic SO(q), dim q ≥ 4; anisotropic unitary groups; higher-degree D | OPEN |

## What changed versus earlier packages

- UnitDilationLawOverEveryNumberField, Proposition 4.1 and §5 item 4 ("anisotropic G(K): open"): answered for the existential theory of D^× and of anisotropic ternary SO(q)(K) over every number field. The Diophantine problem proper is reduced to one predicate.
- For K = ℚ the input needed is Bhargava–Burungale 2611.16130. For general K it is (★).

## Open questions

1. A positive-existential definition of the affine points (equivalently, of the complement of the involution in an anisotropic torus L^×/K^× inside D^×). This would give DP(D^×) Σ⁰₁-complete.
2. SL_1(D)(K).
3. Higher-rank anisotropic groups.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (2611.16130, 2612.08971); E. Artin and D. Hilbert (coordinatisation of planes); J. Voight (quaternion algebras).
