# Proof: many-one Hilbert's tenth problem over ℚ with 83 unknowns

## 0. Conventions and named inputs

HTP_n(R), for a ring R ⊇ ℤ, is the set of G ∈ ℤ[x_1, …, x_n] that have a zero in R^n. A set S is *Σ⁰₁-complete* if it is c.e. and every c.e. set many-one reduces to it. For c.e. S this is equivalent to S being creative, and by Myhill's theorem to S being computably isomorphic to the halting set K. Undecidability alone (for example K ≤_T S) does not give this.

Named inputs (preprints, used as black boxes, not audited here):

- **[SX]** Z.-W. Sun and J. Xie, *On Hilbert's tenth problem with 4 or 5 unknowns*, Hexagon 2612.00568, Theorem 1.1 and Proposition 9.3. For every c.e. A ⊆ ℕ there are P_A ∈ ℤ[a, w, x, y, z] and Q_A ∈ ℤ[a, w, x, y, z, t] such that for all a ∈ ℕ
  - (SX1) a ∈ A ⇔ ∃ (w, x, y) ∈ ℤ³ ∃ z ∈ ℕ : P_A(a, w, x, y, z) = 0;
  - (SX2) a ∈ A ⇔ ∃ (w, x, y, z, t) ∈ ℤ⁵ : Q_A(a, w, x, y, z, t) = 0.
