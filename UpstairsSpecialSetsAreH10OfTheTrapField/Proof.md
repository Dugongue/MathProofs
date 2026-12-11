# Upstairs special sets are H10 of the trap field: definitions and proofs

Status: written proof, not independently audited.

This package generalizes the Uniformization Flip Law of the package UniformizationFlipsDecidabilityOfSpecialPoints (round 1). There the upstairs statement was proved only for Shimura data with a *modular slice*, that is, data containing a modular curve. Here it is proved for every Shimura datum containing a quaternionic Shimura subdatum, compact or not, and for the exponential map of every semiabelian variety. In each case we identify the *trap field* whose Hilbert tenth problem the upstairs theory encodes.

## 0. Conventions

All structures expand (ℂ, +, ·) with constants for all algebraic numbers. A *positive-existential* (∃⁺) sentence is an existential sentence with no negated predicate atom. Field inequations are allowed, since x ≠ y ⇔ ∃z (x − y)z = 1.

Projective predicates are read on affine cones. For a set S ⊆ P^N(ℂ), Ŝ ⊆ ℂ^{N+1} ∖ {0} is the set of nonzero vectors whose line lies in S. For a product of projective spaces, use the product of cones. ∃⁺Th(ℂ, S) means ∃⁺Th(ℂ, Ŝ). Any finite family of affine charts gives an ∃⁺-interdefinable predicate.

H10(k) is the set of polynomial systems over a number field k that are solvable in k. Over a non-algebraically-closed field, finite systems with inequations and finite disjunctions reduce many-one to single equations (norm-form trick). H10(F) is Σ⁰₁-complete for every totally real number field F: Bhargava–Burungale prove that ℤ is Diophantine in ℚ (arXiv 2611.16130) and in every totally real field (arXiv 2612.08971).

**Lemma 0.1** (round 1, Lemma 0.1). If P is a computably enumerable set of points with algebraic coordinates, then ∃⁺Th(ℂ, P) is Σ⁰₁.

**Lemma 0.2 (definable field ⇒ hardness).** If a number field k ⊆ ℂ is ∃⁺-definable in (ℂ, P), then H10(k) ≤_m ∃⁺Th(ℂ, P). If moreover k is totally real, ∃⁺Th(ℂ, P) is Σ⁰₁-hard.

*Proof.* Relativize every variable of the system to the definition of k. ∎

## 1. Two traps on conics

Let F ⊆ ℝ be a totally real number field and C ⊆ P² a smooth conic over F. A field L is *CM over F* if it is a totally imaginary quadratic extension of F. We embed ℚ̄ ⊆ ℂ, so every CM L ⊆ ℂ satisfies L ∩ ℝ = F. Define

  Q(C) = ⋃_{L CM over F} C(L) ∖ C(F) ⊆ C(ℂ),

the *CM points* of C.

### 1.1 The split case: translation trap

**Theorem 1.** Suppose C ≅ P¹ over F, and identify C with P¹ by an F-isomorphism, with affine coordinate y. Then Q(C) ∩ 𝔸¹ = ⋃_{L CM} (L ∖ F). Let a, b ∈ F be totally negative with ab not a square in F, and put θ₁ = √a, θ₂ = √b. Then

  F = { x ∈ ℂ : x + θ₁, x + 2θ₁, x + θ₂ ∈ Q(C) }.

*Proof.* The first claim holds because an F-isomorphism identifies C(L) with P¹(L) and C(F) with P¹(F) ∋ ∞.

If x ∈ F, then x + θ₁ and x + 2θ₁ lie in F(θ₁) ∖ F, and x + θ₂ lies in F(θ₂) ∖ F. Both fields are CM.

