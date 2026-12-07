# Inverting L, completion and derived equivalence

2026-12-06. These are informal written proofs and have not been audited.
Setup, as in GrothendieckRingNotReduced/Proof.md:
- A is a complex abelian 6-fold with End(A) = O, a maximal order in the quaternion algebra B ramified at {11, ∞}.
- I is a non-principal right O-ideal, and A_I = I ⊗_O A.
- x = [A_I] − [A], with x² = 0 and x ≠ 0.

- Efimov 1707.08997
- Kuznetsov–Shinder 1612.07193
- Ito–Miura–Okawa–Ueda 1612.08497 (IMOU-ab) and 1606.04210 (IMOU-G2)
- Borisov 1412.6194
- Orlov alg-geom/9712017

## Headlines (ranked)

1. **PROVED. D^b(A_I) ≇ D^b(A).** A stronger statement holds. Let A₁, A₂ be complex abelian varieties with End⁰ = B, B a definite quaternion algebra over Q, and End(A_i) a maximal order. If D^b(A₁) ≅ D^b(A₂), then End(A₁) ≅ End(A₂) (the two orders are conjugate in B). For our pair, End(A_I) = O_l(I) is the other type of maximal order, since the type number of B_{11,∞} is 2. (§2)
   - The proof also shows that **A × Â ≅ A_I × Â_I as abelian varieties, but no isometric isomorphism exists.** So Orlov's coarse necessary condition holds and his isometry condition fails. (§2.5)
2. **PROVED. The nilradical of K₀(Var_C) meets Ann(L).** There is y ≠ 0 with y² = 0 and L·y = 0. Concretely, y = L^j·x·([X_W] − [Y_W])(L² − 1)(L − 1) for some j ∈ {0, …, 6}, where (X_W, Y_W) is Borisov's pair. With the IMOU G₂ pair (X, Y), y = x·([X] − [Y]) is killed by L outright; that version assumes h^{1,0}(X) = h^{1,0}(Y) = 0. (§4)
3. **PROVED (dichotomy).** One of the following holds:
   - (i) x·Lⁿ ≠ 0 for every n, so K₀(Var_C)[L⁻¹] is non-reduced;
   - (ii) A_I and A are L-equivalent abelian 6-folds that are not D-equivalent and have non-isomorphic endomorphism rings. That would be the first counterexample to "L-equivalence preserves the Albanese up to isomorphism", and to "L-equivalence implies D-equivalence" for abelian varieties.

   In case (ii), x·L^{n−1} (with n minimal) is another nonzero square-zero element killed by L. (§1.4)
4. **PROVED.** L-equivalence preserves the Albanese up to genus. If X and Y are L-equivalent smooth projective varieties, then Alb Y ≅ J ⊗_R Alb X, where R = End(Alb X) and J is a locally free, stably free rank-1 R-module. So Alb X ≅ Alb Y whenever R has cancellation, for example R hereditary and satisfying the Eichler condition. Our pair is exactly the first case outside that regime. (§1.3)
5. **KILLED as detectors of x in K₀[L⁻¹], in the completion, or in K₀(Stacks).** (§1.1, §1.2, §3)
   - Every realization-type invariant: Efimov's Hdg_Z; Ekedahl's Pic_C, Pic′ and NS^k; Gillet–Soulé Chow motives with Q-coefficients; the E-polynomial; point counts.
   - Every stable-birational, Burnside or motivic-volume invariant, because these force L ↦ 0.
   - Any stable-birational invariant on gr of the dimension filtration, killed by Borisov's relation.
   - Any global "Albanese measure" on K₀[L⁻¹], killed by the P¹ relation.
6. **OPEN, reduced to three sharp statements.** (§1.5, §3)
   - (R-Chow) [h_Z(A_I)] ≠ [h_Z(A)] in K₀(Chow(C)_Z).
   - (R-dg) [D^b(A_I)] ≠ [D^b(A)] in K₀(dgcat).
   - (L-Alb) L-equivalent smooth projective varieties have isomorphic Albanese varieties.

   Each of these implies x·Lⁿ ≠ 0 for all n. A fourth statement, (AlbGr) (§3.2), implies that x survives in the completion, hence in K₀(Stacks) and in K₀[L⁻¹]. The integral Chow motive is the one realization not killed by the Lemma 5/λ-ring argument, because h_Z of an abelian 6-fold is not known to be an exterior algebra on an additive functor integrally.
