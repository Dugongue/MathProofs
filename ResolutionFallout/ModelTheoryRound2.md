# Adeles, hypothesis (R4) beyond F-finite fields, deeply ramified fields, and computing Igusa zeta functions

Status: informal written proofs, not independently audited. PROVED-MOD-RES means the argument uses a named statement of the Resolution Lean project as its LLM-written PDF expositions render it; see README.md.


Ranked results:

1. **Thm A2**: the existential theory of the adèle ring A_K, with constants from K, is decidable for every global function field K. PROVED-MOD-RES. This closes the adèle question left open in Decidability.md.
2. **Thm A1**: Dittmann–Fehm's (R4)-conditional theorems (all completions, almost all completions, with parameters) are PROVED-MOD-RES.
3. **Thm D**: Igusa's zeta function and the Poincaré series over F_q((t)) are computable for f with coefficients in F_q(t). PROVED for n ≤ 3; PROVED-MOD-RES for n ≥ 4. The algorithm is correct unconditionally; resolution is used only for termination.
4. **Thm B1**: (R4) holds for every large field that is "LFS" (defined in §B). PROVED-MOD-RES. Four kills mark exactly where (R4) remains open.
5. **(c)**: the three deeply ramified fields reduce to one statement. Resolution is provably not the bottleneck there (kills C-k1..k3).

---

## A. Adèles and completions of a global function field

### A0. Prior art found (important for the record)

Decidability.md O1 named the obstruction: in an ultraproduct of the completions, F_q(t) sits inseparably in the residue field. That obstruction was already overcome, *conditionally on (R4)*, by **Dittmann–Fehm (DF), arXiv 2401.11930 v3, 23 Feb 2026**.

- **The axiom UR(t)** (DF l.552): "t − s^p is either of non-positive value or a uniformizer."
- **DF Prop 6.2** (l.563-603) replaces the separability hypothesis of ADF by UR(t). Its proof uses a section σ of the residue map and works with parameters σ(D)(π), where π = t − σ(t^{1/p}).
- **DF Thm 1.4** (l.53-62):
  - (a)-(d) are unconditional. In particular (d): the existential L_ring(K)-theory of almost all completions.
  - (e) and (f) assume (R4): the existential L_val(K)-theory of *all*, resp. *almost all*, completions of K is decidable.

My first attempt at (a) independently rebuilt this mechanism, with constants F_q(T)^perf(S) and t = θ_P + s_P. It is prior art and is not claimed.

Derakhshan–Macintyre (1603.09698) treat adèles of number fields only. Their Thm 8.4 is the template for "almost all places via a residue-field statement". Derakhshan's 2020 survey (2007.09237) says the function-field case is expected but not done. No paper found treats the adèle ring of a global function field.

### Thm A1. DF Theorem 1.4(e),(f) hold. PROVED-MOD-RES

Let K be a global function field. Then:
- the universal/existential L_val(K)-theory of all completions K̂_v is decidable;
- so is that of almost all completions.

In particular, it is decidable whether a polynomial system over K has a zero in all, in almost all, in at most finitely many, or in no completion.

**Uses.** Decidability.md Thm 1, i.e. Theorem B(iv) (`localUniformizationTheorem`, overview 981-988) or Theorem C row "[k:k^p] < ∞" (overview 1012). Code base (α).

**Proof.** DF use (R4) only through their Theorem 6.1, which is ADF Prop 4.11 and Cor 4.16 (DF l.531-547). ADF Remark 4.18 (arXiv:2205.05438 l.814-818) says that in these results (R4) is needed only at fields elementarily equivalent to residue fields k = M w⁺. Here M is an elementary extension of one of the valued fields compared, and w⁺ is the finest proper coarsening of its valuation. Such k is large, since it carries a nontrivial henselian valuation.

Let ι₁ be the L_ring-sentence "[F : F^p] = p". It is first-order: there is an x that is not a p-th power, and every two elements are p-dependent. Put T4′ = T4 ∪ {ι₁}, where T4 is DF's theory (l.560).

1. **Every completion satisfies ι₁.** DF Lemma 5.2 (l.472-474): a uniformizer π ∈ K at v is a p-basis of K̂_v. So ι₁ belongs to the theory of all K̂_v. Hence every model of the theory of almost all K̂_v is a model of T4′: it is a model of T4 by DF Lemmas 5.2 and 6.5, and of ι₁ by Łoś.
2. **(R4) is needed only at F-finite fields.** Let M ⊨ ι₁ and let w⁺ be a coarsening. For any valued field (N, w) of characteristic p, [Nw : (Nw)^p] ≤ [N : N^p]; this is the e·f ≤ n lemma in the proof of Decidability.md Thm 3. So [Mw⁺ : (Mw⁺)^p] ≤ p. The bound "every two elements are p-dependent" is first-order, so it passes to every k ≡ Mw⁺. Every k at which DF's proofs invoke (R4) is therefore large with [k : k^p] ≤ p, i.e. F-finite, and Decidability.md Thm 1 gives (R4) at k.
3. **Hence DF Prop 6.2 holds for models of T4′ without assuming (R4).** In its proof, the two applications are:
   - Thm 6.1(b), in the case t ∉ (Fv)^p;
   - Thm 6.1(a), with parameters σ(D)(π).
   
   Both compare the valued fields (F, v) and (F′, v′), which satisfy ι₁. So by step 2 every (R4) instance used is at an F-finite large field.
