# Adaptive query hierarchies and long intervals without compact machine states

For every fixed $k\ge1$ and $d\ge2$ there are two PSPACE-complete decision problems in deterministic $O(n^d)$ space for which $k+1$ parallel queries solve the reduction exactly in linear time. With $k$ adaptive queries, $n^d$ advice bits and time $o(n^{2d}/\log^2(n+2))$, advantage over guessing is exponentially small on uniform inputs. Completeness uses ordinary logspace many-one reductions. The constructed pair depends on the budgets.

* [The hierarchy proof](Hierarchy.md) controls products of oracle answers even when queries repeat, collide or have very different lengths.
* [One versus two queries](Lifting.md) gives the underlying construction and a separate sharp change on increasing the constant in the advice allowance.
* [Long intervals](Checkpoints.md) proves that one fixed polynomial-space problem forces long stretches of states without short, bounded-space decoders in any exact polynomial-time solution.
* [Live transfers](Signing.md) gives a complementary condition on data actually passed between time intervals. Its simulation asks for incoming cells on demand.
* [Combined bound](Combined.md) extends the one-query comparison to all polynomial running times subject to a query length cap and a checkpoint condition on both hypothetical branches.
* [Oracle grids](Joins.md) realizes arbitrary arithmetic collapse regions at level $\Sigma^0_2$ with simultaneous incomparability of PH and PP at all remaining points. This is a relativized result.

These are informal mathematical proofs for review. The time-limited results do not exclude larger polynomial exponents. The trace results allow arbitrary polynomial time but restrict the kind of computation tested. Neither establishes P versus PSPACE. No priority or formal verification claim is made.

