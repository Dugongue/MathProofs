# Proofs: decidability of the real exponential field is zero recognition at Khovanskii points

Status: PARTIAL. These are unconditional reductions and degree bounds. Schanuel's Conjecture remains open, and so does the decidability of Th(R_exp). Nothing here proves a transcendence statement.

## 0. Notation and the facts we use

- L_exp = {<, 0, 1, +, ·, exp}, T_exp = Th(R, exp).
- L_e = {<, 0, 1, +, ·, e}, R_e = (R, e) with e(x) = exp(x) for x ∈ (−1, 1) and e(x) = 0 otherwise, T_res = Th(R_e).
- T_e^dc: the recursive L_e-theory of definably complete restricted exponential fields with e′ = e on (−1, 1), as defined by Berarducci–Gallinaro (arXiv:2603.08365, Def. 4.8). Clearly R_e ⊨ T_e^dc.
- An (ℓ, n)-e-polynomial over Q is F_p(x) = p(x_1, …, x_n, e(x_1), …, e(x_ℓ)) with p ∈ Q[x, y]. U_{ℓ,n} = (−1, 1)^ℓ × R^{n−ℓ}. A Khovanskii system is f_1 = … = f_n = 0 ∧ det J(f_1, …, f_n) ≠ 0 with the f_i (ℓ, n)-e-polynomials, solved in U_{ℓ,n}. Its solutions are the Khovanskii points (BG, Def. 7.3).

Facts used (all unconditional):

- **(F1) Model completeness** (BG, Thm. 12.4). T_e^dc is model complete. Hence for every L_e-formula φ there is an existential L_e-formula ψ with T_e^dc ⊢ φ ↔ ψ.
- **(F2) Khovanskii points** (BG, Prop. 7.5; for R itself also Wilkie 1996, Thm. 5.1). In every model of T_e^dc, in particular in R_e, every non-empty e-variety V_{ℓ,n}(f_1, …, f_k) over Q contains the projection of a Khovanskii point over Q.
- **(F3) Ressayre's axiomatisation** (Ressayre 1993; van den Dries–Macintyre–Marker 1994, (4.10); finite form in BG, Prop. 4.10). (R, E) ≡ (R, exp) if and only if (1) E is an increasing surjective homomorphism (R, +) → (R_{>0}, ·), (2) E(x) ≥ x + 1, and (3) (R, E|(−1,1)) ≡ R_e, where E|(−1,1) is extended by 0.
- **(F4) Finiteness.** The set of solutions of a Khovanskii system in R is finite. It is definable in the o-minimal structure R_e (Wilkie) and consists of isolated points by the inverse function theorem, so it is 0-dimensional and hence finite.
- **(F5) Interval certificates** (Krawczyk 1969; Moore 1977; Rump 1983). Let f : W → R^n be C¹ on an open W ⊆ R^n, with computable interval extensions of f and J_f on rational boxes. Fix a rational box B with closure in W, its midpoint m and a rational matrix C. Write K(B) = m − C f(m) + (I − C·J_f(B))(B − m) for the interval Krawczyk operator. If K(B) ⊆ int B and ‖I − C·J_f(B)‖_∞ < 1, then f has exactly one zero in B, and J_f is non-singular on B. Conversely, if P is a zero with J_f(P) non-singular, then for every sufficiently small rational box B ∋ P, with C a rational approximation of J_f(P)^{-1} and sufficiently fine enclosures, both conditions hold.

For e-polynomials over Q the interval extensions are computable with rational endpoints. On rational intervals inside (−1, 1), e is enclosed by Taylor polynomials with the Lagrange remainder bound, so checking a certificate at a given enclosure precision is a finite rational computation, hence decidable.

**Definition (certified Khovanskii point).** A *certificate* is a tuple c = (ℓ, n, f_1, …, f_n, B, C, k): a Khovanskii system over Q, a rational box B with closure in U_{ℓ,n}, a rational matrix C and an enclosure precision k for which the two conditions of (F5) hold. By (F5) it determines a unique Khovanskii point P_c ∈ B. The set of certificates is decidable, and every Khovanskii point is P_c for some certificate c.

**Definition (KCP).** KCP = {(c, g) : c a certificate, g an (ℓ, n)-e-polynomial over Q, g(P_c) = 0}. KCP_0 is the subset in which g is a coordinate variable x_j, so the question is whether the j-th coordinate of P_c vanishes.

