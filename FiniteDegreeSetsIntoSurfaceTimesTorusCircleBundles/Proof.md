# Every source has a finite degree set into circle bundles over Σ × T^{2k}

Informal written proof. Not independently audited. Date 2026-12-07. No computation is used.

Manifolds are closed, oriented and connected unless said otherwise. D(M,N) is the set of degrees of maps M → N.

## 0. Setting and statement

Fix g ≥ 2, k ≥ 1, a closed hyperbolic surface Σ = Σ_g, and the torus T = T^{2k} = R^{2k}/Z^{2k}. Let
- σ be the hyperbolic area form on Σ, rescaled so that ∫_Σ σ = m, for a fixed integer m ≠ 0;
- ω₀ be a constant-coefficient 2-form on R^{2k} with integral periods and ω₀^k ≠ 0.

Let N = N(m, ω₀) be the principal circle bundle p : N → B = Σ × T with Euler class e = m[Σ]^* + [ω₀]. The case m = 1, ω₀ = Σ dx_{2i−1}dx_{2i} is the manifold N_k of the package **CircleBundleTargetsOverSurfaceTimesTorus**, which is aspherical, inflexible and chiral for k even.

**Theorem.** For every closed oriented (2k+3)-manifold M, the set D(M, N) is finite.

The case k = 0 (circle bundles over Σ with nonzero Euler number, the SL̃₂-manifolds) is the theorem of Brooks–Goldman. Their argument does not extend formally: the torus directions are flexible (Heisenberg nilmanifolds have self-maps of every degree λ^{2k+2}). The point of the proof below is that the hyperbolic factor makes the torus directions rigid as well (Lemma 3).

**Corollary.** Z_{≤1} is not a degree set with target N_k (k even). More generally, no infinite set is. So the targets N_k are excluded entirely from the search for Z_{≤1}, for every source, not only circle-bundle or nilmanifold sources.

## 1. The volume of a representation

Let π = π₁M and M̃ the universal cover. Consider pairs ρ̄ = (ρ₁, ρ₂), with
- ρ₁ : π → PSL₂R = Isom⁺(H²),
- ρ₂ : π → R^{2k} acting on R^{2k} by translations; equivalently ρ₂ ∈ H¹(M;R)^{2k}.

Choose a ρ₁-equivariant smooth map D₁ : M̃ → H² and a ρ₂-equivariant D₂ : M̃ → R^{2k}. Write σ_H for the hyperbolic area form on H² scaled as σ (so it descends to σ on Σ), and put

 U = D₁^*σ_H, W = D₂^*ω₀, Ω = U + W.

These are π-invariant closed 2-forms, so they descend to M. **Pointwise identities:** U ∧ U = 0 (pull-back of a 4-form on a surface), and W^{k+1} = 0 (pull-back of a (2k+2)-form on R^{2k}). Hence Ω^{k+1} = (k+1) U ∧ W^k pointwise.

The class [U] = e(ρ₁) is m times the real Euler class of ρ₁. It is integral up to the factor m, so it is locally constant on Hom(π, PSL₂R). The class [W] = ρ₂^*[ω₀] is the cup-product quadratic form evaluated on ρ₂.

Let X_M be the set of ρ̄ with [Ω] = 0 in H²(M;R). For ρ̄ ∈ X_M choose a 1-form α on M with dα = Ω and set

 vol(ρ̄) = (1/k!) ∫_M α ∧ U ∧ W^k = (1/(k+1)!) ∫_M α ∧ Ω^{k+1}.

**Lemma 1 (well defined).** vol(ρ̄) does not depend on α, D₁ or D₂.

*Proof.*
- *α.* Two choices differ by a closed β. Pointwise U W^k = (Ω − W)W^k = d(α W^k) − W^{k+1} = d(αW^k), so U W^k is exact and ∫ β ∧ U W^k = 0.
- *D₁, D₂.* Any two equivariant choices are joined by an equivariant homotopy D̄_s = (D₁,D₂)_s, because the targets are contractible. Let V_s be the variation vector field along D̄_s; it is equivariant. Put μ_s = D̄_s^*(ι_{V_s}(σ_H + ω₀)), meaning μ_s(x)(ξ) = (σ_H+ω₀)(V_s(x), dD̄_s(ξ)). It is π-invariant, and by Cartan's formula dμ_s = ∂_sΩ_s. Choose α_s smoothly with ∂_sα_s = μ_s + (closed), using the first bullet.
- *Variation formula.* For any smooth family with ∂_sΩ = dβ, β invariant, and ∂_sα = β + (closed):
 ∂_s vol = (1/(k+1)!)[∫ β Ω^{k+1} + (k+1) ∫ α Ω^k dβ].
 Since d(α Ω^k β) = Ω^{k+1} β − α Ω^k dβ, the second integral equals ∫ Ω^{k+1} β. So
 (V) ∂_s vol = ((k+2)/(k+1)!) ∫_M β ∧ Ω^{k+1} = ((k+2)/k!) ∫_M β ∧ U ∧ W^k.
