# Motivic and cohomological consequences of resolution in positive characteristic

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.


Project statements used (PDF location, Lean name):

- **[C-perf]** Theorem C, perfect-field row (overview 997-1027, row at 1011). For every reduced X separated of finite type over a perfect field k and every closed nowhere dense B ⊇ Sing X: a strict log resolution of (X, B). That means one blowup π: W → X of an ideal J with V(J) ⊆ B, π proper, W regular, I_{π⁻¹B} snc, π an isomorphism over the open snc locus of B (Def. 2.1.4, 942-951). Lean: `LogResolutionOver`, `ResolutionOver`, closed theorem `logResolutionOverQuasiExcellent` with the perfect-field instance.
- **[C-QE]** Theorem C, first row (1010). The same over any quasi-excellent ring all of whose residue fields are F-finite.
- **[M]** Theorem M (1228-1247). Let k be F-finite of characteristic p, X integral, separated and of finite type over k, and D ⊆ X closed. Then there is one blowup π: W → X with V(a) ⊆ D ∪ Sing X, W integral and regular, W ∖ π⁻¹(Reg X ∖ D) an snc divisor, and π an isomorphism over G_D ⊇ Reg X ∖ D. Lean: `logResolutionOfFiniteFrobenius`.
- **[B3]** Theorem B(iii) principalization (976-979, proof 1329-1334). X is reduced, Noetherian and QE with all residue fields F-finite, and I is an ideal. Then π = π₁π₂ (blowup of I, then a blowup over X ∖ U) is proper, W is regular, I·O_W is effective Cartier, π⁻¹(X ∖ U) is snc, and π is an isomorphism over U = X ∖ (V(I) ∪ Sing X). Lean: `principalizationTheorem`.
- **[K1]** Theorem K(i) (1196-1213), perfect-field form (1202-1203). Lean: `Together.Embedded.embeddedResolutionBySequencePerfectField`.
- **[WF]** Theorem J(iv), weak factorization with and without boundary (1167-1190; exact form at 4993-5047). Lean: `WeakFactorizationAndEmbedded.weakFactorization`, `...weakFactorizationWithBoundary`.

Classical inputs, cited and not reproved:

- **(H)** Hartshorne II.7.17: a projective birational morphism onto a quasi-projective variety is the blowup of a coherent ideal. Overview 5034 records the same consequence.
- **(Reg-Sm)** Over a field K, a finite-type K-scheme that is regular at a point with residue field separable over K is smooth over K there. Stacks Project, Algebra, section "Smooth algebras over fields".
- **(CV)** The change of variables formula for K-analytic isomorphisms of open subsets of Kⁿ, K a non-archimedean local field of any characteristic. Igusa, *An introduction to the theory of local zeta functions*, §7.4.

---

## 1. Catalogue (ranked by what it buys)

DEL = DELIVERED by the stated project theorems; NOT = NOT DELIVERED; UNC = UNCLEAR.