## 1. KCP is co-c.e.

**Lemma 1.** The complement of KCP (inside the decidable set of pairs (c, g)) is c.e. Thus KCP ∈ Π⁰₁.

*Proof.* By (F5), approximating P_c by bisection of B, with the Krawczyk test re-run on sub-boxes, gives rational boxes B_j ∋ P_c of width → 0. Interval evaluation of g on B_j gives enclosures of g(P_c) of width → 0. If g(P_c) ≠ 0, some enclosure excludes 0. If g(P_c) = 0, none does. ∎

**Lemma 2.** KCP ≡_m KCP_0.

*Proof.* KCP_0 ⊆ KCP is a special case. Conversely, given (c, g), introduce a new unrestricted variable w and the system f_1, …, f_n, f_{n+1} := w − g(x). The new Jacobian is block-triangular with diagonal blocks J(f) and the 1 × 1 block (1), so it is non-singular exactly where J(f) is. The new point is (P_c, g(P_c)). A certificate for it is computable from c: take the box B × [−M, M] with M a rational bound for |g| on B, and recompute the Krawczyk data, which succeeds after finitely many refinements by (F5). Then g(P_c) = 0 iff the w-coordinate of the new point vanishes. ∎

## 2. KCP many-one reduces to T_res

**Lemma 3.** KCP ≤_m T_res.

*Proof.* Given (c, g), with c checked to be a certificate (decidable; otherwise output a false sentence), output the L_e-sentence

σ_{c,g} := ∀x [(x ∈ B ∧ ⋀_{j≤ℓ} x_j ∈ (−1, 1) ∧ ⋀_i f_i(x) = 0) → g(x) = 0].

By (F5) the only x satisfying the antecedent is P_c, so R_e ⊨ σ_{c,g} iff g(P_c) = 0. ∎

## 3. T_res Turing reduces to KCP

**Lemma 4 (normal form).** There is an algorithm that maps every existential L_e-sentence ψ to a finite list of e-varieties V^{(1)}, …, V^{(s)} over Q, given by explicit (ℓ, n)-e-polynomial systems, such that R_e ⊨ ψ iff some V^{(r)} is non-empty in R_e.

*Proof.* Write ψ = ∃x θ(x) with θ quantifier-free. Put θ in disjunctive normal form. ∃ distributes over ∨, so one disjunct ∃x ⋀ (atoms) at a time suffices. Flatten nested terms: each occurrence of e(t) is replaced by a fresh variable y, together with the conjuncts z = t and y = e(z) for a fresh variable z. Split each atom y = e(z) into the two cases (z ∈ (−1, 1) ∧ y = e(z)) and (z² ≥ 1 ∧ y = 0), and distribute. In each resulting conjunction the variables z that occur under e are restricted to (−1, 1); list them first. Every remaining atom is polynomial in the variables and the e(z). Eliminate the order atoms with fresh unrestricted variables: g > 0 ⇔ ∃t (t²g − 1 = 0); g ≥ 0 ⇔ ∃t (g − t² = 0); g ≠ 0 ⇔ ∃t (tg − 1 = 0); z² ≥ 1 ⇔ ∃t (z² − 1 − t² = 0). The membership z ∈ (−1, 1) is built into U_{ℓ,n}. What remains is a finite system of equations F_1 = … = F_k = 0 of (ℓ, n)-e-polynomials over Q (rational, in fact integer, coefficients), and the disjunct holds iff V_{ℓ,n}(F_1, …, F_k) ≠ ∅. ∎

**Theorem 5.** T_res ≤_T KCP.

*Proof.* Given an L_e-sentence φ:

1. Search, enumerating proofs from the recursive theory T_e^dc, for existential sentences ψ, ψ′ with T_e^dc ⊢ φ ↔ ψ and T_e^dc ⊢ ¬φ ↔ ψ′. They exist by (F1) and the search terminates. Since R_e ⊨ T_e^dc, exactly one of ψ, ψ′ is true in R_e.
2. Apply Lemma 4 to ψ and ψ′, obtaining two finite lists of e-varieties.
3. Dovetail over all tuples (V, c, π), where V is a variety from either list, c a certificate (with possibly more variables) and π a coordinate projection that sends the restricted variables of P_c onto the restricted variables of V. For each such tuple, decide whether c is a certificate. If it is, ask the KCP oracle whether F_i(π(P_c)) = 0 for each defining equation F_i of V. Note that F_i ∘ π is again an e-polynomial over Q in the variables of P_c. If every answer is yes, stop and answer "φ true" when V came from ψ, "φ false" when it came from ψ′.

