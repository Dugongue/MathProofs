# L as a zero divisor in characteristic p, Geisser–Schmidt, and corrections on integral motives

Status: informal written proofs, not independently audited. Labels: PROVED, PROVED-MOD-RES (uses a statement of the Resolution Lean project as its PDF expositions render it), CONDITIONAL, OPEN, KILLED; see ResolutionFallout/README.md.


## 0. Errors and corrections in ResolutionFallout/RegularityAndMotives.md §3 (reported first)

No mathematical error was found in the proof of ResolutionFallout/RegularityAndMotives.md Theorem 3.1. I re-derived Steps 0-5 (Cisinski descent for smooth cdh hypercovers, the left adjoint SH(k) -> DM(k, Z), cancellation, representability, Dugger–Hollander–Isaksen). Four corrections to the surrounding claims:

- **E1 (prior art, novelty claim wrong as stated).** ResolutionFallout/RegularityAndMotives.md says "Before this, the only char-p versions were Z[1/p]-linear (Kelly)". For motivic cohomology itself this is out of date. Bachmann–Elmanto–Morrow, arXiv 2508.09915 (Aug 2025), Theorem 1.1 (3), (8), (9) (arXiv:2508.09915 l.~330-375) construct, unconditionally and integrally in every characteristic, a cdh sheaf Z(j)^A on all qcqs schemes which equals Bloch's cycle complex on smooth varieties. Their Remark 1.12 (l.388-398) says explicitly that this replaces Friedlander–Voevodsky's theory in characteristic p and may remove resolution hypotheses, e.g. from Geisser's arithmetic cohomology. So "Z(j) on Sm/k satisfies cdh hyperdescent integrally in char p" and "integral cdh motivic cohomology of singular varieties" are unconditional prior art. What BEM do not state, and what ResolutionFallout/RegularityAndMotives.md Thm 3.1 adds, is the vanishing of Ext^*_Nis(F, H) for every homotopy-invariant NST H and every F with F_cdh = 0, hence MVW 13.25 and everything downstream in DM. Cite Thm 3.1 as "the general Ext form, mod-res", not as the first integral char-p result.
- **E2 (a listed consequence is not covered).** ResolutionFallout/RegularityAndMotives.md lists "duality" as DELIVERED integrally. It is not covered by §3. MVW 16.22 and 16.24 (= FV 8.3 and FV 8.2) are cited in MVW without proof (MVW l.6769-6806). Kelly records (arXiv:1305.5349, Remark 5.4.8) that FV need resolution for Prop 7.3 and everything after it. His Z[1/p] proof of FV 7.4 uses Gabber alterations together with an l-local trace (degree prime to l) argument (Kelly, proof of Thm 5.4.16), which has no integral analogue. FV's own text could not be obtained. Consequences that are therefore **not delivered by §3**: MVW 16.22, 16.24, 19.18 for general i (via 16.22), 20.1 (the Chow-motive embedding, via 16.24), and the duality and rigidity statements. Cancellation is not affected, since ResolutionFallout/RegularityAndMotives.md uses Voevodsky's unconditional cancellation (MVW Remark 16.26).
- **E3 (presentation).** MVW 13.26 (l.5472-5491) calls a smooth proper birational U'' -> U "a cdh cover". That is true for compositions of blowups in smooth centres, which are completely decomposed (MVW l.4973-4976). It is false for Theorem C's one-blowup resolution, whose fibres over non-closed points of the centre need not have rational points. The fix is the one ResolutionFallout/RegularityAndMotives.md gave for 16.15: use {U'', T} with T the non-isomorphism locus, cover T by smooth schemes (ResolutionFallout/RegularityAndMotives.md Step 0) and induct on dimension (§3.2 below). ResolutionFallout/RegularityAndMotives.md lists the blowup triangle as delivered without saying this.
- **E4 (imprecision).** "Suslin homology = higher Chow groups for quasi-projective X" holds only for proper X. In general the correct statement is H_i(C_* z_equi(X,0)(k)) = CH_0(X, i), i.e. Borel–Moore homology. This is MVW 18.5 for codimension d = dim X, and it is delivered (§3.2).

---

## 1. Headline: L is a zero divisor in K₀(Var_k) for every perfect field k of characteristic p with a point in a dense open subset (all algebraically closed k, all infinite perfect k, all large finite fields). PROVED-MOD-RES

