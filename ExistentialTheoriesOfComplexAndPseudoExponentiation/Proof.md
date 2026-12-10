# Proofs

Notation as in the README. G = G_a × G_m; for an integer k×r matrix M, [M](x̄, ȳ) = (Mx̄, ȳ^M). An irreducible W ⊆ G^r is **rotund** if dim [M](W) ≥ rk M for every integer matrix M. K denotes the algebraic closure of Q(t), with Q̄ ⊆ K, and ζ_b = e^{2πi/b} ∈ Q̄ ⊂ C (a fixed compatible system of roots of unity).

## 0. Normal form and two identifications

**Normal form.** Introduce a new variable for every subterm of the form exp(s) and for its argument, and put the quantifier-free matrix in disjunctive normal form; combine inequations Q₁ ≠ 0 ∧ … ∧ Q_l ≠ 0 into Q₁⋯Q_l ≠ 0. Every existential L-sentence is then (computably) equivalent, in every exponential field, to a finite disjunction of sentences

σ: ∃x̄ ∈ F^n [ P₁(x̄, e^{x̄}) = … = P_p(x̄, e^{x̄}) = 0 ∧ Q(x̄, e^{x̄}) ≠ 0 ], with P_j, Q ∈ Z[X̄, Ȳ].

It suffices to treat single σ of this form.

**Identification θ_F.** For F = C_exp put ω = 2πi; for F = B let ω be a generator of ker(B). In both cases ω is transcendental over Q (Lindemann; axiom 2 for B), exp(F) is onto F^×, and exp(ω/b) is a primitive b-th root of unity. There is a field isomorphism θ_F: K → Q(ω)^alg ⊆ F with θ_F(t) = ω and θ_F(ζ_b) = exp(ω/b) for all b. For C, θ is the identity on Q̄ and t ↦ 2πi. For B: take any isomorphism Q̄ → Q̄_B; the compatible systems of primitive roots of unity form a torsor under Gal(Q^ab/Q) ≅ Ẑ^×, so after composing with a Galois automorphism the system (ζ_b) goes to (exp(ω/b)); extend by t ↦ ω (both transcendental) and then to algebraic closures.

**Certificates.** A certificate for σ is a tuple (r, A, q̄, W, g) with A an integer n×r matrix, q̄ ∈ Q^n, W ⊆ G^r irreducible over K, g a polynomial over K, such that, writing π(ā, ȳ) = (Aā + q̄t, ȳ^A · ζ^{q̄}) (where ζ^{q} means ζ_b^a for q = a/b in lowest terms),
(C1) π(W) ⊆ {P₁ = … = P_p = 0}; (C2) g vanishes on W ∩ {Q∘π = 0} but not on W; (C3) W is rotund.
(C1), (C2) are decidable (K is a computable field, elimination is effective); (C3) is Π⁰₁: for each M, dim [M](W) is computable.

**Lemma 0.1 (certificate from a witness, given the Schanuel property).** Let F be C_exp or B and suppose F has the Schanuel property: td(x̄, e^{x̄}) ≥ ldim_Q(x̄) for all tuples. If σ holds in F, then σ has a certificate.

*Proof.* Let x̄ witness σ. Choose ā = (a₁..a_r) whose classes form a Q-basis of (span_Q(x̄) + Qω)/Qω, scaled so that x̄ = Aā + q̄ω with A integral and q̄ rational. Then e^{x̄} = e^{Aā} · e^{q̄ω} = ȳ^A ζ^{q̄} under θ_F, with ȳ = e^ā. Let W = θ_F^{-1}(Loc(ā, e^ā / Q(ω)^alg)). (C1) holds because (ā, e^ā) is generic in W and its image is x̄, e^{x̄}. For (C2) choose g vanishing on the proper closed subset W ∩ {Q∘π = 0} (proper because the generic point maps to Q ≠ 0) but not on W. For (C3) let M have rank k. Since ā is Q-independent over Qω, Mā has Q-dimension k modulo Qω, so ldim_Q(ω, Mā) = k + 1. The Schanuel property for (ω, Mā) gives td(ω, Mā, 1, e^{Mā}) ≥ k + 1, hence td(Mā, e^{Mā} / Q(ω)) ≥ k. And dim [M](W) = td(Mā, e^{Mā} / Q(ω)^alg) because [M](ā, e^ā) = (Mā, e^{Mā}) is generic in [M](W). ∎

