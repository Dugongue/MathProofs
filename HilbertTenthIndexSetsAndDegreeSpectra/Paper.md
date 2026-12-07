# Degrees and index sets of Hilbert's tenth problem over computable fields

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

## Abstract

For a field K let H10(K) be the set of finite systems of polynomial equations with integer coefficients that have a solution in K. Over a computable field this set is computably enumerable. We show that every c.e. Turing degree, and every c.e. truth-table degree, is the degree of H10(K) for a computable field K, already among algebraic extensions of F_p and among algebraic PAC fields of characteristic 0. The one-one degrees that occur are exactly those of the positive Boolean closures PB(A) of c.e. sets A, and A ↦ PB(A) induces an order isomorphism from the c.e. positive-truth-table degrees onto them. In characteristic p the realising fields are pseudo-finite, so for A the halting set there is a computable pseudo-finite field whose H10 is computably isomorphic to H10(Z), in which Z is not first-order interpretable even with parameters. Over the uniform family of all computable fields, the index set of "H10 is decidable" is Σ⁰₃-complete, that of "H10 is 1-complete" is Σ⁰₃-complete, that of "H10 is Turing complete" is Σ⁰₄-complete, and existential equivalence of two computable fields is Π⁰₂-complete.

## 1. Introduction

Hilbert's tenth problem over Z is undecidable (Davis, Putnam, Robinson, Matiyasevich), and H10(Z) is 1-complete. For many rings with undecidable H10 the proof is a Diophantine model of Z, which again gives 1-completeness. The question here is which degrees of unsolvability H10 can have over a computable field, and how complex it is to recognise, from an index of a computable field, where its H10 sits.

Conventions. Rings are commutative with 1. H10(K) uses integer coefficients and **no parameters**; over a field, inequations are positive-existential (y·(a − b) = 1), so H10(K) is the existential theory of K in the ring language without parameters. A computable field is a field with universe ω and computable operations; K is computably presentable if it is isomorphic to one. Reducibilities: ≤₁, ≤_m, ≤_d (disjunctive), ≤_ptt (positive truth-table), ≤_tt, ≤_T. For A ⊆ ω, PB(A) is the set of codes of positive Boolean formulas in atoms a_k (k ∈ ω) and the constants ⊤, ⊥ that are true when a_k is read as "k ∈ A". Then B ≤_ptt A iff B ≤_m PB(A), and A ≡_ptt B implies PB(A) ≡_m PB(B). PB(A) is a cylinder (pad with ∧ ⊤).

Main theorems.

**Theorem A (degree spectrum).** Let 𝔉 be the class of computable fields.
1. {deg_T H10(K) : K ∈ 𝔉} is the set of c.e. Turing degrees; the same holds for tt-degrees.
2. {deg₁ H10(K) : K ∈ 𝔉} = {deg₁ PB(A) : A c.e.}, and deg_ptt(A) ↦ deg₁ PB(A) is an order isomorphism from the c.e. ptt-degrees onto this set; on it ≤₁ and ≤_m coincide.
3. For each prime p every such degree is realised by an algebraic extension F_p^(N) of F_p with N squarefree; these fields are pseudo-finite. Every such degree is also realised by an algebraic PAC field of characteristic 0 (Theorem 4.1).

**Theorem B (index sets).** Let FI be the set of indices e such that φ_e codes a computable field K_e. Then:
1. FI is Π⁰₂-complete, and U = {(e, φ) : e ∈ FI, φ ∈ H10(K_e)} is Π⁰₂-complete;
2. {e ∈ FI : H10(K_e) decidable} is Σ⁰₃-complete;
3. {e ∈ FI : H10(K_e) is 1-complete} is Σ⁰₃-complete;
4. {e ∈ FI : H10(K_e) ≡_T ∅′} is Σ⁰₄-complete;
5. {(e, e′) ∈ FI² : H10(K_e) = H10(K_{e′})} is Π⁰₂-complete, and on the family used for hardness it coincides with isomorphism.

**Corollary C.** (a) There are computable fields with H10 undecidable and not Turing complete, with incomparable H10, with H10 forming a minimal pair, with low H10: every configuration of c.e. degrees occurs. (b) A field algebraic over its prime field whose H10 is not Turing complete has no Diophantine model of Z, even with parameters. (c) There is a computable pseudo-finite field K of characteristic p with H10(K) computably isomorphic to H10(Z), every bounded-shape fragment of H10(K) decidable, and no first-order interpretation of (Z, +, ·) in K with parameters.

