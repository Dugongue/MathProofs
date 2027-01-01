# Beyond third-order truth in a graph of entire functions

Start with a separable infinite dimensional Hilbert space. Make a graph whose vertices are entire 1-Lipschitz functions into the unit interval. Two functions are adjacent precisely when their uniform distance is one. To take a step, use these vertices as orthonormal coordinates for the next Hilbert space. At limits take the Hilbert direct sum of the preceding spaces.

**After $n$ steps the first-order theory of the graph is equivalent to full arithmetic of order $n+2$. At the first infinite stage it computes the ordinary halting jump of all finite-order truths taken together.** These are translations of sentences with full set semantics. The final graph has only one undirected edge relation.

| Stage | Strength of graph truth |
|---|---|
| Zero | Full second-order arithmetic |
| One | Full third-order arithmetic |
| Two | Full fourth-order arithmetic |
| $\omega$ | Strictly above the uniform join of all finite orders |
| Any ordinal $\alpha$ | Membership truth for sets of hereditary size at most $\beth_\alpha$ |

## Why the graph works

1. [Recovering the points](Poles.md) identifies Hilbert points through minimal graph neighborhoods, even when suprema fail to be attained. The action on the recovered space is rigid up to affine isometry and exchange of endpoints.
2. [Recovering relations](Frames.md) uses equilateral frames and their midpoints to express arbitrary relations. Coding the entire functions back gives the matching upper bound.
3. [Uniform separation](Packing.md) encodes each simple graph in a single entire function with a positive separation constant independent of dimension, even after realigning coordinates.
4. [Transfinite iteration](Heights.md) shows that counting only symmetry classes or taking maximal samples at one fixed precision preserves the hierarchy. The final adjacency test is exact.

## Probabilities and a failure of global monotonicity

[One five-body law](Escape.md) realizes each graph truth degree by an indexed event of the lower growth power. One finite formula at the next stage defines that same event. A single finite formula at stage $\omega$ already gives an unconditional probability of the degree of the jump of the combined finite-order truths.

[Exact returns](Returns.md) proves that whole blocks of theories recur at arbitrarily large stages despite strict successor jumps. For a fixed relatively open event there are unboundedly many stages at which no single formula can even give its mass, yet the same successor formula recovers the event every time.

The dynamical application uses [OpenAI’s Newtonian gravity manuscript](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Universal-computation-and-algorithmic-randomness-in-Newtonian-gravity-December-29-2026/paper.pdf) and inherits its computer-assisted inputs. The observation rule carries the logical strength. None of these probability statements gives a finite-time procedure for deciding truth from a trajectory.

## Between the third and fourth orders

* [Least truth towers](Towers.md) determines the first order length forcing access to all definable iterations, even without labels for their order types.
* [Couplings](Couplings.md) identifies a sharp change in what almost-sure tests can express when a single shift is replaced by all couplings.
* [Games](Games.md) places a game of probability measurements strictly above the combined third-order iterations and strictly below existential fourth-order truth.

The arguments are informal mathematical proofs in classical set theory with choice. They make no priority claim.
