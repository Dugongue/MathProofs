# Nilpotents in the Grothendieck ring of varieties

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.


## Headline (ranked)

1. **K₀(Var_k) is not reduced for k = C**, and for every algebraically closed k of characteristic 0 that contains the field of definition of the type III abelian variety in §3. **PROVED**, modulo the classical inputs listed in §3. This answers, in characteristic 0, the Question of Bot–Cangini–van Santen (2509.10464: "Does the Grothendieck ring of varieties over k contain nilpotent elements?"). Three searches found no prior answer. Not independently checked.
2. **For every prime p** (including 2, 3, 5, 7, 13), K₀(Var_k) has a nonzero square-zero element for every field k ⊇ F̄_p, and also over a suitable finite field. That x² = 0 is **PROVED**; that x ≠ 0 is **PROVED-MOD-RES** (§4).
3. **One mechanism behind both.** A stably free, non-free projective End(A)-module P gives x = [P ⊗ A] − [A] with x² = 0 (Thm 1). It can exist only if End⁰(A) has a totally definite quaternion factor, which is exactly where the Eichler condition fails. Over F̄_p the supersingular curves of the first pass are the special case P = an ideal of the maximal quaternion order.
4. **Kill, which corrects the first pass.** The remark in MotivicFallout.md §2.4 that "the integral Chow-motive measure detects ν" is FALSE. Every "linear" invariant kills every non-cancellation nilpotent (Lemma 5). This includes Chow motives with Z, Z[1/p] or Q coefficients (Bondarko/Kelly alterations included), 1-motives, integral ℓ-adic and Dieudonné realizations, and every measure valued in a reduced ring. So (a), an unconditional proof that ν ≠ 0 in characteristic p, is **OPEN**. It reduces to one statement, (Alb) in §5.
5. **(c) L is a zero divisor in K₀(Var_{F̄_p}).** **CONDITIONAL** on PROVED-MOD-RES inputs plus one hypothesis, (NU_p): a general Grassmannian Calabi–Yau X_W over F̄_p is not uniruled. (NU_p) follows from finite height, i.e. a nonzero Hasse invariant, of one member (§6).

---

## 0. Classical inputs (cited, not reproved)

