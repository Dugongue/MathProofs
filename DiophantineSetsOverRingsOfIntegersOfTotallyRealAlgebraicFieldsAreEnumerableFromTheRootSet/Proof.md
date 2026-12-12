# Diophantine sets over rings of integers of totally real algebraic fields: proofs

Status: written proof, not independently audited.

## 0. Setting

An *algebraic field* is a subfield L ⊆ ℚ̄, of finite or infinite degree. O_L is its ring of algebraic integers. Root(L) is the set of f ∈ ℤ[x] with a root in L. Root⁺(L) is the set of monic f ∈ ℤ[x] with a root in L; every such root lies in O_L. Polynomials are coded by natural numbers in a fixed computable way.

A set X ⊆ ℕ^k is *Diophantine over O_L* if there is P ∈ ℤ[t_1, …, t_k, y_1, …, y_m] with x ∈ X ⟺ ∃y ∈ O_L^m P(x, y) = 0. A relation between codes of polynomials and elements of O_L is Diophantine over O_L in the same sense, with integer coefficients. HTP(O_L) is the set of P ∈ ℤ[y_1, …] with a zero in O_L.

For sets A, X ⊆ ℕ, X ≤_e A (enumeration reducibility) means that there is a c.e. set W with x ∈ X ⟺ ∃u (⟨x, u⟩ ∈ W ∧ D_u ⊆ A), where D_u is the finite set with canonical index u. K_A = {x : x ∈ Ψ_x(A)} is the e-complete set for {X : X ≤_e A}: it is in that class and every member m-reduces to it. A is *total* if ℕ ∖ A ≤_e A. For total A, {X : X ≤_e A} is exactly the class of sets c.e. in A, and K_A ≡_m A′.

**Hypothesis (Z_L).** ℤ is Diophantine over O_L by a polynomial with integer coefficients.

**Inputs.**
- [MRS] B. Mazur, K. Rubin, A. Shlapentokh, *Existential definability and diophantine stability*, J. Number Theory 254 (2024), arXiv 2208.09963. Theorem 3.5: if L is totally real (or a quadratic extension of a totally real field), A is an abelian variety over a number field K ⊆ L with a point of infinite order in A(K), and A(L)/A(K) is torsion, then O_K is Diophantine over O_L. Remark 3.2(3): for K = ℚ and fixed A there is one system F(ℚ, A) with integer coefficients that works for every totally real L with rank A(L) = rank A(ℚ). Remark 3.6: for t ∈ ℤ the witnesses can be taken in ℤ.
- C. L. Siegel (1921): in a totally real number field every totally positive element is a sum of four squares.
- MRDP: every c.e. relation on ℤ is Diophantine over ℤ.

## 1. Elementary lemmas

**Lemma 1.1 (integer quantifiers).** Assume (Z_L). Every c.e. relation R ⊆ ℤ^k is Diophantine over O_L, viewed as a relation on elements of O_L that are integers.

*Proof.* Take an MRDP representation of R over ℤ and force every variable into ℤ with the definition from (Z_L). ∎

**Lemma 1.2 (non-zero elements).** Assume (Z_L). For w ∈ O_L: w ≠ 0 ⟺ ∃z ∈ O_L ∃n ∈ ℤ∖{0}: wz = n. So O_L ∖ {0} is Diophantine over O_L.

*Proof.* (⇐) is clear. (⇒) Let M = ℚ(w) ⊆ L and n = N_{M/ℚ}(w) ≠ 0. Then z = n/w lies in M and is a product of conjugates of w, hence integral, so z ∈ O_M ⊆ O_L. "n ∈ ℤ ∖ {0}" is Diophantine by Lemma 1.1. ∎

**Lemma 1.3 (bounded house).** Let L be totally real and θ ∈ O_L, B ∈ ℤ_{≥0}. Then |σ(θ)| ≤ B for every embedding σ: ℚ(θ) → ℝ if and only if there are w ∈ O_L ∖ {0} and u_1, …, u_4 ∈ O_L with w²(B² − θ²) = u_1² + u_2² + u_3² + u_4².

