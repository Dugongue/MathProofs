# Which covers admit complete detection by joint cohomology?

Use the conventions and the [pure component criterion](Joint.md). A cover is a finite antichain of nonempty contexts with connected intersection graph $`G`$. Say that detection is complete on a cover if for every finite choice of outcomes and every possibilistic model there is a level detecting precisely the logically contextual original sections. For a path, including a single vertex, use level zero. A join tree is a tree on contexts such that the contexts containing each measurement form a connected subtree.

**Theorem.** Detection is complete exactly in the following cases.

1. The cover has a join tree.
2. $`G`$ is a simple cycle.
3. $`G`$ consists of a triangle with at most one pendant path attached at each of its vertices.

The same classification holds for the strong contextuality test alone, and even when restricted to supports of compatible probability distributions. In case 1 level zero suffices. Outside case 1 the optimal uniform level in case 2 is $`m-1`$ for $`m`$ contexts. In case 3 it is $`2+a+b`$ for pendant lengths $`a\ge b\ge c\ge0`$ in edges, counting an absent path as length zero. These bounds apply to both tests.

## Sufficiency

On a join tree root at the prescribed section and choose each child section extending the overlap with its parent. This is possible by the common-image condition. Earlier choices agree with the child on all shared measurements by the subtree property.

On a cycle a pure component through a section that survives indefinitely has to be the full cycle, giving genuine compatible assignments. A proper connected induced subgraph has at most $`m-1`$ vertices and is a path. On the graph of case 3, deleting a triangle vertex leaves a disjoint union of paths. A pure component containing the entire triangle gives an actual compatible assignment there and along the initial portions of the paths that it contains. Extend it successively along the remaining paths, since each new context meets only its predecessor among assigned contexts. Every pure component through a logically contextual section must therefore miss a triangle vertex. It is a path with at most $`2+a+b`$ vertices.

The criterion now gives the claimed upper bounds. At any level a section with vanishing obstruction flattens to original sections escaping detection there. Consequently detecting every original section of a strongly contextual model implies cohomological strong contextuality at that level. Conversely any genuine global assignment lifts through all levels, precluding cohomological strong contextuality.

## Two kinds of obstruction to a join tree

