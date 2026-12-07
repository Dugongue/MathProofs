# Computing singular loci over Z, arithmetic resolution, and integral motives in characteristic p

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.

**Correction (third pass).** Integral characteristic-p cdh motivic cohomology already exists unconditionally (Bachmann–Elmanto–Morrow, arXiv 2508.09915). Duality, MVW 19.18 for general i and MVW 20.1 are not delivered by §3. A one-blowup resolution is not by itself a cdh cover; the fix is in MotivesThirdPass.md. Suslin homology equals higher Chow groups only for proper X. The exponential lower bound of §6 is an artefact of sparse encoding. See MotivesThirdPass.md.

Labels as in the first pass. Published theorems used as inputs are cited by number. Where I cite from memory I say so.

Ranked by value.

---

## 1. The singular locus of a finite-type Z-scheme is computable — PROVED (no Resolution input)

**Theorem 1.1.** There is an algorithm which, given generators of an ideal I ⊆ Z[x_1, …, x_n], outputs an ideal
J ⊆ Z[x] with V(J) = Sing(Spec Z[x]/I), the set of primes Q ⊇ I at which (Z[x]/I)_Q is not regular. The same holds for
finite-type algebras over O_K, over Z[1/N], and over any finitely generated field (char 0 or p), and for their
localizations at finitely generated multiplicative sets.

**Inputs.**
- (HJ) Hochster–Jeffries, *A Jacobian criterion for nonsingularity in mixed characteristic*, arXiv 2106.01996,
  Theorem 4.9 (arXiv:2106.01996 l.1102-1111), with the mixed Jacobian matrix of Def. 4.1 (l.940-954).
  Let V be a DVR with uniformizer p, T = V[x_1..x_n], I = (f_1..f_a) of pure height h, R = T/I.
  (1) For a prime 𝔭 not containing p, R_𝔭 is regular iff 𝔭 does not contain the h×h minors of the classical
  Jacobian (∂f_i/∂x_j).
  (2) For 𝔭 ∋ p, R_𝔭 is regular iff 𝔭 does not contain the h×h minors of the mixed Jacobian. Its row for f_i is
  (δ(f_i), (∂f_i/∂x_1)^p, …, (∂f_i/∂x_n)^p) mod p, plus p-base columns that are absent when V/pV is perfect
  (Remark 4.2, l.964-970). Here δ is any p-derivation mod p² on T.
  For V = Z_(p) use δ(f) = (f(x_1^p, …, x_n^p) − f(x)^p)/p. This is a genuine p-derivation on Z[x] (Example 2.3(4),
  l.243-244: x_i ↦ x_i^p lifts Frobenius, and p is a nonzerodivisor) and is computable.
- Computability over Z[x] (from memory, not re-read: Seidenberg, *Constructions in algebra*, 1974; Ayoub 1982;
  Gianni–Trager–Zacharias 1988). One can compute radicals, minimal primes, ideal quotients, saturations, P ∩ Z, Krull
  dimension, and decide membership.
- The dimension formula for the affine domain Z[x] (Matsumura, CRT, Thm 15.6; Z is universally catenary):
  ht Q + dim Z[x]/Q = n + 1 for every prime Q.
- Serre: a localization of a regular local ring is regular. Hence the regular locus is stable under generization.

**Proof.**

*Step 1 (reduction to a prime).* Let A = Z[x]/I, N = nilradical of A, and P_1..P_s the minimal primes of I.
- If A_Q is regular it is a domain, so N_Q = 0 and Q contains exactly one P_j.
- Conversely, if N_Q = 0 and Q contains exactly one P_j, then A_Q = (Z[x]/P_j)_Q.
Hence Sing(A) = V(Ann N) ∪ ⋃_{i<j} V(P_i + P_j) ∪ ⋃_j Sing(Z[x]/P_j). All of these are computable.

*Step 2 (vertical primes).* If P ∩ Z = (ℓ) with ℓ prime, then Z[x]/P is a finitely generated F_ℓ-algebra. Its singular
locus is computable by the classical Jacobian criterion over the perfect field F_ℓ (Effectivity.md Lemma 1.2).

*Step 3 (horizontal primes).* Let P ∩ Z = 0, P = (f_1..f_a), h = ht P. Let M = I_h(classical Jacobian) ⊆ Z[x] and
R = Z[x]/P.

(i) *Sing R ⊆ V(P + M).* Let Q ⊇ P with M ⊄ Q.
- If Q ∩ Z = 0: R_Q is a localization of Q[x]/PQ[x], with PQ[x] prime of height h. By HJ (1), applied with any
  V = Z_(p), R_Q is regular.
