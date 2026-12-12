# Brauer–Manin sufficiency is many-one complete in dimension two above the unknown count: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field, A_K its adeles. *Nice* means smooth, projective and geometrically integral. BMS(X) means: X(A_K)^{Br} = ∅ or X(K) ≠ ∅. ETBS(X) and DESCS(X) are defined in the same way with the étale Brauer–Manin set and the descent set. n_K is the least n such that {f ∈ K[x_1, …, x_n] : f has a zero in K^n} is many-one Σ⁰₁-complete. For ℚ, n_ℚ ≤ 27 unconditionally, and n_ℚ ≤ 22 under the premises of the external 3k+8 selector.

Inputs, all used exactly as in the cited packages.

- **(★)** ℤ is Diophantine in every number field (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971), so n_K < ∞.
- **(EM)** Effective Mordell (Alpöge et al., statements 14–16, confirmed).
- **(W)** The computable Châtelet surface bundle μ: W → ℙ^1_t of Poonen (JEMS 2009, Prop. 6.2), in the form of package SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField (cited as **4a24**), Lemmas 1.1–1.2:
  - μ is smooth above ℙ^1(K);
  - W_s(K) ≠ ∅ for every s ∈ 𝔸^1(K);
  - W_∞ ≅ V, Poonen's Châtelet surface with V(A_K) ≠ ∅ = V(K);
  - W_s(K_v) ≠ ∅ for every v and every s ∈ ℙ^1(K_v).

  W = 𝒱 ×_{ℙ^1, ρ} ℙ^1_t, where 𝒱 → ℙ^1_{(u:v)} is Poonen's conic-bundle family. By package BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField (cited as **22427**), Lemma 1.1, ρ can be chosen computably so that it is étale above the finite branch locus F of the degeneracy curve, with ρ(∞) = (0:1). Put F_t := ρ^{-1}(F), a finite subset of 𝔸^1(K̄) not containing ∞.
- **(P10)** Poonen, Annals 171 (2010), as read at source in 22427 (Lemmas 7.1 and 8.1, Proposition 5.4 and the proof of Theorem 7.2). Let D be a nice curve and γ: D → ℙ^1_{(u:v)} a dominant morphism, étale above F. Then:
  - X_D := 𝒱 ×_{ℙ^1, γ} D is a nice 3-fold;
  - if X_D(A_K) ≠ ∅, then π^*: Br D → Br X_D is an isomorphism;
  - every finite étale cover of X_D is pulled back from D.
- **(U)** The encoding of package SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount (cited as **0f7a**), §§1–2. Fix p unramified in K, h(u) = 1 + p u^5, and the genus-2 curve C: y² = h(u) with its unique point P_∞ at infinity. Given f of degree D, put G = g(u)(u − u*)^j y, whose pole at P_∞ has prime order ℓ > D and which vanishes simply at every point of C_aff(K). Then U_f ⊂ 𝔸^{n+2} is cut out by f(x) = G(u, y), y² = h(u). It satisfies:
  - U_f(K) ≠ ∅ ⇔ f has a zero;
  - U_f is smooth at every K-point;
  - U_f is geometrically integral of dimension n;
  - U_f has dense smooth K_v-points for every v;
  - the origin of 𝔸^{n+2} is not on U_f.
- **(DS)** Demarche (2009), Skorobogatov (2009): X(A_K)^{et,Br} = X(A_K)^{desc} for nice X.
- **(Res)** Constructive resolution of singularities, an isomorphism above the regular locus.
- **(Pur)** Purity for regular schemes. If Z is regular and I ⊂ Z is closed of codimension ≥ 2, then Br(Z ∖ I) = Br Z (Gabber; Česnavičius), and finite étale covers of Z ∖ I extend uniquely to Z (Zariski–Nagata).

## 1. The construction

Let m := n + 2, and regard 𝔸^m ⊂ ℙ^m with homogeneous coordinates (t_0, t′), where t′ = (x, u, y). Let N(t′) be the norm form of a degree-m extension of K. It is anisotropic over K. Put

  ψ := [N(t′) : t_0^m] : ℙ^m ⇢ ℙ^1_t.

