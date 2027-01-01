# What a family of probability measurements can reveal in a game

Let $C$ be binary tape space with fair coin probability. For each address $a\in C$ take the law of $(a,t)$ where $t$ is fair. A binary reply $s$ on $C^2$ is measurable for the completion of every such law. Its answer at address $a$ is

$$
b_s(a)=\mathbf 1\{\Pr_t[s(a,t)=1]>1/2\}.
$$

Identify replies agreeing almost surely at every address. In an alternating game a move supplies an integer, a tape and a reply. The first player wins when an enumerated finite test accepts a finite history. A test reads integer data, finitely many tape bits and finitely many answers of earlier or current replies at addresses supplied as tape moves in that history. Include the fixed address transformation $d$ that puts successive bits in positive cube positions and fills the rest by zeros. A test may also read at $d(a)$. All prescriptions are effective finite syntax. Failure to accept forever is a loss for the first player. This is open in the discrete topology on **complete moves**. Exact address queries need not be continuous in the tape topology.

Consider two versions, with the same measurements.

* In the first version replies are jointly Borel.
* In the second version replies are required to be zero outside $d(C)\times C$ and constant in the second argument on each fiber. No Borel constraint on the first argument is imposed. They are measurable for the completion of fair product probability and locally constant on a fixed dense open set of full product measure. Indeed $d(C)$ is closed with at most $2^j$ prefixes of length $j^3$, hence null and nowhere dense.

Write $W_2,W_3$ respectively for the sets of winning game indices. Write $T_r$ for full order-$r$ arithmetic truth. Let $U$ be the [whole table of third-order iterations](Towers.md) with computable base. Let $E_4$ be truth of sentences with one existential block over collections of third-order objects followed by a third-order matrix with those collections named.

**Theorem.** With all comparisons in Turing degree,

$$
T_2<_T W_2<_T T_3<_T U<_T W_3<_T E_4\le_T T_4 .
$$

In the second version the same degree holds if all fiberwise measurable replies are permitted. The result depends only on probabilities under the stated laws. In particular changes invisible to every one of these measurements cannot affect outcomes.

## Determinacy and replacement of moves

For an arbitrary set of possible moves mark the accepting histories. Starting there, add a first-player position with some successor already present and a second-player position with every successor present. Take unions at limits and continue to stabilization, which occurs by cardinality. Inside, a strategy decreases entry stages until acceptance. Outside, the second player can stay outside forever. This proves determinacy using ordinary choice.

When legal moves map onto a simpler set and acceptance depends only on their images, the winner is unchanged. Lift a winning strategy from the simpler game by projection of histories and fixed representatives of its own moves. Determinacy suffices for both directions. Thus inaccessible information in a reply is harmless. In the second version $b_s(d(a))$ ranges over **every** predicate on tapes. The remaining answers are zero. In the unrestricted version $b_s$ itself ranges over all predicates. Membership of an address in the fixed image and the inverse on that image are arithmetic. In either case the moves can be represented by third-order objects, with the finite test translated to an arithmetic condition with queries to these objects.

For clarity, the two presentations give the same winning degree even when tests can ask about addresses outside the image. In the unrestricted game simulate the restricted version by reading a predicate on the decoded address for points in the image and returning zero outside. Conversely use $d$ for each query in the unrestricted game. An arithmetic acceptance condition on a finite history can always be used in these simulations. The first player may announce a proposed accepted prefix at a later turn and start a verification game. Use dummy turns, and allow a prefix ending with the most recent opposing move. Quantified integers or tapes are played by the corresponding player, conjunctions challenged and disjunctions chosen. Push negations to atoms. Decoded tapes needed as queries can be supplied as moves with their arithmetic correctness required by a conjunction. True assertions permit a finite win against every defense and false announcements can be defeated. All terminal checks now use finite tests. An infinite play with no announcement loses. This justifies the equivalence without assuming a finite check for membership in a closed image.