7. **Prior-art flag for the main proof.** Ekedahl (0903.3143, Prop. 3.6 and the Remark after it) names "maximal order in a totally definite quaternion algebra" as exactly where his completion argument for Poonen's zero divisors breaks down, because cancellation fails there. He notes that Shioda's characteristic-p example yields such an R. He discusses only zero divisors, not nilpotents. This should be cited in GrothendieckRingNotReduced.

---

## 0. Standing facts used throughout

- **(F1) The endomorphism rings differ.** End(A_I) = End_O(I) = O_l(I) by full faithfulness of the tensor construction (T).
  - For B = B_{11,∞}, class number = type number = 2. The two maximal orders are End(E_{j=0}) and End(E_{j=1728}) over F̄₁₁ (Deuring), with unit groups of orders 6 and 4, so they are not isomorphic.
  - By Deuring, the non-principal ideal class has left order of the other type.
  - Hence **O_l(I) ≇ O** as rings, and by Skolem–Noether they are not conjugate in B.
- **(F2) Hodge-theoretic description.** Write V = H₁(A, Q), a left B-module of B-rank 3, and Λ = H₁(A, Z), an O-lattice.
  - H₁(A_I, Z) = I·Λ, since I ⊗_O Λ → V is injective because I is flat.
  - A_I has the same complex structure on V_R.
- **(F3) Polarizations.** Let E be the Riemann form of a polarization of A. Its Rosati involution is a positive involution of B. On a definite quaternion algebra over Q the only positive involution is the canonical one b ↦ b̄:
  - an orthogonal involution b ↦ c b̄ c⁻¹ with c pure has tr(d·d*) = tr(d²) < 0 for a pure d anticommuting with c.

  So E(bv, w) = E(v, b̄w).
  - Symmetric elements of End⁰ are Q, so every other polarization has Riemann form qE with q ∈ Q_{>0}.
  - For an O-lattice N put N^E := {v : E(v, N) ⊆ Z}. Then N^E is again O-stable, and its order is the conjugate of the order of N.
- **(F4) Lemma 2 of Proof.md**, used once more in §2.5: every locally free rank-r module over an order whose reduced-norm image is full is free, for r ≥ 2.

---

## 1. Localization: is x·Lⁿ = 0?

### 1.1 The realization barrier. PROVED

**Lemma 1.1 (exterior-algebra blindness).** Let (𝒜, ⊗) be an additive symmetric monoidal category, R: AbVar → 𝒜 an additive functor, and F(A′) := ⊕_k ∧^k R(A′). Assume there are natural isomorphisms ∧^k(M ⊕ N) ≅ ⊕_{i+j=k} ∧^i M ⊗ ∧^j N. Then [∧^k R(A_I)] = [∧^k R(A)] for all k, so [F(A_I)] = [F(A)] in K₀^⊕(𝒜).

*Proof.*
- R(A_I) ⊕ R(A) ≅ R(A) ⊕ R(A), so [R(A_I)] = [R(A)] (Lemma 5 of GrothendieckRingNilpotents.md).
- Apply ∧^k to the isomorphism R(A_I) ⊕ R(A) ≅ R(A)²:
  Σ_{i+j=k} [∧^i R(A_I)][∧^j R(A)] = Σ_{i+j=k} [∧^i R(A)][∧^j R(A)].
- Induct on k. All terms with i < k agree, and ∧^0 = 1, so [∧^k R(A_I)] = [∧^k R(A)]. ∎

This needs no denominators whenever ∧ is defined integrally, as it is for HS_Z.

**Corollary 1.2. Each of the following kills x. KILLED as a detector.**
- (a) **Efimov's integral Hodge realization** Hdg_Z: K₀(Var_C)[L⁻¹] → K₀^add(HS_Z) (Efimov §3, (3.1)), via H^*(A, Z) = ∧^* H¹(A, Z) and Lemma 1.1.
  - Efimov's Theorem 2.3 needs K₊(End X) → K₀′(End X) to be injective. That fails for X = H¹(A), End = O^op, because [I] = [O] in K₀(O) while I ≇ O. So Efimov's method stops exactly at x.
  - His Theorem 2.7 (finitely many isomorphism classes in a stable class) is consistent with this.
  - His Remark 3.9 (further localization at monic polynomials in L) changes nothing.
