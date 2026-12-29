# Permanent dominance, causal identification, word equations and planar piercing

These research notes address four questions in [ProofAtlas, edition 36, status 12](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They prove results for specified classes and ranges. The four unrestricted questions remain open here. The proofs and priority claims have not been externally reviewed.

## 205. Lieb's subgroup permanent conjecture

Write $A$ for a Hermitian positive semidefinite matrix of order $n$. The principal comparison proved here for suitable permutation families $\mathcal F$ is
$$
                 \sum_{g\in\mathcal F}\prod_i |a_{i,g(i)}|
                            \le\operatorname{per} A.
$$
For groups this implies the character bound by the triangle inequality.

* [Cycles](Cycles.md) proves the comparison for all abelian permutation groups and for all groups whose actions on individual orbits are regular after removing kernels. A weighted count of moving elements gives asymptotic bounds for primitive groups outside the natural alternating and symmetric cases.
* [Radial](Radial.md) proves a capacity inequality for every such matrix. The fifth power of the permanent dominates the capacity of the entrywise fifth powers of the moduli. This gives the comparison for any family identifiable by random sets of domain points with each point included with probability at most $1/5$. The proof adapts the radial Gaussian method of [Zhang](https://arxiv.org/pdf/2612.07595#page=9) and derives the necessary estimates directly.
* [Primitive](Primitive.md) uses this criterion and [Moscatiello and Roney-Dougal](https://arxiv.org/abs/2106.01219) to prove the comparison for **every subfamily of a primitive group of degree at least 29 not containing the alternating group**. It includes degrees 25 through 28 except possibly one action at 28.
* [Entropy](Entropy.md) gives an independent entropy estimate for matchings. Combining it with the self-product inequality from Zhang's preprint gives a weighted strengthening for determining sets with point probabilities at most $1/8$, and a separate criterion for actions with two disjoint invariant determining sets.

An example in Cycles shows that absolute dominance itself fails for some groups. The unrestricted character inequality requires further ideas.

## 485. Hierarchical causal identification

[Hierarchy](Hierarchy.md) converts an infinite branch into a finite-mass flow and then into the truth of a fixed independence query after intervention. Its global identification problem is lightface $\Pi^1_1$-complete with finite physical alphabets and just one varying dyadic input. Every finite-support observation forces a negative answer to the independence query. Countably supported rivals suffice to witness all failures of identification. A binary version uses the joint observed subunit law.

The target is a closed property of a probability law. The ordinary event-probability and whole-law questions for general finite graphs in [Sun, Section 6](https://aixiv.online/html/2612.10717v1) remain distinct.

## 494. Post correspondence with three word pairs

[Words](Words.md) proves decidability for two unary-output deletion tiles and a production tile whose upper word uses the two deletion codes, under the precise hypotheses there. An additive weight and congruences control cuts in both directions. Under a padding condition the shortest solution uses exactly the arithmetically necessary number of productions whenever a solution exists. This constrains one approach to adapting the [four-pair construction](https://arxiv.org/abs/2612.09469).

## 457. Exact planar piercing

[Twelve](Twelve.md) proves the elementary formula $\mathrm{HD}_2(p,q)=p-q+1$ throughout $81p\le q^2$, with explicit finite constants, and separately proves $6\le\mathrm{HD}_2(12,7)\le7$. The explicit range is weaker asymptotically than [Keller's eventual range](https://arxiv.org/pdf/2611.40068v2#page=2). The last case lies immediately below the [earlier boundary result](../AtlasExactQuestions/Fourteen.md) and its exact value remains unsettled here.
