# Proofs

Throughout, H¹(M; ℤ) = Hom(H_1(M), ℤ) is free of rank b_1. Fixing a basis identifies it with ℤ^b. The triple product μ_M(a, b, c) = ⟨a ∪ b ∪ c, [M]⟩ is integral, trilinear and alternating, because degree-1 classes anticommute. For T³ = ℝ³/ℤ³ we have H*(T³; ℤ) = Λ*(ℤ³)^∨, and μ_{T³}(a, b, c) = det(a, b, c). Under Λ²ℤ³ ≅ ℤ³ the cup product H¹ × H¹ → H² becomes the cross product.

## Lemma 1

Let v ∈ ℤ³. If v = 0, take p = q = 0. Otherwise write v = g·v′ with g ≥ 1 and v′ primitive. Let L = {x ∈ ℤ³ : ⟨x, v′⟩ = 0}. The map x ↦ ⟨x, v′⟩ is onto ℤ because v′ is primitive. So ℤ³ = ℤw ⊕ L for any w with ⟨w, v′⟩ = 1, and L is free of rank 2 with a basis p, q. Then (w, p, q) is a basis of ℤ³, so det(w, p, q) = ±1. The vector p × q is integral and orthogonal to p and q, hence to L, so it lies in ℚv′ ∩ ℤ³ = ℤv′. Write p × q = k·v′. Then ±1 = det(w, p, q) = ⟨w, p × q⟩ = k⟨w, v′⟩ = k. So p × q = ±v′, and v = (±p) × (g·q). ∎

## Lemma 2

Let ω ≠ 0 be an alternating trilinear form on V over an infinite field F, and suppose every contraction φ_z = ω(z, ·, ·) has rank ≤ 2, i.e. is decomposable: φ_z ∧ φ_z = 0 in Λ⁴V*.

*Step 1: any two contraction planes meet.* For z, z′ ∈ V and t ∈ F, φ_{z + tz′} = φ_z + tφ_{z′} is decomposable. So 0 = (φ_z + tφ_{z′})^{∧2} = φ_z^{∧2} + 2tφ_z ∧ φ_{z′} + t²φ_{z′}^{∧2} = 2t φ_z ∧ φ_{z′} for all t. (When char F = 2, use the polarised identity, i.e. the Plücker relation, directly. We need only char 0.) Hence φ_z ∧ φ_{z′} = 0. For nonzero decomposable φ_z = α ∧ β and φ_{z′} = γ ∧ δ this says α, β, γ, δ are linearly dependent, i.e. the planes P_z = ⟨α, β⟩ and P_{z′} = ⟨γ, δ⟩ in V* meet nontrivially.

*Step 2: pairwise meeting planes.* Let 𝒫 be a family of 2-dimensional subspaces of V* that pairwise meet. Then either all contain a common line, or all lie in a common 3-dimensional subspace. Proof: if 𝒫 has at most one plane, both hold. Otherwise take distinct P_1, P_2, meeting in a line ℓ and spanning a 3-space T. A plane P ∈ 𝒫 with ℓ ⊄ P meets P_1 and P_2 in lines ℓ_1 ≠ ℓ_2 (if ℓ_1 = ℓ_2 it would lie in P_1 ∩ P_2 = ℓ), both in T, so P = ℓ_1 + ℓ_2 ⊆ T. So every plane contains ℓ or lies in T. Suppose some P_3 contains ℓ but P_3 ⊄ T, and some P_4 ⊆ T does not contain ℓ. Then P_3 ∩ T = ℓ, so P_3 ∩ P_4 ⊆ ℓ ∩ P_4 = 0. This contradicts the hypothesis. ∎

*Step 3: common line is impossible.* Suppose every nonzero φ_z equals α ∧ β_z for one fixed α. For x, y ∈ ker α we get ω(z, x, y) = α(x)β_z(y) − α(y)β_z(x) = 0 for every z. Choose z_0 with α(z_0) = 1, so V = Fz_0 ⊕ ker α. Expand ω(a, b, c) multilinearly. Each term has either at least two arguments in ker α, and vanishes, or at least two arguments equal to z_0, and vanishes by alternation. So ω = 0, a contradiction.

*Step 4: common 3-space.* So all φ_z lie in Λ²T for a 3-dimensional T ⊆ V*. If x ∈ T^⊥ = {x ∈ V : τ(x) = 0 for all τ ∈ T}, then ω(z, x, y) = φ_z(x, y) = 0 for all z, y. So ω descends to V/T^⊥, which has dimension 3. Hence ω ∈ Λ³T, which is 1-dimensional, and ω is a multiple of τ_1 ∧ τ_2 ∧ τ_3: decomposable. ∎

**Integral form.** If μ is an integral alternating trilinear form on ℤ^b and μ ⊗ ℚ is decomposable, let R = {x : μ(x, ·, ·) = 0}. R is saturated of corank 3, ℤ^b/R ≅ ℤ³, and μ descends to an alternating trilinear form on ℤ³, which equals m·det for an integer m ≠ 0. Write π : ℤ^b → ℤ³ for the projection. Then μ(x, y, z) = m·det(πx, πy, πz).

