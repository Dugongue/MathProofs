# Recovering forward choices from expiration representatives

Work in a fixed transduction with ordinary vertex-set MSO, unary parameters and bounded copying. Universality means producing all finite simple graphs. We allow correct parameter assignments to exist without any recognition requirement.

## Arbitrary choices of a bounded number of classes

**Theorem.** Suppose graphs of unbounded clique-width are supplied with a definable partition into arbitrarily many classes. There exists on each graph some linear order of the vertices such that the neighbors of each vertex among the later vertices are exactly the later members of some at most $k$ classes, with $k$ fixed. Then the host is universal.

The partition is fixed during the elimination, but both the order and the class choices can be entirely external. Choices need only be correct when restricted to the current remaining vertices. Even if every vertex is allowed every class, no encoding of an arbitrary function to classes is assumed.

**Proof.** Suppose nonuniversality. Let $M$ be the adjacency matrix, let $c(i)$ denote the class of $i$, and mark the last point $t_d$ of every class $d$ by a single unary set. Name classes by their marked points. Form
$$
 N(i,d)=M(i,t_d),\qquad W(i,j)=N(i,c(j)).
$$
For $i<j$ we have $i<t_{c(j)}$, so $W(i,j)=M(i,j)$. The [triangular lifting theorem](../SeeseElimination/Lift.md) with identity checks will apply once we obtain bounded clique-width of the bipartite graph of $W$ on copies. Indeed this graph is MSO definable, so its adjacency operator has the [equation description](../SeeseOrders/Equivalence.md), and by restricting to one input and the other output side we get the map $W$.

On class names let $H$ be the graph induced by the last points. Orient edges by the order of their points. This gives outdegree at most $k$, so $H$ excludes a fixed biclique by counting edges. The [sparse graph lemma](../SeeseOverlap/Foundations.md) permits encoding this very orientation with unary parameters.

For $i$ of class $c$ put $P_i=\{d:d\to c\text{ in }H,\ t_d<i\}$. These sets increase by inclusion within $c$. If $t_d<i$ then
$$
 M(i,t_d)=M(t_c,t_d)
$$
because $i$ and $t_c$ are later points of the same class. The diagonal is zero. Among points $t_d>i$ at most $k$ have entry one. Thus $N_i$, the support of the row of $N$, contains $P_i$ and differs by at most $k$ elements.

In each class mark a maximal family of vertices called anchors whose rows of $N$ are pairwise at symmetric difference distance greater than $2k$. These markings are simultaneous by disjointness. For two anchors $i<j$ of that class, $|N_i\setminus N_j|\le k$, hence $|N_j\setminus N_i|>k$. The latter test recovers the order on anchors in each class. Assign each vertex to the first anchor in its class within distance $2k$, which exists by maximality. All these tests are MSO.

Represent $N$ by the assignment, the bounded row corrections at nonanchors and the rows on anchors. The assignment and the corrections have bounded outdegree. For an anchor $i$ in class $c$, separate the ones outside $\{d:d\to c\}$, numbering at most $k$. Record the rest in the reverse direction, from $d$ to anchors in classes $c$ with $d\to c$. There are at most $k$ such classes for each $d$. The outgoing targets of this last relation are therefore locally orderable. Guess a numbering of those classes independently at each $d$ and use the verified anchor orders inside them. For any marked subset of targets the parity of those in the outgoing neighborhood is tested by alternating bits along the order. The parity is independent of the numbering. This gives a joint MSO test for the binary row maps of these relations, including the bounded-outdegree projection from points to class names. Use separate unary tags for the sorts and arbitrary unary colors on them.

The [one-direction operator theorem](../SeeseOneSided/Operators.md) now bounds the clique-width of the bipartite graph of $W$ under nonuniversality, since the relations recover $N$ by taking the anchor row and toggling the indicated corrections, then recover $W$ by projection. This proves the theorem.

For example, the criterion includes nested cuts by classes with up to a fixed number of entire extra classes per vertex, provided all forward neighbors still use at most $k$ classes. Arbitrarily long half-graphs are possible already with one class of target points and singleton classes for the sources, interleaved so that each source sees precisely its later targets.

## Arbitrary stable choices, including noise

**Theorem 2.** Fix a nonuniversal host and a transduced graph with vertex set $V$. Let $\mathcal F$ be a fixed MSO predicate on vertex sets giving a family of uniformly bounded Littlestone dimension. Suppose on each selected graph there exists an order such that each vertex has, on later vertices, the same neighborhood as some member of $\mathcal F$ up to a bounded number of exceptional points. The member, the exceptions and the order can all be external. Then the graphs have bounded clique-width.

Here $\mathcal F$ can be an arbitrary pool of possible responses. In particular it may be obtained by quantifying over residual sets in a removal rule, provided the pool so obtained has bounded dimension. The theorem requires only existence of successful choices, with unrestricted dependence on the previous choices.

### Using a prediction matrix

Let $K(v)$ be a definable set of at most $b$ labels for each vertex, on a named additional sort. Suppose a definable binary relation $W$ on the graph vertices has bounded clique-width as a bipartite graph on copies. Assume that at all later vertices
$$
 W(i,j)=|J_i\cap K(j)|\bmod 2
