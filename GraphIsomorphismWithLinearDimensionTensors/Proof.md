# Graph isomorphism into tensors and class-2 groups of linear dimension: proofs

Written proof, not independently audited.

Graphs are finite and simple, with vertex set [n]. A_X is the symmetric 0/1 adjacency matrix, with zero diagonal. E(X) is viewed as a set of ordered pairs: (i,j) and (j,i) for every edge ij. A graph is *special* if it is a clique on some S ⊆ [n] (|S| ≥ 0) together with isolated vertices. D ⊆ M_n(F) is the space of diagonal matrices and E_kk are the diagonal matrix units.

## 1. Rank-one rigidity

**Lemma 1.1.** Let X be non-special. Then the rank-one matrices in 𝒮_X = D + F·A_X are exactly the matrices cE_kk with c ≠ 0.

*Proof.* Let M = diag(c) + λA_X have rank one, so M = uvᵀ.
- If λ = 0, then M is diagonal of rank one, so M = cE_kk.
- Suppose λ ≠ 0. The off-diagonal support of M is E(X). The support of uvᵀ is S_u × S_v, where S_u = supp u and S_v = supp v. So E(X) = (S_u × S_v) ∖ {diagonal}.
  - E(X) is symmetric and nonempty: a non-special graph has an edge, since the empty graph is special. If |S_u| = 1 or |S_v| = 1, E(X) would lie in one row or one column, contradicting symmetry unless E(X) = ∅. Hence S_u × S_v minus the diagonal is symmetric, and so S_u = S_v =: S.
  - Then E(X) consists of all pairs of distinct elements of S, so X is a clique on S plus isolated vertices. This contradicts the assumption that X is non-special. ∎

**Theorem A1.** Let X, Y be non-special graphs on [n] and F a field. The following are equivalent:
(i) X ≅ Y;
(ii) P𝒮_XP⁻¹ = 𝒮_Y for some P ∈ GL_n(F);
(iii) P𝒮_XPᵀ = 𝒮_Y for some P;
(iv) P𝒮_XQ = 𝒮_Y for some P, Q ∈ GL_n(F);
(v) T_X ≅ T_Y in Fⁿ ⊗ Fⁿ ⊗ F^{n+1}, where T_X has frontal slices E_11, …, E_nn, A_X.

*Proof.*
- (i) ⇒ (ii), (iii). A permutation matrix Π_σ of an isomorphism σ satisfies Π D Π⁻¹ = D and Π A_X Π⁻¹ = A_Y, and Π⁻¹ = Πᵀ.
- (ii) or (iii) ⇒ (iv). Immediate.
- (iv) ⇔ (v). The slices of T_X are linearly independent: A_X ≠ 0 has zero diagonal. The third mode GL_{n+1} acts on slice tuples by change of basis of their span, so tensor isomorphism is exactly equivalence of the slice spans.
- (iv) ⇒ (i). The map M ↦ PMQ is a rank-preserving linear bijection 𝒮_X → 𝒮_Y. By Lemma 1.1 it maps the lines F E_kk onto the lines F E_{σ(k)σ(k)} for a bijection σ. From P E_kk Q = (Pe_k)(Qᵀe_k)ᵀ = c E_{σkσk} we get Pe_k ∈ F e_{σk} and Qᵀe_k ∈ F e_{σk}. So P = Π_σΔ₁ and Q = Δ₂Π_σ⁻¹ with Δ_i invertible diagonal.
  - Then M' := P A_X Q has (σi, σj)-entry δ₁(i)(A_X)_{ij}δ₂(j). Its diagonal is zero and its support is σ(E(X)).
  - M' lies in 𝒮_Y. It is not in D, because the bijection maps D (spanned by the E_kk) onto D. So M' = d + λA_Y with λ ≠ 0. The zero diagonal forces d = 0, so supp M' = E(Y).
  - Hence σ(E(X)) = E(Y). ∎

Lemma 1.1 is the only place where non-specialness is used. For special X, the matrix λJ_S (all-λ on S × S) is an extra rank-one element.

## 2. The class-2 group