Conversely, suppose x satisfies the three conditions. Each of α = x + θ₁ and β = x + θ₂ then has degree ≤ 2 over F. Put δ = α − β = θ₁ − θ₂. Then δ² = a + b − 2θ₁θ₂ ∉ F, because θ₁θ₂ = ±√(ab) ∉ F. So δ has degree 4 and F(δ) = N := F(θ₁, θ₂). If F(α) = F(β), then δ would lie in a field of degree ≤ 2, which is impossible. So [F(α, β) : F] = 4 and F(α, β) = F(δ) = N, which gives x = α − θ₁ ∈ N.

N is biquadratic over F with quadratic subfields F(θ₁), F(θ₂), F(θ₁θ₂). An element of N has degree ≤ 2 iff it lies in one of them. Write x = r₀ + r₁θ₁ + r₂θ₂ + r₃θ₁θ₂ with r_k ∈ F.
- x + θ₁ lies in F(θ₁) iff r₂ = r₃ = 0; in F(θ₂) iff r₁ = −1 and r₃ = 0; in F(θ₁θ₂) iff r₁ = −1 and r₂ = 0.
- x + 2θ₁ satisfies the same with −1 replaced by −2.

Both conditions cannot use r₁ = −1 and r₁ = −2 at once, so in every combination r₂ = r₃ = 0. Then x + θ₂ = r₀ + r₁θ₁ + θ₂ has degree ≤ 2 only if it lies in F(θ₂), that is, r₁ = 0. So x ∈ F. ∎

For F = ℚ, θ₁ = i, θ₂ = √−2 this is Theorem 1(b) of the round-1 package.

### 1.2 The non-split case: descent trap

**Theorem 2.** Suppose C(F) = ∅. Let L₀ be CM over F with C(L₀) ≠ ∅. Then L₀ is ∃⁺-definable in (ℂ, Q(C)).

*Proof.* Fix an isomorphism φ: P¹ → C over L₀, given by binary quadratic forms f₀, f₁, f₂ with coefficients in L₀ and no common zero. Put φ̂(y) = (f₀(1, y), f₁(1, y), f₂(1, y)) and

  E = { y ∈ ℂ : φ̂(y) ∈ Q̂(C) },  E′ = { y : y ∈ E and y + 1 ∈ E }.

Let c₀ be the nontrivial automorphism of L₀/F. Define φ^{c₀} by applying c₀ to the coefficients, and put ψ = φ⁻¹ ∘ φ^{c₀} ∈ PGL₂(L₀). Then ψ^{c₀} = ψ⁻¹.

*Step 1: L₀ ⊆ E′.* For y ∈ L₀, φ(y) ∈ C(L₀), and C(L₀) ∩ C(F) = ∅. So φ(y) ∈ Q(C). The same holds for y + 1.

*Step 2: ψ is not a translation.* Suppose ψ(w) = w + β. Then ψ^{c₀} = ψ⁻¹ gives c₀(β) = −β. Put μ = β/2 and let λ(w) = w + μ. Then ψ ∘ λ^{c₀} = λ, so (φ ∘ λ)^{c₀} = φ ∘ ψ ∘ λ^{c₀} = φ ∘ λ. By Galois descent, φ ∘ λ: P¹ → C is defined over F. Hence C(F) ≠ ∅, a contradiction.

*Step 3: E′ ⊆ L₀ ∪ Y_bad for an explicit set Y_bad of at most two algebraic numbers.* Let y ∈ E′ ∖ L₀. Then φ(y) ∈ C(L) for some CM field L, so y = φ⁻¹(φ(y)) ∈ M := LL₀, and L ≠ L₀ because y ∉ L₀. Hence [M : F] = 4.

Similarly φ(y + 1) ∈ C(L′) with L′ CM and y + 1 ∈ L′L₀. Since y + 1 ∈ M ∖ L₀, the field M ∩ L′L₀ strictly contains L₀, so L′L₀ = M. Thus L′ is a quadratic subfield of M. These subfields are L₀, L and F(√(ab)), where L = F(√a) and L₀ = F(√b). The last one is totally real, since a and b are totally negative. L′ = L₀ would give y + 1 ∈ L₀. So L′ = L.

