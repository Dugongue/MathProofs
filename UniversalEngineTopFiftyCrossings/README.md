# Universal Engine methods applied to top-50 results

**Status: informal, for review.** These are handwritten proofs that have not been refereed or checked in Lean. The C++ programs in this folder are sanity checks only; they are not proofs.

Each note pairs one method from the Universal Engine packages (UniversalEngineDiscovery, UniversalEngineTransfer, UniversalEngineTransport, UniversalEngineExistence) with entries from the December top-50 list.

## Results

| Note | Main theorem | Builds on | Status | Suggested rank |
| :--- | :--- | :--- | :--- | :--- |
| [ForwardRulesAmenableDirections](ForwardRulesAmenableDirections.md) | On a Bernoulli shift of any countable group, let the directions generate an amenable subgroup, or a free subgroup on those directions. Then a deterministic forward rule has a nonconstant solution exactly when the identity is a nonempty positive word in the directions. For amenable direction groups, ε-kernels exist for every ε > 0 but exact kernels never do; this answers Wang's Question 5.2 negatively in that case. Certified optima of the Engine contract are exactly 2-c.e., with a sharp mind-change bound. | FreeGroupForwardRules (#20), UniversalEngineDiscovery | PROVED | about 18–25 |
| [BorderRankInapproximability](BorderRankInapproximability.md) | Over every field, one polynomial construction makes it NP-hard to tell 0/1 tensors of integer rank at most r from tensors of border rank above ((3+ρ)/4)·r, where ρ is a vertex-cover gap on cubic graphs. Border rank is therefore APX-hard. Rank over ℚ is undecidable even when real and complex rank are promised to be at most r, while border rank over ℚ is decidable; this answers Bläser's Open Problem 2. | GeometryForecasts/Border.md (#8), UniversalEngineTransfer | PROVED (the explicit factor 577/576 depends on a quoted Berman–Karpinski constant) | about 12–25 |
| [OneExistentialUnknownThreshold](OneExistentialUnknownThreshold.md) | Over ℤ, a sentence ∀x₁…x_m ∃y P(x,y)=0 is decidable in any degree and is coNP-complete. ∀¹¹∃² is undecidable. Two existential unknowns is therefore the exact threshold over ℤ and over every ring of integers O_K, while over ℕ, ℚ and number fields one unknown already suffices. As a corollary, Z∖{0} is not defined by one existential unknown. | QuadraticSystemsInThreeUnknownsAreDecidable (#19), UniversalEngineTransfer | PROVED | about 20–30 |
| [MinorsOfTwoRowMatrices](MinorsOfTwoRowMatrices.md) | Computing all 2×2 minors of a generic 2×m matrix costs exactly C(m,2)+m−1 multiplications over every field, with or without division, and the bilinear rank is the same. Every graph's edge determinants cost at most \|E\|+\|V\|−c(G), with equality for forests, for unions of cliques and for several 2-core classes. There is a sign dichotomy against symmetric forms. | InnerTwoMatrixProducts (#28), UniversalEngineTransport | PROVED (general graphs OPEN) | about 25–35 |

## Open questions

- **Forward rules.** Is rigidity true for every direction group? Example: F₂ with directions a, b, ab. Is a positive kernel error equivalent to non-amenability?
- **Border rank.** Is there a hardness factor independent of the constants quoted from the PCP literature? Is border rank W[1]-hard in a parameter other than r?
- **Integer sentences.** What is the least m for which ∀^m∃² is undecidable over ℤ?
- **Edge determinants.** Conjecture A: every graph costs exactly \|E\|+\|V\|−c(G). The smallest open cases are C₅, the bowtie and K₄ minus an edge.

## Credits

The inputs are the repository notes named above, together with the cited works of Shitov, Bläser, Alimonti–Kann, Berman–Karpinski, Sun, Koymans–Pagano, Alpöge–Bhargava–Ho–Shnidman, Jones, Cohen, Ornstein–Weiss and Wang. The project treats Bhargava–Burungale (arXiv 2611.16130) as established.
