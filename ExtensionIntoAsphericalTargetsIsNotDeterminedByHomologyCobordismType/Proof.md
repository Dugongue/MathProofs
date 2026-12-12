# Proofs

Status: informal, not independently audited.

## 0. Setting

EXT(Y): given a finite simplicial pair (X, A) and a simplicial map f: A → Y, decide whether f extends to a continuous map X → Y. DP(G): given a finite system of equations w_i(x_1, …, x_r; c_1, …, c_s) = 1 with unknowns x_j and constants c_k ∈ G (words in fixed generators), decide solvability in G. K is the halting set and W_e the e-th c.e. set.

Inputs, cited as stated:
- **[FSU]** FixedSystemUniversalityInNilpotentGroups, Theorem 3.1: every finitely generated nilpotent group that is not virtually abelian has a fixed finite system S(e, n) of equations whose constants are fixed except two constants g₁ᵉ, g₂ⁿ (g₁, g₂ fixed), with S(e, n) solvable ⟺ n ∈ W_e. (Proved there modulo the framework theorem resting on the proof of Manin's Conjecture 7.2 and Koymans–Pagano 2412.01768.)
- **[RS/DG]** Rips–Sela (Invent. Math. 120, 1995): DP with constants is decidable in torsion-free hyperbolic groups. Dahmani–Guirardel (J. Topol. 3, 2010): the same for all hyperbolic groups, uniformly in a presentation.
- **[DM]** Diekert–Muscholl (IJAC 16, 2006): DP with constants is decidable in every right-angled Artin group.
- **[My]** Myers (Trans. AMS 278, 1983): every closed oriented 3-manifold is (integral) homology cobordant to a closed hyperbolic 3-manifold.
- **[St]** Stallings (J. Algebra 2, 1965): a homomorphism inducing an isomorphism on H₁ and an epimorphism on H₂ induces isomorphisms π/γ_k → π′/γ_k for all k.
- **[BLM]** Birman–Lubotzky–McCarthy (Duke 50, 1983): solvable subgroups of mapping class groups of finite-type surfaces are virtually abelian. We apply it to Mod(S_{0,5}), which contains B₄/⟨Δ²⟩ (cap the boundary of the 4-marked disc by a once-marked disc; the kernel of B₄ → Mod(S_{0,5}) is the centre ⟨Δ²⟩).
- **[Kaz]** Kazachkov 2611.37215 Thm 1.5 (via FreeGenerationOfBraidsAndTheFourStrandWall Thm A): fixed f.g. H ≤ A(C₅) and H₄ ≤ PB₄ with undecidable membership.

## 1. Theorem 1 (dictionary)

**Theorem 1.** Let Y be a finite connected aspherical simplicial complex and G = π₁(Y, y₀). There are computable reductions EXT(Y) ≤ DP(G) and DP(G) ≤ EXT(Y). The second produces pairs with dim X = 2 and A a wedge of circles.

*Proof.* Fix a spanning tree T of the 1-skeleton of Y. For each vertex y of Y let τ_y be the tree path from y₀ to y. An edge path p in Y from y to y′ then defines the element ⟨p⟩ = [τ_y p τ_{y′}⁻¹] ∈ G, a word in the standard generators (edges outside T), computable.

(EXT ≤ DP.) Let (X, A, f) be given. We may treat each component of X separately; a component of X that does not meet A always admits an extension (constant map), so assume X connected and A ≠ ∅. Any extension can be homotoped rel A so that each vertex of X ∖ A goes to y₀ (Y is connected and the homotopy extension property holds), and on each edge of X ∖ A it is then an edge path up to homotopy rel endpoints. Introduce an unknown x_ε ∈ G for each oriented edge ε of X not in A, with ε going from v to v′; it stands for ⟨g(ε)⟩, where vertices of A go to f(v) and vertices outside A go to y₀. For edges of A put constants c_ε = ⟨f(ε)⟩. For each 2-simplex σ of X not in A with boundary edges ε₁ε₂ε₃ write the equation z_{ε₁} z_{ε₂} z_{ε₃} = 1, with z = x or c. The map g on the 1-skeleton extends over σ iff its boundary loop is null-homotopic, iff the product of the three groupoid elements is trivial, iff the equation holds in G (the conjugation by tree paths cancels around a loop). Extension over simplices of dimension ≥ 3 is unobstructed because π_k(Y) = 0 for k ≥ 2. Conversely, a solution (x_ε) is realised by edge paths representing τ_v⁻¹-conjugates, which gives g on the 1-skeleton and then on the 2-simplices. So f extends iff the system is solvable.

(DP ≤ EXT.) Given a system with unknowns x_1, …, x_r and constants c_1, …, c_s, let A = ⋁_{k=1}^{s} S¹_k with f mapping S¹_k to an edge loop at y₀ representing c_k (subdivide the circle as needed; f is simplicial). Let X₁ = A ∨ ⋁_{j=1}^{r} S¹_j and attach one 2-cell along the word w_i for each equation (triangulated). A map X₁^{(1)} → Y extending f is, up to homotopy rel A, a choice of x_j ∈ G, and it extends over the 2-cell i iff w_i(x; c) = 1. ∎

## 2. Theorem 2 (nilmanifolds)

Let N = Γ∖𝔑 be a compact nilmanifold; Γ is finitely generated, torsion-free and nilpotent, and N = K(Γ, 1) is triangulable by a finite complex.

*(i) Tori.* If Γ is abelian, Γ ≅ ℤᵈ and N is a torus. DP(ℤᵈ) is a system of linear Diophantine equations, decidable by Smith normal form. By Theorem 1, EXT(N) is decidable for all pairs, so in every dimension.

*(ii) Non-tori.* A torsion-free nilpotent group with an abelian subgroup of finite index is abelian. (If A ≤ Γ is abelian of index m, then for all g, h the powers g^{m!}, h^{m!} lie in A and commute; in a torsion-free nilpotent group, commuting powers imply commuting elements, by uniqueness of roots — Malcev.) So a non-abelian Γ is not virtually abelian and [FSU] gives S(e, n). Apply the construction DP ≤ EXT of Theorem 1 to S(e, n), choosing for the constants g₁ᵉ and g₂ⁿ the circles S¹_{g₁}, S¹_{g₂} mapped by f_{e,n} = ℓ_{g₁} ∘ (z ↦ zᵉ) and ℓ_{g₂} ∘ (z ↦ zⁿ), where ℓ_g is a fixed edge loop representing g. (Realise z ↦ zᵉ simplicially on a subdivided circle; then f_{e,n} is a simplicial map from a subdivision of A*.) The other constant circles and all of X* are fixed, because the shape of S(e, n) does not depend on (e, n). So f_{e,n} extends ⟺ S(e, n) is solvable ⟺ n ∈ W_e.

*(iii) Index sets.* With R_e = {n : f_{e,n} extends} = W_e for every e, the index-set complexities follow verbatim from FixedObjectUniversalityForDecisionProblems, Theorem B: R_e = ∅ is Π⁰₁-complete, finite Σ⁰₂-complete, cofinite and decidable Σ⁰₃-complete, Turing-complete Σ⁰₄-complete (classical index-set computations for W_e, Soare). ∎

*Comparison with Theorem F(1)(b) of 2612.00484.* For nilpotent Y with d₀(Y) = 1 (Γ not virtually abelian), Theorem F gives a fixed boundary map f_Y on a wedge A_Y and Σ⁰₁-completeness as X varies over 2-dimensional complexes. Theorem 2 fixes X* and A* and varies only two degrees. It also gives every c.e. set as an answer set, not just one complete set.

## 3. Theorem 3 (decidable aspherical targets)

If G = π₁Y is hyperbolic, DP(G) with constants is decidable by [RS/DG] (G is torsion-free because Y is a finite-dimensional K(G, 1)). If G is a right-angled Artin group, DP(G) is decidable by [DM]. Theorem 1 transfers decidability to EXT(Y) on all finite pairs. Closed hyperbolic manifolds, closed surfaces of genus ≥ 2 and Salvetti complexes S(Γ) are finite aspherical complexes with such fundamental groups. ∎

## 4. Corollary 4 (Heisenberg versus hyperbolic)

Let N_H be the Heisenberg nilmanifold, π₁ = H₃(ℤ) = ⟨a, b | [a, b] central⟩. By [My] there are a closed hyperbolic 3-manifold M and a compact oriented 4-manifold W with ∂W = M ⊔ −N_H such that both inclusions induce isomorphisms on H_*(−; ℤ).

1. *Cohomology rings and Massey products.* The inclusions i: M → W and j: N_H → W induce ring isomorphisms on H^*(−; ℤ), so (i^*)(j^*)⁻¹ is a ring isomorphism H^*(N_H) → H^*(M). Massey products are natural, and the isomorphisms identify the indeterminacy subgroups, so Massey products correspond as well.
2. *Malcev completion.* Apply [St] to π₁(M) → π₁(W). It is an isomorphism on H₁. On H₂: H₂(π₁M) = H₂(M) because M is aspherical, H₂(M) → H₂(W) is an isomorphism, and H₂(W) → H₂(π₁W) is onto (Hopf); so H₂(π₁M) → H₂(π₁W) is onto. The same holds for N_H. By [St], π₁(M)/γ_k ≅ π₁(W)/γ_k ≅ H₃(ℤ)/γ_k for all k. For k ≥ 3 the right side is H₃(ℤ), so the Malcev completions of π₁(M) and of H₃(ℤ) agree, the 1-minimal models agree, and the quantity d₀ read from them equals 1 in both cases.
3. *Opposite extension problems.* EXT(N_H) is strongly universal on one fixed 2-dimensional pair by Theorem 2, since H₃(ℤ) is non-abelian. EXT(M) is decidable in every dimension by Theorem 3, since π₁(M) is hyperbolic.

So no invariant of the homology cobordism class, the integral cohomology ring with Massey products, or the nilpotent tower of π₁ determines whether EXT of an aspherical target is decidable. ∎

## 5. Corollary 5

Surfaces. Let Σ_g be closed of genus g ≥ 2. Cup product Λ²H¹(Σ_g; ℚ) → H²(Σ_g; ℚ) maps a space of dimension g(2g − 1) onto ℚ, so its kernel is nonzero: the first relation among indecomposables sits in degree 2. For a nilpotent target, Theorem F would put the cutoff at dimension 2. But π₁Σ_g is hyperbolic, so EXT(Σ_g) is decidable in every dimension (Theorem 3). Configuration space: see Prop 6(c). ∎

## 6. Proposition 6 (four points in the plane)

Y₄ = UConf₄(ℂ) is aspherical with π₁ = B₄ (Fox–Neuwirth) and has the homotopy type of a finite complex (the Fox–Neuwirth/Salvetti cell structure). Arnold: H^*(B₄; ℚ) ≅ H^*(S¹; ℚ).

(a) By Theorem 1, EXT(Y₄) ≡ DP(B₄). We do not know whether DP(B₄) is decidable.

(b) *No central commutators.* Suppose a, x ∈ B₄ and z = [a, x] is central and nontrivial. B₄ is torsion-free, so z has infinite order, and ⟨a, x⟩ is a quotient of H₃(ℤ) in which the central generator has infinite order. A nontrivial normal subgroup of a nilpotent group meets the centre nontrivially, and the centre of H₃(ℤ) is generated by the central generator, so ⟨a, x⟩ ≅ H₃(ℤ). Map it to B₄/⟨Δ²⟩ ≤ Mod(S_{0,5}). The image is solvable, hence virtually abelian [BLM]. H₃(ℤ) is not virtually abelian, so the kernel H₃(ℤ) ∩ ⟨Δ²⟩ is nontrivial; it is central in H₃(ℤ), hence equals ⟨zᵏ⟩ for some k ≠ 0, and zᵏ = Δ^{2l} with l ≠ 0. Apply the abelianisation ab: B₄ → ℤ (ab(σ_i) = 1): ab(zᵏ) = 0 because z is a commutator, while ab(Δ^{2l}) = 12l ≠ 0. Contradiction. So a central commutator in B₄ is trivial, and the second-centre interface of [FSU] (Theorem 2.1 there needs [ζ₂(G), G] of infinite order) is empty in B₄.

(c) *Lifting.* Let H₄ = ⟨h_1, …, h_s⟩ ≤ PB₄ be the fixed subgroup of [Kaz], W = ⋁_{i=1}^{s} S¹ and j: W → Y₄ the map sending the i-th circle to a loop representing h_i. Based lifting problem: given a based loop γ in Y₄, is there a based loop γ′ in W with j ∘ γ′ ≃ γ rel basepoint? This holds iff [γ] ∈ j_*(π₁W) = H₄, so it is Σ⁰₁-complete. As a relative extension problem: let Cyl(j) be the mapping cylinder, with W ⊂ Cyl(j) and Cyl(j) ≃ Y₄. Take X = D² with boundary split into arcs ∂₁, ∂₂ meeting at two points, and prescribe the map on ∂₁ by γ (both endpoints at the basepoint of W). A map of pairs (D², ∂₂) → (Cyl(j), W) extending it exists iff γ is homotopic rel endpoints into W, iff [γ] ∈ H₄. If the loops are power-marked, γ = γ₀ aᵉ γ₁ bⁿ γ₂, then R_e is ∅ or an arithmetic progression (CancellationForcesCosetAnswerSetsInFixedSubgroupMembership, Result 1). ∎

## 7. Proposition 7 (Salvetti complex of the pentagon)

S(C₅) is a finite K(A(C₅), 1). By Theorem 3, EXT(S(C₅)) is decidable in every dimension. Lifting through j: ⋁S¹ → S(C₅), with circles mapped to the generators of Kazachkov's fixed subgroup H, is Σ⁰₁-complete by the argument of Prop 6(c). So the same target is decidable for extension and undecidable for lifting through a fixed map. This is the topological form of Proposition D of SubgroupMembershipIsUndecidableInAutF2AndOutF3. ∎
