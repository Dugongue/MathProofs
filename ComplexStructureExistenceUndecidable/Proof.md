# Proofs

Conventions. All complexes are finite simplicial. Cohomology is integral unless stated otherwise. T_N(K) denotes the computable finite model V_m(ℝ^N)/K of BK from [LieGroupBundleClassificationComputable](../LieGroupBundleClassificationComputable/Proof.md) §1, with N large compared with dim X. Bundles are given by simplicial classifying maps into T_N(SO(4)). The map BU(2) → BSO(4) (realification with its complex orientation) is modelled by the O(N)-equivariant polynomial map T_N(U(2)) = O(N)·(P₀, J₀) → T_N(SO(4)) = O(N)·(P₀, vol₀), (P, J) ↦ (P, ½ω_J ∧ ω_J), where ω_J = ⟨J·, ·⟩ on im P. Here vol₀ = ½ω_{J₀} ∧ ω_{J₀}, the complex orientation. This map is converted to a simplicial map by §1.6 of the companion proof. Its homotopy fibre is SO(4)/U(2) ≅ S² through the stable range of the models.

## 1. Characteristic classes in rank 4

**1.1 Spin(4).** Spin(4) = SU(2) × SU(2) acting on ℍ = ℝ⁴ by v ↦ λvρ̄. Choose maximal tori with Chern roots ±t (left) and ±s (right). Then the SO(4) roots are x₁ = t + s, x₂ = t − s, and

  p₁ = x₁² + x₂² = 2t² + 2s²,  e = x₁x₂ = t² − s².

With a := c₂(left) = −t² and b := c₂(right) = −s², this reads p₁ = −2(a + b) and e = b − a. Sign conventions for e and the identification of left and right do not matter below: every later formula is used only up to a universal sign σ, see 2.4.

**1.2 U(2).** For a complex rank-2 bundle V with Chern roots y₁, y₂ the realification has x_i = y_i, so

  p₁(rV) = c₁² − 2c₂,  e(rV) = c₂  (complex orientation),  w₂(rV) = c₁ mod 2.

Hence p₁(rV) + 2e(rV) = c₁(V)².

