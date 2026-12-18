# Square-zero elements of the Grothendieck ring in characteristic p

## Headline

**Theorem 1.** Let p be a prime with p ≡ 3 (mod 4) and p ≥ 43, or p ≡ 1 (mod 4) and p ≥ 137. Then for **every** field F of characteristic p, perfect or not, K₀(Var_F) contains an explicit element x with x² = 0. The element is the difference of two non-isomorphic abelian surfaces defined over F_p, or of two non-isomorphic supersingular elliptic curves defined over F_{p²}. The relation x² = 0 is unconditional, and so is x ≠ 0 in the dimension-≤ 2 scissors group. In K₀(Var_F) itself, x ≠ 0 holds as soon as the Larsen–Lunts homomorphism exists over the perfect closure of F; that would follow from resolution of singularities and weak factorization in characteristic p. For every p ∉ {2, 3, 5, 7, 13}, the same holds for every field containing F_{p²}.

This is the characteristic-p counterpart of the repository result "K₀(Var_k) is not reduced for every field of characteristic 0". It covers every field, including F_p and imperfect fields, rather than only fields containing F̄_p. It is conditional on resolution in characteristic p (Open question 1).

Combining with Gladden (Hexagon 2612.03907) also gives the following. Under weak resolution, the universal-homeomorphism ideal is not nil over any field of characteristic p (Theorem 2). For p outside Ogg's fifteen primes it contains square-zero elements of Frobenius type, which are nonzero under the same hypothesis as Theorem 1 (Theorem 3). No ring homomorphism used in 2612.03907 can detect any nilpotent (Proposition 5).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For p as above and every field F of char p: an explicit x ∈ K₀(Var_F) with x² = 0. x ≠ 0 in K₀(Var_F^{≤2}), and x ≠ 0 in K₀(Var_F) under (LL_p). For p ∉ {2,3,5,7,13}, the same for every F ⊇ F_{p²}. | x² = 0 and the dimension-≤ 2 statement PROVED; x ≠ 0 in K₀(Var_F) CONDITIONAL on (LL_p) |
| 1.1 | Rank-2 locally free modules over a maximal order of a totally definite quaternion algebra B over a totally real F (B unramified at all finite places) are classified by Cl⁺(F) via the reduced norm. | PROVED (from strong approximation, Hasse–Schilling) |
| 1.2 | For F = Q(√p) and B_F the quaternion algebra over F ramified exactly at the two real places, h(B_F) > h⁺(F) whenever \|ζ_F(−1)\| > 4. This holds for p ≡ 3 (4), p ≥ 43 and for p ≡ 1 (4), p ≥ 137. | PROVED (Eichler mass formula, functional equation) |
| 2 | For every field K of char p, the universal-homeomorphism ideal I_uh(K) is not nil. Gladden's discrepancy δ_p = 𝕃² − [H_f] is non-nilpotent in K₀(Var_K)[𝕃⁻¹] and in its dimension completion. | CONDITIONAL on (WR_p) |
| 3 | For p not among Ogg's 15 primes and k ⊇ F̄_p: ν = [E^{(p)}] − [E] (E supersingular, j(E) ∉ F_p) lies in I_uh(k) and ν² = 0. ν ≠ 0 in K₀(Var_k^{≤2}). So I_uh ∩ Nil ≠ 0 in K₀(Var_k). | ν ∈ I_uh, ν² = 0 and the dimension-≤ 2 statement PROVED; ν ≠ 0 in K₀(Var_k) CONDITIONAL on (LL_p) |
| 4 | For L/F finite purely inseparable, K₀(Var_F) ≅ K₀(Var_L) × ker(ρ) as rings. If K₀(Var_L) is non-reduced for some purely inseparable algebraic L/F, then so is K₀(Var_F). | PROVED |
| 5 | Obstruction: every detector in 2612.03907 factors through a reduced ring, so it kills all nilpotents. Larsen–Lunts kills 𝕃. No known invariant detects a nilpotent in K₀(Var)[𝕃⁻¹] in any characteristic. | PROVED (the obstruction); the localisation question OPEN |