For λ ∈ K^× and μ_0 ∈ K let τ(t) := λ t + μ_0, an automorphism of ℙ^1_t fixing ∞, and let W^τ := W ×_{ℙ^1, τ} ℙ^1_t.

W^τ has all the properties listed in (W), because τ fixes ∞ and preserves 𝔸^1(K), ℙ^1(K) and ℙ^1(K_v). Its structure map to ℙ^1_{(u:v)} is ρ∘τ. This map is étale above F exactly when ρ is étale above F, because τ is an isomorphism, and (ρ∘τ)(∞) = (0:1).

**Lemma 1.1.** ψ is regular at every K-point of the closure Ū_f ⊂ ℙ^m. If q ∈ Ū_f(K), then ψ(q) = ∞ when q lies on t_0 = 0, and ψ(q) = N(q) ∈ 𝔸^1(K) when q ∈ U_f(K).

*Proof.* A K-point q of Ū_f has t′(q) ≠ 0. On t_0 = 0 this holds because q is a projective point. On U_f it holds because U_f does not contain the origin. By anisotropy N(t′(q)) ≠ 0, so ψ is regular at q, and the two cases follow from the formula. ∎

Let T̄_f ⊂ ℙ^m × ℙ^1_t be the closure of the graph of ψ|_{Ū_f}. Put

  Y^0 := T̄_f ×_{ℙ^1_t} W^τ,  V_f := the closure of Y^0|_{U_f} in Y^0,  X_f := a resolution (Res) of V_f, with r: X_f → V_f.

ψ is regular on all of 𝔸^m, so T̄_f|_{U_f} ≅ U_f. Since μ is flat with geometrically integral fibres, Y^0|_{U_f} → U_f is flat with geometrically integral fibres. As in 4a24, Lemma 3.1, V_f is projective and geometrically integral of dimension n + 2, so X_f is nice of dimension n + 2.

The parameters (λ, μ_0) are fixed in §3. For every choice, §2 holds.

## 2. Rational points

**Proposition 2.1.** X_f(K) ≠ ∅ ⇔ f has a zero in K^n.

*Proof.* (⇒) A K-point of X_f maps to a K-point (θ, z) of V_f ⊆ Y^0, with θ ∈ T̄_f(K) lying over some q ∈ Ū_f(K). By Lemma 1.1, ψ is regular at q, so above q the closure of the graph is the single point (q, ψ(q)), and z ∈ W^τ_{ψ(q)}(K).
- If q lies on t_0 = 0, then ψ(q) = ∞ and W^τ_∞ = W_∞ has no K-point. This case is impossible.
- So q ∈ U_f(K), and f has a zero by (U).

(⇐) Let f(a) = 0. Then q := (a, 0, 1) ∈ U_f(K) (0f7a, Prop. 2.1(a)), U_f is smooth at q, and s := τ(N(q)) ∈ 𝔸^1(K). Hence W_s has a K-point z, and μ is smooth above s. Near q, Y^0 = U_f ×_{ℙ^1} W^τ is smooth, being a fibre product of a smooth neighbourhood of q with a morphism that is smooth over the relevant part. So V_f is regular along the fibre over q, r is an isomorphism there, and z lifts to X_f(K). ∎

**Proposition 2.2.** X_f(K_v) ≠ ∅ for every place v.

*Proof.* This is 0f7a, Theorem 3.1(ii), which uses only the listed properties of W, and W^τ has them too. ∎

## 3. The line-section curve: a built-in Poonen curve with a single rational point

From now on assume f is nonconstant. Search for x_0, x_1 ∈ K^n such that p(s) := f(x_0 + s x_1) is nonconstant. A generic direction works. Its degree e′ satisfies 1 ≤ e′ ≤ D < ℓ. Let

  Δ′ := {(s, P) ∈ 𝔸^1 × C_aff : p(s) = G(P)},

and let D be the smooth projective model of Δ′, with normalisation map ν.

**Lemma 3.1.**
(a) Δ′ is geometrically integral, so D is a nice curve.
(b) Above the boundary of Δ′ in ℙ^1 × C there is exactly one point Q_∞ of D, and Q_∞ ∈ D(K).
(c) If f has no zero in K^n, then D(K) = {Q_∞}.

