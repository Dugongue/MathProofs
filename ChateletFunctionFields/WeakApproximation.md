# Weak approximation for Châtelet surfaces over global function fields, and related questions (fourth pass)

> **Correction (fifth pass).** §B.3 states an "iff" that is wrong: it requires the twist class to be geometric, which is forced only when the base curve B has an F_q-point; a constant class over a pointless curve also gives candidates. The direction actually used, (L) + (N) ⇒ Hasse failure, holds. The corrected, group-free statement is in [NonInvariance.md](NonInvariance.md) §B.

Informal mathematics only; nothing machine-checked. Status labels as in ResolutionFallout/README.md. No result here uses the Resolution project.

## Results table

| Result | Status | Section |
|---|---|---|
| CTSSD in full for Châtelet surfaces over global function fields of odd characteristic: X(k) is dense in X(A_k)^{Br}. Brauer–Manin is the only obstruction to the Hasse principle and to weak approximation. Closes third-pass Open 4. | PROVED given Tian 2017 Thm 1.1(3), 1.2 | §A |
| WA holds unconditionally (Br X = Br k) for P an irreducible quartic, an irreducible cubic, or linear × irreducible cubic. This is the input Liang 1805.08851 Prop 3.3 lacks over function fields. | PROVED given Tian | §A.4 |
| Isotrivial free twists: X_α(k) ≠ ∅ ⟺ some h: B → X_0/G has h*[X_0] = α. Local solubility is characterized exactly. | PROVED | §B.1 |
| Over F_q(t) (B = P¹), free abelian isotrivial twists of smooth proper F_q-varieties satisfy the Hasse principle. | PROVED | §B.2 |
| Isotrivial device for a smooth-hypersurface Hasse failure over F_q(B), g(B) ≥ 1: reduced to a curve-avoidance statement in Y_0 = X_0/G. | OPEN (sharp reduction) | §B.3 |
| Monomial diagonal twists Σ t^{e_i}x_i^d: satisfy the Hasse principle (degree argument). | KILLED as device | §C.1 |
| (S-sm) through resolution over k^{1/p^e} and Frobenius transport | KILLED (regress) | §C.2 |
| G3 (Szpiro/Kim effectivity) through Rössler 1909.00422 | not closed; CONDITIONAL partial | §C.3 |
| Manin Conj 7.2 analogues over F_q[t] and global function fields | already PROVED (ManinExtensions §1; manin-ext rings.md Thm F); nothing new | §D |
| Weak BSD over function fields; (RC-red) over Q_p^nr | no new result; exchange notes | §D |

Literature, new in the literature cited below:
- 1805.08851.pdf (222,283 B): Y. Liang, *Non-invariance of weak approximation properties under extension of the ground field*. §5.2, lines 784–801, says the function-field analogue of CTSSD Thm 8.11 (Brauer–Manin is the only obstruction to WA for Châtelet surfaces) "is not clear" over odd-characteristic global function fields.
- 1905.02795.pdf (852,407 B): Kebekus–Pereira–Smeets, a simply connected fourfold over a global function field beyond étale-BM. Their construction is fibration-based, so it does not give a hypersurface.

Re-used: Tian 1505.06548 (Thm 1.1 and 1.2 at lines 89–131); Rössler 1909.00422 ().

---

## A. Brauer–Manin is the only obstruction to HP and WA for Châtelet surfaces over global function fields, char > 2

**Theorem ChateletFunctionFields/WeakApproximation.md-A.** Let k be a global function field of characteristic p > 2. Let a ∈ k^*, and let P ∈ k[x] be separable of degree 3 or 4. Let X be the smooth projective Châtelet surface y² − az² = P(x). Then X(k) is dense in X(A_k)^{Br X}, for the product topology on X(A_k) = Π_v X(k_v).

More precisely, X(k) is dense in the set X(A_k)^{𝒜} of adelic points orthogonal to the finitely many classes A_J = (a, Π_{i∈J} p_i) with Σ_{i∈J} deg p_i even (notation of ChateletFunctionFields/BrauerManin.md §A). By reciprocity and local constancy, the closure of X(k) is contained in X(A)^{Br} ⊆ X(A)^{𝒜}. So all three sets coincide.

