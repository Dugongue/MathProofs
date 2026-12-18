# The Grothendieck ring of varieties is not reduced over any field

## Headline

**Theorem A.** For every prime p and **every** field k of characteristic p (finite, algebraically closed, imperfect, of any transcendence degree), the Grothendieck ring K₀(Var_k) contains an element x with x² = 0 and x ∉ 𝕃·K₀(Var_k); in particular x ≠ 0. Together with the characteristic-0 theorem of the repository note GrothendieckRingNotReduced, **K₀(Var_k) is not reduced for every field k.**

The witness is new. Glue a quaternionic abelian variety (a supersingular elliptic curve E with Frobenius −p over F_{p²}, or the abelian surface S with Frobenius √p over F_p) to one or two ordinary elliptic curves along a cyclic subgroup of order ℓ. Its endomorphism ring is a fibre product of an Eichler order of level ℓ with an imaginary quadratic order. That order fails cancellation even when every maximal quaternion order involved has class number 1. This removes all eight exceptional primes {2, 3, 5, 7, 11, 13, 17, 29} of the repository note HexagonCrossingsWithTopResultsII (GrothendieckRingNotReducedInCharacteristicP.md), and its class-number lemma is no longer needed.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | Rank-2 locally free modules over an order whose reduced-norm kernel has strong approximation are determined by the reduced-norm class. | PROVED |
| 2 | Endomorphism ring of a level-ℓ gluing (Q × C₁ × ⋯ × C_m)/Δ is the fibre product Λ = O₀(𝔑) ×_{∏F_ℓᵢ} ∏ Z[πᵢ]. | PROVED |
| 3 | Gluing criterion: if Λ has a nontrivial free gluing class, or h(O₀(𝔑)) > h⁺(F), then some U ≇ V satisfy U² ≅ UV ≅ V², and x = [U] − [V] is a square-zero element with x ∉ 𝕃·K₀ over every field with the same algebraic part. | PROVED (x² = 0 unconditional; x ∉ 𝕃K₀ from (R), (WF)) |
| 4 | The surface S/F_p with Frobenius √p can be chosen with End(S) a maximal order of B_{Q(√p)}. | PROVED |
| 5 | Fields containing F_{p²} (incl. F̄_p), every p: witness of dimension 2 (p ≥ 3) or 3 (p = 2) over F_{p²}. | PROVED (from 1–3, (R), (WF)) |
| 6 | Fields not containing F_{p²} (incl. F_p, F_p(t), imperfect ones), every p: witness of dimension 4 over F_p. | PROVED (from 1–4, Eichler mass formula, (R), (WF)) |
| A | K₀(Var_k) has x ≠ 0, x² = 0, x ∉ 𝕃K₀, for every field k of characteristic p > 0. With characteristic 0: K₀(Var_k) is non-reduced for every field. | PROVED (char p: from 5, 6 and the descent check §7; char 0: as in GrothendieckRingNotReduced) |
| 7 | Over F̄_p, the least dimension of an abelian variety occurring in a square-zero difference [U] − [V] of abelian varieties is 1 if p ∉ {2,3,5,7,13} and 2 if p ∈ {2,3,5,7,13}. | PROVED (x ≠ 0 from (R), (WF)) |

Inputs used throughout:
- **(R), (WF).** Resolution by one blowup and weak factorization in characteristic p, as in the Hexagon book 2612.02076 (Thm 215.1(ii); Thms 130.20, 132.17).
- **(LL_p).** Through them, the Larsen–Lunts theorem over perfect fields of characteristic p: Theorem B of the repository note HexagonCrossingsWithTopResultsII (GrothendieckRingNotReducedInCharacteristicP.md). There is a ring homomorphism Φ: K₀(Var_{k′}) → Z[SB_{k′}] with Φ[X] = SB(X) for X smooth projective connected and Φ(𝕃) = 0.
- **(T).** The Serre–Poonen tensor construction: fully faithful and additive from f.g. projective right End(A)-modules to abelian varieties. Repository note GrothendieckRingNotReduced, Proof.md §0 (T), and its Theorem 1.
- **(SA).** Strong approximation (Kneser, Platonov) for simply connected groups whose Q-simple factors have noncompact real points.
- **(HS).** Hasse–Schilling–Maass. For a quaternion algebra B over a totally real F, ramified at all real places, nrd(B^×) = F^×_{≫0}. For a maximal order O and every finite place v, nrd(O_v^×) = O_{F,v}^×.
- **(Ta).** Tate's isogeny theorem over finite fields, at ℓ ≠ p and at p (Dieudonné modules; Waterhouse, Ann. Sci. ÉNS 1969, §2).
- **(De).** Deuring and Waterhouse (1969, Thms 4.1–4.2). Over F_q, for every t with |t| ≤ 2√q and p ∤ t there is an ordinary elliptic curve with trace t, and every order of Q(π) containing π is its endomorphism ring for some curve in the class. A supersingular E/F_p with trace 0 exists for every p, and End_{F̄_p}(E) is a maximal order of B_{p,∞}.
- **(EM).** Eichler's mass formula (Vignéras, *Arithmétique des algèbres de quaternions*, Cor. V.2.3). For an Eichler order O₀ of squarefree level 𝔑 in the quaternion algebra over a real quadratic F ramified exactly at the two infinite places:

  Σ_{[I]} 1/[O_l(I)^× : O_F^×] = ½ ζ_F(−1) h_F ∏_{𝔭|𝔑} (N𝔭 + 1).

  Hence the class number h(O₀) is at least this mass.

