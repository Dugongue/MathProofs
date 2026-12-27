# Integer witnesses for the pointless conic ring, e-free PAC fields of every c.e. degree, and finite-extension invariance of H10 for PAC and PRC fields

Status: Informal, for review.

This note settles three of the questions left open by PseudoFiniteFieldsOfEveryDegreeAndPACCollapse. It also proves an obstruction for a fourth.

1. **The pointless conic ring.** Parameter-free H10 of R = Z[x, y]/(x² + y² + 1) is 1-complete. The same holds for every ring that has a homomorphism into the ring of integers of an imaginary quadratic field, and single equations in 16 unknowns are already undecidable. The proof uses the Diophantine definition of Z in imaginary quadratic rings due to Matiyasevich and Sun and to Sun, after checking that its witnesses for integers can be taken in Z.
2. **e-free PAC fields.** Fix e ≥ 1, finite or ω. For every c.e. set A there is a computable PAC field L_A of characteristic 0 with Gal(L_A) ≅ F̂_e and H10(L_A) ≡_ptt A. For finite e the field is bounded PAC, so its theory is simple. The construction codes A through the non-normal closed subgroup ⟨x_1^u, x_2, …, x_e⟩ of a free profinite group. This answers the bounded PAC case that had been blocked by the "infinite index destroys finite generation" obstruction.
3. **Finite-extension invariance.** For a computable PAC field of characteristic 0, the Turing degree of H10 is the same for the field and for every finite extension of it. For a PRC field, H10 is computable from H10 of at most two proper finite extensions. Consequently, no field answering RootAndHilbertTenthDegreePairsOfFields Q3 is PAC, PRC, algebraically closed or real closed.

Conventions. H10(K) is the set of polynomial systems with coefficients in the computable ring K that have a solution in K. H10_Z(K) is the same with integer coefficients only (the parameter-free version). PB(A) is the set of true positive Boolean combinations of atoms "m ∈ A". q_0 < q_1 < … lists the primes, and Q_A = {q_m : m ∈ A}.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | H10(Z) ≤_m H10_Z(R) for every commutative ring R that has a homomorphism into O_K, K imaginary quadratic; in particular H10_Z(Z[x,y]/(x²+y²+1)) is 1-complete, and undecidable already for single equations in 16 unknowns | PROVED modulo Sun (arXiv 2608.03992, §2) |
| 2 | For each e ∈ {1, 2, …, ω} and each c.e. A, a computable PAC field L_A ⊇ Q̄ of characteristic 0 with Gal(L_A) ≅ F̂_e, H10(L_A) ≡_ptt A and H10(L_A) ≡_1 PB(A); H10_Z(L_A) decidable; bounded-shape fragments decidable; simple theory for finite e | PROVED modulo Fried–Jarden (existence and decidability of e-free PAC fields), Gaschütz, Baumslag, Chatzidakis |
| 3 | For a computable perfect PAC field K of characteristic 0 and every finite extension L: H10(K) ≡_T H10(L) ≡_T Split(K) | PROVED modulo Seidenberg / Fried–Jarden Ch. 19 (effective elimination) |
| 4 | For a computable PRC field K of characteristic 0 that is not real closed, there are proper finite extensions L_1, L_2 (possibly equal) with H10(K) ≤_T H10(L_1) ⊕ H10(L_2) | PROVED modulo Prestel (PRC fields) and the same effective elimination |
| 5 | Corollary: a field with undecidable H10 whose proper finite extensions all have decidable H10 cannot be PAC, PRC, algebraically closed or real closed | PROVED (from 3, 4) |
| 6 | The exact query depth r(d) of the one-unknown fragment (PseudoFiniteFieldsOfEveryDegreeAndPACCollapse Thm 3) holds verbatim for the e-free fields L_A | PROVED |
| 7 | Q[t] Diophantine in Q(t)? Z Diophantine in Q (Bhargava–Burungale) does not decide it: Denef already gives Z Diophantine in Q(t) with parameter t | no progress; OPEN (Kollár, Question 8) |
| 8 | A PAC field with 1-complete H10 that interprets Z | OPEN |

