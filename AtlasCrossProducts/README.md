# Four graph questions on the same tree

**The joint result.** Every rooted tree can occur as the entire subtree of nonleaves in a tree with all four conclusions below. The construction gives an explicit choice of leaf counts and infinitely many orders, including orders that are not prime powers.

* The tree has a graceful labeling with the chosen root at zero.
* Its chromatic symmetric function determines it among trees.
* Its edge deck determines it among simple graphs, retaining isolated vertices on the cards.
* On graphs of the same order, testing for a spanning copy of this tree requires all edge queries in the deterministic worst case.

[Read the construction and the four proofs](Joint.md). For a core of order $k$ the first simultaneous example can be chosen with order $O(k^2)$. The new leaves are essential to the stated construction. The proof gives no procedure for removing them while retaining the conclusions.

For a small example take a path of three vertices rooted at its middle. Put one new leaf at one endpoint and two at the other. Take order **56** by attaching **50** leaves at the middle. Here $N=5$ and $H=38$, giving a lower bound of 51 on the order. The prime power 8 divides 56 and exceeds 6. The three orders after cutting the two internal edges are 2, 3 and 51. Keeping just one internal edge yields partitions $(53,3)$ and $(54,2)$, identifying the middle without seeing the tree.

## Further results by conjecture

The [ProofAtlas v36 status-6 numbering](https://www.proofatlas.ai/data/open-problems/top500-v36-status-6.json) identifies the four unrestricted questions. **All four remain unresolved here.** These are mathematical proofs for review without Lean verification or a priority claim.

| Rank | Result and range |
| --- | --- |
| [362 · Evasiveness](Queries.md) | A lower bound on full-query inputs from homology of small arrays of orbit counts. It can be exponential even when an alternating count vanishes. |
| [401 · Edge reconstruction](Reconstruction.md) | A graph is reconstructible if each two-edge deletion on its nonisolated vertices has at most two distinct restorations to its isomorphism class. A further test allows partial coverage. |
| [473 · Graceful labeling](Joint.md) | A prescribed number of leaves at every nonroot vertex can vary independently above a local bound, with a separate threshold at the root. |
| [499 · Chromatic symmetric reconstruction](Branches.md) | Two layers of a forest polynomial recover a central subtree of arbitrary shape under local moment and linear independence conditions. Equal orders and a balanced edge are allowed. |

## How the Universal Engine uses the proofs

In the [earlier applications](../AtlasTensorReturns/README.md) a signed count could cancel, a small completion table could admit two explanations, and an unknown attachment point could obscure the structure on either side. Here the decision depends on what remains distinguishable after those losses of information.

For queries, decomposing the chain complex before counting retains contributions from different degrees. For an edge deck, the replacements forced by two different deletion tables must agree on any common edge. For a tree, the highest layer separates the pieces and the next layer identifies which pieces touch. In the joint construction the same attached leaves encode the sites, provide partners for the edge differences, and force a large degree that a decision tree must detect.

The resulting query certificates also compose. If several independent graphs each pass either evasiveness test, set the local price to the number of possible edges. The [shared purchase theorem](../TensorCompositionLaws/Prices.md) then gives the exact worst-case cost for any prescribed family of acceptable subsets of answers, with separate query accounts and bankable credits.
