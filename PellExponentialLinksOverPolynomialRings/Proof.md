# Pell-exponential links in fixed fibre dimension over polynomial rings

Written proof, not independently audited.

This note continues `ProductsOfPellToriOverPolynomialRings` (call it "the products package"). There, Hilbert's tenth problem over k[z] (k = Q̄ or C, coefficients in Z[z]) is shown undecidable in generic fibre dimension 11, by tying r copies of the Pell torus together with one integrality condition at a ramified point, so that fibre dimension r carries r integer unknowns. Fibre dimension ≤ 1 is decidable (companion package `PolynomialPointsOnTwistedTori`, conditional on effective inputs for hyperbolic curves). Let μ be the least generic fibre dimension in which the problem is undecidable, so 2 ≤ μ ≤ 11.

We do three things.
1. Record that μ ≤ 9 follows from a 2026 preprint of Z.-W. Sun (9 integer unknowns), and that μ ≤ ν for whatever ν is the least number of unknowns for which H10 over Z is undecidable.
2. Show that, inside the same fibre dimension r, one can also impose *Pell-exponential links*: an index of one torus can be forced to equal a Pell value X_n(m) or Y_n(m) of the index of another torus, with no extra fibre dimension. So fibre dimension r expresses a fragment of the exponential Diophantine language in r unknowns, not only polynomial equations.
3. Explain why each unit of fibre dimension carries at most one free integer, so that any further improvement of μ must come from equations in fewer integer unknowns, in a language with fixed-base exponentials.

## 0. Notation

T_n, U_n are the Chebyshev polynomials: T_n(cos θ) = cos nθ, U_{n−1}(cos θ) = sin nθ / sin θ, with T_{−n} = T_n and U_{−n−1} = −U_{n−1}. For an integer m ≥ 2, X_n(m) := T_n(m) and Y_n(m) := U_{n−1}(m) are the Pell sequences of x² − (m² − 1)y² = 1: X_n(m) + √(m²−1)·Y_n(m) = (m + √(m²−1))^n. In particular |Y_n(m)| grows exponentially in |n|, and sign Y_n(m) = sign n.

Fibre dimension means the dimension of the generic fibre over K = k(z) of the system's zero set.

## 1. The bound from the number of integer unknowns

**Theorem A.** Let ν be any number such that there is no algorithm deciding integer solvability of equations P(n₁,…,n_ν) = 0, P ∈ Z[n₁,…,n_ν]. Then H10 over k[z] is undecidable for systems of generic fibre dimension ν (products of ν copies of the Pell torus a² − (z² − 1)b² = 1, linked by one integrality condition at z = 1). So μ ≤ ν.

*Proof.* The products package, Theorem 1: the system a_i² − (z² − 1)b_i² = 1 (i ≤ ν), (z − 1)h = P(b₁,…,b_ν) has a polynomial solution iff P has an integer zero, and its generic fibre is the ν-fold product of the torus (h is determined). ∎