| # | Result conditional on resolution (source read) | Exact form of resolution needed | Verdict | Project input |
|---|---|---|---|---|
| 1 | Bittner presentation K₀(Var_k) = K₀^bl (smooth projective generators, blowup relations). Bittner math/0111062, Thm 3.1. In char p "if weak factorization holds": Joshi 1811.02614 l.72-78, Bot–Cangini–van Santen 2509.10464 l.20-23 | (a) weak factorization, iso over U, centres away from U with nc to an snc boundary; (b) smooth projective snc completion of smooth quasi-projective U; (c) embedded resolution of the closure of a smooth Y compatible with the boundary | **DEL**, perfect k, projective form (§2.1) | WF with boundary, M or C-perf, K1, (H) |
| 2 | Larsen–Lunts K₀(Var_k)/(L) ≅ Z[SB] (math/0110255, Thm 2.3, Prop 2.7; char 0 there) | Bittner generation plus weak factorization of birational smooth projective varieties | **DEL**, perfect k (§2.2) | WF, C-perf, (H) |
| 3 | Integral Chow-motive measure K₀(Var_k) → K₀(Chow(k,Z)) (Gillet–Soulé/Guillén–Navarro in char 0; Bittner Cor.) | Bittner (bl) | **DEL**, perfect k (§2.3) | via #1 |
| 4 | Annala–Satriano–Sundbo 2610.02690: Hodge/de Rham/crystalline realizations of K₀(Var_k); K-equivalent varieties (birational CY) have equal Hodge numbers, de Rham Betti numbers and crystalline isomorphism type; universally homeomorphic smooth projective surfaces with different classes; classes of curves of different genus algebraically independent | "Weak resolution by projective modifications" over perfect k: every reduced finite-type X has a projective birational Y → X with Y smooth (l.644-660) | **DEL** (§2.4). Flag: ASS is AI-assisted and unaudited | C-perf (one blowup, hence projective) |
| 5 | Rationality of Igusa's local zeta function over local fields of char p (open: Zúñiga-Galindo math/9909184 l.25-35; still open in 1611.02111, 1802.00318) | Log resolution of (A^n_K, V(f)) over K = F_q((t)), plus smoothness at K-points | **DEL** (§3, full proof) | M (or C, F-finite row 1012) |
| 6 | Kato's cohomological Hasse principle, p-part. Kerz–Saito 1010.5930, Thm 8.1 for ℓ = p; Conj 0.1 (finite field) and 0.2 (henselian DVR) | (G)_{p,q} for all q (l.2340-2352): regular projective X' → X, generically finite of degree prime to p, with π⁻¹(W)_red an admissible snc divisor | **DEL** for X projective: geometric case over perfect k; arithmetic case when R is mixed characteristic or complete (§4) | B3 (plain log resolution is not enough; see the kill in §4) |
| 7 | KS Thm 9.3/Cor 9.4, p-part: CH^d(X,q;Z/p^m) ≅ H_et^{2d-q} for all q; CH^r(Z,q;Z/p^m) finite for r ≥ dim Z, Z quasi-projective over F_q | #6, plus birational modifications in place of Gabber | **DEL** (§4) | #6, C-perf |
| 8 | Jannsen–Saito 0910.2815, Thm 0.3 (Q/Z, p included): (RS)_d or (RES)_{t-2} | (RS)_d: proper birational smooth resolution, plus smooth projective snc completion of smooth U. (RES)_t: embedded resolution of W with nc to the boundary | **DEL** for quasi-projective U. Clause 2 of (RS)_d is false as literally written for non-quasi-projective U in any characteristic (a smooth proper non-projective threefold is not open in a projective variety); harmless | C-perf, M, K1 |
| 9 | Friedlander–Voevodsky / Voevodsky DM_gm with Z-coefficients in char p; Suslin's comparison; Geisser–Schmidt 1405.2752 tame CFT p-part (Def. l.698-713) | (2): every proper birational Y → X over smooth X is dominated by a **tower of blowups with smooth centres** | **NOT** (§5 kill) | no regular centres outside J(iv); J(iv) has blowdowns; strong factorization not claimed (overview 5036-5037) |
| 10 | Hacon–Witaszek 2009.02631, Thm 1.1 (MMP for Q-factorial dlt 4-folds, p > 5, and mixed char) and Cor 4.6-4.8 | Log resolutions of all pairs birational to Y, "given by a sequence of blow-ups along the non-snc locus" (l.30-36, 141-143) | **UNC** (§5) | C-perf/C-QE give one blowup, an isomorphism over the snc locus, but V(J) may meet that locus |
| 11 | Denef–Loeser motivic zeta function, rationality in char p | Embedded resolution with smooth source (delivered: J(i), C-perf) plus the char-p change of variables for arcs (Sebag; Chambert-Loir–Nicaise–Sebag), not re-read here | **UNC**: resolution half delivered | J(i) |
| 12 | Birational invariance of torsion in WO-cohomology, Witt-rational singularities (Chatzistamatiou–Rülling 1104.2145) | none: quasi-resolutions suffice | not needed (already unconditional) | — |
| 13 | Geisser duality via cycle complexes (math/0608456) | none for duality; Kato input via JS (l.1419) | unconditional; p-part of its Kato corollary now follows from #6 | — |
| 14 | Parshin-type and Q-coefficient motivic statements (Geisser), Weibel K-dimension in char p (Geisser–Hesselholt "strong resolution") | Q-coefficients: alterations suffice (Kelly 1305.5349); Weibel: proved unconditionally (Kerz–Strunk–Tamme) | not needed | — |
| 15 | MMP in dimension ≥ 5 in char p | vanishing theorems, not resolution | **KILLED** as a route: resolution is not the bottleneck | — |

---

## 2. Grothendieck ring results over a perfect field k of characteristic p

### 2.0 Lemma (U-admissible blowups). PROVED

Let X̄ be a regular integral projective k-variety and U ⊆ X̄ an open set whose complement is the support of an effective Cartier divisor D. Let f: W → X̄ be a projective birational morphism, W integral, with f an isomorphism over U. Then W ≅ Bl_{I°}X̄ for a coherent ideal I° with V(I°) ⊆ X̄ ∖ U.

*Proof.*
1. By (H), W = Bl_I X̄ for some nonzero coherent ideal I.
2. Over U, f is an isomorphism, so I|_U = I·O_W|_U is invertible. Write I|_U = O_U(−D₀) with D₀ effective Cartier on U.
3. The closure D̄₀ is a Weil divisor on the regular scheme X̄, hence Cartier. F := I ⊗ O(D̄₀) is a coherent fractional ideal with F|_U = O_U.
4. A function regular on U is locally g/h^m, where h is a local equation of D. So F ⊆ ⋃_m O(mD), and by coherence and quasi-compactness F ⊆ O(mD) for some m.
5. Put I° := F(−mD) = I·N with N = O(D̄₀ − mD) invertible. Then I° ⊆ O_X̄ and I°|_U = O_U, so V(I°) ⊆ X̄ ∖ U.
6. Locally N = (g), and ⊕ I^d g^d ≅ ⊕ I^d as graded algebras up to the degree twist, compatibly on overlaps. Hence Bl_{I°} = Bl_I = W. ∎

### 2.1 Theorem (Bittner presentation in characteristic p). PROVED-MOD-RES