The only missing input of ResolutionFallout/GrothendieckRingNilpotents.md Theorem 6 was (H_p). It is now PROVED for every p with no Resolution input (Theorem 1.1). The remaining inputs are ResolutionFallout/GrothendieckRingNilpotents.md's: Larsen–Lunts in char p (ResolutionFallout/MotivicFallout.md Thm 2.2, PROVED-MOD-RES: WF J(iv), M, C-perf) and ResolutionFallout/GrothendieckRingNilpotents.md Prop 6.2 (de Jong, Theorem C, Chatzistamatiou–Rülling, Artin–Mazur).

### 1.1 Theorem ((H_p) for every p) — PROVED

Let k = F̄_p, V = k⁷, G = G(2, V) ⊂ P(∧²V) (dimension 10), and for a 7-dimensional W ⊂ ∧²V^* put X_W = {T ∈ G : w|_T = 0 for all w ∈ W}. For W in a dense open subset of Gr(7, ∧²V^*), X_W is a smooth Calabi–Yau threefold on which the absolute Frobenius acts nontrivially (equivalently bijectively) on H³(X_W, O) ≅ k.

Notation: Plücker coordinates p_{ij}, i < j, and p_{71} := ⟨e_7^* ∧ e_1^*, ·⟩. For T = span(u, v), ⟨e_i^* ∧ e_j^*, u ∧ v⟩ = u_i v_j − u_j v_i = p_{ij}(T). Let W_0 = span{e_i^* ∧ e_{i+1}^* : i ∈ Z/7}, so X_0 := X_{W_0} = G ∩ {p_{12} = p_{23} = … = p_{67} = p_{71} = 0}.

Inputs (classical, all characteristics):
- (K) ω_G ≅ O_G(−7), Pic G = Z·O(1), and H^i(G, O) = 0 for i > 0 (Kempf vanishing; Jantzen, RAGS II.4.5).
- (Tr) For X smooth of dimension N over a perfect field, Hom(F_*O_X, O_X) ≅ H^0(X, ω_X^{1−p}). On an affine chart with coordinates x_1..x_N, the map attached to g·(dx)^{1−p} is φ(h) = Tr(g h). Here Tr is the Cartier trace: Tr(x^a) = x^{(a+1)/p − 1} if every a_i ≡ p − 1 (mod p), and 0 otherwise. Tr(a^p b) = a Tr(b). (Brion–Kumar, Frobenius splitting methods, §1.3.)
- (FS) If X is projective and F-split, then H^i(X, L) = 0 for i > 0 and L ample. If moreover X is Cohen–Macaulay, H^i(X, L^{-1}) = 0 for i < dim X. (Brion–Kumar Thm 1.2.8-1.2.9; the second follows from the first by Serre duality.)
- Miracle flatness (EGA IV 6.1.5), Grauert's base change theorem, Serre duality.

**Step 1: G is Frobenius split by σ^{p−1}, where σ = ∏_{i ∈ Z/7} p_{i,i+1} ∈ H^0(G, O(7)) = H^0(G, ω_G^{−1}).**
- Use the big cell {p_{12} ≠ 0} ≅ A^10. Its points are the row spaces of [I_2 | M], M = (x_{aj}), a = 1, 2, j = 3..7.
- On the cell: p_{12} = 1, p_{23} = −x_{13}, p_{71} = −x_{27}, and p_{j,j+1} = x_{1j}x_{2,j+1} − x_{1,j+1}x_{2j} for 3 ≤ j ≤ 6.
- ω^{−1} is free on the cell with generator ∂ = ∂_{x_{13}} ∧ … ∧ ∂_{x_{27}}, so σ = F·∂ with F a polynomial.
- Let f = ∏_{i} (p_{i,i+1}/p_{12}) = x_{13}x_{27} ∏_{j=3}^{6}(x_{1j}x_{2,j+1} − x_{1,j+1}x_{2j}).
- F and f have the same divisor on A^10, since ∂ vanishes nowhere there. So F/f is a unit on A^10, i.e. a constant c ≠ 0.
- f is homogeneous of degree 10 in the 10 variables. Take lex order with x_{17} > x_{16} > x_{15} > x_{14} > x_{13} > x_{27} > … > x_{23}. In the j-th minor the largest variable present is x_{1,j+1}, so the initial term is −x_{1,j+1}x_{2j}.
- The initial term of f is therefore ± x_{13}·x_{14}x_{23}·x_{15}x_{24}·x_{16}x_{25}·x_{17}x_{26}·x_{27} = ± ∏(all ten variables).
- Hence the monomial (∏x)^{p−1} appears in f^{p−1} with coefficient (±1)^{p−1} ≠ 0: it is the initial monomial, and every other product of terms is strictly smaller.
- Let φ be the map attached to σ^{p−1}. Then φ(1) ∈ H^0(G, O) = k is a constant. On the cell, φ(1) = Tr(c^{p−1} f^{p−1}) is a polynomial. Its constant term is c^{p−1}·coef_{(p−1,…,p−1)}(f^{p−1}) ≠ 0, and every other monomial of Tr(f^{p−1}) is non-constant. Since φ(1) is constant, φ(1) = c^{p−1}(±1)^{p−1} ≠ 0.
- So φ/φ(1) is a Frobenius splitting of G.