Prior art: Liang (arXiv:1805.08851, lines 794–801) states this as unclear. Tian (intro) says nobody has written down the CTSSD transfer. ChateletFunctionFields/BrauerManin.md left weak approximation open: its Open 1 and the third-pass Open 4.

**Why the third-pass obstruction disappears.** ChateletFunctionFields/BrauerManin.md reduced WA to the Colliot-Thélène–Sansuc descent identity X(A)^{Br_vert} = ∪_ρ φ_ρ(Y_ρ(A)) in characteristic p. That identity is not needed here. With ρ fixed, the missing freedom on the conic coordinate comes from two sources:
- a local norm-one torus whose image is open, by local class field theory;
- a global norm-one element of K = k(√a), using weak approximation on the k-rational torus R¹_{K/k}G_m.

### A.0 Set-up

- If a ∈ k^{*2}, then X is k-rational: put u = y + √a z, so that y − √a z = P(x)/u. Smooth proper k-rational varieties satisfy WA, and Br X = Br k. Done.
- Otherwise put K = k(√a) and keep the notation of ChateletFunctionFields/BrauerManin.md §A.0–A.1:
  - deg P = 4 after a k-rational coordinate change;
  - P = c Π p_i, A = k[x]/(P) = Π L_i, θ the class of x;
  - A_K = A ⊗_k K = Π M_i;
  - for ρ ∈ A^*, Y_ρ ⊂ P(A_K) ≅ P⁷ is defined by ρN_{A_K/A}(ξ) ∈ k + kθ, and on Y_ρ we write ρN(ξ) = λ(ξ) − μ(ξ)θ.
- If c N_{A/k}(ρ) = N_{K/k}(η₀), the descent map is φ_{ρ,η₀}(ξ) = (x = λ/μ, y + √a z = η₀ N_{A_K/K}(ξ)/μ²) (ChateletFunctionFields/BrauerManin.md A.2).
- Let Y_ρ° be the open set {μ ≠ 0, N_{A_K/A}(ξ) invertible}. By ChateletFunctionFields/BrauerManin.md (A.1), Y_ρ° is contained in the smooth locus. φ_{ρ,η₀} is a morphism from Y_ρ° to the affine chart X_0 := {y² − az² = P(x), P(x) ≠ 0} of X. Hence it is v-adically continuous on Y_ρ°(k_v).
- Let X_0* ⊂ X_0 be the dense open set where P(x) ≠ 0. X(k_v) is a 2-dimensional v-adic manifold and X ∖ X_0* is a curve, so X_0*(k_v) is dense in X(k_v).

Fix (P_v)_v ∈ X(A)^{𝒜}, a finite set S of places, and open neighbourhoods W_v ∋ P_v for v ∈ S. We must find a point of X(k) in Π_{v∈S} W_v.

### A.1 Step 1: a ρ, an η₀ and local points on Y_ρ mapping exactly to the P_v

- For v ∈ S, move P_v inside W_v to a point P′_v ∈ X_0*(k_v). This changes no A_J(P_v): the A_J are locally constant, and there are finitely many. So the new adelic point (P′_v for v ∈ S, P_v elsewhere) is still orthogonal to all A_J.
- Write P′_v = (x_v, η_v) with η_v := (y + √a z)(P′_v) ∈ K_v^* := (K ⊗ k_v)^*. Then N_{K/k}(η_v) = P(x_v).
- Run ChateletFunctionFields/BrauerManin.md Lemma A.3′ with S₀ ⊇ S. For v ∈ S it uses exactly these x_v; this is allowed, because A.3′ takes any x_v with P(x_v) ≠ 0 coming from the adelic point at the places of S₀.
- It produces ρ ∈ A^* with c N_{A/k}(ρ) = N_{K/k}(η₀) for some η₀ ∈ K^*. It also produces, for every v, μ_v ∈ k_v^* and ξ_v ∈ Y_ρ(k_v) with N_{A_K/A}(ξ_v) = μ_v ρ^{−1}(x_v − θ), which is invertible.
- Then λ(ξ_v) − μ(ξ_v)θ = μ_v x_v − μ_v θ, so μ(ξ_v) = μ_v ≠ 0 and ξ_v ∈ Y_ρ°(k_v). Moreover φ_{ρ,η₀}(ξ_v) = (x_v, η′_v) with η′_v := η₀ N_{A_K/K}(ξ_v)/μ_v².
- Since N_{K/k}(η′_v) = P(x_v) = N_{K/k}(η_v), the ratio δ_v := η_v/η′_v lies in K_v^1 := ker(N_{K_v/k_v}).

