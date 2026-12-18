# Universal Engine methods applied to top-50 results, II

**Status: informal, for review.** These are handwritten proofs that have not been refereed or checked in Lean. The C++ programs in this folder are sanity checks only; they are not proofs. **This is the second round.** The [first round](../UniversalEngineTopFiftyCrossings/README.md) is a separate package. Each note here takes an open question left by the first round or by a recent repository addition and attacks it with a Universal Engine method.

## Results

| Note | Main theorem | Builds on | Status |
| :--- | :--- | :--- | :--- |
| [EdgeDeterminantsBilinearRank](EdgeDeterminantsBilinearRank.md) | Take any graph G and the 2×2 determinants x_a y_b − x_b y_a, one for each edge ab. For every field, their bilinear rank (tensor rank) is exactly \|E\| + \|V\| − c(G), and the same count holds division-free over every nonzero commutative ring. This proves Conjecture A of the first round in the bilinear model; the smallest open cases come out as C₅ = 9, bowtie = 10 and K₄ − e = 8. Second theorem: in characteristic ≠ 2, if −1 is not a square (ℚ, ℝ, F₃), the pairwise dot products of m plane vectors need at least C(m,2) + m − 1 multiplications. If √−1 is in the field, C(m,2) + 1 suffice. | MinorsOfTwoRowMatrices, InnerTwoMatrixProducts | PROVED. The model with divisions is OPEN, reduced to a single configuration. |
| [RationalRankSmallFormats](RationalRankSmallFormats.md) | Rank of 2×b×c tensors (pencils) is given exactly by n + m − ρ + δ_F(T). That formula is classical (Grigoriev, Ja'Ja'); the new part is a module-theoretic proof valid over every field. Pencil rank is decidable exactly over fields where splitting into distinct linear factors is decidable. Over ℚ, rank ≤ 4 is decidable outside format 3×3×3. In one explicit integer family T_{a,b} of format 17×3×14, rank over ℚ is at most 17 exactly when y² = x³ + ax + b has positive Mordell–Weil rank. | FixedFormatRationalTensorRankIsUndecidable, TensorRankOverFunctionFieldsOfPositiveCharacteristic | PROVED. The least r for which rank ≤ r is undecidable is OPEN. |
| [HalfSliceSubrankBound](HalfSliceSubrankBound.md) | A half-slice upper bound on subrank and border subrank, valid in every characteristic. It gives border subrank 1 for the W tensor, and ν ≤ Q ≤ border Q ≤ ⌊ν*⌋ for graph tensors, so both equal the matching number ν whenever ⌊ν*⌋ = ν. If a stated conjecture (TM) holds, order-three subrank and border subrank are APX-hard in every characteristic. | GeometricRankIsNPHard, ExactGenericBorderSubrank | PROVED; APX-hardness CONDITIONAL on TM |
| [ThreeHeapGamesExptimeHard](ThreeHeapGamesExptimeHard.md) | Deciding the outcome of a three-heap invariant game, with the move set and position given in binary, is EXPTIME-hard. If some positive weight makes every move non-increasing, the outcome is computable. With two heaps, undecidability is possible only for move sets containing a crossing pair (p₁,−p₂), (−q₁,q₂) with p₁q₂ > p₂q₁. | FourHeapInvariantGameWithUndecidableOutcome | PROVED. Whether three heaps, or two heaps with a crossing pair, can be undecidable is OPEN. |

## Open questions

- Conjecture A for programs that may divide. Whether anisotropic K₄ costs 9 or 10.
- The least r for which rank over ℚ ≤ r is undecidable. Rank ≤ 4 in format 3×3×3. The cases r = 5 and r = 6.
- Conjecture TM: border subrank ≤ ν(support) for tensors with tight support. Additivity of border subrank on factor-critical graph tensors.
- Larsson–Wästlund's third question for three heaps.

## Credits

The inputs are the repository notes named above and the cited works of Grigoriev, Ja'Ja', Fröhlich–Shepherdson, Jurdziński–Laroussinie–Sproston, Larsson–Wästlund, Petrank and Kopparty–Moshkovitz–Zuiddam. A related link between tensor rank and Mordell–Weil ranks, via the Lind–Reichardt curve, appears in the repository package TensorLocalGlobalAndPadicClosures. Order-three subrank NP-hardness at exact thresholds, and APX-hardness in order ≥ 4 and in characteristic 2, are already in the repository (DiagonalTensorComplexity, ComplexityBridges). The project treats Bhargava–Burungale (arXiv 2611.16130) as established.