### Hypotheses used

- **(LL_p)** For every perfect field k of characteristic p there is a ring homomorphism K₀(Var_k) → Z[SB_k] sending a smooth projective X to its stable birational class. Larsen–Lunts proved this in characteristic 0 using Bittner's presentation. The same proof works in characteristic p given resolution of singularities and weak factorization over k (repository note GrothendieckRingNotReduced, Proof.md Thm 1(ii)).
- **(WR_p)** Every reduced variety over F̄_p admits a projective birational morphism from a smooth variety. Under this hypothesis, Annala–Satriano–Sundbo (arXiv 2610.02690, Thm A, Ex. 3.11, Props. 3.20–3.21) give a ring homomorphism Hod: K₀(Var_{F̄_p}) → Z[x, y] with 𝕃 ↦ xy. This is the hypothesis of Gladden 2612.03907.

### Inputs cited

- **(T)** The Serre–Poonen tensor construction: P ↦ P ⊗_Λ A from f.g. projective right Λ-modules, Λ = End_k(A), to abelian varieties over k. It is additive and fully faithful over any field k (repository note GrothendieckRingNotReduced, Proof.md §0).
- **(SA)** Strong approximation (Kneser, Platonov) for simply connected groups with noncompact real points.
- **(HS)** Hasse–Schilling–Maass: for a quaternion algebra B over a number field F, nrd(B^×) consists of the elements of F^× that are positive at the real places ramified in B. For a maximal order O and a finite place v split in B, nrd(O_v^×) = O_{F,v}^×.
- **(Tate/Honda)** Tate's theorem on End⁰ of abelian varieties over finite fields, with the invariants of End⁰ over Q(π).
- **(W)** Waterhouse, *Abelian varieties over finite fields*, Ann. Sci. ÉNS 1969, Thm. 3.13: every maximal order of End⁰(A) containing End(A) is End(A′) for some A′ isogenous to A over the same finite field. **This is the citation to check first.**
- **(De)** Deuring: for a supersingular E over F̄_p, End(E) is a maximal order of B_{p,∞}. The number of isomorphism classes of supersingular curves over F̄_p equals h(B_{p,∞}), which is 1 exactly for p ∈ {2, 3, 5, 7, 13}.
- **(Ogg)** Ogg (1975): every supersingular j-invariant lies in F_p iff p ∈ {2,3,5,7,11,13,17,19,23,29,31,41,47,59,71}.
- **(Dl)** Deligne, as recorded by Shioda (*Supersingular K3 surfaces*, Thm. 3.5): over an algebraically closed field, E₁ × ⋯ × E_n ≅ E′₁ × ⋯ × E′_n for supersingular elliptic curves and n ≥ 2.
- **(Ch)** Rigidity: for abelian varieties A, B over κ and a field extension F/κ in which κ is algebraically closed, Hom_F(A_F, B_F) = Hom_κ(A, B). Conrad, *Chow's K/k-image and K/k-trace*, Thm. 3.19, for primary extensions.
- **(M)** Eichler's mass formula for a totally definite quaternion algebra B over a totally real F of degree n with discriminant 𝔡: Σ_i 1/[O_i^× : O_F^×] = 2^{1−n} |ζ_F(−1)| h_F ∏_{𝔭 | 𝔡}(N𝔭 − 1).
- The repository note GrothendieckRingNotReduced:
  - Proof.md Thm 1 (the mechanism x² = 0) and Lemma 2 (rank-2 collapse over Q).
  - Extensions.md Prop. 5.2: K₀(Var_k^{≤2}) → Z[SB_k] exists unconditionally for perfect k of any characteristic. I use the statement; its proof runs Bittner's argument with classical surface resolution.

---

## 1. Theorem 1: nilpotents over every field of characteristic p

### 1.1 Lemma 1.1 (rank-2 classification). PROVED

