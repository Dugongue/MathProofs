# Four counting problems from ProofAtlas

These written proofs address four entries in the [December 13 ranking](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). The table separates the mathematical results from the claims that remain open or need review.

| Problem | Result | Scope |
|---|---|---|
| [78 · Kissing numbers](Kissing.md) | A finite expression for every dimension using signatures of explicit matrices. A family of binary parity tests recovers the number of critical points satisfying all strict inequalities. | The formula is expensive. No previously unknown numerical kissing number is evaluated. |
| [203 · Exact bipartite matching](Matching.md) | Deterministic counting and search from a partition into Ferrers graphs with few realized profiles. A brace has 192 target matchings and a vanishing determinant coefficient. | The counterexample concerns a proposed test in a withdrawn paper. The general deterministic polynomial time problem remains open here. |
| [270 · Černý conjecture](Reset.md) | A graph of state pairs detects synchronization under a stationary weight condition. For three binary configurations it gives a quadratic bound, with the conjectured constant in a specified distance range. | A probabilistic result covers almost all uniform completions. The general worst case remains open here. |
| [399 · Kazhdan–Lusztig polynomials](Masks.md) | A nonrecursive packing rule for all Coxeter systems. It can discard a longest parabolic suffix and handles all lower endpoints together. | An alternative answer to the finite-set question, using established positivity. An earlier preprint addresses the same target. |

## Checking the examples

Each note includes a Python block. Use Python 3.12 with assertions enabled and SymPy 1.14 for the contact calculation. Place the Universal Engine modules `graphs.py` and `jets.py` alongside the four scripts. Save the blocks in table order under the filenames below and run

~~~text
python contact.py
python matching.py .
python reset.py
python parabolic.py --engine
~~~

The examples check finite counts and identities. The general arguments are written proofs for independent review.