Let σ ∈ Gal(M/F) fix L and restrict to c₀ on L₀. For w ∈ M, σ(φ(w)) = φ^{c₀}(σw). A point of C(M) lies in C(L) iff σ fixes it. So φ(w) ∈ C(L) ⇔ ψ(σw) = w. Applying this to w = y and w = y + 1, and putting z = σ(y), gives ψ(z) = y and ψ(z + 1) = y + 1 = ψ(z) + 1.

So the Möbius maps ψ and τ⁻¹ψτ, where τ(w) = w + 1, agree at z. By Step 2, ψ does not commute with τ: the centralizer of τ in PGL₂(ℂ) consists of the translations. Two distinct Möbius maps agree on at most two points of P¹(ℂ). Let Z be this set of at most two points, which are algebraic and computable from φ. Then y ∈ Y_bad := ψ(Z) ∖ {∞}.

*Step 4.* Let E″ = { y ∈ E′ : y ≠ b for each b ∈ Y_bad }. Then L₀ ∖ Y_bad ⊆ E″ ⊆ L₀. Every element of L₀ is a sum of two elements of L₀ ∖ Y_bad, so L₀ = E″ + E″ is ∃⁺-definable. ∎

**Lemma 3 (two splitting fields).** Let C be the conic of a quaternion algebra B over F, so that C(K) ≠ ∅ iff K splits B. There are infinitely many CM fields L over F with C(L) ≠ ∅.

*Proof.* L = F(√a) with a totally negative splits B iff a is a non-square in F_w for every finite place w where B ramifies. Real places are automatic, since L ⊗_v ℝ = ℂ. By weak approximation such a exist, and the conditions are open. Further requiring a to be a non-square or a square at an auxiliary place produces distinct fields. ∎

**Corollary 4 (conic trap).** For every smooth conic C over a totally real field F, F is ∃⁺-definable in (ℂ, Q(C)). In the non-split case F = L₀ ∩ L₁ for two distinct CM splitting fields, by Theorem 2 and Lemma 3. In the split case this is Theorem 1. Hence ∃⁺Th(ℂ, Q(C)) is Σ⁰₁-complete.

*Proof.* Hardness follows from Lemma 0.2 and Bhargava–Burungale (2612.08971). Q(C) consists of algebraic points and is computably enumerable, so Lemma 0.1 gives membership in Σ⁰₁. ∎

The dichotomy is the point. When C(F) ≠ ∅, F-rational translations preserve Q(C), and two translates cut out F. When C(F) = ∅, there is no rational translation. Instead, the descent cocycle ψ of C is forced *not* to be a translation, and that obstruction cuts out L₀.

## 2. Quaternionic Shimura data

Let B be a quaternion algebra over a totally real field F, and Σ_B ≠ ∅ the set of real places where B splits, with r = |Σ_B|. Put G = Res_{F/ℚ} B^× and X = (𝔥^±)^r. Let C_B ⊆ P(B⁰) be the conic {nrd = 0} on the trace-zero part. It is the Severi–Brauer variety of B: C_B(K) ≠ ∅ iff K splits B. For v ∈ Σ_B, B^× acts on C_B ⊗_v ℂ ≅ P¹ by conjugation, and 𝔥^±_v = C_{B,v}(ℂ) ∖ C_{B,v}(ℝ). The algebraic coordinates on the compact dual X^∨ = ∏_{v∈Σ_B} C_{B,v} are homogeneous coordinates of B⁰ in an F-basis, transported by v. For B = M₂(ℚ), the point τ ∈ 𝔥^± corresponds to the nilpotent matrix with image ℂ(τ, 1)ᵀ, so this recovers the coordinate τ.

**Lemma 5 (special points).** x = (x_v) ∈ X is special iff there are a CM field L ⊆ B over F and a point P ∈ C_B(L) fixed by L^× such that x_v ∈ {v(P), v(P̄)} for every v ∈ Σ_B, with P̄ the Galois conjugate.

