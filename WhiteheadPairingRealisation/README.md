# Every integral bilinear map is a first Whitehead pairing, exactly; explicit number-ring targets

**Status.** Informal, not independently audited. Written proofs in [Proof.md](Proof.md).

## Which problem of Manin's paper this addresses

F. Manin, *Rational homotopy type and computability*, Found. Comput. Math. 23 (2023), arXiv:2007.10632v3.

- **§8, end of the CP²#CP² example:** "One can construct similar (though perhaps less natural) examples for other number rings." Theorem 4 below gives, for every order 𝒪 of every number field (in particular every 𝒪_K), an explicit finite 8-dimensional complex and an explicit closed smooth 16-manifold whose first Whitehead pairing is the multiplication of 𝒪.
- **Theorem 8.1** gives a reduction from Q-BLIN(B_Y) to extension into Y. Theorems 1–2 answer the inverse question: every nonzero B occurs as B_Y, with Y a finite complex and also a closed smooth manifold. Theorem 5 records what "equivalent, not just at least as hard" means once Conjecture 7.2 is known.
- **Remark 7.11** calls the case where B : ℤⁿ × ℤⁿ → ℤⁿ has full rank in every direction "the most difficult situation". Corollary 3 realises every such B.

Two companion packages treat the other realisation questions. [HomogeneousSpaceWhiteheadPairings](../HomogeneousSpaceWhiteheadPairings/README.md) covers homogeneous spaces. [FourManifoldWhiteheadRings](../FourManifoldWhiteheadRings/README.md) covers Poincaré-duality constraints and highly connected manifolds.

## Definitions

Let Y be a simply connected finite complex that is not rationally an H-space. Let d be the least degree with a nonzero differential on V^d in its minimal model, and suppose the minimal P-degree κ of these differentials is 2. This is the case in all of Manin's §8 examples except CPⁿ. For a + b = d + 1, the **first Whitehead pairing in bidegree (a, b)** is

  W_Y^{a,b} : π_a(Y)/T × π_b(Y)/T → π_d(Y)/T,  (α, β) ↦ [α, β],

where T denotes torsion. In Manin's Lemma 8.5 the generators of V^d are dual to a basis of π_d(Y)/T, so in bases this map is exactly the bilinear map B of Theorem 8.1. The Andrews–Arkowitz formula applies because κ = 2. As a consequence, no scalings ρ₁, ρ₂ are needed.

**Equivalence.** Write B ∼ B′ if B′ = g ∘ B ∘ (P × Q) with P ∈ GL_m(ℤ), Q ∈ GL_n(ℤ) and g an injective ℚ-linear map defined on the span of the image. Lemma 0 shows that Q-BLIN(B) depends only on the ∼-class, and that the ∼-class is the same thing as the saturated kernel N_B = ker(B : ℤᵐ ⊗ ℤⁿ → ℤᵖ), taken up to GL_m(ℤ) × GL_n(ℤ).

## Results

**Theorem 1 (exact realisation by a finite complex).** Let B : ℤᵐ × ℤⁿ → ℤᵖ be any nonzero bilinear map. Let L be the 6-skeleton of the product cell structure on (S³)ᵐ, and put R = ⋁ⁿ S⁵. Define

  Y_B = (L ∨ R ∨ ⋁ᵖ S⁷) ∪ ⋃_{i,j} e⁸_{ij},  where e⁸_{ij} is attached along [α_i, β_j] − Σ_k B_k(e_i, f_j) σ_k.

This is a simply connected 8-dimensional CW complex with
1 + m + C(m,2) + n + p + mn cells, in dimensions 0, 3, 6, 5, 7 and 8 respectively. It has the following properties:
- it is rationally an H-space through degree 6;
- d = 7 and κ = 2;
- (3, 5) is the only bidegree carrying a first pairing;
- in the basis {σ_k} of π₇(Y_B)/T ≅ ℤᵖ, the pairing W^{3,5} equals B **exactly**, up to the global sign convention for Whitehead products.

There is also a kernel form Y_B^♭ with no 7-spheres. It has 1 + m + C(m,2) + n + rk N_B cells, its 8-cells are attached along a basis of N_B, and its pairing is ∼ B.

**Theorem 2 (closed smooth manifolds).** For every N ≥ 17 there is a compact smooth parallelisable N-manifold W ≃ Y_B with π₁(∂W) = 1. The boundary M_B = ∂W is a closed, smooth, simply connected, stably parallelisable (N−1)-manifold, and the inclusion M_B → W is 8-connected. Hence:
- π_k(M_B) ≅ π_k(Y_B) for k ≤ 7, compatibly with Whitehead products, so W_{M_B} = B exactly;
- for every finite pair (X, A) with cd(X, A) ≤ 8 and every f : A → M_B, f extends to X if and only if i ∘ f extends into Y_B.

So every nonzero bilinear map is the first Whitehead pairing of a closed smooth simply connected manifold, in every dimension ≥ 16.

