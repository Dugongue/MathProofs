# Root degree versus Hilbert's tenth problem: which pairs occur

Status: written proof, not independently audited. Informal mathematics.

## 0. Conventions

For a field K, H10(K) is the set of finite systems of polynomial equations with integer coefficients (no parameters) that have a solution in K. Root(K) ⊆ Z[x] is the set of one-variable polynomials with a root in K, Root_{≤B}(K) its part of degree ≤ B. K_0 is the relative algebraic closure of the prime field in K, so Root(K) = Root(K_0). H10_{v,d}(K) is the fragment of systems in ≤ v unknowns of degree ≤ d.

A degree e is *c.e. in and above* d (CEA(d)) if e contains a set A with D ≤_T A and A c.e. in D for some (any) D ∈ d.

Inputs from earlier packages that we use:

- (E1) For algebraic K: Root(K) ≤_1 H10(K) ≤_e Root(K), uniformly (AlgebraicFieldsHilbertTenthSpectrum, Result 1). Hence deg H10(K) is CEA(deg Root(K)).
- (E2) Algebraic parameters can be removed: for a ∈ K algebraic over the prime field, Th∃(K, a) ≤_m Th∃(K) (HilbertTenthResidueCores, item 1).
- (E3) PSC transfer: for a PRC field K (orderings only), H10(K) ≡_tt LData(K), where LData(K) consists of Root(K) together with the sentences "there are k distinct roots α of f such that each g_j(α) is positive in every ordering of K"; positivity in every ordering of a PRC field is expressed by Pos(a): a ≠ 0 ∧ ∃x_1 x_2 (a = x_1² + x_2²) (TameFieldsHilbertTenthTransfer, Theorem 4 and Lemma B; the quadric x_1² + x_2² = a, a ≠ 0, is smooth and geometrically integral and has real points exactly where a > 0).

Literature inputs: Pop (Q^tr is PRC); Prestel, *Pseudo real closed fields*, LNM 872 (1981), Thm 3.1 (algebraic extensions of PRC fields are PRC), both as quoted in Fried–Haran–Völklein, *The absolute Galois group of the totally real numbers* (C. R. Acad. Sci. 1993); Artin–Schreier (orderings of an algebraic field correspond to conjugacy classes of involutions of its absolute Galois group); Hilbert's irreducibility theorem in the forms of Fried–Jarden, *Field Arithmetic*, Cor. 12.2.3 (Hilbert sets of a finite extension contain Hilbert sets of the base) and Geyer's density of Hilbert sets in finitely many completions.

## 1. The interval law holds exactly for fields finitely generated over their algebraic part

**Theorem 1.1 (PROVED).** Let K be finitely generated as a field over K_0 (any transcendence degree, characteristic 0). Then Root(K) ≤_1 H10(K) ≤_e Root(K). In particular deg H10(K) is CEA(deg Root(K)).

*Proof.* Root ≤_1 H10 is trivial. Write K = K_0(V_0) with V_0 an affine variety defined over a number field M ⊆ K_0, given by a prime ideal 𝔭_M ⊆ M[z̄]; since K/K_0 is regular, 𝔭 = 𝔭_M K_0[z̄] is prime. Fix a Gröbner basis of 𝔭_M. A system S(ȳ) = 0 has a K-point iff there are a degree bound b and polynomials h_i, g_i ∈ K_0[z̄] of degree ≤ b (coefficient tuple c) such that the normal form of g_i is nonzero and the normal form of the numerator of S(h/g) is zero. For fixed b the normal forms are polynomials in c with coefficients in M; "nonzero" is ∃u (u·coefficient = 1). So S ∈ H10(K) iff for some b an existential sentence over (K_0, ā) holds (ā the generators of M). This is an enumeration reduction H10(K) ≤_e Th∃(K_0, ā) ≤_m H10(K_0) (E2), and H10(K_0) ≤_e Root(K_0) = Root(K) (E1). ∎

So any failure of the interval law needs a field that is not finitely generated over its algebraic part. Transcendence degree 1 is enough:

