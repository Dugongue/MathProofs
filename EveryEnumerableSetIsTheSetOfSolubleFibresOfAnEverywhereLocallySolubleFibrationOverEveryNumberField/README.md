# Every enumerable set is the set of soluble fibres of an everywhere locally soluble fibration, over every number field

Status: written proof, not independently audited.

## Summary

Over every number field K, every computably enumerable set S ⊆ K^k is exactly the set of base points whose fibre has a K-point, for a fibration X → ℙ^k. Here:
- X is one smooth projective geometrically integral variety;
- every fibre over 𝔸^k(K) is everywhere locally soluble;
- every soluble fibre contains a K-unirational surface.

So the fibres that violate the Hasse principle form an arbitrary co-c.e. set. The natural questions about the Hasse principle in families then sit at exact levels of the arithmetical hierarchy: "every fibre satisfies the Hasse principle" is Π⁰₂-complete, and "only finitely many fibres fail it" is Σ⁰₃-complete. One fixed variety X* → ℙ^2 carries all of this along the lines {e} × 𝔸^1.

## Main theorems

**Theorem 1.1 (realisation).** For every K and k ≥ 1, there is a computable map e ↦ (X_e, ρ_e: X_e → ℙ^k) with the following properties:
- X_e is nice, of dimension μ_K(k) + k + 3, where μ_K(k) is the number of unknowns of a universal Diophantine representation over K;
- ρ_e(X_e(K)) = S_e, the e-th c.e. subset of K^k;
- every fibre over 𝔸^k(K) is everywhere locally soluble;
- each fibre over S_e contains a smooth K-unirational Châtelet surface;
- the fibres over a dense open subset of the base are nice.

There is also one fixed nice X* → ℙ^{k+1} with the same properties along the lines {e} × 𝔸^k.

**Theorem 2.2 (Hasse principle in families).** For pairs (X nice, ρ: X → ℙ^k) over any K:

| Question | Level |
|---|---|
| some fibre over 𝔸^k(K) has a K-point | Σ⁰₁-complete |
| every fibre over 𝔸^k(K) (or over ℤ^k) satisfies the Hasse principle | Π⁰₂-complete |
| only finitely many fibres fail the Hasse principle | Σ⁰₃-complete |
| infinitely many fibres fail it | Π⁰₃-complete |
| \|{soluble fibres}\| ∈ M | ≡_m {e : \|W_e\| ∈ M}, for every M with M ∩ ℕ computable (e.g. exactly one: d.c.e.-complete) |

The cardinality rows are unconditional. The corresponding statements for numbers of solutions of polynomial equations need finite-fold representations.

## What changed

- **FixedFamiliesOfVarietiesAndMovingInvariants, Theorem 1** (over ℚ and totally real fields; regular projective; possibly disconnected; no local solubility) is extended to every number field. The total space is now nice, and every fibre is everywhere locally soluble. That converts the index-set table into statements about the Hasse principle in families.
- **MurphysLawForTheTopologyOfRationalPoints, Theorem B** (value sets of morphisms are exactly the c.e. sets) now holds over every number field, with a nice source variety.
- **Poonen's Châtelet bundle** has exactly one Hasse failure among everywhere locally soluble fibres. Here the failure pattern is an arbitrary co-c.e. set.
- The construction is the encoding of SmoothProjectiveHassePrincipleIsManyOneCompleteInDimensionTwoAboveTheUnknownCount, applied to F(x, z)² − d(t² − t)². The extra unknown t keeps every slice nonconstant, so the one-place-at-infinity argument gives local points on *every* fibre.

## Open questions

1. A rationally connected generic fibre. By Colliot-Thélène's conjecture and Harari's fibration results, the answer is expected to be no.
2. Smaller fibre dimension.
3. Every fibre nice, not only the general one.
4. Soluble fibres whose K-points are Zariski dense. This is the fibrewise-density question; see WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses.

## Credits

L. Alpöge et al. (Dec 2026, confirmed; effective Mordell). M. Bhargava, A. Burungale (arXiv 2611.16130, 2612.08971). B. Poonen (JEMS 2009). J.-L. Colliot-Thélène, J.-J. Sansuc, P. Swinnerton-Dyer. D. Harari. M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich. H. Hironaka.
