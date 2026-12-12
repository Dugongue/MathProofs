# Odd-degree points on curves of odd genus are the period of the Picard torsor, and bounded-degree points are computable below half the gonality

**Status: written proof, not independently audited.** Section 3 uses the confirmed effective Faltings statement of Alpöge et al.

## Summary

Fix a number field K, a prime p, and the Sylow p-field K_(p). Points of degree prime to p are exactly the K_(p)-points. This package settles how that problem looks on curves.

**Theorem 1 (period theorem).** Let C/K be a curve of genus g ≥ 1, and assume p is odd or g is odd. Then C has a point of degree prime to p if and only if p does not divide the period of the Jacobian torsor Pic¹_C.

For odd genus this makes odd-degree points a K-point question on a Jacobian torsor of 2-power class. Such a torsor is a Springer torsor, so the problem reduces to membership in the 2-primary part of Ш(J/K). Index and period of a curve therefore have the same prime divisors, with one possible exception: the prime 2 when g is even. In that case a 2-primary Brauer obstruction remains.

**Theorem 2 (bounded degree).** Suppose the geometric gonality of C exceeds 2d. Then the closed points of degree ≤ d are finite and computable, uniformly in K. The proof uses the confirmed effective Faltings theorem together with the Abramovich–Harris coset argument.

**Theorem 3 (lower bound).** There is a computable cyclic triple cover C′ → C taking genus-one curves to curves of odd genus ≥ 5, such that C has a point of odd degree iff C′ does. So odd-degree points on curves of odd genus are at least as hard as the 2-primary genus-one layer. By the companion rank package, that layer already computes Mordell–Weil ranks of elliptic curves over K.

**Lemma.** For every smooth commutative algebraic group G, a G-torsor whose class has p-power order is Springer at p. This includes tori, and so extends the semiabelian case.

## What changed

- **TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot:** the semiabelian torsor theorem now covers all commutative groups, and curves of every genus are added.
- **R6 open item "odd-degree points on curves of genus ≥ 2":**
  - genus odd: the item is now the 2-primary period problem;
  - degree windows below gon/2: decidable;
  - curves of genus ≥ 5: at least as hard as elliptic ranks;
  - even genus: still open.

## Open questions

1. Even genus with p = 2: is the residual 2-primary Brauer obstruction ever nonzero over K_(2), and is it decidable?
2. Degree windows at or above gon/2. Here W_d contains abelian cosets, and the problem needs Mordell–Weil data.
3. Decidability of odd-degree points on any infinite family of curves of odd genus with unbounded Jacobians, without assuming finiteness of Ш.

## Credits

Alpöge et al. (Dec 2026, confirmed): effective Faltings and effective Mordell. Bhargava–Burungale (arXiv 2612.08971). S. Lang and J. Tate; S. Lichtenbaum; P. L. Clark; D. Abramovich and J. Harris; G. Frey; G. Faltings.
