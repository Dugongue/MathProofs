# Exact determinantal rank across bounded-width separators

## Theorem

Fix positive integers \(r\) and \(w\). Let \(G=(U,V,E)\) be a bipartite observation graph given with a tree decomposition of width at most \(w\). Over any field of characteristic zero, the rank of \(E\) in the generic rank-\(r\) determinantal matroid can be computed from the graph in deterministic polynomial bit time. The algorithm also decides whether \(E\) is a circuit and whether a specified unobserved entry is algebraic over the observed entries. Its state bound, for \(m=|E|\) and \(b=r(w+1)\), is
\[
(m+1)(2m+1)^b\,4^b\,(b+1)^b.
\]

A decomposition can be found in polynomial time for each fixed \(w\) using [Bodlaender's bounded-treewidth algorithm](https://doi.org/10.1137/S0097539793251219). The rank calculation uses only the decomposition, incidence in \(G\), and signed integer arithmetic.

## Paired assignments

Give each vertex \(v\) a set of \(r\) slots \((v,c)\) and independent variables \(z_{v,c}\). The entry on an observed edge \(uv\) is \(\sum_c z_{u,c}z_{v,c}\). Let \(J\) be the Jacobian, with one row per edge and one column per slot. Row \(uv\) has entries \(z_{v,c}\) at \((u,c)\) and \(z_{u,c}\) at \((v,c)\), and is zero elsewhere. The factorization parametrizes generic matrices of rank at most \(r\). In characteristic zero the Jacobian rank equals the transcendence degree of the observed entries, by the differential criterion for algebraic independence.

For \(k\ge 0\), let \(Q_k\) be the sum of the squares of all integer coefficients of all \(k\)-row, \(k\)-column minors of \(J\), counting each coefficient separately for each minor. The \(k=0\) empty minor is \(1\). There is a nonzero \(k\)-minor exactly when \(Q_k>0\), so the largest such \(k\) gives the rank.

Choose a set \(I\) of \(k\) observed edges and, for each \(e=uv\) in \(I\), two slots \(f(e),g(e)\) at \(u\) or \(v\). Each choice gives a variable by the Jacobian row rule. An ordered pair \((f,g)\) contributes when both conditions hold.

- Each of \(f,g\) is injective and both have the same image.
- For each \(v,c\), the two variable lists have the same multiplicity of \(z_{v,c}\).

Draw a directed arc \(f(e)\to g(e)\) for each \(e\in I\), keeping a loop when the slots agree. On the occupied slots the arcs form a permutation with \(c(f,g)\) directed cycles. Give the pair weight \((-1)^{k+c(f,g)}\).

For fixed rows and columns the injections are exactly the nonzero terms in the determinant expansion. The multiplicity condition groups terms of the same monomial. The product of two determinant signs is the sign of the permutation \(g\circ f^{-1}\), namely \((-1)^{k-c(f,g)}=(-1)^{k+c(f,g)}\). Expanding the coefficient squares over ordered pairs proves that their combined weight is \(Q_k\).

## Dynamic program

Use a rooted decomposition with empty root and leaves. At a one-child node, either introduce or forget a vertex, or process an edge at an unchanged bag containing both endpoints. At a join node the two children and the node have identical bags. Process each graph edge once. To obtain this form, root the decomposition, split branches with copied bags, refine adjacent bags by single-vertex changes, insert one processing node at a bag containing each graph edge, and add paths to make the root and leaves empty. This preserves the width and uses polynomially many nodes.

At each bag, partial pairs assign slots to selected edges processed in its subtree. Maintain injectivity for both choices. At each vertex that occurs in the subtree but no longer occurs in the bag, require that the two occupancy bits agree on each of its slots and that every variable multiplicity difference is zero. The bag state records the following data.

- The number \(k\) of selected graph edges.
- The signed multiplicity difference between the two lists for each variable at a vertex in the bag.
- Two occupancy bits at each bag slot, recording whether it was selected by \(f\) and whether it was selected by \(g\).
- The ordered endpoint pairs of the open directed paths in the arc graph.

Each slot has indegree and outdegree at most one. A used slot is a path endpoint exactly when its occupancy bits differ. Forgotten slots have equal bits, so all endpoints are in the bag. Closed cycles and internal path slots need no connectivity record. The value of a state is the sum of \((-1)^{k+d}\) over its partial pairs, where \(d\) is the number of closed cycles. An empty leaf has value \(1\) at the empty state and zero elsewhere.

**Introduce a vertex.** Add its slots and counters with zero occupancy and zero multiplicity differences. It has no incidence among previously processed edges, by connectedness of its bags.

**Process \(uv\).** Either skip the edge in both assignments or choose one slot for each assignment. For a chosen pair, require that the first slot's outgoing bit and the second slot's incoming bit are free, occupy these bits, and increment \(k\). If \(f\) chooses \((u,c)\), increment the \(z_{v,c}\) counter. If it chooses \((v,c)\), increment the \(z_{u,c}\) counter. Make the corresponding update with the opposite sign for \(g\). Multiply by \(-1\) for the new arc. Add that arc to the summaries of the old open paths, viewing each summary as a directed arc from its source to its sink. Read off the new open paths and multiply by \(-1\) for each newly closed cycle. A loop is immediately one new cycle.

**Forget a vertex.** Reject the state unless all its counters are zero and both occupancy bits agree on each of its slots. Then discard its data. These conditions are final because each processing node for an incident edge contains the vertex, and the bags containing the vertex form a connected subtree. No path endpoint at this vertex remains in an accepted state.

**Join.** Take pairs of child states whose occupancy-bit sums per slot are at most one in each position. Add their occupancy bits, counter differences, and selected edge counts. Take the union of the child path summaries as a directed multigraph on bag slots. Its directed cycles are exactly the newly closed cycles. Its open paths give the new endpoint pairs. Multiply the two child values and multiply by \(-1\) for each newly closed cycle. Sum the resulting products at the parent state.

The join uses disjoint processed edge sets. A vertex occurs in both subtrees only if it is in the join bag. A saturated slot cannot acquire another incoming or outgoing arc, so paths can connect only at the recorded endpoints. Previously closed cycles cannot join anything. This justifies both the compressed path updates and their cycle factors. The same reasoning applies when processing a new arc. Induction proves the table invariant. At the empty root every variable has balanced counts and every used slot has equal occupancy bits. Its value for each \(k\) is therefore \(Q_k\).

## Complexity and completion queries

There are at most \(b\) bag slots. Each has two bits, one counter in \([-m,m]\), and at most \(b+1\) choices in an encoding of the paths that maps each source to its sink and records a blank for other slots. There are at most \(m+1\) values of \(k\), giving the stated bound. Processing an edge has at most \(1+4r^2\) choices. Joins can compare all pairs of child states and compute paths and cycles on at most \(b\) slots. These operations take polynomial time for fixed \(r,w\).

For a subtree there are at most \((1+4r^2)^m\) possible partial pairs. A processed graph edge is skipped or has at most \((2r)^2\) choices. Each pair contributes \(+1\) or \(-1\), so table values have \(O(1+m\log(r+1))\) bits, with the same bound up to a constant factor for intermediate products. This proves polynomial bit time and requires no random sampling or symbolic polynomial arithmetic.

To test a circuit, compute the rank of the observed set and of every single-edge deletion using the same decomposition. An unobserved entry is algebraic over the observations exactly when inserting its edge leaves the rank unchanged. If no original bag contains both endpoints, add one endpoint to the bags along a path from a bag containing it to a bag containing the other endpoint. This preserves connected occurrence sets and increases width by at most one. Candidate entries can be queried individually.

The coefficient-square criterion uses characteristic zero. In positive characteristic a nonzero integer coefficient can vanish.

## References

- Franz J. Király, Louis Theran, and Ryota Tomioka, [The Algebraic Combinatorial Approach for Low-Rank Matrix Completion, Theorem 12](https://jmlr.org/papers/volume16/kiraly15a/kiraly15a.pdf#page=10).
- Hans L. Bodlaender, [A Linear-Time Algorithm for Finding Tree-Decompositions of Small Treewidth](https://doi.org/10.1137/S0097539793251219).