- (b) **Ekedahl's maps**, 0903.3143 Thm 3.4:
  - Pic_C: K₀(Var_C)^∧ → A_C;
  - Pic′, built from Weil intermediate Jacobians and Hodge classes;
  - NS^k.

  All three are valued in groups with the relation {A ⊕ B} = {A} + {B}, so Lemma 5 applies: A_I × A ≅ A × A, and also Pic(A_I) × Pic(A) ≅ Pic(A)², which holds because Â_I × Â ≅ Â² by duality.

  Ekedahl's Cor. 3.5 proves that Poonen's zero divisors survive in the completion and in K₀(Stacks) by cancellation. His Prop. 3.6 says cancellation fails only when there is a totally definite quaternion factor, which is our case.
- (c) **Gillet–Soulé** χ_GS: K₀[L⁻¹] → K₀(Chow_Q). Here h(A) = ∧^* h¹(A) (Künnemann, Kimura); this is K3 of GrothendieckRingNilpotents.md.
- (d) **Every reduced-ring-valued measure**, because x² = 0: E-polynomial, χ_c, point counts.
- (e) **Every stable-birational invariant.** If φ: K₀(Var) → R is a ring map with φ[X] depending only on the stable birational class of smooth projective X, then φ(L) = φ[P¹] − 1 = 0. So φ does not extend to K₀[L⁻¹] unless R = 0.
  - This covers Larsen–Lunts Z[SB], the Albanese map into Z[AV], Kontsevich–Tschinkel Burnside groups and the Nicaise–Shinder motivic volume (target K₀/(L)).

### 1.3 L-equivalence and the Albanese. PROVED

**Proposition 1.3.** Let X, Y be smooth projective over C with ([X] − [Y])Lⁿ = 0. Then:
- Alb Y ≅ J ⊗_R Alb X, where R = End(Alb X) and J is a locally free right R-module of rank 1 with J ⊕ M ≅ R ⊕ M for a torsion-free finitely generated M.
- In particular Alb X ≅ Alb Y if R has cancellation, for example if R is hereditary and no simple factor of R_Q is a totally definite quaternion algebra.

*Proof.*
1. L-equivalent varieties have equal dimension: compare top degrees of E-polynomials.
2. Apply Hdg_Z (Efimov (3.1)) and take the weight-(2n+1) part: [H¹(X, Z)(−n)] = [H¹(Y, Z)(−n)] in K₀^add(HS_Z). Untwisting, H¹(X) ⊕ N ≅ H¹(Y) ⊕ N for some N in HS_{Z,1}.
3. Polarizable weight-1 integral Hodge structures form a category equivalent to abelian varieties. So Pic⁰X × C ≅ Pic⁰Y × C, and dually Alb X × C′ ≅ Alb Y × C′.
4. Conclude by Ekedahl Prop. 3.6, whose proof uses Faltings' Tate theorem: B ≅ Hom(A, B) ⊗_R A with Hom(A, B) locally free of rank 1. The cancellation clause is Reiner Thm 38.2 (Eichler). ∎

For End = Z this gives Efimov Thm 3.1(2). For our A, Prop. 1.3 does not decide anything: (A_I, A) is exactly the pair it allows.

### 1.4 The dichotomy. PROVED

**Theorem 1.4.** Exactly one of the following holds.
- **(i)** x·Lⁿ ≠ 0 for all n ≥ 0. Then the image of x in K₀(Var_C)[L⁻¹] is a nonzero square-zero element, and the localized ring is not reduced.
- **(ii)** x·Lⁿ = 0 for some n ≥ 1. Then:
  - A_I and A are L-equivalent;
  - they are not D-equivalent (Theorem 2.1);
  - End(A_I) ≇ End(A) (F1);
  - Alb(A_I) = A_I ≇ A = Alb(A).

  So (ii) refutes (L-Alb), and it refutes "L-equivalent abelian varieties are D-equivalent". Moreover, with n minimal, y := x·L^{n−1} satisfies y ≠ 0, L·y = 0 and y² = 0.

