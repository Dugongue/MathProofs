# Proofs

Notation. d₁ = 13, d₂ = 17, d₃ = 221 = 13·17, k_j = ℚ(√d_j), L = ℚ(√13, √17), G = Gal(L/ℚ) ≅ (ℤ/2)². H_j = Gal(L/k_j) are the three subgroups of order 2. Over L put x_{j,±} = a_j ± √d_j b_j. Then (a_j ± √d_j b_j)² = (a_j² + d_j b_j²) ± 2a_j b_j √d_j, so the equations of C say exactly that

 x_{j,±}² = t ∓ √d_j s  (j = 1, 2, 3), with s = −2a_j b_j, t = a_j² + d_j b_j² independent of j. (∗)

## 0. Generalized Fermat structure

The six linear forms ℓ_{j,±}(s, t) = t ∓ √d_j s have pairwise distinct zeros z = t/s ∈ B = {±√13, ±√17, ±√221}. They span a 2-dimensional space, so (∗) is equivalent to: (x_i²)_i lies on the line Λ = {(ℓ_i(s, t))_i} ⊂ ℙ⁵. That is four independent quadrics x_i² = α_i x₀² + β_i x₁² after eliminating (s, t). This is the standard model of a generalized Fermat curve of type (k, n) = (2, 5): a smooth irreducible complete intersection with the group H = {x_i ↦ ε_i x_i}/{±1} ≅ (ℤ/2)⁵, and quotient map π: C → Λ ≅ ℙ¹, (s : t), a Galois cover of degree 32 branched exactly over B, with stabiliser ℤ/2 at each of the 16 points above each branch point (HKLP §2, Theorem 2 and facts (1)–(5) before it). Riemann–Hurwitz: 2g − 2 = 32·(−2) + 6·16 = 32, so g = 17. The change of coordinates (a, b) ↔ x is defined over L and invertible, so C is smooth, projective and geometrically irreducible over ℚ. The map π is defined over ℚ, since s = −2a₁b₁ and t = a₁² + 13b₁².

For C′ the same holds with π′ = (s′ : t′) = (−34a₁b₁ : 17(a₁² + 13b₁²)). Over ℚ(√17) the map

 ψ: C′ → C, (a₁, b₁, a₂, b₂, a₃, b₃) ↦ (√17a₁, √17b₁, a₂, b₂, a₃, b₃)

is an isomorphism: (√17a₁)² + 13(√17b₁)² = 17(a₁² + 13b₁²) = a₂² + 17b₂², and (√17a₁)(√17b₁) = 17a₁b₁ = a₂b₂. The other two equations are checked the same way. Also π ∘ ψ = π′. So C′ is a twist of C and has the same properties.

## 1. Local isomorphisms (Theorem 1, first half)

**Claim.** At every place v of ℚ, at least one of 13, 17, 221 is a square in ℚ_v.
- v = ∞: all are positive.
- v = 2: 17 ≡ 1 (mod 8), so 17 ∈ ℚ₂*².
- v = 13: 17 ≡ 4 = 2² (mod 13), a nonzero square, and Hensel applies.
- v = 17: 13 ≡ 64 = 8² (mod 17), and Hensel applies.
- v = p ∤ 2·13·17: 13 and 17 are p-adic units, and 𝔽_p*/𝔽_p*² has order 2. If 13 and 17 are both non-squares, then 221 is a square.

Explicit ℚ_v-isomorphisms C′ → C:
- (i) If r = √17 ∈ ℚ_v: ψ itself.
- (ii) If u = √13 ∈ ℚ_v: (a₁, b₁, a₂, b₂, a₃, b₃) ↦ (a₁, b₁, b₂, a₂/17, u b₃, u a₃/221).
 Check: b₂² + 17(a₂/17)² = (a₂² + 17b₂²)/17 = a₁² + 13b₁². b₂·a₂/17 = a₂b₂/17 = a₁b₁. (u b₃)² + 221(u a₃/221)² = 13(a₃² + 221b₃²)/221 = (a₃² + 221b₃²)/17 = a₁² + 13b₁². (u b₃)(u a₃/221) = a₃b₃/17 = a₁b₁.
- (iii) If w = √221 ∈ ℚ_v: (a₁, b₁, …) ↦ (w b₁, w a₁/13, a₂, b₂, a₃, b₃).
 Check: 221b₁² + 13·221a₁²/169 = 17(a₁² + 13b₁²) = a₂² + 17b₂². (w b₁)(w a₁/13) = 17a₁b₁ = a₂b₂.

