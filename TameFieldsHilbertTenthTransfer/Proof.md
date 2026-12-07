# Hilbert's tenth problem over tame fields: statements and proofs

Status: written proof, not independently audited.

## 0. Conventions

- H10(K): existential sentences in the ring language without parameters true in K (inequations are existential in a field, so this is the positive-existential theory). Root(K) = { f in Z[x] : f has a root in K }.
- K_0 := relative algebraic closure of the prime field in K ("algebraic part"). Then Root(K) = Root(K_0).
- Ω := algebraic closure of the prime field (Q^alg or F_p^alg). For a closed subset Y of affine space over Ω, F_Y is its (minimal) field of definition, a finite extension of the prime field.
- "≡_tt": truth-table equivalence; ≤_m implies ≤_tt implies ≤_T.
- A variety over K "has a smooth point in K_s" means V^sm(K_s) is nonempty.

## 1. Summary table

| # | Law | Status |
|---|-----|--------|
| 1 | PAC fields, any characteristic, plain language: H10(K) ≡_tt Root(K); H10(K) depends only on K_0 up to isomorphism | PROVED (iso-invariance KNOWN in substance: Fried–Jarden, Field Arithmetic, embedding lemma / elementary equivalence theorem) |
| 2 | PAC with constants from a finitely generated subfield E, K/E separable: H10_E(K) ≡_T Root_E(K) | PROVED (relies on standard constructive algebra over f.g. fields) |
| 3 | PAC with constants from E, K/E inseparable: Root_E(K) does not determine H10_E(K) | KILLED (explicit pair of PAC fields) |
| 4 | Pseudo-S-closed fields (orderings and rank-one p-adic valuations, P finite): H10(K) ≡_tt LData(K) (algebraic part + restriction of local closures) | PROVED; explicit Turing form not found in literature |
| 5 | "PRC ⇒ H10 ≡_T Root", "large ⇒ H10 ≤_T Root", and "H10 ≤_T Root'" for arbitrary fields | KILLED: every C ⊆ primes is ≡_T H10(K) for a PRC field K with Root(K) computable |
| 6 | Equicharacteristic henselian K, residue k: H10(K) ≤_T H10(k) uniformly; H10(K) = H10(k) as sets if k large; residue ∃-theory not recoverable uniformly | ≤_T KNOWN (Anscombe–Fehm 2016); equality and non-injectivity PROVED |
| 7 | Mixed characteristic analogue of 6 (H10(K) ≤_T H10(k) ⊕ Root(K)) | KILLED (Dittmann, arXiv 2211.01775), KNOWN |
| 8 | Specialization and sandwich laws: H10(F(X)) = H10(F) if X(F) Zariski dense; k ⊆ K ⊆ L with H10(k) = H10(L) ⇒ H10(K) = H10(k); Frac(k[[x_1..x_n]]) for k large; Frac(Q[[x,y]]); Frac(Z_p[[x]]) | PROVED (elementary; F(t) case folklore) |
| 9 | Tame transfer theorem (composition of 1, 4, 6, 8) | PROVED |
| 10 | "Decidable H10 ⇒ large" | KILLED (C(t), R(t), plain language; full theory: Johnson–Ye arXiv 2303.06063, KNOWN). Algebraic and with-parameter versions OPEN |
| 11 | Q^solv PAC ⇒ H10(Q^solv) decidable; Q^ab outside every known reduction | CONDITIONAL / OPEN |
| 12 | Henselian frontier: F_p((t)) with constant t; deeply ramified algebraic henselian fields | KNOWN conditional results / OPEN |
| 13 | Algebraic pseudo-S-closed K: is LData(K) ≤_T Root(K)? | OPEN; LData(K) ≤_T Root(K)' PROVED |

Strongest new statement: Laws 4 + 5 together. For pseudo-S-closed fields, H10 is exactly (tt-equivalent to) "algebraic part plus where the local closures sit over it", and the local part is a genuinely independent coordinate: all Turing degrees occur with computable algebraic part.

## 2. The locus lemma (used everywhere)

