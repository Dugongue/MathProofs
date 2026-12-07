# Local–global principle along fibred towers

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over the ring O(C) of entire functions (coefficients in Q̄[z]) is open. The repository package EntireSolutionsInSprayFibredFamilies decides it for systems whose solution varieties are spray-fibred over the z-line, using Forstnerič's Oka principle for ramified maps. For a tower X → Y → C, where X → Y has Oka fibres and Y → C is a decidable family, is X → C decidable?

Answer. The tower principle holds in a precise local form. The bad points are no longer finite: they are the crossings of the base section with the horizontal degeneration locus, and they can be infinitely many. The naive version, which allows arbitrary ramification over Y, is equivalent to the full open problem. Classical multiplicity conditions along the degeneration locus can be removed by a root cover that keeps the fibre dimension.

## Results

| # | Statement | Status |
|---|---|---|
| §1 | Forstnerič, Forum Math. 15 (2003), Thm 2.1: hypotheses checked against the source. The bad set X_0 may be an **infinite** closed discrete subset of C | checked |
| Thm 2.2 | Local–global principle with infinitely many bad points. Suppose Z → C is a bundle with connected fibres and an elliptic submersion off a closed discrete T. Then Z has a holomorphic section iff it has a germ at every t ∈ T. Jets can be prescribed | proved |
| Thm 3.2 | **Tower principle.** Let X → Y be Oka-type (fibre bundle with connected elliptic fibres) off E ⊂ Y. An entire section s of Y lifts to X iff its germ lifts at every point of s⁻¹(E) | proved |
| Cor 3.3, 3.5 | Vertical E (over finitely many z): X is decidable over a spray-fibred base. Over a hyperbolic curve-family base it is decidable via a uniformity lemma, which is given only as a sketch | proved; (ii) uses the Lemma 3.6 sketch |
| Lemma 3.4 | Hensel openness: liftable germs form a jet-open set | proved (Tougeron's implicit function theorem) |
| Thm 4.3 | **Root-cover reduction.** Classical multiplicity conditions along horizontal components of E become fibre-dimension-preserving cyclic covers of the base. Afterwards only vertical conditions remain | proved, under the principality hypothesis (P) |
| Cor 4.4 | Fibre-dimension-one base, classical multiplicities, (P): decidable | proved; the hyperbolic case uses the Lemma 3.6 sketch |
| Prop 5.1 | **KILL.** A tower lemma allowing ramification over a horizontal locus (for example finite étale off a divisor) would decide all of H10 over O(C). Proof by Noether normalisation | proved |

## Known vs new

Known: Forstnerič's theorem; Tougeron's implicit function theorem; the lifting behaviour of arcs through multiple fibres (the orbifold picture of Campana); Weierstrass factorisation. New here, as far as we found: the use of the ramified Oka principle with an infinite bad set to obtain a local–global principle along a tower, the root-cover reduction, and the observation that the naive tower lemma is equivalent to the whole problem. No literature on decidability of H10 over O(C) beyond this repository was found.

## What the tower principle does and does not do

- Oka-type fibres over any base: only local conditions remain, at the crossings of the base section with the degeneration locus.
- Classical multiplicities: these are removed (Theorem 4.3), with the same fibre dimension.
- Non-classical lifting sets: these remain as conditions at infinitely many points. Example: a fibre with two crossing components of multiplicities 2 and 3, which allows crossing orders 2N ∪ 3N ∪ (2N₊ + 3N₊).
- Hyperbolic fibres over a base with transcendental sections: this case is untouched. It is the residual regime.

## Open questions

1. A complete proof of the uniformity Lemma 3.6 (parametric principalization).
2. Non-classical lifting sets on a non-hyperbolic orbifold base.
3. Towers with hyperbolic fibres over an Oka base (for example P² minus a smooth cubic, via its elliptic fibration); see EntireSolutionsInSurfaceFamilies.

## Credits

F. Forstnerič (Oka principle for ramified maps, Forum Math. 2003; subelliptic version, arXiv math/0110201); M. Gromov; J.-Cl. Tougeron; F. Campana (orbifold multiplicities); A. Strøm, W. Hurewicz (fibration lifting); E. Noether. Builds on the repository packages EntireSolutionsInSprayFibredFamilies, EntireSolutionsOfTranscendenceDegreeOne and UnconditionalPolynomialSectionsOfCurveFamilies.

Proofs: [Proof.md](Proof.md).
