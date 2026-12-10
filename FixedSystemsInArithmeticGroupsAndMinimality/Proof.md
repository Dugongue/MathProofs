# Fixed universal systems in SL_n(ℤ), transfer, minimality: proofs

Status: informal, not independently audited.

Notation: e_ij the matrix unit, E_ij = I + e_ij, [x, y] = x^{−1}y^{−1}xy. Indices: 1, the *middle* indices 2, …, n − 1, and n. (W_e) a standard numbering of c.e. sets.

## 1. Theorem 1

### Lemma 1.1 (centraliser of E_1n)
x ∈ GL_n(ℤ) commutes with E_1n iff x_i1 = 0 for i ≠ 1, x_nj = 0 for j ≠ n, and x_11 = x_nn.

*Proof.* x commutes with E_1n iff x e_1n = e_1n x. Entrywise (x e_1n)_{ij} = x_{i1} δ_{jn} and (e_1n x)_{ij} = δ_{i1} x_{nj}. Comparing column j = n with i ≠ 1 gives x_i1 = 0; row i = 1 with j ≠ n gives x_nj = 0; the entry (1, n) gives x_11 = x_nn. ∎

So such x has block form (rows/columns 1 | middle | n)

  x = ( a  r  c ; 0  B  w ; 0  0  a ),  B ∈ M_{n−2}(ℤ), det x = a² det B.

### Lemma 1.2 (the set T)
t ∈ GL_n(ℤ) commutes with E_1k and E_kn for every middle k iff t = λI + μ e_1n with λ = ±1, μ ∈ ℤ. In SL_n(ℤ), λ^n = 1.

*Proof.* (t e_1k)_{ij} = t_{i1}δ_{jk}, (e_1k t)_{ij} = δ_{i1} t_{kj}: so t_i1 = 0 (i ≠ 1), t_kj = 0 (j ≠ k), t_11 = t_kk. Likewise from e_kn: t_ik = 0 (i ≠ k), t_nj = 0 (j ≠ n), t_kk = t_nn. Since n ≥ 3 there is at least one middle k, so all diagonal entries equal one λ; every middle row and middle column is λ times a unit vector; row n is λ e_n; row 1 has t_1k = 0 for middle k (column condition, 1 ≠ k) and t_1n = μ free. So t = λI + μ e_1n, det t = λ^n, and λ ∈ ℤ is a unit. ∎

### Proof of Theorem 1
Let x ∈ X_n, with block form as above (Lemma 1.1). Then x^{−1} = (a^{−1} ∗ ∗ ; 0 B^{−1} ∗ ; 0 0 a^{−1}) (B is invertible over ℤ because det x = a² det B = ±1). For middle j,

  x E_1j x^{−1} = I + (x e_1)(e_jᵀ x^{−1}) = I + a e_1 · (row j of x^{−1}) = I + a Σ_{k middle} (B^{−1})_{jk} e_1k + (∗) e_1n,

using that row j of x^{−1} is (0, row j of B^{−1}, ∗). The condition says this equals E_1j t_j with t_j ∈ T, i.e. (I + e_1j)(λI + μ e_1n) = λI + λ e_1j + μ e_1n. Comparing diagonals, λ = 1; comparing the entries (1, k), a (B^{−1})_{jk} = δ_jk for all middle j, k. Hence aB^{−1} = I, B = aI, a = ±1. Then x = a·(I + a^{−1}(r + w + c e_1n)) ∈ {±I}·H, and det x = a^n, so in SL_n(ℤ) with n odd a = 1.

Conversely let x = a h with a = ±1 (a^n = 1 in SL_n) and h = I + Σ r_k e_1k + Σ w_k e_kn + c e_1n ∈ H. Then x commutes with E_1n, and x E_1j x^{−1} = h E_1j h^{−1}. In H (with coordinates (r, w, c) and product (r, w, c)(r′, w′, c′) = (r + r′, w + w′, c + c′ + r·w′)), E_1j = (ε_j, 0, 0) and h E_1j h^{−1} E_1j^{−1} = [h^{−1}, E_1j^{−1}]-type central element = E_1n^{m} for some m ∈ ℤ, which lies in T (λ = 1, μ = m). So x ∈ X_n.

Commutators in H: [h, h′] = E_1n^{r·w′ − r′·w}, by the product formula. The form ω((r, w), (r′, w′)) = r·w′ − r′·w on ℤ^{2(n−2)} is the standard symplectic form, unimodular. Since ±I is central, [±h, ±h′] = [h, h′]. ∎

## 2. Theorem 2

FixedObjectUniversalityForDecisionProblems, Theorem 1.2 and Corollary 3.2 (proved there in full): for a unimodular form B on a lattice L (here L = ℤ^{2(n−2)}, B = ω), there is a fixed pattern Γ* of linear equations Σ ±B(u_i, v_j) = c_k (coefficients 0, ±1, at most three terms), with right sides fixed except c_{k_E} = e, c_{k_N} = n, solvable iff n ∈ W_e; the unknowns u_i, v_j range over L (two disjoint families, so alternation does not interfere).

Translate: for each unknown vector u_i, v_j take group unknowns x_i, y_j together with the equations of Theorem 1 forcing x_i, y_j ∈ X_n (each with its own auxiliary unknowns t). For each equation Σ ε_{ij} B(u_i, v_j) = c of Γ* write the group equation ∏ [x_i, y_j]^{ε_ij} = E_1n^{c} (the factors are central in ⟨X_n⟩, so their order is irrelevant). By Theorem 1 and the commutator formula, the group system is solvable iff the B-system is solvable (every vector of ℤ^{2(n−2)} is the image of an element of H; ±I does not change commutators). The constants are E_1j, E_kn (in the definition of X_n), E_1n^{c} with c ∈ {0, ±1} fixed, and E_1n^e, E_1n^n. The index-set statements follow as in Corollary 2.2 of the cited package.

