# Tiers of undecidability: which partitions of undecidable problems are real

Status: synthesis and index of twelve packages. Every result quoted here is a written proof in the linked package.
The packages were internally audited by adversarial re-derivation on 2026-12-07 (not human-reviewed); each carries
its verdict table, and the section "Audit and later packages" below lists what changed. Nothing new is proved in
this file.

## Question

Hilbert's tenth problem and its relatives (over rings of integers, fields, function rings, product-system
fragments, mapping-degree sets) have been sorted into decidable and undecidable. Among the undecidable ones, is
there a further meaningful partition into tiers?

## Short answer

Most candidate tier notions collapse, and the collapse is a theorem in each case. A partition is real only when it
is attached to one of five things: the degree below or above the halting set, the upper bound for function rings,
the source of the undecidability (arithmetic versus Galois-theoretic), uniformity across bounded fragments, and the
information carried by answer sequences.

"Stock" below means the undecidable problems listed in the linked packages: Hilbert's tenth problem H10 over Z, over
rings of integers, over Q (assuming Bhargava–Burungale, arXiv 2611.16130), C[z], C(t1,t2), R(t), Q((t)), product
systems with n ≥ 99 products (conditional on Sun's universal system), mapping-degree-set membership, PL recognition
problems, function rings.

## Candidate tiers that collapse

| Candidate | Why it collapses | Package |
|---|---|---|
| Turing / m / 1-degree among the Σ₁-complete problems | Each problem of the stock with a Σ₁ upper bound is creative, so computably isomorphic to the halting set (Myhill) | [MyhillCollapseForDiophantineProblems](../MyhillCollapseForDiophantineProblems/) |
| Which no-instances a theory T refutes | The pair (problem, T-refuted instances) is effectively inseparable; all such pairs are computably isomorphic across problems and theories | [InstanceProfilesOfUndecidableProblems](../InstanceProfilesOfUndecidableProblems/) |
| Weakest theory proving Σ₁-completeness | Depends on the definition of the set, not on the set; WKL₀ and RCA₀ add nothing beyond PRA, ACA₀ nothing beyond PA | [ProvableReductionsBetweenUndecidableProblems](../ProvableReductionsBetweenUndecidableProblems/) |
| Independence of the classification from ZFC by forcing | Decidability statements for the function rings are absolute | [LogicalFormOfDecidabilityQuestions](../LogicalFormOfDecidabilityQuestions/) |
| Generic-case / coarse computability tier | Every creative problem agrees with any chosen c.e. set off a density-0 set under some computable bijective encoding | [EncodingSpectraOfUndecidableProblems](../EncodingSpectraOfUndecidableProblems/) |
| Hard cores | No c.e. undecidable problem has a c.e. one (non-c.e. hard sets of no-instances exist) | [EncodingSpectraOfUndecidableProblems](../EncodingSpectraOfUndecidableProblems/) |
| Randomness of the solvability probability of a ring | It is left-c.e., Turing-equivalent to H10 of the ring, and never Martin-Löf random when the code has computable measure (known in substance: Bienvenu–Downey 2009) | [SolvabilityProbabilitiesAreNotRandom](../SolvabilityProbabilitiesAreNotRandom/) |
| Diophantine reducibility among listable rings | Every listable ring with a Diophantine model of Z is equivalent to Z (Pasten) | [DiophantineInterpretabilityBetweenRings](../DiophantineInterpretabilityBetweenRings/) |
| Product-count-preserving reductions | Vacuous; template reductions are the right notion | [UndecidabilityThresholdsOfFragmentFamilies](../UndecidabilityThresholdsOfFragmentFamilies/) |

## Partitions that survive

| Partition | Statement | Package |
|---|---|---|
| Below the halting set | Over computable fields the Turing degrees of H10 are exactly the c.e. degrees, in every characteristic; so undecidable-but-incomplete, incomparable pairs and minimal pairs all occur. Assuming Bhargava–Burungale, subrings of Q are all 1-complete | [HilbertTenthDegreesOfComputableFields](../HilbertTenthDegreesOfComputableFields/) |
| Above the halting set | Inclusion of Diophantine sets is Π₂-complete; over computable fields "H10 decidable" is Σ₃-complete and "H10 Turing complete" is Σ₄-complete; counting variants sit in the difference hierarchy and Π₂ (complete if single-fold / finite-fold representations exist) | [ArithmeticalLevelsAboveHilbertTenth](../ArithmeticalLevelsAboveHilbertTenth/) |
| Unknown upper bound | For continuous and C^k function rings (dimension ≥ 2, germs in n ≥ 3 variables) and entire functions only a Σ¹₁ bound is known; all other function rings in the stock are Σ₁ | [MyhillCollapseForDiophantineProblems](../MyhillCollapseForDiophantineProblems/) |
| Source of undecidability | For every set X a pseudo-finite field has H10 ≡_T X and interprets no copy of Z; with X the halting set, H10(Z) reduces to it but not through any interpretation of arithmetic. Algebraic fields whose H10 does not compute the halting set have no Diophantine model of Z | [GaloisSourcesOfUndecidability](../GaloisSourcesOfUndecidability/), [DiophantineInterpretabilityBetweenRings](../DiophantineInterpretabilityBetweenRings/) |
| Uniform versus non-uniform | A computable PAC field has 1-complete H10 while every bounded fragment (variables, degree) is decidable; a linked model of Z forces a Σ₁-hard bounded fragment | [GaloisSourcesOfUndecidability](../GaloisSourcesOfUndecidability/) |
| Undecidability threshold versus completeness threshold | They can differ: a field where every fragment of degree ≥ 2 has one intermediate degree and the whole problem is Σ₁-hard | [UndecidabilityThresholdsOfFragmentFamilies](../UndecidabilityThresholdsOfFragmentFamilies/) |
| Same set, different definitions | "F has an integer zero" and "T proves F has an integer zero" define one set; any theory proving a reduction from the first to the second proves Con(T) | [ProvableReductionsBetweenUndecidableProblems](../ProvableReductionsBetweenUndecidableProblems/) |
| Ranking of instances | A consistency rank below ε₀ on the PA-refutable instances, invariant under provable reductions and identical for all problems: it ranks instances, not problems | [InstanceProfilesOfUndecidableProblems](../InstanceProfilesOfUndecidableProblems/) |
| Information content | Four levels of Kolmogorov complexity of the answer sequence: log n (decidable), log n + o(log n) (array computable c.e. degree), 2 log n (every m-complete Σ₁ problem), n − O(log n) (Σ₂/Π₂-hard variants) | [SolvabilityProbabilitiesAreNotRandom](../SolvabilityProbabilitiesAreNotRandom/) |
| Where the hard instances sit at a fixed shape | Low-degree many-variable equations and several product-system shapes are undecidable yet decidable off a thin set; the undecidability locus is a Zariski-closed cone | [GenericDecidabilityAtFixedShape](../GenericDecidabilityAtFixedShape/) |

## Conjectures stated in the packages

1. H10 of every infinite finitely generated ring or field is decidable or 1-complete (no intermediate degrees).
2. Over Z every fragment (degree/variable pair, number of products, quadratic systems) is decidable or 1-complete.
3. A semialgebraic section principle holds in every finite smoothness; it would make solvability over the
   continuous and C^k function rings c.e.
4. Every problem of the stock is provably Σ₁-complete in elementary arithmetic (a case of Friedman's grand
   conjecture).
5. Product systems are generically decidable in every shape.
6. An m-complete problem at level m of the difference hierarchy has information profile (m+1) log n (upper bound
   proved).

## Main open questions

- Is "infinitely many integer solutions" Π₂-complete for polynomial equations (known for exponential ones)?
- Is solvability over continuous / C^k rings and over entire functions c.e.?
- The band of product-system shapes between the two generic-decidability ranges.
- Does the non-uniform PAC field have an unlinked model of Z?
- The remaining comparisons among C(t1,t2), C[z], R(t), Q((t)) under Diophantine reducibility.
- The gap between Con(T) and uniform Σ₁-reflection for the reduction between the two definitions of H10.

## Audit and later packages

Audit of 2026-12-07 (internal, by adversarial re-derivation; not human review). About 208 statements across the
collection: 112 re-derived in full, 53 verified modulo a cited theorem, 31 gaps repaired, 4 gaps open, 8 false as
written and corrected. No main theorem in the tables above was refuted. Corrections that affect this index:

- The generic-case and coarse results concern constructed encodings only; nothing is claimed for standard
  coefficient-list encodings.
- "Hard cores" and "randomness" rows corrected as shown above.
- "Algebraic fields whose H10 does not compute the halting set have no Diophantine model of Z": true for algebraic
  fields; for non-algebraic fields it holds parameter-free only.
- "H10(Z) is uniform at 11 unknowns and degree 4" (in the Galois-sources package) is not one known fragment.
- The single-fold theorem is announced over the natural numbers; exact counts over Z need integer-unknown
  single-fold representations, which are not proved.
- The product-count threshold 99 is this collection's count from Sun's system, not a statement of Sun; the
  decidability of two-product systems is a result of this collection and is not audited.
- New: "H10 of a computable field is 1-complete" is Σ₃-complete as an index set.

Later packages: the two-part synthesis FineGrainedUndecidabilityICollapseTheorem and
FineGrainedUndecidabilityIIGenuinePartitions; the standalone papers HilbertTenthIndexSetsAndDegreeSpectra,
HilbertTenthOverEntireFunctionsInTwoVariablesIsAnalyticComplete, UniformVersusFixedShapeHilbertTenth and
ConditionalReductionsInDiophantineUndecidability; and the extensions FragmentDegreeSequencesOfComputablePACFields,
WeihrauchDegreesOfDiophantineDecisionAndSearch and RationalNumbersWithoutDiophantineIntegers.

## Limits of the theory: sixteen further packages

A later study pushed the picture to its limits in four directions. All sixteen packages are written proofs, not
audited; each states its own status and weakest step.

**The ceiling (how far above Σ₁ a Diophantine problem can sit).**

| Package | Content |
|---|---|
| [WitnessEffectivityLadderForAnalyticHilbertTenth](../WitnessEffectivityLadderForAnalyticHilbertTenth/) | Over entire functions of two variables, restricting the witnesses to a Turing ideal turns solvability into "a computable tree has a path in the ideal". One family of equations is Σ⁰₃-complete for computable witnesses, Σ⁰_{n+3} for 0^(n)-computable ones, Π¹₁ for hyperarithmetic ones and Σ¹₁ for all. |
| [GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo](../GrowthBoundsCutAnalyticHilbertTenthToSigmaTwo/) | A growth bound of finite order (exponential type, order ≤ ρ with finite type, order < ρ, finite order) makes the ring σ-compact and H10 Σ⁰₂; it is Σ⁰₂-complete with z_j, e^{2πiz_j}. |
| [CeilingTheoremsForHilbertTenthProblems](../CeilingTheoremsForHilbertTenthProblems/) | A Σ¹_n-presented ring has Σ¹_n H10. A ring of Sierpiński type in which 1 = 0 iff CH, so its H10 is independent of ZFC. Ultrapowers of Z with a named element realise continuum many H10 sets. H10 sets of domains are closed under conjunction, so not every Σ¹₁ m-degree occurs. A natural Σ¹₂-complete ring is open. |
| [ZeroSetCriterionForAnalyticCompleteness](../ZeroSetCriterionForAnalyticCompleteness/) | Σ¹₁-completeness for z_j, s(z_j) whenever s has infinitely many simple zeros D with Z Diophantine over (C; D): sin πz, 1/Γ, the σ-function of Z[i], e^z − 1 with π. One exponential without π is open. |

**The boundary over Z.**

| Package | Content |
|---|---|
| [ProductSystemsExactRankReduction](../ProductSystemsExactRankReduction/) | Linear systems with two products are decidable, using only the decidability of one quadratic equation. Three products are decidable iff one residual class (pairs of quadrics with a coupled free direction) is. If n − 1 products are decidable then n products are generically decidable at every shape. |
| [UniversalProductCountReconciled](../UniversalProductCountReconciled/) | The two product counts 107 and 99 from Sun's system are the same count before and after three sign savings. The least undecidable number of products m* satisfies 3 ≤ m* ≤ 99, the upper bound conditional on Sun's preprint. |
| [GenericDecidabilityOfStandardEncodings](../GenericDecidabilityOfStandardEncodings/) | Coefficient-box encodings at fixed (n, d): generic decidability by search against local obstruction is equivalent to the integral Hasse principle for 100% of equations, and holds unconditionally for n > (d − 1)2^d (van Ittersum's inhomogeneous Birch theorem). |
| [InfinitelyManySolutionsAndTwoUnknowns](../InfinitelyManySolutionsAndTwoUnknowns/) | "Infinitely many solutions" over N and over Z are m-equivalent, so finite-fold representations over N suffice for Π₂-completeness over Z. N is not Diophantine over Z with one auxiliary unknown. Two unknowns: decidable in degree ≤ 3, and in general under effective Siegel. |

**All rings and fields.**

| Package | Content |
|---|---|
| [HilbertTenthCompleteForFinitelyGeneratedRings](../HilbertTenthCompleteForFinitelyGeneratedRings/) | With coefficients, H10 is 1-complete for every infinite finitely generated commutative ring (undecidability known; completeness assembled). Among finitely generated fields only the number fields are open. With integer coefficients only, F_p[t] is decidable. |
| [RootAndHilbertTenthDegreePairsOfFields](../RootAndHilbertTenthDegreePairsOfFields/) | The pairs (degree of root-finding, degree of H10) of algebraic fields are exactly those with the second c.e. in and above the first. There is a computable algebraic field with decidable root-finding and 1-complete H10. |
| [PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic](../PseudoFiniteAndOmegaFreeFieldsWithoutArithmetic/) | A computable pseudo-finite field of characteristic 0 with 1-complete H10, every fragment decidable and no interpretation of Z. The non-uniform PAC coding field interprets no Z at all. |
| [FragmentJumpPositionsOverPACFields](../FragmentJumpPositionsOverPACFields/) | Over computable PAC fields the fragment degrees can jump at any prescribed degrees, including composite ones and off the one-unknown axis. |

**Resource bounds and logic.**

| Package | Content |
|---|---|
| [ResourceBoundedIsomorphismOfDiophantineProblems](../ResourceBoundedIsomorphismOfDiophantineProblems/) | Natural binary encodings of H10 are complete under projections, hence first-order isomorphic to the halting set (Agrawal's isomorphism theorem). The collapse stops at the length convention: fixed shape with unary coefficients is 1-complete but sparse, so not polynomial-time isomorphic. |
| [SolvabilityProbabilitiesAndStrongReducibilities](../SolvabilityProbabilitiesAndStrongReducibilities/) | Ω(A) ≡_wtt A for every wtt-complete A; a c.e. set in a complete code with Ω not wtt-below it. Whether H10 ≤_tt Ω(H10) is open. |
| [ReflectionCostOfProvabilityReductions](../ReflectionCostOfProvabilityReductions/) | A faithful reduction from H10 to "T proves solvable" costs exactly uniform Σ₁-reflection for T. The unfaithful case is open between Con(T) and reflection. |
| [WeihrauchAndReverseMathematicsOfDiophantineProblems](../WeihrauchAndReverseMathematicsOfDiophantineProblems/) | On discrete problems Weihrauch reducibility is one-query truth-table reducibility; deciding one system is equivalent to the characteristic function of the halting set. Reverse-mathematics strength of the two-variable entire ring (argued, not written out in full). |

Effect on the lists above.

- Conjecture 1: with coefficients, true for all infinite finitely generated commutative rings and for all
  finitely generated fields except number fields (Q included unless Bhargava–Burungale is assumed).
- Conjecture 5: holds for up to three products; in general it follows from decidability of one product fewer.
- "Infinitely many integer solutions": Π₂-complete given finite-fold representations over N; Π₂-complete
  unconditionally for exponential equations (Jones–Matiyasevich).
- Product-system band: closed for three products.
- "Does the non-uniform PAC field have an unlinked model of Z?": no; it interprets no Z.
- Con(T) versus reflection: settled for faithful reductions (reflection); open for unfaithful ones.
- Entire functions: the level depends on the witness class and on growth, from Σ⁰₂ to Σ¹₁; one-variable entire
  functions in the plain language remain open.
- Standard encodings: the audit note that nothing is claimed for coefficient-list encodings is superseded in the
  range n > (d − 1)2^d.

## Credits

Post, Myhill, Friedberg, Muchnik, Ershov, Davis, Putnam, Robinson, Matiyasevich, Jones, Sun, Denef, Kim–Roush,
Fried–Jarden, Lang–Weil, Pasten, Anscombe–Fehm, Eisenträger–Miller–Park–Shlapentokh, Koymans–Pagano,
Alpöge–Bhargava–Ho–Shnidman, Bhargava–Burungale, Smullyan, Beklemishev, Gaifman–Dimitracopoulos, Friedman,
Chaitin, Barzdin, Kummer, Kučera–Slaman, Jockusch–Schupp, Myasnikov–Rybalov, Rybalov, Astor, Birch, Schmidt,
Coste–Ruiz–Shiota. Exact citations are in the individual packages.
