# Tensor methods for five ProofAtlas questions

**Research notes for independent review · 15 December 2026.** The four arguments below concern [ProofAtlas edition 36, status correction 5](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). Each gives a partial result. All five unrestricted questions remain open in this work.

| Question | Result | Remaining issue |
|---|---|---|
| [206 · Linear recurrence positivity](Arith.md) | An exact continued-fraction classification for a two-sided approximation interval gives infinitely many negative terms for a class with repeated roots. A separate test gives effective positivity for moving algebraic zero sets. | More general shrinking negative regions and zero sets. |
| [246 and 407 · Graph reconstruction](Comb.md) | A locating tuple of size $o(n/\log n)$ suffices for reconstruction from cards of sublinear order and for the edge-deck consequence. A second argument permits pairs of indistinguishable neighbors under a uniform multiplicity hypothesis. | Graphs outside these hypotheses. |
| [275 · Computability of Shannon capacity](Capacity.md) | Average log-rank or entropy budgets on a binary tree give computable rates, with finite approximation error at most $B/h$ at block length $2^h$. A sharp inequality limits the gain per unit of cost. | A computable sufficient budget for unrestricted approximation. |
| [378 · Trifferent codes](Tensor.md) | An exact count from local projections gives a sharp width tradeoff up to absolute factors, the width-two maximum and part of the rate curve. | The unrestricted rate and the intermediate width regime. |

## How the calculations connect

The graph solver of the Universal Engine contracts admissible local assignments. For the recurrence it detects which continued-fraction paths can survive. For reconstruction the same counts become multiplicities of elementary divisors at two. For trifference the arithmetic tensor adapter recovers coloring counts and can certify the existence of a forbidden triple. The capacity calculation uses graph optimization on code supports and a hidden-square certificate on a relabeled equality tensor. The general proofs explain which of these operations extend to arbitrary size.

[Reproducible checks](Checks.md) gives the finite calculations with a standalone mode and an optional replay through the Engine. They test examples and the stated finite enumeration. They do not independently verify the general proofs or establish priority.
