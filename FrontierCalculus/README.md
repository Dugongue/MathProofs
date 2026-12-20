# Frontier calculus and multilevel activation

**Three binary switches and five hidden integers per row suffice to realize seven complexity grades in a single family of integer games.** The inputs always have an alternating prefix ending existentially and tests involving at most two signed products plus a linear correction. The switches impose homogeneous linear equations on the correction variables. No switch changes the allowed moves or supplies an oracle.

| Installed | Depth 1 | Depth 2 | Depth 3 onward | Truth problem |
|---|---|---|---|---|
| None | Free | Free | Free | In P |
| A | Parity | Free | Free | NP-complete |
| B | Parity | Parity | Free | $\Pi_2^P$-complete |
| A, B | Parity | Parity | Parity | PSPACE-complete |
| C | Exact | Parity | Parity | Computably enumerable complete |
| A, C | Exact | Exact | Parity | $\Pi_2^0$-complete |
| B, C or A, B, C | Exact | Exact | Exact | Equivalent to true arithmetic |

Depth is counted from the final existential block. A row uses the depth of the earliest move occurring in it. The five-coordinate design is minimal for this correction table with a shared observation matrix. The [interactive example](Engine.md#interactive-example) displays all eight configurations.

## Main results

1. [Nested complexity diagrams](Grades.md). Every nested family of upward resource sets with the stated finite and arithmetic levels has a realization. The proof gives both a compiler and a classification by integer kernels, including composite moduli. It extends the two-term perspective of [Ganz on Manin systems](https://hexagonmath.org/pdf/2612.00484v2#page=2) to a game with private linear corrections.
2. [Comparing and composing frontiers](Calculus.md). Compute exact supplements, adaptive and uniform costs, pullbacks, recipe substitutions and the smallest independent-coordinate bank for a table of nested correction ideals. Uniform provision can cost a factor equal to the number of minimal source recipes.
3. [Tensor transformations and topology](Geometry.md). A finite witness criterion decides Boolean local conversion. The induced matching number controls universal realization, while the width of the union lattice determines the highest attainable homology degree. For the fourth power of the bit triangle every complex on six vertices is attainable, as is a complex with nonzero reduced homology in degree 18.
4. [Repeated activation and nonlinear prices](Capacity.md). All even stock dilations erase mixed-recipe information in total capacity. A single bit of odd-scale excess per subset recovers every minimal mixed recipe. The stable odd correction has a sharp cutoff. A price parameter determines exactly which recipes can affect minimum cost at any demand and where the explicit procurement problem becomes NP-complete.
5. [Reference engine](Engine.md). Standalone Python and HTML source for the finite constructions. These routines compute witnesses and resource profiles within the specified models. They do not solve the undecidable truth problems that they identify.

## Reading the claims

The finite complexity statements are upper bounds and completeness results. No separation among P, NP, the polynomial hierarchy and PSPACE is assumed. The arithmetic levels use computable reductions. The phase diagram is for the given game syntax. Reusable instruments, consumable inventories and Boolean tensor maps have different composition rules.

**Verification scope.** These are written proofs for review. Lean checks the unit-normalization and additive identities in the game reduction. The complexity classification, topology and optimization theorems are informal. No priority or independent peer review is claimed.