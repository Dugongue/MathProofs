# Integer matrix completion of rank at most two is decidable: proof

Status: informal, not independently audited. Proved modulo one cited theorem, verified against the source on 2026-12-10 (see `Verification.md`): Diekert–Elder, arXiv 1701.03297, Thm 14.2 and Cor. 15.1 (SL(2,ℤ)), which decide Boolean formulas (in particular systems) of equations with rational constraints in f.g. virtually free groups; decidability first due to Lohrey–Sénizergues and Dahmani–Guirardel.

## 0. Statements

A *partial integer matrix* is M ∈ (ℤ ∪ {∗})^{m×n}; a *completion* replaces each ∗ by an integer.

**Theorem A.** There is an algorithm that decides, for a partial integer matrix M, whether M has an integer completion of rank ≤ 2.

Together with known results this gives the exact threshold:

| rank bound r | integer completion of rank ≤ r |
|---|---|
| 1 | decidable (FixedObjectUniversalityForDecisionProblems, sha 4d86d3f, Thm 4.2) |
| 2 | **decidable (Theorem A)** |
| ≥ 3 | undecidable (Shitov, arXiv 1611.01559, Thm 7, for r = 3); one fixed pattern with two varying entries realises every c.e. set (op. cit., Thm 4.3, for every r ≥ 3, by pinning the extra coordinates) |

**Theorem B (one-term versus multi-term).** For the standard pairing on ℤ², systems of *one-term* equations B(u_i, v_j) = c_ij are decidable, while systems of *two- or three-term* equations Σ a B(u_i, v_j) = c are undecidable, already with one fixed pattern (op. cit., Thm 1.2, which works for every r ≥ 1).

So for integral pairings of rank 2 the jump from decidable to universal is caused by allowing a single linear relation between two pairing values; for rank 3 a single pairing value per equation is enough.

## 1. Reduction to determinant systems

### Lemma 1.1
An integer m × n matrix N of rank ≤ r factors as N = UWᵀ with U ∈ ℤ^{m×r}, W ∈ ℤ^{n×r}.

*Proof.* The rows of N span a subgroup of ℤ^n of rank ρ ≤ r; its saturation (ℚ-span ∩ ℤ^n) is a direct summand, free of rank ρ, with basis matrix Q ∈ ℤ^{ρ×n}. Every row of N is an integral combination of the rows of Q, so N = PQ with P integral. Pad P with zero columns and Q with zero rows to inner dimension r. ∎

So M has an integer completion of rank ≤ 2 iff there are u_1, …, u_m, w′_1, …, w′_n ∈ ℤ² with u_i · w′_j = M_ij for every prescribed entry. Since det(x, z) = x₁z₂ − x₂z₁ = x · (Rz) with R = (0 1; −1 0) ∈ SL_2(ℤ), we have x · y = det(x, R^{−1}y). Put w_j = R^{−1}w′_j; then the condition reads

  det(u_i, w_j) = c_ij  for (i, j) ∈ E,   (∗)

where E is the set of prescribed positions and c_ij = M_ij. Since w′ ↦ R^{−1}w′ is a bijection of ℤ², Theorem A is equivalent to the decidability of systems (∗).

## 2. Reduction to SL_2(ℤ) with rational constraints

Let T = (1 1; 0 1), e_1 = (1, 0)ᵀ. A vector x ∈ ℤ² is *primitive* if gcd of its coordinates is 1. Every primitive x is A e_1 for some A ∈ SL_2(ℤ) (complete x to a basis with determinant 1), and A e_1 = A′e_1 iff A^{−1}A′ ∈ {T^k : k ∈ ℤ}.

### Lemma 2.1
For A, B ∈ SL_2(ℤ), det(Ae_1, Be_1) = (A^{−1}B)_{21}.

*Proof.* det(Ae_1, Be_1) = det A · det(e_1, A^{−1}Be_1) = det(e_1, X e_1) with X = A^{−1}B, and det(e_1, (X_11, X_21)ᵀ) = X_21. ∎

### Lemma 2.2
For d ∈ ℤ, L(d) = {X ∈ SL_2(ℤ) : X_21 = d} is a rational subset of SL_2(ℤ), computable from d.

*Proof.* Left multiplication by T^k keeps the second row; right multiplication by T^l keeps the first column. Hence L(d) is a union of double cosets ⟨T⟩X⟨T⟩.
- d = 0: X = (a b; 0 e) with ae = 1, so X = ±T^b, and L(0) = ⟨T⟩ ∪ (−1)⟨T⟩.
- d ≠ 0: X = (a b; d e) with ae − bd = 1, so ae ≡ 1 (mod d). T^k X T^l = (a + kd, ∗; d, e + ld), with ∗ determined by the determinant. So two elements of L(d) with the same residues (a mod d, e mod d) lie in the same double coset, and L(d) is the finite union over residue pairs (a_0, e_0) with a_0e_0 ≡ 1 (mod |d|) of ⟨T⟩X_{a_0,e_0}⟨T⟩, X_{a_0,e_0} any representative (b = (a_0e_0 − 1)/d).
Each double coset is a product of rational sets, hence rational; finite unions of rational sets are rational. ∎