Lemma A. Let K be a field, K_0 its algebraic part, Ω ⊇ K_0 an algebraic closure of the prime field, and assume K/K_0 is regular (automatic: K_0 is algebraically closed in K by definition and is perfect, so K/K_0 is separable). Let V be an affine variety defined over the prime field and P ∈ V(K). Let Z ⊆ V_Ω be the locus of P over Ω (the zero set of all g ∈ Ω[x] with g(P) = 0, computed in a common extension of K and Ω). Then:
(a) Z is irreducible over Ω and defined over K_0, i.e. geometrically integral as a K_0-variety;
(b) P ∈ Z^sm(K);
(c) P lies in no proper Ω-closed subset of Z.

Proof. (a) Irreducible: the vanishing ideal of a single point over the field Ω is prime. Since K/K_0 is regular, K and Ω are linearly disjoint over K_0 (inside a common algebraic closure of K). Hence the kernel of Ω[x] → KΩ, g ↦ g(P), is Ω ⊗ (kernel of K_0[x] → K): write g = Σ ω_j g_j with (ω_j) a K_0-basis of a finite piece of Ω and g_j ∈ K_0[x]; g(P) = Σ ω_j g_j(P) with g_j(P) ∈ K, so linear disjointness forces all g_j(P) = 0. So I(Z) is generated over K_0. (c) is the definition of locus. (b) Sing(Z) is a proper closed subset of Z defined over Ω; by (c), P ∉ Sing(Z). ∎

## 3. Law 1 — PAC fields (PROVED)

Theorem 1. Let K be PAC (every geometrically integral K-variety has a K-point), of any characteristic. Then for every variety V over the prime field:
V(K) ≠ ∅ ⟺ V_Ω contains a nonempty closed subvariety W that is irreducible over Ω and defined over K_0.
Consequently H10(K) depends only on K_0 up to isomorphism, and H10(K) ≡_tt Root(K), uniformly.

Proof of the criterion. (⇐) W is a geometrically integral K_0-variety (K_0 perfect, so "reduced over Ω and defined over K_0" means geometrically integral), hence W_K is geometrically integral and has a K-point. (⇒) Take W = Z from Lemma A. ∎
Iso-invariance: an isomorphism K_0 ≅ K_0' extends to an automorphism τ of Ω; τ fixes V (defined over the prime field) and carries K_0-defined subvarieties to K_0'-defined ones.

The reduction. Fix V.
Step 1 (finite tree). Let 𝒯(V) be the smallest set of closed subsets of V_Ω containing V_Ω and closed under: (i) taking an irreducible component; (ii) for an irreducible Y, taking Sing(Y); (iii) for a closed Y with components Y_1..Y_r, taking intersections of nonempty subsets of {Y_1..Y_r}. Each operation is effective (absolute primary decomposition, Jacobian criterion, sums of ideals over number fields or finite fields) and every chain of operations other than (i) drops dimension, while (i) is idempotent; so 𝒯(V) is finite and computable. Let L* be a finite Galois extension of the prime field containing F_Y for all Y in 𝒯(V); L* is computable.
Step 2 (type). Let M := K_0 ∩ L*. From Root(K): for each of the finitely many subfields M' ⊆ L*, query the minimal polynomial of a primitive element. The maximal degree d of an embeddable M' equals [M : prime field], and any embeddable M' of degree d is Gal(L*/prime)-conjugate to M (it embeds into K_0 ∩ L*, which has degree d). Replace K_0 by a conjugate so that K_0 ∩ L* = M' (allowed by iso-invariance).
Step 3 (decision). Run: Search(Y) for Y ∈ 𝒯(V) defined over M: for each Ω-component Y_i of Y, if F_{Y_i} ⊆ M return YES; otherwise recurse on Y_i' := ∩_{σ ∈ Gal(L*/M)} σY_i (an intersection of components of Y, hence in 𝒯(V), defined over M, of smaller dimension than Y_i). Return NO if no branch says YES.
Correctness: YES-answers are correct by (⇐). If V(K) ≠ ∅, let Z be the locus of a K-point; Z ⊆ V. Invariant: Z ⊆ Y for the current Y. Z irreducible ⇒ Z ⊆ some Y_i. If Y_i is M-defined we answer YES. Otherwise Z, being K_0-defined (hence Gal(Ω/K_0)-stable, and Gal(Ω/K_0) maps onto Gal(L*/M)), lies in σY_i for all σ, so Z ⊆ Y_i'. Dimension drops; when dim Y_i = dim Z we get Z = Y_i, M-defined, YES. 
All Root-queries are fixed in advance from V (Step 2 queries every subfield of L*), so this is a tt-reduction. Root(K) ≤_m H10(K) is trivial. ∎