Each is an invertible linear map of ℙ⁵ over ℚ_v that carries the equations of C′ to those of C. ∎

## 2. Cohomology (Theorem 2)

Let X = {x_{j,±}} with its G_ℚ-action. The stabiliser of x_{j,+} is G_{k_j}, so 𝔽₂[X] = ⊕_j Ind_{k_j}^ℚ 𝔽₂, and the action of G_ℚ on H by conjugation (σ h σ⁻¹ in coordinates) is the permutation action on sign vectors. So H = 𝔽₂[X]/𝔽₂·𝟙 with 𝟙 = (1, …, 1). Write 𝔽₂ = μ₂. The exact sequence 0 → 𝔽₂ → 𝔽₂[X] → H → 0 (diagonal) gives

 ℚ*/ℚ*² → ⊕_j k_j*/k_j*² → H¹(ℚ, H) → …,

where the middle term comes from Shapiro and Kummer, and the first map is (q ↦ (q, q, q)). The same sequence holds over each ℚ_v, with k_j ⊗ ℚ_v.

**The class.** Let c be the image of (17, 1, 1). It is the cocycle σ ↦ ψ^σ ψ⁻¹ of C′: for σ(√17) = −√17, ψ^σ ψ⁻¹ changes the signs of x_{1,+} and x_{1,−}, i.e. it is the vector χ₁₇(σ)·(e_{1,+} + e_{1,−}), whose Shapiro component on the first orbit is χ₁₇|_{G_{k₁}} ↔ 17 ∈ k₁*/k₁*².

**c ≠ 0 in H¹(ℚ, H).** Otherwise (17, 1, 1) = (q, q, q) mod squares for some q ∈ ℚ*. Now k₂*² ∩ ℚ* = ℚ*² ∪ 17ℚ*² and k₃*² ∩ ℚ* = ℚ*² ∪ 221ℚ*², so q ∈ ℚ*². Then 17 ∈ k₁*² ∩ ℚ* = ℚ*² ∪ 13ℚ*², which is false.

**c is locally trivial.** By §1 one of (i)–(iii) holds at v. In case (i), (17, 1, 1) ≡ (1, 1, 1). In case (ii), (17, 1, 1) ≡ (17, 17, 17): 17 is a square in k₂ ⊗ ℚ_v ∋ √17, and in k₃ ⊗ ℚ_v ∋ √221 = u√17. In case (iii), 17 = 221/13 = (w/√13)² is a square in k₁ ⊗ ℚ_v, so (17, 1, 1) ≡ (1, 1, 1).

**Ш¹(ℚ, H) ≅ ℤ/2.** A locally trivial class restricts on G_L to a homomorphism G_L → H (trivial action) that kills every decomposition group of L. By Chebotarev it is zero. By inflation–restriction the class comes from H¹(G, H). From 0 → 𝔽₂ → 𝔽₂[X] → H → 0 over G:
- H¹(G, 𝔽₂[X]) = ⊕_j Hom(H_j, 𝔽₂) = 𝔽₂³. The image of Hom(G, 𝔽₂) = 𝔽₂² is {(φ|_{H₁}, φ|_{H₂}, φ|_{H₃})}. Its nonzero elements have exactly two nonzero entries, since a nonzero φ kills exactly one H_j. So the cokernel is 𝔽₂.
- H²(G, 𝔽₂) = span{x², xy, y²} → ⊕_j H²(H_j, 𝔽₂) = 𝔽₂³ has matrix rows x² ↦ (1, 0, 1), xy ↦ (0, 0, 1), y² ↦ (0, 1, 1) for H₁ = ker y, H₂ = ker x, H₃ = ker(x + y). It has rank 3, so it is injective.

Hence H¹(G, H) = 𝔽₂ and Ш¹(ℚ, H) ⊆ 𝔽₂. It contains c ≠ 0.

**Image in Aut.** See §3: the fibre of H¹(ℚ, H) → H¹(ℚ, Aut C_ℚ̄) over the trivial class is trivial. ∎

## 3. No ℚ-isomorphism (Theorem 1, second half)

