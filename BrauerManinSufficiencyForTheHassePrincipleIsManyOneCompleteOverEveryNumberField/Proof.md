# Brauer–Manin sufficiency for the Hasse principle is many-one complete over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field, A_K its adeles. *Nice* means smooth, projective and geometrically integral. For a nice X, X(A_K)^{Br} is the Brauer–Manin set, X(A_K)^{et,Br} the étale Brauer–Manin set and X(A_K)^{desc} the descent set (Poonen, Annals 171 (2010), §3). We say that **the Brauer–Manin obstruction is sufficient for X** (BMS(X)) if X(A_K)^{Br} = ∅ or X(K) ≠ ∅; analogously ETBS(X) and DESCS(X).

n_K is the least n such that the polynomials f ∈ K[x_1, …, x_n] with a zero in K^n form a many-one Σ⁰₁-complete set.

Inputs.

- **(★)** ℤ is Diophantine in every number field K, so H10(K) is many-one Σ⁰₁-complete and n_K < ∞ (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971, Corollary 1.4). For ℚ: n_ℚ ≤ 27 unconditionally; n_ℚ ≤ 22 under the premises of the external 3k+8 selector (package ConfirmedAlpogeTheoremsPromotionLedgerAndTheHypothesesThatRemain).
- **(EM)** Effective Mordell (Alpöge et al., statements 14–16, confirmed): for a hyperelliptic curve C of genus ≥ 2 over K, C(K) is computable.
- **(P09)** Poonen, *Existence of rational points on smooth projective varieties*, JEMS 11 (2009), read at source. §4: a Châtelet surface V: y² − a z² = P_0(x) over K (a := ab in Poonen's notation, P_0 = (x² + c)(a x² + ac + 1) separable with coprime factors) with V(A_K) ≠ ∅ = V(K). §5: the conic bundle 𝒱 → ℙ^1_{(u:v)} × ℙ^1_{(w:x)} given by y² − a z² = u² P̃(w, x) + v² P̃_0(w, x), with P̃ an irreducible quartic form; its fibre over (0:1) ∈ ℙ^1_{(u:v)} is V. Lemmas 5.1, 5.2, 6.1 and Proposition 6.2.
- **(P10)** Poonen, *Insufficiency of the Brauer–Manin obstruction applied to étale covers*, Annals 171 (2010), read at source. §§4–8. In particular: Lemma 7.1 (for a nice curve C and a dominant γ: C → ℙ^1 étale above the branch locus F of the first projection Z_1 → ℙ^1, Z_1 := {u² P̃ + v² P̃_0 = 0}, the 3-fold X_C := 𝒱 ×_{ℙ^1, γ} C is nice); Proposition 5.4 and the proof of Theorem 7.2 (if moreover X_C(A_K) ≠ ∅, then π^*: Br C → Br X_C is an isomorphism); Lemma 8.1 (finite étale covers of X_C come from C). Poonen places the Hasse-failing fibre at (1:0); exchanging u and v gives the same statements for the fibre over (0:1).
- **(4a24)** The package SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField: Lemma 1.1 (under (EM) the Châtelet bundle μ: W → ℙ^1_t of (P09, Prop. 6.2) is computable), the curve gadget (§2) and its multi-point form (§4), and the compactification (§3).
- **(DS)** Demarche, ANT 3 (2009) and Skorobogatov, Math. Ann. 344 (2009): X(A_K)^{et,Br} = X(A_K)^{desc} for nice X over a number field.
- **(Res)** Constructive resolution of singularities in characteristic 0, an isomorphism above the regular locus.

## 1. The base change ρ can be taken étale above F

Recall (P09, Prop. 6.2): W := 𝒱 ×_{ℙ^1, ρ} ℙ^1_t, where ρ: ℙ^1_t → ℙ^1_{(u:v)} comes from (P09, Lemma 6.1) with P = (0:1), and ρ(∞) = (0:1). Then μ: W → ℙ^1_t is smooth above ℙ^1(K), μ(W(K)) = 𝔸^1(K), W_∞ ≅ V, and every K_v-fibre has a K_v-point (4a24, Lemma 1.2). Let F ⊂ ℙ^1_{(u:v)}(K̄) be the finite branch locus of Z_1 → ℙ^1. The fibre of Z_1 over (0:1) is {P̃_0 = 0}, four distinct points, so (0:1) ∉ F.

**Lemma 1.1.** ρ can be chosen, computably from K, so that in addition ρ is étale above F.

*Proof.* ρ is built in (P09, proof of Lemma 6.1) as a composite ρ = σ_1 ∘ σ_2 ∘ ⋯ ∘ σ_r of maps ℙ^1 → ℙ^1, each step pulling the data back. The branch locus of a composite satisfies Br(σ_1 ∘ τ) = Br(σ_1) ∪ σ_1(Br(τ)). So it suffices that at each step the new branch values, pushed down by the earlier maps, avoid the finite set F. The steps and their branch values are:

1. σ_1 of large degree, totally ramified above P and above an auxiliary Q ∈ ℙ^1(K), unramified elsewhere. Its branch values are P ∉ F and Q. Q only has to avoid finitely many branch points of the covers C_i, so it can also be chosen outside F.
2. For each real place: t ↦ 1/(t² + m), in a coordinate with P = 0, with m ∈ ℤ_{>0} large. Its branch values are 0 = P and 1/m. Infinitely many m are allowed, and only finitely many of them make σ_1(1/m) ∈ F.
3. For each finite v ∈ S: t ↦ g(t^{m'}) with g a rational function sending {0, 1, ∞} to P. Here t ↦ t^{m'} branches only above 0 and ∞, which g sends to P. Poonen's argument uses only g({0,1,∞}) = {P}. So we may take g = P + λ·t(t − 1)/(t − e)³ (in a coordinate with P = 0 and e ∉ {0, 1}) and vary λ ∈ K^×. Its branch values other than P scale with λ, so all but finitely many λ keep them, pushed down, outside F.
4. Finally t ↦ c t², in a coordinate with P = 0 and ∞ any K-point outside the finite set T. Its branch values are 0 = P and that ∞. Choose this point also outside the finite preimage of F under the earlier maps.

The choice of c in step 4 is computable by (4a24, Lemma 1.1), and every avoidance above is a finite computation with algebraic numbers. ∎

From now on ρ, W and μ are fixed as in Lemma 1.1, and F_t := ρ^{-1}(F) ⊂ 𝔸^1(K̄). This is finite and does not contain ∞.

## 2. The encoding with a built-in Poonen curve

Fix a rational prime p unramified in K and put h(u) := 1 + p u^4 (u − 1). The reversed polynomial u^5 − p u + p is Eisenstein at every prime above p, so h is irreducible over K of degree 5. Let C be the smooth projective model of y² = h(u): genus 2, one point P_∞ at infinity (a K-point), and C_aff(K) ∋ (0, ±1), (1, ±1). No K-point of C_aff has y = 0.

By (EM), C_aff(K) is computable. Let U_* be its set of u-coordinates, and put Π_2 := {1}, Π_1 := U_* ∖ {1} (so 0 ∈ Π_1), g_1(u) := ∏_{c ∈ Π_1} (u − c).

For nonzero f ∈ K[x_1, …, x_n] let U_f ⊆ 𝔸^{n+4}, with coordinates (x, u, y, w, w′), be given by

  f(x) = g_1(u)·w,  y² = h(u),  w·w′ = 1.

**Lemma 2.1.**
(a) U_f is geometrically integral of dimension n + 1.
(b) U_f is smooth at every K-point.
(c) A K-point of U_f has either u ∈ Π_1, and then f(x) = 0, or u = 1, and then f(x) = g_1(1) w ≠ 0.

*Proof.* (a) is the proof of (4a24, Prop. 2.1(b)) with g replaced by g_1. (c) is immediate, since (u, y) ∈ C_aff(K). For (b), write F_1 = f(x) − g_1(u) w, F_2 = y² − h(u), F_3 = w w′ − 1. At a K-point we have y ≠ 0 and w ≠ 0.
- If u ∈ Π_1, then g_1(u) = 0 and g_1′(u) ≠ 0. The minor on the columns (w′, u, y) is −2 g_1′(u) w² y ≠ 0.
- If u = 1, then g_1(1) ≠ 0. The minor on the columns (w′, w, y) is the determinant of [[0, −g_1, 0], [0, 0, 2y], [w, w′, 0]], which equals −2 g_1(1) y w ≠ 0. ∎

**The map to ℙ^1_t.** Put m := n + 4 and regard U_f ⊂ 𝔸^m ⊂ ℙ^m (coordinates t_0, t_1, …, t_m, with t′ := (t_1, …, t_m) = (x, u, y, w, w′)). Let N be the norm form of a degree-m extension of K, anisotropic in m variables. Put

  A := N(t′),  B := t_0^{m−1}(t_u − t_0),  Φ_{λ,μ} := [λA + μB : B]: ℙ^m ⇢ ℙ^1_t  (λ ∈ K^×, μ ∈ K).

**Lemma 2.2.** Φ := Φ_{λ,μ} is regular at every K-point of the closure Ū_f, and for q ∈ Ū_f(K):
- Φ(q) = ∞ if q lies on the hyperplane t_0 = 0 or if q ∈ U_f has u = 1;
- Φ(q) ∈ 𝔸^1(K) if q ∈ U_f has u ∈ Π_1.

*Proof.* Ū_f ∩ 𝔸^m = U_f, and U_f does not contain the origin of 𝔸^m (w ≠ 0). So every K-point q of Ū_f has t′ ≠ 0, hence A(q) ≠ 0 by anisotropy, and Φ is regular at q. Then Φ(q) = ∞ ⇔ B(q) = 0 ⇔ t_0 = 0 or u = 1. ∎

Let T̄_f ⊂ ℙ^m × ℙ^1_t be the closure of the graph of Φ|_{Ū_f}, let U_f′ := U_f ∩ dom Φ (a dense open containing U_f(K)), and put

  Y^0 := T̄_f ×_{ℙ^1_t} W,  V_f := closure of Y^0|_{U_f′} in Y^0,  X_f := a resolution (Res) of V_f.

As in (4a24, Lemma 3.1), Y^0|_{U_f′} → U_f′ is flat with geometrically integral fibres, so V_f is projective and geometrically integral of dimension n + 3. Hence X_f is nice of dimension n + 3.

## 3. Rational points

**Proposition 3.1.** X_f(K) ≠ ∅ ⇔ f has a zero in K^n.

*Proof.* (⇒) A K-point of X_f maps to a K-point of V_f ⊆ Y^0, that is, to a pair (τ, z) with τ ∈ T̄_f(K) and z ∈ W_{pr_2 τ}(K). The point τ lies over some q ∈ Ū_f(K). Φ is regular at q (Lemma 2.2), so above q the closure of the graph is the single point (q, Φ(q)). If Φ(q) = ∞, then z ∈ W_∞(K) ≅ V(K) = ∅, which is impossible. So by Lemma 2.2, q ∈ U_f(K) with u ∈ Π_1, and f(x) = 0 by Lemma 2.1(c).

(⇐) If f(a) = 0, then q := (a, 0, 1, 1, 1) ∈ U_f(K), since g_1(0) = 0 and h(0) = 1. Its image Φ(q) = −λ N(q) + μ lies in 𝔸^1(K), because B(q) = 0 − 1 = −1 ≠ 0. So W_{Φ(q)} has a K-point z (P09, Prop. 6.2(ii)). Near q, T̄_f ≅ U_f is smooth (Lemma 2.1(b)), and μ is smooth above Φ(q) ∈ ℙ^1(K). So Y^0 is smooth along the fibre over q. That fibre lies in the open subset Y^0|_{U_f′} ⊆ V_f, so V_f is regular at z, and z lifts to X_f(K). ∎

## 4. A Poonen 3-fold inside X_f

Choose x_0 ∈ K^n with f(x_0) ≠ 0 (search). Define j°: C_aff ∖ {g_1 = 0} → U_f by

  (u, y) ↦ (x_0, u, y, f(x_0)/g_1(u), g_1(u)/f(x_0)).

C is a smooth projective curve, so j° extends to a morphism j: C → Ū_f ⊂ ℙ^m, and φ := Φ ∘ j extends to a morphism C → ℙ^1_t. The pair (j, φ) maps C into T̄_f.

**Lemma 4.1.** φ(C(K)) = {∞}, and φ is nonconstant.

*Proof.* C(K) = C_aff(K) ∪ {P_∞}.
- At P = (u_i, y_i) with u_i ∈ Π_1, the coordinate w = f(x_0)/g_1(u) has a pole, so j(P) is a K-point of Ū_f on t_0 = 0.
- At P_∞, the coordinates u and y have poles, so again t_0(j(P)) = 0.
- At (1, ±1), j(P) ∈ U_f(K) with u = 1.

In all cases Φ is regular at j(P), so φ(P) = Φ(j(P)) = ∞ by Lemma 2.2. And φ is not constantly ∞, because j(C) meets the locus {t_0 ≠ 0, u ≠ 1, A ≠ 0}. ∎

**Choice of λ, μ.** Let Crit ⊂ 𝔸^1(K̄) be the finite set of finite critical values of φ_{1,0} := Φ_{1,0} ∘ j. Then φ_{λ,μ} = λ φ_{1,0} + μ, so its finite critical values are λ·Crit + μ. Choose λ ∈ K^× and μ ∈ K with (λ·Crit + μ) ∩ F_t = ∅. This excludes finitely many lines in the (λ, μ)-plane, so it is a finite computation. This fixes Φ, and hence the whole construction of §2. Since ∞ ∉ F_t, the map φ is étale above F_t.

**Lemma 4.2.** γ := ρ ∘ φ: C → ℙ^1_{(u:v)} is dominant, étale above F, and satisfies γ(C(K)) = {(0:1)}. Consequently X_C := 𝒱 ×_{ℙ^1, γ} C = W ×_{ℙ^1_t, φ} C is a nice 3-fold, π^*: Br C → Br X_C is an isomorphism, and finite étale covers of X_C come from C.

*Proof.* γ is étale above F because φ is étale above ρ^{-1}(F) and ρ is étale above F (Lemma 1.1). Moreover γ(C(K)) = ρ(∞) = (0:1). These are exactly the hypotheses of (P10, §6), with the special fibre at (0:1) in place of (1:0): C is nice, and C(K) is finite (genus 2) and nonempty. (P10, Lemma 7.1) gives that X_C is nice. X_C(A_K) contains V(A_K) × {c} ≠ ∅, so (P10, Prop. 5.4 and proof of Thm 7.2) gives Br C ≅ Br X_C, and (P10, Lemma 8.1) gives the statement on étale covers. ∎

Let c := (1, 1) ∈ C(K). Then j(c) = (x_0, 1, 1, f(x_0)/g_1(1), g_1(1)/f(x_0)) ∈ U_f(K).

**Lemma 4.3.** The morphism ι^0: X_C → Y^0 induced by (j, φ) lands in V_f. Let O ⊆ X_C be the preimage of the regular locus of V_f. Then O contains the fibre X_{C,c}, ι^0|_O lifts to ι: O → X_f, and ι maps X_{C,c} ≅ W_∞ ≅ V isomorphically onto the fibre (X_f)_{j(c)}.

*Proof.* Over C_aff ∖ {g_1 = 0} the image lies in Y^0|_{U_f′} ⊆ V_f. Since X_C is irreducible and V_f is closed, all of ι^0(X_C) lies in V_f. Near j(c), U_f is smooth (Lemma 2.1(b)), Φ is regular, and μ is smooth above Φ(j(c)) = ∞ ∈ ℙ^1(K). So V_f = Y^0 is smooth along the fibre over j(c), and the resolution is an isomorphism there. On fibres over c, ι^0 is the identity of W_∞. ∎

## 5. No Brauer–Manin or descent obstruction when f has no zero

**Theorem 5.1.** For every nonzero f:
(i) X_f(A_K)^{Br} ⊇ (X_f)_{j(c)}(A_K) ≅ V(A_K) ≠ ∅;
(ii) X_f(A_K)^{et,Br} ⊇ (X_f)_{j(c)}(A_K); hence, by (DS), X_f(A_K)^{desc} ≠ ∅.

*Proof.* (i) Let α ∈ Br X_f. Then ι^*α ∈ Br O ⊆ Br k(X_C).

*Claim: ι^*α is unramified along every prime divisor D of X_C.* Let R = 𝒪_{X_C, D}. The point Spec k(X_C) → X_f extends to Spec R → X_f by the valuative criterion, since X_f is proper. So ι^*α lies in the image of Br R.

X_C is smooth, so by purity ι^*α ∈ Br X_C, and by Lemma 4.2, ι^*α = π^*β with β ∈ Br C. Restricted to the fibre X_{C,c}, the class π^*β is the constant class β(c) ∈ Br K. By Lemma 4.3 this fibre is identified, through ι, with (X_f)_{j(c)}. Hence α|_{(X_f)_{j(c)}} = β(c), and for every adelic point (z_v) of that fibre,

  Σ_v inv_v α(z_v) = Σ_v inv_v β(c) = 0

by reciprocity.

(ii) Let G be a finite étale K-group and Y → X_f a right G-torsor. The pullback ι^*Y → O is a torsor. It is unramified at every prime divisor of X_C, by the same valuative argument, so it extends over X_C by Zariski–Nagata purity. By Lemma 4.2 it is the pullback of a G-torsor h: C′ → C.

For σ ∈ H^1(K, G), twisting gives ι^*(Y^σ) = X_C ×_C C′^σ. Fix σ such that C′^σ has a K-point c′ above c. This exists: twist by the class of the fibre h^{-1}(c). Let D be the component of C′^σ through c′. D is a nice curve (smooth, connected, with a K-point), D(K) is finite and nonempty, and γ_D := γ ∘ h^σ|_D is étale above F with γ_D(D(K)) = {(0:1)}. So X_D := 𝒱 ×_{γ_D} D is again a Poonen 3-fold, with Br D ≅ Br X_D (Lemma 4.2 applied to (D, γ_D)).

The map ι lifts to ι_D: O_D → Y^σ on the preimage O_D of O, and it identifies the fibre X_{D,c′} ≅ V with a fibre of Y^σ lying over (X_f)_{j(c)}. The argument of (i), applied to Y^σ and ι_D, shows that this copy of V(A_K) lies in Y^σ(A_K)^{Br}. Its image in X_f is (X_f)_{j(c)}(A_K). So (X_f)_{j(c)}(A_K) ⊆ ∪_σ f^σ(Y^σ(A_K)^{Br}) for every (G, Y), which is the claim. ∎

**Corollary 5.2.** If f has no zero in K^n, then X_f is a nice (n + 3)-fold violating the Hasse principle, and this violation is not explained by the Brauer–Manin obstruction, the étale Brauer–Manin obstruction or the descent obstruction. If f has a zero, X_f(K) ≠ ∅.

## 6. Complexity

**Proposition 6.1 (membership).** For every K, {nice X : X(A_K)^{Br} = ∅} is Σ⁰₁. Hence BMS is Σ⁰₁.

*Proof.* X(A_K) is compact and each X(A_K)^α is closed. So X(A_K)^{Br} = ∅ if and only if X(A_K)^B = ∅ for some finite B ⊂ Br X.

Every class in Br X is represented by an Azumaya algebra (Gabber; de Jong). Azumaya algebras on X, given by gluing data on an affine cover, can be enumerated, and the Azumaya condition can be checked: 𝒜 ⊗ 𝒜^op → End(𝒜) is an isomorphism on each chart.

For a finite set B of Azumaya algebras:
- From a smooth proper model over O_{K,S} to which every member of B extends, there is a computable finite set S of places outside which every evaluation vanishes on X(K_v).
- For v ∈ S, the condition "inv_v 𝒜(x) = r" is first-order over K_v. It says that 𝒜(x) is isomorphic to a fixed cyclic algebra of invariant r. The theories of ℝ, ℂ and finite extensions of ℚ_p are decidable (Tarski; Ax–Kochen–Ershov), with parameters algebraic over K.
- So the finitely many realisable value vectors in ∏_{v∈S} (ℚ/ℤ)^B are computable, and X(A_K)^B = ∅ is decidable: no choice of local vectors sums to 0 in every coordinate.

Enumerating (B, certificate) pairs gives Σ⁰₁. X(K) ≠ ∅ is Σ⁰₁. ∎

**Theorem 6.2.** For every number field K and every d ≥ n_K + 3:
(a) BMS, restricted to nice K-varieties of dimension d, is many-one Σ⁰₁-complete;
(b) the Brauer–Manin-insufficient Hasse failures {X nice, dim X = d : X(K) = ∅ ≠ X(A_K)^{Br}} form a Π⁰₁-complete set, in particular not c.e.;
(c) ETBS and DESCS are many-one Σ⁰₁-hard in dimension d, and the étale-Brauer-insufficient and descent-insufficient Hasse failures form Π⁰₁-hard sets.

For ℚ: every d ≥ 30 unconditionally, and every d ≥ 25 under the premises of the external 3k+8 selector.

*Proof.* Map f ↦ X_f × ℙ^{d − n_K − 3}, and map the zero polynomial to a fixed nice variety with a K-point. Br(X × ℙ^r) = pr^*Br X, and finite étale covers of X × ℙ^r come from X, so Theorem 5.1 passes to products. Then BMS(X_f × ℙ^r) ⇔ X_f(K) ≠ ∅ ⇔ f has a zero, which gives hardness in (a); membership is Proposition 6.1. (b) is the complement of (a) intersected with the decidable set of nice d-folds, and its hardness is witnessed by the same map. (c): the same map, using Theorem 5.1(ii). ∎

**Remark 6.3 (what is new).**
- Poonen (2010) gave one insufficiency 3-fold per global field. Its Brauer group is controlled because the base is a curve.
- The H10 encodings of Poonen (2009) and of 4a24 have uncontrolled Brauer groups, so the Brauer–Manin set of those varieties was unknown. An "OR with Poonen's 3-fold" would need a morphism from that 3-fold into the encoding, and earlier attempts stalled there.
- Here the encoding contains its own Poonen curve. The genus-2 gadget C, through the u = 1 class and a fixed x_0, maps to the base with all its K-points sent to the special fibre. Brauer classes of X_f are then tested only by restriction to the nice 3-fold X_C, whose Brauer group is Br C. No knowledge of Br X_f is needed.
- Effective Mordell supplies the partition Π_1 ⊔ Π_2 and Poonen's twist. Lemma 1.1 and the (λ, μ) choice supply the étaleness that Poonen's Lemma 7.1 needs.

## 7. Open questions

1. Lower the dimension to n_K + 2. The (n_K + 2)-dimensional encoding of the companion package SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount has no w-coordinate, so the K-points over u = 1 need f to take the value G(1, ±1), and that is not guaranteed.
2. Membership of ETBS and DESCS in Σ⁰₁. It holds if X(A_K)^{et,Br} = ∅ is certified by finitely many torsors and Brauer classes, which is plausible by compactness but not checked here.
3. Smooth complete intersections. The construction fibres over a curve of genus 2. Smooth complete intersections of dimension ≥ 3 admit no such map (package HypersurfaceHassePrinciple, NoGoLemmas), so this method cannot reach them.

## References

L. Alpöge et al. (Dec 2026, confirmed), statements 14–16. M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, JEMS 11 (2009) 529–543; Annals 171 (2010) 2157–2169. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373, 374 (1987). C. Demarche, Algebra Number Theory 3 (2009). A. Skorobogatov, Math. Ann. 344 (2009). O. Gabber; A. J. de Jong, *A result of Gabber* (Azumaya representability). J. Ax, S. Kochen, Yu. Ershov (decidability of p-adic fields). Companion packages: SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField, HassePrincipleAndBrauerManinSufficiencyAreUndecidableOverEveryNumberField, RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField, HypersurfaceHassePrinciple.
