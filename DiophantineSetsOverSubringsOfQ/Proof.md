# Proofs

Notation as in README. All polynomials have integer coefficients. "Diophantine over R" means: the projection of the R-points of a finite system, equivalently of one polynomial equation, since R ⊆ ℚ is formally real and f = g = 0 ⟺ f² + g² = 0.

## 1. Two lemmas valid in every subring of ℚ

**Lemma 1.1 (nonzero is Diophantine; Shlapentokh).** For every S ⊆ P and x ∈ R_S:

  x ≠ 0  ⟺  ∃ y, c₁, c₂, c₃, c₄ ∈ R_S :  x·y = c₁² + c₂² + c₃² + c₄² + 1.

*Proof.* If x = 0 the left side is 0, while the right side is ≥ 1 in ℚ. Conversely, let x = n/m with n ∈ ℤ ∖ {0} and m a positive product of primes of S, so 1/m ∈ R_S. By Lagrange, |n| − 1 = c₁² + … + c₄² with cᵢ ∈ ℤ. Put y = ±m (sign of n). Then xy = |n| = Σcᵢ² + 1. ∎

(EMPS 1601.07158 Prop 5.1 attributes the statement to Shlapentokh; this one-line proof suffices here.)

**Lemma 1.2 (one formula defines ℤ in every R_S).** There is a polynomial H(t, z) ∈ ℤ[t, z₁, …, z_N] such that for every S ⊆ P and every t ∈ R_S:

  t ∈ ℤ  ⟺  ∃ z ∈ R_S^N : H(t, z) = 0.

*Proof.* By Bhargava–Burungale (arXiv 2611.16130, Corollary 1.2(2)) there is Φ ∈ ℤ[X, W₁, …, W_m] with q ∈ ℤ ⟺ ∃ w ∈ ℚ^m Φ(q, w) = 0, for q ∈ ℚ. Let d = deg Φ and Φ^h(t, a, b) = b^d Φ(t, a₁/b, …, a_m/b) ∈ ℤ[t, a, b]. For t ∈ R_S, claim: t ∈ ℤ ⟺ ∃ a ∈ R_S^m, b ∈ R_S: Φ^h(t, a, b) = 0 and b ≠ 0. (⇒) Take w ∈ ℚ^m with Φ(t, w) = 0 and a common positive integer denominator b. Then a = bw ∈ ℤ^m ⊆ R_S^m. (⇐) w = a/b ∈ ℚ^m satisfies Φ(t, w) = 0. Express b ≠ 0 by Lemma 1.1 and sum squares. The polynomial does not depend on S. ∎

This is the trick of Miller (1602.03239, Theorem 5.6 (3)⇒(4); 1907.03147, Lemma 6.1), who proved the lemma assuming an existential definition of ℤ in ℚ. That assumption is now Bhargava–Burungale's theorem.

## 2. Theorem 1

**(⇒).** Suppose X = {x ∈ ℕ : ∃ y ∈ R_S^k f(x, y) = 0}. Then x ∈ X iff there are y = (a₁/b, …, a_k/b) ∈ ℚ^k (aᵢ ∈ ℤ, b ≥ 1) with f(x, y) = 0 and every prime factor of b in S. The set W = {⟨x, D⟩ : D finite, ∃ a, b with f(x, a/b) = 0 and the prime-index set of b equal to D} is c.e. (search over a, b, check f, factor b), and x ∈ X ⟺ ∃ D ⊆ S° with ⟨x, D⟩ ∈ W. So X ≤_e S°.

**(⇐), uniformly.** Let X = Ψ_e(S°), i.e. x ∈ X ⟺ ∃ finite D ⊆ S° with ⟨x, D⟩ ∈ W_e. Define the relation

  Rel_e(x, m) :⟺ ∃ D [⟨x, D⟩ ∈ W_e and m = ∏_{n ∈ D} p_n]   (m = 1 for D = ∅).

Rel_e is a c.e. subset of ℕ² (computable from e). By MRDP there is G_e ∈ ℤ[x, m, v₁, …, v_r], computable from e, with Rel_e(x, m) ⟺ ∃ v ∈ ℤ^r G_e(x, m, v) = 0, for natural numbers x and m. (Natural-number ranges are Diophantine over ℤ by Lagrange.)