### Proposition 2.3
A system (∗) is solvable iff, for one of finitely many computable *guesses*, a system of equations with rational constraints over SL_2(ℤ) is solvable.

*Proof.* Let the unknowns be the vectors u_i, w_j.

Guess 1 (zero vectors). Guess the set Z of unknowns equal to 0. Reject the guess if some equation with c_ij ≠ 0 involves an unknown in Z; delete the equations involving Z (they read 0 = 0). All remaining unknowns are nonzero.

Guess 2 (contents). Write each remaining unknown as x = g·x̃ with g ≥ 1 and x̃ primitive. If x occurs in an equation with c ≠ 0, then g | c; guess g among the divisors. If x occurs only in equations with c = 0, the scale is irrelevant (det(gx̃, y) = 0 iff det(x̃, y) = 0) and we put g = 1. For a guess, every remaining equation becomes det(ũ_i, w̃_j) = d_ij with d_ij = c_ij/(g_i h_j); reject the guess if some d_ij is not an integer.

Matrix form. Write ũ_i = A_i e_1, w̃_j = B_j e_1 with unknowns A_i, B_j ∈ SL_2(ℤ). By Lemma 2.1 the equations become A_i^{−1}B_j ∈ L(d_ij). Introduce unknowns X_ij with the equations A_i X_ij B_j^{−1} = 1 and the rational constraints X_ij ∈ L(d_ij) (Lemma 2.2). Conversely, any solution (A, B, X) gives primitive vectors A_i e_1, B_j e_1 satisfying the reduced equations, and multiplying back by the guessed contents gives a solution of (∗).

There are finitely many guesses, all computable from (∗). ∎

### Proof of Theorem A
SL_2(ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6 is finitely generated and virtually free. Systems of equations with rational constraints over finitely generated virtually free groups are decidable: Diekert and Elder (arXiv 1701.03297) give an effective (PSPACE) description of the solution sets of such equations as EDT0L languages, whose emptiness is decidable; decidability was obtained independently by Lohrey and Sénizergues through their transfer results for amalgamated products over finite groups. Apply this to each guess of Proposition 2.3, and §1. ∎

### Proof of Theorem B
One-term systems for the standard pairing on ℤ² are exactly the systems of §1, decidable by Theorem A. The multi-term statement is Theorem 1.2 of FixedObjectUniversalityForDecisionProblems (r ≥ 1: frame, carriers u_z = zε_1, gadgets with at most three terms). ∎

## 3. Consequences

### Corollary 3.1 (rank-two lattices)
For every unimodular binary integral lattice (the hyperbolic plane U, the form x₁y₁ + x₂y₂, or the alternating form det), the cross-Gram realisation problem "are there x_i, y_j with ⟨x_i, y_j⟩ = c_ij on a prescribed set of pairs" is decidable; with linear combinations of pairings allowed it is universal. For rank ≥ 3 unimodular lattices already the one-term problem is universal.

*Proof.* Substitute y ↦ Gy as in §1 to reach the standard pairing; Theorems A, B and op. cit. Thm 4.3. ∎

### Corollary 3.2 (Heisenberg group, single commutator values)
In H_3(ℤ), systems of equations of the form [x_i, y_j] = z^{c_ij} (one commutator per equation) are decidable; systems with two commutators per equation are universal (CommutatorInterfaceForGroupEquations, Thm 1.2).

*Proof.* [x, y] = z^{det(x̄, ȳ)} and every class of H_3(ℤ)/⟨z⟩ ≅ ℤ² lifts; apply Theorem A to the det system. ∎

### Remark 3.3 (rational completion)
Over ℚ, rank-3 completion is undecidable with a fixed pattern (op. cit. §5.4, via Bhargava–Burungale). Rank-2 completion over ℚ is not covered by Theorem A: the reduction uses SL_2(ℤ), and GL_2(ℚ) is not virtually free. It is open here. [Update 2026-12-10: answered negatively — rank-2 completion over ℚ is undecidable, RankTwoRationalMatrixCompletionIsUndecidable, sha 8e638fb.]

## 4. Why the threshold is at three

For rank 2, a pairing value det(u, w) of two vectors in the plane is determined by the relative position of two points of ℙ¹(ℚ) together with two contents, and the configuration space of such pairs is a homogeneous space of the virtually free group SL_2(ℤ); prescribed values are rational constraints there. For rank 3, the pairing of a point and a line of ℙ²(ℚ) (with contents) admits the carrier construction of op. cit. Thm 4.3, which uses one free coordinate on each side and a third coordinate pinned to 1 to turn pairings into additions; there is no room for this in rank 2, where any equation between two vectors each with a free coordinate either is a pin or involves a product.