*Correctness.* If the procedure stops on (V, c, π), then π(P_c) ∈ V, so V ≠ ∅ and the corresponding sentence ψ or ψ′ is true in R_e. *Termination.* Some V from the true sentence's list is non-empty. By (F2) it contains π(P) for some Khovanskii point P over Q and some projection π, and by (F5) P = P_c for some certificate c, so the tuple (V, c, π) is eventually examined. ∎

## 4. From the restricted to the total exponential

**Lemma 6.** T_exp ≡_T T_res.

*Proof.* (≥) The restricted function is ∅-definable in R_exp: e(x) = y ⇔ (−1 < x < 1 ∧ y = exp(x)) ∨ (¬(−1 < x < 1) ∧ y = 0). Replacing e by this definition is a computable translation τ with R_e ⊨ σ iff R_exp ⊨ τ(σ).
(≤) By (F3), T_exp is the set of L_exp-consequences of Ax := {(1), (2)} ∪ {σ* : σ ∈ T_res}, where σ* replaces each e(t) by the term "exp(t) if t ∈ (−1, 1), else 0", written out by cases. Ax is computable from the oracle T_res. Since T_exp is complete, a T_res-oracle machine decides any sentence φ by enumerating proofs from Ax until it finds a proof of φ or of ¬φ. ∎

## 5. Main theorem and corollaries

**Theorem 7.** T_exp ≡_T T_res ≡_T KCP ≡_T KCP_0, unconditionally.

*Proof.* Lemma 6, Lemma 3, Theorem 5 and Lemma 2. ∎

**Corollary 8.** Th(R, exp) ≤_T 0′. Its Turing degree is a c.e. degree, that of the co-c.e. set KCP. Equivalently, there is an explicit algorithm that on input φ produces a sequence of guesses which changes only finitely often and converges to the truth value of φ in R_exp.

*Proof.* KCP is Π⁰₁ (Lemma 1), so KCP ≤_T 0′ and deg(KCP) = deg(complement of KCP), which is c.e. For the limit form, run Theorem 5 with the oracle KCP replaced at stage s by the stage-s approximation "g(P_c) = 0 unless an enclosure computed by stage s excludes 0". Every query answer changes at most once, from yes to no. The finitely many queries the true computation uses settle eventually, and so does the output. ∎

**Corollary 9.** The following are equivalent: (i) T_exp is decidable; (ii) KCP_0 is decidable; (iii) KCP is c.e., i.e. there is a uniform procedure that certifies every true vanishing g(P_c) = 0; (iv) the Weak Schanuel Conjecture WSC in the form of BG, Conj. 13.4: there is a computable q(n, H, g) > 0 such that every solution P of a Khovanskii system H over Q satisfies g(P) = 0 or |g(P)| > q.

*Proof.* (i) ⇔ (ii) by Theorem 7, and (ii) ⇔ (iii) by Lemma 1 and Post's theorem.
(iv) ⇒ (ii): given (c, g), compute q, refine enclosures of g(P_c) until the width is below q/2, and answer "zero" iff the enclosure contains 0.
(i) ⇒ (iv): we use T_res, which is decidable by Lemma 6. Given H and g, decide the sentences "H has at least m solutions" for m = 0, 1, 2, … until the first false one. This terminates by (F4) and yields the exact number N of solutions. Search certificates for H, with pairwise disjoint boxes, until N of them are found. Every solution has a certificate (F5), and disjoint boxes contain distinct solutions, so these are all the solutions. For each solution decide g(P) = 0 with σ_{c,g}. For each solution with g(P) ≠ 0, refine until an enclosure of |g(P)| has a positive rational lower bound q_P. Output q = min(1, min_P q_P / 2). ∎

The equivalence (i) ⇔ (iv) is Macintyre–Wilkie's (1996, §5). The proof above is a different route, through the unconditional model completeness of BG.

## 6. What this does not show (honesty checks)

