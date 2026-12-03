# Phase diagrams of tensor and isomorphism problems

**The idea.** [Complexity phase diagrams](../ComplexityPhaseDiagrams/README.md) treat a family of problems as a point in a parameter space, coloured by complexity class. Here the framework is applied to tensor isomorphism, group isomorphism, tensor rank and orbit problems. The knobs are the acting group, the field, the format, the class and exponent of a group, the rank bound, and exact vs approximate. In the other direction, tensor structure tests the general laws: it confirms some, refines others, and kills a few.

**Status.** Written proofs, not independently audited. Confidence ratings are the authors' own. Several results are conditional on stated hypotheses, such as TI-ETH-type lower bounds or P ≠ NP-type separations; each file states them. Literature cited from memory is marked **[mem]**.

## Files

| File | Contents |
|---|---|
| [IsomorphismGroupDiagram.md](IsomorphismGroupDiagram.md) | Tensor isomorphism under a group G, as (G, field, format) varies; classical "charge sheets", the three open corners SL, Ω and SU; Levi sections as the hardness criterion; triple junctions |
| [IsomorphismDials.md](IsomorphismDials.md) | Degree and balance as the order parameter (linear / forms / bilinear phases), Galois signatures, the class dial via Lazard, GI → TI dials, Holant indistinguishability by arity, ultrametrics |
| [RankAndDegenerationDiagrams.md](RankAndDegenerationDiagrams.md) | Rank, border rank and asymptotic rank as diagrams over (order, rank bound, field); the 2×2×2 field ladder; Galois blindness of the asymptotic spectrum; equivariant slice theorem; Landau law |
| [TensorAtlas.md](TensorAtlas.md) | Min-leg theorem; one universal band shared by seven tensor and isomorphism families; realisability of every countable decidable poset; the (class, exponent, p) atlas of p-groups |

## Main results

| # | Statement | Status |
|---|---|---|
| 1 | **Universal band.** Seven natural families share one diagram: 3-tensors by smallest leg, class-2 exponent-p groups, 2-step nilpotent Lie algebras, quadratic maps, J³ = 0 algebras, parabolic Levi blocks, coclass. The diagram is P, then an intermediate band, then TI-complete. Inside the band, block size 2^{(log N)^t} gives a strict order-embedding of (0,1) into the degrees | proof assuming TI has no 2^{k^{o(1)}} algorithm, 85% |
| 2 | **Min-leg theorem.** The degree of 3-TI on a format depends only on its smallest leg μ: time q^{μ²}·poly(N); P for μ ≲ √(log N / log q), TI-complete for μ ≥ N^ε | proof, 90% |
| 3 | **Three phases for orbit problems of products of GL's.** Degree ≤ 2 and balanced: module isomorphism, in P. Degree 2 and unbalanced: isometry, in P in odd characteristic. Any degree-3 summand: TI. The stabiliser component groups are trivial, (Z/2)^r and S_n | proof, 85% |
| 4 | **Galois blindness.** Degeneration over K̄ implies asymptotic restriction over K at polylog cost. So the asymptotic spectrum cannot separate K-forms, and asymptotic methods cannot decide tensor isomorphism over non-closed fields | proof, 85% |
| 5 | **Classical charge sheets.** Over F_q, the groups between [G₀,G₀] and G₀ for G₀ ∈ {GL, O, U, Sp} are all TI-hard. Each sheet collapses to TI iff its top does, leaving exactly three open corners: SL, Ω and SU. The spinor charge costs marker arity ≥ m(q−1)/2 (exactly 6 and 12 at q = 3, 5) | proof, 85% |
| 6 | **Realisability.** Every countable poset with decidable order embeds into the degrees of pure format restrictions of TI, strictly between P and TI-complete | proof under an almost-everywhere TI-ETH, 75% |
| 7 | **Levi sections decide hardness.** On parabolic, wreath and classical families, TI-hard ⟺ a GL_{n^{Ω(1)}} Levi section. Marker arity is only a one-sided ceiling | 80% |
| 8 | **2×2×2 field ladder.** The square class of Cayley's hyperdeterminant gives three cuts: exact rank 2 iff it is a nonzero square; border rank 2 iff it is a square; asymptotic rank always 2. Exact orbit counts over F_q were confirmed by computer for q ≤ 5 | proof, 92% |
| 9 | **Holant indistinguishability.** Deterministic P when every arity is ≤ 2, for any edge function; TOCI-hard from arity 3 | P side 90%, hard side 80% |
| 10 | **p-group atlas.** Over (class, exponent, p), there is exactly one TI-hard corner per prime: class 2, exponent p (exponent 4 at p = 2), and every fixed class 2 ≤ c < p. The open cells are exponent ≥ p² and class ≥ p, exactly where the Baer and Lazard correspondences stop | 85% |

## Laws tested

- **Confirmed.**
  - There are no NP-complete points in any isomorphism diagram unless PH collapses; TI is the ceiling.
  - The discrete Landau law: finitely-valued invariants such as rank, border rank, degeneration depth and quantum functionals have no critical points. A critical point needs an infinitely-valued invariant such as asymptotic rank.
- **Refined.**
  - Boundaries in isomorphism diagrams are bands with infinitely many natural intermediate degrees, not hypersurfaces (under TI-ETH-type hypotheses).
  - Triple points are smeared into the band corner.
  - An equivariant version of the slice theorem needs k − 1 slices for k-dimensional semi-invariant spaces, and zero for the hyperdeterminant and Strassen's degree-9 equation.
- **Killed.**
  - Subgroup inclusion is not a monotone axis: {1} ⊂ S_n ⊂ GL_n gives P, GI-complete, P.
  - The finite-basis theorem fails on profile axes, since the hard phase has no minimal element.
  - The W[1] clause of the defect-order law fails for isomorphism and for the rank dial.
  - Tame/wild is not the complexity boundary.
  - Cohen–Lenstra counts do not detect the phase.

## Notes for readers

- Results 2 and 3 overlap with the format-dichotomy statements in IsomorphismGroupDiagram.md and IsomorphismDials.md, which give independent proofs of the same thresholds.
- The border-rank decidability statement over F_q in RankAndDegenerationDiagrams.md (the "approximation inverts computability" item) may be superseded by known bounds on the approximation degree (Lehmkuhl–Lickteig and related work) if those extend to finite fields. That has not been checked.

## Open questions

- Is TI_SL (or TI_Ω, TI_SU) reducible to TI?
- Is Thin_μ solvable in q^{O(μ)}·poly(N)?
- Is the set of decidable rank bounds over Q finite, i.e. is there a fixed r with rank ≤ r undecidable over Q?
- Does asymptotic rank take finitely many values on each format? A negative answer is the only route to a critical point.
- Exponent-p groups of class ≥ p; class-2 exponent-p² groups.
