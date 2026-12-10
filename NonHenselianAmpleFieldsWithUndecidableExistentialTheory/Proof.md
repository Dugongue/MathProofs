# Proofs

Conventions. "Ample" means large in the sense of Pop: every smooth curve over K with one K-point has infinitely many. Th_∃(K, t) denotes the existential theory of K in the ring language, with a constant for t. Positive-existential formulas may express x ≠ 0 as ∃y (xy = 1), so there is no difference between pe and existential here.

## 0. Two standard facts

**Fact 0.1.** Let (K, u) be henselian and let F ⊆ K be relatively algebraically closed. Then (F, u|F) is henselian.

*Proof.* Let g ∈ O_{u|F}[X] be monic with a simple root in the residue field of F. The residue field of F embeds into that of K, and the root is still simple there. By henselianity of K, g has a root in K reducing to it. That root is algebraic over F, so it lies in F. ∎

**Fact 0.2.** Q carries no nontrivial henselian valuation.

*Proof.* The nontrivial valuations of Q are the ℓ-adic ones.
- For ℓ = 2: 17 ≡ 1 (mod 8) is a square in Z₂, hence in the henselization, but 17 is not a square in Q.
- For ℓ odd: choose k with 1 + ℓk not a rational square. Then 1 + ℓk ≡ 1 (mod ℓ) is a square in Z_ℓ, hence in the henselization.

So Q is not equal to any of its henselizations. ∎

## 1. The field Frac(Z_(p)[[t]])

Fix a prime p. Let A = Z_(p)[[t]] and K = Frac(A). Let v be the t-adic valuation on K, with valuation ring O_v and maximal ideal m_v.

**Lemma 1.1 (basic structure).**
- (a) K ⊆ Q((t)). Q ⊆ O_v, and the residue field of v is Q. Q is relatively algebraically closed in K.
- (b) pA is a prime of height one, and A is noetherian and normal. So A_(pA) is a discrete valuation ring. Let v_p be its valuation on K, so that v_p(p) = 1.
- (c) If a ∈ A is a square in K, it is a square in A.

*Proof.*
- (a) An element f/g, f, g ∈ A, g ≠ 0, has a Laurent expansion in Q((t)). The residue field lies between Q and the residue field of Q((t)), which is Q. Q is algebraically closed in Q((t)). Suppose α ∈ Q((t)) is algebraic over Q. Then α ∈ Q[[t]], since a pole would persist in every power. Its constant term a is then algebraic, and α − a ∈ tQ[[t]] is algebraic over Q. A nonzero element of tQ[[t]] is transcendental over Q: in a minimal relation Σ c_j x^j = 0 with c_0 ≠ 0, the constant term c_0 cannot cancel. So α = a ∈ Q^alg ∩ Q((t)) = Q, because the residue field is Q.
- (b) A is a regular local ring of dimension 2, hence a UFD and normal. A/pA = F_p[[t]] is a domain.
- (c) Normality. ∎

**Lemma 1.2 (the set D).** Let D = {d ∈ K : ∃Y ∈ K, Y² + Y = t d²}. Then A ⊆ D ⊆ O_v.

*Proof.*
- **A ⊆ D.** For d ∈ A, the polynomial Y² + Y − td² ∈ A[Y] is monic. Modulo tA it has the root 0, which is simple because the derivative 2Y + 1 takes the value 1. A is t-adically complete, so (A, tA) is a henselian pair, and the root lifts to Y ∈ A.
- **D ⊆ O_v.** Suppose v(d) < 0. Then v(td²) = 1 + 2v(d) is negative and odd. For Y ∈ K: if v(Y) < 0, then v(Y² + Y) = 2v(Y) is even; if v(Y) ≥ 0, then v(Y² + Y) ≥ 0. So Y² + Y ≠ td². ∎

**Remark 1.3.** We do not know whether O_v itself is existentially definable in K. It is not henselian (Proposition 1.4). D is strictly smaller than O_v, since D ∩ Q = Z_(p). Lemma 1.2 is all the reduction below needs.

**Proposition 1.4.** K carries no nontrivial henselian valuation.

*Proof.* Let u be a nontrivial henselian valuation on K.
- **u|Q nontrivial.** By Lemma 1.1(a) and Fact 0.1, (Q, u|Q) is henselian, which contradicts Fact 0.2.
- **u|Q trivial.** The residue field of u has characteristic 0. Pick y ∈ K^× with u(y) > 0. For every q ∈ Q we have u(q) = 0, so qy ∈ m_u. The polynomial X² − (1 + qy) has the simple residue root 1, since 2 is a unit. By henselianity, 1 + qy is a square in K for every q ∈ Q.

