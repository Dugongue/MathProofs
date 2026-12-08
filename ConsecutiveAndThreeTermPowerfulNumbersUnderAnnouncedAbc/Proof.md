# Consecutive and three-term m-full numbers under the announced abc: explicit bounds and the exact boundary

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

## 0. The input

AbcInequalityRationals.lean asserts, for every n ∈ N, `NaturalInequalityAt (1/(n+1)) (tower 3 (12n+90))`. Here tower 3 x = 2^2^2^x, and the predicate says:

> for all a, b, c ∈ N with a, b > 0, gcd(a, b) = 1 and a + b = c: c ≤ K_n · rad(abc)^{1+ε_n}, where ε_n = 1/(n+1) and K_n = tower(3, 12n + 90).

The inequality is over N, for coprime a, b, with an explicit constant for each ε of the form 1/(n+1). Nothing else is used.

Notation and two facts:
- An integer x ≠ 0 is m-full if p | x implies p^m | x.
- If |x| is m-full then rad(x) ≤ |x|^{1/m}.
- For exponents m_i ≥ 2 put σ := 1/m₁ + 1/m₂ and τ := 1/m₁ + 1/m₂ + 1/m₃.

**Lemma 0 (choice of n).** If ρ < 1 and n + 1 > ρ/(1 − ρ), then ρ(1 + ε_n) < 1, and η := 1 − ρ(1 + ε_n) > 0.

## 1. Differences of m-full numbers with a fixed gap

**Theorem 1.** Fix k ∈ Z ∖ {0} and m₁, m₂ ≥ 2. Consider the solutions of x − y = k with x m₁-full and y m₂-full (x, y ≠ 0).
- (a) CONDITIONAL on AbcInequalityRationals.lean. If σ < 1, every solution has

  max(|x|, |y|) ≤ (K_n |k|^{2+ε_n})^{1/η}, with n as in Lemma 0 for ρ = σ.

  Hence the solutions are finite and computable.
- (b) KNOWN (McDaniel 1982; Mollin–Walsh 1986). If σ = 1, i.e. (m₁, m₂) = (2, 2), there are infinitely many solutions for every k.

So **the set is infinite iff (m₁, m₂) = (2, 2)**. This holds unconditionally on the infinite side and conditionally on the finite side. Qualitatively, "abc ⇒ finite" is a KNOWN-IMPLICATION; the explicit bound is new.

*Proof of (a).*
1. **Opposite signs.** Then |x| + |y| = |k|, and both are bounded by |k|.
2. **Same sign.** Replace (x, y, k) by (−x, −y, −k) if necessary, so that x, y > 0. Swapping the two roles leaves σ unchanged, so we may also assume x > y and k > 0.
3. **Apply abc.** Let g := gcd(x, y) = gcd(y, k), so g | k. Apply the inequality to a = y/g, b = k/g, c = x/g:

   x/g ≤ K_n (rad(x) rad(y) rad(k))^{1+ε} ≤ K_n (x^{1/m₁} y^{1/m₂} k)^{1+ε} < K_n k^{1+ε} x^{σ(1+ε)}.

4. **Conclude.** So x^{η} < g K_n k^{1+ε} ≤ K_n k^{2+ε}. □

Explicit cases:

| (m₁, m₂) | n | ε | η | bound for k = ±1 (consecutive) |
|---|---|---|---|---|
| (2, 3) | 5 | 1/6 | 1/36 | tower(3, 150)^36 |
| (3, 3) | 2 | 1/3 | 1/9 | tower(3, 114)^9 |
| (2, m), m ≥ 3 | least n with n + 1 > (m + 2)/(m − 2) | 1/(n+1) | 1 − σ(1 + ε) | K_n^{1/η} |

For instance: "n is cube-full and n + 1 is powerful, or the reverse" has every solution below tower(3, 150)^36.

## 2. Three consecutive powerful numbers (Erdős–Mollin–Walsh)

**Theorem 2.** CONDITIONAL on AbcInequalityRationals.lean. If n ≥ 2, n is powerful and n² − 1 is powerful, then n < tower(3, 126)^8. In particular, if n − 1, n, n + 1 are all powerful, then n < tower(3, 126)^8. So the Erdős–Mollin–Walsh conjecture (no three consecutive powerful numbers) is equivalent to a finite check, conditionally.