*Proof.* Everything except (ii)'s non-D-equivalence is immediate from the definitions, x ≠ 0 and x² = 0. Non-D-equivalence is §2. ∎

*Remark.* Kuznetsov–Shinder (1612.07193, lines 140–147) note that "L-equivalence implies D-equivalence" fails in general (P¹ × P¹ against Bl_pt P²), so the restriction to abelian or K-trivial varieties is essential. Neither (L-Alb) nor that K-trivial converse was found stated as a conjecture in the papers read. They are natural converses, recorded here as hypotheses only.

### 1.5 What could still detect x·Lⁿ ≠ 0. OPEN

Each item below would imply alternative (i).
- **(R-Chow)** [h_Z(A_I)] ≠ [h_Z(A)] in K₀^⊕(Chow(C)_Z).
  - The integral Gillet–Soulé measure exists in characteristic 0 by Bittner and Manin's integral blow-up formula, and it sends L to the invertible Z(−1).
  - Lemma 1.1 does not apply. Integrally, h_Z(A) for dim A = 6 is not known to be ∧^* of an additive functor; the Deninger–Murre and Künnemann projectors need denominators.
  - The exponential identity h(A_I) ⊗ h(A) ≅ h(A)⊗² only gives ([h(A_I)] − [h(A)])·[h(A)] = 0. Since χ(h(A)) = 0, there is no reason for [h(A)] to be a non-zero-divisor.
  - Efimov's finiteness tools need finitely generated Hom groups, and CH^*(A × A_I) is not finitely generated.
  - This is the most promising unkilled route. It concerns small primes only: after inverting any N for which the exterior-algebra decomposition holds over Z[1/N], Lemma 1.1 kills it. N must involve the primes up to 2g = 12, and 11 is the ramified prime of B. That coincidence is not analysed.
- **(R-dg)** x_dg := [D^b(A_I)] − [D^b(A)] ≠ 0 in Bondal–Larsen–Lunts K₀(dgcat).
  - L ↦ 1 there, so x·Lⁿ ↦ x_dg (KS 1612.07193 l.145–147).
  - Also x_dg² = 0 and x_dg·[D^b(A)] = 0.
  - §2 shows D^b(A_I) ≇ D^b(A), but stable equality in K₀(dgcat) is not excluded.
  - Additive invariants of dg categories valued in K₀ of Tabuada's Hmo₀ (Hom = K₀(A × B)) face the same integrality question as (R-Chow).
  - This route cannot reach K₀(Stacks), because L^m − 1 ↦ 0.
- **(L-Alb)**, see Theorem 1.4.

---

## 2. Derived equivalence. PROVED: D^b(A_I) ≇ D^b(A)

**Theorem 2.1.** Let A₁, A₂ be complex abelian varieties with End⁰(A_i) ≅ B, a definite quaternion algebra over Q, and End(A_i) maximal orders. If D^b(A₁) ≅ D^b(A₂), then End(A₁) ≅ End(A₂). In particular D^b(A_I) ≇ D^b(A).

Inputs:
- **Orlov alg-geom/9712017, Theorem 2.19**: D^b(A) ≅ D^b(A′) implies an isometric isomorphism f: A × Â → A′ × Â′, over any field. The converse, in characteristic 0, is Thm 4.13.
- **Orlov Prop. 2.21**: f is isometric iff the induced map on H₁ is an isometry for Q((x, l), (y, m)) = l(y) + m(x) on Λ ⊕ Λ^∨.

### 2.2 The Hodge isometry group

Fix A = A₁, V, Λ and E as in §0.
1. **Identify W with Q² ⊗ V.** v ↦ E(v, ·) identifies H₁(Â, Q) with V as Hodge structures. Then W := H₁(A × Â, Q) = Q² ⊗_Q V, and Orlov's form becomes Q = ω ⊗ E with ω the standard symplectic form on Q²:
   (ω ⊗ E)(e₁⊗v₁ + e₂⊗v₂, e₁⊗w₁ + e₂⊗w₂) = E(v₁, w₂) − E(v₂, w₁),
   which is −(l(y) + m(x)) in Orlov's notation. It is symmetric because both factors are alternating. Changing E to qE rescales by q.
