# Torsors, Severi–Brauer varieties and pairs of quadrics satisfy a Springer principle over Sylow fields, but intersections of five quadrics do not

**Status: written proof, not independently audited.**

## Summary

Let K be a number field, p a prime, and K_(p) a Sylow p-field of K. Points of degree prime to p are exactly K_(p)-points; for p = 2 these are the odd-degree points. K_(p) is large, so ℤ is not Diophantine in it (Fehm). Hardness for odd-degree points therefore cannot come from a definition of ℤ. The remaining route is a class of varieties whose K_(p)-points are already K-points. We call this the **Springer property at p**, after Springer's theorem on quadratic forms. This package works out the route.

- **Theorem 1 (transfer).** If a computable class with the Springer property at p has a Σ⁰₁-hard K-point problem, then H10(K_(p)) is Σ⁰₁-complete. So are odd-degree points (p = 2) and "p ∤ index". If H10(K_(p)) is decidable, the K-point problem is decidable on every Springer class.
- **Theorem 2 (semiabelian torsors).** per | ind | per^{2g}. A torsor has a K_(p)-point iff the p-primary part of its class vanishes. Torsors whose class has p-power order are Springer. This covers plane cubics (p = 3), quartic 2-coverings and intersections of two quadrics in ℙ³ (p = 2). The torsor fragment of H10(K_(p)) is the p-primary Ш question, so a hard Springer class of torsors would need an infinite Ш[p^∞].
- **Theorem 3 (Severi–Brauer).** ind(A ⊗ K_(p)) = ind(A)_p. Hence SB_r(A) has a K_(p)-point iff ind(A)_p | r. This is decidable, and Springer when ind A is a power of p.
- **Theorem 4 (quadrics).** For p = 2, quadrics are Springer (Springer's theorem), and so are intersections of two quadrics (Springer over K(t) plus Amer–Brumer). So odd-degree points and rational points coincide on intersections of two quadrics. For p odd, every nonempty quadric or intersection of two quadrics has a K_(p)-point.
- **Theorem 5 (failure).** Over every K, a genus-one normal quintic in ℙ⁴ (an intersection of five quadrics) with index 5 has odd-degree points and no K-point (Clark's curves; per = ind in Ш). Over ℚ, Selmer's cubic re-embedded as a sextic in ℙ⁵ (nine quadrics) is another example. So the Springer boundary for intersections of r quadrics is: r ≤ 2 holds, r ≥ 5 fails, r = 3 or 4 is open. Intersections of many quadrics do have Σ⁰₁-complete K-points (Veronese re-embedding), but they are not Springer.

## What changed versus earlier packages

- **PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex.** Its Theorem D (genus one) is extended to all semiabelian torsors and to Severi–Brauer varieties. The no-ℤ-definition obstruction is turned into a positive criterion for hardness (Theorem 1).
- **SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals** (companion, same round). It reduces the problem to smooth projective varieties. This package classifies which natural classes transfer.
- Atlas rows F13 (odd-degree points) and V8 (index): still open. The table in Proof.md §6 lists the decidable and transfer fragments.

## Open questions

1. Is there a Springer class (at some p) with Σ⁰₁-hard K-point problem?
2. The Springer property for intersections of three or four quadrics at p = 2, for example canonical genus-five curves and K3 surfaces of degree 8.
3. Is the p-primary Ш question decidable without assuming finiteness of Ш?

## Credits

T. A. Springer; M. Amer and A. Brumer; S. Lang and J. Tate; J. W. S. Cassels; P. L. Clark; E. Selmer; G. Ivanyos and L. Rónyai; A. Fehm; D. Mumford. Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), through the Σ⁰₁-completeness of K-points on projective varieties.
