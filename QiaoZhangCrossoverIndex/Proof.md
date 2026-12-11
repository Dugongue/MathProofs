# Cross-package map

This index contains no new proofs. The table records which external black box each package uses and how the packages feed one another.

| Package | Uses QZ | Uses other packages | Feeds |
|---|---|---|---|
| GraphIsomorphismWithLinearDimensionTensors | none for the reductions; Thm 9.1 for the conjunctive remark | IsomorphismReflectingMapsToCayleyGroups, FaithfulGraphToGroupReductionsAreExponential | barrier tightness in GraphAndTensorIsomorphismBridgesIndex |
| ExactMarkedCommutatorIsomorphism | none | PinnedSystemEquivalenceIsTensorIsomorphism (Thm 3) | closes the exact-marks cell |
| QuadraticMapEquivalenceInCharacteristicTwo | Thm 9.1 (Thm 5 only) | PinnedSystemEquivalenceIsTensorIsomorphism (Thm 2) | removes the char ≠ 2 restriction |
| TensorIsomorphismCatalogueInSinglyExponentialTime | Thm 8.1 (prescribed Γ), Thm 8.10 | the round-1 catalogue packages | time bounds for every ≤3-factor cell |
| TensorCanonicalFormsAfterQiaoZhang | none (discussion only) | TensorLexLeaderNPComplete; Qiao–Sun canonical forms | canonical-form open cell |
| CayleyTableAlgebraIsomorphismLandscape | Thm 9.1 via ZWZ Thm 4.2 and Lemma 2.6 | IsomorphismReflectingMapsToCayleyGroups (counting) | table-model classification |
| GeneralLinearStringIsomorphismByDegree | Thm 8.10 | counting barriers | Babai §13.2 obstacles |
| MatrixGroupConjugacyAndNormalisers | Thm 9.1, 9.3, 7.3, Cor 7.10 | none | code equivalence; conjugacy inside classical groups |
| BilinearFormSymmetryGroupsAsAdjointUnits | none | BilinearSystemsWithoutUniqueSolutions | parsimony criterion |
| AlmostAllFourTensorIsomorphismGap | degree bounds only (Thm 8.10, Prop 7.11) | none | average-case 4-TI open cell |

## Dependency of time bounds on the fragile QZ steps

Each time bound below is labelled with the flagged steps (S-numbers, README table) it inherits.

| Route | Time bounds that use it | Inherits |
|---|---|---|
| Thm 8.1 / 8.10 (all q^{O(n)} tensor bounds) | — | S5, S6 (q = 2), S7; S3 (through Thm 8.10's linearisation and Prop 7.2) |
| Thm 9.1 / 9.3 | group, ring and conjugacy bounds | everything above, through Thm 9.2 → 8.10; S4 cleared |
| Thm 7.3 (coset intersection) | code equivalence; conjugacy inside K; prescribed-Γ clauses | the degree-2 chain, i.e. Prop 7.2 with S2 and S3 in characteristic 2 |