*The local torus.* Let T¹ := ker(N_{A_K/A}: R_{A_K/k}G_m → R_{A/k}G_m). For τ ∈ T¹(k_v), ξ_vτ is still on Y_ρ with the same λ, μ, so it lies in Y_ρ°(k_v). Its image is (x_v, η′_v · N_{A_K/K}(τ)). Note N_{K/k}N_{A_K/K}(τ) = N_{A/k}N_{A_K/A}(τ) = 1.

**Lemma A.1.** Let H_v := N_{A_K/K}(T¹(k_v)) ⊆ K_v^1. Then H_v is an open subgroup of K_v^1.

*Proof.*
- Let σ = id_A ⊗ (conjugation of K/k) on A_K ⊗ k_v. It is a ring automorphism, semilinear over K_v with respect to conjugation. So N_{A_K/K}(σm) is the conjugate of N_{A_K/K}(m).
- For m ∈ (A_K ⊗ k_v)^*, τ := m/σ(m) satisfies N_{A_K/A}(τ) = N(m)/N(σm) = 1, because σ is trivial on A ⊗ k_v. Hence τ ∈ T¹(k_v), and N_{A_K/K}(τ) = h(N_{A_K/K}(m)) with h(κ) := κ/κ̄.
- Take m supported on a single factor M_{i,w} := L_{i,w} ⊗_{k_v} K_v, with the other coordinates equal to 1. Then N_{A_K/K}(m) runs through the norm group N_{M_{i,w}/K_v}(M_{i,w}^*).
- M_{i,w} is a finite étale K_v-algebra, because P is separable. Its norm group contains the norm group of one field factor. That is open of finite index in K_v^* by local class field theory, which holds for local fields of characteristic p.
- h: K_v^* → K_v^1 is a continuous surjective homomorphism (Hilbert 90; this also covers K_v ≅ k_v × k_v) of σ-compact locally compact groups, so it is open.
- Hence H_v contains an open subgroup of K_v^1, so H_v is open. ∎

*The global correction.* The k-torus R¹_{K/k}G_m is the affine conic u² − aw² = 1. It has the k-point (1, 0) and is an open subset of a smooth conic with a rational point, so it is k-rational, and its k-points satisfy WA. Hence K^1 is dense in Π_{v∈S} K_v^1. Since each δ_v H_v is open, there is γ ∈ K^1 with γ ∈ δ_v H_v for all v ∈ S.
- Replace η₀ by η₀γ. This is still a valid choice, because N_{K/k}(γ) = 1.
- For v ∈ S, choose τ_v ∈ T¹(k_v) with N_{A_K/K}(τ_v) = γ^{−1}δ_v, and replace ξ_v by ξ_vτ_v.
- Then φ_{ρ,η₀γ}(ξ_v) = (x_v, η′_v γ γ^{−1}δ_v) = (x_v, η_v) = P′_v for every v ∈ S.

Put φ := φ_{ρ,η₀γ}. By continuity choose open U_v ∋ ξ_v in Y_ρ°(k_v) with φ(U_v) ⊆ W_v.

### A.2 Step 2: a smooth rational point of Y_ρ in Π_{v∈S} U_v

Rerun ResolutionFallout/ChateletAndRationalPoints.md Lemma A.4 for Y := Y_ρ, with two changes.
- Enlarge S₂ to contain S.
- In step (4), for v ∈ S, take P_v := ξ′_v, a point of U_v ∖ (Γ ∪ closure of B_Γ). It exists because U_v is a nonempty open subset of the v-adic manifold Y^{sm}(k_v), and a proper Zariski-closed subset has empty interior there.

