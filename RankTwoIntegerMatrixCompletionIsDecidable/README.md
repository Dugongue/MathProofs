# Integer matrix completion of rank at most two is decidable

Status: informal, not independently audited. Proved in full in `Proof.md` modulo one published theorem, now checked against the source (`Verification.md`, 2026-12-10): Diekert–Elder, arXiv 1701.03297, Thm 14.2 (Boolean formulas over equations and rational constraints in any f.g. virtually free group are decidable, with an EDT0L description of all solutions; decidability first due to Lohrey–Sénizergues and Dahmani–Guirardel). Systems are covered directly; inequations too, which gives exact rank 2 and nonvanishing constraints (Verification.md, Cor. V.1–V.2). Over ℚ the same problem is undecidable: RankTwoRationalMatrixCompletionIsUndecidable (sha 8e638fb).

## Main theorem

**Theorem A.** It is decidable whether a partial integer matrix has an integer completion of rank ≤ 2.

With Shitov's theorem (arXiv 1611.01559, Thm 7: rank-three completion over a commutative ring is equivalent to polynomial systems over it, so undecidable over ℤ) and the rank-1 algorithm and fixed-pattern construction of FixedObjectUniversalityForDecisionProblems (sha 4d86d3f, Thms 4.2, 4.3), the exact threshold is:

| rank bound | integer completion |
|---|---|
| 1 | decidable |
| 2 | **decidable (new)** |
| ≥ 3 | undecidable; one fixed pattern with two varying entries realises every c.e. set |

**Theorem B (one term versus two).** For the standard pairing on ℤ², systems in which each equation prescribes one pairing value are decidable, while systems with two or three pairing values per equation are universal. So in rank 2 the jump to universality is caused by allowing one linear relation between two pairing values; in rank 3 single values suffice.

## Method

An integer matrix of rank ≤ 2 factors through ℤ², so completion asks for vectors u_i, w_j ∈ ℤ² with prescribed determinants det(u_i, w_j). After guessing which vectors vanish and their contents (finitely many choices), primitive vectors are A e_1 with A ∈ SL_2(ℤ) and det(Ae_1, Be_1) = (A^{−1}B)_{21}. The set of X ∈ SL_2(ℤ) with prescribed lower-left entry is a finite union of double cosets of ⟨T⟩, a rational subset. So the problem becomes a system of equations with rational constraints over the virtually free group SL_2(ℤ), which is decidable.

## Corollaries

- **Rank-two lattices.** In the hyperbolic plane U (and every unimodular binary lattice), partial cross-Gram data with one value per condition are decidable; with linear combinations they are universal. In unimodular lattices of rank ≥ 3 already single values are universal.
- **Heisenberg group.** In H_3(ℤ), systems [x_i, y_j] = z^{c_ij} (one commutator per equation) are decidable; two commutators per equation are universal (CommutatorInterfaceForGroupEquations).
- **Answers an open question** stated in FixedObjectUniversalityForDecisionProblems (rank-2 completion over ℤ).

## Open questions

1. ~~Rank-2 completion over ℚ~~ — answered: undecidable (RankTwoRationalMatrixCompletionIsUndecidable, 8e638fb).
2. Complexity of Theorem A: PSPACE for unary entries, EXPSPACE from this route for binary entries (the NFA for L(d) has about |d| double cosets; see Verification.md §3). Is rank-2 integer completion NP-complete?
3. Rank-2 completion over rings of integers O_K ≠ ℤ (SL_2(O_K) is then not virtually free; Bianchi groups contain ℤ² cusp subgroups), and over ℤ[1/p] (SL_2(ℤ[1/p]) is an amalgam of SL_2(ℤ) with itself over a congruence subgroup).

## Credits

Shitov (arXiv 1611.01559); Diekert–Elder (arXiv 1701.03297); Lohrey–Sénizergues; Buss–Frandsen–Shallit (the minimum-rank completion question).
