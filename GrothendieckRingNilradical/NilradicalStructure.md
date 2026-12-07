# Structure of the nilradical of K₀(Var_C)

2026-12-06. Informal written proofs. Not audited.
Input: `GrothendieckRingNotReduced/Proof.md` (Theorem 3: x = [A_I] − [A], x² = 0, x ≠ 0) and `ResolutionFallout/GrothendieckRingNilpotents.md` (Lemma 5: additive invariants are blind).

## Headline results (ranked)

1. **The nilradical of K₀(Var_C) is not nilpotent. It has unbounded nilpotency index, it is not finitely generated, and it contains a free abelian group of rank 2^ℵ₀.** For pairwise non-isogenous A₁,…,A_n of the Theorem 3 kind, (x₁+…+x_n)^n = n!·x₁⋯x_n ≠ 0 and (x₁+…+x_n)^{n+1} = 0. The subring Z[x_t : t ∈ T]/(x_t²), on 2^ℵ₀ generators, embeds in K₀(Var_C). Status: **PROVED** (same inputs as Theorem 3). §1.
2. **Z[AV_C] is a subring of K₀(Var_C).** The map from the monoid ring of isomorphism classes of abelian varieties, under ×, to K₀(Var_C) is injective, and Larsen–Lunts is injective on its image. The same holds for the monoid NRC of smooth projective varieties with no rational curves. So nil(Z[AV_C]) ⊂ nil(K₀). **PROVED.** §2.
3. **The nilradical of any Z[S], S a commutative monoid.** nil(Z[S]) = ker(Z[S] → Z[S/ρ]) = ⊕ over ρ-classes κ of the augmentation-zero part of Z[κ]. Here ρ is the least separative congruence, and s ρ t ⟺ s − t is nilpotent. Z[S] is reduced ⟺ S is separative (2s = s+t = 2t ⇒ s = t). **PROVED**, modulo one cited classical structure theorem: separative ⟺ semilattice of cancellative semigroups (Hewitt–Zuckerman 1956; Clifford–Preston Vol. I §4.3). §3.
4. **Exact description of nil(Z[AV_C]).** For abelian varieties A and B over C, the following are equivalent:
   - [A] − [B] is nilpotent;
   - A × A ≅ A × B;
   - B is in the genus of A, and the locally free rank-1 End(A)-module Hom(A,B) has trivial class in Cl(End A) := nrd(Ê^×)/(nrd(E^×)·nrd(End(A)^^×)), where E = End⁰(A).

   In that case A² ≅ AB ≅ B², so ([A]−[B])² = 0. nil(Z[AV_C]) is free abelian on {[B] − [A_κ]}, and every ρ-class κ squares to zero (I_κ² = 0). **PROVED** (inputs: strong approximation, Bass's GL_n = E_n·GL_1 for semilocal rings, Krull–Schmidt over Z_ℓ-orders, Serre tensor). §4.
5. **Only Eichler failure produces nilpotents. Over C that means a type III simple factor of multiplicity exactly one.** A non-trivial ρ-class exists at A only if E = End⁰(A) has a simple factor that is a totally definite quaternion algebra. Over C this happens exactly when A has a simple isogeny factor S of type III occurring with multiplicity 1. Types I, II and IV, and type III with multiplicity ≥ 2, give no nilpotents: at most Poonen-type zero divisors. So **no abelian variety of dimension ≤ 3 is involved in any nilpotent of Z[AV_C].** **PROVED.** §5. Dimension 4 is reached if the m = 2, non-square-discriminant PEL family has End = O (the Totaro audit cited in the brief), so the minimum is then exactly 4: **CONDITIONAL** on that audit.
6. **Sharp nilpotency index.** For f ∈ nil(Z[AV_C]), f^{|T(f)|+1} = 0. Here T(f) is the set of isogeny classes of type III simple factors that occur with multiplicity one in some member of supp(f). The bound is attained. **PROVED.** §6. This includes the **absorption lemma**: if A ρ A′ and B contains every multiplicity-one type III factor of A, then A × B ≅ A′ × B.
7. **Annihilators.** All parts **PROVED**, §7:
   - x·[B] = 0 for every abelian variety B with Hom(A,B) ≠ 0, so x is killed by a non-nilpotent element.
   - x·[X] ≠ 0 for every smooth projective X with Hom(A, Alb(MRC(X))) = 0, for every curve of genus ≥ 1, and for every product of curves of genus ≥ 2. The genus ≥ 2 case holds even when A is a factor of J(C), although x·[J(C)] = 0 in that case.
   - No nonzero y ∈ Z[AV_C] annihilates nil(K₀).
   - nil(K₀) is not a prime ideal: Poonen's (A+B)(A−B) = 0 survives modulo nil.
8. **Detection by Z[SB].** LL detects every nilpotent ⟺ nil(K₀) ∩ L·K₀ = 0, which implies x·L = 0 for all x of Theorem 3. The image LL(nil K₀) lies in nil(Z[SB]). Every nilpotent in Z[AV] or Z[NRC] is detected. **PROVED (equivalences). The statements themselves are OPEN.** §8.
9. **Non-cancellation without nilpotence.** (AV_C itself is not separative, by item 3 and the type III nilpotents; this example shows that cancellation also fails between classes that are not nilpotent-related.) E₁ × E_K ≅ E₂ × E_K with E₁ ≇ E₂, where End E_i = Z[3i] and End E_K = Z[i]. Then [E₁] − [E₂] is a non-nilpotent zero divisor killed by [E_K]. So ρ is strictly smaller than stable isomorphism on AV_C. **PROVED.** §9.
10. **x·L.** Only equivalences are recorded here, the question is treated in LocalizationAndDerivedEquivalence.md. **OPEN.** §8.

---

## 0. Notation and cited inputs

- AV = AV_C is the monoid of isomorphism classes of complex abelian varieties under ×. SB is the monoid of stable birational classes of smooth projective varieties. LL: K₀(Var_C) → Z[SB] is the Larsen–Lunts map, with kernel L·K₀.
- For an order Γ in a semisimple Q-algebra E: Ê = E ⊗ A_f and Γ̂ = Γ ⊗ Ẑ. Γ_ℓ = Γ ⊗ Z_ℓ is semilocal.
- **(SA)** Strong approximation (Kneser, Platonov): if G′ is simply connected semisimple over Q and no Q-simple factor has compact real points, then G′(Q)·U = G′(A_f) for every open U.
  - For E semisimple, SL_1(E) = ∏ R_{Z_i/Q} SL_1(E_i). A factor with E_i a field is trivial. A factor R SL_1(E_i) has compact real points iff E_i is a totally definite quaternion algebra over a totally real Z_i. **Eichler condition**: no such factor. M_n(D) with n ≥ 2 always satisfies it.
- **(Bass)** For a semilocal ring R, GL_n(R) = E_n(R)·diag(R^×,1,…,1) (Bass, *Algebraic K-theory*, Ch. V §9; cited from memory).
  - Applied to Γ_ℓ and to E: nrd(GL_n(Γ_ℓ)) = nrd(Γ_ℓ^×) and nrd(GL_n(E)) = nrd(E^×).
- **(KS)** Krull–Schmidt for f.g. modules over a Z_ℓ-algebra finite as a module (Curtis–Reiner I, (6.12); cited from memory).
- **(T)** The Serre tensor construction P ↦ P ⊗_Γ A, Γ = End(A). It is additive and fully faithful from f.g. projective right Γ-modules to abelian varieties, with essential image add(A), the direct summands of the powers A^n. H₁(P ⊗_Γ A) = P ⊗_Γ H₁(A).
- **(MRC)** Kollár–Miyaoka–Mori, and Graber–Harris–Starr: the MRC quotient R(X) of a smooth projective X is non-uniruled, a birational invariant, and R(X × P^m) = R(X). Hence stably birational non-uniruled varieties are birational.
- **(NRC)** A rational map from a smooth variety to a projective variety with no rational curves is a morphism (Kollár–Mori, *Birational geometry*, Cor. 1.5; from memory). So a birational map between smooth projective varieties with no rational curves is an isomorphism.

Citations marked "from memory" were not re-read here. Parker–Gilmer, Michigan Math. J. 22 (1975) 97–108, is the standard reference on nilpotents of commutative semigroup rings. I located it only through Gilmer–Heitmann, PJM 85 (1979), ref. [7], which cites its Cor. 2.3 for reducedness when S is torsion-free and R is a field of characteristic p. I did **not** read Parker–Gilmer, so §3 gives a self-contained proof rather than citing its criterion. The BCvS note (arXiv 2509.10464) was read. It has no structure statements beyond its Question.

---

## 1. Unbounded nilpotency index. PROVED

**Setting.** Let B be definite quaternion over Q with h(O) ≥ 2 for a maximal order O (for example disc 11), and let I be a non-principal right ideal. Let S be the 3-dimensional Shimura variety of the m = 3 PEL family of (Sh) in Proof.md.

**Lemma 1.1.** There is a set T with |T| = 2^ℵ₀ and complex abelian 6-folds A_t, t ∈ T, such that End(A_t) = O and the A_t are pairwise non-isogenous.

*Proof.*
- The points of S(C) with End ⊋ O form a countable union of proper closed subvarieties. So the good set G ⊂ S(C) has cardinality 2^ℵ₀.
- Fix a point s. The points whose fibre is isogenous to A_s form a countable set:
  - the targets A_s/K, for K a finite subgroup, are countably many up to isomorphism;
  - a fixed isomorphism class occurs at countably many points, since polarizations, O-actions and level structures are countable.
- Choose a maximal pairwise non-isogenous subset of G by Zorn's lemma. G is a union of the countable isogeny classes of its members, so the subset has cardinality 2^ℵ₀. ∎

Each A_t is simple, because End⁰ = B is a division algebra. Put A′_t := I ⊗_O A_t and x_t := [A′_t] − [A_t]. Then x_t² = 0 by Proof.md Theorem 1(i).

**Lemma 1.2 (products).** Let F ⊂ T be finite and σ: F → {0,1}. Put Y_{F,σ} := ∏_{t∈F} A_t^{σ(t)}, with A_t^0 = A_t and A_t^1 = A′_t.
- (a) End(∏_{t∈F} A_t) = ∏_{t∈F} O.
- (b) Y_{F,σ} ≅ Y_{F′,σ′} ⟺ (F,σ) = (F′,σ′).

*Proof.*
- (a) Hom(A_s, A_t) = 0 for s ≠ t, because a nonzero homomorphism between simple abelian varieties is an isogeny.
- (b) The set of isogeny classes of simple factors of Y_{F,σ} is F, and A′_t is isogenous to A_t, so F is recovered.
  - Given an isomorphism φ: Y_{F,σ} → Y_{F,σ′}, every off-diagonal block Hom(A_s^{σ(s)}, A_t^{σ′(t)}), s ≠ t, is zero.
  - So φ is diagonal, and each block is an isomorphism A_t^{σ(t)} ≅ A_t^{σ′(t)}.
  - A′_t ≇ A_t by (T), since I ≇ O. Hence σ = σ′. ∎

**Theorem 1.3.**
- (i) For a finite F ⊂ T, x_F := ∏_{t∈F} x_t = Σ_σ (−1)^{|F|−|σ|} [Y_{F,σ}], where |σ| = Σ_t σ(t), and LL(x_F) ≠ 0.
- (ii) The ring map Z[X_t : t ∈ T]/(X_t²) → K₀(Var_C), X_t ↦ x_t, is injective.
- (iii) For |F| = n, f_F := Σ_{t∈F} x_t satisfies f_F^n = n!·x_F ≠ 0 and f_F^{n+1} = 0.
- (iv) nil(K₀(Var_C)) has elements of every nilpotency index. It is not nilpotent, not of bounded index and not finitely generated as an ideal. Its Z-rank is 2^ℵ₀.

*Proof.*
- (i) Expand the product. For abelian Y, Alb(Y × P^m) = Y, and the Albanese is a birational invariant of smooth projective varieties. So SB(Y) determines Y, and by Lemma 1.2(b) the 2^{|F|} classes SB(Y_{F,σ}) are distinct basis elements of Z[SB].
- (ii) The monomials X_F, F finite (X_∅ = 1), form a Z-basis of the source.
  - LL(x_F) is supported on {SB(Y_{F,σ})}_σ, with coefficients ±1.
  - The support determines F (Lemma 1.2(b)), so supports for different F are disjoint.
  - Hence the images are Z-linearly independent.
- (iii) The x_t commute and square to 0. By the multinomial theorem, f^n = Σ n!/(e₁!⋯e_n!) ∏ x_t^{e_t}, and only the terms with all e_t ≤ 1 survive. For exponent n this leaves only e ≡ 1, with coefficient n!. For exponent n+1 no term survives.
  - n!·x_F ≠ 0 because Z[SB] is torsion-free and LL(x_F) ≠ 0.
- (iv) Index n+1 is realized by f_F.
  - A finitely generated nil ideal of a commutative ring is nilpotent. With k generators of index ≤ N, the (k(N−1)+1)-st power vanishes.
  - Rank: by (ii), the x_t are independent. K₀ has cardinality 2^ℵ₀. ∎

*Exchange rate.* An element of nilpotency index n+1 costs n pairwise non-isogenous type III varieties with Eichler-failing End. Its support is 2^n abelian varieties of dimension 6n, or 4n under the m = 2 audit. §6 shows this is optimal.

---

## 2. Z[AV] and Z[NRC] inside K₀(Var_C). PROVED

**Proposition 2.1.** The ring maps Z[AV] → K₀(Var_C) → Z[SB] have injective composite. So does Z[NRC] → K₀ → Z[SB]. Here NRC is the monoid, under ×, of isomorphism classes of smooth projective varieties containing no rational curve.

*Proof.*
- Both are monoid rings mapped by X ↦ SB(X), so it suffices that SB is injective on the monoid.
- AV: SB(A) = SB(B) ⇒ A ≅ Alb(A × P^a) ≅ Alb(B × P^b) ≅ B.
- NRC is closed under ×, since a rational curve in X × Y projects to a rational curve or a point in each factor.
- NRC: SB(X) = SB(Y) implies X and Y are birational by (MRC), since varieties with no rational curves are non-uniruled. Then X ≅ Y by (NRC). ∎

**Corollary 2.2.**
- nil(Z[AV]) ⊂ nil(Z[NRC]) ⊂ nil(K₀(Var_C)). These inclusions are injective and preserve nilpotency index.
- LL is injective on these subrings, so every nilpotent in them is detected by Z[SB].
- nil(Z[NRC]) ⊇ nil(Z[AV])·Z[NRC]. Whether this is an equality is **OPEN** (§10, item 3).

---

## 3. Nilradical of a commutative monoid ring. PROVED, modulo the Hewitt–Zuckerman structure theorem

Let S be a commutative monoid, written additively. S is *separative* if 2s = s+t = 2t implies s = t.

**Lemma 3.1.** ρ := {(s,t) : s − t is nilpotent in Z[S]} is a congruence, and S/ρ is separative.

*Proof.*
- ρ is an equivalence relation: a sum of nilpotents is nilpotent in a commutative ring.
- It is compatible with +: (s+u) − (t+u) = u(s−t).
- Separativity of S/ρ: suppose 2a ρ (a+b) ρ 2b. Then (a−b)² = (2a − (a+b)) − ((a+b) − 2b) is nilpotent, so a − b is nilpotent and a ρ b. ∎

**Lemma 3.2.** If S is separative, then Z[S] is reduced.

*Proof.*
- (HZ) S separative ⟺ S is a semilattice Y of cancellative semigroups S_α (Hewitt–Zuckerman, Trans. AMS 83 (1956); Clifford–Preston Vol. I, §4.3, Thm 4.16; cited, numbering from memory).
- Let f ≠ 0 be nilpotent. Its support meets finitely many components. Choose α maximal among them in the semilattice order (β ≥ α ⟺ αβ = α).
- F_α := ⋃_{β≥α} S_β is a filter: a subsemigroup with s + t ∈ F_α ⇒ s, t ∈ F_α. So S ∖ F_α is an ideal, and Z[S] → Z[F_α], killing S ∖ F_α, is a ring homomorphism.
- The image of f is its S_α-part f_α. This is nonzero by maximality of α, and nilpotent in Z[S_α].
- S_α is cancellative and embeds in its group of differences G. Z[G] ⊂ Q[G] is reduced, because Q[G] is a direct limit of Laurent polynomial rings over products of fields.
- Contradiction. ∎

The converse is trivial: if 2s = s+t = 2t and s ≠ t, then (s−t)² = 0 and s − t ≠ 0.

**Theorem 3.3.** nil(Z[S]) = ker(Z[S] → Z[S/ρ]) = ⊕_κ Z[κ]⁰, where κ runs over the ρ-classes and Z[κ]⁰ is the augmentation-zero part. So nil(Z[S]) is free abelian on {s − s_κ : s ∈ κ ∖ {s_κ}}.

*Proof.*
- ⊇: the kernel is spanned by the differences s − t with s ρ t, which are nilpotent by definition of ρ.
- ⊆: Z[S/ρ] is reduced by 3.1 and 3.2. ∎

*Remark.* The least separative congruence is contained in ρ, and every congruence with separative quotient contains it, so ρ equals it. Characteristic p is not needed here: our coefficient ring is Z.

---

## 4. The separative congruence on AV_C. PROVED

**Definition.** B is in the genus of A if, for every prime ℓ, Hom(A,B) ⊗ Z_ℓ contains an isomorphism T_ℓA → T_ℓB. Its inverse then lies in Hom(B,A) ⊗ Z_ℓ, because Hom ⊗ Z_ℓ → Hom(T_ℓ, T_ℓ) has torsion-free cokernel (Mumford, *Abelian Varieties* §19, Thm 3).

**Lemma 4.1 (genus = rank-1 locally free class set).** Let Γ = End(A). The map B ↦ H_B := Hom(A,B) is a bijection from the isomorphism classes in genus(A) to LF₁(Γ) = E^× \ Ê^× / Γ̂^×, the locally free rank-1 right Γ-modules. Its inverse is H ↦ H ⊗_Γ A.

*Proof.*
- H_B ⊗ Z_ℓ = u∘Γ_ℓ, with u an isomorphism. So H_B is locally free of rank 1, hence projective.
- The evaluation map H_B ⊗_Γ A → B is an isomorphism:
  - on H₁ it is H_B ⊗_Γ H₁(A) → H₁(B), by (T);
  - after ⊗ Z_ℓ this is uΓ_ℓ ⊗ H₁(A)_ℓ → H₁(B)_ℓ, which is u, an isomorphism;
  - a homomorphism of complex tori that is an isomorphism on H₁ is an isomorphism.
- Injectivity follows from full faithfulness in (T). ∎

**Lemma 4.2 (genus theorem under Eichler; Jacobinski/Fröhlich, reproved).** Let Λ be a Z-order, M a Λ-lattice, E_M = End(QM) and U = Aut(M̂). Suppose E_M satisfies the Eichler condition. Then gM̂ ∩ QM ↦ nrd(g) is a bijection

  genus(M)/≅ → nrd(Ê_M^×) / (nrd(E_M^×) · nrd(U)).

*Proof.*
- genus(M) = E_M^× \ Ê_M^× / U. A lattice N with N_ℓ ≅ M_ℓ for all ℓ has QN ≅ QM, since semisimple multiplicities can be read off after ⊗ Q_ℓ.
- Suppose nrd(h) = nrd(γ)·nrd(g)·nrd(k), with γ ∈ E_M^× and k ∈ U.
- Put h′ = γ^{-1}hk^{-1}. Then h′g^{-1} ∈ SL_1(Ê_M).
- By (SA), h′g^{-1} = δu with δ ∈ SL_1(E_M) and u ∈ gUg^{-1}.
- So h ∈ E_M^× g U. ∎

**Corollary 4.3 (higher rank).** For any Z-order Γ and r ≥ 2, locally free rank-r Γ-modules are classified by r together with a class in

  Cl(Γ) := nrd(Ê^×) / (nrd(E^×) · nrd(Γ̂^×)).

The class map is additive under ⊕.
- Rank-1 modules map onto Cl(Γ), and the map is bijective if E satisfies Eichler.
- *Proof.* Apply 4.2 with M = Γ^r. E_M = M_r(E) satisfies Eichler for r ≥ 2, and nrd(GL_r(Γ̂)) = nrd(Γ̂^×) and nrd(GL_r(E)) = nrd(E^×) by (Bass). Block-diagonal matrices give additivity. ∎

**Theorem 4.4 (ρ on AV_C).** For complex abelian varieties A and B, with Γ = End(A), the following are equivalent:
- (1) [A] − [B] is nilpotent in Z[AV];
- (2) A × A ≅ A × B;
- (3) B ∈ genus(A) and [Hom(A,B)] = 1 in Cl(Γ).

If they hold, A² ≅ AB ≅ B².

*Proof.*
- (3) ⇒ (2) and the last claim. Put H = Hom(A,B), so B ≅ H ⊗ A (Lemma 4.1).
  - The modules Γ², Γ ⊕ H and H ⊕ H are locally free of rank 2, with classes 1, [H] and [H]² in Cl(Γ). All three are trivial.
  - By 4.3 they are isomorphic. Apply ⊗A to get A² ≅ AB ≅ B².
- (2) ⇒ (1): from A² ≅ AB ≅ B², which (2) implies through (3) as follows.
  - (2) gives genus by (KS) applied to the projective End(A×B)_ℓ-modules attached to A and B.
  - Then (Γ ⊕ H) ⊗ A ≅ Γ² ⊗ A, so Γ ⊕ H ≅ Γ² by full faithfulness, so [H] = 1.
  - Hence (2) ⇒ (3), and (3) gives A² ≅ AB ≅ B². Therefore ([A]−[B])² = 0.
- (1) ⇒ (3).
  - Genus: Z[AV] → Z[K(AV)], with K(AV) the group completion, is a ring map into a reduced ring, the group ring of an abelian group. So [A] = [B] in K(AV), that is A × C ≅ B × C for some C.
  - (KS) over End(A×B×C)_ℓ gives B ∈ genus(A).
  - Class: B ≅ H ⊗ A lies in add(A). V(Γ) → AV is an injective monoid map by (T), so Γ − H is nilpotent in Z[V(Γ)] and hence in Z[LF(Γ)].
  - The monoid map LF(Γ) → {0} ∪ (Z_{≥1} × Cl(Γ)), P ↦ (rank, class), is well defined by 4.3. It induces Z[LF(Γ)] → Z[Cl(Γ)][t], a reduced ring, sending Γ − H ↦ t(1 − [H]).
  - Nilpotent in a reduced ring means 0, so [H] = 1. ∎

**Corollary 4.5.**
- nil(Z[AV_C]) = ⊕_κ Z[κ]⁰ (Theorem 3.3), where κ runs over the ρ-classes, i.e. the fibres of LF₁(End A) → Cl(End A), transported by Lemma 4.1.
- I_κ := Z[κ]⁰ has I_κ² = 0: for s, s′, t, t′ ∈ κ, all four products st, st′, s′t, s′t′ are isomorphic to s², by Theorem 4.4.
- I_κ·I_λ ⊂ I_{κλ}.
- Every nilpotent of Z[AV] is a sum of square-zero elements.

---

## 5. Which varieties carry nilpotents. PROVED, with one CONDITIONAL existence statement

**Theorem 5.1.** If End⁰(A) satisfies the Eichler condition, then the ρ-class of A is {A}.

*Proof.* LF₁(Γ) → Cl(Γ) is bijective by 4.2 with M = Γ. So the fibre through Γ is {Γ}, and Lemma 4.1 transports this to the ρ-class. ∎

**Corollary 5.2 (over C).** Write End⁰(A) = ∏ M_{n_i}(D_i), with D_i = End⁰(S_i) for the simple isogeny factors S_i, which occur with multiplicity n_i.
- Eichler fails ⟺ some n_i = 1 with D_i a totally definite quaternion algebra over a totally real field. By the Albert classification, that is exactly type III.
- Type I is a field. Type II is a totally indefinite quaternion algebra. Type IV has a CM centre, which is not totally real.
- So nilpotents in Z[AV_C] involve only A with a multiplicity-one type III factor.
- Type III requires dim S ≥ 4: m ≥ 2, since m = 1 is exceptional in Shimura's Thm 5. Hence **no abelian variety of dimension ≤ 3 lies in a non-trivial ρ-class.** By §2 the same holds in K₀.

**Not every Eichler failure produces nilpotents.** The fibre of LF₁(Γ) → Cl(Γ) must be non-trivial. For a maximal order O in a totally definite quaternion algebra D over a totally real field F:
- Cl(O) = Cl⁺(F), the narrow class group, by Hasse–Schilling–Maass and nrd(Ô^×) = Ô_F^×;
- so a non-trivial fibre ⟺ h(O) > h⁺(F).
- Over Q this reads h(O) ≥ 2, i.e. disc(D) ∉ {2,3,5,7,13}. By the Eichler mass formula this holds for all but finitely many D over each F.

**Non-maximal orders (CONDITIONAL).**
- Every order Λ ⊂ D (D definite over Q) is End of a complex abelian 6-fold. Take the PEL family with lattice Λ³ ⊂ D³: the very general member has End⁰ = D, and End = {b : bΛ³ ⊂ Λ³} = Λ.
- Hypothesis: Shimura's family exists for an arbitrary Λ-lattice. Integrality of the Riemann form is reached by scaling.
- Then nilpotents arise exactly when h(Λ) > |Cl(Λ)|, where Cl(Λ) = Ẑ^×/nrd(Λ̂^×).
- Eichler orders have Cl(Λ) = 1, so the condition is type number of the class set > 1 in the usual sense. **Exchange:** this gives nilpotents even from D with h(O_max) = 1. For example, Eichler orders of level N in B_{2,∞} with class number > 1 for N large.

**Non-simple A.** For A = S × A′ with S type III, multiplicity one, and Hom(S,A′) = 0, End = O_S × End(A′) when the order splits. Then the fibre is fibre(O_S) × fibre(End A′). Non-split orders, where A is not a product, are covered by Theorem 4.4 directly.

---

## 6. Sharp nilpotency index and the absorption lemma. PROVED

For A, let T(A) be the set of isogeny classes of type III simple S occurring in A with multiplicity one. For f ∈ Z[AV], let T(f) = ⋃_{A∈supp f} T(A).

**Lemma 6.1 (absorption).** Suppose A ρ A′ and every S ∈ T(A) has Hom(S,B) ≠ 0. Then A × B ≅ A′ × B.

*Proof.*
- Set-up:
  - By Lemma 4.1, A′ ≅ H ⊗ A with H ↔ g_A ∈ Ê_A^× and nrd(g_A) ∈ nrd(E_A^×)·nrd(Γ̂_A^×).
  - Let M = H₁(A) ⊕ H₁(B) and E = End⁰(A×B) = E₁ × E₂, where E₁ collects the isotypic factors meeting A.
  - Every factor of E₁ satisfies Eichler: a factor M_1(D) of E_A becomes M_{1+j}(D) with j ≥ 1 by hypothesis, and factors that already satisfied Eichler still do.
- The twist A′ × B corresponds to g = (g_A, 1_B) ∈ Ê₁^× × {1}.
- U := Aut(M̂) ∩ (Ê₁^× × 1) is open in Ê₁^× and contains Γ̂_A^× acting on the summand H₁(A).
- nrd_{E₁}(g) = nrd_{E_A}(g_A) ∈ nrd(E_A^×)·nrd(Γ̂_A^×), and the right-hand side is contained in nrd(E₁^×)·nrd(U).
- (SA) for SL_1(E₁) and the argument of 4.2 give g ∈ (E₁^× × 1)·U. So A × B ≅ A′ × B. ∎

**Theorem 6.2.** For f ∈ nil(Z[AV]), f^{|T(f)|+1} = 0, and the bound is attained (§1).

*Proof.*
- Write f = Σ_κ f_κ with f_κ ∈ I_κ. Then f^N is a sum of products P = ∏_{i=1}^N (A_i − A′_i) with A_i ρ A′_i. Each A_i lies in supp f, or in the support of an element of I_κ, and has the same T-set as A_i′, since they are isogenous.
- Fix i. Expanding ∏_{j≠i}, every term C is a product of A_j or A′_j for j ≠ i, and all such C share one isogeny type.
- If every S ∈ T(A_i) occurs in some A_j, j ≠ i, then (A_i − A′_i)·C = 0 for each C by Lemma 6.1. So P = 0.
- Hence P ≠ 0 forces, for each i, some S_i ∈ T(A_i) that occurs in no A_j with j ≠ i. The S_i are then pairwise distinct, so N ≤ |T(f)|. ∎

*Consequences.*
- Products of nilpotents sharing their Eichler-failing factor vanish. For example, x_I·x_J = 0 for any two right ideals I, J of the same O, since rank-2 modules are free.
- The span of the {x_I} over the h(O) − 1 non-trivial classes is a square-zero ideal of the subring generated by add(A), and it is annihilated by every positive-rank element of add(A).

---

## 7. Annihilators and prime-ness. PROVED

**7.1.** x·[B] = 0 if Hom(A,B) ≠ 0. This is Lemma 6.1 with A′ = A_I, and T(A) = {A}. In particular x·[A] = 0, while [A] is not nilpotent, since LL([A])^n = SB(A^n) ≠ 0.

**7.2.** If Hom(A,B) = 0, then x·[B] ≠ 0. A_I × B ≇ A × B by the diagonal argument of Lemma 1.2, and then apply §2.

**7.3.** Let X be smooth projective with Hom(A, Alb R(X)) = 0, where R(X) is the MRC quotient. Then LL(x·[X]) ≠ 0.

*Proof.*
- Suppose SB(A_I × X) = SB(A × X). R(A_I × X) = A_I × R(X), so A_I × R(X) is birational to A × R(X) by (MRC).
- Taking Albanese varieties, A_I × Alb R(X) ≅ A × Alb R(X).
- The A-isotypic parts force A_I ≅ A, as in 7.2. Contradiction. ∎

This covers rationally connected X, where R(X) is a point, and X with A not an isogeny factor of Alb(R(X)).

**7.4.** If C is a curve of genus ≥ 2, or a product of such curves, then x·[C] ≠ 0, **even if A is an isogeny factor of J(C)**. Compare 7.1: x·[J(C)] = 0 in that case.

*Proof.*
- A_I × C and A × C contain no rational curves. So by (MRC) and (NRC), equal SB classes would give an isomorphism φ.
- Every morphism from an abelian variety to C is constant. So φ(a,c) = (f(a,c), h(c)).
- Bijectivity of φ forces h to be bijective, and each a ↦ f(a,c) to be a bijective morphism A_I → A of smooth varieties in characteristic 0, hence an isomorphism.
- Then A_I ≅ A, a contradiction. ∎

For genus 1, Hom(A, E) = 0, so 7.2 applies.

**7.5.** No nonzero y ∈ Z[AV] annihilates all the x_t of §1.

*Proof.*
- supp(y) involves finitely many isogeny classes. Choose t outside them.
- The terms B × A′_t (B ∈ supp y) are pairwise distinct and distinct from every B′ × A_t, by the isotypic argument.
- So y·x_t = 0 forces y = 0. ∎

For general y ∈ K₀ one only gets LL(y)·SB(A_t) = 0 for generic t. Whether ·SB(A_t) is injective on Z[SB] is **OPEN**. The obstruction is a non-uniruled Y′ containing a 3-dimensional family of the A_t, such as the total space of the PEL family.

**7.6.** nil(K₀) is not prime.
- Take Poonen's example: E, E′ with End = O_K, h_K = 2, and Hom(E, E′) ↔ the non-trivial class.
- Then E² ≅ E′², so (E + E′)(E − E′) = 0.
- E − E′ is not nilpotent by Theorem 4.4, since [H] ≠ 1 in Pic(O_K) = Cl(O_K).
- E + E′ is not nilpotent, since its image in Z[K(AV)] is nonzero. ∎

---

## 8. Detection by Z[SB], and x·L

**8.1. PROVED.** LL detects every nilpotent ⟺ nil(K₀) ∩ L·K₀ = 0. If so, x·L = 0 for every x of Theorem 3, since x·L ∈ nil ∩ (L). Contrapositive: **x·L ≠ 0 would give a nilpotent invisible to every known observer.** Z[SB] cannot see it, and Lemma 5 rules out every additive invariant.

**8.2. PROVED.** LL(nil K₀) ⊂ nil(Z[SB]).
- By Theorem 3.3, nil(Z[SB]) = ⊕ Z[κ]⁰ over the classes of the least separative congruence on SB: σ ρ τ ⟺ σ² = στ = τ².
- All nilpotents of Z[AV] and Z[NRC] are detected (§2).
- **OPEN:** LL(nil K₀) = nil(Z[SB]), i.e. whether every nilpotent of Z[SB] lifts to a nilpotent.

**8.3. Non-abelian stably-birational nilpotents. Partly PROVED, the rest OPEN.**
- Nilpotents supported on non-abelian varieties exist, for example x·[C] with C of genus ≥ 2 (7.4). But they lie in the ideal nil(Z[AV])·K₀.
- *Open question:* is nil(Z[SB]) generated by the image of nil(Z[AV])?
- A counterexample would need one of:
  - (i) rationally connected X, Y with SB(X)² = SB(X)SB(Y) = SB(Y)² and SB(X) ≠ SB(Y);
  - (ii) non-uniruled varieties with non-unique product decompositions not explained by abelian factors.
- *No-go for detecting (i):* every known stable-birational invariant of RC varieties (Brauer group, unramified cohomology, CH₀-torsion) is group-valued and Künneth-additive. So it is a "linear" observer and blind to such pairs, by the argument of Lemma 5. Only a monoid-ring observer could see them, and none is known beyond SB itself.

**8.4. x·L: OPEN, see LocalizationAndDerivedEquivalence.md.** What the structure theory says:
- x·L = 0 ⟺ [A_I × A¹] = [A × A¹] ⟺ x·[P¹] = x.
- A_I × A¹ ≇ A × A¹: abelian varieties contain no A¹, so any isomorphism respects the A¹-fibres (Iitaka–Fujita-type cancellation). So x·L = 0 would need a genuine cut-and-paste identity.
- x·L·[B] = 0 for every B with Hom(A,B) ≠ 0.
- x·L is nilpotent and lies in ker LL.

---

## 9. Non-cancellation without nilpotence in AV_C. PROVED

Let R = Z[3i], of conductor 3 in O_K = Z[i]. Then Pic R ≅ Z/2 and Pic O_K = 1. Let 𝔞 be a non-principal invertible R-ideal, E₁ = C/R, E₂ = C/𝔞 and E_K = C/O_K.
- Abelian varieties isogenous to E_K^n correspond to R-lattices in K^n. Homomorphisms are the K-linear maps preserving the lattices, which are exactly the R-linear maps.
- R ⊕ O_K and 𝔞 ⊕ O_K lie in the same genus. E_M = M₂(K) satisfies Eichler. U ⊇ diag(R̂^×, Ô_K^×), so nrd(U) ⊇ Ô_K^×.
- Lemma 4.2 gives one class in this genus, since K̂^×/(K^×·Ô_K^×) = Pic O_K = 1. Hence E₁ × E_K ≅ E₂ × E_K.
- But [Hom(E₁,E₂)] = [𝔞] ≠ 1 in Cl(R) = Pic R. So E₁ − E₂ is not nilpotent by Theorem 4.4, and E₁ ≇ E₂.
- **So ρ ⊊ stable isomorphism on AV_C**, and [E₁] − [E₂] is a non-nilpotent zero divisor killed by [E_K].
- The general relation between ρ and stable isomorphism is: A ρ B ⟹ A ≡_st B, and the converse can fail. The reason is that nrd of Aut(M̂) for M = H₁(A × C) can exceed nrd(Γ̂_A^×) on the factors of A.

---

## 10. Open items, ranked

1. **nil(K₀) ∩ L·K₀ = 0?** This is equivalent to "LL detects all nilpotents" and implies x·L = 0 (see LocalizationAndDerivedEquivalence.md). The interface: x·L ≠ 0 ⟹ undetectable nilpotents.
2. **Is LL(nil K₀) = nil(Z[SB])**, and is nil(Z[SB]) generated by abelian-variety nilpotents? (8.3)
3. **nil(Z[NRC]) = nil(Z[AV])·Z[NRC]?** This would follow from a unique-decomposition statement for non-uniruled varieties without rational curves, modulo abelian factors.
4. **Is ·SB(A_t) injective on Z[SB]?** This would extend 7.5 to all of K₀.
5. Dimension 4: confirm the m = 2, non-square-discriminant PEL family has very general End equal to the maximal order. This settles minimum dimension 4.
6. Shimura's construction for non-maximal Λ-lattices (§5 CONDITIONAL).
7. Characteristic-p analogue of Theorems 4.4 and 6.2, with T_ℓ plus Dieudonné modules replacing H₁. The algebra is unchanged, and supersingular E with End = O_{B_{p,∞}} gives T-sets at dimension 1. Expected to be routine, but not written.

## Dead ends and no-gos (for further work)

- **KILLED: "nil(K₀) is nilpotent / of bounded index / finitely generated"** (§1).
- **KILLED: nilpotents from Eichler-condition endomorphism algebras.** This covers types I, II and IV, and type III with multiplicity ≥ 2. Theorem 5.1 says they give singleton ρ-classes, at most zero divisors (§9, Poonen).
- **No-go: a single abelian variety A gives only square-zero nilpotents**, and they are annihilated by every positive-rank element of add(A). Index n+1 needs n independent multiplicity-one type III factors (Theorem 6.2).
- **No-go:** linear observers (Lemma 5) and Künneth-additive stable-birational invariants cannot detect nilpotents. Only monoid-ring observers can: Z[AV], Z[NRC], Z[SB].
- **Exchange rates:**
  - Is [A] − [B] nilpotent? This reduces to one reduced-norm class in Cl(End A), a finite double-coset computation (decidable side for the K₀ decision list).
  - Nilpotency index ≤ 1 + |T(f)|.
  - Minimum dimension of a variety in the support of a nilpotent of Z[AV_C] is ≥ 4, with equality CONDITIONAL on item 5.
  - In K₀, x·[curve of genus ≥ 2] ≠ 0, while x·[Jacobian containing A] = 0.
