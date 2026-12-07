# Other base fields


## Headline (ranked)

1. **K₀(Var_k) is non-reduced for every field k of characteristic 0 that has a Galois extension whose group has a quotient isomorphic to Q₈ × C₂ or to Q_{4n} with n ≥ 6.** Status: **PROVED** (§4). The proof is elementary: Weil restriction of a non-CM elliptic curve, End_k(Res_{L/k}E_L) = Z[G] exactly, and Swan's stably free non-free Z[G]-modules. This covers **Q** (explicitly, §4.4), **every number field** (Shafarevich), **Q_p for p ≥ 11**, **Q₂**, and every field whose algebraic part is one of these (§3). The nilpotent over Q is explicit up to Swan's module: R = Res_{L/Q}(E_L), with L = Q(√((2+√2)(3+√3)), √5) and E: y² = x³ + x + 1, so dim R = 16.
2. **K₀(Var_R) is non-reduced.** Status: **PROVED** (§5). Real forms of a *hyperbolic* type III family with m = 4 (g = 8) have End_R = O at very general points of the real locus. m = 3 cannot work over R (item 5).
3. **K₀(Var_k) is non-reduced for every algebraically closed k and every real closed k of characteristic 0.** Status: **PROVED modulo standard inputs** (§6): Faltings, Borel density, classical Hilbert irreducibility with real density, Serre's Frattini lemma, and representability of PEL moduli. Galois-generic algebraic points of the type III family give A over Q̄ with End = O. Points chosen in the real locus descend to Q̄ ∩ R. This settles item (a), and makes "trdeg ≥ 3" in Proof.md §3 unnecessary.
4. **Base-change principle.** Status: **PROVED** (§3). If k₀ is algebraically closed in k, then End_k(A_k) = End_{k₀}(A), and every Theorem-1 nilpotent over k₀ stays nonzero over k. So the question depends only on k₀ = Q̄ ∩ k, an algebraic extension of Q.
5. **No-go: over any field with an ordering, End_k(A) ⊇ an order of a definite quaternion algebra B over Q forces 4 | dim A.** Status: **PROVED** (§7). So the g = 6, m = 3 example of Proof.md can never carry its O-action over Q, R or any formally real field.
6. **All characteristic-0 fields.** Status: **CONDITIONAL** (§8.1). The hypothesis (H) is: some number field F carries an A with End_F(A) = End_{Q̄}(A) = O that is not Q̄-isogenous to any of its nontrivial Galois conjugates A^ρ. Given (H), Weil restriction from F gives the result for every k. §6 supplies everything except the non-isogeny clause.
7. **Fields not covered unconditionally.** Status: **OPEN**. These are algebraic extensions k₀ of Q, neither algebraically closed nor real closed, whose absolute Galois group has no quotient in {Q₈×C₂, Q_{4n} (n ≥ 6), …} and which contain no field of definition from §6. Examples: Q̄^h for a generic h ∈ G_Q (G_{k₀} ≅ Ẑ), or fixed fields of a Sylow-p subgroup of G_Q for p odd. A partial route for procyclic k₀ (cyclic quartic twists of CM curves give a definite quaternion component (−D,−1)_Q) is in §8.2, labelled CONDITIONAL.
8. **Characteristic p** (item (d)). Every construction here gives x² = 0 unconditionally. x ≠ 0 holds in the blow-up group K^bl(Var_k) unconditionally, and in K₀ only conditionally on Larsen–Lunts in characteristic p (§9).

---

## 0. Inputs

