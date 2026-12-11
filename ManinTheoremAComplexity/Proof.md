# Proofs

Notation: π_n = π_n(Y). H_d = ∏_{n=2}^{d} K(π_n, n) and Y_d are the Postnikov data of Manin §4. The maps u_d: H_d → Y_d, v_d: Y_d → H_d and act_d, and the integer r_d, are built with the explicit multipliers of [ManinTheoremAEffectiveBounds](../ManinTheoremAEffectiveBounds/Proof.md) (Theorem 2 there). In particular the following hold:
- v_d u_d ≃ χ_{r_d};
- act_d(o, y) = y strictly;
- v_d ∘ act_d ≃ add ∘ (χ_{r_d}, v_d) by a homotopy relative to o × Y_d.

## 1. Proof of Theorem 1

**Preprocessing (deterministic, polynomial for fixed d under (PT)).** Compute Y_n for n ≤ d with evaluable k-invariants (arXiv:1211.3093, Theorem 4.1). Check (∗) by testing whether each k_n has finite order in the computed group H^{n+1}(Y_{n−1}; π_n). Run the induction of the companion package. At each stage it computes finitely many cohomology groups of products and mapping cylinders in degrees ≤ d+2, reads off their exponents, and sets q₀, q₁, q₂ (and q₃, q₄ at n = d). It then solves one lifting-extension problem whose obstruction is known to vanish (arXiv:1307.6444, Proposition 3.7), or one extension of cohomology classes over a mapping cylinder. Each exponent is the exponent of a finitely generated group computed in polynomial time, so it has polynomially many bits. Therefore so do the q_i and r_d, and evaluating χ_q on cochains is polynomial. Finally compute the d-truncated Moore–Postnikov tower P_d → ⋯ → P_0 = H_d of v_d (arXiv:1307.6444, Theorem 3.3), with evaluable Postnikov invariants. Its fibre F = hofib(v_d) has finite π_j for j ≤ d and π_j = 0 for j > d. Indeed, v_d is a rational equivalence between d-types, and π_d(F) injects into π_d(Y_d) with image the kernel of multiplication by the degree of v_d, which is finite. So the orders |π_j(F)| are computed in polynomial time and have polynomial bit length.

Next compute G = ⊕_{n≤d} H^n(X,A; π_n) with a Smith-normal-form basis g_1, …, g_m given by explicit cocycles. Decide by Hermite normal form whether v_d f extends to some ψ₀: X → H_d; this is a linear Diophantine system, Manin's Lemma 6.1. If it does not extend, reject.

**Certificate.** It consists of integers 0 ≤ a_i < r_d, and of cochains z_j ∈ C^j(X; π_j(F)) for 1 ≤ j ≤ d agreeing on A with the stage-j components of the lift determined by f. Its size is polynomial.

**Verification.** Form ψ = ψ₀ + Σ a_i g_i as a simplicial map X → H_d (cochain addition). Check that the z_j define a lift of ψ through the tower. By arXiv:1307.6444, Proposition 3.7, maps into P_j = P_{j−1} ×_{K(π_j(F), j+1)} E(π_j(F), j) over a given map to P_{j−1} are exactly the cochains c with δc equal to the Postnikov invariant evaluated on the given map. So the check is δz_j = k_j^F(ψ, z_{<j}), simplex by simplex. This is polynomial under (PT).

**Soundness.** An accepted certificate gives a map X → P_d over ψ that equals the f-induced lift on A. The comparison Y → Y_d → P_d is (d+1)-connected. It is an equivalence Y_d ≃ P_d over H_d, and Y → Y_d is (d+1)-connected. The obstructions to lifting relative to A lie in H^{j+1}(X, A; π_j(fibre)) with j ≥ d+1, so they vanish because cd(X,A) ≤ d+1. Homotopy extension then turns the homotopy-relative lift into an exact extension of f.

