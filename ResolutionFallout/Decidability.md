# Decidability consequences of resolution in positive and mixed characteristic

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.


## 0. Ground rules for this file

- **PROVED-MOD-RES** means: modulo the statement named, in the form the overview gives it. Every PDF exposition is itself conditional. `res-F-finite.pdf:91` is proved "assuming PF_F and SC_F". `res-varieties.pdf:86` assumes LU and SC. `res-local-uniformization.pdf:59` proves LU only "assuming Theorem PF". `res-quasi-excellent.pdf:298` assumes L_F, Lred_F and CLRmix. Only the overview says the Lean closes these: PF at line 4176 (`hasPolynomialFamily_of_notAbhyankar`), and for the F-finite route at line 260. So "MOD-RES" also means "mod the Lean actually proving PF/PF_F/SC/SC_F".
- The overview names three code bases that do not use each other (lines 166-175 and 358-381):
  - **(α)** the F-finite route, Section 5. It feeds Theorem A (strict log resolution, line 957), Theorem B (967), Theorem C (1002) and Theorem M (1228).
  - **(β)** the perfect-field route, Sections 9-10. It gives Theorem I (functorial resolution, line 1135) and Theorem J(iii) (`resolutionOverPerfectField`, line 1164).
  - **(γ)** large characteristic, Section 1. It gives Theorems A, B, D and F at lines 517-583. It needs no F-finiteness (line 127) and "stands apart" (line 381).
  
  Where possible a result is derived from two of these bases.

---

## 1. Results, ranked by value

### Theorem 1 (hypothesis (R4) holds for every F-finite field). PROVED-MOD-RES

Let K be a field of characteristic p with [K:K^p] < ∞. Suppose K is large (ample). Let E/K be any field extension carrying a valuation v that is trivial on K and has residue field Ev = K. Then K is existentially closed in E in L_ring(K).

**Uses.** Theorem B(iv) (`localUniformizationTheorem`, overview 981-988) or Theorem C, row "field of char. p, [k:k^p] < ∞" (overview 1012). Code base (α).

**Context.** This is hypothesis (R4) of Anscombe–Dittmann–Fehm (ADF23, arXiv:2205.05438 l.147) restricted to F-finite K. It is listed as open in Kuhlmann's December 2025 survey, Open problem 14 (arXiv:2512.06386 l.632). Previously it was known for:
- perfect K (Kuhlmann 2004, Thm 18; Temkin);
- PAC K;
- characteristic 0;
- trdeg ≤ 3 (CP19 via AF26).

**Proof.** Let φ = ∃x ψ(x) be an existential L_ring(K)-sentence true in E, with witness a ∈ E^m.

1. Put E_0 = K(a), a finitely generated subextension. Write K[a] = K[x]/𝔭 with 𝔭 prime.
2. Let X be the closure of Spec K[a] in P^m_K under the standard open immersion. X is an integral projective K-variety with K(X) = E_0, and V := Spec K[a] is a dense open of X.
3. X is Noetherian. It is quasi-excellent because it is of finite type over the F-finite field K (overview 935-937, R16). Its residue fields are finitely generated over K, so they are F-finite (overview 1305-1307).
4. Let O ⊂ E_0 be the valuation ring of v|E_0. Its residue field lies between K and Ev = K, so it equals K.
5. Theorem B(iv) applied to X, the point x = centre of O, and V = O gives two things:
   - a blowup ψ: W → X of an ideal J with V(J) ⊆ Sing X;
   - a point w ∈ W with ψ(w) = x, such that O has centre w on W and O_{W,w} is regular.
   
   (Alternatively, use Theorem C for X and the valuative criterion.)