**Step 2: X_0 is compatibly split, hence F-split.** Write Z_i = div(p_{i,i+1}).
- Each Z_i is a prime divisor: an effective divisor of class H with Pic G = ZH, any component having class mH with m ≥ 1. The Z_i are pairwise distinct, since the sections are not proportional and H^0(O) = k.
- Locally at x, the ideal of Z_i is (f_i), f_i prime in the UFD O_{G,x}, and σ = u·∏f_i·∂ with u a unit.
- (a) *The ideal (f) = (∏ f_i) is φ-compatible:* φ(f h) = Tr(u^{p−1} f^{p} h) = f·Tr(u^{p−1}h) ∈ (f).
- (b) *A φ-compatible ideal I is radical:* if g^n ∈ I, choose p^e ≥ n. Then g^{p^e} ∈ I and g = φ^e(g^{p^e}) ∈ I, using φ(1) = 1.
- (c) *Minimal primes of a compatible radical ideal are compatible:* write I = P ∩ J with J ⊄ P and pick s ∈ J ∖ P. For g ∈ P, s^p g ∈ I, so s·φ(g) = φ(s^p g) ∈ I ⊆ P, and therefore φ(g) ∈ P.
- So each ideal sheaf I_{Z_i} is compatible, and so is I = Σ_i I_{Z_i}, since φ is additive. I is the ideal of the scheme X_0. So φ descends to φ_0: F_*O_{X_0} → O_{X_0} with φ_0(1) = 1, and X_0 is F-split.

**Step 3: dim X_0 = 3.** Each component of an intersection of 7 Cartier divisors in the irreducible 10-dimensional G has dimension ≥ 3, so it suffices to show dim ≤ 3.
- A point of X_0 is the row space of a rank-2 matrix with columns v_1..v_7 ∈ k², such that v_i ∥ v_{i+1} for all i ∈ Z/7 (allowing zero columns).
- Let Z be the set of zero columns, z = |Z|, and let the b blocks be the maximal cyclic runs of nonzero columns. Inside a run all columns lie on one line.
- If z = 0 there is one cyclic run and the rank is ≤ 1. If z = 1 there is one run and again rank ≤ 1. So z ≥ 2 and b ≤ z.
- For fixed Z and fixed runs, the matrices form a family of dimension ≤ Σ_runs (1 + m_j) = b + 7 − z (a line in k² and m_j vectors on it). GL_2 acts freely on rank-2 matrices.
- So each stratum of X_0 has dimension ≤ 3 + b − z ≤ 3. There are finitely many strata, so dim X_0 ≤ 3.
- Hence X_0 is a complete intersection of 7 hyperplane sections in the CM variety G: Cohen–Macaulay of pure dimension 3, with a Koszul resolution.

**Step 4: h^i(X_W, O) = 1, 0, 0, 1 (i = 0..3) for every W with dim X_W = 3, in particular for W_0.**
- The Koszul complex gives a spectral sequence E_1^{−m, j} = H^j(G, O(−m))^{⊕ C(7,m)} ⇒ H^{j−m}(X_W, O).
- G is F-split (Step 1), so by (FS) H^j(G, O(−m)) = 0 for j < 10 and m ≥ 1.
- H^{10}(G, O(−m)) = H^0(G, O(m − 7))^∨ = 0 for 1 ≤ m ≤ 6.
- For m = 7: H^j(O(−7)) = H^j(ω) = H^{10−j}(O)^∨, which is k for j = 10 and 0 otherwise, by (K).
- For m = 0: H^0(O) = k and H^{j>0}(O) = 0 by (K).
- The only nonzero entries are E^{0,0} and E^{−7,10}, in total degrees 0 and 3. No differential connects them: d_r goes from (−7, 10) to (r − 7, 11 − r), and this equals (0, 0) only if r = 7 and r = 11.
- So H^0 = H^3 = k and H^1 = H^2 = 0.