*Proof.*
1. 1 + (n² − 1) = n² is a coprime sum.
2. rad(n²(n² − 1)) ≤ rad(n)·rad(n² − 1) ≤ n^{1/2}(n² − 1)^{1/2} < n^{3/2}.
3. With n_abc = 3 (ε = 1/4, K = tower(3, 126)): n² ≤ K n^{(3/2)(5/4)} = K n^{15/8}, so n ≤ K^8.
4. For n_abc ≤ 2 the exponent 2 − (3/2)(1 + ε) is ≤ 0. Larger n_abc enlarges K by a tower, so n_abc = 3 is optimal. □

**Exactness.** Each of the two hypotheses alone is satisfied infinitely often:
- n powerful: trivially;
- n² − 1 powerful: F = t² − 1 is Euclidean of type (2, 2), with infinitely many solutions, e.g. all odd t with (t² − 1)/8 powerful along a Pell orbit; see PowerfulValuesOfQuadraticsAndPellSeeds, Theorem 2, which applies to t² − 1.

Together they give the general-type orbifold (P¹; ∞, ½[0], ½[1], ½[−1]) with Σ = 3/2 > 1.

## 3. Coprime a + b = c with a, b, c m-full: one uniform bound for all hyperbolic types

**Theorem 3.** Let m₁, m₂, m₃ ≥ 2 and consider coprime nonzero integers with a + b = c, |a| m₁-full, |b| m₂-full, |c| m₃-full.
- (a) CONDITIONAL on AbcInequalityRationals.lean. If τ < 1 (the hyperbolic case), then max(|a|, |b|, |c|) ≤ tower(3, 582)^1764. The bound is uniform over all hyperbolic (m₁, m₂, m₃).
- (b) Euclidean case τ = 1, types (3, 3, 3), (2, 4, 4), (2, 3, 6):
  - (3, 3, 3) has infinitely many solutions (KNOWN: Nitaj 1995; Cohn 1998, also with none of a, b, c a cube).
  - For (2, 4, 4) and (2, 3, 6), Cohn's method gives infinitely many solutions from any seed a₀ + b₀ = c₀ whose genus-one curve a₀X^{m₁} + b₀Y^{m₂} = c₀Z^{m₃} has positive rank (subject to his coprimality argument). Not checked here.
- (c) Spherical case τ > 1, types (2, 2, k), (2, 3, 3), (2, 3, 4), (2, 3, 5): infinitely many solutions already among perfect powers (KNOWN: Pythagorean-type parametrisations; Beukers 1998 for the primitive spherical generalized Fermat equations).

*Proof of (a).*
1. Move signs so that the identity reads A + B = C with A, B, C > 0 coprime; the multiset of exponents is unchanged.
2. rad(ABC) ≤ C^{1/m₁+1/m₂+1/m₃} = C^τ.
3. The largest τ < 1 is 1/2 + 1/3 + 1/7 = 41/42.
4. With n = 41 (ε = 1/42): τ(1 + ε) ≤ (41·43)/42² = 1763/1764.
5. So C ≤ K₄₁ C^{1763/1764}, i.e. C ≤ K₄₁^1764 with K₄₁ = tower(3, 12·41 + 90) = tower(3, 582). □

*Corollary (Fermat–Catalan, explicit).* CONDITIONAL. Coprime x^p + y^q = z^r with 1/p + 1/q + 1/r < 1 have |z^r| ≤ tower(3, 582)^1764. Hence, when |x|, |y|, |z| ≥ 2, the exponents satisfy p, q, r ≤ log₂ tower(3, 582)^1764. The qualitative statement (abc ⇒ Fermat–Catalan) is a KNOWN-IMPLICATION. Variable-exponent consequences are treated separately in the exponential-equation packages of this crossover; this corollary is only the uniform value bound.

## 4. m-full values of binary forms: the projective map

Let G(u, v) ∈ Z[u, v] be a binary form with distinct roots θ_i of multiplicities e_i. Ask for coprime (u, v) with G(u, v) m-full. Outside finitely many primes these are the Campana points of (P¹, Σ(1 − 1/μ_i)[θ_i]) with μ_i = ⌈m/e_i⌉ (as in PowerfulPolynomialValuesDecidabilityBoundary, §1, with ∞ no longer integral).

