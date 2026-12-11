# Proofs

## 0. Notation and the input theorem

P is the set of primes, p_n the n-th prime, R_S = ℤ[S⁻¹] for S ⊆ P, S° = {n : p_n ∈ S}. For X ⊆ ℕ, conversely, P_X = {p_n : n ∈ X}, so (P_X)° = X. Every subset of ℕ is S° for exactly one S, so every enumeration degree is the degree of some S°.

X ≤_e A: there is a c.e. set W with x ∈ X ⟺ ∃ finite D ⊆ A, ⟨x, D⟩ ∈ W. Ψ_e is the e-th enumeration operator, K_A = {⟨e, x⟩ : x ∈ Ψ_e(A)}, A^♢ = ℕ ∖ K_A (the skip), J_e(A) = K_A ⊕ A^♢ (the enumeration jump). A is total if ℕ∖A ≤_e A and cototal if A ≤_e ℕ∖A. A degree is total (cototal) if it contains a total (cototal) set; it is skip-cototal if a^♢ is total, and weakly cototal if it contains A with ℕ∖A of total degree (Em 2610.14399, Defs 1.1, 1.2, 1.5).

HTP(R) is the set of (codes of) integer polynomials with a zero in R, NOHTP(R) its complement among codes of polynomials.

Standard facts used (proved in DiophantineSetsOverSubringsOfQ §4 or classical):
- (E1) Every c.e. set is ≤_e every set.
- (E2) X ≤_e A ⊕ (ℕ∖A) iff X is c.e. in A. Hence X ≤_e A implies X is c.e. in A.
- (E3) A ≤_1 K_A and K_A ≤_e A, so K_A ≡_e A. X ≤_e A iff X ≤_1 K_A. If A ≡_e B then K_A ≡_1 K_B.

**Input (Theorem 1 of DiophantineSetsOverSubringsOfQ).** For all S ⊆ P and X ⊆ ℕ: X is Diophantine over R_S iff X ≤_e S°. The same holds for X ⊆ ℕ^k (compose with a polynomial pairing). HTP(R_S) is computably isomorphic to K_{S°} (its Corollary 2).

*Recheck.* We reread its proof. Lemma 1.1 (x ≠ 0 ⟺ ∃ y, c: xy = Σcᵢ² + 1) is correct with y = ±m. Lemma 1.2 (one polynomial defines ℤ in every R_S) homogenises the Bhargava–Burungale polynomial and adds a nonzero condition on the denominator; correct. The (⇐) direction uses that a squarefree m = ∏_{n∈D} p_n is a unit of R_S iff D ⊆ S°; correct. The (⇒) direction enumerates solutions with denominators whose prime-index set is a finite D and asks D ⊆ S°; correct, and it does not use Bhargava–Burungale. No error found.

## 1. Theorem A: the definability model

**Definition.** For a subring R ⊆ ℚ and A ⊆ ℚ^k, A is *fraction-Diophantine over R* if there is D ⊆ R^{2k}, Diophantine over R, with A = {(x₁/y₁, …, x_k/y_k) : (x, y) ∈ D, all yᵢ ≠ 0}. Since ℤ ⊆ R, every point of ℚ^k has this form. If A ⊆ R^k, then A is fraction-Diophantine over R iff it is Diophantine over R in the usual sense: (⇐) take y = 1; (⇒) t ∈ A ⟺ ∃(x, y) ∈ D with tᵢyᵢ = xᵢ and yᵢ ≠ 0, and yᵢ ≠ 0 is Diophantine (Lemma 1.1).

**Integer code.** For A ⊆ ℚ^k put code(A) = {(a, b) ∈ ℤ^k × ℤ_{≥1}^k : (a₁/b₁, …, a_k/b_k) ∈ A}, viewed as a subset of ℕ via a computable bijection (all representations, not only reduced ones).

**Lemma 1.1.** A is fraction-Diophantine over R_W iff code(A) ≤_e W°.

*Proof.* (⇒) Let D be Diophantine over R_W: (x, y) ∈ D ⟺ ∃ z ∈ R_W^m f(x, y, z) = 0. Then (a, b) ∈ code(A) iff there are x, y, z ∈ R_W with f(x, y, z) = 0, all yᵢ ≠ 0 and aᵢyᵢ = bᵢxᵢ. The set of (a, b) satisfying this is a set of integer tuples defined by an existential formula over R_W. The (⇒) direction of Theorem 1 applies verbatim: search over rational values of (x, y, z) with a common denominator, read off the finite set of prime indices of the denominator, and require it to be a subset of W°. So code(A) ≤_e W°.