**Setting.**
- F is a totally real number field.
- B is a quaternion algebra over F, ramified at every real place and at no finite place.
- O is a maximal order of B.
- For a locally free right O-module M of rank 2, write M = B² ∩ g Ô² with g ∈ GL₂(B̂), and put c(M) = [nrd(g)] ∈ Cl⁺(F) = F̂^× / (F_+^× Ô_F^×).

**Statement.** c is a bijection from isomorphism classes of locally free rank-2 right O-modules to Cl⁺(F). For locally free right ideals I, J of O, c(I ⊕ J) = [nrd(I)][nrd(J)].

**Proof.**
1. *The double coset.* Isomorphism classes of rank-2 modules are the double cosets GL₂(B) \ GL₂(B̂) / GL₂(Ô). This is the set-up of the repository's Lemma 2, with Q replaced by F.
2. *c is well defined.*
   - The reduced norm ν of M₂(B) maps GL₂(B) into F_+^×. Indeed M₂(B) ⊗_F F_w ≅ M₂(ℍ) at every real place w, and reduced norms from M₂(ℍ) are positive.
   - ν(GL₂(B)) ⊇ nrd(B^×) = F_+^× by (HS), using diag(β, 1).
   - ν(GL₂(Ô)) = Ô_F^×, since O_v ≅ M₂(O_{F,v}) at every finite v.
3. *c is surjective.* Every idele class is ν(diag(β, 1)) for some β ∈ B̂^×, by (HS) locally.
4. *c is injective.* Suppose ν(g) = ν(γ) ν(h) ν(κ) with γ ∈ GL₂(B) and κ ∈ GL₂(Ô); use λ ∈ Ô^× embedded via diag(λ, 1) as in Lemma 2. Then g₁ = γ⁻¹ g (h diag(λ, 1))⁻¹ lies in G′(A_f), where G′ = Res_{F/Q} SL₁(M₂(B)).
   - G′ is simply connected.
   - G′(ℝ) = ∏_w SL₂(ℍ) is noncompact.
   - So G′(Q) is dense in G′(A_f) by (SA), and g₁ ∈ G′(Q) · (G′(A_f) ∩ GL₂(Ô)). This is step 4 of Lemma 2 verbatim, and gives g ∈ GL₂(B) h GL₂(Ô).
5. *The formula for c(I ⊕ J).* Take g = diag(g_I, g_J). ∎

**Corollary 1.1′.** If I, J are right ideals of O with [nrd I] = [nrd J] in Cl⁺(F), then I ⊕ J ≅ I ⊕ I ≅ J ⊕ J.

### 1.2 Lemma 1.2 (enough ideal classes). PROVED

Let F = Q(√p) with discriminant D (D = p if p ≡ 1 mod 4, D = 4p if p ≡ 3 mod 4), and let B_F be the quaternion algebra over F ramified exactly at the two real places. It exists because the number of ramified places is even.

**Statement.** If |ζ_F(−1)| > 4, then some fibre of nrd: Cl(O) → Cl⁺(F) contains two distinct classes I ≇ J. In particular this holds for p ≡ 3 (mod 4) with p ≥ 43 and for p ≡ 1 (mod 4) with p ≥ 137.

**Proof.**
1. *Mass bound.* By (M) with n = 2 and 𝔡 = 1, h(O) ≥ Σ_i 1/[O_i^× : O_F^×] = ½ |ζ_F(−1)| h_F. Each term is at most 1.
2. *Narrow class number.* h⁺(F) ≤ 2h_F for a real quadratic field.
3. *Pigeonhole.* If |ζ_F(−1)| > 4, then h(O) > 2h_F ≥ h⁺(F). So some fibre of the map Cl(O) → Cl⁺(F) has at least 2 elements.
4. *Explicit bound.* The functional equation for a real quadratic field gives ζ_F(−1) = D^{3/2} ζ_F(2) / (4π⁴), with ζ_F(2) > 1 from the Euler product.
   - Check at D = 5: this gives 1/30, the known value.
   - So |ζ_F(−1)| > 4 once D^{3/2} > 16π⁴ ≈ 1558.5, that is D ≥ 135.
   - This means p ≥ 137 when p ≡ 1 (mod 4), and 4p ≥ 135, i.e. p ≥ 43, when p ≡ 3 (mod 4). ∎