**Theorem 1.2 (PROVED; tr.deg 1 breaks the law).** Fix a prime r and primes p_1 < p_2 < … with p_n ≡ 1 mod 4, (r/p_n) = −1, and (p_n/p_m) = 1 for all n ≠ m (choose inductively by Dirichlet and the Chinese remainder theorem; by reciprocity (p_n/p_m) = (p_m/p_n)). For X ⊆ N put

  K_X = Q(t)( √(r t² + p_n) : n ∈ X ).

Then K_X has transcendence degree 1, (K_X)_0 = Q, so Root(K_X) = Root(Q) is computable, and

  n ∈ X ⟺ K_X ⊨ ∃x ∃y  y² = r x² + p_n.

Hence X ≤_1 H10_{2,2}(K_X), and H10(K_X) ≡_e X.

*Proof.* Let C_n be the conic y² = r x² + p_n, with Brauer class α_n = (r, p_n) ∈ Br(Q). It is ramified at p_n because (r/p_n) = −1, and unramified at ∞. So every nonempty sum of the α_n is ramified at some p_n; the α_n are independent and C_n(Q) = ∅.

Regularity. The polynomials r t² + p_n are squarefree, pairwise coprime and non-squares in Q̄[t]. Therefore Q̄(t)(√(rt²+p_n) : n ∈ F) has degree 2^{|F|} over Q̄(t), and Q is algebraically closed in K_X.

(⇐) If n ∈ X, then (t, √(rt²+p_n)) is a point.

(⇒) Let m ∉ X and suppose C_m has a K_X-point. It lies in Q(C_F) := Q(t)(√(rt²+p_n) : n ∈ F) for a finite F ⊆ X, so α_m dies in Br(Q(C_F)). Let C_F also denote the smooth projective curve with this function field. Take the closed point P of C_F over t_0 = p_m. The fibre is étale there: the values r p_m² + p_n are nonzero and distinct. Its residue field is κ(P) ⊆ Q(√(r p_m² + p_n) : n ∈ F). Each r p_m² + p_n ≡ p_n mod p_m is a p_m-adic unit and a square mod p_m, since (p_n/p_m) = 1. So all these square roots lie in Q_{p_m}, and κ(P) has a place of local degree 1 over p_m. At that place α_m keeps local invariant 1/2. By purity (Br of the regular local ring O_{C_F,P} injects into Br Q(C_F)) and specialisation, α_m ⊗ κ(P) = 0, a contradiction. So C_m has no K_X-point.

Upper bound. A system has a K_X-point iff it has one over Q(C_F) for some finite F ⊆ X. The latter relation is c.e. uniformly in F, because Q(C_F) is a computable field. So H10(K_X) ≤_e X. The lower bound is the displayed equivalence. ∎

**Corollary 1.3.** At transcendence degree 1, with Root computable, H10 takes every enumeration degree, including non-total ones and sets that are not c.e. So the interval law fails at the lowest possible transcendence degree, and Theorem 1.1 is the exact boundary: finitely generated over K_0 versus not.

**Theorem 1.4 (every Turing pair d ≤ e for non-algebraic fields; PROVED, sketch).** For all Turing degrees d ≤ e there is a countable PRC field K of characteristic 0 with deg Root(K) = d and deg H10(K) = e.

*Proof sketch.* Take D ∈ d and C ∈ e with D ≤_T C. Let E_D = Q(√p : p prime)(ρ_m : m ∈ D), where ρ_m is the real root of x^{u_m} − 2 and the u_m are distinct odd primes. E_D is formally real; each ordering of Q(√p : p) extends uniquely, because x^{u} − 2 has one real root. Its root set is ≡_T D, by the argument of Section 2, step (R), with Q^tr replaced by the formally real E_∅.

Apply TameFieldsHilbertTenthTransfer Lemma D with the two orderings ξ_∅ and ξ_C, as in that package's Theorem 5. This gives a PRC field K regular over E_D whose orderings restrict to exactly {ξ_∅, ξ_C}. Then C ≤_m H10(K) via p ↦ "∃α (α² = p ∧ Pos(α))", and Root(K) = Root(E_D) ≤ H10(K). Conversely LData(K) is computable from D ⊕ C, so H10(K) ≡_T D ⊕ C ≡_T C by (E3). ∎

Together: for non-algebraic fields the only constraint is Root(K) ≤_1 H10(K). For fields finitely generated over K_0 the CEA constraint holds.

