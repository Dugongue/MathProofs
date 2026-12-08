# Powerful Pell coordinates: where abc first enters product systems

Written proof, not independently audited. Conditional statements depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

## 0. The announced inequality, read literally

AbcInequalityRationals.lean, `AbcInequality`, asserts the following for every n ∈ N and all natural numbers a, b, c with:
- 0 < a, 0 < b,
- gcd(a, b) = 1,
- a + b = c:

  c ≤ tower(3, 12n + 90) · rad(abc)^{1 + 1/(n+1)},

where tower(0, x) = x and tower(h+1, x) = 2^{tower(h, x)}, so tower(3, x) = 2^2^2^x. We use only n = 3: ε = 1/4 and T := tower(3, 126).

An integer m ≠ 0 is **powerful** if p | m ⇒ p² | m. Then rad(m) ≤ |m|^{1/2}. Over Z, m = x²y³ has a solution in integers iff m = 0 or |m| is powerful (y may be negative).

## 1. Explicit bound (Result 1)

**Theorem 1.** CONDITIONAL on AbcInequalityRationals.lean. Let d ≥ 2 be a non-square and (r, t) ∈ Z² with r² − dt² = ±1.
- (a) If t ≠ 0 and |t| is powerful, then |t| < 32 d⁷ T⁸.
- (b) If |r| ≥ 2 and |r| is powerful, then |r| < 32 d⁵ T⁸.

*Proof.* Throughout, t ≠ 0 and r ≠ 0 (r = 0 would force dt² = 1).

**(a), sign +1.** Take a = 1, b = dt², c = r². Then gcd(a, b) = 1 and the hypotheses hold. Bound the radical:

  rad(abc) ≤ rad(d)·rad(t)·rad(r) ≤ d·|t|^{1/2}·|r|.

From r² = 1 + dt² ≤ 2dt² we get |r| ≤ (2d)^{1/2}|t|, so

  rad(abc) ≤ 2^{1/2} d^{3/2} |t|^{3/2}.

Since c = r² > dt²:

  dt² < T · 2^{5/8} d^{15/8} |t|^{15/8},

hence |t|^{1/8} < T·2^{5/8}·d^{7/8}, i.e. |t| < 2⁵ d⁷ T⁸.

**(a), sign −1.** Take a = 1, b = r², c = dt². Now |r| < d^{1/2}|t|, so rad(abc) ≤ d·|t|^{1/2}·|r| < d^{3/2}|t|^{3/2}. Then

  dt² ≤ T·d^{15/8}|t|^{15/8},

which gives |t| ≤ d⁷T⁸.

**(b), sign +1.** Take a = 1, b = dt², c = r², with dt² < r², so |t| < |r|/√d. Then rad(abc) ≤ d·|t|·|r|^{1/2} < d^{1/2}|r|^{3/2}, and

  r² ≤ T d^{5/8} |r|^{15/8},

so |r| ≤ d⁵T⁸.

**(b), sign −1.** Take a = 1, b = r², c = dt² = r² + 1. Then |t| ≤ (2/d)^{1/2}|r|, so rad(abc) ≤ (2d)^{1/2}|r|^{3/2}, and

  r² < c ≤ T(2d)^{5/8}|r|^{15/8},

so |r| < 32 d⁵ T⁸. □

**Corollary 2 (Result 2).** CONDITIONAL as above. The following problem is decidable, uniformly in d: given d, does r² − dt² = ±1 have a solution with t ≠ 0 powerful?

*Proof.* Only |t| < 32 d⁷ T⁸ needs checking. Each candidate t is tested by checking whether 1 ± dt² is a square and whether t is powerful. □

**Product encoding.** Introduce:
- w = x·y;
- W = w·w;
- t = W·y;
- R = r·r, S = t·t, with the linear relation R − d·S = ±1.

That is 5 products. A "t ≠ 0" condition can be added as usual. So Corollary 2 decides a family of H_5 instances. The same works with r in place of t.

**Status.** The qualitative statement is KNOWN-IMPLICATION: Ribenboim–Walsh (J. Number Theory 1999) prove that abc implies finitely many powerful terms in Lucas sequences of positive discriminant; here t_n = t_1·U_n with U_n the Lucas sequence of (2r_1, 1), and their powerful-part argument applies to t_1·U_n. New here: the explicit bound, polynomial in d, with the announced constant.

## 2. The orbifold picture (Result 3)

**Theorem 3.** CONDITIONAL on AbcInequalityFields.lean (through Theorem 1 of the companion package EffectiveOrbifoldMordellAndNonSpecialSurfaces).

**Setting.** Let:
- C = {r² − dt² = N} with N ≠ 0;
- L(r, t) a rational linear form whose zero line meets C in two distinct affine points b₁, b₂;
- U = {(x, y, r, t) : x²y³ = L(r, t), (r, t) ∈ C}, with f : U → C̄ ≅ P¹.

**Claim.** f has the following properties:
- (a) The fibre over b_i is {x²y³ = 0}. Its components x = 0 and y = 0 have multiplicities 2 and 3. So inf = 2 and gcd = 1.
- (b) All other fibres are x²y³ = c with c ≠ 0, which is isomorphic to G_m over Q, with all multiplicities equal to 1.
- (c) The inf-orbifold base is (P¹; ∞₊ + ∞₋ + ½b₁ + ½b₂), of degree −2 + 2 + 1 = 1 > 0, hence of general type. The gcd-orbifold base is (P¹; ∞₊ + ∞₋), of degree 0, which is not of general type.
- (d) Hence, under abc, the integral points of U lie over finitely many effectively computable points of C. Each fibre has finitely many integral points: x² | c and y³ | c, computable. So integral points on U are decidable.

