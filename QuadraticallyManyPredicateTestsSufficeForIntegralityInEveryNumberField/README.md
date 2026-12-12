# Quadratically many predicate tests suffice for integrality in every number field

**Status: written proof, not independently audited.** It improves a count from exponential to quadratic. No absolute bound is obtained.

## Summary

The Bhargava–Burungale definition of ℤ in a number field (arXiv 2612.08971) passes through Lemma A.3. That lemma turns a Pheidas predicate Π, a Diophantine set containing ℤ with no negative odd valuations, into a Diophantine set D ⊇ O_F with the same property. It does this by requiring every coefficient of the norm polynomial N_{F/ℚ}(1 + a(y)a(T)) to lie in Π, which is up to binom(2n, n) memberships for n = [F:ℚ]. The repository package UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate identified this as the exponential term in the unknown count.

**Theorem 3.1.** For every number field F of degree n and every Pheidas predicate Π over F, there is a computable Diophantine set D with O_F ⊆ D and no negative odd valuation outside the exceptional set of Π. Membership uses n unknowns, at most n² memberships in Π, and valuation-ring conditions at a finite computable set of places.

The tests are generic integer combinations of the T-coefficients of each degree m. Their number is bounded by the dimension n of the cone of squarefree monomial vectors (∏_{σ∈A} x_σ)_{|A|=m}. At an unramified place, the initial vector of the products ∏_{σ∈A} u_σ lies on the reduction of that cone. Outside a computable finite set of primes, a generic linear form does not vanish there, so it detects the least negative odd partial sum of valuations exactly as in the original proof.

**Corollary 4.1.** ℤ is Diophantine in every K with at most c₀ + c₁(n + n²)(u_ψ + 1) + c₂ω′(K) unknowns, n = [M_K:ℚ] ≤ 4d. The earlier bound had binom(2n, n) in place of n².

**Corollary 4.2.** Assume a single integer Pheidas formula works over every number field, and semilocal rings have bounded-size definitions. Then HTP_{Cd²}(K) is Σ⁰₁-complete for every K of degree d. Previously these hypotheses gave only C·binom(8d, 4d).

**Remark 3.2 (negative).** The n elementary symmetric functions e_m(u_σ), that is, the coefficients of the one-variable specialisation, do not give a sound test. Π ∪ {±x²} is still a Pheidas predicate, and over a quadratic field it accepts u = π^{−1}.

## What changed versus earlier packages

- **UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate**: its Theorem 1 term binom(2n, n) becomes n². Its Corollary 3, hypothesis (a), asked for an absolute-size D_F. That is still open, but the gap is now polynomial (n² Π-tests), not exponential.
- **TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField**: the improved D is computable from (F, Π, V), so the effective construction 𝒟 keeps its effectivity.

## Open questions

1. O(n) tests, or an absolute-size integrality predicate (hypothesis (a) of the count package).
2. An explicit bound for the extra bad set B, which comes from a Nullstellensatz certificate.
3. A uniform Pheidas formula (see ComputableDefinitionsOfTheIntegersAcrossNumberFieldsAreEquivalentToComputablePheidasPredicatesAlongOneTower).

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), through (★). The lemma improved here is Lemma A.3 of Bhargava–Burungale 2612.08971. Rumely (valuation rings); Poonen, Park (semilocal rings); Sun (eleven unknowns); Koymans–Pagano (rings of integers).
