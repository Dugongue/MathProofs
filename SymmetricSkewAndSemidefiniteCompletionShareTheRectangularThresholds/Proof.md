# Proofs

Status: informal, not independently audited.

R is ℤ, ℚ, ℝ or more generally a PID or a field. A partial matrix has prescribed entries at some positions and blanks elsewhere. "Rank ≤ r" for a matrix over a domain means rank ≤ r over the fraction field. Over a PID such a matrix factors as PQᵀ with inner dimension r and entries in R: the saturation of its row lattice is free of rank ≤ r (FixedObjectUniversalityForDecisionProblems, §5.3(b)).

## 1. Symmetrisation

For a partial I × J matrix C, let **Sym(C)** be the partial symmetric matrix on I ⊔ J with C on the (I, J) block, Cᵀ on the (J, I) block, and every entry of the (I, I) and (J, J) blocks blank, diagonal included. Let **Skew(C)** be the same with −Cᵀ on the (J, I) block.

**Theorem 1.** For every r ≥ 1 the following are equivalent:
(a) C has a completion of rank ≤ r over R;
(b) Sym(C) has a symmetric completion of rank ≤ r over R;
(c) Sym(C) has a completion of the form VVᵀ with V ∈ R^{(I⊔J)×r}.
If R ⊆ ℝ, then (d) Sym(C) has a positive semidefinite completion of rank ≤ r over R is also equivalent.

*Proof.* (c) ⇒ (b), and (c) ⇒ (d) when R ⊆ ℝ: VVᵀ is symmetric and PSD of rank ≤ r. (b) ⇒ (a) and (d) ⇒ (a): the (I, J) block of a completion is a completion of C, and a submatrix has rank at most that of the matrix. (a) ⇒ (c): write the completion as C′ = PQᵀ with P ∈ R^{I×r}, Q ∈ R^{J×r}. Put V = [P; Q]. Then VVᵀ = [[PPᵀ, PQᵀ], [QPᵀ, QQᵀ]], whose off-diagonal blocks are C′ and C′ᵀ. ∎

**Theorem 2.** For every r ≥ 1, C has a completion of rank ≤ 2r over R iff Skew(C) has a skew-symmetric completion of rank ≤ 2r over R.

*Proof.* (⇐) as before. (⇒) Write C′ = PQᵀ with inner dimension 2r, and let J_{2r} be the standard alternating matrix, with J⁻¹ = −J integral. Put X = [P; Q(J⁻¹)ᵀ], so that the rows of the J-block are y_j = J⁻¹q_j. Then XJXᵀ is skew. Its (I, J) block is p_iᵀ J J⁻¹ q_j = p_i·q_j = C′_ij, and its rank is ≤ 2r. ∎

Both constructions use no field operations, so they work over ℤ and over every PID.

## 2. Consequences over ℤ

**Corollary 3 (rank ≥ 3, one fixed pattern).** Let M(e, n) be the fixed partial integer matrix of FixedObjectUniversalityForDecisionProblems, Thm 4.3: integer rank-3 completable iff n ∈ W_e. Then Sym(M(e, n)) has a symmetric (equivalently PSD, equivalently Gram-in-ℤ³) integer completion of rank ≤ 3 iff n ∈ W_e. For every r ≥ 3 the same holds with M_r = [[M, 0], [0, I_{r−3}]], where the off-diagonal blocks are prescribed zeros. Every completion has the form [[M′, 0], [0, I]], of rank rank M′ + r − 3. So M_r is completable to rank ≤ r iff M is completable to rank ≤ 3. Likewise Skew(M₄(e, n)) is universal for skew rank ≤ 4. The marked entries e and n appear twice, in symmetric positions. Corollary 2.2 there (Rice and index sets) transfers verbatim, because the answer sets are literally equal.

*Proof.* Theorems 1 and 2 with R = ℤ. ∎

**Proposition 4 (symmetric rank 1).** Symmetric (and PSD) integer completion of rank ≤ 1 is decidable for arbitrary patterns, diagonal entries included.

