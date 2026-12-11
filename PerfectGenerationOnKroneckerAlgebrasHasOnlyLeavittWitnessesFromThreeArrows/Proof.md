# Perfect generation on Kronecker algebras: finite witnesses up to two arrows, Leavitt witnesses from three — proofs

Status: written proof, not independently audited.

## 0. Setting

k is a field. K_n (n ≥ 1) is the path algebra over k of the quiver with vertices 1, 2 and n arrows x₁, …, x_n : 1 → 2. It is hereditary, finite-dimensional, and has two simple modules. Modules are right modules, i.e. representations X = (X₁, X₂, x_i : X₁ → X₂).

- P₁ = e₁K_n has dimension vector (1, n). P₂ = e₂K_n = S₂.
- Hom(P₂, P₁) = span(x₁, …, x_n), Hom(P₁, P₂) = 0, and Hom(P_i, X) = X_i.
- per K_n = D^b(mod K_n).

Every perfect complex E is isomorphic to ⊕ H^i(E)[−i] (hereditary), so thick(E) = thick(M) with M = ⊕ H^i(E). We therefore work with a finite-dimensional module M.

**Witness.** A module X (of any dimension) is *perpendicular* to M, written X ⊥ M, if Hom(M, X) = 0 = Ext¹(M, X). If X ≠ 0 and X ⊥ M, then thick(M) ≠ per K_n. Indeed X ⊥ thick(M), since Hom(Y, X[i]) = 0 for all Y in thick(M) and all i, but Hom(K_n, X) = X ≠ 0.

**Universal localization.** For a set Σ of maps between f.g. projectives, Proposition 2.1 of the repository package PerfectGenerationUndecidableOnAFixedGlobalDimensionTwoAlgebra gives

Γ_Σ = 0 ⇔ thick(cones Σ) = per Γ ⇔ Loc(cones Σ) = D(Γ),

for any ring Γ. For an injective σ : P → Q over a hereditary ring, cone(σ) ≅ coker(σ). Moreover X ⊥ coker σ iff Hom(σ, X) : Hom(Q, X) → Hom(P, X) is bijective.

## 1. Non-regular summands always give finite witnesses (all n)

Recall that indecomposable K_n-modules are preprojective, regular or preinjective. Indecomposable preprojective and preinjective modules are exceptional: bricks with End = k and Ext¹ = 0. For n = 1 every indecomposable is of this kind.

**Theorem 1.1.** Let n ≥ 1, and let M be a finite-dimensional K_n-module with an indecomposable summand E that is preprojective or preinjective. Then exactly one of the following holds:

- (a) thick(M) = per K_n;
- (b) M ∈ add(E). In this case there is an exceptional module F ≠ 0 with F ⊥ M; it is the unique indecomposable object of E^⊥ ∩ mod K_n.

*Proof.*

1. *Decomposition.* Since E is exceptional with End(E) = k, the subcategory thick(E) is admissible in D = D^b(mod K_n). Every Y in D sits in a triangle Y_E → Y → Y″ → with Y_E = RHom(E, Y) ⊗_k E ∈ thick(E) and Y″ ∈ E^⊥_D = {Z : Hom(E, Z[i]) = 0 for all i} (Bondal).
2. *The perpendicular category.* The category E^⊥ ∩ mod K_n is an exact abelian extension-closed subcategory, equivalent to mod H for a hereditary algebra H with one fewer simple module (Geigle–Lenzing, *Perpendicular categories with applications to representations and sheaves*, J. Algebra 144, 1991; Schofield, *Semi-invariants of quivers*, 1991). Here H has one simple module and is hereditary, so it is a division algebra, hence k, since End(F) = k for the brick F. So E^⊥ ∩ mod = add F with F exceptional. Every object of E^⊥_D is a sum of shifted modules, so E^⊥_D ≃ D^b(mod k). Its thick subcategories are 0 and the whole category.
3. *The dichotomy.* Let T = thick(M). It contains E, so for Y ∈ T the cone Y″ lies in T ∩ E^⊥_D.
   - If T ∩ E^⊥_D is everything, then T ⊇ E^⊥_D ∪ {E}, so T contains every Y, and (a) holds.
   - Otherwise T ∩ E^⊥_D = 0. Then every Y ∈ T lies in thick(E), so M ∈ thick(E) ∩ mod = add E. This is (b), and F ∈ E^⊥ is a nonzero finite-dimensional witness.
   
   (a) and (b) exclude each other, because in case (b) the witness F exists. ∎

## 2. Two arrows: regular modules live in orthogonal tubes

**Theorem 2.1.** Let n ≤ 2 and k any field. If thick(M) ≠ per K_n, there is a nonzero finite-dimensional X with X ⊥ M, defined over k.