| Σ(1 − 1/μ_i) | types | status |
|---|---|---|
| > 2 (hyperbolic) | e.g. squarefree G of degree ≥ 5 with m = 2; degree ≥ 4 with m = 3; degree ≥ 3 with m ≥ 4 | finite and computable, CONDITIONAL on AbcInequalityFields.lean through effective Orbifold Mordell (EffectiveOrbifoldMordellAndNonSpecialSurfaces); qualitatively KNOWN-IMPLICATION (Elkies; Langevin) |
| = 2 (Euclidean) | (2, 2, 2, 2): quartic squarefull values; (3, 3, 3): cubic cube-full values; (2, 4, 4); (2, 3, 6) | Campana points are points of twists of one elliptic curve with a divisibility condition; existence is tied to ranks in twist families. G = uv(u + v) with m = 3 is Theorem 3(b), infinite. OPEN in general |
| < 2 (spherical) | quadratic forms (all m); cubic forms with m = 2 | quadratic forms: Campana points exist and satisfy weak approximation (Mitankin–Nakahara–Streeter, Thm 1.3(i), case n = 0); cubic squarefull: infinite, Hasse principle not checked |

The affine problem of the companion packages is the case where ∞ is a point of weight 1. The thresholds Σ > 1 (affine) and Σ > 2 (projective) are the same condition. The Euclidean residues are:
- affine: (∞; 2, 2), powerful values of quadratics;
- projective: the four types above.

## 5. Reverse direction and consistency

- Every known infinite family sits at τ ≥ 1 (resp. σ = 1):
  - Pell pairs of consecutive powerful numbers (8, 9), (288, 289), …;
  - McDaniel's differences;
  - Nitaj–Cohn cube-full triples;
  - Beukers' spherical families.
- At τ = 1 the inequality C ≤ K C^{τ(1+ε)} is vacuous for every ε > 0, so the announced statement is consistent with all of them.
- No announced constant is contradicted by a known example. The largest known abc quality is about 1.63, and at ε = 1/(n+1) the constants K_n are towers.
- The bounds are far beyond computation. "Decidable" here means a finite search in principle; Theorem 2 reduces the Erdős–Mollin–Walsh conjecture to a bounded finite check, not a practical one.

## 6. Self-check

- *Coprimality.* The Lean statement needs gcd(a, b) = 1. In Theorem 1 we divide by g = gcd(x, y), which divides k, and pay one factor g ≤ |k|. In Theorems 2 and 3 coprimality is given or automatic (gcd(1, n² − 1) = 1).
- *Radical of a quotient.* rad(x/g) ≤ rad(x), used in Theorem 1.
- *Signs.* Handled by moving terms. The Lean statement is over N, so all three terms must be positive.
- *Choice of ε.* Only ε of the form 1/(n+1) are available. Lemma 0 picks the least admissible n.
- *Weakest step.* Section 4, hyperbolic row: effectivity there goes through a Belyi map whose constants are not written out in the companion package. Theorems 1–3 use only the rational abc and are fully explicit.

## References

- L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityRationals.lean, AbcInequalityFields.lean).
- P. Erdős; R. A. Mollin, P. G. Walsh, *On powerful numbers*, Int. J. Math. Math. Sci. 9 (1986).
- W. L. McDaniel, *Representations of every integer as the difference of powerful numbers*, Fibonacci Quart. 20 (1982).
- A. Nitaj, *On a conjecture of Erdős on 3-powerful numbers*, Bull. London Math. Soc. 27 (1995).
- J. H. E. Cohn, *A conjecture of Erdős on 3-powerful numbers*, Math. Comp. 67 (1998).
- F. Beukers, *The Diophantine equation Ax^p + By^q = Cz^r*, Duke Math. J. 91 (1998).
- N. Elkies (abc ⇒ Mordell); M. Langevin (abc and radicals of binary forms).
- V. Mitankin, M. Nakahara, S. Streeter, arXiv:2209.15582.
- Companion packages: PowerfulValuesOfQuadraticsAndPellSeeds; PowerfulPolynomialValuesDecidabilityBoundary; EffectiveOrbifoldMordellAndNonSpecialSurfaces.