**Corollary 3 (Remark 7.11).** Every B : ℤⁿ × ℤⁿ → ℤⁿ of full rank in every direction is the first Whitehead pairing of an explicit 8-complex and of a closed 16-manifold. This includes the multiplication of every order in every number field of degree n.

**Theorem 4 (explicit number-ring targets).** Let 𝒪 be an order of rank δ ≥ 1 in a number field K, for instance 𝒪_K. Take a ℤ-basis ω₁ = 1, ω₂, …, ω_δ with structure constants ω_iω_j = Σ_k c^k_{ij} ω_k. Let L, R be as above with m = n = δ. Define Y_𝒪 = (L ∨ R) ∪ {e⁸_{ij} : 1 ≤ i ≤ δ, 2 ≤ j ≤ δ}, with e⁸_{ij} attached along

  [α_i, β_j] − Σ_k c^k_{ij} [α_k, β₁].

Then:
- Y_𝒪 has 1 + δ + C(δ,2) + δ + δ(δ−1) cells, in dimensions 0, 3, 6, 5, 8;
- π₇(Y_𝒪)/T ≅ 𝒪, with β₁ ↦ 1;
- W^{3,5}(α, β) = αβ, the multiplication of 𝒪.

The instances of Manin's Theorem 8.1 for Y_𝒪 are exactly the Q-DIFF systems of Hilbert's tenth problem over 𝒪 with integer coefficients (Manin, Lemma 7.4 and Proposition 7.5). Extension into Y_𝒪, or into the closed 16-manifold M_𝒪 = ∂W, on pairs with cd ≤ 8 is therefore computably equivalent to H10(𝒪). It is undecidable, indeed c.e.-complete, by Koymans–Pagano (arXiv:2412.01768, Theorem 1.1, cited by name, not opened). For 𝒪 = ℤ[i] this recovers the CP²#CP² example in a less natural form.

**Theorem 5 (what "equivalent" can mean).** Let Y be any simply connected finite complex that is not rationally an H-space, with first degree d. Then extension into Y on pairs with cd ≤ d + 1 is many-one equivalent to each of the following:
- Q-BLIN(B), for every nonzero B;
- H10(R), for every infinite finitely generated commutative ring R;
- the halting problem.

So Manin's "at least as hard as Q-BLIN(B_Y)" upgrades to "equivalent" for every non-H target, and the many-one degree carries no information about B_Y.

**Proposition 6 (a finer invariant).** Say B ≤_lin B′ if there is an injective integral linear map g such that a system (a, c) is solvable for B exactly when (a, gc) is solvable for B′. Equivalent B are ≡_lin. Conversely, if B ≡_lin B′, then their radical quotients are rationally equivalent, and each embeds integrally in the other: B̄′ ∘ (P × Q) = g ∘ B̄ with P, Q injective integral. The proof forces frames, as in the frame lemma of [TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md).

**Proposition 7 (dependence on cohomology).** The ∼-class of W_Y^{a,b} is determined by the lattices π_a/T and π_b/T together with the rational cohomology ring of Y in degrees ≤ d + 1. Its kernel is the annihilator of the quadratic parts of the degree-(d+1) relations among the indecomposables. For closed manifolds, Poincaré duality constrains it only when d + 1 is the top dimension; see the four-manifold package. When d + 1 is below the top dimension there is no constraint, by Theorem 2.

## Prior art and credits

- Rational realisation of any graded Lie algebra, hence of any rational bilinear bracket, is classical: Quillen (1969), "Rational homotopy theory" (cited by name, not opened). What is added here is exact **integral** realisation by an explicit finite complex and by a closed smooth manifold, with the extension problem preserved.
- The mixed Whitehead group π_{a+b−1}(U ∨ V) ⊇ H_a(U) ⊗ H_b(V) is computed in [ManinExtensionComplexity/TwoDimensionThresholds.md](../ManinExtensionComplexity/TwoDimensionThresholds.md) §1. The same relative-Hurewicz argument is used here.
- Conjecture 7.2 is proved in [BilinearDiophantineUndecidability/PROOF.md](../BilinearDiophantineUndecidability/PROOF.md) and in [TopThirtyExtensions/Manin.md](../TopThirtyExtensions/Manin.md), which also gives the sharp threshold. The uniform extraction of B_Y and the c.e. upper bound are in [UniformTargetCompiler/Geometry.md](../UniformTargetCompiler/Geometry.md).
- Thickenings follow Wall, "Classification problems in differential topology IV: thickenings" (cited by name, not opened). The handle argument used is spelled out in Proof.md.

## Open questions

1. Does B ≡_lin B′ imply B ∼ B′ integrally? For example, μ_{ℤ×ℤ} and μ_{ℤ[C₂]} are rationally equivalent but not ∼. Are they ≡_lin?
2. Can the dimension 16 in Theorem 2 be lowered to 9 = d + 2 for all B, for example by surgery on the double?
3. Is there a polynomial-time version of Theorem 5 with the reductions uniform in B?