---

## Theorem 1. Integer witnesses and the pointless conic ring

**Theorem 1.** Let R be a commutative ring with 1 that has a ring homomorphism φ: R → O_K, where K is an imaginary quadratic field. Then H10(Z) ≤_m H10_Z(R), uniformly, by a map whose output is a single equation; single equations in 16 unknowns are already undecidable over R. If R is moreover countable and computable, H10_Z(R) is 1-complete. In particular this holds for R = Z[x, y]/(x² + y² + 1), via φ(x) = i, φ(y) = 0 into Z[i]. It also holds via x ↦ ω, y ↦ ω² into Z[ω], and via x ↦ √−2, y ↦ 1 into Z[√−2].

**The ingredient (Sun, arXiv 2608.03992, Theorem 1.1 and its proof; the case d = 1 is Matiyasevich–Sun, arXiv 2002.12136).** Let d be a positive squarefree integer and K = Q(√−d). For P ∈ Z[z_1, …, z_10], Sun writes down an explicit integer polynomial P̃_d in 16 unknowns (z_1, …, z_10, v, x_1, x_2, y_0, w, m) with the following two properties.

- (Soundness) If P̃_d has a zero in O_K, then P has a zero in Z with z_10 ≠ 0.
- (Integer completeness) If P has a zero in Z with z_10 ≠ 0, then P̃_d has a zero with all 16 coordinates in Z.

Soundness is Sun's argument, built from three lemmas:
- x² − 3y² = 1 forces x, y ∈ Z;
- Lemmas 2.5–2.6 force Z_1, Z_2 ∈ Z;
- Lemma 2.2 handles divisibility.

Completeness needs checking, because Sun states it as solvability in O_K. Reading the proof of Theorem 1.1 together with Lemma 2.6, every witness can be taken in Z:
- v, x_1, x_2 and y_0 are integers by the "moreover" clause of Lemma 2.6. There v = u_{n+1}/(4w_1w_2), y_0 = u_n and x_j = ε_j(k_j − q_j)/u_n, where u is the integer sequence u_{n+1} = 4u_n − u_{n−1}.
- The square roots required by "g(x_j, y_0, Z_j) ∈ □" are the integers u_{k_j n + 1} − 2u_{k_j n}.
- w is an integer by Lemma 2.1, the Chinese remainder theorem.
- m is an integer. In Lemma 2.2, A_1 = α² and A_2 = β² are integer squares and S | T in Z. The quartic F(A_1, A_2, S, T, m) factors as ∏((T − mS)² − (α ± β)²S²). So m = T/S ∓ (α ± β) ∈ Z is a root.

**Proof of Theorem 1.** Sun's construction is written for 10 unknowns but nothing in Lemmas 2.1–2.6 or in Lemma 2.7 (Matiyasevich–Sun, for x_1, …, x_n) uses n = 10. For P ∈ Z[z_1..z_n] it gives P̃_d in n + 6 unknowns with the same two properties relative to Z_≠^{(n)} = {P : P has a zero in Z^n with z_n ≠ 0}. H10(Z) ≤_m ⋃_n Z_≠^{(n)} by P ↦ P² + (z_{n+1} − 1)². So it suffices to show P ∈ Z_≠ ⟺ P̃_d ∈ H10_Z(R). The 16-unknown statement is the case n = 10 together with Sun's Theorem-S (Sun 2021: Z_≠^{(10)} is undecidable).

(⇒) Integer completeness gives an integer zero of P̃_d. Its image under the unique ring map Z → R is a zero in R, because P̃_d has integer coefficients.

(⇐) Let ρ ∈ R^16 be a zero. Then φ(ρ) ∈ O_K^16 is a zero, because φ is a ring homomorphism and P̃_d has integer coefficients. Soundness gives P ∈ Z_≠.

