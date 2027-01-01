# One recurrence probability above all computable orders of game questions

The degree $W$ in [Games](Games.md) is the degree of deciding which effective open games on Baire moves are won by the first player. We now allow later questions to call earlier games in either polarity, including at limit stages. One repeated-visit rule exceeds the whole resulting table.

## Games with a decreasing phase parameter

Fix a computable well-order $L$. At a stage $a$ use a game of alternating Baire moves and effective finite observations, initially with the first player as claimant. A finite signal may declare either player the winner or start a new phase at some $b<_L a$ with either player as claimant. The signal and its data must be recognized from finite history information. If a phase lasts forever without a signal, its claimant loses. Histories and any earlier real inputs remain available. There cannot be infinitely many phase changes.

For a precise effective syntax use a program enumerating cylinder instructions on finite histories, with the current phase data supplied. At round $k$ check the first $k$ steps of the enumeration against at most the first $k$ digits of each of the first $k$ moves, requiring all the digits of the instruction to be available. Use the first applicable instruction in that round. A jump to an invalid or nondecreasing position loses for the claimant. Earlier moves can be retained as parameters for the next phase. Reset the local observation clock at a change. Programs can include dummy rounds. Separate instructions can use prefix-free tags or the stated priority convention. This makes every finite step effective on a valid presentation.

Let $W_{L,a}$ be the winning index set at this stage with the first player initially claiming. Let $\mathcal G_{L,a}$ be the corresponding class with input parameters. At the bottom its degree is $W$. An opponent victory signal can be simulated by a permanent nonwinning state. Conversely finite open success signals give the original games.

**Stage theorem.** For each $a$, $W_{L,a}$ is the greatest degree of an individual measurable probability in this class and the least degree uniformly evaluating inner measures. It strictly exceeds the join of all earlier index sets. It even strictly exceeds the [whole iterated truth table](Games.md) built over that join.

To prove determinacy here, assume all lower phases determined. Treat an exit to a determined phase as a terminal outcome according to its winner. For the current claimant use the reachability fixed point of [Games](Games.md) on the resulting positions. This argument uses only the set of terminal outcomes, with no effective test for it required. It supplies a winning strategy for one side. Induction proves determinacy and allows interchange of player roles when entering a lower phase.

The positive quantifier and Boolean constructions in [Capacity](Capacity.md) still work by doing the finite preliminary choices in the initial phase. Entering the game at the same stage simply continues its simulation. Thus the lower-cut proof gives the probability assertions, including attainment by the interval coding of the universal index set. For each earlier question, either polarity can be tested by an immediate exit to its stage with the appropriate assignment of roles. The join of all earlier sets therefore has both descriptions uniformly at $a$. The truth and well-order interpreters of [Games](Games.md) use only preliminary syntax choices followed by one invoked game. They work unchanged at this stage. An ordinary halting diagonal then gives strictness over the resulting tables.

## Removing every supplied order bound

Let $D$ record the validity of every program for a computable well-order and the winning bits for every program and starting position on every valid order. Set all other bits to zero. Define $W_\infty$ to be the winning index set of games on Baire moves with payoff to the first player

$$
\text{a finite observation reports success at infinitely many rounds}.
$$

The reports must be computable from finite information, with bounded checks as above. This is the effective countable-intersection-of-open-sets objective. Indeed use the open conditions of some report after each prescribed bound. Conversely, for a list of open tests, at round $k$ find the longest initial segment through $k$ certified by the bounded checks so far. Report each strict increase, using cumulative checks. Infinitely many reports mean all tests were passed.

**Recurrence theorem.** One has $D<_T W_\infty$. The degree $W_\infty$ is attained by one relatively open probability event on the calibrated power space and by one raw probability in the Gaussian experiment. It is also the exact uniform degree for inner measures of the repeated-visit games.

On valid orders simulate the phase game. Report at every round where the current claimant is the second player, using permanent success or permanent failure after a declared outcome. On infinite plays the claimant eventually stabilizes. Hence infinitely many reports give exactly the first player's winning condition. To express the other answer, exchange roles and complement the reports. Eventual stabilization and the determinacy just proved justify this step. Dummy moves adjust which player moves first.

Both validity and invalidity are tested by games for second-order formulas. For a positive row answer require validity, a legal position and a win. For a negative answer allow any failed preliminary condition or a win after exchanging roles. Invalid programs need never be recognized as such by the simulator. Run their checks by bounded dovetailing, waiting with the same status for computations to finish. For a valid order this merely inserts finite delays, with forced dummy rounds when needed. For an invalid order the preliminary logic already forces the correct answer. Thus $D$ admits both game descriptions for the repeated-visit rule.

Finite preliminary choices and arithmetic side conditions work for this objective as well. Ignore the finite initial rounds and use a constant report on a terminal decision. In particular the ordinary halting problem relative to $D$ reduces to $W_\infty$, proving strictness. This argument requires no determinacy assertion for arbitrary games with infinitely many reports. It uses determinacy only for earlier well-founded phase games. The same positive closure and [compact witness argument](Capacity.md) now prove the probability classification. To attain the degree give disjoint rationally indexed intervals of lengths $2\,4^{-e-1}$ to the indices $e$ of winning games, with the raw scaling of [Basis](Basis.md) when required. A player proposes the interval and faces either a membership challenge or the corresponding game. This event is Borel independently of the complexity of general winning sets.

## A smooth repeated-visit test

Keep the interval update and legal move set $M$ of [One contracting game](SmoothGame.md). Use a new fixed nonnegative smooth observable for the universal report at the **current** finite history. That history can be unpacked uniquely at every reachable state. A positive report at a given round is determined by finitely many move digits. Its preimage among tapes is relatively open, uniformly by the finite verification, because each required Baire digit has a finite unary code. Enumerate the cylinders with a verified report at their indicated depth. Use exactly the weighted bump construction there. For the universal program with a numerical index in the initial state use a self-delimiting index, allowing a fixed finite delay to parse it. The same construction handles the fixed program with a whole input tape by permitting bounded inspection of its digits at each round.

The observable is positive infinitely often exactly when the simulated play reports infinitely often. It has the same Gevrey bounds, and the state update is still strictly contracting. This realization uses the specified noncompact legal moves inside the compact interval. The [compact closed-target result](Closed.md) concerns the earlier reachability degree $W$.
