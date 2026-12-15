# What can observation costs encode?

Two problems can have exactly the same sufficient sets of fixed questions and arbitrarily different adaptive depths. The distinction is visible even with identical possible world indices, output requirements and corruption budgets. Changing which rows give which bits changes the useful order of questions.

* [Uniform hypergraphs](Uniform.md) realizes the complement of every finite forbidden family's uniform Turán density as a limiting observation cost. The construction uses answer tables with row-dependent error allowances. The last section gives the separation above.
* [Finite extremal numbers](Finite.md) gives an exact finite counterpart and a field-degree interpretation.
* [Three answers](ThreeAnswers.md) determines the leading constant $3/4$ for three possible outputs, four erasures and one flip. It uses the reduction in *How many answers are needed for the largest observation gap?*
* [Graph rank](GraphRank.md) gives the generic rank of every subset of Hermitian compression differences on a graph. Frame sizes may vary between components. The proof uses the single-frame fiber bound in *Sharp simultaneous compression with any number of frames*.
* [Verification](Verification.md) gives the exact adaptive price for unequal costs under a shared allowance of lies and erasures. Independent matrix measurements give a direct application of the graph rank formula.
* [Toeplitz blocks](Coupling.md) couples the two-dimensional construction from *Two copies in dimension two* to larger matrix blocks. It determines the two-copy threshold in dimensions five, eight, eleven and fourteen.

The proofs are for independent review. The hypergraph reduction gives a representation of a constant, and its numerical evaluation can still be an open extremal problem.
