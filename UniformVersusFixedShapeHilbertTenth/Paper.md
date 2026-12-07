# Uniform versus fixed-shape undecidability of Hilbert's tenth problem

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

## Abstract

For a ring S and integers v, d, the fragment H10_{v,d}(S) is the set of systems of integer polynomial equations in at most v unknowns and of degree at most d that are solvable in S. We show: (1) over every commutative ring each fragment is many-one equivalent to the parameter set of one generic template, so a Σ⁰₁-hard fragment is the same thing as a Σ⁰₁-hard template; (2) over a PAC field K of characteristic 0 the fragment H10_{v,d}(K) is sandwiched, by many-one reductions, between the root sets Root_{≤dv}(K) and Root_{≤B(v,d)}(K), and depends only on the bounded quotients of the absolute Galois group of the algebraic part; consequently H10(K) is undecidable while every fragment is decidable iff each bounded root set is decidable but not uniformly; (3) there is a computable PAC field of characteristic 0 whose H10 is 1-complete (computably isomorphic to H10(Z)) while every fragment is decidable; (4) a linked Diophantine model of Z forces a Σ⁰₁-hard fragment, but a Σ⁰₁-hard fragment does not force any interpretation of Z; (5) the expected dichotomy "every fragment is decidable or 1-complete" fails for rings with a linked Diophantine model of Z: K_Y[T], with K_Y = Q(√p : p ∈ Y) and Y of intermediate c.e. degree, has 1-complete H10 while its fragment (1 unknown, degree 2) has the degree of Y; (6) a realisation theorem: for every uniformly c.e. sequence of sets (A_j) there is a computable PAC field whose bounded root sets are exactly the finite joins of the A_j.

## 1. Introduction

Hilbert's tenth problem over Z is undecidable at a fixed shape: one equation in 11 unknowns (Sun), or of degree 4 (Jones, with 58 unknowns over N). Whenever undecidability comes from a Diophantine model of Z, a universal polynomial transported through the model yields a single fixed-shape template with a Σ⁰₁-complete parameter set. This paper asks whether undecidability of H10 can be invisible at every fixed shape, and what governs the fixed-shape fragments.

Conventions. Rings are commutative with 1. H10(S) uses integer coefficients and no parameters, except in §6 where the constant T of a polynomial ring is allowed in coefficients (stated there). Over a field, inequations are positive-existential, so H10 is the existential theory without parameters. A template is a fixed system f(a; x) with integer parameters a; Par_S(f) = {a ∈ Z^r : f(a; x) = 0 is solvable in S}. H10(S) is *uniformly undecidable* if some Par_S(f) is undecidable, and *non-uniformly undecidable* if H10(S) is undecidable while every Par_S(f) is decidable. Root(K) is the set of f ∈ Z[x] with a root in K, Root_{≤B}(K) its restriction to deg f ≤ B, K₀ the algebraic part of K (relative algebraic closure of Q). A Diophantine model of Z in S (with parameters ā) is given by positive-existential formulas with parameters ā defining a domain D ⊆ S^k, an equivalence relation on D, and the graphs of +, · so that the quotient is isomorphic to (Z, +, ·); it is *linked* (S of characteristic 0) if {(n·1_S, y) : n ∈ Z, y represents n} is positive-existentially definable.

What is known and what is new. Known: H10 of a PAC field is decidable relative to the root set of its algebraic part (Fried–Jarden); Pop's theorem that Q^tr(√−1) is PAC; Kummer theory; Ax's and Chebotarev's theorems; simplicity of pseudo-finite fields (Hrushovski; Chatzidakis–van den Dries–Macintyre); Chatzidakis' theorem that a PAC field with simple theory is bounded; Denef's theorem and its single-fold form by Miller–Shlapentokh (Z is Diophantine in D[T] with the constant T). Jarden–Shlapentokh construct recursive e-free PAC algebraic fields with decidable theory; ours are unbounded with prescribed undecidable root data, and Lemma 5.2 and Theorem 5.3 do not appear there. We did not find Theorems 2.1, 3.2, 3.4, 4.2, 5.3 or 6.2 in the literature we read; ingredients are classical, so parts may be folklore.

