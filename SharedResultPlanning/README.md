# Sharing several conclusions from one purchase

The same solver call can determine several facts. For instance, the [circle solver](../CircleLottery/README.md) gives both an adaptive and a fixed price. A single [root solver](../RootListPrices/README.md) result contains a generic size and exceptional prime cases. How should we order these purchases together with a [block minimax query](../ExchangeableObservation/README.md) when the price cap is absolute but we care about average spending?

The [implementation](Source.md) takes a finite contract. Each purchase returns one category, determined by an ordered list of tests on the checked result with a final fallback. Each test is a conjunction of JSON field comparisons. An acceptable final response is specified by a Boolean formula on category names. A purchase has a nonnegative integer cost. A planning distribution is supplied as a rational mixture of independent categorical distributions.

**Theorem.** The planner finds the least expected cost under a worst-case cap or proves that the contract cannot be fulfilled within the cap. Correctness and the cap apply to **every** category assignment, even ones assigned probability zero. The expectation describes the supplied planning distribution. It is not an empirical estimate of mathematical truth or running time.

## A measurement with no place in the answer formula

Take three bits $A,B,C$ costing ten, ten and one. Return $A\land B$. Give equal weight to the worlds $(1,0,1)$ and $(0,1,0)$. All eight worlds must still receive the correct answer.

At cap twenty the least expectation is fifteen. On either first expensive test, half the planning mass requires the second one. Testing $C$ first would leave too little budget to handle some possible continuation. At cap twenty-one the least expectation is eleven. Buy $C$, then ask the expensive bit predicted to be zero. If it is one, buy the other expensive bit too. This last step has zero planning probability but is required for correctness. An expensive test first still costs at least fifteen in expectation, and after $C$ at least one expensive test is mandatory. Thus removing every variable absent from the Boolean goal can lose the optimum.

## Algorithm and proof

Use the [symbolic diagram](../SymbolicPortfolios/Source.md) for the answer formulas. Give each purchase a block of indicators constrained to have exactly one true entry. For each answer compile the implication from all these constraints to its acceptance condition. Buying an item fixes its entire block, and the corresponding cofactor is obtained by following the selected indicator high and all its siblings low. After any sequence of purchases the answer is valid on every continuation exactly when its implication reduces to the constant true node. Unused items stay in the planning state because they may be informative about future outcomes.

Let $w_h$ be the current posterior weights of the independent components. Component $h$ gives item $i$ the categorical law $p_{hij}$. Given the remaining items, residual cap and current diagram nodes, a constant true answer costs zero. Otherwise try an affordable remaining purchase. For each possible category $j$ compute
$$
q_j=\sum_h w_h p_{hij},\qquad w'_{hj}=w_h p_{hij}/q_j
$$
when $q_j>0$. For a zero-mass branch choose any normalized posterior. Such a branch must still have a feasible continuation. Its cost has no effect on the parent's expectation. Conditional on the component the unobserved items keep their original laws. Thus this state contains all information needed by future decisions.

A first purchase of price $c$ requires all child problems feasible at the old cap minus $c$. Its best expectation is $c+\sum_j q_j V_j$ where $V_j$ is the optimum at that child. Minimize over first purchases. Repeated purchases can be omitted because the category is deterministic. Induction on the remaining count proves the assertion, including at zero prices. Randomizing the first decision cannot improve the minimum. The program memoizes exact states, then emits only the reachable part of the selected policy.

## What the checks mean

The planner uses no observed result values during optimization. It assumes one deterministic registered solver per distinct purchased problem, with a stable JSON result and a verifier. Replaying a transcript recomputes the optimal plan and the canonical solver results along the actual path. It checks the module verifiers as well. A test of an auxiliary field refers to the precise contract of that module. For example a bound must retain its direction, and a sufficient test cannot be reinterpreted as a necessary one. Explicit fallback cases keep the plan valid if an expected field is absent. Purchase the same task only once and refer to its category labels as often as needed.

In the combined example the three prices are two, four and five. Under the specified independent uniform category weights the expected cost is $25/6$, with a hard maximum of eleven. The test suite includes 72 explicit distribution comparisons and altered certificates. All proofs here are mathematical.