*Proof.* x is special iff h_x factors through a ℚ-torus of G. The maximal ℚ-tori of G are Res_{F/ℚ} L^× for quadratic L ⊆ B. Compactness modulo centre at the split places forces L ⊗_v ℝ ≅ ℂ there, and at ramified real places this holds anyway, so L is CM. Write B = L ⊕ Lj. Conjugation by L^× fixes exactly three points of P(B⁰): [α⁰], which is not on C_B, and the two isotropic eigenlines of γj ↦ (β/β̄)γj in Lj ⊗_F L. These are P, P̄ ∈ C_B(L). At each split place, h_x must have one of the two fixed points as its point, and every choice is realized by a homomorphism 𝕊 → T_ℝ in the G(ℝ)-class X. ∎

**Proposition 6 (projection).** Fix v₁ ∈ Σ_B. The projection of X^sp to the v₁-factor is v₁(Q(C_B)).

*Proof.* Lemma 5 gives ⊆. For ⊇, take P ∈ C_B(L) ∖ C_B(F) with L CM. P and P̄ are distinct, so the line through them is defined over F, equal to P(U). Its pole F·α⁰ = U^⊥ satisfies nrd(α⁰) ≠ 0, because the line is not tangent. The field L′ = F[α⁰] ⊆ B has fixed points P, P̄ on C_B. Their field of definition is L, so L′ ≅ L is CM, and Lemma 5 applies with arbitrary choices at the other places. Finally, v₁(P) is never real: a real point would equal its complex conjugate v₁(P̄), forcing P ∈ C_B(F). ∎

**Theorem 7 (quaternionic upstairs).** For every (F, B, Σ_B ≠ ∅), compact or not, F is ∃⁺-definable in (ℂ, X^sp). Hence ∃⁺Th(ℂ, X^sp) is Σ⁰₁-complete.

*Proof.* By Proposition 6, Q̂(C_B) (through v₁) is the ∃⁺-projection of X̂^sp. Apply Corollary 4. Membership in Σ⁰₁ holds because special points are algebraic and can be enumerated through the embeddings of CM fields into B. ∎

In particular this holds for every **compact Shimura curve** (B division, r = 1), over ℚ or over any totally real F. This answers round-1 open question 2 for quaternionic data. No modular slice exists here, since there is no unipotent element, and the descent trap replaces the translation trap.

## 3. Inheritance and the classical data

**Theorem 8 (inheritance).** Let (H, X_H) → (G, X) be a morphism of Shimura data with H → G injective. Suppose the induced closed immersion of compact duals is given, in the chosen algebraic coordinates, by finitely many polynomial charts over ℚ̄. Then X_H^sp = X^sp ∩ X_H, and ∃⁺Th(ℂ, X_H^sp) ≤_m ∃⁺Th(ℂ, X^sp). If X = X_H × X′ is a product datum and x′₀ ∈ X′ is special, then the slice {x : (x, x′₀) ∈ X^sp} equals X_H^sp. The point x′₀ has algebraic coordinates and is used as a constant.

*Proof.* The Mumford–Tate group of x ∈ X_H is the smallest ℚ-subgroup through which h_x factors. It is the same whether computed in H or in G, so the two notions of special agree. A pair (x, x′₀) is special iff both factors are. Composition with the charts gives the reduction. ∎