- If Q ∋ p: some h-minor μ of the classical Jacobian is not in Q. The corresponding minor of the mixed Jacobian, on the
  x-columns, is μ^p mod p, because Frobenius is a ring endomorphism mod p. Since μ ∉ Q, μ^p ∉ Q. Now PZ_(p)[x] is prime of
  height h, and R_Q = (Z_(p)[x]/PZ_(p)[x])_Q. By HJ (2), R_Q is regular.

(ii) Compute the minimal primes C_1..C_r of P + M and the contractions C_i ∩ Z.
- Call C_i *horizontal* if C_i ∩ Z = 0.
- Otherwise C_i ∩ Z = (p_i) and C_i is *vertical*.
Let 𝒫 = {p_i} (finite and computable), and let Δ_p = I_h(mixed Jacobian of f for p) ⊆ F_p[x], lifted to Z[x].

(iii) *Claim:* Sing R = ⋃_{C_i horizontal} V(C_i) ∪ ⋃_{p ∈ 𝒫} V(P + (p) + Δ_p).

(⊇)
- Let C_i be horizontal, with generic point η. Then η ∩ Z = 0 and η ⊇ M, so R_η is singular by HJ (1).
- Every point of V(C_i) specializes η. If one of them were regular, η would be regular by Serre, a contradiction.
- The second union consists of singular points by HJ (2).

(⊆) Let Q ∈ Sing R. By (i), Q ∈ V(P + M), so Q ⊇ C_i for some i.
- If Q ∩ Z = 0, then C_i ∩ Z ⊆ Q ∩ Z = 0, so C_i is horizontal.
- If Q ∩ Z = (p) and p ∈ 𝒫, then Q ∈ V(P + (p) + Δ_p) by HJ (2).
- If Q ∩ Z = (p) and p ∉ 𝒫: if C_i were vertical over some ℓ, then ℓ ∈ Q ∩ Z = (p) forces ℓ = p ∈ 𝒫, which is false.
  So C_i is horizontal.

The right-hand side is V of the product of the displayed ideals, which is computable.

*Step 4 (other bases).*
- O_K = Z[α]/(m_α) and Z[1/N] = Z[t]/(Nt − 1) are finitely generated over Z, and regularity is absolute, so finite type
  over them is finite type over Z.
- Localizations at finitely generated multiplicative sets: local rings are unchanged, so intersect with the open set.
- A finitely generated field K of characteristic p is Frac(B_0) for a finitely generated F_p-domain B_0. A finitely
  generated K-algebra K[x]/I is the localization of B = B_0[x]/(I ∩ B_0[x]) at B_0 ∖ 0, with the same local rings. So
  Sing is Sing(B) restricted, and Sing(B) is computable by Effectivity.md Lemma 1.2 over F_p.
- In characteristic 0, the same argument works over Q. ∎

*Independent check (elementary).* For Q ∋ p in S = Z[x] (S_Q regular), Matsumura CRT Thm 25.2 applied to F_p[x]_Q̄ gives
an exact sequence 0 → κ·p̄ → Q S_Q/Q²S_Q → Ω_{Z[x]/Z} ⊗ κ(Q). Here p̄ ≠ 0 because S_Q/pS_Q is regular. On QS_Q, the
reduction δ mod Q is additive and kills Q², with δ(u f) ≡ u^p δ(f) and δ(p) ≡ 1. So for g ∈ Q with dg ≡ 0, the image of
g is λ p̄ with δ(g) ≡ λ^p mod Q. This yields the same criterion as HJ (2), with p-th powers on the derivative columns.
- Kill-check performed: dropping the p-th powers gives a false test. Example: (Z/p²)[x] = Z[x,y]/(y + p, xy + p(x + y))
  at (p, y), which would test "regular".
- HJ do use p-th powers (Def. 4.1). So HJ is consistent with the elementary computation.

**Corollary 1.2 (snc is decidable over Z) — PROVED.** For a regular finitely generated Z-algebra R and an ideal b,
"V(b) is snc everywhere" (OV Def 2.1.2) is decidable. Effectivity.md Lemma 1.4 uses only properties of regular local rings, minimal
primes, heights, and regularity of R/Q_S. All of these are computable over Z by Theorem 1.1 and the inputs above.

**What this settles.**
- Effectivity.md §1 scope item "regularity over Z, O_K: CONDITIONAL" becomes PROVED.
- Effectivity.md scope item "regularity over F-finite F_q(t_1..t_r): CONDITIONAL on the absolute Jacobian criterion with
  p-basis" becomes PROVED, with no p-basis criterion needed (Step 4).

---

## 2. Arithmetic resolution is computable by certificate search — PROVED-MOD-RES