The exact values (Enumeration-only data) show the hypothesis also holds for p = 31, 89, 97, 109, 113.

### 1.3 The two witnesses

**(W₁) The F_{p²} witness, for p ∉ {2, 3, 5, 7, 13}.**
- Let E₀/F_p be supersingular. For p ≥ 5 it has a_p = 0, so π₀² = −p. Let E = E₀ ⊗ F_{p²}. Its Frobenius is −p, which is central.
- So every F̄_p-endomorphism is defined over F_{p²}, and End_{F_{p²}}(E) = O_p is a maximal order of B_{p,∞} by (De).
- h(O_p) > 1 by (De). Take a non-principal right ideal I and put E′ = I ⊗_{O_p} E.
- By Lemma 2 of the repository (narrow class number of Q is 1), every rank-2 locally free O_p-module is free. So E × E′ ≅ E × E ≅ E′ × E′ by (T).
- Put x₁ = [E′] − [E].

**(W₂) The F_p witness, for p as in Lemma 1.2.**
- By Honda–Tate there is a simple abelian variety A₀/F_p with Frobenius π = √p.
- By Tate, End⁰(A₀) has centre Q(π) = F. Its invariants are ½ at both real places. At the unique place v above p (ramified in F) the invariant is (v(π)/v(p))·[F_v : Q_p] = ½ · 2 ≡ 0, and it is 0 elsewhere. So End⁰(A₀) = B_F and dim A₀ = 2.
- By (W) there is A in the isogeny class with End_{F_p}(A) = O maximal. h(O) = h(B_F) does not depend on the maximal order.
- By Lemma 1.2 choose right ideals I ≇ J of O with [nrd I] = [nrd J]. Put X = I ⊗ A and Y = J ⊗ A, abelian surfaces over F_p.
- By Cor. 1.1′ and (T), X × Y ≅ X × X ≅ Y × Y.
- Put x₂ = [X] − [Y].

### 1.4 Theorem 1

Let F be a field of characteristic p and κ = F ∩ F̄_p, the algebraic closure of F_p in F (inside a fixed algebraic closure).
- If F_{p²} ⊆ κ and p ∉ {2,3,5,7,13}, let x = x₁ ⊗ F.
- If F_{p²} ⊄ κ and p satisfies Lemma 1.2, let x = x₂ ⊗ F.

Every field falls into one of the two cases. So for p ≡ 3 (mod 4) with p ≥ 43, and for p ≡ 1 (mod 4) with p ≥ 137, every field of characteristic p is covered.

**(a) x² = 0 in K₀(Var_F). PROVED.**
Write x = [U] − [V] with U × V ≅ U × U ≅ V × V over F_{p²} or F_p. Then x² = [U×U] − 2[U×V] + [V×V] = 0 is a sum of genuine isomorphisms, preserved by base change.

**(b) x ≠ 0 in the dimension-≤ 2 scissors group K₀(Var_F^{≤2}). PROVED.**
**(c) x ≠ 0 in K₀(Var_F). CONDITIONAL on (LL_p).**

*Proof of (b) and (c).*

*Step 1: U_F ≇ V_F.*
- κ is algebraically closed in F, so Hom_F(A_F, ·_F) = Hom_κ(A, ·) by (Ch).
- κ is a union of finite fields F_{p^r}. A κ-homomorphism is defined over some F_{p^r} ⊆ κ, and it is defined over F_{p^r} iff it commutes with the p^r-Frobenius.
  - Case W₁: the Frobenius over F_{p²} is the central scalar −p. So all F̄_p-homomorphisms between E, E′ are already defined over F_{p²}, and Hom_F(E_F, E′_F) = I.
  - Case W₂: every F_{p^r} ⊆ κ has r odd, since F_{p²} ⊄ κ. The Frobenius π^r = p^{(r−1)/2} π for A, X, Y alike. Hom groups are torsion-free, so φπ^r = π^rφ iff φπ = πφ. Hence End_F(A_F) = O, Hom_F(A_F, X_F) = I and Hom_F(A_F, Y_F) = J.
