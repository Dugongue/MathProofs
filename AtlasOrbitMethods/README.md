# Twelve Universal Engine methods and four further proofs

This release adds four investigations to the [first four methods](Previous.md) and [second four methods](Second.md). The problem numbers follow [ProofAtlas edition 36, correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The written proofs are for review. They establish restricted results, with no claim of priority, formal verification or a general solution.

| Problem | Result | What remains |
| --- | --- | --- |
| [414 · Reed's conjecture](Reed.md) | Counting reversible exchanges bounds the Hall ratio in triangle-free graphs. A separate construction certifies the Reed bound for certain unequal clique expansions. | The ratio bound alone gives no integral coloring theorem for arbitrary graphs. |
| [432 · Caccetta–Häggkvist](Girth.md) | The exact directed girth bound holds when an abelian automorphism group has two orbits, even of unequal sizes and with arcs inside both. A mixed sumset lemma combines internal steps and two-edge returns. | The proof needs the group action. |
| [470 · Uniqueness of Markov numbers](Markov.md) | A repeated maximum forces both factors in a coprime split of its odd part to exceed the maximum raised to $70/239$. This strengthens a prior $12/41$ obstruction without a large-height input. | A surviving split need not give two triples. The test leaves some maxima undecided. |
| [478 · Hamiltonian line graphs](Line.md) | A tree with distinct edge colors decides prescribed routing through pentagons. The note proves a family of 4-connected line graphs Hamiltonian and counts longest dominating cycles for specified routes. | The exact solver assumes a cubic root with a supplied pentagon decomposition. |

## Run a case

Use Python 3.11 and the standard library in this directory. Save this as case.json.

~~~json
{"kind":"girth","moduli":[7],"arcs":[[0,0,[1]],[1,1,[1]],[0,1,[0]],[1,0,[1]]]}
~~~

~~~text
python -B atlas_engine.py solve case.json > result.json
python -B atlas_engine.py verify case.json result.json
~~~

The graph has 14 vertices and minimum outdegree two. Its shortest directed cycle attains the bound seven. See [the combined test](test_twelve.py) for the other three new inputs. Each note describes its instance format.

| New kind | Meaning of the Boolean answer |
| --- | --- |
| girth | A cycle meeting the bound was found. The solver also computes exact girth. |
| markov | True certifies at most one sorted triple. False means this arithmetic obstruction is inconclusive. |
| line | A dominating cycle exists under the chosen prescription, or under some prescription if active edges are omitted. |
| reed | The specified clique expansion can be colored within Reed's bound. |

The [entry point](atlas_engine.py) registers all twelve extensions with the explicit planner. The arithmetic module verifies integer projections in the girth and Markov methods. The line method reuses tree cofactors. The coloring method invokes finite-domain elimination on small constraints. A portfolio can combine up to twelve distinct questions. Costs are logical query prices. Recognition evaluates the instance, and verification recomputes each extension record for comparison. Large instances may exhaust time, memory or recursion depth.

## Reproduce the checks

~~~text
python -B -m unittest test_girth test_markov test_line test_reed test_twelve
python -B -m unittest test_evasion test_total test_packing test_lee test_methods
python -B -m unittest test_covers test_planes test_trees
python -B test_atlas.py
python -B test_cubic.py
python -B test_decks.py
~~~

Leave assertions enabled. The checks include a twelve-question portfolio, rejection of modified evidence, independent shortest-cycle calculations, direct enumeration of pentagon routes, integer divisor tests and checks on small triangle-free graphs. Finite checks only cover the tested instances.