## 2. Algebraic fields: the whole CEA interval is realised

By (E1), for algebraic K the pair (deg Root, deg H10) is always (d, e) with e CEA(d). The bottom e = d is realised by PAC fields in every degree (AlgebraicFieldsHilbertTenthSpectrum, Result 4). The top (0, 0′) was known only assuming Bhargava–Burungale (arXiv 2611.16130), via Q. Strictly intermediate pairs were open, even for computable Root.

**Theorem 2.1 (PROVED).** For every c.e. set A there is a computable algebraic PRC field K_A ⊇ Q^tr such that:

1. Root(K_A) is decidable;
2. n ∈ A ⟺ K_A ⊨ ∃y ∃x_1 ∃x_2 (y² = p_n ∧ y = x_1² + x_2²), where p_n is the n-th prime; hence A ≤_1 H10_{3,2}(K_A) (one equation (x_1² + x_2²)² = p_n also works, so A ≤_1 H10_{2,4}(K_A));
3. H10(K_A) ≡_T A.

**Corollary 2.2.** Every c.e. degree is deg H10 of a computable algebraic field with decidable root set. With A the halting set, K_A is a computable algebraic field with decidable Root and 1-complete H10, whose fragment H10_{3,2} is already 1-complete. This needs no hypothesis; previously the only algebraic example of the top of the interval at degree 0 was Q, assuming Bhargava–Burungale.

**Theorem 2.3 (PROVED; full interval).** For every Turing degree d and every degree e that is CEA(d) there is an algebraic PRC field K with deg Root(K) = d and deg H10(K) = e. Consequently the set of pairs (deg Root(K), deg H10(K)), K algebraic over Q, is exactly {(d, e) : e CEA(d)}.

The mechanism is not the root data and not arithmetic: it is the set of orderings. The construction hides, inside polynomials of ever larger degree, the information which orderings survive. The root set stays computable while the existential sentences "√p_n is totally positive" carry A.

### 2.1 Facts about Q^tr

Let Q^tr be the field of totally real algebraic numbers, and fix a real square root r_n of p_n in Q^tr. Gal(Q̄/Q^tr) is the closed normal subgroup generated by the complex conjugations (the fixed field of all of them is Q^tr). Q^tr is Galois over Q and PRC (Pop). Orderings of an algebraic field F correspond to Gal(Q̄/F)-conjugacy classes of involutions in Gal(Q̄/F), equivalently to real embeddings of F up to that action.

**Lemma 2.4 (membership in Q^tr·M is decidable).** For a number field M and algebraic α, "α ∈ Q^tr·M" is decidable, uniformly.

*Proof.* Let N be the Galois closure of M(α). Gal(Q̄/Q^tr M) = Gal(Q̄/Q^tr) ∩ Gal(Q̄/M), and restriction to N commutes with this intersection, because Gal(Q̄/Q^tr) is normal. If a|N = b|N with a ∈ Gal(Q̄/Q^tr) and b ∈ Gal(Q̄/M), then a fixes M, since M ⊆ N. The restriction of Gal(Q̄/Q^tr) to N is the normal subgroup C generated by the complex conjugations of N, which is computable. So α ∈ Q^tr M iff every element of C ∩ Gal(N/M) fixes α. ∎

Hence Root(Q^tr M) is decidable, uniformly in M.

### 2.2 Killer polynomials

**Lemma 2.5.** Let E be a number field containing r_n, G ⊇ E a finite Galois extension of Q, and q a prime with q > [G : Q]. One can compute g ∈ E[x] of degree 2q such that:

(a) Gal(g/G) ≅ S_{2q};
(b) for every real place v of E, g^v has a real root iff v(r_n) > 0, and if it has one it also has non-real roots.

