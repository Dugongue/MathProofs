# Four finite methods for the Universal Engine

Research proofs for review, indexed by [ProofAtlas edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). All four general questions remain unresolved here. No priority claim is made. The programs check finite instances. The written proofs have no formal verification.

| Problem | Result | Remaining question |
| --- | --- | --- |
| [407 · Edge reconstruction](Decks.md) | Repeated low neighborhoods force a decreasing histogram, a product bound on symmetry and exchanges of multiplicities at arbitrary levels. | Exclude all equal-deck mates, including those with no movable rows. |
| [429 · Berge–Fulkerson](Covers.md) | Classify universal partner assignments on even rims, lift a bipartite flow through mixed rims and count all ordered covers by pinning one edge. | Prove existence for every bridgeless cubic graph or exhibit a counterexample. |
| [479 · Graceful trees](Trees.md) | Characterize fixed-label forest completion and universal lifting, prove a parity identity and substitute rooted trees of unequal orders. | Find labels for arbitrary prescribed tree shapes. |
| [487 · Abelian planar difference sets](Planes.md) | Proposed bound $O(X^{1/3})$ on orders through $X$ with noncyclic numerical Sylow 3-subgroup, using the cited three-axis reduction. | Prove the prime-power property, including the cyclic Sylow case. |

## Running the engine

Use Python 3.11 with the standard library, from this directory. [The entry point](atlas_engine.py) loads the bundled explicit portfolio engine and registers four additional predicates. The existing graph eliminator counts conflict colorings and column assignments. Integer elimination checks congruence exclusions. A separate histogram test handles edge reconstruction. These adapters can share a portfolio with the original predicates. The explicit planner handles at most twelve distinct atoms.

Save this as case.json.

~~~json
{"kind":"covers","cycles":[[0,1,2,3,4],[0,2,4,1,3]]}
~~~

~~~text
python -B atlas_engine.py solve case.json > result.json
python -B atlas_engine.py verify case.json result.json
~~~

Expect a positive answer with 120 ordered covers for this prescribed matching. See [the integration test](test_atlas.py) for a four-question portfolio and runnable input for each method. The proof transcript records only the questions needed for the answer. Verification recomputes each new result and compares its complete JSON record. Recognition also runs the solver, so a rating can be expensive. Budget units price logical questions, not processor time. Use small inputs for enumeration.

| Atom kind | Meaning of true |
| --- | --- |
| decks | The sufficient reconstruction test succeeds. False leaves the graph undecided. |
| covers | With cycles, a cover exists extending the given matching. With edges, any cover exists. |
| trees | With shape, a columning exists. With pairs alone, a completion exists. With pattern and count enabled, that pattern lifts. With pattern and counting disabled, every pattern lifts. |
| planes | Some parameter survives the specified finite sieve including square exceptions. A survivor need not give a plane. |

## Reproduction

~~~text
python -B -m unittest test_covers test_trees test_planes
python -B test_decks.py
python -B test_cubic.py
python -B test_atlas.py
~~~

The twelve unit tests include direct enumerations, witness checks and comparisons with quadratic residue tables. The deck comparison enumerates every labelled five-vertex graph with at least four edges. The cubic comparison enumerates perfect matching multisets on four examples. The integration run includes negative and positive results, a portfolio budget check and rejection of altered evidence. Leave Python assertions enabled.