- **[SL]** Z.-W. Sun and Y. Li, *ℤ is diophantine over ℚ with 19 unknowns*, Hexagon 2612.00115, Theorem 1.1: there is F₁₉ ∈ ℤ[X, Y_1, …, Y_19] with, for every x ∈ ℚ, x ∈ ℤ ⇔ ∃ y ∈ ℚ¹⁹ F₁₉(x, y) = 0.
- **[D26]** The 26-unknown definition of ℤ in ℚ without the pointwise 2-converse (package BhargavaBurungalePredicateRemovesTheTwoConverseFromTheTwentySixUnknownDefinition, Theorem 2.1; conditional on Sun's preprints 2610.20691 and 2611.14605 and on the Conant et al. manuscript, as stated there).
- **[S27]** Z.-W. Sun, *27 unknowns for Hilbert's tenth problem over the rationals*, arXiv:2610.20691v5, Theorem 1.1: HTP_27(ℚ) is undecidable. Only used in Corollary 4.

Classical input: **Gauss–Legendre.** A natural number is a sum of three squares of integers iff it is not of the form 4^k(8l + 7).

## 1. Two gadgets

**Lemma 1.1 (sign gadget).** Let K be a formally real field (−1 is not a sum of squares in K; equivalently K has an ordering). For z ∈ ℤ:

z ≥ 0 ⇔ ∃ r ∈ K³ : 4z + 1 = r_1² + r_2² + r_3².

*Proof.* (⇒) 4z + 1 ≡ 1 (mod 4), so it is not of the form 4^k(8l+7): for k ≥ 1 the number is even, and for k = 0 it would be ≡ 7 (mod 8), not ≡ 1 or 5. By Gauss–Legendre it is a sum of three integer squares, and ℤ ⊂ K. (⇐) If z ≤ −1 then 4z + 1 ≤ −3 < 0 in every ordering of K, while a sum of squares is ≥ 0 in every ordering. ∎

**Lemma 1.2 (conjunction).** In a formally real field, E_1 = … = E_m = 0 ⇔ E_1² + … + E_m² = 0. No unknown is added. ∎

## 2. The main construction

**Theorem 2.1.** Let K be a formally real field of characteristic 0 in which ℤ is Diophantine with k unknowns: there is F ∈ ℤ[X, Y_1..Y_k] with x ∈ ℤ ⇔ ∃ y ∈ K^k F(x, y) = 0 for all x ∈ K. Then for every c.e. A ⊆ ℕ there is G_A ∈ ℤ[a, u_1, …, u_{4k+7}] with, for all a ∈ ℕ,

a ∈ A ⇔ ∃ u ∈ K^{4k+7} : G_A(a, u) = 0.

*Proof.* Take P_A from (SX1). Unknowns: w, x, y, z (4); witnesses y^{(1)}, …, y^{(4)} ∈ K^k for the integrality of w, x, y, z (4k); r ∈ K³ for the sign of z (3). Total 4k + 7. Put

G_A = P_A(a, w, x, y, z)² + F(w, y^{(1)})² + F(x, y^{(2)})² + F(y, y^{(3)})² + F(z, y^{(4)})² + (4z + 1 − r_1² − r_2² − r_3²)².

By Lemma 1.2, G_A(a, u) = 0 iff all six summands vanish. The four F-conditions say exactly w, x, y, z ∈ ℤ. Given z ∈ ℤ, the last condition says z ≥ 0 by Lemma 1.1. So G_A(a, ·) has a zero in K^{4k+7} iff there are (w, x, y) ∈ ℤ³, z ∈ ℕ with P_A(a, w, x, y, z) = 0, iff a ∈ A by (SX1). G_A has integer coefficients because P_A and F do. ∎

The same argument with (SX2) instead of (SX1) needs 5(k + 1) unknowns and no sign gadget, and works in every field of characteristic 0 in which ℤ is Diophantine with k unknowns (Lemma 1.2 is replaced by the usual fact that over a field which is not algebraically closed a finite system is equivalent to one equation in the same unknowns; for ℚ and formally real fields Lemma 1.2 suffices).

**Corollary 2.2 (ℚ, [SX] + [SL]).** For every c.e. A ⊆ ℕ, a ∈ A ⇔ ∃ u ∈ ℚ⁸³ G_A(a, u) = 0. Consequently HTP_n(ℚ) is Σ⁰₁-complete, hence creative and computably isomorphic to K, for every n ≥ 83.

*Proof.* k = 19 gives 4·19 + 7 = 83. Take A = K. The map a ↦ G_A(a, ·) ∈ ℤ[u_1..u_83] is computable, so K ≤_m HTP_83(ℚ). HTP_n(ℚ) is c.e. (enumerate ℚ^n). For n ≥ 83, G ↦ G (as a polynomial in n variables, the last n − 83 dummies) reduces HTP_83(ℚ) to HTP_n(ℚ). A c.e. set to which K many-one reduces is creative, a creative set is 1-complete (Myhill), and two 1-complete sets are computably isomorphic (Myhill's isomorphism theorem). ∎

**Corollary 2.3 (ℚ, [SX] + [D26]).** HTP_n(ℚ) is Σ⁰₁-complete for n ≥ 111 = 4·26 + 7, on inputs that avoid the pointwise 2-converse. (Previous count on these inputs: 297 = 11·27, via Sun's 11 integer unknowns.)

**Corollary 2.4 (formally real number fields).** If K is a totally real number field (or any computable formally real field) in which ℤ is Diophantine with k_K unknowns, then HTP_n(K) is Σ⁰₁-complete for n ≥ 4k_K + 7. For a computable field K of characteristic 0 that is not formally real, the bound is 5(k_K + 1).

(For totally real fields ℤ is Diophantine by Bhargava–Burungale 2612.08971; their k_K is not evaluated, so Corollary 2.4 is stated in terms of k_K.)

## 3. Positive values: primes from six integer variables

**Proposition 3.1.** For every c.e. A ⊆ ℕ there is g_A ∈ ℤ[a, w, x, y, z, t] with A ∖ {0} = ℤ_{>0} ∩ g_A(ℤ⁶). In particular the set of primes is the set of positive values of an integer polynomial on ℤ⁶.

*Proof.* With Q_A from (SX2) put g_A = a − (a² + 1)·Q_A(a, w, x, y, z, t)². Let (a, w, x, y, z, t) ∈ ℤ⁶. If Q_A = 0 at this point then g_A = a; it is positive iff a ≥ 1, and then a ∈ ℕ, so a ∈ A by (SX2). If Q_A ≠ 0 then Q_A² ≥ 1 and g_A ≤ a − a² − 1 = −(a − 1/2)² − 3/4 < 0. Conversely, if a ∈ A, a ≥ 1, pick a zero of Q_A(a, ·) in ℤ⁵; then g_A = a. ∎

This is the integer-variable analogue of Putnam's trick used by Sun–Xie for Corollary 1.2 (five natural variables). The point of the variant a − (a²+1)Q² is that it needs no sign condition on a: negative a can only produce negative values.

## 4. Bilinear systems over ℚ with few left unknowns

BLIN_r(K): given A_1, …, A_r ∈ K^{p×N} and c ∈ K^p, decide ∃ x ∈ K^r ∃ y ∈ K^N : (Σ x_i A_i) y = c.

**Lemma 4.1.** For every field K of characteristic 0, HTP_n(K) ≤_1 BLIN_{n+1}(K).

*Proof.* Let P ∈ ℤ[x_1..x_n] have degree d. Left unknowns x_0, x_1, …, x_n. Right unknowns y_μ for each monomial μ in x_1..x_n of degree ≤ d. For each μ ≠ 1 fix a factorisation μ = x_{i(μ)} μ′ with deg μ′ = deg μ − 1. Rows:

1. x_0 · y_1 = 1;
2. x_0 · y_μ − x_{i(μ)} · y_{μ′} = 0 for every μ ≠ 1;
3. Σ_μ c_μ x_0 · y_μ = 0, where P = Σ c_μ μ.

Every coefficient is a ℤ-linear form in x_0..x_n, so this is a BLIN_{n+1} instance. Row 1 forces x_0 ≠ 0 and y_1 = 1/x_0. Rows 2 then force, by induction on degree, y_μ = μ(x)/x_0^{deg μ + 1}, and these values satisfy rows 1–2 for any x with x_0 ≠ 0. Row 3 reads Σ c_μ μ(x/x_0) = P(x_1/x_0, …, x_n/x_0) = 0. So the instance is solvable iff P has a zero in K^n (given a zero ξ, take x_0 = 1, x = ξ). Injectivity is immediate (P is recoverable from row 3). ∎

**Corollary 4.2.** BLIN_r(ℚ) is undecidable for r ≥ 28 (from [S27]) and Σ⁰₁-complete for r ≥ 84 (from Corollary 2.2). Previously recorded bound in this repository: r ≥ 109.

## 5. What does not work (recorded so it is not retried)

**5.1. Free terminal variable.** Sun–Xie certify integrality of all algebraic root coordinates by one terminal integer t (their Lemma 3.1, Corollary 3.1, Lemma 9.1): if the separating combination θ is rational, every embedding fixes the branch, so the coordinates are rational algebraic integers. One might hope that over ℚ the terminal variable needs no ℤ-test. It does: rationality of θ forces the branch to be integral, but the divisibilities are certified only by *integrality* of θ = Vσ + ρ/μ, and on an integral branch θ is rational anyway. A rational t therefore certifies the equalities and not the divisibilities. The saving would also require the parameters (w, x, y, z) to be integral, because the root equations are monic only over ℤ[parameters].

**5.2. One integrality test for several rationals.** No integer-valued polynomial Φ(x_1, x_2) satisfying a mild non-degeneracy condition has {x ∈ ℚ² : Φ(x) ∈ ℤ} = ℤ². Write d = deg Φ and Φ_d for the top form; after a GL_2(ℤ) change of variables assume Φ_d(T, 1) has degree d and a simple irreducible factor f over ℚ (this is the condition). By Chebotarev, f has a simple root a_0 mod p for infinitely many p. For such p (not dividing the denominators of Φ nor disc f), G(T) := p^{dm} Φ(T/p^m, 1/p^m) = Σ_j p^{(d−j)m} Φ_j(T, 1) satisfies G ≡ Φ_d(T,1) and G′ ≡ ∂_TΦ_d(T,1) (mod p), so Hensel gives α ∈ ℤ_p with G(α) = 0. For a ∈ ℤ with a ≡ α (mod p^{dm}), the point (a/p^m, 1/p^m) ∉ ℤ² has Φ ∈ ℤ_(p), and Φ ∈ ℤ_(ℓ) for ℓ ≠ p because integer-valued polynomials map ℤ_ℓ² to ℤ_ℓ (density of ℤ in ℤ_ℓ). So Φ(a/p^m, 1/p^m) ∈ ℤ. This is why the count in Theorem 2.1 is linear in the number of integer unknowns, with slope k + 1 per unknown.
