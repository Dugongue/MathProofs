# Direct time separation, adaptive simulation and the limits of polynomial-space lower bounds

[Uniform separation](Diagonal.md) constructs a language in deterministic time $2^{O(n)}$ that no polynomial-time machine decides. It does so by balancing predictions on each length, without invoking the time hierarchy theorem or assuming any class separation. The separation $\mathrm P\subsetneq\mathrm{EXPTIME}$ is classical. The proof also treats advice and abstentions, realizes arithmetic failure diagrams and identifies polynomial-size circuits that can pass the same correlation test.

**The proofs do not settle P versus PSPACE.** The strongest space results here fix a time exponent before constructing the language. A single polynomial-space language defeating every polynomial exponent would be needed for the open separation.

## From one separation to many comparisons

* [Block restrictions](Blocks.md) starts with any decidable language outside P. A single interval scheme makes almost inclusion of primitive recursive masks equivalent to adaptive polynomial-time reducibility, while preserving degree meets and joins. On each sufficiently late retained block a reduction needs information from that block even if given arbitrary oracle information elsewhere.
* [Infinite offers](Reserves.md) passes from infinitely many polynomial-time implementations to a common finite reserve for finitely many request types. The existence test at a given budget is exactly $\Sigma^0_2$-complete in the stated presentation model.
* [Oracle grids](Oracles.md) gives an independent result about relativization. For a uniformly recursive sequence of ports the equality region of P and PSPACE on lower boxes can be any $\Sigma^0_2$ set, including at coordinates where all finite bounds are lifted. The separation in the complement can hold against randomized polynomial time. The same equality diagrams persist for a canonical multilinear extension on the space side.

## Polynomial space, observation and tensor costs

* [Weighted tests](Space.md) gives a language in space $O(n^d)$ with small advantage for predictors using $n^d$ advice bits and time $o(n^{2d}/\log^2 n)$, even with abstentions. It uses Williams's simulation theorem.
* [Prescribed parity](Parity.md) puts that kind of bound on a PSPACE-complete language under two parallel queries combined by XOR. More generally it proves a threshold for adaptive observation of several answers within one group.
* [Adaptive edge tests](Geometry.md) determines the exact tree tensor dimensions for all edge installations, including border lower bounds. A polynomial-time predicate can already have exponential cost in that representation. A separate signed approximation result applies to the test matrix model.

These are informal mathematical proofs. The notes distinguish existing results used as inputs from the arguments given here. No priority or formal verification claim is made.

