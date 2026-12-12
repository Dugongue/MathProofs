# Bilinear systems with few left unknowns over every number field

Status: written proof, not independently audited.

## Summary

BLIN_r asks whether M(x)y = c has a solution, where M(x) = x_1A_1 + ⋯ + x_rA_r: Manin's bilinear problem for multiplication with r left unknowns. Over ℤ it is decidable for r ≤ 2 and undecidable for r ≥ 12 (ManinThresholdCompanions). Over a number field K the threshold r*(K) was only known to be finite for ℚ and, conditionally, for totally real fields.

Since ℤ is now Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, 2612.08971), r*(K) is finite for every K. More precisely, it is pinned to one of two values by the unknown-count threshold n*(K) of Hilbert's tenth problem over K.

## Main theorems

1. **(Theorem 1.1)** For every number field K: BLIN_1(K) and BLIN_2(K) are decidable, and HTP_{r−1}(K) ≤_m BLIN_r(K) ≤_m HTP_r(K), with integer data. The lower reduction holds over every commutative ring.
2. **(Corollary 1.2)** max(3, n*(K)) ≤ r*(K) ≤ n*(K) + 1, and likewise for the Σ⁰₁-completeness thresholds. All are finite.
3. **(Theorem 2.1)** With c_K the least number of witnesses in a Diophantine definition of ℤ in K: BLIN_r(K) is Σ⁰₁-complete for r ≥ 11c_K + 12, using Sun's eleven-unknown theorem. Granting the Sun–Xie representation (a named input), the bound is r ≥ 5c_K + 6, and r ≥ 4c_K + 7 when K has a real place.
4. **(Table, §2)** Specific thresholds: r ≥ 23 for ℚ and for the real cyclic cubics of conductor 7 and 9; r ≥ 55 for ℚ(i); r ≥ 102 for real and r ≥ 115 for imaginary quadratic fields. These carry the named inputs of the cited count packages.
5. **(Theorem 3.1)** Over every subring of K at once, one reduction: BLIN_{103} (real quadratic K) and BLIN_{116} (imaginary quadratic K) are Σ⁰₁-hard over every O_{K,S}, for any S.
6. **(Theorem 4.1)** HTP_2(K) ≤ BLIN_3(K) ≤_T GO(K), the genus-one point problem with finitely many excluded points. So BLIN_3(K) is decidable if every Ш(E/K) is finite. Genus ≥ 2 pieces are handled by Alpöge et al.'s effective Mordell, now confirmed.

## What changed versus earlier packages

| Earlier package | Before | Now |
|---|---|---|
| HexagonManinCrossovers, Part I §3 (Theorem 6) | undecidable r for ℚ and totally real K, via unrefereed sources | every number field, with the two-value pinning r* ∈ {n*, n* + 1} |
| ManinThresholdCompanions, FewLeftUnknowns.md | ℤ only | field and subring versions |
| HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns, Corollary 5.2 | BLIN_r(ℚ) for r ≥ 28 | r ≥ 23 (from the 22-unknown count, now unconditional in our convention) |
| BilinearThreeLeftUnknownsUnderAnnouncedHeights | over ℚ and ℤ | BLIN_3 over every K reduces to genus one |

## Open questions

1. Is sup_K r*(K) finite? Bhargava–Burungale's Remark 4.4 rules out a single defining formula for all K, but not a uniform number of unknowns.
2. Is BLIN_3(K) undecidable for some K? It is equivalent, up to Turing reductions, to a question about genus-one curves.
3. Is BLIN_2(O_K) decidable for K ≠ ℚ? Over ℤ this uses Thue equations and Pell orbits.
4. Bound c_K in terms of [K : ℚ] and the discriminant.

## Credits

F. Manin (the bilinear problem). L. Alpöge et al. (the 41 statements, Dec 2026, confirmed: abc over number fields, effective Mordell). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). Z.-W. Sun (eleven unknowns); Z.-W. Sun and J. Xie (Hexagon 2612.00568, named input). Yu. I. Manin (Brauer–Manin obstruction). A. Baker (Thue equations, over ℤ).