*Proof.* If M has a preprojective or preinjective summand, use Theorem 1.1. For n = 1 this is always the case. Let n = 2 and let M be regular. By the Kronecker–Weierstrass classification of pencils over an arbitrary field (equivalently, Dlab–Ringel for the tame hereditary algebra K₂), regular indecomposables fall into tubes 𝒯_p indexed by the closed points p of P¹_k. Moreover Hom(R, R′) = 0 = Ext¹(R, R′) for R ∈ 𝒯_p, R′ ∈ 𝒯_q, p ≠ q. For Ext¹ this follows from Ext¹(R, R′) ≅ D Hom(R′, τR) and τ𝒯_p = 𝒯_p. M involves finitely many tubes. P¹_k has infinitely many closed points, so choose q outside them and any regular simple X ∈ 𝒯_q. Then X ⊥ M. ∎

**Corollary 2.2 (decidability for n ≤ 2).** Let k be a computable field and n ≤ 2. Given a perfect complex over K_n by matrices, it is decidable whether it classically generates per K_n.

*Proof.* Generation is c.e.: (K_n)_Σ = 0 is witnessed by a finite derivation of 1 = 0 in a finite presentation, by §0 of the cited package. Non-generation is c.e. by Theorem 2.1: enumerate finite-dimensional representations X over k and test Hom(M, X) = 0 = Ext¹(M, X) by linear algebra over k (Ext¹ via the standard two-term complex Hom_k(M₁, X₁) ⊕ Hom_k(M₂, X₂) → ⊕_i Hom_k(M₁, X₂)). Run both searches in parallel. ∎

**Corollary 2.3 (n ≥ 3, partial).** For n ≥ 3 the same parallel search terminates on every M that has a preprojective or preinjective summand.

## 3. Three arrows: a Leavitt algebra and no finitary witness

Let n ≥ 3. Define injective maps

σ₁ = x₁· : P₂ → P₁, σ₂ = (x₂·, x₃·) : P₂² → P₁,

and put M₁ = coker σ₁ (dimension vector (1, n−1)), M₂ = coker σ₂ (dimension vector (1, n−2)), M = M₁ ⊕ M₂ and Σ = {σ₁, σ₂}. For n = 3, M₁ and M₂ are regular: q(1, 2) = q(1, 1) = −1 < 0.

**Theorem 3.1.**
1. (K_n)_Σ ≅ M₂(F_ρ), where F = k⟨y₂, …, y_n⟩ is the free algebra and F_ρ is its universal localization inverting the 1 × 2 row ρ = (y₂ y₃). For n = 3, F_ρ is the Leavitt algebra L_k(1, 2): generators y₂, y₃, z₂, z₃ with z_i y_j = δ_ij and y₂z₂ + y₃z₃ = 1. In particular (K_n)_Σ ≠ 0, so thick(M) ≠ per K_n.
2. No nonzero finite-dimensional module X satisfies X ⊥ M.
3. Every ring S ≠ 0 with a Σ-inverting homomorphism K_n → S satisfies S ≅ S ⊕ S as right S-modules. Hence (K_n)_Σ has:
   - no homomorphism to any nonzero ring with invariant basis number (fields, division rings, simple artinian rings, commutative rings, noetherian rings, finite-dimensional algebras);
   - no Sylvester rank function.
4. In K₀, the relations [P₁] = [P₂] and [P₁] = 2[P₂] force [K_n] = [P₁] + [P₂] ↦ 0. So the Grothendieck-group test for generation is passed although generation fails.

*Proof.*

(1) *Localizing at x₁.* Define j : K_n → M₂(F) by e_i ↦ E_ii, x₁ ↦ E₁₂, and x_i ↦ y_i E₁₂ for i ≥ 2. It inverts σ₁: under P_i ⊗ M₂(F) ≅ E_ii M₂(F), the map σ₁ becomes left multiplication by E₁₂, with inverse E₂₁.

Universality is the argument of Theorem 1.3 in the cited package (Enomoto, Hexagon 2612.00431, Prop. 2.3; Neeman–Ranicki–Schofield 2004, Thm 1.1), with two vertices and no relations. Let φ : K_n → S invert σ₁ and put p_i = φ(e_i). Then there is u ∈ p₂Sp₁ inverse to φ(x₁), and S ≅ M₂(T) with T = p₁Sp₁. In this isomorphism the arrow x_i goes to c_i E₁₂ with c₁ = 1. The ring map F → T, y_i ↦ c_i, is unique and free, since there are no relations, and it determines the factorization. So (K_n)_{σ₁} ≅ M₂(F).

*Then σ₂.* After the first step, S ≅ M₂(T) and P_i ⊗ S ≅ T^{1×2}. The map σ₂ ⊗ S : T^{1×2} ⊕ T^{1×2} → T^{1×2} is (a, b) ↦ ψ(y₂)a + ψ(y₃)b, where ψ : F → T. It is bijective iff left multiplication by the row (ψ(y₂) ψ(y₃)) : T² → T is bijective, i.e. iff this row has a two-sided inverse column. As in Lemma 1.4 of the cited package, Σ-inverting maps out of K_n correspond to ρ-inverting maps out of F. Hence (K_n)_Σ ≅ M₂(F_ρ).

