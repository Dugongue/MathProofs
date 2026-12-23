# Simultaneous recursive reduction at every order

Here the distance is fixed before choosing a matching menu. This changes the dependence of constants and gives a stronger structural conclusion on the distant graph.

**Theorem.** Fix a nonuniversal host of unbounded rank-width. Fix integers $d,b\ge1$, a degeneracy bound $a$, and a menu for the sibling test of the [recursive theorem](Recursion.md). There is a finite $R$ with the following property. For every integer $h\ge1$ there is an order $k_0$ such that for arbitrarily large $k$ one can obtain a bipartite minimal linkage $H$ of order $k$, with shores at distance greater than $d$, by the two-color restriction and edge deletion of rank at most $R$ in [the reduction](Reduction.md).

For **every** induced minimal sublinkage of order $r\ge k_0$ with terminal sets contained in the respective original shores, write $J$ for its internal set. The initial linkage is included. Both of the following assertions hold.

1. The graph on $J$ cannot be written as a sum of an $a$-degenerate graph and a symmetric matrix with at most $hr$ row types, with diagonal freedom.
2. After discarding any at most $hr$ points of $J$, its remaining graph admits no decomposition as in the recursive theorem with leakage, sample width and the bounded branching option all bounded by $b$, using the fixed menu for the recovery option.

In particular every sequence of maximal chain deletions with terminal trimming passes through such linkages at **each** order from $k$ down to $k_0$. The test at order $r$ is scaled to $r$, even if $k$ is much larger. Each intermediate graph has more than $hr$ internal points, since the empty remainder would have a one-bag decomposition.

## Proof

In the [distance proof](Distance.md) the forbidden ordered positions are a union of at most $2d+2$ rectangles, even when the rank bound is large. Thus for this fixed $d$ one can supply all required distant graphs with a fixed number of unary marks for rectangle sides, the two colors and induced restrictions. If necessary symmetrize the forbidden relation. Every further induced sublinkage uses the same menu, changing the restriction marks. Minimality and terminal rank never have to be verified by a formula.

On this supplied family fix two additional matching procedures before selecting the failure size $s$.

* Apply the [hidden recovery test](Hidden.md) and the inverse matching test on the marked internal graph. The recovered sparse graphs have a fixed width bound as in [the rank deficit argument](Reduction.md).
* Apply the bounded-width inverse test to a marked induced remainder, padded by isolates. All remainders admitting the stated recursive decomposition have a uniform width bound by [recursive decomposition](Recursion.md). This uses the supplied distant graph as input and permits external choice of the successful instances. A marked remainder requires no simultaneous description of its decomposition.

These procedures have a fixed number of parameters independent of $h,r,k$. Use terminal synchronization with the distance test and these two procedures, also including the procedures of [the reduction](Reduction.md) if both conclusions are desired together. Find $s$ and arbitrarily large pairs of shores failing all tests on restrictions. As there, fix $R=2K(s,d)$, retain full subshores and form the distant minimal bipartite linkage. The extra predicates depended on $d$ but were fixed before $s$, so $R$ is independent of $h$.

Consider any of the indicated sublinkages. Its mixed matrix is invertible for every internal diagonal. A decomposition as in the first assertion would give an admissible inverse approximation of error $O_a(hr)$ by hidden recovery. A successful remainder in the second assertion would give error at most $2hr$ by padding and choosing the diagonal. For fixed $h$ the [approximate inverse theorem](Sparse.md) therefore supplies a matching of size $s$ once $r$ exceeds a uniform threshold $k_0-1$. This matching would be on restrictions of the very same failing shores. Both possibilities are excluded.

[Maximal chain deletion](Critical.md) proves that the indicated sublinkages exist at every order. Restricting an induced graph cannot shorten the distance between the surviving terminal sets. $\square$

## A sufficient condition without low-rank perturbations

For a class $\mathcal C$ and fixed $d$, consider graphs obtained by a two-color restriction, erasing edges in at most $2d+2$ ordered rectangles together with their reversals, and taking induced subgraphs. Suppose there are fixed $a,b,h$ and sibling tests such that each sufficiently large bipartite minimal linkage in this family with terminal distance greater than $d$ has **some** induced minimal sublinkage, with terminals inherited on the two shores, on which one of the two reductions succeeds. Require the order of the chosen sublinkage to tend uniformly to infinity with the original order, at any rate.

Then decidability of the common ordinary MSO theory of $\mathcal C$ implies bounded clique-width. Indeed decidability gives nonuniversality. If width were unbounded the theorem would contradict the asserted choice once its order reaches $k_0$. In this criterion it also suffices to require the reductions just on linkages obtained with any fixed bound on deletion rank, allowing $h$ and the rate of growth of the chosen order to depend on that bound, with $a,b,d$ and the tests held fixed.

The condition remains to be proved for general decidable classes. A rank tree of width depending on $r$ does not supply the fixed sample bound. Nor does the availability of chain deletions alone control how many vertices remain at order $r$.

## Disjoint half-graphs in recursive samples

Fix also an integer $t\ge2$. The theorem can require the following concrete conclusion for the same range of orders, enlarging constants. In any of the indicated internal graphs, even after discarding at most $hr$ vertices, consider **any** partition tree satisfying the leakage and sibling hypotheses, without a sample width assumption. There are at least $hr$ vertex-disjoint induced half-graphs of order $t$, each contained in a one-point sample of that tree. Different half-graphs can use different nodes and residues. A half-graph has vertices $x_1,\ldots,x_t,y_1,\ldots,y_t$ and exactly the edges $x_i y_j$ for $i\le j$.

Indeed before selecting $s$, consider all marked induced samples of the supplied distant graph omitting this pattern. They have uniformly bounded width by the [edge-stable theorem](../SeeseOverlap/Stable.md). A semi-induced half-graph in a bipartite graph is induced since the required cross edges are connected and force the two shores into opposite color classes. The edge-stable theorem applies to the external subfamily since universality there would imply universality of the host by composition. Enlarge the sample bound in the recursive argument to include this width bound. Use $(2t+1)h$ in place of $h$ in the deletion allowance, still with $R$ independent of $h$.

Take a maximal disjoint collection of the asserted patterns in the samples. If it has fewer than $hr$ members, delete their vertices. All remaining samples of the restricted partition are restrictions of old samples, so they omit the pattern. Keep the tree with empty bags where needed. The leakage ranks cannot increase. The sibling equivalences restrict using the old host marks and the new domain mark. Bounded branching and rank-one cuts likewise persist. The recursive theorem now applies to the remainder within the enlarged allowance, a contradiction.

Moreover the construction of the distance deletion puts every such half-graph within at most four consecutive distance layers. Its diameter is at most three and every surviving edge changes layer by at most one. Isolated points of the distance deletion cannot participate. No ordering or cross adjacency between these different half-graphs is asserted.