6. W is integral and ψ is birational. The centre V(J) ⊆ Sing X is nowhere dense, because X is reduced and Theorem B(i) says Sing X has dense complement. The blowup of an integral scheme along an ideal that is nonzero at the generic point is integral. Also ψ is proper (blowup of a Noetherian scheme), so W is proper over K.
7. **The point w is K-rational.** O dominates O_{W,w}, so K ⊆ κ(w) ⊆ (residue field of O) = K. Hence κ(w) = K.
8. **W is smooth over K at w.** For a K-rational point, the map m_w/m_w^2 → Ω_{W/K} ⊗ κ(w) is an isomorphism (Hartshorne II.8.7; no perfectness is needed). So dim_K Ω_{W/K} ⊗ κ(w) = dim O_{W,w} = dim W, the last equality because w is a closed point of the integral variety W. By the smoothness criterion for finite-type algebras over an arbitrary field (Stacks 00TT: smooth at q iff dim Ω ⊗ κ(q) ≤ dim_q), W is smooth over K at w. Equivalently, apply EGA IV 17.15.1, as AF26 Lemma 7.2 does.
9. **Density.** K is large, and the K-variety W has a smooth K-point, so W(K) is Zariski dense in W (Pop's characterisation of large fields; AF26 l.675 cites Pop14, Fact 2.3).
10. **Locate a point.** ψ is an isomorphism over X \ V(J). Write φ's matrix as ∧ f_i(x) = 0 ∧ g(x) ≠ 0. Then f_i ∈ 𝔭 and g ∉ 𝔭. The set Ω = ψ^{-1}((V \ V(J)) ∩ {g ≠ 0}) is a nonempty open of W, because V \ V(J) and {g ≠ 0} are nonempty opens of the irreducible X. So Ω contains a K-point w'.
11. Then ψ(w') ∈ V(K) satisfies f_i = 0 and g ≠ 0. So K ⊨ φ. ∎

**Corollary 1.1.** Kuhlmann's Theorem 18 equivalence (arXiv:2512.06386 l.605-610) holds for every F-finite field K. The following are equivalent: (1) K is large; (2) K is existentially closed in K((t)); (3) K is existentially closed in every extension that admits a K-rational place. Indeed, (1)⇒(3) is Theorem 1, (3)⇒(2) is trivial, and (2)⇒(1) is the definition. PROVED-MOD-RES.

**Not delivered.** (R4) for large fields that are not F-finite. Kill A2 is in §2.

**Exchange rate.** Every result in the literature stated "assuming (R4)" now holds at F-finite fields. The LU paper alone, Theorem LU (`overview.pdf` 4146) or the LU PDF's Theorem A, would *not* give this: those are for perfect k and rank-one valuations, and the perfect case was already known. The global Theorem B(iv) is what matters, because it handles imperfect k and valuation rings of any rank. ArithmeticGeometry.md and MotivicFallout.md should cite B(iv) or C, never LU, for valuation-theoretic transfers over imperfect fields.

---

### Theorem 2 (Denef–Schoutens for every henselian equicharacteristic DVR, from the perfect-field code). PROVED-MOD-RES

Let R be a henselian DVR of characteristic p, with uniformizer π and residue field κ (arbitrary, not necessarily F-finite). The existential L_ring(π)-theory of (R, π), equivalently the existential L_val(π)-theory of (Frac R, v, π), is decidable relative to Th_∃(κ). No excellence is needed.

**Uses.** Theorem I (`FunctorialOverPerfectFields.functorialResolution`, overview 1135-1145), code base (β), with k = F_p.

Independent second input: Theorem M or Theorem C row 3 for the F-finite field F_p(t), code base (α). This is the route of an earlier note of ours. A third input is §1 Theorem A for (γ), but only for sentences in at most n variables when p ≥ p0(n+1).

**Proof.** ADF23 §3 proves exactly this statement, Proposition 3.9, from one geometric input (their Remark 3.12):

> (Res_{F_p(t)}) Every affine F_p(t)-variety V admits a projective birational morphism V' → V with V' a regular F_p(t)-variety.

Everything else in their argument is unconditional:
- Lemma 3.1/3.2: effective Greenberg (BDLvdD), which reduces positive existential sentences to Th_∃(κ).
- Lemma 3.7: DS03 Theorem 2.4, density of R-points near a smooth R-point.
- Lemma 3.8: K/F_p(π) is separable because π is not a p-th power, so K-points of a regular F_p(π)-variety are smooth.
- An effective regularity test over F_p(π): spread out to F_p and use the Jacobian criterion over the perfect field F_p.
- A terminating search for V' → V, which terminates because V' exists.
- Induction on dimension.

So it suffices to prove (Res_{F_p(t)}).

**Lemma 2.1.** (Res_{F_p(t)}) holds, given Theorem I.

*Proof.*
1. Let V = Spec F_p(t)[x]/𝔭, with 𝔭 prime. Put 𝔮 = 𝔭 ∩ F_p[t][x] and A = F_p[t][x]/𝔮. Then A is a domain of finite type over F_p, so X' = Spec A is an integral, separated F_p-scheme of finite type.
2. With S = F_p[t] \ {0} we have S^{-1}A = F_p(t)[x]/𝔭. So V = X' ×_{Spec F_p[t]} Spec F_p(t), and the local rings of V are local rings of X'. In particular Reg V = V ∩ Reg X', and this is nonempty because it contains the generic point.
3. Theorem I gives a tower V_n → … → V_0 = X'. Each step is the blowup of a coherent ideal J_i. V_n is regular for n ≥ dim X'. Each V_i is reduced, and V_i → X' is an isomorphism over X' \ Sing X' with dense preimage.
4. V_n is integral: it is reduced, and it has a dense open isomorphic to the irreducible scheme Reg X'.
5. f: V_n → X' is projective:
   - a blowup of a coherent ideal on a Noetherian scheme is projective (Proj of a finitely generated Rees algebra);
   - by induction every V_i is quasi-projective over F_p;
   - a composite of projective morphisms with quasi-compact target is projective (EGA II 5.5.5(ii)).
6. Put V' = V_n ×_{X'} V = V_n ×_{Spec F_p[t]} Spec F_p(t), a localization of V_n. Then:
   - V' → V is projective (base change);
   - V' is integral, as a nonempty localization of an integral scheme;
   - V' is regular, because its local rings are local rings of V_n;
   - V' → V is an isomorphism over V ∩ Reg X' = Reg V, which is a dense open of V, so it is birational.

So V' → V is as required. ∎

With Lemma 2.1, ADF Proposition 3.9 holds verbatim. ∎

**Remark.** Lemma 2.1 uses only the existence of the tower. It uses none of the functoriality of Theorem I, and none of the regularity or snc conditions on centres, none of which the overview asserts anyway (overview 1147).

**Overlap.** an earlier note of ours has the case κ = F_q, plus cardinality refinements. New here:
- the statement for every henselian equicharacteristic DVR with arbitrary residue field;
- the observation that only F_p(t)-resolution is needed, which reaches residue fields that are not F-finite (κ = F_p(x_1, x_2, …) is allowed);
- the derivation from code base (β) alone.

**Exchange rate.** Robustness. The F_q((t)) decision theorem survives a failure of the whole F-finite development, PF_F or SC_F; it needs only PF, LU and SC of the perfect route. Conversely, Theorem 1 survives a failure of the perfect route.

---

### Theorem 3 (ADF's axiomatization with parameters, for finite imperfection degree). PROVED-MOD-RES

Let (C, u) be an equicharacteristic Z-valued field with uniformizer π such that O_u is excellent. Let (K, v) be a henselian extension in which π is a uniformizer and Kv/Cu is separable. Assume [K:K^p] = p^d < ∞.

Then the universal/existential L_val(π, C)-theory of (K, v, π, C) is entailed by ADF's axioms (i)-(iv) (Theorem 4.12, arXiv:2205.05438 l.716-723) together with the single sentence

> (v_d) [M : M^p] = p^d.

In particular, if C is countable the existential theory is decidable relative to Th_∃(Kv, Cu) and the quantifier-free diagram of (C, u, π).

**Uses.** Theorem 1, hence Theorem B(iv) or C.

**Proof.**
- **Soundness.** K satisfies (i)-(iv) by ADF, and (v_d) by assumption.
- **Completeness.** Let (L, w, π, C) be a model of (i)-(iv) and (v_d). Exactly as in ADF's proof of 4.12: (iv) gives Th_∃(Lw, Cu) = Th_∃(Kv, Cu), and Lw/Cu is separable. So it suffices to run Proposition 4.11 in both directions.
- **Where (R4) enters.** In ADF's proof, (R4) is invoked only inside Corollary 4.6, and Corollary 4.6 is invoked only in Proposition 4.11 (l.688-691). There it is applied to (M', v'^+): an ω1-saturated (or |K|^+-saturated) elementary extension M' of K or of L, with its finest proper coarsening v'^+. Inside Corollary 4.6, (R4) is applied to the large field k := residue field of an elementary extension of (M', v'^+) (l.638-639). So k ≡ M'v'^+.
- **Lemma.** For any valued field (N, w) of characteristic p, [Nw : (Nw)^p] ≤ [N : N^p]. *Proof:* N^p ⊆ N is an extension of valued fields; the valuation ring of N^p is O_w^p, with residue field (Nw)^p. For a finite extension the residue degree is at most the degree (e·f ≤ n). ∎
- **The fields are F-finite.** M' satisfies (v_d), so [M'v'^+ : (M'v'^+)^p] ≤ p^d. The property "every d+1 elements are p-dependent" is first-order and preserved by ≡. So [k : k^p] ≤ p^d, k is F-finite, and Theorem 1 supplies (R4) at k.
- No other step of ADF's §4 uses (R4) or resolution: Propositions 4.2, 4.3, 4.5, Lemma 4.9, and the passage to the complete coarsening are all unconditional. ∎

**Corollary 3.1.** Each of the following is PROVED-MOD-RES; the case F_q is overlap with an earlier note of ours.
1. Th_∃(F_q((t)), v_t, t, F_q(t)) is decidable, uniformly in q. So is Th_∃(F_q[[t]], t) in L_ring(t).
2. The same holds for k((t)), for any F-finite k with decidable Th_∃(k) (for example k = F̄_p).
3. For a finite extension of F_p((t)), take C = a finite extension of F_p(t), dense in it.
4. **Completions of F_q(t), uniformly in the place.** For a monic irreducible P ∈ F_q[t], take (C, u) = (F_q(t), v_P), π = P(t), K = K_P. Here Cu = F_{q^{deg P}} = Kv, and O_u = F_q[t]_{(P)} is excellent. So Th_∃(K_P, F_q(t)) is decidable uniformly in P, relative to the decidable Th_∃(F_{q^{deg P}}). At the infinite place use π = 1/t.

**Corollary 3.2.** Let (K, v) be henselian of mixed characteristic with uniformizer p and residue field F_p((t)), and let s ∈ K have residue t. Then Th_∃(K, v, s) is decidable. PROVED-MOD-RES.

*Proof.* This is the proof of AF26 Corollary 7.7 (arXiv:2601.17395 l.711-723), with "Th_{∃4}" replaced by "Th_∃":
- AF26 Theorem 4.8(2a) is unconditional, for every n.
- The needed oracle Th_∃(F_p((t)), F_p(t)) is decidable by Corollary 3.1.
- Enumerate proofs from the axioms of unramified henselian mixed-characteristic fields, plus the diagram of (Q(s), v), plus the residue ∃-theory. Every ∃- or ∀-sentence true in K is derivable, by 4.8(2a) applied to all n. ∎

This upgrades AF26's unconditional ∃_4 statement to all existential sentences.

**Exchange rate.**
- Every "assuming (R4)" corollary in ADF23 and AF26 (fragments ∃_n, ∃_n^1, n ≥ 5) becomes PROVED-MOD-RES whenever the fields involved have finite imperfection degree.
- The adelic question is *not* settled by this, because uniformity across places fails. See Open item O1.

---

### Theorem 4 (Kartas's Conjecture R, hence existential decidability of infinite tame extensions). PROVED-MOD-RES

**Conjecture R** (Kartas, arXiv:2103.14646 l.401-406) says: for X reduced, flat and of finite type over an excellent DVR R, there is a blowup f: X̃ → X in a nowhere dense centre, with X̃ regular and X̃_s a strict normal crossings divisor. Here multiplicities are allowed (Def 1.2.2, l.284-293).

**Lemma 4.1.** Conjecture R holds for every excellent DVR R whose residue fields are F-finite, i.e. residue field κ F-finite and, if char Frac R = p, also Frac R F-finite. In particular it holds for Z_(p), Z_p, F_p[t]_(t), F_p[[t]], and their finite extensions. Only affine X are needed (Kartas l.469).

**Uses.** Theorem C row 1 (`logResolutionOverQuasiExcellent`, overview 1008-1021), i.e. Theorem A (strict log resolution, overview 957-961), including the mixed-characteristic Section 6. Code base (α).

**Proof.**
1. **Set-up.** X is affine, hence separated, reduced and of finite type over R. R is quasi-excellent with all residue fields F-finite, so Theorem C row 1 applies to every closed nowhere dense B ⊇ Sing X.
2. **Choose B = Sing X ∪ X_s.**
   - Sing X is closed (Theorem C, "resolution holds"; or J-2).
   - Sing X is nowhere dense, because X is reduced, so its generic local rings are fields.
   - X_s = V(π) is nowhere dense: X is flat over R, so π is a nonzerodivisor on O_X and lies in no associated prime, in particular in no minimal prime.
   - A finite union of closed nowhere dense sets is nowhere dense.
3. **What Theorem C gives.** An ideal J with Z := V(J) ⊆ B, and its blowup ψ: W → X, such that ψ is proper, W is regular, and the reduced ideal of ψ^{-1}(B) is snc. ψ is an isomorphism over X \ Z, by the universal property, since J is trivial there. Z is nowhere dense because Z ⊆ B.
4. **π is nonzero in every local ring of W.**
   - ψ^{-1}(Z) = V(JO_W) is an effective Cartier divisor, so it contains no generic point of W.
   - Hence every generic point η of W lies in W \ ψ^{-1}(Z) ≅ X \ Z. So ψ(η) is a generic point of X, and by flatness it lies over the generic point of Spec R.
   - O_{W,w} is a regular local ring, hence a domain, whose fraction field is κ(η) for the unique component η through w. The image of π in κ(η) is nonzero.
   
   Thus πO_W is an effective Cartier divisor.
5. **snc at a point w ∈ W_s.**
   - ψ(w) ∈ X_s ⊆ B. By snc there are a regular system of parameters f_1, …, f_n of O_{W,w} and S ⊆ {1, …, n} with I_{ψ^{-1}B} = (∏_{i∈S} f_i) near w.
   - O_{W,w} is a UFD (Auslander–Buchsbaum). π is a nonzero non-unit there.
   - Let q be a prime factor of π. Then V(q) ⊆ V(π) ⊆ ψ^{-1}(B) = V(∏_S f_i) near w. So ∏_S f_i ∈ rad(q) = (q), and q divides some f_i with i ∈ S.
   - Each f_i is part of a regular system of parameters, so O/(f_i) is regular, hence a domain, and f_i is prime. Therefore q ~ f_i.
   - Hence π = u·∏_{i∈S} f_i^{e_i}, with u a unit and e_i ≥ 0, not all zero. Put S' = {i : e_i ≥ 1}. Then W_s is cut out at w by ∏_{i∈S'} f_i^{e_i}.
   
   This is Kartas's Def 1.2.2(a). At points outside W_s, take m = 0.
