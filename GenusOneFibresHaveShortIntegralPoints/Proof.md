# Genus-one fibres have short integral points (from the announced effective Mordell theorem)

Written proof, not independently audited.

## 0. Statement

Consider a fixed-shape family of Weierstrass-type curves

 y² = f_a(x) = c_0(a)x³ + c_1(a)x² + c_2(a)x + c_3(a),  c_j ∈ Z[a],

on Ω = {a : c_0(a)·disc(f_a) ≠ 0}, where the fibres are affine curves of genus one (smooth cubic minus its point at infinity). Let H = H(a) be the maximum of log(2 + |c_j(a)|); for fixed shape, H = O(ℓ(a)), the bit length of a.

The announced statement used is EffectiveMordell, conjunct Arithmetic.CurveHeights.Plane (announced December 2026, full proof not yet public), which we read as follows: for a number field K of degree d, a plane curve G(W, Z) = 0 over K of total degree ≤ δ, irreducible over the algebraic closure with geometric genus ≥ 2, whose coefficients have absolute logarithmic height ≤ η, every K-rational point (W_0, Z_0) has

 h(W_0), h(Z_0) ≤ (15δd)^{2·10^9 d}·(1 + η + log|d_K|) + (15δd)^{4·10^16 d}.

The bound is linear in η and log|d_K|, with constants depending only on δ and d.

**Theorem 1 (PROVED from the announced EffectiveMordell).** There is an absolute constant C such that for every a ∈ Ω every integral point (x, y) of y² = f_a(x) satisfies log max(|x|, |y|) ≤ C·(1 + H(a)). Consequently S_U ∩ Ω ∈ NP, and the bounded and unbounded versions coincide for B = 2^{C(1+H)}.

**Remark (quartics).** The same proof works for y² = f_a(x) with f_a quartic of nonzero discriminant (two of the four roots are enough to build the cover in §2).

Without the announced statement, the best known bounds are Baker-type, exponential in H (log|x| ≤ exp(poly(H))), which give decidability but not membership in NP.

## 1. Reduction to the monic case and the splitting field

Multiplying by c_0²: (c_0y)² = (c_0x)³ + c_1(c_0x)² + c_0c_2(c_0x) + c_0²c_3. So put X = c_0x, Y = c_0y, F(X) = X³ + c_1X² + c_0c_2X + c_0²c_3; F is monic with integer coefficients of log size O(H) and nonzero discriminant. It suffices to bound integral points (X_0, Y_0) of Y² = F(X).

Let e_1, e_2, e_3 be the (distinct) roots of F, algebraic integers with h(e_i) ≤ O(H), and K = Q(e_1, e_2, e_3), [K:Q] ≤ 6. Every prime ramified in K divides disc(F). By Hensel's bound v_p(d_K) ≤ [K:Q] − 1 + [K:Q]·v_p([K:Q]),

 log|d_K| ≤ 5·Σ_{p | disc F} log p + 6 log 6 ≤ 5 log|disc F| + 6 log 6 = O(H).

If Y_0 = 0 then X_0 is a root of F, so |X_0| ≤ 1 + max|coefficients| and we are done. Assume Y_0 ≠ 0, so X_0 ≠ e_i for all i.

## 2. The cover

Choose ξ_i ∈ Q̄ with ξ_i² = X_0 − e_i (i = 1, 2, 3); ξ_i are algebraic integers. Let c = e_2 − e_1 ≠ 0. Then

 (ξ_1 + ξ_2)(ξ_1 − ξ_2) = ξ_1² − ξ_2² = c,

so u := ξ_1 + ξ_2 is a nonzero algebraic integer dividing c. Choose w with w² = u, and let L = K(ξ_1, ξ_2, ξ_3, w), [L:Q] ≤ 6·8·2 = 96.

**Lemma 2.1 (ramification).** L/Q is unramified outside the primes dividing 2·disc(F). Hence log|d_L| ≤ 95 log|2 disc F| + 96 log 96 = O(H).

*Proof.* Let 𝔓 be a prime of K not above 2·disc(F). A prime dividing two of the ideals (X_0 − e_i), (X_0 − e_j) divides e_i − e_j, and (e_i − e_j)² divides disc(F) = Π_{i<j}(e_i − e_j)²; so at 𝔓 the three ideals are pairwise coprime, and their product is (Y_0²). Hence v_𝔓(X_0 − e_i) is even for each i, and K(ξ_i)/K is unramified above 𝔓 (Kummer extension of degree ≤ 2, 𝔓 ∤ 2). For the last step, u divides c, which divides disc(F), so u is a unit at every prime of K(ξ_1, ξ_2, ξ_3) not above disc(F), and K(ξ̄, w)/K(ξ̄) is unramified outside 2·disc(F). The discriminant bound is Hensel's bound again. ∎