4. **Run DF's argument with T4′ in place of T4.** This gives DF Lemma 2.1(∗) for T4′. The axiom set is still computably enumerable. DF Thm 6.6(a) holds with T4′, because by step 1 the almost-all theory contains T4′. Corollary 6.7 (l.685-709) then goes through verbatim:
   - (f) follows from Lemma 2.1(b) and Lemma 4.5 (the pseudofinite residue theory is decidable).
   - For (e): first decide the sentence in almost all completions. If it holds there, extract the finite exceptional set P₀ ∪ P₁ from a proof. Then decide each remaining K̂_v individually by ADF Thm 4.12. That theorem holds here by Decidability.md Thm 3 with d = 1: take (C, u) = (K, v), whose valuation ring is excellent and whose residue field is finite, hence perfect. ∎

**Exchange.** DF's (R4)-conditional Corollary 1.5 ("zero in all completions, for arbitrary polynomials over K") is now PROVED-MOD-RES.

### Lemma A2.1 (existential sentences in a restricted product). PROVED

Let A = ∏′_v (K̂_v, O_v) be the adèle ring. Let f₁, …, f_a, g₁, …, g_m ∈ K[x₁, …, x_n], and put

φ = ∃x (∧_i f_i(x) = 0 ∧ ∧_j g_j(x) ≠ 0).

For B ⊆ {1, …, m} put σ_B := ∃y (∧ f_i(y) = 0 ∧ ∧_{j∈B} g_j(y) ≠ 0), and let S_B be the set of places v with K̂_v ⊨ σ_B.

Then A ⊨ φ if and only if all three of the following hold:
- **(E1)** every K̂_v satisfies σ_∅;
- **(E2)** almost every K̂_v satisfies σ_∅^O := ∃y ∈ O^n ∧ f_i(y) = 0;
- **(E3)** there is a partition {1, …, m} = B₁ ⊔ … ⊔ B_r into nonempty blocks such that the family (S_{B_l})_{l ≤ r} has a system of distinct representatives.

If m = 0, (E3) is vacuous.

**Proof.**
- (⇒) Let x = (x_v) solve φ. Then (E1) holds, and (E2) holds because x_v ∈ O_v^n for almost all v. For each j choose a place P_j with g_j(x_{P_j}) ≠ 0; this is possible because g_j(x) ≠ 0 in the product. Group the indices j by the value of P_j. This gives blocks B_l with distinct representatives P_{B_l} ∈ S_{B_l}, witnessed by x_{P_{B_l}}.
- (⇐) Let T be a finite set of places outside which σ_∅^O holds.
  - For v ∉ T, pick x_v ∈ O_v^n with f(x_v) = 0.
  - For v ∈ T, pick x_v ∈ K̂_v^n with f(x_v) = 0, using (E1).
  - At each representative Q_l, replace x_{Q_l} by a witness of σ_{B_l}.
  
  The Q_l are distinct and finitely many, so x is still integral at almost all places, so x ∈ A^n. Moreover f(x) = 0, and g_j(x)_{Q_l} ≠ 0 for j ∈ B_l. ∎

**Hall.** A family (S_1, …, S_r) has a system of distinct representatives iff |⋃_{l∈J} S_l| ≥ |J| for every J ⊆ {1, …, r}. Also ⋃_{l∈J} S_{B_l} = S(⋁_{l∈J} σ_{B_l}).

### Thm A2. Th_∃(A_K, K) is decidable. PROVED-MOD-RES

For every global function field K, the existential L_ring(K)-theory of the adèle ring A_K (constants embedded diagonally) is decidable. The same holds for the universal theory.

**Uses.** Thm A1, hence Decidability.md Thm 1 (code base α).

**Proof.**
1. Put an existential sentence in disjunctive normal form; it suffices to decide each disjunct φ.
2. (E1) is a universal/existential L_val(K)-sentence "in all completions", and (E2) is one "in almost all completions". Both are decidable by Thm A1.
3. For (E3) there are finitely many partitions and finitely many J. So it suffices to decide |S(τ)| ≥ k for an existential L_val(K)-sentence τ and k ≤ m:
   - Decide by A1(f) whether ¬τ holds in almost all completions. If not, S(τ) is infinite and the answer is yes.
   - If so, S(τ) is finite. For each place v fix z_v ∈ K whose only zero is at v. It exists: Pic⁰ is finite, so for a fixed place w ≠ v some multiple of deg(w)·v − deg(v)·w is principal.
   - The sentence ψ_{v₁…v_r} := ¬τ ∨ ⋁_i (z_{v_i} ∈ 𝔪) is universal/existential. In K̂_w it says "w ∈ {v₁, …, v_r} or τ fails". So "S(τ) ⊆ {v₁, …, v_r}" is equivalent to "ψ holds in all completions", decidable by A1(e).
   - Enumerate finite sets of places until the test succeeds; this terminates because S(τ) is finite. Then decide each candidate v_i individually (ADF 4.12 via Decidability.md Thm 3, as in A1 step 4).
