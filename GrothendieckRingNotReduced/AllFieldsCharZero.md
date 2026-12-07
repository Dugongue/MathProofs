# K₀(Var) is not reduced over any field of characteristic 0; the scheme of lines and hypersurfaces in characteristic p (fourth pass)

Informal proofs, one self-check, not audited. No Lean. Literature: the literature cited below
(list at the end). Notation as in ResolutionFallout/GrothendieckRingNilpotents.md and GrothendieckRingNotReduced/Extensions.md: Λ-modules are right modules, P ⊗_Λ A is the Serre–Poonen tensor construction (T), LL = Larsen–Lunts K₀(Var_k) → Z[SB_k]. For F₁, notation as in `research/lines-sharp-bounds-20261206/SchemeOfLinesSharpBounds.md` §1 (pencil-type, V_L, first/second type).

## Results

| # | Result | Status | Section |
|---|---|---|---|
| 1 | K₀(Var_ℝ) is not reduced: an explicit-family abelian 8-fold R = Res_{C/ℝ}(B) with End_ℝ(R) = maximal order of (−1,−11) | PROVED (same classical inputs as GrothendieckRingNotReduced/Extensions.md §1 + LL in char 0) | §1 |
| 2 | K₀(Var_R) is not reduced for **every real closed field** R | PROVED on cited classical inputs (GrothendieckRingNotReduced/Extensions.md §2 inputs + real density of Hilbert sets) | §2 |
| 3 | K₀(Var_k) is not reduced for **every field k of characteristic 0** (closes third-pass Open 9) | PROVED on cited classical inputs (GrothendieckRingNotReduced/Extensions.md §2 inputs + André normality + finiteness of Hecke correspondences of bounded degree) | §3 |
| 4 | Lemma: if p ∣ d ≥ 3, every form in n ≥ 2 variables of degree d has a nonzero common zero of its partials; hence every Thom–Sebastiani hypersurface B(x) + g(y) of degree d is singular | PROVED | §4.1 |
| 5 | In every characteristic and for all d ≥ N ≥ 4 there is a smooth X ⊂ P^N of degree d with a generically non-reduced component of F₁(X) (char-free form of SchemeOfLinesSharpBounds Thm B.2; Fermat-type construction fails for p ∣ d by #4) | PROVED | §4.2 |
| 6 | Smooth q-bic (Hermitian) hypersurfaces: every line pencil-type, F₁ smooth of dim 2N−6. Prior art (Cheng 2307.06160 Thm A); new here: these kill in char p the char-0 bound dim F₁ ≤ N−3 for d ≥ N (Yu Thm 1.3, SchemeOfLinesSharpBounds Thm D.3), and the step "non-free ⇒ not covering" in SchemeOfLinesSharpBounds Thm B.3, B.4 | PROVED (Cheng) / KILL of transfer | §5 |
| 7 | SchemeOfLinesSharpBounds Theorem E (smooth-curve F₁ in P⁴: genus formula, conductor, d = 5 parity) holds in every characteristic except item 5 (Debarre–Manivel input not checked in char p) | PROVED | §6 |
| 8 | Char-p frontier: is there (N, d) with d < N and non-reduced F₁ of a smooth X? | OPEN, failure points isolated | §7 |
| 9 | third-pass Open 3 (unconditional ν ≠ 0 in char p) | OPEN; two more kills | §8 |

No result here uses the Resolution project. Nothing is PROVED-MOD-RES.

---

## 1. K₀(Var_ℝ) is not reduced. PROVED

**Set-up** (GrothendieckRingNotReduced/Extensions.md §1.1). B = (−1, −11)_Q, definite, ramified at {11, ∞}; Λ a maximal order (class number ≥ 2, so non-principal right ideals I exist and I ⊕ I ≅ Λ², I ⊕ Λ ≅ Λ², ResolutionFallout/GrothendieckRingNilpotents.md Lemma 2). m = 2, T = diag(i, j), nrd(i)nrd(j) = 11 not a square. V = B², L = Λ², E(v, w) = trd(vTw*), G₁ = {g : gTg* = T}, 𝔤_Q its Lie algebra (simple, GrothendieckRingNotReduced/Extensions.md §1.3 step 1), S = diag(u₁, u₂), S_g = g⁻¹Sg, J_g = right multiplication R_{S_g}, A_g = (V_ℝ, J_g)/L, a complex abelian 4-fold with Λ ⊆ End(A_g).

**Lemma 1.1.** Let f ∈ End_Q(V), f ≠ 0. Then Z⁻_f := {g ∈ G₁(ℝ)⁰ : f J_g = −J_g f} is closed with empty interior.

*Proof.* Closed: zero set of a real-analytic map. Suppose it has an interior point. By analyticity on the connected group, f J_g = −J_g f for all g ∈ G₁(ℝ)⁰, so f R_X = −R_X f for every X in 𝔥 := ℝ-span{S_g}. The set {X ∈ 𝔤_ℝ : f R_X = −R_X f} is cut out by linear equations with rational coefficients, so it equals K⁻_Q ⊗ ℝ with K⁻_Q := {X ∈ 𝔤_Q : f R_X = −R_X f}, and it contains 𝔥. Let U be the smallest Q-subspace of 𝔤_Q with U ⊗ ℝ ⊇ 𝔥. GrothendieckRingNotReduced/Extensions.md §1.2 step 3 shows (using only 𝔥, not f) that U is a nonzero ideal, so U = 𝔤_Q by simplicity, and minimality gives K⁻_Q ⊇ 𝔤_Q. For X, Y ∈ 𝔤_Q: f R_X R_Y = −R_X f R_Y = R_X R_Y f, so f commutes with R_X R_Y − R_Y R_X = −R_{[X,Y]}. As 𝔤_Q is simple, [𝔤_Q, 𝔤_Q] = 𝔤_Q, so f both commutes and anticommutes with every R_Z, Z ∈ 𝔤_Q; hence 2 f R_Z = 0. Z := diag(t₁, t₂) = diag(i, j) lies in 𝔤_Q (diagonal entries in Q t_i are allowed, GrothendieckRingNotReduced/Extensions.md §1.2 step 4) and R_Z is invertible, so f = 0. Contradiction. ∎

**Theorem 1.2.** There is g ∈ G₁(ℝ)⁰ with End(A_g) = Λ and Hom(Ā_g, A_g) = 0, where Ā_g is the complex-conjugate abelian variety. For such g, R := Res_{C/ℝ}(A_g) is an abelian 8-fold over ℝ with End_ℝ(R) ≅ Λ, and x := [I ⊗_Λ R] − [R] ∈ K₀(Var_ℝ) satisfies x² = 0, x ≠ 0.

*Proof.*
1. Ā_g = (V_ℝ, −J_g)/L (same lattice, conjugate complex structure). Hom(Ā_g, A_g) ⊗ Q = {f ∈ End_Q(V) : f(−J_g) = J_g f}. So Hom(Ā_g, A_g) ≠ 0 iff g ∈ Z⁻_f for some f ≠ 0.
2. The sets Z_f (f ∈ End_Q(V) ∖ B, GrothendieckRingNotReduced/Extensions.md §1.3 step 2) and Z⁻_f (f ≠ 0, Lemma 1.1) are countably many closed sets with empty interior. By Baire there is g outside all of them. Then End(A_g) = Λ (GrothendieckRingNotReduced/Extensions.md §1.3 step 3) and Hom(Ā_g, A_g) = 0.
3. Weil restriction adjunction: End_ℝ(R) = Hom_C(R_C, A_g) with R_C ≅ A_g × Ā_g, so End_ℝ(R) = End(A_g) ⊕ Hom(Ā_g, A_g) = Λ. The ring map End_C(A_g) → End_ℝ(R), φ ↦ Res(φ), is injective, and by the count it is bijective; so End_ℝ(R) ≅ Λ as rings.
4. x² = 0: ResolutionFallout/GrothendieckRingNilpotents.md Theorem 1(i) over any field (T and Lemma 2 are field-independent).
5. x ≠ 0: I ⊗_Λ R ≇ R over ℝ by full faithfulness of (T) (End_ℝ R = Λ, I ≇ Λ). LL exists over every field of characteristic 0 (Bittner + AKMW). If SB(I ⊗ R) = SB(R), a birational map (I ⊗ R) × P^n ⇢ R × P^n composed with projection extends (Weil) and is constant on the P^n factors; one gets ℝ-morphisms inverse up to translation by ℝ-points, so the two are isomorphic as abelian varieties: contradiction. ∎

*Remarks.* (a) third-pass GrothendieckRingNotReduced/Extensions.md §3.4 said a real point of a type III family with conjugation acting trivially on End was needed. It is not: Weil restriction from C does it, at the cost of dimension 8. (b) Res_{C/ℝ} of a CM elliptic curve E gives End⁰_ℝ = (−q, N(α)) with N(α) > 0 (if μ = α: Ē → E, then μ∘μ̄ = N(α)), split at ∞: **KILLED**, and consistent with the Lie bound g ≥ 4 over real fields (GrothendieckRingNotReduced/Extensions.md §3.4). (c) Minimal dimension over ℝ: between 4 and 8. A real 4-fold would need S′ ∈ M₂(B) with S′² = 1, S′TS′* = −T and S′ anticommuting with some S_g. For T = diag(i, j) diagonal and anti-diagonal S′ fail (they force 11 or 1/11 to be a sum of two rational squares). OPEN.

## 2. Every real closed field. PROVED on cited inputs

**Inputs.** (P), (Bo), (C), (Se) exactly as in GrothendieckRingNotReduced/Extensions.md §2. In addition:
(HD) For a number field K₀ ⊂ ℝ and a thin set Ω ⊂ K₀^D, the complement K₀^D ∖ Ω is dense in ℝ^D. (A thin set's complement contains a Hilbert set, Serre, Topics in Galois Theory §3.1; Hilbert sets are dense in ∏_{v∈S} K_{0,v}^D, Geyer's lemma, Fried–Jarden, Field Arithmetic, ch. 13.)

**Theorem 2.1.** There is an abelian 4-fold A over a number field F ⊂ Q̄ with End_Q̄(A) = End_F(A) = Λ and Hom_Q̄(A^c, A) = 0, where c ∈ Gal(Q̄/R_alg) is complex conjugation (R_alg = Q̄ ∩ ℝ). Consequently for every real closed field R, with C_R := R(i) ⊇ Q̄, the abelian 8-fold Res_{C_R/R}(A_{C_R}) has End_R = Λ, and K₀(Var_R) contains x ≠ 0 with x² = 0.

*Proof.*
1. Let S, K be as in GrothendieckRingNotReduced/Extensions.md §2 (component through the points A_g of §1, over a number field K, universal family 𝒜 → S with Λ-action). Let K₁ ⊇ K be a number field with c(K₁) = K₁ and K₁ ⊄ ℝ, and K₁⁺ := K₁ ∩ ℝ. Put W := Res_{K₁/K₁⁺}(S_{K₁}) and 𝒴 := Res_{K₁/K₁⁺}(𝒜) → W. Over Q̄, W = S × S^c and 𝒴 = 𝒜 ⊠ 𝒜^c.
2. *Monodromy.* π₁(S_Q̄ × S^c_Q̄) = π₁(S_Q̄) × π₁(S^c_Q̄) (characteristic 0). Each factor acts only on its own block of V_ℓ(𝒴) = V ⊕ V^c, with image Zariski-dense in G₁^{der}, resp. its conjugate (C, Bo). So the identity component H° of the Zariski closure of the geometric monodromy contains G₁^{der} × G₁^{der,c}, and Hom_{H°}(V, V^c) = 0, because G₁^{der} acts on V without trivial constituent and trivially on V^c.
3. *Good real point.* Take a finite surjection π: W → P^D_{K₁⁺}, étale over U, and 𝒳 := R_{W_U/U}(𝒴). W(ℝ) (for the real embedding of K₁⁺) is S(C) ≠ ∅ and π is a local diffeomorphism at points over U(ℝ), so π(W(ℝ)) ∩ U(ℝ) contains a nonempty open set. By (Se) the bad t form a thin set; by (HD) there is a good t ∈ U(K₁⁺) in that open set, with a real point w ∈ π⁻¹(t). Let F₀ := K₁⁺(w) ⊂ ℝ.
4. As in GrothendieckRingNotReduced/Extensions.md §2 step 2, ρ_w(G_{F₀}) ⊇ ρ_𝒴(π₁(W_U)) ⊇ geometric monodromy. So for any finite L ⊇ F₀, the Zariski closure of ρ_w(G_L) contains H°.
5. w ∈ W(F₀) = S(F₀K₁) gives s ∈ S(F) with F := F₀K₁, quadratic over F₀ with nontrivial automorphism induced by c (F₀ is real). The geometric fibre 𝒴_w ⊗ Q̄ = A_s × A_s^c. By step 4 and Tate-module rigidity, Hom(A_s, A_s^c) ⊗ Q_ℓ ⊆ Hom_{H°}(V, V^c) = 0, and End⁰(A_s) ⊗ Q_ℓ ⊆ commutant of G₁^{der} = B ⊗ Q_ℓ (GrothendieckRingNotReduced/Extensions.md §2 step 3), so End_Q̄(A_s) = Λ, all defined over F (the Λ-action is defined over S). Put A := A_s.
6. Every real closed R contains R_alg, so C_R ⊇ Q̄ and complex conjugation of C_R restricts to c. Homomorphisms of abelian varieties do not change under extension of algebraically closed fields of characteristic 0, so End(A_{C_R}) = Λ and Hom(Ā_{C_R}, A_{C_R}) = Hom(A^c, A) = 0. Then §1 steps 3–5 apply verbatim over R (LL over any field of characteristic 0; Weil extension over any field). ∎

## 3. Every field of characteristic 0. PROVED on cited inputs

**Theorem 3.1.** There is an abelian 4-fold A over a number field F with End_Q̄(A) = End_F(A) = Λ and Hom_Q̄(A^σ, A^{σ′}) = 0 for all distinct embeddings σ ≠ σ′: F → Q̄. Consequently, for every field k of characteristic 0, with k′ := kF (a compositum in k̄) and R := Res_{k′/k}(A_{k′}), End_k(R) ≅ Λ and K₀(Var_k) contains x ≠ 0 with x² = 0.

**Extra inputs.**
(An) André (Compositio 82, 1992), Thm 1: at a very general point of a polarizable VHS over a smooth connected complex base, the connected algebraic monodromy group is a normal subgroup of the derived Mumford–Tate group.
(He) For a fixed neat level, the irreducible components of isogeny correspondences on the PEL moduli space M_Q̄ (all Q̄-components) whose first projection has degree ≤ n are finite in number. (Hecke correspondences T_g of bounded degree; finitely many double cosets of bounded index.)

*Proof of the consequence first.* R_{k̄} = ∏_σ A^σ_{k̄} over the k-embeddings σ: k′ → k̄; σ is determined by σ|_F, so distinct σ give distinct embeddings of F and Hom_{k̄}(A^σ, A^{σ′}) = Hom_Q̄(A^{σ|F}, A^{σ′|F}) = 0. By adjunction End_k(R) = Hom_{k′}(R_{k′}, A_{k′}) ⊆ Hom_{k̄}(∏A^σ, A) = End(A_{k̄}) = Λ, and Res(End_{k′}(A)) = Λ lies in it; so End_k(R) ≅ Λ. Then §1 steps 4–5 over k. ∎

*Proof of existence.*
1. Let M := S viewed as a Q-variety (S → Spec K → Spec Q); M_Q̄ = ⊔_τ S^τ. Fix a projective closure M̄ ⊂ P^N_Q. For a linear centre Λ′ ∈ Gr := Gr(N−d, N+1) (codimension d+1, d = dim S) with Λ′ ∩ M̄ = ∅, π_{Λ′}: M̄ → P^d is finite; let U ⊂ P^d be open with π étale over U and M_U := π⁻¹U ⊆ M.
2. *Blocks.* Over U_Q̄ the geometric sheets j of M_U → U carry V_j := V_ℓ of the fibre. Let H be the Zariski closure of the geometric monodromy on ⊕_j V_j, H° its identity component; H° preserves each block. Each projection of H° to GL(V_j) contains G₁^{der} (conjugated) by (C), (Bo).
3. *Claim: for Λ′ outside a proper closed subset of Gr, Hom_{H°}(V_j, V_{j′}) = 0 for all j ≠ j′.* Suppose Hom_{H°}(V_j, V_{j′}) ≠ 0. Let T → U_C be the connected finite étale cover with π₁(T) the preimage of H°; the sheets become sections f_j, f_{j′}: T → M_C, f_j(t) ≠ f_{j′}(t). At a very general t ∈ T, let MT ⊆ MT_j × MT_{j′} be the Mumford–Tate group of V_j ⊕ V_{j′}; MT_j^{der} = G^{der} (generic in the Shimura variety, End = B). By (An), H°^{der} is normal in MT^{der}. Goursat for the Q-simple G^{der}: the image of H° in the pair is G^{der} × G^{der} or the graph of an isomorphism; the graph is not normal in G^{der} × G^{der} (G^{der} non-abelian), and if the image were the full product, Hom_{H°} = 0. So it is a graph Δ, MT^{der} ⊇ Δ normally, hence MT^{der} = Δ, and MT ⊆ Δ·G_m (weight). The Hodge classes of Hom(V_j, V_{j′}) are the MT-invariants = Δ-invariants (the weight G_m acts trivially in weight 0) = Hom_{H°}(V_j, V_{j′}) ≠ 0. By Lefschetz (1,1) they are homomorphisms: A_{f_j(t)} and A_{f_{j′}(t)} are isogenous for very general, hence (Baire on the countably many isogeny-degree loci) all t ∈ T. The generic isogeny is Λ ⊗ Q-semilinear up to an inner automorphism (Skolem–Noether), and the polarization is unique up to Q^× (Rosati-symmetric elements of B are Q), so (f_j, f_{j′})(T) lies in an irreducible component Z ≠ Δ_M of an isogeny correspondence, of dimension d. Hence Z equals the closure of (f_j, f_{j′})(T), and Z ⊆ M̄ ×_{π_{Λ′}} M̄, of which it is then an irreducible component. Its degree is bounded by a constant c(M̄) independent of Λ′ (Bezout: M̄ × M̄ meets the determinantal locus {(x, y) : x, y, Λ′ linearly dependent}, of fixed multidegree). Its projection degree to M is ≤ its degree. By (He) only finitely many components Z₁, …, Z_r of isogeny correspondences can occur. For each, G_{Z_i} := {Λ′ : Z_i ⊆ M̄ ×_{π_{Λ′}} M̄} = {Λ′ : Λ′ meets the line through s, s′ for every (s, s′) ∈ Z_i, s ≠ s′} is closed. It is proper: fix one pair s ≠ s′ in Z_i; a general Λ′ of codimension d+1 ≥ 2 misses the line ss′. So all bad Λ′ lie in G_{Z₁} ∪ … ∪ G_{Z_r} ∪ {Λ′ ∩ M̄ ≠ ∅}, a proper closed subset defined over Q̄. Gr(Q) is Zariski dense, so a good Λ′ ∈ Gr(Q) exists.
4. *HIT over Q.* With this Λ′, apply (Se) to 𝒳 := R_{M_U/U}(𝒜) over U ⊂ P^d_Q, with U(Q) not thin. Take good t ∈ U(Q). π₁(U) acts transitively on all geometric sheets (M is irreducible over Q), so π⁻¹(t) = Spec F, one point w, and the blocks of 𝒳_t ⊗ Q̄ are the conjugates A^σ, σ: F → Q̄, of A := 𝒜_w (an abelian 4-fold over F ⊇ K with Λ-action over F).
5. For finite L ⊇ F, ρ_t(G_L) is open in ρ(π₁ U), so its Zariski closure contains H°. Hence Hom(A^σ, A^{σ′}) ⊗ Q_ℓ ⊆ Hom_{H°}(V_σ, V_{σ′}) = 0 for σ ≠ σ′ (step 3), and End_Q̄(A) = Λ as in GrothendieckRingNotReduced/Extensions.md §2 step 3. ∎

*Risk.* Step 3 is new and carries the weight: (An) and (He) are cited, and the Goursat step uses Q-simplicity of G₁^{der} (GrothendieckRingNotReduced/Extensions.md §1.3 step 1). If step 3 failed, Theorem 2.1 (real closed fields) would be unaffected, because it uses a single block.

*Remark.* Combined with GrothendieckRingNotReduced/Extensions.md §1–§3, **third-pass Open 9 is closed**: no field of characteristic 0 has a reduced Grothendieck ring of varieties. The nilpotent is never explicit except over Q, Q(i), and §3.4 fields of GrothendieckRingNotReduced/Extensions.md. The minimal dimension over a general k is not controlled (≤ 4[kF : k]).

## 4. Lines in characteristic p: existence of non-reduced F₁ for all d ≥ N ≥ 4

### 4.1 Lemma 4.1 (p ∣ d). PROVED

Let k be algebraically closed of characteristic p, p ∣ d, d ≥ 3, n ≥ 2, and g ∈ k[y₁, …, y_n] a form of degree d. Then there is y ≠ 0 with ∂₁g(y) = … = ∂_n g(y) = 0.

*Proof.* Euler: Σ y_j ∂_j g = d·g = 0. So (∂_j g)_j is a section of Ω_{P^{n−1}}(d) = Ω(1) ⊗ O(d−1), where Ω(1) = ker(O^n → O(1), v ↦ Σ y_j v_j) (Euler sequence, characteristic-free). With m = n−1 and c(Ω(1)) = (1+h)⁻¹:
c_m(Ω(1) ⊗ O(d−1)) = Σ_{i=0}^m (−1)^i (d−1)^{m−i} h^m = ((d−1)^n − (−1)^n)/d · h^m,
nonzero because |d−1|^n ≥ 2^n > 1. A section of a rank-m bundle on P^m with nonzero top Chern class vanishes somewhere. ∎

**Corollary 4.2.** If p ∣ d ≥ 3, every hypersurface B(x₁, …, x_a) + g(y₁, …, y_b) = 0 of degree d with a, b ≥ 1 is singular. In particular x₀^d + x₁^d + g(y) is singular, so the construction of SchemeOfLinesSharpBounds Theorem B.2 is unavailable when p ∣ d.

*Proof.* If a ≥ 2, Lemma 4.1 gives x⁰ ≠ 0 with ∇B(x⁰) = 0; if a = 1, ∂B/∂x₁ = d x₁^{d−1} = 0 and take x⁰ = 1. Same for g: y⁰ ≠ 0 with ∇g(y⁰) = 0. Choose λ, μ, not both 0, with λ^d B(x⁰) + μ^d g(y⁰) = 0. Then (λx⁰, μy⁰) is a point of X where all partials vanish. ∎

(For p ∤ d, the SchemeOfLinesSharpBounds's proof of B.2 goes through in characteristic p: the k = 1 term of the expansion at p_i is d ζ_i^{d−1} a s^{d−1}t, so lines through p_i are still the cone lines, and the family count of §4.2 step 4 below is char-free. Corollary 4.2 is why a new construction is needed.)

### 4.2 Theorem 4.3. PROVED (every characteristic)

Let k be algebraically closed of any characteristic, d ≥ N ≥ 4. Coordinates x₀, x′ = (x₁, …, x_{N−1}), x_N; P = (0:…:0:1). Let 𝒱 := {F of degree d : F(0, x′, x_N) does not involve x_N} = {x₀H + g(x′) : H ∈ S_{d−1}, g ∈ k[x′]_d}. For general F = x₀H + g ∈ 𝒱, X = {F = 0} is smooth, and the lines of X through P form an irreducible component B_P ≅ Y′ := {g = 0} ⊂ P^{N−2} of F₁(X), of dimension N−3, along which F₁(X) is non-reduced (tangent dimension 2N−6 at every point).

*Proof.*
1. *Smoothness on {x₀ = 0}.* There ∂₀F = H, ∂_jF = ∂_jg (1 ≤ j ≤ N−1), ∂_NF = 0. A singular point needs g(x′) = 0, ∇g(x′) = 0, H = 0. For general g, Y′ is smooth (Bertini for the complete system |O(d)| on P^{N−2}), so x′ = 0, i.e. the point is P, and H(P) ≠ 0 for general H.
2. *Smoothness off {x₀ = 0}.* 𝒱 ⊇ x₀·S_{d−1}, whose map on {x₀ ≠ 0} is the (d−1)-Veronese, an immersion. Bertini for immersions (Hartshorne II.8.18, Jouanolou; any characteristic) gives X smooth there for general F.
3. *Lines through P.* A line M through P not in {x₀ = 0}: x₀|_M = ℓ vanishes at P, ℓ·S_{d−1}|_M is all of H⁰(O_M(d)(−P)), and every F ∈ 𝒱 vanishes at P; so M ⊂ X imposes d independent conditions on 𝒱. These lines form an (N−1)-dimensional family, so for general F none lies in X (N−1−d < 0). Lines through P in {x₀ = 0}: points (0, tq′, s), F = t^d g(q′), so they lie in X iff q′ ∈ Y′. So the lines through P are exactly the cone lines ⟨P, (0, q′, 0)⟩, q′ ∈ Y′, a closed irreducible family B_P ≅ Y′ of dimension N−3 (Y′ is a smooth hypersurface in P^{N−2}, N−2 ≥ 2, hence connected and irreducible).
4. *All other lines.* Let M ∌ P. If M ⊄ {x₀ = 0}, let m = M ∩ {x₀ = 0} = (0, m′, m_N), m′ ≠ 0. Then x₀·S_{d−1}|_M = H⁰(O_M(d)(−m)), and some g has g(m′) ≠ 0, so 𝒱 → H⁰(O_M(d)) is surjective. If M ⊂ {x₀ = 0}, projection from P maps M isomorphically onto a line of P^{N−2}, and k[x′]_d → H⁰(O_M(d)) is already surjective. So on the open set G° of lines not through P, the incidence {(M, F) : M ⊂ X_F} is a vector bundle of corank d+1 over G°. Its fibre over a general F has dimension ≤ 2N−2−(d+1) = 2N−3−d ≤ N−3.
5. *B_P is a component.* An irreducible closed Z ⊆ F₁(X) containing B_P lies in B_P ∪ (lines not through P), both of dimension ≤ N−3. So dim Z = N−3 and Z = B_P.
6. *Pencil-type.* Let L = ⟨P, q⟩, q = (0, q′, 0), q′ ∈ Y′, parametrized (0, tq′, s). Normal partials along L: ∂₀F|_L = h(s, t) := H(0, tq′, s), with h(1, 0) = H(P) ≠ 0; ∂_vF|_L = t^{d−1}·∂_vg(q′) for v in the x′-directions; the direction q′ itself is tangent (∂_{q′}g(q′) = d·g(q′) = 0, also when p ∣ d), and some normal v has ∂_vg(q′) ≠ 0 because Y′ is smooth at q′. So V_L = span(h, t^{d−1}), two coprime forms, a base-point-free pencil, and N_{L/X} = O(1)^{N−3} ⊕ O(2−d) (SchemeOfLinesSharpBounds §1, char-free). So dim T_{[L]}F₁ = h⁰(N_{L/X}) = 2N−6 > N−3 at every point of B_P.
7. A component that is reduced at its generic point is generically smooth (k perfect). So F₁(X) is non-reduced along B_P. ∎

*Remark.* NR_p ⊇ {d ≥ N ≥ 4} in every characteristic. The proof is shorter than the Fermat one and needs no secant-variety or Yu-type input: the only count is the surjectivity in step 4. For the characteristic-0 paper it can replace the Fermat construction.

## 5. q-bic (Hermitian) hypersurfaces: smooth F₁ of excess dimension

Let q = p^e, X = {Σ a_{ij} x_i^q x_j = 0} ⊂ P^N, (a_{ij}) invertible (smooth q-bic; the Fermat/Hermitian hypersurface of degree q+1 is one).

**Proposition 5.1.** Every line L ⊂ X is pencil-type with V_L = span(s^q, t^q). N_{L/X} = O(1)^{N−3} ⊕ O(1−q) and h¹(N_{L/X}) = q−2. F₁(X) is smooth of pure dimension 2N−6 (N ≥ 3). **PROVED**; the dimension and smoothness are Cheng, arXiv 2307.06160, Theorem A (arXiv:2307.06160 l.55-70; 1.11, 2.4). The normal-bundle statement is immediate.

*Proof.* ∂_iF = Σ_j a_{ji} x_j^q (the q-th powers have zero derivative), so ∇F = Aᵀx^{(q)} is Frobenius-semilinear. On L = {sa + tb}, every ∂_iF|_L lies in span(s^q, t^q). These two forms are coprime, and V_L cannot have dimension ≤ 1 (X smooth along L), so V_L = span(s^q, t^q) and N_{L/X} = O(1)^{N−3} ⊕ ker(O(1)² → O(q+1)) = O(1)^{N−3} ⊕ O(1−q). Then h⁰ = 2N−6, h¹ = q−2. With L spanned by a, b, F|_L = s^{q+1}F(a) + s^q t β(a,b) + s t^q β(b,a) + t^{q+1}F(b), where β(x, y) = Σ a_{ij} x_i^q y_j. So F₁(X) is locally cut out by 4 equations in Gr(2, N+1), every component has dimension ≥ 2N−6 = tangent dimension, and F₁(X) is smooth. ∎

**Corollary 5.2 (kills of char-0 statements in char p).**
1. For N ≥ 4 and q + 1 ≥ N, dim F₁ = 2N−6 > N−3. So Yu's bound (arXiv 2610.38812 Thm 1.3: pure dimension N−3 for d = N, ≤ N−3 for d > N) and SchemeOfLinesSharpBounds Theorem D.3 are **false in characteristic p**. For N = 4 and every q ≥ 3: a smooth threefold of degree q+1 ≥ 4 in P⁴ with a smooth **surface** of lines (expected dimension 4−q < 0).
2. For q ≥ 3 every line is second type (h¹ = q−2 > 0), yet the lines cover X: through each x ∈ X they form the cone {β(x, v) = β(v, x) = F(v) = 0}, nonempty of dimension ≥ N−4. So "general line of a component not free ⇒ the component does not cover X" (SchemeOfLinesSharpBounds Thm B.3 and B.4) fails in characteristic p. The universal-line map is inseparable: β(v, x) = Σ_{i,j} a_{ij} v_i^q x_j = (Σ_i v_i (Σ_j a_{ij} x_j)^{1/q})^q is a q-th power of a linear form in v, so the scheme of lines through x is everywhere non-reduced.
3. Smooth but everywhere obstructed: here dim T − expected dimension = q−2 = h¹ at every point. In characteristic 0, h¹ ≠ 0 at a general point of a component forces that component to be non-covering. In characteristic p, excess obstruction space and smoothness coexist.

Status: 1–3 PROVED (from 5.1). Prior art: Cheng states the dimension and stresses its independence of q; the comparison with Yu and with the SchemeOfLinesSharpBounds is ours.

## 6. SchemeOfLinesSharpBounds Theorem E in characteristic p. PROVED (items 1–4, 6)

The proof of SchemeOfLinesSharpBounds Theorem E(1)–(4) and (6) uses only: h⁰(N) = 1 forcing N = O ⊕ O(3−d); immersion via the nowhere-vanishing O-section; Pic X = Z·H for a smooth threefold in P⁴ (Grothendieck–Lefschetz, SGA2 XII, any characteristic); the normalization and conductor of a finite birational map from a smooth surface; Chern-class identities; and Kleiman's double-point formula, which is characteristic-free for immersions. An immersion is unramified, so ν is separable onto its image, and non-birationality again forces pairwise incident lines. So the genus formula 2(d−3)(γ−1) = dg(d²−4d+5), the bounds g > 3 + 2/(d−3), (d−3) ∣ 3g, and "F₁ of a smooth quintic threefold is never a smooth curve" hold in every characteristic. Item 5 (quartics: F₁ connected) uses Debarre–Manivel, not checked in characteristic p. The question whether a smooth curve can occur for d ≥ 6 is OPEN in every characteristic; §5 gives nothing for it, because q-bic threefolds have F₁ a surface.

## 7. The characteristic-p frontier for non-reduced F₁. OPEN

Known: NR_p ⊇ {d ≥ N ≥ 4} (§4); F₁ smooth for N ≤ 3 and for d ≤ 3, in any characteristic (SchemeOfLinesSharpBounds B.1: the proofs are char-free; for d = 3 a base-point-free pencil of binary quadrics contains a coprime pair in any characteristic). Open: (N, d) with 4 ≤ d < N. Where the characteristic-0 proof of d = 4, N ≥ 5 breaks:
- "Not free ⇒ not covering" needs the evaluation map to be separable. §5.2(2) shows that it can fail (q = 3, d = 4: Hermitian quartics in char 3, all lines second type, covering).
- Hermitian quartics in char 3 have F₁ smooth of dimension 2N−6, one more than expected. A first-order deformation X_ε = X_H + εG cuts F₁ down by the section s_G = (coefficient of s²t² in G|_L) of the obstruction line bundle on F₁(X_H). Non-reduced F₁(X_ε) would need s_G to vanish doubly along a divisor, i.e. a p-th-power (inseparable) phenomenon in the linear system {s_G}. This is the most concrete lead to a char-3 point (5, 4) ∈ NR_3. Not decided.
- Cheng's profile theory (2508.08395 Thm 3.2): a general (q; a)-tic hypersurface has smooth F₁ of dimension δ = 2N−2−Σ_j (a_j+1) ≥ 2N−3−d. So profile-special hypersurfaces have larger, not more singular, families. No counterexample from that side.

## 8. third-pass Open 3 (unconditional ν ≠ 0 in char p). OPEN

Nothing new proved. Two more kills:
- **K-a (Cheng's Fano schemes; heuristic kill).** q-bic Fano schemes give explicit smooth varieties with purely inseparable covers by complete intersections (2307.06160 Thm B). Purely inseparable covers are universal homeomorphisms, and they give relations only in the modified Grothendieck ring K₀^{uh}, where E and its Frobenius twist E^{(p)} already coincide. So they cannot feed a detector that separates isomorphism classes of supersingular curves. Not a proof that no route through them exists, but no mechanism is visible.
- **K-b (dimension ≤ 3 via Cossart–Piltant).** GrothendieckRingNotReduced/Extensions.md Prop 5.2 extends to K₀(Var_{≤3}) only with weak factorization for threefolds in characteristic p, which is not in the literature. Even then, the kernel of K₀(Var_{≤3}) → K₀(Var) would remain. What is needed is still an Albanese-type map on all of K₀(Var_k) (GrothendieckRingNotReduced/Extensions.md §5.3).

## Consequences

- **Public package `GrothendieckRingNotReduced`:** add §1–§3. "Not reduced over every field of characteristic 0" is the natural headline; ℝ needs only GrothendieckRingNotReduced/Extensions.md §1 + Baire.
- **ResolutionFallout/ComplexityCharP.md (orbit closures, motivic classes):** Corollary 4.2 is a general no-go for Thom–Sebastiani constructions when p ∣ d. det_n, perm_n have degree n, so they are affected when p ∣ n; e.g. det_n ⊕ det_n-type sums are singular projective hypersurfaces in char p ∣ n.
- **Lines paper:** §4 gives a uniform, shorter existence proof valid in all characteristics. §5–§6 mark which of its statements are characteristic-0 only (Yu's bound, B.3, B.4) and which are char-free (A, B.1, B.2, E(1–4, 6)).
- **ResolutionFallout/DecidabilityFourthPass.md/ChateletFunctionFields/WeakApproximation.md:** nothing.

## Open (ranked)

1. (N, d) with d < N in NR_p (§7). Concrete test case: char 3, (N, d) = (5, 4), deformations of the Hermitian quartic.
2. Minimal dimension of a nilpotent abelian-variety witness over ℝ: 4 or 8 (§1 remark c).
3. Unconditional ν ≠ 0 in char p (§8): unchanged.
4. Nilpotents of every order over every characteristic-0 field. This needs n pairwise Hom-orthogonal witnesses; the §3 argument applied to M^n should give it, but it was not written out.
5. Smooth curve F₁ in degree ≥ 6 (any characteristic).
6. Independent audit of §3 step 3 (Goursat + André + Hecke finiteness).

## Literature ()

- 2307.06160.pdf (495725 B), Cheng, q-bic hypersurfaces and their Fano schemes: https://arxiv.org/pdf/2307.06160
- 2402.09884.pdf (678592 B), Cheng, q-bic threefolds and their surface of lines.
- 2205.05273.pdf (2222608 B), Cheng, Geometry of q-bic hypersurfaces (thesis; non-reduced F₁ only for singular q-bics, l.3005-3030, 4990-5015).
- 2508.08395.pdf (481134 B), Cheng, Profiles, linear spaces, and unirationality of complete intersections (Thm A / 3.2).
- 2509.10464.pdf (220613 B), Bot–Cangini–van Santen (already known to rounds 1–3).
Prior-art searches (arXiv API): q-bic; lines ∧ hypersurface ∧ positive characteristic; Fano scheme ∧ positive characteristic; Grothendieck ring ∧ nilpotent; Grothendieck ring ∧ real closed. No prior result on K₀(Var_ℝ) or general characteristic-0 fields was found, and none on non-reduced F₁ in characteristic p.
