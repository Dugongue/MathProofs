# Diophantine interpretability between rings: tiers, obstructions and a Hasse diagram

Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Informal mathematics. Audit notes are marked "Corrected:" or "Audit note:". Statements that use "assuming Bhargava–Burungale" rely on: Z is a Diophantine subset of Q (Bhargava–Burungale, arXiv 2611.16130).

## 0. Conventions

Rings are commutative with 1. The language is L = (0, 1, +, −, ·). A formula is *positive existential* (p.e.) if it is built from equations by ∧, ∨ and ∃. In a domain, ∨ is a product and ∧ a system, so a p.e. formula is equivalent to ∃ȳ (f_1 = … = f_m = 0). In a field, x ≠ 0 ⟺ ∃y (xy = 1), so existential and p.e. formulas coincide. H10(R) is the set of p.e. sentences (equivalently, finite systems with integer coefficients) true in R. Th∃(R, ā) is the set of existential sentences with parameters ā true in R.

**Definition 0.1 (Diophantine model).** Let M be a structure in a finite language and S a ring, ā a finite tuple from S. A *Diophantine model of M in S over ā* consists of k ≥ 1 and p.e. formulas with parameters ā

- δ(x̄) (domain, x̄ a k-tuple), ε(x̄, ȳ) (equality),
- one formula for each relation symbol of M and for the graph of each function symbol and constant,

such that ε restricted to δ(S) is an equivalence relation compatible with the other formulas, and the quotient structure is isomorphic to M. Write M ≤_D S (parameters allowed) and M ≤_D^∅ S (no parameters). Equality need not be literal, the domain may consist of tuples, and the complement of nothing is required to be p.e.

"Z is a Diophantine subset of S" is the special case k = 1, ε literal equality, ring operations literal. The point of Definition 0.1 is that it is strictly weaker (Section 3).

**Lemma 0.2.** ≤_D and ≤_D^∅ are preorders. If M ≤_D S over ā then the p.e. theory of M m-reduces to Th∃(S, ā); in particular H10(Z) ≤_m Th∃(S, ā) whenever Z ≤_D S over ā.

*Proof.* Substitution: replace each variable of the inner model by a k-tuple, each atomic formula by its defining p.e. formula, and relativise quantifiers to δ. P.e. formulas are closed under this substitution, and it preserves truth by construction. ∎

## 1. Listable structures: the collapse, and what (U) versus (Z) really is

A structure is *listable* if it has a presentation with c.e. domain (a subset of N), c.e. equality (a congruence), and c.e. graphs of the basic operations and relations.

**Theorem 1.1 (KNOWN, Pasten, arXiv 2012.14054, Theorem 3.13).** A structure M is p.e. interpretable in the semiring N (equivalently in Z, since N is Diophantine in Z by Lagrange and Z ≤_D^∅ N by pairs) if and only if M is listable.

**Corollary 1.2 (collapse).** If S is a listable ring and Z ≤_D S (with parameters from S, each of which is named by a constant in a listable presentation), then S ≡_D Z. The ≡_D-class of Z is the top of the listable rings and contains every listable ring that has a Diophantine model of Z.

Members of the top class on the list of this study (each with the language or parameters indicated; all KNOWN):

| Ring | Why Z ≤_D | Source |
|---|---|---|
| Z[i], every O_K | Z Diophantine in O_K | Denef 1975 (imaginary quadratic), Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman (all number fields) |
| Q | Z Diophantine in Q | assuming Bhargava–Burungale |
| F_q[t] (constant t) | DPRM holds | Demeyer, Invent. Math. 2007 |
| F_q(t) (constant t) | p.e. model of (N, +, ·) via Pheidas's relation x \|_p y | Pheidas (odd p), Videla (p = 2); multiplication p.e. in (N, +, \|_p) by Pheidas (see Pasten, Thm 5.33, 5.36) |
| Q(t), K(t) for K formally real and countable (constant t) | Diophantine model of Z | Denef, Trans. AMS 242 (1978), as recorded in the literature; not re-derived here |

