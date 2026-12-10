# Tensor completion of rank two is undecidable over the integers

Status: informal, not independently audited. Proofs in `Proof.md`. External inputs: Matiyasevich (MRDP); for other rings, Bhargava–Burungale (arXiv 2611.16130) and Koymans–Pagano (arXiv 2412.01768). Otherwise the proof is self-contained and elementary.

## Why a mathematician outside logic should care

Completing a partially observed table to low rank is decidable over the integers at rank two: it is NP-complete (ManinAIFrontiers/completion). The same question for a partially observed three-way array, as used in signal processing, chemometrics and psychometrics, is already undecidable at rank two. Over the integers, then, the first undecidable rank depends on the *order* of the array: it is 3 for matrices and 2 for 3-tensors. The proof isolates why. An entry of a rank-two matrix is a bilinear form in two unknown vectors, and no gadget can copy an unknown from one side to the other. A third mode supplies exactly that copy.

## Main results

A *partial 3-tensor* over a ring R is T ∈ (ℤ ∪ {∗})^{I×J×K}. It has an *R-completion of rank ≤ 2* if there are a, a′ ∈ R^I, b, b′ ∈ R^J and c, c′ ∈ R^K with

  T_ijk = a_i b_j c_k + a′_i b′_j c′_k  at every specified position.

TCOMPL_2(R) is this decision problem. POLY(R) is solvability of polynomial systems with integer coefficients in R.

**Theorem 1.** For every integral domain R, TCOMPL_2(R) and POLY(R) are polynomial-time many-one equivalent. The hard instances use specified entries in {−1, 0, 1} and contain a specified 2×2×2 diagonal block, so every completion has rank exactly 2.

**Corollary 2 (integers).** Rank-≤ 2 completion of partial integer 3-tensors over ℤ is undecidable and c.e.-complete. The same holds for integer completions of rational rank ≤ 2: with the anchor block, both notions coincide.

**Corollary 3 (one fixed tensor).** There is one fixed partial integer 3-tensor P(n), with one entry equal to the parameter n and all other specified entries in {−1, 0, 1}, such that {n ∈ ℕ : P(n) has a rank-≤ 2 integer completion} is c.e.-complete.

**Corollary 4 (other rings).** TCOMPL_2 is undecidable over ℚ and over every infinite finitely generated integral domain (Koymans–Pagano). It is ∃ℝ-complete over ℝ and NP-complete over every finite field.

**Theorem 5 (rank one).** Rank-≤ 1 completion of partial 3-tensors is decidable over ℤ and over ℚ.

**Corollary 6 (the order-dependent threshold).**

| object over ℤ | rank 1 | rank 2 | rank 3 |
|---|---|---|---|
| matrices | P | NP-complete (ManinAIFrontiers/completion) | undecidable (Shitov) |
| 3-tensors | decidable (Thm 5) | **undecidable (Thm 1)** | undecidable |
| d-tensors, d ≥ 3 | decidable | **undecidable** (pad with a mode, Remark 2.4) | undecidable |

Over ℚ the two rows agree: rank 2 is the first undecidable rank for matrices (RankTwoRationalMatrixCompletionIsUndecidable) and for tensors. So the order of the array matters only over rings with few units.

## Prior art

| Known | Relation |
|---|---|
| Shitov, arXiv 1611.01559 and 2107.0049 (Thm 3.3, Cor 6.10, Cor 2.6): rank-3 matrix completion ≡ POLY over any commutative ring; tensor rank over ℤ undecidable | There the rank bound grows with the instance, or the tensor is fully specified. Here the rank is fixed at 2 and the tensor is partial. A concise fully specified rank-2 tensor has a unique decomposition up to scaling (Kruskal), so the blanks are what carry the arithmetic |
| Derksen; Shitov Lemma 3.2 (completion ↔ tensor rank) | different direction: matrix completion is encoded in the rank of a full tensor |
| ManinAIFrontiers/completion (matrix rank 2 over ℤ is NP-complete) | the contrast in Corollary 6 |
| J. Robinson: addition is existentially definable from multiplication and successor in a domain | used for the addition gates |

A search of the two Shitov papers for "incomplete tensor", "partial tensor" and "tensor completion" found no fixed-rank statement. Priority otherwise unchecked.

## Open questions

1. Border rank ≤ 2 completion of partial integer 3-tensors (the closure of the rank-≤ 2 locus adds the tangential tensors).
2. Symmetric rank-2 completion of partial symmetric integer 3-tensors (one factor set, three times).
3. The smallest universal fixed tensor (sizes |I|, |J|, |K| and the number of specified entries) for Corollary 3.
4. Complexity of rank-1 completion over ℤ (NP?).

## Credits

Shitov; Matiyasevich, Davis, Putnam, J. Robinson; Bhargava–Burungale; Koymans–Pagano; Kruskal, for uniqueness of tensor decompositions, of which the anchor lemma is the 2×2×2 case.