4. Universal sentences are negations of existential ones. ∎

**Corollaries.** All PROVED-MOD-RES.
- **(A2.a)** For any system of polynomial equations and inequations over K, adelic solvability is decidable. So is everywhere-local solvability, which is (E1).
- **(A2.b)** **Manin and BLIN over A_K.** For every fixed bilinear B over K, raw solvability over A_K is decidable, uniformly in B and the data, and so is BLIN_r over A_K for every r. Over K itself, BLIN_r is undecidable for all large r (Decidability.md Prop 8 with Pheidas/Videla).
  - So for global function fields, the undecidability of Manin-type problems lives entirely in the failure of the Hasse principle; the adelic layer is decidable.
  - This is the exact function-field analogue of what Ax gives over Q.
- **(A2.c)** Combined with Decidability.md Thm 6, integral adelic solvability (Â-points, ∏ O_v) is also decidable, by the same reduction with O-relativized sentences.

**Exchange.**
- For ChateletAndRationalPoints.md/ArithmeticGeometry.md (Brauer–Manin over F_q(t)): "is X(A_K) ≠ ∅?" is now an algorithm (mod-res) for any variety given by equations. Any Poonen-type undecidability statement for X(K) ≠ ∅ must survive with a decidable adelic layer.
- For Effectivity.md: the algorithm is a certificate search with no complexity bound. Everything about "almost all" goes through proofs from DF's axioms, with pseudofinite residue fields (Ax, Chebotarev, Lang–Weil inside DF Lemma 4.5).

### Kills on (a)

