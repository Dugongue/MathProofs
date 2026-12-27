# Four constants and the information lost in finite tests

These are partial results for [ProofAtlas release 36](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). The four exact scalar evaluations remain open in this work.

| Target | Result | Limit |
|---|---|---|
| 203, real Grothendieck constant | [Cubic and quintic contact](Contact.md) improves the asymptotic dimension loss strictly below coefficient one. [Arithmetic support](Support.md) forces all nonlinear degrees of any sharp absolute-coefficient law into one residue class with modulus at least six. | The improvement is existential. The restrictions on sharp laws do not identify an extremizer. |
| 284, square site threshold | [One-face comparison](Face.md) proves the sharp local coefficient, a strict improvement from overlapping faces and an integral identity for the excess. | The limiting integrated excess is strictly positive and has no independent evaluation here. |
| 366 and 499, square and cubic walks | [Finite automata](Automata.md) proves an explicit positive growth gap for every finite automaton accepting all bridges, including ambiguous automata. [Adaptive separators](Separator.md) gives exact counting algorithms in polynomial space. | The gap concerns unweighted languages. The counting algorithms give certified approximations to the growth constants. |

The common question from the Universal Engine work is which distinctions survive each observation. In Gaussian games, substitution propagates any coefficient forced to an endpoint. For crossings, equality on one face fails to persist on its neighbor. For walks, two partial paths meeting the same automaton state can have incompatible continuations. The separator algorithm keeps the subset counts needed to reconstruct decisions and uses signs to cancel disconnected cycles. A signed count of that kind lies outside the language obstruction.

## Verification and dependencies

The dimension result uses [Xie and Zhang's König theorem](https://arxiv.org/abs/2608.14817). The quintic and support results also use the [Heilman, Jones and Malavolta lower bound](https://arxiv.org/abs/2610.10477). The percolation argument uses matching and critical crossing results. The individual articles give the precise references. We use these published or preprint results as mathematical inputs without independently verifying their full proofs.

Run the four Python files with Python 3.10 or later. The [contact checks](ContactChecks.py) use rational arithmetic. The [face checks](face_checks.py) enumerate exterior graphs and test small crossing identities. The [automaton checks](automata_checks.py) examine lane collisions through seven bits and memory graphs through eight steps. The [separator checks](separator_checks.py) test geometric separation and signed cancellation. These finite checks do not constitute formal verification or an implementation of the full asymptotic counting algorithm. No priority claim is intended.