## Theorem A

The cited input is FixedObjectUniversalityForDecisionProblems, Theorem D (fixed pattern) and Theorem B (index sets). There is one fixed partial integer matrix Π, with fixed entries in {0, 1} and two entries e and n, with the following property: there are u_1, …, u_a, v_1, …, v_c ∈ ℤ³ with ⟨u_i, v_j⟩ = Π_{ij} on the specified entries iff n ∈ W_e. That is, one-term systems for the standard pairing on ℤ³ with this pattern are universal.

**Part 2, T³ and decomposable μ.** Given the pattern Π, form the triple-product table T_Π in unknowns u_i, p_j, q_j ∈ ℤ³ with prescriptions det(u_i, p_j, q_j) = Π_{ij} for each specified entry (i, j).
- If (u, v) solves Π, choose p_j, q_j with p_j × q_j = v_j by Lemma 1. Then det(u_i, p_j, q_j) = ⟨u_i, p_j × q_j⟩ = Π_{ij}.
- If (u, p, q) solves T_Π, put v_j = p_j × q_j. Then ⟨u_i, v_j⟩ = Π_{ij}.
So T_Π is realisable iff n ∈ W_e. For decomposable μ = m·π*det on ℤ^b, prescribe μ(u_i, p_j, q_j) = m·Π_{ij}, i.e. the right sides are multiplied by the fixed integer m. A solution in ℤ^b projects by π to a solution of T_Π. A solution of T_Π lifts along π (π is onto), because μ only sees π. No constants are used.

**Part 3, non-decomposable μ.** By Lemma 2 (over ℚ; ranks do not change from ℤ to ℚ) there is z ∈ ℤ^b such that the integral alternating form ω(x, y) = μ(z, x, y) has rank ≥ 4. RankLawForIntegralBilinearForms gives a fixed universal one-term table for every integral bilinear form of rank ≥ 3. Its prescriptions ω(x_i, y_j) = c are triple-product prescriptions μ(z, x_i, y_j) = c with the one constant class z.

**Part 1** is immediate. Combined with Theorem B of FixedObjectUniversality, the index-set statements follow, because the answer set of the fixed table in n is exactly W_e. ∎

## Theorem B

A one-commutator system over N_{n,2} is a finite set of equations [U, V] = c with U, V unknowns or constants and c ∈ γ_2 = Λ²ℤ^n. The commutator depends only on the images x, y ∈ ℤ^n = N_{n,2}^{ab}, and equals x ∧ y. Group elements with prescribed images always exist. So solvability of the system is equivalent to solvability of x_i ∧ y_j = c_{ij} over ℤ^n, which is the cup-product problem H¹(T^n) × H¹(T^n) → H²(T^n). OneCommutatorSystemsAndFibres, 2.1, proves decidability. The argument there: a nonzero x ∧ y = c confines x and y to the plane of c, and the problem then splits into independent determinant systems per plane, solved by the rank-2 decision procedure. The proof is modulo Diekert–Elder. For a fixed σ, ⟨x ∪ y, σ⟩ is an integral alternating form. Its rank is even, so it is 2 or ≥ 4, and the rank law applies. On T³ the form x ↦ ⟨x ∪ y, σ⟩ is (x, y) ↦ ⟨x × y, s⟩ for s ∈ ℤ³ dual to σ, whose rank is 2 when s ≠ 0. ∎

## Theorem C

H̃*(X; ℤ) is a nonunital ring, finitely generated as an abelian group because X is a finite complex. Apply FullGateLawForExistentialUniversality, Prop R2 (equivalently GMO Theorem 1.1 together with Koymans–Pagano): the problem is decidable iff the products are all torsion, i.e. iff the rational cup product on H̃*(X; ℚ) = H̃*(X; ℤ) ⊗ ℚ vanishes. In the universal case, Theorem P of that package gives the fixed system.

*Manifolds.* Let M be closed orientable of dimension n. If H^k(M; ℚ) ≠ 0 for some 0 < k < n, Poincaré duality makes H^k × H^{n−k} → H^n ≅ ℚ nondegenerate, so some product is nonzero. Otherwise H̃*(M; ℚ) is concentrated in degree n, and products land in degree ≥ 2n > n, so they vanish. *Tori:* H*(T^n; ℚ) is the exterior algebra on n degree-1 generators, and x_1 x_2 ≠ 0 iff n ≥ 2. *Lie groups:* H*(G; ℚ) is an exterior algebra on rank(G) odd-degree generators (Hopf), so a nonzero product exists iff rank ≥ 2. ∎

## Remarks on sharpness

- Theorem A, Part 2, uses no constants. Part 3 uses one. Whether Part 3 also holds without constants is open; a one-term table cannot pin a class without them.
- The contrast in Theorem D cannot be explained by "rank": all five problems live on the same lattice ℤ³. What separates them is whether the output values can be added through a further unknown. That is the content of the gate law.
