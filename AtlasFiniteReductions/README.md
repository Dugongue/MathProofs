# Six reductions for ProofAtlas problems

The ranks refer to [ProofAtlas Top 500, release 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). These are proposed partial results for review. None of the six notes claims a full resolution of the corresponding Atlas target.

| Rank | Result | Method |
| --- | --- | --- |
| [275 · Shannon capacity](Capacity.md) | General computability is equivalent to factor-two estimation on dense Cayley graphs of finite simple groups with small nonconstant eigenvalues. | Type classes, two subgroup bounds and an even trace moment |
| [378 · Trifferent codes](Trifference.md) | A polynomial loss of order $n^{-3/4}$ at the Sun–Ge exponential base, with an explicit finite bound | Weighted counting of cycles in random socket pairings |
| [390 · Fair division](Games.md) | A sharp criterion for guaranteed EFX with at most two goods per person, plus ten goods of at most five types for four agents and other finite ranges without that limit | Favorite goods and Boolean comparison constraints |
| [397 · Minimal transversals](Transversals.md) | Output-polynomial enumeration reduces to dense square incidence matrices with equal row and column sums. Every additional answer has size at most four. | Matrix completion and cyclic intervals |
| [458 · Continued fractions](Arithmetic.md) | For powers of seven, digit bound four through odd exponent parts 47 and bound five through 65. For powers of eleven, bound five through 53. | Two simultaneous Euclidean algorithms and folding |
| [494 · Strong edge coloring](Graphs.md) | The conjectured parity bound holds for unequal blow-ups of graphs assembled from chordal blocks and specified subdivisions. | Weighted removal of edge sets and bipartite edge coloring |

The Shannon capacity construction can expand the input exponentially. The transversal transformation increases the combined input and output size only polynomially. A separate linear-size encoding in the transversal note gives graph instances for the Universal Engine.

## Replaying the checks

Use Python 3.11 with assertions enabled. Copy the Python blocks in a note into one file in order and run it. The proofs for ranks 275 and 494 require no computation.

* `Arithmetic.md` checks the finite starting certificates using exact integers.
* `Trifference.md` checks both moments by exhaustive enumeration at length two and prints a lower bound for length 400.
* `Transversals.md` checks an example with 122 vertices and degree 107. The optional `test_graphs()` uses the Python modules in UniversalEngineReductions to test witness conversion to 3-coloring and independent set.
* `Games.md` requires `python-sat` with CaDiCaL 1.9.5. The 213 cases in the finite existence table rely on the solver's answers. The multiplicity criterion has a separate direct proof.

The numerical checks supplement the written arguments. These notes have no proof-assistant verification or claim of priority.