- *Conclusion.* For β = μ_s, at each point μ_s ∧ Ω^{k+1} is the pull-back by dD̄_s of ι_V(σ_H+ω₀) ∧ (σ_H+ω₀)^{k+1}. That is a (2k+3)-form on the (2k+2)-dimensional space H² × R^{2k}, so it is 0. ∎

**Lemma 2 (degree).** Let f : M → N, let a = pr_Σ∘p∘f and A = pr_T∘p∘f. Let ρ₁ = hol∘a_*, where hol : π₁Σ → PSL₂R is the holonomy of the hyperbolic metric, and let ρ₂ = A_*. Then ρ̄ ∈ X_M and deg f = vol(ρ̄)/vol(N), where vol(N) = m·∫_T ω₀^k/k! ≠ 0.

*Proof.*
- Take D̄ to be a lift of p∘f : M → B to the universal covers. Then U = a^*σ, W = A^*ω₀ and Ω = (p∘f)^*η, where η = σ + ω₀ represents e.
- Let θ be a connection form on N with dθ = p^*η. Then α = f^*θ is a valid primitive.
- So vol(ρ̄) = (1/k!)∫_M f^*(θ ∧ p^*(σ ∧ ω₀^k)) = deg f · (1/k!)∫_N θ ∧ p^*(σ ω₀^k).
- Integrating over the fibre, the last integral is ∫_B σ ∧ ω₀^k/k! = m ∫_T ω₀^k/k!. ∎

## 2. Rigidity in the torus directions

For c ∈ H²(M;R) let Y_c = {ρ₂ ∈ H¹(M;R)^{2k} : ρ₂^*[ω₀] = −c}. This is a real algebraic subset of a finite-dimensional vector space, cut out by quadrics. Note ρ̄ ∈ X_M iff ρ₂ ∈ Y_{e(ρ₁)}.

**Lemma 3.** Fix ρ₁. Then ρ₂ ↦ vol(ρ₁, ρ₂) is constant on each connected component of Y_{e(ρ₁)}.

*Proof.*
- *Setup.* Fix D₁, hence U. For ρ₂ take η_j the harmonic 1-forms representing its 2k components and D₂(x̃) = (∫_{x̃₀}^{x̃} η_j)_j. Then η depends linearly on ρ₂, and W = D₂^*ω₀ is a constant-coefficient quadratic expression in the η_j.
- *Reduction to smooth arcs.* Components of a real algebraic set are connected by piecewise smooth (semialgebraic) arcs, and vol is continuous along them. So it suffices to show ∂_t vol = 0 along a smooth arc ρ₂(t) ⊂ Y_{e(ρ₁)}.
- *Setting up (V).* Along the arc [W_t] = −e(ρ₁) is constant, so ∂_tW = dγ for an invariant 1-form γ, and ∂_tΩ = dγ. By (V) it suffices to show ∫ γ ∧ U ∧ W^k = 0.
- *The computation.* Write U = dα − W:
 ∫ γ U W^k = ∫ γ ∧ dα ∧ W^k − ∫ γ ∧ W^{k+1}.
 - The second term is 0 pointwise.
 - For the first: d(α γ W^k) = dα γ W^k − α dγ W^k, and dγ ∧ W^k = ∂_tW ∧ W^k = (1/(k+1)) ∂_t(W^{k+1}) = 0 pointwise. So dα ∧ γ ∧ W^k is exact. Since a 2-form commutes with a 1-form, γ ∧ dα = dα ∧ γ, and ∫ γ ∧ dα ∧ W^k = 0. ∎

This is exactly where the surface factor enters. Without U (a Heisenberg target), (V) would read ∂vol ∝ ∫ γ ∧ W^k, which does not vanish; scaling gives the familiar unbounded degrees.

## 3. Rigidity in the hyperbolic directions, at integral torus data

**Lemma 4 (slicing).** Let A : M → T be smooth, ρ₂ = A_*, and (ρ₁, ρ₂) ∈ X_M. Let t be a regular value and Q = A^{-1}(t), a closed oriented 3-manifold (possibly empty or disconnected). Then

 vol(ρ₁, A_*) = c₀ · ∫_Q α ∧ U, with dα|_Q = U|_Q, where c₀ = ∫_T ω₀^k/k!.

*Proof.*
- Use D₂ = lift of A, so W = A^*ω₀ and W^k/k! = A^*(ω₀^k/k!) = c₀·A^*vol_T, with ∫_T vol_T = 1.
- By the coarea formula, ∫_M β ∧ A^*vol_T = ∫_T F(t) vol_T(t) for the 3-form β = α ∧ U, where F(t) = ∫_{A^{-1}(t)} β.
- F is constant on regular values. Two fibres cobound A^{-1}(arc), and on it dβ = Ω ∧ U = W ∧ U (because U ∧ U = 0) restricts to 0, since A maps it into a 1-dimensional set and W = A^*ω₀.
- On Q, W restricts to 0, so dα|_Q = U|_Q. ∎