- **A-k1. Full first-order decidability of (A_K, K).** KILLED as a target.
  - The Boolean algebra of idempotents is definable, and minimal idempotents e give factors eA ≅ K̂_v.
  - DF Remark 5.5 (l.508-513) gives, for a fixed v₀, a universal/existential L_ring(K)-sentence χ that holds in K̂_w iff w = v₀. Then A ⊨ ∃e (e minimal ∧ eA ⊨ χ ∧ eA ⊨ ψ) iff K̂_{v₀} ⊨ ψ.
  - So Th(A_K, K) decidable would imply Th(K̂_{v₀}, K) decidable, which includes Th(F_q((t)), t): open, Kuhlmann's Open problem 8.
  - (This reduction is CONDITIONAL on DF's Remark 5.5 sentence; I did not reprove it.)
- **A-k2. "The uniformity missing in Decidability.md O1" is not a resolution statement.** What was missing is a replacement for "residue extension separable". UR(t) supplies it: it holds at every place unramified over k(t), by DF Lemma 6.5, an elementary computation. Resolution enters only through (R4) at F-finite fields, which Decidability.md Thm 1 already gave.

---

## B. Hypothesis (R4) beyond F-finite fields

### Definition

A field K of characteristic p is **LFS** (locally F-finite-separable) if every finite subset of K lies in a subfield K₁ ⊆ K with [K₁ : K₁^p] < ∞ and K/K₁ separable.

Separability criterion used throughout: K/K₁ is separable iff some (equivalently every) p-basis of K₁ stays p-independent in K, iff K₁ and K^p are linearly disjoint over K₁^p (Mac Lane; Matsumura CRT §26).

### Prop B0 (examples). PROVED

The following fields are LFS:
1. F-finite fields, including perfect fields: take K₁ = K.
2. Fields K separable algebraic over k₀(B), with k₀ perfect and B algebraically independent of any cardinality, for example F_p(x₁, x₂, …) and its henselizations or separable closures.
3. Separable algebraic extensions of LFS fields.

**Proof of 2.** Let S ⊂ K be finite. Each s ∈ S is separable algebraic over k₀(B₀) for a finite B₀ ⊆ B (finitely many coefficients). Let K₁ be the relative separable algebraic closure of k₀(B₀) in K, so S ⊂ K₁.
- B₀ is a p-basis of k₀(B₀), because k₀ is perfect. A separable algebraic extension keeps p-bases, so B₀ is a p-basis of K₁ and [K₁ : K₁^p] = p^{|B₀|}.
- B is a p-basis of k₀(B), hence of K. So B₀ ⊆ B is p-independent in K, and K/K₁ is separable.

**Proof of 3.** Let L/K be separable algebraic and S ⊂ L finite. Choose an F-finite K₁ ⊆ K with K/K₁ separable that contains the coefficients of the minimal polynomials over K of the elements of S. Put L₁ = K₁(S), which is finite separable over K₁.
- A p-basis of K₁ is a p-basis of L₁, so L₁ is F-finite.
- That p-basis is p-independent in K, because K/K₁ is separable, and hence in L, because L/K is separable algebraic. So L/L₁ is separable. ∎

### Thm B1. (R4) holds for every large LFS field. PROVED-MOD-RES

Let K be large and LFS, and let E/K carry a valuation v that is trivial on K with Ev = K. Then K ≺_∃ E in L_ring(K).

**Uses.** Theorem B(iv) (overview 981-988) or C (overview 1012) over the F-finite field K₁, as in Decidability.md Thm 1. Code base (α).

**Proof.** Let φ = ∃x (∧ f_i(x) = 0 ∧ g(x) ≠ 0) be true in E with witness a ∈ E^m.

1. **Descend.** Let 𝔭 ⊂ K[x] be the ideal of a, with finitely many generators. By LFS, choose an F-finite K₁ ⊆ K with K/K₁ separable that contains the coefficients of the f_i, of g and of these generators.
   - Put 𝔭₁ = 𝔭 ∩ K₁[x]. Since the generators lie in 𝔭₁, we have 𝔭 = 𝔭₁K[x], so K[x]/𝔭 = (K₁[x]/𝔭₁) ⊗_{K₁} K.
   - A₁ := K₁[x]/𝔭₁ embeds in K[a], by faithful flatness of K/K₁. So A₁ is a domain with fraction field F₁ = K₁(a) ⊆ E.
2. **Integral models.** Let X₁ be the closure of Spec A₁ in P^m_{K₁}, and X := X₁ ⊗_{K₁} K.
   - X₁ ⊗ K → X₁ is flat, so all associated points of X lie over the generic point of X₁, i.e. in Spec K[a], which is integral.
   - Hence X is integral and equals the closure of Spec K[a]; in particular K(X) = K(a) =: E₀.
3. **Resolve over K₁.** Let O₁ = O_v ∩ F₁. Its residue field κ₁ satisfies K₁ ⊆ κ₁ ⊆ Ev = K. X₁ is of finite type over the F-finite field K₁, so it is quasi-excellent with F-finite residue fields (overview 935-937, 1305-1307).
   - Theorem B(iv), applied as in Decidability.md Thm 1 steps 3-6, gives a blowup ψ₁: W₁ → X₁ of an ideal J₁ with V(J₁) ⊆ Sing X₁ (nowhere dense), and the centre w₁ of O₁ on W₁ with O_{W₁,w₁} regular.
   - κ(w₁) ⊆ κ₁ ⊆ K, and K/K₁ is separable, so κ(w₁)/K₁ is separable.
   - A regular point with residue field separable over the base field is smooth (EGA IV₄ 17.15.1, used exactly so in ADF Lemma 3.8, arXiv:2205.05438 l.374-377). So W₁ is smooth over K₁ at w₁.
4. **Base change to K.** Put W := W₁ ⊗_{K₁} K = Bl_{J₁O_X} X; blowing up commutes with flat base change.
   - W is integral, since J₁ is nonzero at the generic point. It is proper and birational over X.
   - Let w be the centre of O_v ∩ E₀ on W. It exists by the valuative criterion, X being projective over K and v trivial on K. It is K-rational (Decidability.md Thm 1 step 7).
   - The image of w in W₁ is a point whose local ring is dominated by O₁, so it is the centre w₁.
   - W → W₁ is a base change of Spec K → Spec K₁, so smoothness at w₁ gives smoothness of W over K at w.
5. **Conclude.** W is integral with a smooth K-point and K is large, so W(K) is Zariski dense (Pop). Finish as in Decidability.md Thm 1 steps 10-11: a K-point in ψ⁻¹((Spec K[a] ∖ V(J)) ∩ {g ≠ 0}) maps to a solution of φ in K. ∎

**What (R4) still lacks after B1 and Decidability.md Thm 5.** Exactly the large fields that are *not* LFS, in characteristic p < p₀(n), for sentences in n variables. The kills show this gap is real and not an artefact.

### Kills on (b)

- **B-k1. "Every field is LFS."** KILLED by an explicit field.
  - *Construction.* Let K_n = F_p(x, b₁, …, b_n, y_n), purely transcendental, embedded in K_{n+1} by y_n = y_{n+1}^p x + b_{n+1}^p. Put K = ⋃K_n. The set {x, b₁, b₂, …} is p-independent in K: {x, b₁, …, b_N, y_N} is a p-basis of K_N, and a dependence would already occur in some K_N.
  - *Claim.* If K₁ ⊆ K contains x and y₀ and K/K₁ is separable, then every b_i lies in K₁.
  - *Induction step.* Suppose x, b₁, …, b_n, y_n ∈ K₁. Extend {x, b₁, …, b_n} to a p-basis Q of K₁. By separability the Q-monomials of exponent < p stay K^p-independent in K.
  - Write y_n = Σ c_μ^p μ over K₁. In K we also have y_n = b_{n+1}^p · 1 + y_{n+1}^p · x. Uniqueness of the expansion gives c₁ = b_{n+1} and c_x = y_{n+1}, so both lie in K₁ (p-th roots are unique).
  - Hence [K₁ : K₁^p] = ∞, and K is not LFS.
  - *A large example.* The same argument works in L = K(z)^h, the henselization for v_z. L is separable algebraic over K(z), so p-independence and the uniqueness of expansions persist. L is large, being henselian and nontrivially valued. It is not PAC (henselian plus PAC forces separably closed, and z has no ℓ-th root for ℓ ≠ p), and it is not perfect.
  - So L is a concrete large field where (R4) is not covered by any known result (perfect, PAC, char 0, trdeg ≤ 3, F-finite, LFS), except n-variable fragments for p ≥ p₀(n).
- **B-k2. Residue iteration** (put k_{j+1} := residue field of v on k_j(a), so that k_ω(a) has a k_ω-rational place). KILLED.
  - k_ω need not be F-finite. Take K ⊇ F_p(c₀, c₁, …), E₀ = K(x, y) ⊂ K((t)) with x = t and y = Σ c_i t^i. Then k_j = F_p(c₀, …, c_{j−1}): for example (y − c₀)/t has residue c₁.
  - (Here k_ω is purely transcendental, so B1 still applies. The iteration route as such is dead.)
- **B-k3. B1 does not feed ADF Thm 4.12 or AF26 at infinite imperfection degree.** KILLED. Those proofs need (R4) at ℵ₁-saturated fields. A saturated field of infinite imperfection degree realises the type {x, b_i p-independent; y_n = y_{n+1}^p x + b_{n+1}^p}: it is finitely satisfiable (set y_N = 0 and recurse down). So by B-k1 such a field is never LFS.
- **B-k4. "Smooth local uniformization over finitely generated fields" (SU).** FALSE as a statement, so it cannot be the missing lemma.
  - Take k = F_p(a), p odd, X: y² = x^p − a, P = (x^p − a, y). In O_{X,P} we have x^p − a = y² ∈ 𝔪², so 𝔪 = (y) and P is regular. The Jacobian (0, 2y) vanishes at P, so P is not smooth.
  - Any model with smooth centre would have centre local ring a DVR dominated by, hence equal to, O_{X,P}, which is not geometrically regular.
  - So descent must enlarge the base field (B1 does so through separability), not demand smoothness over the coefficient field.

**Exchange.**
- For (R4)-conditional papers (ADF, AF26, DF, Kartas), cite Thm 1 for F-finite fields and B1 for LFS fields.
- Do not cite either for saturated or ultraproduct fields of infinite imperfection degree (B-k3). The large-characteristic route (Decidability.md Thm 5) is the only one that reaches those, and only for p ≥ p₀(n).

---

## C. Deeply ramified fields

Write K^perf = F_p((t))^{1/p^∞} and L_n = F_p((t^{1/p^n})).

### C1. Reduction to one statement

**Prop C1 (Kartas, existential version).** Assume Th_∃(K^perf, t) is decidable in L_val(t). Then Q_p(p^{1/p^∞}) and Q_p(ζ_{p^∞}) are existentially decidable in L_val. Likewise for the algebraic-closure analogue: F̄_p((t))^perf gives Q_p^ab.

Source: arXiv:2001.04424 l.140-147 (Corollary A); Kuhlmann survey Thm 6 (arXiv:2512.06386 l.247-254). So all three fields in (c) reduce to the single statement Th_∃(K^perf, t).

**Prop C2 (Frobenius levels).** PROVED-MOD-RES for the "⇐" direction's level oracle; otherwise elementary.

For an existential L_val(F_p(t))-sentence σ, let σ_n be σ with every coefficient c replaced by c^{p^n}. Then:
- K^perf ⊨ σ ⟺ ∃n: F_p((t)) ⊨ σ_n;
- the sequence (σ_n) is monotone: σ_n ⇒ σ_{n+1} in F_p((t)).

Consequently, Th_∃(K^perf, t) is decidable iff there is a computable N(σ) such that K^perf ⊨ σ ⟺ F_p((t)) ⊨ σ_{N(σ)}.

*Proof.*
- K^perf = ⋃ L_n, and existential sentences go up along L_n ⊆ L_{n+1} ⊆ K^perf, with witnesses in some L_n.
- The map a ↦ a^{p^n} is a valued-field isomorphism L_n → F_p((t)) sending c(t) to c(t)^{p^n} = c(t^{p^n}) for c ∈ F_p(t). So L_n ⊨ σ ⟺ F_p((t)) ⊨ σ_n. Monotonicity is L_n ⊆ L_{n+1}.
- Each σ_n is decidable by Cor 3.1(1) or Thm 2 (mod-res).
- (⇒) If Th_∃(K^perf, t) is decidable, put N(σ) = 0 if σ is false, else the least n with σ_n true (found by search).
- (⇐) Trivial. ∎

### Kills on (c)

- **C-k1. Resolution is not what blocks Th_∃(K^perf, t).** KILLED as a resolution application. This sharpens Decidability.md A9.
  - *(i) No resolution is needed to reduce to smooth varieties.* Let Y be the variety of σ, base-changed to the perfect field C = F_p(t)^perf. Then Y(L) = Y_red(L) for every field L ⊇ C. Y_red is generically smooth over the perfect C, so by induction Y is a finite disjoint union of locally closed smooth C-subvarieties Z_i, and Y(K^perf) = ⊔ Z_i(K^perf). No resolution is used.
  - *(ii) An ADF-style argument for K^perf needs (R4) only at perfect fields.* The analogue of ADF Cor 4.6 would use (R4) at residue fields of coarsenings of elementary extensions of K^perf. These are perfect, since a residue field of a perfect valued field is perfect, and (R4) for perfect fields is classical (Kuhlmann 2004 Thm 18; Temkin; ADF Rem 2.4).
  - The real obstacle is the **defect**: the analogue of ADF Prop 4.2-4.3 (Cohen structure, sections) fails. Example: X^p − X − 1/t gives an immediate degree-p extension of K^perf (Kuhlmann survey l.117-120).
- **C-k2. "A smooth variety with an L₁-point has an F_p((t))-point".** FALSE, so there is no cheap bound N(σ) = 0 for smooth strata.
  - Take p ≥ 3 and T: y^p − y − t x^p = 1/t, smooth since ∂/∂y = −1.
  - *Over L₁:* x = −t^{−1−1/p}, y = −1/t. Writing w = t^{1/p}x and y = w gives (y − w)^p − y = 1/t.
  - *Over F_p((t)):* v(y^p − y − t x^p) ∈ ℤ_{≥0} ∪ pℤ ∪ (1 + pℤ).
    - If v(x), v(y) ≥ 0, the value is ≥ 0.
    - If v(y) ≥ 0 > v(x), the value is 1 + p·v(x).
    - If v(y) < 0, the values p·v(y) and 1 + p·v(x) differ mod p, and the minimum is below v(y).
    
    Since −1 ≡ p − 1 is neither 0 nor 1 mod p, T has no F_p((t))-point.
- **C-k3. Transfer from Hahn fields** (Lisinski: Th(F_p((t^Γ)), t) decidable for Γ = ℤ[1/p] or ℚ; Bourbaki l.936). KILLED.
  - x = Σ_{n≥1} t^{−1/p^n} has well-ordered support and satisfies x^p − x = 1/t.
  - The p roots x + i (i ∈ F_p) all lie outside K^perf, because elements of L_n have support in p^{−n}ℤ.
  - So K^perf is not existentially closed in the Hahn field.
- **C-k4. Semistable reduction (Theorem D, overview 1035-1050) for higher-dimensional strata.** KILLED: same reason as Decidability.md A8, the extension E is uncontrolled.

**Remarks.**
- DF Thm 1.4(c) (unconditional) decides the existential L_val(K)-theory of *almost all* completions of the perfect hull of a global function field. The single field K^perf stays open: Kuhlmann Open problem 3, existential part.
- **Status of (c).** OPEN. It is reduced to Prop C2's computable Frobenius-level bound N(σ). By C-k1 nothing in the release bears on it.

**Exchange.**
- For Effectivity.md/RegularityAndMotives.md: the "perfectoid" fields are the place where the release stops mattering. Any future progress must come from defect theory (Kuhlmann–Rzepka, Jahnke–Kartas), not from resolution.
- For the Manin project: Manin-type raw systems over K^perf with coefficients in F_p(t) have an existential certificate (a witness at some level n). Undecidability over K^perf would need an unbounded N(σ).

---

## D. Computability of Igusa's zeta function over F_q((t))

Notation: k = F_q(t), K = F_q((t)), O = F_q[[t]], T = q^{−s}, Z_f(s) = ∫_{O^n} |f|^s dμ. MotivicFallout.md §3 proved rationality (PROVED-MOD-RES) with no algorithm. Scaling f by c ∈ k multiplies Z by |c|^s, so assume f ∈ F_q[t][x] nonconstant.

### Lemma D1 (regularity and snc are decidable over k). PROVED

Let B = k[y]/I be given by generators. Then:
- it is decidable whether Spec B is regular;
- given g, it is decidable whether V(g)_red is a strict normal crossings divisor on a regular Spec B.

*Proof.*
1. Clear denominators: B′ = F_q[t, y]/I_A, with S⁻¹B′ = B for S = F_q[t] ∖ 0. The local rings of B are local rings of B′.
2. B′ is of finite type over the perfect field F_q. Its non-regular locus is closed and computable: Jacobian criterion on equidimensional components, via primary decomposition (standard Gröbner algorithms).
3. Spec B is regular iff that locus misses the generic fibre over A¹_t, iff its ideal contains a nonzero element of F_q[t] (elimination).
4. For snc: compute the components E_j of V(g)_red over the computable field k (primary decomposition). V(g)_red is snc iff every E_I = ∩_{j∈I} E_j is regular of pure codimension |I| or empty (Stacks 0BI9). Each E_I is tested by steps 1-3. ∎

### Lemma D2 (points over O). PROVED

For P₁, …, P_r ∈ F_q[t][X₁, …, X_N] it is decidable whether ∃X ∈ O^N with ∧ P_i(X) = 0. Hence the following are decidable, being expressible by equations with extra O-variables:
- conjunctions of conditions "v(a(X)) ≥ M" (a = t^M Y);
- "v(a(X)) ≤ M" (aY = t^M);
- "X ∈ X₀ + t^r O^N";
- "z(X) ∈ c + t^r O" for z = P/h^e (P − c·h^e = t^r h^e Y).

*Proof.* Decidability.md Thm 6: Greenberg/Artin strong approximation with the computable Becker–Denef–Lipshitz–van den Dries bound, then finite search modulo t^c. ∎

### Lemma D3 (K-points of a resolution over k are good). PROVED

Let π: W → A^n_k be proper with W regular and E = π⁻¹(V(f))_red snc. Let w₀ ∈ W be the image of a K-point. Then:
1. W is smooth over k at w₀;
2. each stratum E_I through w₀ is smooth at w₀;
3. a regular system of parameters z₁, …, z_n at w₀ with E = V(∏_{j∈S} z_j) near w₀ has dz₁, …, dz_n a basis of Ω_{W/k} near w₀.

*Proof.*
- K/k is separable: t is a p-basis of k and is not a p-th power in K. So κ(w₀) ⊆ K is separable over k.
- (1), (2): W and E_I are regular at w₀ with separable residue field, hence smooth (EGA IV 17.15.1, as in Thm B1 step 3).
- (3): for κ(w₀)/k separable, 0 → 𝔪/𝔪² → Ω_{W/k} ⊗ κ(w₀) → Ω_{κ(w₀)/k} → 0 is exact (Matsumura CRT Thm 25.2). So the dz_j are independent in Ω ⊗ κ(w₀). Ω_{W/k} is free of rank n near w₀ by smoothness, so the dz_j form a basis nearby. ∎

### Thm D. Z_f is computable. PROVED for n ≤ 3, PROVED-MOD-RES for n ≥ 4

There is an algorithm that, given q and f ∈ F_q(t)[x₁, …, x_n], outputs Z_f(s) as an explicit rational function of T. Hence the Poincaré series P_f(T) = Σ_j N_j q^{−jn} T^j is also computable, by MotivicFallout.md Cor 3.1, for f ∈ F_q[t][x].

- Every output is correct unconditionally.
- Termination uses Theorem M (overview 1228-1247, `logResolutionOfFiniteFrobenius`) at the F-finite field k = k^p(t) for n ≥ 4.
- For n ≤ 3, termination uses Cossart–Jannsen–Saito Cor 0.4 (`arxiv-arXiv:0905.2191` l.192-212). It applies to the regular excellent scheme A^n_k and the reduced divisor V(f)_red of dimension n − 1 ≤ 2. It gives a projective π, a composite of blowups in regular centres, which is an isomorphism over A^n ∖ V(f), with π⁻¹(V(f))_red snc and the source regular.

**Algorithm and proof.**

1. **Search for a resolution.** Enumerate finite sequences of blowups along explicitly given ideals (generators over k). Each W is computed chart by chart, with charts W_i ⊂ A^{n+m}_k, coordinates (x, Y) and Y-ratios of the projective factors. Accept W if:
   - each centre maps into V(f), checked by radical membership of f∘(previous maps), so that π is an isomorphism off V(f);
   - W is regular (Lemma D1);
   - π⁻¹(V(f))_red is snc (Lemma D1).
   
   Theorem M gives a one-step sequence; CJS gives one for n ≤ 3. So the search terminates. Write E_c for the components, and N_c, ν_c for the orders of f∘π and of the Jacobian along E_c; these are computable by valuation along the generic points.
2. **Patches.** A patch is (i, h, z, S, u, v, g) with:
   - h ∈ O(W_i), with all data regular on D(h) ⊆ W_i;
   - g = (g₁, …, g_m) generating I_i on D(h), with Δ := det ∂(g, z)/∂(x, Y) a unit on D(h);
   - E ∩ D(h) = V(∏_{j∈S} z_j), each V(z_j) a piece of one E_c;
   - f∘π = u ∏ z_j^{N_j} and π*(dx₁ ∧ … ∧ dx_n) = v ∏ z_j^{ν_j−1} dz₁ ∧ … ∧ dz_n, with u, v units on D(h).
   
   Every condition is an ideal-membership statement over k, hence checkable. Search for a finite family of patches such that, for each chart i, no X ∈ O^{n+m} with I_i(X) = 0 lies in V(h_β : all β). That test is Lemma D2 applied to the positive system I_i = 0, h_β = 0.
   
   Such a family exists. Every K-point lies in the open set where Lemma D3's conclusions hold; around each point of that open set a patch exists (Lemma D3(3), together with the factoriality argument of MotivicFallout.md §3 Step 3 for u, v); and quasi-compactness leaves finitely many.
3. **Chart priority.** For a K-point in C = π_K⁻¹(O^n), use the chart i with i least such that |y_i| is maximal. Then (x, Y) ∈ O^{n+m}, with Y_j ∈ 𝔪 for j < i (lexicographically, for products of projective factors). So C is the disjoint union over i of C_i = {X ∈ O^{n+m} : I_i(X) = 0, Y_j ∈ 𝔪 for j < i}.
4. **Uniform constants.**
   - *M₀.* For M = 0, 1, … decide by Lemma D2 whether some X ∈ C_i has v(h_β(X)) > M for all β. This stops at some M₀, because max_β |h_β| is continuous and positive on the compact set C_i.
   - *Λ.* On R_β := {X ∈ C_i : v(h_β(X)) ≤ M₀}, the units satisfy identities u·a = h_β^e with a polynomial with O-coefficients (from the membership certificates), so v(u) ≤ e·M₀. The same holds for v and Δ.
   - Every function involved has the form P/h^e with O-coefficients. On R_β it is Lipschitz: |P/h^e(X) − P/h^e(X′)| ≤ q^{2eM₀}|X − X′|.
   - Choose a computable Λ bounding all these valuations plus the Lipschitz exponents. Then u, v, Δ and the h_β have constant absolute value on every coset of t^r O^{n+m} with r > Λ that meets R_β.
5. **Hensel pieces.** Fix r = 2Λ + 1 and a coset Q = X₀ + t^r O^{n+m} that meets C_i (decidable by Lemma D2). Let β be the first patch with v(h_β) ≤ M₀ on Q∩C_i; it is constant on Q. Put B_Q = Q ∩ C_i.
   - *Surjectivity onto small cosets.* For X ∈ B_Q and ζ′ with v(ζ′ − z(X)) ≥ r + Λ, the square system G = (g, z − ζ′) satisfies v(G(X)) ≥ r + Λ > 2v(Δ(X)). Multivariate Hensel gives a unique root X* with v(X* − X) ≥ r + Λ − v(Δ(X)) ≥ r. So X* ∈ Q. Since v(h_β(X*)) = v(h_β(X)) < ∞, X* lies in D(h_β), hence X* ∈ W_i and X* ∈ B_Q.
   - *Injectivity.* Two points of B_Q with the same z-value are roots of one G within distance q^{−r} < |Δ|. By uniqueness they coincide.
   - So z: B_Q → z(B_Q) is an analytic bijection, and z(B_Q) is a finite union of cosets P′ = c + t^{r+Λ}O^n. Each such coset is decided by Lemma D2 ("∃X ∈ Q ∩ C_i with z(X) ∈ P′").
   - On each piece z⁻¹(P′) ∩ B_Q, the values |u| = T^{c_u} and |v| are constants, computed at one approximate point.
6. **Sum.** By MotivicFallout.md §3 Steps 4-6 (change of variables (CV); E(K) has measure 0; each coordinate box contributes either a monomial or (1 − q⁻¹)q^{−rν_j} T^{rN_j}/(1 − q^{−ν_j} T^{N_j})),
   
   Z_f(s) = Σ_{i,Q,P′} T^{c_u} |v| ∏_j (factor_j),
   
   a finite explicit sum. Correctness of the output uses only the accepted certificate, never the theorem that guaranteed it. ∎

**Corollary D1 (side kill for MotivicFallout.md).** Rationality of Z_f over F_q((t)) for n ≤ 3 was already a consequence of CJS (2009/2020), via MotivicFallout.md §3's proof with CJS Cor 0.4 over K. MotivicFallout.md Thm 3 is new only for n ≥ 4. PROVED.

**Exchange.**
- For Effectivity.md/RegularityAndMotives.md: this is a second "certificate search, terminating by the release" algorithm (after RegularityAndMotives.md's regularity question). Here the verification side (Lemma D1) is unconditional because k = F_q(t) spreads out over the perfect field F_q. No complexity bound is available.
- For MotivicFallout.md §3's remark on point existence: "f has a zero in O^n" is decidable directly (Cor 3.1). The recurrence N_j is computable, but existence is not read off from it.

---

## Open items left by ModelTheoryRound2.md, ranked

1. **(R4) at non-LFS large fields, char p < p₀(n).** The test case is L = K(z)^h of B-k1. The missing statement is Theorem B(iv) for varieties over fields that are not F-finite: exactly the overview's F-finiteness limit (overview 146-151).
2. **Th_∃(F_p((t))^perf, t).** Equivalent to a computable Frobenius-level bound N(σ) (Prop C2); a defect-theoretic problem (C-k1).
3. **Full theory of A_K.** At least as hard as Th(F_q((t)), t) (A-k1).
4. **Complexity of Thm A2 and Thm D.** Both are pure existence-terminating searches.
