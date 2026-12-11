# arXiv crossover, December 2026: index

Status: informal, not independently audited. This is an index; the proofs are in the linked packages.

About 8,900 new arXiv listings (November 10 – December 10, 2026) in math.NT, math.AG, math.LO, cs.LO, cs.CC, math.AT, math.GT, math.KT, math.GR, math.CO, math.DS and math.MG were screened against the Manin/Ganz decidability results. Roughly 60 papers were read in full and about 60 combinations were tested; most were killed as already in the source, trivial, or dependent on unproved steps. Six theorems survived. They are ranked below by how far outside the decidability niche they reach.

| Rank | Package | Headline | Main inputs | Main risk |
|---|---|---|---|---|
| 1 | [VectorFieldProblemUndecidable](../VectorFieldProblemUndecidable) | For closed simply connected smooth manifolds of even dimension m ≥ 6, "M has k independent vector fields" is c.e.-complete for even k with m/2 < k ≤ m−2, already on one homotopy type; decidable for even k ≤ m/2, odd k, k ≥ m−1. Smallest hard case: four fields on a 6-manifold. | SmoothImmersionCutoff; Manin–Weinberger | Hard half rests on the unaudited immersion cutoff |
| 2 | [HilbertTenthOverPerfectClosuresAndGenusZeroTowers](../HilbertTenthOverPerfectClosuresAndGenusZeroTowers) | H10 over 𝔽_q(t)^perf is undecidable for every p (p = 2 included), with or without the parameter t; same for radical, Artin–Schreier and maximal genus-zero towers. | Fehm arXiv:2612.11560 Thm 1.1 (uniform in u) | Fehm's theorem relies on an unrefereed companion |
| 3 | [FreeGenerationOfBraidsAndTheFourStrandWall](../FreeGenerationOfBraidsAndTheFourStrandWall) | Free generation by finitely many braids is decidable in B_n for n ≤ 3 and co-c.e.-complete for n ≥ 4; subgroup membership in B_4 is undecidable; transfers to Mod(S), Aut(F_n), SL_10(ℤ). | Yang–Zhang arXiv:2612.10525; Kazachkov arXiv:2611.37215; Kim–Koberda | Membership in B_4 may be folklore once Kazachkov is known |
| 4 | [WordEquationsWithLengthConstraintsRealizeEveryEnumerableSet](../WordEquationsWithLengthConstraintsRealizeEveryEnumerableSet) | DPRM for strings: S ⊆ ℕ^k is c.e. iff it is the length projection of one binary word equation with length equalities; transfers to F(a,b) with positivity and to non-commutative trace monoids. | Gambhir arXiv:2612.13897 | Reading of Ciobanu–Garreta Problem 1 flagged, not claimed |
| 5 | [FixedDegreeDimensionFreeInequalities](../FixedDegreeDimensionFreeInequalities) | Dimension-free nonnegativity of symmetric forms is Π⁰₁-complete at the single degree 1576 (788 on psd matrices; fixed-degree entanglement criteria too). | Debus–Schabert arXiv:2611.16690; Sun arXiv:2609.01594 | Explicit numbers depend on Sun's universal pair (4,47) |
| 6 | [HasseFailuresOfFixedShapeForms](../HasseFailuresOfFixedShapeForms) | For even d ≥ 14 and N ≥ 4n+1, rational solvability of forms of shape (d,N) is Σ⁰₁-complete and Hasse failures of that shape are Π⁰₁-hard, while having density zero in the Fano range. | Bhargava–Burungale arXiv:2612.08971; Browning–Zanoli arXiv:2611.33932 | Exact range of Browning–Le Boudec–Sawin taken as quoted |

## Open cells raised
- Vector fields in odd dimension (Kervaire semicharacteristic).
- Two braids in B_4 up to the explicit threshold; free generation in SL_3(ℤ) through SL_9(ℤ).
- H10 over K^perf for K of genus ≥ 1; the parameter-free case of 𝔽̄_p(t)^perf.
- The least undecidable degree for dimension-free symmetric inequalities, somewhere in [4, 1576].
- Smooth fixed-shape Hasse failures that are not recursively enumerable (would contradict Colliot-Thélène's conjecture).
- A single quadratic word equation with length constraints.

## Credits
All arXiv inputs are credited by authors, identifier and theorem number in the individual packages. The project side draws on the Hexagon papers of D. Ganz and the earlier packages in this repository.