For SL_2(ℤ) ≅ ℤ/4 ∗_{ℤ/2} ℤ/6: systems of equations with constants are decidable (Diekert–Elder, arXiv 1701.03297, Theorem 14.2, virtually free groups), uniformly in the input, so for every fixed system with exponent parameters the answer set is decidable. ∎

*Remark (what is and is not new).* Myasnikov and Sohrabi (Theorem 4.1) define every root subgroup T_km of GL_n(R), n ≥ 3, by equations with constants t_ij(1), which also yields UT_n and an e-interpretation of R, and (Theorem 7.1) Karp-equivalence of DP(G_n(ℤ)) with H10(ℤ). Theorem 1 is a shorter definition aimed at the Heisenberg subgroup only; Theorem 2's fixed-system form follows from either.

## 3. Proposition 3

(a) Myasnikov–Sohrabi, Theorem 7.9(2): for any finitely generated subgroup C of G_n(ℝ_c) the Diophantine problem in G_n(ℝ_c) with coefficients in C is decidable. Take C = SL_3(ℤ) (finitely generated). Then systems over SL_3(ℝ_c) with constants in SL_3(ℤ) ⊇ H_3(ℤ) are decidable, although DP(H_3(ℤ)) and DP(SL_3(ℤ)) are not: solutions escape into the overgroup. What does transfer: (i) if Y ⊆ G is defined by a system with constants and Y ≅ H′ as a group with H′ having undecidable DP, then substituting the definition reduces DP(H′) to DP(G) (this is Theorem 1 + 2); (ii) if H is a retract of G (ρ : G → H, ρ|_H = id) then a system over H is solvable in H iff it is solvable in G (apply ρ to a solution in G).

(b) Hyperbolic groups: nilpotent (indeed amenable) subgroups are virtually cyclic. CAT(0) groups: solvable subgroups are virtually abelian (the solvable subgroup theorem, in Bridson–Haefliger, Metric spaces of non-positive curvature). Right-angled Artin groups: every two-generator subgroup is free or free abelian (Baudisch 1981), while H_3(ℤ) is two-generated, non-abelian and not free. Mapping class groups of finite-type surfaces, hence braid groups: solvable subgroups are virtually abelian (Birman–Lubotzky–McCarthy 1983). (These are cited from standard references; theorem numbers were not re-checked.)

(c) A closed 3-manifold group that is nilpotent and not virtually abelian is, by the geometrisation of 3-manifolds, virtually a lattice ⟨a, b, z | [a, b] = z^d, [a, z] = [b, z] = 1⟩, d ≠ 0 (Nil geometry). For that lattice, the commutator map on the quotient by ⟨z⟩ is d·det, and the fixed system of CommutatorInterfaceForGroupEquations (Theorem 1.2, with right sides multiplied by d, §3 there) is universal. For a finite extension G of such a lattice Λ, the passage from Λ to G needs Λ (or a Heisenberg-type subset) to be definable by equations in G; we claim the fixed-system statement only for the lattices themselves. Gray–Levine (arXiv 2512.07690, abstract) prove undecidability of equations for the whole non-virtually-abelian class with non-negative orbifold Euler characteristic.

## 4. Proposition 4 (one fixed value is never enough)

Let the prescribed entries be c at every prescribed position except e at (i_0, j_0) and n at (k_0, l_0), distinct positions.

*Case c arbitrary, r ≥ 3.* Put u_i = (c, [i = i_0], [i = k_0]) for every row i and v_j = (1, (e − c)[j = j_0], (n − c)[j = l_0]) for every column j ([·] the indicator). Then u_i·v_j = c + [i = i_0][j = j_0](e − c) + [i = k_0][j = l_0](n − c), which is e at (i_0, j_0), n at (k_0, l_0) and c at every other position. The completion (u_i·v_j) has rank ≤ 3 ≤ r.

*Case c = 0, r ≥ 2.* If i_0 ≠ k_0 and j_0 ≠ l_0: u_{i_0} = e ε_1, v_{j_0} = ε_1, u_{k_0} = n ε_2, v_{l_0} = ε_2, all other vectors 0. If i_0 = k_0: u_{i_0} = (e, n), v_{j_0} = ε_1, v_{l_0} = ε_2, others 0. If j_0 = l_0: symmetric. In each case the prescribed zeros hold (the only nonzero products are the two parameter positions) and the rank is ≤ 2.

So every (e, n) is a yes-instance and the answer set is ℕ². Two distinct fixed values are necessary; FixedObjectUniversalityForDecisionProblems Theorem 4.3 shows that {0, 1} suffices at rank 3. ∎

## 5. Proposition 5

With one parameter: for the universal pattern P(e, n) of rank 3 fix e_0 with W_{e_0} = K; then n ↦ P(e_0, n) is Σ⁰₁-complete. With no parameter the object determines a single bit. ∎

## 6. Proposition 6

H_3(ℤ): Duchin–Liang–Shapiro (arXiv 1401.2471) decide every single equation, uniformly; so for every fixed single equation with exponent parameters the answer set is decidable, and no fixed single equation is universal. A fixed system is universal (CommutatorInterfaceForGroupEquations, Thm 1.2). Class two: SingleCommutatorEquationAndPluckerSections, Theorem 1 (one equation, two unknowns); one-unknown equations are decidable in every finitely generated class-two group (Repin 1984, as reported in arXiv 1401.2471 and 2009.10651). SL_n(ℤ): Theorem 2. ∎
