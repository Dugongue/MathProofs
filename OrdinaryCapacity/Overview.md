# When extra conditions on zero-error codes can be removed

For a finite simple graph $`G`$, two letters are confusable when equal or adjacent. In the strong power $`G^{\boxtimes n}`$, confusability requires this at every coordinate. A code is an independent set. Ordinary Shannon capacity is
```math
 \Theta(G)=\lim_n\alpha(G^{\boxtimes n})^{1/n}
          =\sup_n\alpha(G^{\boxtimes n})^{1/n}.
```
A finite graph with capacity of Turing degree $`0'`$ would give one real number from which the halting problem could be decided using arbitrarily accurate approximations. Every such capacity is computable from a halting oracle by the supremum formula. **Existence of an example with the reverse reduction remains unresolved.**

The results here separate three different questions. Can a constraint be removed from the entire code family? Can it be removed from the limiting value for one instance? Can one approximate that value using a list of ordinary graphs that changes with precision?

## One ordinary graph

* [Activation schedules](Schedules.md) gives a necessary and sufficient condition for a single graph expression to replace an entire schedule language for all underlying channels. The downward closure of the limiting frequency set must be a convex polytope on the prescribed rational grid. Strong products and one join then suffice, even with auxiliary channels. The necessity argument distinguishes nonconvex sets that give identical answers on independent alphabets.
* [Distinguishable phases](Quotas.md) allows every ordering subject to frequency quotas. The phase order carries information. An optimal face argument replaces partition, laminar and submodular quotas by one ordinary capacity up to a rational scaling and root. For general faces covered by this result the graph belongs to a fixed finite menu, and identifying the right member may depend on the optimum.
* [Finite actions](Actions.md) removes closure under any finite group of graph automorphisms by passing to one induced subgraph. A common prefix separates the images. Single noninvertible maps preserving confusability and suitable chains of maps instead give a uniform approximation reduction.
* [Pair supports](Pairs.md) characterizes when entire column comparisons reduce at every length to ordinary graph tests. The least number of tests is explicit. If the required graphs are individually transitive, even under different groups, one of their ordinary capacities already equals the rate base.

## Whole-column constraints

[Dependencies and keys](Columns.md) gives an exact finite entropy optimization for nested input columns with any number of unrelated keys. In the symmetric case one explicit edgeless graph gives the base. For crossing inputs the paper gives two-sided estimates and a sufficient entropy condition for equality.

In a repeated game two plays agreeing on a player's entire question string must agree on the corresponding answer string. A one-letter conflict graph instead permits the reason for a conflict to change between coordinates. [Goel's preprint, Section 2](https://hexagonmath.org/pdf/2612.03670v1#page=4) explains the distinction. The finite support test does not justify replacing arbitrary dependencies by one graph. In particular we do not apply the nested formula or the symmetry hypothesis to the general game of halting degree.

## Results using only unrestricted powers

[Single-edge laws](Delay.md) determines the optimal number of edge edits for prescribed monotone algebraic tables up to a common additive baseline, using a construction of [Ganz](https://hexagonmath.org/pdf/2612.02558v1#page=25). The separate transfer for an unknown real capacity is elementary. One edge can implement the clipped affine change
```math
 \min(1,\max(0,b\Theta(G)-k)).
```
This makes uniform approximation equivalent to separating changes zero and one with arbitrary binary answers in between.

[Auxiliary channels](Auxiliary.md) strengthens this reduction. **If any individual noncomputable degree occurs**, it occurs after one edge deletion from a diameter-two graph of integer capacity. For arbitrarily large orders $`N`$, the whole lists of near-optimal codes can agree through $`N^{1-o(1)}`$ uses even in mixed products with auxiliary graphs. Any monotone Boolean rule can select when the degree appears, using one designated edge per variable. The individual result is conditional on that degree already occurring. The uniform approximation equivalence needs no such assumption.

All arguments are written proofs. External inputs and their uses are identified in the individual notes. No publication priority claim is made.
