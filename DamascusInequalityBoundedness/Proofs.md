# Boundedness of the non-solution sets of the generalized Damascus inequality

## The question

C. Sujsuntinukul and C. Chesneau, *Variants of the Damascus inequality*, arXiv:2601.00916 (v3), study
H_m = {(x_1,...,x_m) ∈ (0,∞)^m : x_1⋯x_m = 1} and

S_n^m(x) = Σ_{j=1}^m (x_j^n − 1)/(x_j^{n+1} + 1),  I_n^m = {x ∈ H_m : S_n^m(x) > 0}.

They prove that S_n^m ≤ 0 on H_m exactly for m ≤ 2 and (m,n) ∈ {(3,1),(3,2),(3,3),(4,1),(5,1)}, and (their Theorem 5.2)
that I_n^3 is bounded for n ≥ 4. Among their closing questions they ask whether I_n^m is bounded for general m ≥ 3,
and write: "we may likely think that the answer to question (ii) is negative as well."

For fixed (m,n) this is a sentence of the first-order theory of the real field, so it is decidable. The theorem below
settles it for all (m,n) at once.

## Theorem

Let f(x) = (x^n − 1)/(x^{n+1} + 1), let ξ_n > 1 be the unique positive root of x^{n+1} = (n+1)x + n, and let
c_n = max_{x>0} f(x) = n/((n+1)ξ_n). For m ≥ 3,

**I_n^m is unbounded if and only if (m − 2)c_n ≥ 1.**

Explicitly: I_n^m is bounded for m = 3 (all n), for m = 4 with n ≤ 4, and for m ∈ {5, 6} with n = 1. It is unbounded
in every other case, that is m = 4 with n ≥ 5, m ∈ {5, 6} with n ≥ 2, and m ≥ 7. So the answer to the question is
"bounded" in finitely many families and "unbounded" otherwise. The case (m,n) = (5,2) is the equality case
(m−2)c_n = 1, and the set is still unbounded there.

## Proof

**The function f.** f′(x) = x^{n−1}h(x)/(x^{n+1}+1)² with h(x) = −x^{n+1} + (n+1)x + n. h is concave on (0,∞), with
h(0) = n > 0 and h(1) = 2n > 0, so it has a single positive root ξ_n > 1. Hence f increases on (0, ξ_n] and decreases
after it, f(x) → −1 as x → 0⁺, f(x) → 0⁺ as x → ∞, and f > −1 everywhere. At ξ = ξ_n, ξ^{n+1} = (n+1)ξ + n gives
ξ^n = n + 1 + n/ξ and so c_n = f(ξ) = (ξ^n − 1)/((n+1)(ξ+1)) = n/((n+1)ξ).

**Unbounded when (m−2)c_n ≥ 1.** For t > 1 take x = (t, ξ_n, ..., ξ_n, y) with m − 2 entries ξ_n and
y = 1/(t ξ_n^{m−2}). Then x ∈ H_m and S_n^m(x) = f(t) + (m−2)c_n + f(y) > 0 + 1 − 1 = 0, because f(t) > 0 and f(y) > −1.
So I_n^m contains points with arbitrarily large first coordinate.

**Bounded when (m−2)c_n < 1.** Let x ∈ H_m with largest coordinate t and smallest coordinate y. The other m − 1
coordinates have product 1/t, so y ≤ t^{−1/(m−1)}. The remaining m − 2 terms are each at most c_n, so
S_n^m(x) ≤ f(t) + (m−2)c_n + f(t^{−1/(m−1)}) for t ≥ ξ_n^{m−1} (where t^{−1/(m−1)} ≤ 1 < ξ_n and f is increasing). As
t → ∞ the right side tends to (m−2)c_n − 1 < 0, so S_n^m < 0 once t is large. Hence I_n^m lies in a bounded box.

**The explicit table.** (m−2)c_n ≥ 1 iff ξ_n ≤ x_0 := n(m−2)/(n+1) iff x_0 > 1 and g(x_0) ≥ 0, with
g(x) = x^{n+1} − (n+1)x − n (g < 0 on (1, ξ_n) and g > 0 beyond).
- m = 3: c_n = n/((n+1)ξ_n) < 1, so never.
- c_n ≥ 1/3 for all n ≥ 2. With x_0 = 3n/(n+1) ≥ 2 we get g(x_0) ≥ 2^{n+1} − 4n ≥ 0 for n ≥ 2, with equality at n = 2, where ξ_2 = 2 because x³ − 3x − 2 = (x+1)²(x−2). Hence m ≥ 5 and n ≥ 2 gives unbounded.
- c_n ≥ 1/2 iff n ≥ 5. For n ≥ 5, g(2n/(n+1)) = 2^{n+1}(1 − 1/(n+1))^{n+1} − 3n ≥ 2^{n−1} − 3n > 0. For n = 3, 4, g(3/2) = 81/16 − 9 < 0 and g(8/5) = 32768/3125 − 12 < 0. For n = 2, c_2 = 1/3, and for n = 1, c_1 = (√2 − 1)/2. So m = 4 is unbounded iff n ≥ 5.
- n = 1: (m−2)(√2 − 1)/2 ≥ 1 iff m − 2 ≥ 2(√2 + 1) ≈ 4.83 iff m ≥ 7. ∎

## Remarks

- For (m,n) ∈ {(4,1),(5,1)} the set is empty: the inequality holds there, by the paper's result.
- The paper's Theorem 5.2 (m = 3, n ≥ 4) is the case m = 3 of the bounded direction.
- `verify.cpp` recomputes the table for 3 ≤ m ≤ 10 and 1 ≤ n ≤ 8 in exact integer arithmetic. For each unbounded case it
  also finds a rational a = k/1000 with (m−2)f(a) ≥ 1. By the argument above, (t, a, ..., a, 1/(t a^{m−2})) then lies in
  I_n^m for every t > 1.