For k perfect of characteristic p, the map K₀^bl(k) → K₀(Var_k), [X]^bl ↦ [X], is a ring isomorphism. Here K₀^bl(k) is generated by isomorphism classes of smooth projective k-varieties with relations [∅] = 0 and [Bl_Z X] − [E] = [X] − [Z] for Z ⊆ X smooth closed. Consequently Bittner's duality involution D_k on K₀(Var_k)[L⁻¹] (L ↦ L⁻¹, [X] ↦ L^{−dim X}[X] for X smooth projective connected) exists.

*Uses:* WF with boundary (overview 1167-1177, 5011-5019); M (1228-1247); K1 (1196-1203); Lemma 2.0.

*Proof.* Bittner's proof (arXiv:math/0111062 207-376) uses resolution in exactly three places. I verify each in the projective form, using that over perfect k "regular" equals "smooth" (overview 1151, 4995).

*Step 1 (presentation (sm)).* This needs only that every reduced variety over k has a dense open smooth subset, which is generic smoothness over a perfect field. Bittner's argument (lines 213-246) is then verbatim, restricted to quasi-projective strata.

*Step 2a (completions exist).* Let X be smooth, connected and quasi-projective, and let X̄ be its projective closure. Apply M with D = X̄ ∖ X. Since X is smooth, Sing X̄ ⊆ D and Reg X̄ ∖ D = X.
- The blowup π: W → X̄ is projective, W is regular, hence smooth.
- W ∖ π⁻¹(X) is an snc divisor.
- π is an isomorphism over G_D ⊇ X: take S = ∅ at points of X.

So W is a smooth projective completion of X with snc boundary. Its strata D_K are Zariski-locally V(z_i : i ∈ K) for part of a regular system of parameters, so they are regular, hence smooth and projective.

*Step 2b (independence of the completion).* Let X̄₁, X̄₂ be two smooth projective snc completions of X.
1. Let Γ be the closure of the diagonal of X in X̄₁ × X̄₂. Then Γ is integral and projective, and Γ ∩ (X × X̄₂) is the graph of X → X̄₂, so Γ ⊇ X with both projections isomorphisms over X.
2. Apply M to Γ with D = Γ ∖ X ⊇ Sing Γ. This gives W regular projective, with W ∖ X an snc divisor and W → Γ an isomorphism over X.
3. For j = 1, 2, the map W → X̄_j is projective birational and an isomorphism over X, and X̄_j ∖ X is a Cartier divisor. By Lemma 2.0, W = Bl_{I_j}X̄_j with V(I_j) ⊆ X̄_j ∖ X.
4. Apply WF with boundary to (Y, V, I) = (X̄_j, X, I_j). Since V(I_j) ∩ V = ∅, the set B = V(I_j) ∪ (Y ∖ V) equals Y ∖ X (overview 5044). We get a chain W = V₀, …, V_l ≅ X̄_j with the following properties.
   - Each V_i is integral, regular, and a blowup of X̄_j along an ideal with zero set in X̄_j ∖ X. So V_i is smooth projective and contains X.
   - Each V_i ∖ X is an snc divisor.
   - Consecutive terms differ by a blowup along a regular (smooth) closed subscheme lying in the boundary, snc-compatible with it (centre C = (z_i : i ∈ T), boundary ∏_S z_i; overview 5016-5019).
   A disconnected centre is blown up one component at a time, and a component of codimension 1 gives an isomorphism.
5. This is exactly the factorization Bittner invokes (Thm 2.1 and lines 288-296), and his computation (lines 296-336) is then verbatim. The irreducible centre lies in some boundary component D₀ because it is irreducible and contained in the union of the components.

*Step 2c (additivity).* Let X be smooth, connected and quasi-projective, and Y ⊆ X smooth closed. Take the completion X̄ from 2a with boundary D. Apply K1 with M = X̄, E = D, X := Ȳ (closure of Y), Z := Ȳ ∩ D. Check the hypotheses:
- M is regular of finite type over perfect k, so K1 applies (overview 1202).
- D is snc.
- Z is nowhere dense in Ȳ because Y is dense in Ȳ.
- At y ∈ Y the boundary is the unit ideal and Y is regular, so Ȳ is good with E at every point of Ȳ ∖ Z (S = ∅, T = the parameters cutting out Y).

The output is a finite sequence of blowups with centres over Z ⊆ D, so π is an isomorphism over X. The total space W is regular, and projective as an iterated blowup of a projective variety. π⁻¹(Z ∪ D) = π⁻¹(D) is snc, and the strict transform of Ȳ is good with π⁻¹(D): regular and with normal crossings with the boundary. This is the completion Bittner needs at lines 337-343, and lines 344-369 are verbatim.

*Step 2d.* Bittner's restriction to projective generators (lines 371-376) is Step 2a. ∎

*Exchange (Decidability.md, ArithmeticGeometry.md):* the projective snc completion plus the U-admissible-blowup trick is a reusable package. It turns any "weak factorization ⇒ X" argument from char 0 into char p over perfect fields, provided the argument only factors projective maps.

### 2.2 Theorem (Larsen–Lunts in characteristic p). PROVED-MOD-RES