Since m is squarefree, m is a unit of R_S iff every prime factor of m lies in S, i.e. iff D ⊆ S°. Hence, for x ∈ ℕ:

  x ∈ Ψ_e(S°)  ⟺  ∃ m, v₁, …, v_r, u ∈ R_S : m ∈ ℤ, vᵢ ∈ ℤ, G_e(x, m, v) = 0, m·u = 1.

The conditions m ∈ ℤ and vᵢ ∈ ℤ are expressed with the polynomial H of Lemma 1.2, and "m ∈ ℕ" with four squares. Summing squares gives one polynomial F_e(x, y), computable from e and independent of S. ∎

**Remark.** Without Lemma 1.2 the same argument works for S = ∅ (that is MRDP) and fails in general. Before Bhargava–Burungale only the trivial equivalence HTP(R_S) ≡_e S° was available (Miller's 2015 slides: S° ≤_1 HTP via p ↦ pX − 1, and HTP ≤_e S° via (⇒)).

## 3. Corollary 2

HTP(R_S) ≤_e S° by (⇒) applied to the instance set, uniformly. So HTP(R_S) ≤_1 K_{S°} by the standard property of K_A: X ≤_e A ⟺ X ≤_1 K_A. The map x ↦ ⟨e, x⟩ is a 1-reduction when X = Ψ_e(A). Conversely K_{S°} ≤_e S°, so by Theorem 1 it is Diophantine over R_S by a uniform family of polynomials. Hence K_{S°} ≤_1 HTP(R_S); padding with an extra square of a fresh variable to a varying power makes the map injective (Miller 1907.03147 Lemma 6.3). By Myhill's theorem the two sets are computably isomorphic.

For the displayed equivalence: HTP(R_V) ≤_1 HTP(R_W) ⟺ K_{V°} ≤_1 K_{W°} ⟺ K_{V°} ≤_e W° ⟺ V° ≤_e W°. The last step uses V° ≤_1 K_{V°} ≤_e V°. ∎

## 4. Facts on enumeration reducibility used below

(E1) Every c.e. set is ≤_e every set (take D = ∅).
(E2) X ≤_e A ⊕ Ā ⟺ X is c.e. in A. (⇒) Search for finite D ⊆ A ⊕ Ā with ⟨x, D⟩ ∈ W, checking D with the oracle A. (⇐) If X = dom Φ^A, then x ∈ X iff some finite oracle string σ ⊂ A gives a halting computation. σ is a finite piece of positive information about A ⊕ Ā. Consequently, if A is total then {X : X ≤_e A} = Σ⁰₁(A) and K_A ≅ A′.
(E3) Finite changes of A do not change its e-degree or its Turing degree.

## 5. Corollaries 4–7

**Cor 4.** If S° is total, the class of sets ≤_e S° is Σ⁰₁(S°) by (E2), and K_{S°} is 1-complete for it, as is (S°)′. So HTP(R_S) ≅ (S°)′. Given a Turing degree **d** ≥ 0′, Friedberg's jump inversion theorem gives **a** with **a**′ = **d**. Take A ∈ **a** and S° = A ⊕ Ā, which is total and ≡_T A. ∎

**Cor 5 (complement law).** Let U ⊆ P be c.e. Every set ≤_e U° is c.e., and ∅′ ≤_e U° by (E1), so K_{U°} ≅ ∅′. For the complement, U° ≤_e (P∖U)° by (E1), so (P∖U)° ≡_e (P∖U)° ⊕ U°, which is total of Turing degree deg U. By (E2), HTP(R_{P∖U}) ≅ U′. Hence HTP(R_U) ≡_T HTP(R_{P∖U}) ⟺ U′ ≡_T ∅′ ⟺ U low. For U ≡_T ∅′ this gives HTP(R_{P∖U}) ≅ ∅″ = HTP(R_U)′, which is the conclusion of Kramer–Miller Theorem 5.1. ∎

**Cor 6.** Miller (1907.03147 Def. 3.1) calls W HTP-complete if W′ ≤_1 HTP(R_W). By Corollary 2 this means W′ ≤_e W° (writing W′ for (W°)′). If W′ ≤_e W°, then (ℕ ∖ W°) ≤_1 W′ ≤_e W°, so W° is total. Conversely, if W° is total then W′ ∈ Σ⁰₁(W°) = {X ≤_e W°}. "Diophantine-complete" (every set c.e. in W is Diophantine over R_W) is, by Theorem 1, Σ⁰₁(W°) ⊆ {X ≤_e W°}. This holds iff W′ ≤_e W°, by the same argument. Finally P∖W Diophantine over R_W ⟺ (ℕ∖W°) ≤_e W° ⟺ W° total. Examples: computable W, co-c.e. W (by (E1)), and W° = A ⊕ Ā for any A. So every Turing degree contains one (Miller Thm 4.1). ∎

**Cor 7.** If V° ≤_m W° then V° ≤_e W°, hence HTP(R_V) ≤_1 HTP(R_W) by Corollary 2. Conversely an m- (even 1-)reduction between the HTP's forces V° ≤_e W°. ∎

## 6. Corollary 8: the relative decidability region

𝓡 = {S : HTP(R_S) ≤_T S°} = {S : K_{S°} ≤_T S°}.

- *Nonempty.* If S is c.e. and S° ≡_T ∅′ then K_{S°} ≅ ∅′ ≡_T S° (Cor 5 proof).
- *Finite change.* By (E3) and Corollary 2, both sides keep their degrees.
- *Dense, co-dense.* A nonempty class closed under finite change is dense in 2^P. Its complement contains every finite S (K_∅ ≅ ∅′ is not computable), and that set is dense too.
- *Null and meagre.* ∅′ ≤_1 K_{S°} for every S, so S ∈ 𝓡 implies S° ≥_T ∅′. The upper cone of a noncomputable set is null (Sacks; de Leeuw–Moore–Shannon–Shapiro) and meagre (no 1-generic computes ∅′). Both facts are standard.
- *No total S.* If S° is total then K_{S°} ≅ (S°)′ >_T S°. ∎

So the phase "H10 over R_S is decidable relative to the ring" is a dense, co-dense, null, meagre tail set. It contains every Turing-complete c.e. set and excludes every set whose complement it can enumerate.

## 7. Corollaries 9 and 10

**Cor 9.** Kramer–Miller: S° ⊕ HTP(ℚ) ≤_T HTP(R_S) ≤_T (S°)′. By Corollary 2 (S = P), HTP(ℚ) ≅ ∅′. For generalized-low S, (S°)′ ≤_T S° ⊕ ∅′. That class is comeager of measure 1, as recalled in Miller 1602.03239 §2 and Kramer–Miller §6. Both bounds then coincide. ∎

**Cor 10.** Miller (1907.03147 Theorems 6.7 and 6.9, Corollary 6.8) proves these measure statements under the hypothesis that ℤ has an existential definition in ℚ. That hypothesis is Bhargava–Burungale's Theorem A. HTP-generic subrings are, by definition (1602.03239 Def. 3.2), those outside 𝓑 = ⋃_f B(f). So μ(𝓑) = 1 makes them a null class, and Miller's Lemma 3.1 there shows they are comeager. A noncomputable real is transcendental. If μ(B(f)) were computable uniformly in f, every value would be computable, contradicting Corollary 6.8. ∎

**A direct example of a boundary of positive measure** (independent of Miller's construction, using Theorem 1). Let I_k = [2^k, 2^{k+1}) ∩ ℕ, and let f_m be the polynomial given by Theorem 1 for the enumeration operator "S° ⊇ I_k for some k ≥ m". Then A(f_m) = {S : S° contains a full block I_k, k ≥ m} is open and dense, so C(f_m) = ∅. Hence B(f_m) = 2^P ∖ A(f_m), and

  μ(B(f_m)) = ∏_{k ≥ m} (1 − 2^{−2^k}) > 0,  tending to 1 as m → ∞.

This answers the question of Miller (1602.03239 §6) whether any polynomial has a boundary of positive measure.
