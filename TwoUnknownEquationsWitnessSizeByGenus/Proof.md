# Equations in two unknowns: witness size by genus

Written proof, not independently audited.

## 0. Question and answers

For G ∈ Z[x, y], how long must the shortest integer (or rational) zero be, measured against the input length, and what does that say about the complexity of "G has an integer zero"? A natural guess is that announced effective Mordell-type bounds make every solvable two-unknown equation have a solution of polynomial bit length, putting two-unknown H10(Z) in NP with the plain witness. That guess is false, and the failure is located exactly at genus 0.

**Theorem 1 (PROVED, unconditional).** For infinitely many primes p there is an integer r such that the two-unknown equation

 x² − 2(pz + r)² = 1  (unknowns x, z)

has an integer solution, and every integer solution has |x| ≥ exp(c√p / log p) for an absolute c > 0. The input has O(log p) bits, so the shortest solution has bit length exponential in the input length.

**Theorem 2 (PROVED from the announced MordellPlaneCurves statement).** Let G ∈ Z[x, y] have total degree ≤ δ and coefficients of absolute value ≤ e^η. Suppose every absolutely irreducible factor of G that is defined over Q has geometric genus ≥ 2. Then every rational zero (x_0, y_0) of G has

 h(x_0), h(y_0) ≤ (15δ)^{2·10^9}(1 + η + O(δ)) + (15δ)^{4·10^16} + O(δ(η + log δ)),

a polynomial in δ and η. Consequently, with G given densely (all coefficients of degree ≤ δ listed, so the input length is at least δ and η), the promise problems "G has a rational zero" and "G has an integer zero" under this genus promise are in NP, with the zero itself as witness. The same holds over any fixed number field K.

**Proposition 3 (PROVED, unconditional).** The density of the encoding matters. For each N ≥ 2, the genus-(N − 1) curve y² = x^{2N} + 2x − 4, whose sparse encoding has O(log N) bits, has exactly two integer points, (2, ±2^N), of bit length N.

**Known results restated (with sources).**
- (MA) Over N, two unknowns, degree 2: "∃ x, y ∈ N with αx² + βy = γ" is NP-complete under deterministic reductions (Manders–Adleman 1978).
- (L) Over Z, two unknowns, degree 2: binary quadratic Diophantine equations are in NP (Lagarias 1979, succinct certificates; the least solution need not be written down).
- (LV) Over Z, two unknowns, degree 2: NP-hard under Las Vegas reductions, unconditionally, through the split family (bv + 2)w = a (package PellTypeConicFamiliesAreNPHard, Proposition 2, via Gallagher's theorem); the Pell-type family x² − by² = a is NP-hard under Las Vegas reductions from the announced ExtendedRiemannHypothesis (same package). So two-unknown H10(Z) is NP-hard under Las Vegas reductions.
- (G1) Fixed-shape Weierstrass families y² = f_a(x), f_a cubic or quartic: integral points have bit length O(1 + log height of a), from the announced EffectiveMordell (package GenusOneFibresHaveShortIntegralPoints).
- (H) Rational points on conics ax² + by² = cz²: a solution exists iff Legendre's local conditions hold, and then one exists with |x| ≤ √|bc|, etc. (Holzer's theorem); so the problem is in NP ∩ coNP (the coNP certificate is a factorisation exhibiting a failing local condition).

**Corollary 4 (table).** Shortest solutions of solvable equations, measured against the input length:

| curve type (two unknowns) | over Z | over N | over Q |
|---|---|---|---|
| genus 0, one point at infinity (A¹-type) | polynomial (fixed shape; earlier package) | not treated | conics: polynomial (Holzer) |
| genus 0, two points at infinity (Pell type) | exponential, unconditionally (Thm 1); NP via succinct certificates in degree 2 (L) | NP-complete in degree 2 (MA) | conics: polynomial (Holzer) |
| genus 1 | fixed-shape Weierstrass: polynomial from announced EffectiveMordell (G1); unbounded degree: OPEN | same | OPEN (Mordell–Weil generators can be large; no unconditional statement either way) |
| genus ≥ 2, dense input | polynomial from announced MordellPlaneCurves (Thm 2) | same | same |
| genus ≥ 2, sparse input | exponential (Prop 3) | same | same |

Complexity: two-unknown H10(Z) is NP-hard under Las Vegas reductions already in degree 2 (LV) and in NP in degree 2 (L); the genus ≥ 2 stratum is in NP (dense, from announced). Membership of all of two-unknown H10(Z) (dense, unbounded degree) in NP is OPEN: it needs succinct certificates for Pell-type genus-0 curves of every degree and polynomial bounds for genus 1 in unbounded degree. NP-hardness of the genus ≥ 2 stratum is OPEN, and so is deterministic NP-hardness of two-unknown H10(Z).

## 1. Proof of Theorem 1