What is known and what is new. Known and used: Myhill's isomorphism theorem and the cylinder criterion; Post, Friedberg–Muchnik, Lachlan–Yates and Sacks on c.e. degrees; the Σ⁰₃-completeness of the index set of computable c.e. sets and the Σ⁰₄-completeness of the index set of Turing-complete c.e. sets (Soare, Ch. XII); Lang–Weil; the theory of PAC and pseudo-finite fields (Ax; Fried–Jarden); Chatzidakis–van den Dries–Macintyre and Hrushovski (simplicity of pseudo-finite fields). The existential theory of a PAC field being decidable relative to its algebraic part is classical (Fried–Jarden). Jarden–Shlapentokh (On decidable algebraic fields) construct recursive e-free PAC algebraic fields with decidable theory and show that decidability of the existential theory of an algebraic field forces a recursive conjugate; our fields are of the opposite kind (prescribed undecidable root data). Eisenträger–Miller–Park–Shlapentokh realise, among subrings of Q, every c.e. degree above that of H10(Q). We did not find Theorems A and B, or Corollary C(c), stated in the literature we read; since the ingredients are classical, parts may be folklore. Theorem B.3 is new in the sense that the source this paper is extracted from left its level open; its proof is a routine finite-injury argument.

## 2. Two closure properties

**Lemma 2.1.** Let R be a computable integral domain. (a) PB(H10(R)) ≤_m H10(R). (b) H10(R) is a cylinder. (c) For computable domains R, S: H10(R) ≤_m H10(S) ⟺ H10(R) ≤_ptt H10(S) ⟺ H10(R) ≤₁ H10(S).

*Proof.* (a) Translate ⊤ to {0 = 0} and ⊥ to {1 = 0}. For φ ∧ ψ rename the variables apart and take the union of the systems. For φ ∨ ψ rename apart and take all products {f·g : f ∈ Φ, g ∈ Ψ}: if Φ(x) holds every product vanishes; conversely if all products vanish at (x, y) and some f(x) ≠ 0, then g(y) = 0 for every g ∈ Ψ because R has no zero divisors. Apply recursively. (b) ⟨Φ, n⟩ ↦ Φ ∪ {y₁ = 0, …, y_n = 0} (fresh y_i) is a computable injection showing H10(R) × ω ≤₁ H10(R); a set m-reducible to a cylinder is 1-reducible to it (Rogers, Thm 8-VI). (c) ≤_ptt to H10(S) means ≤_m PB(H10(S)), which is ≤_m H10(S) by (a); then (b). ∎

## 3. Algebraic extensions of finite fields

A Steinitz number is a formal product N = ∏_ℓ ℓ^{e_ℓ}, e_ℓ ∈ {0, 1, …, ∞}; Div(N) = {n ≥ 1 : n | N}; N is infinite if Div(N) is. F_p^(N) = ⋃_{n | N} F_{p^n} inside F̄_p. Every algebraic extension of F_p is one of these, and F_p^(N) ≅ F_p^(N′) iff N = N′.

**Theorem 3.1.** Fix p. There is a computable map φ ↦ (n_1, …, n_r) from systems to finite lists of positive integers such that for every infinite Steinitz number N, φ ∈ H10(F_p^(N)) iff n_i | N for some i. Also Div(N) ≤₁ H10(F_p^(N)). Hence H10(F_p^(N)) ≡_ptt Div(N) and H10(F_p^(N)) ≡₁ PB(Div(N)), uniformly in N.

*Proof.* Lower bound. Let g_n ∈ Z[x] be the first monic polynomial (in a fixed enumeration) whose reduction mod p is irreducible of degree n. It has a root in F_p^(N) iff F_{p^n} ⊆ F_p^(N) iff n | N; n ↦ {g_n(x) = 0} is injective.

Upper bound. Let V be the affine F_p-scheme defined by φ mod p. Let 𝒞 be the smallest set of closed subsets of V over F̄_p containing V_red and closed under (i) irreducible components and (ii) intersections of finitely many irreducible components of a member.

