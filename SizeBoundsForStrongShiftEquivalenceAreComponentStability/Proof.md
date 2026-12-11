# Proofs

Conventions. Matrices are square. *Nondegenerate* means no zero row and no zero column. Wagoner's complex SSE(R) uses only nondegenerate vertices. For an irreducible nonnegative integer matrix A, λ_A denotes its Perron root, an algebraic integer. Equality of algebraic numbers given by minimal polynomials and isolating intervals is decidable. A *computably filtered complex* is a CW (or simplicial) complex K = ⋃_s K_s with K_s ⊆ K_{s+1}, each K_s a finite complex, and the list of cells of K_s (with attaching data) computable from s. Every loop and every homotopy in K lies in some K_s (compactness), so π₀K = colim π₀K_s and π₁(K, v) = colim π₁(K_s, v).

Recalled results (not reopened):
- (W) Williams' decomposition theorem: every conjugacy between edge shifts of nondegenerate matrices is a composite of elementary conjugacies coming from elementary SSEs through nondegenerate matrices. Hence vertices A, B of SSE(ℤ₊) lie in one component iff X_A ≅ X_B (survey arXiv 2006.01051, §8.2).
- (Wa) Wagoner: π₁(SSE({0,1}), A) ≅ Aut(σ_A) and π₁(SSE(ℤ₊), A) ≅ Aut(σ_A)/Simp(A) (survey, Thm 8.2.2). For {0,1}, Epperlein (arXiv 1911.06236, Thms 3.4, 4.6, 5.6) shows that the fundamental groupoid of SSE({0,1}) is the groupoid of vertex shifts and conjugacies.
- (BLR) For a mixing shift of finite type of positive entropy, Aut(σ_A)^ab is not finitely generated. This is Boyle–Lind–Rudolph, Thm 7.8, as cited in the survey §8.2. Hence Aut(σ_A) is not finitely generated.
- From the package `StrongShiftEquivalenceArithmeticalPosition`: Theorem 2 (if A = RS, B = SR with A, B nondegenerate, every entry of R and S is ≤ the largest entry of A) and Theorem 3 (an irreducible m×m matrix has entries ≤ λ^m). Lemma 4.1: a nondegenerate matrix presenting an irreducible shift is irreducible, and the Perron root is a conjugacy invariant.

## A0. Decidable components ⇔ computable stabilisation modulus

**Theorem A0.** Let K be computably filtered, with vertex set V = ⋃ V_s, V_s = K_s⁰. The following are equivalent.
(i) The relation u ∼ v ("same path component of K") on V is decidable.
(ii) There is a computable M: ℕ → ℕ with M(s) ≥ s such that for all u, v ∈ V_s, u ∼ v implies that u, v are in the same component of K_{M(s)}.

*Proof.* (ii) ⇒ (i). Given u, v, find s with u, v ∈ V_s, compute the finite complex K_{M(s)} and test whether u and v are in one component (a finite graph search on its 1-skeleton). By (ii) the answer equals u ∼ v.
(i) ⇒ (ii). Given s, list the finitely many pairs in V_s and decide ∼ for each. For each pair with u ∼ v, search t = s, s+1, … until u and v are joined in K_t. This terminates because a path in K joining them lies in some K_t. Let M(s) be the maximum of the t found (or s if there is none). ∎

*Remark.* If K is connected, M is always computable: run the search of (i) ⇒ (ii) without deciding anything. All the difficulty therefore lies in the presence of many components whose membership is unknown. In ind-object language, the ind-system (π₀K_s)_s of finite sets is always ind-isomorphic to the constant system π₀K. (ii) asks that this ind-isomorphism be computable. That is a tier-0 property of the filtered object, with an effectivity requirement.

## A1. The size filtration of Wagoner's complex

Fix a Perron number λ > 1. Let V_s(λ) be the set of irreducible nondegenerate ℤ₊-matrices of size ≤ s with Perron root λ, and K_s(λ) the full subcomplex of SSE(ℤ₊) on V_s(λ) (all edges and triangles of SSE(ℤ₊) whose vertices lie in V_s(λ)).