*The Leavitt algebra.* For n = 3, F_ρ is presented by y₂, y₃ and an inverse column (z₂; z₃) with y₂z₂ + y₃z₃ = 1 and z_i y_j = δ_ij. This is the Leavitt algebra L_k(1, 2) (W. G. Leavitt, *The module type of a ring*, Trans. AMS 103, 1962). It is nonzero; it is a simple infinite-dimensional algebra. For n > 3, F_ρ ≅ L_k(1, 2) ∗ k⟨y₄, …, y_n⟩ ≠ 0.

Nonvanishing can also be seen directly. Let V = k^{(ℕ)}, X₁ = X₂ = V, x₁ = id, (x₂, x₃) : V → V² any linear bijection, and x_i = 0 for i > 3. Then X ⊥ M₁ because x₁ is bijective, and X ⊥ M₂ because (x₂, x₃) is bijective.

(2) Let X be finite-dimensional with dimension vector (d₁, d₂). Then X ⊥ M₁ forces d₁ = d₂, and X ⊥ M₂ forces d₁ = 2d₂. So X = 0.

(3) Put Q = P₂ ⊗ S. Then P₁ ⊗ S ≅ Q and P₁ ⊗ S ≅ Q², so S = P₁ ⊗ S ⊕ P₂ ⊗ S ≅ Q² ≅ Q. Hence S² ≅ Q² ≅ Q ≅ S. A ring with S ≅ S² fails IBN, and so does every ring receiving a map from it. A Sylvester rank function would give 1 = rk(S) = rk(S²) = 2.

(4) Immediate. ∎

**Corollary 3.2 (no finitary certificate).** For n ≥ 3, non-generation of per K_n by a regular module cannot in general be certified by any of the following:

- a finite-dimensional perpendicular module, over k or any extension field;
- a homomorphism to a simple artinian ring or any IBN ring;
- a rank function;
- K₀.

For M of Theorem 3.1 the parallel search of Corollary 2.2 runs forever. Any decision procedure for perfect generation on wild Kronecker algebras must therefore decide nonvanishing of Leavitt-type localizations.

## 4. Reduction: two-simple hereditary ⇔ affine matrices over a free algebra

**Reduction to maps P₂^a → P₁^b.** A finite-dimensional module without a summand S₂ = P₂ has a minimal projective presentation 0 → P₂^a → P₁^b → M → 0, given by an injective map. Radical maps between copies of the same P_i are zero, and Hom(P₁, P₂) = 0. A module with a summand S₂ is covered by Theorem 1.1, since S₂ is preprojective. So it suffices to consider Σ consisting of maps σ : P₂^a → P₁^b. Each is a b × a matrix with entries in span(x₁, …, x_n).

**Proposition 4.1.** Let n ≥ 2. Consider finite sets Σ of maps P₂^a → P₁^b with σ₁ = x₁· ∈ Σ. Deciding thick(⊕ cone Σ) = per K_n for such Σ is equivalent, by computable reductions in both directions, to the following problem. Given finitely many rectangular matrices N_j with entries in k + Σ_{i≥2} k y_i, decide whether the universal localization of F = k⟨y₂, …, y_n⟩ inverting all N_j is zero.

*Proof.* Substitute x₁ ↦ 1 and x_i ↦ y_i (i ≥ 2) in the matrix of σ ∈ Σ ∖ {σ₁}. This gives an affine b × a matrix N_σ over F. As in §3(1), once σ₁ is inverted, a ring map out of K_n is a ring S ≅ M₂(T) together with ψ : F → T. Then σ ⊗ S is bijective iff left multiplication by ψ(N_σ) : T^a → T^b is bijective, i.e. iff ψ(N_σ) is invertible. So (K_n)_Σ ≅ M₂(F_{{N_σ}}). Conversely, every affine b × a matrix over F arises from the map P₂^a → P₁^b obtained by the substitution y_i ↦ x_i, 1 ↦ x₁. Zero-ness corresponds in both directions. ∎

**Known pieces.**

- If every N_j is square and full, the free skew field (Cohn) inverts them all, so F_N ≠ 0 and generation fails. Fullness of affine matrices is decidable (Cohn; Ivanyos–Qiao–Subrahmanyam give a deterministic polynomial-time algorithm for linear matrices).
- Theorem 3.1 shows the rectangular case already leads to Leavitt algebras.
- Non-full square affine matrices can also be inverted in non-IBN rings. A non-full n × n linear matrix has, after scalar row and column operations, a zero r × s block with r + s > n, and this forces only that S^r be a direct summand of S^{n−s}.

So the remaining question is the theory of universal localizations of free algebras at non-full or rectangular affine matrices.