**Theorem 9 (classical data).** The following Shimura data contain a quaternionic subdatum, possibly after slicing at a special point. Their upstairs special sets therefore have Σ⁰₁-complete ∃⁺-theory.
1. **Hilbert–Siegel**: Res_{F/ℚ} GSp_{2g}, which includes A_g and Hilbert modular varieties. Use the diagonal Res_{F/ℚ} GL₂, the split case B = M₂(F), with trap field F.
2. **Orthogonal**: GSpin(V) for a quadratic space V over totally real F, of signature (2, m) with m ≥ 1 at one real place v₀ and negative definite at the others, isotropic or anisotropic. This includes K3 surfaces of every degree, K3^[t]-type, cubic fourfolds and abelian surfaces. Pick w₁, w₂ ∈ V spanning a plane that is positive at v₀; such pairs exist because V(F) is dense in V_{v₀}, and the plane is automatically negative at the other places. Pick w₃ ≠ 0 orthogonal to both; it is negative at v₀, since the complement there has signature (0, m). Then W = ⟨w₁, w₂, w₃⟩ has signature (2, 1) at v₀ and (0, 3) elsewhere. GSpin(W) = C⁺(W)^× = B_W^×, with B_W a quaternion algebra over F split exactly at v₀, and D_W ⊆ D_V is the conic of W. The trap is F. It is the descent trap when W is anisotropic, which is automatic when F ≠ ℚ.
3. **Unitary**: GU(V) for a Hermitian space V over a CM field K/F, with signature (p, q), p, q ≥ 1, at some real place v₀. Pick w₁ positive at v₀ and w₂ ⊥ w₁ negative at v₀. Put W = ⟨w₁, w₂⟩_K. The subdatum for G(U(W) × U(W^⊥)) is a product X_W × X_⊥; slice at a special point of X_⊥. The adjoint datum of GU(W) is the quaternionic datum of B_W ⊇ K, with Σ the set of places where W is indefinite. Special points depend only on the adjoint datum, and the compact duals are ℚ̄-isomorphic. The trap is F.
4. Products of the above, and every datum containing one of them as a subdatum.

*Proof.* Theorem 7 and Theorem 8 in each case. ∎

## 4. Commutative algebraic groups: the ratio trap

Let G be a semiabelian variety over ℚ̄ of dimension g ≥ 1. Use algebraic coordinates on Lie G ≅ ℂ^g, that is, a ℚ̄-basis of the tangent space at the identity. Let Λ = ker(exp_G) and P_G = exp_G⁻¹(G_tors) = ℚΛ, the upstairs special set. For a set P ⊆ ℂ^g define the *ratio set*

  R(P) = { x ∈ ℂ : ∃p ∈ P with p ≠ 0 and xp ∈ P }.

Here p ≠ 0 is expressed as ∃u (Σ u_k p_k = 1). If P is ∃⁺-definable, so is R(P).

**Theorem 10 (ratio trap).** R(P_G) = ℚ ∪ ⋃_E R(P_G ∩ Lie E), where E runs over the elliptic curves E ⊆ G. Each such E is defined over ℚ̄, so Lie E is a ℚ̄-line. If E has CM by an order in K, then R(P_G ∩ Lie E) = K. Otherwise it is ℚ ∪ GL₂(ℚ)·τ_E with τ_E = ω₂/ω₁ transcendental.

*Proof.* Let x ∈ R(P_G) ∖ ℚ, witnessed by p. Then p and xp are ℚ-independent elements of ℚΛ on the line ℓ = ℂp. Clearing denominators, ℓ ∩ Λ has rank ≥ 2. It is discrete, so it is a lattice of rank 2 in ℓ. Hence exp(ℓ) = ℓ/(ℓ ∩ Λ) is a compact 1-dimensional complex subgroup of G(ℂ). It is algebraic by Chow's theorem in a projective closure, so it is an elliptic curve E with ℓ = Lie E. It is defined over ℚ̄, since abelian subvarieties of a ℚ̄-variety are, by rigidity. So x ∈ R(P_G ∩ Lie E).

For E itself, P_E = ℚω₁ + ℚω₂ in a ℚ̄-coordinate, so the ratios are (a + bτ)/(c + dτ). In the CM case τ ∈ K, and these ratios are exactly K. Otherwise τ is transcendental by Schneider's theorem: τ algebraic and j(τ) algebraic force τ to be CM. ∎