(⇐) If code(A) ≤_e W°, then by Theorem 1 (for subsets of ℕ^{2k}, with integers coded by pairs of naturals) there is a polynomial F with (a, b) ∈ code(A) ⟺ ∃ v ∈ R_W^r F(a, b, v) = 0, for integer tuples (a, b). Let D = {(a, b) ∈ R_W^{2k} : a ∈ ℤ^k, b ∈ ℤ_{≥1}^k, ∃ v F(a, b, v) = 0}. It is Diophantine over R_W, because ℤ is Diophantine in R_W by a single formula (Lemma 1.2 of the input package) and positivity of an integer is a sum of four squares plus one. Its image under (a, b) ↦ a/b is A. ∎

**Theorem A.** For V, W ⊆ P: R_V is fraction-Diophantine over R_W iff V° ≤_e W°.

*Proof.* By Lemma 1.1 it suffices to show code(R_V) ≡_e V°. A pair (a, b) with b ≥ 1 is in code(R_V) iff every prime dividing b/gcd(a, b) lies in V. Given (a, b), compute the finite set D of indices of these primes; then (a, b) ∈ code(R_V) ⟺ D ⊆ V°. This is an enumeration reduction code(R_V) ≤_e V°. Conversely n ∈ V° ⟺ (1, p_n) ∈ code(R_V), a many-one reduction V° ≤_m code(R_V). ∎

**Corollary A.** Write R_V ≼ R_W if R_V is fraction-Diophantine over R_W. Then ≼ is a preorder on the subrings of ℚ, and V ↦ deg_e(V°) induces an isomorphism of the quotient partial order onto (D_e, ≤). Moreover R_V ≼ R_W iff HTP(R_V) ≤_1 HTP(R_W).

*Proof.* Theorem A transports ≤_e. Surjectivity: every X ⊆ ℕ equals (P_X)°. The last clause is Corollary 2 of the input package. ∎

**Corollary A′.** If V ⊆ W, then R_V is a Diophantine subset of R_W iff V° ≤_e W°. In particular R_V is Diophantine in ℚ iff V° ≤_e ℕ, i.e. iff V is c.e.

*Proof.* R_V ⊆ R_W, so fraction-Diophantine equals Diophantine (Definition above). For W = P, W° = ℕ, and X ≤_e ℕ iff X is c.e. ∎

The second sentence is a sanity check: after Bhargava–Burungale the Diophantine subsets of ℚ are exactly the c.e. ones.

**Proposition A″ (lattice operations are not invariant).** Write V ≡ V′ for R_V ≼ R_{V′} ≼ R_V.

(i) *Compositum.* Let X ⊆ ℕ be noncomputable. Put V = P_{2X} = {p_{2n} : n ∈ X}, W = {p_{2n} : n ∉ X}, W′ = {p_{2n+1} : n ∉ X}. Then W ≡ W′ (both have degree deg_e(ℕ∖X)). But V ∪ W = {p_{2n}} is computable, so R_{V∪W} has degree 0, while (V ∪ W′)° = 2X ∪ (2(ℕ∖X)+1) ≡_e X ⊕ (ℕ∖X), which is total of Turing degree deg_T X ≠ 0. So R_V·R_W ≢ R_V·R_{W′}.

(ii) *Intersection.* Let Y be noncomputable and X = Y ⊕ (ℕ∖Y), so ℕ∖X ≡_e X. Put V = {p_{2n} : n ∈ X} and W = {p_{2n} : n ∉ X}. Then V ≡ W, but V ∩ V = V has degree deg_e X ≠ 0 while V ∩ W = ∅.

So neither operation descends to D_e. The join deg_e(V°) ∨ deg_e(W°) is the degree of {p_{2n} : n ∈ V°} ∪ {p_{2n+1} : n ∈ W°}, which depends on the indexing of the primes. ∎

## 2. Theorem B: relative decidability is Turing-maximality

**Lemma 2.1.** For every A ⊆ ℕ: K_A ≡_e A, and every B ≡_e A satisfies B ≤_T K_A. So deg_T(K_A) is the largest Turing degree in the enumeration degree of A, and it is attained.

*Proof.* K_A ≡_e A is (E3). If B ≡_e A, then B ≤_1 K_B ≡_1 K_A by (E3). ∎

**Theorem B.** Let 𝓡 = {S ⊆ P : HTP(R_S) ≤_T S°}. Then S ∈ 𝓡 iff deg_T(S°) is the largest Turing degree in deg_e(S°). Every enumeration degree contains S° for some S ∈ 𝓡.

