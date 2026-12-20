# Quantitative frontiers for arithmetic activation

A resource inventory is a vector of nonnegative integers. Its **activation frontier** lists the minimal inventories that can define multiplication. An inventory activates when it dominates at least one listed point. In the tensor and observer models below, the inactive side admits a reduction to Presburger arithmetic for existential feasibility. The active side gives computably enumerable completeness, and alternating blocks ending existentially attain their arithmetical levels.

This is a family of exact phase diagrams. Resource units must be specified. Three different tensor types, three copies of one type and three occurrences of an operation in a formula have different laws.

## A three-resource diagram

Take one triangle matrix on each of the three edges of a graph triangle. Its rows are $11$ and $10$. Copies at common vertices are grouped. The minimal activating inventories are

$$
(2,0,0),\quad(0,2,0),\quad(0,0,2),\quad(1,1,1).
$$

Each table entry gives the **least number of copies of C** needed at the indicated stocks of A and B. Zero means the system already activates.

| A copies / B copies | 0 | 1 | 2 or more |
|---|---:|---:|---:|
| 0 | 2 | 2 | 0 |
| 1 | 2 | 1 | 0 |
| 2 or more | 0 | 0 | 0 |

At $(1,1,0)$ any single purchase activates. At $(2,1,1)$ the minimal repairs are deleting both A copies, deleting one A and the B, or deleting one A and the C. The [reference calculator](Powers.md#a-finite-algorithm-for-the-universal-engine) below the grouped-power proof takes the support tables as input and computes these frontiers. It is executable Python using the standard library. An [interactive three-resource diagram](Frontier.md#interactive-three-resource-diagram) is included as standalone HTML source.

## Results

1. [Grouped tensor powers](Powers.md) gives the exact list of possible minimal inventory vectors. Individually activating factors occur at one copy. Other nonrectangular factors activate at two copies. Every further minimal recipe uses at most one copy of each factor, and **any antichain of such mixed recipes is realizable** using binary ports.
2. [Observer libraries and inverse design](Frontier.md) realizes every finite simplicial complex as the family of decidable resource sets. It gives a sharp size bound in a specified architecture and computes purchase and deletion frontiers, including tradeoffs missed by scalar prices.
3. [Dimension and precision](Precision.md) classifies direct square tests by weak comparisons between individual section counts with affine exponents. With no auxiliary variables the optimal triples are dimension 2, two comparisons, relative separation exponent 2, or dimension 4, one comparison, exponent 4. Both constructions avoid ties on every input.
4. [One quadratic equation](Packing.md) compresses finite-set arithmetic to one equality over the Boolean polynomial semiring. It retains every level of quantifier alternation ending existentially. Arbitrarily many linear tests remain decidable even with unrestricted first-order logic.

## The relation to the hierarchy

Resource activation and logical alternation are separate axes. On the active side the move prefix determines the arithmetical level. Additional copies can supply redundancy without changing that level. A direct square test is a sufficient arithmetic gate when combined with linear wiring. Its lower bounds concern that direct representation only.

**Verification scope.** These are written research proofs for review. Lean checks the degree-four identity and the constant correction by fourth differences in [Precision](Precision.md). The geometric estimates, tensor classification, inverse constructions and single-equation reduction are informal. The executable calculator is a finite search for the specified grouped tensor model. No independent peer review or priority is claimed.