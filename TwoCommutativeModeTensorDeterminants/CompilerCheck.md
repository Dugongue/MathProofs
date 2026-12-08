# Check of the marked-query step of Theorem C against the published compiler

Status: informal, for review. Verdict: **the step holds.** Theorem C needs no correction. This note replaces the earlier "checked at the level of the statement only" with an explicit tensor system. Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang remains open.

## 1. What the cited theorem says

Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135, v2), Theorem 4.1, rephrases Futorny–Grochow–Sergeichuk (Linear Algebra Appl. 566, 2019), Theorem 1.1. In Section 2 of that paper, a tensor of type (a_1, b_1; …; a_c, b_c) supported by spaces (V_1, …, V_c) is an element of ⊗_i V_i^{⊗a_i} ⊗ V_i^{*⊗b_i} with a_i + b_i > 0 for each supporting space. Its order is Σ(a_i + b_i). A tensor system is a finite list of tensors on a common finite set of spaces {V_1, …, V_m}. Its type is recorded by a bipartite multigraph that keeps track of variance. Two systems S = (S_1, …, S_c) and T = (T_1, …, T_c) of the same type are isomorphic if one tuple (A_1, …, A_m) ∈ ∏ GL(V_j) sends every S_i to T_i. Here A_j acts on V_j-legs and A_j^{-t} acts on V_j^*-legs.

Theorem 4.1: if every S_i and T_i has order at most 3, an algorithm outputs plain 3-tensors A(S), A(T) on three spaces {U, V, W} with S ≅ T if and only if A(S) ≅ A(T). Its running time is polynomial in dim U, dim V, dim W, which are at most poly(Σ_j dim V_j, 2^{poly(c)}).

Two features matter here.

- **No distinguished mode.** The theorem is about systems of spaces and treats every space alike. The input tensor A : V → Hom(X, Y) is one member of the system, an element of V^* ⊗ X^* ⊗ Y. Marks on X or Y are further tensors supported on X or Y and auxiliary spaces, exactly as marks on V are. So "mode symmetry" holds literally. It does not need checking against a proof.
- **Bounded number of tensors.** The size bound contains 2^{poly(c)}. A query with k marks therefore has to be packed into a number of tensors that does not depend on k. This, and not mode symmetry, is the real condition to verify.

## 2. The explicit system for marks in the X- and Y-modes

Let the marks be ℓ_i ↦ ℓ′_i (i ∈ I_X), with ℓ_i an E_i-line in X ⊗ E_i for explicit residue fields E_i of degree d_i, and similarly m_j ↦ m′_j (j ∈ I_Y) in Y ⊗ E_j, or in Y^* ⊗ E_j for dual points. This follows the bundling of the earlier geometric rank-frame construction, now written once for two modes.

Spaces: V, X, Y; Λ = F^I, where I indexes the marks and the basis slots of all E_i, E_j; E_X = ⊕ E_i; X_E = ⊕ X ⊗ E_i; M_X = ⊕ M_i with dim M_i = d_i; and E_Y, Y_E, M_Y likewise.

Tensors (16 in all; the same list on the source side and the target side except where noted):

1. A, resp. B, in V^* ⊗ X^* ⊗ Y (order 3).
2. Multiplication of Λ, in Λ^* ⊗ Λ^* ⊗ Λ (order 3).
3. Forward shift σ : e_t ↦ e_{t+1} of Λ, in Λ^* ⊗ Λ (order 2).
4. The first idempotent, as a map F → Λ, in Ω^* ⊗ Λ with a one-dimensional space Ω (order 2).
5–7. The action of Λ by coordinate idempotents on E_X, X_E, M_X (order 3 each).
8. The slot map Λ → E_X sending the slot idempotent of (i, s) to the s-th basis vector of E_i, and the mark idempotents to 0 (order 2).
9. Scalar extension X × E_X → X_E, (x, e) ↦ x ⊗ e blockwise, in X^* ⊗ E_X^* ⊗ X_E (order 3).
10. Mark inclusion M_X → X_E with image ⊕ ℓ_i on the source and ⊕ ℓ′_i on the target (order 2).
11–16. The same as 5–10 for the Y-mode. For dual points, use Y^* in place of Y, so tensor 15 lies in Y ⊗ E_Y^* ⊗ (Y^*)_E. This is allowed because the type records variance.

Every tensor has order at most 3, and c = 16 is independent of the number of marks. Dimensions are linear in #I, Σ d_i, and dim X, dim Y.

**Claim.** The systems are isomorphic iff some transporter (f, g, h) : A → B satisfies (g ⊗ 1)ℓ_i = ℓ′_i for all i ∈ I_X and (h ⊗ 1)m_j = m′_j for all j ∈ I_Y (or h^{-t} ⊗ 1 for dual points).

*Proof.* Let (f, g, h, λ, ω, a, b, m, …) be a system isomorphism. By (2), λ is an algebra automorphism of F^I, so it permutes the primitive idempotents. By (4), λ e_1 = c e_1 and is idempotent, so c = 1. By (3), λ commutes with σ, so λ e_{t+1} = λ σ e_t = σ λ e_t = e_{t+1}. Hence λ = 1. By (5), a preserves each block E_i. By (8), a fixes every basis vector, so a = 1. By (9), b(x ⊗ e) = g x ⊗ e, so b = g ⊗ 1 on each block. By (7) and (10), m preserves the blocks M_i and b ι = ι′ m, so (g ⊗ 1)ℓ_i = ℓ′_i. The Y-side is the same with h, or h^{-t}. Tensor (1) says (f, g, h) is a transporter. Conversely, given such a transporter, put λ = 1, a = 1, b = g ⊗ 1, and m = ι′^{-1} b ι blockwise; this is defined because b ι(M_i) = ℓ′_i = ι′(M′_i). It is an isomorphism of systems. ∎

The single order-1 tensor of the earlier construction (the fixed first idempotent) is replaced by the order-2 tensor (4), so the check does not depend on whether order-1 tensors are admitted.

## 3. Consequences for Theorem C

Steps (i) and (ii) of the proof of Theorem C use exactly these queries: an unmarked query, then marked queries with a growing list of X- and Y-marks, with B = A in the stabiliser chain. By the Claim and Theorem 4.1, each is one ordinary three-tensor isomorphism query over F of polynomial size, with exactly the stated existence condition. The geometric (not merely closed-point) matching is fixed because the basis of each E_i is pinned pointwise, so the Frobenius translate is part of the mark. The rest of the proof is unchanged.

Remaining weakest point of Theorem C: Lemma 2's reliance on the companion generator-free mixed-field decision theorem, which is a written proof not independently audited.

Credits: V. Futorny, J. A. Grochow, V. V. Sergeichuk (tensor systems, Theorem 1.1); X. Chen, J. A. Grochow, Y. Qiao, G. Tang, C. Zhang (Theorem 4.1, Open Question 1.9).
