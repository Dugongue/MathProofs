# Galois sources of undecidability: separation from the arithmetic source, and non-uniform Hilbert's tenth problems

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md). Informal mathematics. "BB" = assuming Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q.

## 0. Definitions

Rings are commutative with 1, the language is (0, 1, +, −, ·), and H10(S) is the set of finite polynomial systems with integer coefficients solvable in S. Root(S) is the set of f ∈ Z[x] with a root in S, and Root_{≤N}(S) its restriction to deg f ≤ N. For a field K, K_0 denotes the relative algebraic closure of the prime field in K.

**Definition 0.1 (algebra-respecting reduction).** A reduction from H10(M) to H10(S) is *algebra-respecting* if it is induced by a Diophantine model of M in S (positive-existential interpretation; see DiophantineInterpretabilityBetweenRings, Def. 0.1), possibly with parameters. It is *linked* (for S of characteristic 0 and M = Z) if, in addition, the relation { (n·1_S, y) : n ∈ Z, y represents n } is Diophantine in S.

**Definition 0.2 (mechanisms).** Let S be a ring with H10(S) undecidable (with the constants under consideration).
- *Arithmetic source*: Z ≤_D S.
- *Residue inheritance*: S carries a henselian valuation with residue field k, k ≤_D S through O/m, and H10(k) is undecidable.
- *Galois source*: S is a field with H10(S) ≡_tt Root(S). This holds for all PAC fields of characteristic 0: Fried–Jarden, Field Arithmetic, elementary equivalence theorem; in the uniform tt-form, TameFieldsHilbertTenthTransfer, Theorem 1 and AlgebraicFieldsHilbertTenthSpectrum, Law 3. So the whole difficulty sits in which one-variable polynomials have roots.
- *Topological / group-theoretic source*: problems not of the form H10(S), e.g. membership in mapping-degree sets D(M, N), sections of families of curves, PL recognition, where c.e. sets are realised by a geometric construction rather than interpreted.

**Definition 0.3 (templates, fragments, uniformity).** A *template* is a finite system f(a_1, …, a_r; x_1, …, x_v) with integer coefficients. Its parameter set over S is Par_S(f) = { ā ∈ Z^r : f(ā; x̄) = 0 is solvable in S }. The *fragment* H10_{v,d}(S) is the set of systems in at most v unknowns, of degree at most d in the unknowns, with arbitrary integer coefficients.

H10(S) is *uniformly undecidable* if Par_S(f) is undecidable for some template f. It is *universally uniform* if some Par_S(f) is Σ1-hard. It is *non-uniformly undecidable* if H10(S) is undecidable but every Par_S(f) is decidable.

**Lemma 0.4.** For a field S, H10(S) is uniformly undecidable iff some fragment H10_{v,d}(S) is undecidable.

*Proof.* A template with v unknowns and degree d in them maps ā ↦ f(ā; x̄) computably into H10_{v,d}. Conversely, over a field the solvability of a system in v unknowns of degree ≤ d depends only on the span of its equations over the prime field. So every member of H10_{v,d}(S) is equivalent to a system of at most N = C(v+d, d) equations, i.e. an instance of the generic template whose parameters are the coefficients of N general equations. ∎

## 1. The arithmetic source forces uniformity

**Theorem 1.1 (PROVED).** Let S be a field of characteristic 0 with a linked Diophantine model of Z, with parameters algebraic over Q. Then some fragment H10_{v,d}(S) is Σ1-hard; in particular H10(S) is universally uniform.

*Proof.* Let U(a; x_1, …, x_ν) be a universal Diophantine polynomial over Z: { a ∈ Z : ∃x̄ ∈ Z^ν U(a; x̄) = 0 } is Σ1-complete (Davis–Putnam–Robinson–Matiyasevich; ν = 11 suffices, Sun 2021). Write U as a straight-line program. Its translation through the model, together with the linking formula Lift(c, y) applied to c = a·1_S, gives a p.e. formula Φ(c) with fixed shape such that S ⊨ Φ(a·1) ⟺ a is in the Σ1-complete set. Turning ∧ into systems and ∨ into products (S is a domain), Φ(c) is a template with the single parameter c, which enters through the coefficient a. The algebraic parameters of the model are eliminated by DiophantineInterpretabilityBetweenRings, Theorem 2.2; this adds a fixed formula, so the shape stays bounded. ∎

