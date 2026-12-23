# Elimination with unnamed choices and a residual graph

This gives a sufficient test phrased on residual vertex sets. It does not assume a definable elimination order. At any particular removal a proposed equation need only be correct at the vertices that will survive that removal.

A fixed ordinary MSO transduction supplies selected graphs of unbounded clique-width, with adjacency $A$. For each vertex $i$ an MSO predicate on two sets specifies a menu of pairs $(U,W)$ of vertex subsets, with $i\in U$. Assume:

* The menu has at most $b$ distinct pairs at each vertex, where $b$ is fixed.
* The supports $U$ have uniformly bounded size.
* The family of **all** proposed $W$ over all menus on an instance has uniformly bounded Littlestone dimension.

Use any parameters supplied with the instance, fixed throughout that instance. All restrictions on menus refer to the original graph, prior to any deletions.

For a current set $S$ one may remove $i\in S$ if a pair at $i$ has $U\subseteq S$ and
$$
 A1_U\big|_{S\setminus\{i\}}=1_W\big|_{S\setminus\{i\}}.
$$
There is no condition on the values at points previously removed.

**Theorem.** If on each selected graph some sequence of such removals leaves an induced graph of uniformly bounded clique-width, the host MSO-transduces every finite graph. It suffices instead that the residual graphs exclude a fixed semi-induced half-graph. One need not require that every choice of moves succeeds.

In particular, it suffices that on every current subset containing a semi-induced half-graph of a given size some removal is possible. This version needs no prescribed sequence. Make any choices until no such half-graph remains.

## Proof

Assume nonuniversality. The chosen survivors $R$ can be marked by a unary predicate. If the second hypothesis holds they have bounded clique-width by the [stable theorem](../SeeseOverlap/Stable.md), as the induced graphs are themselves available by unary restriction.

First we explain how to select the desired pairs simultaneously without assuming an ordering on any menu. By the [anonymous dictionary theorem](../SeeseOrders/Extension.md), each $W$ has a fixed definable description by a bounded list of names whose sets sum to $W$ over the binary field. In particular the set of names selected for $W$ determines $W$. Take the following bipartite graph, using fresh tags for the two types of targets. From $i$ join every vertex of every proposed $U$ there, and every dictionary name used for any proposed $W$ there. This transduced graph has uniformly bounded degree on the source side. By [small traces](../SeeseOverlap/Foundations.md) its targets admit finitely many unary colors distinguishing all neighbors at each source. At each removed vertex store the colors identifying the chosen support and the chosen dictionary description. An MSO formula now recovers its pair from its menu by comparing exactly these two sets of colors. There is no quantification over an arbitrary binary choice relation.

For the final vertices $i\in R$ use $U=\{i\}$ and $W=N(i)\cap R$. Arrange the vertices mathematically in removal order followed by $R$ in any order. The simultaneously definable matrices with the chosen row supports satisfy the [one-lift theorem](Lift.md). Indeed $U$ in matrix notation is unit triangular. At the step removing $i$, every later row support of this matrix is contained in the remaining set without $i$. Testing the removal identity against each such support gives the strict triangular identity. Within $R$ it holds by construction.

The bounded supports give the required orderability for the first matrix. The second has a [span description](../SeeseOrders/Span.md) on the removed rows by using one singleton and one stable set in disjoint sorts per generator, then transposing the resulting map. Equivalently, include zero rows at the survivors. On the remaining rows use the padded adjacency of the bounded-width residual graph by [the equation construction](../SeeseOrders/Equivalence.md). In the convention with cross-child joins, the table in that construction is the adjacency table for distinct children at their least common ancestor, including the join there. The two summands together give the second matrix. The one-lift theorem gives the contradiction.

## More choices per vertex

The same conclusion holds for arbitrarily large menus if the following weaker condition replaces the menu bound. Use the bounded dictionary descriptions above. Require the graph joining each source to **all** possible support points and all possible dictionary names to exclude a fixed biclique on the intended dictionary assignments. This condition may depend on the choice of correct dictionary advice. By the [sparse graph lemma](../SeeseOverlap/Foundations.md) any subset of the incidences can be selected by flags on the tails of a bounded-outdegree orientation. Select just those for the prescribed pair at each step. The rest of the proof is unchanged.

A version avoiding any reference to dictionary advice uses proposed $W$ of bounded size and tests the same biclique condition on the graph of all possible support points of both types, keeping the two types separate. Use the points of $W$ themselves in the flags. For example a star of possible choices around one source is harmless to this condition. Arbitrarily large complete rectangles of possible choices are outside this last criterion.