- **(T) Serre–Poonen tensor construction.** Let A be an abelian variety over k with Λ = End(A), and P a f.g. projective right Λ-module. Choose a presentation Λ^m → Λ^n → P → 0 and put P ⊗_Λ A := coker(A^m → A^n). This is an abelian variety. P ↦ P ⊗_Λ A is additive, and it is fully faithful from f.g. projective right Λ-modules to abelian varieties over k (Poonen arXiv:math/0204306 l.~125-135; Serre's appendix to Lauter). Full faithfulness is elementary: both sides are additive, every projective is a summand of a free module, and Hom(A^m, A^n) = M_{n×m}(Λ).
- **(SA) Strong approximation** (Kneser, Platonov). Let G′ be a simply connected semisimple Q-group such that every Q-simple factor G′_i has G′_i(R) noncompact. Then G′(Q) is dense in G′(A_f).
- **(HS) Hasse–Schilling.** For a definite quaternion algebra B over Q, nrd(B^×) = Q_{>0}. For a maximal order O and every prime ℓ, nrd(O_ℓ^×) = Z_ℓ^×.
- **(Sh) Shimura** (Ann. of Math. 78 (1963), Prop. 15, Prop. 17, Thm. 5; as used in Abdulali arXiv:math/0410024 l.384-399, l.517, and Moonen–Zarhin arXiv:math/9901113 l.27-29). Let B be a definite quaternion algebra over Q, O a maximal order and m ≥ 2. There is a PEL family of polarized abelian varieties of dimension 2m with O ⊆ End and H₁(·, Q) ≅ B^m, whose very general member has End⁰ = B. Type III requires m ≥ 2, and the exceptional cases have m = 1, or m = 2 with square discriminant. **This is the input most in need of audit.** Taking m = 3 avoids the discriminant clause.
- **(Deu)** For p ∈ {2,3,5,7,13} there is exactly one supersingular j-invariant, and the maximal order O_B of B_{p,∞} has class number 1. For p = 11 the class number is 2. If an imaginary quadratic L has p split, there is an ordinary elliptic curve C over F̄_p with End C = O_L (reduce a CM curve; End is preserved under ordinary reduction).
- **(CR)** Chatzistamatiou–Rülling (arXiv:1104.2145 l.434-440, Thm 5.1.10). H^i(X, WO_X) is a birational invariant of smooth proper varieties over perfect k, and Hodge–Witt cohomology carries an action of correspondences (abstract l.9-10).

---

## 1. Theorem 1 (non-cancellation nilpotents)

Let k be algebraically closed and A an abelian variety over k with Λ = End(A). Let P be a f.g. projective right Λ-module with

  P ⊕ Λ ≅ Λ², P ⊕ P ≅ Λ², P ≇ Λ.

Put A_P := P ⊗_Λ A and x := [A_P] − [A] ∈ K₀(Var_k). Then:

- (i) x² = 0. **PROVED**, and no resolution is needed.
- (ii) x ≠ 0 whenever the LL homomorphism K₀(Var_k) → Z[SB_k] exists. This is **PROVED** in characteristic 0 and **PROVED-MOD-RES** in characteristic p (MotivicFallout.md 2.2).
- (iii) If A and P are defined over a subfield k₀ with End_{k₀}(A) = Λ, the same element of K₀(Var_{k₀}) is a nonzero square-zero element, by base change.

*Proof.*

(i)
- By (T), A_P × A ≅ (P ⊕ Λ) ⊗ A ≅ Λ² ⊗ A = A × A.
- Likewise A_P × A_P ≅ A × A.
- Hence x² = [A_P × A_P] − 2[A_P × A] + [A × A] = [A²](1 − 2 + 1) = 0. Each equality is a genuine isomorphism of varieties.

(ii)
- A_P ≇ A as abelian varieties by full faithfulness of (T), since P ≇ Λ. Hence A_P ≇ A as varieties: an isomorphism of varieties followed by a translation is a homomorphism.
- Suppose SB(A_P) = SB(A). Then A_P × P^a is birational to A × P^b.
- A rational map from a smooth variety to an abelian variety extends (Weil, any characteristic). So the Albanese is a birational invariant of smooth projective varieties, and Alb(B × P^n) = B.
- This would give A_P ≅ A, a contradiction. So x ↦ SB(A_P) − SB(A) ≠ 0 in the free abelian group Z[SB_k].

(iii) Base change K₀(Var_{k₀}) → K₀(Var_k) is a ring homomorphism. ∎

*Remark.* The image of x in Z[AV_k] (Poonen's monoid ring) is also a nonzero square-zero element. So the monoid of isomorphism classes of abelian varieties is non-separative whenever such a P exists.

## 2. Lemma 2 (rank-2 collapse by strong approximation). PROVED (from SA)

Let 𝔄 be a finite-dimensional semisimple Q-algebra with centre Z and Λ ⊂ 𝔄 an order. Let G = GL₂(𝔄) as a Q-group, ν: G → T = R_{Z/Q}G_m the reduced norm, and G′ = ker ν. Write Λ̂ = Λ ⊗ Ẑ and 𝔄̂ = 𝔄 ⊗ A_f.

Suppose T(A_f) = ν(G(Q)) · ν(Λ̂^×), where Λ̂^× ⊂ GL₂(Λ̂) via λ ↦ diag(λ, 1). Then every locally free right Λ-module of rank 2 is free.

*Proof.*

1. *Set-up.* Locally free right modules of rank 2 are the M_g = 𝔄² ∩ gΛ̂² (column vectors, Λ acting on the right) for g ∈ GL₂(𝔄̂). Moreover M_g ≅ M_h iff h ∈ GL₂(𝔄) g GL₂(Λ̂), because Hom_Λ(M_g, M_h) ⊗ Q = M₂(𝔄) acts on the left. So we must show GL₂(𝔄̂) = G(Q)·GL₂(Λ̂).
2. *SA applies.* G′ = ∏_i R_{Z_i/Q} SL₂(D_i) for the simple factors M_{n_i}(D_i) of 𝔄. It is simply connected. Each factor has noncompact real points, since SL₂(D_i ⊗ R) contains SL₂(R). So (SA) applies.
3. *Fix the norm.* Let g ∈ GL₂(𝔄̂). By hypothesis ν(g) = ν(γ)ν(λ) with γ ∈ G(Q) and λ ∈ Λ̂^×. Put g₁ := γ⁻¹ g diag(λ,1)⁻¹, so ν(g₁) = 1 (T is commutative). That is, g₁ ∈ G′(A_f).
4. *Approximate.* K := GL₂(Λ̂) ∩ G′(A_f) is open in G′(A_f). By density, g₁K meets G′(Q): g₁ = δκ with δ ∈ G′(Q) and κ ∈ K.
5. *Conclude.* g = γδ κ diag(λ,1) ∈ G(Q)·GL₂(Λ̂). ∎

The same formalism gives the rank-1 classes: locally free right ideals correspond to 𝔄^× \ 𝔄̂^× / Λ̂^×. Here there is no SA when 𝔄 has a totally definite quaternion factor, which is where non-cancellation lives.

---

## 3. Theorem 3: K₀(Var_C) is not reduced. PROVED (classical inputs: T, SA, HS, Sh, LL in char 0)

**Statement.** Let B be the definite quaternion algebra over Q ramified at {11, ∞} and O a maximal order; h(O) = 2. By (Sh) with m = 3, there is a complex abelian 6-fold A with End(A) = O. (End ⊇ O by construction and End⁰ = B, and O is maximal.) Let I be a non-principal right ideal of O and A_I := I ⊗_O A. Then x := [A_I] − [A] ∈ K₀(Var_C) satisfies x ≠ 0 and x² = 0.

The same holds over every algebraically closed field k of characteristic 0 containing a field of definition of A with End_k(A) = O. For example, take the geometric generic fibre of the PEL family: the Shimura variety has dimension m(m−1)/2 = 3, so trdeg_Q k ≥ 3 suffices. For Q̄ one needs a Q̄-point with End = O. That should follow from Masser's specialization theorem, but it was not checked.

*Proof.*

1. *Every right ideal is stably free, and every rank-2 projective is free.* Apply Lemma 2 with 𝔄 = B and Λ = O. Here T = G_m and ν = nrd on GL₂(B).
   - ν(G(Q)) ⊇ nrd(B^×) = Q_{>0} (HS), using diag(β, 1).
   - ν(O_ℓ^×) = Z_ℓ^× for all ℓ (HS).
   - Q_f^× = Q_{>0} · Ẑ^×, since Q has class number 1 and positive generators exist.
   So the hypothesis of Lemma 2 holds.
   - Right ideals of a maximal order are locally principal, so I ⊕ O and I ⊕ I are locally free of rank 2, hence ≅ O².
   - I ≇ O because I is non-principal.
2. *Apply Theorem 1 with P = I.*
   - x² = 0 holds unconditionally.
   - x ≠ 0 by LL in characteristic 0 (Poonen arXiv:math/0204306 §4: "the same proof works over any algebraically closed field of characteristic zero"). ∎

*Why this was missed.* Poonen (2002) used the same functor T with O commutative (Dedekind, class group Z/2). There the Steinitz class lives in an abelian group, which gives zero divisors (A + B)(A − B) = 0 but no nilpotents. A nilpotent needs a noncommutative End(A) that fails the Eichler condition. Over C that means type III, so dimension ≥ 4.

*Risk.* The only non-elementary input specific to this theorem is (Sh): existence of a complex abelian variety whose endomorphism ring is exactly a maximal order of a definite quaternion algebra over Q of class number ≥ 2. Abdulali and Moonen–Zarhin treat simple type III 4-folds and 6-folds as existing, general members of PEL families. Audit item: read Shimura 1963 Thm 5 and confirm that m = 3 is not exceptional for every definite B.

---

## 4. Theorem 4: nilpotents in characteristic p for every p. x² = 0 PROVED; x ≠ 0 PROVED-MOD-RES

**4.0 (p = 11 or p ≥ 17).** Let E be supersingular with End E = O_B maximal in B_{p,∞} and h(O_B) ≥ 2. Lemma 2 and step 1 of §3 apply verbatim: HS holds for B_{p,∞}. So every non-principal right ideal I gives E_I with E_I × E ≅ E × E ≅ E_I × E_I. This is Deligne's theorem, now as an instance of Lemma 2, and recovers MotivicFallout.md 2.4.

**4.1 Statement (p ∈ {2,3,5,7,13}, in fact any p).**
- Let E be the supersingular curve over F̄_p, with End E = O_B and h(O_B) = 1 (Deu).
- Let L be imaginary quadratic of class number 1 with p split: p = 2: Q(√−7); p = 3: Q(√−2); p = 5, 13: Q(i); p = 7: Q(√−3). Let C be ordinary with End C = O_L (Deu).
- Let ℓ ≥ 13 be a prime, ℓ ≠ p, split in L as 𝔩𝔩̄.
- Let H_E ⊂ E[ℓ] be any line, H_C := C[𝔩], and φ: H_E → H_C an isomorphism. Put A := (E × C)/Γ_φ, where Γ_φ is the graph of φ.

Then there is a locally free right End(A)-module P of rank 1, not free, with P ⊕ Λ ≅ Λ² ≅ P ⊕ P. Consequently x := [P ⊗ A] − [A] is a square-zero element of K₀(Var_k) for every k ⊇ F̄_p. It is nonzero mod-res, and is defined and nonzero over some finite field F_q.

*Proof.*

1. *End(A).* Hom(E, C) = 0 because E is supersingular and C ordinary. So End⁰(A) = End⁰(E × C) = B × L =: 𝔄, and Λ := End(A) is an order in 𝔄. Compute Λ prime by prime, via Tate modules (over F̄_p, End(E) ⊗ Z_ℓ′ = M₂(Z_ℓ′) and End(C) ⊗ Z_ℓ′ = O_{L,ℓ′} are the full commutants).
   - For ℓ′ ≠ ℓ, including p, the gluing is invisible, so Λ_ℓ′ = O_{B,ℓ′} × O_{L,ℓ′}.
   - At ℓ: T_ℓA = T_ℓE ⊕ T_ℓC + Z_ℓ·ℓ⁻¹(e, c), where e and c lift generators of H_E and H_C with φ(ē) = c̄. Since c̄ ≠ 0, T_ℓA ∩ V_ℓE = T_ℓE, and likewise for C.
   - So every (a, b) ∈ 𝔄_ℓ preserving T_ℓA has a ∈ End(T_ℓE) ∩ B_ℓ = O_{B,ℓ} and b ∈ O_{L,ℓ}.
   - It preserves the glue vector iff a(H_E) ⊆ H_E and a|_{H_E} = b|_{H_C} under φ.
   - Fix bases: O_{B,ℓ} = M₂(Z_ℓ) with H_E = ⟨e₁⟩ mod ℓ, and O_{L,ℓ} = Z_ℓ × Z_ℓ with H_C the first eigenline. Then
     Λ_ℓ = {(a, b) : a₂₁ ≡ 0, a₁₁ ≡ b₁ (mod ℓ)}.
2. *Rank-1 classes.* Right locally free Λ-ideals correspond to 𝔄^× \ 𝔄̂^× / Λ̂^×.
   - Since h(O_B) = h(O_L) = 1, 𝔄̂^× = 𝔄^× U₀ with U₀ := Ô_B^× × Ô_L^×.
   - Hence the class set is Γ \ U₀ / Λ̂^× with Γ = 𝔄^× ∩ U₀ = O_B^× × O_L^×. These are global units; |O_B^×| ≤ 24 and |O_L^×| ≤ 6.
   - [U₀ : Λ̂^×] = [GL₂(Z_ℓ) : Γ₀(ℓ)] · |F_ℓ^×| = (ℓ+1)(ℓ−1).
   - So the number of classes is at least (ℓ² − 1)/144 > 1 for ℓ ≥ 13. Pick a class P ≇ Λ.
3. *All rank-1 classes are stably free, and rank-2 classes collapse.* Apply Lemma 2 to (𝔄, Λ). Here T = G_m × R_{L/Q}G_m and ν = (nrd, det).
   - ν(G(Q)) ⊇ Q_{>0} × L^×.
   - At ℓ, given (u, v) ∈ Z_ℓ^× × O_{L,ℓ}^×, take b = v and a = diag(v′₁, u/v′₁) with v′₁ ≡ v₁ mod ℓ. Then (a, b) ∈ Λ_ℓ^× and ν = (u, v). At other primes ν(Λ_ℓ′^×) is full by (HS).
   - So T(A_f) = (Q_{>0}Ẑ^×) × (L^× Ô_L^×) = ν(G(Q)) ν(Λ̂^×), using h(L) = 1.
   - Lemma 2 gives P ⊕ Λ ≅ Λ² ≅ P ⊕ P, since both are locally free of rank 2.
4. *Conclude.*
   - Theorem 1(i) gives x² = 0.
   - Theorem 1(ii), with LL over perfect fields (MotivicFallout.md 2.2, PROVED-MOD-RES), gives x ≠ 0.
   - E, C, the subgroups, the quotient and the isomorphisms of Theorem 1 involve finitely many equations, so they are defined over some F_q. Theorem 1(iii) applies. ∎

*Remark (what does not work).*
- For p small, the supersingular curve alone gives nothing, since h = 1.
- Non-superspecial supersingular abelian surfaces give nothing: End⁰ = M₂(B), SL₂(B) is noncompact, and every genus has one class by the Lemma 2 argument.
- Ordinary CM curves alone give nothing (§5, K5).
- The gluing creates a non-maximal order whose rank-1 class set exceeds its abelian quotient. This is the arithmetic analogue of Swan's stably free modules over Z[Q_{4n}], which are fibre products of the same kind.

---

## 5. Question (a): an unconditional proof that ν ≠ 0. OPEN; every candidate route KILLED

**Lemma 5 (linear invariants are blind). PROVED.** Let 𝒜 be an additive category and R: AbVar_k → 𝒜 an additive functor (co- or contravariant). Then [R(A_P)] = [R(A)] in the split Grothendieck group K₀^⊕(𝒜) for every P as in Theorem 1.

*Proof.* R(A_P) ⊕ R(A) ≅ R(A_P × A) ≅ R(A × A) ≅ R(A) ⊕ R(A). In a group, [R(A_P)] + [R(A)] = 2[R(A)] gives the claim. ∎

**Corollary 5.1 (kills).** Each of the following sends ν = [E₁] − [E₂] (the first pass), and every x of Theorems 3 and 4 where stated, to 0.

- **K1. Integral Chow motives, MotivicFallout.md 2.3.** h(E) ≅ 1 ⊕ h¹(E) ⊕ L with integral projectors, using a rational point. h¹ is an additive functor on elliptic curves, with Hom(h¹E, h¹E′) = Hom(E′, E). So χ(ν) = [h¹E₁] − [h¹E₂] = 0 by Lemma 5.
  **The MotivicFallout.md §2.4 Remark "the integral Chow-motive measure 2.3 detects ν" is false. Only Z[SB] and Z[AV] detect ν.** MotivicFallout.md 2.4 itself is unaffected, because its proof uses LL.
- **K2. Z[1/p]-Chow motives via alterations** (Bondarko's weight complex K₀(Var_k) → K₀(Chow(k, Z[1/p])); Kelly's ldh motives). Same argument as K1. For Frobenius-conjugate pairs E, E^{(p)} the class is already equal before Lemma 5, since F: E → E^{(p)} is a Z[1/p]-isomorphism.
- **K3. Q-coefficient Chow motives, for general abelian varieties A.**
  - h(A) ≅ ⊕_i Sym^i h¹(A) (Deninger–Murre, Künnemann), functorial in homomorphisms.
  - Put M = h¹(A) and M_P = h¹(A_P). From M_P ⊕ M ≅ M ⊕ M, expand Sym^i of both sides.
  - Induction on i gives [Sym^i M_P] = [Sym^i M] in K₀^⊕.
  - So [h(A_P)] = [h(A)].
- **K4. 1-motivic measures** (Barbieri-Viale–Kahn LAlb), integral ℓ-adic T_ℓ, Dieudonné modules. Each is an additive functor on abelian varieties, so Lemma 5 applies. For K₀ of an abelian category of 1-motives with torsion, also 0 → μ_ℓ → G_m → G_m → 0 forces [Z/ℓ] = 0, so all prime-to-p-isogenous curves get equal classes.
- **K5. Every measure valued in a reduced ring**, since ν² = 0. This includes point counts over all F_{q^n}, ℓ-adic Euler characteristics, and Hodge, de Rham and crystalline (ASS) measures. "Twisted" point counts are not functions on K₀(Var_{F_q}): they depend on a chosen twist.
- **K5′ (b-route kill).** Products of ordinary CM curves with End = O_L (Dedekind). For O Dedekind, I₁ ⊕ … ⊕ I_n is determined by n and ∏I_j (Steinitz). The resulting monoid ring sits inside Z[Pic O][t], which is reduced since Z[G] ⊂ Q[G] is a product of fields. No nilpotents, only Poonen-type zero divisors.

**Reduction.** ν ≠ 0 holds unconditionally if

  **(Alb)** there is a group homomorphism α: K₀(Var_k) → Z[AV_k] with α[A] = [A] for abelian varieties A (or just α[E₁] ≠ α[E₂]).

Sufficiency is immediate from the definition of Z[AV_k]: [E₁] and [E₂] are distinct basis elements. Lemma 5 says why nothing weaker of "linear" type can work. Any detector of ν must be valued in a monoid ring of isomorphism classes, i.e. it must be non-additive in the realization. The only known constructions of such invariants (Larsen–Lunts, Joshi's Albanese measure on K₀^bl) pass through Bittner's presentation, hence through weak factorization or an equivalent birational input.

So in characteristic p, ν ≠ 0 is exactly as conditional as (Alb), and the first pass's PROVED-MOD-RES is the best available. Liu–Sebag (text extraction, l.50-56, 851-880) confirm that unconditionally in characteristic p only the dimension and the number of top components are known to be invariants of the class.

---

## 6. Question (c): L is a zero divisor in K₀(Var_{F̄_p}). CONDITIONAL (mod-res plus NU_p)

Let V = k⁷, k = F̄_p, and W ⊂ ∧²V^* a general 7-dimensional space of alternating forms. Put X_W := {T ∈ G(2, V) : w|_T = 0 ∀w ∈ W} and Y_W := PW ∩ Pf, where Pf is the locus of forms of rank ≤ 4.

**Theorem 6.** Assume **(NU_p)**: for general W, X_W or Y_W is not uniruled. Then L is a zero divisor in K₀(Var_{F̄_p}). **PROVED-MOD-RES given (NU_p).**

*Proof.*

1. *Borisov's identity holds in every characteristic.* His Props 2.4 and 2.8-2.11 (arXiv:1412.6194 l.~150-240) use the following:
   - Zariski-locally trivial fibrations with fibres P⁵, P⁶ or affine spaces;
   - frame bundles of vector bundles;
   - the fact that forms in Y_W have rank exactly 4 and those off Y_W rank exactly 6. The rank-≤2 locus has codimension 10 > 6 in P(∧²V^*), so a general PW misses it.
   None of this uses characteristic 0. Read "skew" as "alternating" when p = 2. So [X_W] − [Y_W] is killed by (L² − 1)(L − 1)L⁷.
2. *Smoothness and Calabi–Yau.*
   - X_W is a general codimension-7 linear section of G(2,7), hence smooth by Bertini for hyperplane sections, which holds in every characteristic.
   - K_X = (−7 + 7)H = 0.
   - Y_W is a general P⁶-section of Pf. Its singular locus (rank ≤ 2) has codimension 10, so Y_W lies in the smooth locus and is smooth by Bertini.
   - ω_Pf = O(−14) (Buchsbaum–Eisenbud resolution over Z), so K_Y = 0.
   - Degrees: H_X³ = deg G(2,7) = 42 and H_Y³ = deg Pf = 14.
   - Pic X_W = Z·H by Grothendieck–Lefschetz (SGA2 XII; the sections have dimension ≥ 3), in every characteristic.
3. *Not birational, in every characteristic.* Suppose X ⇢ Y is birational.
   - Let Γ be the normalized graph. For a prime divisor F on Γ exceptional over X, a(F, X) ≥ 1 because X is smooth.
   - K_Γ = p^*K_X + Σa(F,X)F = q^*K_Y + Σa(F,Y)F with K_X ~ 0 ~ K_Y. So D := Σ(a(F,X) − a(F,Y))F is principal, D = div(f).
   - p_*D = div_X(f) is ≤ 0: it has coefficient −a(F, Y) ≤ −1 on divisors of X that are exceptional over Y. Hence f is constant, D = 0, and no divisor of X is contracted. By symmetry the map is an isomorphism in codimension 1.
   - So Pic Y ≅ Pic X = Z·D_Y with D_Y := φ_*H_X, and H_Y = m·D_Y with m ≥ 1.
   - Section rings agree in codimension 1 on normal varieties: R(Y, D_Y) = R(X, H_X). So X = Proj R(X, H_X) = Proj R(Y, mD_Y) = Y.
   - Then the ample generator of Pic Y has cube 14/m³, which must be an integer, so m = 1. This gives 14 = 42, a contradiction.
4. *Stably birational implies birational, under (NU_p).* Suppose X × P^n ⇢ Y × P^n is birational with Y not uniruled.
   - For general x, the map P^n ⇢ Y is constant; otherwise images of lines would uniruled Y. So the composite X × P^n ⇢ Y factors as f ∘ pr_X with f: X ⇢ Y dominant.
   - Then X is not uniruled either: f is generically finite, so it would carry a uniruling to Y.
   - Symmetrically, we get g: Y ⇢ X with pr_X ∘ φ⁻¹ = g ∘ pr_Y.
   - Then pr_X = g ∘ f ∘ pr_X, so g ∘ f = id and f is birational, contradicting step 3.
   - The case where only X is assumed non-uniruled is symmetric.
5. *Conclude.*
   - By LL (MotivicFallout.md 2.2, PROVED-MOD-RES), K₀/(L) = Z[SB]. The image of a := ([X] − [Y])(L² − 1)(L − 1) is SB(X) − SB(Y) ≠ 0, so a ≠ 0.
   - L⁷ a = 0, so L is a zero divisor. ∎

**Proposition 6.2 (finite height implies not uniruled). PROVED-MOD-RES.** Let X be smooth projective of dimension n over F̄_p with H^n(X, WO_X) ⊗ Q ≠ 0. Then X is not uniruled. For a Calabi–Yau threefold, the hypothesis holds iff the Artin–Mazur formal group Φ³ has finite height. In particular it holds if Frobenius on H³(X, O_X) is nonzero (ordinary).

*Proof.* Let Z × P¹ ⇢ X be dominant with dim Z = n − 1.
1. Replace Z by a smooth projective alteration (de Jong, unconditional).
2. Resolve the closure of the graph by C-perf: this gives W smooth projective, birational to Z × P¹, with a morphism W → X that is dominant and generically finite.
3. Correspondences act on H^n(·, WO) ⊗ Q (CR), and push-pull equals multiplication by the degree. So H^n(X, WO)_Q ↪ H^n(W, WO)_Q.
4. By CR, H^n(W, WO)_Q = H^n(Z × P¹, WO)_Q. By Künneth for the slope-< 1 part of rigid cohomology, this is H^n(Z, WO)_Q ⊕ H^{n−1}(Z, WO)_Q ⊗ H¹(P¹, WO)_Q.
5. H^n(Z, WO) = 0 because n > dim Z, and H¹(P¹, WO) = 0. So H^n(X, WO)_Q = 0, a contradiction. ∎

**Missing statement, sharply.** (NU_p) ⇐ (H_p): *for one W over F̄_p, Frobenius on H³(X_W, O) (or on H³(Y_W, O)) is nonzero.* That is a Hasse-invariant nonvanishing for an explicit family, which is an open condition on W. It is not established here; it would need an explicit computation per p, outside this search's rules. Supersingular members can be unirational, as for supersingular K3 surfaces, so non-uniruledness genuinely needs this. The same gap blocks the K3 (Ito–Miura–Okawa–Ueda, Kuznetsov–Shinder) routes in characteristic p.

---

## 7. Question (d): does the characteristic-p nilpotent say anything about K₀(Var_C)?

**Direct transfer: KILLED.** The reasons:
1. There is no ring homomorphism K₀(Var_{F̄_p}) → K₀(Var_C).
2. Specialization maps go from characteristic 0 to characteristic p (motivic nearby fibres, Nicaise–Sebag), and possibly only modulo L − 1 or after localization. They send nilpotents to nilpotents but do not preserve nonvanishing, so they cannot carry ν upward or certify anything downward.
3. ν does not lift: a lift of a supersingular E has commutative End⁰ (Q or imaginary quadratic). So no lift of E₁, E₂ satisfies E₁ × E₁ ≅ E₁ × E₂ with E₁ ≇ E₂ in a way that survives (Poonen's commutative mechanism gives only zero divisors).

**What transfers is the mechanism** (Theorem 1 plus Lemma 2): a noncommutative endomorphism order failing the Eichler condition. Over C that is type III, which gives Theorem 3. **K₀(Var_C) is not reduced.** So the BCvS Question is answered in characteristic 0 by an argument independent of the Resolution project, and in characteristic p for every prime mod-res.

---

## 8. Exchange rates

- **For every, a correction.** MotivicFallout.md's "integral Chow motives detect ν" and X1's "separation restored by integral Chow motives" are wrong. Only monoid-ring observers (Z[SB], Z[AV]) separate. The Manin-project X1 analogue should read: "comparison = isomorphism" needs an observer valued in a non-reduced monoid ring of isomorphism classes, and no K₀ of an additive category suffices (Lemma 5).
- **Manin project / counting dichotomy.** Non-separativity of the monoid AV_k is decided by the arithmetic of End(A): the rank-1 class set versus its abelian (reduced-norm) quotient. This is a finite double-coset computation. Exchange: "is [A] − [B] nilpotent in Z[AV]?" is decidable from (End(A), P) data. A candidate decidable side for Effectivity.md's K₀ decision-problem list.
- **ArithmeticGeometry.md.** Lemma 2 is the same strong-approximation step as class-number-one for genera of M_n(B), n ≥ 2. It gives "every genus of abelian varieties isogenous to E^g, g ≥ 2, over F̄_p has one class" (§4 remark).

## 9. Open items, ranked

1. **Independent check of Theorem 3.** Check Shimura 1963 Thm 5 for type III with m = 3 (or m = 2 with non-square discriminant), so that End = maximal order. If confirmed, the BCvS Question is answered in characteristic 0. Also settle k = Q̄ via Masser's specialization theorem.
2. (Alb) without weak factorization in characteristic p, i.e. an unconditional ν ≠ 0. No route survives Lemma 5.
3. (H_p): a nonzero Hasse invariant for the Pfaffian–Grassmannian family over F̄_p. This makes "L is a zero divisor" PROVED-MOD-RES for that p.
4. Is K₀(Var_k) reduced when the base k is not algebraically closed but has no such A? Example: k = Q. A type III A with End_Q(A) = O is needed. Not examined.
