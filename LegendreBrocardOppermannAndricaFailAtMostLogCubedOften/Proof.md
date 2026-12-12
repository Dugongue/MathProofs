# Proof

Notation: p_n is the n-th prime, d_n = p_{n+1} − p_n, θ(x) = Σ_{p ≤ x} log p, ψ(x) = Σ_{p^k ≤ x} log p. Constants C, C₁, C₂, … are absolute and positive; X₀ denotes a sufficiently large absolute constant, possibly changing from line to line. All logarithms are natural except log₂.

## 0. Inputs

**(I1) Riemann hypothesis.** Alpöge et al. (Dec 2026), ExtendedRiemannHypothesis, states: for every number field F there is an entire Z with Z(s) = (s − 1)ζ_F(s) for Re s > 1 and every zero of Z with Re s > 0 on Re s = 1/2. For F = ℚ, Z is the analytic continuation of (s − 1)ζ(s) (identity theorem), so every nontrivial zero of ζ has real part 1/2. This is RH.

The following are classical theorems proved under RH; with (I1) they are unconditional theorems.

**(I2) Mean square in short intervals (Selberg 1943; in this form Saffari–Vaughan 1977).** There is C₁ such that for X ≥ 2 and 1/X ≤ δ ≤ 1,

  ∫_1^X |ψ(x + δx) − ψ(x) − δx|² dx ≤ C₁ δ X² log²(2/δ).

**(I3) Cramér's gap bound.** d_n ≤ C₂ √p_n log p_n for all n (explicitly, Carneiro–Milinovich–Soundararajan 2019: for x ≥ 4 there is a prime in (x − (22/25)√x log x, x]).

**(I4) Schoenfeld 1976.** |ψ(x) − x| < (1/(8π)) √x log² x for x ≥ 73.2.

**(I5) Rosser–Schoenfeld 1962 (unconditional).** 0 ≤ ψ(x) − θ(x) < 1.42620 √x for x > 0.

## 1. Long prime gaps are rare

**Lemma 1.** There are X₀ and C₃ such that for X ≥ X₀ and √X/4 ≤ H ≤ X^{2/3},

  S(X, H) := Σ_{X < p_n ≤ 2X, d_n ≥ H} d_n ≤ C₃ X log²(16X) / H.

*Proof.* Put δ = H/(8X). Fix n with X < p_n ≤ 2X and d_n ≥ H, and let J_n = [p_n, p_n + d_n/2]. By (I3), p_n + d_n ≤ 2X + C₂√(2X) log(2X) ≤ 3X for X ≥ X₀, so J_n ⊂ [X, 3X]. For x ∈ J_n put y = δx; then H/8 ≤ y ≤ 3H/8 < d_n/2, so (x, x + y] ⊂ (p_n, p_{n+1}) contains no prime. Hence ψ(x + y) − ψ(x) is the contribution of prime powers m^k, k ≥ 2, in (x, x + y]. Since x ≥ X and y ≤ X^{2/3}, the interval contains at most y/(2√X) + 1 squares, at most y/(3X^{2/3}) + 1 ≤ 2 cubes, at most 2 k-th powers for each k ≥ 3, and none with k > log₂(3X + 1). Each contributes at most log(4X). Therefore

  0 ≤ ψ(x + y) − ψ(x) ≤ log(4X) · (3H/(16√X) + 1 + 2 log₂(4X)).

For X ≥ X₀ and H ≥ √X/4 this is at most H/16 ≤ y/2, because log(4X)/√X → 0 and log(4X) log₂(4X) = o(√X). So |ψ(x + δx) − ψ(x) − δx| ≥ y/2 ≥ H/16 on J_n. The J_n for distinct n are disjoint (they lie in distinct prime gaps). Applying (I2) with X replaced by 3X (note 1/(3X) ≤ δ ≤ 1):

  (H²/256) Σ_n d_n/2 ≤ ∫_1^{3X} |ψ(x + δx) − ψ(x) − δx|² dx ≤ C₁ (H/(8X)) (3X)² log²(16X/H) ≤ (9C₁/8) H X log²(16X).

Hence S(X, H) ≤ 576 C₁ X log²(16X)/H. ∎

**Corollary 2.** For X ≥ X₀ and 1/4 ≤ c ≤ 2,

  Σ_{X < p_m ≤ 2X, d_m ≥ c√X} d_m/√X ≤ 4C₃ log²(16X).

*Proof.* Lemma 1 with H = c√X, divided by √X. ∎

**Lemma 3 (counting points of a spaced set in a gap).** If a set A ⊂ (X/2, 8X) has consecutive elements at distance ≥ √X/2 (for instance squares of integers ≥ √X/2, or squares of primes ≥ √X/2), then any interval of length d ≥ √X/4 contains at most 2d/(√X/2) + 1 ≤ 8d/√X elements of A. ∎

## 2. Theorem A

Fix N ≥ 3. In each case we attach to every failing index (with the index large) a prime gap (p_m, p_{m+1}) with p_m in a dyadic block (X, 2X], X = 2^k, and d_m ≥ c√X with c ∈ [1/4, 2], such that each gap receives at most 8d_m/√X + 1 ≤ 12 d_m/√X failing indices. Then the number of failures attached to block X is at most 12 · 4C₃ log²(16X) by Corollary 2, and the blocks used satisfy X ≤ 8N², so k ≤ 2 log₂ N + 3. Summing, the number of failures is at most a finite number (indices below an absolute bound) plus

  Σ_{k ≤ 2log₂N + 3} 48 C₃ (k + 4)² log² 2 ≤ C log³ N.