For k perfect, let SB_k be the set of stable birational classes of integral smooth projective k-varieties, and Z[SB_k] the free abelian group on it. Its product is [X]·[Y] = Σ over the components of X × Y, which is well defined on SB classes. Then X ↦ Σ_{components} SB(X_j) extends to a surjective ring homomorphism K₀(Var_k) → Z[SB_k] with kernel (L).

*Proof.*
1. *Well defined.* By 2.1 it suffices to check the (bl) relations.
   - Bl_Z X is birational to X componentwise.
   - E = ⊔_j P(N_{Z_j/X}) is a Zariski-locally trivial P^{c_j−1}-bundle over Z_j, because N_{Z/X} is locally free for a regular immersion of regular schemes. So E_j is birational to Z_j × P^{c_j−1}, hence stably birational to Z_j.
   - So [Bl_Z X] − [E] and [X] − [Z] have the same image.
2. *Surjective.* Clear.
3. *Kernel contains (L).* L = [P¹] − [pt] ↦ 0.
4. *Kernel is contained in (L).* Let a be in the kernel. By 2.1, write a = Σ[X_i] − Σ[Y_j] with integral smooth projective terms. Freeness of Z[SB] pairs the X_i with the Y_j up to stable birationality. So it suffices that X ~_SB Y implies [X] − [Y] ∈ (L).
   - Since [X × P^n] − [X] = [X](L + … + L^n), we may assume X and Y are birational, smooth, projective and integral.
   - Let Γ be the closure of the graph and W → Γ its resolution by one blowup (C-perf). W is regular, integral and projective.
   - By (H), W = Bl_I X = Bl_{I′} Y for nonzero ideals.
   - WF without boundary (overview 5000-5004) factors W → X and W → Y into blowups and blowdowns of smooth projective varieties along regular, hence smooth, centres.
   - Each step changes the class by ±([E] − [Z]) = ±Σ_j [Z_j](L + … + L^{c_j−1}) ∈ (L). ∎

### 2.3 Corollary (integral Chow-motive measure). PROVED-MOD-RES

For k perfect, X ↦ [h(X)] (integral Chow motive) on smooth projective X extends to a ring homomorphism χ: K₀(Var_k) → K₀(Chow(k, Z)).

*Proof.* Manin's blowup formula holds over any field with Z-coefficients: h(Bl_Z X) ≅ h(X) ⊕ ⊕_{i=1}^{c−1} h(Z)(i) and h(E) ≅ ⊕_{i=0}^{c−1} h(Z)(i). The (bl) relation therefore maps to 0, and multiplicativity holds by h(X × Y) = h(X) ⊗ h(Y). Apply 2.1. ∎

### 2.4 Theorem (non-reduced Grothendieck rings in characteristic p). PROVED-MOD-RES

Let p = 11 or p ≥ 17. Let E₁ ≇ E₂ be supersingular elliptic curves over F̄_p; two exist iff p = 11 or p ≥ 17 (Silverman V.4.1(c), quoted in Joshi l.142-150).
1. For every field k ⊇ F̄_p, the element ν = [E₁] − [E₂] ∈ K₀(Var_k) is nonzero and ν² = 0.
2. There is a finite field F_q (q a power of p) such that ν is a nonzero nilpotent in K₀(Var_{F_q}).
3. ν is killed by every motivic measure with values in a reduced ring. This includes every point count X ↦ |X(F_{q^n})|, every ℓ-adic Euler characteristic, and the Hodge and de Rham measures of ASS.

In characteristic 0, existence of nilpotents in K₀(Var) is open (BCvS, Question). BCvS proved nilpotents only in K₀^bl (2509.10464 l.29-60).

*Proof.*
1. *ν² = 0.* Deligne's theorem (Shioda, quoted in BCvS l.33-35) gives E₁ × E₁ ≅ E₁ × E₂ ≅ E₂ × E₂ over F̄_p, hence over k. So ν² = [E₁²] − 2[E₁E₂] + [E₂²] = 0. This part needs no resolution.
2. *ν ≠ 0.* Base change gives a ring map K₀(Var_k) → K₀(Var_{k̄}), and k̄ is perfect. By 2.2 it suffices that SB(E₁) ≠ SB(E₂) over k̄. If E₁ × P^n were birational to E₂ × P^n, Albanese varieties would agree: a rational map from a smooth variety to an abelian variety extends (Weil), so Alb is a birational invariant of smooth projective varieties, and Alb(E × P^n) = E. That gives E₁ ≅ E₂, a contradiction. Alternatively use the Albanese measure of Joshi Thm 2.2.1 on K₀^bl and Theorem 2.1.
3. *Finite field.* E₁ and E₂ have models over F_{p²} (supersingular j-invariants lie in F_{p²}). The isomorphisms in Deligne's theorem involve finitely many coefficients, so they are defined over some finite F_q ⊇ F_{p²}. Nonvanishing over F_q follows by base change to F̄_p.
4. *Reduced targets.* A ring homomorphism into a reduced ring kills nilpotents. |X(F_{q^n})| is a ring homomorphism K₀(Var_{F_q}) → Z. ∎

*Remark (what sees ν).* Z[SB] and Z[Abelian varieties] are not reduced, because (SB(E₁) − SB(E₂))² = 0 there. The integral Chow-motive measure 2.3 detects ν, since h¹(E) with Z-coefficients determines E. Isogeny-invariant measures (point counts, ℓ-adic, Q-motives, crystalline with Q-coefficients) do not.

