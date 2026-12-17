# Entropy inequalities, rank gaps, exact matching and fair division

16 December 2026

These five research notes give proposed mathematical proofs. They have received internal checks. Independent review and priority assessment remain open.

## Decision problems

**[Unconditional quantum entropy inequalities](Quantum.md).** A proposed proof of co-recursively enumerable completeness for weak validity with a fixed number of parties. Four fixed linear forms suffice. The construction combines Chen's machine simulation with Peng's spectral projections. The main step groups many starting positions in one state and refines them as the simulation grows. It also gives a closed four-coordinate image that cannot be defined in an o-minimal expansion of the real field. The local dimensions are unbounded.

**[A minimum-rank gap over every field](MinRank.md).** A proposed answer to Guruswami, Ren and Tang, Remark 3.13. The time for the rank-one versus greater-than-$k$ reduction is $n^{O(\log(k+1))}$. The same equations work in every characteristic. A moment matrix restricts to two orthogonal blocks, or its first nonzero moments give a large permutation submatrix. An additional lower bound assumes the positive-exponent form of the Exponential Time Hypothesis.

**[A basis of squares or no low-rank member](SquareBasis.md).** The positive instances admit an entire basis of Boolean outer squares. On negative instances every nonzero matrix has rank above any prescribed fixed threshold, even over the algebraic closure. The construction uses two selectors and an additive minimum-rank bound under products. This gives a hardness result for the supports of separable states.

## Structural results

**[Exact Matching at the half-degree threshold and in sparse random graphs](Matching.md).** Deterministic polynomial time on general and balanced bipartite graphs with degree at least half the relevant order minus a fixed constant, and on a class of adversarially thinned random graphs with high probability. A polynomial deficit at the deterministic threshold already allows unrestricted inputs by padding. Unrestricted Exact Matching is unresolved here.

**[Complete additive EFX under uniform replication](Replication.md).** A supply threshold depending only on the number of agents and the within-row ratio of positive values. It allows zero values, arbitrarily many types and unequal supplies. For every fixed finite nonnegative profile all sufficiently large multiplicity vectors work. A further criterion allows distinct goods. There is no multiplicity restriction per recipient. The unrestricted single-copy problem is unresolved here.

## What to check first

* In the entropy argument, compare the normalization cost for many simultaneous tests with the potential after splitting residue classes. The error at the initial step must stay independent of the final horizon.
* In the minimum-rank argument, test a functional with vanishing constant term. Neither division by that term nor positivity is available.
* In the square-basis proof, check the unrestricted mixed entries at a vertex outside the active copy and the contraction after scalar extension.
* In matching, the cost residue must survive deletion of the cycle reserve. The random-host estimates must hold before the colors and deleted edges are chosen.
* In fair division, compare an observer's bundle after commitment with each later replacement, including deletion of an item worth zero.

The notes use written arguments. They distinguish imported mathematical results from deductions here. No formal verification, first-solution certification or independent refereeing is asserted.