Corrected (audit 2026-12-07): for "Z Diophantine in O_K" (a Diophantine *subset*, as used in Proposition 1.3 and Lemma 1.4) the source is Koymans–Pagano, arXiv 2412.01768, Theorem 1.2. Alpöge–Bhargava–Ho–Shnidman, arXiv 2501.18774, Corollary 1.2, states only that Z has a Diophantine *model* over O_K; that suffices for the ≡_D statements of this table but not, as stated, for Proposition 1.3. Bhargava–Burungale (arXiv 2611.16130, Theorem A and Corollary 1.2) give a parameter-free definition by a polynomial with integer coefficients, and the full DPRM property for Q; so Q is in (U) assuming their theorem, without appeal to Pasten Prop. 4.12.

Consequences for the proposed tiers (U) "Diophantine-universal" and (Z) "models Z but DPRM fails":

1. They are **not** distinguished by ≤_D on listable rings: all of the above are ≡_D Z.
2. By Pasten's Theorem 4.10, for a uniquely listable infinite structure in which = is p.e.-definable, DPRM holds iff the structure is p.e. **bi**-interpretable with N. So the honest definition is: (U) = p.e. bi-interpretable with N; (Z) = p.e. mutually interpretable with N but not bi-interpretable. The distinction is about the *isomorphism* between the given ring and its interpreted copy inside Z being Diophantine, not about strength.
3. Placement: Q is in (U) assuming Bhargava–Burungale (Pasten Prop. 4.12). O_K with a constant for each of a set of ring generators is in (U) (Pasten Prop. 4.13 plus the cited theorems). F_q[t] with constant t is in (U) (Demeyer). F_q(t) and Q(t) with constant t are in (Z), and are in (U) iff F_q[t], respectively Q[t], is Diophantine in them (Pasten Props. 4.14, 4.15); both are open.

**Proposition 1.3 (an element of (Z) ∖ (U); PROVED, elementary).** In the plain language L (no constant for i), Z[i] satisfies Z ≤_D^∅ Z[i] but does not have the DPRM property. The same holds for every O_K with Aut(K) ≠ 1, in the plain language L.

*Proof.* DPRM fails: complex conjugation (resp. any σ ≠ 1 in Aut(K)) is an automorphism of the L-structure, so every ∅-definable set is σ-invariant; the c.e. set {i} (resp. {α} for α with σα ≠ α) is not. For Z ≤_D^∅ it suffices that Z is ∅-Diophantine, which follows from the known Diophantine definitions with parameters and Lemma 1.4. ∎

**Lemma 1.4 (automorphism elimination; PROVED).** Let K be a number field and S ⊆ O_K^n a set invariant under Aut(K). If S is Diophantine in O_K with parameters, then S is Diophantine without parameters. The same holds with K in place of O_K.

*Proof.* Let S = φ(O_K, ā). Let f_i be the minimal polynomial of a_i and Γ the finite set of tuples b̄ ∈ O_K^k with f_i(b_i) = 0. By Lemma 2.1 below there are existential formulas ψ_c̄ (c̄ ∈ Γ with a different existential type) true of ā and false of c̄; put Ψ(x̄) := ∧ f_i(x_i) = 0 ∧ ∧ ψ_c̄(x̄). In O_K the relation x ≠ 0 is Diophantine without parameters (standard; Denef–Lipshitz 1978, see also Pasten §4.5), so Ψ, whose conjuncts are existential formulas possibly containing ≠, is equivalent to a p.e. formula. Then ∃x̄ (Ψ(x̄) ∧ φ(y, x̄)) defines the union of φ(O_K, b̄) over the b̄ ∈ Γ with the same existential type as ā. For such b̄, the proof of Lemma 2.1 gives an embedding ι of O_K into an elementary extension O_K* with ι(ā) = b̄. Every element of O_K* that is integral over Z lies in O_K (the number of roots of each monic integer polynomial is first-order and the same in both), so ι maps O_K into O_K and extends to a field embedding K → K, which is an automorphism σ. Hence φ(O_K, b̄) = σ(φ(O_K, ā)) = σ(S) = S. For K the same argument works with "algebraic" in place of "integral". ∎