*Proof.* HTP(R_S) ≅ K_{S°} (computable isomorphism), so S ∈ 𝓡 iff K_{S°} ≤_T S°. Since S° ≤_T K_{S°} always, this says deg_T(S°) = deg_T(K_{S°}), the maximum by Lemma 2.1. For the second claim, given A take T = P_{K_A}. Then T° = K_A ≡_e A, and K_{T°} ≡_1 K_A = T°, so T ∈ 𝓡. ∎

**Ring form.** Fix a computable numbering of integer polynomials. Given S, let T(S) be the set of primes p_n with n the code of a polynomial having a zero in R_S. Then T(S)° = HTP(R_S) ≅ K_{S°} ≡_e S°, so R_{T(S)} and R_S are definability-equivalent (Corollary A), and H10 over R_{T(S)} is decidable relative to the set of primes inverted in R_{T(S)}. In words: invert exactly the primes indexed by the solvable equations of a ring; the new ring has the same existential definability power as the old one, and its own Hilbert's tenth problem is computable from its primes.

**Lemma 2.2 (total sets are Turing-minimal).** If A is total and B ≡_e A, then A ≤_T B.

*Proof.* A ≤_e B and ℕ∖A ≤_e A ≤_e B. By (E2) both A and ℕ∖A are c.e. in B, so A ≤_T B. ∎

**Corollary B′.** If S° is total, then HTP(R_S) ≡_T (S°)′ and S° has the least Turing degree in its enumeration degree. If S ∈ 𝓡, then HTP(R_S) ≡_T S° and S° has the largest. Total sets are never in 𝓡, because (S°)′ >_T S°. This recovers the last clause of Corollary 8 of DiophantineSetsOverSubringsOfQ and answers its open question 1 ("characterise 𝓡 in degree-theoretic terms"): 𝓡 is not a union of enumeration degrees. It is the set of Turing-maximal representatives, and it meets every degree. Examples outside the arithmetical sets: T(S) for any S with S° = Y ⊕ (ℕ∖Y), Y non-arithmetical, since then T(S)° ≅ Y′.

## 3. The dictionary (C1–C5)

**C1.** S° total ⟺ (ℕ∖S°) ≤_e S° ⟺ (P∖S)° ≤_e S° ⟺ R_{P∖S} ≼ R_S (Theorem A). S° cototal ⟺ S° ≤_e (P∖S)° ⟺ R_S ≼ R_{P∖S}.

**C2.** NOHTP(R_S) is the complement of HTP(R_S) among polynomial codes. Under the computable isomorphism HTP(R_S) ≅ K_{S°} it corresponds to (S°)^♢, and HTP(R_S) ⊕ NOHTP(R_S) corresponds to J_e(S°).

**C3 (cototality is intrinsic).** deg_e(S°) is cototal ⟺ S° ≤_e NOHTP(R_S).

*Proof.* Write A = S°. By C2 the right side says A ≤_e A^♢.
(⇒) Let B ≡_e A be cototal: B ≤_e ℕ∖B. Let i be an index with Ψ_i(Z) = Z for all Z. Then n ∉ B ⟺ ⟨i, n⟩ ∉ K_B, so ℕ∖B ≤_1 B^♢. Hence A ≡_e B ≤_e ℕ∖B ≤_e B^♢ ≡_e A^♢; the last step holds because A ≡_e B gives K_A ≡_1 K_B (E3), hence B^♢ ≡_1 A^♢.
(⇐) If A ≤_e A^♢, put B = K_A. Then B ≡_e A (E3) and ℕ∖B = A^♢ ≥_e A ≡_e B. So B is a cototal set in deg_e(A). ∎

The equivalence "a cototal ⟺ a ≤ a^♢" is due to Andrews, Ganchev, Kuyper, Lempp, Miller, A. Soskova and M. Soskova (stated in Em 2610.14399 §1.1). The proof above is included because their paper was not opened. In ring language: *the degree of R_S is cototal exactly when the inverted primes can be listed from the list of unsolvable equations of R_S.* Unlike C1, this does not depend on the representative S within its class.

Skip-cototal and weakly cototal translate as follows. deg_e(S°) is skip-cototal ⟺ NOHTP(R_S) has total degree ⟺ there is a total T with R_T ≡ R_{N(S)}, where N(S) = {p_n : n ∈ NOHTP(R_S)}. deg_e(S°) is weakly cototal ⟺ some T with R_T ≡ R_S has R_{P∖T} of total degree.