If R is computable, H10_Z(R) is c.e. It is a cylinder, because adjoining a dummy unknown is injective. Myhill's theorem then gives 1-completeness. ∎

**Remarks.**
1. *Why the witnesses matter.* Any parameter-free Diophantine definition D of Z in O_K gives soundness after pushing forward along φ. Completeness, however, needs an R-point of D(t, ·) for each integer t, and R need not contain O_K. For R = Z[x,y]/(x²+y²+1), R ⊗ Q is the coordinate ring of a pointless conic minus a degree-2 point. R contains no square root of −1, and its units are ±1. A definition with witnesses in O_K ∖ Z, such as Denef's "x ≠ 0" device, would not transfer. Witnesses in Z ⊂ R always do.

   This is the "way back" obligation of UniversalEngineTransport: a change of domain R → O_K needs a preserved object on the return trip. Here that object is the integer solution.
2. *General form.* Call a domain O **Z-witnessed** if there is a parameter-free Diophantine D(t, w) with D(O) ⊆ Z and, for each t ∈ Z, D(t, w) solvable with w ∈ Z^k. Then H10(Z) ≤_m H10_Z(R) for every R with a homomorphism into a Z-witnessed ring. Z and every O_K with K imaginary quadratic are Z-witnessed (Theorem 1). Any ring R that is an O-algebra with an O-point (a section O → R → O), for O the ring of integers of a number field, is also covered, since then the number-field definitions of Z have witnesses already in O ⊆ R.

**What changes.**
- HilbertTenthDegreesOfComputableFields, Conjecture 6 (parameter-free form) and PseudoFiniteFieldsOfEveryDegreeAndPACCollapse, open question 1: settled for Z[x,y]/(x²+y²+1), and for every finitely generated ring with a point over Z or over the ring of integers of an imaginary quadratic field. In each case the answer is 1-complete, with 16 unknowns.
- The inclusion H10_Z(Z) ⊆ H10_Z(R) ⊆ H10_Z(Z[i]) noted there is now realised by an m-reduction H10(Z) ≤_m H10_Z(R).

**Still open in the parameter-free conjecture.** Rings with points only over S-integers, such as Z[1/2][x, y]/(x² + y² + 1), which maps to Z[i, 1/2] but not to any O_K. Sun's Lemma 2.4 uses integrality of O_K.

---

## Theorem 2. e-free PAC fields of every c.e. ptt-degree

**Setting.** Fix e ∈ {1, 2, …} ∪ {ω}.

*The base field F.* Let T_e be the theory with these axioms:
- PAC;
- characteristic 0;
- every nonconstant f ∈ Z[x] has a root;
- Gal ≅ F̂_e. For PAC fields this is an elementary condition, by Fried–Jarden, Field Arithmetic, Ch. 20 (§20.4) for finite e and Ch. 27 for ω-free.

T_e is consistent. For almost all σ ∈ G_E^e with E = Q̄(t) countable Hilbertian, E_s(σ) is PAC with Gal ≅ F̂_e (Fried–Jarden Thms 18.5.6, 18.6.1), and it contains Q̄. The ω case is Fried–Jarden Ch. 23 and 27.

T_e is complete, by the elementary equivalence theorem for e-free (resp. ω-free) PAC fields: two such fields of characteristic 0 are elementarily equivalent iff their algebraic parts are isomorphic (Fried–Jarden Ch. 20, Thm 20.3.3 and its corollaries). Here both algebraic parts are Q̄. A recursively axiomatised complete theory is decidable and has a decidable model (effective Henkin construction). Let F be such a model.

*A computable basis.* F has a splitting algorithm, so F̄ is computable with F ⊆ F̄ decidable. Fix a computable cofinal tower N_1 ⊂ N_2 ⊂ … of finite Galois extensions of F, for instance splitting fields of f_1⋯f_j for an enumeration (f_j) of F[x]. Each Galois group G_j = Gal(N_j/F) is computable and needs at most e generators, being a quotient of F̂_e.

