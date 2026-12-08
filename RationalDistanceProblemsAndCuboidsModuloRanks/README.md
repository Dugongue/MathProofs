# Rational distance problems and perfect cuboids, decided modulo Mordell–Weil ranks

**Status: written proof, not independently audited; uses statements announced without public proof and conditional literature discharged by them.**

## Question

Given finitely many rational points S = {P_1, …, P_r} in the plane, let J(S) be the set of rational points Q ∈ Q² whose Euclidean distances |Q − P_i| are all rational. Decide whether J(S) is empty, finite, of a given size, or infinite, uniformly in S. Same question for the perfect cuboid surface. Both problems are fragments of Hilbert's tenth problem over Q with r + 2 (respectively 7) unknowns.

Corvaja, Turchet and Zannier (Geom. Dedicata 219 (2025), arXiv:2403.02030) showed that the surface X_S governing J(S) is rational for r = 2, a K3 (Kummer) surface for r = 3, and of general type for r ≥ 4 points in general position. The conditional-literature catalogue of this repository records that Bombieri–Lang for that surface is now available (entry III.34). This package extracts the decision-theoretic content.

## Results

RANK(Q): the oracle "given an elliptic curve E/Q, return rank E(Q)", as in the repository package TwoUnknownEquationsAndMordellWeilRanks (which shows that existence of rational points on genus-one curves, and Mordell–Weil generators, are computable from it).

