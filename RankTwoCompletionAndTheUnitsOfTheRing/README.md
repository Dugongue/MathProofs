# Rank-two matrix completion is governed by the units of the ring

Status: informal, not independently audited. Proofs in `Proof.md`. External inputs (all opened unless marked): Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130); Lohrey–Zetzsche, arXiv 1509.05957, Theorem 18; Shitov, arXiv 1611.01559, Theorem 7. Cited by name only, not opened here: Wise's theorem that cusped finite-volume hyperbolic 3-manifold groups are virtually compact special; Matiyasevich (MRDP).

## Why a mathematician outside logic should care

Low-rank completion asks whether the missing entries of a table can be filled so that the table has small rank. It underlies recommender systems, factor analysis and rigidity theory. We show that at rank two the answer depends on the arithmetic of the number system in a precise way. What matters is how many units the ring has, not whether it is a field and not the geometry of SL_2. Between ℤ and ℚ there are rings such as ℤ_(p) (fractions with denominator prime to p) on which rank two is already undecidable, although every element has a unique integer-like factorisation. In the other direction, over the Gaussian integers rank two stays decidable even though SL_2(ℤ[i]) is not virtually free.

## Main results

Throughout, COMPL_r(R) asks whether a partial matrix with integer entries has a completion N = UWᵀ with U, W of width r over R. Over a field, or over ℤ, this is "rank ≤ r". POLY(R) asks whether a finite system of polynomial equations with integer coefficients has a solution in R.

**Theorem 1 (units always embed).** For every commutative ring R, the *unit gate problem* reduces in polynomial time to COMPL_2(R), using {0,1} entries and a pinned I_2. The unit gate problem asks for the solvability of systems x = 1, xy = z, x + y = z with every variable ranging over R^×.

**Theorem 2 (ample units).** Let R be a commutative local ring whose residue field has at least 8 elements; fields with ≥ 8 elements are included. Then COMPL_2(R) and POLY(R) are polynomial-time equivalent. The same holds for semilocal rings all of whose residue fields have at least 8 elements.

**Corollary 3 (a non-field with threshold two).** For every prime p ≥ 11, rank-2 completion over ℤ_(p) is undecidable (c.e.-complete), while rank-1 completion over ℤ_(p) is decidable. Hence, writing r*(R) for the least rank at which completion over R is undecidable,

  r*(ℤ) = 3,  r*(ℤ_(p)) = 2 (p ≥ 11),  r*(ℚ) = 2,

although ℤ ⊂ ℤ_(p) ⊂ ℚ.

**Corollary 4 (fields).** For every field F, rank-1 completion is decidable, and for every r ≥ 2, COMPL_r(F) is equivalent to POLY(F). So r*(F) = 2 when POLY(F) is undecidable (ℚ, totally real number fields, F_q(t), ℝ(t), …), and r*(F) = ∞ otherwise (finite, real closed, algebraically closed, p-adic fields).

**Theorem 5 (few units, not virtually free).** Let O be the ring of integers of an imaginary quadratic field of class number one. Then rank-2 completion over O is decidable. This is proved modulo Lohrey–Zetzsche Theorem 18 and Wise's theorem.

**Corollary 6 (a candidate law refuted).** The statement "rank-2 completion over R is decidable iff SL_2(R) is virtually free" is false. SL_2(ℤ[i]) contains ℤ² and is not virtually free, yet rank 2 is decidable over ℤ[i].

**Conjecture 7 (the unit law).** For a ring of S-integers O_S of a global field, rank-2 completion over O_S is decidable iff O_S^× is finite. Equivalently, it is decidable iff SL_2(O_S) is a lattice in a rank-one group.

Evidence for Conjecture 7: Theorems 1, 2 and 5. Also, when O_S^× is infinite, SL_2(O_S) satisfies the Margulis normal subgroup theorem and so cannot be virtually special. That rules out the only known decision method (Remark 5.4).

## Phase table (rank-2 completion)

| ring | units | rank 1 | rank 2 | rank 3 |
|---|---|---|---|---|
| ℤ | {±1} | P | NP-complete (ManinAIFrontiers/completion) | undecidable (Shitov) |
| imaginary quadratic PID | finite | decidable | **decidable (Thm 5)** | undecidable (Shitov + Koymans–Pagano) |
| F_q[t] | finite | decidable | open (predicted decidable) | undecidable (Shitov + Koymans–Pagano) |
| ℤ[1/p], real quadratic O_K | infinite, finitely generated | decidable | **open (predicted undecidable)** | undecidable |
| ℤ_(p), p ≥ 11 | all elements of p-valuation 0 | decidable | **undecidable (Cor 3)** | undecidable |
| field F, \|F\| ≥ 8 | F^× | decidable | ≡ POLY(F) | ≡ POLY(F) |

## Prior art and how it appears here

| Known | Here |
|---|---|
| Shitov 1611.01559 Thm 7: rank-3 completion ≡ POLY over any commutative ring | rank-3 column of the table |
| Rank 2 over fields with ≥ 8 elements ≡ existential theory (rank-two field reduction with {0,1} entries; published as RankTwoGeometricUniversality) | Theorem 2 is that argument read over local rings; the new point is that only units are used |
| RankTwoRationalMatrixCompletionIsUndecidable (char ≠ 2, cycle criterion) | the ℚ entry |
| ManinAIFrontiers/completion (ℤ, NP-complete) | the ℤ row; Theorem 5 uses the same tree-and-loop method |

## Open questions

1. ℤ[1/p]: decidable or not? A proof either way settles Conjecture 7 in its first infinite-unit case.
2. F_q[t] (finite units, but SL_2(F_q[t]) is not finitely generated).
3. Imaginary quadratic O_K of class number > 1, where factorisations need a Steinitz class.
4. Local rings with residue field of size 2 to 7, e.g. ℤ_(2), ℤ_(3), ℤ_(5), ℤ_(7).

## Credits

Shitov; Bhargava–Burungale; Koymans–Pagano (arXiv 2412.01768); Lohrey–Zetzsche; Diekert–Elder; Wise; Margulis; Matiyasevich. The field gadgets are those of the rank-two field reduction in this collection.