- An F-isomorphism U_F ≅ V_F would give an isomorphism of these right modules (I ≅ O in case W₁, I ≅ J in case W₂). That contradicts the choice.
- Both are abelian varieties with F-rational origins, so they are not isomorphic as F-varieties either: compose a variety isomorphism with a translation to get a group isomorphism.

*Step 2: pass to the perfect closure.*
- Put F′ = F^{perf}. An element of F′ algebraic over F_p has a p-power in κ, hence lies in κ because κ is perfect. So F′ ∩ F̄_p = κ, and Step 1 applies over F′.
- Base change K₀(Var_F) → K₀(Var_{F′}) is a ring homomorphism. It preserves dimension, so it also maps K₀(Var_F^{≤2}) → K₀(Var_{F′}^{≤2}).
- So it suffices to separate U_{F′} and V_{F′}.

*Step 3: separate by stable birational class.*
- Suppose U × ℙ^a and V × ℙ^b are birational over F′.
- A rational map from a smooth variety to an abelian variety extends to a morphism (Weil). Any morphism from ℙ^a to an abelian variety is constant.
- So the birational map and its inverse induce morphisms f: U → V and g: V → U with g∘f = id and f∘g = id on dense opens, hence everywhere. That contradicts Step 1.
- So SB(U) ≠ SB(V) in the free group Z[SB_{F′}].
- For (b), use the unconditional map K₀(Var_{F′}^{≤2}) → Z[SB_{F′}] (repository Extensions.md Prop. 5.2; U and V have dimension ≤ 2).
- For (c), use the homomorphism of (LL_p). ∎

**Remarks.**
- Over F_p, and over every field not containing F_{p²}, a nilpotent of this kind needs dimension ≥ 2. Supersingular curves over F_p have commutative End = an order in Q(√−p), which only gives Poonen's zero-divisors (A+B)(A−B) = 0. This is why W₂ uses surfaces.
- Over F̄_p, W₂ splits as a product of supersingular elliptic curves and cancellation may hold. The witness is genuinely arithmetic, like the repository's example over Q, which dies over Q̄.

---

## 2. Theorem 2: the universal-homeomorphism ideal is not nil. CONDITIONAL on (WR_p)

**Definitions.**
- I_uh(K) ⊆ R(K) = K₀(Var_K) is the ideal generated by [X] − [Y] for finite universal homeomorphisms Y → X.
- M(K) = R(K)[𝕃⁻¹].
- Following Gladden, put f = uv(u³ + v³ + 1) if p = 2, and f = u^{p+1} + v^{p+1} + uv if p is odd. Put H_f = {w^p = f(u, v)} ⊂ 𝔸³_{F_p} and δ_p = 𝕃² − [H_f].

**Statement.** Assume (WR_p). For every field K of characteristic p:
- δ_p ⊗ K ∈ I_uh(K);
- δ_p^n 𝕃^m ≠ 0 in R(K) for all n ≥ 1 and m ≥ 0;
- δ_p is non-nilpotent in M(K) and in its dimension completion.

So I_uh(K) and I_uh(K)M(K) are not nil, and in particular not nilpotent.

**Proof.**
1. *Membership.* 𝕃² − [H_f] is the discrepancy of the affine projection H_f → 𝔸², a finite universal homeomorphism (2612.03907, proof of Thm. D). So δ_p ∈ I_uh(F_p), and it stays in I_uh after base change.
2. *Non-vanishing over F̄_p.* By 2612.03907 Thm. D, the x²y⁰ coefficient of Hod(δ_p) is −1 for p = 2 and −C(p,3) for odd p. Both are nonzero (C(3,3) = 1).
3. *Non-nilpotence over F̄_p.*
   - Hod: R(F̄_p) → Z[x, y] is a ring homomorphism to a domain, so Hod(δ_p^n 𝕃^m) = Hod(δ_p)^n (xy)^m ≠ 0.
   - On M, Hod extends to Z[x, y, (xy)^{−1}], a domain.
   - On the dimension completion it extends to the completion of that ring for the filtration by total degree (2612.03907, citing 2610.02690 Props. 4.10–4.11). This completion is a domain: its associated graded ring is Z[x, y, (xy)^{−1}], a domain, so leading forms multiply without cancellation.