Remark 1.5. Characteristic is no ≤_D obstruction on listable rings: F_p ≤_D Z (quotient by pZ), and Q ≤_D F_q(t) because Q is listable, hence Q ≤_D Z ≤_D F_q(t).

## 2. Parameter elimination, and fields that cannot model Z

**Lemma 2.1 (existential types of roots form an antichain; PROVED).** Let R be a domain, f_1, …, f_k ∈ Z[x] nonzero, and Γ = { b̄ ∈ R^k : f_i(b_i) = 0 for all i } (a finite set). For b̄ ∈ Γ let tp(b̄) be the set of existential L-formulas true of b̄ in R. If tp(b̄) ⊆ tp(c̄) for b̄, c̄ ∈ Γ, then tp(b̄) = tp(c̄), and there is an embedding ι of R into an elementary extension R* with ι(b̄) = c̄.

*Proof.* Let Σ be the elementary diagram of R in constants (r)_{r∈R}, together with the atomic diagram of R in fresh constants (d_r), and the equations d_{b_i} = c_i. A finite part of the d-diagram is a quantifier-free ψ(b̄, r̄) true in R; then ∃ȳ ψ(b̄, ȳ) ∈ tp(b̄) ⊆ tp(c̄), so ψ(c̄, s̄) holds in R for some s̄, and R itself interprets the finite part. By compactness Σ has a model R*; it is an elementary extension of R, and r ↦ d_r is an embedding ι with ι(b̄) = c̄.

The statement "there are exactly |Γ| tuples with f_i(x_i) = 0" is first-order, so Γ(R*) = Γ. As ι is injective it permutes Γ; call the permutation π, with π(b̄) = c̄. Existential formulas are preserved by embeddings and R ≼ R*, so tp(ē) ⊆ tp(πē) for every ē ∈ Γ. Following the cycle of π through b̄ gives tp(b̄) ⊆ tp(πb̄) ⊆ … ⊆ tp(π^m b̄) = tp(b̄). ∎

(The same lemma, stated for single algebraic elements of fields, is proved in the package HilbertTenthResidueCores, §1; it is recorded here in the form needed.)

**Theorem 2.2 (parameter elimination; PROVED).** Let R be a domain and ā a tuple of elements algebraic over the prime ring. Then Th∃(R, ā) ≤_1 Th∃(R), by a reduction that depends on ā (and on R) but adds a fixed formula.

*Proof.* With Γ as in Lemma 2.1 (f_i the minimal polynomials, made integral), choose for every c̄ ∈ Γ with tp(c̄) ≠ tp(ā) a formula ψ_c̄ ∈ tp(ā) ∖ tp(c̄); it exists by Lemma 2.1. Let Ψ(x̄) = ∧ f_i(x_i) = 0 ∧ ∧_c̄ ψ_c̄(x̄). For existential φ: R ⊨ φ(ā) ⟺ R ⊨ ∃x̄ (Ψ(x̄) ∧ φ(x̄)). Left to right take x̄ = ā. Right to left: a witness c̄ ∈ Γ satisfies every ψ, so tp(c̄) = tp(ā), so φ(x̄) ∈ tp(ā). The map φ ↦ ∃x̄(Ψ ∧ φ) is injective after padding. ∎

Audit note (2026-12-07): here Th∃ is the full existential theory, and negated atomic formulas are allowed. The formulas ψ_c̄ may contain inequations, and Lemma 2.1 needs them: with positive-existential types only, the map ι is merely a homomorphism, not an embedding, and the permutation argument fails. So the positive-existential version, H10(R, ā) ≤_1 H10(R), follows only when x ≠ 0 is positive-existentially definable in R. That holds in every field (via xy = 1), and by classical results in Z, O_K and D[T]. It is the form used in Corollary 2.3, where K is a field, so Th∃(K) = H10(K) up to ≤_m.

**Corollary 2.3 (no Diophantine model of Z below 0′; PROVED).** Let K be a field algebraic over its prime field. If Z ≤_D K with any parameters, then H10(Z) ≤_m H10(K); hence 0′ ≤_T H10(K). Consequently none of the following has a Diophantine model of Z, with or without parameters:

1. the computable algebraic fields whose H10 has intermediate c.e. degree (constructed in the package HilbertTenthDegreesOfComputableFields; existence is not re-proved here);
2. the algebraic PAC fields K_D of AlgebraicFieldsHilbertTenthSpectrum with H10(K_D) ≡_T D for D ≱_T 0′;
3. comeager many and Haar-almost all Q̄(σ) (σ ∈ Gal(Q̄/Q)^e), whose H10 is noncomputable but does not compute 0′ (same package, Laws 5–6).

More generally K has no Diophantine model of any structure M whose p.e. theory is ≥_m 0′.

*Proof.* Lemma 0.2 gives H10(Z) ≤_m Th∃(K, ā), and Theorem 2.2 gives Th∃(K, ā) ≤_1 Th∃(K) = H10(K) (field). ∎

**Proposition 2.4 (the algebraicity hypothesis is needed; PROVED from known results).** H10(R(t)) (no parameters) equals H10(R), hence is decidable (Tarski), although Z ≤_D R(t) with the parameter t (Denef 1978).

*Proof.* R is large and existentially closed in R((t)) ⊇ R(t) (Pop), so a parameter-free existential sentence true in R(t) is true in R, and conversely R ⊆ R(t). ∎

So for transcendental parameters the H10-degree of the parameter-free problem says nothing about ≤_D; the correct invariant is Th∃(S, ā).

## 3. Q((t)) has a parameter-free Diophantine model of Z (assuming Bhargava–Burungale), though Z is not a Diophantine subset

**Theorem 3.1 (PROVED; uses Anscombe–Fehm).** Let (K, v) be a henselian valued field with residue field Q (for example Q((t)), the henselisation of Q(t) at t, Hahn fields Q((t^Γ)), the Puiseux field ⋃_n Q((t^{1/n}))). Then Q ≤_D^∅ K, by the residue map. Assuming Bhargava–Burungale, Z ≤_D^∅ K, and the model is *linked*: the rational integer n ∈ K represents the integer n.

*Proof.* (a) The valuation ring O is defined in K by an existential L-formula without parameters: Anscombe–Fehm (Proc. LMS 2017, arXiv 1602.01233), Proposition 6.1(6) (Q has no embedded residue) and Corollary 6.2, which give one ∃-formula defining the valuation ring uniformly in henselian nontrivially valued fields with residue field Q.

(b) The maximal ideal is m = { x ∈ O : ∃y (y² = 1 + x⁴) }. Indeed, if x ∈ m then 1 + x⁴ ≡ 1 mod m and the polynomial Y² − (1 + x⁴) has the simple residue root 1 (characteristic 0), so Hensel's lemma gives y. Conversely let x ∈ O ∖ m, with residue r ∈ Q^×, and suppose y² = 1 + x⁴. Then v(y) = 0 and the residue s of y satisfies s² = 1 + r⁴. Writing r = a/b gives (sb²)² = a⁴ + b⁴ with ab ≠ 0, contradicting Fermat's theorem that X⁴ + Y⁴ = Z² has no solution in integers with XY ≠ 0. (Anscombe–Fehm Corollary 6.12 gives existential definability of m in F((t)) for every non-large F; the formula above is an explicit instance.)

(c) The model: domain O, equivalence x − y ∈ m, and + and · literal. The quotient is O/m ≅ Q. All formulas are p.e. without parameters.