**Lemma A1.1.** K_s(λ) is a finite 2-complex, computable from (λ, s). K(λ) := ⋃_s K_s(λ) is a union of path components of SSE(ℤ₊). Its components are the conjugacy classes of irreducible shifts of finite type with entropy log λ.

*Proof.* By Theorem 3, the entries of a matrix in V_s(λ) are ≤ λ^s. So V_s(λ) is finite, and computable (compute Perron roots and compare). For u, v ∈ V_s(λ), the edges (R, S) from u to v have entries bounded by the largest entry of u (Theorem 2) and fixed shapes, so there are finitely many and they can be listed. Triangles are determined by their three edges together with the identities, so there are finitely many and they are decidable. If A ∈ V(λ) and B is joined to A by an edge of SSE(ℤ₊), then B is nondegenerate (a Wagoner vertex) and presents a shift conjugate to X_A, which is irreducible with entropy log λ. By Lemma 4.1, B is irreducible with Perron root λ, so B ∈ V(λ). Thus K(λ) is closed under adjacency and is a union of components. The last claim is (W). ∎

**Theorem A1.** On pairs of irreducible nondegenerate ℤ₊-matrices the following are equivalent.
(i) SSE-ℤ₊ is decidable.
(ii) There is a computable M(λ, s) such that, for u, v ∈ V_s(λ), if u and v are SSE then they are joined in K_{M(λ,s)}(λ).
(iii) There is a computable β(A, B) such that, whenever A SSE B, some chain of elementary SSEs from A to B through nondegenerate matrices has all sizes ≤ β(A, B).
(iv) There is a computable ρ(A, B) such that, whenever X_A ≅ X_B, there is a conjugacy φ with φ and φ⁻¹ both given by block maps of memory and anticipation ≤ ρ(A, B).

*Proof.* (i) ⇔ (ii) is Theorem A0 applied uniformly in λ to K(λ), using Lemma A1.1 and (W). (If λ_A ≠ λ_B the pair is not SSE, and this is decidable.) (ii) ⇒ (iii): β(A, B) = M(λ_A, max(size A, size B)). (iii) ⇒ (ii): M(λ, s) = max of β over pairs in V_s(λ). (i) ⇒ (iv): if A SSE B, enumerate pairs of block maps until a mutually inverse pair is found. Verification is decidable (below), so this terminates, and ρ is the larger radius found. (iv) ⇒ (i): if λ_A ≠ λ_B answer no. Otherwise test the finitely many pairs of block maps of radius ≤ ρ(A, B).

Verification is decidable for the following reason. For a nondegenerate matrix every finite path of the graph extends to a bi-infinite path, so the words of length k occurring in X_A are the paths of length k, a computable finite set. "φ maps X_A into X_B" and "ψφ = id on X_A" are each conditions on finitely many words of length bounded by the radii. ∎

So the size bound of `StrongShiftEquivalenceArithmeticalPosition` is literally the stabilisation modulus of π₀ of the size filtration. It is the minimal level at which the cheapest element of a nonempty hom-set appears.

## A2. The tier-1 size bound fails for {0,1}

Let A be a primitive {0,1}-matrix with λ_A > 1 (every mixing positive-entropy shift of finite type has such a presentation). Let L_s be the component of A in the full subcomplex of SSE({0,1}) on nondegenerate {0,1}-matrices of size ≤ s. Let G_s ⊆ Aut(σ_A) be the image of π₁(L_s, A) → π₁(SSE({0,1}), A) ≅ Aut(σ_A) under (Wa).

**Theorem A2.** (a) Each G_s is finitely generated, G_s ⊆ G_{s+1}, and ⋃_s G_s = Aut(σ_A). (b) G_s ≠ Aut(σ_A) for every s. (c) Consequently, for every s there is φ ∈ Aut(σ_A) such that every edge path of elementary SSEs over {0,1} (with nondegenerate R, S) based at A and representing φ passes through a matrix of size > s. The same holds for conjugacies X_A → X_B, since these form a torsor under Aut(σ_A).

