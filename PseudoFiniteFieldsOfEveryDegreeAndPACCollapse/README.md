# Pseudo-finite fields of every c.e. degree, the PAC collapse, and exact query depth

**Status: Informal, for review.**

**Summary.** We build a computable pseudo-finite field F of characteristic 0 that contains Q̄ and has a decidable elementary diagram. Its algebraic extensions K_A = F_{𝐍_A} realise every c.e. positive-truth-table degree as the degree of Hilbert's tenth problem (H10) with coefficients: H10(K_A) ≡_1 PB(A). The construction uses Ax's elementary-equivalence theorem, Łoś, Chebotarev and the effective completeness theorem, and does not need Jarden–Shlapentokh.

With A the halting set, H10(K_A) is 1-complete, yet H10 with integer coefficients is decidable. The theory of K_A is supersimple, so K_A interprets no Z, and every bounded-shape fragment is decidable.

For every PAC field of characteristic 0, parameter-free H10 has exactly the ptt-degree of the root set. A Universal Engine argument gives the exact uniform decision-tree depth r(d) ~ 2√(d/log d) of the one-unknown, degree-d fragment.

We also record two status updates from cited results:
- the no-intermediate-degrees conjecture for finitely generated rings and fields holds with coefficients;
- F_q(t) is removed as a candidate rigid listable domain without DPRM.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Computable pseudo-finite K_A ⊇ Q̄ of characteristic 0: H10(K_A) ≡_ptt A, ≡_1 PB(A); A ≤_1 H10(K_A) by one equation in one unknown; fragments decidable; H10_Z(K_A) decidable; supersimple, so no interpretation of Z | PROVED modulo Ax, Fried–Jarden, Hrushovski / Chatzidakis–van den Dries–Macintyre, Shelah |
| 2 | Every PAC field K of characteristic 0: H10_Z(K) ≡_ptt Root_Z(K), and H10_Z(K) ≡_1 PB(Root_Z(K)) | PROVED |
| 3 | Universal Engine: exact uniform query depth of the one-unknown, degree-d fragment over the family K_A is r(d) = max #primes with sum ≤ d, ~ 2√(d/log d); two finite witnesses | PROVED |
| 4 | No intermediate degrees: H10 with coefficients is 1-complete for every infinite finitely generated commutative ring and field, number fields included | PROVED modulo cited results |
| 5 | F_q(t) has DPRM, so it is not a rigid listable domain with a Diophantine model of Z without DPRM | PROVED modulo Goel |

## Earlier packages affected
- **PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic, Theorem 1.2:** second proof, independent of Jarden–Shlapentokh. It adds the opposite parameter-free behaviour: here H10_Z is decidable.
- **HilbertTenthDegreesOfComputableFields:** Theorem 3.1(b) (1-degrees = PB(A)) now holds within pseudo-finite, hence supersimple, fields of characteristic 0; Theorem 4.1 had only unbounded PAC fields. Conjecture 6 is settled with coefficients (Theorem 4).
- **HilbertTenthCompleteForFinitelyGeneratedRings:** its open case "number fields" is closed (Theorem 4).
- **RootAndHilbertTenthDegreePairsOfFields, question 2:** for PAC fields the parameter-free pairs collapse to the diagonal, algebraic or not (Theorem 2). With coefficients the pair (0, any c.e. ptt-degree) occurs (Theorem 1).
- **DiophantineInterpretabilityBetweenRings, Q1:** the candidate F_q(t) is excluded (Theorem 5); Q(t) remains.
- **MyhillCollapseForDiophantineProblems:** new rows. H10(K_A) for A = K is computably isomorphic to K, and H10_Z(K_A) is decidable.

## Proofs

Conventions. H10(K) = polynomial systems with coefficients from the computable field K that are solvable in K. H10_Z(K) = integer-coefficient systems only. Root_Z(K) = one-variable integer polynomials with a root in K. PB(A) = the set of true positive Boolean combinations of atoms "m ∈ A". q_0 < q_1 < … is the list of all primes; Q_A = {q_m : m ∈ A}; 𝐍_A = ∏_{m∈A} q_m (squarefree supernatural number).