*Proof.* Consider h_s = x^{2q} + s x − r_n. As s varies, x ↦ (r_n − x^{2q})/x is a degree-2q cover of P^1 that is totally ramified to order 2q − 1 over ∞ and has simple branching elsewhere for generic r_n. So its monodromy group contains a (2q−1)-cycle and a transposition. It is therefore S_{2q}, and Gal(h_s/G(s)) = S_{2q}. By Hilbert irreducibility the specialisations s ∈ Q keeping S_{2q} over G form a set that contains a Hilbert set of Q, which is dense in R. At s = 0, under v: if v(r_n) < 0, then x^{2q} − v(r_n) > 0 on R; if v(r_n) > 0 it has exactly two real roots and 2q − 2 non-real ones. Both properties are open in s, uniformly over the finitely many real places, so a small rational s in the Hilbert set works. Galois groups over number fields are computable, so the search terminates. ∎

**Lemma 2.6 (killers add no small elements).** Let F ⊆ Q^tr·G be any field containing E, with E, G, q, g as in Lemma 2.5, and let β be a root of g. Then Gal(g/F) ⊇ A_{2q}, F(β)/F has degree 2q and no intermediate field, and every α ∈ F(β) of degree < 2q over Q lies in F.

*Proof.* Let N_g be the splitting field of g over E. By (a), N_g ∩ G = E. Let Ñ = Q^tr·G, which is Galois over Q and contains F. The field N_g ∩ Ñ is Galois over E, so it is E, E(√disc g) or N_g, the normal subgroups of S_{2q} being 1, A_{2q} and S_{2q}.

We exclude N_g ⊆ Ñ. Take a real place v of E with v(r_n) > 0; it exists, since E ⊆ Q^tr(…) is generated by r_n and fields with real places. The complex conjugations of N_g G lying over v form one conjugacy class of Gal(N_g G/E) = S_{2q} × Gal(G/E), namely the product of a class of involutions of S_{2q} (g has non-real roots, so these involutions are nontrivial and their class has more than one element) and a class in Gal(G/E). Pick c = (c_N, τ) and c′ = (c′_N, τ) with c_N ≠ c′_N in that class. Both lie in the image of Gal(Q̄/Q^tr), so c c′ lies in the image of Gal(Q̄/Ñ). It is trivial on G and equals c_N c′_N ≠ 1 on N_g. So N_g ⊄ Ñ.

Hence Gal(N_g Ñ/Ñ) ⊇ A_{2q}, and since F ⊆ Ñ, also Gal(g/F) ⊇ A_{2q}, which acts primitively on the 2q roots. So F(β)/F has no intermediate field. If α ∈ F(β) has degree < 2q over Q, then [F(α) : F] < 2q, which forces F(α) = F. ∎

### 2.3 Construction of K_A (oracle-free case)

Enumerate A = ∪_s A_s, with at most one new element per stage. Put F_0 = Q^tr, M_0 = Q, and let G_0 be the Galois closure of Q.

Stage s ≥ 1. If no element enters A at stage s, set F_s = F_{s−1}, M_s = M_{s−1} and G_s = G_{s−1}. If n enters, let E_s = M_{s−1}(r_n) and G = the Galois closure of E_s G_{s−1}. Choose a prime q_s > max([G : Q], 2q_{s−1}) and g_s by Lemma 2.5. Let β_s be a root of g_s, and set M_s = E_s(β_s), F_s = F_{s−1}(β_s) = Q^tr M_s, and G_s = the Galois closure of M_s. Finally K_A = ∪_s F_s.

(R) Root(K_A) is decidable, and K_A is a computable field. Given α of degree D over Q, run the construction to a stage s* after which every new q_s has 2q_s > D; the q_s increase, so s* is found. By Lemma 2.6, applied at every later adjunction (each later F_{s−1} ⊆ Q^tr G_{s−1}), α ∈ K_A iff α ∈ F_{s*} = Q^tr M_{s*}. That is decidable by Lemma 2.4.

(P) K_A is PRC, as an algebraic extension of the PRC field Q^tr (Prestel).

(O) Orderings. An ordering of F_{s−1} extends to F_s = F_{s−1}(β_s) iff g_s has a root in the real closure, iff the induced real place v of E_s has v(r_{n_s}) > 0 (Lemma 2.5(b)). By compactness the orderings of K_A are exactly those orderings of Q^tr (extended through the chain) in which r_n > 0 for every n ∈ A. Orderings of Q^tr realise every sign vector on (r_n)_n: any real embedding of the multiquadratic field Q(r_n : n) extends, through a complex conjugation, to Q^tr. So for m ∉ A both signs of r_m occur among the orderings of K_A, while for n ∈ A only r_n > 0 occurs.

