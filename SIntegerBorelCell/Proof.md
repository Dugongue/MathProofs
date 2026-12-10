# Rank-two completion over S-integers: proofs

Status: informal, not independently audited.

## 0. Setting
R is a PID with R/dR finite for every d ≠ 0 (ℤ, ℤ[1/p], imaginary or real quadratic O_K of class number 1, ℤ_(p) ...). COMPL_2(R): a partial matrix with entries in R, containing a prescribed 2×2 identity block; find rows u_i ∈ R² and columns w_j ∈ R² with u_i·w_j = M_ij on the specified positions. Over a PID a rank ≤ 2 completion factors through R² once an identity block is present (Theorem A's saturation argument; RankTwoCompletionAndTheUnitsOfTheRing §1), so this is the usual problem. U(R) = {T(t) = (1 t; 0 1)}, B(R) = {(ε t; 0 ε^{−1}) : ε ∈ R^×, t ∈ R} ⊂ SL_2(R), J = (0 1; −1 0).

## 1. Theorem 1

### Lemma 1.1
For g, h ∈ SL_2(R), det(ge_1, he_1) = (g^{−1}h)_{21}. Let L(d) = {X ∈ SL_2(R) : X_21 = d}.
(i) For d ≠ 0, L(d) = ⋃_{a} U(R) A_{a,d} U(R), with a running over representatives of (R/dR)^× and A_{a,d} any element of L(d) with (1,1) entry a. This is a finite union.
(ii) L(0) = B(R).

*Proof.* det(ge_1, he_1) = det(g · (e_1, g^{−1}he_1)) = det(e_1, g^{−1}he_1) = (g^{−1}h)_{21}. (i) For X = (x y; d e) ∈ L(d) we have xe ≡ 1 mod d. Moreover T(s) X T(t) = (x + sd, ∗; d, e + td), and the (1,2) entry is then forced by the determinant. Two elements of L(d) with the same residue of x mod d (hence of e) are therefore in one double coset; conversely the residue of x mod d is a double-coset invariant. (ii) X_21 = 0 forces X upper triangular with unit diagonal entries ε, ε^{−1}. ∎

### Theorem 1 (statement in README)
The reduction itself, for every ring of S-integers and any class number, is ProductReadoutLawAndTheDecidableSide Thm 4.1; the version below (PIDs) is included because it makes the role of B(R) explicit. New here: the identification of all unknowns with Borel elements, and the three explicit Borel groups.
*Proof.* Normalise the anchor rows and columns to e_1, e_2 (replace u by uA^{−1}, w by Aw for A ∈ GL_2(R)). Replacing w by Jw turns u·w into det(u, Jw), so the conditions become det(u_i, w′_j) = M_ij with w′_j = Jw_j.

*Zero guess.* Guess which unknown vectors are 0, reject inconsistent guesses, and delete the equations at zero vectors.

*Content guess.* A nonzero vector x ∈ R² is x = g x̃ with x̃ unimodular and g ∈ R determined up to units. Unimodular vectors are closed under multiplication by units, so the unit can be absorbed into x̃. If x occurs in an equation with M ≠ 0 then g | M: finitely many classes up to units. If x occurs only in equations with right side 0, put g = 1, since these equations are homogeneous in x. Reject guesses with g_ig_j ∤ M_ij and put d_ij = M_ij/(g_ig_j).

*Group form.* SL_2(R) acts transitively on unimodular vectors (Bézout), and the stabiliser of e_1 is U(R). Write ũ_i = A_ie_1 and w̃′_j = B_je_1 with A_i, B_j ∈ SL_2(R). Each equation becomes X_ij := A_i^{−1}B_j ∈ L(d_ij). By Lemma 1.1, after guessing for each nonzero edge one of the finitely many double cosets,

  X_ij = s_ij A_ij t_ij (s_ij, t_ij ∈ U(R)) for d_ij ≠ 0,  X_ij = b_ij ∈ B(R) for d_ij = 0.

Fix a spanning forest of the bipartite observation graph. In a component containing an anchor, the anchor's group element is a constant; otherwise put the root element equal to 1, which is allowed since the problem is invariant under SL_2(R). The vertex elements are products of transfers along tree paths. The remaining conditions say that the alternating product of the transfers around each fundamental cycle is 1, and that the anchors take their prescribed constant values. These are equations over SL_2(R) with constants A_ij, anchors and J, in the unknowns s_ij, t_ij, b_ij, all of which lie in B(R) (since U(R) ⊂ B(R)). Conversely, a solution of these equations defines the vertex elements along the tree, all edge conditions hold, and u_i = g_iA_ie_1, w_j = J^{−1}h_jB_je_1 is a solution.

*The three cases.* R = ℤ: U(ℤ) = ⟨T⟩ and B(ℤ) = ±⟨T⟩, so every unknown is ±T^n: exponent equations with base T. R = ℤ[1/p]: δ = diag(p, p^{−1}) satisfies δTδ^{−1} = T(p²), so ⟨δ, T⟩ = {δ^k T(x) : k ∈ ℤ, x ∈ ℤ[1/p²] = ℤ[1/p]} ≅ ℤ[1/p²] ⋊ ℤ ≅ BS(1, p²), and B(ℤ[1/p]) = ±⟨δ, T⟩. Every T(x) with x = n p^{−2m} equals δ^{−m} T^n δ^m (any x ∈ ℤ[1/p] can be written with an even power of p in the denominator). So every unknown is ±δ^k δ^{−m} T^n δ^m with k, n ∈ ℤ, m ∈ ℕ: exponent equations in the bases δ, T, with the exponent m repeated. R = O_K real quadratic, class number 1, fundamental unit ε: B(O_K) = ±{diag(ε^k, ε^{−k})} ⋉ U(O_K). Conjugation by diag(ε, ε^{−1}) multiplies U(O_K) ≅ O_K ≅ ℤ² by ε², a matrix in GL_2(ℤ) with eigenvalues ε^{±2} (real, ≠ ±1). So B(O_K) is ± a lattice ℤ² ⋊_A ℤ with A hyperbolic, i.e. a Sol lattice. U(O_K) = ⟨T(1), T(θ)⟩ is finitely generated, so the unknowns are ±diag(ε^k) T(1)^{n_1} T(θ)^{n_2}: again exponent equations. ∎

**Remark.** This is the precise sense in which the Borel subgroup is "the group of the zero entries". Nonzero entries contribute unipotent unknowns only, finitely many double cosets each. Every unit of R enters through the zero entries (L(0) = B(R)) and through the unipotent double cosets' interaction with the gauge. When R^× is finite, B(R) is a finite union of U(R)-cosets and everything is unipotent.

## 2. Theorem 2 (torus normal form)
*Proof.* If u_i, w_j ∈ ℤ[1/p]² solve the problem, choose k_i, l_j ≥ 0 with u′_i := p^{k_i}u_i ∈ ℤ² and w′_j := p^{l_j}w_j ∈ ℤ². Then u′_i·w′_j = p^{k_i + l_j}M_ij is an integer on every specified position. Conversely, from integer u′_i, w′_j with u′_i·w′_j = p^{k_i + l_j}M_ij put u_i = p^{−k_i}u′_i and w_j = p^{−l_j}w′_j. ∎

So COMPL_2(ℤ[1/p]) asks whether the orbit of the pattern under the torus (p^ℕ)^{rows} × (p^ℕ)^{columns} meets the set of integer patterns with an integer width-2 factorisation. After a content guess this becomes an integer det-system in which each nonzero value lies in ±d_ij p^ℕ, with exponents linked by the potential m_ij = e_ij − k_i − l_j. In the language of Theorem 1 over SL_2(ℤ): constraints X_21 ∈ ±d·p^ℕ with linked exponents. These constraints are not rational, which is exactly where Diekert–Elder's method stops.

## 3. Theorem 3
(a) GLZ arXiv 2002.03837 Thm 5.1 (opened): for every q ≥ 2, solvability of systems of exponent equations (variables in ℕ, repetitions allowed) over BS(1, q) is undecidable. The proof reduces Büchi–Senger's undecidable ∃-theory of (ℕ, +, (x, y) ↦ x·q^y) via a^x a^y = a^z (addition), t^y a^x t^{−y} = a^z (x·q^y = z) and an inequality gadget. Take q = p². By §1, ⟨δ, T⟩ ≅ BS(1, p²) inside SL_2(ℤ[1/p]), and solvability of exponent equations over a subgroup is unchanged when the equations are read in the supergroup. Hence exponent equations over SL_2(ℤ[1/p]) in the bases δ, T are undecidable. The completion problem is a subclass, so no decision procedure for the ambient class exists to restrict.

(b) KLM arXiv 1903.10068v3 (opened, abstract and §1): only quadratic equations (and coefficient-free nontriviality) are proved decidable in BS(1, k); the earlier claim for arbitrary systems with constants "has a gap".

(c) The unit-gate problem (x = 1, xy = z, x + y = z over R^×) is decidable over every finitely generated domain of characteristic 0. Each addition gate forces (x/z, y/z) into the finite solution set of a + b = 1 in R^×, and the rest is linear algebra in the finitely generated group R^×. This was observed in the companion round-2 analysis; we only use it as context.

(d) HeisenbergFragmentLaw Theorem B(c), from Martínez-Ranero Thm 1.1, Cor 1.2.

**Why neither side transfers.** The two undecidable neighbours (a) and (d) both use *readable addition*: a^x a^y = a^z in (a), and the linear equations of (+, |) in (d). Rank-two completion has no three-term readout: every specified entry is compared with a constant, and a vector with two free coordinates enters affine conditions only against vectors whose coordinates are constants or units (ThreeMechanismsPhaseDiagram Prop 2.2, and the remark in RankTwoCompletionAndTheUnitsOfTheRing 5.5 that the unit labels over ℤ[1/p] only reach (ℕ, +, |) on exponents, whose ∃-theory is decidable). In the other direction, the tameness (c) concerns only labels that are units; Theorem 2 shows that the ℤ[1/p] problem is an integer problem with p-power entries and linked exponents, which involves non-unit values in an essential way. A decision procedure would have to control "X_21 ∈ d·p^ℕ" along words in SL_2(ℤ) with linked exponents: a multi-variable exponential Diophantine problem for which only ineffective finiteness theorems (S-unit equations in many variables) are generally available. That is an obstacle, not a proof of undecidability.