*Proof.* (⇒) B² − θ² is totally non-negative in the totally real field ℚ(θ). If it is 0, take u = 0, w = 1. Otherwise it is totally positive, so by Siegel it is a sum of four squares y_j² with y_j ∈ ℚ(θ). Clear denominators with a common integer w. (⇐) All of θ, w, u_j lie in a totally real number field M′ ⊆ L, and every embedding of ℚ(θ) extends to a real embedding of M′. There w² > 0 and the right side is ≥ 0, so σ(θ)² ≤ B². ∎

## 2. The root relation is Diophantine

For a monic g = x^n + c_{n−1}x^{n−1} + ⋯ + c_0 ∈ ℤ[x] put H(g) = max(1, |c_i|) and, for B ≥ 0,

  β(g, B) = B + 1 + (n + 1) H(g) max(1, B)^n.

**Proposition 2.1.** Let L be totally real and assume (Z_L). The relation

  Rt(g, θ) :⟺ g is monic and g(θ) = 0,  (g a code, θ ∈ O_L)

is Diophantine over O_L. Explicitly, Rt(g, θ) holds iff there are B ∈ ℤ_{≥0}, w ∈ O_L ∖ {0}, u_1, …, u_4, q ∈ O_L with

  (i) w²(B² − θ²) = Σ u_j²,  (ii) b = β(g, B),  (iii) (b − θ) q = g(b).

Here b and g(b) are integers computed from (g, B), so (ii) and the value g(b) are Diophantine by Lemma 1.1, and (iii) is linear in θ and q.

*Proof.* (⇒) Let g(θ) = 0. Choose an integer B ≥ max_σ |σ(θ)|, and w, u_j by Lemma 1.3. Since x − y divides g(x) − g(y) in ℤ[x, y], write g(x) − g(y) = (x − y) h(x, y). Then g(b) = g(b) − g(θ) = (b − θ) h(b, θ), so q = h(b, θ) ∈ ℤ[θ] ⊆ O_L satisfies (iii).

(⇐) By Lemma 1.3, |σ(θ)| ≤ B for every real embedding σ of M = ℚ(θ), and every embedding of M is real. Then b − θ ≠ 0, and from (iii),

  g(θ) = g(b) − (b − θ) h(b, θ) = (b − θ)(q − h(b, θ)).

So r := g(θ)/(b − θ) lies in M and in O_L, hence in O_M. Suppose g(θ) ≠ 0. Then r ≠ 0 and |N_{M/ℚ}(r)| ≥ 1, so |N_{M/ℚ}(g(θ))| ≥ |N_{M/ℚ}(b − θ)|. With m = [M:ℚ]:

  |N(b − θ)| = Π_σ |b − σθ| ≥ (b − B)^m,
  |N(g(θ))| = Π_σ |g(σθ)| ≤ ((n + 1) H(g) max(1, B)^n)^m < (b − B)^m.

This is a contradiction, so g(θ) = 0. ∎

**Corollary 2.2.** Under the hypotheses of Proposition 2.1, Root⁺(L) and Root(L) are Diophantine over O_L (as sets of codes), and so is the relation "x ∈ O_L is not a rational integer". More generally, for monic irreducible g the relation "θ is a root of g" is Diophantine, uniformly in the code of g.

*Proof.* g ∈ Root⁺(L) iff ∃θ Rt(g, θ). For f ∈ ℤ[x] of degree n with leading coefficient c, f has a root in L iff the monic f̃(x) = c^{n−1} f(x/c) does, and f ↦ f̃ is computable. Finally, x ∈ O_L is not in ℤ iff x is a root of some monic irreducible g of degree ≥ 2 (its minimal polynomial). Irreducibility and degree are decidable properties of the code. ∎

## 3. The enumeration characterisation

**Theorem 3.1.** Let L be a totally real algebraic field with (Z_L). For X ⊆ ℕ:

  X is Diophantine over O_L ⟺ X ≤_e Root(L).

The translation is uniform: an e-reduction gives a Diophantine definition and conversely.

