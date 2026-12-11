# Proofs

## 0. Conventions

X = 2^ℕ. Γ = F_∞ is the free group on generators a₁, a₂, …, and w₀ = e, w₁, w₂, … is a fixed enumeration of Γ.

An *action code* c is a sequence ((g_i, h_i))_{i≥1} of codes of Borel functions X → X with g_i ∘ h_i = h_i ∘ g_i = id. Supplying the inverses makes validity a Π¹₁ condition: Borel-function codes form a Π¹₁ set, and the identities are ∀x conditions on values, which are Δ¹₁ in the codes. The code c defines a Borel action of Γ in which a_i acts by g_i, and E_c is its orbit relation. By Feldman–Moore every CBER on X is E_c for some c. For a word w, w·x denotes the action.

We define three sets of codes:
- HYP: the codes c for which E_c is hyperfinite, that is, an increasing union of Borel equivalence relations with finite classes;
- for a Borel probability measure μ, E is *μ-hyperfinite* if there is a μ-conull Borel set A with E|A hyperfinite;
- MHYP: the codes c for which E_c is μ-hyperfinite for every Borel probability measure μ on X.

Standard facts used:
- (DJK) If E ≤_B F and F is hyperfinite, then E is hyperfinite (Dougherty–Jackson–Kechris 1994).
- (Meas) For a Π¹₁ set A ⊆ Z × X, the relation {(z, μ, q) : μ(A_z) > q} is Π¹₁ (the measure quantifier: Kechris 1973; Tanaka). Hence, for Borel sets B_c coded uniformly in a Π¹₁ set of codes, "μ(B_c) > q" is Π¹₁ in (c, μ, q).
- (Reg) For a Borel probability measure ν on 2^ℕ and a Borel set A, and for every δ > 0, there is a clopen C with ν(A Δ C) < δ.

## 1. Saturation

For a code c and a measure μ, put [μ] := Σ_{j≥0} 2^{−j−1} (w_j)_*μ.

**Lemma 1.1.** [μ] is E_c-quasi-invariant, μ ≪ [μ], and E_c is μ-hyperfinite iff it is [μ]-hyperfinite.

*Proof.* We have [μ](A) = 0 iff μ(w^{−1}A) = 0 for every w ∈ Γ. This condition is unchanged when A is replaced by γA, since w^{−1}γ ranges over all of Γ. So [μ] is quasi-invariant. Also μ ≪ [μ], because the term w₀ = e appears with positive weight.

(⇐) A [μ]-conull set is μ-conull.

(⇒) Let A be μ-conull with E|A hyperfinite, and let A* = [A]_E = ⋃_w wA, a Borel invariant set. Its complement is invariant and μ-null, so [μ](X∖A*) = Σ 2^{−j−1} μ(w_j^{−1}(X∖A*)) = 0. The map x ↦ w_{j(x)}·x, with j(x) least such that w_j·x ∈ A, is a Borel reduction of E|A* to E|A. By (DJK), E|A* is hyperfinite. ∎

We also record: if E is ν-hyperfinite with ν quasi-invariant, the witnessing set may be taken invariant. This is the set A* of the proof.

## 2. A countable criterion for ν-hyperfiniteness

*Finite data.* A datum d consists of
- a finite set W_d of words;
- for each w ∈ W_d, a clopen set C_w;
- an integer L ≥ 1.

The partial bijections φ_w = w|C_w : C_w → w·C_w generate a Borel equivalence relation R_d ⊆ E_c, whose classes are countable. Steps from a point y are y ↦ w·y if y ∈ C_w, and y ↦ w^{−1}·y if w^{−1}·y ∈ C_w.

Let D_L be the set of points whose R_d-class has at most L elements. D_L is Borel: it equals the set of x such that the set of points reachable in ≤ L steps equals the set reachable in ≤ L+1 steps and has at most L elements. Both sets are finite lists of Borel functions of x. D_L is R_d-invariant, because a class of size ≤ L is exhausted from any of its points within L steps.

Put F_d := R_d on D_L and equality off D_L. Then F_d is a Borel equivalence relation with classes of size ≤ L, F_d ⊆ E_c, and d ↦ F_d is uniformly Borel in (c, d). Finally put

  B_{n,d} := {x : a_i·x F_d x for all i ≤ n}.

**Lemma 2.1 (criterion).** Let ν be E_c-quasi-invariant. Then E_c is ν-hyperfinite iff

  (∗) for all n, k there is a datum d with ν(B_{n,d}) > 1 − 2^{−k}.