Now let m = v_p(y) and take q = p^{−k} with k > m. Then v_p(qy) = m − k < 0, so v_p(1 + qy) = m − k. For k = m + 1 and k = m + 2 these values have different parities, so one of the two elements 1 + qy is not a square in K, which is a contradiction. ∎

In particular the t-adic valuation v is not henselian. For instance, 1 + t/p is a residue-one unit of O_v, but it is not a square in K: a square root would be integral over A, hence in A by Lemma 1.1(c), and its t-coefficient 1/(2p) is not in Z_(p).

**Theorem 1.5.** Let F = (F_1, …, F_k) be forms in Z[X_0, …, X_n]. Put

Φ_F(t) :≡ ⋁_{i=0}^{n} ∃d_0, …, d_n, e [ d_0, …, d_n, e ∈ D ∧ F_1(d) = ⋯ = F_k(d) = 0 ∧ d_i e = 1 ],

where "x ∈ D" abbreviates ∃Y (Y² + Y = t x²). Then F has a nontrivial zero in Q^{n+1} if and only if K ⊨ Φ_F(t).

*Proof.*
- **(⇒)** Scale a nontrivial rational zero to a primitive integer vector x. Some x_i is prime to p, so 1/x_i ∈ Z_(p) ⊆ A. Take d = x ∈ Z^{n+1} ⊆ A ⊆ D and e = 1/x_i ∈ A ⊆ D, using Lemma 1.2.
- **(⇐)** By Lemma 1.2, d and e lie in O_v. Apply the residue map, whose residue field is Q by Lemma 1.1(a). From d_i e = 1 we get res(d_i)·res(e) = 1, so res(d) ≠ 0. Since F has integer coefficients, F(res d) = res F(d) = 0. So res(d) ∈ Q^{n+1} is a nontrivial rational zero. ∎

**Corollary 1.6.** Th_∃(K, t) is undecidable.

*Proof.* Poonen (arXiv 0712.1782; abstract opened) proves the following over a number field k. An algorithm deciding whether a smooth projective geometrically integral k-variety has a k-point would give an algorithm deciding this for arbitrary k-varieties. For k = Q, arbitrary varieties include affine ones, that is, Hilbert's tenth problem over Q. That problem is undecidable by Bhargava–Burungale (Z is Diophantine in Q, 2611.16130). Hence it is undecidable whether a finite system of forms over Z has a nontrivial rational zero. F ↦ Φ_F(t) is computable, so Theorem 1.5 transfers this undecidability to Th_∃(K, t). ∎

**Proposition 1.7 (ampleness).** K is ample.

*Proof.* A is a domain, complete and hence henselian with respect to the nonzero ideal tA. Pop proved that the fraction field of such a domain is ample ("Henselian implies large", Ann. of Math. 172, 2010). We take the statement from the survey of Bary-Soroker and Fehm, *Open problems in the theory of ample fields* (1106.1310, §2.2, opened): "quotient fields of domains that are complete (more generally Henselian) with respect to an ideal". ∎

**Variant 1.8 (an algebraic example).** Let A^h be the henselization of the pair (Z_(p)[t], tZ_(p)[t]), and let K^h = Frac(A^h). Then K^h is algebraic over Q(t) and ample by the same theorem of Pop. All of Section 1 goes through for K^h, for the following reasons.
- A^h is noetherian and normal, and sits inside A.
- pA^h is prime, because A^h/pA^h is the henselization of F_p[t] along (t), a domain.
- Q is relatively algebraically closed in K^h ⊆ Q((t)).
- (A^h, tA^h) is a henselian pair, which is what Lemma 1.2 uses.
- The witnesses in Theorem 1.5 lie in Z_(p) ⊆ A^h.

So Th_∃(K^h, t) is undecidable as well, and K^h carries no nontrivial henselian valuation.

## 2. The field Frac(Q[[s, t]])

Let B = Q[[s, t]] and L = Frac(B). Let w be the s-adic valuation; its residue field is Q((t)). L is ample by Pop's theorem (B is complete with respect to sB). Fehm (0811.2895, Example 9, opened) observes that L ⊨ "Q is definable": B is first-order definable in L by Jensen–Lenzing, and N is definable in B by Delon. His argument is not existential.

**Theorem 2.1.** Hilbert's tenth problem over Q many-one reduces to Th_∃(L, s, t). Hence Th_∃(L, s, t) is Σ⁰₁-hard.