6. So X̃ := W and f := ψ satisfy Conjecture R. ∎

**Corollary 4.2.** Kartas's Theorem A holds for valued fields tamely ramified over (F, v_0), where O_F is an excellent DVR with F-finite residue fields. Theorem A is the existential AKE principle "RV(K) ≡_{∃,RV(F)} RV(L) ⇒ K ≡_{∃,F} L" (l.110-113, 943-946). His proof applies Conjecture R only to schemes over O_F (§5.2.2, l.1028-1080). Consequently, by his Corollary A and §6.1:
- Q_p^tr (maximal tamely ramified extension) is existentially decidable in L_rings;
- F_p((t))^tr is existentially decidable in L_t;
- Q_p(p^{1/ℓ^∞}) and F_p((t))(t^{1/ℓ^∞}), for primes ℓ ≠ p, are existentially decidable.

All PROVED-MOD-RES, with base (Q, v_p), resp. (F_p(t), v_t).

**Status before today.** Conditional; Kuhlmann's survey, l.268-289, lists them so. J. Lee's unconditional result covers only *finite* tame ramification with perfect residue field (Kartas l.1093-1099).

**Exchange rate.**
- Theorem 4 is the first place where the *mixed-characteristic* half of the release (Section 6) enters our work. That gives a concrete test case for the statement audit (StatementAudit.md): Theorem C row 1 must hold for R = Z_(p), not only for complete rings.
- **Remark.** Kartas's RV-Hensel needs one multiplicity prime to p. That is the exact reason the method stops at tame ramification. See Kill A8.

