# A single-observation hierarchy with one transverse actuator

The physical experiment is fixed. Three distinct masses $1/1000,2/1000,3/1000$ start at $(0,0),(11,0),(0,11)$ respectively. The first and third start at rest. The second starts with velocity $(-10,4d)$, where
$$
 d=d_0+\sum_i w_i b_i
$$
is a sum of signed integer actuator settings and $b_i$ are bits. Each actuator is used once. All settings are made before release. Only one trajectory is run. The observation is whether the first two bodies have distance less than two at time one. Call this a hit. The complementary observation is a miss.

**Lemma.** The bodies remain separated throughout $[0,1]$ for every setting. A hit occurs exactly at $d=0$.

Under free motion every pair remains at distance at least one by the horizontal separation from the moving body and the fixed vertical separation of the other two. Up to a first approach to separation $1/2$ each acceleration has norm at most $4\sum m_i=0.024$. Each position differs from free motion by at most $0.012$. Thus the first approach cannot occur, and bounded acceleration gives continuation. At time one the observed distance differs from $\sqrt{1+16d^2}$ by at most $0.024$. This proves the lemma, with room for noise. In fact independent initial position and velocity errors of at most $1/20$ per vector still permit the same bootstrap with pairwise error at most $0.224$.

## Two permissions

Choices occur in a specified order with perfect information. The controller wants a hit and the challenger wants a miss. A block may contain arbitrarily many independent bits.

* **A** permits the controller to initiate settings and to reopen a challenge after a response. Equivalently a schedule starting with a controller block or containing a controller-to-challenger transition needs A.
* **B** permits a challenge, including a subsequent controller response. Any challenger block needs B.

An instance specifies its schedule and weights. The decision asks whether the controller has a winning strategy. Illegal schedules are rejected. For the four permission sets the **same hit test** gives

| Permissions | Possible words after merging adjacent blocks | Complexity |
|---|---|---|
| None | Empty | P |
| A | Empty or E | NP-complete |
| B | Empty, U, UE | $\Pi_2^P$-complete |
| A and B | Arbitrary | PSPACE-complete |

Here E is a controller block and U a challenger block. With both readout polarities available, exactly $j$ alternating blocks give $\Sigma_j^P$ or $\Pi_j^P$ completeness by initial polarity, for every positive fixed $j$.

**Proof.** The lemma gives a polynomial-time terminal test on binary integers. Boolean quantification gives the stated upper bounds, including by depth-first search for unrestricted prefixes. For hardness take a quantified Boolean verifier with a last existential block. Encode accepting computation by a width-three clause system, adding gate and padding bits in that final block. For each clause let $l$ be the number of true literals including repetitions. Add two fresh controller bits $u,v$ and require
$$
 l-1-u-2v=0.
$$
Exactly the positive counts one through three are feasible. Number the clauses from zero. Multiply each affine residual by $8^j$ for clause $j$ and sum to make $d$. Each residual has absolute value at most four. A nonzero lowest digit cannot vanish modulo eight after division by its power of eight. Thus the hit condition is the conjunction. The resulting integer weights have polynomial bit length and every actuator is affine. This proves the E and UE hardness cases and unrestricted hardness by appending a last existential block if necessary. For any fixed prefix ending universally use a certificate of rejection in the last block and require a miss, giving the remaining polarities.

No logical circuit is part of the measuring apparatus. The weights carry the instance and the hardness is in choosing them through the designated binary controls. In particular this proof does not show hardness of predicting one fully specified orbit in this family. Both permissions are rules for actuation. Neither is a universal attribute of a gravitational trajectory.

## Removing amplitude or interaction

Let $W=\sum|w_i|$. Dynamic programming on the accumulated transverse impulse solves every schedule in $O(n(1+W))$ Boolean table operations for $n$ settings, plus polynomial bit bookkeeping. Start with the hit predicate on final sums and propagate by OR over the two successors at E and AND at U. Thus polynomial total impulse in integer units makes even unrestricted alternation tractable. A large common divisor can be removed by first testing divisibility of the offset and then dividing all weights and offset by that divisor. All-zero weights are decided directly.

There is a more geometric alternative for the digit construction. Retain the individual clause residuals as rows of an integer matrix of actuator incidences. Sweep the actual choice order. At a cut keep only accumulated contributions to rows that touch both sides. Rows whose final setting has passed must be satisfied or the branch has failed permanently. Unstarted rows have known offsets. With at most $w$ crossing rows and absolute row coefficient sum at most $c$, each cut needs at most $(2c+1)^w$ live states plus a failure state. An empty constant row is checked at the outset. The two transition tables are deterministic for a fixed choice and are contracted backward by OR or AND. This is a Boolean tensor description of the interaction across the cut. It proves polynomial time at logarithmic crossing width for constant $c$, even with exponentially large packed impulses. For a miss complement the payoff at the end, including the absorbing state.

The width bound uses the row representation. For a supplied packing one can verify its linear coefficients against the actuator data and its digit bounds before using it. The amplitude rule uses the physical weights alone. For example powers of eight on distinct single-bit rows have exponential amplitude and zero crossing width.