### 2.5 Delivered from Annala–Satriano–Sundbo. PROVED-MOD-RES, conditional on ASS being correct

ASS's hypothesis (2610.02690 l.644-660) is that every reduced finite-type X over perfect k admits a projective birational Y → X with Y smooth. C-perf gives one blowup π: W → X with V(J) ⊆ Sing X nowhere dense. This blowup is projective, it is an isomorphism over the dense open Reg X, hence birational, and W is regular, hence smooth. So the hypothesis holds (their proof only uses it for integral projective X).

Hence, over every perfect field of characteristic p:
- (ASS Thm A) Hodge, de Rham and crystalline realizations factor through K₀(Var_k).
- (ASS Cor 4.12, 4.13) K-equivalent smooth projective varieties, in particular birational Calabi–Yau varieties, have equal Hodge numbers, de Rham Betti numbers and crystalline cohomology isomorphism type. This answers the de Fernex–Mereu question; ASS proved it unconditionally only in dimension ≤ 4.
- (ASS Thm C) There exist universally homeomorphic smooth projective surfaces S, T with [S] ≠ [T] in K₀(Var_k). This answers Nicaise–Sebag's question negatively.
- (ASS Cor 3.23) Classes of curves of different genus are algebraically independent in K₀(Var_k), for example P¹ and a supersingular elliptic curve (Naumann's question).

*Exchange:* by Thm C of ASS, Sebag's "uh-modified" ring K₀^uh is a genuine quotient in char p. Any computing motivic classes in char p must say which ring it uses.

---

## 3. Theorem (Igusa's local zeta function is rational in characteristic p). PROVED-MOD-RES

Let K be a non-archimedean local field of characteristic p, so K ≅ F_q((t)), with ring of integers O, uniformizer t, normalized |·| and Haar measure μ with μ(Oⁿ) = 1. For nonconstant f ∈ K[x₁,…,x_n], the function Z(s) = ∫_{Oⁿ} |f(x)|^s dμ (Re s > 0) is a rational function of T = q^{−s}. Its denominator divides ∏_E (1 − q^{−ν_E} T^{N_E}), where E runs over the components with K-points of π⁻¹(V(f)) for one resolution π, and (N_E, ν_E − 1) are the orders of f∘π and of the Jacobian along E.

This was open (Zúñiga-Galindo, arXiv:math/9909184 l.31-35: "the rationality of Z(f,s) is still an open problem" in positive characteristic; later papers treat only special classes).

*Uses:* M (overview 1228-1247; Lean `logResolutionOfFiniteFrobenius`), or equivalently C, F-finite-field row (1012). Also (Reg-Sm) and (CV).

*Proof.*

*Step 1 (resolution).* K = K^p(t), so [K : K^p] = p and K is F-finite. Apply M with X = A^n_K (integral, separated, finite type, Sing X = ∅) and D = V(f) ≠ X. This gives the blowup π: W → X of an ideal a with V(a) ⊆ D, π proper, W integral and regular of dimension n, E := W ∖ π⁻¹(X ∖ D) = π⁻¹(D) an snc divisor, and π an isomorphism over X ∖ D.

*Step 2 (K-points are smooth).* Let w ∈ W(K).
- w is a closed point with κ(w) = K, and O_{W,w} is regular of dimension n. By (Reg-Sm), W is smooth over K at w.
- By snc there are an affine open U_w ∋ w and z₁, …, z_n ∈ O(U_w), whose germs form a regular system of parameters at w, and S ⊆ {1,…,n} with I_E|_{U_w} = (∏_{i∈S} z_i). If w ∉ E then S = ∅.
- At a K-rational point m_w/m_w² ≅ Ω_{W/K} ⊗ κ(w). So dz₁, …, dz_n is a basis there, and z = (z₁,…,z_n): U_w → A^n_K is étale at w. Shrink U_w so that z is étale on U_w and Ω^n_{U_w/K} = O·dz₁∧…∧dz_n.

*Step 3 (monomial forms).* O_{W,w} is regular, hence a UFD, and each z_i is prime because O/z_i is regular.
- The zero set of f∘π near w is π⁻¹(D) = V(∏_S z_i). So each prime factor of f∘π divides ∏_S z_i, and f∘π = u ∏_{i∈S} z_i^{N_i} with u a unit and N_i ≥ 1.
- Write π^*(dx₁∧…∧dx_n) = g dz₁∧…∧dz_n. Here g ≠ 0 because π is birational. Off π⁻¹(D), π is an isomorphism onto an open subset of A^n, so g is a unit there. Hence g = v ∏_{i∈S} z_i^{ν_i−1} with v a unit and ν_i ≥ 1.
- Shrink U_w so that u and v are units on it. The exponents N_i and ν_i are the orders of f∘π and of the Jacobian along the component of E that is locally V(z_i), so they are global data (N_E, ν_E).

*Step 4 (topology).* π is a blowup, so W ⊆ P^m × X is closed. Hence C := π_K⁻¹(Oⁿ) is closed in the compact set P^m(K) × Oⁿ, so compact. It is open as the preimage of an open set. The zero set of f in Oⁿ has measure 0, and π_K: W(K) ∖ E(K) → (X ∖ D)(K) is a bijection given by an isomorphism of varieties. Therefore
Z(s) = ∫_{C ∖ E(K)} |f∘π|^s · π_K^*μ.

*Step 5 (charts).* For each w ∈ C, the implicit function theorem over the complete field K (z is étale at w) gives a compact open B_w ⊆ U_w(K) ∩ C with the following properties:
- z_K maps B_w bijectively and K-analytically onto the polydisc tᵉOⁿ (note z(w) = 0);
- |u| and |v| are constant on B_w (units, ultrametric continuity).

In the coordinate z, the map π has Jacobian determinant g. By (CV), π_K^*μ = |g| dμ(z) on B_w.

*Step 6 (finite disjoint cover).* By compactness, finitely many B_{w₁}, …, B_{w_m} cover C. The sets B′_j = B_{w_j} ∖ ⋃_{i<j} B_{w_i} are compact open and disjoint, with union C. Each z(B′_j) is a compact open subset of tᵉOⁿ, hence a finite disjoint union of boxes P = ∏_i (b_i + t^r O).

For each coordinate i, either:
- 0 ∉ b_i + t^r O, and then |z_i| = |b_i| is constant on the box; or
- 0 ∈ b_i + t^r O, and then b_i + t^r O = t^r O.

On z⁻¹(P), with N_i = 0 and ν_i = 1 for i ∉ S,
∫ |f∘π|^s π^*μ = |u|^s |v| ∏_i ∫_{P_i} |z_i|^{N_i s + ν_i − 1} dz_i.

The factors are:
- |u|^s = T^c for a constant c;
- a constant |z_i| = q^{−a} contributes q^{−r} q^{−a(ν_i−1)} T^{a N_i};
- P_i = t^r O contributes Σ_{k≥r} (1 − q^{−1}) q^{−k} q^{−k(ν_i−1)} T^{k N_i} = (1 − q^{−1}) q^{−rν_i} T^{rN_i} / (1 − q^{−ν_i} T^{N_i}).

Removing E(K) changes nothing, because in each chart it is a union of coordinate hyperplanes, of measure 0. Summing finitely many such terms proves rationality with the stated denominator. ∎

**Corollary 3.1 (counting over truncated power series). PROVED-MOD-RES.** For f ∈ O[x], let N_j = #{x ∈ (O/t^j)ⁿ : f(x) ≡ 0 mod t^j}. Then P_f(T) = Σ_{j≥0} N_j q^{−jn} T^j = (1 − T Z(f,s))/(1 − T) is rational. Equivalently, (N_j) satisfies a linear recurrence with constant coefficients.

*Proof.* μ{ord f ≥ j} = N_j q^{−jn}, since that set is a union of N_j cosets of t^j Oⁿ. Then Z = Σ_j T^j(a_j − a_{j+1}) with a_j = N_j q^{−jn}, so Z = P(1 − T⁻¹) + T⁻¹. ∎

The same proof gives rationality of the twisted Z(f, χ, s) (insert χ(ac(f∘π)) and use that ac(u) is locally constant).

*Exchange (Decidability.md, Effectivity.md):*
- The existence of the resolution comes with no algorithm (overview 345-347). So this gives no computation of P_f; computability is OPEN.
- Possible route for Effectivity.md: for f with coefficients in F_q(t), apply M over the F-finite field F_q(t) instead. Its K-points lie over points with residue field separable over F_q(t), because F_q((t))/F_q(t) is separable. By (Reg-Sm) the resolution over F_q(t) is smooth there, so it serves over K. It is a finite object, and checking regularity and snc of an explicit blowup over F_q(t) is plausibly decidable via a p-basis Jacobian criterion. A search would then find the candidate-pole denominator. Turning that into an exact P_f still needs an effective chart bound. Not proved.
- Decidability.md: rationality of the counts N_j does not by itself decide existence of an O-point. f has a zero in Oⁿ iff N_j > 0 for all j, a positivity question for a recurrence sequence.

---

## 4. Kato's conjecture, p-part. DELIVERED, proof = hypothesis check

**Theorem 4.1. PROVED-MOD-RES (given Kerz–Saito Thm 8.1).** Let n = p^r. Then:
- for X smooth projective connected over a finite field of characteristic p: KH_a(X, Z/nZ) = 0 for a > 0, and KH_a(X, Q_p/Z_p) = 0 for a > 0;
- for X regular, connected and projective over a henselian DVR R with perfect residue field of characteristic p, where R is of characteristic 0 or complete (for example O_k for a local field k of either characteristic): KH_a(X, Z/p^r) = 0 for all a (Conj 0.2).

Together with KS's prime-to-p theorem, Kato's Conjectures 0.1 and 0.2 hold for all n for projective X.

*Proof.* KS Thm 8.1 (arXiv:1010.5930 l.2852-2870) gives this for ℓ = p, X projective, provided (G)_{p,a−2} holds. I prove (G)_{p,q} for all q. Recall (G)_{p,q} (l.2340-2352): for X ∈ S^irr_reg and a proper closed W ⊂ X with dim W ≤ q, there must exist X′ ∈ S^irr_reg and a surjective, generically finite morphism π: X′ → X of degree prime to p, such that π⁻¹(W)_red is an admissible snc divisor (Def 2.2, l.745-756).

*Geometric case.* X is regular, projective and irreducible over perfect k. It is QE with F-finite residue fields (finite type over a perfect field, overview 1011). Apply B3 with I = I_W.
- The output π: X′ → X is proper, X′ is regular, I_W·O_{X′} is effective Cartier, and π⁻¹(W) (= π⁻¹(X ∖ U), since Sing X = ∅) is snc.
- X′ is projective (two blowups of a projective variety) and integral (blowups of an integral scheme along nonzero ideals).
- π is birational (an isomorphism over X ∖ W), hence surjective and of degree 1.
- π⁻¹(W) = V(I_W·O) is a Cartier divisor whose support is snc.
- In the geometric case every snc divisor is admissible.

*Arithmetic case.* R is excellent (characteristic 0) or complete, the residue fields of points of X over the closed point are finitely generated over a perfect field, and the generic-fibre residue fields have characteristic 0 or are finitely generated over F-finite K = Frac R. So X is QE with all residue fields F-finite, and B3 applies (via C-QE, overview 1010).
- If X ⊆ X_s, then X is a variety over the residue field and we are in the geometric case.
- Otherwise X is flat. Take I = I_W·(ϖ), with ϖ a uniformizer, so V(I) = W ∪ X_s.
- B3 gives X′ regular projective integral, with π⁻¹(W ∪ X_s) snc and I·O_{X′} invertible.
- In a local domain, a factor of an invertible ideal is invertible. So I_W·O_{X′} is invertible, and π⁻¹(W) is a Cartier divisor, hence a union of components of the snc divisor π⁻¹(W ∪ X_s).
- So X′_{s,red} is snc (X′ ∈ S_reg), and the flat components of π⁻¹(W) together with X′_{s,red} form an snc divisor (admissible).
- π is birational, so of degree 1. ∎

*Kill recorded:* the first attempt used plain log resolution of (X, W ∪ X_s). It fails because π⁻¹(W) can then have non-divisorial pieces inside π⁻¹(X_s). Principalization (B3) is what makes π⁻¹(W) Cartier.

**Corollary 4.2. PROVED-MOD-RES (given KS §9).** For X smooth projective of dimension d over F_q, the cycle map CH^d(X, q; Z/p^m) → H_et^{2d−q}(X, Z/p^m(d)) is an isomorphism for every q; KS proved this only for q ≤ 2. For Z quasi-projective over F_q, CH^r(Z, q; Z/p^m) is finite for all r ≥ dim Z.

*Proof.*
1. KS's long exact sequence (9.6) (l.3138-3150) uses Thm 9.1, which holds for n = p^m when X is smooth over a perfect field. With KH_{q+1} = KH_{q+2} = 0 from 4.1, it gives the isomorphism. The target is finite (étale cohomology of W_mΩ^d_log over a finite field).
2. For finiteness, follow KS's proof of Cor 9.4 (l.3165-3180) with Gabber's prime-to-ℓ alteration replaced by a birational resolution.
   - Reduce to Z integral by the localization sequence (9.5) and induction on dimension.
   - Take the projective closure Z̄ and resolve it by C-perf: X → Z̄ is one blowup, X is smooth projective, and X → Z̄ is an isomorphism over a dense open V ⊆ Z.
   - For r ≥ dim, finiteness for all such r is insensitive to passing to dense opens (localization, induction), and it holds for X: by part 1 for r = d, and for r > d by KS/JS2 Lemma 6.2. ∎

---

## 5. Kills and unclear items

- **K1, Friedlander–Voevodsky integral motives and everything routed through Voevodsky's Thm 4.1.2. KILLED as a consequence.** The hypothesis, quoted in Geisser–Schmidt's form (arXiv:1405.2752 l.698-713; the FV form has the same clause (2)), requires every proper birational Y → X over smooth X to be dominated by a tower of blowups with smooth centres. The project gives:
  - principalization by one blowup of an ideal with a non-regular centre (J(i), overview 1153-1156);
  - weak factorization, which interleaves blowdowns and claims no strong factorization (5036-5037).
  Neither yields such a tower. So integral DM_gm comparison results, Suslin's comparison, and the p-part of Geisser–Schmidt's tame class field theory are NOT delivered. Their clause (1), projective birational resolution that is an isomorphism over the regular locus, is delivered by C-perf.
  *Exchange:* the missing ingredient is "principalization with regular centres in characteristic p". It is the single most valuable statement the project does not contain. Effectivity.md should list it as the gap between the Lean statements and the cdh-topology literature.
- **K2, MMP beyond dimension 4. KILLED:** the bottleneck is vanishing theorems, not resolution.
- **U1, Hacon–Witaszek. UNCLEAR.** Their proofs need log resolutions that are isomorphisms at the generic points of the strata of Δ. C-perf/C-QE give this: dlt strata are snc at their generic points, so these lie in the snc locus where π is an isomorphism. Since Y is Q-factorial, Ex(π) is divisorial and lies in the snc divisor π⁻¹(B). But they state the hypothesis as "given by a sequence of blow-ups along the non-snc locus" (needed in Claim 5.4). The project's single centre V(J) ⊆ B may meet the snc locus, where J is invertible but not the unit ideal. Not checked further.
- **U2, Denef–Loeser motivic zeta in char p. UNCLEAR:** the resolution input is delivered, but the change of variables for arcs in char p was not re-read.
- **K3, Lean/PDF risk:** every DEL item depends on the following PDF statements and nothing else:
  - for #1-3: M, C-perf, K1 and the boundary clause of WF (overview 5011-5019);
  - for #4: C-perf;
  - for #5: M;
  - for #6-7: B3.
  the audit table (StatementAudit.md) should prioritise WF-with-boundary and B3.

---

## 6. Crossovers with the Manin project

- **X1, the counting observer is not separating on K₀. PROVED-MOD-RES (2.4(3)).** In ProblemClasses.md (§3, "The observer matters"), a modular observer can identify different targets. Here the analogue is sharper.
  - Take targets = classes in K₀(Var_{F_q}) and the exact point-count observer h(F_{q^n}, ·).
  - The observer is a ring homomorphism into a reduced ring, so it kills the nonzero nilpotent [E₁] − [E₂].
  - So the observer's kernel contains the nilradical, which is nonzero for p = 11 or p ≥ 17.
  - Separation is restored exactly by non-reduced observers: Z[SB], Z[Abelian varieties], integral Chow motives.
  *Exchange:* in any counting class built from K₀, comparison through counts cannot be the isomorphism problem of targets. "Comparison = isomorphism" needs an observer valued in a non-reduced ring.
- **X2, rational truncation counts. PROVED-MOD-RES (Cor 3.1).** For every single polynomial over F_q[[t]], the truncation-count sequence N_j obeys a linear recurrence. So the "evaluation" problem j ↦ N_j has a finite-state (rational) structure, while solvability over F_q[t] of systems is undecidable (Pheidas, Decidability.md's). This is a counting-versus-solvability split in characteristic p mirroring Igusa/Denef in characteristic 0. No effective bound, so no algorithm is claimed.
- **X3, decision problems on K₀ and stable birationality. KILLED as a decidability gain.**
  - Over k = F̄_p, "[X] = [Y] in K₀(Var_k)" is Σ⁰₁: finite cut-and-paste certificates.
  - By 2.2, "[X] ≡ [Y] mod L" is equivalent to stable birationality, which is also Σ⁰₁ (finite birational certificates).
  - So Larsen–Lunts identifies two c.e. relations and decides neither.
  - No undecidability transfers from the master theorem either. The master theorem is about integer points of a fixed bilinear B over Z. K₀ over an algebraically closed field sees no arithmetic: a variety over F̄_p with no F_q-points still has a nonzero class.
  - Over finite fields, K₀(Var_{F_q}) does see point counts. But the master theorem's hard instances are integer-solvability problems, and point counts over F_q are always computable.
  *Exchange:* any Manin-type undecidability statement about K₀ would need an arithmetic base (K₀ over Q, or Z-schemes) and a measure seeing Z-points, which does not exist as a motivic measure.
- **X4, well-posedness gained in characteristic p.** The following are now well posed mod-res over perfect fields of char p:
  - "Is the class of X in K₀ determined by its stable birational type modulo L" (2.2);
  - "Do Hodge numbers factor through K₀" (2.5).
  Previously each was conditional on resolution. The earlier char-p kill reason "K₀ in char p has no usable presentation" is withdrawn for perfect fields. It stays for imperfect fields: regular ≠ smooth, and Bittner's smooth generators are unavailable (ASS l.639-642).
- **X5, lens laws and extension cutoffs. KILLED.** The cutoff N(Y) (degree of the first relation in H*(Y;Q)) and the lens laws are statements about finite homotopy types and complex topology. Characteristic-p resolution changes no rational cohomology ring of a complex variety and enters no homotopy extension problem. The only conceivable bridge is étale homotopy types of smooth projective varieties over F̄_p, and nothing in the project or in 2.1-2.5 constrains those beyond what de Jong alterations already give.
- **X6, zeta side of the compiler. KILLED.** UniformTargetCompiler/Arithmetic.md uses finite point counts only to annihilate torsion (good-reduction primes). That needs no resolution.

## 7. Open items, ranked

1. Computability of the Igusa zeta function / Poincaré series P_f in characteristic p (route in §3 exchange; Effectivity.md).
2. Nilpotents in K₀(Var_{F̄_p}) for p ∈ {2, 3, 5, 7, 13}. Try non-cancellation of ordinary CM elliptic curves (Shioda–Mitani-type E_a × E_b ≅ E_ab × E_1 when the class group has elements of order > 2) together with the Albanese measure via 2.1.
3. Is L a zero divisor in K₀(Var_{F̄_p})? Borisov's characteristic-0 argument needs Larsen–Lunts, now available, plus non-birationality of the Pfaffian–Grassmannian pair in characteristic p, which is unknown here.
4. Hacon–Witaszek: does Claim 5.4 really need a sequence of blowups in the non-snc locus, or only an isomorphism over the snc locus?
5. Principalization with regular centres in characteristic p, which would unlock the whole FV/cdh literature (K1).
