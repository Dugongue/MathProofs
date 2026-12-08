# Statements, proofs and search records

No counterexamples are claimed in this package. Each settled statement below gets a short proof. `verify.cpp` holds exact
integer checks of the proved closed forms over a finite range. Statements that survived an extended search are listed
at the end with the range searched.

## 1. OEIS A394407 (Felix Huber, 2026): PROVED

Sequence: positive integers k such that there is no m < k with phi(m)/tau(m) = phi(k)/tau(k).

Conjecture as printed in the entry: "All primes p != 3 are in the sequence; equivalently, for every prime p != 3 there
is no m < p with phi(m)/tau(m) = phi(p)/tau(p) = (p - 1)/2 ... Verified for all primes p < 10^6."

**Proof.** Let p be prime, so phi(p)/tau(p) = (p-1)/2, and take 1 <= m < p.
- If m = 1, then phi(1)/tau(1) = 1, and 1 = (p-1)/2 holds only for p = 3.
- If m >= 2, then tau(m) >= 2 and phi(m) <= m - 1. Hence phi(m)/tau(m) <= (m-1)/2 < (p-1)/2.

So for p != 3 no m < p attains the value, and every prime p != 3 is a term. ∎

Exact check: for every m < 10^7, no prime p > m satisfies 2·phi(m) = (p-1)·tau(m) except (m, p) = (1, 3).
Verifier output: `violations other than (m,p)=(1,3): 0`.

## 2. OEIS A394678 (C. Owen Prestwood, 2026): PROVED

Sequence: a(n) = (n! - 1) mod n^2.

Conjecture as printed in the entry: "Excluding the case a(4) = 7, when a(n) is a prime number, n is a prime such that
n^2 - n - 1 is a prime (A091567). Verified for n <= 5*10^4."

**Proof.** We compute a(n) in closed form.
- n = 1: a(1) = 0.
- n = p prime: the entry already gives the Wilson's theorem argument. (p-1)! = -1 + kp, so p! ≡ -p (mod p^2) and
  a(p) = p^2 - p - 1.
- n = 4: 4! - 1 = 23 ≡ 7 (mod 16).
- n composite, n > 4: we show n^2 | n!, which gives a(n) = n^2 - 1 = (n-1)(n+1). Since n >= 6, both factors are >= 5,
  so a(n) is composite.
  * If n = ab with 1 < a < b, then a, b, n are distinct factors of n!, and with a·b = n we get n^2 = a·b·n | n!.
  * If n = q^2 with q prime and q >= 3, then Legendre's formula gives v_q(n!) = q + 1 >= 4 = v_q(n^2), so
    n^2 = q^4 | n!.

So a(n) is prime only when n = 4 (a = 7) or n is a prime with p^2 - p - 1 prime. This is exactly the conjecture. ∎

Exact check: for every 1 <= n <= 3000, a(n) was computed by exact modular factorial and compared with the closed form
above. Verifier output: `mismatches with the closed form: 0`.

## 3. OEIS A397683: the "if" half PROVED; the "only if" half survived search to 10^8

Definition: a(n) = f(2n-1), where f(1) = 1 and otherwise f(m) is the number of x, 1 <= x < m, with
gcd(x,m) = gcd(x+1,m) = 1 and ord_m(x) = ord_m(x+1).

Conjecture as printed in the entry: "for odd m, f(m) = 0 iff m is a power of 3 or a power of 7. This has been verified
computationally for m < 20000." Here m = 1 is excluded, since f(1) = 1 by definition.

**Proof of "if".** Let m = b^k with b ∈ {3, 7} and k >= 1, and let x be a unit mod m. Reducing modulo b gives
ord_b(x) | ord_m(x). The kernel of (Z/b^k)^* → (Z/b)^* is a b-group, so ord_m(x) / ord_b(x) is a power of b. Thus the
part of ord_m(x) prime to b equals ord_b(x), because ord_b(x) | b - 1 is prime to b.
- b = 3: x and x+1 both units forces x ≡ 1 (mod 3), so ord_3(x) = 1 and ord_3(x+1) = 2. The parts prime to 3 differ.
- b = 7: the possible residue pairs are (x, x+1) mod 7 = (1,2), (2,3), (3,4), (4,5), (5,6), with ord_7 pairs (1,3),
  (3,6), (6,3), (3,6), (6,2). They differ in every case.

