# Complete EFX with bounded numbers of types and with exceptional goods

Given $n$ agents and $m$ indivisible goods, can we assign every good exactly once so that each agent values her share at least as highly as every other share after deleting **any** single good from that share? Even zero-valued deletions count. This is the strong form of envy-freeness up to any good (EFX). The general additive question remains open here.

Unless otherwise indicated, valuations are nonnegative and additive. Goods of one type have identical values to each agent. Different agents can give them different values.

## Computer-assisted results

| Agents | Goods | At most | Method |
| --- | --- | --- | --- |
| Any positive $n$ | $m\le n+9$ | 3 types | [Population bound, valuation polygons and perfect matchings](Nine.md) |
| 4 | $m\le14$ | 4 types | [Unsatisfiability of comparison constraints](Four.md) |

The first argument removes an agent with a favorite singleton. If reinsertion could always fail, the small bundles causing these failures would have to cover the population under a counting constraint. With three types this reduces the search to at most 27 agents. The [allocator](Allocate.md) uses the same observation to handle large populations.

The second argument encodes the **failure** of each allocation as a Boolean clause and rules out inconsistent signs using integer addition. The verification relies on a SAT solver. Both notes contain the full programs and replay instructions. These are computer-assisted arguments without proof-assistant certification.

## Sufficient conditions without a limit on types

* [Matching all but two agents to favorites](Two.md) treats $m\le 2n$ when a set of $n-2$ goods can supply distinct favorites to the remaining agents after any two sit out. The result allows arbitrary monotone valuations and includes a construction.
* [Exceptional goods in each valuation row](Excess.md) permits different exceptional sets for different agents. For example, with five extra goods and at least 16 agents the two highest values per row can be unrestricted if the rest lie within a factor of two. A matching lower bound shows why the construction sometimes needs a triple.
* [One distinguished good](Favorites.md) treats $m\le 3n-2$ when at least one agent ranks that good first and, for each agent, any two other goods together cover any one other good. A related condition covers larger supplies.

Each of these arguments is independent of the computer searches. The results concern existence for specific classes of instances. They make no claim of priority.
