# Three short corollaries of recent Hexagon number theory works: proofs

Status: written proof, not independently audited.

## 1. Suzuki groups over every number field (from hexagon 2612.00682)

Input (quoted, not checked): 2612.00682, Theorem 1.1: Sz(32) is the Galois group of a Galois extension L/Q unramified
outside {2, 7}; Theorem 1.2(b): for every odd t ≥ 1 there are a prime ℓ and an odd multiple k of t such that Sz(2^k)
is the Galois group of a Galois extension L_k/Q.

**Lemma.** Let L/Q be Galois with nonabelian simple group G, and K a number field with Galois closure K̃. If L ⊄ K̃
then LK/K is Galois with group G.

*Proof.* Gal(LK/K) ≅ Gal(L/L ∩ K). The field L ∩ K̃ is Galois over Q (intersection of Galois extensions) and lies in L,
so it corresponds to a normal subgroup of G: it is Q or L. It is not L, so L ∩ K̃ = Q and L ∩ K = Q. ∎

**Corollary 1.** (a) Sz(32) is a Galois group over every number field K such that L ⊄ K̃; in particular over every K
for which |Gal(K̃/Q)| is not divisible by |Sz(32)| = 32 537 600.
(b) For every number field K, Sz(2^k) is a Galois group over K for infinitely many odd k.

*Proof.* (a) Lemma. (b) The values k(t) ≥ t are unbounded, so infinitely many distinct groups and fields L_k occur.
K̃ has finitely many subfields, so all but finitely many L_k satisfy L_k ⊄ K̃. ∎

Status: CONDITIONAL on 2612.00682 (the deduction is standard).

## 2. Digit runs of ℓ-adic logarithms (from hexagon 2612.00611)

Input (statement read, proof not checked): 2612.00611, Theorem 1.1 with D = ∅, P = {ℓ}: for r ∈ Q_{>0}∖{1} with ℓ ∤ r_1r_2
and every η > 0, |p − q log_ℓ r|_ℓ > H(p,q)^{−2−η} for all integers p, q ≠ 0 with H(p,q) = max(|p|,|q|) ≥ H_0 (ineffective).

**Corollary 2.** Write log_ℓ r = Σ_{i≥0} a_i ℓ^i (digits 0 ≤ a_i < ℓ). For every η > 0 and all sufficiently large n,
a block a_{n+1} = ... = a_{n+k} = 0, or a block of digits all equal to ℓ − 1, has length k < (1 + η)(n + 1).

*Proof.* Let p = Σ_{i≤n} a_i ℓ^i, so 0 ≤ p < ℓ^{n+1}. Zero block: |p − log_ℓ r|_ℓ ≤ ℓ^{−(n+k+1)}. Block of ℓ − 1: use
p' = p − ℓ^{n+1}, |p'| ≤ ℓ^{n+1}, and |p' − log_ℓ r|_ℓ ≤ ℓ^{−(n+k+1)} since Σ_{i=n+1}^{n+k}(ℓ−1)ℓ^i = ℓ^{n+k+1} − ℓ^{n+1}.
Let P* ∈ {p, p'} be the integer used; |P*| ≤ ℓ^{n+1}. If |P*| < H_0, then P* lies in a finite set of integers, each at
positive ℓ-adic distance from the irrational number log_ℓ r, so n + k + 1 is bounded; this excludes all large n. If
|P*| ≥ H_0, the input with q = 1 gives ℓ^{−(n+k+1)} ≥ |P* − log_ℓ r|_ℓ > |P*|^{−2−η} ≥ ℓ^{−(n+1)(2+η)}, so
k < (1 + η)(n + 1). ∎

Status: CONDITIONAL on 2612.00611.

## 3. Exact minimal period of last nonzero digits of n^n (from hexagon 2612.00695)

S_b(n) is the last nonzero base-b digit of n^n. 2612.00695 proves S_b eventually periodic iff b = 2^{2^s}, with
S_b(n + b) = S_b(n).

**Proposition 3.** For b = 2^m, m = 2^s ≥ 2, the minimal eventual period of S_b is exactly b; for b = 2 it is 1.

*Proof.* b = 2: the last nonzero binary digit is 1. Let m ≥ 2. Eventual periods of an eventually periodic sequence are the
multiples of the least one; b is one, so the least is 2^j with j ≤ m, and it suffices to show b/2 is not an eventual
period. For odd n, n^n is odd, so S_b(n) = n^n mod 2^m; n + 2^{m−1} is odd too. Now (n + 2^{m−1})^{2^{m−1}} ≡ 1
(mod 2^{m+1}) since odd^{2^k} ≡ 1 (mod 2^{k+2}) for k ≥ 1, and by the binomial theorem (2m − 2 ≥ m)
(n + 2^{m−1})^n ≡ n^n + n^n 2^{m−1} (mod 2^m). Hence S_b(n + b/2) ≡ n^n(1 + 2^{m−1}) ≢ n^n ≡ S_b(n) (mod 2^m) for every
odd n. ∎

Status: PROVED (the upper bound uses the periodicity statement of 2612.00695; the lower bound is self-contained).
