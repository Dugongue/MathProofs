# Three families of reverse mathematics reductions

The files are independent. Each studies what can be recovered from a particular kind of answer. A path-length budget, a uniform stage and a homogeneous tail supply quite different information.

| Question | Start here | Main declarations |
|---|---|---|
| How far must we walk to detect a witness? | [Witness ladders](RMWitnessLadder.lean) | `WitnessLadder.budget_iff`, `encode`, `decode` |
| When can pointwise success be made uniform? | [Observation compactness](RMBarDuality.lean) | `ObservationCompactness.fan_iff_branch`, `countablePower` |
| Can one sequence work for many pair colorings? | [Ramsey reductions](RMPairReductions.lean) | `RMPair.fusion`, `diagonalPairs` |

## A graph that measures the first witness

Take two vertical rays with vertices at heights 0, 1, 2, … . A Boolean test at height $i$ installs a horizontal rung exactly when it succeeds. Start at the left foot. A budget of $k$ steps suffices to reach the right foot exactly when

$$
\exists i\; (p(i)=\mathrm{true}\;\land\;2i+1\le k).
$$

If the first positive test is at height 3, seven steps suffice and six cannot work. Even a walk with many crossings must pay for getting up to a rung and coming back down.

* `cost` tracks the height and a crossing witness during a walk. At height $h$ on the right, a walk of length $k$ has used a rung with $2i+1\le k+h$.
* `climb` and `descend` construct the two vertical legs. Together with the invariant they give `budget_iff`.
* `finite_observation` says that changes above the budget's visible heights make no difference.
* `full_fibre` drops the budget. If one rung exists then every height on the right is reachable.
* `encode` turns one existence bit per row into all rooted component labels. Conversely `decode` reads one right-hand label per row at any chosen height.

The last two implications transform supplied answers. Forming the whole sequence of answers is a separate question in weak arithmetic.

## Compactness when observations have a direction

Think of $E_n(x,y)$ as permission to transport a successful test at stage $n$ from $x$ to $y$. With streams, equality of the first $n$ entries is a familiar symmetric example.

**Fan** says that increasing local tests which eventually succeed at every point succeed everywhere at a common stage. **Branch** says that decreasing local tests which have a survivor at every stage have one point surviving all stages.

* `fan_iff_branch` complements the tests. The direction of transport reverses because failure at $y$ implies failure at $x$. Symmetry is unnecessary.
* `product` applies uniformity in each factor in turn. Reflexivity keeps the other coordinate fixed.
* `quotient` transfers Fan through a surjection. Output depth $i$ has an input deadline $d(i)$. At stage $n$ one may use any $i$ with both $i$ and $d(i)$ at most $n$, so deadlines need not be increasing.
* `countablePower` transfers Branch to sequences under reflexivity. Stage $n$ observes the first $n$ coordinates at depth $n$. Each next coordinate is chosen to preserve extendibility to every stage. Every finished finite prefix then passes its corresponding test.

## One sequence for countably many colorings

A pool is an unbounded subset of the natural numbers. Given any gap function $g$ and binary pair colorings $c_0,c_1,\ldots$, `diagonalPairs` produces a strictly increasing sequence $f$ with $g(f(i))<f(j)$ whenever $i<j$. For each $n$ there is a color $b_n$ such that

$$
n<i<j\quad\Longrightarrow\quad c_n(f(i),f(j))=b_n.
$$

Thus the third coloring, indexed by 2, is constant on pairs drawn from positions 3 onward. The cutoff counts **positions**, regardless of how large the selected numbers become.

`splitPool` keeps an unbounded color class. `fusion` chooses a point and refines the pool at each step, keeping all later points inside that refinement. `rowStabilization` freezes each outgoing row. `pairPool` thins the resulting row colors to one color. A final fusion applies this last argument to coloring $n$ immediately after choosing position $n$.

## Scope

The 17 named theorems include intermediate lemmas. These are mathematical statements in Lean 4.33.0. The compactness and Ramsey arguments use classical reasoning. No formalization of a subsystem of second-order arithmetic, computable selection procedure or claim of 17 separate reversals is implicit.