Examples of universal uniformity: Z, O_K (Z Diophantine; the model is the subset itself, hence linked), Q (BB), and Q((t)) and every henselian field with residue field Q (BB; the residue model of DiophantineInterpretabilityBetweenRings Theorem 3.1 is linked).

## 2. A Galois source at every degree, with no interpretation of Z

Fix odd primes 3 ≤ q_0 < q_1 < … (Corrected: oddness is needed, since q_m ≡ 2 mod q_n is impossible for q_n = 2 and ζ_2 is real) such that q_n ∤ q_m − 1 for all m ≠ n. Choose them inductively: q_m ≡ 2 mod q_n for every n < m, by Dirichlet's theorem and the Chinese remainder theorem; for n > m we have q_n > q_m − 1. Put ζ_n = ζ_{q_n}, β_n = 2^{1/q_n}, and L_n = Q(ζ_n, β_n). Then L_n/Q is Galois with group Z/q_n ⋊ (Z/q_n)^×, of order q_n(q_n − 1) (x^{q_n} − 2 is Eisenstein at 2). Write (b, a) for the element with β_n ↦ ζ_n^b β_n and ζ_n ↦ ζ_n^a.

**Lemma 2.1.** (a) (b, a) fixes some root of x^{q_n} − 2 iff a ≠ 1 or b = 0. (b) The Galois subfields of L_n are L_n and the subfields of Q(ζ_n). (c) Let E'_n be the compositum of all finite Galois extensions of Q of degree prime to q_n. Then L_m ⊆ E'_n for m ≠ n, and L_n ∩ E'_n = Q(ζ_n). (d) A finite Galois M/Q lies in E'_n iff q_n ∤ [M : Q].

*Proof.* (a) (b, a)(ζ^k β) = ζ^{ak+b} β, which is fixed iff (a − 1)k ≡ −b mod q_n. (b) A normal subgroup N with N ∩ Z/q = 1 commutes with Z/q, because [N, Z/q] ⊆ N ∩ Z/q. The centraliser of Z/q in its holomorph is Z/q, so N = 1. Every other normal subgroup contains Z/q. (d) Gal(E'_n/Q) is a subdirect product of q_n′-groups, hence pro-q_n′, and conversely. (c) [L_m : Q] = q_m(q_m − 1) is prime to q_n by the choice of the primes. L_n ∩ E'_n is a Galois subfield of q_n′-degree, so by (b) it lies in Q(ζ_n), and it contains Q(ζ_n) by (d). ∎

**Construction 2.2 (PROVED).** For each n, let τ_n ∈ Gal(Q̄/Q) be the identity on E'_n and act as (1, 1) on L_n. The two prescriptions agree on L_n ∩ E'_n = Q(ζ_n), where (1, 1) is trivial. Since E'_n and L_n are Galois, Gal(E'_n L_n/Q) is the fibre product over Gal(Q(ζ_n)/Q), so the prescription defines an element there, and it extends to Q̄.

τ_n can be chosen *computable, uniformly in n*. Fix a computable chain M_1 = L_n ⊆ M_2 ⊆ … of finite Galois extensions exhausting Q̄. Given g_{i−1} on M_{i−1}, choose g_i to be the first element of Gal(M_i/Q) that restricts to g_{i−1} and is the identity on M_i ∩ E'_n. The field M_i ∩ E'_n is computable: it is the fixed field of the subgroup generated by the Sylow q_n-subgroups. The two conditions are compatible on M_{i−1} ∩ E'_n by induction, and the fibre-product property of two Galois subfields gives existence.

For a set X ⊆ N let n_1 < n_2 < … enumerate N ∖ X and put τ_X = lim_k τ_{n_1} ⋯ τ_{n_k}. On any finite Galois M, τ_n|M = id as soon as q_n ∤ [M : Q] (Lemma 2.1(d)). So the restrictions stabilise and the limit exists. Moreover:

- (i) τ_X|L_m = (1, 1) if m ∉ X and = id if m ∈ X (Lemma 2.1(c)). Hence by 2.1(a), x^{q_m} − 2 has a root in Q̄(τ_X) iff m ∈ X.
- (ii) If deg f ≤ B and M_f is the splitting field, then [M_f : Q] divides |S_B|, so only n with q_n ≤ B contribute. Therefore τ_X|M_f = ∏_{n ∉ X, q_n ≤ B, increasing} τ_n|M_f. It follows that Root_{≤B}(Q̄(τ_X)) is computable from the finite set X ∩ { n : q_n ≤ B }, and Root(Q̄(τ_X)) ≤_T X.

**Lemma 2.3 (pseudo-finite realisation; PROVED).** For every σ ∈ Gal(Q̄/Q) there is a pseudo-finite field F of characteristic 0 with Root(F) = Root(Q̄(σ)), and F can be taken countable.

*Proof.* For each finite Galois M/Q let A_M be the set of primes p unramified in M whose Frobenius class is the conjugacy class of σ|M. Each A_M is infinite (Chebotarev), and A_{M′} ⊆ A_M for M ⊆ M′, so the A_M generate a filter of infinite sets. Extend it to a nonprincipal ultrafilter U on the primes and let F_U = ∏ F_p / U, which is pseudo-finite of characteristic 0 (Ax). By Łoś, f ∈ Root(F_U) iff { p : f has a root mod p } ∈ U. For p ∈ A_{M_f} not dividing disc(f)·lc(f), f has a root mod p iff Frob_p has a fixed point on the roots (Dedekind), iff σ|M_f does (conjugation invariance). So Root(F_U) = Root(Q̄(σ)). A countable elementary substructure has the same theory. ∎

**Lemma 2.4 (bounded root data suffice for a template; PROVED modulo standard effective algebraic geometry).** For every v, d there is N(v, d) such that, for every PAC field K of characteristic 0 and every system V of degree ≤ d in v unknowns with integer coefficients, whether V(K) ≠ ∅ is computable from V and Root_{≤N(v,d)}(K), uniformly.

*Proof.* The tt-reduction of TameFieldsHilbertTenthTransfer, Theorem 1 (Steps 1–3) uses a finite Gal(Q̄/Q)-stable tree 𝒯(V) of closed subsets of V_{Q̄}, closed under irreducible components, singular loci and intersections of components. It also uses a finite Galois L* containing the fields of definition of its members, and asks Root about primitive elements of the subfields of L*. Effective Bezout bounds (Heintz 1983) bound the number and degrees of components, singular loci and intersections in terms of (v, d), and the tree has depth ≤ v. So |𝒯(V)| ≤ T(v, d), and each field of definition F_Y has degree ≤ T(v, d) over Q, because its conjugates are members of the tree. So [L* : Q] ≤ (T!)^T =: N(v, d), and every Root-query has degree ≤ N(v, d). ∎

**Theorem 2.5 (Galois source at every Turing degree; PROVED).** For every X ⊆ N there is a countable pseudo-finite field F_X of characteristic 0 such that:

1. H10(F_X) ≡_T X, and X ≤_1 H10(F_X) via m ↦ "∃x x^{q_m} = 2";
2. every fragment H10_{v,d}(F_X) is decidable, so H10(F_X) is non-uniformly undecidable when X is noncomputable;
3. Th(F_X) is supersimple. Hence no structure whose theory has the strict order property can be interpreted in F_X, not even first-order and with parameters. In particular Z, Q, every ordered field, Q_p and Q((t)) are not ≤_D F_X.

