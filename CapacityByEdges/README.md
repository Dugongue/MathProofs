# Specified edges and short tests of Shannon capacity

These informal proofs study how much can change while the best short codes agree. Capacities use multiplicative units.

* [Exact capacity tables](SingleEdgeTables.md) gives necessary and sufficient conditions on a nonnegative algebraic table of excesses above a common independence number. Adding a designated edge can decrease the entry by any amount between zero and one. All coordinate constraints of this form can be realized together, one edge per coordinate. The order can be arbitrarily close in ratio to the independence number, with a linear deficit for all codes leaving the common alphabet throughout the stated interval.
* [Distributed capacity](DistributedCapacity.md) realizes every Boolean function by private edges with two possible capacities. It gives linear randomized communication lower bounds in graph order even when the entire lists of near-optimal codes agree through exponentially many lengths in a power of the order.
* [Linear tests](LinearTests.md) gives a linear initial-power bound in the simple-pole case, including the stationary polynomials used for the table construction. The general initial-power question remains open.

The first and third notes address questions from [Ganz, *The arithmetic of Shannon capacity and the delay of zero-error gains*, Chapter 24](https://hexagonmath.org/pdf/2612.02558v1#page=97). The table theorem is an existence result for sufficiently large orders depending on the table. The second note gives separate explicit order estimates.