*Proof of (⇐).* For each m choose d_m with ν(B_{m,d_m}) > 1 − 2^{−m}. Put R_m := ⋂_{j≥m} F_{d_j}. This is a Borel equivalence relation, contained in F_{d_m}, hence with finite classes, and increasing in m. Then R := ⋃_m R_m ⊆ E is hyperfinite. Since Σ 2^{−m} < ∞, Borel–Cantelli shows that ν-a.e. x lies in B_{j,d_j} for all large j. For such an x and each i, a_i·x F_{d_j} x for all j ≥ max(i, j₀), so (x, a_i·x) ∈ R. Let N be the null set where this fails for some i, and N* = ⋃_w wN, which is null by quasi-invariance and invariant. For x ∉ N*, every point y of [x]_E lies outside N, so all generator steps y ↦ a_i^{±1}·y within [x]_E are R-steps. (For the inverse step, apply the forward statement to a_i^{−1}·y ∉ N.) Hence [x]_E = [x]_R. So E coincides with the hyperfinite R on the conull invariant set X∖N*. ∎

**Lemma 2.2 (approximation).** Let ν be E_c-quasi-invariant, F ⊆ E_c a Borel equivalence relation with finite classes, n ≥ 1, and G = {x : a_i·x F x for all i ≤ n}. Then for every ε > 0 there is a datum d with ν(B_{n,d}) > ν(G) − ε.

*Proof of (⇒) of Lemma 2.1 from Lemma 2.2.* Let Y be an invariant conull Borel set with E|Y = ⋃_m F_m, where (F_m) is increasing and each F_m is a finite Borel equivalence relation (extend F_m by equality off Y). For x ∈ Y, each a_i·x is F_m-related to x for large m. By monotone convergence there is m with ν{x : a_i·x F_m x for all i ≤ n} > 1 − 2^{−k−1}. Lemma 2.2 with ε = 2^{−k−1} gives (∗). ∎

*Proof of Lemma 2.2.* Write F_m := F and Y := X in the steps below, and put ε′ = ε/2.

1. (Nothing to do: G is given.)
2. For L, M let Y_{L,M} be the set of x whose F-class has ≤ L elements, any two of which are related by a word of length ≤ M. This set is F-invariant and increases to X. Choose L, M with ν(X∖Y_{L,M}) < ε′/2, and write Y′ = Y_{L,M}.
3. Let W be the set of words of length ≤ M and V the set of words of length ≤ 2M. For w ∈ W put A_w = {y ∈ Y′ : w·y F_m y}. Since ν is quasi-invariant, each of the finitely many measures ν∘v^{−1} (v ∈ V) is absolutely continuous with respect to ν. So there is δ > 0 such that ν(S) < δ implies ν(v^{−1}S) < ε′/(2|V|) for all v ∈ V. By (Reg), choose clopen C_w with ν(A_w Δ C_w) < δ/|W|. Put D = ⋃_{w∈W}(A_w Δ C_w), so ν(D) < δ, and Bad = ⋃_{v∈V} v^{−1}D, so ν(Bad) < ε′/2. Let d = (W, (C_w), L).
4. *Claim:* for x ∈ Y′ ∖ Bad, [x]_{R_d} = [x]_{F_m}. Let K = [x]_{F_m}, which lies in Y′ by invariance. Every y ∈ K is v·x with |v| ≤ M, and every w^{−1}·y (w ∈ W) is (w^{−1}v)·x with |w^{−1}v| ≤ 2M. Since x ∉ Bad, none of these points lies in D.
   - A forward step y ↦ w·y is available iff y ∈ C_w, iff y ∈ A_w (as y ∉ D), iff w·y F_m y. So it stays in K.
   - A backward step y ↦ w^{−1}·y is available iff w^{−1}·y ∈ C_w, iff w^{−1}·y ∈ A_w (as w^{−1}·y ∉ D). That forces w^{−1}·y ∈ Y′ and y F_m w^{−1}·y. So it also stays in K.
   - Conversely, any z ∈ K equals w·y for some y ∈ K and |w| ≤ M. Then y ∈ A_w ∖ D ⊆ C_w, so z is one forward step from y.
   
   Hence the R_d-class of x is K, which has ≤ L elements. So x ∈ D_L and [x]_{F_d} = K.
5. Therefore B_{n,d} ⊇ G ∩ (Y′∖Bad), and ν(B_{n,d}) ≥ ν(G) − ε′ > ν(G) − ε. ∎

