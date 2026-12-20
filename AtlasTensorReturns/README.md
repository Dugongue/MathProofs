# Four graph problems through tensor observations

The [ProofAtlas v36 status-6 list](https://www.proofatlas.ai/data/open-problems/top500-v36-status-6.json) supplies the numbering. **All four results are partial.** Each proof states hypotheses under which a requested conclusion holds. These are written mathematical arguments for review, without formal verification or a priority claim.

| Rank and problem | What the proof establishes | Scope |
| --- | --- | --- |
| [362 · Evasiveness](Evasion.md) | A signed product bounds how many positive and negative inputs require every edge query. The bound can be exponential. | Requires specified behavior on orbit graphs and bicliques. |
| [401 · Edge reconstruction](Deck.md) | Fewer than $5\cdot2^{r-3}$ distinct completions force reconstruction unless the completions satisfy all four tests, including a pairing with orthogonal endpoint differences. | The anchor leaves $r\ge3$ edges. The number or structure of completions may fall outside the test. |
| [473 · Graceful labeling](Graceful.md) | Each complementary pair of base labels permits every positive split of $2m$ vertices for $m\ge5$. All pairs can choose their splits independently. | Uses a graceful base and constructs the substituted shapes. |
| [499 · Stanley's tree conjecture](Stanley.md) | A tree meeting the size or moment bounds is distinguished from every other tree. Five copies of any rooted branch at one new vertex suffice. | Uses a unique centroid and enough recoverable coefficients per branch size. |

## How the Universal Engine combines the arguments

The [tensor composition laws](../TensorCompositionLaws/README.md) distinguish products of independent choices from correlated systems observed only through moments. In the graceful construction the shared digit is the only coordination needed between row pairs. In edge reconstruction, the last unknown tensor moment can conceal a parity choice. For Stanley's problem, positivity of a sum of squares instead detects a missing branch type. The [collision tests](../TensorCollisionLaws/README.md) describe which worlds a query can separate. In evasiveness the last split must separate a positive and a negative graph, and a signed trace counts how many such splits are unavoidable.

### An exact price for solving several graph instances

Take any number of independent labeled graphs with properties satisfying the nonzero trace tests in the evasiveness proof. Write $N_i$ for the number of possible edges on graph $i$. A round can inspect one edge on each of at most $k\ge1$ different graphs. If it suffices to determine the answers on any $r$ graphs, chosen adaptively, sort the $N_i$ in increasing order. For $1\le r$ at most the number of graphs, the optimal worst-case number of rounds is

$$
\max\left(N_r,\left\lceil\frac{\sum_{i=1}^r N_i}{k}\right\rceil\right).
$$

Indeed in each coordinate maintain the minimum remaining worst-case decision depth. It starts at $N_i$ by the trace theorem. At any query some nonempty reply leaves depth at least the old depth minus one, since otherwise attaching the two optimal subtrees would lower the old depth. Choose those replies simultaneously, possible by independence. Each reported coordinate ends at depth zero and hence must have paid its full count. Both the maximum and the sum are minimized by the first $r$ coordinates. For the converse assign consecutive blocks of $N_i$ slots to these graphs, distributing slots cyclically over the claimed number of rounds. Each block visits a round at most once and no round gets more than $k$ slots. Scanning the indicated edges works.

This application of the [shared query price theorem](../TensorCompositionLaws/Prices.md) also explains a limit on the argument. Edges of a single unknown graph divided into blocks need not give independent local answer tasks. Applying this price formula to such blocks would require a separate proof.