## 2. Fragments are templates, over every ring

**Theorem 2.1.** For every commutative ring S and all v, d, H10_{v,d}(S) ≡_m Par_S(G_{v,d}), where G_{v,d} is the generic template: N = C(v + d, d) equations of degree ≤ d in v unknowns with all coefficients as parameters. Hence some fragment is undecidable (resp. Σ⁰₁-hard) iff some template is.

*Proof.* A system f₁, …, f_m ∈ Z[x₁, …, x_v] of degree ≤ d has the same common zeros in S as any generating set of the Z-span Λ ⊆ Z^N of its coefficient vectors (zeros of the f_i are zeros of all Z-combinations, and the f_i lie in Λ). Λ is free of rank ≤ N with computable basis (Hermite normal form); pad with zero equations to N of them. That reduces the fragment to Par(G_{v,d}); the converse reduction is the inclusion. A template with v unknowns and degree d maps into H10_{v,d}. ∎

## 3. PAC fields: bounded Galois data govern each shape

Let 𝒮_B be the set of Galois extensions L = Split(f) of Q with deg f ≤ B; equivalently, finite Galois L/Q with a faithful permutation action of Gal(L/Q) on at most B points.

**Proposition 3.1 (PAC criterion and search tree).** Let K be PAC of characteristic 0 and V the variety of a system over Q. Let 𝒯(V) be the smallest set of closed subsets of V over Q̄ containing V_red and closed under irreducible components and intersections of finitely many components of a member; it is finite, Gal(Q̄/Q)-stable and computable. Let L*(V) be the compositum of the fields of definition of its members. Then V(K) ≠ ∅ iff some irreducible Z ∈ 𝒯(V) is stable under Gal(L*/K₀ ∩ L*). Moreover Gal(L*/Q) acts faithfully on 𝒯(V), and there is a computable T(v, d) with |𝒯(V)| ≤ T(v, d) for V of shape (v, d) (effective Bezout bounds, Heintz 1983); hence L*(V) ∈ 𝒮_{T(v,d)}.

*Proof.* If V(K) ≠ ∅, take P ∈ V(K). Components of V over K̄ are base changes of those over Q̄, and G_K acts on them through the surjection G_K → Gal(Q̄/K₀). Let C be a component through P; D = ⋂_γ γC over γ ∈ G_K is a member, G_K-stable, containing P. If D is reducible then D ⊊ C, dim D < dim C; replace C by a component of D through P and repeat until an irreducible stable member is reached. Conversely an irreducible stable Z is defined over K₀ (characteristic 0), geometrically irreducible, so has a K-point because K is PAC. The action of G_K on 𝒯 factors through Gal(L*/K₀ ∩ L*). Faithfulness: an element fixing every member fixes every field of definition, hence L*; L* is Galois because conjugates of members are members. Finiteness: a reducible member's children are its components and intersections of ≥ 2 components, of smaller dimension; the degree bounds follow from Bezout's inequality. ∎

**Theorem 3.2.** Let K be PAC of characteristic 0, v ≥ 1, d ≥ 2, T = T(v, d). Then, uniformly in K,

 Root_{≤dv}(K) ≤_m H10_{v,d}(K) ≤_m Root_{≤B(v,d)}(K),

with B(v, d) computable. H10_{v,d}(K) depends only on the family of Gal(L/Q)-conjugacy classes of K₀ ∩ L, L ∈ 𝒮_T, i.e. on the images of G_{K₀} in the Galois groups with a faithful action on ≤ T points. H10_{1,d}(K) ≡_m Root_{≤d}(K); every linear fragment is decidable.