**Lemma 0.2 (witness from a certificate, given EAC).** Let F be C_exp or B, and suppose every rotund irreducible variety V over θ_F(K) of the form below has a point (z̄, e^{z̄}). If σ has a certificate, σ holds in F.

*Proof.* Put W'' = {(ā, s, ȳ, u) : (ā, ȳ) ∈ W, u · g(ā, ȳ) = 1} ⊆ G^{r+1}, transported by θ_F. It is closed, and isomorphic to (W ∖ {g = 0}) × G_a, so irreducible. It is rotund: let M = [M₀ | c] have rank k. If c = 0 then [M](W'') = [M₀](W) up to the factor, of dimension ≥ k. If c ≠ 0, row-reduce over Q (this does not change dimensions of images) so that only the last row has nonzero last entry; the first k − 1 rows give an image of dimension ≥ k − 1 by rotundity of W, and the last additive coordinate contains the free summand s, so it adds one dimension. A point (ā, s, e^ā, e^s) ∈ W'' gives (ā, e^ā) ∈ W with g ≠ 0, so Q(π(ā, e^ā)) ≠ 0 and π(ā, e^ā) = (x̄, e^{x̄}) with x̄ = Aā + q̄ω, because e^{q̄ω} = θ_F(ζ^{q̄}). So x̄ witnesses σ. ∎

## 1. Theorem 1: ∃Th(C_exp) ∈ Σ⁰₂

Σ⁰₁-hardness: x ∈ Q ⇔ ∃w,v (e^w = 1 ∧ wv = 1 ∧ e^{xw} = 1) (Kirby) and x ∈ Z ⇔ x ∈ Q ∧ ∃t,y (e^t = 2 ∧ y = e^{xt} ∧ y ∈ Q) (Laczkovich; checked in e28eb63, Prop 1). Both are existential and parameter-free, so H10(Z) ≤_m ∃Th(C_exp).

For the upper bound, fix σ as in §0. Adding a variable u with uQ − 1 = 0, σ is true iff the entire map H: C^N → C^{p+1}, N = n + 1, H = (P_j(x̄, e^{x̄}), uQ(x̄, e^{x̄}) − 1), has a zero. H is computable: its values and derivatives at Gaussian-rational points are computable to any precision, and on every polydisc of rational radius it has explicit bounds (|e^z| ≤ e^{|z|}), hence an explicit modulus of continuity. Consequently, for a compact set S given by rational data and a computable map f of this kind, "min_S |f| > 0" is Σ⁰₁ (search for ε and a finite grid with a Lipschitz bound).

**Lemma 1.1 (slicing).** If Z = H^{-1}(0) ≠ ∅, there are m ≤ N, an injective affine map φ: C^m → C^N with Gaussian-rational coefficients, and q ∈ C^m that is an isolated zero of G = H∘φ.

*Proof.* The regular locus of the analytic set Z is dense in Z. Pick a regular point p where Z is a complex submanifold M of dimension d, and a neighbourhood U of p with Z ∩ U = M ∩ U. If d = 0, take φ = id. Otherwise choose a Gaussian-rational d×N matrix B with B|_{T_pM} bijective onto C^d (an open nonempty condition). By the inverse function theorem B|_M is a biholomorphism from a neighbourhood of p in M onto a neighbourhood of Bp; choose Gaussian-rational c in it, close enough that the unique point q' ∈ M near p with Bq' = c lies in U. Then q' is an isolated point of Z ∩ {Bz = c}. Parametrize {Bz = c} by a Gaussian-rational affine bijection φ: C^{N−d} → {Bz = c}, and let q = φ^{-1}(q'). ∎

