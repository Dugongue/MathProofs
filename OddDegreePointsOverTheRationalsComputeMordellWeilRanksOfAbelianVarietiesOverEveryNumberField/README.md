# Odd-degree points over the rationals compute Mordell–Weil ranks of abelian varieties over every number field

**Status: written proof, not independently audited.** §1 and §3 are unconditional. §2 uses the companion genus-one hub package. §4 quotes classical Brauer–Manin sufficiency theorems.

## Summary

Every number field K reduces its Sylow-field Hilbert tenth problem to the single field ℚ_(p), the fixed field of a Sylow pro-p subgroup of G_ℚ. For p = 2 that problem is odd-degree points over ℚ. This package gives the first lower bound for it.

**Theorem 1.** For every prime p and every number field K:

  rank of abelian varieties over K ≤_tt H10(K_(p)) ≤_m H10(ℚ_(p)).

The reduction needs no Selmer local conditions. Each class s in the finite group H¹(K, A[p]; S) gives a p-covering X_s, and X_s has a K-point iff s comes from A(K). Since the class of X_s is killed by p, X_s has a K-point iff it has a K_(p)-point (Springer for torsors).

**Theorem 2.** For every number field K and every single prime p, the genus-one hub g_K is Turing reducible to H10(ℚ_(p)). The hub covers ranks, Mordell–Weil groups, points on curves, two-unknown equations, three-left-unknown bilinear systems and surfaces of general type.

**Barrier.** A decision procedure for odd-degree points over ℚ would compute Mordell–Weil groups of all abelian varieties over all number fields.

**Theorem 3.**
- Zero-cycles of degree one: Z1(K) ≡_tt ⊕_ℓ H10(K_(ℓ)).
- The genus-one layer splits prime by prime: GO(K) ≡_tt ⊕_ℓ GO^{(ℓ)}(K).
- Z1(K) is at least as hard as g_K.

**Kill.** The proposed Springer candidates cannot give a Σ⁰₁-hard Springer class:
- decidable: torsors under tori, norm varieties, Châtelet surfaces, Severi–Brauer varieties, quadrics;
- not Springer in general: homogeneous spaces;
- not Springer: intersections of three or more quadrics.

A hard Springer class would refute Brauer–Manin sufficiency for zero-cycles on rationally connected varieties, or it would need torsors with infinite Ш[p^∞].

## What changed

- **SylowFieldsAreComputableWithDecidableRootSetsAndTheirHilbertTenthIsABirationalProblemThatDescendsToTheRationals:** gains its first lower bound for H10(ℚ_(p)).
- **ZeroCyclesOfDegreeOneLieAboveEverySylowFieldProblemAndChernNumbersPrimeToPForcePoints:** the Turing upper bound becomes a truth-table equivalence, and Z1 is placed above the genus-one hub.
- **TorsorsSeveriBrauerVarietiesAndPairsOfQuadricsSatisfyASpringerPrincipleOverSylowFieldsButIntersectionsOfFiveQuadricsDoNot:** its open search for a hard Springer class is narrowed to the classes listed above.
- **TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField:** its hub now has an upper bound by one Sylow field, for every prime.

## Open questions

1. Decidability or Σ⁰₁-hardness of H10(ℚ_(p)), for any p.
2. Is H10(ℚ_(p)) ≤_T RANK_AV(ℚ)? That is, does the abelian torsor fragment exhaust the problem?
3. A Σ⁰₁-hard class inside Spr_p(K), outside every Brauer–Manin-sufficient class.

## Credits

J.-J. Sansuc; M. Borovoi; J.-L. Colliot-Thélène, J.-J. Sansuc and P. Swinnerton-Dyer; J.-L. Colliot-Thélène and D. Coray; E. Schaefer and M. Stoll; B. Poonen and E. Schaefer; A. Fehm. Alpöge et al. (Dec 2026, confirmed), through the companion hub package. Bhargava–Burungale (arXiv 2612.08971).