---

### Theorem 5 (uniformity in p from the large-characteristic theorems, without F-finiteness). PROVED-MOD-RES

**Uses.** §1 Theorem A (`resolutionAllFieldsLargeCharacteristic`, overview 517-521); for (b) also Theorem B (principalization, 527-532), Theorem D (excellent, 549-553) and Theorem F (mixed characteristic, two blowups, 572-583). Code base (γ).

**(a) Statement.** For every n there is p0 = p0(n) such that for every prime p ≥ p0 and every field K of characteristic p (F-finite or not), (R4_n) holds at K. That is: if K is large and E/K carries a valuation trivial on K with residue field K, then every ∃_n-L_ring(K)-sentence true in E is true in K.

*Proof.* Repeat the proof of Theorem 1 with a ∈ E^n, so that E_0 = K(a) has trdeg ≤ n and X has dimension ≤ n. Replace step 5 by §1 Theorem A with d = n. That theorem applies to X, which is reduced, separated, of finite type and quasi-compact over a field of characteristic p ≥ p0(n). It gives a blowup ψ: W → X with V(J) ⊆ Sing X, W regular and ψ proper. The centre of v on the proper W exists by the valuative criterion. Steps 6-11 are unchanged. ∎

(AF26 Lemma 7.2, l.653-677, obtains (R4_{n+1}) from resolution in dimension ≤ n via essential fibre dimension. With the same substitution this gives (R4_{n+1}) for p ≥ p0(n).)