By step (2)(c) of that proof, π is smooth at ξ′_v. The v-adic implicit function theorem then gives an open N_v ∋ π(ξ′_v) in P²(k_v) such that Z_s(k_v) ∩ U_v ≠ ∅ for every s ∈ N_v.

Step (5) of A.4 is unchanged: weak approximation on P² gives s ∈ P²(k) ∩ Π_{v∈S₂} N_v with s ∉ C. Then Z := Λ_s ∩ Y_ρ is a smooth complete intersection of two quadrics in Λ_s ≅ P⁵_k. It is everywhere locally soluble by steps (3) and (4), and Z(k_v) ∩ U_v ≠ ∅ for v ∈ S.

- Tian Thm 1.1(3) (arXiv:1505.06548, lines 89–102) gives Z(k) ≠ ∅.
- Tian Thm 1.2 (lines 127–129: smooth complete intersections of two quadrics in P^n, n ≥ 5, over global function fields of odd characteristic satisfy weak approximation) then gives z ∈ Z(k) ∩ Π_{v∈S} U_v.
- z is a smooth point of Y_ρ: otherwise dim T_zZ ≥ 6 + 5 − 7 = 4 > 3 (ResolutionFallout/ChateletAndRationalPoints.md A.5).
- z ∈ U_v ⊆ Y_ρ°(k_v), so φ is defined at z, and φ(z) ∈ X(k) ∩ Π_{v∈S} W_v. ∎

### A.3 What is used

- Used:
  - ChateletFunctionFields/BrauerManin.md Lemma A.3′ and (A.1)–(A.4); ResolutionFallout/ChateletAndRationalPoints.md Lemmas A.1, A.2, A.4 (all re-read; A.4 is extended only in step (4));
  - local class field theory (openness of norm groups of separable extensions);
  - Hilbert 90; WA for P² and for a rational conic; the v-adic implicit function theorem;
  - Tian Thm 1.1(3) and Thm 1.2, as published black boxes.
- p ≠ 2 is used for the Hilbert symbols in A.3′ and for Tian.
- Not used: resolution, the CT–Sansuc descent identity, universal torsors, Poitou–Tate.

**Kill-first record.**
- (i) "The image H_v could fail to be open in characteristic p." This would happen for inseparable norm maps, e.g. x ↦ x^p. It fails here because every M_{i,w}/K_v is étale.
- (ii) "Changing η₀ might destroy local solubility of Y_ρ." It does not: Y_ρ depends only on ρ, and η₀ enters only through φ.
- (iii) "v₁ ∈ S, where μ_{v₁} ≠ 1." Harmless: x = λ/μ is unchanged.
- (iv) "Places where a ∈ k_v^{*2}." Covered: K_v = k_v × k_v, and Lemma A.1 holds verbatim.

### A.4 Corollaries

- **(a)** If P is an irreducible quartic, an irreducible cubic, or a linear factor times an irreducible cubic, then every admissible A_J is constant (ChateletFunctionFields/BrauerManin.md Cor A′). So X(k) is dense in X(A_k): X satisfies HP and WA.
  - This is exactly the input of Liang's Prop 3.3 (arXiv:1805.08851, lines 255–268, citing CTSSD Thm 8.11). There P = b(x⁴ + 2cx² + d) is irreducible.
  - Liang's Theorem 1.2 (a threefold with WA-with-BM over K that fails it over a quadratic L) over odd-characteristic global function fields now needs only:
    - (1) an analogue of his Theorem 3.1, which uses explicit choices of places (number-field Lemma 2.3, places above 2);
    - (2) Conjecture 4.3 for one curve, which Poonen–Voloch prove over function fields for many curves (Liang lines 786–792).
  - OPEN, not attempted.
- **(b)** In Poonen-type devices over k, the fibres now satisfy WA with Brauer–Manin, not just HP. This supplies the function-field analogue of every number-field argument that cites CTSSD Thm 8.11 for Châtelet fibres.
- **(c)** Consequences (decidability notes): X(A)^{Br} = closure of X(k) for a whole class of rational surfaces over F_q(t), with an explicit finite Brauer group. Over F_q(t), every Châtelet surface has a decidable rational-point problem and a decidable WA problem:
  - compute the A_J;
  - decide local solubility (ResolutionFallout/ChateletAndRationalPoints.md D);
  - decide orthogonality; that is a finite computation, since all but finitely many v contribute trivially (ChateletFunctionFields/BrauerManin.md A.3′(ii)).
  - PROVED given Tian.