**Step 5: Frobenius on H³(X_0, O) is nonzero.** F-splitting gives the identity H³(O) →F H³(F_*O) →φ_0 H³(O), so F is injective on H³(X_0, O) = k.

**Step 6: spreading out.**
- Let U ⊂ Gr(7, ∧²V^*) be the open set where dim X_W = 3 (fibre dimension is upper semicontinuous), and 𝒳 ⊂ G × U the universal family.
- 𝒳 is cut out by a section of a rank-7 bundle and has codimension 7 everywhere, so it is CM. Its fibres over the regular base U are equidimensional of dimension 3, so f: 𝒳 → U is flat (miracle flatness).
- By Step 4 the h^i(O) are constant, so by Grauert L := R³f_*O_𝒳 is a line bundle whose formation commutes with base change.
- The absolute Frobenius of 𝒳 induces a p-linear endomorphism of L, locally e ↦ h·e with h ∈ O_U. At u ∈ U its value h(u) is the Frobenius of H³(X_u, O), because absolute Frobenius commutes with the fibre inclusions and the base-change isomorphism is natural.
- h(W_0) ≠ 0 by Step 5 and U is irreducible, so {h ≠ 0} is dense open.
- Smoothness of X_W holds on a dense open (Bertini for the general codim-7 linear section of smooth G, ResolutionFallout/GrothendieckRingNilpotents.md §6 step 2).
- The two dense opens meet. ∎

**Remark.** This is the first-order part of Knutson's degeneration principle (0911.4941) and the positroid splitting of G(k, n) (Knutson–Lam–Speyer, 1111.3660): the divisor ∏ of cyclic minors. I wrote the proof out in full so it does not depend on those papers. It gives more: the general X_W is F-split, hence ordinary in degree 3, for **every** p. That contradicts ResolutionFallout/GrothendieckRingNilpotents.md §6's remark that (H_p) "would need an explicit computation per p".

### 1.2 Corollary (ResolutionFallout/GrothendieckRingNilpotents.md Theorem 6, now unconditional mod-res) — PROVED-MOD-RES

Let k be a perfect field of characteristic p such that the dense open set of Gr(7, 21) where X_W and Y_W are smooth, X_W has nonzero Hasse invariant, and the rank conditions of ResolutionFallout/GrothendieckRingNilpotents.md §6 step 1 hold, has a k-point. This is every algebraically closed k, every infinite perfect k, and F_q for q ≥ q_0 by Lang–Weil. Then L is a zero divisor in K₀(Var_k).

*Proof.* Take such a W over k.
- **Borisov's identity.** ([X_W] − [Y_W])(L² − 1)(L − 1)L⁷ = 0. This is ResolutionFallout/GrothendieckRingNilpotents.md §6 step 1; it is a cut-and-paste computation valid over any field.
- **X_W is not uniruled over k̄.** Theorem 1.1 gives Frobenius ≠ 0 on H³(X_W, O). By Artin–Mazur, Φ³ then has height 1, so H³(X_W, WO)_Q ≠ 0 (cited as in ResolutionFallout/GrothendieckRingNilpotents.md Prop 6.2). ResolutionFallout/GrothendieckRingNilpotents.md Prop 6.2 then applies; its inputs are de Jong, Theorem C, Chatzistamatiou–Rülling and Künneth.
- **Not stably birational.** ResolutionFallout/GrothendieckRingNilpotents.md §6 step 3 shows X_W and Y_W are not birational over k̄, in every characteristic. Step 4 shows they are not stably birational over k̄ once one of them is non-uniruled. Stable birationality over k implies it over k̄.
- **Conclusion.** By Larsen–Lunts over the perfect field k (ResolutionFallout/MotivicFallout.md Thm 2.2, PROVED-MOD-RES), the image of a := ([X_W] − [Y_W])(L² − 1)(L − 1) in K₀/(L) = Z[SB_k] is SB(X_W) − SB(Y_W) ≠ 0. So a ≠ 0, and L⁷a = 0. ∎

**Status of inputs.** Theorem 1.1 is PROVED. ResolutionFallout/GrothendieckRingNilpotents.md Prop 6.2 is PROVED-MOD-RES (Theorem C at OV l.1011; de Jong). Larsen–Lunts in char p is PROVED-MOD-RES (WF `WeakFactorizationAndEmbedded.weakFactorization` OV l.5000-5004, M, C-perf). Artin–Mazur "F ≠ 0 on H^n(O) ⇒ finite height ⇒ H^n(WO)_Q ≠ 0" is cited from memory (Artin–Mazur 1977; van der Geer–Katsura 2003), not re-read.