1. *No transcendence.* Theorem 7 is a pure reduction. It shows that every first-order question about R_exp is a finite combination of questions "is g(P) = 0?" for certified points P. It decides none of them. For example, for a fixed algebraic r the sentence "exp(exp(1)) = r" becomes, through Lemma 6 and Theorem 5, finitely many KCP queries. Their answers are not computed here.
2. *Not SC.* (iii) asks that true identities be *certifiable*. SC asserts the *absence* of unexplained identities. A uniform certificate procedure could in principle exist even if SC failed, provided the counterexamples formed a computably enumerable family. We have no proof that (iii) implies real SC, and we do not expect one.
3. *Consistency with known theorems.* Th(R_exp) ≤_T 0′ is consistent with every known fact. R_exp is o-minimal, so it interprets no arithmetic (Corollary 10), and no hardness above 0 is known. The degree bound is not a decidability claim, and the gap between 0 and 0′ is exactly the open problem.
4. *e + π.* π is not known to be definable in R_exp, and Theorem 7 says nothing about it.

## 7. The ignition laws applied to exponential structures

**Corollary 10 (no ignition in o-minimal exponential structures).** Let M be an o-minimal expansion of (R, <, +, ·), for example R_exp, R_an,exp, or (R, exp, sin|[0,π]). Then M defines no additive trap and no infinite discrete set, and it does not even interpret (N, +, ×).

*Proof.* An infinite finitely generated subgroup of (R, +) is either cyclic, hence an infinite discrete set, or dense and codense. Neither is a finite union of points and intervals. O-minimal theories are NIP, and (N, +, ×) has IP, so no NIP structure interprets it (ExistentialTransmissionTheorem 1b04a44, §5.4). ∎

So DiscreteTrapLaw (86ecd8f), ComparisonLawForIndependentScales (d1a51e5) and ExistentialTransmissionTheorem (1b04a44) all give "no ignition" here. By Theorem 7 the entire remaining decidability content is the Π⁰₁ set KCP. Non-ignition plus computable data gives only the bound 0′, not decidability. This sharpens Exception F of DiscreteTrapLaw (86ecd8f).

**Proposition 11 (ignition side).**
(a) In (C, +, ·, exp), Γ = ker exp = 2πiZ is ∅-definable, and O_Γ = {x : xΓ ⊆ Γ} = Z is ∅-definable. So C_exp interprets (Z, +, ×) without parameters, and Th(C_exp) is undecidable and not even arithmetical: every arithmetical set m-reduces to it. With the parameter 2πi, Z is existentially definable (x ∈ Z ⇔ exp(2πi·x) = 1), so the existential theory with that parameter is Σ⁰₁-hard by MRDP.
(b) (R, exp, sin) with total sine defines Z = {x : sin(πx) = 0}, where π is ∅-definable as the least positive zero of sin. Hence the same conclusions hold.
(c) (R, exp, sin|[0,π]) is o-minimal (van den Dries–Macintyre–Marker; it is a reduct of R_an,exp), so Corollary 10 applies.

*Proof.* (a) Γ is definable as {x : exp(x) = 1}, and O_Γ = Z by DiscreteTrapLaw 86ecd8f, Theorem A(1) (Γ is cyclic of rank 1, generated by 2πi). Then interpret (Z, +, ×). The existential clause: exp(2πi x) = 1 iff 2πi x ∈ 2πiZ iff x ∈ Z. (b) is the same argument. ∎

*Open (parameter-free).* Is the parameter-free existential theory of C_exp decidable? A positive existential formula cannot obviously single out a generator of ker exp. The obvious attempts define unions such as ⋃_k (2k+1)^{-1}Z, not Z.

**Remark 12 (other structures; not proved here).** (i) Miller (arXiv:1008.2789) shows that for R_S with S restricted quasianalytic functions, decidability is equivalent to decidability of an approximation oracle and a precision oracle, the latter deciding whether a non-singularly defined manifold lies in a coordinate hyperplane. Theorem 7 shows that for S = {restricted exp} the 0-dimensional case of the precision oracle already carries the full degree. We expect the same proof, with a recursive model-complete axiomatisation in place of BG Thm 12.4, to give Th(R, e, sin|[0,π]) ≤_T 0′, but we did not check the model completeness of a recursive axiomatisation for restricted sine. (ii) For (Q_p, exp|pZ_p), Hensel's lemma provides certificates analogous to (F5), and the structure is NIP. The analogue of Theorem 7 would need effective model completeness of a recursive subtheory, which we have not verified.
