# A second proof for every field of characteristic 0, minimal dimension over ℝ, and lines in characteristic p (fifth pass)

Informal proofs, one self-check, not audited. No Lean, no computation. Literature: a cited source (list at end). Notation as in GrothendieckRingNotReduced/AllFieldsCharZero.md, GrothendieckRingNotReduced/Extensions.md. Nothing here uses the Resolution project.

**Error report on fourth-pass public files:** none found. GrothendieckRingNotReduced/AllFieldsCharZero.md §3 step 3 was re-checked (§1.1) and also re-proved by an independent route (§1.2).

## Results

| # | Result | Status | Section |
|---|---|---|---|
| 1 | Audit of GrothendieckRingNotReduced/AllFieldsCharZero.md §3 step 3 (André + Goursat + Hecke finiteness + Bezout): no error found; the citation (He) is justified | PROVED (audit) | §1.1 |
| 2 | Second, independent proof of GrothendieckRingNotReduced/AllFieldsCharZero.md Thm 3.1 (K₀(Var_k) not reduced for every char-0 k). It uses the universal linear section over a Grassmannian, Deligne's fixed-part theorem with a B⊗B^op bimodule argument, and HIT over Q. It needs no André, no Goursat, no Hecke finiteness and no Bezout | PROVED on cited classical inputs (P, Bo, C, Se, Deligne fixed part) | §1.2 |
| 3 | For every char-0 field k: nilpotents of every order in K₀(Var_k) (closes GrothendieckRingNotReduced/AllFieldsCharZero.md Open 4) | PROVED on the same inputs | §1.3 |
| 4 | **ℝ: the smallest witness dimension is exactly 8.** No abelian variety of dimension ≤ 7 over ℝ has a non-Hermite endomorphism ring. Key steps: 4[F:Q] divides g (the conjugation eigenspaces are D-modules), and g = 4 is ruled out (hyperbolicity forces right-B endomorphisms over ℝ) | PROVED | §2.1–2.3 |
| 5 | The same holds for every real closed field | PROVED via Tarski transfer (less carefully checked) | §2.4 |
| 6 | General char 0: dimension 3 is never minimal; dimension 2 is attained when −1 ∈ N(k(√−q)/k) for some q ∈ {11,19,43,67,163} with √−q ∉ k; there is a uniform bound 4[F:Q] over all char-0 k | PROVED | §2.5 |
| 7 | **Char p, d < N: answered.** Char 3, (N,d) = (5,4): X = {x₀⁴+x₁⁴+x₂⁴+x₃⁴ + y₀⁴ + y₀²y₁² − y₁⁴ = 0} ⊂ P⁵ is smooth, F₁(X) is pure of dimension 3, and **every component is generically non-reduced** (tangent dimension 4). It is a deformation of the Fermat/Hermitian quartic by εy₀²y₁² | PROVED | §3 |
| 8 | General form: for every q = p^e ≥ 3 and every N ≥ 4 there is a smooth X ⊂ P^N of degree q+1 whose F₁ is nowhere generically reduced. So NR_p ⊇ {(N, q+1) : N ≥ 4}, including all of d < N as soon as N ≥ q+2 | PROVED | §3 |
| 9 | ν ≠ 0 unconditionally in char p | OPEN; new kill K-c: every K₀^⊕-of-motives measure (including Bondarko's unconditional Z[1/p] one and the Annala–Satriano–Sundbo invariants) sends ν to 0 | §4 |

---

## 1. Characteristic 0: GrothendieckRingNotReduced/AllFieldsCharZero.md §3 step 3

### 1.1 Audit

Each link of GrothendieckRingNotReduced/AllFieldsCharZero.md §3 step 3 was checked.
- (i) **Goursat.** G^der is Q-simple. If its centre is finite, the image of H° in a pair is either the full product or the graph of an isogeny. Graphs are not normal, so the dichotomy holds.
- (ii) **MT ⊆ Δ·G_m.** The similitude characters of the two factors agree on h, so MT/MT^der maps onto the diagonal G_m. Then MT ⊆ {(δa, φ(δ)b) : a² = b²}, and by connectedness MT ⊆ Δ·G_m.
- (iii) **(He).** Γ is finitely generated, so it has finitely many subgroups Γ′ of index ≤ n. For a given Γ′, the γ with Γ ∩ γΓγ⁻¹ = Γ′ satisfy γ⁻¹Γ′γ ⊆ Γ with the same index. So γ runs over finitely many cosets of N(Γ′). N(Γ′) is discrete (Borel density: G^der(ℝ) has the non-compact factor SL₂(ℝ)), so [N(Γ′):Γ′] < ∞. Hence there are finitely many double cosets of bounded degree.
- (iv) **Bezout.** The determinantal loci D_{Λ′} are all projectively equivalent, so they have the same multidegree, and refined Bezout bounds the degree of every component.

Verdict: correct.

A structural remark needed later. For m = 2, G₁^der = Res_{F/Q} SL₁(D′) with F = Q(√disc T) real quadratic and D′ ramified at exactly one real place, because G₁(ℝ) ≅ SU(2) × SL₂(ℝ) locally. So S is a compact Shimura curve and d = 1.

### 1.2 Theorem 1.2 (independent proof of GrothendieckRingNotReduced/AllFieldsCharZero.md Thm 3.1). PROVED on cited inputs

**Statement.** There is an abelian 4-fold A over a number field F with End_Q̄(A) = End_F(A) = Λ and Hom_Q̄(A^σ, A^{σ′}) = 0 for all embeddings σ ≠ σ′: F → Q̄. The consequence for every char-0 k then follows exactly as in GrothendieckRingNotReduced/AllFieldsCharZero.md §3.

**Inputs:** (P), (Bo), (C), (Se) as in GrothendieckRingNotReduced/Extensions.md §2, plus:
- (FP) Deligne's theorem of the fixed part (Hodge II, 4.1.2). For a polarizable ℚ-VHS 𝕍 on a smooth connected complex variety T, H⁰(T, 𝕍) carries a Hodge structure for which restriction to every fibre is a morphism of Hodge structures.
- (Hk) Over C, the pairs (x, y) ∈ M×M with A_x ~ A_y form a countable union of Hecke correspondences, each finite over both factors and so of dimension d. Only countability and the dimension are used, not finiteness in bounded degree.

*Proof.*
1. **Universal section.** Let M, M̄ ⊂ P^N be as in GrothendieckRingNotReduced/AllFieldsCharZero.md §3 step 1 (M = S viewed over Q, d = dim M). Let 𝔾 := Gr of codimension-d linear subspaces P ⊂ P^N, a rational Q-variety. Put Y := {(P, x) : x ∈ P ∩ M̄}.
   - Y → M̄ is a Grassmann bundle (the P through x). M̄ is irreducible over Q, so Y is irreducible over Q.
   - Let U ⊂ 𝔾 be the open set where P meets M̄ transversally and only inside M. Then Y_U → U is finite étale of degree e = deg M̄.
   - Irreducibility of Y_U means π₁(U) (arithmetic) acts transitively on the geometric sheets.
2. **Blocks.** Over U_C, each sheet j carries V_j = H₁ of the corresponding abelian 4-fold.
   - Let H be the Zariski closure of the geometric monodromy on ⊕V_j, and H° its identity component; H° preserves each block.
   - By (C) and (Bo), restricted to the open part of the component S^τ containing the sheet, each projection of H° contains G₁^der (for that component).
   - So End_{H°}(V_j) = B (commutant, GrothendieckRingNotReduced/Extensions.md Lemma 1.2 step 4), and V_j is an irreducible H°-module (its commutant is a division algebra).
3. **Claim: Hom_{H°}(V_j, V_{j′}) = 0 for j ≠ j′.**
   - Suppose not. Let T → U_C be the connected finite étale cover with monodromy group Zariski-dense in H°. On T the sheets become sections f_j, and W := Hom_{π₁(T)}(𝕍_j, 𝕍_{j′}) ≠ 0.
   - *W is pure of type (0,0).* By (FP), W is a Q-Hodge structure of weight 0. Pre- and post-composition with the flat Hodge endomorphisms B make W a module over B ⊗ B^op ≅ M₄(Q), acting by Hodge-structure morphisms.
   - V_j ≅ V_{j′} are irreducible with commutant B, so W ≅ B and dim_Q W = 4. A nonzero 4-dimensional M₄(Q)-module is simple, and W_C is a simple M₄(C)-module.
   - Each Hodge piece W^{p,−p} is an M₄(C)-submodule, so W_C = W^{p,−p} for a single p. Complex conjugation exchanges W^{p,−p} and W^{−p,p}, so p = 0.
   - Hence every w ∈ W is a Hodge class in Hom(H₁(A_{f_j(t)}), H₁(A_{f_{j′}(t)})) at every t, i.e. a homomorphism. At t with both fibres simple (End⁰ = B, which holds off a countable union of proper closed sets), it is an isogeny.
   - *Contradiction.* Take a very general P ∈ U(C). For each Hecke correspondence Z from (Hk), the set of P containing some (x, y) ∈ Z with x ≠ y has dimension ≤ d + (dim 𝔾 − 2d) < dim 𝔾, because containing a point is a codimension-d condition. So a very general P has pairwise non-isogenous section points. T → U is surjective and the bad sets are countable unions of proper closed sets, so there is a t ∈ T over such a P with both fibres simple. At t, w gives an isogeny between two section points of P, which is a contradiction.
4. **HIT.**
   - Apply (Se) to R_{Y_U/U}(𝒜) over U, an open subset of the rational variety 𝔾. U(Q) is not thin, so there is a good P ∈ U(Q) with full arithmetic image.
   - By transitivity (step 1), P ∩ M = Spec F is a single closed point. Let A be the fibre over it, defined over F ⊇ K with its Λ-action.
   - The geometric blocks are the conjugates A^σ.
5. **Endgame.** As in GrothendieckRingNotReduced/AllFieldsCharZero.md §3 step 5:
   - for finite L ⊇ F, the Zariski closure of ρ(G_L) contains H°;
   - so Hom(A^σ, A^{σ′}) ⊗ Q_ℓ ⊆ Hom_{H°} = 0 for σ ≠ σ′;
   - and End_Q̄(A) = Λ. ∎

*Comparison.* Steps 3–4 replace André, Goursat, the MT computation, (He), Bezout and the G_Z sets. The only overlap with GrothendieckRingNotReduced/AllFieldsCharZero.md is (P, Bo, C, Se). So GrothendieckRingNotReduced/AllFieldsCharZero.md Thm 3.1 now has two proofs that share only these classical inputs.

### 1.3 Corollary 1.3 (nilpotents of every order, every char-0 field). PROVED on the same inputs

Replace 𝔾 by 𝔾^n and Y by the disjoint union of its n pullbacks.
- A very general (P₁, …, P_n) has all section points of all n sections pairwise non-isogenous, by the same dimension count.
- Step 3 then gives Hom_{H°} = 0 between any two distinct blocks.
- HIT on the rational variety U^n gives fields F_i and 4-folds A_i with Hom(A_i^σ, A_j^{σ′}) = 0 whenever (i, σ) ≠ (j, σ′).

Set R_i := Res_{kF_i/k}(A_i). Then End_k(R_i) = Λ and Hom_k(R_i, R_j) = 0 for i ≠ j, by the adjunction of GrothendieckRingNotReduced/AllFieldsCharZero.md §3. Now apply GrothendieckRingNotReduced/Extensions.md Thm 4.3, steps 2–3: z = Σ x_i satisfies z^{n+1} = 0 and z^n ≠ 0, using LL in char 0. ∎

## 2. Smallest witness dimension

A *witness* is an abelian variety A/k with End_k(A) non-Hermite. Equivalently (GrothendieckRingNotReduced/Extensions.md Thm 4.2), A ρ A′ with A ≇ A′.

### 2.1 Lemma 2.1 (structure). PROVED

Let k be a field of characteristic 0 and A a witness over k. Then End⁰_k(A) has a simple factor D (n_i = 1) that is a totally definite quaternion algebra over a totally real field F, with ℝ-isotypic (k-isotypic) piece A_i and End⁰_k(A_i) = D. Moreover:
- 4[F:Q] divides 2 dim A_i, since H₁ is a D-module.
- If k is formally real, 4[F:Q] ≤ dim A_i: D ⊗_Q k is a product of [F:Q] quaternion division algebras acting faithfully on Lie A_i (GrothendieckRingNotReduced/Extensions.md §3.4 remarks).

*Proof.* Jacobinski (GrothendieckRingNotReduced/Extensions.md §4.1 (J)) implies that a non-Hermite order lies in an algebra failing the Eichler condition. Poincaré reducibility over k gives the isotypic decomposition. ∎

### 2.2 Lemma 2.2 (conjugation eigenspaces). PROVED

Let k = ℝ and let A_i, D be as in Lemma 2.1, with g := dim A_i. Let c be complex conjugation acting on H₁(A_i(C), Q). Then:
- c commutes with D, because the endomorphisms are defined over ℝ;
- Jc = −cJ, so the two eigenspaces W_± each have dimension g;
- W_± are D-submodules, so 4[F:Q] divides g. ∎

So over ℝ, g = 4[F:Q]·r for some r ≥ 1, and g ≥ 8 unless F = Q and g = 4. The case g = 6 is excluded, because 4 ∤ 6.

### 2.3 Theorem 2.3. PROVED

No abelian variety A over ℝ with dim A ≤ 7 is a witness. Hence the minimal witness dimension over ℝ is **8**, attained by GrothendieckRingNotReduced/AllFieldsCharZero.md §1.

*Proof.* By 2.1 and 2.2 it suffices to rule out g = dim A_i = 4, F = Q, End⁰_ℝ(A_i) = B a definite quaternion algebra over Q.
1. **Real polarization.** Take a polarization λ defined over ℝ (an ample bundle defined over ℝ). Its Riemann form satisfies E(cx, cy) = −E(x, y). Its Rosati involution is a positive involution of B.
   - Every involution of B other than the canonical one is x ↦ a x̄ a⁻¹ with a pure.
   - For such an involution and b pure with ab = −ba, one gets b b^† = b² = −nrd(b) < 0, so it is not positive.
   - So the Rosati involution is canonical, and E = trd∘h with h a skew-hermitian B-form on V = H₁ ≅ B² (B acting on the left).
2. **h is hyperbolic.** c is B-linear, so c = right multiplication by S′ ∈ M₂(B) with S′² = 1. Its eigenspaces have Q-dimension 4, so they are B-lines Be₁ (eigenvalue +1) and Be₂ (eigenvalue −1). From E(c·, c·) = −E we get h(vS′, wS′) = −h(v, w), so h(e₁, e₁) = −h(e₁, e₁) = 0, and likewise h(e₂, e₂) = 0. Rescaling e₂ gives T = [[0, 1], [−1, 0]], with c = diag(1, −1).
3. **Lie algebra.** 𝔤 = {X : XT + TX* = 0} = {[[a, β], [γ, −ā]] : a ∈ B, β, γ ∈ Q} = sl₂(Q) ⊕ B⁰·I. The second summand acts on V by right multiplication by a pure quaternion in each coordinate. Over ℝ it is su(2), compact.
4. **J commutes with right-B.**
   - J ∈ G₁(ℝ), and Ad J = θ, where θ(X) = −X^† for the positive form ⟨x, y⟩ = E(x, Jy). G₁ is †-stable because left multiplication by b has adjoint left multiplication by b̄.
   - So Ad J is a Cartan involution of 𝔤_ℝ = sl₂(ℝ) ⊕ su(2). It preserves the two non-isomorphic simple ideals.
   - On su(2) it must be the identity: otherwise some X ≠ 0 has θX = −X, and then −B(X, θX) = B(X, X) < 0.
   - So J commutes with right multiplication by B⁰, hence by B.
5. **Contradiction.** Right multiplications R_b (b ∈ B) are scalar matrices in the basis (e₁, e₂). So they commute with c = diag(1, −1) and with J. Hence R_b ∈ End⁰_ℝ(A_i). R_b for b ∉ Q is not a left multiplication: from b′x = xb for all x, taking x = 1 gives b′ = b, so b would be central. So End⁰_ℝ(A_i) ⊋ B, contradicting End⁰_ℝ(A_i) = B. ∎

*Remarks.*
- Step 2 explains why GrothendieckRingNotReduced/AllFieldsCharZero.md §1 remark (c) failed. Any type III family with anisotropic T (non-square discriminant, needed for End = B) has no real points. The real points of hyperbolic families are twisted forms of E⁴.
- Over number fields k ⊂ ℝ the bound does not transfer, since End_ℝ can be larger than End_k. Over Q the minimal dimension is 4 (GrothendieckRingNotReduced/Extensions.md §3.4).

### 2.4 Real closed fields. PROVED (transfer, less checked)

Fix Λ and a polarization type δ.
- Up to isomorphism there are finitely many tuples (L, Λ-action, E of type δ, c), where c ranges over involutions with E(c·, c·) = −E commuting with Λ. Reason: finitely many Λ-hermitian lattices of given determinant, and finitely many conjugacy classes of finite-order elements in the arithmetic group of ±-similitudes (Borel–Harish-Chandra).
- In each class, N·R_b preserves L for some N depending only on the class.
- So by §2.3 there is a constant D(Λ, δ) such that every real 4-fold with Λ ⊆ End_ℝ and a real polarization of type δ has an ℝ-endomorphism φ ∉ B ⊗ Q of degree ≤ D.
- With A embedded by 3λ in a fixed P^M, and Λ-generators and φ given by graphs of bounded bidegree, this is a first-order sentence over Q about real closed fields. "φ ∉ B" is expressed by excluding the finitely many bounded-height Q-combinations of the generators.
- By Tarski it holds in every real closed R, so no 4-dimensional witness exists over R.
- The cases g ∈ {5, 6, 7} are excluded algebraically. Use ℓ-adic Tate modules with ℓ a prime ramified in D. The eigenspaces of c ∈ Gal(R(i)/R) are isotropic for the Weil pairing (c acts by −1 on Z_ℓ(1)), so each has dimension g, and they are D ⊗ Q_ℓ-modules, so 4 | g.
- GrothendieckRingNotReduced/AllFieldsCharZero.md §2 gives an 8-fold over every R. So the minimal dimension is 8.

### 2.5 General fields of characteristic 0. PROVED

1. **3 is never minimal.** A 3-dimensional witness contains, by 2.1, a factor A_i with 4[F:Q] | 2 dim A_i ≤ 6. So dim A_i = 2 and F = Q, and A_i is already a witness.
2. **Dimension 2.** Let K = Q(√−q) with q ∈ {11, 19, 43, 67, 163} and √−q ∉ k. If −1 = N_{kK/k}(s) for some s ∈ kK:
   - Hilbert 90 gives d with τ(d)/d = s².
   - Then E_d : d y² = f(x) (E₀ as in GrothendieckRingNotReduced/Extensions.md §3.1) has μ: E_d^τ → E_d, (x, y) ↦ (x, sy), with μμ^τ = [N(s)] = −1.
   - End_k(Res_{kK/k} E_d) = O′ ⊕ O′μ = O_q, which is non-Hermite (GrothendieckRingNotReduced/Extensions.md Prop 3.3, verbatim).
   - This recovers k ∋ i (s = i) and adds, e.g., every k in which x² + q y² = −1 is solvable.
   - Conversely, a 2-dimensional witness forces A_k̄ ~ E² with E CM by some K ⊄ k, and A ~ Res_{kK/k} E′ with μμ^τ a negative integer. This is a necessary condition of the same shape; the exact converse with general n = −μμ^τ was not written out.
3. **Uniform bound.** Theorem 1.2 fixes one F, so every char-0 k has a witness of dimension 4[kF:k] ≤ 4[F:Q]. The constant is not explicit.

## 3. Non-reduced F₁ with d < N in characteristic p. PROVED

**Theorem 3.1.** Let k = k̄ of characteristic p, q = p^e ≥ 3, and N ≥ 4. Put a := N − 1, with coordinates x = (x₀, …, x_{a−1}) and y = (y₀, y₁). Let:
- F(x) = Σ a_{ij} x_i^q x_j be a smooth q-bic form ((a_{ij}) invertible);
- G(y) be a binary form of degree q+1 with distinct roots that is **not** q-bic, i.e. not in span(y₀^{q+1}, y₀^q y₁, y₀ y₁^q, y₁^{q+1}) (possible since q+2 > 4).

Then X := {F(x) + G(y) = 0} ⊂ P^N is smooth of degree q+1, F₁(X) has pure dimension 2N−7, and h⁰(N_{L/X}) = 2N−6 on a dense open subset of F₁(X). In particular **every component of F₁(X) is generically non-reduced**.

*Example.* With q = 3 and N = 5: X = {x₀⁴+x₁⁴+x₂⁴+x₃⁴ + y₀⁴ + y₀²y₁² − y₁⁴ = 0} over F̄₃, with d = 4 < N = 5. Check of G: G(z, 1) = z⁴ + z² − 1 has G′ = z³ − z = z(z−1)(z+1), and G(0) = −1, G(±1) = 1, so G has distinct roots; the y₁⁴ coefficient is nonzero, so ∞ is not a root. The coefficient of y₀²y₁² is nonzero, so G is not 3-bic. The family X_ε = Hermitian + ε y₀²y₁² is smooth for ε ≠ 0, ε² ≠ −1.

*Proof.*
1. **Smoothness.**
   - ∇_x F = Aᵀ x^{(q)} vanishes only at x = 0.
   - Euler's formula gives y₀∂₀G + y₁∂₁G = (q+1)G = G, so a common zero of ∂G is a multiple root of G. There is none.
   - So X has no singular point.
2. **q-bic restrictions.** For any linear map (s, t) ↦ su + tu′:
   - F(su + tu′) = s^{q+1}F(u) + s^q t β(u, u′) + s t^q β(u′, u) + t^{q+1}F(u′), with β(x, y) = Σ a_{ij} x_i^q y_j. This is a q-bic binary form.
   - For a linear form ℓ, ℓ^{q+1} = ℓ^q·ℓ is q-bic.
   - The space of q-bic binary forms is GL₂-stable.
3. **Classification of lines.** Let L ⊂ X be a line, and let y|_L have rank r ∈ {0, 1, 2}.
   - *r = 2.* Reparametrize so that y|_L = (s, t). Then F|_L = −G(s, t). The left side is q-bic and G is not: impossible.
   - *r ≤ 1.* y|_L = ℓ·v with v ∈ k²∖0. Then L lies in the P^a spanned by x-space and (0, v), on Y_v := {F(x) + G(v) w^{q+1} = 0} (with y = wv). Y_v is a q-bic in P^a: smooth if G(v) ≠ 0, a cone over the smooth q-bic {F = 0} ⊂ P^{a−1} if G(v) = 0.
   - *Dimensions.* Smooth case: dim F₁(Y_v) = 2a − 6 (GrothendieckRingNotReduced/AllFieldsCharZero.md Prop 5.1 / Cheng Thm A). Cone case: lines through the vertex form a family of dimension a − 2 ≤ 2a − 6, and lines not through it lie in planes over the (2a − 8)-dimensional F₁ of the base, giving 2a − 6.
   - So F₁(X)_red = J := ⋃_v F₁(Y_v), and dim J ≤ 1 + 2a − 6 = 2N − 7.
4. **Pure dimension.** F₁ is cut out by q+2 equations in Gr(2, N+1), so every component has dimension ≥ 2N − 3 − (q+1) = 2N − 4 − q.
   - Lines with r = 0 lie in F₁({F = 0} ⊂ P^{a−1}), of dimension 2a − 8. That family sits inside each smooth F₁(Y_v), which is pure of dimension 2a − 6, so it is in the closure of lines with r = 1. So lines with r = 1 are dense.
   - Each F₁(Y_v), G(v) ≠ 0, is pure of dimension 2a − 6, and v varies in a 1-parameter family. So J is pure of dimension 2N − 7. (For q = 3 this equals the expected dimension 2N − 7; for q > 3 it is excess.)
5. **Tangent spaces.** For L with r = 1:
   - every ∂_{x_i}F|_L ∈ span(s^q, t^q) by Frobenius-semilinearity;
   - ∂_{y_j}G(ℓv) = ℓ^q ∂_jG(v) ∈ span(s^q, t^q), since ℓ^q = α^q s^q + β^q t^q.
   - So V_L ⊆ span(s^q, t^q). Since X is smooth along L, dim V_L ≥ 2 (a single form vanishes somewhere on L), so V_L = span(s^q, t^q), a coprime pencil.
   - Hence N_{L/X} ≅ O(1)^{N−3} ⊕ O(1−q) and dim T_{[L]}F₁(X) = h⁰(N_{L/X}) = 2N − 6 > 2N − 7.
6. **Conclusion.** On a dense subset of each component the tangent dimension exceeds the dimension. Over a perfect field a component that is reduced at its generic point is generically smooth. So every component is generically non-reduced. ∎

*Consequences.*
- NR_p ⊇ {d ≥ N ≥ 4} (GrothendieckRingNotReduced/AllFieldsCharZero.md §4) ∪ {(N, q+1) : N ≥ 4, q = p^e ≥ 3}.
- p = 3: d ∈ {4, 10, 28, …}. p = 2: d ∈ {5, 9, 17, …}. p ≥ 5: d ∈ {p+1, p²+1, …}.
- The char-0 statement "non-reduced iff d ≥ N" is false in every characteristic p, for some d < N.
- This realises GrothendieckRingNotReduced/AllFieldsCharZero.md §7's lead. The section s_G for G = y₀²y₁² vanishes identically on the (2N−7)-dimensional locus of lines with r ≤ 1, because the s²t² coefficient of ℓ⁴ is 6α²β² = 0 in characteristic 3.

*Prior art.* Searched arXiv for: Fano scheme ∧ positive characteristic; lines ∧ hypersurface ∧ positive characteristic; q-bic. Cheng's papers (2205.05273, 2307.06160, 2402.09884, 2508.08395) have non-reduced loci only for singular q-bics or Hermitian m-planes in q-bics (2307.06160 l.990–1000), and non-reduced profiles. None has a smooth non-q-bic X with nowhere-reduced F₁. No prior result was found.

*Open.* Degrees d < N that are not of the form q+1, e.g. d = 4 in characteristic 2 or 5. The mechanism needs d − 1 to be a p-power.

## 4. ν ≠ 0 unconditionally in characteristic p. OPEN

Here ν = [E′] − [E], with E, E′ non-isomorphic supersingular elliptic curves over F̄_p (p = 11 or p ≥ 17). We have E × E′ ≅ E × E.

**Kill K-c (additive-category measures). PROVED.**
- Let μ: K₀(Var_k) → K₀^⊕(𝒜) be any motivic measure into the split Grothendieck group of an additive category of motives. Assume h(C) = 1 ⊕ h¹(C) ⊕ L for curves with a point, and h¹(E × E′) = h¹E ⊕ h¹E′.
- E × E′ ≅ E × E gives h¹E ⊕ h¹E′ ≅ h¹E ⊕ h¹E, so [h¹E′] = [h¹E] and μ(ν) = 0.
- This covers Bondarko's unconditional Z[1/p]-Chow motivic Euler characteristic (Gabber alterations).
- It also covers the Annala–Satriano–Sundbo invariants K₀(Pure) ≅ K₀(DM^res) (2610.02690; conditional on weak resolution, which the Resolution project supplies mod-res; already in ResolutionFallout/MotivicFallout.md).

**What is left.** Any detector of ν must take values in a monoid ring such as Z[SB_k] or Z[AV_k], where A × C ≅ B × C does not force A = B. Together with GrothendieckRingNotReduced/Extensions.md §5.1 (realizations) and §5.3, the missing statement stays the one in GrothendieckRingNotReduced/Extensions.md §5.3: an SB-type map on K₀(Var_{≤d}) for all d without weak factorization.

## Consequences

- **Public package `GrothendieckRingNotReduced`:**
  - Theorem 1.2 is a second proof of AllFieldsCharZero, with a lighter citation set.
  - Corollary 1.3 adds nilpotents of every order over every char-0 field.
  - Theorem 2.3: dimension 8 over ℝ is optimal, so the 8-fold is not a weakness of the construction.
- **Lines paper:** §3 settles the char-p frontier question. Characteristic p allows d < N, by explicit equations; for example (5,4) in characteristic 3 has nowhere-reduced F₁. The NOTE's "iff d ≥ N" is char-0 only.
- **ResolutionFallout/OrbitClosuresFifthPass.md (orbit closures in char p):** the mechanism in §3 (Frobenius-pencil V_L plus a non-q-bic Thom–Sebastiani summand) is a general way to get inseparable excess in families of linear subspaces.
- **ResolutionFallout/DecidabilityFifthPass.md/ChateletFunctionFields/NonInvariance.md:** nothing.

## Open (ranked)

1. ν ≠ 0 unconditionally in characteristic p (§4); needs a monoid-ring-valued measure.
2. NR_p for d < N with d − 1 not a power of p (e.g. p = 2, d = 4, N ≥ 5).
3. The exact criterion for a 2-dimensional witness over a char-0 field (§2.5 item 2, converse), and the minimal dimension over fields such as ℝ(t) (between 4 and 8).
4. An explicit value for the uniform bound 4[F:Q] in Theorem 1.2.
5. A full write-up of the Tarski-transfer step in §2.4 (finiteness of the (L, E, c) classes).

## Literature ()

- 2610.02690.pdf (368025 B), Annala–Satriano–Sundbo, Grothendieck ring of varieties and at-the-characteristic numerical invariants: https://arxiv.org/pdf/2610.02690
- 2307.06160.pdf (495725 B), Cheng, q-bic hypersurfaces and their Fano schemes: https://arxiv.org/pdf/2307.06160
- 2402.09884.pdf (678592 B), Cheng, q-bic threefolds and their surface of lines: https://arxiv.org/pdf/2402.09884
- 2508.08395.pdf (481134 B), Cheng, Profiles, linear spaces, and unirationality: https://arxiv.org/pdf/2508.08395
- Searches (arXiv API, abstracts): Fano scheme ∧ positive characteristic; lines ∧ hypersurface ∧ positive characteristic; real abelian ∧ quaternion; Grothendieck ring ∧ positive characteristic; Grothendieck ring ∧ elliptic curves; q-bic; real points ∧ Shimura ∧ quaternion.
