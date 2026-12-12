# Linearly many integrality tests suffice in every number field, so unknown counts are linear in the degree

**Status: written proof, not independently audited.** It answers the question "is τ = O(n)?" positively. Whether τ is bounded, and an absolute unknown count, stay open.

## Summary

The Bhargava–Burungale definition of ℤ in a number field (arXiv 2612.08971; with abc over every number field from Alpöge et al., Dec 2026, confirmed) passes through an integrality lemma (Lemma A.3). It asks that τ integer polynomials E_k(y) lie in a Pheidas predicate, and τ enters the unknown count linearly. The repository had 2 ≤ τ(F) ≤ n² − n + 1 for n = [F:ℚ], and τ = 2 for quadratic F.

**Theorem 3.1.** For every number field F of degree n ≥ 2, τ(F) ≤ 2n − 1. An explicit universally sound family is

- P_k = e_k(x_σ : σ ∈ Σ), k = 1, …, n, the elementary symmetric functions of the conjugate coordinates x_σ = Σ_j σ(ω_j) y_j;
- Q_k = e_k(σ(θ) x_σ : σ ∈ Σ), k = 1, …, n − 1, the same after twisting by one θ ∈ O_F that generates the h-th power of a prime above a rational prime splitting completely in the Galois closure.

The proof is a Newton-polygon argument at almost every place. A negative odd valuation of x_id shows up in some P_k unless the residues on its valuation block are closed under negation. Two such negation symmetries, one for x and one for θx, force a multiplicative relation Π_A σ(θ) ≡ Π_{A′} σ(θ) between disjoint sets of conjugates. The choice of θ rules out every such relation globally (the two products generate different ideals), so it fails at almost every place.

**Corollary 4.1.** ℤ is Diophantine in every number field K with at most c₀ + c₁(3n − 1)(u_ψ + 1) + c₂ω′(K) unknowns, n ≤ 4[K:ℚ].

**Corollary 4.2.** Under the two hypotheses of the n²-tests package (one uniform Pheidas formula; bounded-size Diophantine semilocal rings), HTP_{Cd}(K) is Σ⁰₁-complete for every K of degree d. Before, the bound was Cd².

## What changed versus earlier packages

- **QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField**: its n² (refined to n² − n + 1) tests are replaced by 2n − 1 for every degree ≥ 3; its open question "do O(n) tests suffice?" is answered yes. Its Corollary 4.2 becomes linear in the degree.
- **IntegralityTestsAreSoundExactlyWhenLocallySoundAndQuadraticFieldsNeedExactlyTwo**: its open question 1 (is τ O(n)?) is answered; its local criterion (Theorem 2.1) is the tool used here. Its exact value τ = 2 in degree 2 remains better than our 3 there.
- **UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate**: the binom(2n, n) term of its count is now 2n − 1.

No count over ℚ changes: the unconditional count over ℚ stays 27, and 22 holds only under the premises of the external 3k+8 selector.

## Open questions

1. Is τ(F) bounded independently of n? Is τ(F) → ∞?
2. An absolute unknown count N for all number fields: it needs bounded τ, a uniform Pheidas predicate, and bounded semilocal definitions.
3. Exact τ(F) for n ≥ 3.

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), for (★) and Lemma A.3. Chebotarev; Newton polygons. Repository packages named above.
