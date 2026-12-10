# Corrections to RankTwoIntegerMatrixCompletionIsDecidable: proofs

Status: informal, not independently audited.

Notation. T = (1 1; 0 1), e_1 = (1,0)ᵀ, R = (0 1; −1 0), so that x·y = det(x, R^{−1}y). For d ∈ ℤ put L(d) = {X ∈ SL_2(ℤ) : X_21 = d}. "Rational subset" means the image in the group of a regular language over a finite generating set. External inputs, all opened:
- **[DE]** Diekert–Elder, arXiv 1701.03297. Theorem 14.2: for a fixed f.g. virtually free group G there is an algorithm deciding satisfiability of Boolean formulas (§13.3) whose atoms are equations between words or exponential expressions in variables and constants, and constraints X ∈ L(A) for NFAs A over G. Corollary 15.1: the same for SL(2, ℤ) with matrix constants in binary, in NSPACE polynomial in the binary size.
- **[LZ]** Lohrey–Zetzsche, arXiv 1509.05957. §3: exponent equations v_0 u_1^{x_1} v_1 ⋯ u_n^{x_n} v_n = 1 with not necessarily distinct variables over ℕ. Theorem 18: solvability of compressed exponent equations is in NP for every virtually special group.

## 1. Audit of Theorem A, step by step

**1.1 Factorisation (Lemma 1.1).** Correct. The row lattice of an integer matrix N of rank ρ has a saturation that is a direct summand of ℤ^n, free of rank ρ. Its basis matrix Q gives N = PQ with P integral. Rank is measured over ℚ.

**1.2 Rotation.** det(x, z) = x₁z₂ − x₂z₁ = x·(Rz). Hence x·y = det(x, R^{−1}y), and y ↦ R^{−1}y is a bijection of ℤ². Correct.

**1.3 Primitive vectors.** A primitive x ∈ ℤ² is the first column of some A ∈ SL_2(ℤ) (Bézout). Ae_1 = A′e_1 iff A^{−1}A′ fixes e_1. A determinant-one matrix with first column e_1 is (1 t; 0 1) = T^t. So the stabiliser is ⟨T⟩. Correct.

**1.4 Lemma 2.1.** det(Ae_1, Be_1) = det(A) det(e_1, A^{−1}Be_1) = (A^{−1}B)_21. Correct.

**1.5 Lemma 2.2, d = 0.** X = (a b; 0 e) with ae = 1 forces a = e = ±1. So X = T^b or X = −T^{−b}, and L(0) = ⟨T⟩ ∪ (−1)⟨T⟩. Correct.

**1.6 Lemma 2.2, d ≠ 0.** Put X = (a b; d e). Then

T^k X T^l = (a + kd, b + ke + l(a + kd); d, e + ld).

Given X′ = (a′ b′; d e′) ∈ L(d) with a′ ≡ a mod d, choose k with a + kd = a′. From ae − bd = 1 we get ae ≡ 1 mod d, so e ≡ a^{−1} and e′ ≡ a′^{−1} ≡ e mod d. Choose l with e + ld = e′. The two matrices then share their first column and their second row. Since d ≠ 0, the determinant condition fixes the remaining entry. So X′ = T^k X T^l. The double cosets ⟨T⟩X⟨T⟩ in L(d) are therefore indexed by the residues a mod |d| with gcd(a, d) = 1. There are φ(|d|) of them, and one when d = ±1. The audited text indexes them by pairs (a_0, e_0) with a_0e_0 ≡ 1. That is the same set, written redundantly. Each double coset is the product of the rational sets ⟨T⟩, {X}, ⟨T⟩, so it is rational. Correct.

**1.7 Proposition 2.3 (guesses).** Steps:
- *Zero vectors.* Guess the set Z of zero unknowns. Reject the guess if an equation with c ≠ 0 meets Z. Equations meeting Z with c = 0 hold automatically. Correct.
- *Contents.* A nonzero unknown x = g x̃ with g ≥ 1 and x̃ primitive (the sign lives in x̃). If x is in an equation with c ≠ 0, then g divides c. So g divides the gcd of all nonzero values at x, which leaves finitely many choices. If x is only in equations with c = 0, then det(gx̃, y) = 0 iff det(x̃, y) = 0, and g = 1 may be taken. Reduced values d_ij = c_ij / (g_i h_j); reject non-integers. Correct.
- *Group form.* ũ_i = A_i e_1, w̃_j = B_j e_1, with new variables X_ij, equations A_i X_ij B_j^{−1} = 1 and constraints X_ij ∈ L(d_ij). Conversely every solution gives vectors satisfying the system. Correct.