Remarks. (i) In characteristic p, K_0 ⊆ F_p^alg is determined by its Steinitz number and Root(K) ≡ { n : F_{p^n} ⊆ K }. The imperfection degree of K is invisible to H10 in the plain language. (ii) This includes algebraically closed fields (K_0 = Ω), pseudo-finite fields, and the PAC fields Q^alg(σ) for almost all σ ∈ Gal(Q)^e (Jarden), Q^tr(√-1) (Pop): for all of these Root is computable (for Q^alg(σ) relative to σ) and H10 is decidable in Root.

## 4. Laws 2 and 3 — PAC fields with constants

Setting: E a finitely generated field, K ⊇ E PAC, constants for elements of E allowed. Root_E(K) := { f ∈ E[x] : f has a root in K }, K_E := K ∩ E^alg.

Law 2 (PROVED). If K/E is separable, then H10_E(K) ≡_T Root_E(K).
Proof. K/E separable and K_E/E algebraic separable ⇒ K/K_E separable; K_E algebraically closed in K ⇒ K/K_E regular. Lemma A goes through with the prime field replaced by E and Ω by E^alg: loci of K-points are geometrically integral and defined over K_E. The criterion of Theorem 1 holds verbatim with K_0 replaced by K_E. The decision procedure needs one extra operation because fields of definition F_Y may be inseparable over E, and an Ω-irreducible Y that is Gal(E^sep/K_E)-stable need not be K_E-defined. Add (iv) to 𝒯(V): the K_E-hull Y^{K_E} = the largest K_E-defined closed subset of Y. It is computable: if Y is defined over a finite extension F ⊇ K_E ∩ (relevant finite field) with K_E-basis (e_j), write each generator g of I(Y) as Σ e_j g_j with g_j over K_E; the ideal generated by all g_j defines Y^{K_E} (a K_E-defined ideal containing g contains every g_j, by linear algebra). If Y_i is irreducible, Gal-stable and not K_E-defined, then Y_i^{K_E} ⊊ Y_i and every K_E-defined Z ⊆ Y_i lies in it. The required finite pieces of K_E are read off Root_E(K) as in Step 2 (K_E ⊆ E^sep here, so all of them are separable and Galois theory applies). Effective primary decomposition, fields of definition and p-th roots over finitely generated E are standard constructive algebra (finitely generated fields satisfy Seidenberg's condition P); this is used without re-proof. ∎

Law 3 (KILLED: Root_E is not enough without separability).
Let p be a prime, A := F_p(s,z,w) (three variables), t := w^p − s z^p, E := F_p(s,t) ⊆ A (s, t algebraically independent). Let K_2 be a PAC field regular over A (exists: every field has a regular PAC extension, Fried–Jarden Ch. 23). Let E' := K_2 ∩ E^alg = A ∩ E^alg (regularity); E' is finite over E. Let K_1 be a PAC field regular over E'.
- Root_E(K_1) = Root_E(K_2): both are { f ∈ E[x] : f has a root in E' }.
- φ := ∃z,w (w^p − s z^p = t) holds in K_2 (witnesses z, w).
- φ fails in K_1. Suppose w^p − s z^p = t in K_1. Then 1, s, t ∈ E' are linearly dependent over K_1^p. Since K_1/E' is separable, K_1^p and E' are linearly disjoint over E'^p, so a^p + b^p s + c^p t = 0 for some a, b, c ∈ E' not all zero. Substitute t = w^p − s z^p in A ⊆ K_2: (a^p + c^p w^p) + s (b^p − c^p z^p) = 0. Now s ∉ K_2^p (s is p-independent in A and K_2/A is separable), so a = −c w and b = c z. If c ≠ 0 then z, w ∈ E', algebraic over E, but tr.deg_E A = 1 and A = E(z,w): contradiction. If c = 0 then a = b = 0. ∎
So with inseparable constants the existential theory sees p-dependence data of E inside K, not only roots. Correct statement: Law 2 under separability; in general an extra "p-independence datum" is needed, and it is not proved here that Root_E ⊕ (p-dependence data) suffices (OPEN). In the plain language the issue never arises (Law 1).

## 5. Law 4 — pseudo-S-closed fields (PROVED)

Setting. K of characteristic 0, P a finite set of primes. Local closures of K: real closures with respect to orderings of K, and p-adic closures (henselisations completed to p-adically closed fields) with respect to p-valuations of p-rank one, p ∈ P (valuations with residue field F_p and v(p) the least positive value; their p-adic closures are elementarily equivalent to Q_p). K is pseudo-S-closed (PSC) if every geometrically integral K-variety with a smooth point in every local closure of K has a K-point. PAC = PSC with no orderings and no such valuations; PRC = P empty; PpC = P = {p} and no orderings; real closed and p-adically closed fields of p-rank one are PSC; so are the fields Q^{tot,S} by Pop's theorem.

Two existential formulas (u_p explained below):
- Pos(a) := ∃x_1..x_4 (a = x_1²+x_2²+x_3²+x_4²) ∧ a ≠ 0.
- Int_p(a) := ∃x,y (y² − u_p x² = 1 + p a²), where u_p is a positive integer that is a non-square unit at p (a quadratic non-residue mod p if p is odd; u ≡ 5 mod 8 if p = 2) and ≡ 1 mod q (odd q) / ≡ 1 mod 8 (q = 2) for every q ∈ P∖{p}. Exists by the Chinese remainder theorem.

Lemma B. Let K be PSC and a ∈ K. Then
(1) K ⊨ Pos(a) ⟺ a ≠ 0 and a > 0 in every ordering of K.
(2) K ⊨ Int_p(a) ⟺ v(a) ≥ 0 for every p-valuation v of p-rank one of K.
Proof. (1) ⇒ trivial. ⇐: the affine quadric Σx_i² = a (a ≠ 0) is smooth and geometrically integral; it has points in every real closure (a > 0) and in every p-adic closure (every nonzero element of Q_p is a sum of four squares, a first-order fact, transferred). PSC gives a K-point.
(2) ⇐: if 1 + p a² = 0 the formula holds with x = y = 0. Otherwise the conic C: y² − u_p x² = d, d = 1 + p a², is smooth and geometrically integral. Real closures: u_p > 0, the form is indefinite, C has points. q-adic closures, q ≠ p: u_p is a square there, the form is split, C has points. p-adic closures: v(a) ≥ 0 gives v(d) = 0, and in Q_p every unit is a norm from the unramified extension Q_p(√u_p) (first-order, transferred). PSC gives a K-point.
⇒: let v be a p-valuation of p-rank one with v(a) < 0 and K_v its p-adic closure. Then v(d) = v(p) + 2v(a) is not in 2·vK_v (vK_v is a Z-group with least positive element v(p)), and d ≠ 0. But d = y² − u_p x² is a norm from K_v(√u_p), and norms from the unramified quadratic extension have value in 2·vK_v (first-order fact true in Q_p). Contradiction. ∎

Lemma C (transfer to the algebraic part). Let K_s be a local closure of K and A_s := K_s ∩ Q^alg. Then A_s ≼ K_s; A_s is real closed resp. p-adically closed of p-rank one; and the restriction of K_s's ordering/valuation to K_0 is a place ξ of K_0 with A_s equal to the real resp. p-adic closure of (K_0, ξ) inside Q^alg. Hence for a K_0-variety W: W^sm(K_s) ≠ ∅ ⟺ W^sm(A_s) ≠ ∅.
Proof. Real case: Tarski (RCF is model complete; A_s is real closed). p-adic case: A_s is henselian (relatively algebraically closed in a henselian field), residue field F_p, v(p) least positive, and vA_s ⊆ {γ ∈ vK_s : nγ ∈ Z·v(p) for some n} = Z·v(p) (in a Z-group, m·v(p) ∈ n·Γ forces n | m). So A_s ≡ Q_p, and A_s is a substructure in Macintyre's language (an n-th root of an algebraic element is algebraic). Macintyre's model completeness gives A_s ≼ K_s. ∎

Definition (local data). X(K) := the set of places of K_0 (orderings, and p-adic places with completion Q_p, p ∈ P) obtained by restricting the local closures of K. LData(K) := the set of sentences
∃α_1..α_m ( ∧_i f(α_i) = 0 ∧ ∧_{i<j} α_i ≠ α_j ∧ ∧_i ∧_j Pos(g_{ij}(α_i)) ∧ ∧_i ∧_k Int_{p_k}(h_{ik}(α_i)) )
(f, g, h ∈ Z[x], p_k ∈ P) true in K. Every such sentence is existential, so LData(K) ≤_m H10(K). By Lemma B, LData(K) only depends on (K_0, X(K)) and encodes it.

Theorem 4. Let K be PSC (char 0, P finite). Then
(a) for V over Q: V(K) ≠ ∅ ⟺ there is a closed W ⊆ V_{Q^alg}, irreducible over Q^alg, defined over K_0, with W^sm(A_ξ) ≠ ∅ for every ξ ∈ X(K) (A_ξ = real or p-adic closure of (K_0, ξ));
(b) H10(K) ≡_tt LData(K), uniformly in K (for fixed P).

Proof. (a) ⇐: by Lemma C, W^sm(K_s) ≠ ∅ for every local closure; W_K is geometrically integral; PSC gives a K-point. ⇒: Lemma A gives Z with P ∈ Z^sm(K) ⊆ Z^sm(K_s) for every local closure; Lemma C transfers.
(b) Fix V and build 𝒯(V), L* as in Theorem 1 (operations (i)–(iii)). A "type" is a pair (M, Y) with M ⊆ L* and Y a set of local places of M (real embeddings; embeddings into Q_p, p ∈ P). (M, Y) is realised if some τ ∈ Gal(L*/Q) maps K_0 ∩ L* onto M and the restriction of X(K) onto Y.
Finding a realised type from LData. d := max degree of a subfield of L* with a root of its primitive polynomial in K (Root ⊆ LData). Fix M of degree d with primitive element θ, minimal polynomial f. Roots β of f in K are exactly the isomorphisms M ≅ K_0 ∩ L*, θ ↦ β; each has a type T(β) ⊆ LocPl(M). For Y' ⊆ LocPl(M) choose by weak approximation b ∈ M positive exactly at the real places in Y' and c_p ∈ M with v(c_p) ≥ 0 exactly at the p-places in Y'. By Lemma B, T(β) ⊆ Y' ⟺ K ⊨ Pos(b(β)) ∧ ∧_p Int_p(c_p(β)). So N(Y') := #{β : T(β) ⊆ Y'} is read from LData (sentences "∃ k distinct roots with the conditions", k ≤ deg f), and #{β : T(β) = Y} follows by Möbius inversion over subsets. Any Y with positive count gives a realised type (M, Y). All queries are determined by V in advance.
Decision. Replace K by a conjugate realising (M, Y). Search(Y) as in Theorem 1 with one change: when a component Y_i is M-defined, test the local condition "Y_i^sm(A_ξ) ≠ ∅ for every ξ ∈ Y restricted to F_{Y_i}" (decidable: Tarski for real places; decidability of Th(Q_p) with algebraic parameters for p-adic places). If it passes, answer YES; if it fails, recurse on Sing(Y_i).
Correctness of the new branch: if Y_i fails at ξ and P is a K-point with locus Z ⊆ Y_i, then P is not a smooth point of Y_i (else P ∈ Y_i^sm(K_s) for a local closure over ξ, contradicting Lemma C), so P ∈ Sing(Y_i), and since Sing(Y_i) is Q^alg-closed, Z ⊆ Sing(Y_i) by Lemma A(c). The other branches are as in Theorem 1. ∎

Corollaries. Real closed, p-adically closed (rank one), algebraically closed: LData computable ⇒ H10 decidable (Tarski, Ax–Kochen/Ershov recovered on the existential level). Q^{tot,S} (S finite set of primes and/or infinity): PSC by Pop, LData computable ⇒ H10 decidable (consistent with the much stronger full-theory decidability: Fried–Haran–Völklein, Ershov, Fehm arXiv 1408.4234).

## 6. Law 5 — the local coordinate is independent (PROVED; kills three naive laws)

Lemma D (construction). Let E be a countable field of characteristic 0 and X a finite set of orderings of E. There is a PRC field K, regular over E, whose orderings restrict onto exactly X.
Proof. Stage 0: for every finite tuple (a_1..a_k) of nonzero elements of E with, for each ξ ∈ X, some a_i >_ξ 0, adjoin a generic point of the quadric a_1x_1² + ... + a_kx_k² + a_1 x_{k+1}² = 1 (smooth, geometrically integral). Do this for the countably many tuples in a chain of function fields; the union F_0 is regular over E. Every ξ ∈ X extends to each step (the quadric has a smooth point over the real closure, so the function field embeds in an elementary extension of that real closure), hence by compactness to F_0. For ξ' ∉ X choose a_ξ ∈ E with a_ξ >_ξ 0 >_{ξ'} a_ξ (orderings are separated by Harrison sets); the quadric for the tuple (a_ξ)_{ξ∈X} has no point over the real closure at ξ', so ξ' does not extend. Stages n ≥ 1: dovetail through all pairs (n, V) with V a geometrically integral F_n-variety having smooth points over every real closure of F_n; adjoin a generic point. Every ordering of F_n extends to F_{n+1} and by compactness to K := ∪F_n; so a variety over F_n with smooth points over every real closure of K (Lemma C) has them over every real closure of F_m for m ≥ n, and eventually gets a point. K is regular over E (union of regular extensions), PRC, and its orderings restrict onto X. ∎ (Standard; compare Prestel, Pseudo real closed fields, LNM 872, 1981.)

Theorem 5. For every set C of primes there is a PRC field K (hence large) with K_0 = Q(√p : p prime), Root(K) computable, and H10(K) ≡_T C.
Proof. E := Q(√p : p prime). Orderings of E ↔ sign vectors: ξ_c makes √p positive iff p ∉ C; ξ_∅ makes all √p positive. Apply Lemma D with X = {ξ_∅, ξ_C}; K_0 = E since K/E is regular and E is algebraic. Root(E) is computable (f has a root in E iff it has a root generating a multiquadratic field, decidable). C ≤_m H10(K): p ∈ C^complement ⟺ K ⊨ ∃α (α² = p ∧ Pos(α)), because Pos(α) means α is positive at both ξ_∅ and ξ_C (Lemma B), which some square root of p achieves iff p ∉ C. So C ≤_T H10(K). Conversely LData(K) is computable from C (signs of elements of finite subfields of E at ξ_∅, ξ_C are computable from C), so H10(K) ≤_T C by Theorem 4. ∎
Killed by Theorem 5: (i) "PRC ⇒ H10(K) ≡_T Root(K)"; (ii) "large ⇒ H10(K) ≤_T Root(K)" (unconditionally, no appeal to Bhargava–Burungale); (iii) "Root(K) ≤_T H10(K) ≤_T Root(K)′" for non-algebraic fields (take C not ≤_T 0′). PAC fields cannot do this (Law 1): it is the orderings (more generally local closures) that carry extra information.

## 7. Law 6 — henselian composition (equicharacteristic)

KNOWN (Anscombe–Fehm, Algebra & Number Theory 10 (2016), Thm 1.1, Cor 7.4; arXiv 1501.04522): for (K, v) equicharacteristic, henselian, nontrivially valued, the existential theory of (K, v) is determined by the existential (and universal) theory of the residue field k, and the theory of all such fields with residue ∃/∀-theory equal to that of k is ∃-complete; relativising their proof gives Th_∃(K, v) ≤_T H10(k) uniformly, hence H10(K) ≤_T H10(k). No characteristic restriction; no constant for a uniformiser.

PROVED add-ons.
(6a) If k is large, H10(K) = H10(k) as sets. Proof: K and k((t)) satisfy the same existential sentences (both are models of the ∃-complete theory of Anscombe–Fehm with residue k). k large ⟺ k existentially closed in k((t)) (Pop), and k ⊆ k((t)); so H10(k((t))) = H10(k). ∎
(6b) H10(K) does not determine H10(k): Q((s))((t)) carries the composite henselian valuation with residue field Q, so by Anscombe–Fehm it has the same existential theory as Q((t)); but H10(Q((s))) ≠ H10(Q) (a curve C/Q with 1 ≤ |C(Q)| = N < ∞ has infinitely many Q((s))-points: Q((s)) is henselian hence large; "C has N+1 distinct points" separates). So no single Turing functional recovers H10(k) from H10(K) for all K; whether H10(k) ≤_T H10(K) holds field by field is not settled here (it does when k is large, by 6a).

The field Q((t)): the upper bound H10(Q((t))) ≤_T H10(Q) follows from Anscombe–Fehm 2016. The lower bound H10(Q) ≤_T H10(Q((t))) also holds, without defining the valuation ring. For a projective variety W over Q, W(Q((t))) = W(Q[[t]]) by the valuative criterion, and reduction modulo t gives a rational point; so W has a point over Q((t)) iff it has one over Q, and "W has a point" is a positive-existential sentence. By Poonen (J. Eur. Math. Soc. 11, 2009), H10(Q) is Turing reducible to deciding whether a smooth projective variety over Q has a rational point. Hence H10(Q((t))) ≡_T H10(Q), which is undecidable assuming Bhargava–Burungale (arXiv 2611.16130). The same argument gives H10(k) ≤_T H10(K) for every equicharacteristic henselian K with residue field k whenever H10(k) reduces to rational points on projective varieties over k (known for global fields). The two sets H10(Q((t))) and H10(Q) are not equal: a curve of genus ≥ 2 with exactly one rational point, punctured there, has Q((t))-points and no rational point. (Related, not used: Anscombe–Fehm, Proc. LMS 2017, on diophantine henselian valuation rings; Anscombe, arXiv 2603.27612.) The statement "largeness does not imply decidability relative to algebraic data" does not need it: Theorem 5 is unconditional.

## 8. Law 7 — mixed characteristic (KILLED, KNOWN)

Dittmann (J. Symb. Logic 2025, arXiv 2211.01775) constructs a complete discretely valued field of mixed characteristic that is existentially undecidable while its residue field is existentially decidable and its algebraic part is decidable. So no law "H10(K) ≤_T H10(residue) ⊕ Root(K)" holds in mixed characteristic without further hypotheses (finitely ramified with perfect residue field is the natural candidate class; not treated here).

## 9. Law 8 — specialization and sandwich (PROVED)

(8a) Let F be infinite, X a geometrically integral F-variety with X(F) Zariski dense, K = F(X). Then H10(K) = H10(F). Proof: F ⊆ K gives ⊆. A K-point of V is a rational map X ⇢ V defined on a dense open U ⊆ X; U(F) ≠ ∅; evaluate. ∎ Includes F(t_1, ..., t_n) for every infinite F (any number of variables), and F(X) for F large and X smooth with an F-point.
(8b) If k ⊆ K ⊆ L and H10(k) = H10(L) then H10(K) = H10(k). (Existential sentences go up.)
(8c) If k is large and K embeds over k into an iterated Laurent series field k((t_1))...((t_n)), then H10(K) = H10(k) (6a iterated: each intermediate field is large). Examples: Frac(k[[x_1..x_n]]) and every field between k and k((x_1))...((x_n)).
(8d) Frac(Q[[x,y]]) contains Q((x)) and lies in Q((x))((y)); Q((x)) is large; so H10(Frac Q[[x,y]]) = H10(Q((x))) ≤_T H10(Q). This field is large (Pop, "Henselian implies large", Ann. Math. 2010) and Hilbertian (Weissauer), hence carries no nontrivial henselian valuation: what governs its H10 is a henselian field it is existentially equivalent to, not a valuation on itself.
(8e) Frac(Z_p[[x]]) lies between Q_p and Q_p((x)); Q_p is large; H10 = H10(Q_p), decidable.

## 10. Law 9 — tame transfer theorem (PROVED, composition)

Theorem 9. Let k be large. Let L_0 = k and let L_{i+1} be any equicharacteristic henselian nontrivially valued field with residue field isomorphic to L_i (i < n). If K is any field admitting embeddings k ↪ K ↪ L_n, or K = K'(X) with K' such a field and X(K') Zariski dense, then H10(K) = H10(k). If k is PSC of characteristic 0, then H10(K) ≡_tt LData(k) = (algebraic part of k) ⊕ (restriction of its local closures); if k is PAC, H10(K) ≡_tt Root(k).
Proof: 6a for each step (each L_i, i ≥ 1, is henselian, hence large), then 8b, 8a, Theorem 4, Theorem 1. ∎
Covered at once: C, R, Q_p, finite extensions of Q_p; PAC, PRC, PpC; Q^{tot,S}; C((t)), R((t)), Q_p((t)), PAC((t)), iterated; Frac(k[[x̄]]) and k(t̄) for these k.
Refined dichotomy: H10 is an invariant of the existential type, and largeness only guarantees the trivial self-reduction H10(K) = H10(K((t))). Undecidability on the tame side enters exactly through the bottom field: non-large bottoms (Q, number fields) can sit under large fields (Q((t)), Frac(Q[[x,y]])), and even PSC bottoms carry arbitrary information in their local datum (Theorem 5).

## 11. Law 10 — decidable H10 does not force largeness

KILLED (plain language): C(t), R(t), Q_p(t) are not large (e.g. C(t): a non-isotrivial elliptic curve with finite nonempty Mordell–Weil group) but H10(F(t)) = H10(F) is decidable by 8a. KNOWN for the full theory: Johnson–Ye (arXiv 2303.06063, to appear JEMS) give an infinite non-large field of characteristic 0 with decidable first-order theory (curve-excluding fields; algebraic part Q).
OPEN: (a) an algebraic extension of Q that is not large but has decidable H10; (b) a non-large field with decidable existential theory in the language with constants for all elements of a computable presentation (C(t) with t is the classical open problem; Denef: R(t) with t is undecidable; Kim–Roush: C(t_1,t_2) with constants is undecidable).

## 12. Law 11 — Q^solv and Q^ab

CONDITIONAL: if Q^solv is PAC (long-standing open question; Bary-Soroker–Fehm, arXiv 1106.1310), then H10(Q^solv) ≡_tt Root(Q^solv), which is computable (solvability of the Galois group of a polynomial is decidable); so H10(Q^solv) would be decidable. Same for any algebraic PAC field with computable Root.
Q^ab is not PAC (Frey; Fried–Jarden Cor. 11.5.7), has no orderings and no p-valuations of p-rank one, so it is not PSC for any P; whether it is large is open (Bary-Soroker–Fehm). Missing ingredient, precisely: a local-global principle for geometrically integral varieties over Q^ab relative to some family of henselian closures (which would put it under Theorem 4 or a variant), or a non-largeness proof (which would remove it from the tame side altogether). Even "Q^ab large" alone gives nothing via the methods here: Theorem 9 needs a PSC bottom.

## 13. Law 12 — henselian frontier (KNOWN conditional / OPEN)

- F_p((t)) with a constant for t: existential theory decidable relative to the residue field assuming a weak consequence of resolution of singularities (Denef–Schoutens 2003; Anscombe–Dittmann–Fehm, ANT 2023, arXiv 2205.05438); unconditional for the ∃_3-fragment (Anscombe–Fehm, arXiv 2601.17395). Without t: decidable (Anscombe–Fehm 2016).
- Deeply ramified algebraic henselian fields, e.g. (Q_p(ζ_{p^∞}) ∩ Q^alg), (Q_p(p^{1/p^∞}) ∩ Q^alg): existentially decidable relative to the perfect hull of F_p((t)) with parameters (Kartas, ANT 2024, via tilting). These are large fields where the tame-side reduction passes through the open positive-characteristic problem with parameters.

## 14. Law 13 — algebraic PSC fields

For K algebraic over Q and PSC: LData(K) ≤_T Root(K)′ (Root computes a presentation of K; Pos and Int_p are Σ1 in it). Whether LData(K) ≤_T Root(K) is OPEN here; it holds for the natural examples K_0^{tot,X} because there Root itself sees X (x⁴ − p has a root iff some sign of √p is totally positive). Theorem 5 needs transcendental elements, so it does not settle this.

## 15. Weakest steps and what was not checked

- Weakest step of the main theorem (Theorem 4b): the effective-algebra layer (finite tree 𝒯(V), fields of definition, absolute decomposition over number fields, deciding W^sm(A_ξ) ≠ ∅ with algebraic parameters in Q_p). All standard, not re-derived. The model-theoretic step A_s ≼ K_s (Lemma C, p-adic case) uses Macintyre's model completeness of Th(Q_p) and the Z-group argument written above.
- Theorem 5 depends on Lemma D, proved above by the standard generic-point construction and not compared line by line with Prestel's text.
- Law 2: relies on constructive algebra over finitely generated fields of characteristic p (p-th roots, inseparable fields of definition).
- Not checked: whether H10(k) ≤_T H10(K) for henselian K with a non-large residue field k that is not a global field; PpC fields of p-rank > 1 (finite extensions of Q_p as local closures) and infinitely many primes P; whether the iso-invariance part of Theorem 4 is stated in the PRC/PpC elementary-equivalence literature (expected to follow from those theorems; not checked); Johnson–Ye's construction details.