Let ε = 3 + 2√2, the fundamental unit of Z[√2], of norm +1. The integer solutions of x² − 2y² = 1 are x + y√2 = ±ε^k, k ∈ Z. Write y_k for the coefficient of √2 in ε^k; y_{−k} = −y_k, and y_k ≥ ε^k/(2√2) − 1 for k ≥ 1, increasing. So the y-values of solutions are ±y_k (k ≥ 0), and |x| ≥ |y| for every solution.

Solutions (x, z) of x² − 2(pz + r)² = 1 correspond to solutions (x, y) with y ≡ r (mod p).

**Step 1: many distinct residues.** Let p be an odd prime and N_p the order of ε in (Z[√2]/pZ[√2])^×. In R := Z[√2]/p, ε̄ = ε^{−1}. Since ε^k − ε^{−k} = 2√2·y_k, y_j ≡ y_k (mod p) implies ε^j − ε^{−j} = ε^k − ε^{−k} in R. R is a field or F_p × F_p. In each factor field F of R, ε^j − ε^{−j} = ε^k − ε^{−k} has at most 2 solutions for ε^j ∈ F (a quadratic equation in u = ε^j: u² − tu − 1 = 0). Since ε^j determines j mod N_p and R has at most two factors, each residue value is taken by at most 4 indices j ∈ [0, N_p). Hence {y_k mod p : 0 ≤ k < N_p} has at least N_p/4 elements.

**Step 2: primes with large order.** If ord_p(ε) ≤ M, then p divides N(ε^k − 1) for some 1 ≤ k ≤ M (ε^k ≡ 1 mod p in Z[√2] implies p | ε^k − 1, hence p | N(ε^k − 1)), and N(ε^k − 1) = (ε^k − 1)(ε^{−k} − 1) = 2 − ε^k − ε^{−k} ≠ 0 has absolute value ≤ ε^k + 1. The number of distinct primes dividing Π_{k ≤ M} N(ε^k − 1) is at most log_2 Π(ε^k + 1) ≤ Σ_{k≤M}(k log_2 ε + 1) ≤ 2M² for M ≥ 4 (log_2 ε < 2.55). Take M = ⌊√X/(2 log X)⌋: at most X/(2 log² X) primes p ≤ X have order ≤ M, fewer than the number of odd primes ≤ X for large X. So for every large X there is a prime p ≤ X with N_p > √X/(2 log X) ≥ √p/(2 log p). This gives infinitely many such p.

**Step 3: choosing r.** For such p let T = ⌊N_p/9⌋. The set V_T = {±y_k mod p : 0 ≤ k < T} has at most 2T < N_p/4 elements, so some residue r ∈ {y_k mod p : 0 ≤ k < N_p} is not in V_T. Then r is attained (so the equation is solvable) and every solution has y = ±y_k with ±y_k ≡ r, forcing k ≥ T. So |x| ≥ |y| ≥ y_T ≥ ε^T/(2√2) − 1 ≥ exp(c√p/log p). ∎

*Remark.* The input size is O(log p) and the equation is a smooth affine conic with two real points at infinity: genus 0, Pell type. The phenomenon is the Pell unit: integral points form an orbit of an infinite cyclic group, and congruence conditions (here y ≡ r mod p) can push the first admissible orbit element exponentially far. For genus ≥ 1 no infinite group acts on the integral points, and Theorem 2 shows the length is polynomial from genus 2 on.

## 2. Proof of Theorem 2

**The announced statement used (MordellPlaneCurves, ExplicitBounds.CurveHeights.mordell_height_max_le; announced December 2026, full proof not yet public).** For a number field K of degree d, a polynomial G ∈ K[x, y] of total degree ≤ δ such that G is irreducible over Q̄ and its function field has genus ≥ 2 (the statement's HasLargeHeight), with all coefficients of absolute logarithmic height ≤ η, every K-point (x, y) of G = 0 satisfies

 max(h(x), h(y)) ≤ (15δd)^{2·10^9 d}(1 + η + log|d_K|) + (15δd)^{4·10^16 d}.

For K = Q: d = 1, d_K = 1.

*Factors.* Let G = Π G_j be the factorisation over Q. Coefficients of the G_j have logarithmic height ≤ η + O(δ) (Gelfond's/Mignotte's factor bound; the degree of G_j is ≤ δ). A rational zero of G lies on some G_j = 0.
- If G_j is absolutely irreducible, it has genus ≥ 2 by hypothesis, and the announced bound applies with η' = η + O(δ). (Its absolute log heights of integer coefficients are their log absolute values; normalising by a nonzero coefficient changes heights by at most η'.)
- If G_j is irreducible over Q but not over Q̄, its rational points are singular points of G_j = 0 (a rational point on one geometric component lies on all its Galois conjugates). These are common zeros of G_j, ∂G_j/∂x, ∂G_j/∂y, finitely many, and their coordinates are rational roots of resultants of degree ≤ δ² with coefficients of logarithmic height O(δ(η + log δ)); so their heights are O(δ(η + log δ)).

