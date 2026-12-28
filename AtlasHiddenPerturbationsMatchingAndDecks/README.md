# Hidden perturbations, exact matching and deletion tests

The problem numbers refer to ProofAtlas Top 500, edition 36, status correction 5. These are partial theorems. No unrestricted Atlas problem is claimed solved.

| Rank | Question | Result here | Missing case |
|---|---|---|---|
| 61 | Polynomial-time Graph Isomorphism | [Canonical matrix recovery](Recovery.md) and [recognition and canonization](MinorFree.md) after a hidden bounded-rank binary change to an excluded-minor graph | Arbitrary graphs with no parameter bound |
| 203 | Deterministic exact bipartite matching | [Integral flow comparison](ExactMatching.md) with a hidden union of boundedly many red rectangles, bounded hole degree and boundedly many exceptional vertices | Arbitrary red and blue patterns |
| 246 | Vertex reconstruction | [Deletion identities](DeletionTests.md) at walk corank two, including a necessary lower bound on the coranks of the opposite cards | Counterexamples surviving the tests and other walk ranks |
| 407 | Edge reconstruction | [Transfer of the deletion tests](DeletionTests.md) after removing isolated vertices | General sparse graphs |

The recovery argument uses a canonical partition of the observed data. Hidden sparse graphs with large stars can invalidate a pointwise majority, so the proof retains only majorities supported by many disjoint triples and bounds their common errors using star contractions. The recognition argument does not assume the canonical correction is itself a valid decomposition. It treats the missing attachments by a finite obstruction argument and restarts after discovering a new obstruction. The resulting parameter dependence is not asserted computably bounded.

The matching argument keeps all endpoint constraints in a joint flow. The deletion argument tests all cards on opposite sides of a possible switch and retains the full resolvent denominator. These proofs are for independent review. No claim of priority is made.