---

## 1. Lemma 1 (rank 2 is decided by the reduced norm). PROVED (from SA, HS)

**Setting.**
- 𝔄 is a finite-dimensional semisimple Q-algebra with centre Z, Λ ⊂ 𝔄 a Z-order, Λ̂ = Λ ⊗ Ẑ and 𝔄̂ = 𝔄 ⊗ A_f.
- T = R_{Z/Q}G_m, and ν: GL_n(𝔄) → T is the reduced norm.
- For g ∈ GL_n(𝔄̂) put M_g = 𝔄^n ∩ gΛ̂^n (column vectors, Λ acting on the right).
- Every locally free right Λ-module of rank n is some M_g. Moreover M_{γgk} ≅ M_g for γ ∈ GL_n(𝔄) and k ∈ GL_n(Λ̂). (Repository note GrothendieckRingNotReduced, Proof.md, Lemma 2, step 1.)

**Statement.** Suppose G′ = ker(ν on GL₂(𝔄)) satisfies (SA). Let g, h ∈ GL₂(𝔄̂) with ν(h) ∈ ν(GL₂(𝔄)) · ν(g) · ν(Λ̂^×), where Λ̂^× sits in GL₂(Λ̂) as diag(λ, 1). Then M_h ≅ M_g.

In particular, let P = M_β and P′ = M_{β′} be locally free of rank 1 (β, β′ ∈ 𝔄̂^×) with the same **ν-class**, i.e. ν(β′) ∈ ν(𝔄^×) ν(β) ν(Λ̂^×). Then P ⊕ P ≅ P ⊕ P′ ≅ P′ ⊕ P′.

**Proof.**
1. *Fix the norm.* Write ν(h) = ν(γ)ν(g)ν(λ) with γ ∈ GL₂(𝔄) and λ ∈ Λ̂^×, and let λ̃ = diag(λ, 1).
2. *Land in G′.* Put x = γ^{-1} h λ̃^{-1} g^{-1}. Since T is commutative, ν(x) = 1, so x ∈ G′(A_f).
3. *Approximate.* U = g GL₂(Λ̂) g^{-1} ∩ G′(A_f) is an open subgroup of G′(A_f). By (SA), x = δu with δ ∈ G′(Q) and u = gkg^{-1}, k ∈ GL₂(Λ̂).
4. *Conclude.* h = γδ · g · kλ̃ ∈ GL₂(𝔄) g GL₂(Λ̂), so M_h ≅ M_g.
5. *The rank-1 consequence.* We have M_β ⊕ M_{β′} = M_{diag(β, β′)} and ν(diag(β, β′)) = ν(β)ν(β′). Apply the statement to the three diagonal matrices diag(β, β), diag(β, β′) and diag(β′, β′). ∎

**Where (SA) holds.** In every application below, 𝔄 = B × K₁ × ⋯ × K_m, with B a quaternion algebra over a totally real F ramified at all real places and K_i imaginary quadratic. Then G′ = R_{F/Q}SL₁(M₂(B)) × ∏ R_{K_i/Q}SL₂. It is simply connected, and its real points ∏ SL₂(ℍ) × ∏ SL₂(C) are noncompact factor by factor. By (HS), ν(𝔄^×) = F^×_{≫0} × ∏ K_i^×.

---

## 2. Lemma 2 (the gluing and its endomorphism ring). PROVED

**Data.** Let k₀ be a finite field of characteristic p and κ ⊇ k₀ an algebraic extension. Fix the following.
- *The quaternionic factor.* Q/k₀ is an abelian variety with End_κ(Q) = End_{k₀}(Q) = O, a maximal order in a quaternion algebra B over a totally real field F. B is ramified at all real places and at no finite place prime to p. O_F ⊂ O is central, and the Frobenius π_Q lies in O_F.
- *The ordinary factors.* C₁, …, C_m/k₀ are ordinary elliptic curves with End_κ(C_i) = R_i := Z[π_i]. The varieties Q, C₁, …, C_m are pairwise Hom-orthogonal over κ.
- *The primes.* 𝔩₁, …, 𝔩_m are distinct primes of O_F of residue field F_{ℓ_i}, with ℓ_i ≠ p, so that O ⊗ O_{F,𝔩_i} ≅ M₂(O_{F,𝔩_i}). Put 𝔑 = ∏ 𝔩_i. The residue characteristics ℓ_i need not be distinct.
- *Frobenius matching.* s_i := π_Q mod 𝔩_i ∈ F_{ℓ_i}. The characteristic polynomial of π_i is ≡ (x − s_i)² mod ℓ_i.