*Proof.* (a) and (b) are the ramification computation of 0f7a, Prop. 2.1(c)–(d), with p in place of f.
- Above t = ∞, 𝔸^1_s has one place, of index e′, and C_aff has one place, P_∞, of index ℓ.
- Since gcd(e′, ℓ) = 1, the tensor product of the completions is a field, so the function-field tensor product is a field and has exactly one place above ∞.
- The point Q_∞ is unique, hence Galois-invariant, hence K-rational.

Moreover p(s) = G(P) forces s → ∞ exactly when P → P_∞. So the boundary of Δ′ in ℙ^1 × C is the single point (∞, P_∞).

(c) A K-point of D other than Q_∞ maps under ν to a K-point (s, P) of Δ′. Then P ∈ C_aff(K), so G(P) = 0 by (U). Hence p(s) = 0, that is, f(x_0 + s x_1) = 0 with x_0 + s x_1 ∈ K^n. ∎

Define j° : Δ′ → U_f by (s, P) ↦ (x_0 + s x_1, u(P), y(P)). This is well defined because f(x_0 + s x_1) = p(s) = G(P). Since D is a nice curve and ℙ^m is proper, j := j° ∘ ν extends to a morphism j: D → Ū_f ⊂ ℙ^m. The coordinates s, u, y all have poles at Q_∞, so j(Q_∞) lies on the hyperplane t_0 = 0.

Put φ_1 := ψ ∘ j: D → ℙ^1_t. This is a morphism, since D is a smooth curve. It is nonconstant, since N(t′) has a pole at Q_∞ and is finite on the affine part. By Lemma 1.1, φ_1(Q_∞) = ψ(j(Q_∞)) = ∞.

**Choice of τ.** Let Crit ⊂ 𝔸^1(K̄) be the finite set of finite critical values of φ_1. Choose λ ∈ K^× and μ_0 ∈ K with τ(Crit) ∩ F_t = ∅. This excludes finitely many lines in the (λ, μ_0)-plane, so it is a finite computation. Put φ := τ ∘ φ_1 and γ := ρ ∘ φ: D → ℙ^1_{(u:v)}.

**Lemma 3.2.**
(a) γ is dominant and étale above F, and γ(Q_∞) = (0:1).
(b) X_D := 𝒱 ×_{ℙ^1, γ} D = W ×_{ℙ^1_t, φ} D is a nice 3-fold. Its fibre over Q_∞ is W_∞ ≅ V, and X_D(A_K) ⊇ V(A_K) ≠ ∅.
(c) π^*: Br D → Br X_D is an isomorphism, and every finite étale cover of X_D comes from D.

*Proof.* (a) Let d ∈ D with γ(d) ∈ F. Then φ(d) ∈ F_t ⊂ 𝔸^1, which is not a critical value of φ, so φ is unramified at d. Also ρ is unramified at φ(d). Moreover γ(Q_∞) = ρ(τ(∞)) = ρ(∞) = (0:1).

(b) and (c) are (P10) applied to (D, γ). ∎

## 4. The Poonen 3-fold maps rationally into X_f

The morphism (j, φ_1): D → ℙ^m × ℙ^1_t lands in T̄_f, because on the dense open ν^{-1}(Δ′) it lands in the graph of ψ. Composing with the identity on W-coordinates gives a morphism

  ι^0 : X_D = W^τ ×_{ℙ^1_t, φ_1} D → T̄_f ×_{ℙ^1_t} W^τ = Y^0.

(We use W ×_{φ} D = W^τ ×_{φ_1} D.)

**Lemma 4.1.**
(a) ι^0(X_D) ⊆ V_f.
(b) ι^0 maps the generic point of X_D into the regular locus of V_f.
(c) Consequently ι := r^{-1} ∘ ι^0 is a rational map X_D ⇢ X_f, defined outside a closed subset I ⊂ X_D of codimension ≥ 2.
(d) I does not contain the fibre F_∞ := X_{D, Q_∞} ≅ V.