**Prior art check.** Joshi (1811.02614 §2.3) proposes only a candidate relation (Asanuma–Gupta exotic A³s) and says he cannot prove it. Bot–Cangini–van Santen and web searches found no characteristic-p proof. Borisov, Martin and Ito–Miura–Okawa–Ueda work in characteristic 0.

**Kills recorded in this search.**
- (K1) *Point counts, zeta functions, ℓ-adic or crystalline Euler characteristics, Hasse invariants as separators.* L-equivalence forces equal zeta functions, so equal Newton polygons and equal Hasse-invariant status for X_W and Y_W. KILLED as separating invariants. They enter only to prove non-uniruledness.
- (K2) *H^i(O) with Frobenius as a stable birational separator* (Chatzistamatiou–Rülling invariance). On a 1-dimensional space all bijective σ-linear maps are isomorphic (Lang), and both members are ordinary together by K1. KILLED.

*Exchange.*
- **GrothendieckRingNotReduced/Extensions.md / Manin K₀:** "L is a zero divisor" now holds over F̄_p for every p, mod-res. Together with ResolutionFallout/GrothendieckRingNilpotents.md Thm 4 (nilpotents), K₀(Var_{F̄_p}) has both pathologies for every p, mod-res.
- **The method transfers, in principle.** Steps 1-6 work for any family of complete-intersection sections of a homogeneous space that contains a member cut out by components of an anticanonical divisor σ, provided σ^{p−1} splits (squarefree initial term). The K3 pairs (Hassett–Lai, Kuznetsov–Shinder: degree 12) and the G2 pairs (Ito–Miura–Okawa–Ueda) live in other homogeneous spaces (orthogonal Grassmannians, G2/P). Each needs its own split anticanonical divisor and dimension count. Not done (Open 2).

---

## 2. Geisser–Schmidt p-part — DELIVERED, PROVED-MOD-RES (cited machinery)

**Theorem 2.1.** Let X be smooth and separated of finite type over a finite field F of characteristic p. Then for every r ≥ 1 there is a perfect pairing of finite groups H_1^{WS}(X, Z/p^r) × H^1_t(X, Z/p^r) → Z/p^r: Geisser–Schmidt, JEMS 2017 (arXiv:1405.2752 l.698-760) Thm 4.1, second half. There is no dimension restriction. Consequently GS Thm 1.2 / 7.2 hold without their resolution hypothesis, as do GS Doc. Math. 2016 (arXiv:1309.4068) Thm 6.1 for m = p^r and Prop 6.2.

*Trace (what each step uses).* The GS proof (l.721-760) uses:
1. A smooth projective X̄ ⊇ X, dense open. **Theorem C:** compactify (Nagata), take the projective closure via Chow's lemma, then one blowup W → X̄_0 with W regular (= smooth, F perfect) and an isomorphism over Reg ⊇ X. This is exactly GS clause (1) (l.698-703).
2. [GS16, Prop 6.2], n = 1: H_i^S(X, Z/p^r) ≅ H_i^S(X̄, Z/p^r) for i = 0, 1, and its proof (1309.4068 l.1404-1496). That proof uses:
   - MVW Lecture 14, Hom(R[i], M(X)) = H_i^S(X, R): unconditional.
   - Gysin triangles MVW 15.15: unconditional.
   - Smooth compactifications of the strata Z_j: Theorem C as in item 1.
   - For Z smooth projective, Hom(R[i], M(Z)) = CH^{d_Z}(Z, i; R). GS invoke "resolution in dim ≤ d + n and the method of [SS, 2.7]". I replace this by **MVW 18.5 for codimension d_Z** (§3.2). For proper Z, z_equi(Z, 0) = Z_tr(Z) on Sm/k: a quasi-finite cycle that is proper over the base is finite. So Hom(Z[i], M(Z)) = H_i(z^{d_Z}_equi(Z, •)), and 18.5 identifies this with CH^{d_Z}(Z, i). With Z/p^r coefficients this holds because both are complexes of free abelian groups.
   - Projective bundle formulas on both sides, Voevodsky's comparison CH = H_M on smooth schemes, and Geisser–Levine R(s)|_Y = ν_r^s[−s]: all unconditional.
