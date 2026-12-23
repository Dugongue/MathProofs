# Unbounded depth with bounded cut-rank at selected levels

The [ordered-boundary argument](Boundaries.md) uses fixed formula depth. We next remove the height bound when bounded-rank cuts recur at bounded intervals. We prove this by a structural localization before applying the logical argument. No advice must encode a decomposition of unbounded height.

All ranks below are over the binary field. For $U\subseteq V(G)$ put
$$
 \rho_G(U)=\operatorname{rank} A_G[U,V(G)\setminus U].
$$
Rank-width is the least possible maximum of these ranks over the cuts at edges of a subcubic tree with leaves the vertices. We allow a rooted binary tree, with its root obtained by subdividing an edge. Single vertices have width zero.

## A localization lemma

Take a rooted tree of nonempty parts. The root is the whole graph, the children of any internal part partition it into at least two parts, and the leaves are singletons. Suppose each part has cut-rank at most $k\ge1$ **in the whole graph**. There is no degree or height bound on the tree. At an internal part $U$ form a local graph as follows.

* For each child $C$ choose one representative of each distinct row of $A_G[C,V(G)\setminus C]$. There are at most $r=2^k$ representatives.
* Keep all edges between representatives in different children. Drop edges within each child.
* For each child add a center vertex joined exactly to that child's representatives.

If all these local graphs have rank-width at most $q$, then
$$
                \operatorname{rw}(G)\le k+q+2qr.
$$

**Proof.** In a rank-decomposition of a local graph, restrict the tree to its center leaves and suppress redundant vertices. Each new cut of the centers comes from an old cut. At most $q$ centers on either side have any representative on the other side. Indeed, taking one such representative per offending center gives an identity submatrix since centers are private. Move all misplaced representatives to the side of their center. Moving a vertex increases cut-rank by at most one, by dropping a column on one side and adding a row, or conversely. At most $2qr$ moves are needed.

Delete the centers. Replacing each representative with its whole row class on either side duplicates rows and columns of the remaining cross matrix. The result is exactly the cut matrix between the two unions of children inside $U$, with rank at most $q+2qr$. Adding columns outside $U$ costs at most $k$, by restriction of the whole cut of $U$. Replace every high-degree split by the corresponding binary center tree, rooted by subdividing an edge, grafting the child decompositions at the leaves. Every resulting cut is either an original part cut or one of the cuts just bounded. The estimate does not accumulate with depth. $\square$

## Transfer of the conjecture to local graphs

Suppose each immediate partition can be specified on its part by one fixed MSO equivalence formula with unary parameters on the original graph. Parameters may be chosen anew for every part. The part itself can be named by another predicate. Then all the local graphs occur in a single MSO transduction. Select the representatives and one center name in each child by two unary predicates. Use distinct tags for the two roles, since a vertex may have both. The equivalence specifies which representative pairs come from different children and which representatives belong to each center. We only need the correct parameters to exist. The formula can enforce elementary consistency conditions and otherwise give the empty graph.

If $G$ ranges over a class of unbounded clique-width, the good local outputs have unbounded rank-width by the lemma. Thus **any sufficient condition giving MSO universality on these local outputs gives universality on the original class**. Indeed compose the two transductions. Arbitrary parameter choices still yield finite graphs, and every finite graph is available on some correct choices. A condition proving undecidability only for an arbitrarily selected subclass of the outputs would not by itself justify such an inference.

## Ordered bags with periodically bounded interfaces

Consider the recursive removal scheme in [Theorem 1](Boundaries.md), now with arbitrary finite depth. Call some regions marked, including the root. Require the following fixed bounds.

1. Every marked region has cut-rank at most $k$ in the original graph.
2. Starting at any marked region, processing stops at the next marked regions or at termination after at most $h$ levels of bag removals along each branch. In particular any portion before the next marks has bounded height.
3. At each mark restart with the original induced graph of that region. Between marks allow flips as in Theorem 1. The number of flip colors and the list of local order formulas are fixed throughout.

Then unbounded clique-width implies ordinary MSO universality.

**Proof.** At a marked region $U$, partition into the next marked regions and the singleton vertices removed before reaching those regions. These are the children in the localization lemma. Ignore repetitions of an unchanged region with a single child, retaining the last such occurrence before a proper partition. If this happens, the original vertex subset is unchanged, and the partition and data from the last occurrence can be used directly. A singleton needs no partition.

Within $U$ the graph at entry may already have been modified by earlier flips. To use the partition formula on the original graph we require access to this entry graph. If flips were arbitrary at unboundedly many ancestors, their sum on $U$ need not have bounded rank. This is why condition 3 requires restarting at marks. All flips between successive marks still affect later splits within that segment. With no flips the conventions agree automatically.

With this convention the child equivalence is definable by a fixed formula. Mark the sets removed and the vertices in stopped regions at their respective levels. Use the finite color and table information and connectivity as in Theorem 1. At stopping, two vertices belong to the same child exactly when they are equal or in a common stopped region. This needs only $h$ levels.

We verify that the resulting local graph admits the bounded-height argument. One may use ambient formulas for ordering its bags: the construction is an MSO interpretation in the original graph and all further quantification is translated back to that graph. At a node of a segment, put in the bag both tags of each singleton child removed there. The bag is locally orderable by the given order and the finite tags. Only the representative tags participate in flips. Perform the prescribed flips on them. Within a stopped child the artificial internal edges this may introduce are immaterial. Across distinct children the representative edges follow exactly the original segment computation. The other edges are private center edges, so distinct successor regions have no interaction after that step.

For precision one can apply the linear-system proof of Theorem 1 directly with these named regions as the tree of bags. It needs only absence of edges between incomparable bags after toggles, not connectedness of the regions. The segment names and their ancestry were defined on the original graph. At a stopped child there are at most $r+1$ positions, which admit a local order by that many unary predicates. The height is at most $h+1$. Auxiliary toggle positions and corrections work unchanged, with all incidences and orders defined in the ambient structure. Hence unbounded rank-width among the local graphs gives arbitrary finite graphs by a fixed MSO transduction of the ambient class. The lemma finishes the proof. $\square$

In particular this applies to the following purely graph-theoretic operation. Remove an induced path from a connected graph, then recursively remove an induced path in each remaining component, with no bound on the lengths or on the number of components. Suppose the paths can be chosen so that on each branch a region of bounded cut-rank in the original graph is reached at least once every fixed number of steps, or the branch ends within that interval. Mark these regions. Paths are locally orderable by an endpoint and all other hypotheses follow. A disconnected graph may use an empty first bag.

The global cut-rank convention is important. A rank bound just between each removed bag and an individual immediate successor would hold with bound one for arbitrary singleton deletion, even in an arbitrary graph. The localization estimate uses the columns to *all* earlier parts of the graph.

For comparison, split and bi-join decompositions and the parallel interpretation of components are treated by [Campbell, Guillon, Kanté, Kim and Köhler](https://arxiv.org/abs/2412.04970). The argument here uses bounded cut-rank of selected parts, a center for each child to keep its representatives together across cuts, and one locally chosen partition at a time.