*Consequence.* In AF26 Theorem 4.8(1) (l.297-302), resolution enters only through (R4_n) applied at fields of characteristic p. So (1a) holds for p ≥ p0(n) and (1b) for p ≥ p0(n+1), for *arbitrary* residue fields: "Th_{∃n}(Kv, Cu) ⊆ Th_{∃n}(Lw, Cu) ⇒ Th_{∃n}(K, C) ⊆ Th_{∃n}(L, C)".

**(b) Statement.** For every m there is p0 such that Kartas's Theorem A restricted to existential sentences in m variables holds over every excellent O_F of residue characteristic p ≥ p0(m+1). Here O_F is arbitrary: F-finiteness is not needed.

*Proof.* In Kartas's §5.2.2, a sentence in m variables gives X ⊆ A^m_{O_F} with dim X ≤ m+1, and the induction only lowers dimension. Kartas uses Conjecture R only through these properties of a proper f: X̃ → X:
- f is an isomorphism over a dense open U whose complement has nowhere dense generic-fibre trace;
- X̃ is regular with snc special fibre.

An O_K-point whose generic point lies outside U_F lifts by the valuative criterion. Otherwise it is a point of the reduced closure of (X \ U)_F, which has smaller dimension.

Produce f as follows. X is excellent (finite type over excellent O_F), reduced and of dimension ≤ d := m+1. Take I = πO_X, which is nonzero at every generic point by flatness.
- *Equal characteristic p ≥ p0(d).* Use Theorem D in its principalization form (Theorem B). It gives one blowup W → X, an isomorphism over U = Reg X \ V(π), with W regular, W \ ψ^{-1}U snc, and πO_W effective Cartier.
- *Mixed characteristic, residue characteristic ≥ p0(d).* Theorem F, principalization form, gives the same with a composite of two blowups.