- **(LL)** Larsen–Lunts over any field F of characteristic 0: there is a surjective group morphism sb: K₀(Var_F) → Z[SB_F], sending a nonempty connected smooth proper X to its stable birational class, with kernel (L). [read] Nicaise–Shinder arXiv:1708.02790, Theorem 2.4.2 (proof via Bittner's presentation, Thm 2.4.1, valid over any field of characteristic 0).
- **(T)** Serre–Poonen tensor construction, as in Proof.md §0. It works over any field k with Λ = End_k(A). Full faithfulness is elementary: Hom_k(A^m, A^n) = M_{n×m}(Λ), both sides are additive, and projectives are summands of free modules. The image of an idempotent of End_k(A^n) is an abelian subvariety defined over k (characteristic 0).
- **(SA)** Strong approximation (Kneser, Platonov), as in Proof.md §0.
- **(HSM)** Hasse–Schilling–Maass: for a central simple algebra over a number field, the image of the reduced norm on GL_n(𝔄) is independent of n ≥ 1 (elements of the centre that are positive at real places where 𝔄 ramifies). (from memory) Reiner, *Maximal Orders*, Thm 33.15.
- **(Bass)** For a semilocal ring S, GL_n(S) = E_n(S)·diag(S^×, 1, …, 1). (from memory) Bass, *Algebraic K-theory*, Ch. V §9.
- **(Swan)** [read via Nicholson arXiv:1807.00307 Introduction, citing Swan, Crelle 342 (1983)]:
  - For G binary polyhedral, Z[G] has stably free cancellation (SFC) iff G is not Q_{4n} with n ≥ 6. So Z[Q_{4n}] fails SFC for n ≥ 6, and Q₈, Q₁₂, Q₁₆, Q₂₀, T̃, Õ, Ĩ all have SFC.
  - Z[Q₈ × C₂] fails SFC.
  - (Swan–Fröhlich, [Swan 1983, Thm A10], as used in Nicholson Thm 1.1) If G ↠ H and Z[G] has SFC, then Z[H] has SFC. The proof works for any surjection of Z-orders inducing a surjection of Q-algebras.
  - (Nicholson Thm C) If the Wedderburn decomposition of R[G] has at most one H-factor, Z[G] has SFC.
- **(Sha)** Shafarevich: every finite solvable group is a Galois group over every number field. (from memory) Neukirch–Schmidt–Wingberg, *Cohomology of Number Fields*, Thm 9.6.1.
- **(Fal)** Faltings: for an abelian variety A over a number field F, End_F(A) ⊗ Q_ℓ = End_{Q_ℓ[G_F]}(V_ℓA). (from memory) Faltings 1983, Satz 4.
- **(HIT)** Hilbert irreducibility over a number field F₀ with real density. If Z → A^n_{F₀} is a finite generically Galois cover with group W, then the x ∈ A^n(F₀) with decomposition group W form a Hilbert set. Hilbert sets are dense in ∏_{v∈Σ} F_{0,v}^n for any finite set Σ of places. (from memory) Serre, *Topics in Galois Theory*, §3.4–3.5; Lang, *Fundamentals of Diophantine Geometry*, Ch. 9; Geyer 1978 for density.
- **(Fr)** Serre's Frattini lemma for compact ℓ-adic Lie groups. Proved in §6.2 below.
- **(BD)** Borel density: an arithmetic subgroup of a connected semisimple Q-group G with G(R) having no compact factors is Zariski dense in G.

---

## 1. Theorem 1 over an arbitrary field of characteristic 0. PROVED (from LL, T)

**Theorem 1_k.** Let k be any field of characteristic 0, A an abelian variety over k, Λ = End_k(A), and P a f.g. projective right Λ-module with P ⊕ Λ ≅ Λ² ≅ P ⊕ P and P ≇ Λ. Then x := [P ⊗_Λ A] − [A] ∈ K₀(Var_k) satisfies x² = 0 and x ≠ 0.

*Proof.*
- x² = 0 exactly as in Proof.md §1(i). Every step is an isomorphism of k-varieties given by (T).
- x ≠ 0. Put A_P = P ⊗_Λ A. Both A_P and A are smooth, projective and geometrically connected. By (LL) it suffices to show they are not stably birational over k.
  - Suppose f: A_P × P^a ⇢ A × P^b is a birational map over k.
  - G := pr_A ∘ f is a rational map from a smooth variety to an abelian variety, so it extends to a morphism ((from memory) Milne, *Abelian Varieties*, Thm 3.1, any field).
  - Every morphism P^a_{k̄} → A_{k̄} is constant. So G(y, t) = g(y), with g(y) := G(y, t₀) for a k-point t₀ ∈ P^a(k).
  - Likewise pr_{A_P} ∘ f⁻¹ = h ∘ pr_A for a morphism h: A → A_P.
  - On the dense open set where f is an isomorphism, h(g(y)) = y. So h ∘ g = id, and symmetrically g ∘ h = id.
  - Hence g: A_P → A is an isomorphism of k-varieties. Then g = t_{g(0)} ∘ φ with φ an isomorphism of abelian varieties over k, where g(0) ∈ A(k) ((from memory) Milne Cor. 3.6).
  - By full faithfulness of (T), P ≅ Λ. Contradiction.
- No Albanese torsor issue arises: both varieties have the k-point 0. ∎

*Remark.* x is also a nonzero square-zero element of Poonen's monoid ring Z[AV_k].

## 2. Lemma 2′: rank-2 stably free modules over any Z-order are free. PROVED (SA, HSM, Bass)

**Lemma 2′.** Let Λ be a Z-order in a finite-dimensional semisimple Q-algebra 𝔄, and M a right Λ-module with M ⊕ Λ^r ≅ Λ^{r+2}. Then M ≅ Λ². In particular, if P ⊕ Λ ≅ Λ², then P ⊕ P ≅ Λ².

*Proof.*
1. M is locally free.
   - Λ_p = Λ ⊗ Z_p is semilocal and complete, so Krull–Schmidt holds for f.g. Λ_p-modules and M_p ⊕ Λ_p^r ≅ Λ_p^{r+2} gives M_p ≅ Λ_p².
   - So M = M_g := 𝔄² ∩ gΛ̂² for some g ∈ GL₂(𝔄̂).
2. Fix the reduced norm.
   - M ⊕ Λ^r ≅ Λ^{r+2} means diag(g, 1_r) ∈ GL_{r+2}(𝔄)·GL_{r+2}(Λ̂) (Proof.md §2 step 1).
   - Apply ν = nrd: ν(g) ∈ ν(GL_{r+2}(𝔄))·ν(GL_{r+2}(Λ̂)).
   - ν(GL_{r+2}(𝔄)) = ν(GL₂(𝔄)) by (HSM).
   - ν(GL_{r+2}(Λ_p)) = ν(Λ_p^×) by (Bass), because elementary matrices have reduced norm 1.
   - So ν(g) ∈ ν(GL₂(𝔄))·ν(Λ̂^×).
3. Steps 3–5 of Proof.md §2 apply verbatim.
   - SA applies to G′ = ker ν on GL₂(𝔄): each simple factor gives R_{Z_i/Q} SL_{2n_i}(D_i), which is simply connected, with noncompact real points.
   - So g ∈ GL₂(𝔄)·GL₂(Λ̂), and M ≅ Λ².
4. Finally, if P ⊕ Λ ≅ Λ², then P ⊕ P ⊕ Λ ≅ P ⊕ Λ² ≅ Λ³. Apply the lemma with M = P ⊕ P and r = 1. ∎

So in Theorem 1_k the condition P ⊕ P ≅ Λ² is automatic once P is stably free of rank 1. This is the "Jacobinski/Swan for rank 2" step of the brief, proved directly.

## 3. Base change and reduction to algebraic extensions of Q. PROVED

**Lemma 3.1.** Let k₀ ⊆ k be fields of characteristic 0 with k₀ algebraically closed in k, and A an abelian variety over k₀. Then End_k(A_k) = End_{k₀}(A).

*Proof.*
- End_{k̄}(A_{k̄}) = End_{k̄₀}(A_{k̄₀}), by rigidity of homomorphisms under extension of algebraically closed fields ((from memory) Conrad, "Chow's K/k-image and K/k-trace", Thm 3.19).
- G_k → G_{k₀} is surjective, because k₀ is algebraically closed in k and the extension is separable, so k and k̄₀ are linearly disjoint over k₀.
- Hence End_k(A_k) = End_{k̄₀}(A)^{G_k} = End_{k̄₀}(A)^{G_{k₀}} = End_{k₀}(A). ∎

**Corollary 3.2.** If (A, P) over k₀ satisfies Theorem 1_{k₀}, then (A_k, P) satisfies Theorem 1_k. So K₀(Var_k) is non-reduced.

*Proof.* P ⊗_Λ A commutes with base change (it is a cokernel), and Λ is unchanged by 3.1. ∎

Likewise, if L/k₀ is Galois with group G, then L ⊗_{k₀} k is a field, Galois over k with group G.

So the conjecture "K₀(Var_k) is non-reduced for every k of characteristic 0" reduces to **every subfield k₀ ⊆ Q̄**, taking k₀ = Q̄ ∩ k.

## 4. Theorem B: twisted group rings via Weil restriction. PROVED

**Theorem B.** Let k be a field of characteristic 0 and L/k a finite Galois extension with group G. Let E/k be an elliptic curve with End_{k̄}(E) = Z, and R := Res_{L/k}(E_L), an abelian variety of dimension |G|. Then:

(i) End_k(R) = Z[G], via the natural action of G on R.

(ii) If Z[G] has a stably free non-free module P (so P ⊕ Z[G] ≅ Z[G]²), then x = [P ⊗_{Z[G]} R] − [R] is a nonzero square-zero element of K₀(Var_k).

*Proof of (i).*
- Adjunction: Hom_k(B, Res_{L/k}C) ≅ Hom_L(B_L, C) via f ↦ ε ∘ f_L, where ε: (Res C)_L → C is the counit.
- So End_k(R) ≅ Hom_L(R_L, E_L).
- Over L, L ⊗_k L ≅ ∏_{σ∈G} L via a ⊗ b ↦ (a σ(b))_σ. Hence R_L ≅ ∏_σ E_L (E is defined over k), and ε is the projection to the σ = 1 factor.
- So Hom_L(R_L, E_L) = ⊕_σ End_L(E_L) = Z^G.
- τ ∈ G acts on R through id ⊗ τ on the second tensor factor, which permutes the factors (σ ↦ στ). So ε ∘ τ_L is the projection onto factor τ (or τ⁻¹, depending on convention).
- The ring map Z[G] → End_k(R) composed with the adjunction bijection is therefore Σ a_τ τ ↦ (a_τ)_τ, a bijection onto Z^G.
- So Z[G] → End_k(R) is a ring isomorphism. Z[G]^op ≅ Z[G] via g ↦ g⁻¹, so sidedness is harmless. ∎

*Proof of (ii).*
- P ⊕ P ≅ Λ² by Lemma 2′, and P ≇ Λ.
- Apply Theorem 1_k. ∎

**Choice of E.** Over any field of characteristic 0 take j(E) = 1/2, or any non-integral rational j. CM j-invariants are algebraic integers, so End_{k̄}(E) = Z. For example, y² = x³ + x + 1 has j = 6912/31.

**4.1 Which G work.** By (Swan) and Swan–Fröhlich, Z[G] fails SFC whenever G has a quotient Q₈ × C₂ or Q_{4n} with n ≥ 6. Only the quotient matters: the fixed field of the kernel is an H-extension. So the condition on k is that **k has a Galois extension with group in 𝒬 = {Q₈ × C₂, Q₂₄, Q₂₈, Q₃₂, …}**, or more generally with any group failing SFC.
- **Smallest order.** Every group of order < 16 has SFC: only Q₈ and Q₁₂ fail the Eichler condition there, and each has m_H = 1, so Nicholson Thm C applies.
- **Order 16.** Q₈ × C₂ fails SFC (Swan). Q₁₆ has SFC (Swan). C₄ ⋊ C₄ has m_H = 1: its two 2-dimensional irreducibles factor through Q₈ and D₈. So it has SFC.
- So **Q₈ × C₂ is the unique minimal-order choice**, and dim R = 16.
- **Q₈ alone is KILLED**: Z[Q₈] has SFC (Swan). Q₃₂ works (n = 8), as do all Q_{4n} with n ≥ 6. T̃, Õ, Ĩ do not.

**4.2 Number fields.** Every number field k has Q₈ × C₂-, Q₂₄- and Q₃₂-extensions by (Sha). **K₀(Var_k) is non-reduced for every number field k. PROVED.**

**4.3 Local fields (examples).**
- *Q_p, p ≥ 11.*
  - Put n = (p+1)/2 ≥ 6. Q_{4n} = ⟨x, y | x^{2n} = 1, y² = x^n, yxy⁻¹ = x⁻¹⟩ is a quotient of the tame Galois group ⟨σ, τ | στσ⁻¹ = τ^p⟩ via τ ↦ x, σ ↦ y.
  - This works because x^p = x⁻¹ (p ≡ −1 mod 2n), and p ∤ 4n = 2(p+1).
  - So Q_p has a Q_{2(p+1)}-extension. **PROVED.**
- *Q₂.* The maximal pro-2 quotient of G_{Q₂} is the Demushkin group ⟨x₁, x₂, x₃ | x₁² x₂⁴ [x₂, x₃] = 1⟩ ((from memory) Serre 1963; Labute). Take x₁ = (i, c), x₂ = j, x₃ = i in Q₈ × C₂ = Q₈ × ⟨c⟩. Then x₁² x₂⁴ [x₂, x₃] = (−1)(1)(−1) = 1, and these elements generate. So Q₂ has a Q₈ × C₂-extension. **PROVED modulo the cited presentation.**
- *Q₃, Q₅, Q₇.* Not settled here. Tame Q_{4n}-extensions need p ≡ −1 mod 2n, or n odd with p ≡ −1 mod n. Q₈ × C₂ is not metacyclic, so it is never tame. Wild constructions, e.g. Q₂₄ over Q₃ with wild inertia C₃, look feasible but were not checked. These fields are covered anyway if they contain a §6 field of definition: OPEN.

**4.4 Explicit nilpotent over Q.**
- L₈ = Q(√((2+√2)(3+√3))) is Dedekind's Q₈-extension. Its quadratic subfields lie in Q(√2, √3), so L = L₈(√5) has group Q₈ × C₂.
- Take E: y² = x³ + x + 1 and R = Res_{L/Q}(E_L), of dimension 16. Then End_Q(R) = Z[Q₈ × C₂].
- For Swan's stably free non-free P, [P ⊗ R] − [R] is a nonzero square-zero element of K₀(Var_Q).
- P is not written down explicitly here. Swan's construction is a Milnor patching over the fibre square of Z[Q₈ × C₂].

**4.5 Answer to brief (b), "Hom_k(Res E, Res E) = Hom_L(E_L, ⊕_σ E_L^σ)".** Yes, this is exactly the adjunction above with E^σ = E. Equality End_k(R) = Z[G] holds precisely because End_L(E_L) = Z. With CM it becomes the skew group ring End(E_{k̄}) * G (§8.2).

## 5. K₀(Var_R) is non-reduced. PROVED

### 5.1 The hyperbolic type III datum (m = 4, g = 8)

- B is the definite quaternion algebra over Q ramified at {11, ∞}, O a maximal order with h(O) = 2, and b ↦ b̄ the canonical involution.
- V = B⁴ (row vectors, B acting on the left), with lattice L = O⁴. Write z = (x, x′) with x, x′ ∈ B².
- The form is ψ(z, w) = trd(x ȳ′ᵗ − x′ ȳᵗ). It is alternating, Z-valued on L, and satisfies ψ(bz, w) = ψ(z, b̄w).
- End_B(V) = M₄(B) acting on the right.
- The real structure is c := right multiplication by diag(1, 1, −1, −1). It is B-linear, c² = 1, c(L) = L, and ψ(cz, cw) = −ψ(z, w).
- D is the set of J ∈ End_B(V_R) with J² = −1, ψ(Jz, Jw) = ψ(z, w) and ψ(z, Jz) > 0 for z ≠ 0. For J ∈ D, A_J := (V_R, J)/L is a polarized abelian 8-fold with O ⊆ End(A_J). Moreover End(A_J) = {f ∈ End_Q(V) : fL ⊆ L, fJ = Jf}.
- The base point is J₀ = [[0, 1], [−1, 0]] (2×2 blocks, right action), and D⁺ is its connected component. One checks directly that J₀ ∈ D.

**Real locus.** σ(J) := −cJc is an antiholomorphic involution of D. Its fixed points M are the J anticommuting with c.
- Such J are anti-diagonal: J = [[0, α], [β, 0]].
- J² = −1 forces β = −α⁻¹.
- ψ-invariance forces βᾱᵗ = −1, so ᾱᵗ = α (quaternionic hermitian).
- Positivity reads ψ(z, zJ) = trd(xαx̄ᵗ) + trd(x′α⁻¹x̄′ᵗ) > 0, so α is positive definite.
- Hence **M ≅ Herm₂⁺(H)**, which is convex, contains J₀, and has real dimension 6 = dim_C D = m(m−1)/2.

**Real structures.** For J ∈ M, c is an antiholomorphic involution of A_J preserving the polarization up to the sign required for a real structure (E(cz, cw) = −E(z, w)). So A_J is defined over R.
- By GAGA, c is an algebraic isomorphism A_J → Ā_J. This gives a descent datum for C/R, which is effective since A_J is projective.
- O commutes with c (left versus right multiplication), so O ⊆ End_R(A_J).
- End_R(A_J) = {f ∈ End_C(A_J) : fc = cf}.

### 5.2 Lemma 5.2 (generic End is B). PROVED

*Statement.* If f ∈ End_Q(V) commutes with every J ∈ D⁺, then f ∈ B (left multiplication).

*Proof.*
1. *The group.* Let G^der = SU_B(V, ψ). Over Q̄, B ⊗ Q̄ = M₂ and the quaternionic skew-hermitian form becomes, by Morita, a symmetric form on W = Q̄⁸. So G^der_{Q̄} ≅ SO(8) and V ⊗ Q̄ ≅ Q̄² ⊗ W, with B acting on Q̄² and G^der on W.
2. *Commutant.* W is absolutely irreducible for SO(8). So End_{G^der}(V ⊗ Q̄) = M₂(Q̄) = B ⊗ Q̄.
3. *The real group.* G^der(R) = SO*(8), and so*(8) is simple (so(8, C) is simple). Let N = G^der(R)°. Then J₀ normalises N, and θ := Ad(J₀) is an automorphism of N.
4. *Commuting.* For g ∈ N, gJ₀g⁻¹ ∈ D⁺ (N is connected and preserves D), so f commutes with gJ₀g⁻¹. So f commutes with every g θ(g)⁻¹ = (gJ₀g⁻¹)J₀⁻¹.
5. *These generate N.* The elements g θ(g)⁻¹ generate a connected normal subgroup of N: n·gθ(g)⁻¹·n⁻¹ = (ng)θ(ng)⁻¹ · (nθ(n)⁻¹)⁻¹. It is nontrivial, since otherwise J₀ would centralise N and so lie in B_R ∩ M₄(B_R)^{right} = R, impossible as J₀² = −1. Since Lie(N) is simple, the subgroup is all of N.
6. *Conclude.* So f commutes with N, hence with its Zariski closure G^der_R. By step 2, f ∈ (B ⊗ R) ∩ End_Q(V) = B. ∎

Consequently, for J ∈ D⁺ outside the countable union of the analytic sets Z_f = {J : fJ = Jf}, f ∈ End_Q(V) ∖ B, we have End⁰(A_J) = B. Then End(A_J) is an order containing the maximal order O, hence End(A_J) = O.
- Each Z_f is complex-analytic: fJ = Jf iff f preserves V_J^{−1,0}, a closed condition on the Grassmannian.
- Each Z_f is proper in D⁺ by Lemma 5.2.
- This reproves (Sh) of Proof.md for this family, with no appeal to Shimura's list of exceptions. The same proof works for any m ≥ 3, since so*(2m) is simple. m = 2 fails exactly because so*(4) ≅ su(2) ⊕ sl(2, R) is not simple.

### 5.3 Theorem R

**Statement.** For very general α ∈ Herm₂⁺(H), the real abelian 8-fold A_{J(α)} has End_R = O. Hence, with I a non-principal right O-ideal, x = [I ⊗_O A] − [A] is a nonzero square-zero element of K₀(Var_R). The same holds over every field containing R, by §3: R and C are the only possibilities for Q̄-closures there, and C is covered by Proof.md or §6.

*Proof.*
1. *M is not contained in any proper Z_f.*
   - M is the fixed locus of an antiholomorphic involution, so near any p ∈ M there are holomorphic coordinates z with σ(z) = z̄. Take z = (w + \overline{w∘σ})/2 for any holomorphic chart w.
   - In these coordinates M = R⁶ ⊂ C⁶ locally.
   - A holomorphic function vanishing on R⁶ near 0 has all Taylor coefficients 0.
   - So if Z_f ⊇ M ∩ U for some open U, then Z_f contains an open subset of D⁺, hence Z_f = D⁺ by the identity principle. This contradicts Lemma 5.2.
2. *Baire.* So each Z_f ∩ M is a proper real-analytic subset of the connected real-analytic manifold M, hence nowhere dense. By Baire, M ∖ ⋃_f Z_f ≠ ∅.
3. *Endomorphisms.* For such J, End_C(A_J) = O. Every element commutes with c, so End_R(A_J) = O.
4. *Module input.* Lemma 2 of Proof.md, or Lemma 2′, gives I ⊕ O ≅ O² ≅ I ⊕ I, and I ≇ O.
5. *Conclude.* Apply Theorem 1_R. ∎

## 6. Algebraically closed and real closed fields: Galois-generic algebraic points. PROVED modulo standard inputs

### 6.1 Set-up

- Fix N ≥ 3 and let S_N be the fine moduli scheme of quadruples (A, ι: O → End A, λ, η) of the type of (L, ψ), with a level-N structure η. It is a quasi-projective scheme over Q(ζ_N) ((from memory) Mumford GIT Thm 7.9 plus the standard PEL closed conditions; Kottwitz JAMS 1992 §5, where representability does not need the Hasse principle). Put Γ = Γ(N) ∩ SU(L, ψ).
- Let S be the geometrically irreducible component whose complex points contain Γ\D⁺, with universal family A_J. It is defined over a number field F₀.
- ℓ-adic monodromy: ρ: π₁^ét(S) → GL(L ⊗ Z_ℓ), with Π := ρ(π₁(S)).
- The geometric image is the closure Γ̄_ℓ of Γ, since π₁^ét(S_{Q̄}) = Γ̂ (D⁺ is contractible and Γ is torsion-free).
- Every open subgroup U ⊆ Γ̄_ℓ meets Γ in a finite-index, hence arithmetic, subgroup. By (BD), U is Zariski dense in G^der_{Q_ℓ}, since SO*(8) has no compact factor.

### 6.2 Serre's lemma (Fr). PROVED

*Statement.* There is an open normal subgroup N_Π ⊆ Π such that any closed subgroup H ⊆ Π with H·N_Π = Π equals Π.

*Proof.*
- Π is a compact ℓ-adic Lie group, so it has an open normal pro-ℓ subgroup Π₀ that is finitely generated.
- The Frattini subgroup Φ(Π₀) is open and characteristic in Π₀, hence normal in Π. Put N_Π = Φ(Π₀).
- If H N_Π = Π, then Π₀ = (H ∩ Π₀) N_Π by the modular law, since N_Π ⊆ Π₀.
- So H ∩ Π₀ surjects onto Π₀/Φ(Π₀), hence H ∩ Π₀ = Π₀ by the Frattini property.
- Then H ⊇ N_Π and H = Π. ∎

### 6.3 Proposition 6.3 (Galois-generic points)

*Statement.* There are a number field F and s ∈ S(F) with ρ_s(G_F) = Π. For any such s, End_{Q̄}(A_s) = O and every endomorphism is defined over F.

*Proof.*
1. *Hilbert irreducibility.*
   - Let Y → S be the finite étale Galois cover attached to ρ⁻¹(N_Π), with group Π/N_Π.
   - Choose a finite map φ: S° → A⁶ from an affine open (Noether normalization), and let W be the group of the Galois closure of Y → A⁶.
   - Pick x ∈ A⁶(F₀) in the Hilbert set of (HIT) and in the étale locus. Then G_{F₀} acts on the fibre of the Galois closure through all of W.
   - For s ∈ φ⁻¹(x) with F = F₀(s), G_F acts transitively on the fibre Y_s: the stabiliser of the coset of s acts transitively on the sub-cosets.
   - Y_s is a Π/N_Π-torsor, so ρ_s(G_F) N_Π = Π, and ρ_s(G_F) = Π by 6.2.
2. *Endomorphisms over finite extensions.* For every finite F′/F, ρ_s(G_{F′}) is open in Π, so it contains an open subgroup of Γ̄_ℓ. That subgroup is Zariski dense in G^der_{Q_ℓ}.
3. *Faltings.* By (Fal), End_{F′}(A_s) ⊗ Q_ℓ ⊆ End_{G^der}(V_ℓ) = B ⊗ Q_ℓ, using Lemma 5.2 step 2.
4. *Conclude.* O ⊆ End_F(A_s) through ι. So End⁰_{Q̄}(A_s) = B, and End_{Q̄}(A_s) is an order containing O, hence equal to O. All of it is defined over F. ∎

**Alternative citations** for the existence of Galois-generic or Mumford–Tate-generic algebraic points (not needed above): (from memory) Noot, Compositio 97 (1995) 161–171; Masser, Bull. SMF 124 (1996) 457–476; Serre, *Lectures on the Mordell–Weil theorem*, §10.6. The same argument works for the m = 3 family of Proof.md, which settles item (a) as posed.

### 6.4 Corollary (Q̄ and all algebraically closed fields)

**Statement.** K₀(Var_{Q̄}) is non-reduced, and so is K₀(Var_k) for every algebraically closed k of characteristic 0.

*Proof.*
- Apply Theorem 1_{Q̄} to A_s ⊗ Q̄ with Λ = O and P = I.
- Then Lemma 3.1 with k₀ = Q̄. ∎

**PROVED modulo the inputs listed in §6.1.**

### 6.5 Real closed fields (k₀ = R_alg := Q̄ ∩ R)

**Statement.** K₀(Var_{R_alg}) is non-reduced, and hence so is K₀(Var_k) for every real closed k and every k with Q̄ ∩ k real closed.

*Proof.*
1. *The coarse moduli space.* Let X be the coarse moduli space over Q of triples (A, ι, λ) of our type. Complex conjugation on X(C) sends [A] to [Ā]. So the image of M lies in X(R).
2. *The component.* That image is Zariski dense in the component X⁺ ⊇ im(D⁺), by the totally-real argument of §5.3. So X⁺ is conjugation-stable, and its field of definition F₀ is real.
3. *Automorphisms.* On the dense open X° where Aut(A, ι, λ) = {±1}, the cover S_N → X° is étale. The centraliser of ι(O) in End⁰ is Q, so generically Aut = ±1.
4. *Choice of x.* Run 6.3 with φ: X⁺° → A⁶ over F₀. Choose x in the Hilbert set and also in the real open set φ(M ∩ X°). The latter contains a nonempty open subset of R⁶ = A⁶(F₀ ⊗_v R), because φ|_M is a local diffeomorphism at a generic point of M. This is possible by the real density in (HIT).
5. *The point.* Let s ∈ M with φ(s) = x and y ∈ S_N over s. Then A_y over F₀(y) is Galois-generic, so End_{Q̄}(A_y) = O, and A_y ⊗ C ≅ A_J for some J ∈ M.
6. *Descent.* c: A_J → Ā_J is an isomorphism of complex abelian varieties, and both are defined over Q̄. So c is defined over Q̄ by rigidity, with c̄c = 1. This is a descent datum for Q̄/R_alg; it is effective since the variety is projective.
7. *Endomorphisms.* The descended A′ has End_{R_alg}(A′) = {f ∈ O : c f̄ c⁻¹ = f} = O.
8. *Conclude.* Apply Theorem 1 and §3. ∎

**PROVED modulo standard inputs.** A′ is already defined, with its O-action, over a real number field F_R ⊂ R. So every k whose algebraic part contains a conjugate of F_R is also covered.

## 7. No-go: formally real fields need 4 | g. PROVED

**Statement.** Let k admit an ordering, and let A/k have an order of a definite quaternion algebra B over Q inside End_k(A). Then 4 | dim A.

*Proof.*
1. *Reduce.* Base change to a real closure k^r of k, and let c be the generator of Gal(k̄^r/k^r) ≅ Z/2. Pick a prime ℓ that ramifies in B (ℓ = 11 here), so B_ℓ is a division algebra.
2. *c is antisymplectic.* c acts on V_ℓ(A) as an involution commuting with B_ℓ. It acts on μ_{ℓ^∞} by inversion, so e(cx, cy) = e(x, y)⁻¹ for the Weil pairing of a polarization. Hence the ±1-eigenspaces are Lagrangian, each of dimension g.
3. *Conclude.* Each eigenspace is a B_ℓ-module, and B_ℓ is a 4-dimensional division algebra over Q_ℓ. So 4 | g. ∎

**Consequences.**
- **KILLED:** the m = 3 (g = 6) type III example cannot be defined with its O-action over Q, over R, or over any formally real field.
- Over formally real fields one must use m even. The real locus forces V⁺ to be a B-stable Lagrangian, so the skew-hermitian space is hyperbolic. m = 2 hyperbolic is the square-discriminant exception, and every point of its real locus has J a real scalar block with End ⊋ O. This was checked directly: J = [[0, α], [−α⁻¹, 0]] with α ∈ R_{>0}, so A ≅ O ⊗ E_τ. **KILLED.** So m = 4 is the minimum.
- Theorem B is unaffected, since Z[G] is not a quaternion order.

## 8. Toward every field of characteristic 0

### 8.1 Conditional uniform theorem

**(H).** There are a number field F and A/F with End_F(A) = End_{Q̄}(A) = O, and Hom_{Q̄}(A^ρ, A^{ρ′}) = 0 for distinct embeddings ρ, ρ′: F → Q̄.

**Theorem 8.1.** Under (H), K₀(Var_k) is non-reduced for every field k of characteristic 0.

*Proof.*
1. *Set-up.* Write F ⊗_Q k = ∏_j K_j and fix one factor K = K_j. Put A_K = A ⊗_F K and R := Res_{K/k}(A_K).
2. *Adjunction.* End_k(R) = Hom_K(R_K, A_K).
3. *Over k̄.* R_{k̄} = ∏_ρ (A^{ρ|_F})_{k̄}, where ρ runs over the k-embeddings K → k̄. Distinct ρ have distinct restrictions to F, since K is generated by F and k.
4. *Only the identity contributes.* By (H) and rigidity, Hom_{k̄}(R_{k̄}, A_{k̄}) has only the ρ = id summand, which is End_{k̄}(A) = O. G_K permutes the summands and fixes this one.
5. *Endomorphisms.* So End_k(R) = End_K(A_K) = O. The natural ring map End_K(A_K) → End_k(R) composed with the adjunction is the identity on that summand, so this is a ring isomorphism.
6. *Conclude.* Apply Theorem 1_k with P = I. ∎

**What is missing.** §6 gives (F, A) with End_F = End_{Q̄} = O. Only the non-isogeny clause is open. It fails exactly when A is Q̄-isogenous to a nontrivial conjugate, i.e. s and ρ(s) lie in one Hecke orbit.

**Suggested route.**
- Choose x ∈ Q⁶ in the Hilbert set and p-adically close to x₀ ∈ A⁶(F_p), where the fibre over x₀ splits into d F_p-points whose reductions are pairwise non-isogenous over F̄_p.
- Then F ⊗ Q_p ≅ Q_p^d.
- An isogeny A^ρ ~ A over any finite extension would give F̄_p-isogenous reductions at two different primes above p. Potential good reduction and the isogeny class of the reduction are both invariant.
- This needs a Chebotarev or equidistribution statement for Frobenius on S mod p: plausible, not checked. Galois-conjugate *components* of X related by Hecke operators must also be handled.

**Status: CONDITIONAL on (H).**

### 8.2 Procyclic and other small Galois groups: a CM crossed-product route. CONDITIONAL

Let k be a field of characteristic 0 and K = Q(√−D) with h(K) = 1, so E with CM by O_K is defined over Q. Assume K ⊄ k, and let L/k be cyclic of degree 4 containing kK.

1. *Endomorphisms.* As in Theorem B(i), End_k(Res_{L/k}E_L) = O_K * C₄, the skew group ring, where σ acts on O_K by conjugation through C₄ → Gal(kK/k).
2. *Wedderburn decomposition.* σ² is central, which gives K * C₄ ≅ M₂(Q) × (−D, −1)_Q.
   - The σ² = −1 component is K ⊕ Kσ with σ² = −1 and σa = āσ. This is the quaternion algebra (−D, −1)_Q, which is **definite**.
   - So End⁰_k fails the Eichler condition with cyclic Galois group, which Theorem B cannot achieve.
3. *Transfer.* By Swan–Fröhlich (Swan 1983, Thm A10, for orders), if the quotient order Λ₋ = O_K + O_Kσ fails SFC, so does Λ = O_K * C₄. Lemma 2′ and Theorem 1_k then give a nilpotent.
4. *Class numbers.*
   - h(Λ₋) ≥ h(maximal order). For D = 163 the algebra (−163, −1)_Q is ramified at {163, ∞} and its maximal order has class number 14.
   - The locally free class group of Λ₋ has order ≤ |Z₂^×/Z₂^{×2}| = 4.
   - **Not shown:** that the stably free fibre (the fibre over the trivial class) has ≥ 2 classes. Masses of the fibres need not be equal.
5. *Coverage.* If this holds for some Heegner D with √−D ∉ k₀, it covers every k₀ with procyclic G_{k₀} ≅ Ẑ, e.g. Q̄^h. In that case the unique quadratic extension equals k₀(√−D), and a cyclic quartic extension exists.

**Status: CONDITIONAL** on Λ₋ failing SFC for some admissible D.

### 8.3 Coverage summary

K₀(Var_k) is non-reduced, unconditionally, when k₀ = Q̄ ∩ k satisfies one of:
- k₀ = Q̄ (§6.4);
- k₀ is real closed (§6.5);
- G_{k₀} has a quotient failing SFC (§4), including every number field;
- k₀ contains a conjugate of the field of definition F or F_R from §6.

Every field containing R or C is included. Uncovered (OPEN): for example Q̄^h for generic h; fixed fields of Sylow-p subgroups of G_Q for p odd (all finite quotients are p-groups, which have SFC because the Eichler condition holds for odd order); and Q^{solv}-type fields, unless they contain a §6 field.

## 9. Characteristic p (item (d)). Note only

- Theorem B is characteristic-free once End_{k̄}(E) = Z, for example k = F_p(t) and E with transcendental j. End_k(R) = Z[G], so x² = 0 **PROVED**.
- Groups in 𝒬 occur over F_p(t) by Shafarevich for global function fields ((from memory) NSW 9.6.1; for p = 2 and 2-groups, Artin–Schreier–Witt).
- x ≠ 0:
  - In the blow-up group K^bl(Var_k) (smooth projective generators, blow-up relations; a ring under ×), the map to Z[SB_k] is defined unconditionally: blow-ups preserve the stable birational class. The proof of Theorem 1(ii) is characteristic-free. So x is a nonzero nilpotent of K^bl, **PROVED**.
  - In K₀ itself, x ≠ 0 is **CONDITIONAL** on Larsen–Lunts, or Bittner, in characteristic p, i.e. on resolution plus weak factorization.
- Over finite fields every elliptic curve has End ⊋ Z and Galois groups are cyclic, so Theorem B gives nothing there. GrothendieckRingNilpotents.md §4 covers F_q mod-res.

## 10. Dead ends and no-gos recorded

- **Q₈, Q₁₂, Q₁₆, Q₂₀, T̃, Õ, Ĩ and C₄ ⋊ C₄ in Theorem B: KILLED** (SFC holds: Swan, Nicholson Thm C).
- **Abelian G, and G of odd order: KILLED.** The Eichler condition holds, so Jacobinski cancellation applies. Cyclic G with non-CM E gives a commutative Z[G].
- **Twisted forms of E² (E CM) over k: KILLED.** The fixed algebra of a genuine cocycle is M₂(Q) by Hilbert 90, so it is never definite. Only the "projective" twisting of §8.2 gives a definite component.
- **m = 3 over formally real fields; m = 2 hyperbolic: KILLED** (§7).
- **"Very general point" arguments over countable fields: KILLED** (Q̄ and R_alg are countable). Hence the Galois-generic route of §6.
- **Field-of-moduli descent on coarse X** for general k₀: the obstruction lies in H²(G_{k₀}, ±1). It vanishes when G_{k₀} has odd supernatural order, but finding a Galois-generic k₀-point is the real obstacle (OPEN).
- **Linear invariants** cannot detect any of these x (GrothendieckRingNilpotents.md Lemma 5). Only Z[SB] and Z[AV] are used.

## 11. Open items (ranked)

1. Prove (H) (§8.1), i.e. a Galois-generic type III point not isogenous to its conjugates. This would settle the conjecture for all fields of characteristic 0.
2. §8.2: decide whether some Heegner D gives a quaternion order O_K + O_K j (j² = −1) with a non-free stably free ideal, or more generally use h(K) > 1 with Q(j) ⊂ k. This would cover procyclic fields.
3. Q₃, Q₅, Q₇: realize some group of 𝒬, or embed a §6 field.
4. Fields with pro-p absolute Galois group, p odd: find a k₀-rational End-generic type III point. Hilbert-fibre counting works when p ∤ deg φ.
5. Audit the inputs of §6.1: PEL representability for type D, the component's field of definition, and Γ̂ = π₁^ét.
6. Write Swan's module for Z[Q₈ × C₂] explicitly, to make §4.4 fully explicit.