$$
for some externally chosen sets $J_i$ of at most $q$ labels, and that $W$ agrees with adjacency $M$ in each row at all later vertices except for at most $k$ positions.

Use a separate master sort of vertices, matching it to each of the two copies, and include its incidence to the label sort by the sets $K(v)$. This keeps the edges of different relations on distinct pairs of sorts. This last relation has bounded degree on one shore, so has bounded width by the [sparse graph lemma](../SeeseOverlap/Foundations.md). By [joint interpretation](../SeeseOneSided/Covers.md) this gives a bounded-width graph with unary tags, encoding the relations. We may use the [simultaneous choice theorem](Selection.md) on this graph. For each query vertex $i$ choose a set of at most $q$ label vertices and mark exactly those vertices where its evaluation disagrees with $W(i,\cdot)$. The constraint is MSO since only bounded intersections enter. Minimize the sum of costs on the disagreement set, giving each vertex in position $p$ of the external order cost $2^p$ and assigning zero to all other local decisions. One discrepancy at any later vertex would cost more than all earlier and current positions together. Thus the simultaneous definable choices still give the exact prediction at all later vertices.

Write $D(i,j)$ for this new evaluation on the whole graph. It is a parity of rectangles with bounded point multiplicity on both shores. The graph of disagreements $D(i,j)\ne D(j,i)$ likewise has such a representation by concatenating two tagged copies with the second transposed. Orient each disagreement from $i$ to $j$ when $D(i,j)=M(i,j)$. At most $k$ arcs enter any vertex from later vertices. Apply the [robust orientation theorem](Robust.md) to bound the bipartite encoding of this orientation. On agreeing pairs where $D$ is wrong, the graph of errors has outdegree at most $k$ when oriented by the external order. Hence it excludes a fixed biclique and has bounded clique-width by the sparse graph lemma. The relation $D$ itself is interpreted on bounded-degree-on-one-shore incidences, hence its bipartite encoding also has bounded width under nonuniversality. Apply joint interpretation again to all these transduced graphs with copy links. They recover adjacency by using the source entry on disagreements and toggling exactly the errors elsewhere.

### Asymmetric induction

By [the stable dictionary theorem](../SeeseOrders/Extension.md), there are named labels and a definable incidence $K(v)$ of at most $b$ labels per point such that every possible response has value
$$
 [v\in E]=|J_E\cap K(v)|\bmod 2
$$
for some set $J_E$ of at most $q$ labels. We do not need to name chosen responses.

We prove a statement about induced subgraphs on a bounded number of disjoint sorts. It is enough to prove it for one sort and for a bipartite graph between two sorts. For a bipartite graph give each target sort $s$ its own pool of labels with point bound $b_s$, and require the response at a vertex to describe only its later neighbors in the opposite sort. The order interleaves the two sorts. For a single sort the same prescription applies within the sort. Bound the allowed errors per source by $k$ and the sizes of response sets of labels by $q$. We claim bounded width, with constants allowed to depend on all fixed bounds and formulas.

First prove the two-sort assertion by induction on $b_1+b_2$, uniformly as an assertion for all fixed $q,k$ and all transductions. If both bounds vanish the graph has an orientation of outdegree at most $k$ by the order, hence the sparse graph lemma applies.

On each sort partition points by equality of $K(v)$. Mark in each class its last $2k+1$ members, or the whole class if smaller. Call the marked set $T_s$ and the remainder $R_s$. Whenever a positive-bound sort is restricted to $T_s$, its bound can be reduced by one at the cost of a new constant error bound. Indeed join labels co-occurring in some $K(v)$. By the small trace argument in the sparse graph lemma this has bounded degeneracy $D$. Use a degeneracy order with its orientation stored by unary advice as in that lemma. Remove the earliest label of each nonempty $K(v)$, identifiable as the source of its clique. Each label can have been removed from at most $(2k+1)2^D$ marked points, since the other labels were among its outneighbors. Thus the same response on the reduced incidence incurs at most $q(2k+1)2^D$ extra errors. This works without knowing the responses. The old incidence remains available for definitions.

A sort with bound zero has at most $2k+1$ marked points. All graph pieces with at least one marked shore therefore have bounded width, by induction on a reduced positive bound or by bounded size on one shore. On the two remaining shores define $W(i,j)$ by majority of $M(i,t)$ over the marked points in the class of $j$, setting within-sort entries zero. For $i<j$ every such marked point comes after $i$ and there are $2k+1$ of them. Thus the majority is exactly the predicted label response for $j$. In particular the new prediction makes at most $k$ forward errors per row.

This prediction has a bounded-width bipartite encoding. Indeed the cross graphs between remainders and marked points have bounded width as just proved. The equivalence within each sort is a disjoint union of cliques. Include the copy links and apply joint interpretation to these graphs to recover the majority relation on copies. All the required graphs are simultaneously transducible since the markings themselves use just unary advice. Apply the prediction argument to the remaining graph, then joint interpretation to unite all the pieces. This completes the two-sort induction.

For one sort use the same split $T,R$. A zero bound again gives sparsity. Otherwise the graph on $T$ has bounded width by induction on the one-sort bound. The cross graph between $T,R$ has bounded width by the completed two-sort assertion, with separate tagged copies of the labels. For the graph on $R$ use the same majority prediction argument. This completes the proof.