**Construction.**
1. *The lines H_i.* By Tate's theorem, T_ℓ(Q) is a faithful module over O_ℓ ≅ M₂(O_{F,ℓ}), so T_ℓ(Q) ≅ O_{F,ℓ}² by Morita. Hence Q[𝔩_i] ≅ F_{ℓ_i}², with O acting through M₂(F_{ℓ_i}). Frobenius acts on Q[𝔩_i] as the scalar s_i, so every line is k₀-rational. Choose lines H_i ⊂ Q[𝔩_i].
2. *The subgroups G_i.* π_i acts on C_i[ℓ_i] with the single eigenvalue s_i. It is not the scalar s_i there, since otherwise (π_i − s_i)/ℓ_i ∈ End(C_i) = Z[π_i]. So G_i := ker(π_i − s_i) ⊂ C_i[ℓ_i] is cyclic of order ℓ_i and k₀-rational. R_i acts on it through the ring map ψ_i: Z[π_i] → F_{ℓ_i}, π_i ↦ s_i.
3. *The identification.* On H_i and G_i Frobenius acts by the same scalar s_i, so there is an isomorphism φ_i: H_i → G_i of étale group schemes over k₀.
4. *The gluing.* Put Δ = {(h, φ₁(h₁), …, φ_m(h_m)) : h = Σ h_i, h_i ∈ H_i} and A = (Q × C₁ × ⋯ × C_m)/Δ, an abelian variety over k₀.

**Statement.**
- O₀ := {a ∈ O : aH_i ⊆ H_i ∀ i} is an Eichler order of level 𝔑.
- χ_i: O₀ → F_{ℓ_i}, the eigenvalue on H_i, is a ring homomorphism.
- End_κ(A) = Λ := {(a, r₁, …, r_m) ∈ O₀ × ∏R_i : χ_i(a) = ψ_i(r_i) ∀ i}.

**Proof.**
1. *Factors embed.* Δ meets each factor trivially, since it is a graph. So the quotient map q embeds Q and each C_i into A; call the images Q_A and C_{i,A}.
2. *Endomorphisms preserve the factors.* Let g ∈ End_κ(A). The composite Q → A → A/Q_A is zero, because A/Q_A is isogenous to ∏C_i and Hom_κ(Q, C_i) = 0. Hence g(Q_A) ⊆ Q_A, and likewise g(C_{i,A}) ⊆ C_{i,A}.
3. *Lift.* Restriction gives (a, r) ∈ End(Q) × ∏End(C_i) with g∘q = q∘(a, r). Hence (a, r)Δ ⊆ Δ. Conversely, each such pair descends to A.
4. *Preserving Δ.* (a, r)Δ ⊆ Δ means three things:
   - a(⊕H_i) ⊆ ⊕H_i. Since a commutes with O_F, it preserves each Q[𝔩_i], hence each H_i.
   - On H_i, a acts by φ_i^{-1} r_i φ_i = ψ_i(r_i).
   - So χ_i(a) = ψ_i(r_i).
5. *The order O₀.* Locally at 𝔩_i, O₀ is the stabiliser in M₂(O_{F,𝔩_i}) of a line mod 𝔩_i, which is the Eichler order of level 𝔩_i. Elsewhere O₀ agrees with O. ∎

---

## 3. Theorem 3 (gluing criterion). PROVED; x² = 0 is unconditional

Keep the data of Lemma 2 and set 𝔄 = Λ ⊗ Q = B × ∏K_i.

**(a) Free gluing classes.** For u = (u_i) ∈ ∏F_{ℓ_i}^×, define

M_u = {(x, y) ∈ O₀ × ∏R_i : ψ_i(y_i) = u_i χ_i(x) ∀ i}.

It is a right Λ-module, and M_1 = Λ. Let W ⊆ ∏F_{ℓ_i}^× be the subgroup generated by (χ_i(a))_i for a ∈ O₀^×, together with ∏ψ_i(R_i^×).

**Claim (a).** Each M_u is locally free of rank 1 with trivial ν-class. Moreover M_u ≅ M_{u′} if and only if u′u^{-1} ∈ W.

**(b) Eichler classes.** Write h⁺(F) for the narrow class number. If h(O₀) > h⁺(F), then there exist locally free P ≇ P′ of rank 1 with the same ν-class.