**C4 (transfer).** Em 2610.14399:
- Theorem 2.1: there is a Δ⁰₂ set A such that A^♢ does not have total degree. Take S = P_A. Then S is a Δ⁰₂ set of primes and NOHTP(R_S) (≅ A^♢) does not have total enumeration degree: no set of the form Y ⊕ (ℕ∖Y) is e-equivalent to the set of polynomials with no zero in R_S.
- Corollary 2.17: the skip-cototal degrees are strictly contained in the weakly cototal degrees. Ring form: there is S such that some T with R_T ≡ R_S has R_{P∖T} of total degree, while NOHTP(R_S) is not of total degree.
- Theorem 2.18: there is a Δ⁰₂ degree that is not 1-cototal, i.e. a^♢ ≰ a^♢♢ (Def. 1.4). Ring form: there is a Δ⁰₂ set S with NOHTP(R_S) ≰_e NOHTP(R_{N(S)}).

Each translation uses only C2 and the computable isomorphism HTP(R_S) ≅ K_{S°}, which preserves enumeration degree.

**C5.** A continuous degree is, by Miller's definition, the degree of a point of a computable metric space, equivalently of x ∈ [0,1]^ℕ via the set B_x of codes of rational boxes containing x. So deg_e(S°) is continuous iff R_S ≡ R_{P_{B_x}} for some x. This is a restatement, not a characterisation. Kihara–Ng–Pauly (Examples 3.29, 3.31) obtain cototal degrees from maximal points of c.e. quasi-varieties (simple groups, minimal subshifts). Subrings of ℚ form the whole power set of P with no maximality structure, so this mechanism has no analogue here. We found no intrinsic ring characterisation of continuity.

## 4. The EMPS questions (D1–D3)

Bhargava–Burungale give HTP(ℤ) ≤_m HTP(ℚ), so HTP(ℚ) ≡_T ∅′.

**D1.** Let S be computable (or just c.e.). HTP(R_S) is c.e.: search for a rational solution whose denominator has all prime factors in S, enumerating S. So HTP(R_S) ≤_T ∅′. EMPS Corollary 5.2 gives HTP(ℚ) ≤_T HTP(R_S). Hence HTP(R_S) ≡_T HTP(ℚ) ≡_T ∅′. Taking S computable and coinfinite (for instance the primes ≡ 1 mod 4) answers the question EMPS Remark 3.20 calls "worthy of attention": yes. Lower density r for any computable real r ∈ [0, 1] is achieved by a computable S (choose prime indices greedily to track r), so EMPS Theorem 3.17 holds with S computable.

**D2.** EMPS Theorem 4.1 takes a c.e. set B with HTP(ℚ) ≤_T B. Now ∅′ ≡_T HTP(ℚ) ≤_T B ≤_T ∅′, so B ≡_T ∅′. By D1 every c.e. S, in particular every low c.e. S of lower density 0 (e.g. a computable S of density 0), has HTP(R_S) ≡_T ∅′ ≡_T B. This answers the question at the end of EMPS Remark 4.8 positively. The clause S ≡_T HTP(R_S) of Theorem 4.1 then forces S ≡_T ∅′, as EMPS already note. EMPS Theorem 3.18 and Corollary 3.19 also hold with computable sets: split the prime indices into consecutive blocks [N_k, N_{k+1}) with N_{k+1}/N_k → ∞, and give block k to S_{k mod m}. Each S_i is computable, has upper density 1, and HTP(R_{S_i}) ≡_T HTP(ℚ). For Corollary 3.19 assign block k to S_j for the j with k in the j-th of a computable partition of ℕ into infinite sets. Each S_j is then computable uniformly and has lower density 0. EMPS Remark 3.20 explains why they could not take these sets c.e.; computable sets now work.

**D3.** Let K be totally real. By arXiv 2612.08971, H10 over K is undecidable via a Diophantine definition of ℤ, so HTP(K) ≡_T ∅′. For a c.e. set S of K-primes, HTP(O_{K,S}) is c.e., and EMPS Proposition 6.9(3) gives HTP(K) ≤_T HTP(O_{K,S}). Hence HTP(O_{K,S}) ≡_T ∅′. EMPS Theorems 6.13–6.16 therefore hold, with computable sets of K-primes, by the arguments of D1–D2.

## 5. What would make the verdict wrong

- If there were a natural ring operation realising the join (open question 1), the model would carry more structure than the bare indexing of S. Proposition A″ rules out compositum and intersection only.
- C4 transfers Em's theorems. Their correctness is Em's. Our part is only the dictionary (C2 and the computable isomorphism).