*Proof.* (a) Over ν^{-1}(Δ′), the image lies in Y^0|_{U_f} ⊆ V_f. X_D is irreducible and V_f is closed, so all of ι^0(X_D) lies in V_f.

(b) Let η_D be the generic point of D. The second projection Δ′ → C_aff is dominant, since p is nonconstant. Hence j(η_D) = (x, P) has P generic on C. Then dG(P) ≠ 0, so the hypersurface f(x) − G = 0 in 𝔸^n × C_aff is smooth at j(η_D). Further, W^τ → ℙ^1_t is smooth at the generic point of its generic fibre, and φ_1 is nonconstant. So Y^0 = U_f ×_{ℙ^1} W^τ is smooth at ι^0(generic point of X_D). There V_f coincides with Y^0.

(c) By (b), r^{-1} ∘ ι^0 is defined on a dense open subset of X_D. X_D is smooth (Lemma 3.2(b)) and X_f is proper, so by the valuative criterion this rational map extends over every codimension-one point. Its indeterminacy locus I therefore has codimension ≥ 2.

(d) F_∞ is a divisor in X_D, and I has codimension ≥ 2. ∎

## 5. No Brauer–Manin, étale Brauer–Manin or descent obstruction

Fix, for every place v, a point z_v ∈ F_∞(K_v) ∖ I. This is possible because F_∞ ≅ V is smooth with V(K_v) ≠ ∅, so V(K_v) is Zariski dense in V, and I ∩ F_∞ is a proper closed subset (Lemma 4.1(d)). X_f is projective, so ι(z) := (ι(z_v))_v lies in X_f(A_K).

**Theorem 5.1.** Let f be nonconstant with no zero in K^n. Then:
(i) ι(z) ∈ X_f(A_K)^{Br};
(ii) ι(z) ∈ X_f(A_K)^{et,Br}, and hence X_f(A_K)^{desc} ≠ ∅ by (DS).

*Proof.* (i) Let α ∈ Br X_f. Then ι^*α ∈ Br(X_D ∖ I) = Br X_D by (Pur), and so ι^*α = π^*β for some β ∈ Br D (Lemma 3.2(c)). On the fibre F_∞ the class π^*β is the constant class β(Q_∞) ∈ Br K. Hence

  Σ_v inv_v α(ι(z_v)) = Σ_v inv_v (ι^*α)(z_v) = Σ_v inv_v β(Q_∞) = 0

by reciprocity.

(ii) Let G be a finite étale K-group scheme and Y → X_f a right G-torsor. Its pullback ι^*Y → X_D ∖ I extends to a G-torsor over X_D by (Pur), and by Lemma 3.2(c) it is X_D ×_D D′ for a G-torsor h: D′ → D.

Choose σ ∈ H^1(K, G) such that D′^σ has a K-point d′ above Q_∞; twisting by the class of the fibre h^{-1}(Q_∞) does this. Let E be the connected component of D′^σ through d′. E is smooth, proper and connected, and has a K-point, so it is a nice curve. γ_E := γ ∘ h^σ|_E is dominant and étale above F, because h^σ is finite étale. By (P10), Br E ≅ Br X_E for X_E := X_D ×_D E, since X_E has adelic points on its fibre over d′, which is ≅ V.

The tautological map X_E ∖ I_E → ι^*(Y^σ) → Y^σ lifts ι, where I_E is the preimage of I. On the fibre over d′, the map X_E → X_D is the identity of F_∞, so z lifts to z_E ∈ X_{E,d′}(A_K) avoiding I_E. Now apply the argument of (i) to Y^σ and E in place of X_f and D. For α′ ∈ Br Y^σ, the pullback to X_E is π^*β′ with β′ ∈ Br E, and it is constant on the fibre over d′. So the image of z_E lies in Y^σ(A_K)^{Br}, and it maps to ι(z) in X_f.

Thus ι(z) ∈ ∪_σ f^σ(Y^σ(A_K)^{Br}) for every (G, Y), which is the definition of the étale Brauer–Manin set. ∎

Note that the adelic point ι(z) is chosen once, independently of α and of (G, Y). The indeterminacy locus I_E restricted to the fibre over d′ equals I ∩ F_∞.

## 6. Complexity