---

## B. Isotrivial smooth hypersurfaces over F_q(B): the device for a Hasse failure beyond étale-BM

Set-up:
- B is a smooth projective geometrically connected curve over F_q, and k = F_q(B).
- X_0 is a smooth projective geometrically integral F_q-variety.
- G is a finite abelian group, acting freely on X_0 by F_q-automorphisms. So Y_0 := X_0/G is smooth projective and X_0 → Y_0 is a G-torsor.
- For α ∈ H^1(k, G), X_α denotes the twist of X_0 ⊗ k by α. It carries the G-torsor X_α → Y_0 ⊗ k, the twist of X_0 → Y_0 by α.

If G acts linearly on P^N preserving X_0 ⊂ P^N, and the action lifts to GL_{N+1}, then H^1(k, GL_{N+1}) = 0 makes X_α again a smooth hypersurface in P^N_k. This is why the device is relevant to the hypersurface question.

### B.1 Reduction lemma — PROVED

For y ∈ Y_0(F), F ⊇ k, write [y] ∈ H^1(F, G) for the class of the fibre of X_0 → Y_0 over y.
- (i) X_α(k) ≠ ∅ ⟺ there is a morphism h: B → Y_0 over F_q with h*[X_0] = α in H^1(B, G) ⊆ H^1(k, G).
- (ii) X_α(k_v) ≠ ∅ ⟺ α is unramified at v and there is y ∈ Y_0(F_v) with [y] = α(Frob_v).

*Proof.*
- The fibre of X_α → Y_0 ⊗ k over y ∈ Y_0(F) is the twist of the G-torsor over y by α. A G-torsor has an F-point iff its class is 0, and the twisted class is [y] − α (G abelian). So X_α(F) ≠ ∅ ⟺ there is y ∈ Y_0(F) with [y] = α_F.
- (i) A point y ∈ Y_0(k) = Y_0(F_q(B)) extends to a morphism h: B → Y_0, since B is a regular curve and Y_0 is proper. Its class [y] is the restriction of h*[X_0] ∈ H^1_ét(B, G). Since H^1(B, G) → H^1(k, G) is injective (B is normal), [y] = α means h*[X_0] = α.
- (ii) Y_0(k_v) = Y_0(O_v) by properness. The class of an O_v-point lies in H^1(O_v, G) = H^1(F_v, G), the unramified classes. So a k_v-point needs α unramified at v.
- Then [y] = α_v as unramified classes iff the reductions agree in H^1(F_v, G) = G, i.e. the class at the reduced point equals α(Frob_v).
- Conversely, an F_v-point ȳ with the right class lifts to y ∈ Y_0(O_v) by Hensel, since Y_0 is smooth, and [y] = [ȳ]. ∎

### B.2 Genus 0: the Hasse principle holds — PROVED

**Proposition.** If B = P¹, i.e. k = F_q(t), then X_α(A_k) ≠ ∅ implies X_α(k) ≠ ∅.

*Proof.*
- By B.1(ii), α is unramified everywhere, so α ∈ H^1_ét(P¹_{F_q}, G).
- P¹_{F̄_q} is simply connected in every characteristic. Hochschild–Serre then gives H^1(P¹_{F_q}, G) = H^1(F_q, G). So α = γ is constant, and X_α = X′_0 ⊗ k, where X′_0 is the F_q-form of X_0 twisted by γ.
- Take v of degree 1. X′_0(F_q((π))) ≠ ∅ implies X′_0(F_q) ≠ ∅ by properness and reduction, and X′_0(F_q) ⊆ X_α(k). ∎

### B.3 Genus ≥ 1: what a Hasse failure would need — OPEN, sharp reduction