*Proof.* Let F_X be the field of Lemma 2.3 for σ = τ_X. (1) H10(F_X) ≡_tt Root(F_X) (PAC; see Definition 0.2) and Root(F_X) = Root(Q̄(τ_X)) ≡_T X, by Construction 2.2(i), (ii). (2) By Lemma 2.4, H10_{v,d}(F_X) is decidable from Root_{≤N(v,d)}(F_X), which is computable by 2.2(ii). (3) Pseudo-finite fields are supersimple of SU-rank 1 (Hrushovski; Chatzidakis–van den Dries–Macintyre). Simple theories do not have the strict order property (Shelah). Interpretations with parameters preserve simplicity. Th(Z, +, ·) has the strict order property (≤ is definable). Q interprets Z (J. Robinson), and Q((t)) interprets Q through its residue field. Corrected: the original sentence said that Q_p interprets Q "via Q ⊆ Q_p"; that is false (Q is not definable in Q_p; Th(Q_p) is NIP while Q interprets Z, which has the independence property). The conclusion for Q_p stands for a different reason: the formula v(x) < v(y) (with Z_p existentially definable) is a strict partial order with infinite chains p, p², p³, …, so Th(Q_p) has the strict order property. ∎

Audit addition (2026-12-07): Galois data of F_X and the comparison with Ax. F_X has characteristic 0, is perfect, PAC, with absolute Galois group Ẑ (pseudo-finite), hence bounded. Its algebraic part is isomorphic to Q̄(τ_X), whose absolute Galois group is the procyclic closure of ⟨τ_X⟩. The set X is carried exactly by the isomorphism type of the algebraic part, i.e. by the conjugacy class of the procyclic subgroup ⟨τ_X⟩ in Gal(Q̄/Q), equivalently by Root(F_X). By Ax (Fried–Jarden, Ch. 20) the complete theory of F_X in the ring language without parameters is axiomatised by the pseudo-finite axioms plus the root diagram, so Th(F_X) ≡_T Root(F_X) ≡_T X: the whole theory, not only H10, has degree X. This does not conflict with Ax's decidability theorem, which concerns the common theory of all pseudo-finite fields of characteristic 0; a single pseudo-finite field has decidable theory iff its algebraic part has decidable root set. F_X is not claimed to be computable.

**Corollary 2.6 (mechanism separation; PROVED).** Take X = K, the halting set. Then

  H10(Z) ≤_1 H10(F_K) ≤_T H10(Z),

so the two problems have the same Turing degree and the first one-one reduces to the second. Yet no algebra-respecting reduction from H10(Z) to H10(F_K) exists, and Z is not even first-order interpretable in F_K with parameters. The undecidability of H10(F_K) has a Galois source and provably no arithmetic source. Moreover H10(Z) is universally uniform (11 unknowns suffice, Sun; alternatively degree 4 with 58 unknowns over N, Jones), while H10(F_K) is non-uniform: every fragment is decidable. Corrected: the original read "variables 11, degree 4 suffice", which asserts that the single shape (11 unknowns, degree 4) is undecidable; that is not known.

Remarks. (a) Since H10(F_X) ≡_tt Root(F_X) ≤_T X, Turing degree alone never decides the structural tier: at the degree 0′ both tiers occur (Z and F_K). Below 0′ only the non-arithmetic tier occurs for fields algebraic over the prime field, by DiophantineInterpretabilityBetweenRings Cor. 2.3, and for parameter-free models in general. Corrected: the original stated this without the restriction. It is false for non-algebraic fields with parameters: Q^rc(t) (Q^rc the real algebraic numbers) is computable, its parameter-free H10 equals H10(Q^rc) and is decidable (Q^rc is large, hence existentially closed in Q^rc((t))), yet Z is Diophantine in it with the parameter t (Denef 1978 for rational function fields over formally real fields). (b) For X non-c.e., H10(F_X) is not c.e. (it 1-computes X), so F_X has no listable presentation and F_X ≰_D Z. With X = K ⊕ K̄ this gives a countable field that is ≤_D-incomparable with Z and has H10(Z) ≤_1 H10(F_X).

## 3. A computable field whose H10 is computably isomorphic to H10(Z) and non-uniform

**Theorem 3.1 (PROVED).** Let P = Q^tr(√−1), the field of totally real algebraic numbers with i adjoined. For a c.e. set X ⊆ N, put K_X = P(β_n : n ∈ X). Then:

1. K_X is PAC, and H10(K_X) is c.e. with X ≤_1 H10(K_X). So for X = K (the halting set) H10(K_X) is 1-complete, and by Myhill's theorem computably isomorphic to H10(Z);
2. Root_{≤B}(K_X) is computable for every B (not uniformly in B), so every fragment H10_{v,d}(K_X) is decidable and H10(K_X) is non-uniformly undecidable;
3. K_X has no linked Diophantine model of Z, with any parameters.