Both bounds are polynomial in (δ, η). For integer zeros, h(x_0) = log max(1, |x_0|). The NP algorithm guesses (x_0, y_0) with numerators and denominators of polynomially many bits and evaluates G. Over a fixed number field K the same argument applies with d fixed. ∎

*What the promise costs.* We did not check whether "every Q-defined absolutely irreducible factor has genus ≥ 2" can be decided in polynomial time (absolute factorisation is polynomial-time by Kaltofen's algorithm; the geometric genus of a plane curve is computable, but we did not verify a polynomial bound). As a promise problem the statement is exact.

*The constants.* The bound is polynomial in δ of degree 4·10^16 and linear in η. With δ in binary (sparse input) it is exponential, and Proposition 3 shows that this cannot be avoided. Over number fields of varying degree d, the factor (15δd)^{2·10^9 d} is exponential in d, so the NP statement is for fixed K only.

## 3. Proof of Proposition 3

f(x) = x^{2N} + 2x − 4 is Eisenstein at 2, hence irreducible, hence squarefree; y² = f(x) is a hyperelliptic curve of genus N − 1. Integral points: f(2) = 4^N, giving (2, ±2^N). f(0) = −4, f(1) = −1, f(−1) = −5 are not squares. For |x| ≥ 2, x ≠ 2: f(x) − x^{2N} = 2x − 4 ≠ 0 and |2x − 4| ≤ 2|x| + 4 < 2|x|^N − 1, so (|x|^N − 1)² < f(x) < (|x|^N + 1)² and f(x) ≠ (x^N)²; hence f(x) is not a square. The encoding "y² − x^{2N} − 2x + 4" with N in binary has O(log N) bits, while 2^N has N + 1 bits. ∎

## 4. Self-check (adversarial)

- *Theorem 1, Step 1.* The argument counts pre-images of a residue under k ↦ y_k mod p within one period [0, N_p); the quadratic u² − tu − 1 = 0 in each residue field has ≤ 2 roots, and R = Z[√2]/p has ≤ 2 factor fields. Each root u determines at most one k ∈ [0, N_p) only if u is the image of ε^k in that factor; in the split case the pair (image in F_1, image in F_2) determines k, and there are ≤ 2 × 2 pairs. So ≤ 4 pre-images: correct.
- *Theorem 1, Step 2.* p | N(ε^k − 1) is necessary for ε^k ≡ 1 (mod p); counting primes dividing a product of integers bounded by ε^k + 1 is crude but sufficient.
- *Signs.* Solutions with x negative or y negative are counted through ±y_k; T is chosen against the doubled set V_T.
- *Theorem 2 hypotheses.* The announced statement requires geometric irreducibility and genus ≥ 2 of the function field; non-absolutely-irreducible Q-factors are handled separately. Q-factors of genus 0 or 1 are excluded by the promise; Theorem 1 shows that genus 0 really must be excluded.
- **Weakest step:** the reading of the announced statement (that HasLargeHeight means geometric irreducibility plus function-field genus ≥ 2, which is how its Lean definition reads), and the factor height bound used to pass from G to its factors. Theorem 1 and Proposition 3 are elementary and unconditional.

## 5. Open questions

1. Is the genus ≥ 2 stratum (dense input) NP-hard? All known hardness mechanisms for curve families use an infinite group acting on the integral points (units, class groups of orders, divisor arenas), which genus ≥ 2 lacks; but the degree is now part of the input.
2. Is two-unknown H10(Z) (dense input, any genus) in NP? Missing: succinct certificates for Pell-type genus-0 curves of high degree, and polynomial bounds for genus 1 when the degree grows (the covering argument passes to number fields whose degree grows with δ, and the announced constant is exponential in that degree).
3. Deterministic NP-hardness over Z in two unknowns (over N it is classical).

## References

- K. Manders, L. Adleman, NP-complete decision problems for binary quadratics, JCSS 16 (1978).
- J. C. Lagarias, Succinct certificates for the solvability of binary quadratic Diophantine equations, FOCS 1979; arXiv math/0611209.
- L. Holzer, Minimal solutions of Diophantine equations, Canad. J. Math. 2 (1950).
- P. X. Gallagher, Primes in progressions to prime-power modulus, Invent. Math. 16 (1972).
- A. O. Gelfond; M. Mignotte (bounds for factors of integer polynomials).
- E. Kaltofen, Fast parallel absolute irreducibility testing, J. Symbolic Comput. 1 (1985).
- Announced MordellPlaneCurves, EffectiveMordell, ExtendedRiemannHypothesis: L. Alpöge, announced December 2026, full proof not yet public.
- Repository packages: PellTypeConicFamiliesAreNPHard, GenusOneFibresHaveShortIntegralPoints, RationalCurveFibresOneVersusTwoPointsAtInfinity.
