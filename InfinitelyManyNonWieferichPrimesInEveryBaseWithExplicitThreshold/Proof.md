# Proofs

## 0. Inputs and notation

**AbcInequalityRationals** (Alpöge et al., Dec 2026). For every k ≥ 0 and all coprime positive integers a, b with a + b = c,

  c ≤ K_k rad(abc)^(1 + 1/(k+1)),   where K_k = tower(3, 12k + 90) = 2^(2^(2^(12k+90))).

**Notation.**
- ε = 1/(k+1).
- For N ≥ 1, write N = U(N)·V(N). Here U(N) is the product of the primes dividing N exactly once, and V(N) is the powerful part, the product of p^e over p^e ∥ N with e ≥ 2. Then rad(N) = U(N)·rad(V(N)) ≤ U(N) V(N)^(1/2) = N / V(N)^(1/2).
- Φ_n is the n-th cyclotomic polynomial.

**Classical facts.**

(F1) *Lifting the exponent.* Let p be an odd prime with p ∤ a, and let d = ord_p(a). For every j ≥ 1, v_p(a^(dj) − 1) = v_p(a^d − 1) + v_p(j).

(F2) *Primitive divisors* (Birkhoff–Vandiver, Zsigmondy). Let a ≥ 2 and n ≥ 3. Every prime p | Φ_n(a) with p ∤ n has ord_p(a) = n. Moreover gcd(Φ_n(a), n) is 1 or the largest prime factor P of n, and in the second case P ∥ Φ_n(a). Hence Φ_n(a) = λ · Φ*_n(a), where λ ∈ {1, P(n)} and Φ*_n(a) is a product of primes p with ord_p(a) = n.

(F3) For a primitive prime p (ord_p(a) = n), v_p(a^n − 1) = v_p(Φ_n(a)). This holds because a^n − 1 = Π_{d|n} Φ_d(a) and p ∤ Φ_d(a) for d < n.

(F4) For a ≥ 2 and n ≥ 1, Φ_n(a) ≥ 0.2887 · a^(φ(n)).

*Proof of (F4).* We have Φ_n(a) = a^(φ(n)) Π_{d|n} (1 − a^(−d))^(μ(n/d)). Factors with exponent −1 are at least 1, and factors with exponent +1 lie in (0, 1). So the product is at least Π_{d≥1} (1 − 2^(−d)) = 0.288788… ∎

(F5) For every real L ≥ 1, Σ_{n≤L} n/φ(n) ≤ (ζ(2)ζ(3)/ζ(6)) L < 1.9436 L.

*Proof of (F5).* n/φ(n) = Σ_{d|n} μ²(d)/φ(d), because both sides are multiplicative and agree at prime powers. Swapping the sums gives Σ_{n≤L} n/φ(n) = Σ_d μ²(d)/φ(d) · ⌊L/d⌋ ≤ L Σ_d μ²(d)/(d φ(d)) = L Π_p (1 + 1/(p(p−1))). ∎

## 1. Powerful part of a^n − 1

**Lemma 1.** For integers a ≥ 2, n ≥ 1 and every k ≥ 0,

  V(a^n − 1) ≤ K_k² · a^(2 + 2εn).

*Proof.* Apply the abc inequality to 1 + (a^n − 1) = a^n, which is coprime. Its radical is

  rad(a) · rad(a^n − 1) ≤ a · (a^n − 1)/V^(1/2) < a^(n+1) V^(−1/2),

with V = V(a^n − 1). Hence a^n ≤ K_k (a^(n+1) V^(−1/2))^(1+ε). This gives V^((1+ε)/2) ≤ K_k a^(1 + ε + εn), so V ≤ K_k^(2/(1+ε)) a^(2 + 2εn/(1+ε)) ≤ K_k² a^(2 + 2εn). ∎

## 2. Theorem 1

**Lemma 2.** Let a ≥ 2 and n ≥ 3. If Φ_n(a) > n · V(a^n − 1), then some prime p with ord_p(a) = n divides a^n − 1 exactly once. Every such p satisfies a^(p−1) ≢ 1 (mod p²).

*Proof.* By (F2), Φ*_n(a) ≥ Φ_n(a)/n > V(a^n − 1). Every prime p | Φ*_n(a) is primitive. By (F3), if every such p had v_p(Φ_n(a)) ≥ 2, then Φ*_n(a) would divide V(a^n − 1), which is impossible. So some primitive p has v_p(a^n − 1) = v_p(Φ_n(a)) = 1.

Now p ≡ 1 (mod n) and p is odd, since n ≥ 3. Write p − 1 = n j with j < p. By (F1), v_p(a^(p−1) − 1) = v_p(a^n − 1) + v_p(j) = 1. ∎

*Proof of Theorem 1.* Take k = 15, so ε = 1/16, and set M = log₂ K_15 = 2^(2^270). Let n ≥ N(a) = max(400, ⌈48M/log a⌉) with φ(n) ≥ n/4. By (F4) and Lemma 1, the hypothesis of Lemma 2 follows from

  0.2887 · a^(n/4) > n K_15² a^(2 + n/8),

that is, from (n/8 − 2) log a > log n + 2M log 2 + 1.243.