**Theorem 11 (classification of upstairs torsion theories).** Let G be semiabelian over ℚ̄ with dim G ≥ 1.
(a) ℚ is ∃⁺-definable in (ℂ, P_G), so ∃⁺Th(ℂ, P_G) is Σ⁰₁-hard, unless G is isogenous to Eⁿ with E an elliptic curve with CM by K.
(b) If G ~ Eⁿ with E CM by K, then ∃⁺Th(ℂ, P_G) ≡_m H10(K).
(c) For G = G_mⁿ, ∃⁺Th(ℂ, P_G) ≡_m H10(ℚ), which is Σ⁰₁-complete.

*Proof.* (a) There are four cases.
- G has a nontrivial torus part. Then G_m ⊆ G. On the ℚ̄-line ℓ = Lie G_m, P_G ∩ ℓ = 2πiℚ·e, so R(P_G ∩ ℓ) = ℚ.
- G = A has a simple abelian subvariety A′ with dim A′ ≥ 2. Then R(P ∩ Lie A′) = ℚ by Theorem 10, since A′ contains no elliptic curve.
- A contains a non-CM elliptic curve E. Then ℚ = { x ∈ R_E : x² ∈ R_E } with R_E = R(P ∩ Lie E). Indeed, if x = gτ with g ∈ GL₂(ℚ), and x² = hτ or x² ∈ ℚ, then τ satisfies a nontrivial algebraic equation. As maps P¹ → P¹, (gτ)² has degree 2, while hτ has degree ≤ 1. This contradicts the transcendence of τ.
- A contains CM elliptic curves with distinct CM fields K₁ ≠ K₂. Then ℚ = K₁ ∩ K₂.

If none of the four cases applies, every simple factor of A is a CM elliptic curve with the same field K. Such curves are isogenous, so A ~ Eⁿ.

(b) Lower bound: K = R(P ∩ Lie E) by Theorem 10.

Upper bound: the isogeny gives P_G = ω·U, where ω ≠ 0 is a period of E, transcendental by Schneider, and U = M(Kⁿ) for a ℚ̄-linear M. Write a DNF disjunct as ∃ȳ ∈ P_G^m with ȳ ∈ Z, where Z is ℚ̄-constructible after quantifier elimination of the field variables. For u ∈ ℚ̄^N, the set {t : tu ∈ Z} is a constructible subset of ℂ defined over ℚ̄, so it is finite or cofinite. Since ω is transcendental, ωu ∈ Z iff it is cofinite. Let Z′ = {u : {t : tu ∈ Z} is cofinite}. Then Z′ is ℚ̄-constructible and computable, because ACF eliminates ∃^∞. The disjunct holds iff Z′ has a point of the form M(k) with k ∈ K^{nm}. Expanding the ℚ̄-coefficients in a K-basis turns this into a disjunction of K-systems with inequations, which is one H10(K) instance.

(c) The same argument with ω = 2πi, transcendental by Lindemann, and U = M(ℚⁿ). ∎

**Remark 12 (upper bound in general).** For G not covered by (b) or (c), membership in Σ⁰₁ needs to know every algebraic relation among the periods. Under the Grothendieck period conjecture the ℚ̄-locus 𝒱 of the period matrix is the computable torsor of the motivic Galois group. The argument of (b) then gives ∃⁺Th(ℂ, P_G) ≡_m H10(ℚ). So the theory is CONDITIONALLY Σ⁰₁-complete, and unconditionally Σ⁰₁-hard by (a).

**Remark 13 (mixed Shimura upstairs).** For the universal elliptic curve over 𝔥, in coordinates (τ, z), the special set is {(τ, a + bτ) : τ ∈ IQ⁺, a, b ∈ ℚ}. The slice z = 0 is IQ⁺, so the theory is Σ⁰₁-complete by round-1 Theorem 1. The fibre at a CM constant τ₀ is ℚ + ℚτ₀ = K. The fibre theory ≡ H10(K) is the same as in Theorem 11(b) for the fixed curve E_{τ₀} in its Lie coordinate, where the set is ω₁K. The trap field does not depend on the chart: algebraic coordinates (K) and transcendental Lie coordinates (ω₁K) give the same H10(K).

