# Retractions settle the polynomial-ring cells

Status: informal, not independently audited. Elementary.

## Why a mathematician outside logic should care

Whether a partially observed table over a polynomial ring can be completed depends on which numbers are allowed in the observed entries. If the observations are ordinary integers, the setting t = 0 maps every solution over the polynomial ring to a solution over the base ring. Polynomial rings then behave exactly like their base: the integers or a finite field. This is a one-line observation. It settles two cells that a previous round listed as open, and it corrects a claimed undecidability.

## Results

**Theorem 1.1 (retraction principle).** If ρ : R → k retracts R onto a subring k, every polynomial system with coefficients in k is solvable in R iff it is solvable in k. In particular every completion problem and every multi-term bilinear system with data in k has the same answer over R and over k.

**Corollary 2.1.** With integer data, ℤ[t_1, …, t_m] has exactly the phase diagram of ℤ. Rank-2 completion over ℤ[t] is NP-complete, which settles the cell listed as "open, predicted decidable". Rank 3 and two-term systems are universal, and 3-tensor rank 2 is universal.

**Corollary 2.2 + Correction.** With integer data, every completion and bilinear problem over F_q[t_1, …, t_m] is equivalent to the same problem over F_q, so it is NP at every rank and every number of terms, and NP-complete from rank 2. This settles the cell "F_q[t] rank 2 open". It also corrects the round-1 tables that list F_q[t] as undecidable at rank 3 and with two terms (the units package phase table, ThreeMechanismsPhaseDiagram §0, SharpThresholdLawIndex §2a). Shitov's equivalence COMPL_3 ≡ POLY is right, but POLY with integer coefficients over F_q[t] is decidable. Undecidability of H10 for F_q[t] needs t as a constant.

**Corollary 2.3.** With t named as a constant, rank 3 over F_q[t] and over ℤ[t] is universal (Shitov and Pheidas–Videla, the latter cited by name), and rank 2 is a genuine open cell.

**Proposition 3.1 (test of the unified law).** The decidability of an interface depends on its constants: the same ring and map can be NP at every rank with one choice of constants, and universal from rank 3 with another. A unified law must be stated for an interface *with* its named parameters (Myasnikov–Sohrabi's D_C(A)). Laws phrased through SL_2(R) alone fail this test: SL_2(F_q[t]) is not finitely generated and SL_2(ℤ[t]) is not virtually free, yet both cells are NP-complete.

## Updated cells (rank-2 completion, integer data)

| ring | before | now |
|---|---|---|
| ℤ[t] | open (predicted decidable) | **NP-complete** |
| F_q[t] | open (predicted decidable) | **NP-complete** |
| F_q[t], rank ≥ 3 or two terms | "undecidable" | **NP-complete** (correction) |
| F_q[t] or ℤ[t] with t named, rank 2 | not distinguished | **open** |

## Credits

Shitov (rank-three completion, arXiv 1611.01559, Thm 7); Pheidas, Videla (H10 for F_q[t] with t, cited by name); Myasnikov–Sohrabi (Diophantine problems with a chosen set of constants).