4. *Arbitrary K.* Suppose δ_p^n 𝕃^m = 0 in R(K).
   - The finitely many varieties, cuts and isomorphisms witnessing it are defined over a finitely generated subfield K₁ ⊆ K. δ_p and 𝕃 are defined over F_p.
   - The relation spreads to R(U′) for a nonempty open U′ of an integral F_p-variety U with function field K₁. This is the spreading argument of Nicaise, Prop. 2.9, cited in 2612.03907.
   - Pull back to a closed point u ∈ U′, with residue field F_q, and then base change to F̄_p. This gives δ_p^n 𝕃^m = 0 in R(F̄_p), contradicting step 3.
   - In M(K) or the completion the same argument applies after clearing a power of 𝕃. ∎

**What is new.** 2612.03907 shows that δ_p ≠ 0. Over imperfect fields its nonzero idempotents d_n ∈ I_uh already show that I_uh is not nil there. Theorem 2 shows non-nilpotence over every field, including perfect ones (F_p, F̄_p), where there are no nontrivial inseparable points and hence no idempotents. It uses one explicit element.

---

## 3. Theorem 3: Frobenius-type square-zero elements lie in I_uh

**Statement.** Let k be a field containing F̄_p, with p ∉ {2,3,5,7,11,13,17,19,23,29,31,41,47,59,71}. Let E/F̄_p be supersingular with j(E) ∉ F_p; one exists by (Ogg). Let E^{(p)} be its Frobenius twist, and ν = [E^{(p)}] − [E] ∈ R(k).
- (i) ν ∈ I_uh(k) and ν² = 0. PROVED.
- (ii) ν ≠ 0 in K₀(Var_k^{≤2}) when k is perfect. PROVED.
- (iii) ν ≠ 0 in R(k). CONDITIONAL on (LL_p).

So, under (LL_p), I_uh(k) contains nonzero square-zero elements, and ν maps to 0 in the modified ring R(k)/I_uh(k).

**Proof.**
- *(i), membership.* The relative Frobenius E → E^{(p)} is finite, radicial and surjective, hence a universal homeomorphism. So ν ∈ I_uh.
- *(i), square zero.* E^{(p)} is supersingular, so (Dl) gives E × E^{(p)} ≅ E × E ≅ E^{(p)} × E^{(p)}. Hence ν² = 0.
- *Non-isomorphism.* j(E^{(p)}) = j(E)^p ≠ j(E), so E^{(p)} ≇ E over k.
- *(ii) and (iii).* Step 3 of Theorem 1 applies verbatim. ∎

**Consequence for the uh-modified ring.** None of the Frobenius-type candidates survives in K₀^{uh} = R/I_uh, the modified ring of Nicaise–Sebag. By 2612.03907 Thm. C, after inverting 𝕃 they are combinations of Witt-plane discrepancies. Candidates that might survive in K₀^{uh} are:
- x₁ = [E′] − [E] with j(E′) ∉ {j(E), j(E)^p}; these exist for p ∉ {2,3,5,7,13}, for example p = 11 with j = 0, 1728;
- the surface witnesses x₂ of §1.3.

Whether they lie in I_uh is Open question 3.

---

## 4. Proposition 4: transfer along purely inseparable extensions. PROVED

**Statement.** Let L/F be a finite purely inseparable extension. Let ρ: R(F) → R(L) be base change and j: R(L) → R(F) the forgetful map.
- j is multiplicative and non-unital, with j(1) = e_L := [Spec L/F] idempotent.
- ρj = id.
- (e_L, ρ) induces a ring isomorphism R(F) ≅ R(L) × ker ρ, with ker ρ = (1 − e_L)R(F).
- The same holds for M and for the dimension completion.