*Proof.* Lower bound: for f of degree ≤ dv use unknowns x₁, …, x_v with x_i = x₁x_{i−1} (degree 2 ≤ d); then x_i = x₁^i and each x₁^j, j ≤ dv, is a product of at most d of the x_i, so f(x₁) = 0 becomes an equation of degree ≤ d, solvable iff f has a root in K. Upper bound: condition (C_E) "some irreducible Z ∈ 𝒯 is stable under Gal(L*/E)" is monotone in E ⊆ L*. By Proposition 3.1, V(K) ≠ ∅ iff (C_E) holds for some subfield E ⊆ L* embeddable in K₀: if E embeds, a conjugate gE ⊆ K₀ ∩ L* and gZ is stable under Gal(L*/gE), then monotonicity; conversely take E = K₀ ∩ L*. With h₁, …, h_r the minimal polynomials of primitive elements of the subfields satisfying (C_E), V(K) ≠ ∅ iff h₁⋯h_r has a root in K (r = 0: map to the constant 1). The degree is at most B(v, d) := s(T!)·T!, where s(n) bounds the number of subgroups of a group of order ≤ n. Dependence only on the conjugacy classes: the procedure reads only which subfields of L* embed in K₀. For v = 1 the gcd over Q of the system has degree ≤ d; d = 1 is Gaussian elimination. ∎

**Corollary 3.3.** For K PAC of characteristic 0: (a) H10(K) is decidable iff Root(K) is. (b) Every fragment is decidable iff every Root_{≤B}(K) is decidable. (c) H10(K) is non-uniformly undecidable iff each Root_{≤B}(K) is decidable but Root(K) is not. (d) Some fragment is Σ⁰₁-hard iff some Root_{≤B}(K) is.

*Proof.* From Theorem 3.2 and Root_{≤B} ≤_m H10_{B,2}; for (a), H10(K) ≤_m Root(K) by the same disjunction. ∎

**Theorem 3.4 (linked models force uniformity).** Let S be a field of characteristic 0 with a linked Diophantine model of Z whose parameters are algebraic over Q. Then some fragment H10_{v,d}(S) is Σ⁰₁-hard.

*Proof.* Let U(a; x₁, …, x_ν) be a universal polynomial: {a ∈ N : ∃x ∈ Z^ν U(a; x) = 0} is Σ⁰₁-complete (DPRM; ν = 11 by Sun). Translate a straight-line program for U through the model, with the parameter a entering through the link applied to c = a·1_S: a positive-existential formula Φ(a; ᾱ) of fixed shape, with a as a coefficient, such that S ⊨ Φ(a; ᾱ) iff a is in the complete set. Conjunctions become systems, disjunctions products (S is a domain). Eliminate the algebraic parameters ᾱ: let Γ be the finite set of tuples of roots in S of their minimal polynomials. Existential types (with inequations) of members of Γ form an antichain: if tp(b̄) ⊆ tp(c̄), compactness gives an elementary extension S* and an embedding S → S* moving b̄ to c̄; it permutes Γ (whose size is first-order), and following the cycle gives tp(b̄) = tp(c̄). For each c̄ ∈ Γ of a different type choose an existential ψ_c̄ true of ᾱ, false of c̄; Ψ(x̄) = ⋀ m_i(x_i) = 0 ∧ ⋀ ψ_c̄(x̄). Then Φ(a; ᾱ) iff ∃x̄ (Ψ(x̄) ∧ Φ(a; x̄)), a template of fixed shape with Σ⁰₁-complete parameter set. ∎

## 4. A computable field with 1-complete H10 and all fragments decidable

Let P = Q^tr(√−1), Q^tr the field of totally real algebraic numbers. P is PAC (Pop, Annals 1996). P/Q is Galois and P contains all roots of unity: for ζ a root of unity, c = (ζ + ζ⁻¹)/2 is totally real with conjugates in [−1, 1], so s = √(1 − c²) is totally real and ζ = c + is.

**Lemma 4.1.** (a) For a finite Galois N ∋ i, P ∩ N is computable: Q^tr ∩ N is the fixed field of the normal subgroup generated by complex conjugation, and P ∩ N = (Q^tr ∩ N)(i). (b) For finite Galois N and any finite set γ of algebraic numbers in N, P(γ) ∩ N = (P ∩ N)(γ). So every finite extension of P has decidable root set.

*Proof.* (a) x ∈ N is totally real iff fixed by every conjugate of complex conjugation. N/(Q^tr ∩ N) is Galois, so Q^tr and N are linearly disjoint over Q^tr ∩ N, and E ↦ Q^trE is a bijection from fields between Q^tr ∩ N and N to fields between Q^tr and Q^trN, inverse L ↦ L ∩ N; apply it to E = (Q^tr ∩ N)(i). (b) Same correspondence for PN/P. ∎

