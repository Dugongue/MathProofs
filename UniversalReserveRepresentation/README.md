# Representation of resource-bounded simulations by scalar prices

A finite list of multidimensional costs admits **one finite reserve** that works for every feasible monotone response rule on that list. The rule can change at every round. Testing feasibility needs only nonnegative scalar prices. The strategy is integral, permits adaptive requests, and needs neither the prices nor a prediction of future demands.

These are informal mathematical proofs for review. The models specify what must be preserved and which costs can be carried between uses. No priority or formal verification claim is made.

## The central equivalence

A request contributes stock $u$. A response offers possible actions from a finite cost alphabet $V$. After one action of cost $v$ is selected, the state must change from $k$ to some $k'$ in the reserve with $v+k'\le u+k$. The choice of offer precedes the selection of the action. A set of actions succeeds if it contains a legal offer.

The following conditions are equivalent for any family of requests on $V$.

1. Every nonnegative price $p$ makes the set of actions costing at most $p\cdot u$ successful for each request.
2. One can meet all requests using a finite reserve computed from $V$ alone.
3. Every horizon can be met with sublinear initial credit, even if a different strategy is permitted for each horizon.

A failed test gives a linear loss. The positive direction has a finite construction. If an offer must intersect a specified set of actions, the budget must dominate a convex combination of their costs. At most $d+1$ costs are needed in dimension $d$. Keep a reserve for each small subset of the alphabet. From the **same** initial state the available actions then hit every obstruction to success. See [Representation, Theorems 1 and 2](Representation.md) for the proof and the resulting representation of semilattice-valued observations by filtrations.

For a fixed reserve menu the plan can depend on the current state. For example, a payment of $(1,1)$ each round can sustain outputs costing $(2,0)$ or $(0,2)$ by alternating between $(1,0)$ and $(0,1)$. No one output fits the incoming budget alone. If the very same auxiliary vector must be restored after every round, cancellation gives $v\le u$ and this example ceases to work.

## How the results fit together

| Question | Result |
|---|---|
| Which operations are observable, and how many implementations are indispensable? | [Recovery](Recovery.md) gives a context congruence, exact deletion regions when tests can also disappear, and a minimum behaviour count satisfying $h(S\times T)=h(S)+h(T)-1$ for independently budgeted nonempty diagrams. |
| Can one diagram simulate a symbol across several domains, including witness multiplicities? | [Simulation](Simulation.md) bounds private variables and repeated atoms for nonnegative integer tensors at any fixed clipping threshold. |
| Can these simulations be composed, sustained indefinitely, and disabled by specified removals? | [Compilation](Compilation.md) translates complete bounded implementations into price tests, gives all minimal permission deletions and proves composition and transfer of exact counts for Boolean primitives at cap two. |
| Can the comparison retain algebraic equations through specialization and unbounded depth? | [Polynomial](Polynomial.md) gives a finite basis of actual polynomial-tree experiments and one target reserve for all source libraries and coefficient changes. A failed comparison can be witnessed by a quotient ring. |
| How hard is the comparison itself? | [Complexity](Complexity.md) gives P in fixed dimension and coNP-completeness in variable dimension for one linear demand, a dimension-sensitive clique reduction and a hierarchy of quantified installations ending in PSPACE. |
| How large must a reusable state space be? | [Transfers](Transfers.md) gives an acyclicity criterion, exact forest state counts and sharp costs for complete graphs. One linear demand can force exponentially many distinct states. |
| What does the cost mean for tensors? | [Costs](Costs.md) proves simultaneous optimality for symmetric increasing convex costs on public tensor-star menus. For three spokes and whole batches of size $D$, minimum total reserve $2D-2$ requires exactly $D^2+\binom D2$ states. |

## Distinctions that matter

The coefficient comparisons use separate affordability of the tests generating an ideal. The tensor compilation theorem charges all operations in a replacement together. The stock-only multiplication in the ideal theorem does not introduce new coefficient equations. The tensor reserve is a public menu of allowed states. No conclusion about the exact return of a single fixed quantum state follows.

The results classify local substitution and repeated service under the stated interfaces. An arbitrary polynomial-time reduction may use global information unavailable to a local translator. A missing local simulation by itself does not separate complexity classes.
