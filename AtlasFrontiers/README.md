# Four partial results on ProofAtlas problems

These research notes use the [December 13, 2026 edition of ProofAtlas](https://www.proofatlas.ai/open-problems/) and its [v36, status correction 5 statements](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json). **All four original questions remain unresolved by these arguments.** The notes include proofs of narrower statements, with limitations and references. They carry no claim of priority or external peer review.

## 31 · Quantum PCP

[Amplification and locality](qpcp/Proof.md). For $m$ quantum effects and $t$ copies, a deterministic sampler with at most $64(1+t(m-1))$ weighted tests works for noncommuting inputs and witnesses entangled across copies. The positive-count test raises minimum mean energy $e$ to at least $te/(te+27)$. Threshold tests handle two nonzero energy levels. Section 5 analyzes a layer-preserving construction, and §8 reduces error exponentially by taking majorities along an expander walk.

The tests can touch $tk$ sites for $k$-local inputs, and §8 increases this further. The missing step is QMA hardness for a constant normalized gap with **constant** locality. Section 6 proves a limitation for replacements that preserve individual input words under local changes.

## 183 · Exact semidefinite feasibility

[Reduction to a graph](sdp/Proof.md). Rational semidefinite feasibility is polynomial-time many-one equivalent to comparing the Lovász theta number with **any fixed rational threshold above two**, even on graphs with bounded-degree complements. Both strict and non-strict vector coloring work on the complementary graph. The reduction handles unbounded feasible sets and weak infeasibility. A bounded-pathwidth family of constraint graphs has doubly exponentially small positive separation from the threshold.

[Adaptive computations](sdp/Oracles.md). A sequence of exact semidefinite optimizations with comparisons, finite-value and attainment tests and least-norm optimizers can be represented by a single rational feasibility instance when the output is a bit. The proof uses uniqueness of each computed scalar to permit multiplication inside a subsequent pencil. Neither theorem supplies a polynomial-time decision procedure in the bit model.

## 196 · Infinite-domain constraint satisfaction

[Disjunctive combinations](csp/Proof.md). The Bodirsky–Pinsker tractability implication passes from component bases to finitely many typed sorts coupled by disjunctions of one local first-order test per sort. An obstruction argument leaves at most two exceptional occurrences in a minimal conflict. This gives a polynomial-time procedure for each fixed combined template satisfying the hypotheses. Arbitrary mixed relations and unresolved single bases remain outside this result.

## 203 · Exact bipartite matching

[Short alternating paths and residue repair](match/Proof.md). A proposed answer to the separate [random graph question of El Maalouly, Haslebacher and Wulf](https://arxiv.org/pdf/2401.03924#page=15) gives an always-correct deterministic algorithm with polynomial expected cost over ordinary or balanced bipartite random graphs for $p\ge n^{-1+\varepsilon}$ and fixed $\varepsilon>0$. The bound permits adversarial bounded integer edge weights, arbitrary edge additions and up to $n^\gamma$ edge deletions at each vertex for fixed $0\le\gamma<\varepsilon$. The polynomial degree is very large. The proof records a possible overlap with an informal announcement.

There is no polynomial worst-case runtime bound here for every bipartite graph. The routing argument can fail on a single long alternating cycle.

## Checking the arguments

The four notes underwent internal cross-review. Each directory includes a standalone Python 3.10+ script. Run each with assertions enabled. See [recorded output](Results.txt) for the finite checks. They exercise [operator inequalities](qpcp/Check.py), [Gram constructions](sdp/Check.py), [clause learning](csp/Check.py) and [matching operations](match/Check.py). These checks cover examples and local identities. The asymptotic, algorithmic and general mathematical claims depend on the written proofs.
