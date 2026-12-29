# Tree reconstruction from marks and branches

**Stanley’s question remains open in these notes.** Two results here distinguish ordinary trees from all competitors, with no vertex labels in the input.

* **Two missing leaves.** Choose any tree $K$ and two different nonleaves anywhere in it. Add a leaf at every other vertex. The chromatic symmetric function of the resulting tree determines it. There is no bound on the distance between the exceptions or on the side branches. The [proof](Bare.md) covers the weight collision in which the two bare sites together look like one ordinary site. The earlier [leaf-cut argument](../StanleyUnmarked/LeafCuts.md) handles any common number of added leaves greater than one.
* **A triple in a mixture.** If one of the largest rooted branches at the unique centroid occurs at least three times, the chromatic symmetric function determines the tree. All other branches, including other types tied for largest, are unrestricted. The [proof](Centroid.md) gives additional tests for doubles and a bound on the first possible difference in any surviving pair. The earlier [identical-branch theorem](https://itsdavis.com/solved-conjectures/docs/research-results/stanley-tree-subdivisions/repeated-branches/) treats a hub with only copies of one rooted tree.

## How the two-missing-leaves proof works

Remove the leaves once. Each core vertex now represents either one original vertex or two. When both exceptional vertices belong to one component, weight alone cannot reveal which component it is. A triangular change of variables confines the resulting ambiguity to a quadratic expression.

[The proof](Bare.md) first derives the basic observations and some shorter sufficient tests. For the full theorem read the initial change of variables, the two-mark reconstruction, the factorization in “Removing the size restriction at both ends,” and the last two sections. When there is a single interior vertex, a first variation distinguishes the proposed middle pieces. With a longer path, three specializations of the same quadratic expression constrain the unknown joined contribution. A nonzero difference would express the variable $z$ as a rational function vanishing at infinity.

The first-variation argument also proves a useful fact independently in [the centroid note](Centroid.md). For two rooted trees with equal unrooted chromatic symmetric functions, equality of the first partial derivatives of the rooted forest polynomials on the common diagonal suffices for rooted isomorphism.

## More than two indistinguishable sites

| Note | What the proof establishes |
| --- | --- |
| [Site counts](SiteCounts.md) | Recover both site counts in every core component under explicit bounds, even when the two orders have the same residue. A six-term determinantal relation shows where general product independence fails. A separate theorem uses the joint distribution of weights and degrees. |
| [Three marks](Triple.md) | In a unit-weight tree, three indistinguishable marks suffice if the uniquely largest marked arm at their median contains the uniquely farthest mark. |
| [Several arms](Arms.md) | If no edge separates two marks on each side, six distinct ordered lists of path-piece weights suffice, with arbitrary repetitions. There are also criteria involving a maximum arm or a single shared response. |

To combine the notes, attach $a-1$ leaves at ordinary vertices and $b-1$ leaves at $h$ marked vertices. For $b=2a$ and $h\le2a-1$, the site-count theorem recovers the entire marked-core invariant despite identical residues. For example take $a\ge4$ and six marked arms of distinct lengths, with any hanging trees and any unmarked branches at the center. The arm orders may all be equal. The several-arm theorem now recovers the core and the original tree. This combination uses the ordinary chromatic symmetric function alone.

## What is missing for all trees

[Orellana and Tomba](https://arxiv.org/abs/2611.18940) reduce Stanley's question to adding the **same** positive number of leaves at every vertex. See also [Awan](https://arxiv.org/abs/2609.13464). That construction does not pick out two sites. The known inverse for a fixed pair cannot simply be applied after averaging over pairs.

More explicitly, let $M_{T,a,b}$ be the marked forest polynomial for a distinct unordered pair in an ordinary tree $T$. The ordinary polynomial gives the entire sum $\sum_{\{a,b\}}M_{T,a,b}$. For a fixed forest with component orders $s_i$, mark one component twice with multiplicity $\binom{s_i}{2}$ or two different components once with multiplicity $s_i s_j$. Sum those replacements over the forest polynomial. Conversely erasing the marks in this sum gives $\binom{|T|}{2}U_T$. Thus this particular averaging operation is exactly reversible at the level of ordinary data.

In contrast, one **common summand** for two trees would already imply isomorphism by the [two-mark theorem](../StanleyTreeMethods/TwoMarks.md). This gives an equivalent formulation for trees of order at least two. Equality of the two sums must force the two lists of summands to intersect. Establishing that implication is still necessary for this route. In particular, constructing marked instances individually and then comparing their sum has not supplied a consistent choice of a pair. The distinction between a shared choice and an aggregate is also relevant in [quantified transfers](../UniversalEngineTransfer/README.md).

These are written mathematical arguments. The results have had internal checks. External verification and questions of historical priority remain separate.