Choose a generating e-tuple of G_1. Given one of G_j, lift it to a generating e-tuple of G_{j+1}. This is always possible by Gaschütz's lemma, and the search is finite. The limit (x_1, …, x_e) topologically generates Gal(F) ≅ F̂_e, so it is a basis, because F̂_e is Hopfian (Fried–Jarden Lemma 16.10.7). For e = ω, use the same procedure on finite subtuples, with x_i ↦ 1 in G_j for i > j.

**Lemma 2.1 (free subgroups of infinite index).** Let u ∈ Ẑ have every ℓ-adic component u_ℓ ≠ 0. Then the closed subgroup H_u generated by y = x_1^u, x_2, …, x_e is free on these generators, so H_u ≅ F̂_e.

*Proof.* Let B be a finite group and b_1, …, b_e ∈ B. We construct a continuous homomorphism H_u → B with y ↦ b_1 and x_i ↦ b_i (i ≥ 2).

Let r = ord(b_1) and g = ∏_{ℓ | r} ℓ^{v_ℓ(u)}, which is finite because each u_ℓ ≠ 0. Put R = rg and let C = ⟨c⟩ be cyclic of order R. Then gcd(u, R) = g, so c^u = c^{u mod R} has order R/g = r.

Form the amalgamated product B ∗_{⟨b_1⟩ = ⟨c^u⟩} C, identifying c^u with b_1. An amalgamated product of two finite groups is residually finite (Baumslag 1963), so it has a finite quotient B̃ into which B and C both embed.

Let χ: F̂_e → B̃ send x_1 ↦ c and x_i ↦ b_i. Then χ(y) = c^u = b_1. So χ restricted to H_u takes the generators to b_1, …, b_e, has image in B, and is the required homomorphism.

Hence the canonical epimorphism θ: F̂_e → H_u, basis ↦ (y, x_2, …), has the following property: every finite quotient map F̂_e → F̂_e/V factors through θ. So ker θ ⊆ ⋂V = 1. ∎

For u = N ∈ Z_{>0} this gives H_N = ⟨x_1^N, x_2, …⟩̄ ≅ F̂_e. For e ≥ 2 its index is infinite: an open subgroup of index n of F̂_e is free of rank 1 + n(e − 1), by Nielsen–Schreier.

**Theorem 2.** Let A be c.e., with enumeration A_s and N_s = ∏_{m ∈ A_s} q_m. Define u_A ∈ Ẑ by (u_A)_ℓ = ℓ if ℓ ∈ Q_A and 1 otherwise. Put L_A = F̄^{H_{u_A}}. Then:

1. L_A = ⋃_s F̄^{H_{N_s}} is an increasing union of uniformly decidable subfields of F̄. Hence L_A has a computable presentation, uniformly in a c.e. index of A.
2. L_A is perfect and PAC with Gal(L_A) ≅ F̂_e. For finite e it is bounded PAC, so Th(L_A) is simple (Chatzidakis; Hrushovski), and Z is not interpretable in L_A even with parameters (simple theories lack the strict order property).
3. A ≤_1 H10(L_A), via one equation in one unknown.
4. H10(L_A) ≤_ptt A. Hence H10(L_A) ≡_ptt A and H10(L_A) ≡_1 PB(A).
5. H10_Z(L_A) is decidable (Q̄ ⊆ L_A), and every bounded-shape fragment H10_{v,d}(L_A) is decidable.

With A the halting set, L_A is a bounded PAC field with Gal ≅ F̂_e and 1-complete H10, for every finite e ≥ 1. The case e = 1 is PseudoFiniteFieldsOfEveryDegreeAndPACCollapse Theorem 1.