*Proof.* Let D_s = {d ∈ L : ∃Y, Y² + Y = s d²}. As in Lemma 1.2, B ⊆ D_s ⊆ O_w: (B, sB) is a henselian pair, w has value group Z and w(s) = 1. For f = (f_1, …, f_k) in Z[X_1, …, X_n] let

Ψ_f :≡ ∃d ∈ D_s^n ∃y ∈ L^n ∃z ∈ D_s^n [ f(d) = 0 ∧ ⋀_i y_i²(1 + s z_i) = 1 + t d_i² ].

- **(⇒)** Let a ∈ Q^n be a zero. Take d = a ∈ Q^n ⊆ B ⊆ D_s and z = 0. Take y_i ∈ Q[[t]] ⊆ L with y_i² = 1 + t a_i², which is the binomial series.
- **(⇐)** We have d, z ∈ O_w and y_i² = (1 + td_i²)/(1 + sz_i) ∈ O_w, so y_i ∈ O_w. Pass to the residue field Q((t)): ȳ_i² = 1 + t d̄_i². In Q((t)) this forces v_t(d̄_i) ≥ 0, by the same parity argument, so d̄_i ∈ Q[[t]]. Also f(d̄) = 0. Setting t = 0 gives f(d̄(0)) = 0 with d̄(0) ∈ Q^n.

Bhargava–Burungale gives undecidability of the source problem. ∎

We do not know whether L carries a henselian valuation. The parity argument of Proposition 1.4 needs a discrete valuation that is nontrivial on the constants, and L has none. So Theorem 2.1 is an existential analogue of Fehm's Example 9, not a counterexample in its own right.

## 3. What this says about the large-fields conjecture

LargeFieldsAndTheSecondKey (36ace44; corrections 4f51b82) stated:

> **Conjecture 4.** In a large field, existential undecidability comes only from (a) the residue fields of pe-definable henselian valuations (transmission) and (b) root data (import).

**Corollary 3.1.** Clause (a) cannot keep the word "henselian". The ample field K^h carries no henselian valuation at all, and Th_∃(K^h, t) is undecidable. The undecidability is transmitted from the residue field Q of the non-henselian t-adic valuation, through the pe-definable set D with A^h ⊆ D ⊆ O_v. Conjecture 4 as stated is therefore false, unless the root data of K^h is undecidable. Root data here means the set of polynomials over Q(t) having a root in K^h.

**On the root-data caveat.** Without parameters the root data is trivial, since K^h ∩ Q^alg = Q. With the parameter t, deciding whether g ∈ Q(t)[X] has a root in K^h comes down to the following question. Given an algebraic power series z ∈ Q[[t]], integral over Z_(p)[t], does z lie in Z_(p)[[t]]? We expect this to be decidable (p-adic integrality of algebraic power series), but we have not proved it. Accordingly Corollary 3.1 is labelled "proved modulo decidability of p-integrality of algebraic power series".

**Proposition 3.2 (creation needs quotients; from Fehm).** Let K be a perfect ample field. Let X ⊆ K^n be infinite and existentially definable with parameters. Then for every proper subfield K_1 ⊊ K, X ⊄ K_1^n. In particular, an existential interpretation of an infinite structure in K cannot have its domain inside K_1^n.

*Proof.* Some coordinate projection π_j(X) ⊆ K is infinite, and it is existentially definable. By Fehm (0811.2895, Corollary 7, opened), π_j(X) ∖ K_1 has cardinality |K|, so it is nonempty. ∎

So in a perfect ample field the arithmetic carried by a pe-definable set must be read off through a non-injective map, such as a residue map O → k. That is what happens in Q((t)), in K and in K^h.

**Conjecture 3.3 (corrected boundary, replacing Conjecture 4).** In an ample field K, existential undecidability comes only from:
- (a′) residue read-outs: pe-definable sets D ⊆ O_u, for a valuation u of K, henselian or not, whose residue images generate a field k_u; transmission is then from Th_∃(k_u);
- (b) root data.

**Evidence.**
- The henselian residue-characteristic-0 case is the Anscombe–Fehm existential AKE principle, in the valued-field language without parameters (1501.04522).
- PAC fields: root data only (LargeFieldsAndTheSecondKey, Theorem 2).
- Q((t)), K and K^h: residue read-out.
- L: residue read-out through a rank-2 composite.

**Why the correction matters.** The useful structure for decidability in ample fields is valuation-theoretic, but not henselian. Fields of this kind arise as fraction fields of henselian domains, which are standard in patching and in the arithmetic of two-dimensional local fields. Their existential arithmetic can be as hard as that of Q.