**Completeness.** Let e: X → Y be an extension of f, and push it to Y_d. Since [X, H_d]^{v_d f} is a torsor for G under addition, v_d e ≃ ψ₀ + β relative to A for some β ∈ G. Write β = r_dγ + Σ a_i g_i with 0 ≤ a_i < r_d. On a finite cyclic summand of order o_i < r_d, use 0 ≤ a_i < o_i. Put e′ = act_d ∘ (−γ, e), where −γ: X → H_d is constant at o on A. Then e′ extends f, because act_d(o, ·) = id. Since (4.3) commutes up to homotopy relative to o × Y_d, we get v_d e′ ≃ −r_dγ + v_d e ≃ ψ₀ + Σ a_i g_i relative to A. A homotopy relative to A from v_d e′ to the simplicial ψ lifts through the Kan fibration P_d → H_d relative to A. This yields a strict lift of ψ that agrees with the f-induced lift on A, and its cochains z_j form an accepting certificate. ∎

Remark. Completeness uses that (4.3) holds relative to o × Y_d (companion package, Proposition 5). Without it, the coset representative would be correct only up to the image of H^{*−1}(A; π_*) → H^*(X, A; π_*).

## 2. Proof of Theorem 2

**The 3-type of M.** M = S² ∪₃ e³ has π₂ = Z/3. Let M_n be its Postnikov stages, so M₂ = K(Z/3, 2). The map M → M₃ is an isomorphism on π_{≤3} and π₄(M₃) = 0, so it is 4-connected and H⁴(M₃; F₃) → H⁴(M; F₃) = 0 is injective. Hence H⁴(M₃; F₃) = 0. The mod-3 cohomology of K(Z/3, 2) in degree 4 is F₃·ι², since the generators ι, βι and P¹ι have degrees 2, 3 and 6. The Serre exact sequence of K(π₃, 3) → M₃ → K(Z/3, 2) reads

  H³(K(π₃,3); F₃) →τ H⁴(K(Z/3,2); F₃) → H⁴(M₃; F₃) = 0.

So the transgression hits ι², and the k-invariant k₃ ∈ H⁴(K(Z/3,2); π₃) is nonzero with image a unit multiple of ι². In fact π₃(M) = Γ(Z/3) = Z/3 and k₃ = ±ι². We use only this consequence: a map a: Z → K(Z/3, 2) lifts to M₃ iff a² = 0 in H⁴(Z; F₃). Relative to a subcomplex B of dimension ≤ 2, the relative obstruction lies in H⁴(Z, B; F₃) ≅ H⁴(Z; F₃) and maps to ±a². For 4-dimensional Z, lifts from M₃ to M₄ are unobstructed (H⁵ = 0) and M → M₄ is 5-connected. Hence

  f: B → M extends to Z iff the class a_f ∈ H²(B; Z/3) extends to some a ∈ H²(Z; Z/3) with a² = 0. (2.1)

**The gadget.** In π₃(S²_0 ∨ S²_u ∨ S²_v) = Z η₀ ⊕ Z η_u ⊕ Z η_v ⊕ Z[ι₀,ι_u] ⊕ Z[ι₀,ι_v] ⊕ Z[ι_u,ι_v] put

  φ = η_u + η_v − η₀ − [ι_u, ι_v].

For W = (S²_0 ∨ S²_u ∨ S²_v) ∪_φ e⁴ with dual classes x₀, x_u, x_v and top class w, the Hopf invariants and Whitehead products give x_i² = c_i w and x_i x_j = c_{ij} w. Here c_i is the coefficient of η_i, and c_{ij} is the coefficient of [ι_i, ι_j], because [ι_i, ι_j] is the attaching map of the top cell of S² × S². So

  (a₀x₀ + a_u x_u + a_v x_v)² = (a_u² + a_v² − a₀² − 2a_u a_v) w = ((a_u − a_v)² − a₀²) w.

Fix once a simplicial model of W: a triangulated S³, a simplicial approximation of φ into ∂Δ³ ∨ ∂Δ³ ∨ ∂Δ³, and its mapping cone. Given Γ = (V, E), let X_Γ be the wedge of one copy S²_v = ∂Δ³ for each v ∈ V and one S²_0, with one copy of the cone of φ for each edge uv, glued along S²_0 ∨ S²_u ∨ S²_v. After one barycentric subdivision this is a simplicial complex with O(|V| + |E|) simplices, and dim X_Γ = 4. Put A = S²_0, and let f: S²_0 → M be the inclusion of the 2-cell, representing 1 ∈ π₂(M) = Z/3.