*Proof.* (⇒) This direction needs neither (Z_L) nor total reality. Let x ∈ X ⟺ ∃y ∈ O_L^m P(x, y) = 0. Then x ∈ X iff there are a monic irreducible g ∈ ℤ[x] and a tuple y in the ring of integers of ℚ[t]/(g) with P(x, y) = 0, such that g ∈ Root(L). Indeed, if y ∈ O_L^m solves, let M = ℚ(y) and g the minimal polynomial of an integral primitive element of M; then g ∈ Root(L), and ℚ[t]/(g) ≅ M carries the solution. Conversely, a root θ ∈ L of g gives an embedding ℚ[t]/(g) ≅ ℚ(θ) ⊆ L, mapping integral elements into O_L. The search over (g, y) is c.e., and the only oracle condition is the single membership g ∈ Root(L). So X ≤_e Root(L).

(⇐) Let x ∈ X ⟺ ∃u (⟨x, u⟩ ∈ W ∧ D_u ⊆ Root(L)). For a finite set D ⊆ ℤ[x] and monic irreducible g, let C(g, D) mean: every f ∈ D has a root in the field ℚ[t]/(g). C is decidable (factor f over a number field).

Claim: D ⊆ Root(L) ⟺ ∃g (C(g, D) ∧ g ∈ Root⁺(L)). If D ⊆ Root(L), choose a root α_f ∈ L of each f ∈ D, let M ⊆ L be the field they generate and g the minimal polynomial of an integral primitive element of M. Then g ∈ Root⁺(L) and C(g, D). Conversely, if g has a root θ ∈ L and C(g, D), then ℚ(θ) ≅ ℚ[t]/(g) contains a root of each f ∈ D, so D ⊆ Root(L).

So x ∈ X ⟺ ∃u ∃g (⟨x, u⟩ ∈ W ∧ C(g, D_u) ∧ ∃θ Rt(g, θ)). The first two conjuncts form a c.e. relation on integers, Diophantine by Lemma 1.1. The last is Diophantine by Proposition 2.1. Integer quantifiers ∃u, ∃g are quantifiers over O_L restricted by (Z_L). ∎

The point of the proof is that the conjunction over D_u, whose length is not bounded, is replaced by one membership g ∈ Root⁺(L) (a compositum), and that the evaluation g(θ), whose degree is not bounded, is replaced by the linear divisibility (iii) together with a norm-size argument that uses total reality.

**Corollary 3.2 (HTP is the enumeration jump).** Under the hypotheses of Theorem 3.1, HTP(O_L) ≡_m K_{Root(L)}. If Root(L) is total, HTP(O_L) ≡_m Root(L)′, and the Diophantine subsets of ℕ over O_L are exactly the sets c.e. in Root(L).

*Proof.* HTP(O_L) ≤_e Root(L) by (⇒). Every X ≤_e Root(L) is Diophantine, hence X ≤_m HTP(O_L) by x ↦ P(x, ·). So HTP(O_L) is m-complete for {X : X ≤_e Root(L)}, as is K_{Root(L)}. The total case follows from the facts recalled in §0. ∎

**Corollary 3.3 (prenex shift 0).** Let L be totally real with (Z_L) and Root(L) total. For every n ≥ 1 the set of true Σ_n sentences of the ring O_L (language of rings, no parameters) is Σ⁰_n(Root(L))-complete under many-one reductions, and Th(O_L) ≡_T Root(L)^(ω).

*Proof.* Upper bound: by the presentation lemma (L has a presentation computable from Root(L); see NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree, Proposition 2.1), O_L is decidable in that presentation, and n blocks of quantifiers give Σ⁰_n(Root(L)).

Lower bound: ℕ is Diophantine over O_L (Lagrange over the Diophantine ℤ), say by ν(x) = ∃w ν₀(x, w). Because Root(L) is total, every relation computable in Root(L) and its complement are both Diophantine over O_L (Theorem 3.1). A Σ⁰_n(Root(L)) set is defined by n alternating number quantifiers in front of a Root(L)-computable matrix. Relativise ∃n to ∃x ∃w (ν₀(x, w) ∧ …), which merges into the ∃ block, and ∀n to ∀x ∀w (¬ν₀(x, w) ∨ …), which merges into the ∀ block. Replace the matrix by its existential form or by its universal form (the negation of the existential form of its complement), whichever matches the innermost block. No block is added. (Corollary 2.2 also gives O_L ∖ ℕ existentially: x ∉ ℕ iff x ∉ ℤ or x ∈ ℤ_{<0}.) ∎