## 5. Downstairs

**Theorem 14.** ∃⁺Th(ℂ, Sp) of the downstairs special set is decidable in the following cases:
(a) G_tors for G a torus or an abelian variety over ℚ̄, by effective Manin–Mumford (Laurent with Aliev–Smyth for tori; Hrushovski and Rémond's explicit bounds for abelian varieties) and the companion transfer theorem (EffectiveAndreOortIsExistentialDecidability, Theorem A, 2 ⇒ 1).
(b) Singular moduli in Y(1)ⁿ (Scanlon, arXiv 2508.17485, via Binyamini).
(c) CONDITIONAL on effective André–Oort as announced by Alpöge et al. and used in Hexagon 2612.01192 (all pure Shimura varieties), 2612.01220 (A_g) and 2612.01229 (orthogonal): all quaternionic Shimura varieties, including compact Shimura curves and their products, and the Hilbert–Siegel, orthogonal and unitary varieties of Theorem 9. The input used is the computable bound on the complexity of maximal special subvarieties, through Theorem A, 3 ⇒ 1.

Conversely, by Theorem A (1 ⇒ 2), any decision procedure for the downstairs theory makes André–Oort (or Manin–Mumford) effective.

Mixed Shimura varieties downstairs (torsion in CM fibres of the universal abelian scheme) are OPEN. They need effective mixed André–Oort, which none of the announced inputs states.

## 6. The law

**Uniformization Flip Law, general form.** Let π: D → Γ∖D be one of:
(I) the uniformization of a Shimura datum containing a quaternionic subdatum (Theorem 9);
(II) exp: Lie G → G(ℂ) for a semiabelian G over ℚ̄;
(III) the mixed uniformization of the universal elliptic curve.

Then:
- **Upstairs**, in algebraic coordinates on D, ∃⁺Th(ℂ, D^sp) ≡_m H10(k) for a *trap field* k. For (I), k is the totally real field F of a quaternionic subdatum, and every such F gives the same degree, Σ⁰₁-complete. For (II), k = ℚ, except k = K when G ~ Eⁿ with CM by K. For (III), k = ℚ.
- The trap comes from one of three mechanisms: rational translations (ℚ-rank ≥ 1, split conic), the descent cocycle (anisotropic conic), or ratios of lattice vectors (endomorphisms).
- **Downstairs**, ∃⁺Th(ℂ, Sp) is decidable iff André–Oort (Manin–Mumford) for Γ∖D is effective. This is unconditional for semiabelian G and for Y(1)ⁿ, and conditional on 2612.01192/01220/01229 for (I).

*Not-a-renaming check.* The law implies statements that none of its instances implies alone:
- upstairs undecidability for compact Shimura curves over any totally real field (descent trap);
- upstairs undecidability for anisotropic orthogonal and for unitary data;
- the exact degree H10(K) for CM elliptic exponentials;
- the chart-independence of the trap field.

Round 1 needed a modular slice, and Bhargava–Burungale, Scanlon and effective André–Oort say nothing upstairs.

## 7. Open problems

1. Does every Shimura datum with dim X > 0, including exceptional E₆ and E₇ and Hermitian forms over quaternion algebras, contain a quaternionic subdatum? If so, (I) covers all Shimura data.
2. Is H10(K) undecidable for imaginary quadratic K? This would make Theorem 11(b) Σ⁰₁-complete. It would follow if ℤ were Diophantine in K.
3. The Σ⁰₁ upper bound in Remark 12 without the period conjecture, for example for a single non-CM elliptic curve, where it needs the algebraic independence of ω₁ and ω₂.
4. Mixed downstairs: effective André–Oort for the universal elliptic curve over Y(1).
