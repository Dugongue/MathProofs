# Recurrent patterns on regular trees

Work with the hereditary bipartite matrix class $\mathcal D$ of [the recurrence reduction](../SeeseMinimal/Minimal.md), with its two sides named. Use only the following consequence of [independent extensions](../SeeseMinimal/Extensions.md). For every finite member, every finite list of pairs of distinct vertices on a common side can be given fresh opposite-side distinguishers, with arbitrarily many per pair, simultaneously in an extension belonging to the class. Indeed an invertible attachment block separates every pair, and we can use one new block per request. The two sides can exchange roles between rounds.

## A single template

**Theorem.** The class contains every finite induced submatrix of a countable graph on a rooted tree with two vertices $v^0,v^1$ at each node $v$. Each node has countably many ordered children, and depths alternate the two sides of the matrix. The edges have these properties.

1. For a strict ancestor and descendant, the entry depends only on their depths and the ancestor's bit. In particular it is independent of the descendant's bit. At consecutive depths the two choices of ancestor bit give different entries.
2. For incomparable nodes, the entry depends only on their depths, the depth of their meet and which comes first in the tree's lexicographic order. Neither endpoint bit matters.

Consequently a node pair has identical neighborhoods outside its proper descendants. Their symmetric difference contains every child and is contained in the descendant set.

**Proof.** Fix finite height $h$ and branching $b$, starting at depth zero. Use a separate, sufficiently large linearly ordered index pool at every depth. At depth zero start with distinct same-side candidates indexed by its pool. This is possible since both sides are unbounded in size in the original sequence and a fixed number of same-side points is an eventual submatrix. For every choice of two increasing indices, request distinct distinguishers of those two candidates, one per index of the depth-one pool. At each succeeding step the address of a candidate at depth $j$ consists of one ordered pair of increasing indices at each preceding depth and one terminal index at depth $j$. For every prefix of pairs and every choice of an increasing pair in its terminal pool, request a fresh list of distinguishers indexed by the next pool. These simultaneous requests need only finitely many applications of the extension property. Candidates with different addresses are distinct. No prescriptions are imposed on the other entries.

Thin the pools so the adjacency between any two candidates depends only on their depths and the relative order and equalities of all indices used at each depth. To see this, for any one such specification color the product of the sets of subsets of the pools of the required sizes by the adjacency bit. Each coordinate uses at most four indices. The finite product Ramsey assertion follows by induction on the number of pools. Fix sufficient sizes in the earlier pools, color subsets of the last pool by the entire table indexed by choices in the earlier pools, and thin the last pool by ordinary finite Ramsey. Then apply the induction to the common table. Apply this argument successively to the finitely many specifications, budgeting the sizes backwards. The candidates were constructed before thinning.

Choose at each depth a disjoint pair of indices per node of the desired finite regular tree, with all pairs in increasing lexicographic node order. Use the candidates indexed by the ancestor pairs and the two terminal indices of the node. For a comparable pair the only order information beyond depths is which of the two ancestor indices equals the earlier terminal index. For incomparable nodes the prefixes agree through their meet, then use separated pairs in the same order at every subsequent level where they both have indices. Thus the comparison rule is precisely the one stated. The consecutive-depth distinction survives by construction.

Do this with $b=h+2$ for arbitrarily large $h$. There are only finitely many tables through each fixed depth. Take a diagonal subsequence with each finite initial table eventually constant. The resulting tables on the tree of finite sequences of natural numbers determine the required graph. Any finite selection occurs in some sufficiently large finite construction, by preserving sibling orders and adding missing ancestors before embedding. Heredity finishes the proof. $\square$

## Stable specialization

Suppose the recurrent matrices exclude a fixed half-graph across their two sides. In rule 2 lexicographic order can be dropped. If reversing the order changed the value, use arbitrarily many different children of one meet, alternately extending them to the two specified depths. The two lists have a half-graph between them by starting with the sort for which the earlier position gives entry one. Same-side entries are zero throughout.

There is a useful one-vertex version. For each depth $i\ge1$ choose the ancestor bit so that its entry toward a child differs from the entry toward a child of its sibling. The latter entry is independent of bits, and the former takes both values. Keep that bit at every node of depth $i$. Drop the root. This gives one fixed graph $H$ on the nonroot nodes whose entries depend just on the two depths and meet depth, with the following contrast at every node:
$$
 E(x,\text{child of }x)\ne E(x,\text{child of a sibling of }x).
$$
All its finite submatrices still belong to $\mathcal D$.

Every two vertices of $H$ have infinitely many distinguishers. Let $x$ be the deeper one, allowing ties, and $z$ the other. Choose a sibling $x'$ of $x$ different from $z$. Every child of $x$ has the same adjacency to $z$ as every child of $x'$. Indeed if $z$ is above the sibling group it is an ancestor of both, and otherwise the meet depths coincide. Yet $x$ distinguishes the two groups. At least one infinite group therefore distinguishes $x,z$.

It follows that the finite induced graphs in $H$ have unbounded linear rank-width. Otherwise there would be one order of $H$ with every finite separated rectangle of rank at most a common bound. This follows by compactness of the order comparisons, or by taking a diagonal subsequence of layouts on an enumeration of increasing finite subgraphs. Such an order contradicts the [infinite order lemma](../SeeseMinimal/Linear.md). The half-graph exclusion applies also to the underlying graphs because a half-graph is connected and its bipartition is unique up to exchange.

## A sufficient reduction

For the minimal unbounded-clique-width branch there are now two alternatives in the stable case.

* The class is exactly the hereditary family of finite submatrices of one depth-and-meet graph $H$ with the displayed contrast.
* The class has a proper hereditary subfamily of bounded clique-width and unbounded linear rank-width given by such an $H$. In particular this subfamily MSO-transduces all finite trees by [Bojańczyk and Ohlmann, Corollary 1.2](https://arxiv.org/abs/2501.17556). Indeed bounded linear clique-width would bound linear rank-width by taking the creation order of the linear expression.

This follows by minimality applied only to the width of the subfamily. The second conclusion also holds, without the word proper, if the recurrent family itself has bounded clique-width and is stable. In the unstable minimal case the finite submatrices of the two-vertex template likewise either generate the class or have bounded clique-width, but the argument deleting lexicographic order need not apply.

Thus excluding these stable templates as subfamilies suffices to rule out the stable branch. More concretely, for any fixed height and branching it suffices to exclude every finite table satisfying the stable depth-and-meet rule and the displayed contrast on that finite tree with its root removed. This is a finite induced-submatrix test. Applied to an edge-stable class of bipartite graphs of unbounded clique-width, exclusion of this finite list implies ordinary MSO universality. Indeed one can start the recurrence argument directly with all submatrices of those bipartite graphs, without using the double encoding. Every pattern in the resulting recurrent family occurs in the original inputs as a submatrix. A nonuniversal class would supply one of the excluded patterns. The conclusion also applies to any selected family of such outputs of a fixed MSO transduction, by composition and restriction to nonempty simple outputs.

The two-vertex template gives a parallel finite exclusion test without stability by retaining both bits and the lexicographic rule. Neither test shows that all classes satisfying its conclusion exhaust the unrestricted problem. The paired vertices and the tree used to construct the pattern have no asserted uniform definition on the host graphs.
