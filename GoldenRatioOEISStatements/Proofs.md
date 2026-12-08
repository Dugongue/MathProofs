# Four golden-ratio OEIS statements, proved

φ = (1+√5)/2, L(k) = ⌊kφ⌋ (lower Wythoff, A000201), U(k) = ⌊kφ²⌋ = L(k) + k (upper Wythoff, A001950). For k ≥ 1,
{L(k)} and {U(k)} partition the positive integers (Beatty). φ² = φ + 1 and 1/φ = φ − 1.

## 1. A001519 (B. Cloitre, Feb 24 2004)

Statement: "Appears to give all solutions > 1 to the equation: x^2 = ceiling(x*r*floor(x/r)) where r=phi."
A001519 = 1, 1, 2, 5, 13, 34, ... = F(2n−1), the odd-indexed Fibonacci numbers.

**Theorem.** For integers x > 1, x² = ⌈xφ⌊x/φ⌋⌉ iff x = F(n) with n odd, n ≥ 3.

Proof. Let y = ⌊xφ⌋ and δ = xφ − y ∈ (0,1). Since x/φ = xφ − x, ⌊x/φ⌋ = y − x and x/φ − ⌊x/φ⌋ = δ. Hence
xφ⌊x/φ⌋ = xφ(x/φ − δ) = x² − xφδ, and since xφδ > 0 the equation holds iff xφδ < 1.

(⇒) Put N = y² − xy − x² = (y − xφ)(y + x/φ), a nonzero integer (φ is irrational). Here y − xφ = −δ and
y + x/φ = x√5 − δ ∈ (0, x√5), so 0 < −N < δx√5 < √5/φ < 2. Hence N = −1. The positive solutions of
y² − xy − x² = ±1 with y ≥ x are exactly the pairs (F(n), F(n+1)), n ≥ 1: (1,1) and (1,2) are solutions; if x < y then
y ≤ 2x (otherwise y² − xy − x² > x² ≥ 1), and (y − x, x) is a smaller solution with the opposite sign, so descent ends at
(1,1), and every solution is reached from (1,1) by (x,y) ↦ (y, x+y). The sign of F(n+1)² − F(n+1)F(n) − F(n)² is
(−1)^n, so N = −1 forces n odd; x > 1 forces n ≥ 3.

(⇐) For n odd, F(n)φ − F(n+1) = −ψⁿ = φ^{−n} with ψ = −1/φ, so δ = φ^{−n} and y = F(n+1). Then
xφδ = F(n)φ^{1−n} = (φ + φ^{1−2n})/√5, using F(n) = (φⁿ + φ^{−n})/√5 for odd n. This is < 1 iff
φ^{1−2n} < √5 − φ = 1/φ, i.e. iff n ≥ 2. ∎

## 2. A005206 / A293688 (E. Navarrete, Oct 15 2017)

Statements: A005206 FORMULA "a(n) = A293688(n)/(n+1) for n >= 0 (conjectured)", and A293688 FORMULA
"a(n) = (n+1)*A005206(n) where A005206 is the Hofstadter G-sequence. [Apparently this is a conjecture, rather than a
theorem. - N. J. A. Sloane, Mar 03 2019]". A293688 is the partial sums of A002251, the permutation of the nonnegative
integers that swaps L(k) and U(k) for all k ≥ 1; A005206(n) = G(n) = ⌊(n+1)/φ⌋.

**Theorem.** Σ_{k=0..n} A002251(k) = (n+1)G(n) for all n ≥ 0.

Proof. For n = 0 both sides are 0. For n ≥ 1 it suffices that A002251(n) = (n+1)G(n) − nG(n−1) = G(n) + n(G(n) − G(n−1)).
G(n) − G(n−1) = 1 iff some integer k satisfies n/φ < k < (n+1)/φ, i.e. n < kφ < n+1, i.e. n = L(k); otherwise it is 0.
- n = L(k): G(n) = k, because kφ < n+1 gives (n+1)/φ > k, and n+1 ≤ kφ + 1 < (k+1)φ gives (n+1)/φ < k+1. The right side is k + L(k) = U(k) = A002251(L(k)).
- n = U(k): the right side is G(U(k)) = ⌊(U(k)+1)/φ⌋, and this equals L(k) because L(k)φ < kφ² < U(k) + 1 and
  (L(k)+1)φ − (U(k)+1) = L(k)/φ + φ − k − 1 = (1 − {kφ})/φ > 0 (using L(k) = kφ − {kφ}). So it is L(k) = A002251(U(k)). ∎

## 3. A019446 (I. N. Ianakiev, Mar 25 2021)

Statement: "It seems that the indices of the records are listed in A026351." Here A019446(n) = ⌈n/φ⌉ (n ≥ 1) and
A026351(k) = ⌊kφ⌋ + 1 (k ≥ 0).

Proof. ⌈n/φ⌉ is nondecreasing with steps 0 or 1, so its records are the first occurrences of the values 1, 2, 3, ....
⌈n/φ⌉ ≥ k+1 iff n/φ > k iff n > kφ iff n ≥ ⌊kφ⌋ + 1. So the value k+1 first occurs at n = ⌊kφ⌋ + 1 = A026351(k). ∎

## 4. A060144 (N. J. A. Sloane, Mar 29 2025)

Statement: "The RUNS transform of this sequence appears to be yet another version of the Fibonacci word." Here
A060144(n) = ⌊n/φ²⌋, n ≥ 0.

**Theorem.** The run of value 0 has length 3, and for k ≥ 1 the run of value k has length 1 + ⌊(k+1)φ⌋ − ⌊kφ⌋ ∈ {2,3}.
The sequence ⌊(k+1)φ⌋ − ⌊kφ⌋ (k ≥ 1) is the Fibonacci word on {1,2} (the Sturmian word of slope φ − 1, A014675 up to
offset), so the RUNS transform is 3 followed by the Fibonacci word on {2,3}.

Proof. ⌊n/φ²⌋ = k iff kφ² ≤ n < (k+1)φ². For k ≥ 1 both ends are irrational, so the count is
⌊(k+1)φ²⌋ − ⌊kφ²⌋ = 1 + ⌊(k+1)φ⌋ − ⌊kφ⌋. For k = 0 the values n = 0, 1, 2 qualify (φ² ≈ 2.618). ∎
