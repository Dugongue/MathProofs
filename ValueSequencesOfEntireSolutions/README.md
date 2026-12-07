# Value sequences of entire solutions

**Status: written proof, not independently audited.** Cited inputs: Forstnerič's Oka principle for ramified maps (Forum Math. 15 (2003), Theorem 2.1); the local–global principle of the companion package EntireSolutionsInSprayFibredFamilies; the transcendence-degree-one classification of EntireSolutionsOfTranscendenceDegreeOne (big Picard theorem for families); Noguchi's extension theorem where hyperbolically embedded families are mentioned.

## Question

Over entire functions of two variables with exponentials, Diophantine problems are Σ¹₁-complete because the ring splits into lines z₂ = n coupled to their neighbours, like a domino tiling of the plane (Harel: recurring domino Σ¹₁-complete; bounded strips decidable). Can polynomial systems over entire functions of **one** variable couple neighbouring sites at all? Test case: represent the golden-mean shift (0/1 sequences on Z with no two consecutive 1s) as the set of patterns (φ(n, s(n)))_{n∈Z} of entire solutions s.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Free interpolation: in a spray-fibred component carrying a solution, values at any closed discrete set of sites can be prescribed independently (jets at the finitely many bad points too). Value sets are products: no coupling. | proved |
| 2.1 | Sites from zeros of an unknown function (lattices, Weierstrass σ): the quotient O(C)/(g) is the product ring C^{zeros}; no coupling arises from the sites themselves. | killed as an encoding |
| Prop 2 | Pell spins: in a² − D b² = 1 with D an unknown entire function, each zero c of D carries a spin a(c) = ±1, a topological Z/2 invariant of the section near c; yet every spin pattern on every zero set occurs. | proved; encoding killed |
| Thm 3 | Fibre dimension ≤ 1: value sets on any discrete set are finite unions of products (Oka components) and of restrictions of polynomial solutions (hyperbolic components). | proved, given the cited classification |
| **Cor 4** | Fibre dimension ≤ 1: every representable pattern set lies in a finite union of eventually-constant products plus a countable set. The full shift is representable, **the golden-mean shift is not**. | proved |
| Thm 5 | Same conclusion in any fibre dimension when every component maps to a base whose entire sections are polynomial with spray-fibred fibres over each such section (covers pure Oka, pure hyperbolic, and twisted products). | proved, conditional on the stated hypotheses |
| §5 | Both arguments (encoding and invariant) break exactly on fibres of dimension ≥ 2 that are neither Oka over a rigid base nor rigid, e.g. families of log Calabi–Yau surfaces such as P² minus a smooth cubic. | analysis |

Single sharpest statement: **no system of fibre dimension ≤ 1 over entire functions of one variable represents the golden-mean shift**, while the full shift is represented by one free unknown. One-variable entire functions in these regimes carry only "products of local data" or "finitely many parameters", never nearest-neighbour constraints.

## Known vs new

Known: Oka principle with interpolation on discrete sets (Gromov, Forstnerič–Prezelj, Forstnerič), Weierstrass interpolation, the domino/tiling complexity results (Berger, Harel). Not found in the literature: the representability question for subshifts by entire solutions and the results above. The decidability of Hilbert's tenth problem over O(C) remains open; nothing here decides it.

## Open questions

1. Is the golden-mean shift representable by some system of fibre dimension ≥ 2 (necessarily through a component outside Theorem 5)?
2. Is every Oka (not necessarily spray-fibred) family free in the sense of Theorem 1?
3. Is there any one-variable mechanism coupling neighbouring sites, for instance through families of log Calabi–Yau fibres?

## Credits

- F. Forstnerič, Forum Math. 15 (2003) 309–328; F. Forstnerič and J. Prezelj, Math. Ann. 322 (2002), Math. Z. 236 (2001); M. Gromov, J. Amer. Math. Soc. 2 (1989).
- D. Harel, Effective transformations on infinite trees, with applications to high undecidability, dominoes, and fairness, J. ACM 33 (1986); R. Berger (1966).
- G. Buzzard and S. Lu, Algebraic surfaces holomorphically dominable by C², Invent. Math. 139 (2000). F. Campana, Orbifolds, special varieties and classification theory, Ann. Inst. Fourier 54 (2004).
- J. Noguchi, Publ. RIMS 21 (1985); Y. Imayoshi, Duke Math. J. 50 (1983).
- H. Pasten, arXiv 2406.12791; D. Chompitaki, N. Garcia-Fritz, H. Pasten, T. Pheidas, X. Vidaux, arXiv 2004.00612.
- Repository packages: EntireSolutionsInSprayFibredFamilies, EntireSolutionsOfTranscendenceDegreeOne, AnalyticCompletenessOfDiophantineProblemsInTwoVariables.

See [Proof.md](Proof.md).
