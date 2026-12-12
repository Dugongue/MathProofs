# Points of prime degree are undecidable, and divisibility-cofinal degree sets are decidable

**Status: written proof, not independently audited.**

## Summary

Fix a number field K and a set S of positive integers. The problem PtDeg_K(S) asks whether a polynomial system over K has a closed point whose degree over K lies in S. Every number field now has Σ⁰₁-complete H10 (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale 2612.08971). Using that, this package sorts the degree sets by the divisibility order:

- **Theorem A (maximal degree ⇒ hard).** Suppose some d ∈ S has no proper multiple in S. Then PtDeg_K(S) is Σ⁰₁-hard, and it is many-one Σ⁰₁-complete when S is c.e. The proof forces a fixed degree-d field L with one extra unknown t, a root of its minimal polynomial. A closed point of degree in S then has degree exactly d, with residue field ≅ L.
- **Corollary A.1.** Closed points of **prime degree** are undecidable over every number field. So are closed points of odd prime degree, of prime degree in an arithmetic progression, and of degree in {1} ∪ primes.
- **Theorem B (cofinal ⇒ decidable).** Suppose every e has infinitely many multiples in S, and S is decidable. Then PtDeg_K(S) is decidable, uniformly in K: the answer is yes exactly when the variety is positive-dimensional, or when it is finite with a closed point of degree in S. The key lemma is that a positive-dimensional variety has closed points of degree Ne for all large N (Riemann–Roch plus Hilbert irreducibility on a curve inside it). So deciding square degrees, composite degrees, degrees divisible by m, or non-rational closed points is decidable.
- **The rest (case iii).** This is S with no divisibility-maximal element that is still not cofinal: odd degrees, degrees prime to p, p-power degrees, squarefree degrees. For divisor-closed S the problem is H10 over the class of extensions of degree in S. Degrees prime to p give H10 of the Sylow p-field of K (companion package). **Odd degree remains open.**

## What changed versus earlier packages

- **AlgebraicPointsOfBoundedDegreeAreUndecidableForEveryDegreeBound**, open question 4 ("points of odd degree, points of prime degree, and other degree-unbounded classes with no maximal member"). Prime degree is now answered: it is Σ⁰₁-complete. The relevant boundary is not bounded versus unbounded but divisibility-maximal versus cofinal. Odd degree is reduced to one field (see the companion package).
- **HilbertTenthOverFamiliesOfNumberFieldsHasTheEnumerationDegreeOfTheSubfieldClosure**, open question 2. The field form of the prime-degree question already follows from that package's Theorem 2 (maximal members). The closed-point form, and the decidable cofinal half, are new.

## Open questions

1. Odd degree, degrees prime to p, p-power degrees, squarefree degrees: decidable or not? The first two are H10 of a large Sylow field, in which ℤ is not Diophantine.
2. An explicit unknown count for prime-degree points. This needs an unconditional count for H10 over a quadratic field, which is not known.

## Credits

Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971) for (★). D. Hilbert (irreducibility); Riemann–Roch; D. Mumford (curves through points). Companion package: PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex.