*Proof.* (1) First, the subgroups H_{N_s} decrease: N_s | N_{s+1} gives x_1^{N_{s+1}} ∈ ⟨x_1^{N_s}⟩̄. Second, ⋂_s H_{N_s} = H_{u_A}:
- ⊇: u_A ∈ N_sẐ for every s.
- ⊆: let π: F̂_e → Gal(N_j/F) and let r = ord π(x_1). Then ⟨π(x_1)^{N_s}⟩ = ⟨π(x_1)^{gcd(N_s, r)}⟩ and gcd(N_s, r) = ∏_{q∈Q_{A_s}, q|r} q. For large s this stabilises at ∏_{q∈Q_A, q|r} q = gcd(u_A, r). So π(H_{N_s}) = π(H_{u_A}) for large s, and closed subgroups are determined by their finite images.

Fixed fields of a decreasing chain of closed subgroups have union equal to the fixed field of the intersection. For α ∈ N_j, membership α ∈ F̄^{H_N} is decided by checking that π(x_1)^N, π(x_2), … fix α. This is computable because the basis is computable on G_j. A c.e. subfield of the computable field F̄ has a computable presentation.

(2) An algebraic extension of a PAC field is PAC (Fried–Jarden Cor. 11.2.5), and Gal(L_A) = H_{u_A} ≅ F̂_e by Lemma 2.1. F̂_e has only finitely many open subgroups of each index, so L_A is bounded. Bounded PAC fields have simple theories (Chatzidakis 1999; Hrushovski).

(3) Let U_q = ker(F̂_e → Z/q; x_1 ↦ 1, x_i ↦ 0) and let E_q = F̄^{U_q}, a cyclic extension of degree q. E_q is computable uniformly in q: search for j such that the assignment on G_j extends to a homomorphism, then take the fixed field. Let g_q be the minimal polynomial over F of a primitive element of E_q. The image of H_{u_A} in Z/q is ⟨u_A mod q⟩, which is 0 iff q ∈ Q_A. So g_q has a root in L_A ⟺ E_q ⊆ L_A ⟺ H_{u_A} ⊆ U_q ⟺ q ∈ Q_A, and m ↦ g_{q_m} is a 1-reduction.

(4) Let V have coefficients in F̄^{H_{N_s}}. As in PseudoFiniteFieldsOfEveryDegreeAndPACCollapse Thm 1(f), compute the finite intersection-closed family 𝒞(V) of geometric components and a level j over which all its members are defined. By the PAC criterion (same package), V ∈ H10(L_A) iff some W ∈ 𝒞(V) is stable under π(H_{u_A}). That holds iff:
- π(x_i) ∈ Stab(W) for i ≥ 2, which is computable; and
- k_W | gcd(u_A, r), where k_W is the least k > 0 with π(x_1)^k ∈ Stab(W). This says k_W is squarefree and every prime q | k_W lies in Q_A.

This is a positive Boolean formula in atoms "m ∈ A", computed from V. H10 over a field is a cylinder and closed under ∧ and ∨ (disjoint unknowns, products). Replacing atoms by g_{q_m} therefore gives PB(A) ≤_m H10(L_A), and both equivalences follow.

(5) Integer systems consistent over C have points in Q̄ ⊆ L_A, and consistency over C is decidable. For v unknowns and degree ≤ d we have |𝒞(V)| ≤ B(v, d) by refined Bézout, so k_W ≤ B(v, d). A finite table of A then decides the fragment. ∎

**Corollary 2.2 (Engine).** The exact uniform decision-tree depth of the one-unknown fragment f ∈ F[x], deg f ≤ d, over the worlds L_A (A ⊆ N), is r(d) = max{|P| : P a set of primes with Σ_{q∈P} q ≤ d}.

*Proof.* The x_1-orbit lengths k_i on the roots of f sum to at most d. By the criterion in (4), only the primes dividing some k_i are queried, which gives the upper bound. The lower bound uses f = ∏_{q∈P} g_q and evasiveness of OR, exactly as in PseudoFiniteFieldsOfEveryDegreeAndPACCollapse Thm 3. The two finite witnesses are those of the UniversalEngineDiscovery contract (Theorems 1–2 there). ∎