3. [GS16, Prop 2.10]: H^1_et(X̄) = H^1_t(X) for X̄ proper regular. Unconditional (stated for proper regular X̄, l.412).
4. Geisser, Duality via cycle complexes (arXiv:math/0608456):
   - Lemma 2.4 (l.460-485): formal.
   - Thm 3.1 (l.501-536): stated assuming Beilinson–Lichtenbaum, which is now a theorem (Rost–Voevodsky). For mod p^r and n = 0 the proof is unconditional (l.528-536).
   - Thm 5.1 (l.1389-1405): via Thm 4.1 (l.902ff), which uses de Jong alterations, not resolution.
5. [SS, Thm 2.7] for smooth projective X̄: C_*(X̄) ⊗ Z/p^r → z_0(X̄, •)/p^r is an isomorphism on H_{−1}, H_0. This is the same inclusion z_equi(X̄, 0)(Δ^•) ⊆ z^{d}(X̄, •), a quasi-isomorphism in all degrees by MVW 18.5.

So the only uses of GS's clauses (1)-(2) are item 1 (Theorem C) and MVW 18.5. MVW 18.5 needs only 16.19 and 18.3 (unconditional), and 16.19 is delivered (§3.2). The tower clause (2) is never needed. ∎

*Remark.* BEM (E1) suggest that Geisser's arithmetic theory may become unconditional via Z(j)^A. Theorem 2.1 is a different, mod-res route, and it is complete for the GS statements.

*Exchange.* ResolutionFallout/MotivicFallout.md catalogue: the Geisser–Schmidt p-part, Kato–Saito tame class field theory for singular varieties over finite fields (kernel of rec = maximal divisible subgroup), and GS16 Thm 6.1 for p | m all move from OPEN to PROVED-MOD-RES, in all dimensions.

---

## 3. Friedlander–Voevodsky and Voevodsky's DM: where resolution enters, item by item

FV and Voe00b themselves could not be downloaded, so the line-by-line check is done on MVW. MVW is the textbook version of Voe00b's results used downstream, and I cross-checked it with Kelly's list (Kelly l.7484-7488, 6929-7480, 7880-7950). Every MVW location carrying the resolution hypothesis (grep of MVW for "resolution of singularities", all hits read):

| MVW item (line) | How resolution is used | Covered by ResolutionFallout/RegularityAndMotives.md §3 + this file? |
|---|---|---|
| 12.30 (l.5056) | tower form: any section dying cdh-locally dies on a tower of smooth-centre blowups | not needed in tower form. Every use below is replaced. Sieve form = ResolutionFallout/RegularityAndMotives.md Cor 4.2 |
| 13.23 (l.5430) | 12.30 + 13.21 (smooth-centre blowup Ext vanishing) | **yes**: ResolutionFallout/RegularityAndMotives.md Thm 3.1, by another route |
| 13.24, 13.25, 13.27 (l.5446-5520) | only through 13.23 | **yes** |
| 13.26 blowup triangle (l.5472) | platification, smooth proper birational U'', "cdh cover", 12.30 | **yes, with fix E3** (§3.1) |
| 14.1 / 14.5: M(Y) ∈ DM_gm for all Y; DM_gm generated by smooth projective (l.5558) | 14.5.3 (blowup triangle) + 14.5.5 (Gysin) | **yes**: (i) induction with Theorem C and the blowup triangle. (ii) For smooth X take the projective closure X̄ and Theorem C's strict log resolution of (X̄, B), B = X̄ ∖ X ∪ Sing X̄ (Def 2.1.4, OV l.942-951). This gives W ⊇ X with complement π⁻¹B snc, whose strata are smooth. Remove the strata by Gysin triangles in order of increasing dimension, inducting on dim for the strata |
| 14.19, 14.20 (l.5939-5995) | a smooth X' → X proper birational, iso off Z, and 13.27 | **yes** (Theorem C, Thm 3.1) |
| 16.8 remark (l.6572) | an easier proof under resolution; the given proof is unconditional | not needed |
| 16.15, 16.19 localization for M^c and C_* z_equi(-, r) (l.6669, 6721) | 13.25 + platification + "S' smooth and p a tower" | **yes, with the ResolutionFallout/RegularityAndMotives.md fix** (§3.1) |
| 16.16, 16.17, 16.18 | formal from 13.26 and 16.15 | **yes** |
| 16.22 (= FV 8.3), 16.24 duality (= FV 8.2) | cited without proof; FV §7 Prop 7.3 onward uses resolution (Kelly Rem. 5.4.8) | **NO** (E2). OPEN |
| 16.25 cancellation | via 16.24 in MVW | not needed: Voevodsky's unconditional cancellation (Rem. 16.26) |
| 18.5 Suslin's comparison z_equi ≃ z (l.7605) | 16.19 + Bloch localization + 18.3 (unconditional) | **yes** (§3.2) |
| 19.18 CH = BM motivic homology (l.8419) | 16.22 + 18.5 | **only for i = 0** (i.e. CH_0 of zero-cycles via 18.5 directly). General i NOT covered (needs 16.22) |
| 20.1 Chow motives embed (l.8460) | 19.2, 14.16, 16.24, 16.25 | **NO** (needs 16.24). OPEN |