## 3. Theorem A: MHYP is Π¹₁-complete

*Upper bound.* By Lemmas 1.1 and 2.1,

  c ∈ MHYP ⇔ c valid ∧ ∀μ ∈ P(X) ∀n ∀k ∃d [ Σ_j 2^{−j−1} μ(w_j^{−1}B_{n,d}) > 1 − 2^{−k} ].

The sets w_j^{−1}B_{n,d} are Borel and coded uniformly in (c, j, n, d) on the Π¹₁ set of valid codes. "The series exceeds r" is equivalent to "∃N: the N-th partial sum exceeds r", and each partial-sum inequality is a finite combination of conditions μ(B) > q with rational q (∃ rationals q_j summing appropriately). By (Meas) these are Π¹₁. Number quantifiers and a universal real quantifier over the Polish space P(X) preserve Π¹₁. So MHYP is Π¹₁.

*Lower bound.* Let Y be the free part of the shift of F₂ on (2^ℕ)^{F₂} and μ_Y the product measure restricted to Y (Y is conull). Identify ℕ^ℕ × Y Borel-isomorphically with a Borel subset of X. Transport the construction below and extend by the identity elsewhere. For a tree T on ℕ, let F₂ act on ℕ^ℕ × Y by γ·(a, y) = (a, γy) if a ∈ [T], and trivially otherwise. This yields an action code c_T depending Borel on T (extend F₂ to F_∞ by letting a_i for i ≥ 3 act trivially).
- If T is well-founded, the action is trivial, E_{c_T} is equality, and c_T ∈ HYP ⊆ MHYP.
- If a ∈ [T], the measure δ_a × μ_Y is invariant. On its support E_{c_T} is the orbit relation of a free measure-preserving action of the non-amenable group F₂, which is not hyperfinite with respect to this measure (a hyperfinite p.m.p. relation is amenable, and a free p.m.p. action generating an amenable relation forces the group to be amenable: Zimmer; Connes–Feldman–Weiss). So c_T ∉ MHYP.

So WF ≤_B MHYP, and MHYP is Π¹₁-hard. ∎

The same reduction shows that every set S with HYP ⊆ S ⊆ MHYP is Π¹₁-hard. This recovers the Π¹₁-hardness of HYP.

## 4. Theorem B: structure of MHYP

(i) HYP ⊆ MHYP. Trivial.

(ii) *Downward closed under ≤_B.* Let f be a Borel reduction of E to F with F ∈ MHYP, and let μ be a measure on the domain of E. F is hyperfinite on some f_*μ-conull Borel set B. Then f^{−1}B is μ-conull, and E|f^{−1}B ≤_B F|B. Apply (DJK).

(iii) *Closed under increasing unions.* Let E = E_c = ⋃_m E_m with E_m increasing and each E_m ∈ MHYP. Fix μ, put ν = [μ] (saturation for E), and fix n, k. ν is E-quasi-invariant, hence E_m-quasi-invariant, since [A]_{E_m} ⊆ [A]_E. Because E_m ∈ MHYP, E_m is ν-hyperfinite: E_m = ⋃_l F_l on a ν-conull E_m-invariant set, with F_l increasing and finite (extend F_l by equality elsewhere). Each F_l ⊆ E. For ν-a.e. x and each i ≤ n, a_i·x E_m x for large m, and then a_i·x F_l x for large l. By monotone convergence choose m, l with ν(G) > 1 − 2^{−k−1}, where G = {x : a_i·x F_l x for all i ≤ n}. Lemma 2.2, applied to the finite relation F_l ⊆ E and the E-quasi-invariant ν, gives d with ν(B_{n,d}) > 1 − 2^{−k}. By Lemma 2.1 (⇐), E is ν-hyperfinite, hence μ-hyperfinite by Lemma 1.1. (This is the Borel form of the classical fact that an increasing union of μ-hyperfinite relations is μ-hyperfinite.)

(iv) *Amenable orbit relations.* If a countable amenable group acts Borel, then for every μ the action is nonsingular for [μ]. By Connes–Feldman–Weiss (cited, not opened) the orbit relation is [μ]-amenable, hence [μ]-hyperfinite. So it lies in MHYP.

(v) E_∞ ∉ MHYP, by the lower-bound construction.

## 5. Theorem C: the measure bridge and the missing certificate

Recall (from `HyperfinitenessProblemsInTheProjectiveHierarchy`, Result 3) that a *Π¹₁ certificate* for HYP, meaning a Borel family of Polish spaces W_c with Borel subsets B_c such that E_c is hyperfinite iff B_c = ∅, exists iff HYP is Π¹₁ (FSV Question 0.1).