By B.1, X_α is a counterexample to the Hasse principle iff:
- (L) α ∈ H^1(B, G) is geometric (not in H^1(F_q, G)), and every closed point v ∈ B has some y ∈ Y_0(F_v) with [y] = α(Frob_v). For deg v large this follows from Lang–Weil applied to the twists of X_0 → Y_0, which are geometrically irreducible varieties. So (L) is a finite check.
- (N) No F_q-morphism h: B → Y_0 satisfies h*[X_0] = α.

If X_α is a smooth hypersurface of dimension ≥ 3, it is geometrically simply connected (SGA 2) with Pic X̄ = Z·H. So the étale and algebraic Brauer–Manin conditions are vacuous. The transcendental prime-to-p Brauer group vanishes by Lefschetz. Hence (L) + (N) would give a smooth hypersurface over a global function field with X(A)^{ét,Br′} = X(A) ≠ ∅ = X(k), where ′ means prime-to-p. The p-part, Br(X̄)[p^∞] = 0, is standard for smooth hypersurfaces of dimension ≥ 3 but not checked here.

This is the function-field form of the open hypersurface-étale-BM question.

*Why (N) is out of reach (kill of the device as a proof method).*
- Maps B → Y_0 that factor through rational curves pull back to constant classes. So (N) is a statement about curves of geometric genus ≥ g(B) in Y_0 whose G-cover is connected.
- For g(B) = 1 it says: X_0 contains no curve of geometric genus 1 that is G-stable with G acting by translations on its normalization.
- No method classifies low-genus curves on a hypersurface over F̄_q. Even the existence of rational curves on hypersurfaces of general type over F̄_q is open.
- Frobenius gives no lever. If one h exists, then h∘F^n are infinitely many more, all with the same class, because F* acts trivially on H^1_ét.
- Ample-cotangent finiteness (Kim, Martin-Deschamps) does not apply: hypersurfaces never have ample Ω¹.

*Consequences.*
- The isotrivial device converts "smooth hypersurface beyond étale-BM over F_q(B)" into the curve-avoidance statement (N) on a fixed F_q-variety. Over F_q(t) it is dead, by B.2.
- Any future result of the form "Y_0 has no curves of geometric genus ≤ g with connected G-cover" (for example a char-p Clemens–Voisin, or orbifold Mordell in the style of KPS 1905.02795) gives a smooth hypersurface counterexample over F_q(B) at once.

---

## C. Kills and partial items

### C.1 Monomial diagonal twists satisfy HP — KILLED as a device

Let X: Σ_i t^{e_i} x_i^d = 0 over F_q(t), with p ∤ d and 0 ≤ e_i < d. For j ∈ Z/d, let f_j := Σ_{e_i = j} x_i^d over F_q.

- *Global ⟸ local at t = 0.* Suppose X(k_{(t)}) ≠ ∅. Scale a point to be primitive in F_q[[t]]. Let m be the least t-adic valuation of a term t^{e_i}x_i^d. The terms of valuation m all have e_i ≡ m mod d, so they share one class j. Their leading coefficients give a nontrivial zero of f_j over F_q. A zero of f_j over F_q is a k-point of X (set the other variables to 0).
- *Local ⟸ global.* Trivial.

So X satisfies HP. (The point at infinity gives the same conclusion with the leading-degree argument.)

### C.2 (S-sm) through resolution over k_e = k^{1/p^e} and Frobenius transport — KILLED

- One would resolve Poonen's Y₀ over the perfect closure, descend to some k_e (mod res), and transport to k by the field isomorphism k_e ≅ k.
- The transported smooth projective variety has k-points in bijection with k_e-points of Y₀^{sm}, not k-points.
- Repeating the construction for U′ := U ⊗_{k,ψ} k_e only moves the problem one level up (a regress).
- The obstruction is intrinsic: regular proper models over imperfect k need not be smooth (ChateletFunctionFields/BrauerManin.md C).
- Recorded so that nobody retries the transport.
- What is PROVED, from ResolutionFallout/ChateletAndRationalPoints.md B(i): undecidability holds for *smooth quasi-projective* geometrically integral k-varieties, namely Y₀^{sm}, which is computable by the Jacobian criterion with the p-basis {t}. The gap to (S-sm) is exactly a smooth compactification.

### C.3 G3 through Rössler (1909.00422) — not closed