### 3.1 The localization fix (for 13.26, 16.15, 16.19) — PROVED-MOD-RES

**Lemma 3.1.** Let k be perfect of char p, and Q a presheaf with transfers on Sm/k. Suppose: for every smooth S and q ∈ Q(S), there are a proper birational p: S'' → S with S'' smooth and p^*q = 0, and a closed nowhere dense T ⊂ S over whose complement p is an isomorphism. Then Q_cdh = 0.

*Proof.* Induct on n: every section over a smooth S of dimension ≤ n vanishes in Q_cdh(S). n = 0 is trivial, since a cdh cover of a point splits (MVW 12.24).
- Let dim S = n and q ∈ Q(S), with S'', T as in the hypothesis. {S'' → S, T → S} is a cdh cover (abstract blowup, MVW Def 12.21).
- Cover T by smooth T_α → T (ResolutionFallout/RegularityAndMotives.md Step 0, Theorem C). Each has dim < n, and q|_{T_α} ∈ Q(T_α) vanishes in Q_cdh(T_α) by induction.
- So q vanishes on the cdh cover {S'', T_α} of S, hence in Q_cdh(S).
- Finally, sections of Q_cdh over any X ∈ Sch/k are cdh-locally images of sections over smooth schemes, because Sm is cdh-dense (ResolutionFallout/RegularityAndMotives.md Step 0). So Q_cdh = 0. ∎

