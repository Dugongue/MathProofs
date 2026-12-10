# Rank-two completion over ℤ[1/p] and rings of integers: a reduction and a barrier

Status: informal, not independently audited. Theorems 1.2, 2.2, 3.1 and Corollary 2.3 are proved in full in `Proof.md`. The decidability of rank-2 completion over ℤ[1/p], and over rings of integers with infinite unit group, is **open** (Question 4.1). Partial result plus barrier.

## Context

Rank-≤ 2 matrix completion is decidable over ℤ (RankTwoIntegerMatrixCompletionIsDecidable, sha 8f376ca) but as hard as polynomial systems over every field of characteristic ≠ 2, hence undecidable over ℚ (RankTwoRationalMatrixCompletionIsUndecidable, sha 8e638fb). This package locates the split between ℤ and ℚ.

## Results

**Lemma 1.2 (bounded determinants).** Over every PID R with finite residue rings, in every rank-2 completion the scales and the primitive determinants divide the prescribed entries. They are bounded up to units. Over a field they are free. This is the structural reason the ring and field cases differ.

**Theorem 2.2.** For such R of characteristic ≠ 2, rank-2 completion over R reduces (disjunctive truth-table) to the Diophantine problem of SL_2(R) with constants. Only plain equations are used: the unipotent group is a centraliser, the Borel subgroup a normaliser, and {g : g₂₁ = d} a finite union of double cosets.

**Corollary 2.3.** A second proof that integer rank-2 completion is decidable. It goes through plain equations in SL_2(ℤ), decided by Diekert–Elder (arXiv 1701.03297), with no rational constraints.

**Theorem 3.1 (barrier).** D(BS(1, p²)) reduces to D(SL_2(ℤ[1/p])). For real quadratic O_K of class number one, the Diophantine problem of the Sol lattice O_K ⋊_{ε²} ℤ reduces to D(SL_2(O_K)). The Borel subgroups are exactly these groups. The Diophantine problem of BS(1, k) is open: the decidability claim was withdrawn by Kharlampovich–Miasnikov, arXiv 2502.09442. So the SL_2 route to ℤ[1/p] runs into an open metabelian problem.

**Question 4.2 (unit-rank dichotomy).** For rings of S-integers of class number one, is rank-2 completion decidable iff the unit group is finite? Proved for ℤ. For imaginary quadratic O_K it is decidable modulo an extension of Dahmani's theorem (arXiv math/0505345, torsion-free relatively hyperbolic groups) to groups with torsion. For infinite unit groups the problem sits at the BS(1, p²) / Sol frontier.

## Why it matters

The step from ℤ to ℚ, where low-rank completion goes from decidable to undecidable, passes through rings with infinitely many units. There completion expresses S-unit relations with linear exponent bookkeeping, the same shape as equations in BS(1, p). This ties a question about matrix completion to an open problem in combinatorial group theory.

## Corollary table

| Prior result | Here |
|---|---|
| 8f376ca (ℤ rank 2 decidable via rational constraints in SL_2(ℤ)) | Corollary 2.3: plain equations suffice |
| 8e638fb (fields: rank 2 ≡ polynomial systems) | Lemma 1.2 explains the difference: bounded versus free scales |
| Kharlampovich–Miasnikov 2502.09442 (BS(1, k) Diophantine problem open) | Theorem 3.1: it is a sub-problem of D(SL_2(ℤ[1/p])) |
| Dahmani math/0505345 (torsion-free relatively hyperbolic, virtually abelian parabolics) | Conditional route for imaginary quadratic O_K |

## Credits

Diekert–Elder (arXiv 1701.03297); Dahmani (arXiv math/0505345); Kharlampovich–Miasnikov (arXiv 2502.09442).
