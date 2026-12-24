# Asymptotic realization in zero-error coding

Can a single finite graph have Shannon capacity of Turing degree $`0'`$? The proofs below leave that question open. They give two structural reductions for ordinary capacity, an equivalence with source coding, and exact realization theorems under explicit additional rules.

For a simple graph $`G`$ two symbols are confusable when equal or adjacent. Words in $`G^{\boxtimes n}`$ are confusable when this holds at every position. The Shannon capacity is
```math
 \Theta(G)=\lim_{n\to\infty}\alpha(G^{\boxtimes n})^{1/n}
          =\sup_{n\ge1}\alpha(G^{\boxtimes n})^{1/n}.
```
Concatenation gives the identity. The exponential base and its base-two logarithm, the bit rate, determine one another effectively when the base is positive. A real is lower semicomputable if it is the supremum of a computable increasing sequence of rationals, allowing equality. A real of degree $`0'`$ is computable with a halting oracle, and approximations with arbitrarily specified error to that real suffice to decide halting.

Every ordinary capacity is lower semicomputable. A halting oracle decides whether a rational threshold is exceeded at some finite length, so degree $`0'`$ is an upper bound. Showing there is no single approximation algorithm for all graphs would be weaker than finding a single graph of that degree. Long finite delays alone cannot establish either claim.

## Ordinary graph powers

1. [An exact regular form](Regular.md) preserves all block sizes, up to the explicit factor $`5^n`$, even after adjoining arbitrary auxiliary channels. The resulting graph is regular and prime, and both it and its complement have diameter two. This preserves the individual degree of the capacity.
2. [Prime Cayley graphs](Cayley.md) suffice for uniform approximation. A bounded-factor estimate just on the specified alternating-group graphs would give arbitrary precision on every graph. This reduction allows the group to grow with precision.
3. [Coding and coloring](Coloring.md) relates uniform approximation of Shannon capacity and the Witsenhausen rate, including bounded-error queries on the Cayley class. It extends to coloring with context-free input constraints.
4. [A single context-free constraint](Grammar.md) reduces to ordinary capacity queries by cutting parse trees into bounded parts. The three-vertex path with regular input restrictions suffices for the reverse direction.

## Where noncomputable rates can be realized

5. [One map versus two](Closure.md) uses independent sets in ordinary strong powers of a matching. Require the code to be closed under the diagonal action of specified letter maps preserving confusability. For one map the exponential base is an effectively determined integer. With two maps one fixed example has degree $`0'`$ using [Goel's parallel repetition theorem](https://hexagonmath.org/pdf/2612.03670v1#page=2). The same holds on a connected vertex-transitive graph of diameter two. Removing the closure rule gives an integer in these examples.
6. [A finite-state channel](Channels.md) transfers the same game result to a fixed channel with rational probabilities and prescribed start. It can have independent uniform successive states and one-dependent outputs. For any prescribed window length a version hides all input information from every set of observations containing no complete window of that length. The outputs still depend on transitions.
7. [Two counter tests](Counters.md) realize every lower semicomputable bit rate in the unit interval on the three-vertex path, including degree $`0'`$, without the game theorem. One counter realizes exactly the rational rates in this free-bit model. Counter values are unbounded.
8. [Simultaneous observer rates](Filters.md) classifies the frequency sets and subset rates with two fixed stack tests and a regular selector. The possible profiles are exactly the normalized nonnegative lower semicomputable fractionally subadditive profiles with singleton rates at most one. A single context-free mask language gives their rational counterparts.

The difference between the last two results and the grammar reduction is the position of the constraint. A single grammar governs the whole input language in that reduction. The counter construction checks two languages on the same control word before projecting to the transmitted symbols.

The finite formulas in the map and channel proofs apply to any table of columns. Their halting-degree corollaries use an external preprint theorem. The counter and stack constructions instead encode an arbitrary increasing approximation directly. All proofs are written mathematical arguments. No publication priority claim is made.