𝒞 is finite: an irreducible member has no new children; a reducible member Y has as children its finitely many components and the intersections of at least two distinct components, each of dimension < dim Y. So 𝒞 is a finitely branching tree of depth ≤ dim V + 1. It is stable under Frobenius σ, its members are defined over a finite field, and it is computable from φ (absolute primary decomposition over finite fields). For irreducible Z ∈ 𝒞 let d_Z be the length of its σ-orbit.

Claim 1 (descent). For an algebraic extension F of F_p, if V(F) ≠ ∅ then some irreducible Z ∈ 𝒞 is G_F-stable. Let P ∈ V(F) and C a component of V_red containing P. D = ⋂_{γ ∈ G_F} γC is a finite intersection of components, so D ∈ 𝒞; it is G_F-stable and contains P. If D is irreducible we are done. Otherwise D ⊊ C, so dim D < dim C; replace C by a component of D through P (a member of 𝒞) and repeat. Dimension drops, so the process stops at an irreducible G_F-stable member.

Claim 2. An irreducible G_F-stable Z ∈ 𝒞 is defined over F (F is perfect) and geometrically irreducible.

Claim 3 (Lang–Weil). A geometrically irreducible variety Z ⊆ A^M over F_q of dimension r and degree δ has |#Z(F_q) − q^r| ≤ (δ − 1)(δ − 2) q^{r−1/2} + C(δ, M) q^{r−1} with C computable (Lang–Weil 1954; explicit constants: Cafure–Matera 2006). So Z(F_q) ≠ ∅ once q > q₀(δ, M), computable. For r = 0, Z is a rational point.

Take n₀ computable with p^{n₀} > q₀ for all members. For n ≥ n₀, G_{F_{p^n}} is generated by σ^n, so V(F_{p^n}) ≠ ∅ iff d_Z | n for some irreducible Z ∈ 𝒞 (Claims 1–3). For n < n₀ decide V(F_{p^n}) ≠ ∅ by search. Output the n < n₀ with V(F_{p^n}) ≠ ∅ together with all d_Z.

Correctness: a solution has finitely many coordinates, so V(F_p^(N)) ≠ ∅ iff V(F_{p^n}) ≠ ∅ for some n | N. If such n < n₀ it is listed; if n ≥ n₀ some d_Z | n | N. Conversely, if d_Z | N, then N/d_Z is infinite, so has a divisor m with d_Z m ≥ n₀, and V(F_{p^{d_Z m}}) ≠ ∅. Finally ≤_d implies ≤_ptt; with the lower bound we get ≡_ptt, and Lemma 2.1 gives H10 ≡_m PB(H10) ≡_m PB(Div(N)), both cylinders, hence ≡₁. ∎

For finite N the field is finite and H10 is decidable; only the last step of the correctness argument uses infiniteness.

**Theorem 3.2 (realisation).** Let ℓ_j be the j-th prime. For A ⊆ ω put N_A = ∏_{k∈A} ℓ_{2k} · ∏_k ℓ_{2k+1} and K_A = F_p^(N_A). Then H10(K_A) ≡_ptt A, H10(K_A) ≡₁ PB(A) and A ≤₁ H10(K_A). If A is c.e., K_A is computably presentable, uniformly in a c.e. index of A. K_A is pseudo-finite.

*Proof.* N_A is squarefree and infinite. Div(N_A) is the set of squarefree n such that ℓ_{2k} | n implies k ∈ A: a conjunctive reduction to A; and k ↦ ℓ_{2k} is a 1-reduction of A to Div(N_A). So Div(N_A) ≡_ptt A and Theorem 3.1 applies. Presentation: fix a computable presentation of F̄_p with computable degree function (an explicit tower F_{p^{n!}}). For c.e. A, K_A = {x : deg x ∈ Div(N_A)} is a c.e. subfield. Enumerate it without repetition (it is infinite) as c₀, c₁, … and let i ⊕ j, i ⊗ j be the indices of c_i + c_j, c_i c_j; the searches terminate. Pseudo-finite: K_A is perfect; every infinite algebraic extension of F_p is PAC (Fried–Jarden, Cor. 11.2.4); and Gal(F̄_p/K_A) ≅ ∏_ℓ ℓ^{e_ℓ}Z_ℓ with all e_ℓ ∈ {0, 1}, which is ≅ ∏_ℓ Z_ℓ = Ẑ. ∎