**1.8 Use of [DE].** The input is a conjunction of equations with constants and rational constraints over the fixed group SL_2(ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6. This is a special case of the Boolean formulas of [DE] §13.3, where constraints are NFAs over the group (§13.1). Theorem 14.2 applies. The audited package's "Verification.md" §1 is correct.

**1.9 Verification Corollaries V.1 (exact rank 2) and V.2 (nonvanishing, ≠ c).** Checked. V.1: rank N = 2 iff some det(u_i, u_k) ≠ 0 and some det(w_j, w_l) ≠ 0, which are negated constraints Y ∉ L(0). V.2: for "entry ≠ c" with c ≠ 0, an unknown occurring only in such conditions can be given a content larger than every |c| it meets. Then g h ∤ c, and every such condition holds automatically. Correct.

**1.10 Verification §3 (complexity) — incorrect.** It claims that with binary entries this route needs EXPSPACE because L(d) has φ(|d|) double cosets. Instead, guess the residue a for each edge and let A_{a,d} ∈ SL_2(ℤ) be the matrix with first column (a, d)ᵀ obtained by extended Euclid. It has polynomially many bits. Impose X_ij = Y_ij A_{a,d} Z_ij with Y_ij, Z_ij ∈ ⟨T⟩, a rational constraint of constant size. The formula then has polynomial binary size, so each guess is in PSPACE by [DE] Cor 15.1. The guesses can be enumerated with counters in polynomial space. So the whole procedure is in PSPACE. The sharper NP bound, and NP-hardness, are in the public package ManinAIFrontiers/completion (files PROOF.md, BinaryEncodedLabels.md). There the vertex variables are removed along a spanning tree, the loop conditions are joined into one compressed exponent equation in SL_2(ℤ) ∗ ⟨z⟩, and [LZ] Theorem 18 is applied.

**1.11 Priority.** ManinAIFrontiers/completion states and proves: rank-2 integer completion is NP-complete; NP-hard for {0,1} observations with an identity anchor, planar observation graph, row degree ≤ 4 and column degree ≤ 2; polynomial at row degree ≤ 3. Its §2 is the argument of Theorem A. So Theorem A is prior art, and the audited package should cite it.

## 2. The conflict with the field reduction (Theorem 2)

The field reduction takes an existential sentence over a field F with |F| ≥ 8 to a partial matrix with entries in {0,1} and a pinned I_2. It normalises the anchor rows and columns to the standard basis. Then:

(a) every original value x is split as x = x⁺ − x⁻ with x⁺, x⁻ ≠ 0, and addition and multiplication become equalities between sums of at most three nonzero summands, built from a nonzero shift s;

(b) for each label x there is a row R_x = (x, 1) and a column U_x = (u, 0) with R_x·U_x = 1, and further vectors D_x, V_x, K_x, Q_x, L_x, P_x that force V_x = (0, x^{−1}), Q_x = (0, x^{−1}), P_x = (x^{−1}, 0);

(c) a coordinate of a fresh row is set equal to x by prescribing its pairing with U_x or V_x to be 1. A coordinate of a fresh column uses P_x or Q_x;

(d) xy = z is the entry (x, z)·(y, −1) = 0. x + y = z is uz = x, vz = y and (u, v)·(1, 1) = 1.

**Theorem 2.** Let R be a commutative ring. The anchor normalisation is valid over R. The gadget (b) has a solution iff x ∈ R^×, and then all its auxiliary coordinates are uniquely determined. Consequently, over ℤ every instance produced by the reduction has only completions whose factor coordinates lie in {0, ±1}. Its solvability is a finite check, consistent with Theorem A.

*Proof.* Normalisation. Suppose the anchor rows a_1, a_2 and columns c_1, c_2 satisfy [a_1; a_2][c_1 c_2] = I_2. Then A = [a_1; a_2] ∈ GL_2(R) with inverse [c_1 c_2]. Replacing every row u by uA^{−1} and every column w by Aw preserves all pairings and makes the anchors standard. The gadget: R_x·U_x = xu = 1 holds iff x is a unit with u = x^{−1}. The remaining forced values are x and x^{−1}, as in the field case, since each forcing step solves a linear equation with a unit coefficient. Over ℤ, R^× = {±1}. Every label is ±1, every auxiliary coordinate is 0 or ±1, and every fresh coordinate is forced to a label. So the factors, hence the completions, range over a finite set. ∎

The reduction is therefore correct over every field with at least eight elements, and its single use of division is in (b). With Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130), rank-2 completion over ℚ is undecidable. This is published in this collection as RankTwoRationalMatrixCompletionIsUndecidable (characteristic ≠ 2, with a different proof) and RankTwoGeometricUniversality (entries {0,1}, at the level of schemes). The latter says "conditional on H10(ℚ)", and that hypothesis is now a theorem.

