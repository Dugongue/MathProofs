# Nilpotents in K₀(Var): proof without Shimura, the fields Q̄, Q and Q(i), minimal dimensions, structure of the nilradical

Status: informal written proofs, not independently audited. Labels: PROVED, PROVED-MOD-RES (uses a statement of the Resolution Lean project as its PDF expositions render it), CONDITIONAL, OPEN, KILLED; see ResolutionFallout/README.md.


**Error report on ResolutionFallout/GrothendieckRingNilpotents.md Theorem 3: none found.** The one input taken on citation, Shimura's theorem (Sh), is now replaced by a self-contained proof (§1), so Theorem 3 no longer depends on Shimura 1963. Two remarks in ResolutionFallout/GrothendieckRingNilpotents.md §3 are superseded: "trdeg_Q k ≥ 3 suffices" (true, but now not needed) and "Q̄ should follow from Masser" (now proved by another route, §2).

## Headline (ranked)

1. **K₀(Var_Q) is not reduced.** An explicit abelian 4-fold R over Q, a Weil restriction of a quadratic twist of the CM curve j = −2¹⁵, has End_Q(R) = a maximal order O of the quaternion algebra ramified at {11, ∞}. x = [I ⊗_O R] − [R] satisfies x² = 0 and x ≠ 0. **PROVED** (classical inputs: Weil restriction, LL over fields of characteristic 0 via Bittner/AKMW, Weil's extension theorem). Over Q(i) an abelian **surface** suffices. The same holds over every field k of characteristic 0 with √−q ∉ k(i) for some q ∈ {11, 19, 43, 67, 163} (§3). This x dies in K₀(Var_Q̄).
2. **Theorem 3 secured and sharpened.** For every definite quaternion algebra B over Q, every order Λ ⊂ B and every m ≥ 3 (and m = 2 when the skew-hermitian form has non-square discriminant), there is a complex abelian 2m-fold with End = Λ exactly. Proof: explicit Riemann form, a Lie-ideal argument and Baire, with no appeal to Shimura (§1). **PROVED.** Hence the smallest dimension over C is **4** (lower bound PROVED, §1.4). Over Q it is 4, over Q(i) it is 2, over F̄_p (p = 11 or p ≥ 17) it is 1 (mod-res).
3. **k = Q̄: K₀(Var_Q̄) is not reduced.** **PROVED** on cited classical inputs: Serre's ℓ-adic Hilbert irreducibility, Borel density, the comparison theorem, and representability of PEL moduli (§2).
4. **Structure.** (i) The nilradical of Poonen's ring Z[AV_k] equals the Z-span of {[A] − [B] : A² ≅ AB ≅ B²}, and Z[AV_k]/nil is the reduced ring Z[AV_k/ρ]. AV_k is separative iff every End_k(A) is Hermite. This holds for any field k; it is **PROVED** given Jacobinski cancellation and Hewitt–Zuckerman. (ii) K₀(Var_k) has nilpotents of **every** order n+1, so its nilradical is not a nilpotent ideal. This is PROVED for k = C, Q̄, Q and the fields of §3 (§4). **Corrected 2026-12-18:** the earlier clause for k ⊇ F̄_p is withdrawn; over F̄_p every nilpotent combination of abelian-variety classes squares to zero (NilpotencyIndexOfAbelianVarietyClassesInCharacteristicP, Cor. C).
5. **(d) Unconditional x ≠ 0 in characteristic p: OPEN.** New kill: a local-blindness lemma, stronger than ResolutionFallout/GrothendieckRingNilpotents.md Lemma 5 (§5.1). New partial result: ν ≠ 0 in the dimension-≤2 Grothendieck group K₀(Var_{≤2}) in every characteristic, **PROVED** (§5.2). The missing statement is isolated in §5.3.

---

## 1. Theorem 3 without Shimura

### 1.1 Set-up

Let B be a definite quaternion algebra over Q, with canonical involution b ↦ b̄. Put B_R = H. Fix m ≥ 2 and V = B^m (row vectors). B acts on V on the left, and M_m(B) acts on the right. For X ∈ M_m(B) let X* = conjugate transpose. Choose T = diag(t₁, …, t_m) with t_i ∈ B nonzero pure quaternions (t̄_i = −t_i), so T* = −T.

- E(v, w) := trd(v T w*), for v, w ∈ V. Here trd: M_1(B) → Q is the reduced trace, and v T w* ∈ B.
  - E is Q-bilinear and alternating: E(w, v) = trd(wTv*) = trd((wTv*)*) = trd(v T* w*) = −E(v, w), because trd(b̄) = trd(b).
  - E(bv, w) = trd(b vTw*) = trd(vTw* b) = E(v, b̄w). So the Rosati involution induced on B is the canonical one.
- Over R write t_i = λ_i u_i with λ_i = nrd(t_i)^{1/2} > 0 and u_i ∈ H a unit pure quaternion, so u_i² = −1. Put S := diag(u₁, …, u_m) ∈ M_m(H), and J_S(v) := vS on V_R = H^m.
  - S² = −1.
  - S T S* = diag(u_i λ_i u_i ū_i) = T.
  - T S* = diag(λ_i u_i ū_i) = diag(λ_i).
  - Hence E(J_S v, J_S w) = trd(v STS* w*) = E(v, w).
  - E(v, J_S v) = trd(v T S* v*) = Σ_i λ_i trd(v_i v̄_i) = 2Σ λ_i nrd(v_i) > 0 for v ≠ 0. (If one's sign convention for Riemann forms is the opposite, replace T by −T.)
- Let G₁ := {g ∈ GL_m(B) : g T g* = T}, a Q-group acting on V on the right. Its Lie algebra is 𝔤_Q = {X ∈ M_m(B) : XT + TX* = 0}. For g ∈ G₁(R) put S_g := g⁻¹ S g.
  - S_g² = −1 and S_g T S_g* = T.
  - T S_g* = g⁻¹(TS*)(g⁻¹)* is positive definite hermitian.
  - So every J_g := J_{S_g} is a complex structure for which E is a Riemann form.
  - S ∈ 𝔤_R: from STS* = T and (S*)⁻¹ = −S* we get ST = −TS*.
- For an order Λ ⊂ B put L := Λ^m ⊂ V, and A_g := (V_R, J_g)/L. A multiple of E is integral on L, so A_g is a complex abelian variety of dimension 2m (Riemann). Left multiplication by λ ∈ Λ preserves L and commutes with J_g, so Λ ⊆ End(A_g).

### 1.2 Lemma 1.2 (commutant). PROVED

Assume 𝔤_Q is a simple Q-Lie algebra. Let f ∈ End_Q(V) commute with J_g for every g in the identity component G₁(R)⁰. Then f is left multiplication by an element of B.

*Proof.*
1. Let 𝔥 be the R-span of {S_g : g ∈ G₁(R)⁰}.
   - 𝔥 ⊆ 𝔤_R and 𝔥 is Ad(G₁(R)⁰)-stable, hence ad(𝔤_R)-stable, so 𝔥 is an ideal of 𝔤_R.
   - 𝔥 ≠ 0, since S ∈ 𝔥.
   - f commutes with right multiplication R_X for every X ∈ 𝔥, by linearity.
2. Put K_Q := {X ∈ 𝔤_Q : f R_X = R_X f}. The map X ↦ [f, R_X] is Q-linear with rational coefficients, so {X ∈ 𝔤_R : [f, R_X] = 0} = K_Q ⊗ R, and this space contains 𝔥.
3. Let U ⊆ 𝔤_Q be the smallest Q-subspace with U ⊗ R ⊇ 𝔥. It is the intersection of all such subspaces, and intersection commutes with ⊗R.
   - *U is an ideal.* For Y ∈ 𝔤_Q, put U′ := U ∩ ad(Y)⁻¹U. Then U′ ⊗ R = (U ⊗ R) ∩ ad(Y)⁻¹(U ⊗ R) ⊇ 𝔥 ∩ ad(Y)⁻¹𝔥 = 𝔥. By minimality U′ = U, i.e. [Y, U] ⊆ U.
   - U ≠ 0. By simplicity U = 𝔤_Q.
   - Step 2 and minimality give K_Q ⊇ U = 𝔤_Q.
4. Over C, B ⊗ C = M₂(C), V_C = M_{2×2m}(C) = C² ⊗ C^{2m}, and M_m(B) ⊗ C = M_{2m}(C) acts on the second factor.
   - 𝔤_C is the space of skew elements of the involution X ↦ −T X* T⁻¹ of the first kind on M_{2m}(C).
   - For diagonal T, a direct count gives dim 𝔤_Q = m(2m − 1). Diagonal entries satisfy a ∈ Q t_i, giving m dimensions. Each off-diagonal pair (b, c) has b ∈ B free and c = −t_j b̄ t_i⁻¹ determined, giving 4·m(m−1)/2 dimensions.
   - m(2m − 1) is the orthogonal dimension. So 𝔤_C = so(2m, C) acting on C^{2m} by its standard representation, which is irreducible for 2m ≥ 3.
   - By Schur and density, the commutant of 1 ⊗ 𝔤_C in End(C² ⊗ C^{2m}) is End(C²) ⊗ 1 = B ⊗ C, acting by left multiplication.
   - So f ∈ (B ⊗ C) ∩ End_Q(V) = B. ∎

### 1.3 Theorem 1.3. PROVED

Let Λ be any order in B. If m ≥ 3, or m = 2 and nrd(t₁)nrd(t₂) ∉ Q^{×2}, there is g ∈ G₁(R)⁰ with End(A_g) = Λ.

*Proof.*
1. *Simplicity of 𝔤_Q.*
   - For m ≥ 3, 𝔤_C = so(2m) is simple (so(6) ≅ sl(4)), so 𝔤_Q is simple.
   - For m = 2, 𝔤_Q is a 6-dimensional semisimple Q-form of so(4) = sl₂ × sl₂. If it is not simple, it is a sum of two 3-dimensional ideals 𝔞 ⊕ 𝔟.
     - 𝔱 := {diag(α t₁, δ t₂) : α, δ ∈ Q} lies in 𝔤_Q and is abelian.
     - For t = diag(αt₁, δt₂) ≠ 0, ad(t) kills 𝔱 and acts on the off-diagonal part (parametrized by b ∈ B) by b ↦ αt₁b − δbt₂.
     - If this has a nonzero kernel element b, then αt₁ = δ b t₂ b⁻¹, so α² nrd t₁ = δ² nrd t₂ with δ ≠ 0. That makes nrd(t₁)nrd(t₂) a square, which is excluded.
     - So ker ad(t) = 𝔱 for every nonzero t ∈ 𝔱. In particular 𝔱 is self-centralizing.
     - Write t = a + b with a ∈ 𝔞, b ∈ 𝔟. For t′ ∈ 𝔱, [a, t′] = π_𝔞[t, t′] = 0, so a centralizes 𝔱 and a ∈ 𝔱. Hence π_𝔞(𝔱) ⊆ 𝔱 ∩ 𝔞.
     - If π_𝔞(𝔱) = 0, then 𝔱 ⊆ 𝔟 and 𝔞 centralizes 𝔱, so 𝔞 ⊆ 𝔱, contradicting dimensions (3 > 2).
     - So there is a nonzero a ∈ 𝔱 ∩ 𝔞. Then ker ad(a) ⊇ 𝔟 has dimension ≥ 3 > 2, a contradiction.
2. *Countably many bad sets.* For f ∈ End_Q(V) ∖ B put Z_f := {g ∈ G₁(R)⁰ : [f, J_g] = 0}.
   - Z_f is the zero set of a real-analytic map on a connected Lie group, hence closed.
   - Z_f ≠ G₁(R)⁰ by Lemma 1.2. A real-analytic function vanishing on an open set of a connected manifold vanishes identically, so Z_f has empty interior.
   - End_Q(V) is countable. By Baire there is g ∉ ⋃_f Z_f.
3. *Conclude.*
   - End⁰(A_g) = {f ∈ End_Q(V) : fJ_g = J_g f} = B.
   - End(A_g) = {b ∈ B : bΛ^m ⊆ Λ^m} = {b : bΛ ⊆ Λ} = Λ, since 1 ∈ Λ. ∎

*Remarks.*
- For B = (−1, −11) (ramified at {11, ∞}), the choice t₁ = i, t₂ = j gives nrd = 1, 11, so m = 2 works: a complex abelian **4-fold** with End = maximal order.
- T = diag(i, i) has square discriminant and is genuinely exceptional: the computation above shows ad(diag(i, i)) has kernel 𝔱 + Q(i)-part. This agrees with Shimura's Prop. 17 as quoted by Abdulali (arXiv:math/0410024 l.517-520): simple type III 4-folds have non-square discriminant. It also agrees with Shimura Prop. 15, that m ≥ 2 (l.384).
- **Corollary.** ResolutionFallout/GrothendieckRingNilpotents.md Theorem 3 holds in dimension 4. More generally, for every non-Hermite order Λ in a definite B over Q (all but finitely many up to isomorphism: Smertnig–Voight, arXiv:1903.10662 l.120-127, Vignéras), x = [P ⊗ A] − [A] with P stably free and non-free is a nonzero square-zero element of K₀(Var_C). Here P ⊕ P ≅ Λ² is automatic by §4.1(J).

### 1.4 Proposition 1.4 (dimension ≤ 3 is impossible over C, and over Q̄). PROVED

Let A be a complex abelian variety with dim A ≤ 3 and B′ an abelian variety with A² ≅ AB′ ≅ B′². Then A ≅ B′.

*Proof.*
1. *Reduction to modules.* As in §4.1, P := Hom(A, B′) is a stably free right Λ = End(A)-module with B′ ≅ P ⊗ A. If P ≇ Λ, then Λ is not Hermite. Jacobinski (§4.1 (J)) then forces 𝔄 = End⁰(A) to have a simple factor D that is a totally definite quaternion algebra over a totally real field F.
2. *Where D could come from.* Write A ~ ∏A_i^{n_i}, so 𝔄 = ∏M_{n_i}(End⁰A_i). D must be some End⁰(A_i) with n_i = 1. H₁(A_i, Q) is a D-vector space, so 4[F:Q] divides 2 dim A_i. With dim A_i ≤ 3 this forces F = Q and dim A_i = 2.
3. *Abelian surfaces with B ⊂ End⁰ are CM.* Let A_i be a complex abelian surface with a definite B ⊆ End⁰.
   - Its Mumford–Tate group M lies in the centralizer B^{op×} of B in GL(H₁), so M^{der} ⊆ SL₁(B^{op}), which is anisotropic over R.
   - Ad∘h(i) is a Cartan involution of M^{ad}_R, and the Cartan involution of a compact form is trivial. So h would centralize any compact Q-simple factor of M^{ad}, which is impossible since M is generated by h.
   - Hence M is a torus and A_i has CM. A simple CM surface has commutative End⁰, a contradiction. So A_i ~ E² with E CM by K, and End⁰ A_i = M₂(K), which is not a definite quaternion algebra.
4. So 𝔄 satisfies the Eichler condition and P ≅ Λ.
5. Over Q̄ the same holds, since End over Q̄ equals End over C. ∎

Hence the smallest dimension over C (and Q̄) is exactly 4.

---

## 2. Theorem 2 (k = Q̄). PROVED on cited classical inputs

**Statement.** There is an abelian 4-fold (or 6-fold) A over a number field L with End_{Q̄}(A) = End_L(A) = O, a maximal order of (−1, −11). Hence x = [I ⊗_O A] − [A] is a nonzero square-zero element of K₀(Var_k) for every field k ⊇ L of characteristic 0, in particular for k = Q̄.

**Inputs (cited).**
- (P) The moduli problem of principally-or-fixed-type polarized abelian varieties with O-action (Rosati = canonical involution), Kottwitz determinant condition and full level-N structure (N ≥ 3) is represented by a smooth quasi-projective scheme over a number field (Mumford GIT; Kottwitz 1992). The connected component S through the points A_g of §1 is defined over a number field K, and S(C) = Γ∖D⁰ with Γ ⊂ G₁(Q) ∩ GL(Λ^m) a congruence subgroup. The monodromy of H₁ of the universal family on S(C) is the inclusion Γ ⊂ GL(L).
- (Bo) Borel density: Γ ∩ G₁^{der} is Zariski-dense in G₁^{der}. G₁^{der} is Q-simple (§1.3 step 1) with G₁^{der}(R) noncompact (so*(6), or so*(4) ∋ sl(2,R)).
- (C) The comparison theorem: the geometric ℓ-adic monodromy ρ(π₁^{ét}(S_Q̄)) is the ℓ-adic closure of Γ.
- (Se) Serre (Lectures on the Mordell–Weil theorem §10.6; Topics in Galois Theory §3.3). For an irreducible variety U over a number field K and a continuous ρ′: π₁^{ét}(U) → GL_n(Z_ℓ), the set of t ∈ U(K) with ρ′(G_{K}) ≠ ρ′(π₁(U)) at t is thin. Also (Hilbert) U(K) is not thin for U open in P^d.

*Proof.*
1. *Push the family down to a projective space.*
   - Choose a finite surjective morphism S → P^d_K (Noether normalization, d = dim S), étale over a dense open U. Let π: S_U → U be the restriction, of degree e.
   - Let 𝒜 → S be the universal abelian scheme and 𝒜′ := R_{S_U/U}𝒜, an abelian scheme over U whose fibre at t is ∏_{s ∈ π⁻¹(t)} 𝒜_s.
   - Its ℓ-adic representation is ρ′ = Ind_{Π_S}^{Π} ρ, where Π = π₁(U) and Π_S = π₁(S_U) has index e.
2. *A good K-point.* By (Se) there is t ∈ U(K) with ρ′_t(G_K) = ρ′(Π).
   - Π acts transitively on the e sheets, so G_K acts transitively on π⁻¹(t).
   - For s ∈ π⁻¹(t), the stabilizer G_{K(s)} maps onto ρ′(Π) ∩ Stab(sheet s) ⊇ ρ′(Π_S).
   - Projecting to the s-block gives ρ_s(G_{K(s)}) ⊇ ρ(Π_S) ⊇ ρ(π₁(S_Q̄)), the geometric monodromy.
   - By (C) and (Bo), the latter is Zariski-dense in G₁^{der} ⊗ Q_ℓ.
3. *Endomorphisms over Q̄.* Let L ⊇ K(s) be a finite extension over which all endomorphisms of A := 𝒜_s are defined.
   - End(A) ⊗ Q_ℓ ↪ End(V_ℓA) lands in the commutant of ρ_s(G_L).
   - ρ_s(G_L) is open in ρ_s(G_{K(s)}), so its Zariski closure contains the connected group G₁^{der}.
   - Hence End⁰(A) ⊗ Q_ℓ ⊆ commutant of 𝔤 ⊗ Q_ℓ = B ⊗ Q_ℓ (Lemma 1.2 step 4, over Q_ℓ instead of C).
   - Since End⁰(A) ⊇ B and End⁰(A) is a Q-structure inside B ⊗ Q_ℓ, End⁰(A) = B. Then End(A) = O as in §1.3 step 3, since the lattice is O^m at every point of the family.
4. *Conclude.*
   - End_{k̄}(A) = End_Q̄(A) = O for every algebraically closed k ⊇ Q̄ (rigidity of homomorphisms).
   - Lemma 2 of ResolutionFallout/GrothendieckRingNilpotents.md gives I ⊕ O ≅ O² ≅ I ⊕ I.
   - Theorem 1 of ResolutionFallout/GrothendieckRingNilpotents.md over k̄, plus base change, gives x² = 0 and x ≠ 0 in K₀(Var_k) for every k ⊇ L. ∎

*Risk.* (P) and (Se) are cited, not re-proved. The Weil-restriction step is the standard way to apply Hilbert irreducibility to a non-rational base. It needs S_U → U to be finite étale, which holds by construction.

---

## 3. Theorem 3 (non-closed fields; K₀(Var_Q) is not reduced). PROVED

### 3.1 Set-up

- q ∈ {11, 19, 43, 67, 163}, K′ = Q(√−q), O′ = O_{K′} (class number 1), ω = (1 + √−q)/2.
- E₀/Q: an elliptic curve y² = f(x) with End_Q̄(E₀) = O′.
- K = Q(i), L₁ = Q(i, √−q), Gal(L₁/Q) = {1, τ, σ′, τσ′}, where τ fixes i and negates √−q, and σ′ fixes √−q and negates i.
- B_q := (−1, −q)_Q. It is ramified exactly at {q, ∞}: at q, (−1/q) = −1 because q ≡ 3 mod 4; the rest follows from the product formula. Its maximal orders have class number ≥ 2, since class number 1 occurs only for ramified prime 2, 3, 5, 7, 13.
- For δ ∈ K^× put d_δ := δ√−q ∈ L₁ and E_δ: d_δ y² = f(x), the quadratic twist of E₀ over L₁.

### 3.2 Lemma 3.2 (twists). PROVED

For a, b ∈ F^× with F ⊇ K′ a field of characteristic 0, let E_a: a y² = f(x). If a/b ∉ F^{×2}, then Hom_F(E_a, E_b) = 0.

*Proof.*
1. Over F′ = F(√(a/b)), θ(x, y) = (x, √(a/b) y) is an isomorphism E_a → E_b. If g generates Gal(F′/F), then θ^g = −θ.
2. Let φ ∈ Hom_F(E_a, E_b). Then θ⁻¹φ ∈ End_{F′}(E_a) = O′. All CM endomorphisms are defined over F ⊇ K′, so θ⁻¹φ is g-invariant.
3. But (θ⁻¹φ)^g = (−θ)⁻¹φ = −θ⁻¹φ. So 2θ⁻¹φ = 0, and φ = 0. ∎

### 3.3 Proposition 3.3 (an abelian surface over Q(i)). PROVED

Let A_δ := R_{L₁/K}E_δ. Then End_K(A_δ) ≅ O′ ⊕ O′u with u² = −1 and uα = ᾱu. This is a maximal order O_q of B_q.

*Proof.*
1. *Additive structure.* τ(d_δ) = −d_δ = i² d_δ. So μ: E_δ^τ → E_δ, (x, y) ↦ (x, iy) is an isomorphism over L₁. Check: d_δ(iy)² = −d_δ y² = τ(d_δ) y² = f(x).
   - Then End_K(A_δ) = Hom_{L₁}(E_δ × E_δ^τ, E_δ) = End_{L₁}(E_δ) ⊕ Hom_{L₁}(E_δ^τ, E_δ) = O′ ⊕ O′μ.
2. *Products.*
   - μ^τ is again (x, y) ↦ (x, iy), since τ(i) = i. So μ∘μ^τ = [−1].
   - On Lie algebras, μ ∘ α^τ ∘ μ⁻¹ acts as τ(α) = ᾱ. So, with ũ the element of End_K(A_δ) attached to μ, we have ũα = ᾱũ and ũ² = −1.
   - This is the crossed product (K′/Q, −1) = (−q, −1) = B_q.
3. *Maximality.* Take the Z-basis 1, ω, ũ, ωũ.
   - The reduced traces of pairwise products give the Gram matrix with blocks [[2, 1], [1, (1−q)/2]] and [[−2, −1], [−1, −(1+q)/2]].
   - Use: (βũ)² = −N(β), so trd(βũ) = 0, and ũωũ = −ω̄.
   - The block determinants are −q and q. So |det| = q², and the reduced discriminant is q, which is that of a maximal order. ∎

So the abelian **surface** A_δ over Q(i) has End_{Q(i)} = O_q, which is not Hermite. Every right ideal I is stably free with I ⊕ I ≅ O², by ResolutionFallout/GrothendieckRingNilpotents.md Lemma 2, whose hypotheses hold for any maximal order of a definite algebra over Q.

### 3.4 Theorem 3.4. PROVED

Let k be a field of characteristic 0 with √−q ∉ k(i) for some q in the list. Then K₀(Var_k) contains x ≠ 0 with x² = 0. In particular this holds for k = Q (with q = 11 and δ = 1 + i, giving an explicit 4-fold) and for k = Q(i) (an explicit surface).

*Proof.*

Case i ∈ k (so √−q ∉ k).
- kL₁ = k(√−q) is quadratic over k with group {1, τ}.
- A := (A_δ)_k = R_{kL₁/k}E_δ, and End_k(A) = O′ ⊕ O′μ = O_q by the computation in 3.3, since End_{kL₁}(E_δ) = O′.

Case i ∉ k. Then k ∩ L₁ = Q, because √−q ∉ k(i) means i, √−q, √q ∉ k.
- If k is a number field, choose δ ∈ Z[i] with N(δ) = p ≡ 1 (4) prime and √p ∉ kL₁ (possible, kL₁ having finitely many quadratic subfields). For k = Q take δ = 1 + i, so p = 2 and √2, √−2 ∉ L₁.
- Let R := R_{kL₁/k}E_δ, of dimension 4. Then End_k(R) = ⊕_{g ∈ Gal(kL₁/k)} Hom_{kL₁}(E_δ^g, E_δ).
  - g = 1 gives O′, and g = τ gives O′μ.
  - g = σ′: E_δ^{σ′} = E_{δ̄}, ratio δ/δ̄ = δ²/p ≡ p.
  - g = τσ′: ratio −δ/δ̄ ≡ −p ≡ p, since −1 = i² ∈ (kL₁)².
  - For k = Q the ratios are ±i. Their square roots are primitive 8th roots of unity, which do not lie in L₁ ⊉ Q(√2).
  - Lemma 3.2 kills the last two summands.
- So End_k(R) = O′ ⊕ O′μ = O_q, with the same ring structure.

Then, in both cases:
1. Let I be a non-principal right O_q-ideal and X := I ⊗_{O_q} A (resp. ⊗R).
2. *x² = 0.* ResolutionFallout/GrothendieckRingNilpotents.md Theorem 1(i) is valid over any field: (T) and Lemma 2 are field-independent. So x² = 0.
3. *x ≠ 0.*
   - X ≇ A over k by full faithfulness of (T) over k, with End_k = O_q and I ≇ O_q.
   - LL exists over every field of characteristic 0: Bittner's presentation and AKMW weak factorization hold over any such field; the argument is ResolutionFallout/MotivicFallout.md 2.2 verbatim.
   - If SB_k(X) = SB_k(A), a k-birational map X × P^n ⇢ A × P^n composed with projection gives a rational map X × P^n ⇢ A. This extends (Weil, any field), is constant on the P^n's, and yields k-morphisms X → A and A → X inverse up to translation. That contradicts X ≇ A.
   - So x ↦ SB(X) − SB(A) ≠ 0. ∎

*Remarks.*
- **x dies over Q̄.** Over Q̄, R ≅ E₀⁴ and End = M₄(O′), which satisfies Eichler, so I ⊗ R ≅ R. The nilpotent of K₀(Var_Q) lies in ker(K₀(Var_Q) → K₀(Var_Q̄)). The Q̄-nilpotents of §2 need non-CM, type III, Hodge-generic varieties.
- **Lower bounds (PROVED).** In characteristic 0, End⁰_k(A) ↪ End_k(Lie A) = M_g(k), because a homomorphism with zero differential vanishes. A non-Hermite End needs a totally definite quaternion factor D (Jacobinski), which must act faithfully on a summand of Lie A.
  - Over Q, or any field with a real embedding, D ⊗ k stays a product of division algebras of k-dimension multiple of 4, so g ≥ 4.
  - Over any k, g ≥ 2, because a rank-1 stably free module over a commutative order is free (take ∧²).
  - So the minimal dimensions are: Q: 4; Q(i): 2; C and Q̄: 4 (§1.4).
- Fields not covered: real closed fields (√q ∈ R for every q), and number fields containing i and all five √−q or, without i, √±q for all five q. **OPEN.** For R the Lie bound allows g = 4. A real point of the type III family with complex conjugation acting trivially on End would suffice.

---

## 4. Structure of the nilradical

### 4.1 Inputs

- (J) **Jacobinski cancellation** (Curtis–Reiner, Methods II, §51; Swan 1980). Let Λ be a Z-order in a semisimple Q-algebra 𝔄, M and N locally free Λ-modules of rank ≥ 2, and X f.g. projective. If M ⊕ X ≅ N ⊕ X, then M ≅ N. (Write X ⊕ X′ ≅ Λ^s. End_𝔄(M_Q) = M_n(𝔄), n ≥ 2, satisfies Eichler.) Also, if 𝔄 satisfies Eichler, rank 1 cancels too (Smertnig–Voight l.118-120).
- (KS) Krull–Schmidt for f.g. Λ_ℓ-modules. So P ⊕ Λ^r ≅ Λ^{r+1}, or P^r ≅ Λ^r, implies P_ℓ ≅ Λ_ℓ for all ℓ, i.e. P is locally free.
- (HZ) Hewitt–Zuckerman (Trans. AMS 83, 1956): for a separative commutative semigroup S, ℓ¹(S) is semisimple. Hence Z[S] ⊂ ℓ¹(S) is reduced.

### 4.2 Theorem 4.2 (nilradical of Poonen's monoid ring). PROVED (given J, HZ)

Let k be any field and AV_k the monoid of isomorphism classes of abelian varieties under ×. Define A ρ B ⟺ A² ≅ AB ≅ B². Then:

1. ρ is a congruence.
2. AV_k/ρ is separative.
3. nil(Z[AV_k]) = ker(Z[AV_k] → Z[AV_k/ρ]) = Z-span{[A] − [B] : A ρ B}, and every [A] − [B] with A ρ B squares to 0.
4. AV_k is separative ⟺ Z[AV_k] is reduced ⟺ End_k(A) is Hermite for every A.

*Proof.*
- *(Dictionary.)* If B is a direct summand of A^n, then B ≅ P ⊗ A with P = Hom(A, B), projective over Λ = End_k(A), and Hom(A, −) is fully faithful on such summands.
1. *ρ is a congruence.*
   - Compatibility with × is trivial.
   - Transitivity: let A ρ B and B ρ C. Then B is a summand of A², and C of B² ≅ A². Write B = P ⊗ A and C = Q ⊗ A. The hypotheses read Λ² ≅ Λ ⊕ P ≅ P² and P² ≅ P ⊕ Q ≅ Q².
   - Q is locally free by (KS).
   - (Q ⊕ Λ) ⊕ P ≅ Λ² ⊕ Λ ≅ Λ² ⊕ P, so (J) gives Q ⊕ Λ ≅ Λ².
   - Q² ≅ P² ≅ Λ².
   - So A² ≅ AC ≅ C².
2. *Separative.*
   - Suppose X² ρ XY ρ Y². Then X⁴ ≅ X³Y ≅ X²Y² ≅ XY³ ≅ Y⁴.
   - Y is a summand of X⁴, so Y = P ⊗ X. Then Λ⁴ ≅ Λ³ ⊕ P ≅ Λ² ⊕ P² ≅ ….
   - (Λ ⊕ P) ⊕ Λ² ≅ Λ² ⊕ Λ², so (J) gives Λ ⊕ P ≅ Λ².
   - P² ⊕ Λ² ≅ Λ² ⊕ Λ², so (J) gives P² ≅ Λ².
   - Hence X ρ Y.
3. *Nilradical.*
   - ([A] − [B])² = [A²] − 2[AB] + [B²] = 0 when A ρ B.
   - The kernel of Z[S] → Z[S/ρ] is spanned by the differences s − t with s ρ t, since Z[S/ρ] is free on the classes. So the kernel is a nil ideal.
   - Z[S/ρ] is reduced by (HZ) and part 2. So the kernel equals the nilradical.
4. *Separativity criterion.*
   - Non-separativity means A ρ B with A ≇ B, i.e. a stably free non-free P, so End_k(A) is not Hermite.
   - Conversely, a non-free stably free module M has rank 1 by (J). Cancelling gives P ⊕ Λ ≅ Λ² ≅ P ⊕ P, and B := P ⊗ A ≇ A. ∎

*Exchange (ResolutionFallout/Effectivity.md / decision problems).* "Is [A] − [B] nilpotent in Z[AV_k]?" is equivalent to A² ≅ AB ≅ B². For given (End(A), Hom(A, B)) this is a finite computation in the locally free class group (Fröhlich–Swan: StCl ≅ ClG via reduced norm, Smertnig–Voight l.105-112).

### 4.3 Theorem 4.3 (nilpotents of every order; the nilradical is not nilpotent)

Let k be C, Q̄, Q, or any field of §3.4. For each n there is z ∈ K₀(Var_k) with z^n ≠ 0 and z^{n+1} = 0. Status: **PROVED**.

**Correction (2026-12-18).** An earlier version also claimed this for k ⊇ F̄_p, p = 11 or p ≥ 17. That clause is withdrawn. The F̄_p witnesses in step 1 (supersingular E and the gluings (E × C)/Γ_φ) all contain the same supersingular factor E, so they are not Hom-orthogonal and step 3 fails. In fact, over F̄_p every nilpotent z in the subring generated by abelian-variety classes satisfies z² = 0, and over F_q the exact index is 2 (q not a square) or 3 (q a square; p = 2, q = 4^m, m odd open). See NilpotencyIndexOfAbelianVarietyClassesInCharacteristicP (Theorems A, B, Corollary C; the K₀ statement uses resolution and weak factorization in characteristic p). Square-zero elements over F̄_p (order 2) are unaffected. Whether K₀(Var_{F̄_p}) has nilpotents of order ≥ 3 from non-abelian sources remains OPEN.

*Proof.*
1. *Hom-orthogonal pairs.* Choose A₁, …, A_n with End_k(A_j) a non-Hermite order Λ_j and Hom_k(A_i, A_j) = 0 for i ≠ j.
   - Over C: very general A_g, avoiding countably many isogeny classes at each step by Baire as in §1.3. The set of g with A_g isogenous to a given variety is countable: an isogeny is determined by a lattice map.
   - Over Q: R_δ for δ = (1 + i)ℓ, ℓ ∉ {2, q} distinct primes. All twist ratios between conjugates of different R's are ±ℓ′/ℓ or ±iℓ′/ℓ up to squares. None is a square in L₁: the first because 2ℓℓ′, ℓℓ′ are not in ±{1, q}Q^{×2}; the second because it would need ζ₈√r ∈ L₁ with 2r ∈ ±{1, q}Q^{×2}, impossible by 2-adic valuation. So Hom_Q = 0 by Lemma 3.2.
   - Over number fields of §3.4: similarly with N(δ) running over primes p ≡ 1 (4) with √p ∉ kL₁.
   - (Withdrawn: the former F̄_p construction here used a common supersingular factor E and is not Hom-orthogonal; see the correction above.)
2. *The element.* Let x_j := [P_j ⊗ A_j] − [A_j] with P_j stably free and non-free, and z := Σ x_j.
   - x_j² = 0, so z^{n+1} = 0 (every monomial has some exponent ≥ 2), and z^n = n!·x₁⋯x_n.
3. *Nonvanishing.* x₁⋯x_n = Σ_{S ⊆ [n]} (−1)^{n−|S|} [∏_{j∈S} P_j ⊗ A_j × ∏_{j∉S} A_j].
   - The 2^n abelian varieties are pairwise non-isomorphic. Homs between different j-blocks vanish, so an isomorphism is block-diagonal and would give P_j ⊗ A_j ≅ A_j.
   - Z[AV_k] ↪ Z[SB_k] = K₀(Var_k)/(L): it is a ring map, and SB determines an abelian variety via the Albanese, over k. This uses LL in characteristic 0, and ResolutionFallout/MotivicFallout.md 2.2 in characteristic p.
   - So z^n ≠ 0. ∎

Consequences:
- nil(K₀(Var_k)) is not a nilpotent ideal and not finitely generated.
- Within one genus all products vanish. For P, P′ stably free over the same Λ, P ⊕ P′ ≅ Λ² by (J), so x_P x_{P′} = 0. Order > 2 needs Hom-orthogonal genera.
- [A]·x = [A_P × A] − [A²] = 0, so x is annihilated by [A] and by [A_P].

**OPEN (c):** whether nil(K₀(Var_k)) is generated by abelian-variety classes. Nilpotents of Z[SB_k] could come from non-separativity of the stable-birational monoid beyond abelian varieties, and nilpotents could lie in (L). No tool is in view.

---

## 5. (d) Unconditional x ≠ 0 in characteristic p. OPEN

### 5.1 Lemma 5.1 (local blindness; strengthens ResolutionFallout/GrothendieckRingNilpotents.md Lemma 5). PROVED

Let F be any invariant of abelian varieties (any target, not necessarily additive or K₀-valued) such that F(A′) depends only on the system of Λ_ℓ-modules Hom(A, A′) ⊗ Z_ℓ (ℓ ≠ p), the Dieudonné-type datum at p, and Hom(A, A′) ⊗ Q. Then F(P ⊗ A) = F(A) for every locally free P.

*Proof.* Hom(A, P ⊗ A) = P, and P ⊗ Z_ℓ ≅ Λ_ℓ, P ⊗ Z_p ≅ Λ_p, P ⊗ Q ≅ 𝔄 by local freeness. ∎

This covers integral T_ℓ with Galois action, integral étale cohomology rings, Dieudonné modules, crystalline cohomology with Frobenius, isogeny-invariant data, and their monoid-ring versions. These are non-additive, so ResolutionFallout/GrothendieckRingNilpotents.md Lemma 5 did not reach them. Any detector must see the global class of P in Λ^×∖𝔄̂^×/Λ̂^×, i.e. the isomorphism class of the variety itself. In characteristic 0 that is supplied by Betti H₁(A, Z) with its Hodge structure; in characteristic p nothing global and integral is available. **KILL** of every realization-based route.

### 5.2 Proposition 5.2 (dimension ≤ 2). PROVED

Let k be perfect of any characteristic, and K₀(Var_{≤2}) the group generated by varieties of dimension ≤ 2 with scissor relations among them. Then X ↦ SB(X) defines a homomorphism K₀(Var_{≤2}) → Z[SB_k]. Hence [E₁] ≠ [E₂] there for non-isomorphic elliptic curves, and ν = [E₁] − [E₂] satisfies ν ≠ 0 and ν² = 0 (product K₀(Var_{≤1})^{⊗2} → K₀(Var_{≤2})).

*Proof.* Run Bittner's proof (ResolutionFallout/MotivicFallout.md 2.1, steps 1–2d) inside dimension ≤ 2, replacing the Resolution inputs by classical surface theory.
1. Step 1 uses generic smoothness.
2. Step 2a, completion with snc boundary: normalize a projective closure, resolve (Lipman: excellent surfaces), then make the boundary snc by point blowups (embedded resolution of curves on smooth surfaces). All centres lie off X.
3. Step 2b: two snc completions are linked by a chain of point blowups and blowdowns centred in the boundary. Resolve the indeterminacy of X̄₁ ⇢ X̄₂ by point blowups, then factor the resulting birational morphism into point blowups (Zariski). Every point is a centre with normal crossings with an snc divisor, and boundaries stay snc. Bittner's computation is then verbatim.
4. Step 2c: embedded resolution of the closure of a curve Y ⊂ X by point blowups over the boundary.

So K₀^{bl}_{≤2} ≅ K₀(Var_{≤2}). The blowup relation is compatible with SB, as in ResolutionFallout/MotivicFallout.md 2.2 step 1. Albanese separates SB(E₁) ≠ SB(E₂) (Weil, any characteristic). ∎

### 5.3 Missing statement, sharply

ν ≠ 0 in K₀(Var_k) holds iff ν ∉ ker(K₀(Var_{≤2}) → K₀(Var_k)). Every element of that kernel comes from scissor relations through varieties of dimension ≥ 3. So what is needed is a homomorphism from K₀(Var_{≤d}) to Z[AV_k] compatible with the maps K₀(Var_{≤d}) → K₀(Var_{≤d+1}), for all d. By §5.1 it cannot be built from realizations, and Bittner-style constructions need resolution and weak factorization in every dimension. Cossart–Piltant (threefold resolution) would extend 5.2 to d = 3 only if weak factorization for threefolds in characteristic p were known. It is not stated in our sources, and was not checked.

**KILL: specialization.** The Q-nilpotent of §3 has good reduction away from 2·q·ℓ, but there is no ring map K₀(Var_{Q_p}) → K₀(Var_{F_p}) that preserves nonvanishing. Motivic nearby fibres land mod (L − 1) or need resolution in mixed characteristic, and still require a characteristic-p detector downstream.

---

## 6. Kills (summary)

- K1. Shimura citation as the weak point: removed by §1.
- K2. m = 2 with square discriminant (e.g. T = diag(i, i)): genuinely exceptional, End⁰ is bigger.
- K3. Dimension ≤ 3 over C or Q̄; dimension ≤ 3 over Q or any real field; dimension 1 over any field of characteristic 0.
- K4. CM-type constructions over Q̄ or C: End = M_n(O′) is Eichler, so they always cancel. The Q-nilpotent dies over Q̄.
- K5. Descending A_δ to Q with δ = 1: the model over Q(√−q) gives End_Q = O′, commutative. The twist δ = 1 + i is needed.
- K6. Type III Q-points as the route to K₀(Var_Q): unnecessary and blocked.
- K7. Every realization-based detector in characteristic p (§5.1); specialization (§5.3).

## 7. Exchange rates

- **Public package (GrothendieckRingNilpotents):** strengthen to K₀(Var_Q) (explicit 4-fold, §3.4), dimension 4 over C, Q̄, nilpotents of every order. These are worth a correction or addendum. The Shimura dependence can be deleted.
- **Manin / decision problems:** nilpotency of [A] − [B] in Z[AV_k] ⟺ a locally-free-class-group computation (Thm 4.2). It is decidable given endomorphism data, giving a decidable side for ResolutionFallout/Effectivity.md's K₀ list.
- **ChateletFunctionFields/BrauerManin.md / arithmetic:** the crossed-product trick (a twist d with τ(d) = −d·(square), μ(x, y) = (x, iy), μμ^τ = −1) produces definite quaternion endomorphism orders over small number fields. Reusable for "End_k = prescribed quaternion order" problems.
- **ResolutionFallout/MotivesThirdPass.md:** §5.2 shows that unconditional characteristic-p K₀ statements are available in dimension ≤ 2. Any ResolutionFallout/MotivesThirdPass.md statement about L-zero-divisors must pass through dimension ≥ 3, where the Resolution project is the only input.

## 8. Open, ranked

1. Unconditional x ≠ 0 in characteristic p (§5.3): needs an Albanese-type map on K₀(Var_k) without weak factorization, or weak factorization for threefolds plus a dimension argument.
2. K₀(Var_R) and K₀(Var_k) for every number field k (§3.4 remark). This needs a real point of a type III family with trivial conjugation action on End, or more CM fields of class number 1 replaced by Hilbert class field models.
3. Is nil(K₀(Var_k)) generated by abelian-variety classes? Is nil ∩ (L) ≠ 0?
4. Independent check of §2's cited inputs (P), (Se) and §4.1 (J), (HZ) against the sources. None of the four was available as a file this round.