*Proof.* P is PAC (Pop, Annals 1996), and algebraic extensions of PAC fields are PAC, so K_X is PAC.

P contains every root of unity: ζ = c + i s with c = (ζ + ζ⁻¹)/2 totally real and s = √(1 − c²) totally real, since every conjugate of 1 − c² is ≥ 0. Root(P) is decidable: for a finite Galois N ∋ i, the field Q^tr ∩ N is the fixed field of the normal subgroup generated by the complex conjugations, so P ∩ N is computable. For any finite extension P(γ), P(γ) ∩ N = (P ∩ N)(γ) for N Galois containing γ, by the Galois correspondence for PN/P. So Root of each finite extension of P is decidable.

β_n ∉ P: otherwise, since μ ⊂ P and P/Q is Galois, L_n ⊆ P. Then L_n ∩ Q^tr has index ≤ 2 in L_n and is Galois, so by Lemma 2.1(b) it is L_n or lies in Q(ζ_n). The first is impossible (ζ_n is not real) and the second has index ≥ q_n > 2. By Kummer theory over P (which contains μ), P(β_n : n ∈ S)/P is abelian with group ∏_{n∈S} Z/q_n. The primes q_n are distinct, so each subextension has degree a product of some q_n.

(1) x^{q_m} − 2 has a root in K_X iff m ∈ X: if m ∉ X, a root would generate a degree-q_m subextension of an extension whose group has no q_m-part. H10(K_X) is c.e.: K_X is the union of the increasing c.e. chain P(β_n : n ∈ X_s), and solvability in each stage is c.e. (search algebraic points and test membership decidably). 1-completeness for X = K and Myhill's theorem follow.

(2) Let P_B = P(β_n : n ∈ X, q_n ≤ B). Then K_X/P_B is abelian, and all its finite subextensions have degree a product of primes > B. If α ∈ K_X has [Q(α) : Q] ≤ B, then [P_B(α) : P_B] ≤ B forces α ∈ P_B. So Root_{≤B}(K_X) = Root_{≤B}(P_B), which is decidable given the finite set X ∩ { n : q_n ≤ B }. Lemma 2.4 then decides every fragment.

(3) A linked model gives a Σ1-hard fragment by Theorem 1.1 (its parameters are algebraic, as K_X is), contradicting (2). ∎

So the answer to "can a Σ1-complete problem be undecidable only non-uniformly?" is **yes**. Uniformity is a property of the problem together with its syntax (templates), and it is not invariant under computable isomorphism of the underlying sets: H10(K_K) and H10(Z) are computably isomorphic.

Whether K_X has an *unlinked* Diophantine model of Z is **OPEN**. Corrected: the original said K_X is "not known to be bounded". It is in fact **unbounded**: for an odd prime q different from all q_n (n ∈ X), the fields K_X(ℓ^{1/q}), ℓ prime, are infinitely many distinct cyclic extensions of degree q (Lemma 4.1 of BoundedGaloisDataGovernFixedShapeHilbertTenth gives independence over P, and K_X/P has no q-part). By Chatzidakis (1999), a PAC field with simple theory is bounded, so Th(K_X) is not simple and the argument of Theorem 2.5(3) is unavailable for a definite reason, not for lack of information.

Audit addition (2026-12-07): Galois data of K_X. Characteristic 0, perfect, algebraic; PAC because P = Q^tr(√−1) is PAC (Pop 1996; source not re-read) and algebraic extensions of PAC fields are PAC; Gal(K_X) is the closed normal subgroup of Gal(P) with quotient ∏_{n∈X} Z/q_n; P has decidable root set, and the non-decidability enters only through which radicals 2^{1/q_n} are adjoined.

## 4. Residue inheritance is not an independent mechanism

