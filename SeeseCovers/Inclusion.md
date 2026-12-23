# Obtaining partitions from neighborhood comparisons

We give finite tests implying [Theorem 3](Both.md) under nonuniversality. Neighborhoods are taken on the full opposite shore of a supplied matrix.

Fix $d\ge 0$. Call two rows comparable for this test if one of the two directional differences of their neighborhoods has size at most $d$. Compare columns likewise. Assume both comparisons are transitive. Suppose there is no ladder of a fixed length $h$ in which the rows are pairwise incomparable and the columns are pairwise incomparable.

**Proposition.** Under these hypotheses unbounded width implies ordinary MSO universality.

The comparisons are reflexive and symmetric, hence give definable equivalence classes. The ladder condition is the simultaneous transversal condition. Assume nonuniversality and consider an individual row class $P$. Compare the two neighborhood sizes by comparing both directional differences truncated at $d+1$. At least one is at most $d$, so the comparison is exact and uses only bounded tests. Equal neighborhood size implies symmetric difference of size at most $2d$.

Mark a representative of each size in $P$. The representatives are ordered by the size comparison. Their strip has bounded width by the [one-direction operator theorem](../SeeseOneSided/Operators.md), applied from columns to the ordered representatives. Every row of $P$ equals its representative word up to $2d$ corrections. The representative map and correction relation have bounded outdegree and are supplied by the marks, hence have bounded width by the [sparse graph lemma](../SeeseOverlap/Foundations.md). Joint interpretation recovers the strip on $P$. The bounds are uniform, though the marks were chosen for just one part. Column classes work the same way. Theorem 3 applies.

One can also use a bounded coloring on both shores and require transitivity within each color, with comparisons still on the full opposite shore. For the ladder test forbid the specified configuration in each color pair. A ladder on simultaneous transversals of length larger than $(h-1)$ times the number of color pairs would yield a forbidden one by pigeonhole on the diagonal pairs.

## Branching on both shores

Identify points with identical neighborhoods on each shore for the two inclusion posets. Give every point downward depth at least zero and depth at least $i+1$ when two incomparable strict predecessors have depth at least $i$. Define upward depth using successors. Suppose both depths are bounded on each shore. Suppose also that no ladder of a fixed length has both row neighborhoods pairwise incomparable and column neighborhoods pairwise incomparable.

Color each point by its two depths. The depths are definable by bounded formulas. In two successive comparisons within a color, at an internal peak the outside points must be comparable, since otherwise the peak has higher downward depth. For a valley use upward depth. Monotone comparisons already compose. Thus comparability is transitive within colors and the colored test at $d=0$ applies. This extends the [one-shore branching test](../SeeseElimination/Minimal.md).