## 3. All integral binary forms, cross-Gram (Theorem 3)

**Lemma 3.1.** A subgroup of finite index in SL_2(ℤ), and each of its cosets, is a rational subset, and an NFA for it is computable from a finite description.

*Proof.* The Schreier coset graph of a finite-index subgroup H, over a finite generating set, is a finite automaton accepting exactly the words representing elements of H. A coset gH is the concatenation of {g} with H. ∎

**Theorem 3.** Let B ∈ M_2(ℤ) with det B = ±N ≠ 0. Solvability of {x_iᵀ B y_j = c_ij : (i, j) ∈ E} with x_i, y_j ∈ ℤ² is decidable.

*Proof.* We have xᵀBy = det(x, M y) with M = R^{−1}B. Put w = My. The map y ↦ My is a bijection from ℤ² onto the lattice Λ = Mℤ², which has index N and contains Nℤ². So the system is det(u_i, w_j) = c_ij with the extra condition w_j ∈ Λ. Make the guesses of 1.7. Two cases remain.
- If w_j occurs in an equation with c ≠ 0, its content h_j is bounded. Then h_j B_j e_1 ∈ Λ depends only on B_j mod N, that is, on the coset of B_j modulo the principal congruence subgroup Γ(N). Guess the coset. This is a rational constraint by Lemma 3.1, added to the [DE] formula.
- If w_j occurs only in equations with c = 0, give it content N. Then w_j ∈ Nℤ² ⊆ Λ automatically, and the zero conditions do not depend on the content.

Apply [DE] Theorem 14.2. ∎

**Corollary 3.2.** Let β : ℤ^p × ℤ^q → ℤ be bilinear with Gram matrix G of rank 2. Then one-term systems β(x_i, y_j) = c_ij are decidable.

*Proof.* By 1.1, G = P Qᵀ with P ∈ ℤ^{p×2} and Q ∈ ℤ^{q×2} of rank 2. Then β(x, y) = (Pᵀx)·(Qᵀy). The images L_1 = Pᵀℤ^p and L_2 = Qᵀℤ^q are lattices of finite index in ℤ². So the system is x′_i·y′_j = c_ij with x′_i ∈ L_1 and y′_j ∈ L_2, and the conditions of finite index are handled on both sides as in Theorem 3. ∎

## 4. Same-set Gram data for unimodular forms (Theorem 4)

**Theorem 4.** For B ∈ GL_2(ℤ), solvability of {x_iᵀ B x_k = c_ik : {i, k} ∈ E}, where E is any graph with loops allowed and x_i ∈ ℤ², is decidable.

*Proof.* Again xᵀBy = det(x, My) with M = R^{−1}B ∈ GL_2(ℤ). Work in the f.g. virtually free group GL_2(ℤ). Guess zero vectors and contents as in 1.7. A loop x_iᵀBx_i = c gives g_i² | c. Write x̃_i = A_i e_1 with A_i constrained to the index-2 subgroup SL_2(ℤ), which is rational.
- If det M = 1, the condition is A_i^{−1} M A_k ∈ L(d_ik).
- If det M = −1, write M = M_0 J with J = diag(1, −1) and det M_0 = 1. Since Je_1 = e_1, we have M A_k e_1 = M_0 (J A_k J) e_1. With J A_k J ∈ SL_2(ℤ), the determinant is (A_i^{−1} M_0 J A_k J)_21. The condition is the equation X = A_i^{−1} M_0 J A_k J in GL_2(ℤ) with the constraint X ∈ L(d_ik).

Both are [DE] formulas over GL_2(ℤ). ∎

**Why the non-unimodular same-set case is different.** If |det M| = N > 1, write the Smith form M = P D Q with P, Q ∈ SL_2(ℤ) (after signs) and D = diag(d_1, d_2), D ≠ ±I. The condition needs D Q A_k e_1, and A ↦ D A D^{−1} is defined only on the congruence subgroup SL_2(ℤ) ∩ D^{−1}SL_2(ℤ)D. Encoding it requires the HNN extension of SL_2(ℤ) along that partial conjugation. For D = diag(1, n) this is the group shape of SL_2(ℤ[1/n]), which is not virtually free and for which no equation algorithm is known to us. In the cross-Gram case the vector and its image under M are different unknowns, which is why Theorem 3 needs only a congruence condition.