Remark 3.3 (comparison with Ax). The theory of one pseudo-finite field is determined by its characteristic and its algebraic part (Ax), and it is decidable relative to the root set of the algebraic part. For K_A the algebraic part is K_A itself, coded by N_A; so the complete theory of K_A has the degree of A. Ax's decidability theorem concerns the common theory of all pseudo-finite fields and is not in tension with this.

## 4. Characteristic 0: algebraic PAC fields

We use from Fried–Jarden, *Field Arithmetic* (3rd ed.): (FJ1) Cor. 12.2.3: in a finite separable extension L of a Hilbertian field E, every separable Hilbert subset of L contains a separable Hilbert subset of E; number fields are Hilbertian. (FJ2) Thm. 11.2.3: a field K is PAC iff every absolutely irreducible f ∈ K[X, Y] separable in Y has infinitely many zeros in K². (FJ3) Cor. 11.2.5: algebraic extensions of PAC fields are PAC. (PAC criterion) For a PAC field F of characteristic 0 and a system φ with variety V, let 𝒞 be as in §3 (over Q̄) and M a finite Galois extension of Q over which every member is defined. Then V(F) ≠ ∅ iff some irreducible Z ∈ 𝒞 is stable under Gal(M/M ∩ F). (Proof: the descent of Claim 1 works over any field F ⊇ Q, with components of V over F̄ being base changes of those over Q̄; a stable geometrically irreducible Z is defined over F and has an F-point because F is PAC.)

**Theorem 4.1.** There are a computable PAC field T ⊆ Q̄ with decidable root set and cyclic number fields Q_e of pairwise distinct prime degrees ℓ_e (computable from e) such that for every A ⊆ ω the field K_A = T·∏_{e∈A} Q_e is PAC, A ≤₁ H10(K_A) and H10(K_A) ≤_ptt A. If A is c.e., K_A is computably presentable, uniformly.

*Construction of T.* Build number fields Q = K₀ ⊆ K₁ ⊆ … and finite sets R_s ⊆ Z[x] (forbidden polynomials) with the invariant: no g ∈ R_s has a root in K_s. Dovetail three kinds of tasks, each recurring infinitely often: (P) each absolutely irreducible f ∈ K_s[X, Y] with deg_Y f ≥ 1 (decidable list); (D) each g ∈ Z[x]; (C) each e ∈ ω.
- Point step for f: let F be the splitting field over K_s of ∏_{g∈R_s} g. By (FJ1) search for x ∈ K_s, not used before for f, with f(x, Y) irreducible over F of full degree. Let y be a root and K_{s+1} = K_s(y). Since [F(y) : F] = [K_s(y) : K_s] and F/K_s is Galois, K_{s+1} ∩ F = K_s; a root of g ∈ R_s in K_{s+1} would lie in F ∩ K_{s+1} = K_s. Invariant kept.
- Decision step for g: if g has a root in K_s do nothing, else put g in R.
- Coding step for e: choose a prime ℓ_e larger than all earlier ℓ's and than [K_s : Q]; let r_e be the least prime ≡ 1 mod ℓ_e, Q_e the subfield of degree ℓ_e of Q(ζ_{r_e}), g_e the minimal polynomial of its Gaussian period; put g_e in R. As Q_e/Q is Galois of degree ℓ_e ∤ [K_s : Q], g_e has no root in K_s.

T = ⋃ K_s. It is PAC by (FJ2): each f receives infinitely many points. Root(T) is decidable: g has a root in T iff it had one at its decision step. Q_e ⊄ T, so Q_e ∩ T = Q.

*Step 1.* For finite Galois N/Q, T ∩ N is computable: a subfield E ⊆ N embeds in T iff the minimal polynomial of a primitive element lies in Root(T); if E embeds by σ then σE ⊆ T ∩ N; so T ∩ N is a subfield of maximal degree among those embeddable, and we enumerate K_s ∩ N until that degree is reached.

*Step 2.* For finite G ⊆ ω, TQ_G/T (Q_G = ∏_{e∈G} Q_e) is cyclic of order L_G = ∏_{e∈G} ℓ_e, with intermediate fields exactly TQ_H, H ⊆ G (each TQ_e/T is cyclic of degree ℓ_e since Q_e ∩ T = Q; the degrees are coprime).

