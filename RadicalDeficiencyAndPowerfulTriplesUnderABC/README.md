# Radical deficiency, primorial Brocard and powerful triples under abc

Status: **each result carries its own hypothesis. Theorem 1, Theorem 4 and Theorem 5 assume effective abc. The explicit bound in Theorem 4 assumes Baker's explicit form of abc. Observation 2 involves no hypothesis. Theorem 3 is unconditional, and its polynomial-time clause assumes GRH. Informal, not independently audited.**

## Summary

The lacunarity law (DividingLinesOfComplexityUnderABC) says that under effective abc a Brocard-type family w_n + A = y^m is in P when the witness sequence (w_n) is lacunary. Lacunarity is not the real criterion. What matters is how far the radical of w_n falls below w_n. We make this exact as a radical-deficiency law, with a sharp threshold in the exponent m, and give the extreme case. The primorial p# is as lacunary as n!, but abc is literally silent on p# + A = y^m. Even so, for m = 2 the problem is decidable unconditionally, and in P under GRH, by a residue argument. We then apply effective and explicit abc to two further classical questions: three powerful numbers in arithmetic progression (which contains the Erdős–Mollin–Walsh problem) and Fermat–Catalan equations with coefficients.

## Results

| # | Problem | Unconditional status (known to us) | Under the named hypothesis | Hypothesis | Status |
|---|---|---|---|---|---|
| 1 | Radical-deficiency law: w_n + A = y^m, rad(w_n) ≤ C w_n^ρ | — | every solution with m ≥ m_0 has log y^m = O(log abs(A)) whenever ρ + 1/m_0 < 1; in P if (w_n) is lacunary and polynomial-time computable | effective abc | PROVED |
| 2 | Abc-silence for radical-saturated sequences (p#, lcm(1,…,n)) | — | every triple (w_n, A, w_n + A) has abc quality ≤ 1 + o(1), so no form of abc says anything about these equations through their own triple | none | PROVED (observation) |
| 3 | PRIMBROC_2: p# + A = y² | **decidable** (square A: never, for p ≥ 2; other A: p is below the least prime non-residue for A) | **P** | GRH (Bach's bound) | PROVED |
| 4 | CPOW3: are n − k, n, n + k all powerful for some n > k? (k = 1: Erdős–Mollin–Walsh) | computably enumerable; decidability open | **NP**; n ≤ K k^{6+O(ε)}, and n ≤ K k^{2+O(ε)} if gcd(n, k) = 1 | effective abc | PROVED |
| 4′ | Three consecutive powerful numbers | open (Erdős–Mollin–Walsh conjecture: none exist) | any such triple has n < exp(1.4·10⁹) | Baker's explicit abc | PROVED (finite but infeasible) |
| 5 | FC_coef: a x^p + b y^q = c z^r, x, y, z pairwise coprime with abs ≥ 2, 1/p + 1/q + 1/r < 1 | computably enumerable | **NP**; log H ≤ 82.1 (log K(1/84) + 2.02 log abs(abc)) | effective abc | PROVED |

## Theorem 1 (radical-deficiency law)

Let (w_n) be positive integers with rad(w_n) ≤ C·w_n^ρ for all n, where C and 0 ≤ ρ < 1 are computable, and let m_0 ≥ 2 satisfy ρ + 1/m_0 < 1. Assume abc(η, K) with η = 1 + ε and η(ρ + 1/m_0) < 1. Then every solution of w_n + A = y^m with m ≥ m_0, A ≠ 0 and w_n ≥ 2·abs(A) satisfies

  log Y ≤ (log K + η log C + (1 + η) log abs(A) + 1) / (1 − η(ρ + 1/m_0)),  Y = y^m.

*Proof.* Since w_n ≥ 2·abs(A), Y = w_n + A ≥ w_n/2 > 0. Let g = gcd(w_n, A). It divides Y, and g ≤ abs(A). The triple w_n/g + A/g = Y/g is coprime. Its radical is at most rad(w_n)·abs(A)·rad(y) ≤ C w_n^ρ abs(A) Y^{1/m}, and its maximum is at least Y/abs(A). So Y ≤ abs(A)·K(C (2Y)^ρ abs(A) Y^{1/m})^η, and the exponent of Y on the right is η(ρ + 1/m) ≤ η(ρ + 1/m_0) < 1. ∎

**Corollary (P).** If moreover log w_n ≥ c·n for some c > 0 (lacunary) and w_n is computable in time polynomial in log w_n, then under effective abc, {A : w_n + A = y^m for some n, some m ≥ m_0, some y} is in P. Indeed only O(log abs(A)) indices n remain, together with those with w_n < 2·abs(A), and for each the exponents m ≤ log₂ Y are tested by integer root extraction.

**The threshold.**
- n!, (2n)!!, n^n and superfactorials have ρ = 0 (log rad(n!) = θ(n) = O(n) = o(log n!)), so every m ≥ 2 is controlled. For n! this is the Brocard row of EffectiveABCPutsHyperbolicThreeTermFamiliesInNP.
- w_n = (p_n#)² has ρ = 1/2. Every m ≥ 3 is controlled, and m = 2 is not. That case is trivial anyway: y² − (p#)² = A factors, and y ± p# runs over divisor pairs of A.
- At ρ = 1 nothing is controlled (Observation 2).

## Observation 2 (abc is silent on radical-saturated sequences)

Let rad(w_n) ≥ w_n^{1 − o(1)}, which holds for w_n = p_n# (squarefree) and for lcm(1, …, n) (log lcm = ψ(n) ∼ θ(n) = log rad). For fixed A, the reduced triple from w_n + A = Y has radical ≥ rad(w_n/g) ≥ rad(w_n)/abs(A) and maximum ≤ w_n + abs(A). So its quality log max / log rad is at most 1 + o(1) as n → ∞. Hence for every ε > 0 and every K ≥ 1, abc(1 + ε, K) is automatically satisfied by all but finitely many of these triples, whether or not they are solutions. No form of abc, effective or explicit, excludes any large solution through this triple. (Abc could still act through auxiliary triples. We know of none for these families.)

So lacunarity of the witness set is not enough. The lacunarity law needs, in addition, radical deficiency of the witnesses.

## Theorem 3 (primorial Brocard with squares: decided without abc)

PRIMBROC_2 = {A : p# + A = y² for some prime p and integer y}.

(a) If A is a perfect square, there is no solution with p ≥ 2. Indeed p# ≡ 2 mod 4, while a difference of two squares is never ≡ 2 mod 4.

(b) If A is not a perfect square, the Kronecker character χ_A(q) = (A/q), on primes q not dividing 4A, is nontrivial. Let q_A be the least such prime with χ_A(q_A) = −1. Every solution has p < q_A. If q_A ≤ p, then q_A divides p#, so y² ≡ A ≢ 0 mod q_A, which makes A a residue. Contradiction.

(c) Unconditionally q_A exists, so PRIMBROC_2 is decidable. The known unconditional bounds on q_A (Burgess-type) are a power of abs(A), so they are exponential in the bit length. Under GRH, Bach's bound gives q_A ≤ 2(log 4·abs(A))². Then only primes p ≤ 2 log²(4·abs(A)) need testing, p# has O(log² abs(A)) bits, and PRIMBROC_2 ∈ P.

So the family on which abc is silent is, for squares, completely decided by the residue method that Dąbrowski used for n! + A = y². In this family the residue method carries everything and abc nothing. For n! + a² = y² it is the reverse: the residue method is vacuous because a² is a residue everywhere, and abc carries everything. For p# + A = y^m with m ≥ 3 we know no decision procedure. The residue method needs primes q ≡ 1 mod m below p, and abc is silent.

## Theorem 4 (three powerful numbers in arithmetic progression)

CPOW3 = {k ≥ 1 : n − k, n, n + k are all powerful for some n > k}. Under effective abc, CPOW3 ∈ NP, and every such n satisfies

  log n ≤ 2(log K + (3 + ε) log k)/(1 − 3ε)  (0 < ε < 1/3),

that is n ≤ K′ k^{6+O(ε)}, and n ≤ K′ k^{2+O(ε)} when gcd(n, k) = 1.

*Proof.* Use k² + (n² − k²) = n². Let g = gcd(n, k)², which is at most k². The reduced triple has radical at most rad(k)·rad(n − k)·rad(n + k)·rad(n) ≤ k·n^{3/2}, since rad(m) ≤ √m for powerful m and (n − k)(n + k) < n². Its maximum is n²/g. So n² ≤ g K (k n^{3/2})^{1+ε} ≤ K k^{3+ε} n^{3(1+ε)/2}. If gcd(n, k) = 1 then g = 1, which gives the second bound. The certificate is n with the prime factorisations of n − k, n, n + k (Pratt-certified), of polynomial size. ∎

That abc implies finiteness of consecutive powerful triples is classical. The complexity reading and the dependence on k are what we add. Since rad of a powerful number is at most its square root, the triple has quality near 4/3, far above 1.

**4′ (explicit).** For k = 1 the triple (n² − 1) + 1 = n² is coprime, with radical N < n^{3/2}. Use the two consequences of Baker's explicit abc derived in ExplicitABCCertificateBounds: c < 1.2 N² always, and c < 1.2 N^{1+ε(N)} with ε(N) = 1.3841(0.675 + log log log N)/log log N. The function ε(N) decreases for log log N > e^{0.325}, and ε(N) ≤ 0.246 once log log N ≥ 21. If log log N ≥ 21, then n² < 1.2 N^{1.246} < 1.2 n^{1.87}, which forces n < 5, a contradiction. So N < exp(e^{21}), and n² < 1.2 N² gives log n < e^{21} + 0.1 < 1.4·10⁹. This bound is explicit but far beyond any search. It turns the Erdős–Mollin–Walsh conjecture into a finite check under explicit abc.

## Theorem 5 (Fermat–Catalan with coefficients in NP)

FC_coef = {(a, b, c) : a x^p + b y^q = c z^r for some pairwise coprime x, y, z with abs(x), abs(y), abs(z) ≥ 2 and exponents p, q, r ≥ 2 with 1/p + 1/q + 1/r < 1}.

Under effective abc, FC_coef ∈ NP.

*Proof.* Let H be the largest of the three terms and g the gcd of the three terms. For a prime ℓ, at most one of x, y, z is divisible by ℓ, so two of the terms have ℓ-adic valuation equal to that of their coefficient. Hence v_ℓ(g) ≤ v_ℓ(abc), and g ≤ abs(abc). The reduced triple has radical ≤ abs(abc)·abs(xyz) ≤ abs(abc)·H^σ, with σ = 1/p + 1/q + 1/r ≤ 41/42. abc(1 + ε, K) gives H ≤ abs(abc)·K·(abs(abc) H^σ)^{1+ε}. With ε = 1/84, 1 − (85/84)(41/42) = 43/3528, so log H ≤ (3528/43)(log K + (2 + 1/84) log abs(abc)) ≤ 82.1(log K(1/84) + 2.02 log abs(abc)). Since abs(x), abs(y), abs(z) ≥ 2, the exponents are at most log₂ H. ∎

The finiteness for each fixed signature (Darmon–Granville) and the uniform bound over all hyperbolic signatures (ThreeTermPowerRelationsUnderAbc in this repository) are prior. The class NP is the reading added here. Without coprimality the language is trivial (2^t + 2^t = 2^{t+1}), and the coprimality is what bounds g.

## What is still missing

- **Lower bounds.** None of CPOW3, FC_coef, PPD, MORD, ELLCOND, SUNIT or THUE_d is known to be NP-hard, with or without abc. We found no reduction. The one-integer-input languages are not sparse. For MORD and PPD the values y² − x³ alone give ≫ X^{5/6} members up to X. So Mahaney-type collapse arguments do not apply, and density gives no evidence either way.
- **coNP.** None of the rows has a non-existence certificate under abc. By contrast, the density route (IneffectiveABCDecidesSquarefreeValues) does reach coNP.

## Open questions

1. Is p# + A = y^m decidable for m ≥ 3? Is lcm(1, …, n) + A = y² decidable? (Its 2-adic valuation grows, so the mod 4 argument fails.)
2. Can the exponent 6 in Theorem 4 be lowered to 2 without the coprimality condition?
3. Is CPOW3 NP-hard under effective abc, or in coNP?
4. Is there a sequence with 0 < ρ < 1 and a natural Brocard-type question at the threshold m = 1/(1 − ρ)?

## Credits

The abc conjecture: D. Masser and J. Oesterlé; explicit form: A. Baker. Brocard's problem: H. Brocard, S. Ramanujan; abc and Brocard: M. Overholt; the residue method for n! + A = y²: A. Dąbrowski. Powerful numbers: P. Erdős, R. Mollin and P. Walsh, S. Golomb. Least quadratic non-residue: D. Burgess; under GRH: E. Bach. Fermat–Catalan equations: H. Darmon and A. Granville; F. Beukers. Pratt certificates: V. Pratt. Sparse NP-hard sets: S. Mahaney. Companion packages in this repository: DividingLinesOfComplexityUnderABC, EffectiveABCPutsHyperbolicThreeTermFamiliesInNP, ExplicitABCCertificateBounds, ThreeTermPowerRelationsUnderAbc.