(d) Composing with a Diophantine definition φ of Z in Q: the domain becomes { x ∈ O : ∃ȳ ∈ O^r with φ's polynomial ∈ m }. Precisely, if Z = { r ∈ Q : ∃ȳ ∈ Q^s, g(r, ȳ) = 0 } then { x ∈ O : res(x) ∈ Z } = { x ∈ O : ∃ȳ ∈ O^s, g(x, ȳ) ∈ m }, because every rational witness lifts to O. Linkedness: the residue of n·1_K is n. ∎

**Proposition 3.2 (KNOWN ingredients).** For K as in 3.1, Z is not a Diophantine subset of K, even with arbitrary parameters from K.

*Proof.* Henselian nontrivially valued fields are large (Pop), K is perfect, and by Fehm (Subfields of ample fields I, Cor. 8) a perfect large field has no proper infinite existentially definable subfield (parameters allowed). If Z were Diophantine, Q = { a/b : a, b ∈ Z, b ≠ 0 } would be. Q ≠ K since Q is not large. ∎

So the proposed tier (N) "undecidable with no Diophantine model of Z" does **not** contain Q((t)) (assuming Bhargava–Burungale): Q((t)) models Z parameter-free, by a linked model, while Z is not a Diophantine subset. The distinction "subset versus model" is genuine on uncountable fields. Section 2 and the companion package GaloisSourcesOfUndecidability exhibit the members of (N) that do exist.

Remark 3.3. Q is **not** existentially closed in Q((t)), even for parameter-free sentences: take a curve C of genus ≥ 2 over Q with a rational point P_0 and list the finitely many rational x-coordinates a_1, …, a_n (Faltings); the sentence ∃x, y ((x, y) ∈ C ∧ x ≠ a_1 ∧ … ∧ x ≠ a_n) is false in Q and true in Q((t)) (Hensel-lift a non-constant power-series germ through the smooth point P_0). So H10(Q((t))) ≠ H10(Q) as sets, while H10(Q) ≤_m H10(L) for every intermediate field Q ⊆ L ⊆ Q((t)) (HilbertTenthResidueCores, L9), hence every such L is Σ1-hard assuming Bhargava–Burungale. A Diophantine model of Z in such L is known for L = Q (assuming Bhargava–Burungale), L = Q(t) with constant t (Denef), and henselian L (Theorem 3.1). For general intermediate L (e.g. Q(e^t − 1, t·log(1+t)) or a non-henselian field of infinite transcendence degree) this is **OPEN**.

## 4. An orbit-counting obstruction for C-algebras

**Lemma 4.1 (PROVED).** Let S be a structure and A ⊆ S finite, and suppose Aut(S/A) has at most countably many orbits on S^k for every k. If M is a rigid structure (Aut(M) = 1) that is first-order interpretable in S with parameters from A, then M is countable. The same holds if (M, b̄) is rigid for some finite tuple b̄.

*Proof.* Every g ∈ Aut(S/A) preserves the A-definable domain, equality and graphs, so induces an automorphism of M, which is the identity because M is rigid. So every equivalence class (an element of M) is Aut(S/A)-invariant, hence a union of orbits on S^k. Distinct classes are disjoint and nonempty, so |M| ≤ ℵ0. For (M, b̄): add representatives of b̄ to A. ∎

**Theorem 4.2 (PROVED).** Let S be a finitely generated C-algebra or a finitely generated field extension of C (e.g. C, C[z], C[z_1, …, z_n], C(t), C(t_1, t_2)), with finitely many parameters. Then no uncountable rigid structure is first-order interpretable in S with those parameters. In particular R, R(t), Q_p and Q((t)) are not ≤_D (indeed not first-order interpretable in) any such S.

*Proof.* Write S = C[x̄]/I or a localisation, with I generated by finitely many polynomials; let F_0 be the countable subfield generated by the coefficients of these generators and of the parameters. Aut(C/F_0) acts on S by acting on coefficients, fixing the parameters. A k-tuple of elements of S is given by finitely many coefficients c̄ ∈ C^N (and discrete data such as degrees). Two coefficient tuples with the same type over F_0 in the field C are conjugate under Aut(C/F_0) (C is algebraically closed of transcendence degree 2^ℵ0, so any F_0-isomorphism between countably generated subfields extends), and ACF_0 has only countably many types of finite tuples over a countable set (ω-stability). So Aut(S/params) has countably many orbits on each S^k, and Lemma 4.1 applies.

Rigidity: R is rigid (an automorphism preserves squares, hence the order, hence fixes Q and is continuous). R is ∅-Diophantine in R(t) (Koenigsmann's theorem that a large field is Diophantine in its rational function field; see HilbertTenthFieldInvariantsMap, Theorem B), so an interpretation of R(t) would give one of R. Q_p is rigid (Z_p is definable, continuity). For Q((t)): an automorphism fixing t preserves O (∃-definable, Theorem 3.1(a)), hence is continuous, fixes Q[t] and therefore Q((t)); so (Q((t)), t) is rigid. ∎

## 5. The Hasse diagram

Order: M ≤_D S with parameters allowed unless marked ∅. "BB" = assuming Bhargava–Burungale.

| Relation | Status |
|---|---|
| Z ≡_D Z[i] ≡_D O_K ≡_D F_q[t] ≡_D F_q(t) ≡_D Q(t) (constants t) | KNOWN (Section 1) |
| Q ≡_D Z | BB (Q ≤_D Z unconditionally; Z ≤_D Q is open without BB) |
| F_p ≤_D Z, Q ≤_D F_q(t); characteristic is not an obstruction | PROVED (Remark 1.5) |
| C ≤_D^∅ R (pairs), R ≰_D C | KNOWN (R ≤_D C would give a C-interpretable rigid uncountable structure; Lemma 4.1 or stability) |
| C ≤_D^∅ C[z], C(t), C(t_1, t_2) (C is ∅-Diophantine: units ∪ {0} in C[z]; Koenigsmann for fields) | KNOWN |
| R ≤_D^∅ R(t); C(t) ≤_D^∅ R(t) (C(t) = R(t)[i] as pairs) | PROVED (elementary + Koenigsmann) |
| Z ≤_D C[z] (Z a Diophantine subset with constant z: Denef 1978) | KNOWN |
| Z ≤_D C(t_1, t_2) (constants t_1, t_2: Kim–Roush 1992), Z ≤_D R(t) (Denef 1978) | KNOWN (as recorded; models not re-derived) |
| Q ≤_D^∅ Q((t)); Z ≤_D^∅ Q((t)) linked | PROVED; second BB |
| Z is not a Diophantine subset of Q((t)), even with parameters | KNOWN ingredients (Prop. 3.2) |
| R, R(t), Q_p, Q((t)) ≰_D C[z], C(t), C(t_1, t_2) | PROVED (Theorem 4.2) |
| every uncountable ring ≰_D Z | KNOWN (Theorem 1.1) |
| algebraic fields with H10 ≱_T 0′ have no Diophantine model of Z, even with parameters | PROVED (Cor. 2.3) |
| C(t_1, t_2) vs R(t), C[z] vs R(t), C[z] vs C(t_1, t_2), Q((t)) vs R(t), R vs Q((t)) | OPEN (one direction proved where listed above) |

Monotone invariants used: cardinality; the m-degree of Th∃(S, ā) (Lemma 0.2); first-order dividing lines (stability, simplicity: an interpreted structure inherits them); orbit counting (Lemma 4.1). The proposed invariants "characteristic" and "H10-degree without parameters" are **not** monotone (Remark 1.5, Proposition 2.4).

## 6. Questions and conjectures

- **Q1.** Is there a rigid listable domain in (Z) ∖ (U), i.e. with a Diophantine model of Z, no nontrivial automorphisms, and DPRM failing? (Candidates: F_q(t), Q(t) with constant t; equivalent to F_q[t] resp. Q[t] not being Diophantine there.)
- **Q2.** Does every field L with Q ⊆ L ⊆ Q((t)) have a Diophantine model of Z with parameters (assuming Bhargava–Burungale)?
- **Q3.** R(t) ≰_D C(t_1, …, t_n) is proved (Theorem 4.2). Is C(t_1, t_2) ≤_D R(t) (constant t)? A positive answer needs, inside R(t), a p.e. copy of a field of transcendence degree 2 over a copy of C; no tool here decides it.
- **Conjecture 6.1 (orbit-counting is sharp for constant fields).** If S is a finitely generated field extension of C and M ≤_D S with M a field, then M is either countable or contains a p.e.-definable (in M) algebraically closed subfield. Falsifiable by a Diophantine model of an uncountable field with no algebraically closed subfield (e.g. a real closed field) inside C(t_1, …, t_n); Theorem 4.2 excludes the rigid such fields, which is the evidence.
