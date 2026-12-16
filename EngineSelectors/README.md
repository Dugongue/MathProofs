# Simultaneous optimality without listing every policy

The [parametric reachability planner](../EngineMarkov/README.md) can have exponentially many candidate policies even for a single action tie at each state. Here is a second exact algorithm for the same input. It discovers enough value formulas to cover the parameter interval, then synthesizes a common optimal policy directly from graph paths. The returned policy can be absent from the list that produced the formulas.

On constant transition support, each common-policy test needs only intersections and reachability. The method also handles changing support at the endpoints by branching when selectors disagree. The [Python implementation and tests](Source.md) use the files in [EngineMarkov](../EngineMarkov/Source.md) as well as the base Engine. Run `python selectors_mdp.py < case.json` with the same input as the earlier planner, or `python test_selectors.py` for the comparisons.

## The common-policy theorem

Fix any nonempty family of parameter values. At each state intersect the sets of actions that give equality in the Bellman inequality for the **true optimal value** at each parameter. Call these intersections $A_i$. Let a support graph contain all positive-probability edges, labeled by their actions, and let $L$ consist of all states with a path to success in that graph, including success itself.

A deterministic stationary policy is simultaneously optimal from all states exactly when

1. it chooses an action in each $A_i$, and
2. in each distinct support graph, the selected edges still allow every vertex of $L$ to reach success.

Necessity follows by first-step conditioning and positivity of the optimal probability on $L$. Conversely, outside $L$ the value is zero. Inside $L$ every selected state has a path out to success. Thus at any fixed parameter the restricted transition matrix has powers decaying geometrically in blocks of the state count. The selected first-step equations have a unique solution with the given boundary values. The optimal value solves them by the equality condition, so it equals the selected policy's actual hitting probability.

For a single support graph, delete edges whose actions are excluded. If every $A_i$ is nonempty and all of $L$ still reaches success, choose an allowed action at each live ordinary vertex with an edge decreasing the distance to success. Fill other states arbitrarily from their intersections. This proves sufficiency with a linear graph search using reverse edges. The implementation uses repeated scans.

For several support graphs, try such a selector from each. If a graph has lost a path there is no solution. If any candidate works in all graphs, stop. Otherwise two candidates must disagree somewhere. Branch over **all** currently allowed actions at such a state, fixing it once in each child. This exhausts the solutions and terminates because each branch fixes a formerly variable action. For affine interpolation there are at most three distinct supports.

The path condition matters even with one state. Let two actions have success probabilities $t$ and $1-t$, each returning to the state on failure. Both are greedy for the value one throughout the interval. Neither is simultaneously optimal at the two endpoints. One test of $-t\ge0$ suffices to choose correctly.

## Finding the optimal values

At each endpoint and at rational parameters requested below, evaluate an arbitrary stationary policy and switch at every state admitting a strict expected improvement, keeping ties unchanged. Let $v$ be the old hitting vector and $T$ the new first-step map. Then $Tv\ge v$, strictly at each switch.

To see why this implies real improvement, consider a closed recurrent class of the new policy away from the terminals. At a maximum of $v$ in that class the averaging inequality implies every successor has the same value. Propagation throughout the class makes it constant. No switch occurred there, so the old hitting probability on that class was zero. On the remaining transient states, iteration from $v$ converges to the new hitting vector because the boundary values agree and all transient states have paths out. Thus the new hitting vector dominates $Tv$. At least one coordinate increases strictly whenever a switch occurs. Finitely many policies imply termination, and the final Bellman inequalities certify optimality.

Start with policies obtained at the endpoints. On the open interval compute the polynomial Bellman gaps for the discovered policies, including zeros at selected actions. Apply the exact sign decomposition from [EngineMarkov](../EngineMarkov/README.md) to these gaps and the test polynomials. If an open component has no certified optimal policy, run strict improvement at its rational representative and add the resulting new policy. Repeat until all open components are covered. This ends because an uncovered point forces a new policy. Every remaining interior root is covered as well. A policy certified on an adjacent open component stays optimal at its boundary by continuity of the gaps and positivity of the interior determinant.

For each resulting cell, any discovered optimal policy gives the same value vector, so its zero gaps give all greedy actions. Common-policy tests now use the theorem above. Equal replies need not mean equal optimal values. We first check every complete reply string, then use the Engine's minimax recursion with this common-policy test at each node. Exactness follows because every cell retains all reply bits, greedy sets and the support graph. Plan replay checks the chosen policies against those same data.

## Size and checks

If $k$ policies suffice in the discovery loop, $a$ is the total number of actions, $n$ the ordinary state count and $d$ the sum of test degrees, the final decomposition has at most $ka(n+1)+d$ interior roots. On fixed support no enumeration of tied policies is needed at leaves. The number of improvement steps, discovered policies and observation transcripts can still be exponential. Different support graphs can also force exponential branching.

For a chain of 42 states with a self-loop and a forward action at each state, all $2^{42}$ policies are greedy at the optimal value one. The only optimal policy always goes forward, reaching success. The test recovers it from a single discovered value formula at price zero. It also compares prices and returned plans with full enumeration on 48 random two-state examples, and checks 200 joint graph searches by enumerating all 32 choices on five states. These are executable checks accompanying the mathematical proof.