**Lemma 2.2 (a plane model of genus 3).** From ξ_1 + ξ_2 = w² and ξ_1 − ξ_2 = c/w² we get ξ_1 = (w⁴ + c)/(2w²), so X_0 = ξ_1² + e_1 and ξ_3² = X_0 − e_3. Hence (W, Z) = (w, ξ_3) ∈ L² is a point of

 G(W, Z) := 4W⁴Z² − Φ(W) = 0,  Φ(W) := (W⁴ + c)² + 4(e_1 − e_3)W⁴ = W⁸ + (2c + 4(e_1 − e_3))W⁴ + c².

G has total degree 8, coefficients 4, −1, −(2c + 4(e_1 − e_3)), −c² of absolute logarithmic height O(H), and G is irreducible over Q̄ with geometric genus 3.

*Proof.* As a quadratic in V = W⁴, Φ has discriminant (2c + 4(e_1 − e_3))² − 4c² = 16(e_1 − e_3)(e_1 − e_3 + c) = 16(e_1 − e_3)(e_2 − e_3) ≠ 0, and its roots V_1, V_2 are nonzero (V_1V_2 = c²). So Φ = (W⁴ − V_1)(W⁴ − V_2) has 8 distinct roots: Φ is squarefree of degree 8, and Φ(0) = c² ≠ 0. Then 4W⁴Z² − Φ(W) is irreducible over Q̄ (a factorization would be linear in Z, forcing W⁴Φ(W) to be a square up to a constant, or a common factor of 4W⁴ and Φ), and its function field is Q̄(W)(√Φ) (put Z' = 2W²Z), a hyperelliptic curve of genus (8 − 2)/2 = 3. ∎

## 3. Proof of Theorem 1

Apply CurveHeights.Plane over the field L (degree d ≤ 96) to G (δ = 8, η = O(H)): since log|d_L| = O(H) by Lemma 2.1,

 h(w) ≤ (15·8·96)^{2·10^9·96}(1 + O(H) + O(H)) + (15·8·96)^{4·10^16·96} = O(1 + H).

Then X_0 = ((w⁴ + c)/(2w²))² + e_1 has h(X_0) ≤ 12h(w) + O(H) = O(1 + H). Since X_0 ∈ Z, log max(1, |X_0|) = h(X_0). From Y_0² = F(X_0), log|Y_0| = O(1 + H). Finally x = X_0/c_0 and y = Y_0/c_0. The constant C depends only on the shape (cubic), through δ = 8 and d ≤ 96. For NP: guess (x, y) of O(1 + H) bits and check. ∎

## 4. Self-check

- *The announced statement's hypotheses.* The curve must be irreducible over the algebraic closure with genus ≥ 2 in the function-field sense used there (dimension of Riemann–Roch spaces); Lemma 2.2 gives genus 3 for the normalization, and the statement is about the plane polynomial, so singularities of the plane model are allowed. The point must be K-rational for the field K of the statement; we take K = L, which contains the coefficients of G.
- *Heights.* The statement bounds absolute logarithmic heights of each coordinate in terms of the maximum height of the coefficients and log|d_L|; both are O(H) with constants depending only on the shape.
- *Uniformity.* C is uniform over the whole family; nothing depends on the Mordell–Weil group or the regulator of L. This is exactly where Baker's method loses (regulators of S-unit groups enter exponentially).
- **Weakest step:** reading the announced statement as quoted (in particular that "HasLargeHeight" is geometric irreducibility plus geometric genus ≥ 2 of the function field, which is how its definition reads); the ramification bound in Lemma 2.1 is classical.

## 5. What this does and does not say about complexity

- PROVED (from announced): genus-one Weierstrass fibres put S_U in NP. Together with the earlier result that dimension ≤ 1 essential total spaces give P, this places genus-one families in NP with a linear witness size.
- OPEN: NP-hardness of any fixed-shape genus-one family. The hardness mechanisms known for fixed shape all use a group acting on the integral points (divisors in a subset-product arena; class groups of orders; an archimedean lattice box); integral points on an affine genus-one curve carry no such action, and their number is bounded in terms of the rank and the number of bad primes.
- OPEN: membership in coNP. Certifying that y² = f(x) has no integral point seems to need the Mordell–Weil group, whose generators can have exponentially many bits.

## References

C. L. Siegel (integral points on curves; the covering method). A. Baker, J. Coates, Integer points on curves of genus 1 (1970). K. Hensel (bound for the different). Announced EffectiveMordell (statement Arithmetic.CurveHeights.Plane): L. Alpöge, announced December 2026, full proof not yet public.
