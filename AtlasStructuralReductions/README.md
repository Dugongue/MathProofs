# Four reductions for ProofAtlas

The numbers refer to [ProofAtlas Top 500, release 36, status correction
5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json).
These are proposed results for independent review. **None of the four
unrestricted Atlas questions is resolved here.**

The selection favors problems where the quantity to preserve is
explicit, the transformation can be proved in both directions when
needed, and the cost or promise can be tracked through each step.
This led to three complexity transfers and one arithmetic invariant.
The first two have consequences even without an algorithm for the
original search or enumeration problem.

| Target | Result | Remaining question |
| --- | --- | --- |
| [309 · P-matrix linear complementarity](Mean.md) | Estimating a single mean on strongly connected cubic orientations to any fixed additive error below $1/12$ is equivalent in polynomial time to exact rational search. The constant $5/12$ achieves error $1/12$. | Is the promised search problem in polynomial time? |
| [397 · Minimal hypergraph transversals](Complexity.md) | On prime-order circulant graphs, large minimal dominating sets occur with exact multiplicity $2p$ per source answer. Approximating the largest size within $p^{1/4-\epsilon}$ is NP-hard even when both domination and independence numbers are two. | Is output-polynomial enumeration possible without a complexity assumption ruling it out? |
| [203 · Exact bipartite matching](Graphs.md) | A count-preserving reduction gives a cubic bipartite graph with a blue Hamiltonian cycle and a red perfect matching. One permutation and an alternating endpoint test suffice. A separate construction shows why a determinant shortcut fails even with linear neighborhood expansion. | Can arbitrary instances of the permutation test be decided deterministically in polynomial time? |
| [458 · Bounded partial quotients](Arithmetic.md) | Three linked continued fractions give a digit bound $(p-1)/2$ on explicit infinite families of powers of every sufficiently large prime, and smaller numerical bounds on other families. | Does one absolute bound work for every denominator? |

## Proofs and checks

For 309 the [starting graph](Sparse.md) restates an earlier sparse
construction to make the proof self-contained. The additional steps
turn a support bit into an extremal density, close a feedback path
without changing the answer, and make the graph cubic while preserving
every principal-minor sign test. [Circuit synthesis and checks](Checks.md)
give the Universal Engine constraints for the six-vertex circuit and
independent tests of the graph operations.

For 397 the optimization hardness is unconditional in the usual
NP-hardness sense. The time lower bound for enumeration uses the
Exponential Time Hypothesis and the cited dualization result. These
are different problems. For 203 the construction preserves counts
at mapped targets. Counting may be expensive even when deciding
nonemptiness is easy. For 458 the induction proves the infinite
families and the finite checks validate starting data and sample folds.

Use Python 3.11 or newer with assertions enabled. Run the Python blocks
in each note in order. The first block of Checks and the optional
`check_routes()` function in Graphs use the finite reductions from
UniversalEngineReductions or UniversalEngineTransfer on the import path.
The other checks use only the standard library. No proof-assistant
verification or claim of priority is intended.
