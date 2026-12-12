# Integrality tests are sound exactly when locally sound, and quadratic fields need exactly two

**Status: written proof, not independently audited.** It is partial with respect to the general question: the number of tests is determined exactly only in degree 2.

## Summary

The Bhargava–Burungale definition of ℤ in a number field (arXiv 2612.08971) passes through an integrality lemma (Lemma A.3). From a Pheidas predicate Π, a Diophantine set containing ℤ with no negative odd valuations, it builds a Diophantine set containing O_F that keeps the parity property. It does so by asking that finitely many integer polynomials E_k(y) lie in Π. The number of such tests τ(F) enters the unknown count linearly. The repository had τ(F) ≤ n² − n + 1 for n = [F:ℚ], with no lower bound.

**Theorem 1.1.** In every number field the set Π_max of elements with no negative odd valuation is Diophantine (by (★)): z ∈ Π_max iff z𝔟² ⊆ O_F and z𝔟² + 𝔟 = O_F for some two-generated ideal 𝔟. So the largest Pheidas predicate exists, with empty exceptional set.

**Theorem 2.1 (local criterion).** A test family is sound for every Pheidas predicate iff it is sound for Π_max, iff at almost every place w it detects locally every negative odd valuation of a(y), for y ∈ F_w^n. The proof uses strong approximation to globalise a local counterexample while keeping every test value in Π_max.

**Theorem 3.1.** For every F of degree ≥ 2, one test never suffices. The proof splits on the parity of the degree of the test and uses its top form at primes split in an auxiliary field. Galois symmetry of the test provides an odd-multiplicity component of the top form other than {x_id = 0}.

**Theorem 4.1.** For quadratic F, the two tests u + u′ and (ωu + ω′u′)·uu′ suffice. So τ(F) = 2, against 3 before. Multiplying by the norm repairs the tie case, where u + u′ cancels.

## What changed versus earlier packages

- QuadraticallyManyPredicateTestsSufficeForIntegralityInEveryNumberField: its upper bound n² − n + 1 now has a matching lower bound of 2 in general, and is replaced by the exact value 2 in degree 2. Its open question 1 ("O(n) tests") is reduced by Theorem 2.1 to a purely p-adic problem.
- UnknownCountsForTheIntegersAcrossNumberFieldsReduceToOneIntegralityPredicate: the integrality predicate it asks for exists with V = ∅ (Theorem 1.1). It is not computable from F by this proof, and so it does not give an absolute unknown count.

## Open questions

1. τ(F) for n ≥ 3. Is it O(n)? Is it bounded?
2. A uniform lower bound τ(F) → ∞, which would show that the integrality lemma alone cannot give an absolute count.
3. The other two ingredients of an absolute count: a uniform Pheidas predicate, and bounded semilocal definitions.

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), for (★) and Lemma A.3. Strong approximation (Cassels–Fröhlich); Chebotarev.
