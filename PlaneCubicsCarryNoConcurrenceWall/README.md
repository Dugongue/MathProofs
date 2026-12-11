# Plane cubics carry no concurrence wall

**Status: informal, not independently audited.** All statements are proved in Proof.md from the classical chord–tangent law and the abelian-group decision procedure of MenelausFramesAndTheAbelianRow. Corollary 3.1 is proved, and its halting set is described through the rank-0 case of BSD, which is a named hypothesis and is not assumed.

## Question

The Desargues Δ = 3 theorem (DesarguesForcingAndTheConcurrenceWallAtThree) says faithful realisability of point–line schemes in P²(K) with point-degree 3 already carries the whole existential theory of K. Over ℚ this is undecidable (Bhargava–Burungale). What happens when every point is required to lie on a fixed elliptic curve E, or on any plane cubic?

## Answer

The wall disappears at every degree. On a cubic, collinearity of three distinct points is the linear relation P + Q + R = 0 in the group of the cubic. So realisability is a linear system with disequations over that group. For an elliptic curve over ℚ, the only arithmetic input is one bit: whether rank E(ℚ) > 0.

| | Statement | Status |
|---|---|---|
| Thm 1 | Abel reduction: S is realisable on E(K) (K infinite, E in Weierstrass form) iff its lines have ≤ 3 points and an explicit conjunctive existential sentence φ_S in 3-term sums holds in (E(K), +). The reduction is O(N³). | proved |
| Thm 2 | If E(K) ≅ T ⊕ ℤ^r, realisability depends only on (T, [r > 0]) and is decidable from these. For fixed E it is in NP, and in P when T ∈ {0, ℤ/2}. | proved |
| Cor 2.2 | **No wall on a cubic:** for each fixed E over a number field, a global function field, or ℂ(t), CUB_E is decidable for all point-degrees. In P²(ℚ), degree 3 is undecidable. Over ℂ, ℝ, ℚ̄ and p-adic fields CUB_E is decidable through Szmielew invariants, and over ℂ it does not depend on E. | proved |
| Thm 3 | **The rank bit:** a fixed 18-point scheme S\* (labels ±1..±9, lines = zero-sum triples) is realisable on E(ℚ) iff rank E(ℚ) > 0, by Mazur's bound \|E(ℚ)_tors\| ≤ 16. Uniformly, CUB_ℚ ≡_T {E : rank E(ℚ) > 0}, using one truth-table query. | proved |
| Cor 3.1 | One always-correct algorithm decides CUB_ℚ on every E with rank > 0 or L(E, 1) ≠ 0 (Gross–Zagier–Kolyvagin plus modularity). It fails to halt only on a counterexample to the rank-0 case of BSD. | proved |
| Cor 3.2 | Over global function fields, the rank bit is decided wherever T¹ holds (rational, K3, Ulmer curves). Over ℂ(t), rank = ρ − 2 − Σ(m_v − 1) and the bit is decided for χ ≤ 2. | proved, using our cited packages |
| Prop 4.1 | Singular and reducible cubics give the rest of the abelian row: cuspidal → K⁺ (in P), nodal → K^× or a norm torus, triangle → Menelaus schemes, three concurrent lines → additive frames. | proved, group laws cited |

## Reading

MenelausFramesAndTheAbelianRow found that the frame geometries built on K^× and K⁺ have no wall. Those frames are exactly schemes supported on degenerate cubics: a triangle and three concurrent lines. This package completes the row with the smooth and irreducible singular cubics. Every plane cubic carries a commutative group in which collinearity is linear, and schemes confined to a cubic never reach the field. The wall needs points off every cubic, where addition and multiplication interact (von Staudt, AGL₁).

For elliptic curves the new phenomenon is uniformity. For each fixed curve, realisability is decidable. Uniformly over all E/ℚ it is exactly as hard as deciding whether the rank is positive. That is a Σ⁰₁ set, decided wherever the rank-0 case of BSD holds.

## Prior art

- The chord–tangent group law and its singular forms (Silverman, AEC III.2).
- Configurations on cubics as subsets of a group: Green–Tao (arXiv 1208.4714) for the orchard problem; Sylvester–Gallai extremisers on cubics; our BigLineBigCliqueStatusAndFieldFreeAnalogues (cubic group sets).
- Szmielew's decidability of theories of abelian groups.
- Mazur's torsion theorem; Gross–Zagier, Kolyvagin; Wiles, Breuil–Conrad–Diamond–Taylor.
- Our packages: DesarguesForcingAndTheConcurrenceWallAtThree, MenelausFramesAndTheAbelianRow, ExistentialTheoriesAsAgesAndTheLimitsOfWalls (the wall belongs to the geometry; this package is a clean instance), CurveLayerOverGlobalFunctionFields, HilbertTenthForCurvesOverCtAndPicardNumbers.
- The reduction of collinearity on a cubic to group equations is classical. Its use for realisability of schemes and the rank-bit equivalence were not found in a light search.

## Open questions

1. For fixed E/ℚ with |T| ≥ 3, is CUB_E NP-complete? Upper bound NP. The colouring gadget of the Menelaus case needs relations x^m = 1, which 3-term sums do not supply directly.
2. How many points off the cubic are needed to bring back the field? Every configuration with all but k points on E: for which k does point-degree 3 become Th_∃⁰(K)-hard? One partial answer: if every free point is determined by chords of E, the realisation space is a constructible subset of Eⁿ. Realisability is then decidable relative to Mordell–Weil given effective Faltings cosets (EffectiveMordellLangForFinitelyGeneratedGroups, Cor 2, under the announced statement it uses).
3. Two declared cubics through nine common points (the Cayley–Bacharach question of RankExcessWallLawForBlockGeometries): does that reach the field?
4. Points on a smooth plane quartic: collinear quadruples satisfy P + Q + R + S ~ H in the Jacobian, a single linear condition; triples are not linear. Is there a wall?

## Credits

G. Desargues; K. G. C. von Staudt; J. H. Silverman; B. Green, T. Tao; W. Szmielew; B. Mazur; B. Gross, D. Zagier; V. Kolyvagin; A. Wiles; C. Breuil, B. Conrad, F. Diamond, R. Taylor; M. Bhargava, A. Burungale; T. Shioda; D. Ulmer; B. Poonen, D. Testa, R. van Luijk.