**Cohomology.** X_Γ has cells in dimensions 0, 2 and 4 only. So H²(X_Γ; F₃) = F₃^{V ∪ {0}}, H⁴(X_Γ; F₃) = F₃^E, and the cup square on the edge cell e = uv is ((a_u − a_v)² − a₀²) w_e. Classes on A extend to X_Γ freely, and a|_A = a_f means a₀ = 1. Two maps X_Γ → K(Z/3, 2) relative to A with the same class are homotopic relative to A, because H¹(A; Z/3) = 0 and H²(X_Γ, A) → H²(X_Γ) is injective.

By (2.1), the classes realized by extensions of f are exactly the a with a₀ = 1 and (a_u − a_v)² = 1 for every edge uv. In F₃ we have t² = 1 iff t ≠ 0, so these are exactly the proper colourings v ↦ a_v ∈ F₃. This proves (a) and (b).

For S² ∪_{3η} e⁴ the same argument works with integral classes. Here π₂ = Z, π₃ = Z/3, k₃ = ±(ι² mod 3) by the same injectivity argument applied to H⁴(Y; Z/3) = Z/3 (on which x² ≡ 0), and the target is rationally CP², so (∗) holds through d = 4. Every residue vector lifts to an integral class. ∎

## 3. Proof of Theorem 3

(i) For d = 2 and cd(X, A) ≤ 3: lifting from Y₂ = K(π₂, 2) to Y meets obstructions only in H^{j+1}(X, A; π_j) with j ≥ 3, which vanish. So f extends iff f*ι₂ ∈ H²(A; π₂) lies in the image of H²(X; π₂). This is a linear Diophantine system on cochains, solvable in polynomial time by Hermite normal form; f*ι₂ is computed from a simplicial representative of Y → K(π₂, 2) (arXiv:1211.3093, Theorem 4.1). For d ≥ 3, the target M satisfies (∗) through d and pairs of dimension 4 ≤ d+1 are allowed. By Theorem 2(a), 3-colouring reduces to EXT(M). Membership is Theorem 1.

(ii) For d ≥ 4, the pairs (X_Γ, S²) have cd = 4 ≤ d, so they are inputs of the computation half of Theorem A. Nonemptiness of [X_Γ, M]^f is 3-colourability, which is NP-hard. Membership in NP follows from Theorem 1 or from the fixed-target result. The map Γ ↦ (X_Γ, f) is parsimonious between proper 3-colourings and realized classes, and counting 3-colourings is #P-complete. Any output from which emptiness (respectively the realized degree-2 classes modulo 3) can be read off in polynomial time would decide 3-colourability (respectively count 3-colourings) in polynomial time. ∎

## 4. Proof of Theorem 4

Fix d, D ≥ d and inputs with dim X ≤ D. Steps A–B (the induction) are polynomial in |Y| by §1 and are constant when Y is fixed. Step C is a Hermite normal form computation. Step D runs over |G/r_dG| ≤ r_d^{g} cosets, where g ≤ Σ_{n≤d} (number of n-simplices) · (number of cyclic factors of π_n) = O(|X|·|Y|^{O(1)}). For each coset ψ = ψ₀ + φ_N it enumerates the lifts through the Moore–Postnikov tower of v_d. Following Manin's proof of Theorem 5.1(h), each stage contributes at most |H^j(X, A; π_j(F))| ≤ |π_j(F)|^{#j-simplices} candidates, which is 2^{poly} in total. Steps E–F compare candidates in pairs, against the at most r_d^{g} elements of G of order dividing r_d. Each comparison is one relative homotopy test, polynomial for fixed D under (PT) (arXiv:1312.2337, Theorem C). All counts are 2^{poly(|X| + |Y|)}. When Y is fixed, r_d and the |π_j(F)| are constants and g = O(|X|), so they are 2^{O(|X|)}. The lower bound is Proposition EXP: X = #ⁿCP² has O(n) simplices and yields at least 3^{n−2} orbits for Y = S² ∪_{3η} e⁴. ∎