*Step 3.* If β ∈ K_A then β ∈ TQ_G for some finite G ⊆ A, so T(β) = TQ_H for some H ⊆ G with L_H ≤ deg β. Hence β ∈ K_A iff ∃H ⊆ B_β (H ⊆ A ∧ β ∈ TQ_H), B_β = {e : ℓ_e ≤ deg β}. Whether β ∈ TQ_H is decidable: take N finite Galois containing β and Q_H; since N/(T ∩ N) is Galois, T and N are linearly disjoint over T ∩ N and L ↦ L ∩ N is a bijection from fields between T and TN to fields between T ∩ N and N, inverse E ↦ TE; so TQ_H ∩ N = (T ∩ N)Q_H.

*Step 4.* Lower bound: g_e has a root in K_A iff Q_e ⊆ K_A iff ℓ_e | L_G for a finite G ⊆ A iff e ∈ A. Upper bound: let φ define V with 𝒞, M as above. Let γ be primitive for M ∩ K_A; by Step 3, M ∩ K_A = M ∩ TQ_H for some H ⊆ A ∩ B_M, B_M = {e : ℓ_e ≤ [M : Q]}. Stability under Gal(M/M ∩ F) is monotone in F. So V(K_A) ≠ ∅ iff ⋁_{H ⊆ B_M} [⋀_{e∈H} (e ∈ A) ∧ ∃Z ∈ 𝒞 stable under Gal(M/M ∩ TQ_H)], and the second conjunct is decidable (Step 3). This is a ptt-reduction to A. K_A is PAC by (FJ3); for c.e. A it is a c.e. subset of Q̄, presented as in Theorem 3.2. ∎

Galois data. T and K_A have characteristic 0, are perfect, algebraic and PAC, with projective absolute Galois groups. They are **not bounded**, so by Chatzidakis (a PAC field with simple theory is bounded) their theories are not simple. This is why Corollary C(c) is stated in characteristic p.

## 5. Proof of Theorem A and Corollary C

*Theorem A.* H10(K) is c.e. for K ∈ 𝔉, and by Lemma 2.1, H10(K) ≡₁ PB(H10(K)). Conversely for c.e. A, Theorem 3.2 gives a computable field with H10 ≡_ptt A (hence ≡_tt, ≡_T) and ≡₁ PB(A). The order isomorphism: A ≤_ptt B ⇒ PB(A) ≤_m PB(B) by substitution; PB(A) ≤_m PB(B) ⇒ A ≤₁ PB(A) ≤_m PB(B) ⇒ A ≤_ptt B. Part 3 is Theorems 3.2 and 4.1. ∎

*Corollary C.* (a) Apply Theorem A to the corresponding configurations of c.e. sets. (b) If Z ≤_D K over parameters ā (positive-existential model with parameters), substitution gives H10(Z) ≤_m Th_∃(K, ā). For ā algebraic over the prime field and K a field, Th_∃(K, ā) ≤₁ Th_∃(K) = H10(K): let f_i be the minimal polynomials, Γ the finite set of tuples of their roots in K. The existential types of members of Γ form an antichain (an inclusion tp(b̄) ⊆ tp(c̄) yields, by compactness, an elementary extension and an embedding moving b̄ to c̄, which permutes the finite set Γ; following the cycle gives equality). So for each c̄ ∈ Γ with a different type pick an existential ψ_c̄ true of ā and false of c̄; with Ψ(x̄) = ⋀ f_i(x_i) = 0 ∧ ⋀ ψ_c̄(x̄) (inequations are p.e. in a field), φ(ā) holds iff ∃x̄ (Ψ(x̄) ∧ φ(x̄)) does. Hence H10(Z) ≤_m H10(K), and H10(K) would be complete. (c) Take A = ∅′ in Theorem 3.2: H10(K_A) is c.e. with ∅′ ≤₁ H10(K_A), so 1-complete, and computably isomorphic to H10(Z) by Myhill. A fragment of bounded shape (v unknowns, degree d) uses only members of 𝒞 of bounded number and degree, so the list of Theorem 3.1 consists of numbers below a bound B(v, d), and the fragment is decided by the finite set Div(N_A) ∩ [1, B(v, d)]. K_A is pseudo-finite, so Th(K_A) is supersimple (Hrushovski; Chatzidakis–van den Dries–Macintyre); simple theories do not have the strict order property (Shelah), simplicity passes to structures interpretable with parameters, and Th(Z, +, ·) has the strict order property. ∎