Consequently Nil R(F) ≅ Nil R(L) × Nil(ker ρ). Moreover, if R(L) is not reduced for some algebraic purely inseparable L/F (for example L = F^{perf}), then R(F) is not reduced.

**Proof.**
1. *ρj = id.* For an L-variety Y, Y ×_F L = Y ×_L (L ⊗_F L). Since L ⊗_F L has nilpotent augmentation ideal, (Y ×_F L)_red = Y_red. This is 2612.03907, Example 1.
2. *Projection formula.* j(ρ(a)·y) = a·j(y).
3. *j is multiplicative.* j(y)j(y′) = j(y·ρj(y′)) = j(yy′).
4. *e_L is idempotent.* e_L² = j(1)j(1) = j(1) = e_L.
5. *The splitting.* jρ(a) = a·e_L, so e_L R(F) = j(R(L)) ≅ R(L) via ρ, and (1 − e_L)R(F) = ker ρ.
6. *Localisation and completion.* By step 2, j is R(F)-linear, hence compatible with inverting 𝕃 and with the dimension filtration.
7. *Infinite L.* R(L) = colim R(L_i) over finite subextensions (spreading). A nilpotent y ≠ 0 in R(L) comes from y_i ∈ R(L_i) with y_i^m ↦ 0, already in some R(L_{i′}). Then z = ρ_{i′i}(y_i) is a nonzero nilpotent of R(L_{i′}), and j(z) is a nonzero nilpotent of R(F) by steps 1–3. ∎

**Remark.** For imperfect F, Theorem 1's x splits as e_{F^{1/p}}x + (1 − e_{F^{1/p}})x. The first summand corresponds to x over F^{1/p} ≅ F. Whether the second is nonzero, i.e. whether ker ρ is non-reduced, is Open question 4.

---

## 5. Proposition 5: the obstruction. PROVED

**Statement.**
- (i) Any ring homomorphism from R(K), M(K) or its completion to a reduced ring kills every nilpotent.
- (ii) Each detector in 2612.03907 is such a homomorphism. The reduced targets are:
  - the Hodge realization Hod, into Z[x, y], its Laurent version or the completion (all domains, §2);
  - point counts, into ∏_r Z;
  - the containment-row tests, which are Hod composed with base change and pushforward of curve families.
  So no tool of 2612.03907 can prove Target (a).
- (iii) Any homomorphism detecting x of §1 or ν of §3 must take values in a ring whose additive group is not a ⊕-group completion seeing only stable isomorphism classes. Reason: U × V ≅ U × U forces μ(U)μ(V) = μ(U)², and, more sharply, every invariant determined by ℓ-adic, crystalline or isogeny data is equal on U and V (repository Extensions.md Lemma 5.1).
- (iv) The Larsen–Lunts map sends 𝕃 ↦ 0, so it does not extend to M(K). Hence in no characteristic is any known invariant able to show x ≠ 0 in K₀(Var)[𝕃⁻¹].

**Proof.**
- (i) is immediate.
- (ii) is the list above.
- (iii): repository Extensions.md Lemma 5.1 and SecondProofAndLines.md §4 (kill K-c).
- (iv): 𝕃 = [ℙ¹] − [pt] ↦ SB(pt) − SB(pt) = 0. ∎

**Where the characteristic-0 argument fails in characteristic p.** Only one step fails. In characteristic 0, x ≠ 0 uses Larsen–Lunts, i.e. resolution and weak factorization. In characteristic p this is replaced by (LL_p), and nothing in 2612.03907 replaces it: its realization, under the weaker (WR_p), is additive and lands in a domain. Everything else carries over to every field of characteristic p, for almost all p (Theorem 1):
- the construction;
- strong approximation (Lemma 1.1);
- the class-number supply (Lemma 1.2);
- descent to F_p and F_{p²};
- the non-isomorphism.

---

## What is new relative to the sources