**Lemma 1.2 (squaring the system).** In the situation of Lemma 1.1, G has p + 1 ≥ m coordinates and there is a Gaussian-rational m×(p+1) matrix Λ such that q is an isolated zero of f = ΛG: C^m → C^m.

*Proof.* Let O = O_{C^m,q}, a regular local ring of dimension m with maximal ideal 𝔪 and residue field C, and I = (G₁, …, G_{p+1})O. By the Rückert Nullstellensatz, I is 𝔪-primary because q is isolated; in particular p + 1 ≥ m by Krull's height theorem. Build f₁, …, f_m inductively. Given f₁..f_j with j < m and dim O/(f₁..f_j) = m − j, every minimal prime P over (f₁..f_j) has dim O/P ≥ m − j ≥ 1 (Krull), so P ≠ 𝔪 and I ⊄ P. The set {λ ∈ C^{p+1} : Σ λ_k G_k ∈ P} is therefore a proper C-linear subspace. There are finitely many such P, and a finite union of proper subspaces does not contain the Zariski-dense set Q(i)^{p+1}; pick a Gaussian-rational λ outside all of them and set f_{j+1} = Σ λ_k G_k. Since f_{j+1} lies in no minimal prime, dim O/(f₁..f_{j+1}) = m − j − 1. At j = m the ideal (f₁..f_m) is 𝔪-primary, so q is an isolated zero of f. ∎

**Lemma 1.3 (logarithmic residues).** Let D ⊂ C^m be a closed ball with Gaussian-rational centre and rational radius, and f holomorphic near D with f ≠ 0 on ∂D. Then f has finitely many zeros ζ₁..ζ_s in D, with multiplicities μ_i ≥ 1, and for every h holomorphic near D,

S_f(h) := Σ_i μ_i h(ζ_i) = ∫_{∂D} h · ω(f), ω(f) = ((m−1)!/(2πi)^m) |f|^{−2m} Σ_k (−1)^{k−1} f̄_k df̄₁∧…∧(df̄_k omitted)∧…∧df̄_m ∧ df₁∧…∧df_m

(the multidimensional logarithmic residue formula; Aizenberg–Yuzhakov). If f, h are computable as above and a rational ε > 0 with |f| > ε on ∂D is given, S_f(h) is a computable complex number, uniformly in the data. In particular μ = S_f(1) is computable. ∎

**Certificate and complexity.** σ is true iff there exist (m, φ, Λ, D, ε) such that

