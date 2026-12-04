# Selected-sum bound for tuples whose proper subtuples are unbiased

**Status.** The corollary is a written proof, not independently audited. The trace inequality in the second section is **OPEN**. It is recorded as a lead, not as a result.

This builds on [DesignolleExtensions/SpectralHeredity.md](../DesignolleExtensions/SpectralHeredity.md), whose notation and identities (1) and (10) are used throughout. A stronger result with a different proof, needing only (k−2)-subtuples, is in [DesignolleExtensions/SelectedSumBounds.md](../DesignolleExtensions/SelectedSumBounds.md) §A. The point of the argument below is its brevity, given identity (1).

## Source

S. Designolle and M. Farkas, [arXiv:2609.20728v1](https://arxiv.org/html/2609.20728v1). Their Theorem 9 bounds the largest eigenvalue of selected sums, and §VI states:

> "We expect Theorem 9 to remain valid at arbitrary outcome rank … remains open"

## Setting

Take k projective measurements with n outcomes, all of common rank r, on C^{nr}. For an outcome string σ, write S_σ for the selected sum. It is positive semidefinite with spectrum in [0, k].

Let μ_{k,n} be the Designolle–Farkas polynomial, of degree n. Let λ = λ_{k,n} be its largest zero, and let ν₀ be r times the counting measure on the zeros of μ_{k,n}, with multiplicity. So ν₀ has total mass nr, and its moments are the benchmark of the base file.

Because Q_{[k]}(x, 1) = xⁿ μ_{k,n}(1/x) has x-degree p = min(k, n), μ_{k,n} has the zero 0 exactly when k < n.

Call the tuple a **(k, k−1)-UM** if every proper subtuple is algebraically unbiased, that is, all anchored-cycle identities hold for every |J| ≤ k − 1.

## Corollary

For an equal-rank (k, k−1)-UM,

  max_σ ‖S_σ‖ ≥ λ_{k,n},

with equality if and only if the tuple is a k-UM.

### Proof

1. **Lower moments match.** Every proper subset satisfies its identities. Apply the singleton reduction and the monomial reduction behind (10) in the base file to each monomial of M_{[k],b} − B_{[k],b} with b < 2k. Every surviving endpoint has all exponents at least 2, so its support has size at most k − 1, and its difference vanishes. Hence

   E Tr S^b = ∫ s^b dν₀  for 0 ≤ b ≤ 2k − 1.

2. **The order-k excess.** Identity (1) with m = k applies, so

   E Tr S^{2k} − ∫ s^{2k} dν₀ = k Σ_{|J|=k} E Tr D_J² ≥ 0.

3. **A test polynomial.** Let x₁, …, x_t be the distinct positive zeros of μ_{k,n} other than λ, so t ≤ p − 1. Put

   q(s) = s^{[k<n]} (s − λ) ∏_{j≤t} (s − x_j)².

   The degree of q is at most 1 + 1 + 2(k − 1) = 2k, and q vanishes on every zero of μ_{k,n}, so ∫ q dν₀ = 0. By steps 1–2,

   E Tr q(S) = [deg q = 2k] · k Σ E Tr D_J² ≥ 0.

4. **Sign of q.** On [0, λ], the factor s − λ is ≤ 0, the factor s^{[k<n]} is ≥ 0, and the squares are ≥ 0. So q ≤ 0 there.

5. **If no spectrum exceeds λ, the tuple is a k-UM.** Suppose ‖S_σ‖ ≤ λ for every σ. By step 4, Tr q(S_σ) ≤ 0 for every σ, and by step 3 the average is ≥ 0. So every Tr q(S_σ) = 0, which forces every spectrum into the zero set Z of q. Now Z is exactly the set of distinct zeros of μ_{k,n}: the point 0 belongs to it only when k < n.

   Let ν be the averaged spectral measure. It has mass nr and is supported on Z, as is ν₀. We have |Z| ≤ p + 1 ≤ 2k, so by step 1 the two measures agree on all moments of degree ≤ |Z| − 1. The Vandermonde system on Z then gives ν = ν₀.

   Hence E Tr S^{2k} = ∫ s^{2k} dν₀. Step 2 gives D_J = 0 for every |J| = k, so the tuple satisfies all order-k identities and is a k-UM. By the equivalence in the base file, every S_σ has characteristic polynomial μ_{k,n}^r, so ‖S_σ‖ = λ.

6. **Conclusion.**
   - If max ‖S_σ‖ < λ, step 5 yields a k-UM with ‖S_σ‖ = λ, a contradiction. So max ‖S_σ‖ ≥ λ.
   - If max ‖S_σ‖ = λ, step 5 shows the tuple is a k-UM.
   - Conversely, a k-UM has ‖S_σ‖ = λ for every σ. ∎

**Caveat (vacuity).** Designolle–Farkas note that no k-UM with k > 3 and n > 2 is currently known. The corollary applies to any (k, k−1)-UM, which exist for example at (k, n) = (4, 3).

## OPEN: an unconditional trace inequality

**Question.** Does E Tr q(S) ≥ 0 hold for every equal-rank tuple, without the subtuple hypothesis, with q as in step 3?

If it holds, it is a natural route to an arbitrary-rank version of Designolle–Farkas Theorem 9 for all k. That deduction has not been written out. Without the hypothesis, step 3 no longer applies, and the equality case would need a separate argument.

**Evidence (diagnostics only, not proof).** A numerical local search over random tuples found no negative value of E Tr q(S)/d at

  (k, n, r) ∈ {(2,3,1), (3,3,1), (3,3,2), (4,3,1), (3,4,1), (4,4,1), (5,3,1)}.

At (3, 3) and (4, 3) the minimum found was 0, up to round-off. No k-UM exists there, so any proof must allow equality off the k-UM locus. At (3, 4, 2) the Hadamard–Clifford triple attains 0, but the search did not find it, so the search is weak.

Also **OPEN**: existence of a k-UM with k ≥ 4 and n ≥ 4.
