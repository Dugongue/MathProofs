# Hilbert's tenth problem is undecidable over every subring of every number field, by one reduction per field

Status: written proof, not independently audited.

## Summary

ℤ is now known to be Diophantine in every number field K. This follows from Bhargava–Burungale (arXiv 2612.08971, Theorem B and Corollary 1.4) once abc holds over K, and abc over K is among the theorems of Alpöge et al. (Dec 2026, confirmed). We use this to extend Bhargava–Burungale's subring-uniform definition (their Proposition 4.3) from fields with a real place to **every** number field, totally imaginary fields included.

For each K there is a single integer polynomial F_K that defines ℤ inside **every** unital subring R ⊆ K: O_K, every ring of S-integers for any set S of primes (finite, infinite, density one), every non-noetherian subring, and K itself. For integer inputs the witnesses are rational integers. As a consequence, one computable many-one reduction from the halting set works for H10(R) over all these R at once.

The new ingredient is a denominator polynomial with no root in K but a root modulo every integer:

  Γ(s) = (s² − p)(s² − q)(s² − pq),

where p ≡ q ≡ 1 (mod 8), (p/q) = 1, and p, q are unramified in K. Bhargava–Burungale's device 1 + t_1² + ⋯ + t_24² is non-zero only because of a real place. Γ(s) needs no real place and costs one variable instead of 24.

## Main theorems

1. **(Corollary 2.2)** For every number field K there is F_K ∈ ℤ[X, W_1, …, W_m] such that for every subring R ⊆ K and x ∈ R: x ∈ ℤ ⇔ ∃ w ∈ R^m F_K(x, w) = 0, with integer witnesses for integer x. One can take m = c·[K:ℚ] + 1, where c is the number of witnesses of any definition of ℤ in K.
2. **(Theorem 3.1, Corollary 3.2)** For every K, one computable map a ↦ H_a reduces the halting set to H10(R) simultaneously for all subrings R ⊆ K. For each c.e. R, HTP_N(R) is Σ⁰₁-complete and computably isomorphic to the halting set.
3. **(Theorem 2.1)** Any definition of ℤ^k in K^k of width w with rational witnesses becomes a subring-uniform definition of width w + 1.
4. **(Corollary 4.1, counts)** Suppose K has an elliptic curve E/ℚ with 0 < rank E(ℚ) = rank E(K); this holds for every quadratic field. Then for every subring R ⊆ K, HTP_N(R) is Σ⁰₁-hard at N = **102** if K is formally real and **115** otherwise. It is 96 / 109 if K has no quadratic subfield. Inside every subring, ℤ has width 55 (49 with no quadratic subfield).
5. **(Corollary 4.2)** The field counts stated earlier under abc over K are now theorems in our convention: HTP_22(ℚ) and HTP_22(K) for the real cyclotomic cubics of conductor 7 and 9; 54 for ℚ(i); 101 for real quadratic and 114 for imaginary quadratic fields. All keep the other premises of their sources.
6. **(Remark 3.3)** The scope is sharp in the algebraic direction. H10 over the ring of all algebraic integers is decidable (Rumely), so "contained in a number field" cannot be weakened to "algebraic".

| Regime | Before | Now |
|---|---|---|
| Subring-uniform definition of ℤ | K with a real place (Bhargava–Burungale, Prop. 4.3) | every number field |
| H10 over O_{K,S}, S infinite, K totally imaginary | open | Σ⁰₁-hard, one reduction for all S |
| Counts, quadratic K, all subrings | none | 102 (real) / 115 (imaginary) |
| Field counts 22 / 54 / 101 / 114 | under abc over K | abc over K is a theorem |

## What changed versus earlier packages

- **TotallyRealUniformDiophantineAndTheMasterTheorem** stated subring uniformity for totally real K only. It now holds for every number field.
- **HilbertTenthOverQUnderAbcWithTwentyTwoUnknowns**, Corollaries 4.1, 5.1 and 7.1: its abc premise is now a theorem. Lemma 1.1 there (combining equations) is reused for subrings.
- **HilbertTenthCompleteForFinitelyGeneratedRings** covers finitely generated rings. This package adds every subring of a number field, finitely generated or not.
- **DiophantineSetsOverSubringsOfQ** classified the subrings of ℚ. The uniform lower bound now holds below every number field. The exact-degree classification for O_{K,S} remains open.

## Open questions

1. Is there one N with HTP_N(K) undecidable for every number field K? Remark 4.4 of 2612.08971 rules out a single formula, but not a single number of unknowns.
2. Is there a degree-4 subring-uniform definition of ℤ over a totally imaginary field such as ℚ(i)?
3. Does a d-independent count hold without the rank-stable E/ℚ, for example for all cubic fields?
4. For S an arbitrary set of primes of K, is HTP(O_{K,S}) computably isomorphic to the enumeration jump of the set S, as over ℚ?

## Credits

L. Alpöge et al. (the 41 statements, Dec 2026, confirmed: abc over ℚ and over number fields). M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971). P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (rings of integers). H. Pasten and X. Vidaux (arXiv 2611.24748, rank hypothesis for quadratic fields). Z.-W. Sun and J. Xie (arXiv 2612.00568, named input); Z.-W. Sun (eleven unknowns over ℤ). J. Brox and the ℤℚ Diophantine Project (number-field widths 15k + 39 / 15k + 33). R. Rumely (algebraic integers). J. Myhill.