**Lemma 4.2 (independence of prime radicands).** For an odd prime q, the classes of the rational primes in P^×/P^{×q} are F_q-linearly independent and nonzero.

*Proof.* Suppose c = ∏ ℓ^{e_ℓ}, 0 ≤ e_ℓ < q not all 0, is a q-th power in P. Raising to a suitable power and removing q-th powers we may assume some v_ℓ(c) = 1, so x^q − c is Eisenstein, and L_c = Q(ζ_q, c^{1/q}) has degree q(q − 1) and group the holomorph Z/q ⋊ (Z/q)^×. As P ⊇ μ and P/Q is Galois, L_c ⊆ P. Then L_c ∩ Q^tr is Galois of index ≤ 2 in L_c. A normal subgroup N of the holomorph with N ∩ Z/q = 1 commutes with Z/q ([N, Z/q] ⊆ N ∩ Z/q), and the centraliser of Z/q is Z/q, so N = 1; every other normal subgroup contains Z/q. So the Galois subfields of L_c are L_c and the subfields of Q(ζ_q). L_c ∩ Q^tr ≠ L_c (ζ_q is not real), and subfields of Q(ζ_q) have index ≥ q > 2. Contradiction. ∎

**Theorem 4.3.** Let q₁ < q₂ < … be the odd primes, X ⊆ N c.e., and K_X = P(ℓ_n^{1/q_n} : n ∈ X), where ℓ_n is any fixed computable sequence of primes (for instance ℓ_n = 2). Then K_X is a computable PAC field, H10(K_X) is c.e., X ≤₁ H10(K_X), and every fragment H10_{v,d}(K_X) is decidable. For X the halting set, H10(K_X) is 1-complete, hence computably isomorphic to H10(Z) (Myhill), while every fragment is decidable; K_X has no linked Diophantine model of Z, with any parameters; K_X is not bounded.

*Proof.* K_X is algebraic over the PAC field P, hence PAC (Fried–Jarden, Cor. 11.2.5). By Lemma 4.2, ℓ_n^{1/q_n} ∉ P, and by Kummer theory over P (μ ⊆ P), P(ℓ_n^{1/q_n} : n ∈ S)/P is abelian with group ∏_{n∈S} Z/q_n. K_X is the union of a c.e. chain of fields with decidable root sets (Lemma 4.1), hence a c.e. subfield of Q̄ and computably presentable, and H10(K_X) is c.e. If x^{q_m} − ℓ_m had a root in K_X with m ∉ X, it would generate a subextension of degree q_m of an extension of degree ∏_{n∈S} q_n (S ⊆ X finite), impossible. So m ↦ {x^{q_m} = ℓ_m} is a 1-reduction X ≤₁ H10(K_X). Fragments: let P_B = P(ℓ_n^{1/q_n} : n ∈ X, q_n ≤ B). K_X/P_B is abelian with finite subextensions of degree a product of primes > B. If α ∈ K_X has degree ≤ B over Q then [P_B(α) : P_B] ≤ B forces α ∈ P_B. So Root_{≤B}(K_X) = Root_{≤B}(P_B), decidable from the finite set X ∩ {n : q_n ≤ B} (Lemma 4.1). By Theorem 3.2 every fragment is decidable. No linked model: Theorem 3.4 would give a Σ⁰₁-hard fragment (parameters of K_X are algebraic). Unbounded: for an odd prime q, the fields K_X(ℓ^{1/q}) over primes ℓ not among the ℓ_n with q_n = q are infinitely many distinct cyclic extensions of degree q (Lemma 4.2; K_X/P has q-part generated by at most one radical). ∎

Galois data of K_X: characteristic 0, perfect, algebraic, PAC; Gal(K_X) is the closed normal subgroup of Gal(P) with quotient ∏_{n∈X} Z/q_n; root data undecidable only through which radicals are adjoined. Since K_X is unbounded, its theory is not simple (Chatzidakis), and whether K_X has an unlinked Diophantine model of Z is open.

