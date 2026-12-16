# Complete EFX for additive goods

**Main result.** For any number $n$ of agents with nonnegative additive valuations, a complete EFX allocation exists when there are at most three types of goods and at most $n+7$ goods in total. Each agent can have her own values for the three types. Equivalently, the columns of the valuation matrix take at most three distinct values as vectors. Its rows may all be different.

This is a computer-assisted partial result on [ProofAtlas 390](https://www.proofatlas.ai/open-problems/). Complete EFX requires assigning every good, with no agent preferring another bundle after **any** one good in it is removed. This includes goods worth zero. The unrestricted existence question remains open here.

## The main proof

[The cutoff and matching proof](Cutoff.md) bounds the size of a smallest counterexample. Removing an agent with a favorite good can fail only if some bundle after deletion is worth more to that agent than any singleton. Counting the other agents who would have the same objection bounds the number of agents that need checking. For seven extra goods the cutoff is 21 agents. Across the six excesses from two through seven, the program checked 1,434 supply cases and 76,176,398 leaves of the valuation search. A perfect matching then certifies a whole region of possible real valuations at once.

[The allocation algorithm](Allocate.md) applies the removal rule to actual instances, including populations above the cutoff. [The direct search](Search.md) describes the geometry used in both proofs and gives stronger fixed-size results for some agent counts, including four agents with up to 22 goods of three types.

## Results with no limit on the number of types

* [Contested favorites](Finite.md) allows each agent to have one exceptional favorite. If every remaining pair covers each remaining single good in that agent's valuation, the construction works through twice the agent count and in further cases described there.
* [Delayed picks](Structure.md) handles exceptional goods under explicit value inequalities. The proof uses matching and shortest paths.
* [Repairing unfair allocations](Repair.md) gives a budget test for commonly ranked reserve goods and a separate criterion for full envy-freeness based on distances between valuation rows.
* [Searching for counterexamples](Counterexamples.md) bounds the individual integer values needed in a search and builds a Boolean circuit using Hall's theorem. The unrestricted four-agent, ten-good search has not been completed.

## Verification

The proof checks are executable and use exact integer or rational arithmetic. No proof-assistant verification or priority claim is made. The source blocks in the linked notes are sufficient for replay.

1. Save the C++ block in the cutoff note as `hall.cpp` and compile with `g++ -std=c++17 -O3 hall.cpp -o hall`. Run the two Python blocks of that note in order from the same directory using Python 3.11 with assertions enabled. This checks the geometric bound and all matching runs.
2. For the separate fixed-size table, use the instructions in the direct search note. Keep C++ assertions enabled in both programs.
3. The allocator and repair examples run with standard Python. Only the optional counterexample circuit tests require the UniversalEngineReductions Python modules and `python-sat` with CaDiCaL.

The two searches overlap in small cases. Their counts should be read separately.
