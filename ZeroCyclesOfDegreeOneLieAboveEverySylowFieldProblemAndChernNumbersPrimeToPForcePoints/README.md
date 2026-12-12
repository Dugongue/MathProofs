# Zero-cycles of degree one lie above every Sylow-field problem, and Chern numbers prime to p force points

**Status: written proof, not independently audited.** Corollary 5.2 is a sketch.

## Summary

K is a number field, and K_(p) is its Sylow p-field. A K-variety X has a zero-cycle of degree one iff its index is 1. The decision problem Z1(K) is the zero-cycle row of the decidability atlas.

- **Theorem 1.** Z1(K) is Σ⁰₁. For every p, H10(K_(p)) ≤_m Z1(K), via X ↦ X ⊔ Spec F_p with F_p an Eisenstein extension of degree p. Conversely, Z1(K) ≤_T ⊕_p H10(K_(p)) ≤_T ⊕_p H10(ℚ_(p)). So Z1 is many-one Σ⁰₁-complete as soon as odd-degree points (or any single Sylow field) are hard. It is decidable iff the Sylow problems are decidable uniformly.
- **Theorem 2.** For smooth projective X, ind X divides every Chern number, for example χ_top and (−K_X)^n, and every degree of a projective embedding. If p does not divide one of these numbers, then X has a K_(p)-point. Examples:
  - del Pezzo surfaces: ind | gcd(d, 12), so d = 1, 5, 7 always have index one;
  - K3 surfaces: ind | 24 and ind | H², so they have K_(p)-points for every p ≥ 5;
  - curves: ind | 2g − 2.
- **Theorem 3.** On torsors under abelian varieties (genus-one curves included), generalised Severi–Brauer varieties, quadrics, intersections of two quadrics, and every Springer class, index one is equivalent to having a rational point. The hard families known so far contain conics, so their index divides 2. On them Z1 is exactly the odd-degree problem.
- **Theorem 4.** Curves: genus 0 is decidable. Genus 1 is the K-point problem, and the p-primary Ш question for K_(p). For genus g ≥ 2 only the primes dividing 2g − 2 matter.
- **Corollary 5.2 (sketch).** For genus-one curves over ℚ whose Jacobian has analytic rank ≤ 1, all Sylow-field point problems and Z1 are decidable. The inputs are Gross–Zagier–Kolyvagin and effective descent.

## What changed versus earlier packages

- **RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField** placed "index / zero-cycles of degree 1" at ≤ Σ⁰₁ with hardness open. This package gives the exact relation to the Sylow fields (many-one above each, Turing below the join) and its unconditional decidable and trivial regions.
- **PointsOfDegreePrimeToPAreHilbertTenthOverALargeSylowFieldAndDetermineTheIndex** showed ind ≡_T ⊕ H10(K_(p)). Here Z1 itself is related to the Sylow problems, the one-directional many-one reductions are made explicit, and the descent to ℚ_(p) is added.
- Atlas row V8: still "hardness open". It now reads Z1 ≥_m H10(K_(p)) for all p and Z1 ≤_T ⊕ H10(ℚ_(p)).

## Open questions

1. Is Z1(K) decidable, or Σ⁰₁-complete, for some K?
2. Is there a class with Σ⁰₁-hard K-points on which index one forces a rational point?
3. Odd-degree points on curves of genus ≥ 2.
4. A geometrically integral OR-gadget for the index.

## Credits

S. Lang and J. Tate; J. W. S. Cassels; P. L. Clark; T. A. Springer; M. Amer and A. Brumer; B. Gross and D. Zagier; V. Kolyvagin; C. Breuil, B. Conrad, F. Diamond and R. Taylor; J. Cremona, T. Fisher, C. O'Neil, D. Simon and M. Stoll; W. Fulton. Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (2612.08971), for context.
