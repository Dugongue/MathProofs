# Sylow fields are computable with decidable root sets, and their Hilbert tenth problem is a birational problem that descends to the rationals

**Status: written proof, not independently audited.**

## Summary

Let K be a number field, p a prime, and K_(p) a Sylow p-field of K: the fixed field of a Sylow pro-p subgroup of G_K. Points of degree prime to p (odd degree when p = 2), and the index of varieties, are Hilbert's tenth problem over K_(p) (companion package below). This package settles the effective and structural questions about K_(p) that come before decidability.

- **Theorem 1 (computable presentation).** Uniformly in (K, p), K_(p) is the union of an explicitly computed chain of number fields of degree prime to p over K. It is therefore a computable field.
- **Theorem 2 (root sets).** A polynomial over a finite level M_s has a root in K_(p) iff it has an irreducible factor of degree prime to p over M_s. So Root(K_(p)) is decidable and K_(p) has a splitting algorithm. Root data carry no information on geometrically integral varieties.
- **Theorem 3 (parameters).** H10 of K_(p) with parameters from K_(p) is many-one equivalent to H10 with coefficients in K.
- **Theorem 4 (descent to ℚ).** H10_K(K_(p)) ≤_m H10_ℚ(ℚ_(p)), uniformly in K. The two are equivalent, and K_(p) ≅ ℚ_(p), when p ∤ [K:ℚ]. The proof writes K_(p) = ℚ_(p)(θ′) with [K_(p):ℚ_(p)] equal to the p-part of [K:ℚ]. So **odd-degree points over every number field reduce to H10(ℚ_(2))**.
- **Theorem 5 (birational form).** H10_K(K_(p)) is many-one equivalent to the K_(p)-point problem for disjoint unions of smooth projective geometrically integral K-varieties. The ingredients are stratification, constant fields, resolution, largeness of K_(p) (points are Zariski dense once one exists), and Weil restriction. By Nishimura's lemma the answer depends only on the function field.

## What changed versus earlier packages

- **PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex**. That package left open (its question 3) whether ℚ_(p) and K_(p) are related beyond p ∤ [K:ℚ]. Theorem 4 answers it in one direction for every K. It also asked whether H10(K_(p)) ≡ Root ⊕ local data. Theorem 2 shows the root part is decidable and carries no information on geometrically integral varieties. So the question is entirely global, and the local part fails by that package's Corollary D.1.
- **H10EveryNumberFieldDecidabilityAtlas** (rows F13 and V8: odd-degree points, index). These rows now reduce to the single field ℚ_(p), on smooth projective geometrically integral varieties.

## Open questions

1. Is H10_ℚ(ℚ_(p)) decidable for some p? (Odd-degree points over ℚ: p = 2.)
2. Does H10_ℚ(ℚ_(p)) ≤_m H10_K(K_(p)) hold when p | [K:ℚ]?
3. Does the problem reduce to bounded dimension (for example to surfaces or curves)?

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), for context; the proofs here do not use (★). M. Fried and M. Jarden (splitting algorithms); F. Pop (large fields); A. Fehm (ample fields); O. Villamayor, E. Bierstone and P. Milman (algorithmic resolution); M. Nishimura; L. Ribes and P. Zalesskii (profinite Sylow theory).