**What changes.**
- PseudoFiniteFieldsOfEveryDegreeAndPACCollapse, open question 3: solved for every finite e ≥ 2 and for e = ω. That package's obstruction ("coding through infinite-index subgroups destroys finite generation") applies to *normal* subgroups. Closed normal subgroups of F̂_e of infinite index are not finitely generated (Lubotzky–van den Dries). The subgroups H_u are not normal, and Lemma 2.1 shows they stay free of rank e.
- HilbertTenthDegreesOfComputableFields Theorem 3.1(b) (every c.e. 1-degree as H10 of a computable field) is now realised inside each class of e-free PAC fields of characteristic 0.

---

## Theorem 3. Finite extensions do not change the H10 degree of a PAC field

Split(K) denotes the factorisation problem for K[x]. A finite extension L = K[x]/(g) is given its natural presentation, in which K is a decidable subfield with coordinates.

**Lemma 3.1.**
(a) H10(L) decidable ⇒ Split(L) decidable. Uniformly, Split(L) ≤_T H10(L).
(b) Split(K) ≤_T Split(L).
(c) Split(L) ≤_T Split(K) (Kronecker).
(d) H10(L) ≤_m H10(K) (Weil restriction).

*Proof.*
(a) The statement "f has a monic factor of degree k" is a polynomial system in the coefficients of the factor and cofactor. Decide it for each k, then find the factor by search.
(b) Factor f ∈ K[x] over L. Each monic irreducible factor over K is the product of a subset of the L-factors (with multiplicity) whose coefficients have zero non-constant coordinates. Test the finitely many subsets.
(c) and (d) are standard. ∎

**Theorem 3.** Let K be a computable perfect PAC field of characteristic 0 and L/K a finite extension. Then H10(K) ≡_T Split(K) ≡_T Split(L) ≡_T H10(L).

*Proof.* Split(K) ≤_T H10(K) by Lemma 3.1(a). Conversely, with a Split(K) oracle every finite extension of K has a splitting algorithm (Kronecker). In characteristic 0 this is an elimination theory in the sense of Fried–Jarden Ch. 19; see also Seidenberg 1974. So the geometric components of V, the intersection-closed family 𝒞(V), and the Gal(K)-orbits of its members are computable. By the PAC criterion (PseudoFiniteFieldsOfEveryDegreeAndPACCollapse, Lemma in Thm 1(f)), V(K) ≠ ∅ iff some member of 𝒞(V) has orbit length 1. Hence H10(K) ≤_T Split(K). The same argument applies to L, which is again perfect PAC. Lemma 3.1(b), (c) completes the chain. ∎

**Theorem 4 (PRC).** Let K be a computable PRC field of characteristic 0 (Prestel) that is not real closed. Then there are proper finite extensions L_1, L_2 with H10(K) ≤_T H10(L_1) ⊕ H10(L_2).

*Proof.* Let 𝒞'(V) be the smallest family containing the geometric components of V and closed under two operations:
- taking components of W_1 ∩ W_2;
- taking components of Sing(W).

It is finite, since dimensions drop, and Gal(K)-stable.

Let P ∈ V(K) and let W_P be an inclusion-minimal member through P. For any member W ∋ P, the component of W_P ∩ W through P lies in the family, so W_P ⊆ W. Hence W_P is least, and therefore Gal-stable and defined over K. P is a simple point of W_P, otherwise a component of Sing(W_P) through P would be smaller.

Conversely, suppose W ∈ 𝒞'(V) is defined over K and absolutely irreducible, and has simple R-points in every real closure R of K. Then the PRC property gives a K-point of W ⊆ V. So V(K) ≠ ∅ iff some K-defined W ∈ 𝒞'(V) has simple points in all real closures of K.