In both cases V(πO_W) ⊆ W \ ψ^{-1}U, which is snc. The factoriality argument of Lemma 4.1, step 5, gives π = u∏f_i^{e_i}. Finally, (X \ U)_F = Sing(X_F) is nowhere dense in X_F. ∎

**Exchange rate.**
- This is the only uniform-in-p statement the release gives on this search. It goes beyond classical Ax–Kochen: it holds for *all* p ≥ p0, *all* residue fields (not F-finite ones included), and with parameters.
- p0(d) is explicit in principle, through the "gauge" (overview 523-525 and 587-598), but astronomically large. So it is a uniformity statement, not an effective one.
- For Effectivity.md: the large-characteristic code is a third, independent support for the n-variable fragments of Theorems 2 and 3.

---

### Theorem 6 (raw bilinear systems over F_q[[t]], F_q[t]^h and F_q[[x_1, …, x_n]] are decidable unconditionally). PROVED (classical inputs)

Let κ be a finite field and R = κ[[x_1, …, x_n]], with n ≥ 1, or the henselization κ[x]^h_{(x)}. Let B be a bilinear map between finite free modules, given by a matrix over κ[x]. Then raw solvability, that is, given coefficients and right sides over κ[x], whether ∑ a_{ij} B(u_i, v_j) = c has a solution with u_i, v_j over R, is decidable uniformly in (B, system). The same holds for systems presented over κ[x] with finitely presented modules.

**Proof.**
1. In coordinates, a raw system is a finite system of polynomial *equations* over κ[x], with no inequations. For finitely presented U, V, W, membership in the relation submodules adds existentially quantified linear unknowns, still equations only.
2. **Artin's strong approximation** (DS03 l.96-107: Artin 1969 for κ[[x]]; Becker–Denef–Lipshitz–van den Dries, computable bound) gives a computable N = N(degree, number of variables). The system is solvable in κ[[x]] iff it is solvable modulo (x)^N.
3. By Artin approximation, solvability in κ[[x]] is the same as in κ[x]^h.
4. κ[x]/(x)^N is a finite ring, so solvability modulo (x)^N is checked by finite search. ∎

**Consequences for the project.**
- **(a) Correction.** An earlier ring-by-ring table of ours lists "F_q[[t]] with t used in B or data" as open. For the *ring* F_q[[t]] it is decidable unconditionally, because Manin's raw systems are positive existential. Only the *field* F_q((t)) needs resolution. Why: over a field, solvability of the linear part needs inequations (Theorem 7).
- **(b) The finite-type hypothesis of the finite-image dichotomy is sharp under henselization.** Over F_p[t], every fixed B with infinite image I is undecidable (ManinExtensions.md §1, via KP24 / Denef). Over the henselization F_p[t]^h_{(t)}, a DVR that is not of finite type, every B is decidable.
- Resolution plays no role here. This is a kill of "resolution is needed for F_q[[t]]".

---

### Theorem 7 (BLIN_r and Manin's problem over F_q((t)) and its relatives)

**Lemma 7.1.** Let K be any field, A_1, …, A_r ∈ K^{p×N}, c ∈ K^p, and M(x) = ∑x_i A_i. Then:

∃x ∈ K^r ∃y ∈ K^N: M(x)y = c
⟺ K ⊨ ∃x ∈ K^r ⋁_{k=0}^{min(p,N)} [ ∧(all (k+1)-minors of [M(x) | c]) = 0 ∧ ⋁(k-minors of M(x)) ≠ 0 ],

where the empty minor is 1. So BLIN_r over K is an ∃_r-sentence with coefficients in the field generated by the entries.

*Proof.* Rouché–Capelli: for fixed x, solvability holds iff rank M(x) = rank [M(x) | c] = k for some k. "rank ≥ k" is the disjunction of the nonvanishing k-minors; "rank ≤ k" is the vanishing of all (k+1)-minors. ∎