**Proposition 4.1.**
- (a) (BB) For Q((t)), residue inheritance composes with the arithmetic source of Q into an arithmetic source: Z ≤_D Q((t)) without parameters (DiophantineInterpretabilityBetweenRings, Theorem 3.1). PROVED.
- (b) For F = F_X of Theorem 2.5, the field F((t)) satisfies H10(F((t))) = H10(F) as sets (F is PAC, hence large, hence existentially closed in F((t)) by Pop). Its residue field is ≤_D F((t)) with the constant t (O = {x : 1 + t x² is a square}, m = tO). F((t)) does not interpret Z: an equicharacteristic-0 henselian field is NTP2 iff its residue field is (Chernikov–Hils, Israel J. Math. 2014; value group Z is NIP), pseudo-finite fields are simple, hence NTP2, and true arithmetic has TP2 (the formula "the y-th entry of the sequence coded by x is z" witnesses it). PROVED, with the Chernikov–Hils transfer cited and not re-derived.

So residue inheritance transmits whichever source the residue field has, arithmetic or Galois. As a tier it is redundant: the source is determined by the residue field.

## 5. Placement of the stock

| Problem | Source | Uniform? | Status |
|---|---|---|---|
| H10(Z), H10(O_K) | arithmetic (Z Diophantine) | universal (Z: 11 unknowns, or degree 4 with 58 unknowns; corrected from "11 unknowns, degree 4") | KNOWN |
| H10(Q) | arithmetic | universal | BB |
| H10(Q((t))), every henselian field with residue field Q | residue → arithmetic, parameter-free, linked | universal | BB, PROVED here |
| H10 of F_q[t], F_q(t), Q(t), R(t), C[z], C(t_1,t_2) with their constants | arithmetic with transcendental constants; parameter-free H10 of R(t), C(t_1,t_2) is decidable | uniform for F_q[t] (DPRM) and C[z] (Z Diophantine subset, linked through Z ⊆ C[z]); others OPEN | KNOWN / OPEN |
| H10 of algebraic PAC fields, pseudo-finite F_X, K_X | Galois; no arithmetic source when H10 ≱ 0′, or (F_X) at every degree | non-uniform (F_X, K_X) | PROVED |
| PRC fields with H10 ≡_T C for a set C of primes (TameFieldsHilbertTenthTransfer) | Galois-type (local-closure data), no arithmetic source when C ≱ 0′ (algebraic case, Cor. 2.3 of the companion package) | OPEN | PROVED / OPEN |
| degree sets D(M, N), sections over curves, PL recognition | topological / group-theoretic realisation of c.e. sets | not an H10 problem; Definition 0.1 does not apply | taxonomy only |

## 6. Conjectures and open questions

- **Conjecture 6.1 (finitely generated rings have arithmetic sources).** If R is a finitely generated ring or a finitely generated field and H10(R) is undecidable, then Z ≤_D R with parameters. Evidence: Z, O_K, Q (BB), F_q(t), number fields as far as known, function fields of curves over finite fields (Pheidas, Videla, Shlapentokh, Eisenträger), every case in which undecidability of a finitely generated ring is known. The Galois source needs infinitely much root data and cannot occur in a finitely generated field: for those Root is decidable. Falsifiable by a finitely generated ring with undecidable H10 whose theory is simple, or which is non-uniform.
- **Conjecture 6.2 (uniformity dichotomy).** For a finitely generated field K of characteristic 0, H10(K) is undecidable iff it is universally uniform. This would follow from 6.1 together with linkedness, which is automatic when Z is a Diophantine subset.
- **Q1.** Does K_X (Theorem 3.1) have an unlinked Diophantine model of Z? Is there a computable PAC field whose theory is simple and whose H10 is 1-complete? (This needs a computably presentable bounded PAC algebraic field with c.e. root set of degree 0′.) Audit answer (2026-12-07): yes in positive characteristic. F_p^(N_K), with N_K the squarefree Steinitz number coding the halting set (HilbertTenthDegreesOfComputableFields, Theorem 2.2), is computable and pseudo-finite, hence has a simple theory, and its H10 is 1-complete with every fragment decidable. In characteristic 0 the question stays open.
- **Q2.** Is there a meaningful algebra-respecting reducibility for the topological stock (degree sets, π1 realisation) under which the arithmetic source provably does or does not occur?