*Proof.*
- **Points at infinity.** The two points at infinity ∞_± = (±√d : 1 : 0) of C are not hit, and L vanishes at no point at infinity: a rational line through one of these irrational points would pass through both, i.e. be the line at infinity.
- **Smoothness at b_i.** Near b_i, L restricted to C is a local parameter s, because the zero is simple. So U is locally the graph s = x²y³ over A²_{x,y}, which is smooth, and div(s) = 2{x = 0} + 3{y = 0}.
- **Fibres with c ≠ 0.** The fibre x²y³ = c is parametrised by x = u³/c, y = c/u² with u ∈ G_m, because 2·(−1) + 3·1 = 1.
- **Degrees and conclusion.** The degree computations are immediate. Finally apply companion Theorem 1 (effective Orbifold Mordell from the announced explicit abc over number fields). Here the base field is Q, and b₁, b₂ are defined over Q or over a quadratic field. □

**Comparison with Theorem 1.** For L = t and N = 1: b_{1,2} = (±1, 0), and Theorem 1 is the explicit special case, proved directly from the rational abc.

## 3. Divisible shapes need no abc (Result 4)

In the same family, "t equals a monomial M":
- **M = x²** (3 products: x·x, r·r, t·t). The equation r² − dx⁴ = 1 is a genus-1 quartic. Its integral points are effectively computable (Baker 1969), and there are at most two positive solutions (Ljunggren; Cohn, Bennett–Walsh). Darmon multiplicity 2.
- **M = x³** (4 products). The equation r² − dx⁶ = 1 is hyperelliptic of genus 2. It is effective by Baker's theorem on y² = f(x).
- **M = x²y** (4 products). This is trivial: take y = t, x = 1. Multiplicities (2, 1), so inf = 1.
- **M = (xy)²** (5 products). This is the same as M = w², i.e. divisible.

In each case the gcd-orbifold base is already of general type, or the inf-orbifold base is not of general type. In either case nothing beyond Baker is needed.

## 4. The threshold within the family (Result 5)

**Proposition 5.** Let M = Π x_i^{e_i} be a monomial in new unknowns, with all e_i ≥ 1, and consider the system "(r, t) on the Pell conic C, t = M".

**(i) The orbifold bases.** The fibre over each zero of t on C has components x_i = 0 with multiplicities e_i. So:
- the inf-orbifold base is GT iff min e_i ≥ 2;
- the gcd-orbifold base is GT iff gcd e_i ≥ 2.

Both bases have the two boundary points ∞_± and two orbifold points, so the degree is −2 + 2 + 2(1 − 1/m) > 0 as soon as m ≥ 2. Hence the effective Orbifold Mordell from abc is used in an essential way exactly when min e_i ≥ 2 and gcd e_i = 1. When gcd ≥ 2, Chevalley–Weil reduces to curves of the form r² − d·(power) = 1, for which Baker suffices.

**(ii) Product count.**
- Such an M has at least two variables and total degree ≥ 5 (exponents ≥ 2, coprime, e.g. (2, 3)). A chain of products creating a monomial of degree D needs at least ⌈log₂ D⌉ multiplications, so at least 3. The value 3 is attained by (xy)²·y.
- The anisotropic form r² − dt² needs two products: a single product l·l′ has a quadratic part that splits over Q.
- So within this family the least number of products is 5, attained by Corollary 2.

**Scope.** The lower bound in (ii) concerns encodings in which t is computed as a monomial and the conic is written with its own products. It says nothing about cleverer encodings. The general question is Open question 1 in the README. For surfaces with three products in any encoding, the companion package OrbifoldFibrationsOfThreeProductSurfaces shows that abc is never essential.

## 5. Self-check

- **Coprimality** in the abc triples is automatic: a = 1.
- **Sign and degenerate cases.** Signs of r and t are absorbed by absolute values. The degenerate cases t = 0 and r = ±1 are excluded explicitly.
- **Exponent check.** 2 − (3/2)(5/4) = 1/8 > 0, so n = 3 suffices. Larger n improves the exponent but enlarges T.
- **Integral versus rational.** Only integral points are used.
- **Theorem 3** is over Q with base points in at most a quadratic field. The companion Theorem 1 is stated over number fields, so it applies.
- **Weakest step.** The family-restricted lower bound in Proposition 5(ii), and the tangent case of L (excluded).

## References

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz.
- P. Ribenboim and G. Walsh, *The ABC conjecture and the powerful part of terms in binary recurring sequences*, J. Number Theory 74 (1999).
- I. Yabuta, Fibonacci Quart. 45 (2007).
- A. Baker, Proc. Cambridge Philos. Soc. 65 (1969).
- W. Ljunggren (1942); M. Bennett and G. Walsh, Proc. AMS 127 (1999).
- H. Darmon and A. Granville, Bull. LMS 27 (1995); F. Campana.
- Companion packages: OrbifoldFibrationsOfThreeProductSurfaces; EffectiveOrbifoldMordellAndNonSpecialSurfaces; PowerfulPolynomialValuesDecidabilityBoundary; ThreeProductSystemsStrata.