2. **Hodge endomorphisms.** End_Hdg(W) = End⁰(A × Â) = M₂(Q) ⊗ B, with B acting on V by its left action.
3. **The involution.** The adjoint involution of Q is τ(γ ⊗ β) = adj(γ) ⊗ β̄, by (F3). It is a tensor product of two symplectic involutions, hence orthogonal on the degree-4 algebra M₂(B).
4. **The group.** The Hodge isometries are U(Q) = O(M₂(B), τ)(Q).
   - Since End_Hdg(W) is exactly M₂(Q) ⊗ B, every Hodge isometry lies in U(Q).
   - By the exceptional isomorphism D₂ = A₁ × A₁ for (Q₁ ⊗ Q₂, σ₁ ⊗ σ₂) (Knus–Merkurjev–Rost–Tignol, Book of Involutions, §15; section cited, not checked to the item number), U⁰ is the image of S := {(β, γ) ∈ GL₁(B) × GL₂ : nrd β · det γ = 1} under (β, γ) ↦ γ ⊗ β.
   - Self-check: τ(γ⊗β)(γ⊗β) = det γ · nrd β. The Lie algebras both have dimension 6: sl₂ ⊕ B⁰ against so*(4). The kernel of S → U⁰ is G_m embedded as (t, t⁻¹).
5. **Rational points.**
   - U(Q) = U⁰(Q): for an orthogonal involution the component of g is Nrd(g) = ±1. At the real place M₂(B) ⊗ R = M₂(H), and GL₂(H) is connected, so Nrd > 0 on it. Hence Nrd(g) = +1 for every g ∈ U(Q).
   - S(Q) → U⁰(Q) is onto by Hilbert 90 for the kernel G_m.

   **So every Hodge isometry of W is γ ⊗ β with γ ∈ GL₂(Q) and β ∈ B^×.**

### 2.3 The invariant

For a lattice M ⊂ W put O_M := {b ∈ B : (1⊗b)M ⊆ M}, an order in B.
- If g = γ ⊗ β, then (1⊗b)gM = g(1 ⊗ β⁻¹bβ)M, so **O_{gM} = β O_M β⁻¹**.
- Put M_A := H₁(A × Â, Z) = e₁⊗Λ + e₂⊗Λ^E. Then O_{M_A} = End(A).
  - "⊇": End(A) is stable under conjugation, so it preserves Λ^E by (F3).
  - "=": O_{M_A} is an order containing a maximal one.
- Hence a Hodge isometry M_{A₁} → M_{A₂}, computed in W after an isogeny identification, forces End(A₂) = β End(A₁) β⁻¹.
  - Orlov already gives that A₁ and A₂ are isogenous: A₁ × Â₁ ≅ A₂ × Â₂ and Â ~ A.
  - An isogeny identifies End⁰ compatibly up to inner automorphism, and the Riemann forms differ by a scalar q by (F3); a scalar is absorbed by diag(1, q) ∈ GL₂(Q). ∎

### 2.4 The pair (A, A_I), and Â_I

1. **Dual of A_I.** H₁(A_I) = IΛ, and H₁(Â_I) ≅ (IΛ)^E = {v : E(Īv, Λ) ⊆ Z} = n⁻¹ I Λ^E, where n = nrd(I).
   - Use Ī·I = nO and I·Ī = n·O_l(I).
   - In module terms, Â_I ≅ I ⊗_O Â^ι, where Â^ι is Â with O acting through b ↦ (b̄)^∨. The dual ideal is Hom_O(I, O) = I⁻¹ = n⁻¹Ī, whose conjugate n⁻¹I ≅ I. **Duality commutes with I ⊗ (−) once Â is twisted by the Rosati involution.**
2. **The lattice of A_I × Â_I.** M_{A_I} = e₁⊗IΛ + e₂⊗n⁻¹IΛ^E = (diag(1, n⁻¹) ⊗ 1)·I·M_A.
3. **Its order.** O_{M_{A_I}} = O_l(I): IΛ has order O_l(I), and (IΛ)^E has the conjugate order, which is again O_l(I) by (F3).
4. **Conclusion.** An isometric f would give O_l(I) = βOβ⁻¹, contradicting (F1). ∎

### 2.5 Isomorphic but not isometric. PROVED

