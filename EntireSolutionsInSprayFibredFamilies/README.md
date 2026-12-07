# Entire solutions in spray-fibred families

**Status: written proof, not independently audited.** Two cited inputs are not reproved: Forstnerič's Oka principle for sections of maps that are elliptic submersions away from a subvariety of the base (Forum Math. 15 (2003), Theorem 2.1), and algorithmic resolution of singularities in characteristic 0.

## Question

Hilbert's tenth problem for the ring O(C) of entire functions of one variable (language {0, 1, +, ·, z}, coefficients in Q̄[z]) is open. A polynomial system defines an algebraic family V → C (project to z), and entire solutions are holomorphic sections. Continuous sections are decidable (repository package ContinuousComplexFunctionsOneVariable). Oka theory (Grauert, Gromov, Forstnerič) says holomorphic sections behave like continuous ones when the fibres are flexible enough. How much of the problem does that decide, and what is left?

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 3.1 | An entire solution lies, off finitely many points, in one horizontal component W whose generic fibre is geometrically irreducible. | proved |
| **Theorem A** (local–global principle) | If W is *spray-fibred* (fibre-dominating holomorphic sprays over small discs in C minus a finite set B), then W carries an entire solution iff W has a holomorphic local section germ at every point of B. Jets at B can be prescribed to any finite order. | proved, citing Forstnerič 2003 |
| Proposition B | A germ at b exists iff a normal-crossings resolution of W has a multiplicity-one component over b; equivalently iff W has a formal (or algebraic) power series point at b lying generically on W. | proved (classical criterion, proof included) |
| **Theorem C** | H10 over O(C) is decidable for the class of systems whose candidate components are all spray-fibred (promise problem). Without the promise the algorithm is a sound test for unsolvability. | proved, citing algorithmic resolution |
| 6.1 | Spray-fibred includes: étale-locally trivial families with fibre Cᵏ, (C*)ᵏ, any homogeneous space of a complex Lie group, any smooth flexible affine variety; and any family with fibre-tangent complete vector fields spanning the fibres (non-isotrivial examples: twisted Danielewski families xy = p(z, w)). | proved |
| 6.2 | Fibre dimension one: every candidate component is spray-fibred (A¹, C* types, decided unconditionally) or hyperbolic. Recovers the jet criteria and the torus local–global principle of earlier repository packages. | proved |
| 6.4 | u²v³ = z: continuous solution exists, no entire (or polynomial) solution, although the fibres are C*. The gap between C(C, C) and O(C) for spray-fibred systems is exactly the local germ condition. | proved |
| Corollary 6.7 | If H10(O(C)) is undecidable, every reduction produces a non-recursive set of systems on which the local–global principle fails; these must have candidate components that are not spray-fibred. | proved |
| §7 (R2) | Hyperbolically embedded fibres: entire sections are polynomial (Noguchi's extension theorem), so O(C) reduces to C[z] there. | reduction, cited input, hypotheses only partly checked |
| §7 (R3) | "Oka or hyperbolic" is not a dichotomy in fibre dimension ≥ 2. Three leftover kinds: Oka fibres without known sprays; neither-Oka-nor-hyperbolic fibres with entire curves confined to proper subsets (e.g. P² minus 4 lines, reducible to torus witnesses); and the genuinely open kind with Zariski-dense entire curves. | analysis; open |

## What is known and what is new

Known: the Oka principle for sections of elliptic submersions (Gromov 1989; Forstnerič–Prezelj 2000–2002), its ramified version (Forstnerič 2003), and the multiplicity-one criterion for local sections of degenerations. Not found in the literature: the use of these to decide a class of Diophantine problems over entire functions, the local–global principle stated as Theorem A for algebraic families over C, and the resulting decidability theorem. H10 over O(C) itself remains open.

## Open questions

1. Does Theorem A hold for every family whose fibres over C ∖ B are Oka manifolds (no spray hypothesis)?
2. Is there a system with non-hyperbolic fibres, holomorphic germs at every bad point and a continuous solution holomorphic near the bad points, but no entire solution? Any undecidability proof for O(C) needs infinitely many.
3. Effective decidability for hyperbolically embedded components (effective function-field Mordell–Lang), which would settle the fibre-dimension-one case unconditionally.

## Credits

- F. Forstnerič, The Oka principle for multivalued sections of ramified mappings, Forum Math. 15 (2003) 309–328 (arXiv math/0107039), Theorem 2.1.
- F. Forstnerič and J. Prezelj, Oka's principle for holomorphic submersions with sprays, Math. Ann. 322 (2002); Extending holomorphic sections from complex subvarieties, Math. Z. 236 (2001). M. Gromov, Oka's principle for holomorphic sections of elliptic bundles, J. Amer. Math. Soc. 2 (1989).
- F. Forstnerič, The Oka principle for sections of stratified fiber bundles, Pure Appl. Math. Q. 6 (2010); Oka maps (arXiv 0911.3439); Survey of Oka theory, New York J. Math. 17a (2011) (Example 6.6); Stein Manifolds and Holomorphic Mappings, 2nd ed. (2017).
- I. Arzhantsev, H. Flenner, S. Kaliman, F. Kutzschebauch, M. Zaidenberg, Flexible varieties and automorphism groups, Duke Math. J. 162 (2013).
- O. Villamayor (1989); E. Bierstone and P. Milman, Invent. Math. 128 (1997): constructive resolution.
- J. Noguchi, Hyperbolic fibre spaces and Mordell's conjecture over function fields, Publ. RIMS 21 (1985). M. Green, Holomorphic maps into complex projective space omitting hyperplanes, Trans. AMS 169 (1972).
- J.-L. Verdier (1976), generic fibrations; W. Danielewski, flexible surfaces xy = p(w).
- Diophantine problems for entire functions: Pheidas–Vidaux (arXiv 1711.09412), Chompitaki–Garcia-Fritz–Pasten–Pheidas–Vidaux (arXiv 2004.00612), Garcia-Fritz–Pasten (arXiv 2308.05714), Pasten (arXiv 2406.12791).
- Repository packages used: ContinuousComplexFunctionsOneVariable, EntireSolutionsOfTranscendenceDegreeOne, EntirePointsOnTwistedToriLocalGlobal, EntirePointsOnSubvarietiesOfTwistedTori, PolynomialSectionsOfHyperbolicCurveFamilies, SplitGroupActionsAndRigidEntireWitnesses.

See [Proof.md](Proof.md).