(L) Lower bound. In a PRC field, y = x_1² + x_2² with y ≠ 0 holds for some x_i iff y is positive in every ordering (E3). If n ∈ A, y = r_n satisfies y² = p_n and is totally positive. If n ∉ A, neither root ±r_n of p_n is totally positive, by (O). So item 2 holds.

(U) Upper bound H10(K_A) ≤_T A. By (E3) it suffices to compute LData(K_A) from A. LData needs, for a finite subfield M ⊆ K_A (found through Root) and a real place w of M, whether w extends to an ordering of K_A. Pick s_0 with M ⊆ F_{s_0}, and N_0 such that p_n is unramified in M_{s_0} M for n > N_0. Then w extends iff some real embedding ι of the number field M_{s_0} M (r_n : n ≤ N_0) restricts to w and has ι(r_n) > 0 for all n ∈ A with n ≤ N_0.

Proof of this equivalence. Every real embedding of a number field extends to Q^tr times that field, since complex conjugation fixes Q^tr. For n > N_0 the field Q(r_n : n ∈ S) is linearly disjoint from M_{s_0} M (r_n : n ≤ N_0), so the signs of those r_n can be chosen freely, positive. The killers of stages ≤ s_0 are satisfied by any embedding of M_{s_0} (their roots exist). Those of later stages ask only r_{n_s} > 0, with n_s ∈ A. Compactness finishes.

This is a finite search using A ∩ [0, N_0], so LData(K_A) ≤_T A and H10(K_A) ≤_T A. Together with (L), H10(K_A) ≡_T A. ∎ (Theorem 2.1)

### 2.4 Relativisation: proof of Theorem 2.3

Let D ∈ d and let A ∈ e be c.e. in D with D ≤_T A. Choose odd primes u_m with u_m ∤ u_k − 1 for m ≠ k (as in GaloisSourcesOfUndecidability, Construction 2.2). Let ρ_m be the real root of x^{u_m} − 2, and run the construction of 2.3 relative to D over the base Q^tr(ρ_m : m ∈ D), enumerating A relative to D. Only two places need comment.

- Adjoining ρ_u to any field F gives degree 1 or u (Capelli; u prime), so it adds no new element of degree < u. Lemma 2.6 holds with Ñ = Q^tr·G·R̃, where R̃ = Q(ζ_u, ρ_u : u used) is solvable. A_{2q} cannot be a composition factor of Gal(G R̃/E) when q > [G : Q], so again N_g ∩ G R̃ ⊆ E(√disc). Then take c′_N = σ c_N σ^{−1} with σ ∈ A_{2q}, so that c and c′ lie in the fibre product.
- x^{u_m} − 2 has a root in K iff m ∈ D. (⇐) is clear. (⇒) If m ∉ D, any root lies in Q^tr·M for a number field M built from radicals of degrees u_k ≠ u_m and killers of degree 2q > u_m. For R_m = Q(ζ_{u_m}, ρ_{u_m}), with Galois group Z/u_m ⋊ (Z/u_m)^×, choose complex conjugations c = ((0, −1), τ) and c′ = ((1, −1), τ). They agree on R_m ∩ M̃ ⊆ Q(ζ_{u_m}), which holds by the choice of the u_m and the degrees. Their product fixes Q^tr M and moves every root of x^{u_m} − 2.

Then Root(K) ≡_T D: membership is decided as in (R), with oracle D for the radicals of degree below the bound. Also H10(K) ≡_T D ⊕ A ≡_T A: (L) and Root ≤_1 H10 give the lower bound, and (U) relative to D gives the upper bound. ∎

### 2.5 Remarks

- The fields K_A are PRC, algebraic, and (for d = 0) computable with decidable root set. Their H10 has an *ordering source*. By Lemma B of (E3) the information sits in which elements are totally positive. Over the fields of Theorem 2.1, H10 is universally uniform (a fixed template with parameter p_n), unlike the PAC fields of GaloisSourcesOfUndecidability, where every fragment is decidable.
- Theorem 2.1 answers question 1 of AlgebraicFieldsHilbertTenthSpectrum ("which pairs occur strictly between bottom and top; open even for computable Root with c.e. degree strictly between 0 and 0′").