Let p be odd, V = Fₚ^{2n} with basis x_1, …, x_n, y_1, …, y_n, and W = Fₚ^{n+1} with basis z_0, …, z_n. Define the alternating bilinear map b_X : V × V → W on basis vectors by:
- b(x_k, y_k) = z_k;
- b(x_i, y_j) = z_0 whenever (i,j) ∈ E(X), so both b(x_i, y_j) and b(x_j, y_i) equal z_0 for an edge ij;
- b(x_i, x_j) = b(y_i, y_j) = 0, and all other b(x_i, y_j) = 0;
- b(y_j, x_i) = −b(x_i, y_j).

Let G_X be the set V × W with (v,w)(v',w') = (v+v', w+w'+½b(v,v')). This is Baer's construction: it is a group of exponent p and order p^{3n+1}, with commutator [(v,·),(v',·)] = (0, b(v,v')).

For f ∈ W*, write ω_f = f∘b. In the basis (x | y), ω_f has Gram matrix [[0, M_f],[−M_f, 0]], where M_f = diag(c_1, …, c_n) + λA_X for f = Σ c_k z_k* + λz_0*. So rank ω_f = 2 rank M_f.

**Lemma 2.1.** Let X be non-special with at least one edge. Then:
(a) b is nondegenerate and b(V,V) spans W;
(b) the rank-2 forms among the ω_f are exactly the nonzero multiples of ω_{z_k*}, k = 1, …, n;
(c) rad ω_{z_k*} = R_k := span of all basis vectors other than x_k, y_k.

*Proof.*
- (a) Take v = Σ α_i x_i + β_i y_i. The z_m-coordinate of b(v, y_m) is α_m and that of b(x_m, v) is β_m, so v ∈ rad b forces v = 0. The values z_k = b(x_k, y_k), together with z_0 from an edge, span W.
- (b) This is Lemma 1.1 applied to M_f.
- (c) This is a direct computation. ∎

**Lemma 2.2 (Baer).** For p odd and b, b' nondegenerate with b(V,V) spanning W, we have G_b ≅ G_{b'} iff there are g ∈ GL(V) and h ∈ GL(W) with b'(gu, gv) = h b(u,v).

*Proof.*
- By nondegeneracy Z(G_b) = 0 × W, and by spanning [G_b, G_b] = 0 × W.
- An isomorphism maps centre to centre. It induces additive, hence Fₚ-linear, maps g on V ≅ G/Z and h on W = Z, and preserving commutators gives the identity.
- Conversely, (v,w) ↦ (gv, hw) is a homomorphism, because h∘½b = ½b'∘(g × g). ∎

**Theorem A2.** For non-special X, Y on [n]: X ≅ Y ⟺ G_X ≅ G_Y.

*Proof.* (⇒) A permutation σ acts by x_i ↦ x_{σi}, y_i ↦ y_{σi}, z_k ↦ z_{σk}, z_0 ↦ z_0. This is a pseudo-isometry, and it gives an injective homomorphism Aut(X) → Aut(G_X) for n ≥ 2.

(⇐) Let (g, h) be a pseudo-isometry from b_X to b_Y.
- For f' ∈ W_Y* we have ω'_{f'}(g·, g·) = ω_{f'∘h}. So pulling back by g is a rank-preserving bijection from {ω'_{f'}} onto {ω_f}.
- By Lemma 2.1(b), rank-2 lines correspond under a bijection σ. Radicals transform as rad(ω' ∘ (g×g)) = g⁻¹ rad ω', so by Lemma 2.1(c), g(R_k) = R'_{σk}.
- Put Π_k = ∩_{m≠k} R_m = span(x_k, y_k). Then g(Π_k) = Π'_{σk}. So g x_i = a_i x'_{σi} + b_i y'_{σi} and g y_i = c_i x'_{σi} + d_i y'_{σi}, with each g_i = [[a_i, c_i],[b_i, d_i]] invertible.

Now pull back ω' = ω'_{z_0'*}, whose Gram matrix has x–y block A_Y, and compare it with ω_f for f = z_0'*∘h:
- **x–x block:** ω'(gx_i, gx_j) = (a_i b_j − b_i a_j)(A_Y)_{σiσj}. This must be 0, so (a_i, b_i) ∥ (a_j, b_j) whenever σiσj ∈ E(Y).
- **y–y block:** similarly (c_i, d_i) ∥ (c_j, d_j) on Y-edges.
- **x–y block:** ω'(gx_i, gy_j) = (a_i d_j − b_i c_j)(A_Y)_{σiσj}, which is 0 for i = j. This must equal (M_f)_{ij} = (diag(c) + λA_X)_{ij}. The diagonal gives c = 0. The pulled-back form is nonzero, so λ ≠ 0.

From this we read off both inclusions:
- If ij ∈ E(X), then (A_Y)_{σiσj} ≠ 0, so σ(E(X)) ⊆ E(Y).
- If σiσj ∈ E(Y), write (a_i, b_i) = α(a_j, b_j) (both nonzero). Then a_i d_j − b_i c_j = α det g_j ≠ 0, so (A_X)_{ij} ≠ 0. Hence E(Y) ⊆ σ(E(X)).

So σ is an isomorphism X → Y. ∎

**All graphs.** Put X̂ = X ⊔ P₃, with P₃ a path on three new vertices.
- X̂ is non-special, since the middle vertex of P₃ has two non-adjacent neighbours.
- X̂ ≅ Ŷ ⟺ X ≅ Y, by uniqueness of the decomposition into connected components.
- So X ↦ G_{X̂} preserves and reflects isomorphism on all graphs, with order p^{3n+10}.
- It is computable in polynomial time as a presentation, or as the pair (b, p). It is functorial and automorphism-faithful.

## 3. Optimal orders (Theorem A3)

Lower bounds:
- For every isomorphism-reflecting map, IsomorphismReflectingMapsToCayleyGroups Theorem 3.1 with Lemma 4.1(a) gives log|G| ≥ (1−o(1)) n^{2/3} (solvable targets, unconditional; arbitrary targets modulo Pyber). For tensors it gives q^{a+b+c} ≥ 2^{Ω(n^{2/3})} (its Proposition 5.1).
- For automorphism-faithful maps on X ⊔ K_m, m = n − |X|, FaithfulGraphToGroupReductionsAreExponential (results 2–4) gives |G| ≥ 2^{⌊m/4⌋} using the classification.

Upper bounds: Theorem A2 gives order p^{3n+10}. Theorem A1 gives tensors with a+b+c = 3n+1 over any F_q. Both maps are functorial and faithful. ∎

## 4. Kernel-tolerant faithful barrier (Theorem A4)

Let ρ : Aut(X ⊔ K_m) → Aut(G) be a homomorphism, m ≥ 5. Then ker ρ ∩ A_m is normal in the simple group A_m, so it is either trivial or A_m. If A_m ⊄ ker ρ, then A_m acts faithfully on G and the companion theorem applies verbatim. Both stated kernel conditions force A_m ⊄ ker ρ: A_m is not solvable, and |A_m| = m!/2. ∎

## 5. Conjunctive reductions (Theorem A5)

A conjunctive kernel reduction is a polynomial-time family X ↦ (G_1(X), …, G_k(X)) of groups given by tables, such that X ≅ Y ⟺ G_i(X) ≅ G_i(Y) for all i.

(⇒) Assume |G_i(X)| ≤ c for a constant c. Compute, for each i, the lexicographically least Cayley table over all relabellings. This takes O(c!·c²) = O(1) time. The concatenation is a polynomial-time complete invariant.

(⇐) Given a complete invariant ι(X) ∈ {0,1}^{poly(n)}, padded to a fixed length per n, set G_i(X) = Z/2 if the i-th bit is 1 and the trivial group otherwise.

Counting gives no barrier: with k = ⌈log₂ t⌉ groups of order ≤ 2, any t types are separated (as functions). This is the observation of IsomorphismReflectingMapsToCayleyGroups, Remark 4.3.

Modulo Qiao–Zhang Theorem 9.1, any polynomial-time Turing reduction to GpI-Table yields GI ∈ P, because every oracle call is answered in polynomial time. ∎
