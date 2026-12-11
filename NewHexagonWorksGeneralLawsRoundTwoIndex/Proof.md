# General laws from the newest Hexagon works, round 2 (2612.01193–01270), ranked

Status: this indexes six packages. Each is a written proof that has not been independently audited. One law reaches the 7 band.

Round 2 continues [NewHexagonWorksGeneralLawsIndex](../NewHexagonWorksGeneralLawsIndex/), the six laws of round 1. Every package here crosses at least two new Hexagon works with each other, or crosses one new work with a result from a different field. It also settles or advances an open question left by round 1.

## Ranking (score: 10 = a famous problem settled, 7–8 = a standing question many would cite, 5–6 = a named specialist question)

| # | Package | Law | Status | Score |
|---|---|---|---|---|
| 1 | [UpstairsSpecialSetsAreH10OfTheTrapField](../UpstairsSpecialSetsAreH10OfTheTrapField/) | **General uniformization flip law.** On the covering space, the positive-existential theory of the special set is equivalent to Hilbert's tenth problem over a "trap field". On the quotient it is decidable if and only if André–Oort (or Manin–Mumford) is effective. Two new mechanisms produce the trap field: a descent trap through anisotropic conics, which covers compact Shimura curves over every totally real field and quaternionic, anisotropic orthogonal, unitary and Hilbert–Siegel data; and a ratio trap for semiabelian exponentials, which defines ℚ unless the group is isogenous to a power of a CM elliptic curve, in which case the theory is exactly H10 of the CM field | Covering side PROVED (with Bhargava–Burungale). Quotient side unconditional for tori, abelian varieties and Y(1)ⁿ. Shimura cases CONDITIONAL on Hexagon 2612.01192 / 01220 / 01229. Mixed Shimura OPEN | 7 |
| 2 | [PurePairsAreEquivalentToLogRank](../PurePairsAreEquivalentToLogRank/) | The log-rank conjecture holds if and only if every graph of adjacency rank r has a pure pair of size n·2^{−polylog r}. With 2612.01226, such graphs have pure pairs of size n·2^{−O(r^{1/3} log⁷ r)}. On low-rank graphs the Hoffman, inertia and Ando–Lin bounds from 2612.01265 are all at most r | Equivalence PROVED. The cube-root case uses 01226 as a named input. The independent-set step is implicit in Beniamini–Linial–Shraibman | 6 |
| 3 | [QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ](../QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ/) | ℤ = {x : j(i+x) = 1728 and j(ρ+x) = 0}, so the existential theory of (ℂ, graph of j) is undecidable. In q-coordinates, the CM points are decidable, so the flip already happens at the quotient by U(ℤ) | Graph of j PROVED. q-coordinates CONDITIONAL on Schanuel ("true" answers are unconditional) | 6 |
| 4 | [FppfObstructionsLiveOffTheCurvilinearLocus](../FppfObstructionsLiveOffTheCurvilinearLocus/) | Over an absolutely integrally closed local ring, a finite free algebra with a curvilinear fibre factor has a section. Consequences: Gorenstein covers of rank at most 3 always split, so Low's syntomic question (2612.01253) can first fail in rank 4, and there are obstructions in every rank n ≥ 3 | PROVED | 5 |
| 5 | [SharpConstantTiersAlgebraicNetComputableOneSided](../SharpConstantTiersAlgebraicNetComputableOneSided/) | Sharp constants fall into three tiers: algebraic (Thomson, Tammes, Riesz with rational s; 2612.01219), net-computable (real, complex and PSD Grothendieck constants; Werner threshold in [0.69193, 0.69414) via 2612.01243), or one-sided (the incompatibility visibility constant of Hexagon 2612.00398 is right-c.e.) | PROVED. The fixed-rank Grothendieck step is close to Hirsch et al. and Raghavendra–Steurer | 4.5 |
| 6 | [RiemannCriteriaWindowAtRamanujanConstant](../RiemannCriteriaWindowAtRamanujanConstant/) | Robin-type criteria σ(n)/n < e^γ log log n + E(n) are equivalent to the Riemann hypothesis exactly in a window that is sharp at both ends at Ramanujan's constant 1.3932. A new equivalent: RH ⇔ σ(n) < e^γ n log log n − n/√log n for all large n | PROVED. The restriction to colossally abundant numbers uses Robin's oscillation | 4.5 |

## Status of round 1's open questions
- **q-coordinates (partial quotient by U(ℤ))**: decidable under Schanuel (package 3).
- **Compact and anisotropic Shimura data on the covering space**: Σ⁰₁-complete (package 1).
- **Existential theory of (ℂ, graph of j)**: undecidable (package 3).
- **Do large pure pairs imply log-rank?** Yes, up to one log factor in the exponent (package 2).
- **Strong no loop over ℝ; μ = 2 on Mahler values**: not reached.

## Killed in round 2
- "Every intermediate cover flips": the U(ℤ) quotient is already decidable under Schanuel.
- "Σ⁰₁-complete for all abelian exponentials": CM powers reach only H10(K).
- RH as a single Π⁰₁ law: this only renames Davis–Matiyasevich–Robinson.
- "Absolutely integrally closed local domain ⇒ fppf-local": proved by Schröer, 2017.
- Density collapse for Lip₀ and Cᵏ spaces: this only renames Pełczyński decomposition.
- A misère-quotient × communication law, reductions of pure pairs to Nisan–Wigderson, and 2^{O(s^{1/3})} coset colourings.

## Caution
Hexagon 2612.01223 classifies property (T) for mapping class groups. An earlier preprint by Andersen (arXiv 0706.2184) claims that mapping class groups lack property (T). Treat 2612.01223 as disputed until this is reconciled.

## Open questions
- Does every Shimura datum, including E₆ and E₇, contain a quaternionic sub-datum? This would make the covering side Σ⁰₁-complete everywhere.
- Is H10(K) undecidable for imaginary quadratic K? This would settle the CM-power exponentials.
- Mixed Shimura varieties; Siegel q-coordinates; a Σ⁰₁ upper bound for the graph of j.
- Remove the extra log r in the pure-pair equivalence; F₂-rank, sign-rank and minrank versions.
- Is K_G(3) algebraic? Is the incompatibility visibility constant computable?
- A rank-4 syntomic obstruction over an absolutely integrally closed ring.

## Credits
Hexagon works 2612.01192, 01194, 01203, 01219, 01220, 01223, 01226, 01228, 01229, 01243, 01253, 01258, 01265, and their authors. Also: Bhargava–Burungale (arXiv 2611.16130); Scanlon (arXiv 2508.17485); Beniamini–Linial–Shraibman (arXiv 2405.07337); Schröer; Wood; Robin; Lagarias; Ramanujan; Hirsch et al.; Raghavendra–Steurer. Announced results of Alpöge et al. are used as named inputs.
