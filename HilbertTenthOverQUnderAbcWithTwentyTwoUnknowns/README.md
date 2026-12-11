# HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns

**Under ordinary rational abc, Hilbert's tenth problem over ℚ is Σ⁰₁-complete with 22 existential rational unknowns, at a degree independent of the instance. The ℤℚ Diophantine Project's ordinary-abc undecidability row is 36. The same 22 holds using Alpöge et al.'s announced theorems as named inputs. Over totally real cyclic cubic fields of conductor 7 and 9, the count is 22 under abc over K.**

Status: written proof, not independently audited.

## Summary

The ℤℚ project's 36-variable abc transfer feeds a nine-input mixed integer source through a finite wrapper into its 3k + 8 definition of ℤ^k in ℚ^k. We feed the Sun–Xie four-unknown source (ℤ³ × ℕ, Hexagon 2612.00568) into the same 3k + 8 definition at k = 4 instead. The sign of the natural unknown z is handled by writing z = (r_1² + r_2² + r_3² − 1)/4. By Legendre every natural z has this form, and over any formally real field an integer of this form is at least −1/4, hence natural. The three r's replace z's own input slot, so the sign costs two net unknowns:

3 · 4 + 8 + 2 = 22.

The plain ℤ⁵ source gives 3 · 5 + 8 = 23. The same transfer works over every formally real (respectively admissible) field with a width-w definition of ℤ^k, giving w(4) + 2 (respectively w(5)) unknowns. Applied to the project's number-field theorems, it gives undecidability rows that the project's number-field table (which records definitions only) does not have.

## Main theorems

- **Theorem 3.1 (transfer).** Let K be formally real. If ℤ⁴ has a width-w_4 definition in K⁴, then every r.e. set many-one reduces to HTP_{w_4+2}(K) by a computable family of polynomials whose degree does not depend on the instance. Over any admissible field (§1 of the proof; every number field qualifies), w_5 unknowns suffice.
- **Corollary 4.1.** Under ordinary rational abc and the inputs retained in the project's v110 theorem, HTP_22(ℚ) is Σ⁰₁-complete, creative and computably isomorphic to the halting set.
- **Corollary 4.2.** Under the same hypotheses, BLIN_r(ℚ) is Σ⁰₁-complete for r ≥ 23.
- **Corollary 5.1.** The same 22, using Alpöge et al.'s announced theorems (named inputs).
- **Corollary 7.1.** HTP(K) is Σ⁰₁-complete with:
  - 22 unknowns for the real cyclotomic cubics of conductor 7 and 9, under abc over K;
  - 101 for any formally real K with a rank-stable elliptic curve over ℚ (114 if K is not formally real);
  - 54 for ℚ(i).

## Comparison with the recorded rows

| Regime | Their best | Ours | Status |
|---|---|---|---|
| Undecidability over ℚ, unrestricted degree, ordinary rational abc | 36 | **22** (23 with the ℤ⁵ source) | new record, written proof, inputs named |
| Undecidability over ℚ, using Alpöge et al.'s announced theorems | 36 (inherited from abc) | **22** | new record in this column |
| Undecidability over ℚ, unconditional (their convention) | 47 | 27 (Sun 2610.20691; see the companion package UniformDegreeRationalUndecidabilityWithTwentySevenUnknowns) | not from this package |
| Quartic, ordinary abc | 286 | none | OPEN: needs a circuit for the Sun–Xie polynomial |
| HTP(K), real cyclic cubics of conductor 7 and 9, abc over K | no row | **22** | new row |
| HTP(K), general K with a rank-stable curve, abc over K | no row | 101 (formally real) / 114 | new row |
| HTP(ℚ(i)), abc over ℚ(i) | no row | 54 | new row |

Counts are in the project's convention: existential rational unknowns only, with the instance in the coefficients.

## Relation to the literature

- J. Brox et al., ℤℚ Diophantine Project improvements repository (snapshot of 11 December 2026). We use:
  - the 3k + 8 definition of ℤ^k in ℚ^k under ordinary abc (undecidability/abc_selective_pole_v110);
  - the number-field definitions (papers/number_fields/: carrier rank stability, cubic carrier stability, ambient selective detector, Gaussian carrier transfer).

  These are used as named inputs with all their retained premises.
- Z.-W. Sun and J. Xie, Hexagon 2612.00568, Theorem 1.1 and Proposition 9.3: four unknowns over ℤ³ × ℕ and five over ℤ, effectively constructible.
- E. Glazer, github.com/elliotglazer/diophantine-z-q: the project and its framework.
- M. Bhargava and A. Burungale (arXiv:2611.16130): the prepared product pole used inside v110.
- Alpöge et al.: announced statements, which include ordinary rational abc (named inputs).
- Repository: ManyOneHilbertTenthOverQWithEightyThreeUnknowns (the 4k + 7 transfer, which the gadget lowers to 4k + 6; its Lemma 4.1 is used for BLIN) and HilbertTenthOverQIsManyOneCompleteWithTwentySevenUnknowns (the unconditional 27).

What is new: the three-square slot absorption (Lemma 2.1), the transfer theorem in this form, and its application to the Sun–Xie source and to the project's definitions. Each step is short. The arithmetic content is in the named inputs.

## Open questions

1. A quartic or sextic count from the Sun–Xie source. This needs an explicit circuit for P_A.
2. A specified (effective) version of the 22. The coefficient B of v110 is ineffective.
3. Below 22 under abc. This needs a source with fewer than four integer unknowns, or a natural-number input that costs less than five coordinates.
4. Number fields with no known rank-stable curve.

## Credits

The ℤℚ Diophantine Project contributors, E. Glazer and J. Brox (the 3k + 8 definition and the number-field definitions); Z.-W. Sun and J. Xie (Hexagon 2612.00568); Z.-W. Sun and Y. Li (Hexagon 2612.00115); M. Bhargava and A. Burungale; L. Alpöge et al. (announced statements); A.-M. Legendre (three squares); J. Myhill. The bbchallenge wiki for the surrounding record tables.
