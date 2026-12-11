# Quaternionic sub-data exist outside unitary-division type

**Status: written proof, not independently audited.**

## Summary

The trap-field law (package UpstairsSpecialSetsAreH10OfTheTrapField) proved that the upstairs special set of a Shimura datum is Σ⁰₁-complete as soon as the datum contains a quaternionic sub-datum, and asked whether every datum does, including the exceptional E₆ and E₇ ones. The answer is a sharp dichotomy. Every Shimura datum contains a quaternionic sub-datum (a Shimura curve of quaternionic type) unless its noncompact simple factors are unitary groups SU(D, τ) of non-split central division algebras with an involution of the second kind. For those of odd prime degree there is no proper Shimura sub-datum of positive dimension at all. The positive half covers all E₆ and E₇ data, whatever their Tits algebras.

The mechanism is a root-theoretic criterion. A maximal torus, compact at every real place, whose Galois group moves one noncompact root α only to ±α, makes the root SL₂ rational and gives the Shimura curve. Such a torus exists, by a Galois-cohomological transfer argument, whenever α and its centralizer have full rank (condition (★)) or the form is inner. Type A is the only Hermitian type where (★) fails, and the counterexample shows the failure is real.

## The law

**Quaternionic sub-datum law.** Let (G, X) be a Shimura datum with dim X > 0 and G^ad F-simple.
1. If G^ad is not Res_{F/ℚ} SU(D, τ) with D non-split (type A, second kind), then X contains a Shimura curve of quaternionic type over F. Hence ∃⁺Th(ℂ, X^sp) is Σ⁰₁-complete with trap field F.
2. If G^ad = Res_{F/ℚ} SU(D, τ) with D a division algebra of odd prime degree, then G has no semisimple F-subgroups except 1 and G. So X has no Shimura subvariety of dimension strictly between 0 and dim X.

## Instance table (recovered results)

| # | Instance | How it is recovered | Source |
|---|---|---|---|
| 1 | Upstairs Σ⁰₁-completeness for Siegel, Hilbert–Siegel, orthogonal and unitary-Hermitian data | Theorem 4, types C, B, D, A with D split | round-2 package Theorem 9 |
| 2 | Compact Shimura curves: quaternionic data over any totally real F | the datum itself, type A₁ | round-2 package Theorem 7 |
| 3 | Fake projective planes contain no Shimura curves (totally geodesic curves) | Theorem 5, p = 3 | Prasad–Yeung; known for these surfaces |
| 4 | Arithmetic ball quotients of the second type have no proper totally geodesic subvarieties when the degree is prime | Theorem 5 | classical for ball quotients |
| 5 | Special points exist in every Shimura datum, through compact maximal tori | Lemma 1, the special point through T | Deligne |
| 6 | The polydisc decomposition Z = ½Z_α + (centralizing part) for a noncompact root | Lemma 1, non-triviality at v₁ | Harish-Chandra |

## New cases predicted and proved

1. **Every E₇ Shimura datum** (all F-forms) contains a quaternionic Shimura curve, so its upstairs special set is Σ⁰₁-complete (Theorem 4, inner case).
2. **Every E₆ Shimura datum**, including those with non-trivial Tits algebra, contains one. Here (★) holds through the A₁ × A₅ subsystem and the torus is elliptic at the bad split places (Theorem 4, outer case).
3. Orthogonal data of type D_n with n odd and the SO*(2n) data, with arbitrary local behaviour.
4. **Prime-degree second-type unitary data have no proper sub-data** (Theorem 5). So the quaternionic route is closed exactly there, and the type-A failure of (★) is not an artefact of the proof.

## Results

| Statement | Status |
|---|---|
| Lemma 1: a compact torus with Galois orbit of a noncompact root ⊆ {±α} gives a quaternionic sub-datum | PROVED |
| Lemma 2: an elliptic Weyl element fixing ±α exists under (★); (★) holds for B, C, D, E₆, E₇ and fails for A_n (n ≥ 2) | PROVED |
| Proposition 3: existence of the torus (Raghunathan's tori in quasi-split groups, Grunwald–Wang, Kottwitz's local–global formalism) | PROVED, relying on the cited theorems |
| Theorem 4: quaternionic sub-datum outside unitary-division type, so upstairs Σ⁰₁-complete, including all E₆ and E₇ | PROVED |
| Theorem 5: SU(D, τ), D of odd prime degree, has no proper semisimple subgroups | PROVED |
| Downstairs decidability for E₆ and E₇ data | CONDITIONAL on effective André–Oort as claimed in Hexagon 2612.01192 |
| Upstairs degree for second-type ball quotients | OPEN |
| Composite-degree unitary division data (local index ≥ 3 at a split place) | OPEN; index ≤ 2 sketched in a remark |

Score: 7/10. This is a structural theorem about Shimura varieties in its own right: which ones contain Shimura curves, with the exact exception class. It closes the main open question of the round-2 trap-field law for all exceptional data, and its negative half explains a known phenomenon for fake projective planes uniformly.

## Open questions

1. Is the upstairs special set of a second-type arithmetic ball quotient Σ⁰₁-complete? Is ℚ, or any number field, ∃⁺-definable from it? No sub-datum can help (Theorem 5).
2. Composite-degree unitary division algebras with a local index ≥ 3 at some split place.
3. Effective André–Oort for E₆ and E₇ without the announced inputs.

## Credits

Hexagon works:
- 2612.01192 "Effective and Uniform Generalized André–Pink–Zannier in All Pure Shimura Varieties" (D. Goel), used for the downstairs side of E₆ and E₇ data. It rests on statements announced by Alpöge and a collaborator.
- 2612.01220 "Effective Quantitative Oort–Torelli, Hyperelliptic, and Prym Unlikely Intersections" (D. Goel), and 2612.01229 (D. Goel), for the classical downstairs cases as in the round-2 package.

Also cited: P. Deligne (Shimura data, special points); Harish-Chandra (polydisc); R. Kottwitz (Math. Ann. 275, 1986; Galois cohomology of reductive groups); M. S. Raghunathan (tori in quasi-split groups, 2004); P. Gille; M. Borovoi; the Grunwald–Wang theorem; C. Landherr; J. Tits (Tits algebras); G. Prasad, S.-K. Yeung (fake projective planes); M. Bhargava, A. Burungale (arXiv 2612.08971, trap fields totally real).

Related packages: UpstairsSpecialSetsAreH10OfTheTrapField, UniformizationFlipsDecidabilityOfSpecialPoints, EffectiveAndreOortIsExistentialDecidability.