The primal graph joins measurements lying in a common context. We recall the elementary direction of the [Beeri–Fagin–Maier–Yannakakis characterization](https://doi.org/10.1145/2402.322389). Without a join tree, either the primal graph contains an induced cycle of length at least four, or it has an inclusion-minimal clique not contained in any context. Such a clique has size at least three.

Here is a proof. A finite graph without induced cycles of length at least four has a vertex with clique neighbourhood. In fact if noncomplete it has two nonadjacent such vertices. Use induction, choosing one in each of two components in the disconnected case. In the connected noncomplete case take an inclusion-minimal separator of two nonadjacent vertices. Every separator vertex has neighbours in both endpoint components after deletion, by minimality. If two separator vertices were nonadjacent, shortest paths joining them with interior in the respective components would form an induced cycle of length at least four. Thus the separator is a clique. In each endpoint component together with the separator, choose a vertex with clique neighbourhood outside the separator. If that induced subgraph is complete this is immediate, and otherwise one of the two given by induction lies outside the separator. The two choices retain their neighbourhoods in the whole graph and are nonadjacent.

Now suppose every clique lies in a context as well. A vertex with clique neighbourhood and all its neighbours lie in one context. Every other context containing that vertex is contained in this one. Discard such smaller contexts temporarily and erase the vertex from its chosen context. The two hypotheses persist on the remaining measurements. Induction supplies a join tree, permitting contained or duplicate contexts to be restored as leaves at any containing context. Reinsert the vertex into its chosen context before restoring the discarded contexts. This works also with a singleton context by keeping its empty remainder as a leaf, with the empty measurement case immediate. Thus a join tree exists.

## A common family of obstructions with any one row exceptional

Fix one of the two defects. For an induced cycle on $`h\ge4`$ measurements take its consecutive pairs as rows. For a minimal uncovered clique on $`h\ge3`$ measurements take all its subsets of size $`h-1`$ as rows. In both cases there are $`h`$ rows of a common size $`d`$. Each is contained in some context. A context contains at most one row since its active measurements form a clique in the cycle case and cannot be the entire uncovered clique in the other case. Each active measurement occurs in at least two rows.

Choose **any** exceptional row $`F`$. We construct a strongly contextual model and a compatible integral formal family pure on every context outside
```math
 B_F=\{C\in\mathcal M\mid F\subseteq C\}.
```
Choose a prime $`p>hd`$. Give each active measurement outcomes in $`\mathbb F_p`$ and all other measurements a single outcome. Choose nonzero coefficients $`a_{Rv}`$ for $`v\in R`$ such that each column sums to zero over rows containing $`v`$. One can take all ones except for the last entry of each column, which cancels the others.

Every context containing row $`R`$ has just the rule
```math
 \sum_{v\in R}a_{Rv}x_v\in
 \begin{cases}
 \{1,\ldots,d\} & R=F,\\
 \{0,\ldots,d-1\} & R\ne F .
 \end{cases}
```
Contexts without a row are unrestricted. Take the uniform distribution on each allowed set. Each projection omitting any row coordinate is uniform, by solving for the omitted coordinate for every permitted sum. Overlaps retaining an entire row have that same rule on both sides. Hence the distributions are compatible. A global solution would give zero upon adding all row sums in the field, while the integer representatives sum to a number between $`1`$ and $`hd<p`$. This is impossible.

Use the zero assignment as a pure vector on every context outside $`B_F`$. On contexts in $`B_F`$ take
```math
 \sum_{\varnothing\ne J\subseteq F}(-1)^{|J|+1}[x^J],
 \qquad
 x^J_v=
 \begin{cases}
 a_{Fv}^{-1} & v\in J,\\
 0 & v\notin J .
 \end{cases}
```
Each displayed section is allowed since its sum is $`|J|`$. Marginalizing away any member of $`F`$ gives the zero assignment with coefficient one. Indeed in the alternating sum including the empty subset the terms cancel in pairs under that projection. Copies of the same row have identical assignments on their shared coordinates. This gives compatibility over the integers and hence over $`\mathbb F_2`$, the coefficient field for the cohomology test. The field of outcomes plays a separate role.

In particular, if $`G-B_F`$ has a connected component other than a path, some original section escapes detection forever and every joint level has a section of vanishing obstruction. Therefore a necessary condition for either completeness claim is that **deleting $`B_F`$ leaves a disjoint union of paths for every choice of exceptional row**.

## Consequences for the cover

For an induced primal cycle choose contexts $`E_i`$ containing the consecutive rows, in cyclic order. Consecutive representatives intersect. Deleting the contexts of any one row leaves the other representatives joined along a path. There can be no chord between representatives, since deleting a different row would leave its endpoints connected along the path and the chord would close a cycle. There can be no second context containing a given row, since that context and its representative together with a neighbouring representative would form a triangle surviving deletion of a third row. Finally if an additional context meets $`E_j`$, delete a row indexed by neither $`j`$ nor a neighbour of $`j`$. Such a row exists even at length four. The surviving $`E_j`$ now has at least three neighbours, which is impossible. Connectedness gives precisely case 2.

For a missing clique the row representatives all intersect one another. Deleting all contexts of one row leaves a clique of size $`h-1`$, forcing $`h=3`$. A duplicate representative would again give a surviving triangle after deletion of a different row. Thus there is a triangle of representatives, and deletion of any of its vertices leaves a disjoint union of paths. Every cycle would have to contain all three triangle vertices. Any other cycle containing all three would include a path outside the triangle between two of them. Closing that path by their common edge would omit the third, which is impossible. Hence outside the triangle there are only attached trees, each attached by a single edge. Outside vertices have degree at most two, as one may delete a triangle vertex that is not their neighbour. Each triangle vertex has at most one outside neighbour by deleting another corner. This is case 3.

## Sharpness

For a non-join cover of case 2 or 3 the sufficiency argument implies the necessary deletion condition. Hence the chosen defect has the structure just proved. On a cycle of length at least four it consists of the cycle rows with unique representatives. Deleting any one leaves a path on $`m-1`$ vertices. For a triangle with attachments the defect is a missing clique of size three, with the bare triangle included. Delete the representative at a shortest arm. The other two corners and their arms form a path on $`2+a+b`$ vertices.

In each case use the model above with the deleted row exceptional. Its formal family is pure on that path. A path of $`r`$ vertices survives through level $`r-1`$, giving a section of vanishing obstruction at every one of those levels despite strong contextuality. This proves both optimal bounds.