A × Â ≅ A_I × Â_I as abelian varieties. *Proof.*
- R_X := End(A × Â) is an order in M₂(B) containing diag(O, O).
- M_{A_I} is in the genus of M_A as an R_X-lattice: locally I_ℓ = u_ℓO_ℓ and M_{A_I,ℓ} = diag(u_ℓ, n⁻¹u_ℓ)M_{A,ℓ}.
- SL₂(B) is non-compact at ∞, so (SA) applies. nrd(R̂_X^×) ⊇ nrd(diag(Ô^×, 1)) = Ẑ^×, and A_f^× = Q_{>0}Ẑ^×.
- So the genus has one class (the argument of Lemma 2, Proof.md): M_{A_I} = gM_A with g ∈ GL₂(B) = Aut⁰(A × Â), and g is automatically Hodge. ∎

So Orlov's coarse necessary condition holds, and §2.3 shows that no isomorphism is isometric. The obstruction lives in the compact factor SL₁(B) of Spin = SL₁(B) × SL₂. That factor has no strong approximation, and its "class set" is exactly the type set of B.

### 2.6 What non-D-equivalence says

- Kuznetsov–Shinder's Conjecture 1.6 makes no prediction here: the varieties are not D-equivalent, and abelian varieties are not simply connected.
- If alternative (ii) of Theorem 1.4 held, (A, A_I) would be an L-equivalent pair that is not D-equivalent among K-trivial varieties.
- **Exchange: the derived category determines the type of End.** In the O-genus {A_P}, D-partners of A_P have conjugate endomorphism orders. For B_{11,∞} (class number = type number) the D-class of A meets the genus only in A.
- By the same invariant, A_I is not a D-partner of Â either: O_{M_Â} is again of O's type.

---

## 3. Completion and stacks

### 3.1 The hierarchy. PROVED

Ekedahl 0903.3143 (Cor. 3.5 and its proof) maps K₀[L⁻¹] → K₀(Stacks) = K₀[L⁻¹, (L^m − 1)⁻¹] → K₀^∧ compatibly; L^m − 1 is invertible in the completion. So
- x ≠ 0 in K₀^∧ ⇒ x ≠ 0 in K₀(Stacks) ⇒ x ≠ 0 in K₀[L⁻¹] ⇒ x·Lⁿ ≠ 0 for all n,
- and in each ring x² = 0.

Here K₀^∧ is the completion for the dimension filtration Fil_i, spanned by [X]L^{−m} with dim X − m ≤ i (IMOU-ab Def. 6.1). The image of x in K₀^∧ is 0 iff x ∈ ∩_i Fil_i.

*Note on the task's divisibility question.* x ∈ Fil₆. It vanishes in K₀^∧ iff x ∈ Fil_i for all i, i.e. iff x is "infinitely divisible downward" by the filtration. x ∉ Fil₅ would already suffice for every statement in the hierarchy.

### 3.2 Graded invariants

- **Stable-birational invariant on gr: KILLED.** Suppose Ψ: Fil₆/Fil₅ → Z[SB] sends [X]L^{−m} ↦ SB(X) when dim X − m = 6.
  - Borisov (1412.6194 Prop. 2.11) gives ([X_W] − [Y_W])(L² − 1)(L − 1) = 0 in K₀[L⁻¹]. Hence ([X_W] − [Y_W])L³ = ([X_W] − [Y_W])(L² + L − 1) ∈ Fil₅.
  - Writing L³ = [P³] − [P²], Ψ of the left side is SB(X_W) − SB(Y_W) ≠ 0 (Borisov Prop. 2.2; X_W, Y_W are Calabi–Yau, hence not uniruled, and stably birational implies birational).
  - Contradiction, so gr of K₀[L⁻¹] does not see stable birational classes.
- **Global Albanese measure: KILLED.** Suppose a homomorphism K₀[L⁻¹] → G sends [X]L^{−m} ↦ c(dim X − m)·[Alb X], with [Alb pt] = [0] ≠ 0 in G.
  - The relation [X × P¹]L^{−m−1} − [X]L^{−m−1} = [X]L^{−m} gives c(k)[Alb X] − c(k−1)[Alb X] = c(k)[Alb X].
  - Taking X = pt gives c(k − 1) = 0 for all k. So no such map exists. The task's "Albanese-type invariant of the L-adic graded" cannot come from a Bittner-presentation construction on the whole ring.