**Theorem 2.1.** There is an algorithm which, given a reduced finitely generated Z-algebra A (equivalently, finitely
generated over some O_K or Z[1/N]), halts with g_1..g_m ∈ A such that, for J = (g) and X = Spec A, the blowup
Bl_J X → X is a strict log resolution of (X, Sing X):
- V(J) ⊆ Sing X;
- π is proper;
- Bl_J X is regular;
- π⁻¹(Sing X) is snc;
- π is an isomorphism over Reg X.

The same holds over every finitely generated field (Theorem C, rows "F-finite field" / "char 0 field"). The same
search also computes the certificates of Effectivity.md Thm 1.6 (J(i), J(ii), M, K(ii), J(iv)) in their stated settings.

*Uses:* Theorem C, row "Z" (and rows "O_K", "F-finite field"): `resolutionOver`, `logResolutionOverQuasiExcellent`,
OV l.997-1027 (table l.1008-1018). Equivalently Theorem B(i) `resolutionTheorem` (OV l.969-971). Its hypotheses hold:
- Spec A is Noetherian, reduced and quasi-excellent;
- residue fields are number fields or finitely generated over F_p, hence F-finite (StatementAudit.md checklist item 7).
Blowup foundations: OV l.1436-1467.

*Proof.* Run the proof of Effectivity.md Thm 1.1 verbatim with these replacements:
- for (C1): Lemma 1.2 is replaced by Theorem 1.1;
- for (C2): Lemma 1.3 (charts by saturation) holds over Z, since saturation is computable in Z[x];
- for (C3): Lemma 1.4 is replaced by Cor 1.2.
Correctness and termination are as there. Existence of an ideal J_0 with the required properties is Theorem C; J_0 is
finitely generated since A is Noetherian, so the enumeration reaches a generating tuple. ∎

**Corollary 2.2 — PROVED-MOD-RES.** The regular snc model of `strictNormalCrossingsModelRingOfIntegers` (OV l.997-1027)
is computable for affine X: an integral flat X over O_K, regular off a finite set T of primes. Every clause is decidable
by Theorem 1.1 and Cor 1.2:
- the centre lies over T;
- W is regular;
- π is an isomorphism off the fibres over T;
- the reduced preimage of those fibres is snc.

**Corollary 2.3 — PROVED-MOD-RES.** There is a total computable F: N → N bounding the degree and number of generators of
a minimal resolving centre of any reduced finitely generated Z-algebra of presentation size ≤ s (as Effectivity.md Cor 1.5).

*Exchange.*
- **ModelTheoryRound2.md(d):** Igusa / Poincaré data over F_q(t) (a finitely generated field) are now computable by search, PROVED-MOD-RES,
  given Theorem C's F-finite-field row. Over F_q((t)) the input is not finite data. Use a model over F_q(t) or
  F_q[t]_(t), which is a localization of a finite-type F_q-algebra, so Step 4 applies.
- **Decidability.md/ModelTheoryRound2.md:** any procedure that needs "some resolution over Z, found effectively" is now unconditional mod-res.

---

## 3. Voevodsky's Theorem 4.1.2 holds integrally in characteristic p — PROVED-MOD-RES (cited machinery)

This overturns MotivicFallout.md K1 for its consequences. The tower hypothesis of FV/Geisser–Schmidt clause (2) remains NOT
delivered (§5), but it is not needed for the central theorem.

**Theorem 3.1.** Let k be a perfect field of characteristic p > 0.
- Let F be a Nisnevich sheaf on Sm/k with F_cdh = 0, and H a homotopy-invariant Nisnevich sheaf with transfers. Then
  Ext^n_Nis(F, H) = 0 for all n (the integral form of MVW Prop. 13.23).
- Consequently, if F is a Nisnevich sheaf with transfers with F_cdh = 0, then C_*(F) is acyclic (MVW Thm 13.25 = [Voe00b,
  Thm 4.1.2]), with Z-coefficients.

Before this, the only char-p versions were Z[1/p]-linear (Kelly, `1305.5349`, Thm 5.3.1).

*Project input:* Theorem C, perfect-field row (OV l.1011, `logResolutionOverQuasiExcellent`): every reduced X, separated
and of finite type over k, has a one-blowup resolution π: W → X with W regular (hence smooth, k perfect), Sing X closed
and nowhere dense, and π an isomorphism over Reg X.