| # | Statement | Status |
|---|---|---|
| 1 | r ≤ 2: J(S) is Zariski dense in A² for every S | KNOWN (CTZ Thm 3.1) |
| 2 | r = 3: J(S) ≠ ∅ iff J(S) is Zariski dense iff a positive definite binary quadratic form q_S, computed from S, represents a nonzero rational square; hence decidable, by Hasse–Minkowski, unconditionally | KNOWN (CTZ Thm 1.1, 5.2) + KNOWN-IMPLICATION (decision step) |
| 3 | r ≥ 4, S containing four points in CTZ general position: J(S) = (finite computable set) ∪ (rational points of finitely many computable curves of geometric genus ≤ 1, projected to the plane). Hence "J(S) ≠ ∅", "#J(S) = k", "J(S) finite" and the list of J(S) when finite are all computable relative to RANK(Q), uniformly in S; J(S) is never Zariski dense | PROVED, CONDITIONAL on the announced BombieriLangHeights (`ProjectiveHeights.Special`) and EffectiveMordell, via the repository package PointsOffSpecialSubvarietiesDecidable |
| 4 | Exact threshold: r = 4 is the least number of centres at which "non-empty ⇒ dense" fails; for r ≤ 3 the counting ladder of J(S) has only the values 0 and ∞ (r = 3) or ∞ (r ≤ 2); for r ≥ 4 J(S) is never dense and all counting questions ("≥ k", "exactly k", "infinite") are decidable relative to RANK(Q) (instead of the Π₂/Σ₂ levels of general Diophantine counting) | PROVED (from 1–3) |
| 5 | The same statements over every number field F (Q ∈ F², distances in F), relative to RANK(F) | PROVED, same conditions |
| 6 | Perfect cuboid: there are an explicit height bound B and an explicit finite list of curves C_1, …, C_m of geometric genus ≤ 1 on the cuboid surface such that a perfect cuboid exists iff one exists of height ≤ B, or some C_j not contained in the degenerate locus abc·d₁d₂d₃ = 0 has a non-degenerate rational point. So existence is one finite search plus finitely many Mordell–Weil questions about explicit curves | PROVED, CONDITIONAL on BombieriLangHeights `ProjectiveHeights.Special` |
| 10 | General type needs no general position: for every r ≥ 4 pairwise distinct centres X_S is of general type (simple elliptic singularities over the circular points, discrepancy −1, absorbed by the order-2 vanishing of the line at infinity). So Results 3 and 5 hold for all distinct centres. Unit square: a point at rational distance from all four vertices exists iff one exists below an explicit height or on one of finitely many explicit curves of genus ≤ 1; i.e. the problem is a finite search plus finitely many Mordell–Weil questions | general type: PROVED; rest CONDITIONAL as Result 3 |
| 9 | Integral threshold r = 3: for any r ≥ 3 pairwise distinct centres the affine surface X_S is of log general type (the boundary singularities over the circular points are A₁ for r = 3, and κ̄ only grows under the finite maps X_S → X_{S'}); for r = 2 it is log Calabi–Yau. Hence, for every r ≥ 3 distinct centres (no general-position hypothesis), the S-integral points at S-integral distance from all centres are computable outright and not Zariski dense. CTZ (end of §8) record this degeneracy as predicted by Vojta's conjecture and not known | log GT: PROVED; decision and degeneracy: CONDITIONAL on `LogarithmicHeights.Special` + effective Siegel |
| 8 | Integral version, no oracle: for r ≥ 4 centres in O_{F,S}² containing four in CTZ general position, the points Q ∈ O_{F,S}² with all |Q − P_i| ∈ O_{F,S} form a computable set (finite, or a computed finite set plus explicitly parametrised genus-0 families), uniformly in (F, S, centres); no rank oracle is needed | PROVED, CONDITIONAL on the announced BombieriLangHeights (`LogarithmicHeights.Special`), via PointsOffSpecialSubvarietiesDecidable Result 3 |
| 7 | Uniform version: "every 4-subset of S in general position" can be replaced by "S contains one such 4-subset"; extra centres only cut the curves C_j by further square conditions, handled curve by curve | PROVED, same conditions |

For rational points nothing here makes either question decidable outright: genus-one curves remain, and no announced statement computes ranks. The integral version (Result 8) is decidable outright.

## Known versus new

- KNOWN: the surface types (CTZ; for cuboids van Luijk 2000, Beukers–van Geemen, Stoll–Testa arXiv:1009.0388); Bombieri–Lang ⇒ non-density (CTZ, Shaffaf, Tao); the decision procedure of PointsOffSpecialSubvarietiesDecidable; the rank reduction of TwoUnknownEquationsAndMordellWeilRanks.
- NEW here, as far as we found: the uniform decision statement for the rational-distance family relative to RANK, the exact threshold r = 4 in decision/counting terms, and the "finite search plus finitely many elliptic curves" formulation of the perfect cuboid problem. These are direct consequences once an effective Bombieri–Lang with computable exceptional set is available, and may be folklore.

## Weakest step

The geometry of X_S is taken from CTZ through a reading of the arXiv HTML version (r = 3: existence ⇔ density, Thm 1.1/5.2; r ≥ 4: general type, Prop. 7.2). The exact "general position" hypothesis of CTZ was not re-derived; Result 3 is stated for configurations satisfying it. Irreducibility of the cuboid surface is quoted. For Result 9 the weakest step is the local computation at the circular points (A₁ singularity, boundary of multiplicity 2 on the exceptional curve), written once; it is consistent with CTZ's integral density for two centres over Z[i] and Z[√δ] (their Thm 8.1, Prop. 8.2), where the surface is log Calabi–Yau.

## Open questions

1. Is RANK(Q) ≤_T RD, where RD is the family problem "J(S) ≠ ∅"? That is, do rational-distance problems encode Mordell–Weil ranks, as two-unknown equations do?
2. Which genus-one curves actually lie on X_S for r = 4 (lifts of lines and circles through the centres are the natural candidates)? If they all have computable rank, Result 3 becomes oracle-free on explicit sub-families.
3. Configurations with no four points in general position (many centres on a line or a circle).
4. Do the low-genus curves on the cuboid surface all lie in the degenerate locus? Then Result 6 says the perfect cuboid problem is a finite (astronomically long) search.

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (BombieriLangHeights, EffectiveMordell); full proofs not yet public. P. Corvaja, A. Turchet, U. Zannier (rational distances from given points). R. van Luijk; F. Beukers and B. van Geemen; M. Stoll and D. Testa (cuboid surface). J. Shaffaf; T. Tao; K. Ascher, L. Braune, A. Turchet (Erdős–Ulam under Bombieri–Lang). H. Hasse and H. Minkowski. Builds on the repository packages PointsOffSpecialSubvarietiesDecidable, TwoUnknownEquationsAndMordellWeilRanks and ConditionalLiteratureDischargedByAnnouncedStatements.

Proofs: [Proof.md](Proof.md).