(a) |f| > ε on ∂D, where f = Λ(H∘φ) [Σ⁰₁, witnessed by a finite grid computation];
(b) μ := S_f(1) ≥ 1 [computable from (a)'s data];
(c) S_f((H∘φ)_k^r) = 0 for every k ≤ p + 1 and every r = 1, …, μ [a finite conjunction of equalities of computable reals: Π⁰₁].

*Soundness.* By (a), (b), f has μ ≥ 1 zeros in D counted with multiplicity. Fix k and let w₁..w_μ be the values (H∘φ)_k(ζ_i), each repeated μ_i times. By (c) all power sums p_r(w) for r ≤ μ vanish; by Newton's identities all elementary symmetric functions vanish, so every w_i = 0. Hence H(φ(ζ₁)) = 0 and σ is true.

*Completeness.* If σ is true, Lemmas 1.1 and 1.2 give φ, Λ and an isolated zero q of f; choose D a small ball around q containing no other zero of f in its closure, and ε below min_{∂D} |f|. Then the only zero of f in D is q, H(φ(q)) = 0, so every term in (c) vanishes.

So "σ true" has the form ∃ (Σ⁰₁ ∧ decidable-given-the-Σ⁰₁-witness ∧ Π⁰₁), which is Σ⁰₂. ∎

## 2. Theorem 2: ∃Th(B) ∈ Σ⁰₂, unconditionally

B satisfies Zilber's axioms 1–5 by construction; in particular it has standard kernel and the full Schanuel property (axiom 3). B belongs to the class ECF of Kirby–Zilber (axioms 2a–2c hold since the kernel is standard; SPOK follows from the Schanuel property), so B ⊨ EAC for all rotund varieties by Kirby–Zilber Lemma 5.5 ("if F ∈ ECF then F ⊨ EAC"), which does not assume CIT. Lemma 0.1 and Lemma 0.2 give: σ ∈ ∃Th(B) ⇔ σ has a certificate. The certificate condition is (decidable ∧ Π⁰₁), so ∃Th(B) ∈ Σ⁰₂. Σ⁰₁-hardness is Prop 1 of e28eb63 (B has standard kernel and surjective exp). ∎

**Correction to e28eb63.** Its Theorem 4 ("Σ₂ upper bound: PROVED from the announced CIT + Kirby–Zilber Thm 1.5") is true without CIT: the direction (⇐) only needs EAC in B, which holds by construction. Theorem 3 of that package (T_B ≡_T 0^(ω)) does use CIT and remains conditional.

## 3. Theorem 3

**Lemma 3.0.** For C_exp the following are equivalent: (i) SC; (ii) the Schanuel property td(x̄, e^{x̄}) ≥ ldim_Q(x̄); (iii) SPOK: td(x̄, e^{x̄} / Q(2πi)) ≥ ldim_Q(x̄ / Q·2πi).

*Proof.* (i) ⇔ (ii): for a Q-basis b̄ of span(x̄), Q(x̄, e^{x̄})^alg = Q(b̄, e^{b̄})^alg, so both sides depend only on the span. (ii) ⇒ (iii): apply (ii) to (2πi, x̄') with x̄' a basis of span(x̄) modulo Q·2πi and subtract 1 (e^{2πi} = 1). (iii) ⇒ (i): let x̄ be Q-independent. If 2πi ∉ span(x̄), td(x̄, e^{x̄}) ≥ td(x̄, e^{x̄}/Q(2πi)) ≥ n. Otherwise take x₁ = 2πi; then td(x̄, e^{x̄}) = 1 + td(x₂..x_n, e^{x₂..x_n} / Q(2πi)) ≥ 1 + (n − 1), using that π is transcendental. ∎

**(a) SC ⇒ ∃Th(C_exp) ⊆ ∃Th(B).** By Lemma 3.0, C_exp has the Schanuel property, so a true σ has a certificate (Lemma 0.1 with F = C_exp). By Lemma 0.2 with F = B (B ⊨ EAC, §2), σ holds in B. ∎

**(b) EAC ⇒ ∃Th(B) ⊆ ∃Th(C_exp).** A sentence true in B has a certificate (Lemma 0.1, F = B). EAC for C_exp in the form "every rotund irreducible V has an exponential point" is equivalent to the free-rotund form of the conjecture by Kirby–Zilber Lemma 5.5 (C has infinite transcendence degree). Lemma 0.2 with F = C_exp finishes. ∎

**(c) Unconditional transfer.** Suppose σ has a certificate whose W has dominant projection to G_a^r. Then W'' (Lemma 0.2) has projection pr(W) × C to C^{r+1}, which is dominant. By Brownawell–Masser (2017, Prop. 2; reproved as Thm 1.5 of Aslanyan–Kirby–Mantova, arXiv 2105.12679), every algebraic subvariety of C^{r+1} × (C^×)^{r+1} with dominant projection to C^{r+1} contains a point (z̄, e^{z̄}). Lemma 0.2's last paragraph gives a witness in C_exp. ∎

**(d) Under CIT: SC ⇔ ∃Th(C_exp) ⊆ ∃Th(B).** (⇒) is (a). For (⇐), suppose SC fails. By Lemma 3.0, SPOK fails in C_exp. By Kirby–Zilber Lemma 2.1 (proved by induction on n) there is x̄ ∈ C^n with td(x̄, e^{x̄} / Q(2πi)) < n and e^{x̄} in no proper algebraic subgroup of G_m^n. Let V = Loc((x̄, e^{x̄}) / Q(2πi)); write V = V_w at w = 2πi for a family (V_w) defined over Q, and W_w = pr(V_w) ⊆ G_m^n. Then dim V_{2πi} < n, (x̄, e^{x̄}) is generic in V_{2πi}, so it lies in V_{2πi}^{gf} (the union of fibres of generic dimension of pr), and e^{x̄} ∉ W_{2πi}^{atyp} (atypical components for a proper subgroup H lie in H; H = G_m^n gives no atypical component).

Now use CIT in the form of Kirby–Zilber Conjecture 1.2 (for irreducible W ⊆ G_m^n over C, W^{atyp} is Zariski closed). This is what the announced Zilber–Pink statement gives for tori (derivation from the optimal-subvariety form in e28eb63 §0, over C). Then W_{2πi}^{atyp} is Zariski closed. It is invariant under Aut(C/Q(2πi)) (automorphisms preserve algebraic subgroups and dimensions), hence defined over Q(2πi): there are polynomials A_l(ȳ, w) over Q with W_{2πi}^{atyp} = {A_l(ȳ, 2πi) = 0 ∀l}. Similarly V_w^{gf} and the condition dim V_w < n are constructible over Q(w) by the fibre dimension theorem; fix quantifier-free field formulas γ(v̄, w), δ(w) defining them at w = 2πi. For any transcendental w' ∈ C there is a field automorphism τ of C with τ(2πi) = w', fixing Q; τ maps V_{2πi}, W_{2πi}, its atypical set, and the generic-fibre set to the corresponding objects at w'. So the same formulas define them at every transcendental w'. Since B ≅ C as fields (algebraically closed, characteristic 0, cardinality continuum), the same holds in B for every transcendental w' ∈ B.

Let τ_V be the existential L-sentence

∃w ∃v ∃x̄ [ e^w = 1 ∧ wv = 1 ∧ δ(w) ∧ γ((x̄, e^{x̄}), w) ∧ ¬∧_l A_l(e^{x̄}, w) = 0 ].

In C_exp, τ_V holds with w = 2πi and the x̄ above. In B, any w with e^w = 1, w ≠ 0 lies in ker(B) and is transcendental; τ_V would give x̄ with dim V_w < n, (x̄, e^{x̄}) ∈ V_w^{gf} and e^{x̄} ∉ pr(V_w)^{atyp}, where V_w is defined over Q(ker(B)). This contradicts the SPOK scheme, which B satisfies by Kirby–Zilber Prop 2.2 (B has SPOK). So τ_V ∈ ∃Th(C_exp) ∖ ∃Th(B). ∎

**Where CIT is used.** Only to make "e^{x̄} ∉ W^{atyp}" quantifier-free. Without CIT, W^{atyp} is a countable union of constructible sets, its complement is not existentially definable, and Kirby–Zilber Thm 1.4 shows the SPOK scheme is then not first-order at all.

## 4. Theorem 4

Under CIT, Kirby–Zilber Thm 1.5 gives, for C_exp (which satisfies axioms 1, 2a–2c, and satisfies axiom 3 iff SC holds, Lemma 3.0): SEAC ⇔ EAC. Zilber's conjecture C_exp ≅ B is equivalent to SC + SEAC (Zilber 2005; the countable closure property holds in C_exp, and Bays–Kirby 1512.04262 remove the remaining technical hypothesis). Hence C_exp ≅ B ⇔ SC ∧ EAC, and then ∃Th(C_exp) = ∃Th(B) trivially (or by Thm 3(a)(b)). ∎