**Conclusion.** Suppose W ≠ ∏F_{ℓ_i}^× (take P = M_u with u ∉ W, and P′ = Λ), or h(O₀) > h⁺(F). Put U = P ⊗_Λ A and V = P′ ⊗_Λ A, and x = [U] − [V] ∈ K₀(Var_{k₀}).
- (i) U × U ≅ U × V ≅ V × V, so x² = 0, in K₀(Var_{k₀}) and in K₀(Var_k) for every k ⊇ k₀.
- (ii) Let k ⊇ k₀ be a field whose algebraic closure of F_p is κ. Then the image of x in K₀(Var_k) is not in 𝕃·K₀(Var_k).

**Proof of (a).**
1. *Module structure.* For (a, r) ∈ Λ: ψ_i(y_i r_i) = u_i χ_i(x)χ_i(a) = u_i χ_i(xa), so M_u is a right Λ-module.
2. *Local freeness.* Away from the ℓ_i, M_u and Λ agree locally. At ℓ_i, choose α ∈ O_{0,ℓ}^× with χ_i(α) = u_i^{-1} for all i, for example diagonal in each M₂(Z_{ℓ_i}). Then M_{u,ℓ} = (α, 1)Λ_ℓ. So M_u = M_β with β = (α, 1) ∈ 𝔄̂^×.
3. *Trivial ν-class.* The element (diag(1, nrd α), 1) lies in Λ_ℓ, since its χ_i equal 1 = ψ_i(1), and its reduced norm is (nrd α, 1) = ν(β). So ν(β) ∈ ν(Λ̂^×).
4. *Isomorphisms are multiplications.* A Λ-isomorphism M_u → M_{u′} extends to 𝔄, so it is left multiplication by some (b, c) ∈ B^× × ∏K_i^×.
5. *They are units.* The projections of M_u to the two factors are O₀ and ∏R_i (ψ_i is onto). Hence bO₀ = O₀ and cR = R, so b ∈ O₀^× and c ∈ ∏R_i^×.
6. *The criterion.* The defining condition then reads u′_i = u_i ψ_i(c_i) χ_i(b)^{-1}. Conversely every such pair (b, c) gives an isomorphism. ∎

**Proof of (b).**
1. *Class sets.* Iso classes of locally free rank-1 right Λ-modules are the double cosets Cl(Λ) = 𝔄^×∖𝔄̂^×/Λ̂^×. Projection gives a surjection Cl(Λ) → (B^×∖B̂^×/Ô₀^×) × ∏Pic(R_i). So #Cl(Λ) ≥ h(O₀)·∏#Pic(R_i).
2. *Norms of local units.* ν(Λ̂^×) ⊇ Ô_F^× × ∏R̂_i^×. Away from the ℓ_i this is (HS). At ℓ_i, given t ∈ O_{F,ℓ}^× and r_i ∈ R_{i,ℓ}^×, take a diagonal with upper-left entries lifting ψ_i(r_i) and lower-right entries making nrd(a) = t.
3. *Counting ν-classes.* With ν(𝔄^×) = F^×_{≫0} × ∏K_i^× (§1), the ν-classes form a quotient of Cl⁺(F) × ∏Pic(R_i). There are at most h⁺(F)·∏#Pic(R_i) of them.
4. *Pigeonhole.* Since #Cl(Λ) exceeds the number of ν-classes, two non-isomorphic classes share a ν-class. ∎

**Proof of the conclusion.**
- *(i).* By Lemma 1, P ⊕ P ≅ P ⊕ P′ ≅ P′ ⊕ P′. Then (T) gives U × U ≅ U × V ≅ V × V, and x² = [U²] − 2[UV] + [V²] = 0.
- *(ii), set-up.* Let k′ = k^{perf}. An element of k′ algebraic over F_p has a p-power in κ, and κ is perfect, so the algebraic closure of F_p in k′ is still κ. Hence k′ is a regular extension of κ, and by rigidity Hom_{k′}(X_{k′}, Y_{k′}) = Hom_κ(X, Y) for abelian varieties. In particular End_{k′}(A) = Λ.
- *(ii), U and V differ.* By full faithfulness of (T) over k′, U_{k′} ≇ V_{k′} as abelian varieties, hence as varieties (compose with a translation).
- *(ii), not stably birational.* A stable birational equivalence U × ℙ^a ∼ V × ℙ^b gives inverse morphisms U ⇄ V: rational maps from smooth varieties to abelian varieties extend, and ℙ^a maps to a point. So SB(U_{k′}) ≠ SB(V_{k′}).
- *(ii), conclusion.* Base change K₀(Var_k) → K₀(Var_{k′}) is a ring map sending 𝕃 to 𝕃. Composed with Φ of (LL_p), it sends x to SB(U_{k′}) − SB(V_{k′}) ≠ 0 and kills 𝕃·K₀(Var_k). ∎

---

## 4. Lemma 4 (a maximal √p surface). PROVED (from Ta, Honda–Tate)