- Published value: ν = 11 (Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021)).
- Preprint value: ν = 9 (Z.-W. Sun, *On Hilbert's tenth problem over the integers with few unknowns*, arXiv:2609.01594, v3 Nov 2026; abstract: no algorithm for integer equations in 9 unknowns, and none for natural-number equations in 8 unknowns). We have read only the abstract. **Conditional on that preprint, μ ≤ 9.**

The natural-number value (8 by the same preprint, 9 by Matiyasevich–Jones) does not transfer directly; see §3.2.

## 2. Pell-exponential links at no cost in fibre dimension

### 2.1 Scaled Pell tori

For a non-zero integer β let T_β be the torus

  a² − z(z − β)·b² = 1   over K.

Put t := (2z − β)/β. Then z(z − β) = (β²/4)(t² − 1), and k[z] = k[t].

**Lemma 2.1.** The polynomial points of T_β are exactly

  a = ε·T_n(t),  b = ε·(2/β)·U_{n−1}(t),  ε ∈ {±1}, n ∈ Z.

*Proof.* With b̃ := (β/2)b the equation becomes a² − (t² − 1)b̃² = 1 over k[t], whose solutions are ±(T_n(t), U_{n−1}(t)), n ∈ Z (Denef 1978; the products package, Lemma 0 setting). ∎

Call n the *index* of the point. Adding the condition (z − β) | (a − 1) forces ε = 1 (since a(β) = εT_n(1) = ε) and leaves every index n ∈ Z available. We impose it throughout; it does not change the generic fibre.

**Lemma 2.2 (where the index and the Pell values are visible).** For a normalised point (ε = 1) of index n:
- (i) at z = β (t = 1): (β/2)·b(β) = U_{n−1}(1) = n;
- (ii) at z = 0 (t = −1): a(0) = (−1)^n and (β/2)·b(0) = (−1)^{n−1}·n, so −(β/2)·a(0)·b(0) = n;
- (iii) at any z₀ with t₀ := (2z₀ − β)/β = m an integer ≥ 2: a(z₀) = X_n(m) and (β/2)·b(z₀) = Y_n(m).

*Proof.* T_n(1) = 1, U_{n−1}(1) = n, T_n(−1) = (−1)^n, U_{n−1}(−1) = (−1)^{n−1}n, and the definitions of X, Y. ∎

So the index is visible at the two ramified points 0 and β, and exponential Pell values of the index are visible at split points.

### 2.2 The link theorem

Fix r and distinct non-zero integers β₁,…,β_r (more generally non-zero rationals; clear denominators). Let the unknowns be (a_i, b_i), i = 1,…,r, plus quotient unknowns that are determined by the others. Consider systems consisting of:

- (Tori) a_i² − z(z − β_i)b_i² = 1 and (z − β_i) | (a_i − 1), for all i;
- (Base equations at 0) z | P(−(β₁/2)a₁b₁, …, −(β_r/2)a_rb_r) for finitely many P ∈ Z[n₁,…,n_r];
- (Links at β_j) (z − β_j) | R((β_j/2)b_j, a₁, (β₁/2)b₁, …, a_r, (β_r/2)b_r) for finitely many polynomials R with integer coefficients (after clearing denominators), j ∈ {1,…,r};
- (Pure exponential equations at split points) (z − z₀) | R(a₁, (β₁/2)b₁, …) at finitely many other integer points z₀.

Every divisibility (z − c) | E is written as E = (z − c)·q with a new unknown q, which is determined by the other unknowns over K.

**Theorem B.** Such a system has generic fibre the r-fold product T_{β₁} × … × T_{β_r} (dimension r). It has a solution in k[z] iff there are integers n₁,…,n_r with
- P(n₁,…,n_r) = 0 for every base equation;
- for every link at β_j: R(n_j, (X_{n_i}(m_{ij}), Y_{n_i}(m_{ij}))_{i}) = 0, where m_{ij} := 2β_j/β_i − 1 (for i = j the pair is (1, n_j));
- for every equation at z₀: R((X_{n_i}(m_i), Y_{n_i}(m_i))_i) = 0 with m_i := 2z₀/β_i − 1.

Here X_n(m), Y_n(m) are T_n(m), U_{n−1}(m) for any rational m. They are the Pell sequences when m is an integer ≥ 2.

*Proof.* Over K the quotients are determined, so the generic fibre is the product of the tori. A polynomial solution gives normalised points of indices n_i (Lemma 2.1 and the normalisation), and evaluating each divisibility at its point gives the stated equations by Lemma 2.2. For i ≠ j, z = β_j corresponds to t_i = 2β_j/β_i − 1. Conversely, given the n_i, take the normalised points of those indices. Every polynomial E in the statement then vanishes at its point, so E/(z − c) ∈ k[z] (indeed in Q[z]) supplies the quotient unknowns. ∎

**Example (a Pell link in two dimensions).** Take β₁ = 2, β₂ = 3 (so m₁₂ = 2·3/2 − 1 = 2) and the link (z − 3) | ((3/2)b₂ − b₁) (cleared: (z − 3) | (3b₂ − 2b₁); at z = 3 the torus T₂ is ramified and T₁ has t₁ = 2). Its solutions are the pairs of indices with n₂ = Y_{n₁}(2). Adding a base equation P(n₁, n₂) at 0 gives the one-variable exponential equation P(n, Y_n(2)) = 0, in fibre dimension 2.

**Corollary C.** Let ν_exp be the least r such that there is no algorithm for the solvability over Z^r of finite systems of the shape in Theorem B: polynomial equations in n₁,…,n_r, plus, at each of r "link points", polynomial relations between one index n_j and the Pell values X_{n_i}(m_{ij}), Y_{n_i}(m_{ij}) with fixed rational bases, plus fixed-base Pell relations. Then μ ≤ ν_exp ≤ ν.

*Proof.* Theorem B; ν_exp ≤ ν because base equations alone are Theorem A. ∎

**Remark (two-sidedness).** The products package (Prop. 4) shows that, conversely, the polynomial points of a product of r one-dimensional tori are cut out by a computable Boolean combination of polynomial equations in the index vector n and in finitely many products ∏ γ_j^{n_j} with algebraic bases γ (leading coefficients at split places). So, for components that are products of one-dimensional tori, fibre dimension r is exactly an r-unknown fixed-base exponential–polynomial problem. The lower side (Theorem B) uses the bases γ = m + √(m² − 1); the upper side allows any algebraic bases.

## 3. Why one dimension carries one integer

### 3.1 Rank bound

**Proposition D.** Let V be an affine k[z]-model of a K-torus 𝒯 of dimension s. Then the image of V(k[z]) in 𝒯(K) is contained in finitely many cosets of a finitely generated group of rank ≤ s. For s = 1 the rank is ≤ 1, and it is 0 unless 𝒯 is the norm-one torus of K(√d) with ∞ split (deg d even).

*Proof.* Points of V(k[z]) are 𝒯(K)-points that are integral at every finite place outside a finite set Σ of bad places, and at each place of Σ their valuations (in a fixed embedding of 𝒯 into an affine space by characters) are bounded below by the model. Write 𝒯 as a subtorus of R_{L/K}G_m-type tori split by a finite extension L. Integral points correspond to Σ′-units of L (Σ′ = places of L over Σ ∪ {∞}) whose valuations at the places over Σ are bounded below. The same holds for the inverse point (the inverse is a polynomial expression in the character coordinates on a torus, and integrality of V's coordinate ring pulls back). So valuations at the places over Σ are bounded on both sides and take finitely many values. The remaining freedom is in the units of the integral closure of k[z] in L that lie in 𝒯, modulo constants. By Dirichlet's unit theorem for function fields this group has rank ≤ (number of places of L over ∞) − 1, and its intersection with 𝒯 has rank at most the K_∞-split rank of 𝒯, which is ≤ s. For s = 1, 𝒯 is G_m (rank 0: polynomial units are constants) or the norm-one torus of K(√d), whose split rank at ∞ is 1 iff ∞ splits in K(√d). ∎

So each unit of fibre dimension carried by tori contributes at most one free integer. (Abelian-variety and hyperbolic components contribute finitely many integral points over k[z], and additive components contribute no integers.) The integers of a fibre-dimension-r component are therefore at most r. Lowering μ below 9 needs undecidability for r < 9 integer unknowns in a language richer than polynomials, such as the Pell-exponential language of Corollary C.

### 3.2 Signs: why natural-number results do not transfer directly

The torus symmetry (a, b) ↦ (a, −b) sends index n to −n, and the index is visible only through algebraic functions of values and jets. Positivity of n is equivalent to Y_n(m) > 0 (m ≥ 2), which is not a polynomial condition over k. Forcing n ≥ 0 by Lagrange's four squares costs four more integer unknowns, hence more fibre dimension. So the natural-number bounds (8 or 9 unknowns) give μ ≤ 8 only if a sign-free encoding is found. We record this as open.

## 4. References

- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978).
- Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021).
- Z.-W. Sun, On Hilbert's tenth problem over the integers with few unknowns, arXiv:2609.01594 (preprint, abstract only consulted).
- Y. Matiyasevich; J. P. Jones, Universal Diophantine equation, J. Symbolic Logic 47 (1982).
- Same repository: `ProductsOfPellToriOverPolynomialRings`, `PolynomialPointsOnTwistedTori`.

## 5. Weakest steps

1. μ ≤ 9 rests on an unrefereed preprint, read at the abstract level only. μ ≤ 11 is unconditional.
2. Proposition D is sketched at the level of "integral points of tori are units with bounded valuations". The identification of the rank with the split rank at ∞ is standard but not written out for non-split tori of dimension ≥ 2.
3. Corollary C does not by itself lower μ: no undecidability result for the Pell-exponential language in fewer than ν unknowns is known to us.