- **Thm 1.** New: the repository had only k ⊇ F̄_p, via supersingular curves. Here every field of characteristic p is covered for p ≡ 3 (4), p ≥ 43 and p ≡ 1 (4), p ≥ 137, including F_p and imperfect fields, using the abelian surfaces with π = √p. Every field containing F_{p²} is covered for p ∉ {2,3,5,7,13}.
- **Lemma 1.1.** Lemma 2 of the repository extended from Q to totally real F, with Cl⁺(F) as the invariant. Standard in form; the application is new.
- **Lemma 1.2.** Elementary; the explicit prime range is new here.
- **Thm 2.** New corollary of 2612.03907 Thm. D: non-nilpotence, rather than non-vanishing, over every field, including perfect fields.
- **Thm 3.** New: places the repository's characteristic-p square-zero candidates of Frobenius type inside I_uh, using Ogg's theorem.
- **Prop 4.** The ring splitting is implicit in 2612.03907 Example 1. The transfer of nilpotents is new.
- **Prop 5.** New as a precise statement of why 2612.03907 cannot settle Target (a), and of what any detector must look like.

## Enumeration-only data

Program: `zeta_m1.cpp` (beside this file). It computes ζ_{Q(√p)}(−1) = B_{2,χ_D}/24 for p < 200. Checks: Q(√5) gives 1/30 and Q(√2) gives 1/12, both known values.
- |ζ_F(−1)| > 4 for p = 31, 43, 47, 59, 67, 71, 79, 83, 89, 97, 103, 107, 109, 113 and every prime from 127 to 199.
- It fails for p ≤ 29, 37, 41, 53, 61, 73, 101.
- So for p = 31, 89, 97, 109, 113 the hypothesis of Lemma 1.2 holds numerically. These are not covered by the analytic bound.
- For the failing primes the criterion is only sufficient: h(B_F) > h⁺(F) may still hold.

## Open questions

1. **Unconditional x ≠ 0 in characteristic p.** Is there a ring homomorphism K₀(Var_{F_p}) → R, without resolution hypotheses, separating the surfaces X, Y of §1.3? By Prop. 5 it must land in a non-reduced ring and be non-additive. By Extensions.md §5.3 it is equivalent to the dimension-≤ 2 separation (proved) surviving all scissors relations through dimension ≥ 3.
2. **Localisation.** Is the characteristic-0 nilpotent [A_P] − [A] of the repository 𝕃-torsion? A negative answer would give a nonzero nilpotent in K₀(Var)[𝕃⁻¹]. A sufficient condition: the integral Chow motives h(A_P) and h(A) are not stably isomorphic, i.e. [h(A_P)] ≠ [h(A)] in the split K₀ of Chow motives with Z coefficients. The Gillet–Soulé measure inverts 𝕃, so this would suffice. The same criterion would work in characteristic p under (WR_p) alone, if the motives of 2610.02690 are integral Chow motives. Stable isomorphism of the integral Hodge structures H^*(A_P, Z) and H^*(A, Z) always holds (induction on Λ^k), so integrality of cycles, not of cohomology, must be used.
3. **Does I_uh(F̄_p) contain [E′] − [E] for supersingular E, E′ with j(E′) ∉ {j(E), j(E)^p}** (e.g. p = 11, j = 0 and 1728)? A detector would be an Albanese map modulo purely inseparable isogeny on R/I_uh. It is well defined on smooth projective classes, but for singular normal purely inseparable covers of smooth varieties it is not known to kill I_uh: an exceptional curve of positive genus over a singular point would obstruct it.
4. **Is ker(R(F) → R(F^{1/p})) non-reduced** for imperfect F? Equivalently, is (1 − [Spec F^{1/p}])·x ≠ 0 for x of Theorem 1?
5. **The remaining primes.**
   - For p ∈ {2, 3, 5, 7, 13}, does any field of characteristic p containing F_{p²} have a non-reduced K₀(Var) (under (LL_p))? Witnesses would need non-Eichler endomorphism orders of dimension ≥ 2.
   - For p ≡ 1 (4) with p < 137 not listed above, does h(B_{Q(√p)}) > h⁺(Q(√p)) hold?
