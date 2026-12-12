# Two-left-unknown bilinear systems are NP-complete, and over every number field undecidability needs dimension two or genus one

Status: written proof, not independently audited.

## Summary

Several earlier complexity results were conditional on number-field forms of abc or on an announced effective Mordell bound for plane curves. Alpöge et al. (Dec 2026) have now been confirmed. Those theorems include explicit abc over ℚ, abc over every number field in Vojta's form with explicit constants, and effective Mordell for plane curves polynomial in the degree. Bhargava–Burungale (arXiv 2612.08971) with abc over K makes ℤ Diophantine in every number field. This package records what these facts do to complexity.

- **BLIN_2 is NP-complete.** BLIN_2 asks for integer solutions of (x_1 A_1 + x_2 A_2) y = c. Membership was conditional on PolyThue, a polynomial height bound for Thue equations with the form in the input. PolyThue is now a theorem: degree ≥ 4 comes from effective Mordell for smooth plane curves, and degree 3 from explicit abc via Hall's bound.
- **The curve layer is decidable over every number field, uniformly in the field.** Rational points on curves of genus ≥ 2 are computable, and integral points on affine curves over O_{K,S} are decidable. All rational points on curves over K reduce to the genus-one layer.
- **Dimension of undecidability.** For every K and finite S, 2 ≤ d(O_{K,S}) < ∞. Here d(R) is the least dimension at which solvability over R becomes undecidable. Also d(K) = 1 exactly when genus-one rational points over K are undecidable, and otherwise 2 ≤ d(K) < ∞. Explicit upper bounds: d(ℚ) ≤ 21, d(ℚ(i)) ≤ 53, real quadratic ≤ 100, imaginary quadratic ≤ 113.

## Main theorems

1. **(Lemma 1.1, Theorem 1.2)** PolyThue holds. THUE with the form in the input is in NP. BLIN_2 is NP-complete under deterministic reductions and not in coNP unless NP = coNP. Integral points on Mordell curves are in NP.
2. **(Theorem 2.1)** Uniformly in K, S and the curve: X(K) is computable for genus ≥ 2; S-integral points on affine curves are decidable; Rat_curves(K) ≡_T Rat_genus1(K).
3. **(Theorem 3.1)** 2 ≤ d(O_{K,S}) < ∞ for all K and finite S. d(K) ∈ {1} ∪ [2, ∞), with d(K) = 1 iff the genus-one layer over K is undecidable. d(R) ≤ N − 1 whenever HTP_N(R) is undecidable.
4. **(Corollary 3.2)** Every Σ⁰₁-complete family of integral-point problems over O_{K,S} has infinitely many instances of dimension ≥ 2. The same holds for rational points over K unless the genus-one layer is undecidable.
5. **(§4)** Complexity profile over a fixed K: NP for genus ≥ 2 plane curves; NP ∩ coNP for S-unit and Thue–Mahler equations; NP-complete for BLIN_2; RANK for genus one; Σ⁰₁-complete for H10.

| Statement | Before | Now |
|---|---|---|
| BLIN_2 ∈ NP | conditional on PolyThue | theorem |
| THUE (form in input) ∈ NP | conditional | theorem |
| Curve layer over K, uniform in K | under uniform effective abc | theorem |
| d(O_{K,S}) ≥ 2 | under uniform effective abc | theorem |
| d(K) < ∞ for K ≠ ℚ | open for most K | theorem, with explicit bounds for quadratic K |

## What changed versus earlier packages

- **CubicThueAndTwoLeftUnknownSystemsUnderMinimalHypotheses** (Theorem 3) and **PellResidueClassesHaveShortCertificates** (Corollary 4): BLIN_2 NP-complete is now unconditional.
- **EffectiveABCPutsHyperbolicThreeTermFamiliesInNP**: Mordell curves in NP and THUE₃ in NP are now unconditional.
- **UniformABCCurvesNumberFieldsAndTowers**: Theorems A and E are now unconditional for integral points. The rational-point half of E holds unless the genus-one layer is undecidable.
- **TwoUnknownEquationsWitnessSizeByGenus** (item 2): the genus ≥ 2 promise problem is in NP over every fixed number field, unconditionally.
- **ManinDecidabilityMapUnderEffectiveAbc** and **AbcCoreLawForDiophantineDecision**: their effective-abc-over-ℚ hypotheses are now theorems.
- The upper bounds on d use HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField.

## Open questions

1. Is d(ℚ) = 2? Is d(O_K) = 2 for some K? The upper bounds 21 and 101 come from unknown counts, not from geometry.
2. Is the genus-one layer over some number field decidable unconditionally (finite Ш for all elliptic curves over K, or a rank algorithm)?
3. Is the NP membership of THUE uniform over number fields in the input? The constants of effective Mordell are exponential in d.
4. Are there NP-intermediate or coNP-hard rows in the curve layer?

## Credits

L. Alpöge et al. (Dec 2026, confirmed). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman. N. Elkies (abc implies Mordell). J. Lagarias; J. Buchmann, C. Thiel and H. Williams (compact representations). M. Hall (Hall's conjecture, effective form).