The parameter restriction in C(b) cannot be dropped for non-algebraic fields: Q^rc(t) (Q^rc the real algebraic numbers) is computable, its parameter-free H10 is decidable (Q^rc is large, hence existentially closed in Q^rc((t)), and Tarski), but Z is Diophantine in it with the parameter t (Denef 1978).

## 6. Index sets

FI is the set of e such that φ_e codes a computable field (two binary operations and constants, total, satisfying the field axioms).

**Lemma 6.1.** There is a total computable f such that f(a) ∈ FI for all a, K_{f(a)} ≅ F_p^(N_{W_a}) (Theorem 3.2), H10(K_{f(a)}) ≡_ptt W_a, H10(K_{f(a)}) ≡₁ PB(W_a), and K_{f(a)} ≅ K_{f(b)} iff W_a = W_b.

*Proof.* The presentation of Theorem 3.2 is uniform in a and always total (the field is infinite). N_A determines A. ∎

**Theorem 6.2.** (1) FI and U are Π⁰₂-complete. (2) DEC = {e ∈ FI : H10(K_e) decidable} is Σ⁰₃-complete. (3) ONE = {e ∈ FI : H10(K_e) 1-complete} is Σ⁰₃-complete. (4) TCOMP = {e ∈ FI : H10(K_e) ≡_T ∅′} is Σ⁰₄-complete. (5) EQ = {(e, e′) ∈ FI² : H10(K_e) = H10(K_{e′})} is Π⁰₂-complete.

*Proof.* (1) Totality is Π⁰₂ and the axioms are then Π⁰₁. Hardness: from e build a presentation of a fixed computable field whose operations on arguments ≤ n first wait for φ_e(0), …, φ_e(n); it is total iff φ_e is. U: membership of φ is Σ⁰₁ (search for a solution with converging computations), so U ∈ Π⁰₂; hardness by fixing φ = "0 = 0".

(2) e ∈ DEC iff e ∈ FI ∧ ∃i [φ_i total and 0/1-valued ∧ ∀φ (φ_i(φ) = 1 ↔ φ ∈ H10(K_e))]; given totality the biconditional is Δ⁰₂, so the bracket is Π⁰₂ and DEC is Σ⁰₃. Hardness: REC = {a : W_a computable} is Σ⁰₃-complete (Soare XII), and a ∈ REC iff f(a) ∈ DEC.

(4) For e ∈ FI, H10(K_e) = W_{h(e)} for a computable h. e ∈ TCOMP iff e ∈ FI ∧ ∃i [Φ_i^{W_{h(e)}} = ∅′], and the bracket is Π⁰₃ (as in the proof that COMP = {a : W_a ≡_T ∅′} is Σ⁰₄; Soare XII). Hardness: a ∈ COMP iff f(a) ∈ TCOMP, COMP being Σ⁰₄-complete.

(5) Equality of two uniformly c.e. sets is Π⁰₂. Hardness: H10(K_{f(a)}) = H10(K_{f(b)}) iff Div(N_{W_a}) = Div(N_{W_b}) (H10 determines Div through the g_n, and Div determines H10) iff W_a = W_b, which is Π⁰₂-complete.

(3) Upper bound: for c.e. sets 1-completeness equals m-completeness, so e ∈ ONE iff e ∈ FI ∧ ∃i [φ_i total ∧ ∀x (x ∈ ∅′ ↔ φ_i(x) ∈ W_{h(e)})], which is Σ⁰₃. Hardness. By Lemma 6.1, H10(K_{f(a)}) is 1-complete iff PB(W_a) is m-complete iff ∅′ ≤_ptt W_a. We give a computable g with: e ∈ COF ⇒ W_{g(e)} is m-complete; e ∉ COF ⇒ W_{g(e)} is not ptt-complete. Since COF = {e : W_e cofinite} is Σ⁰₃-complete, e ↦ f(g(e)) shows ONE is Σ⁰₃-hard.

