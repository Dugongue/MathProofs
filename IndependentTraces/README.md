# Independent ranks and a single fluid trace

Choose any finite list of computably enumerable Turing degrees, including repetitions. There are graphs of equal order with **the same clique number, chromatic number, fractional chromatic number, complementary Shannon capacity and complementary Lovász number**, whose projective ranks have exactly those degrees. The ranks can all lie arbitrarily close above the common complementary capacity and still be algebraically independent. A single four-axis basis pattern suffices.

## Graphs

* [The exact degree spectrum](Degrees.md) builds a discounted sum of bits inside a finite graph. A second discounted sum controls the total defect of all the tests for those bits. The argument combines [the halting games of Fu, Qin, Xu and Yao](https://arxiv.org/pdf/2612.47651v1#page=82) with [counter relations](../RankHigh/Universal.md) and [sparse bases](../AllOrders/Ranks.md). Determining whether the individual rank is a computable real is $\Sigma^0_3$-complete. This holds even with only three nonzero entries per column in the prescribed block pattern, or four entries of equal magnitude with rational real signs.
* [Equal capacities, independent ranks](Capacity.md) proves the simultaneous equalities above. For each constructed graph the least dimension needed at precision $2^{-j}$ has exactly the degree of the rank. Every eventual upper bound on these dimensions computes that degree.

## Observations

* [A linear preparation for clocks with interval support](Clocks.md) recovers the joint law of clock speed, input and current position off zero input from one mean vertical velocity trace of unforced Navier–Stokes flow. The preparation is linear on the entire Hilbert ball. The speed distribution is arbitrary in a compact positive interval. Drift is bounded in three dimensions and starting position has a moment of order greater than four. At a stationary sensor this recovers the full joint law off zero input.
* [Linear recovery from arbitrary clusters of samples](Recovery.md) gives linear combinations of exact samples converging to those measures, uniformly over the placement of the distinct sample times inside prescribed shrinking windows. Unknown additive disturbances may include any Gevrey germ of order below two. The existence proof makes no assertion of numerical stability.
* [Differential equations inside a field expanded by fluid observations](Rigidity.md) applies at the same preparation. Name every bounded trace restriction for nonzero finite-support labels, even through time zero. A smooth definable function differentially algebraic over the field of observed jets is already algebraic over that field. Even allowing all the labels and real parameters, no trace has a definable primitive. Sets separately definable from collections with empty total intersection are semialgebraic in every finite dimension.

## Equivalence relations

* [From weak pair tests to uniform canonical choices](Choice.md) obtains uniform canonical choice with a supplied class bound from one deterministic pair test. Randomized lists give arbitrarily high agreement using logarithmically many shared bits. The proof gives the sharp agreement tradeoff in the local list model by a simultaneous tie argument on the simplex, and a matching oracle example for pairs with unrestricted polynomial-time queries.

These are six informal mathematical proofs. Each states its assumptions and the earlier results used.