- **(AlbGr): OPEN, a conjecture consistent with every known relation.** The statement: there is a well-defined Φ_n: Fil_n/Fil_{n−1} → Z[AV] (free on isomorphism classes) with [X]L^{−m} ↦ [Alb X] for X smooth projective connected with dim X − m = n.
  - It is consistent with the P¹ and blow-up relations on generators, which were checked.
  - It is consistent with all known L-torsion: Borisov, IMOU-G2, IMOU K3₁₂ and Kuznetsov–Shinder all have Albanese 0, and taking products with any Z preserves consistency.
  - It is consistent with x·a·L⁷ = 0 (§4): the top terms cancel, [A_I] − [A_I] − [A] + [A] = 0.
  - **(AlbGr) implies x ∉ Fil₅**, since Φ₆(x) = [A_I] − [A] ≠ 0. So x survives in K₀^∧, in K₀(Stacks) and in K₀[L⁻¹].
  - (AlbGr) implies (L-Alb). By §3.2's kill it cannot be built from the Bittner presentation, so no construction method is known.
- **Ekedahl's Pic_C on K₀^∧** (Thm 3.4(ii), vanishing on Fil⁰) is the closest existing object. It is additive, so it kills x (Cor. 1.2(b)).

**Status of (c): OPEN.** No known invariant of K₀^∧ separates A_I from A, and the only candidate, (AlbGr), is conjectural. Survival in K₀(Stacks) is likewise OPEN. An invariant there must have L^m − 1 as a non-zero-divisor. Weight-graded realizations have that property (Efimov Rem. 3.9), but they are additive and kill x.

---

## 4. Exchange rates: Borisov-type annihilators and the regularity of L

### 4.1 Theorem. PROVED

Let (X, Y) = (X_W, Y_W) be Borisov's pair and a := ([X] − [Y])(L² − 1)(L − 1), so that L⁷a = 0 (Borisov Prop. 2.11). Put z := x·a. Then:
- z ≠ 0, z² = 0 and L⁷z = 0;
- for j := max{i : Lⁱz ≠ 0} ∈ {0, …, 6}, the element **y := L^j z is nonzero, square-zero, and killed by L**;
- y·[A] = 0, and z ∉ L·K₀(Var_C), so y ∉ L·K₀(Var_C) when j = 0.

*Proof.*
1. **The relations.** z² = x²a² = 0 and L⁷z = 0 are clear.
2. **The image of z in Z[SB].** By Larsen–Lunts, K₀/(L) = Z[SB], and (L² − 1)(L − 1) ↦ 1. Writing [UV] := SB(U × V), z maps to
   s = [A_I X] + [A Y] − [A_I Y] − [A X].
   It suffices to show that P := A_I × X is stably birational to neither A × X nor A_I × Y. Then P has coefficient ≥ 1 in s, so s ≠ 0, so z ≠ 0. The two cases follow.
3. **P versus A × X: the Albanese.**
   - Alb is a stable birational invariant of smooth projective varieties.
   - Alb(X_W) = 0: X_W is a linear section of G(2, 7), so H¹(X_W) = 0 by Lefschetz.
   - Hence Alb(A_I × X) = A_I and Alb(A × X) = A, and A_I ≇ A.
4. **P versus A_I × Y: non-uniruledness.**
   - h^{1,0}(Y_W) = 0, since Y_W is D-equivalent to X_W (Borisov–Căldăraru; Kuznetsov) and h^{1,0} is a derived invariant (Popa–Schnell).
   - X and Y are K-trivial, hence not uniruled. Then A_I × X and A_I × Y are not uniruled either: rational curves map to points in A_I.
   - Stably birational non-uniruled varieties are birational (GrothendieckRingNilpotents.md §6, step 4, which is characteristic-free).
   - So a birational map φ: A_I × X ⇢ A_I × Y would exist. It commutes with the Albanese maps up to an automorphism ψ of A_I; these maps are the projections, because Alb X = Alb Y = 0.
   - So φ is fibred over ψ. It restricts to a birational map on the fibre over a general point, giving X ⇢ Y birational. This contradicts Borisov Prop. 2.2.