Application to 16.15: Q is the cokernel of z_equi(X,0) → z_equi(U,0). Given q, platify (Raynaud–Gruson) by a blowup S' → S. Then apply Theorem C to S' (C-perf: one blowup S'' → S', S'' smooth, iso over Reg S'), and let T be the image in S of the platification centre ∪ Sing S' ∪ the resolution centre. MVW's computation shows p^*q = 0 on S''. Apply Lemma 3.1, then 13.25 (= ResolutionFallout/RegularityAndMotives.md Thm 3.1). The same works for 16.19 (any r) and for 13.26 (Q = coker(Z_tr(X') ⊕ Z_tr(Z) → Z_tr(X))).

### 3.2 MVW 18.5 integrally in char p — PROVED-MOD-RES

For X equidimensional and quasi-projective over perfect k of char p, and i ≤ dim X, z^i_equi(X, •) → z^i(X, •) is a quasi-isomorphism, with Z coefficients.

*Proof.* MVW's proof (l.7615-7625) inducts on dim X using:
- 18.3 for affine U, which is unconditional over any field (Suslin, Sections 1-2; Kelly l.7900-7903);
- the localization triangle 16.19, delivered by §3.1;
- Bloch's localization theorem, unconditional;
- the five lemma. ∎

---

## 4. Effectivity of minimal resolving centres

**4.1 The sparse lower bound is an encoding artefact — PROVED.** Let X_n ⊂ A^{n+1} be defined by the quadrics x_{i+1} − x_i² (1 ≤ i ≤ n − 1) and y² − x_1x_n. Dense size is O(n²).
- Eliminating x_2..x_n identifies X_n with Spec F[x, y]/(y² − x^{2k+1}), k = 2^{n−2}.
- The ideal J = (x_{n−1}, y) = (x^k, y) has generators of degree 1, and Bl_J X_n is regular. In the model A = F[t², t^{2k+1}]: the t^{2k}-chart is A[t] = F[t], and the y-chart is A[t^{−1}] = F[t, t^{−1}] (since t = t²·t^{−1}). These glue to Spec F[t].
- So ResolutionFallout/RegularityAndMotives.md 6.1's degree ≥ k bound holds only for centres written in the original two variables. With auxiliary variables (equivalently straight-line encoding) the same family has constant-degree centres.
- *Exchange:* no dense superpolynomial lower bound can come from curve singularities presented with auxiliary variables. A genuine dense lower bound must fix the ambient dimension or measure circuit size.

**4.2 Reduced curves have an explicit one-blowup centre — PROVED.** Let A be a reduced excellent one-dimensional ring with finite normalization Ã and conductor 𝔠 = Ann_A(Ã/A) (containing a nonzerodivisor). Then Bl_𝔠 Spec A = Spec Ã.
- 𝔠 is an ideal of Ã, so 𝔠^n = 𝔠^nÃ for n ≥ 1.
- On a chart D_+(f), f ∈ 𝔠^d, the ring (R(𝔠))_{(f)} consists of g/f^m with g ∈ 𝔠^{dm}. It is an Ã-module, and it contains Ã, since a = af/f with af ∈ 𝔠^d.
- So Bl_𝔠 A = Proj_Ã ⊕_{n≥1} 𝔠^n = Bl_{𝔠} Ã. 𝔠 is invertible on the Dedekind scheme Spec Ã, so this blowup is Spec Ã. ∎
- Combined with ResolutionFallout/RegularityAndMotives.md Thm 1.1, the centre is computable without search. A polynomial degree bound for plane curves of degree d (via adjoint ideals) is plausible but **OPEN** here: no reference was checked.

**4.3 KILLED: a primitive-recursive bound by mining the Lean proof.**
- The development is in Lean's CIC with classical choice. Its proof-theoretic strength vastly exceeds PA, and the overview states the choices are non-constructive (OV methods section).
- A Kreisel-style extraction yields only a function provably total in that theory, which says nothing about primitive recursion.
- The only route is a new constructive proof in a weak system. None is known in char p (Cossart–Piltant for dim ≤ 3 is the closest).

**4.4 Uniformity in the characteristic — CONDITIONAL.** Claim: for fixed (n, m, d) there is D(n, m, d) such that every reduced Spec K[x_1..x_n]/(f_1..f_m), deg f_i ≤ d, K algebraically closed of any characteristic, has a resolving centre (properties of ResolutionFallout/RegularityAndMotives.md Thm 2.1) generated in degree ≤ D.
- *Proof under hypothesis (Def):* "the f_c define a reduced ring" and "g_c is a resolving centre with the five properties" are expressed, for bounded degrees, by first-order formulas in the coefficients that are independent of the characteristic.
- Theorem C (char p, perfect-field row) and Hironaka (char 0) say the type {reduced(c)} ∪ {¬φ_D(c) : D ∈ N} is omitted in every model of ACF. Compactness then bounds D.
- (Def) needs characteristic-free degree bounds for radicals, Rees algebras and Jacobian criteria on charts. Kollár's effective Nullstellensatz and Hermann-type membership bounds are characteristic-free, but I did not verify a characteristic-free bound for generators of radicals. Hence CONDITIONAL.
- Even granted, it gives no growth rate. Elementary / primitive-recursive bounds stay **OPEN**.

---

## 5. Open, ranked

1. FV 7.3-8.3 integrally in char p (MVW 16.22, 16.24 ⇒ 19.18 for all i, 20.1, duality). Obtain FV's text. Natural route: replace Kelly's alteration-plus-trace step in FV 7.4 by Theorem C plus the abstract blowup sequences (FV 5.13, delivered via Thm 3.1) and induction on dimension. Also check whether integral duality for smooth projective schemes is already unconditional (Déglise, "Around the Gysin triangle II", from memory, not verified). Doing so would make 20.1 independent of FV.
2. Extend §1's method to the degree-12 K3 and G2-Grassmannian (Ito–Miura–Okawa–Ueda) pairs. This needs a positroid-type F-split degeneration inside the relevant homogeneous space.
3. (Def) in §4.4, then any explicit growth rate.
4. Dense superpolynomial lower bound in fixed ambient dimension (none known; §4.1 rules out the cheap source).
5. Plane-curve conductor degree bound (§4.2).

## 6. Exchange-rate summary

- **GrothendieckRingNotReduced/Extensions.md / K₀:** L is a zero divisor over F̄_p for every p (mod-res). The F-split degeneration trick is a general tool for (H_p)-type gaps.
- **ResolutionFallout/MotivicFallout.md catalogue:** GS p-part, singular Kato–Saito tame CFT over finite fields and GS16 Thm 6.1 (p | m) are now PROVED-MOD-RES in all dimensions. FV duality and the Chow-motive embedding remain OPEN (E2). Cite ResolutionFallout/RegularityAndMotives.md Thm 3.1 with E1's prior-art caveat (BEM).
- **ResolutionFallout/Effectivity.md / effectivity:** sparse lower bounds are presentation-dependent. Curves have explicit centres. Proof mining is killed.