It remains to construct the attachment in the four cases. Throughout, the index is assumed larger than an absolute bound, so that by (I3) the prime gap containing any integer t ≥ t₀ has length ≤ C₂√(2t) log(2t) ≤ t/2.

**(a) Legendre.** Suppose (n², (n+1)²) contains no prime. Since n² and (n+1)² are not prime, the gap (p_m, p_{m+1}) containing n² satisfies p_m < n² and p_{m+1} > (n+1)², so d_m ≥ 2n + 2. By (I3), p_m > n²/2. Let X = 2^k with X < p_m ≤ 2X; then n² ∈ (X, 4X), so d_m ≥ 2n ≥ 2√X. The failing n attached to this gap have n² ∈ (p_m, p_{m+1}); by Lemma 3 (squares, spacing 2n ≥ √X/2) there are at most 8d_m/√X of them.

**(b) Oppermann.** Suppose (n² − n, n²) or (n², n² + n) contains no prime (n ≥ 2). In the first case, since n² − n and n² are composite, the gap containing n² − n has p_m < n² − n and p_{m+1} > n², so d_m ≥ n + 1; in the second case the gap containing n² has d_m ≥ n + 1. Again p_m > n²/2 and p_m < n², so with X < p_m ≤ 2X we get n > √X, d_m ≥ √X, and the attached n satisfy n² ∈ (p_m − n, p_{m+1} + n), an interval of length ≤ 3d_m; Lemma 3 gives at most 24 d_m/√X + 1 of them, and the constant 12 above is replaced by 25. Nothing else changes.

**(c) Brocard.** Let p = p_n, q = p_{n+1}, and suppose (p², q²) contains at most 3 primes. It contains q² − p² − 1 ≥ (p + 2)² − p² − 1 = 4p + 3 integers. Deleting at most 3 primes leaves at most 4 runs of consecutive composite integers, so one run has at least p integers. That run lies inside a prime gap (p_m, p_{m+1}) with d_m ≥ p + 1. The run lies in (p², q²), so p_m ≥ p² − d_m and p_m < q²; by (I3) both give p_m ∈ (p²/2, 2p²). With X < p_m ≤ 2X we have p ≥ √X/2, so d_m ≥ √X/2. A gap receives the index n only if it meets (p_n², p_{n+1}²); these intervals are disjoint and their left endpoints are squares of primes, so a gap of length d_m meets at most 1 + (number of prime squares in it) ≤ 8d_m/√X + 1 of them (Lemma 3).

**(d) Andrica.** If √p_{n+1} − √p_n ≥ 1 then d_n ≥ 2√p_n + 1. Attach n to its own gap; with X < p_n ≤ 2X, d_n ≥ 2√X; each gap receives one index.

This proves Theorem A. ∎

## 3. Theorem B (explicit Brocard regime)

Let p = p_n ≥ 11, q = p_{n+1}, d = q − p. Then p² ≥ 121 > 73.2, so (I4) applies at p² and q²:

  ψ(q²) − ψ(p²) ≥ q² − p² − (1/(8π))(q · 4 log² q + p · 4 log² p) ≥ d(p + q) − (q log² q)/π.

Since ψ − θ is nonnegative and, by (I5), (ψ − θ)(q²) < 1.42620 q,

  θ(q²) − θ(p²) = [ψ(q²) − ψ(p²)] − [(ψ − θ)(q²) − (ψ − θ)(p²)] > d(p + q) − q (log² q)/π − 1.42620 q.

If (p², q²) contained at most 3 primes, then (q² being composite) θ(q²) − θ(p²) ≤ 3 log q² = 6 log q. By Bertrand's postulate q < 2p, so p + q > 3q/2, and the two displays are incompatible as soon as

  (3/2) d > (log² q)/π + 1.42620 + 6 (log q)/q.

For q ≥ 13 we have 6(log q)/q ≤ 1.184, so it suffices that d > (2/(3π)) log² q + (2/3)(2.6102), i.e. d > 0.21221 log² q + 1.7402. The stated condition d_n > 0.2123 log² p_{n+1} + 1.75 implies this. ∎

Remark. The same computation for Legendre needs 2n + 1 > (n log² n)/(2π) + O(n), which fails for all large n; this is the log-factor obstruction recorded in the README.

## 4. Fidelity notes

- List wording (Brocard): "at least 4 primes between consecutive squares of prime numbers, aside from 2² and 3²". We read "between" as the open interval; endpoints are squares and never prime, so open and closed agree.
- List wording (Legendre): "for every positive integer n, there is a prime between n² and (n+1)²". Same remark.
- Only ζ = ζ_ℚ is used from ExtendedRiemannHypothesis; Dedekind and Artin statements play no role, and cannot: the primes of ℚ in short intervals are governed by the zeros of ζ alone.
- (I2) is quoted from the literature in the form ∫_1^X ≪ δX² log²(2/δ) on RH; its implied constant C₁ is effective but not computed here, so the constant C of Theorem A is effective but not numerical.