Choose the extensions according to the orderings of K:
- *Two or more orderings.* Pick a ∈ K positive at some ordering and negative at another. Then a and −a are non-squares. Put L_1 = K(√a) and L_2 = K(√−a), both proper. Every ordering P of K satisfies a >_P 0 or −a >_P 0, and so extends to L_1 or to L_2 with the same real closure.
- *Exactly one ordering.* K is not real closed, so there is a positive non-square a. Put L_1 = L_2 = K(√a).
- *No orderings.* K is PAC; use Theorem 3.

Algebraic extensions of PRC fields are PRC (Prestel). Therefore, for i = 1, 2:

  W has simple R_P-points for all P extending to L_i ⟺ (W ∖ Sing W)(L_i) ≠ ∅.

The right-hand side is an H10(L_i) instance: use the Rabinowitsch trick on the generators of the singular ideal, combined by disjunction. Split(K) ≤_T Split(L_1) ≤_T H10(L_1) makes 𝒞'(V) computable. So V ∈ H10(K) iff some K-defined W ∈ 𝒞'(V) passes both tests. ∎

**Corollary 5.** Let K be a computable field of characteristic 0 that is PAC, PRC, algebraically closed or real closed. If every proper finite extension of K has decidable H10, then H10(K) is decidable.

*Proof.* Algebraically closed and real closed fields have decidable H10 (Tarski), and the remaining cases are Theorems 3 and 4. ∎

**What changes.** RootAndHilbertTenthDegreePairsOfFields Q3 (a field with undecidable H10 all of whose proper finite extensions have decidable H10) remains open. However, every large field of these types is excluded. The pseudo-finite obstruction recorded in PseudoFiniteFieldsOfEveryDegreeAndPACCollapse ("finite extensions keep all but finitely many bits") is a special case of Theorem 3.

A candidate must carry its undecidability "arithmetically", as Q does, rather than through a local–global principle. For PAC and PRC fields, the local data is covered by finitely many finite extensions.

Why the earlier coding attempts fail is now explained. In the PAC case the obstruction is not combinatorial. It is the implication Split(L) ⇒ Split(K), which is coordinate projection.

---

## Remaining questions

1. RootAndHilbertTenthDegreePairsOfFields Q3 for non-large fields. Examples are infinite algebraic extensions of Q that are neither PAC nor PRC, or Hilbertian fields. The pseudo-p-adically closed case is expected to follow as in Theorem 4, with p-adic closures in place of real closures (CONJECTURE).
2. A PAC field with 1-complete H10 that interprets Z. Theorem 2 gives every bounded and ω-free Galois group, but those theories are simple or NSOP_1. An unbounded, non-ω-free projective group whose inverse system interprets arithmetic is needed.
3. Parameter-free H10 of finitely generated rings that have points only over S-integers, e.g. Z[1/2][x,y]/(x²+y²+1).
4. Q[t] Diophantine in Q(t) (DiophantineInterpretabilityBetweenRings Q1; Kollár, *Diophantine subsets of function fields of curves*, Algebra & Number Theory 2 (2008), Question 8). Kollár proves k[t] is not Diophantine in k(t) for uncountable large k of characteristic 0. His method says nothing about countable fields.

## Credits
Z.-W. Sun (arXiv 2608.03992; Theorem-S from Sun 2021); Y. Matiyasevich and Z.-W. Sun (arXiv 2002.12136; J. Number Theory 290); J. Denef (Proc. AMS 48, 1975; the 1978 rational-function-field paper); M. Fried and M. Jarden (Field Arithmetic); W. Gaschütz; G. Baumslag (residual finiteness of amalgams of finite groups); A. Lubotzky and L. van den Dries; Z. Chatzidakis; E. Hrushovski; S. Shelah; A. Prestel; A. Seidenberg; L. Kronecker; A. Tarski; J. Myhill; J. Kollár (arXiv 0708.3451); M. Bhargava and A. Burungale (arXiv 2611.16130). Earlier packages are cited by name. UniversalEngineDiscovery and UniversalEngineTransport supply the finite-witness contract and the "way back" principle.

Authored by AI; not verified by humans.
