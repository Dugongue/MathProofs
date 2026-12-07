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

## Credits

Post, Myhill, Friedberg, Muchnik, Ershov, Davis, Putnam, Robinson, Matiyasevich, Jones, Sun, Denef, Kim–Roush,
Fried–Jarden, Lang–Weil, Pasten, Anscombe–Fehm, Eisenträger–Miller–Park–Shlapentokh, Koymans–Pagano,
Alpöge–Bhargava–Ho–Shnidman, Bhargava–Burungale, Smullyan, Beklemishev, Gaifman–Dimitracopoulos, Friedman,
Chaitin, Barzdin, Kummer, Kučera–Slaman, Jockusch–Schupp, Myasnikov–Rybalov, Rybalov, Astor, Birch, Schmidt,
Coste–Ruiz–Shiota. Exact citations are in the individual packages.