## Theorem 1 (PROVED modulo Ax, Fried–Jarden, Hrushovski; no use of Jarden–Shlapentokh)

There is a computable pseudo-finite field F of characteristic 0 with decidable elementary diagram and Q̄ ⊆ F. For every c.e. set A the field K_A := F_{𝐍_A} (the union of the unique extensions of F of degrees dividing 𝐍_A) satisfies:

1. K_A has a computable presentation, uniformly in a c.e. index of A.
2. K_A is pseudo-finite (perfect, PAC, Gal(K_A) ≅ Ẑ). Its theory is supersimple of SU-rank 1, so Z is not interpretable in K_A even with parameters.
3. A ≤_1 H10(K_A), via one equation in one unknown, g_{q_m}(x) = 0.
4. H10(K_A) ≤_ptt A, so H10(K_A) ≡_ptt A and H10(K_A) ≡_1 PB(A).
5. Every bounded-shape fragment H10_{v,d}(K_A) is decidable.
6. H10_Z(K_A) is decidable. It is the set of integer systems that are consistent over C.

With A the halting set, H10(K_A) is 1-complete (computably isomorphic to H10(Z) by Myhill), while H10_Z(K_A) is decidable.

**Proof.** *(a) Existence of a pseudo-finite field containing Q̄.* Let L_1 ⊂ L_2 ⊂ … be finite Galois extensions of Q with union Q̄. Let S_k be the set of primes that split completely in L_k and do not divide the discriminant of a fixed integral primitive element of L_k. Each S_k is infinite (Schur's elementary theorem, or Chebotarev), and the S_k decrease. Hence there is a nonprincipal ultrafilter U on the primes that contains every S_k. Put F* = ∏ F_p / U. By Ax (1968), F* is pseudo-finite, and it has characteristic 0 because U is nonprincipal. Let f ∈ Z[x] be nonconstant with splitting field in L_k. Then f has a root mod p for all but finitely many p ∈ S_k, so f has a root in F* by Łoś. Therefore the algebraic part of F* is algebraically closed, that is, Q̄.

*(b) A decidable model.* Let T_c consist of three groups of axioms:
- the axioms of pseudo-finite fields: perfect, PAC (elementary by Fried–Jarden, Field Arithmetic, Ch. 11), and exactly one extension of each degree n;
- char ≠ p for every prime p;
- ∃x f(x) = 0 for every nonconstant f ∈ Z[x].

T_c is recursive and consistent, since F* is a model. It is complete: two models are pseudo-finite of characteristic 0 with algebraic parts isomorphic to Q̄, so by Ax's elementary-equivalence theorem (Fried–Jarden Thm 20.3.3, with e = 1) they are elementarily equivalent. A complete recursively axiomatised theory is decidable and has a decidable model (effective Henkin construction). Let F be such a model. Its algebraic part is Q̄. Gal(F) is procyclic with exactly one open subgroup of each index, so Gal(F) ≅ Ẑ. For each n let F_n be the unique degree-n extension of F, and for a supernatural number 𝐍 let F_𝐍 = ∪_{n|𝐍} F_n.

*(c) Effectivity.* For each n, search F[x] for a monic g_n of degree n that is irreducible over F. Irreducibility is a first-order condition on the coefficients, so this is decided by the diagram of F. Then F_n = F[x]/(g_n) is interpretable in F and has decidable diagram. An embedding F_n → F_{nm} is found by finding a root of g_n in F_{nm}. Set N_s = ∏_{m∈A_s} q_m. Then K_A is the direct limit of the uniformly computable chain F_{N_s} along computed embeddings, which proves (1). It contains F, and hence the polynomials g_q.

*(d) Galois data.* K_A is an algebraic extension of the PAC field F, so it is PAC (Fried–Jarden Cor. 11.2.5). Gal(K_A) is the closed subgroup 𝐍_AẐ = ∏_ℓ ℓ^{v_ℓ(𝐍_A)}Z_ℓ, which is ≅ Ẑ because each exponent is 0 or 1. So K_A is pseudo-finite. Pseudo-finite fields are supersimple of SU-rank 1 (Hrushovski; Chatzidakis–van den Dries–Macintyre). Simple theories do not have the strict order property (Shelah). (Z, +, ·) defines an order with infinite chains, and an interpretation with parameters would transfer the strict order property to Th(K_A), contradicting simplicity. This proves (2).

*(e) Detectors.* g_q has a root in K_A ⟺ F_q ⊆ K_A (a root generates a degree-q extension, which is unique) ⟺ q | 𝐍_A ⟺ q ∈ Q_A. So m ∈ A ⟺ g_{q_m} ∈ H10(K_A), which proves (3).

*(f) Upper bound.* Let V be a system whose coefficients appear at stage s, so V is defined over F_N with N = N_s known. Work over F̄ = ∪_n F_n. This is computable, and every F_n has a splitting algorithm by (c). Let 𝒞(V) be the smallest family that contains the irreducible components of V and the irreducible components of W_1 ∩ W_2 for any W_1, W_2 in the family. It is finite, because a component of W_1 ∩ W_2 with W_1 ⊄ W_2 has smaller dimension. It is computable by primary decomposition over fields with splitting algorithms (Seidenberg). It is stable under Gal(F_N).

Lemma (PAC criterion). Let K be a perfect PAC field and V a variety defined over K. Then V(K) ≠ ∅ iff some W ∈ 𝒞(V) is defined over K (absolute irreducibility is automatic).

Proof. (⇐) K is PAC and W is an absolutely irreducible K-variety, so W has a K-point. (⇒) Let P ∈ V(K) and let W_P be an inclusion-minimal member of 𝒞(V) containing P. If W ∈ 𝒞(V) also contains P, the component of W_P ∩ W through P lies in 𝒞(V) and is contained in W_P. By minimality it equals W_P, so W_P ⊆ W. Hence W_P is the least member of 𝒞(V) through P. For τ ∈ Gal(K), τW_P ∈ 𝒞(V) contains τP = P, so W_P ⊆ τW_P. Both are irreducible of the same dimension, so W_P = τW_P. A Galois-stable closed subvariety of a variety over a perfect field is defined over K. ∎

The field of definition of W ∈ 𝒞(V) over F_N is F_{N k_W}, where k_W is the length of the Gal(F_N)-orbit of W. This is computable, because the orbit can be computed inside F̄. So W is defined over K_A ⟺ N k_W | 𝐍_A ⟺ k_W is squarefree, coprime to N, and every prime factor of k_W lies in Q_A. By the Lemma,

  V ∈ H10(K_A) ⟺ ⋁_{W ∈ 𝒞(V), k_W squarefree, (k_W, N) = 1} ⋀_{q | k_W} [q ∈ Q_A].

This is a positive Boolean formula computed from V, so H10(K_A) ≤_ptt A.

H10 over a field is a cylinder and is closed under positive Boolean combinations: a conjunction is a union of systems in disjoint unknowns, and a disjunction is the system of all products f_i g_j in disjoint unknowns. Replacing each atom m ∈ A by g_{q_m} therefore gives PB(A) ≤_m H10(K_A). With the ptt upper bound this gives H10(K_A) ≡_m PB(A), hence ≡_1 PB(A) (both are cylinders), which completes (4).

*(g) Fragments.* For v unknowns and degree ≤ d, refined Bézout (Fulton; Heintz) bounds deg V by d^v and the number of components of W_1 ∩ W_2 by deg W_1 · deg W_2. Induction on dimension then bounds |𝒞(V)| by some B(v, d). Hence k_W ≤ B(v, d), and the formula in (f) mentions only the primes q ≤ B(v, d). A fixed finite table of A ∩ {m : q_m ≤ B} therefore decides the fragment, which proves (5).

*(h) Parameter-free.* Q̄ ⊆ F ⊆ K_A. An integer system with a solution in C has one in Q̄ by the Nullstellensatz. So H10_Z(K_A) is the set of systems consistent over C, which is decidable (Gröbner bases), and (6) follows. ∎

**What changes.** PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic, Theorem 1.2, obtained a computable pseudo-finite field of characteristic 0 with 1-complete H10 from Jarden–Shlapentokh (arXiv 1502.03885, Thm 2). Theorem 1 gives a second proof that uses only Ax, Łoś, Schur/Chebotarev and the effective completeness theorem. It also gives the full 1-degree classification of HilbertTenthDegreesOfComputableFields Theorem 3.1(b) inside the class of pseudo-finite (supersimple) fields of characteristic 0, where that package's Theorem 4.1 had only unbounded PAC fields. In the earlier algebraic fields, H10_Z is already 1-complete. Here H10_Z is decidable and H10 with coefficients is 1-complete: the gap between the two conventions, separated in HilbertTenthCompleteForFinitelyGeneratedRings, is as large as possible for pseudo-finite fields.

## Theorem 2 (PROVED). For every PAC field K of characteristic 0, H10_Z(K) ≡_ptt Root_Z(K), and hence H10_Z(K) ≡_1 PB(Root_Z(K)).

**Proof.** Let E = K ∩ Q̄. For V over Q, 𝒞(V) is computed over Q̄ and is Gal(Q)-stable. Geometric components of Q-varieties are defined over Q̄ and remain irreducible over K̄. A member W of 𝒞(V) is Gal(K)-stable iff its field of definition F_W, a number field, lies in E, since Gal(K) acts on Q̄ through the surjection Gal(K) → Gal(E). Let h_W be the minimal polynomial of a primitive element of F_W. Then h_W ∈ Root_Z(K) iff some conjugate σW is defined over E, and σW ∈ 𝒞(V). By the Lemma,

  V ∈ H10_Z(K) ⟺ ⋁_{W∈𝒞(V)} [h_W ∈ Root_Z(K)].

The converse reduction Root_Z ≤_1 H10_Z is trivial. For the 1-degree, H10_Z(K) is a cylinder and closed under positive Boolean combinations, exactly as in Theorem 1 (f). ∎

**What changes.** RootAndHilbertTenthDegreePairsOfFields, open question 2, asked whether PAC fields give the same freedom of pairs (deg Root, deg H10). They give none: for every PAC field of characteristic 0, algebraic or not, the parameter-free pair lies on the diagonal. With coefficients, Theorem 1 realises (deg Root_Z, deg H10) = (0, any c.e. ptt-degree) in pseudo-finite fields.

## Theorem 3 (PROVED; Universal Engine × degrees). The exact uniform query depth of the one-unknown fragment is r(d).

Setting: the Engine contract of UniversalEngineDiscovery. The worlds are all A ⊆ N, with fields K_A = F_{𝐍_A} for the F of Theorem 1. The questions are "m ∈ A?" at unit price. The instance is f ∈ F[x] of degree ≤ d, and the answer is "f has a root in K_A". Let D(d) be the largest, over such f, of the least depth of a correct decision tree. Put r(d) = max{|P| : P a set of primes, Σ_{q∈P} q ≤ d}. Then D(d) = r(d). If q_m runs over all primes, the prime number theorem gives r(d) ~ 2√(d / log d).

**Proof.** *Upper bound.* Let k_1, …, k_s be the degrees of the irreducible factors of f over F, so Σ k_i ≤ d. As in Theorem 1 (e),

  f has a root ⟺ ⋁_i [k_i squarefree ∧ ∀q | k_i: q ∈ Q_A].

Let P_i be the set of primes dividing k_i. For integers ≥ 2 the sum is at most the product, so Σ_{q∈∪P_i} q ≤ Σ_i Σ_{q∈P_i} q ≤ Σ_i k_i ≤ d. Hence |∪P_i| ≤ r(d), and asking those bits decides f.

*Lower bound.* Take P with |P| = r(d) and Σ_{q∈P} q ≤ d, and put f = ∏_{q∈P} g_q. The answer is OR_{q∈P}[q ∈ Q_A], and every assignment to these bits occurs for some A. OR is evasive: on the path where every queried bit is 0, a tree of depth < |P| leaves a bit unasked, and the two values of that bit need different answers.

*The Engine's two finite witnesses.* The tree above is the first. The second is the r(d) + 1 worlds A = ∅ and A = {m} for q_m ∈ P: every tree of depth < r(d) fails on one of them. ∎

**Remark (Nerode mechanism, CLASSICAL).** For a uniformly computable family K_A with H10(K_A) ≤_e A uniformly, a uniform tt-bound holds iff, for each instance V, the map A ↦ [V ∈ H10(K_A)] is clopen on 2^N with c.e. open negative side. This is UniversalEngineDiscovery Theorem 1 (compactness ⇒ finite tree) on Cantor space. The PAC Lemma supplies the negative side in Theorems 1–2. The transcendence-degree-1 fields of RootAndHilbertTenthDegreePairsOfFields Theorem 1.2 lack it, which is why they reach only an e-reduction.

## Theorem 4 (PROVED modulo cited results). Conjecture 6 of HilbertTenthDegreesOfComputableFields holds with coefficients.

The conjecture: "H10 of every infinite finitely generated ring or field is decidable or 1-complete." With coefficients it now holds in full, and every such problem is 1-complete.
- Rings: HilbertTenthCompleteForFinitelyGeneratedRings Theorem 1.1 (Koymans–Pagano; Eisenträger's reduction).
- Fields of positive characteristic, and fields of characteristic 0 with transcendence degree ≥ 1: the same package, Theorem 2.1, together with H10EveryNumberFieldConsequences (all finitely generated fields of characteristic 0).
- Number fields, the only case left open there: Alpöge et al. with Bhargava–Burungale (arXiv 2612.08971) give a parameter-free Diophantine definition of Z in every number field K. That is an m-reduction H10(Z) ≤_m H10_Z(K) ≤ H10(K), and both problems are c.e., so both are 1-complete (Myhill).

The parameter-free conjecture remains open for some characteristic-0 rings, e.g. Z[x, y]/(x² + y² + 1); see below.

## Theorem 5 (PROVED modulo Goel). F_q(t) is not a candidate for DiophantineInterpretabilityBetweenRings Q1.

Goel (hexagon:2612.04094, Thm C) proves that every global function field has the DPRM property, with parameters: every c.e. relation is Diophantine. So F_q(t) with constant t lies in (U), not in (Z) ∖ (U). The only named candidate left is Q(t), and there the question is equivalent to Q[t] being Diophantine in Q(t), which is open.

## Open questions
1. Parameter-free H10 of R = Z[x, y]/(x² + y² + 1). Every ring homomorphism out of R lands in a non-real ring, for example R → Z[i], so H10_Z(Z) ⊆ H10_Z(R) ⊆ H10_Z(Z[i]). An m-reduction would follow from a Diophantine definition of Z in Z[i] whose witnesses for integers lie in Z; Denef's Pell-equation definition plausibly has this property, but it was not checked. Denef's "x ≠ 0" trick fails in R: for d = x, (d) contains no element (2f − 1)(3g − 1).
2. A field with undecidable H10 all of whose proper finite extensions have decidable H10. Obstructions: over a procyclic base the finite extensions F_{𝐍m} keep all but finitely many bits; real fields are excluded, since a real field all of whose proper finite extensions are non-real is real closed.
3. Bounded PAC fields with Gal ≅ F̂_e (e ≥ 2) and 1-complete H10. Coding through infinite-index subgroups generally destroys finite generation, so the coding must sit in the algebraic part.
4. A PAC field with 1-complete H10 that interprets Z.
5. Is Q[t] Diophantine in Q(t)?

## Credits
J. Ax; M. Fried and M. Jarden (Field Arithmetic); E. Hrushovski; Z. Chatzidakis, L. van den Dries and A. Macintyre; S. Shelah; J. Łoś; I. Schur; N. Chebotarev; A. Seidenberg; W. Fulton and J. Heintz (refined Bézout); J. Myhill; A. Nerode; M. Jarden and A. Shlapentokh (arXiv 1502.03885), for comparison; P. Koymans and C. Pagano; K. Eisenträger; L. Alpöge et al. and M. Bhargava and A. Burungale (arXiv 2612.08971, 2611.16130); D. Goel (hexagon:2612.04094); J. Denef. Earlier packages are cited by name. The Universal Engine contract is from UniversalEngineDiscovery.

Authored by AI; not verified by humans.
