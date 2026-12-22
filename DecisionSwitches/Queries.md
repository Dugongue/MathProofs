# Optimal batches of halting questions for finite evidence graphs

Fix a finite directed graph with root and finite nonempty sets A(v) of acceptable answers. Input is a program enumerating moves of a walk from the root, promised to emit finitely many moves, with no end signal. Output any acceptable answer at its final vertex. Programs may remain silent forever. Each batch contains questions to the ordinary halting set, fixed before any answers in that batch arrive.

Play the following game with budget k. Choose a legal initial answer. An adversary moves along an edge and the player replies legally, losing one unit for changing the answer. The adversary can stop anywhere. Let K be the least budget guaranteeing survival, or infinity.

**Theorem 1.** K is effectively computable. It is zero precisely for a common answer over all reachable vertices. It is finite precisely when each reachable strongly connected component has a common answer.

Indeed a constant strategy works exactly in the first case. In the second, keep one common answer per component. The condensation graph is acyclic, giving an upper bound of the number of reachable components minus one. Conversely within a component with empty intersection the adversary can repeatedly visit all its vertices, forcing changes. For each budget up to the finite bound solve the safety game on vertex, answer and remaining budget. Delete states having a move with no affordable surviving reply until stable. Surviving states admit a strategy and the deletion ranks force finite loss elsewhere. The initial answer is freely chosen.

**Theorem 2.** Successive batches of capacities $b_1,\ldots,b_r$ suffice exactly when

$$\prod_j(1+b_j)\ge K+1.$$

Ordinary computability is exactly the zero case. If K is infinite even a total computable bound on the number of adaptive halting questions as a function of the program index is impossible. Unbounded adaptive access always suffices.

For the upper bound follow a winning strategy. There are at most K changes. The event of reaching change number t is enumerable, hence testable with one question. Split the possible counts into at most $1+b_1$ consecutive blocks of size at most the remaining product and ask the separating thresholds. Continue within the selected block, then replay until the known final change count is reached. With unbounded access just ask if another move will occur and wait for it when the answer is positive.

For necessity approximate the proposed machine for s steps at stage s using the frozen finite stage-s enumeration of the halting set. Omit timeouts, malformed outputs and branches exceeding the profile. On valid inputs the sequence eventually gives the true output since the true run is finite. The sequence of retained answers changes at most the product minus one times, even on invalid inputs. Indeed within stages having a fixed earlier transcript, the next questions are fixed whenever reached. Their positive bits increase, giving at most one more consecutive group than the batch capacity. Iterating over retained stages partitions them into at most the product many groups with constant output. A machine stopping early can be viewed as asking empty batches.

Suppose that budget loses. By Kleene's recursion theorem make a program knowing its own index. At the root wait for a retained approximation legal there. Use it as the first game answer. Emit the adversary's forcing move, then wait for a legal retained answer at a strictly later stage, and repeat until budget violation, after which emit nothing. If any wait lasts forever the walk is finite and the purported solver must stabilize legally, a contradiction. The game forces loss after finitely many replies. But the sampled replies form a subsequence of the approximation, so cannot exceed its change bound. This proves necessity. With a total computable bound q on indices, compute q(e) inside the same self-referential program and use $2^{q(e)}-1$ as the budget for singleton batches, truncating all longer simulations. This proves the infinite case.

**Theorem 3.** In the asynchronous product, where each move advances one coordinate along an edge and answers are legal tuples, K is the sum of the individual values even though changing many entries at once costs only one.

Independent strategies give the upper bound. For each positive finite value in turn play the adversary forcing that many changes in its coordinate, starting from the current legal answer at its untouched root. Freeze that coordinate when the target is reached. These disjoint time intervals each incur at least their target cost. An infinite coordinate alone defeats every finite budget.

Consequently n independent copies with finite K need exactly nK parallel questions or $\lceil\log_2(nK+1)\rceil$ sequential questions. For a fixed total and round count distribute capacities as evenly as possible, since shifting one unit from a larger to a smaller capacity increases the product whenever they differ by at least two.

**Example.** Start with m answers and permit deletion of one surviving answer at a time down to size t. Legal answers are the survivors. Every completed walk admits a constant answer in hindsight. When $2t>m$ even arbitrary pairs of vertices have a common answer. Yet K equals $m-t$ by deleting the player's current choice at every step.

The exact bounds transfer to any representation from which the walk can be enumerated computably and into which arbitrary walk programs can be compiled computably, with legal answers preserved in the required directions by computable maps. The two reductions compose directly with the upper algorithm and any proposed solver. For background on the classical bounded-query setting see [Gasarch's notes](https://www.cs.umd.edu/~gasarch/COURSES/452/S25/notes/bdq452.pdf).