**Theorem 6.1.** For every number field K and every d ≥ n_K + 2:
(a) BMS, restricted to nice d-folds, is many-one Σ⁰₁-complete;
(b) the nice d-folds that violate the Hasse principle with nonempty Brauer–Manin set form a Π⁰₁-complete set;
(c) ETBS and DESCS are many-one Σ⁰₁-hard on nice d-folds, and the étale-Brauer-insufficient and descent-insufficient Hasse failures form Π⁰₁-hard sets.

For ℚ this holds for every d ≥ 29 unconditionally, and for every d ≥ 24 under the premises of the 3k+8 selector.

*Proof.*
- Reduction: map a nonconstant f in n_K unknowns to X_f × ℙ^{d − n_K − 2}, and map a constant f to a fixed nice d-fold with or without a K-point, according to whether f = 0.
- Br(X × ℙ^r) = pr^*Br X, and finite étale covers of X × ℙ^r come from X. So Theorem 5.1 passes to the product.
- By Proposition 2.1 and Theorem 5.1: if f has a zero, then X_f(K) ≠ ∅ and BMS holds; if not, then X_f(K) = ∅ ≠ X_f(A_K)^{Br}, so BMS fails. The same holds for ETBS and DESCS.
- Σ⁰₁-membership of BMS is 22427, Proposition 6.1 (compactness, Azumaya representability, decidability of the completions).
- (b) is the complement of (a) within the decidable set of nice d-folds.
- The ℚ values are n_ℚ + 2. ∎

**Corollary 6.2.** In every dimension d ≥ n_K + 2 there is a non-c.e. family of nice K-varieties violating the Hasse principle whose failure is explained by none of the Brauer–Manin, étale Brauer–Manin and descent obstructions. Each member contains a copy of Poonen's Hasse-failing Châtelet surface whose adelic points survive all three obstructions.

## 7. Remarks

1. **What is new.** In 22427 the Poonen curve was the genus-2 gadget C itself, mapped into the base through an extra unit coordinate w and a reserved class u = 1. That coordinate cost one dimension. Here the Poonen curve is the section of U_f by a K-line in the x-variables. Its only possible K-point, when f has no zero, is the unique place at infinity. That place is the same one-place-at-infinity phenomenon that gives U_f its geometric integrality in 0f7a, now used a second time. No w-coordinate is needed.
2. **Indeterminacy.** Unlike 22427, the special fibre F_∞ lies over the boundary of Ū_f, where V_f may be singular. So ι is only a rational map. Purity in codimension 2 and the Zariski density of V(K_v) let us avoid the indeterminacy locus.
3. **Every pointless instance survives every known obstruction.** The instances X_f with f zero-free are exactly the pointless ones in the image of the reduction, and all of them have nonempty descent sets. So the Π⁰₁-completeness in Theorem 6.1(b) is witnessed inside the class of varieties for which the descent obstruction is empty.

## 8. Open questions

1. Dimension n_K + 1, for rational points and the Hasse principle as well as for this statement. A Poonen fibration with one-dimensional fibres is needed. Genus-zero fibres are ruled out in the companion package GenusZeroFibrationsCannotReplacePoonensChateletBundleOverAnyNumberField.
2. Σ⁰₁-membership of ETBS and DESCS.
3. Smooth complete intersections. These have no nonconstant map to a curve of positive genus, so this method cannot reach them.

## References

L. Alpöge et al. (Dec 2026, confirmed), statements 14–16. M. Bhargava, A. Burungale, arXiv 2611.16130, 2612.08971. B. Poonen, JEMS 11 (2009) 529–543; Annals 171 (2010) 2157–2169. J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer, J. reine angew. Math. 373, 374 (1987). C. Demarche, Algebra Number Theory 3 (2009). A. Skorobogatov, Math. Ann. 344 (2009). K. Česnavičius, Purity for the Brauer group, Duke Math. J. 168 (2019). Companion packages: SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, BrauerManinSufficiencyForTheHassePrincipleIsManyOneCompleteOverEveryNumberField, SmoothProjectiveRationalPointsAndTheHassePrincipleAreManyOneCompleteInBoundedDimensionOverEveryNumberField.