So the answer to "can a Σ⁰₁-complete H10 be undecidable only non-uniformly?" is yes. Uniformity is a property of the problem with its syntax: H10(K_X) and H10(Z) are computably isomorphic as sets.

## 5. Realisation of bounded root data

**Lemma 5.1 (Galois-type uniformity).** Let M be finite Galois over Q, q an odd prime, D = q·disc(M(i)). If c > 0 is an integer with a prime factor ℓ ∤ D such that q ∤ v_ℓ(c), then c^{1/q} ∉ MP.

*Proof.* Ω_c = M(i)L_c. L_c is ramified at ℓ, M(i) is not, so L_c ∩ M(i) is a Galois subfield of L_c unramified at ℓ, hence ⊆ Q(ζ_q) (Lemma 4.2's list); so L_c ∩ M(i) = M(i) ∩ Q(ζ_q) =: F, independent of c, and Gal(Ω_c/Q) is the fibre product of Gal(M(i)/Q) and Gal(L_c/Q) over Gal(F/Q). Since MP ∋ ζ_q and MP/Q is Galois, c^{1/q} ∈ MP iff L_c ⊆ MP ∩ Ω_c = M(Ω_c ∩ P) (Galois correspondence for Ω_cP/P). Ω_c ∩ P = (Ω_c ∩ Q^tr)(i) is the fixed field of N(κ) ∩ Gal(Ω_c/Q(i)), with N(κ) the normal closure of complex conjugation κ. So c^{1/q} ∈ MP iff Gal(Ω_c/M) ∩ N(κ) ∩ Gal(Ω_c/Q(i)) ⊆ Gal(Ω_c/L_c). Coordinates (g, (b, a)) on the fibre product, with c^{1/q} the real root, give an isomorphism Gal(Ω_c/Q) → Gal(Ω_{c′}/Q) for any two admissible c, c′ (both projections to Gal(F/Q) factor through a); it preserves the three subgroups and sends κ = (κ|_{M(i)}, (0, −1)) to κ. So the answer is the same for all admissible c (an isomorphism of Galois data, not of fields). Taking c = ℓ for the infinitely many primes ℓ ∤ D, "yes" would put infinitely many independent classes (Lemma 4.2) into the finite exponent-q Kummer group of MP/P. So the answer is "no". ∎

**Theorem 5.2 (realisation).** Let (A_j)_{j≥1} be uniformly c.e., q₁ < q₂ < … a computable sequence of odd primes, and (j, x) ↦ ℓ_{j,x} a computable injection into the primes **with computable range**. Let K = P(ℓ_{j,x}^{1/q_j} : x ∈ A_j). Then K is a computable PAC field with c.e. H10, and:
1. x ∈ A_j iff x^{q_j} − ℓ_{j,x} has a root in K;
2. Root_{≤B}(K) ≡_tt ⊕_{q_j ≤ B} A_j for every B (in fact ≤_ptt);
3. ⊕_{q_j ≤ dv} A_j ≤_m H10_{v,d}(K) ≤_m Root_{≤B(v,d)}(K) ≤_tt ⊕_{q_j ≤ B(v,d)} A_j, for d ≥ 2;
4. H10(K) ≡_tt ⊕_j A_j.

*Proof.* PAC and computability as in Theorem 4.3. Kummer theory: Gal(K/P) ≅ ∏_j Hom(Γ_j, μ_{q_j}), Γ_j ⊆ P^×/P^{×q_j} generated by the ℓ_{j,x}, x ∈ A_j; the largest exponent-q_j subextension is P(Γ_j^{1/q_j}). (1): a root generates a degree-q_j cyclic extension, so ℓ_{j,x} ∈ Γ_j; by Lemma 4.2, x ∈ A_j. (2) upper bound: for L = Split(f), E = K ∩ LP is a finite abelian extension of P of degree dividing [L : Q], so only j with q_j ≤ deg f occur. E is the compositum of P(Δ_j^{1/q_j}), Δ_j ⊆ Γ_j the classes with a q_j-th root in LP. A class is c = ∏ ℓ_{j,x}^{e_x}, x ∈ A_j, 0 ≤ e_x < q_j; by Lemma 5.1 every ℓ_{j,x} with e_x ≠ 0 divides D_L. Hence f has a root in K iff it has one in K_L = P(ℓ_{j,x}^{1/q_j} : q_j ≤ deg f, ℓ_{j,x} | D_L, x ∈ A_j). Because the range is computable, the finitely many pairs (j, x) with ℓ_{j,x} | D_L are computable from f; the answer is a monotone function of the answers "x ∈ A_j". (3): Theorem 3.2 and (2). (4): (1), (2) and Corollary 3.3(a). ∎

Remark 5.3 (the range hypothesis is needed). With one index, q₁ = 3, A₁ = N and x ↦ ℓ_{1,x} an injective enumeration of a noncomputable c.e. set W of primes, x³ − ℓ has a root in K iff ℓ ∈ W, so Root_{≤3}(K) ≥_m W while ⊕A_j is computable.

## 6. Arithmetic sources and the fragment dichotomy

**Theorem 6.1 (a Σ⁰₁-hard fragment does not give an interpretation of Z).** There is a countable pseudo-finite field F of characteristic 0 such that H10_{1,2}(F) is Σ⁰₁-hard, while F interprets no structure whose theory has the strict order property, in particular not (Z, +, ·), even first-order with parameters.

*Proof.* Let p₀ < p₁ < … be the primes ≡ 1 mod 4 and Y the halting set. Let E_n be the compositum of the finite Galois extensions of Q unramified at p_n; then Q(√p_k) ⊆ E_n for k ≠ n and Q(√p_n) ∩ E_n = Q. Let ρ_n ∈ Gal(Q̄/Q) be the identity on E_n and −1 on √p_n (the fibre product over Q). On a finite Galois M only the ρ_n with p_n ramified in M act nontrivially, so σ = lim_k ∏_{n ≤ k, n ∉ Y} ρ_n exists, and √p_n is fixed by σ iff n ∈ Y. For each finite Galois M let A_M be the set of primes unramified in M with Frobenius class that of σ|_M; each A_M is infinite (Chebotarev) and A_{M′} ⊆ A_M for M ⊆ M′. Extend to a nonprincipal ultrafilter U on the primes; F′ = ∏ F_p/U is pseudo-finite of characteristic 0 (Ax). By Łoś and Dedekind's factorisation theorem (for p outside the finitely many primes dividing the discriminant and leading coefficient), f has a root in F′ iff σ fixes a root of f. Let F be a countable elementary substructure. Then n ∈ Y iff x² = p_n is solvable in F, so Y ≤₁ H10_{1,2}(F). F is pseudo-finite, so Th(F) is supersimple (Hrushovski; Chatzidakis–van den Dries–Macintyre), simple theories lack the strict order property (Shelah), simplicity is preserved by interpretations with parameters, and ≤ is definable in (Z, +, ·). ∎

So: linked model ⇒ Σ⁰₁-hard fragment (Theorem 3.4), and the converse fails, even for first-order interpretability.

**Theorem 6.2 (the dichotomy fails with a linked model of Z).** In this section coefficients may involve the constant T: for a ring R = K[T], H10_{v,d}(R) is the set of systems in Z[T][x₁, …, x_v] of x-degree ≤ d solvable in R.
(a) For any field K of characteristic 0 and d ≥ 1, H10_{1,d}(K[T]) ≡_tt Root_{≤d}(K), uniformly in K.
(b) Let Y be a c.e. set of primes of intermediate Turing degree (Friedberg–Muchnik), K_Y = Q(√p : p ∈ Y) and R = K_Y[T]. Then R is computable, H10(R) is 1-complete, R has a linked Diophantine model of Z with the constant T, every linear fragment is decidable, and H10_{1,2}(R) ≡_T Y. So the minimal undecidable shape is (1, 2), and that fragment is neither decidable nor complete.

*Proof.* (a) ≥: for nonconstant f ∈ Z[x], a solution x(T) ∈ K[T] of f(x) = 0 is constant (leading terms), so f(x) = 0 is solvable in K[T] iff f has a root in K. ≤: let g be the gcd in Q(T)[x] of a system (if all equations are 0 the answer is yes; if deg_x g = 0 it is no). Common roots in K[T] are roots of g. Roots of g in an algebraic closure that lie in K̄(T) lie in Q̄(T) (Q̄(T) is algebraically closed in K̄(T)); compute those in Q̄[T]. For such a root h, Gal(Q̄/Q) permutes the ≤ d roots of g, so the field Q(h) generated by the coefficients of h has degree ≤ d. The system is solvable in K[T] iff Q(h) embeds in K for some such h (if σ embeds Q(h) into K, σ(h) ∈ K[T] is a root of g): one Root query per h, of degree ≤ d.
(b) K_Y is a c.e. subfield of Q̄ with decidable membership in each finite stage, so R is computable and H10(R) c.e. By Miller–Shlapentokh (arXiv 1706.03302, Thm 4.3: for every integral domain D of characteristic 0 and x transcendental over D, Z is single-fold Diophantine over D[x], by a system with coefficients in Z[x]), the set {n·1 : n ∈ Z} is Diophantine in R with the constant T; this is a linked model (link the identity) and gives Σ⁰₁-hardness, so H10(R) is 1-complete. Linear systems over Z[T] are solvable in K_Y[T] iff in Q[T] (K_Y[T] is free, hence faithfully flat, over Q[T]), decided by Smith normal form. By (a), H10_{1,2}(R) ≡_tt Root_{≤2}(K_Y). A quadratic with nonzero leading coefficient has a root in the real field K_Y iff its discriminant is 0 or positive with squarefree part in the group generated by Y (Kummer theory over Q); so Root_{≤2}(K_Y) ≡_T Y, with p ∈ Y iff x² = p is solvable. ∎

Theorem 6.2 refutes "a ring with a linked Diophantine model of Z has every fragment decidable or 1-complete". The counterexample uses an infinitely generated constant field carrying root data. For finitely generated rings root sets are decidable, and the dichotomy remains open (it is open already for Z). Note that for systems the dichotomy over Z cannot be checked shape by shape from single-equation results: systems of quadratic equations are already universal, while single quadratic equations are decidable (Siegel; Grunewald–Segal).

## 7. Open problems

1. The exact permutation degree a system of shape (v, d) can see: it lies between dv and T(v, d).
2. Does the field K_X of Theorem 4.3 (or any computable unbounded PAC field with 1-complete H10 and decidable fragments) have an unlinked Diophantine model of Z?
3. Is there a computable bounded PAC field of characteristic 0 with 1-complete H10? (In characteristic p, F_p^(N) with N squarefree coding the halting set is one; all its fragments are decidable.)
4. Fragment dichotomy for finitely generated rings, already for Z: is every H10_{v,d}(Z) decidable or 1-complete?

## References

- J. Ax, The elementary theory of finite fields, Ann. of Math. 88 (1968).
- Z. Chatzidakis, Simplicity and independence for pseudo-algebraically closed fields (1999).
- Z. Chatzidakis, L. van den Dries, A. Macintyre, Definable sets over finite fields, J. reine angew. Math. 427 (1992).
- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
- M. Fried, M. Jarden, Field Arithmetic, 3rd ed., Springer 2008.
- F. Grunewald, D. Segal, How to solve a quadratic equation in integers, Math. Proc. Cambridge Philos. Soc. 89 (1981).
- J. Heintz, Definability and fast quantifier elimination in algebraically closed fields, Theoret. Comput. Sci. 24 (1983).
- E. Hrushovski, Pseudo-finite fields and related structures (2002).
- M. Jarden, A. Shlapentokh, On decidable algebraic fields, J. Symb. Logic (2017); arXiv 1502.03885.
- J. P. Jones, Universal Diophantine equation, J. Symb. Logic 47 (1982).
- R. Miller, A. Shlapentokh, On existential definitions of c.e. subsets of rings of functions of characteristic 0, arXiv 1706.03302.
- F. Pop, Embedding problems over large fields, Ann. of Math. 144 (1996).
- S. Shelah, Simple unstable theories, Ann. Math. Logic 19 (1980).
- C. L. Siegel, Zur Theorie der quadratischen Formen, Nachr. Akad. Wiss. Göttingen (1972).
- Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021).