- Rössler Thm 1.1 / Cor 1.2 bound the purely inseparable points of a non-isotrivial smooth curve that are not K-points.
- For a smooth non-isotrivial D over k_e with Kodaira–Spencer class 0, write D = D_0^{(p^m)} with KS(D_0) ≠ 0. Then D(k_e) ≅ D_0(k_e^{1/p^m}) = D_0(k_e) ⊔ (inseparable points).
  - Buium–Voloch bounds the first part.
  - Rössler Cor 1.2 shows the second part is empty when the Jacobian has semiabelian reduction over the base and p > max{2g − 2, g²(2g_B − 2) + gN}.
- So G3 closes in that range: CONDITIONAL on semistability over k_e itself. In Poonen's construction semistability needs a base extension, which raises g_B uncontrollably, so the condition cannot be arranged.
- Status of ChateletFunctionFields/BrauerManin.md B.4 unchanged: complete modulo Szpiro 1981 / Kim 1997, whose primary texts are still not obtained. Kim: MRL 4 (1997) no. 5, 663–666, DOI 10.4310/MRL.1997.v4.n5.a4. Not on arXiv; not fetched.

---

## D. Lane items with no new result (exchange notes)

- **Manin 7.2 over F_q[t] and global function fields.** Already a theorem: ManinExtensions §1 (finite-type dichotomy via Koymans–Pagano) and an earlier ring-by-ring table of ours (Thm F, Cor F1) (global function fields, unconditional). FALSE over the completions mod res (ResolutionFallout/Decidability.md Thm 7.2(c)). Nothing further is unlocked by semistable reduction.
- **Weak BSD over function fields.**
  - rank ≤ ord_{s=1} unconditionally (Tate).
  - Equality ⟺ Ш[ℓ^∞] finite, for any ℓ, p included (Kato–Trihan, no models needed).
  - For every abelian variety A, BSD reduces (Poincaré reducibility plus a quotient of a Jacobian) to Tate's conjecture for divisors on a fibred *surface*, where resolution has been known since Abhyankar and Lipman.
  - So char-p resolution in higher dimension unlocks no new BSD case. KILLED as a route.
- **(RC-red) over Q_p^nr (Open 6).** No progress.
  - MMP over the characteristic-0 field Q_p^nr reduces to terminal Q-factorial Fano threefolds of K-Picard rank 1.
  - Smooth ones that are complete intersections have points by C₁ and Lang–Nagata.
  - The singular terminal ones are unclassified, as ChateletFunctionFields/BrauerManin.md D.K3 already says.
  - The Resolution project does not touch this (it supplies no mixed-characteristic MMP).
- **Fibre-dependent Brauer obstruction on pencil fibres (the hypersurface folder's opening), over F_q(t).**
  - Any pencil of hyperplane sections of V ⊂ P⁴ has its base curve C = V ∩ Π inside every fibre. A Hasse failure needs C(k) = ∅ and all fibres pointless at once.
  - Harpaz–Wittenberg's fixed-B exclusion is a number-field statement. Over F_q(t) its analogue is untested.
  - Not attempted; still OPEN.

---

## Open

1. **Liang over function fields.** Use §A.4(a) plus Poonen–Voloch to get a threefold over an odd-characteristic global function field with WA-with-BM over k that fails over a quadratic L. Needs a function-field version of Liang's Theorem 3.1 (explicit places).
2. **(N) for some (X_0, G, B, α), g(B) ≥ 1.** This would give a smooth hypersurface over F_q(B) beyond étale-BM (§B.3).
3. **(S-sm) over F_q(t).** Equivalent in the Poonen family to smooth compactifications of Y₀^{sm} whose boundary has no k-points.
4. **G3 / primary texts of Szpiro 1981 and Kim 1997**, or semistability over the base field in Poonen's curves.
5. **(RC-red) over Q_p^nr, dimension ≥ 3.**
6. **Del Pezzo quartics with a conic bundle structure and non-constant a(x) over k.** The §A template (fixed ρ, torus correction, Tian) should give HP + WA once the descent variety is written down.

## Files

- our working notes
- our working notes
- the literature cited below (1805.08851, 1905.02795)