## 3. Going up and going down: the opposite extremes

**Theorem 3.1 (PROVED; KILLS the seed "decidable H10, every proper finite extension undecidable").** Let K be any field that is not algebraically closed and has decidable H10. Then K has a proper finite extension with decidable H10. More precisely:

- if K_0 is not algebraically closed, then for every α algebraic over the prime field with α ∉ K, H10(K(α)) ≤_m H10(K);
- if K_0 is algebraically closed (K ⊇ Q̄, resp. F̄_p), then H10(L) = H10(K_0) is decidable for every field L ⊇ K.

*Proof.* First case: by Weil restriction, systems over K(α) are systems over K with the coefficients of the minimal polynomial of α over K as parameters. These coefficients lie in K_0, so they are algebraic over the prime field and can be removed (E2). Second case: an algebraically closed field is existentially closed in every extension field (Nullstellensatz), so H10(L) = H10(K_0), which is decidable (quantifier elimination). ∎

**Proposition 3.2 (PROVED; adjoining one element).** (a) If α is a root of a monic f ∈ Z[x] that is irreducible over Frac(R), and R is a domain, then R[α] ≅ R[x]/(f), and H10(R[α]) ≤_m H10(R). The multiplication table has integer entries, so no parameters arise. So adjoining an integral algebraic element never creates undecidability, in any fragment.
(b) Without integrality it can. Let P = Q^tr(√−1). P is PAC (Pop) with decidable root set, so H10(P) is decidable. Let K = P(ℓ_x^{1/3} : x ∈ A) for primes ℓ_x and A the halting set, as in BoundedGaloisDataGovernFixedShapeHilbertTenth, Theorem 4.3. Put R = P + t·K[t]. The evaluation t ↦ 0 is a retraction R → P, so H10(R) = H10(P) is decidable. But R[1/t] has the same constants as K, so H10_{1,3}(R[1/t]) ⊇ {x³ − ℓ_x} and A ≤_1 H10_{1,3}(R[1/t]). Here 1/t is algebraic of degree 1 over Frac(R): one adjoined element turns a decidable ring into one with a 1-complete one-unknown fragment.

*Proof of (b), constants.* An element of R[1/t] algebraic over Q has t-degree 0. It is therefore the t^k-coefficient of an element of R, which lies in P (k = 0) or in K (k ≥ 1). Conversely K ⊆ R[1/t], via c = (ct)·t^{−1}. ∎

**Smallest transcendence degree.** Interval law failure (H10 not c.e. in Root) needs transcendence degree ≥ 1 and infinite generation (Theorem 1.1). Transcendence degree 1 suffices (Theorem 1.2). Exact Turing pairs (d, e) with e not CEA(d) are realised at infinite transcendence degree (Theorem 1.4); whether finite transcendence degree suffices for exact Turing control is open (the upper bound in Theorem 1.2 is only H10 ≤_e X).

## 4. Self-check and weakest steps

- Theorem 2.1 relies on (E3) (project package, not independently audited; it re-derives the PRC elementary-equivalence mechanism), Prestel's theorem, and Pop's theorem. The monodromy claim in Lemma 2.5 (trinomial family has group S_{2q}) is standard but not re-derived here. If it failed, any family with full monodromy and the same sign behaviour at s = 0 would do.
- The decisive new step is Lemma 2.6: the conjugation-pair argument shows that the splitting field of a killer is never swallowed by Q^tr·G. It uses only that Gal(Q̄/Q^tr) contains all complex conjugations and that the killer has non-real roots at some real place.
- (U) uses linear disjointness of Q(√p_n : n > N_0) from a number field in which those p_n are unramified (true: a quadratic subfield of the compositum would be ramified at some p_n).
- Theorem 1.2: purity of the Brauer group for a regular local ring of dimension 1, and existence of a closed point with residue field inside the displayed multiquadratic field. Both are standard.
- Theorem 1.4 and 2.3 are relativisations; the routine checks are listed but not every detail is written.
- Quantifier/parameter audit: every displayed sentence has integer coefficients only. The parameters p_n, r enter as integer coefficients, which is allowed.
