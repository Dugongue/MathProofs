# HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns

**Every c.e. set many-one reduces to Hilbert's tenth problem over ℚ in 27 unknowns. So HTP_n(ℚ) is Σ⁰₁-complete, creative and computably isomorphic to the halting set for every n ≥ 27, and bilinear systems over ℚ with r ≥ 28 left unknowns are Σ⁰₁-complete.**

## Summary

Z.-W. Sun (arXiv:2610.20691v5) proved HTP_27(ℚ) undecidable by a Turing reduction. For each input a he builds queries q(a, T), one per cutoff T. If a ∈ A they are all solvable. If a ∉ A they are unsolvable from an ineffective threshold on, and he searches over T. That shows undecidability but not completeness. Here we read Sun's soundness chain and show that the threshold is at most c · S_Q(a). The constant c is fixed but ineffective. S_Q(a) is an explicit polynomial in a, read off from the absolute values of the coefficients of the Sun–Xie polynomial Q. A computable function dominating the threshold is all a many-one reduction needs: a ↦ q(a, ⌈c⌉ S_Q(a)) is computable for the fixed integer ⌈c⌉, even though nobody knows c. This upgrades Sun's 27 from undecidability to Σ⁰₁-completeness, closes the 27–82 gap left by the 83-unknown package, and makes BLIN_r(ℚ) complete for r ≥ 28 (previously 84). We also record the sandwich HTP_{r−1}(ℚ) ≤ BLIN_r(ℚ) ≤ HTP_r(ℚ). It shows that no value of BLIN_r(ℚ) for 3 ≤ r ≤ 27 can be settled without moving the unknown-count frontier over ℚ.

## Main theorems

- **Lemma 1.1 (cutoff lemma).** Suppose a computable query family q(a, T) is all-yes on A and all-no on the complement beyond a threshold τ(a). If τ is dominated by a computable function, then A ≤_m S. The threshold does not have to be computable.
- **Proposition 2.1.** In Sun's soundness argument every false certificate has index height B_0 ≤ c · S_Q(a), with c depending only on fixed data.
- **Theorem 3.1.** A ≤_m HTP_27(ℚ) for every c.e. A. HTP_n(ℚ) is Σ⁰₁-complete, creative, 1-complete and ≡ K for n ≥ 27.
- **Corollary 4.1.** BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 28.
- **Proposition 5.1.** HTP_{r−1}(ℚ) ≤_1 BLIN_r(ℚ) ≤_m HTP_r(ℚ) for every r ≥ 1.

## Relation to the literature

- Z.-W. Sun, arXiv:2610.20691v5, *27 unknowns for Hilbert's tenth problem over the rationals*: Theorem 1.1, Lemma 2.1, (3.4), (3.6), (5.7), (16.1), Lemma 4.1, Propositions 17.1, 18.1 and 18.2, §19–20. Used as a named input. Every quoted step was read. Our contribution is the domination bound (Proposition 2.1) and the cutoff lemma.
- Z.-W. Sun and J. Xie, Hexagon 2612.00568: the five-integer representation underlying Sun's queries.
- Bhargava–Burungale (arXiv:2611.16130): ℤ is Diophantine in ℚ; the square-denominator lemma is used inside Sun's certificate.
- Repository: ManyOneHilbertTenthOverQWithEightyThreeUnknowns (HTP_n(ℚ) complete for n ≥ 83, BLIN_r(ℚ) complete for r ≥ 84; Lemma 4.1 there gives HTP_n ≤_1 BLIN_{n+1}). This package supersedes its counts and answers its first open question.

## Results

| Statement | Status |
|---|---|
| Cutoff lemma (computable domination suffices for ≤_m) | PROVED |
| Sun's false certificates satisfy B_0 ≤ c · S_Q(a) | PROVED, given Sun 2610.20691 (its stated soundness steps) |
| HTP_n(ℚ) Σ⁰₁-complete, creative, ≡ K, for n ≥ 27 | PROVED, given Sun 2610.20691 |
| BLIN_r(ℚ) Σ⁰₁-complete for r ≥ 28 | PROVED, given Sun 2610.20691 |
| HTP_{r−1}(ℚ) ≤_1 BLIN_r(ℚ) ≤_m HTP_r(ℚ) | PROVED |
| New value of BLIN_r(ℚ), 3 ≤ r ≤ 27 | OPEN; equivalent in strength to moving the HTP(ℚ) unknown-count frontier (Prop. 5.1) |
| ℤ³ × ℕ source to save 4 unknowns in Sun's count | KILLED for now: indices are not coordinates, and the real ordinate sign is not monotone in the index (§5.2) |
| Diophantine definition of ℤ⁵ in ℚ⁵ with fewer than 100 unknowns from Sun's shared carrier | OPEN: the carrier only boxes false certificates (§5.3) |
| Explicit many-one reduction (a known value of c) | OPEN: needs effective versions of Sun's (3.4) and the height theorem |

Status: written proof, not independently audited.

## Open questions

1. HTP_n(ℚ) for n ≤ 26: is it undecidable? By Proposition 5.1 this is the same frontier as BLIN_r(ℚ) for r ≤ 27.
2. A sign gadget for elliptic indices, which would let Sun's carrier use the ℤ³ × ℕ source and reach 23.
3. An explicit (effective) many-one reduction at 27 unknowns.
4. A Diophantine definition of ℤ^m in ℚ^m with o(m · 20) unknowns.

## Credits

Z.-W. Sun (arXiv:2610.20691); Z.-W. Sun and J. Xie (Hexagon 2612.00568); M. Bhargava and A. Burungale (arXiv:2611.16130); J. Myhill (isomorphism theorem).