Let F = Q(√p). There is an abelian surface S/F_p with Frobenius π_S, π_S² = p, End⁰_{F_p}(S) = B_F (ramified exactly at the two real places), and End_{F_p}(S) a maximal order of B_F.

**Proof.**
1. *Existence.* Honda–Tate gives a simple S₀ with Frobenius √p, End⁰ = B_F and dim S₀ = 2 (Tate's example of a real Weil number).
2. *Primes ℓ ≠ p.* By (Ta), End ⊗ Z_ℓ = {b ∈ B_ℓ : bT_ℓ ⊆ T_ℓ}.
   - If T_ℓ is an O_{F,ℓ}-module, this is End_{O_{F,ℓ}}(T_ℓ) ≅ M₂(O_{F,ℓ}), a maximal order, since V_ℓ ≅ F_ℓ².
   - Z[√p] is maximal at every ℓ ∤ 2p, and also at 2 when p = 2 or p ≡ 3 (mod 4).
   - For p ≡ 1 (mod 4), replace T₂(S₀) by the π-stable lattice O_{F,2}T₂(S₀). This is an isogeny S₀ → S over F_p.
3. *The prime p.* Let M be the Dieudonné module over W(F_p) = Z_p. There σ = id, F is linear, and F² = π² = p, so V = pF^{-1} = F. Thus M is a torsion-free module of rank 4 over Z_p[F] ≅ Z_p[√p] = O_{F,p}, a DVR, hence free of rank 2. By (Ta) at p, End(S) ⊗ Z_p = End_{O_{F,p}}(M) ≅ M₂(O_{F,p}), which is maximal.
4. *Conclusion.* End(S) is maximal at every prime, hence maximal. ∎

This replaces the appeal to Waterhouse's Theorem 3.13 in GrothendieckRingNotReducedInCharacteristicP.md. For every algebraic κ ⊇ F_p with F_{p²} ⊄ κ, End_κ(S) = End_{F_p}(S). Indeed, over F_{p^r} with r odd, π^r = p^{(r−1)/2}π, so commuting with π^r is the same as commuting with π.

---

## 5. Theorem 5 (fields whose algebraic part contains F_{p²}). PROVED (from §§1–3, De, (R), (WF))

**Statement.** Let κ ⊇ F_{p²} be algebraic over F_p, for any prime p. There are abelian varieties U, V over F_{p²}, of dimension 2 if p ≥ 3 and 3 if p = 2, with U² ≅ UV ≅ V² and U ≇ V over κ. So for every field k whose algebraic closure of F_p is κ (in particular every k ⊇ F̄_p), x = [U] − [V] satisfies x² = 0 and x ∉ 𝕃·K₀(Var_k).

**The quaternionic factor.**
- Take E₀/F_p supersingular with trace 0 (De). Then E = E₀ ⊗ F_{p²} has π_E = −p, which is central.
- So End_κ(E) = End_{F̄_p}(E) = O, a maximal order of B_{p,∞}. Here F = Q, O_F = Z, 𝔩_i = ℓ_i Z, s_i = −p, and h⁺(Q) = 1.

**p ≥ 3.**
1. *Choice of ℓ.* Let ℓ be a prime with 2p < ℓ < 4p and ℓ ≥ 11. For p ≥ 5 any prime of (2p, 4p) works (Bertrand); for p = 3 take ℓ = 11.
2. *The curve.* Put t = ℓ − 2p. Then 0 < t < 2p and t ≡ ℓ ≢ 0 (mod p). By (De) there is an ordinary C/F_{p²} with trace t and End(C) = Z[π].
3. *Frobenius matching.* Since t ≡ −2p (mod ℓ), x² − tx + p² ≡ (x + p)² (mod ℓ), so s = −p as required.
4. *Hom-orthogonality.* E is supersingular and C is ordinary, so Hom(E, C) = 0. End_κ(C) = Z[π] because C is ordinary.
5. *Units of R.* disc Z[π] = t² − 4p² ∉ {−3, −4}, so Z[π]^× = {±1} and ψ(R^×) = {±1}.
6. *Units of O₀.* Let a ∈ O₀^× = O^× ∩ O₀. It has finite order m ∈ {1, 2, 3, 4, 6}, with reduced characteristic polynomial among x − 1, x + 1, x² + 1, x² ± x + 1.
   - Since ℓ ≥ 5, 1 is never a root mod ℓ unless a = 1, so χ is injective on O₀^×.
   - Hence χ(O₀^×) is a cyclic subgroup of F_ℓ^× of order at most 6, containing −1.
7. *Count.* W = χ(O₀^×), so #(F_ℓ^×/W) ≥ (ℓ − 1)/6 ≥ 2 for ℓ ≥ 13. For ℓ = 11, the order of W divides gcd(10, m) ≤ 2, so the index is at least 5.
8. *Conclusion.* Theorem 3(a) applies with A = (E × C)/Δ, a surface. ∎

**p = 2.**
1. *The curves.* Take C₁/F₄ with t₁ = 1 and C₂/F₄ with t₂ = 3, both ordinary, with End = Z[π_i] of discriminants −15 and −7. They are Hom-orthogonal over F̄₂, since their CM fields differ.
2. *Frobenius matching.* x² − x + 4 ≡ (x + 2)² (mod 5) and x² − 3x + 4 ≡ (x + 2)² (mod 7), so (ℓ₁, ℓ₂) = (5, 7) and s = −2 = −p.
3. *Units of O₀.* Let a ∈ O^× ∖ {±1} stabilise lines in both E[5] and E[7]. Its characteristic polynomial then has roots mod 5 and mod 7.
   - x² + 1 has no root mod 7.
   - x² ± x + 1 (discriminant −3) has no root mod 5.
   - So O₀^× = {±1}.
4. *Count.* W = ⟨(−1, −1), (−1, 1), (1, −1)⟩ has order 4 in F₅^× × F₇^×, which has order 24. That leaves 6 classes.
5. *Conclusion.* Theorem 3(a) applies with A = (E × C₁ × C₂)/Δ, a threefold. ∎

The enumeration below confirms the counts 6 (p = 2), 5 (p = 3, ℓ = 11) and 11 (p = 7, ℓ = 23) by listing the unit groups of explicit maximal orders and every line.

---

## 6. Theorem 6 (fields whose algebraic part does not contain F_{p²}). PROVED (from §§1–4, De, EM, (R), (WF))

**Statement.** Let κ be algebraic over F_p with F_{p²} ⊄ κ, for any prime p. Equivalently, every finite subfield of κ has odd degree. Examples: F_p, F_p(t), and every imperfect field of that kind. There are abelian 4-folds U, V over F_p with U² ≅ UV ≅ V² and U ≇ V over κ. So for every k whose algebraic closure of F_p is κ, x = [U] − [V] satisfies x² = 0 and x ∉ 𝕃·K₀(Var_k).

**Construction.**
1. *The quaternionic factor.* Q = S of Lemma 4: F = Q(√p), O = End(S) maximal, and End_κ(S) = O by §4.
2. *The prime ℓ.* Let ℓ be the least prime factor of 4p − 1. It is odd, it is not p, and ℓ ≥ 3.
3. *The residue s.* Put s ≡ 1/2 (mod ℓ). Then s² ≡ 1/4 ≡ p, and s ≢ −s.
4. *The primes of F.* Since ℓ ∤ 4p, Z[√p] is maximal at ℓ, so 𝔩 = (ℓ, √p − s) and 𝔩̄ = (ℓ, √p + s) are distinct primes of degree 1, with s₁ = s and s₂ = −s.
5. *The curves.* C₁/F_p is ordinary with trace 1 and End = Z[π₁] (De); its discriminant 1 − 4p gives Z[π₁]^× = {±1}. C₂ is its quadratic twist, with π₂ = −π₁.
6. *Frobenius matching.* x² − x + p ≡ (x − s)² and x² + x + p ≡ (x + s)² (mod ℓ), since 2s ≡ 1 and s² ≡ p.
7. *Hom-orthogonality over κ.* S is supersingular and the C_i are ordinary. Over F_{p^r} with r odd, π₂^r = −π₁^r, so C₁ and C₂ stay non-isogenous over κ.
8. *The level.* So Lemma 2 applies with 𝔑 = 𝔩𝔩̄ = ℓO_F, and A = (S × C₁ × C₂)/Δ is a 4-fold over F_p.

**The class inequality h(O₀(ℓO_F)) > h⁺(F).** By (EM), h(O₀) ≥ ½ζ_F(−1)h_F(ℓ + 1)² ≥ 8ζ_F(−1)h_F, using ℓ ≥ 3. Also h⁺ ≤ 2h_F, with h⁺ = h_F if p = 2 or p ≡ 1 (mod 4), because there the fundamental unit has norm −1.

The lower bound for ζ_F(−1) comes from the functional equation ζ_F(−1) = D^{3/2}ζ_F(2)/(4π⁴) > D^{3/2}/(4π⁴), with D = p or 4p. Splitting by cases:
- *p ≡ 3 (mod 4), p ≥ 7.* D ≥ 28 gives ζ_F(−1) > 0.38 > 1/4, so 8ζh > 2h ≥ h⁺.
- *p ≡ 1 (mod 4), p ≥ 17.* D ≥ 17 gives ζ_F(−1) > 0.18 > 1/8, so 8ζh > h = h⁺.
- *Remaining primes.* These use Siegel's formula ζ_F(−1) = (1/60)Σσ₁((D − b²)/4), as in GrothendieckRingNotReducedInCharacteristicP.md, Lemma 3.1, input (Si):

| p | ℓ | ζ_F(−1) | h_F | h⁺ | mass ½ζh(ℓ+1)² |
|---|---|---|---|---|---|
| 2 | 7 | 1/12 | 1 | 1 | 8/3 |
| 3 | 11 | 1/6 | 1 | 2 | 12 |
| 5 | 19 | 1/30 | 1 | 1 | 20/3 |
| 13 | 3 | 1/6 | 1 | 1 | 4/3 |

So h(O₀) > h⁺(F) for every p, and Theorem 3(b) applies. ∎

For the eight primes {2, 3, 5, 7, 11, 13, 17, 29} left open by GrothendieckRingNotReducedInCharacteristicP.md, the masses are 8/3, 12, 20/3, 16/3, 3388/3, 4/3, 2312/3, 9. All exceed h⁺ ∈ {1, 2}.

---

## 7. Theorem A and the descent check. PROVED

**Proof of Theorem A.** Let k have characteristic p and let κ be the algebraic closure of F_p in k.
- If F_{p²} ⊆ κ, apply Theorem 5.
- Otherwise, no F_{p^{2j}} lies in κ, since each would contain F_{p²}. Apply Theorem 6.
- In characteristic 0, the repository note GrothendieckRingNotReduced (AllFieldsCharZero.md §3, and independently SecondProofAndLines.md Thm 1.2) gives a nonzero square-zero element for every field, on the inputs listed there. ∎

**Descent from the perfect closure, checked.** Over imperfect k, the proof of Theorem C in GrothendieckRingNotReducedInCharacteristicP.md runs as follows:
- define x over a finite field inside k;
- prove x² = 0 there;
- map to k′ = k^{perf} and apply Φ.

Each step is sound.
1. *Base change is a ring map.* X ↦ (X_{k′})_red respects the scissor relations and products, and sends 𝕃 to 𝕃.
2. *The algebraic part is unchanged.* The algebraic closure of F_p in k′ is still κ, by the argument in §3.
3. *Hom groups are unchanged.* Hom groups of abelian varieties defined over κ do not grow from κ to k′, because k′/κ is regular.
4. *The detector exists.* (LL_p) is available because k′ is perfect.

So the exact statement is: **for every field k of positive characteristic, K₀(Var_k) contains x with x² = 0 and x ∉ 𝕃·K₀(Var_k)**. Nothing is claimed about the image of x in K₀(Var_k)[𝕃^{-1}], or about the kernel of K₀(Var_k) → K₀(Var_{k^{1/p}}).

**Corrections to our supplied files.**
- *GrothendieckRingNotReducedInCharacteristicP.md, Open question 2.* It says that over F̄_p every abelian square-zero witness needs non-Eichler endomorphism algebras, that these are only B_{p,∞}, and that "whose maximal orders all have class number 1" closes the case. The algebra is right. The conclusion is not, because the endomorphism order of a witness need not be maximal. Theorem 5 answers the question: K₀(Var_{F̄_p}) is not reduced for p ∈ {2, 3, 5, 7, 13}.
- *GrothendieckRingNotReduced, README "Characteristic p".* It asserts nilpotents for k ⊇ F̄_p and every prime p. Its own Extensions.md Thm 4.3 lists only p = 11 or p ≥ 17. That assertion is now correct, by Theorem 5.

---

## 8. Proposition 7 (least witness dimension over F̄_p). PROVED (x ≠ 0 from (R), (WF))

**Statement.** Over F̄_p, consider differences [U] − [V] of abelian varieties with U² ≅ UV ≅ V² and U ≇ V. The least possible dim U is:
- 1 if p ∉ {2, 3, 5, 7, 13};
- 2 if p ∈ {2, 3, 5, 7, 13}.

(Compare the repository note GrothendieckRingNotReduced, Extensions.md Prop. 1.4: over C and Q̄ the least dimension is 4.)

By GrothendieckRingNotReduced, Extensions.md Thm 4.2(3), the nilradical of the monoid ring of abelian varieties is spanned by such differences, and the relation ρ preserves dimension. So the statement also bounds the lowest degree of a nilpotent of that monoid ring.

**Proof.**
1. *Dimension 1 is impossible for p ∈ {2,3,5,7,13}.* Suppose U and V are elliptic curves with U ρ V. Then V is a summand of U², so V = P ⊗ U with P = Hom(U, V) projective of rank 1 and P ⊕ Λ ≅ Λ², where Λ = End(U).
   - If U is ordinary, Λ is commutative. Then P ≅ det(P ⊕ Λ) ≅ Λ.
   - If U is supersingular, Λ is a maximal order of B_{p,∞}, of class number 1 for these p, so P ≅ Λ.
   - Either way U ≅ V.
2. *Dimension 1 is possible for p ∉ {2,3,5,7,13}.* This is witness W₁ of GrothendieckRingNotReducedInCharacteristicP.md, using h(B_{p,∞}) > 1.
3. *Dimension 2 for p ≥ 3.* Theorem 5.
4. *Dimension 2 for p = 2.* Work over F₁₆, where E has π = 4. Take C/F₁₆ ordinary with t = −5 (discriminant −39, so units ±1). Then x² + 5x + 16 ≡ (x − 4)² (mod 13), and ℓ = 13. As in §5, χ(O₀^×) has order at most 6 in F₁₃^×, so there are at least 2 free classes; the enumeration gives exactly 2 for the worst line. ∎

Over F_{p²} itself the dimension used for p = 2 is 3. Over the fields of Theorem 6 it is 4. Neither is shown to be minimal.

---

## What is new relative to the sources

- **Theorem A.** New. It closes all remaining cases of the characteristic-p statement: p ∈ {2,3,5,7,13} over all fields, and p ∈ {11,17,29} over fields without F_{p²}. It also removes every arithmetic restriction from Theorem C of GrothendieckRingNotReducedInCharacteristicP.md.
- **Lemma 2 and Theorem 3.** New: level-structure gluing as a source of non-Hermite endomorphism orders. Gluings (E × C)/Γ appear in our files only as a way to get Hom-orthogonal witnesses (GrothendieckRingNotReduced, Extensions.md Thm 4.3). Using them to make the order non-maximal at a prime ℓ ≠ p, so as to beat class number 1, is new.
- **Lemma 1.** A mild strengthening of Lemma 2 of GrothendieckRingNotReduced (Proof.md): it decides isomorphism within a ν-class instead of proving freeness.
- **Lemma 4.** A short self-contained replacement for the Waterhouse citation.
- **Proposition 7.** New. In characteristic p the least witness dimension over F̄_p is 1 or 2, whereas in characteristic 0 it is 4.
- None of this appears in the Hexagon book 2612.02076 or its companion 2612.03957. They supply only (R) and (WF).

## Enumeration-only data

The program `glue_check.cpp` (beside this file; `g++ -O2 -std=c++17`; runs in under two seconds) checks the following. None of it is used as a proof.

- *Part A (Theorem 6), every prime p < 1500 (239 primes).* For ℓ the least prime factor of 4p − 1 and s = 1/2 mod ℓ, it checks s² ≡ p, the double root of x² − x + p at s, and s ≢ −s. It also checks ½ζ_F(−1)h_F(ℓ+1)² > h⁺(F), with ζ_F(−1) from Siegel's formula and h, h⁺ from cycles of reduced indefinite forms. There are no failures. Small cases are as in the table of §6, plus p = 7: ℓ = 3, mass 16/3, h⁺ = 2; and p = 29: ℓ = 5, mass 9.
- *Part B (Theorem 5), every prime 3 ≤ p < 1500.* For ℓ the largest prime below 4p, it checks ℓ > 2p and ℓ ≥ 11, that t = ℓ − 2p is ordinary, and t ≡ −2p (mod ℓ). There are no failures.
- *Part C.* Explicit maximal orders: the Hurwitz order (|O^×| = 24), Z⟨1, i, (1+j)/2, (i+k)/2⟩ in (−1,−3) (12 units) and in (−1,−7) (4 units). Explicit splittings mod ℓ are found by search. Over all lines, the number of free gluing classes is:
  - p = 2, (5, 7): exactly 6 for every pair of lines;
  - p = 2 over F₁₆, ℓ = 13: at least 2;
  - p = 3, ℓ = 11: at least 5;
  - p = 7, ℓ = 23: at least 11.

## Open questions

1. **Higher nilpotency order in characteristic p.** Within one endomorphism genus all products x_P x_{P′} vanish (GrothendieckRingNotReduced, Extensions.md Thm 4.3). Over F̄_p there is only one supersingular isogeny class, so Hom-orthogonal quaternionic genera are not available. Does K₀(Var_{F̄_p}) contain z with z² ≠ 0 = z³?
2. **Least dimensions over F_p and F_{p²}.** Over F_{p²} with p = 2, is there an abelian surface witness? Over fields without F_{p²}, Theorem 6 uses dimension 4. Dimension 2 (S itself) works whenever h(B_{Q(√p)}) > h⁺, for instance by Lemma 3.1 of GrothendieckRingNotReducedInCharacteristicP.md. Is dimension 3, S glued to one curve, enough for all p? The mass bound ½ζ_F(−1)h_F(ℓ+1) > h⁺(F) for a single ℓ fails for p = 2 (mass 1/3), so p = 2 would need the gluing classes themselves.
3. **Localisation.** Is x ≠ 0 in K₀(Var_k)[𝕃^{-1}] for the witnesses of Theorems 5–6?
4. **Non-abelian witnesses.** Is every nilpotent of K₀(Var_k) in characteristic p a combination of abelian-variety differences modulo 𝕃?