**Uniqueness.** HKLP (arXiv 1409.3063) Theorem 3: for (k − 1)(n − 1) > 2 (here 1·4 = 4) and characteristic 0, H is the only generalized Fermat group of type (k, n) of the curve. Hence H is normal in Aut(C_ℚ̄), and the exact sequence 1 → H → Aut → G₀ → 1 holds, with G₀ ⊂ PGL₂(ℚ̄) the stabiliser of B (HKLP, after Remark 7).

**Möbius maps over ℚ preserving B.** Let γ ∈ PGL₂(ℚ) with γ(B) = B. Put a = √13, b = √17, so that B = {±a, ±b, ±ab}. Since γ commutes with Galois, γ(a) ∈ B ∩ ℚ(√13) = {±a}, and similarly γ(b) ∈ {±b}, γ(ab) ∈ {±ab}. Also γ(−a) = −γ(a).
- Suppose γ(a) = a. Then γ fixes a and −a. In w = (z − a)/(z + a), γ is w ↦ λw. If γ(b) = b, γ fixes three points and γ = 1.
- If γ(b) = −b: w(−b) = 1/w(b), so λ = w(b)⁻². Now γ(ab) = ±ab with w(−ab) = 1/w(ab).
 - λ = 1 forces w(b)² = 1, i.e. a = 0 or b = 0. Impossible.
 - λ = w(ab)⁻² gives w(ab) = ±w(b), i.e. (b − 1)/(b + 1) = ±(b − a)/(b + a). The sign + gives 2ab = 2b, so a = 1. The sign − gives 2b² = 2a, so √13 = 17. Both are impossible.
- If γ(a) = −a, apply the above to (z ↦ −z) ∘ γ.

So G₀(ℚ) = {1, z ↦ −z}. The map γ̃: (a_j, b_j) ↦ (a_j, −b_j) is a ℚ-automorphism of C (and of C′) with π ∘ γ̃ = −π. It lifts z ↦ −z.

**Conclusion.** Let φ: C′ → C be a ℚ-isomorphism. H′ = ψ⁻¹Hψ is the generalized Fermat group of C′, with quotient map π′. Then φH′φ⁻¹ is a generalized Fermat group of type (2, 5) of C, so it equals H by uniqueness. Hence φ maps fibres of π′ to fibres of π and induces γ ∈ Aut(ℙ¹) with π ∘ φ = γ ∘ π′, defined over ℚ and with γ(B) = B. By the previous step γ = 1 or γ = −z. Replacing φ by γ̃⁻¹ ∘ φ, we may assume π ∘ φ = π′. Then h = φ ∘ ψ⁻¹ ∈ Aut(C_ℚ̄) satisfies π ∘ h = π ∘ φ ∘ ψ⁻¹ = π′ ∘ ψ⁻¹ = π, so h ∈ H. From φ = hψ and φ^σ = φ we get ψ^σψ⁻¹ = (h^σ)⁻¹h for all σ ∈ G_ℚ. So the class c is a coboundary in H¹(ℚ, H), contradicting §2.

The same argument, with C′ replaced by any twist by a cocycle in H, shows that the fibre of H¹(ℚ, H) → H¹(ℚ, Aut) over the base point is trivial. This is the exactness statement of Serre, Galois Cohomology I §5.5, made explicit with δ(γ̃) = 1. ∎

## 4. Theorem 3

x ∈ Ш_K₀(ℚ), because isomorphic varieties have equal classes in K₀(Var_{ℚ_v}). The proofs of Theorems 2 and 3 of LocalGlobalKernelOfTheGrothendieckRingFromHyperbolicTwists use only the following:
- (a) C and C′ are smooth projective geometrically connected curves of genus ≥ 2 over the base field, and C ≇ C′ over it;
- (b) a curve of genus 1 has no non-constant map to C;
- (c) Lemma 1.3 of PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing, de Franchis, Larsen–Lunts, and Chebotarev over the base field.

(a) is Theorem 1. (b) holds by Riemann–Hurwitz, since 17 > 1. (c) is valid over ℚ. So:
- LL(xⁿ) = Σ_j (−1)^j binom(n, j) {C^{n−j} × C′^j} has coefficient 1 at {Cⁿ}, so xⁿ ≠ 0.
- The functional λ = "coefficient of {C}" kills the ideal of torsor and zero-dimensional differences, and λ(LL(x)) = 1. ∎

## 5. Theorem 4