*Cited inputs* (read in the files named):
- (Cis) Cisinski, arXiv 1003.1487, Prop. 3.7 (arXiv:1003.1487 l.964-1012). For every abstract blowup p: X' → X
  with centre Z and every E ∈ SH(X), the square E → Rp_*p^*E, Ri_*i^*E → Rr_*r^*E is homotopy cocartesian.
  Characteristic-free; uses localization and proper base change.
  Together with Nisnevich descent and Voevodsky's theory of complete regular bounded cd-structures (cited in Cis §3.6),
  the presheaf E(Y) := Map(1, a_Y^*E) on Sch/k satisfies cdh hyperdescent. This is [Cis13, 3.7] as used by Kelly
  (1305.5349 l.451, 6737).
- (Adj) The adjunction SH(k) ⇄ DM(k, Z), with left adjoint sending Σ^∞Y_+ to M(Y) for smooth (simplicial) Y (Kelly
  l.6795-6800, stated there for Z_(ℓ); the construction is coefficient-independent).
- (Canc) Voevodsky's cancellation theorem over perfect fields (MVW Remark 16.26, Mazza–Voevodsky–Weibel, text extraction, l.6829-6830):
  DM^eff(k) → DM(k) is fully faithful.
- (Rep) MVW Prop. 14.16 (l.5877-5885) with 13.8: for H a homotopy-invariant NST over perfect k and Y smooth,
  Hom_{DM^eff}(M(Y), H[n]) = H^n_Nis(Y, H).
- (DHI) Dugger–Hollander–Isaksen (from memory): a presheaf of complexes is local for a topology iff it satisfies
  hyperdescent for its hypercovers.

**Proof.**

*Step 0 (Sm is cdh-dense) — PROVED-MOD-RES.* Every X ∈ Sch/k has a cdh cover by smooth schemes. Induct on dim X.
1. X_red → X is a proper cdh cover (MVW 12.24).
2. Apply Theorem C to X_red with B = Sing X_red. This gives W → X_red, W smooth, an isomorphism over X_red ∖ Sing X_red.
   So it is an abstract blowup with centre Sing X_red (MVW Def 12.21), and {W, Sing X_red} → X is a cdh cover.
3. dim Sing X_red < dim X, so induction finishes.

Consequences:
- Every cdh hypercover of a smooth scheme is refined by one whose terms are all smooth: build it skeleton by skeleton,
  covering each matching object by smooth schemes.
- By the comparison lemma (SGA4 III 4.1), Shv_cdh(Sch/k) ≃ Shv_{cdh|Sm}(Sm/k), and F_cdh = 0 in MVW's sense iff the
  cdh|Sm-sheafification of F is 0.

*Step 1.* Let Y_• → X be a cdh hypercover with X and all Y_n smooth.
- For every E ∈ SH(k), (Cis) gives Map(Σ^∞X_+, E) = E(X) ≃ holim E(Y_n) = Map(hocolim Σ^∞Y_{n,+}, E).
- So hocolim Σ^∞Y_{•,+} → Σ^∞X_+ is an isomorphism in SH(k).

*Step 2.* Apply the left adjoint of (Adj); it preserves homotopy colimits, so M(Y_•) → M(X) is an isomorphism in DM(k).
By (Canc), a fully faithful exact functor reflects isomorphisms, so it is an isomorphism in DM^eff(k).

*Step 3.* By (Rep), for a homotopy-invariant NST H, the hypercohomology spectral sequence of M(Y_•) gives
H^*_Nis(X, H) ≅ H^*(Tot RΓ_Nis(Y_•, H)).

*Step 4.* Let G be a Nisnevich-fibrant model of H as a presheaf of complexes on Sm/k.
- By Step 3 and Step 0 (smooth hypercovers are all the cdh|Sm hypercovers), G satisfies cdh|Sm hyperdescent.
- By (DHI), G is cdh|Sm-local. For a Nisnevich sheaf F, F → a_{cdh|Sm}F is a cdh|Sm-local equivalence, so
  RHom(F, G) ≃ RHom(a_{cdh|Sm}F, G) = 0 when F_cdh = 0.
- Since G is Nisnevich-fibrant, RHom(F, G) computes Ext^*_Nis(F, H). This proves the first claim.

*Step 5.* MVW Thm 13.25's proof (l.5458-5470) uses only Prop 13.23 and the unconditional 12.19, 13.8, 2.19. With
Step 4 in place of 13.23, it gives the second claim. ∎

**Consequences — DELIVERED (check line by line before citing).** Kelly (l.7484-7488) records that Voevodsky's
[Voe00b] uses resolution only via the existence of smooth cdh covers and via Thm 4.1.2. Both are now available
integrally in char p: Step 0 and Theorem 3.1. Kelly makes the same claim for Suslin's comparison (l.7908-7909: [Sus00,
Thm 3.1] is the only use). Spot checks in MVW:
- 14.19-14.20 (cdh = Nisnevich hypercohomology comparison): l.5984 needs only a smooth proper birational cover. Theorem C.
- 16.15 (localization triangle for M^c): uses 12.30 only to make the platified base S' smooth. Replace it with
  C-perf applied to S', plus induction on dim S for the part over the platification centre.
