# Diophantine sets over every subring of every number field are the sets enumerable from the ring

**Status: written proof, not independently audited.** Full proofs are in [Proof.md](Proof.md).

## Summary

ℤ is now Diophantine in every number field (Alpöge et al., Dec 2026, confirmed, and Bhargava–Burungale, arXiv 2612.08971). Building on this, the repository package HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField gives one integer polynomial per field that defines ℤ inside every subring. Here we use that definition to prove a Matiyasevich theorem for **every** subring R of **every** number field F, finitely generated or not, integrally closed or not:

> a set X ⊆ ℕ is Diophantine over R if and only if X is enumeration reducible to R (R viewed as a set of codes of elements of F).

For rings of S-integers, R = O_{F,S} with S an arbitrary set of primes of F, the ring and the set S have the same enumeration degree. So X is Diophantine over O_{F,S} iff X can be enumerated by a procedure that is fed the primes of S and never learns which primes are missing. One polynomial per enumeration operator works for all S at once.

Over ℚ this was the content of the package DiophantineSetsOverSubringsOfQ. Its open question 2, and open question 4 of HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField, asked for the number-field version. This package answers both.

## Main results

| # | Statement |
|---|---|
| Thm 1 | For every subring R of a number field and X ⊆ ℕ^m: X Diophantine over R ⟺ X ≤_e R°. Integer coefficients suffice. For R = O_{F,S}: R° ≡_e S°, and the direction ⇐ is given by one polynomial for all S simultaneously. |
| Cor 2 | HTP(R) is computably isomorphic to the enumeration jump K_{R°}. HTP(O_{F,V}) ≤_1 HTP(O_{F,W}) ⟺ V° ≤_e W°. |
| Cor 3 | **Base change.** For F ⊆ L and S a set of primes of F, HTP(O_{L,S_L}) ≅ HTP(O_{F,S}), where S_L is the set of primes above S. In particular HTP(O_{L,S_L}) ≅ HTP(ℤ[S⁻¹]) for every set S of rational primes. |
| Cor 4 | **The spectrum does not see the field.** For every F the 1-degrees of HTP(R), R ⊆ F, are exactly the 1-degrees of the sets K_A (A ⊆ ℕ). Already the rings O_{F,S} attain all of them. The Turing degrees are exactly the cone above 0′. |
| Cor 5 | Every c.e. subring (O_F, F, O_{F,S} with S c.e., every finitely generated subring) has HTP ≅ ∅′. No c.e. subring of a number field solves Post's problem. |
| Cor 6 | **Complement law.** For c.e. U: HTP(O_{F,U}) ≅ ∅′ and HTP(O_{F,P∖U}) ≅ U′. |
| Cor 7 | **HTP-complete = total.** (W°)′ ≤_1 HTP(O_{F,W}) ⟺ every set c.e. in W° is Diophantine over O_{F,W} ⟺ the complementary prime set is Diophantine ⟺ W° is total. |
| Cor 8 | For generalized-low S (every 1-generic and every 2-random S), HTP(O_{F,S}) ≡_T S° ⊕ ∅′. |
| Cor 9 | The region {S : HTP(O_{F,S}) ≤_T S°} is nonempty, dense, co-dense, and contains no total S. |

Two new technical points:

- **Finitely many memberships with d unknowns** (Lemma 2.1). For an arbitrary subring R ∋ α (α primitive), "c₁, …, c_k ∈ R" is equivalent to the membership of d elements of R, because R ∩ (1/b)ℤ[α] is determined by a subgroup of (ℤ/b)^d. This replaces the unit trick 1/m ∈ R_S that is available only for rings of S-integers.
- **Integer coefficients via the stabiliser** (end of §3). With integer coefficients the formula sees R only up to Aut(F). Finitely many test elements pin the primitive element to the stabiliser orbit of R, so integer coefficients still suffice for every R, but not uniformly. For Aut(F)-stable S the reduction is uniform.

## What changed versus earlier packages

- **DiophantineSetsOverSubringsOfQ:** the theorem and its Corollaries 2 and 4–9 now hold over every number field, for every subring, not only over subrings of ℚ.
- **HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField:** its uniform lower bound becomes an exact classification. Open question 4 there is answered positively.
- **HilbertTenthDegreesOfComputableFields** (Result 5.1, subrings of ℚ cannot solve Post's problem): extended to all c.e. subrings of all number fields (Corollary 5).
- **AlgebraicFieldsHilbertTenthSpectrum:** every number field realises the pair (deg Root, deg H10) = (0, 0′). Its open question 2 (ℤ Diophantine in an infinite algebraic field) is not touched.

## Open questions

1. Subrings of infinite algebraic fields: H10 over the ring of all algebraic integers is decidable (Rumely), so the theorem fails there. What is HTP(O_{ℚ^ab}) or HTP(ℤ^tr)?
2. Characterise the region of Corollary 9 in degree-theoretic terms (open already over ℚ).
3. Bounded or height-bounded versions of the theorem over O_{F,S}.
4. A uniform version across fields: one polynomial per enumeration operator valid in O_{F,S} for all F of degree d. Bhargava–Burungale Remark 4.4 rules out a single definition of ℤ along large towers. For fixed degree the question is open.

## Credits

L. Alpöge et al. (abc over number fields, Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2611.16130, 2612.08971); P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho and A. Shnidman (rings of integers). R. Miller, K. Kramer and R. Miller, K. Eisenträger, R. Miller, J. Park and A. Shlapentokh (the HTP operator programme over subrings of ℚ, whose conditional theorems become unconditional and are generalised here). A. Shlapentokh (rings of W-integers). Y. Matiyasevich, M. Davis, H. Putnam, J. Robinson. R. Friedberg (jump inversion); J. Myhill; A. Selman, H. Rogers, S. B. Cooper (enumeration reducibility); C. Jockusch; S. Kautz; R. Rumely.