Compare the fields: for a number field K the shift is 0 by (★) (PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy), and for the multiquadratic fields K_S only a positive shift is known (NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree, Proposition 4.1).

## 4. Which L satisfy the hypotheses

**Proposition 4.1.** Let E/ℚ be an elliptic curve of positive rank. Every totally real algebraic field L with E(L)/E(ℚ) torsion satisfies (Z_L), with one integer system F_E independent of L.

*Proof.* [MRS] Remark 3.2(3) gives F_E for all totally real number fields M with rank E(M) = rank E(ℚ). For infinite L: if t ∈ ℤ, the witnesses can be taken in ℤ ⊆ O_L ([MRS] Remark 3.6). If t ∈ O_L has witnesses in O_L, then t and the witnesses lie in O_M for a number field M ⊆ L, which is totally real with E(M)/E(ℚ) torsion. Soundness over O_M gives t ∈ ℤ. ∎

Examples:
- Every totally real number field with a rank-stable E, for instance cyclic extensions of odd prime degree ℓ of ℚ with E(M) = E(ℚ). By [MRS] Theorem 16.5 (Mazur–Rubin), there are infinitely many of these for each large ℓ.
- The maximal real subfields of abelian fields with finitely many ramified primes, e.g. ℚ(ζ_{p^∞})⁺. For these, ℤ is Diophantine over O_L ([MRS] Theorem 1.10: Shlapentokh, Kato, Ribet, Rohrlich). Root(L) is computable, so HTP(O_L) ≡_m ∅′ and Theorem 3.1 says the Diophantine sets over O_L are exactly the c.e. sets: the MRDP theorem holds verbatim over these rings.
- The towers L_D of the companion package RingsOfIntegersOfTotallyRealAlgebraicFieldsAttainTheExistentialTopInEveryDegreeAboveZeroJump, one for each D ≥_T ∅′.

## 5. Remarks and limits

1. Fields. The proof of Proposition 2.1 uses that the quotient q is an algebraic integer. Over the field L the divisibility (iii) is empty. So the analogous statement for H10(L) of an infinite algebraic field remains open even if ℤ is Diophantine in L. Open question 5 of AlgebraicFieldsHilbertTenthSpectrum (if ℤ is Diophantine in K, must Root(K)′ ≤_T H10(K)?) is answered here for rings of integers of totally real fields: yes whenever Root(L) is total, and in general in its enumeration form HTP(O_L) ≡_m K_{Root(L)}.
2. Totally imaginary quadratic extensions of totally real fields (also covered by [MRS]) are not treated. The bound in Lemma 1.3 needs another Diophantine description of bounded house, for example via θθ̄ in a CM field.
3. Number fields. For a number field M, Theorem 3.1 reduces to the classical fact that the Diophantine subsets of ℕ over O_M are the c.e. sets, since Root(M) is computable. The content is in infinite degree.

## References

B. Mazur, K. Rubin, A. Shlapentokh, arXiv 2208.09963 (Theorems 1.10, 3.5, 16.5; Remarks 3.2, 3.6). B. Mazur, K. Rubin, Diophantine stability, Amer. J. Math. 140 (2018). C. L. Siegel, Darstellung total positiver Zahlen durch Quadrate, Math. Z. 11 (1921). Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson. L. Alpöge et al. (Dec 2026, confirmed) and M. Bhargava, A. Burungale, arXiv 2612.08971, for (★) in the comparisons. Companion packages: AlgebraicFieldsHilbertTenthSpectrum, NonBigGaloisAlgebraicFieldsRealiseTheFirstOrderTopInEveryTuringDegree, PrenexFragmentsOfEveryNumberFieldRealiseTheArithmeticalHierarchy, DiophantineSetsOverSubringsOfNumberFieldsAreEnumerableFromTheRing.