*Proof.* A symmetric integer matrix of rank ≤ 1 is λvvᵀ with λ ∈ ℤ, v ∈ ℤ^N (any representation will do). It is PSD iff λ ≥ 0. If all prescribed entries are 0, the zero matrix completes. Otherwise fix a prescribed c_{i₀j₀} ≠ 0. Then λ | c_{i₀j₀}: finitely many λ. Let G⁺ be the graph on indices with an edge (or loop) for each prescribed nonzero entry. In a solution every vertex of G⁺ has v_i ≠ 0, and v_i | c_ij for each incident edge. Choose v at one vertex per component among divisors (finitely many). The value at a neighbour is then forced, v_j = c_ij/(λv_i), and must be an integer and consistent around cycles. Set v = 0 off G⁺. A prescribed zero entry between two vertices of G⁺ is unsatisfiable; every other prescribed zero holds. All checks are finite. ∎

**Proposition 5 (skew rank 2).** Skew integer completion of rank ≤ 2 is decidable for arbitrary patterns.

*Proof.* A skew integer matrix of rank ≤ 2 has the form XJ₂Xᵀ with X ∈ ℤ^{N×2}: by the skew normal form over ℤ it is P·diag(dJ₂, 0, …, 0)·Pᵀ with P ∈ GL_N(ℤ), and we take X to be the first two columns of P with the second multiplied by d. Its entries are det(x_i, x_j). So the problem is the one-family determinant system det(x_i, x_j) = c_ij, which is decidable by RankLawForIntegralBilinearForms, Thm 1.2 (the det form is unimodular binary). Prescribed nonzero diagonal entries make the instance unsatisfiable, and antisymmetric pairs must be consistent: checked syntactically. ∎

**Proposition 6 (prescribed diagonal).** If every diagonal entry of a partial integer matrix is prescribed, PSD completion of any rank ≤ r is decidable.

*Proof.* In a PSD completion, |m_ij| ≤ √(m_ii m_jj). So all blank entries range over a finite set, and rank and positive semidefiniteness are decidable for each candidate. ∎

## 3. Over ℚ and ℝ

**Corollary 7.** Over ℚ, let P(α, β) be the fixed rational rank-2 pattern of the GenericGadgets addendum of RankTwoRationalMatrixCompletionIsUndecidable: P(e+1, n+1) is rationally rank-≤ 2 completable iff n ∈ W_e. Then Sym(P(e+1, n+1)) has a symmetric (and a PSD, and a rational Gram VVᵀ with V of width 2) completion of rank ≤ 2 iff n ∈ W_e. Skew(P(e+1, n+1)) has a skew completion of rank ≤ 2 iff n ∈ W_e.

*Proof.* Theorems 1 and 2 with R = ℚ (and r = 1 in Theorem 2, so rank ≤ 2). ∎

**Corollary 8.** Over ℝ, symmetric and PSD rank-≤ 2 completion of integer partial matrices is ∃ℝ-complete. Membership: the instance is an existential sentence over ℝ. Hardness: the addendum gives a polynomial-time many-one reduction from POLY(ℝ) to rectangular COMPL_2(ℝ), and Sym is polynomial-time. ∎

## 4. Why the integer rank-2 symmetric cell is different (Remark for Result 9)

As in Proof §1, a symmetric integer matrix of rank ≤ 2 is USUᵀ with U ∈ ℤ^{N×2} and S ∈ Sym_2(ℤ). Here U is a basis of the saturated row lattice L and S = PᵀR for a right inverse R of the basis matrix. For bipartite patterns S plays no role (Theorem 1). With diagonal entries prescribed, a prescribed 2×2 principal block with nonzero determinant D₀ forces det S | D₀ up to a square, so S ranges over finitely many forms. The entries become u_iᵀSu_j = det(u_i, Gu_j) with G = J⁻¹S, det G = det S.

When |det S| = 1, G ∈ GL_2(ℤ) and the system is a twisted one-family determinant system. It is decidable by the method of RankLaw Thm 1.2, working in GL_2(ℤ). When |det S| = D > 1, writing u_j = c_jA_je₁ forces relations between A_j and the SL_2(ℤ)-part of GA_j. These are conjugation relations by elements of GL_2(ℚ) between congruence subgroups: the same structure as SL_2(ℤ[1/D]), whose Diophantine problem is open (RankTwoCompletionOverSIntegers, Thm 3.1). We do not resolve this cell.