*Proof.* (a) There are at most 2^{s²} vertices of size ≤ s, finitely many pairs (R, S) of {0,1}-matrices of bounded shapes, and finitely many triangles (and higher simplices). So L_s is a finite complex, and its π₁ is finitely generated (by the edge-path group of a finite 2-skeleton). Every loop in SSE({0,1}) at A lies in some L_s by compactness, which gives the union. (b) If G_s = Aut(σ_A), then Aut(σ_A) would be finitely generated, contradicting (BLR). (c) An edge path at A all of whose vertices have size ≤ s uses only edges between vertices of size ≤ s, so it is a loop in L_s and represents an element of G_s. Pick φ ∉ G_s. For the torsor statement, fix one conjugacy ψ: X_A → X_B, represented by a path through matrices of size ≤ s₀. If every conjugacy X_A → X_B were represented at size ≤ s′, then every automorphism ψ⁻¹χ would be represented at size ≤ max(s₀, s′), contradicting (b). ∎

*Remark (effective tier 1 does hold).* Epperlein's proof of generation (arXiv 1911.06236, Thm 4.6) is an explicit recoding. It precomposes with elementary conjugacies until the map is one-block, then shrinks the inverse's neighbourhood one step at a time. Applied to a conjugacy given by block maps, it produces a representing edge path. So the size of a given morphism is computably bounded in terms of the morphism. We have not extracted the explicit bound. What A1 shows to be open is a bound in terms of the endpoints only.

## A3. The ℤ₊ complex

Let A be primitive nondegenerate over ℤ₊ with λ = λ_A > 1, and let C_s be the component of A in K_s(λ). By Lemma A1.1, π₁(K(λ), A) = π₁(SSE(ℤ₊), A) ≅ Aut(σ_A)/Simp(A), and this is the increasing union of the images H_s of π₁(C_s, A).

**Theorem A3.** H_s = π₁(SSE(ℤ₊), A) for some s iff Aut(σ_A)/Simp(A) is finitely generated.

*Proof.* (⇒) C_s is a finite complex (Lemma A1.1), so H_s is finitely generated. (⇐) Each of finitely many generators is represented by a loop lying in some C_{s_i}. Take s = max s_i. ∎

The dimension representation factors as Aut(σ_A) → Aut(σ_A)/Simp(A) → Aut(G_A, G_A⁺, Â) (survey Thm 8.2.2). So if its image is not finitely generated, the quotient Aut/Simp is not finitely generated, and the ℤ₊ tier-1 size bound fails at A. Whether that image is always finitely generated is the survey's Problem 7.8.4 (open). The survey cites Boyle–Lind–Rudolph, Example 6.9, for a primitive A whose full group Aut(G_A, G_A⁺, Â) is not finitely generated, but the image of the dimension representation is not known in that example.

## A4. Decidability is not a homotopy invariant

Let H ⊆ ℕ be the halting set with a computable enumeration (H_t)_t, and D ⊆ ℕ a decidable set that is infinite and coinfinite (as is H). Build two computably filtered graphs on vertices v_n, w_n (n ∈ ℕ), both entering at level n.
- K^D: the edge v_n w_n enters at level n if n ∈ D, and never otherwise.
- K^H: the edge v_n w_n enters at level max(n, t) if n ∈ H_t ∖ H_{t−1}, and never if n ∉ H.

Both filtrations are computable. In each union there are countably infinitely many arcs and countably infinitely many isolated points, so the two unions are homeomorphic CW complexes. In particular they have the same homotopy type and isomorphic fundamental groupoids, even after forgetting which vertex is which. Yet "v_n ∼ w_n" is decidable in K^D and is the halting problem in K^H. So no property of the homotopy type, or of the fundamental groupoid, of the union can be equivalent to decidability of components. The size-bound condition must be stated, as in A0–A1, in terms of the computable filtration. ∎

## A5. Verdict

Combining: the size-bound condition for Williams' problem is a tier-0 statement about π₀ of the size filtration, with a computable-modulus requirement (A1). It is not a finiteness property of the fundamental groupoid in any of three readings. It is not a property of the abstract groupoid at all (A4). The finite-stage π₁ condition is false for {0,1} (A2). For ℤ₊ that condition is equivalent to a different open problem, finite generation of Aut/Simp, which has no known relation to decidability (A3). The proposed restatement is therefore CORRECTED rather than confirmed. The "component count" reading is right, provided "count" means the computable stabilisation of components across the filtration.