**1.3 Spin bundles over our complexes.** Let X be a simply connected 4-complex with H³(X) = 0 and H⁴(X) free. BSpin(4) = ℍP^∞ × ℍP^∞ is 3-connected. For dim X ≤ 4, [X, ℍP^∞] = [X, S⁴] = H⁴(X) (S⁴ → ℍP^∞ is 7-connected; Hopf's theorem). So [X, BSpin(4)] = H⁴(X)², via (a, b). The map [X, BSpin(4)] → [X, BSO(4)] is injective: lifts through BSpin(4) → BSO(4), a fibration with fibre K(ℤ/2, 1), differ by H¹(X; ℤ/2) = 0. Its image is the set of spin bundles. Since H⁴(X) is torsion-free, (a, b) is recovered from (p₁, e) by a + b = −p₁/2, b − a = e. *So a spin rank-4 bundle over X is determined by (p₁, e).*

**1.4 Lemma (complex structures on spin bundles).** Let X be as in 1.3, with H²(X) free, and let E be the spin bundle with invariants (a, b). Then E admits a complex structure inducing its orientation iff there is z ∈ H²(X) with

  z² = −a,  and then c₂ = b − a, c₁ = 2z.

*Proof.* Suppose rV ≅ E as oriented bundles. Then w₂(rV) = 0, so c₁(V) ≡ 0 mod 2. As H²(X) is free and H³ = 0, c₁ = 2z (the mod-2 reduction H² → H²(;ℤ/2) has kernel 2H²). By 1.2, e(E) = c₂ and p₁(E) = 4z² − 2c₂, so 4z² = p₁ + 2e = −4a. Torsion-freeness of H⁴ gives z² = −a. Conversely, given z with z² = −a, every pair (c₁, c₂) ∈ H² × H⁴ is realised by a U(2)-bundle over a 4-complex. Indeed L_{2z} ⊕ ℂ has c₁ = 2z and c₂ = 0, and c₂ is adjusted by pinching off elements of π₄(BU(2)) = ℤ on the 4-cells, whose generator has c₂ = ±1. Take c₁ = 2z, c₂ = b − a. Then rV is spin with the same (p₁, e) as E, so rV ≅ E by 1.3. ∎

(With the sign conventions of 1.1 the condition reads z² = −a. Section 2 only uses that it reads z² = σa for a fixed σ ∈ {±1}.)

## 2. The reduction (Theorem 1(b))

**2.1 The complexes.** Given a Q-SYM instance (a^q_{ij})_{q ≤ s, i<j ≤ r}, (b_q), let

  X = ⋁_{i=1}^r S²_i ∪ ⋃_{q=1}^s e⁴_q, with e⁴_q attached along Σ_{i<j} a^q_{ij}[ι_i, ι_j].

It is simply connected. Its cellular cochain complex has zero differential, so H² = ℤ^r with basis x_i, H³ = 0 and H⁴ = ℤ^s with basis e*_q. Cup products: π₃(⋁S²_i) is free on the η_i and the [ι_i, ι_j] (Hilton). For a 4-cell attached by α, ⟨x_i x_j, e⟩ for i < j is the coefficient of [ι_i, ι_j] in α, up to a universal sign ε, and ⟨x_i², e⟩ is the coefficient of η_i. This is the cup-product description of S²_i ∨ S²_j ∪_{[ι_i,ι_j]} e⁴ = S² × S², and of ℂP². Hence

  x_i x_j = ε Σ_q a^q_{ij} e*_q  (i < j),  x_i² = 0,

and for z = Σ z_i x_i:

  z² = 2ε Σ_q (Σ_{i<j} a^q_{ij} z_i z_j) e*_q.

X is a finite simplicial complex after the standard simplicial realisation of Whitehead products and their sums, as in Čadek et al.

**2.2 The bundles.** Let γ₀ ∈ π₄(T_N(SO(4))) be the image of the generator of π₄(T_N(SO(3))) ≅ π₃(SO(3)) = ℤ, under the model of SO(3) ⊂ SO(4) (stabiliser of e₄). A simplicial representative of a generator is computable (Manin–Weinberger Prop. 2.1(b), citing Filakovský–Franek–Wagner–Zhechev; opened in Manin–Weinberger). The bundle represented by γ₀ is ℝ ⊕ E₃. It is spin, and since Spin(3) sits diagonally in SU(2) × SU(2), it has a = b. Write (a, b)(γ₀) = (τ, τ) with τ = ±1. For integers c_q let E_c be the bundle classified by X → X/X^{(2)} = ⋁_q S⁴_q → T_N(SO(4)), sending S⁴_q to c_q·γ₀. Then E_c = ℝ ⊕ E₃(c), a = b = τ Σ_q c_q e*_q, e(E_c) = 0 and p₁(E_c) = −4a. The map X → X/X^{(2)} is an isomorphism on H⁴ because H³(⋁S²) = H⁴(⋁S²) = 0.

**2.3 Equivalence.** By 1.4, E_c admits a complex structure inducing its orientation iff some z satisfies z² = σ'a. Here σ' collects the convention signs of 1.1 and 1.4. Substituting 2.1 and 2.2, this is

  2ε Σ_{i<j} a^q_{ij} z_i z_j = σ' τ c_q  for all q.

Choose c_q = 2σ b_q with the universal sign σ := εσ'τ. Then the condition is exactly Σ_{i<j} a^q_{ij} z_i z_j = b_q for all q, i.e. the Q-SYM instance. Since e(E_c) = 0 and a = b, the bundle with reversed orientation has the same invariants (p₁, −e) = (p₁, 0), so Ē_c ≅ E_c. Hence "some complex structure, either orientation" is equivalent to the same system.

**2.4 The sign.** σ ∈ {±1} is a constant determined by the conventions and by the deterministic choice of the generator in 2.2. One of the two maps (a, b) ↦ (X, E_{2b}) and (a, b) ↦ (X, E_{−2b}) is therefore a computable many-one reduction from Q-SYM. (σ can also be computed by evaluating p₁ on γ₀ with Pontryagin cochains, as in Manin–Weinberger Prop. 2.5; this is not needed for the reduction to exist.) Q-SYM is undecidable (Čadek–Krčál–Matoušek–Vokřínek–Wagner, Lemma 2.1, quoted by Manin as Lemma 7.1). Their reduction from Hilbert's tenth problem is many-one, so Q-SYM is c.e.-complete. The complex-structure problem is c.e.: search for a map X → T_N(U(2)) and a homotopy of its composite with the given map, or decide homotopy by Filakovský–Vokřínek. Hence it is c.e.-complete. ∎

## 3. Dimension ≤ 3 (Theorem 1(a))

The relative minimal model of BU(2) → BSO(4) over Λ(p₁, e) (the base model is free with zero differential) is Λ(p₁, e) ⊗ Λ(x₂, z₃), Dx = 0, Dz = x² − p₁ − 2e. *Check:* its cohomology is ℚ[p₁, e, x]/(x² − p₁ − 2e) = ℚ[x, e] ≅ ℚ[c₁, c₂] with x ↦ c₁, e ↦ c₂, matching 1.2. The fibre model Λ(x, z), dz = x², is S². D is affine-linear (indeed zero) on V^{≤2}, and Dz has the V-quadratic term x², so d_f = 3. By the repository's Theorem D ([FibrewiseLifting.md §7.4](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md)) applied with d = 2 to the finite model map T_N(U(2)) → T_N(SO(4)), whose relative model agrees with the above through the stable range, lifting is decidable for cd(X, A) ≤ 3. In particular it is decidable for dim X ≤ 3, which is Theorem 1(a). (For A = ∅ this is also Epelbaum, arXiv:2406.07788, Theorem 5.1, opened: the relative model is linear through dim X ≤ 2. Dimension 3 needs Theorem D, which allows the top degree d + 1.)

## 4. Closed manifolds (Theorem 1(c))

Let X be a complex from §2 and q ≥ 9. A rational general-position simplicial embedding X ⊂ ℝ^q exists since 2·4 + 1 ≤ q. It is found by search, and embeddedness is decidable by linear algebra. Let N be a second-derived regular neighbourhood. It is a compact PL q-manifold collapsing to X, so the inclusion X ⊂ N is a homotopy equivalence with retraction r_N: N → X. Let M = N ∪_∂ N be its double, with fold map ρ: M → N. M is a closed PL q-manifold. It is smoothable, since N is a codimension-0 submanifold of ℝ^q (smoothing theory, cited by name); only the PL structure is used. π₁(M) = 1, because ∂N → N is a π₁-isomorphism in codimension q − 4 ≥ 3 and van Kampen applies. Put E_M = (r_N∘ρ)*E. If E has a complex structure V, then (r_Nρ)*V is one for E_M. Conversely, let i: N → M be one copy. Then ρ∘i = id_N, so i*E_M = r_N*E, and a complex structure on E_M restricts to one on r_N*E. Pulling back along the homotopy equivalence X ⊂ N gives one on E. So E_c has a complex structure iff E_M does, and §2 gives c.e.-hardness for closed simply connected q-manifolds. All constructions are computable, including the triangulation of M and the classifying map of E_M. ∎

## 5. Rank 2n (Theorem 2)

**5.1 The relative model.** H*(BSO(2n); ℚ) = ℚ[p₁, …, p_{n−1}, e], H*(BU(n); ℚ) = ℚ[c₁, …, c_n]. Realification gives e ↦ c_n and

  Σ_k (−1)^k p_k = (Σ_i c_i)(Σ_j (−1)^j c_j), i.e. p_k = Σ_{i+j=2k} (−1)^{k+j} c_i c_j = (−1)^k·2c_{2k} + (terms c_ic_j with 0 < i, j < 2k).

Build a relative model over ΛW = Λ(p₁, …, p_{n−1}, e). For 2k ≤ n − 1 the relation for p_k has the linear term ±2c_{2k}, so c_{2k} is eliminated: no generator, and c_{2k} is read as the polynomial solving the relation. The odd-index classes c_i (i < n) become fibre generators with D = 0, and c_n = e. For each k with 2k ≥ n there is no linear fibre term, and a generator z_{4k−1} is added with

  Dz_{4k−1} = p_k − Σ_{i+j=2k} (−1)^{k+j} c_i c_j  (with c_n = e, c_{>n} = 0, eliminated c_{2l} substituted).

The relations for k ≥ ⌈n/2⌉ eliminate the p_k they contain, a regular sequence. So the cohomology is ℚ[p_{<⌈n/2⌉}, e, c_odd] with the c_{2l} as above, which is ℚ[c₁, …, c_n]: the model is correct. All generators below degree 4⌈n/2⌉ − 1 are closed, and the first z has a nonlinear differential. Hence d_f(n) = 4⌈n/2⌉ − 1, and the model is untwisted below d_f (D(V^{<d_f}) = 0). Examples: n = 2: Dz₃ = x² − p₁ − 2e (§3). n = 3: Dz₇ = p₂ − (c₁² − p₁)²/4 + 2c₁e, fibre ℂP³. n = 4: Dz₇ = p₂ − 2e − (c₁² − p₁)²/4 + 2c₁c₃.

**5.2 Decidable side.** Theorem D (repository) with d = d_f − 1 gives decidability for cd(X, A) ≤ d_f(n).

**5.3 Hard side for n even (≥ 4).** Let d = d_f = 2n − 1 and v = z_{2n−1}. The monomials of Dv containing fibre generators are:
- c_i c_{n−i} with i odd (both fibre generators): P-degree 2;
- terms from substituted c_{2l} c_{n−2l}, of P-degree ≥ 2. The P-degree-2 ones have the form p_l·c_{n−2l}, with one base factor.

So κ = 2 and the monomial c₁c_{n−1} satisfies (F2) with no fixed slots. (F3) is automatic (κ ≤ 3), and (F1) holds since D(V^{<d}) = 0. Θ(u, v) = ±2⟨c₁, u⟩⟨c_{n−1}, v⟩ + (other odd pairs), for u ∈ π₂F and v ∈ π_{2n−2}F. The terms p_l·c_{n−2l} contribute 0 because the base map on the product of the two variable spheres is constant, and the D₀-term vanishes. So (F4) holds. The W-linear part of D is λ(v) = p_{n/2} ± 2e ≠ 0. π_{2n−1}F ⊗ ℚ is spanned by the dual of z_{2n−1} alone (the only fibre generator in that degree), so im(∂ ⊗ ℚ) = π_{2n−1}F ⊗ ℚ ⊇ span im Θ. Theorem F′ of [FibrewiseLifting.md](../ManinExtensionComplexityAndFibrewise/FibrewiseLifting.md) §6 then gives c.e.-completeness with A = ∅ at cd = d + 1 = 2n. That theorem is informal; this part is "proved modulo Theorem F′".

**5.4 n odd.** For n odd the lowest-P-degree fibre monomials of Dz_{2n+1} are c₁·e and p_l·c_{n+1−2l}, all linear in the fibre. A two-fibre-factor monomial first appears at P-degree 3, e.g. p₁c₁²/2 for n = 3. So (F2) fails and no hard instance is claimed. ∎

## 6. Self-check

- The cup-square system: x_i² = 0 because the attaching maps contain no η_i, so z² has only cross terms, with the factor 2. That factor is absorbed by choosing c_q even, which is why E_c is taken with c_q = 2σb_q.
- Torsion: H³ = 0 and H⁴ free make all characteristic-class arguments exact, and the spin lift is unique.
- Orientation: a = b forces e = 0, so orientation reversal does not change the question.
- What is used from outside: Q-SYM undecidability (CKMVW Lemma 2.1, as quoted in Manin), Hopf's theorem, computability of π₄ representatives, and the repository's Theorem D (dim ≤ 3) and Theorem F′ (rank ≥ 8).