## Bounds from strategies

For the Borel case each reply has a real code, a well-founded countable tree of unions and complements of basic cylinders for its one-set. These codes describe precisely Borel sets by closure under the defining operations and induction on the trees. Validity is second-order expressible. The answer at $a$ is second-order expressible as well. Assign to each node its fiber set modulo null sets by a sequence of clopen approximations converging in measure. Finite cylinder unions are dense for this distance, by closure under complements and countable unions using truncation. A Cauchy sequence has a measurable limit by taking a subsequence of summably small successive differences and its eventual value almost everywhere. Distances, Boolean operations and mass are thus given by limits on codes. At a union require distance to the successive finite unions to tend to zero. Induction gives existence and uniqueness modulo null sets. All the tests are arithmetic once the table is supplied.

Using valid codes as moves is harmless by the replacement argument. A strategy for either player is a set of reals describing its graph on coded finite histories. Legality, being a strategy and the winning requirement on all plays are second-order in that graph, since a sequence of reals is one real. Thus both answers have existential third-order definitions. Likewise for the second version a sequence of third-order objects is one third-order object by tagging, and strategies are fourth-order objects. Both answers have existential fourth-order definitions.

Here is the strictness argument for either type. Existential top-block truth itself belongs to that class since a further object in the block can record satisfaction of the varying lower-order matrix on all assignments. Assignments and a formula index pack into a single object one type lower. The lower-order clauses for the truth table determine it uniquely. The universal existential relation cannot have a complement in the same class, since negating on the diagonal would produce a missing section. A set having both definitions cannot compute this universal truth. Any terminating oracle record can be verified by supplying positive certificates in the appropriate polarities for its finitely many answers. Apply this to either possible output. Thus $W_2$ lies strictly below existential third-order truth, and $W_3$ strictly below $E_4$.

## Lower bounds and the whole table

A question has games for both answers if the two polarities have uniform winning tests. The family is closed under finite Boolean operations and under quantifiers over the available move types by giving the choice to the appropriate player. In particular variable finite formulas are handled by a single syntax evaluator, with named predicates queried by the corresponding polarity game. Equality of sets can first be removed by extensionality. The two games for an atomic query in the third-order language use the measured bit or its negation. In the Borel version ignore replies to obtain games for both polarities of $T_2$. In the second version use all the move fields to obtain both for $T_3$.

In fact $U$ admits both polarities in the second version. The validity of a pair of formulas specifying an order is a third-order assertion by substitution. For a positive row query require validity, presence and then the indicated truth question. For a negative one allow invalidity or absence or the negative question. When evaluating a sentence at a valid row, a query to a prior column goes to that earlier row in the requested polarity, with comparison and presence checked by evaluating the order formulas. Out-of-range bits are zero. On invalid orders the recursive branch can be irrelevant because a conjunct can be challenged or a disjunct selected. On valid orders correctness follows by induction on the order and on finite syntax. This uses a single finite description with integer labels for positions. A play following earlier rows cannot descend infinitely. The same proof admits the table with an additional final truth step by using these two games for its oracle answers.

Whenever $A$ admits both games, halting relative to $A$ reduces to the winning index set by a finite transcript assertion with the same two games for answers. The ordinary diagonal then gives strict inequality above $A$. Apply this with $T_2$ and $U$. The intervening strictness $T_3<_T U$ also follows from the two-point order of [Towers](Towers.md). This proves the chain.

## Further iterations

The proof of the lower bound works with any base $X$ admitting games for both answers. Thus replacing $X$ by the entire table $U(X)$ preserves the property. Along any fixed computable well-order put at each stage the table for the join of the earlier outputs. One interpreter keeps the outer label as well as the current inner query. Requests to the outer base go strictly earlier in the outer order. Well-founded induction first there and then inside each valid inner order proves the claim. The full join still lies strictly below $W_3$ by the same halting argument.