**Theorem 7.2.** Over K = F_q((t)), with coefficients in F_p(t):
- **(a)** BLIN_r is decidable for r ≤ 4. PROVED: Lemma 7.1, plus AF26 Corollary 7.5(2), Th_{∃4}(F_q((t)), t) decidable, which is unconditional via Cossart–Piltant 2019. Over Z only r ≤ 2 is known decidable.
- **(b)** BLIN_r is decidable for every r, uniformly in (r, input, q), with coefficients in F_q(t). PROVED-MOD-RES, by Theorem 2 or Corollary 3.1. Uses (β) or (α).
- **(c)** For every fixed B over F_q(t)-vector spaces, raw solvability over F_q((t)) is decidable. So the analogue of Manin Conjecture 7.2 is FALSE over F_q((t)). PROVED-MOD-RES. The same holds over every completion K_P of F_q(t), uniformly in P (Corollary 3.1(4)), and over Q_p^tr and F_p((t))^tr (Theorem 4).

**Proposition 8 (BLIN_{n+1}(R) contains H10_n(R) for every commutative ring R).** PROVED.

*Proof.* Use the rows of FewLeftUnknowns.md Theorem B: x_0 w_1 = 1; then x_0 w_μ − x_i w_{μ'} = 0; then the row for P. Every row is bilinear in (x, w).
- Given a solution, x_0 is a unit u. Replace x by u^{-1}x and w by uw. Every bilinear row is preserved, and now x_0 = w_1 = 1.
- Induction on deg μ gives w_μ = μ(x_1, …, x_n). Then the last row reads P(x) = 0.
- Conversely, a zero z of P gives x = (1, z) and w_μ = μ(z). ∎

**Consequence: the local–global contrast for function fields.**
- BLIN over F_q(t) and over F_q[t] is undecidable for all large r. This follows from Proposition 8 together with Pheidas (q odd) / Videla (char 2) for F_q(t), and Denef 1979 for F_q[t]. These reductions from H10(Z) are uniform, and H10(Z) is undecidable in 11 unknowns (Sun), so the number of unknowns stays bounded. The bound r_0 is not computed. This is PROVED on these classical inputs, and agrees with rings.md.
- BLIN over every completion of F_q(t) is decidable for all r: unconditionally for r ≤ 4 (with F_p(t)-coefficients at the places of degree 1), and mod-res for all r.
- So for global function fields the decidable/undecidable threshold in r is driven entirely by the global-to-local passage. Over Q the analogous completion statement (Q_p) has been unconditional since Ax–Kochen.

---

## 2. Kills (each with reason and exchange rate)

- **A2. (R4) for large fields that are not F-finite, by spreading out to a finitely generated subfield K_0.** KILLED.
  - Reason: K/K_0 need not be separable, so regularity of the resolution over K_0 does not survive base change to K. For F-finite K a p-basis argument also fails: a finitely generated K_0 ⊇ coefficients has transcendence degree, hence imperfection degree, larger than [K:K^p]. So even Theorem 1 genuinely needs the F-finite code (α), not just (β).
  - Survivor: Theorem 5(a), for p ≥ p0(n).
  - Exchange: the full (R4) stays open exactly for fields that are not F-finite, of characteristic p < p0(n), in transcendence degree n.
- **A8. Using semistable reduction (Theorem D, overview 1035-1050) to push Kartas beyond tame ramification.** KILLED.
  - The idea: on a regular semistable model all multiplicities are 1, so RV-Hensel applies even when p divides the ramification of K.
  - Why it dies: Theorem D gives the model only over O' = (O_E)_M for some finite E/F that it does not control. A fixed deeply ramified K, such as Q_p(p^{1/p^∞}), need not contain E. (Over a henselian base the "one maximal ideal" limit is vacuous, but the choice of E is the obstruction.)
  - Exchange (for further work): a semistable-reduction statement with E constrained to a prescribed tower, for example inside Q_p(p^{1/p^∞}) or Q_p(ζ_{p^∞}), would give existential AKE for those deeply ramified fields. The release states nothing of that kind.
- **A9. Existential decidability of F_p((t))^{perf} with t, or of Q_p(p^{1/p^∞}) (Kartas's tilting Theorem 6, survey l.249-252).** KILLED as a resolution application. The value group is Z[1/p], so there is no uniformizer and ADF/DS do not apply. The naive reduction to F_p((t)) gives only a Σ1 union over the Frobenius level n. (R4) for perfect fields was already known, so resolution was never the bottleneck.
- **A10. Mixed-characteristic Denef–Schoutens (DS03, Remark 4.4).** KILLED as an application. The generic fibre has characteristic 0, so Hironaka suffices. The missing piece there is mixed strong Artin approximation with parameters, not resolution.
- **LU-only route** (Theorem LU, overview 4146; the LU PDF's Theorem A and Corollary B). Insufficient for any decidability paper found:
  - it covers only perfect k and real (rank-one) valuations;
  - the perfect case of (R4) was already known (Kuhlmann 2004, Temkin);
  - the LU PDF is itself conditional on Theorem PF (`res-local-uniformization.pdf:59-67`).
- **A16. The integral all-places layer over F_q[t]** (analogue of the Ẑ-layer in LocalExtension.md). KILLED as a resolution application.
  - It reduces without resolution. At a place P, the Teichmüller lift θ of a root of P gives O_P ≅ F_{q^d}[[s]] with t = θ + s exactly. The BDLvdD bound is uniform in the residue field, and the coefficients in (θ, s) have bounded degree. The result is the statement "for every closed point θ of A^1_{F_q}, F_q(θ) ⊨ ∃y G(y, θ)".
  - Deciding that statement needs Galois stratification (Fried–Jarden; not read), so the layer is CONDITIONAL on that citation.
- **A17. The open range 3 ≤ r ≤ 11 over Z.** KILLED. Nothing in the release bears on it:
  - BLIN_3 contains integer points on affine plane curves (an effective Siegel problem), and regular models of arithmetic surfaces and threefolds existed before (Lipman; CP19);
  - resolution preserves integral points bijectively only off the centre and gives no height bound;
  - the overview says choices are non-constructive and no invariant is computed (lines 345-347).
  
  Exchange: the threshold question is purely about Z. Over F_q((t)) the analogous table collapses: all r decidable (mod-res), r ≤ 4 unconditionally.
- **A18. The profinite/EXT side (LocalExtension.md).** KILLED: its only arithmetic input is Ax's existential theory of all Z/mZ, with no characteristic-p geometry. PEXT decidability is unaffected.
- **A19. The finite-image dichotomy.** KILLED as an application. The undecidable side uses KP24 on rings of finite type, and the decidable side is finite. Its only gain is the boundary remark, Theorem 6(b).
- **A20. Complete theory of F_q((t))** (Kuhlmann's open problem 8; the Ershov/Kuhlmann axiom systems). KILLED: no route from existential to full theory. (R4) is only about existential closedness.
- **Semistable local uniformization (Theorem F) and KMW (Theorem G).** No decidability use found. Theorem F lives over algebraically closed valued fields, where quantifier elimination (Robinson) already decides everything.

## 3. Open items

- **O1. Adèles of F_q(t) with constants from F_q(t)**, and more generally "solvable at all places", for BLIN or existential sentences. Each place is decidable mod-res, uniformly in P (Corollary 3.1(4)). The infinitely-many-places quantifier is open.
  - Precise obstruction: an ultraproduct of the (K_P, t) over places is henselian with pseudofinite (perfect) residue field F. The residue map sends F_q(t) injectively into F, so the residue extension F/F_q(t) is inseparable, while K*/F_q(t) is separable. ADF's Corollary 4.6 needs the residue extension to be separable. So the ∃-theory of the ultraproduct is not the residue field's (example: ∃x x^p = t is false upstairs and true in F).
  - Without t as a constant, the adelic ∃-theory reduces to Anscombe–Fehm 2016 and is resolution-free.
- **O2.** (R4) for large fields that are not F-finite, in characteristic p < p0(n): genuinely open (A2).
- **O3.** Kartas's general Theorem A over excellent O_F whose residue fields are not F-finite, for all sentence sizes and small p: open. Theorem C needs F-finite residue fields at all points (overview 146-151). Only Theorem 5(b) covers p ≥ p0.
- **O4.** Whether the fixed-B raw problem over F_q((t)) is decidable *unconditionally* for every B. Lemma 7.1 gives ∃_r with r = (number of left unknowns)·dim U, which is unbounded. AF26 covers only r ≤ 4, so a uniform B-independent bound is open.

## 4. Summary of what each gets

- **ArithmeticGeometry.md.** Use Theorem B(iv) or C, not LU, for valuation transfers over imperfect fields (Theorem 1). Kartas's Conjecture R via Lemma 4.1 is a ready snc-special-fibre model over Z_(p) and F_p[t]_(t). Semistable reduction carries no control over E (A8).
- **MotivicFallout.md.** ADF/AF26-type monotonicity, the axiom (mon) of AF26/[AF26], now holds for finite imperfection degree (Theorem 3). This bears on counting/model-theoretic dichotomies over F_q((t)).
- **Effectivity.md.** Three independent code bases support Th_∃(F_q((t)), t): (α) via Theorems 1 and 3; (β) via Theorem 2; (γ) via Theorem 5 for n-variable fragments. The statements whose exact Lean form matters most:
  - Theorem C row 1 for non-complete R = Z_(p);
  - Theorem B(iv) for arbitrary valuation rings;
  - Theorem I's "V_i reduced, dense preimage";
  - §1 Theorem A's lack of an F-finiteness hypothesis.
  
  All algorithms here are existence-terminating searches, not effective in any complexity sense (ADF Remark 3.5).
