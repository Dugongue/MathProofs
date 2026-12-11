# Proofs

The *bracket vector* of M ∈ ℤ^{k×N} is ∧M := m_1 ∧ … ∧ m_k ∈ Λ^k ℤ^N, where m_i are the rows of M. Its coordinate on e_S (S increasing) is det M_S, the minor on columns S. So PP(k, N) asks for an integral bracket vector with prescribed coordinates.

## Lemma A

(⇒) Bracket vectors are wedges of k vectors, hence decomposable, or zero.

(⇐) Let 0 ≠ ξ ∈ Λ^k ℤ^N be decomposable over ℚ, ξ = w_1 ∧ … ∧ w_k with independent w_i ∈ ℚ^N. Put W = span_ℚ(w_i) and L = W ∩ ℤ^N. Then L is a saturated sublattice of rank k. Let ℓ_1, …, ℓ_k be a basis of L. Because L is saturated, the basis extends to a basis of ℤ^N, so ξ_L = ℓ_1 ∧ … ∧ ℓ_k is a member of a basis of Λ^k ℤ^N and in particular primitive. Both ξ and ξ_L span the line Λ^k W, so ξ = λξ_L with λ ∈ ℚ. Since ξ is integral and ξ_L primitive, λ ∈ ℤ. The matrix with rows λℓ_1, ℓ_2, …, ℓ_k has bracket vector ξ. The zero vector is the bracket vector of the zero matrix. ∎

## Lemma B

⋆ maps the basis {e_S} of Λ^k ℤ^N bijectively, up to sign, onto the basis {e_T} of Λ^{N−k} ℤ^N, so it is a ℤ-isomorphism. Over ℚ it is the Hodge star for the standard inner product, up to the fixed signs ε. The Hodge star sends w_1 ∧ … ∧ w_k to a nonzero multiple of u_1 ∧ … ∧ u_{N−k}, for any basis u of W^⊥. So it maps decomposable vectors to decomposable vectors, and so does its inverse (by the same argument for N − k). By Lemma A it restricts to a bijection of the integral cones. The coordinate of ⋆ξ on e_{S^c} is ε(S) times the coordinate of ξ on e_S. ∎

## Theorem 1

Let k ≥ 3. Take the fixed cross pattern of RankLaw Theorem 2.1 for the standard pairing ⟨·,·⟩ on ℤ^k, which has rank k ≥ 3. It has unknowns u_1, …, u_s, v_1, …, v_t ∈ ℤ^k and prescriptions ⟨u_i, v_j⟩ = Π_ij on a fixed set P of pairs. All Π_ij are fixed except two, which are linear in (e, n). It is solvable iff n ∈ W_e.

Let N_k = s + t(k − 1). Index the columns of a k × N_k matrix as follows: first u_1, …, u_s, then, for j = 1, …, t, the block p_{j,1}, …, p_{j,k−1}. For (i, j) ∈ P let S_ij = {col(u_i)} ∪ {cols of block j} and prescribe [S_ij] = Π_ij. Since u_i comes before block j, the minor is det(u_i, p_{j,1}, …, p_{j,k−1}) = ⟨u_i, ×(p_j)⟩.

- *Matrix ⇒ pattern.* Put v_j = ×(p_{j,1}, …, p_{j,k−1}). Then ⟨u_i, v_j⟩ = Π_ij.
- *Pattern ⇒ matrix.* Lemma C gives p_j with ×(p_j) = v_j.

So the bracket instance is solvable iff n ∈ W_e. Additional columns, for N > N_k, occur in no prescribed S and change nothing. ∎

## Theorem 2

- *k = 1.* The brackets are the coordinates of one row vector. They are independent, so every instance is solvable.
- *k = 2.* The columns x_1, …, x_N ∈ ℤ² are one family, and [ {i, j} ] = det(x_i, x_j) for i < j. An instance is a one-family system for the alternating unimodular binary form det, which RankLaw Theorem 1.2 decides, uniformly (modulo Diekert–Elder).
- *Duality.* Lemma B transfers both statements to N − 1 and N − 2. ∎

## Theorem 3

If m = min(k, N − k) ≤ 2, apply Theorem 2, using Lemma B when m = N − k. If m ≥ 3 and N ≥ N_m, Theorem 1 gives universality of PP(m, N), and Lemma B transports it to PP(N − m, N). Since {k, N − k} = {m, N − m}, the statement holds for PP(k, N).

*Projection form.* For fixed (k, N, 𝒮), the image I_𝒮 = π_𝒮(Ĝr(k, N)(ℤ)) is exactly the set of solvable right-hand sides. The universal instance gives an affine map λ : ℤ² → ℤ^𝒮 with λ(e, n) ∈ I_𝒮 ⟺ n ∈ W_e, so I_𝒮 is undecidable. Full membership is decidable: by Lemma A, an integral vector lies in the cone iff it satisfies the (finitely many, quadratic) Plücker relations. ∎

## Theorem 4

(a) This is RankLaw Theorem 2.3 (one-family systems, no self-pairing needed).

(b) For definite F, |x_i^T F x_i| ≥ λ_min(F)·|x_i|², so each prescribed norm bounds x_i to a finite set. All unknowns are bounded, and the search is finite.

(c) Given the full Gram matrix G = Xᵀ F X with X ∈ ℤ^{r×N}, realisability is representation of the form G by F over ℤ. For definite F this is (b). For indefinite F it is decidable by the classical theory: Siegel, and the general orbit algorithms of Grunewald–Segal for arithmetic groups. These are cited by name, not reproved here. ∎

## Remark on the affine problem (open question 2)

For points p_i ∈ ℤ², area(p, q, r) = det(q − p, r − p) = det(q, r) − det(p, r) + det(p, q).

- With constant points, area constraints confine single points to arbitrary lattice lines: area(C, D, P) = c is an affine line.
- Triangles with one vertex on each of the lines y = 0, 1, t give the affine relations t·u − w − (t − 1)·a = const.
- Triangles with vertices on the two axes and a constant point give ab − a·p_2 − b·p_1 = const.

All relations found are either linear with coefficient sum 0, or quadratic with constant output. A pp-definition of the graph of multiplication would need a quadratic relation with an unknown output, and none was found. So whether lattice-triangle area tables are universal is left open.