Since n ≥ 400, we have n/8 − 2 ≥ n/16 + n/32 + n/32 − 2 > n/32 + n/32. We now check two inequalities.
- (n/32) log a ≥ log n. This holds because log a ≥ log 2 and n ≥ 46.2 log n for n ≥ 400.
- (n/32) log a ≥ 1.5 M ≥ 2M log 2 + 1.243. This holds because n ≥ 48M/log a, 1.5 − 2 log 2 > 0.11 and 0.11 M > 1.243.

Lemma 2 then gives the prime. For a prime n ≥ N(a), φ(n) = n − 1 ≥ n/4. ∎

**Remark.** The same proof works for any n with φ(n) ≥ δn and any fixed δ > 0. Take ε ≤ δ/4, that is k = ⌈4/δ⌉, and the threshold becomes ≍ log₂K_k / (δ log a).

## 3. Theorem 2

Let L = ⌊log x/log a⌋ and assume L ≥ 4N(a); note N(a) ≥ 400. Consider each n with N(a) ≤ n ≤ L and φ(n) ≥ n/4. Theorem 1 gives a non-Wieferich prime p_n with ord_{p_n}(a) = n, so the p_n are pairwise distinct. Also p_n divides Φ_n(a), which divides a^n − 1, so p_n < a^n ≤ a^L ≤ x.

By (F5) and Markov's inequality, #{n ≤ L : n/φ(n) > 4} ≤ 1.9436L/4 < 0.486 L. Therefore the number of admissible n is at least

  L − 0.486 L − N(a) ≥ 0.514 L − L/4 = 0.264 L ≥ L/4. ∎

**Comparison.** Silverman (1988) proves ≫_a log x under abc with an unspecified constant. Here the constant is 1/(4 log a), and the threshold a^(4N(a)) is explicit, of size exp(192 M) with M = 2^(2^270). Each prime found has a prescribed order.

## 4. Theorem 3 and the Euclid-number boundary

**Mersenne numbers.** Lemma 1 with a = 2 gives V(2^n − 1) ≤ 4K_k² 2^(2n/(k+1)). For M_n = 2^n − 1 this is at most 8K_k² M_n^(2/(k+1)) when k ≥ 1. If q² | 2^n − 1 with ord_q(2) = d, then (F1) gives v_q(2^(q−1) − 1) = v_q(2^d − 1) + v_q((q−1)/d) = v_q(2^d − 1). For prime n we have d = n, so v_q(2^d − 1) = v_q(2^n − 1) ≥ 2. Hence q is Wieferich.

**Fermat numbers.** Apply abc to 2^(2^m) + 1 = F_m. The radical is at most 2 · F_m / V(F_m)^(1/2), so F_m ≤ K_k (2F_m V^(−1/2))^(1+ε). This gives V^((1+ε)/2) ≤ K_k 2^(1+ε) F_m^ε, and so V(F_m) ≤ 4K_k² F_m^(2ε). A prime q with q² | F_m has ord_q(2) = 2^(m+1). By (F1), v_q(2^(q−1) − 1) = v_q(2^(2^(m+1)) − 1) ≥ v_q(F_m) ≥ 2, so q is Wieferich.

In both cases, log U / log N ≥ 1 − 2/(k+1) − O(log K_k / log N) for every k. Hence log U/log N → 1. ∎

**Euclid numbers E = p# + 1.** The only available triple is p# + 1 = E. Its radical is p# · rad(E), which lies between (E − 1)·E/V(E) ≥ E − 1 and (E − 1)·E/V(E)^(1/2). So the abc bound E ≤ K · rad^(1+ε) holds automatically for every value of V(E) ≤ E once E is large, and it constrains nothing. So the method yields nothing. The obstruction is exact: in the triple, the summand p# is squarefree and as large as E. No three-term identity with a small-radical summand is known for E.

## 5. Why Wieferich existence questions do not move

A Wieferich prime q to base a contributes only q² to V(a^(q−1) − 1). Lemma 1 allows V up to a^(2+2ε(q−1)) K², which is vastly larger. Upper bounds on powerful parts, and the abc inequality is one, are consistent both with infinitely many and with no Wieferich primes. None of the 41 statements gives a lower bound for a powerful part. So "infinitely many Wieferich primes" and "a Wieferich prime to base 47" are untouched.

## 6. Proposition 4

Let c > 1 satisfy 2^(c−1) ≡ 1 (mod c²), and let p^e ∥ c. Then c is odd, so p is odd. Since p | c, p ∤ c − 1. Let d = ord_p(2). Then d | c − 1, and (F1) gives

  v_p(2^(c−1) − 1) = v_p(2^d − 1) + v_p((c−1)/d) = v_p(2^d − 1).

We need this to be at least 2e ≥ 2. Then (F1) again gives v_p(2^(p−1) − 1) = v_p(2^d − 1) ≥ 2, so p is a base-2 Wieferich prime with v_p(2^(p−1) − 1) ≥ 2e.

For the known Wieferich primes 1093 and 3511, v_p(2^(p−1) − 1) = 2. So each can occur only to the first power, and d | c − 1 must hold for each:
- ord_1093(2) = 364;
- ord_3511(2) = 1755.

The only composite candidate built from them is c = 1093 · 3511. It fails, since c ≡ 3511 ≡ 235 (mod 364). Hence any composite solution has a prime factor that is a base-2 Wieferich prime other than 1093 and 3511. By the search of Dorais and Klyve, such a prime exceeds 6.7·10^15. ∎
