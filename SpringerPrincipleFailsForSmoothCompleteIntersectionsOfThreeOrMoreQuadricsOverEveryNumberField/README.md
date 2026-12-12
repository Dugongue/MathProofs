# The Springer principle fails for smooth complete intersections of three or more quadrics over every number field

**Status: written proof, not independently audited.**

## Summary

Springer's theorem says one quadric with a point of odd degree has a rational point. Amer–Brumer extends this to two quadrics. Whether three or four quadrics behave the same way was left open in the earlier Sylow-field package. The boundary is exactly two.

**Theorem.** Let K be any number field, v any finite place, r ≥ 3 and r + 1 ≤ n ≤ 2r + 2. Then there is a smooth complete intersection X of r quadrics in ℙⁿ_K with:
- a closed point of degree 3;
- no K_v-point, and hence no K-point.

The construction has three steps:
1. Three explicit conics cut out a cubic point in a plane.
2. A π-adic perturbation in the remaining variables, using an anisotropic system over the residue field, gives local insolubility.
3. Weak approximation on a Grassmannian and Bertini yield a smooth global member.

**Corollaries.**
- **Springer boundary for intersections of quadrics:** r ≤ 2 holds; r ≥ 3 fails. This holds for scheme-theoretic intersections, for geometrically integral ones and for smooth complete intersections.
- Counterexamples include smooth canonical genus-5 curves (r = 3, n = 4) and degree-8 K3 surfaces (r = 3, n = 5).
- **Index one does not force a point:** these X have a zero-cycle of degree 1 and no K-point. For r ≤ 2 it does force one.
- **Local form:** over every p-adic field, three quadratic forms in 5 to 8 variables can have a common zero over the unramified cubic extension and none over the field.
- The failure is local, not of Ш type. So quadric intersections with r ≥ 3 cannot be used as a Springer class to prove hardness of odd-degree points.

## What changed

This updates TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot. Its open entry "r ∈ {3, 4} quadrics" is now closed: the property fails. The K3 row of ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints is also sharpened: K3 surfaces are not Springer at 2.

## Open questions

1. Smooth complete intersections of three quadrics in ℙⁿ with n ≥ 9. Here local insolubility is unavailable for large residue fields, so a counterexample would need a global obstruction.
2. Is there a Σ⁰₁-hard class inside Spr_2(K)? See the companion package on Mordell–Weil ranks and Sylow fields.

## Credits

T. A. Springer; M. Amer; A. Brumer; A. Pfister; U. First (arXiv 1909.07135); P. L. Clark. Alpöge et al. (Dec 2026, confirmed) and Bhargava–Burungale (arXiv 2612.08971) give the surrounding programme; they are not used in the proof.
