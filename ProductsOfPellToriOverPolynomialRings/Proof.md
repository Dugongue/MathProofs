# Products of Pell tori over polynomial rings: proofs

Status: written proof, not independently audited.

## 0. Setting

k = Q̄ or C, K = k(z). A system S ⊂ Z[z][x_1, …, x_m] is asked to have a solution in k[z]^m (Hilbert's tenth problem over k[z] with coefficients in Z[z]). The *fibre dimension* of S is the dimension of its generic fibre V_η over K. The companion package PolynomialPointsOnTwistedTori shows that the polynomial points of a single twisted torus a² − d b² = 1 (with any affine model, i.e. any finite set of extra integrality conditions at bad points) form a computable finite union of cosets in the group of norm-one S-units, and deduces decidability in fibre dimension ≤ 1 (conditionally on effective inputs for hyperbolic curves). It asks what happens for products of two tori linked only by jet conditions at bad points. This note answers: such products already contain the problem of integer points on affine plane curves, and products of r tori contain r-variable Diophantine equations over Z.

Throughout, d = z² − 1, w = √d, and T is the Pell torus a² − d b² = 1 over K. Its polynomial points are

    a_n + w b_n = ±(z + w)^n,   n ∈ Z

(Denef 1978; also Lemma 1 of the companion package with S = {∞}). Here b_n = U_{n−1}(z) (Chebyshev polynomials of the second kind, U_{−1} = 0, U_{−n−1} = −U_{n−1}), up to the global sign.

**Lemma 0 (Denef).** b_n(1) = n for the point (z + w)^n, and b(1) = −n for −(z + w)^n. Consequently { b(1) : (a, b) ∈ T(k[z]) } = Z.

*Proof.* U_{n−1}(1) = n: from U_{n−1}(cos θ) = sin(nθ)/sin θ, let θ → 0. For negative n use U_{−n−1} = −U_{n−1}. Multiplying the point by −1 negates (a, b). So b(1) takes exactly the values ±n, n ∈ Z. ∎

## 1. Products of r Pell tori encode r-variable Diophantine equations

For P ∈ Z[n_1, …, n_r] let S_P be the system in the unknowns a_1, b_1, …, a_r, b_r, h:

    a_i² − (z² − 1) b_i² = 1   (i = 1, …, r),
    (z − 1)·h = P(b_1, …, b_r).

**Theorem 1.** S_P has a solution in k[z] if and only if P has a zero in Z^r. The generic fibre of S_P is T^r (h is determined), a product of r copies of the same twisted torus, and the copies are linked only by one integrality condition at the single ramified point z = 1.

*Proof.* If (a_i, b_i, h) is a polynomial solution, each (a_i, b_i) ∈ T(k[z]), so b_i(1) = n_i ∈ Z by Lemma 0, and evaluating the last equation at z = 1 gives P(n_1, …, n_r) = 0. Conversely, if P(n) = 0 with n ∈ Z^r, take (a_i, b_i) = (a_{n_i}, b_{n_i}). Then P(b_1, …, b_r) is a polynomial vanishing at z = 1, so h := P(b)/(z − 1) ∈ Z[z] ⊂ k[z]. The generic fibre statement: over K the last equation determines h, so V_η ≅ T^r. ∎

**Corollary 2 (undecidability in fibre dimension 11).** Hilbert's tenth problem over k[z] (coefficients in Z[z]) is undecidable for systems whose generic fibre is a product of 11 copies of the Pell torus, linked only by integrality of P(b_1, …, b_{11})/(z − 1).

*Proof.* There is no algorithm deciding whether a polynomial P ∈ Z[n_1, …, n_11] has an integer zero (Z.-W. Sun, *Further results on Hilbert's tenth problem*, Sci. China Math. 64 (2021): eleven unknowns suffice over Z). Apply Theorem 1. ∎

(With any future improvement of the number of unknowns over Z the fibre dimension improves accordingly.)

**Corollary 3 (products of two tori are as hard as integer points on plane curves).** An algorithm deciding H10 over k[z] for systems whose generic fibre is a product of two twisted tori (even two copies of the same Pell torus, linked only by one jet condition at one ramified point) would decide, for every P ∈ Z[n_1, n_2], whether the affine plane curve P = 0 has an integer point.

*Proof.* Theorem 1 with r = 2. ∎

Deciding integer points on affine plane curves is a well-known open problem: Siegel's theorem gives finiteness for curves of genus ≥ 1 (or genus 0 with ≥ 3 points at infinity) but is ineffective in general, and effective methods (Baker's method) cover only special classes (genus 0 and 1, superelliptic and Thue equations, and some others). So the two-tori case of the question is not decidable by any argument that does not also solve this problem.

## 2. Why one torus is different, and what fibre dimension measures

For one torus the companion package shows that each local condition at a bad point b is a condition on one local parameter φ, and that {φ : v(Q(φ)) ≥ M} is a finite union of balls; in terms of the exponent n this is multiplicative-plus-linear (a coset). Theorem 1 shows where this breaks for two tori: at the ramified point z = 1, a norm-one local unit is φ = ±exp(g) with g odd in s, s² = z − 1, and for the global point ε(z + w)^n one has g = n·g_1 with g_1 the odd series log(z + w) (note z + w = 1 + √2·s + O(s²) at s = 0, w = s·√(z + 1)). The jets of b at s = 0 are then polynomials in n (b(1) = n, b'(1) = (n³ − n)/3, …). A local condition at one point in two parameters (φ, χ) is the integrality of a polynomial in both, which (Theorem 1) can express any polynomial relation P(n_1, n_2) = 0. So sets {(φ, χ) : v(Q(φ, χ)) ≥ M} are not finite unions of products of balls: their traces on the global exponents are the integer points of arbitrary plane curves, in agreement with the remark in the companion package.

**Proposition 4 (upper bound on the two-tori problem: reduction to two-variable exponential-polynomial equations).** Let the generic fibre of a horizontal component be T_1 × T_2, a product of two norm-one tori over K (twisted or split), and assume its affine model is described, as in the companion package, by integrality of finitely many K-polynomials R_i in the torus coordinates. Then its set of polynomial points corresponds to the set of (ε, n) ∈ Γ_1 × Γ_2 ≅ ({±1} × Z^{r_1}) × ({±1} × Z^{r_2}) satisfying a finite, computable Boolean combination of:
(i) integer linear equations (valuations at split places);
(ii) multiplicative equations ∏ γ_j^{n_j} = c among algebraic numbers (leading coefficients at split places), possibly mixed with polynomial conditions (below) through the same jets;
(iii) polynomial equations over Q̄ in the integer vector n (higher jets at split places and all jets at ramified places), and more generally polynomial equations in n and in finitely many products ∏ γ_j^{n_j}.

*Proof sketch.* As in the companion package, a polynomial point is (f, g) ∈ Γ_1 × Γ_2 with local images (φ_b, χ_b) satisfying v_b(R_i(φ_b, χ_b)) ≥ 0. Write f = ε ∏ u_j^{n_j}, g = ε' ∏ u'_j^{m_j}. At a split place, φ_b = (lead) t^{Σ n_j e_j} exp(Σ n_j ℓ_j(t)), so the truncated jets of φ_b are polynomials in n times the leading coefficient ε ∏ γ_j^{n_j}; same for χ_b. At a ramified place the leading coefficient is a sign and the jets are polynomials in n. The valuations of φ_b, χ_b range over a computable finite set (as in Prop. 2 of the companion package, applied to each coordinate), and for fixed valuations the integrality conditions are polynomial equations in the truncated jets. ∎

So for products of two tori the problem lies between "integer points on plane curves" (Corollary 3) and "two-variable (or 2r-variable) exponential-polynomial equations with algebraic bases" (Proposition 4). We record two decidable sub-cases.

**Proposition 5 (decidable sub-cases).** (a) If every bad point at which the integrality conditions genuinely involve both tori (i.e. the set A_b ⊂ T_1(K_b) × T_2(K_b) is not a finite union of products A'_b × A''_b) is a point where the conditions only constrain valuations and leading coefficients (j ≤ 1 in ball notation), the polynomial points form a computable finite union of cosets, hence are decidable.
(b) If the integrality conditions linking the two tori are a single condition at one ramified point of the form P(n_1, n_2) = 0 with P defining a curve of genus 0 with at most two points at infinity, or of genus 1 — in short, any P for which integer points on P = 0 are effectively computable (Baker's method and its descendants) — then the problem is decidable.

*Proof.* (a) Valuations and leading coefficients give conditions of types (i), (ii), which are cosets; the remaining conditions are products of balls, handled torus by torus as in the companion package; intersect cosets. (b) Theorem 1's reduction is an equivalence. ∎

## 3. Consequences for the fibre-dimension picture

- Fibre dimension ≤ 1: decidable (companion package; unconditional for line and torus components).
- Fibre dimension 2: contains integer points on affine plane curves (Corollary 3) — open; no decision procedure exists without one for that problem.
- Fibre dimension 11: undecidable, already for products of copies of a single twisted torus with one jet link (Corollary 2).

This makes precise the companion remark that Denef's undecidability proof (whose core is Lemma 0) needs fibre dimension ≥ 2: the fibre dimension counts the number of integer unknowns that can be tied together by one polynomial equation.

## 4. Sources

- J. Denef, The Diophantine problem for polynomial rings and fields of rational functions, Trans. AMS 242 (1978) — Pell equation x² − (z² − 1)y² = 1 and the evaluation y(1) = n.
- Z.-W. Sun, Further results on Hilbert's tenth problem, Sci. China Math. 64 (2021) — undecidability over Z with 11 unknowns.
- Y. Matiyasevich; M. Davis, H. Putnam, J. Robinson (DPRM theorem).
- C. L. Siegel (finiteness of integral points); A. Baker (effective methods for special curves).
- Same repository: PolynomialPointsOnTwistedTori (structure of polynomial points on one twisted torus).