5. **The rest.**
   - y·[A] = 0 because x·[A] = 0: A_I × A ≅ A × A.
   - z ∉ (L), because its image s in Z[SB] = K₀/(L) is nonzero. For j > 0, y = L^j z does lie in (L). ∎

**Variant with IMOU-G2** (1606.04210 Thm 1.1: ([X′] − [Y′])L = 0, with X′ and Y′ non-birational Calabi–Yau threefolds of Picard number 1). Here y′ := x([X′] − [Y′]) satisfies L·y′ = 0 and y′² = 0, and y′ ≠ 0 by the same argument. This assumes h^{1,0}(X′) = h^{1,0}(Y′) = 0, which is standard for these Calabi–Yau threefolds but was not checked in the paper. Here j = 0, and y′ ∉ (L).

### 4.2 Consequences

- **Nil(K₀) ∩ Ann(L) ≠ 0.** Every L-torsion element u whose image in Z[SB] "avoids the Albanese A" gives a nilpotent L-torsion element x·u. The construction multiplies Borisov-type annihilators by x, and the exchange rate is one nonzero nilpotent L-torsion class per L-torsion pair with trivial Albanese.
- **Z[SB] = K₀/(L) is itself non-reduced.** The image of x is a nonzero square-zero element, because x ∉ (L). So the monoid of stable birational classes of smooth projective complex varieties under × is **not separative**: SB(A_I) ≠ SB(A), yet SB(A_I)·SB(A) = SB(A)² = SB(A_I)². Proof.md uses this implicitly; it is worth stating.
- **Ann(x) ⊇ ([A_P] : P ≠ 0 projective) + (x).** A_I × A_P ≅ (I ⊕ P) ⊗ A ≅ (O ⊕ P) ⊗ A, because locally free modules of rank ≥ 2 are free (F4). Whether Lⁿ ∈ Ann(x) is exactly question (a).
- **Regularity of L.** Nothing here decides whether L is a non-zero-divisor on K₀/Nil. Our y lies in Nil. Whether Borisov's a is itself nilpotent is not examined.
- **For the companion files:** the type invariant of §2.3 is a reusable derived invariant on the type III locus. The isomorphic-but-not-isometric phenomenon (§2.5) is the derived-category shadow of class number ≠ type number.

---

## 5. Dead ends recorded

- **Efimov Thm 2.3** fails to apply because K₊(O) → K₀(O) is not injective; that failure is exactly x.
- **Ekedahl's completion argument** needs cancellation (his Prop. 3.6), which fails for O.
- **Graded stable-birational invariants** are killed by Borisov (§3.2).
- **Graded Albanese built from the Bittner presentation** is killed by the P¹ relation (§3.2).
- **Finite-level and local invariants** cannot work. Any invariant built from finite O-modules, such as permutation modules on I ⊗_O M with M finite, sees I_ℓ ≅ O_ℓ and gives equal answers; the distinction between I and O is purely global.
- **K₀(dgcat) cannot reach stacks**, because L^m − 1 ↦ 0 there.
- **Geometric attempt at x·Lⁿ = 0** via A_I = A/K with K finite, [(A × V)/K] = [A_I]Lⁿ, stratified by stabilizers. The free stratum is an A-torsor over U/K that is only étale-locally trivial, so the computation does not close. Abandoned.

## 6. Open items, ranked

1. **(R-Chow)**: is [h_Z(A_I)] = [h_Z(A)] in K₀(Chow(C)_Z)? Either answer is informative. A "no" gives x·Lⁿ ≠ 0 for all n. A "yes" kills the last realization route. Start by finding the smallest N with h_{Z[1/N]}(A) = ∧^* h¹ for 6-folds, and ask whether N involves 11.
2. **(R-dg)**: is x_dg ≠ 0 in K₀(dgcat)? Equivalently, the same question for the universal additive invariant with Z-coefficients.
3. **(AlbGr)**, or any genuinely graded invariant of gr K₀[L⁻¹] that is valued in a monoid ring and not additive. This is the only known road to the completion and to stacks.
4. **Is Borisov's a nilpotent?** Is L regular on K₀/Nil?
5. **Audit the citation chain of §2:** KMRT §15 item number, and Popa–Schnell for h^{1,0}(Y_W). The h^{1,0} input is needed only for the IMOU variant; the Borisov version needs Popa–Schnell only for Y_W.