Construction of A = W_{g(e)} and an auxiliary c.e. set D, by stages. For n ∈ ω let l(n, s) be the largest k with [n, n + k) ⊆ W_{e,s}; a stage s is n-expansionary if l(n, s) > l(n, t) for all n-expansionary t < s. There are infinitely many n-expansionary stages iff [n, ∞) ⊆ W_e. A is the join of columns A^{[n]}. Requirements, in priority order C₀ > P₀ > C₁ > P₁ > …:
- C_n (coding): at each n-expansionary stage s, enumerate ⟨n, x⟩ into A for every x ∈ ∅′_s for which ⟨n, x⟩ is not restrained by a higher-priority P.
- P_i (diagonalisation against the i-th ptt-reduction Ψ_i): P_i holds a witness x_i, fresh and not in D. When Ψ_i(x_i) has converged to a positive Boolean condition β: if β is true of A_s, P_i is satisfied and does nothing more (positive conditions are monotone, and A only grows, so β(A) is true while x_i ∉ D); if β is false of A_s, enumerate x_i into D and restrain all atoms of β from entering A. If an atom of β is later enumerated by a higher-priority C_n, P_i is injured: it takes a new fresh witness.

Verification. If e ∉ COF, every C_n acts at finitely many stages. By induction on i, P_i is injured finitely often (only by C_n with n ≤ i), and its final witness x satisfies D(x) ≠ Ψ_i^A(x) or Ψ_i(x) diverges. So D ≰_ptt A, and A is not ptt-complete. If e ∈ COF, let n be least with [n, ∞) ⊆ W_e. The C_m and P_i of higher priority than C_n act finitely often (the C_m, m < n, have finitely many expansionary stages; each P_i, i < n, then acts finitely often), so only finitely many ⟨n, x⟩ are restrained, and C_n has infinitely many expansionary stages. Hence A^{[n]} differs from ∅′ on a finite set, so ∅′ ≤_m A and A is m-complete. ∎

Remark 6.3. Isomorphism of computable fields is Σ¹₁-complete in general (Calvert; Friedman–Stanley), quoted, not re-derived. Existential equivalence is only Π⁰₂ (Theorem 6.2(5)).

## 7. Open problems

1. Characteristic 0 version of Corollary C(c): is there a computable bounded (for example pseudo-finite or e-free) PAC field of characteristic 0 with 1-complete H10? This needs a computably presentable bounded PAC field whose algebraic part has a c.e. root set of degree ∅′; the effective tower of Jarden–Shlapentokh produces decidable ones.
2. Finitely generated rings and fields: is H10 always decidable or 1-complete? (Known 1-complete cases: Z, rings of integers of number fields.)
3. A natural (not constructed) computable field with H10 of intermediate c.e. degree.
4. The exact level of "H10(K_e) is tt-complete" and of "H10(K_e) ≡_T X" for a fixed incomplete c.e. X.

## References

- J. Ax, The elementary theory of finite fields, Ann. of Math. 88 (1968).
- A. Cafure, G. Matera, Improved explicit estimates on the number of solutions of equations over a finite field, Finite Fields Appl. 12 (2006).
- Z. Chatzidakis, Simplicity and independence for pseudo-algebraically closed fields, in Models and Computability, LMS Lecture Notes 259 (1999).
- Z. Chatzidakis, L. van den Dries, A. Macintyre, Definable sets over finite fields, J. reine angew. Math. 427 (1992).
- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
- K. Eisenträger, R. Miller, J. Park, A. Shlapentokh, As easy as Q, Trans. AMS (2017).
- M. Fried, M. Jarden, Field Arithmetic, 3rd ed., Springer 2008.
- E. Hrushovski, Pseudo-finite fields and related structures (2002).
- M. Jarden, A. Shlapentokh, On decidable algebraic fields, J. Symb. Logic (2017); arXiv 1502.03885.
- S. Lang, A. Weil, Number of points of varieties in finite fields, Amer. J. Math. 76 (1954).
- J. Myhill, Creative sets, Z. Math. Logik Grundlagen Math. 1 (1955).
- H. Rogers, Theory of Recursive Functions and Effective Computability.
- S. Shelah, Simple unstable theories, Ann. Math. Logic 19 (1980).
- R. Soare, Recursively Enumerable Sets and Degrees, Springer 1987.