- 19.18 (CH = Borel–Moore motivic homology): via 16.22 and 13.5.

So these become available integrally over perfect fields of char p:
- localization and blowup triangles, M(X) and M^c(X) in DM_gm^eff(k, Z) for every X of finite type, duality;
- Suslin homology = higher Chow groups for quasi-projective X, with Z-coefficients.
Each item is DELIVERED pending a line-by-line check of its proof for other tower uses. The main theorem is
PROVED-MOD-RES.

*Kill-check.* Why did Kelly need Z[1/p]? Without resolution, smooth schemes are only ℓdh-dense (Gabber). ℓdh descent
needs traces, which forces ℓ-local coefficients (Kelly l.432-470, 6720-6790). The cdh part was already integral
(Cisinski). Step 0 removes the only reason for ℓdh. No other obstacle was found.

*Exchange.*
- **GrothendieckRingNilpotents.md(a)/(b):** an integral motivic measure K₀(Var_k) → K₀(DM_gm(k, Z)), [X] ↦ [M^c(X)], exists now (localization
  triangle 16.15). It is a second route alongside MotivicFallout.md Cor 2.3 (Chow motives via Bittner). Whether it separates
  [E₁] − [E₂] reduces to K₀ of Chow motives, by Bondarko's weight structure (from memory). So probably no gain over 2.3.
- **MotivicFallout.md catalogue #9:** FV and Voevodsky become DEL (integral) via Theorem 3.1, not via towers. Geisser–Schmidt stays
  OPEN (§5).

---

## 4. Weak factorization gives the topology, not the towers — PROVED-MOD-RES

Let k be perfect of char p. Let t_bl be the Grothendieck topology on Sm/k generated by:
- Nisnevich covers;
- the families {Bl_C V → V, C → V}, with V smooth and C ⊆ V a smooth closed subscheme. These are proper cdh covers,
  MVW l.4973-4976.

**Theorem 4.1.** On Sm/k, the cdh topology restricted to smooth schemes equals t_bl. Precisely: a sieve on smooth X that
contains a family of smooth schemes forming a cdh cover in Sch/k is t_bl-covering.

*Uses:*
- J(i) principalization by one blowup (`WeakFactorizationAndEmbedded.principalization`, OV l.1153-1156);
- J(iv) weak factorization (`WeakFactorizationAndEmbedded.weakFactorization`, OV l.5000-5004). Centres V(C) are
  regular closed subschemes, so C is radical and the step is the blowup of a smooth subvariety, OV l.4997-4998,
  5056-5057. Steps are over Y;
- C-perf (via Step 0 of §3);
- classical inputs: MVW 12.24-12.28 (= SV00 5.8-5.9), Chow's lemma, Hartshorne II.7.17.

*Proof.* Induct on n = dim X; dim 0 is trivial since cdh covers of a point split (MVW 12.24). Let R be the sieve on X in
Sm/k generated by a smooth family {U_i → X} that is a cdh cover. By local character for Zariski covers, we may assume X
affine and integral.

1. By MVW 12.28 and 12.25, there are:
   - a proper cdh cover X' → X;
   - a Nisnevich cover U' → X' refining {U_i};
   - a closed X_1 ⊆ X' with X_1 → X proper birational.
2. By Chow's lemma and Hartshorne II.7.17, X_1 is dominated by Bl_I X for a nonzero ideal I.
3. By J(i), W = Bl_a X is integral regular with I·O_W invertible, so W → Bl_I X → X_1 by the universal property.
4. Then U' ×_{X'} W → W is a Nisnevich cover by smooth schemes factoring through the U_i. So R|_W is t_bl-covering.
5. Apply J(iv) to W → X: a chain W = V_0, …, V_l ≅ X over X. Each step is a blowup with a smooth centre lying over
   V(I) in one direction or the other. Each centre is nowhere dense, so its dimension is < n.
6. For a centre C → V_i, the pullback of R to C contains a smooth cdh cover of C: pull back {U_i}, then cover each
   U_i ×_X C by smooth schemes (Step 0 of §3). By induction, R|_C is t_bl-covering.