On each component Q_i, the integral ∫_{Q_i} α ∧ dα with dα = D₁^*σ_H is the volume of a representation of π₁Q_i into Iso₀(SL̃₂R) = SL̃₂R ×_Z R. That representation is the lift of ρ₁|_{π₁Q_i} determined by α; it exists because the real Euler class vanishes on Q_i, and a different primitive changes the integral by ⟨β ∪ e, [Q_i]⟩ = 0.

**Cited input (B–G).** For a closed oriented 3-manifold Q, the volume function on the representation space R(π₁Q, SL̃₂R ×_Z R) is continuous and constant on path components, and there are finitely many components. This is due to Brooks–Goldman, "Volumes in Seifert space" (Duke Math. J. 51, 1984), and is stated in this form in Derbez–Liu–Wang, arXiv 2006.14770, §3.1.

**Lemma 5.** Let A be as in Lemma 4, and Π a path component of Hom(π, PSL₂R) with e(ρ₁) = −A^*[ω₀] on Π. Then ρ₁ ↦ vol(ρ₁, A_*) is constant on Π.

*Proof.*
- Along a path ρ₁(s) in Π, choose D₁ continuously and primitives α_s of U_s|_Q continuously (Hodge theory on Q). This gives a continuous path of lifts on each Q_i.
- By Lemma 4 and (B–G), each ∫_{Q_i} α_s ∧ U_s is constant in s. ∎

## 4. Proof of the Theorem

Let f : M → N, with associated ρ̄_f = (hol∘a_*, A_*) as in Lemma 2.

**Step 1: finitely many data.**
- Hom(π, PSL₂R) is a real semialgebraic set (π is finitely presented), so it has finitely many path components Π₁,…,Π_r, and e is constant on each.
- For each of the finitely many classes c = e(Π_j), Y_c has finitely many components C_{j,1},…,C_{j,s_j}.
- For every component C_{j,l} that contains an integral point, fix one, ρ₂^{(j,l)} = (A_{j,l})_* with A_{j,l} : M → T. Also fix ρ₁^{(j)} ∈ Π_j.

**Step 2: vol(ρ̄_f) lies in a finite set.** Let ρ₁ = hol∘a_* ∈ Π_j. Then A_* ∈ Y_{e(Π_j)} lies in some component C_{j,l}, which therefore contains an integral point. Hence

 vol(ρ̄_f) = vol(ρ₁, ρ₂^{(j,l)}) (Lemma 3) = vol(ρ₁^{(j)}, ρ₂^{(j,l)}) (Lemma 5, along Π_j).

So vol(ρ̄_f) lies in the finite set {vol(ρ₁^{(j)}, ρ₂^{(j,l)})}, and by Lemma 2 deg f lies in that finite set divided by vol(N). ∎

## 5. Complements

**Proposition 6 (vanishing).** If e(ρ₁) = 0 in H²(M;R), then vol(ρ̄) = 0. In particular, deg f = 0 whenever a^*[Σ] = 0 rationally.

*Proof.*
- Here [U] = [W] = 0. Write U = dτ and W^k = dζ, with ζ = τ′ W^{k−1} where dτ′ = W. Take α = τ + τ′.
- The τ′ term: ∫ τ′ U W^k = ∫ dτ′ ∧ τ ∧ W^k = ∫ τ W^{k+1} = 0. This uses d(τ′τW^k) = dτ′ τ W^k − τ′ dτ W^k.
- The τ term: ∫ τ U W^k = ∫ τ U dζ = ∫ U U ζ = 0, since U ∧ U = 0. This uses d(τUζ) = UUζ − τUdζ. ∎

This rules out the most natural attempt at unbounded degrees: maps where both the Σ-part and the T-part are null in degree 2, rescaled in the torus direction. That attempt gives degrees λ^{2k}·D₀, and Proposition 6 shows D₀ = 0.

**Remarks.**
1. N has zero simplicial volume (it carries a free circle action). It is not a product, and its natural transitive group (SL̃₂R ×_Z R) ×_R Heis_{2k+1} has no cocompact semisimple subgroup. So, as far as we can see, finiteness here is not covered by the cocompact-semisimple criterion of Derbez–Liu–Sun–Wang (arXiv 1703.07443), nor by simplicial volume. It is also not covered by the circle-bundle-source theorems of Neofytidis–Sun–Tian–Wang–Wang (arXiv 2505.16285), which restrict the source.
2. The proof uses only:
 - a rigid (Brooks–Goldman) 2-dimensional factor with U ∧ U = 0;
 - a flat factor with W^{k+1} = 0;
 - the absence of mixed H¹(Σ) ⊗ H¹(T) terms in e.
 Euler classes with a mixed term m[Σ] + ω₀ + Σ λ_{ij} a_i ⊗ x_j are not treated.
3. With the earlier results (D(N_k,N_k) = {0,1} for k even), N_k is an aspherical, inflexible, chiral manifold for which D(M,N_k) is finite for every M. A target realising Z_{≤1} must instead be inflexible and chiral and still admit some source with an infinite degree set. Dyer-type nilmanifolds (inflexible, chiral, and receiving infinite degree sets from free-nilpotent sources) remain the natural candidates.