(a) MHYP has an explicit Π¹₁ certificate. Take W_c = P(X) × ℕ² × (ℕ^ℕ)′, where the last factor carries a witness to the Σ¹₁ failure of the matrix in Theorem A. An *obstruction* is a measure μ, together with n, k, such that no datum d achieves ν(B_{n,d}) > 1 − 2^{−k}. So obstructions to measure-hyperfiniteness are measures.

(b) If HYP = MHYP, then HYP is Π¹₁ (Theorem A), so FSV Question 0.1 has a positive answer. By FSV Theorem 0.3 (opened) the union problem then has a positive answer. Directly, by Theorem B(iii) and (iv), HYP = MHYP also gives positive answers to the union problem and to Weiss's question.

(c) Suppose FSV Problem 5.1 has a positive answer for the family (1) "measure hyperfinite CBERs", that is: if some measure-hyperfinite CBER is not hyperfinite, then HYP is Σ¹₂-complete. Then HYP is Π¹₁ iff HYP = MHYP.
- (⇐) is (b).
- (⇒) If HYP ≠ MHYP, then HYP is Σ¹₂-complete. A Σ¹₂-complete set is not Π¹₁, since Π¹₁ is closed under Borel preimages and boldface Σ¹₂ ⊄ Π¹₁.

(d) *Reading in the hierarchy.* Instances are action codes c. The solution space S(c) is the discrete set of codes of hyperfinite exhaustions of E_c. For each μ, S_μ(c) is the set of exhaustions defined on a μ-conull invariant set, modulo agreement a.e. Restriction gives a map ρ_c : S(c) → ∏_μ S_μ(c). The bare problem is S(c) ≠ ∅. The measure bridge answers instead "S_μ(c) ≠ ∅ for every μ". The statement "ρ is faithful at tier −1", meaning S(c) ≠ ∅ ⇔ ∀μ S_μ(c) ≠ ∅, is exactly HYP = MHYP. The union problem and Weiss's question are this faithfulness restricted to two subclasses of MHYP (Theorem B(iii), (iv)).

## 6. Theorem D: blindness and tiers

(a) *Forgetful.* As an abstract groupoid, the orbit groupoid of E has trivial isotropy, so it is equivalent to the discrete set X/E. Its homotopy type is therefore that of a 0-type with π₀ = X/E. If E is not smooth, Glimm–Effros gives E₀ ⊑_c E, so |X/E| = 𝔠. Hence every non-smooth CBER has the same forgetful n-type for every n. Every forgetful tier-n invariant, for every n ≤ ∞, takes the same value on E₀ and E_∞.

(b) *Measured.* Let E ∈ MHYP and let μ be a measure. Let Y be an invariant [μ]-conull set with E|Y hyperfinite (Lemma 1.1). Every invariant I of measured CBERs that is unchanged by discarding an invariant null set satisfies I(E, μ) = I(E|Y, μ), and the latter is the value on a hyperfinite relation. This covers orbit-equivalence invariants: cost, ℓ²-Betti numbers β_n^{(2)} in every degree, Krieger type, and the von Neumann algebra. So no measured invariant, at any tier or cohomological degree, distinguishes E ∈ MHYP ∖ HYP from a hyperfinite relation. Gaboriau's inequalities (non-hyperfinite if cost > 1 or β_1^{(2)} > 0, for p.m.p. aperiodic relations) prove non-membership in MHYP, never more.

(c) *Category.* Every CBER is hyperfinite on an invariant comeager set for any compatible Polish topology (Hjorth–Kechris, Sullivan–Weiss–Wright; Kechris–Miller Thm 12.1, as cited in FSV §2, opened). So invariants that are unchanged by discarding invariant meager sets are constant on all CBERs.

(d) *Tier versus degree.* Cost and the β_n^{(2)} are invariants of the measured groupoid up to orbit equivalence. That is a structured object which is 0-truncated, since it has trivial isotropy. So they are structured tier-0 invariants. Degree n of β_n^{(2)} is the depth of the resolution (an n-connected simplicial E-complex, Gaboriau) and not a truncation level of the object. This parallels groups: BG is a 1-type, and every β_n^{(2)}(G) is a tier-1 invariant. The suggested placement "cost tier 1, ℓ²-Betti tier ∞" is therefore a CORRECTION target: tier and cohomological degree are independent axes. ∎