**Family.** Let p ≠ q be primes with (p/q) = (q/p) = 1 (by reciprocity this forces p ≡ 1 or q ≡ 1 (mod 4)) and with one of p, q, pq ≡ 1 (mod 8). Replace (13, 17, 221) by (p, q, pq) and the twist 17 by q.
- At 2 one of p, q, pq is a square. At p, q is a nonzero square mod p. At q, p is a square mod q. At other odd primes the 𝔽_ℓ*/𝔽_ℓ*² argument applies. At ∞ all are positive. So §1 goes through, with maps (i)–(iii) built from √q, √p, √pq in place of √17, √13, √221 (the constants 17, 13, 221 in the formulas become q, p, pq).
- §2: q ∉ ℚ*² ∪ pℚ*², and the rank computation is independent of p, q.
- §3: with a = √p and b = √q, the obstructions are a = 1 and a = b² = q, both false.

Choosing p ≡ 1 (mod 8) and then q in a residue class mod 4p (Dirichlet) gives infinitely many pairs. The example p = 13, q = 17 satisfies everything.

**Necessity.** If G_ℚ acts trivially on A = Aut(X_ℚ̄), then H¹(ℚ, A) = Hom(G_ℚ, A)/conjugation. A class trivial at v is a homomorphism φ with φ(G_{ℚ_v}) = 1, after conjugation; conjugation does not change triviality on a subgroup. If φ is trivial on every decomposition group, then on its finite image every element is a Frobenius (Chebotarev), so φ = 1. ∎

**Side lemma (the size remark of the README).** Let G = (ℤ/2)² and M an 𝔽₂[G]-module of dimension ≤ 3. Then ker(H¹(G, M) → ∏_{C cyclic} H¹(C, M)) = 0. Proof: Ш is additive in direct sums. The indecomposables of dimension ≤ 3 are:
- 𝔽₂: Ш = 0, since a homomorphism trivial on all cyclic subgroups is trivial.
- The three 2-dimensional modules inflated from G/K with K of order 2: M is free over G/K, so H¹(G/K, M) = 0 and restriction to K is injective.
- Ω^{±1}𝔽₂: dimension shifting gives H¹(Ω⁻¹) ≅ H²(·, 𝔽₂), whose restriction to the three cyclic subgroups is injective (the rank-3 matrix of §2), and H¹(Ω) ≅ Ĥ⁰(·, 𝔽₂) = 𝔽₂, which restricts isomorphically.

These are all, by the classification of 𝔽₂[V₄]-modules (odd-dimensional indecomposables are the Heller shifts Ω^n𝔽₂; cited by name). For our H (dimension 5), the restriction to each H_j kills the generator (§2), so Ш ≠ 0. ∎

## 6. Corollary 5

- Given 25: C and C′ are curves of genus ≥ 2, so they lie in the hyperbolic subring, and N_ℚ is the point-count measure of PointCountingMeasuresOnTheHyperbolicPartOfTheGrothendieckRing (Theorem B there, from 25; for curves Faltings suffices). The points (1 : 0 : ±1 : 0 : ±1 : 0) lie on C (s = 0, t = 1), so #C(ℚ) ≥ 4.
- Over z = ∞ (s = 0), C′ has no rational point: s = 0 forces a_j b_j = 0 for all j, and then t = 17a₁² or 17·13b₁² would have to equal a₂² or 17b₂², and also a₃² or 221b₃², with a nonzero vector. Each option forces a ratio among 17, 13·17, 221, 1 to be a rational square, which fails.
- Given 16: the effective Mordell bound for curves over ℚ (applied to a plane model of C′, obtained by projection) bounds the height of every point of C′(ℚ) explicitly. A finite search decides C′(ℚ) = ∅.
We did not perform the search. ∎

## Self-check

- The only external input in Theorem 1 is HKLP Theorem 3 (uniqueness, hence normality, of the generalized Fermat group). It is stated over any algebraically closed field of characteristic 0 and applies to C_ℚ̄.
- In §3, γ ∈ PGL₂(ℚ) maps √13 into B ∩ ℚ(√13). This uses γ(σ(z)) = σ(γ(z)), valid for Möbius maps with rational coefficients.
- §2 uses only the exact sequence H¹(𝔽₂) → H¹(𝔽₂[X]) → H¹(H), so no Brauer-group input is needed for c ≠ 0 or for local triviality.
- In §5, both conditions (p/q) = 1 and (q/p) = 1 are needed (local squares at q and at p). They are compatible only if p or q ≡ 1 (mod 4).