7. Propagate from V_0 to V_l:
   - *up-step* V_{i+1} = Bl_C V_i: R|_{V_{i+1}} is the pullback of R|_{V_i}, so it is covering by stability.
   - *down-step* V_i = Bl_{C'} V_{i+1}: {V_i → V_{i+1}, C' → V_{i+1}} is a t_bl cover. R|_{V_i} is covering, and R|_{C'}
     is covering (step 6). By local character, R|_{V_{i+1}} is covering.
8. V_l ≅ X over X, so R is t_bl-covering. ∎

**Corollary 4.2.** MVW Lemma 12.30 holds in sieve form in char p: F_cdh = 0 iff every section of F over a smooth scheme
dies on a t_bl-covering sieve. Towers are replaced by zigzag-generated sieves.

**Why this does not give MVW 13.21/13.23 directly (obstruction recorded).** Ext-vanishing on cokernels
(Ext^*(Z(X)/Z(R), H) = 0) propagates across down-steps. The argument is the H-cocartesian smooth blowup square (MVW
13.19), with R|_E maximal on the exceptional divisor. Across an up-step it needs pullback-stability of H-acyclic sieves.
That is descent for a non-smooth blowup square (the pullback of Bl_C V_i along an object of R), which is what is being
proved. §3 bypasses this through Cisinski's characteristic-free descent in SH. Theorem 4.1 is therefore of independent
interest only: it is the precise sense in which WF "replaces towers" (topology-generation statements, sheaf conditions),
and it is all WF gives.

---

## 5. Principalization with regular centres; the K1 hypotheses, one by one

**(RP)** For Y integral regular, separated and of finite type over perfect k and I ≠ 0, there is a finite sequence of
blowups with regular centres Y_m → … → Y_0 = Y with I·O_{Y_m} invertible.

**KILLED: deriving (RP) from the project's statements.** None of the statements below gives it:
- J(i), C, M, B(iii), K(ii): one or two blowups, centre not regular (StatementAudit.md §1);
- K(i): four blowups, arbitrary centres (OV l.1196-1213);
- I: functorial towers, no regular centres, OV l.1135-1148;
- J(iv): zigzag.
Attempted derivation via WF: start from J(i)'s W and walk the zigzag back to Y while maintaining a tower T → Y that
dominates V_i.
- Down-steps are free.
- An up-step V_{i+1} = Bl_C V_i needs I_C·O_T made invertible by regular-centre blowups on T. That is (RP) for the ideal
  I_C·O_T, which is circular.
Strong factorization would suffice, but it is open even in char 0 and stronger than (RP). Formal non-derivability cannot
be proved this way, since (RP) may be true. The precise statement is that every route through the stated theorems
stalls at the up-steps of the zigzag.

**Which hypotheses are actually met (deliverable):**

| Consumer | Hypothesis as stated | What the proof actually uses | Status now |
|---|---|---|---|
| FV / Voevodsky [Voe00b] / MVW 13-16, 19; Suslin's comparison | clause (2): towers with smooth centres dominate every proper birational Y → X | (a) smooth cdh covers; (b) Thm 4.1.2 (MVW 13.23 via 12.30 + 13.21) | **DELIVERED** integrally: (a) Step 0 §3, (b) Thm 3.1. Clause (2) itself NOT delivered |
| MVW Lemma 12.30 (tower form) | (2) | sieve form suffices for every use spot-checked | sieve form PROVED-MOD-RES (Cor 4.2) |
| Geisser–Schmidt Thm 4.1 p-part (`arXiv:1405.2752` l.698-760) | clauses (1), (2) for dim ≤ dim X + 1 | via [SS, Thm 2.7] in degrees −1, 0 and Geisser's duality [Ge4]; not traced | **OPEN**: delivered if those route only through Thm 4.1.2 and smooth covers, which was not checked |
| Hacon–Witaszek 2009.02631, Thm 1.1-1.4, Claim 5.4 | "log resolutions given by a sequence of blowups along the non-snc locus" (l.35, 74-76, 141-143) | only that the log resolution is an isomorphism at generic points of strata of Δ (proof of Thm 1.1, l.1322-1340), resp. over generic points of (H₁ ∩ H₂) over η, so that the dlt modification is an isomorphism over η (l.1720-1729) | **DELIVERED**, PROVED-MOD-RES (5.1) |

**5.1 Hacon–Witaszek (resolves MotivicFallout.md U1) — PROVED-MOD-RES.**
- Take B = Sing X ∪ Supp(Δ + H) (∪ the special fibre in the mixed-characteristic case).
- Theorem C (perfect-field row, or the QE row with F-finite residue fields in the mixed case) gives a strict log
  resolution (Def 2.1.4, OV l.942-951): π⁻¹B snc, and π an isomorphism over the open snc locus G_B of B, since J is
  invertible there.
- At generic points of strata where the pair is snc, which is what dlt guarantees at lc centres, these points lie in G_B
  (the special fibre does not pass through points over η). So π is an isomorphism there.
- Ex(π) ∪ π⁻¹_*Supp Δ ⊆ π⁻¹B is snc. This is the "log resolution" HW use.
- Their sequence-of-blowups wording enters only through these two facts at the cited lines.
MotivicFallout.md worried that V(J) may meet G_B. That is harmless: the blowup of an invertible ideal is an isomorphism.
Caveat: HW's wording "isomorphism at the generic points of strata of Δ" presupposes snc there. If a stratum's generic
point were non-snc, no log resolution could be an isomorphism there, so nothing is lost.

---

## 6. Complexity

**6.1 Lower bound — PROVED (no Resolution input).** Let k ≥ 1, F any field, A = F[x,y]/(y² − x^{2k+1}), X = Spec A.
Let J = (g_1, …, g_r) be any ideal of A with Bl_J X regular. Then for any polynomial representatives
G_l ∈ F[x,y] of the g_l, some G_l contains a monomial x^i y^j with i ≥ k. In particular max_l deg G_l ≥ k.

*Setup.*
- A ≅ F[t², t^{2k+1}] ⊆ F[t] via x ↦ t², y ↦ t^{2k+1}. This is birational, since t = y/x^k.
- A monomial x^i y^j maps to the monomial t^{2i+(2k+1)j}. So for a representative G = Σ c_{ij} x^i y^j, the
  t^γ-coefficient of its image is coef_γ(G) = Σ_{2i+(2k+1)j=γ} c_{ij}. This is independent of the representative, and if
  coef_γ ≠ 0 then G has a monomial with 2i + (2k+1)j = γ.
- Every element of A has zero t¹-coefficient, since 1 ∉ ⟨2, 2k+1⟩.
- Let D = F[t², t³] = F + t²F[t]. Then A ⊆ D ⊊ F[t].
- Let 𝔫 be the origin of Spec D. D_𝔫 = {u ∈ F[t]_(t) : u has zero t¹-coefficient}.
  (⊆ is clear. For ⊇: t²p/q with q(0) ≠ 0 equals t²p·q(−t)/(q(t)q(−t)) in odd characteristic, and t²p·q/q² in
  characteristic 2. In both cases the denominator lies in F[t²] ⊆ D ∖ 𝔫.)

*Step 1. If Bl_J X is regular then J·D_𝔫 is not principal.*
- Bl_J X is integral (J ≠ 0, since Bl_0 = ∅), proper and birational over the curve X. A positive-dimensional fibre would
  be a component of the integral 1-dimensional Bl_J X, which is impossible. So Bl_J X → X is finite.
- Being regular, Bl_J X is the normalization Spec F[t].
- Suppose J·D_𝔫 were principal. Away from the origin, Spec D → X is an isomorphism (A, D and F[t] agree there), and
  X ∖ {0} is regular of dimension 1. So J·O_{Spec D} is invertible away from 𝔫, and it is principal at 𝔫. Hence it is
  invertible. So Spec D → X factors through
  Bl_J X = Spec F[t] by the universal property.
- A morphism Spec D → Spec F[t] over X between birational models is an inclusion F[t] ⊆ D inside F(t). This is false,
  since t ∉ D.

*Step 2. Principality criterion.* Let m = min{ord_t f : f ∈ J}. Since A has orders ≥ 0, m = min_l ord_t g_l. For f ∈ J
write f_γ for its t^γ-coefficient.
- Suppose the vectors (f_m, f_{m+1}) ∈ F², for f ∈ J, all lie on one line.
- Pick g ∈ J with g_m ≠ 0. For every f ∈ J, f/g ∈ F[t]_(t), and its t¹-coefficient is
  (f_{m+1}g_m − f_m g_{m+1})/g_m² = 0. So f/g ∈ D_𝔫, and J·D_𝔫 = g·D_𝔫.
- By Step 1, if Bl_J X is regular, the vectors (f_m, f_{m+1}) span F².

*Step 3. Only generators matter.* For f = Σ a_l g_l with a_l ∈ A:
- f_m = Σ a_l(0)(g_l)_m;
- f_{m+1} = Σ a_l(0)(g_l)_{m+1}, because a_l has no t¹-term and (g_l)_{m−1} = 0.
So the span of the vectors for f ∈ J is the span of the vectors for the g_l. Hence there are generators g, g′ with
(g_m, g_{m+1}) and (g′_m, g′_{m+1}) independent.

*Step 4.* Of m and m+1, one is odd (call it o) and one even (call it e). Independence in F² forces some generator G with
coef_o(G) ≠ 0 and some generator G′ with coef_e(G′) ≠ 0.
- So G has a monomial x^i y^j with 2i + (2k+1)j = o, and j is odd.
- G′ has a monomial x^{i′} y^{j′} with 2i′ + (2k+1)j′ = e, and j′ is even.
- Subtracting: 2(i − i′) = ±1 − (2k+1)(j − j′), with j − j′ odd, so |j − j′| ≥ 1.
- If |j − j′| = 1, then |2(i − i′)| ∈ {2k, 2k+2}. If |j − j′| ≥ 3, then |2(i − i′)| ≥ 6k + 2.
- Either way max(i, i′) ≥ k. ∎


*Consequence.*
- In sparse (binary-exponent) encoding, input size is Θ(log k) and every resolving centre has degree ≥ k. So minimal
  certificate degree D(s) ≥ 2^{Ω(s)}, and every algorithm outputting a centre of Theorem B(i)/C/M type takes exponential
  time on this family.
- In dense encoding the bound is only linear (D ≥ (d − 1)/2).
- J = (x^k, y) attains it.

**6.2 KILLED: "the Resolution statements give bounded-degree certificates."**
- No statement in StatementAudit.md §1-§3 bounds the degree or number of generators of J, the length of a WF zigzag, or the KMW
  dilation c (OV l.1098-1112 states no bound on c).
- The large-characteristic Section 1 has explicit data only for the threshold p₀(d) (Effectivity.md Thm 2.1). The gauge controls
  which p are allowed, not the size of J. The statement 1-A is pure existence (OV l.517-525).
- By 6.1, no characteristic-free polynomial bound in sparse encoding can exist for any one-blowup statement.

**6.3 Upper bounds.**
- Sing computation over Z (Theorem 1.1) is elementary-recursive. It uses Gröbner bases with doubly exponential degree
  bounds over fields (Mayr–Meyer, Hermann) and over Z (Aschenbrenner 2004). From memory, not re-read.
- The search of Theorem 2.1 is bounded by the total computable F of Cor 2.3.
- Whether F is primitive recursive or elementary: **OPEN**. It is equivalent to an elementary bound on minimal
  certificates, which nothing in the PDFs provides. No superpolynomial dense-encoding lower bound was found. The product
  of n cusps has a degree-n centre ∏(x_i, y_i); checked: its blowup is A^n.

---

## 7. Kills (with reasons)

1. **WF ⇒ towers / (RP)**: up-steps of the zigzag need (RP) again (§5).
2. **Ext-descent along zigzags (MVW 13.21 for WF chains)**: needs pullback-stability of H-acyclic sieves, which is
   descent for non-smooth blowup squares; circular (§4). Bypassed, not repaired, by §3.
3. **HJ criterion with first powers of the partials**: false; counterexample (Z/p²)[x] (§1). HJ's own Def 4.1 has the
   p-th powers.
4. **Bounded-degree certificates from the statements**: none stated; exponential sparse lower bound (§6).
5. **"Regularity over F-finite fields needs the p-basis Jacobian criterion"**: unnecessary; localization of the F_p case
   suffices (§1 Step 4).

## 8. Open, ranked

1. Geisser–Schmidt p-part: trace [SS, Thm 2.7] and [Ge4] to see whether only Thm 4.1.2 and smooth covers are used. If so,
   it is DELIVERED by §3.
2. Line-by-line check that FV (Bivariant cycle cohomology) and [Voe00b] use resolution only as Kelly says. Needed before
   any integral char-p DM statement is cited publicly.
3. (RP) itself. It is not needed for anything found in this search once §3 is in place.
4. Primitive-recursive / elementary bound for minimal resolving centres in char p; superpolynomial dense lower bound.
5. Theorem D semistable models as computable certificates. Needs an intrinsic decidable reading of "locally standard"
   (OV l.1029-1050); not attempted.

## Exchange-rate summary

- **ModelTheoryRound2.md:** regularity and resolution over Z, O_K and finitely generated fields are effective (Thms 1.1, 2.1). Igusa data
  over F_q(t) are computable by search.
- **ChateletAndRationalPoints.md:** regular snc models over O_K are computable (Cor 2.2). They do not change integral-point decision problems
  (Effectivity.md Prop 3.2 still applies).
- **GrothendieckRingNilpotents.md:** integral Voevodsky motives in char p (Thm 3.1): M^c, localization triangles, an integral measure to
  K₀(DM_gm(k, Z)). Probably no gain over Chow-motive measures for ν = [E₁] − [E₂].
- **All:** MotivicFallout.md K1 stands for the tower hypothesis, but it is lifted for the consequences that matter (FV/Voevodsky
  integral; HW). Cite §3 with its cited-machinery caveat and §5's "check line by line" flags.