So ord_m(x) != ord_m(x+1) always, and f(m) = 0. ∎

Exact check: the verifier counts f(m) = 0 in full for all 3^k <= 531441 and 7^k <= 823543.

"Only if": an early-exit search over all odd m with 3 <= m <= 10^8 found f(m) = 0 exactly for the powers of 3 and 7 in
that range: 3, 7, 9, 27, 49, 81, 243, 343, 729, 2187, 2401, 6561, 16807, 19683, 59049, 117649, 177147, 531441, 823543,
1594323, 4782969, 5764801, 14348907, 40353607, 43046721. For every other odd m <= 10^8 a witness x <= 922 exists.

## 4. Searched, no counterexample

| Statement | Source | Previously checked | Searched here |
|---|---|---|---|
| A397683, "only if" half (above) | OEIS A397683 | m < 2·10^4 | all odd m <= 10^8 |
| Iterating n -> n/3, 4n+1, 2n-1 (by n mod 3) reaches only the cycles (1,3,5,9) and (7,...,153) | OEIS A398157 / A398223 | n <= 10^6 | every start n <= 3·10^9 reaches a smaller value or the cycle of 7; no other cycle; no orbit exceeds 2^120 |
| Only k whose binary indices are a subset of its prime indices is 4100 | OEIS A372430 (comment) | k <= 10^7 | all k < 2^54 (exhaustive over index sets with prod prime(i) <= k) |
| a(n) > 0 for n = ((p-1)/2)^4 + x^2 + 2y^2 + 3z^2 | Z.-W. Sun, OEIS A390795 | n <= 2·10^5 | n <= 2^26 |
| a(n) > 0, n = (p-1)^4/16 + (q-1)^2/2 + u^2 + 3v^2, u > 0 | Z.-W. Sun, OEIS A390799 | n <= 2·10^5 | n <= 2^26 |
| Conjectures 1 and 2 | Z.-W. Sun, OEIS A390818 | n <= 2·10^5 | n <= 2^26 |
| Conjecture 1 (2x^2+2y^2+z^2+w^2) and Conjecture 2 (all 19 triples (b,c,d)) | Z.-W. Sun, OEIS A389523 | 10^6 and 10^5 | n <= 2^26 |
| Four squares from S for n ≡ 0,1 (mod 4) or n ≡ 2,4 (mod 6) | Z.-W. Sun, OEIS A390730 | n <= 6·10^5 | n <= 2^26 |
| c = 1, 5, 7 | Z.-W. Sun, OEIS A391037 | 5·10^5 / 3·10^5 | n <= 2^26 |
| a(n) > 0 | Z.-W. Sun, OEIS A391038 | 3·10^5 | n <= 2^26 |
| all 25 triples (b,c,d) with w,x,y,z ∈ {(p-1)/2} | Z.-W. Sun, OEIS A390762 | 10^6 for (2,4,4) | n <= 2^26 |

The sets are S = {m >= 0 : m = 0 or 2m is practical} and {(p-1)/2 : p = 1 or an odd prime}. Before each search, our
reading of every definition was checked by recomputing the first 26 terms of the corresponding OEIS sequence, and the
code was checked against the known counterexample 3670016 to the sibling conjecture A390793 (found earlier by Scott
Moore). Representability was computed exactly as a sumset by bit-shift convolution.

Also noted, not ours: the two conjectures of OEIS A390815 (all terms prime; sigma(n) ∤ n! with n >= 4 implies n is a
square) have a proof by Yufeng Liu, proposed in the entry on Nov 27 2026 together with a Lean proof. An elementary
argument also gives this: for n >= 17 every prime r <= n satisfies r^(floor(n/r)+1) > n(1 + ln n) >= sigma(n).
