# Proofs

Notation as in the README. F is a number field with an embedding ι: F → ℂ. "Variety" means separated reduced scheme of finite type over F. For a smooth projective connected X, {X} is its stable birational class.

## 0. Inputs

- **(LL)** Larsen–Lunts: for a field of characteristic 0 there is a ring homomorphism K₀(Var_F) → ℤ[SB_F] sending [X] to {X} for every smooth projective connected X. Here ℤ[SB_F] is the free abelian group on stable birational classes of smooth projective connected varieties, with product induced by ×. (Cited by name. Over non-closed fields of characteristic 0 as stated by Lin–Shinder, arXiv 2207.07389 §2; not opened.)
- **(K)** A rational map from a smooth variety to a projective variety whose base change to F̄ contains no rational curve is a morphism. (Kollár's book, cited by name.)
- **(KO)** Kobayashi–Ochiai: a variety has only finitely many dominant rational maps to a given variety of general type. (Cited by name.)
- **(V)** If f: S → B is a surjective morphism of projective varieties whose base B and general fibre are of general type, then S is of general type. (Viehweg / Kollár, subadditivity when the base is of general type; cited by name.)
- **25, HyperbolicFinite** (read from BombieriLangConjecture.lean): for a number field k with k → ℂ and a set G of homogeneous polynomials over k in N variables, if every holomorphic f: ℂ → ℂ^N with f(z) ≠ 0 and g(f(z)) = 0 for all g ∈ G has pairwise proportional values, then for every number field F ⊇ k the set of F-points of the projective scheme {G = 0} is finite.
- **25, BombieriLang**: for a projective variety V over a number field k (prime homogeneous ideal) whose function field is of general type, and every number field F ⊇ k, there is a homogeneous G ∉ I(V) vanishing at all F-points of V.
- **28, Count** (UniformBombieriLang.lean): for k algebraically closed of characteristic 0, σ ≥ N, a field K ⊂ k of degree ≤ σ over ℚ (case t = ∅), and an affine X ⊂ k^N cut out by polynomials of degree ≤ σ all of whose points ξ (over any extension) generate a field of general type over k, #(X ∩ K^N) ≤ ack(23, σ+1).
- **32, Torsion** (TorsionConjecture.lean): for an abelian variety A of dimension ≤ g over a number field K of degree ≤ d, #A(K)_tors ≤ (ack(6, g+9)·d)^{ack(6, g+9)}.

**Fidelity flag (once).** 25 and 28 define "general type" by hand (pluricanonical forms regular at all divisorial valuations, resp. a derivation formulation), and 32 defines abelian varieties by hand (proper geometrically integral group objects over Spec K). We read them as the standard notions; this identification was not checked line by line.

## 1. Rigidity lemmas

**Lemma 1.1.** Members of H⁺ contain no rational curves over F̄, and every morphism from an abelian variety (or a torsor under one) over F̄ to a member of H (base-changed to F̄) is constant.

*Proof.* Let W = Y × Z with Y ∈ H^B, Z ∈ H^G. A rational curve or a non-constant image of an abelian variety in W projects non-trivially to Y or to Z. In Y_ι(ℂ) this gives a non-constant entire curve: ℂ → ℙ¹ → Y, or ℂ^g → A(ℂ) → Y through the universal cover, along a complex line on which the map is non-constant. This is excluded by Brody hyperbolicity. In Z, a rational curve is a subvariety of Kodaira dimension −∞, excluded since every subvariety of Z is of general type. Now let φ: B → Z be a morphism from an abelian variety with image V of positive dimension. V is of general type. The maps φ ∘ t_b (t_b translation by b ∈ B(F̄)) are dominant B → V. φ ∘ t_b = φ ∘ t_{b′} iff b − b′ ∈ S = {c : φ ∘ t_c = φ}, a closed subgroup. If S = B then φ is constant, contrary to assumption. Otherwise B/S is infinite and (KO) is violated. For H⁺ the torsor factor T is an abelian variety over F̄ and contains no rational curves. A rational curve in Y × Z × T projects to rational curves or points in each factor, hence to points. ∎

**Lemma 1.2.** H^G is closed under products, and connected components of products of members of H^B (resp. H^G) lie in H^B (resp. H^G).

*Proof.* Brody: a holomorphic map into a product is constant if its projections are. Components of a Brody hyperbolic space are Brody hyperbolic. For H^G, let V ⊂ (Z × Z′)_{F̄} be closed integral. Its image V₁ ⊂ Z is of general type (or a point). The general fibre of V → V₁ is a closed subvariety of {z} × Z′, hence of general type (or a point). By (V), V is of general type. (When V₁ is a point, V lies in a fibre and is of general type directly.) ∎

**Lemma 1.3.** Let X, X′ be smooth projective connected F-varieties whose base changes to F̄ contain no rational curve. If {X} = {X′} then X ≅ X′.

*Proof.* Let φ: X × ℙ^m ⇢ X′ × ℙ^n be birational and ψ = pr_{X′} ∘ φ. For a general x ∈ X(F̄), the rational map ℙ^m ⇢ X′, t ↦ ψ(x, t), restricted to a general line extends to a morphism ℙ¹ → X′. Its image is a point, since X′ has no rational curves. So ψ(x, ·) is constant on a dense open set. Choose t₀ ∈ ℙ^m(F) in the domain and put α(x) = ψ(x, t₀): a rational map X ⇢ X′ over F with ψ = α ∘ pr_X. Likewise β: X′ ⇢ X with pr_X ∘ φ⁻¹ = β ∘ pr_{X′}. Then β ∘ α ∘ pr_X = pr_X ∘ φ⁻¹ ∘ φ = pr_X on a dense open set, so β ∘ α = id_X as rational maps, and similarly α ∘ β = id_{X′}. By (K), α and β are morphisms. Morphisms agreeing on a dense open subset of a reduced separated scheme agree, so α and β are inverse isomorphisms. ∎

## 2. Theorem A

Products of members of H (resp. H⁺) are in H (resp. H⁺): (Y×Z×T)×(Y′×Z′×T′) ≅ (Y×Y′)×(Z×Z′)×(T×T′). T × T′ is a torsor under A × A′ and is geometrically connected. The connected components of (Y×Y′)×(Z×Z′) are products of components of Y×Y′ and of Z×Z′, which lie in H^B and H^G by Lemma 1.2. Spec F ∈ H, so R_F and R⁺_F are subrings.

Every member is the disjoint union of its connected components, which are members. So the classes of connected members span. Suppose Σ nᵢ[Xᵢ] = 0 with Xᵢ connected, pairwise non-isomorphic members of H⁺. Apply (LL): Σ nᵢ{Xᵢ} = 0 in the free abelian group ℤ[SB_F]. By Lemmas 1.1 and 1.3 the {Xᵢ} are pairwise distinct basis elements, so all nᵢ = 0. ∎

## 3. Theorem B

**Finiteness.** Let X ∈ H with a connected component W ≅ Y × Z. Then W(F) ≅ Y(F) × Z(F).
- Y(F) is finite by 25 (HyperbolicFinite). Embed Y ⊂ ℙ^{N−1}_F and take G a set of homogeneous generators of its ideal, k = F with ι. A holomorphic f: ℂ → ℂ^N ∖ 0 with values on the cone over Y gives a holomorphic map z ↦ [f(z)] into Y_ι(ℂ), constant by Brody. So the values of f are pairwise proportional and the hypothesis holds.
- Z(F) is finite by 25 (BombieriLang) and induction on dimension. Pass to a finite extension F₁ ⊇ F over which every irreducible component of every subvariety met below is geometrically irreducible; it suffices to show Z(F₁) finite. Each component V of Z_{F₁} is of general type, so V(F₁) ⊂ V ∩ {G = 0}, a proper closed subset. Its components are again closed subvarieties of Z_{F̄}, hence of general type or points. Induct; 0-dimensional sets are finite.

**Homomorphism.** By Theorem A, define N_F on the basis by N_F([W]) = #W(F) and extend linearly. For any X ∈ H, [X] = Σ_W [W] over components and #X(F) = Σ_W #W(F), so N_F([X]) = #X(F) for all members. For members X, X′, [X][X′] = [X × X′] and #(X × X′)(F) = #X(F)·#X′(F). By bilinearity N_F is multiplicative, and N_F(1) = #Spec F(F) = 1. Uniqueness holds since the classes of members span. For F′/F finite, base change preserves H (Brody for the extended embedding uses the same complex points; general type is geometric), so N_{F′} exists too. ∎

## 4. Theorem C

Let Z ∈ H^G ⊂ ℙ^M_F be cut out by forms of degree ≤ δ, d = [F:ℚ] ≤ σ, σ ≥ max(M, δ). Fix k = F̄ ⊃ F and cover ℙ^M by the charts U_i = {x_i ≠ 0} ≅ A^M. X_i = Z ∩ U_i is cut out in k^M by the dehomogenised equations, of degree ≤ δ ≤ σ, and N = M ≤ σ. Every point ξ of X_i over an extension of k is the generic point of a closed integral subvariety W ⊂ X_i. Its field k(ξ) ≅ k(W) is the function field of the closure of W in Z_{F̄}, which is of general type (k itself when W is a point; the 0-dimensional case satisfies the hand-made definition vacuously). Take t = ∅ and K = F, of degree ≤ σ over ℚ. Then 28 (Count) gives #(X_i ∩ F^M) ≤ ack(23, σ+1). Summing over the M+1 charts gives #Z(F) ≤ (M+1)·ack(23, σ+1). The second claim follows from W(F) ≅ Y(F) × Z(F). ∎

## 5. Theorem D and D′

**Well-definedness on connected members.** Let X be a connected member of H⁺, X ≅ W × T with W ≅ Y × Z connected in H and T an A-torsor. Put
 v(X) = #W(F)·⟨A(F)⟩ if T(F) ≠ ∅, and v(X) = 0 otherwise.
We must show that v depends only on the F-isomorphism class of X, not on the decomposition. Let Φ: W × T → W′ × T′ be an F-isomorphism. By Lemma 1.1, for each w the map T → W′, t ↦ pr_{W′}Φ(w, t), is constant (T_{F̄} is an abelian variety). So Φ(w, t) = (f(w), g_w(t)) with f: W → W′ a morphism. The same holds for Φ⁻¹, so f is an isomorphism and #W(F) = #W′(F). If W(F) = ∅, both values are 0. Otherwise pick w ∈ W(F). Then g_w: T → T′ is an F-isomorphism, so T(F) ≠ ∅ iff T′(F) ≠ ∅. In that case A ≅ T ≅ T′ ≅ A′ as F-varieties. An isomorphism of abelian varieties as varieties is a translation composed with a group isomorphism, so A(F) ≅ A′(F).

**Definition and multiplicativity.** By Theorem A, set μ_F([X]) = v(X) on the basis and extend linearly. For connected members, (W×T)×(W′×T′) ≅ (W×W′)×(T×T′). The torsor T×T′ under A×A′ has an F-point iff both factors do, and (A×A′)(F) = A(F) ⊕ A′(F). Finally Σ_{components U of W×W′} #U(F) = #W(F)·#W′(F). Hence μ_F is multiplicative on basis elements, so it is a ring homomorphism. Values are finite by Theorem B.

**Nilpotents.** The monoid of isomorphism classes of finitely generated abelian groups under ⊕ is free commutative on the classes of ℤ and ℤ/p^k (structure theorem with uniqueness). So ℤ[FGAb] is a polynomial ring over ℤ in countably many variables, a domain. Every ring homomorphism into it kills nilpotents. Directly for x = [A′] − [A] with A′ × A ≅ A × A: A′(F) ⊕ A(F) ≅ A(F)², and cancellation in finitely generated abelian groups gives A′(F) ≅ A(F), so μ_F(x) = 0.

**Ш_K₀.** For ξ ∈ Ш(E/F) ∖ 0, C_ξ and E are connected members (W = Spec F) with C_ξ(F) = ∅ and E(F) ≠ ∅. So μ_F([C_ξ] − [E]) = −⟨E(F)⟩ ≠ 0. The class lies in Ш_K₀(F) because C_ξ ≅ E over every completion.

**D′.** The map ⟨G⟩ ↦ #G_tors·t^{rk G} is a monoid homomorphism (ℤ[FGAb], ·) → (ℤ[t], ·), hence a ring homomorphism ℤ[FGAb] → ℤ[t]. For connected X = Z × T: τ_F(μ_F([X])) = #Z(F)·[T(F) ≠ ∅]·#A(F)_tors·t^{rk A(F)}. Bound #Z(F) by Theorem C (28) and #A(F)_tors by 32 with d = [F:ℚ] and g = dim A. This gives the stated coefficient bound. No announced statement mentions Mordell–Weil ranks. ∎

## 6. Self-check

- The only place where cancellation in K₀ could break the argument is avoided: we never cancel in K₀. Independence is detected in ℤ[SB], which is free.
- Lemma 1.3 needs "no rational curves" on both sides. All members of H⁺ satisfy it (Lemma 1.1).
- Theorem B does not need 28. Theorem C does, and it is the only explicit size. The joint statement is D′ (28 and 32), and B uses two different clauses of 25 for the two factor classes.
- Not claimed: that N_F detects every nonzero element of R_F, that R_F is reduced, or any bound on #Y(F) for Brody hyperbolic Y.
