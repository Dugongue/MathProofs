# k ≡ -1 (mod l): an exact growth order, and bounds for every k

Notation is as in [LiminfExponent.md](LiminfExponent.md). For every k ≥ l-1, write α⁻(k) and α⁺(k) for the liminf and limsup of log b_{k,l}(n)/log n.

## Theorem A (k = al + l - 1)

Let a ≥ 0 and k = al + l - 1. Then

  b_{k,l}(n) = Σ_{0 ≤ j ≤ n/l} b_{a,l}(j)   for all n ≥ 0.    (A1)

In particular b_{k,l} is nondecreasing, and max_{n < l^{m+1}} b_{k,l}(n) = F_a(l^m), where F_a(X) = Σ_{j<X} b_{a,l}(j). There are positive constants such that

  C_1 n^{log_l(a+1)} ≤ b_{k,l}(n) ≤ C_2 n^{log_l(a+1)}   for all n ≥ 1.    (A2)

So the growth exponent exists and α⁻(k) = α⁺(k) = log_l(a+1) = log_l((k+1)/l). For k ≤ l^2-1 this agrees with Theorem L (L = a+1) and with the limsup theorem (ρ = a+1).

*Proof of (A1).* Since k+1 = (a+1)l, telescoping the infinite products gives

  B_k(z) = Π_{j≥0} (1 - z^{(a+1)l^{j+1}})/(1 - z^{l^j}) = (1/(1-z)) · Π_{j≥0} (1 - z^{(a+1)l^{j+1}})/(1 - z^{l^{j+1}}) = B_a(z^l)/(1-z).

Compare coefficients.

*Proof of (A2).* A digit string with digits in [0,a] and value j < X is d + l·j', with d ∈ [0,a] and j' < ⌈(X-d)/l⌉. Hence

  F_a(X) = Σ_{d=0}^{a} F_a(⌈(X-d)/l⌉),   with F_a(X) = 0 for X ≤ 0.

- Upper bound. F_a is nondecreasing, so F_a(X) ≤ (a+1) F_a(⌈X/l⌉). Therefore F_a(l^m) ≤ (a+1)^m.
- Lower bound. Put C = ⌈a/(l-1)⌉, so that C + a ≤ Cl. Then ⌈(l^m - C - d)/l⌉ = l^{m-1} - ⌊(C+d)/l⌋ ≥ l^{m-1} - C, so F_a(l^m - C) ≥ (a+1) F_a(l^{m-1} - C). Iterating from the first m_0 with l^{m_0} > C gives F_a(l^m - C) ≥ (a+1)^{m-m_0}.

When a = 0, b_{k,l} ≡ 1. For a ≥ 1, by (A1), b_{k,l}(n) = F_a(⌊n/l⌋ + 1). For l^{m+1} ≤ n < l^{m+2}, monotonicity gives F_a(l^m - C) ≤ b_{k,l}(n) ≤ F_a(l^{m+1}). Adjusting the constants for finitely many small n gives (A2). ∎

*Remark.* For a ≤ l-1, F_a(l^m) = (a+1)^m exactly. Every string of value below l^m then has length at most m, and every such string has value below l^m. For a ≥ l some strings of length m can exceed the bound. For example, l = 2 and a = 2 give F_a(2^m) = (3^m + 1)/2 by the recurrence.

## Theorem B (sandwich bounds for every k ≥ l)

Let k = al + r with a ≥ 1. Then

  log_l a ≤ α⁻(k) ≤ log_l((k+1)/l) ≤ α⁺(k) ≤ log_l(a+1),

with log_l a read as 0 when a = 1.

*Proof.* The digit sets are nested, so b_{al-1,l} ≤ b_{k,l} ≤ b_{al+l-1,l} coefficientwise. Theorem A applied to both sides gives the outer inequalities.

For the middle inequalities, use F_k(X) = Σ_{n<X} b_{k,l}(n). The proof of (A2), with a replaced by k, gives F_k(l^{m+1}) ≤ (k+1)^{m+1} and F_k(l^{m+1}) ≥ c (k+1)^{m+1}.

- *Liminf.* The minimum of b_{k,l} on the window [l^m, l^{m+1}) is at most the window average, which is at most F_k(l^{m+1})/((l-1)l^m) ≤ C((k+1)/l)^m. Since every n in the window is at least l^m and (k+1)/l ≥ 1, this gives α⁻(k) ≤ log_l((k+1)/l).
- *Limsup.* The maximum of b_{k,l} over [0, l^{m+1}) is at least F_k(l^{m+1})/l^{m+1} ≥ c((k+1)/l)^{m+1}. Since (k+1)/l > 1, the maximizers n_m tend to infinity, and n_m < l^{m+1} gives b(n_m) ≥ c n_m^{log_l((k+1)/l)}. Hence α⁺(k) ≥ log_l((k+1)/l). ∎

**Corollary B1.** As k → ∞ with l fixed, α^±(k) = log_l k - 1 + O(1/k). More precisely, both exponents lie in an interval of length log_l((a+1)/a) ≤ 1/(a ln l).

**Corollary B2.** For every k ≥ l^2 - 1, α⁻(k) ≥ 1, since b_{k,l} ≥ b_{l^2-1,l} = ⌊n/l⌋ + 1. Together with Theorem L, this means α⁻ > 0 exactly when k ≥ 2l-1.

## What remains open here

For k ≥ l^2 with k ≢ -1 (mod l), the exact exponents are not given by a closed formula here. [CertifiedLimsupExponents.md](CertifiedLimsupExponents.md) determines α⁺(k) exactly as the base-l logarithm of an explicit algebraic number for all the (l,k) listed there. In every certified case α⁺(k) > log_l((k+1)/l), so by Theorem B the growth exponent fails to exist at all of those k. The exact lower exponent for k ≥ l² outside the residue class of Theorem A is left undetermined here.
