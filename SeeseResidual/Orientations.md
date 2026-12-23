# Sparse changes to acyclic orientations

All graphs are finite. Use ordinary vertex-set MSO with bounded copying and a fixed number of unary parameters. A host is nonuniversal if no such transduction produces all finite simple graphs. We can restrict to selected outputs and good choices of advice without having to recognize them. For a binary relation its graph encoding uses a row and a column copy with the two sorts marked.

**Theorem 1.** Let a nonuniversal host supply orientations of graphs of bounded clique-width. Suppose there exists a linear order such that the undirected graph of arcs going backwards admits an orientation of outdegree at most a fixed $k$. This latter orientation can be unrelated to the supplied one. Then every subset of the backwards arcs can simultaneously be specified by fixed MSO formulas with unary advice. The supplied orientations have bounded clique-width in their graph encoding.

In particular bounded degeneracy of the error graph suffices. The order, the charging of errors to endpoints, and even which arcs are errors may all be unknown. The theorem replaces the edge stability assumption in the [earlier sparse error theorem](../SeeseSelection/Robust.md) by bounded clique-width.

## Separating the charges

Direct each error from the endpoint paying for it to the other endpoint. Give the vertices a bounded proper coloring for this graph, also separating distinct ends of directed walks of length two. Indeed inside any vertex set $S$ the number of edges added by the two requirements is at most $(k+k^2)|S|$, by counting from the start of each walk even when its middle vertex is outside $S$. Greedy coloring in reverse degeneracy order suffices. Refine each color by the set of original colors of outgoing error neighbors. No ordered pair of refined colors occurring along an error can occur in reverse. Otherwise a walk of length two would have distinct ends of the same original color. The ends would be distinct since no edge is charged twice.

These colors can be supplied by unary predicates. Take any pair of different colors and use the shore paying for the errors between them as $X$, the other as $Y$. Either choice works if there are none. The underlying bipartite graph between these two colors has bounded clique-width by colored interpretation. Write $A(x,y)=1$ when the supplied arc goes from $y$ to $x$. For every $x$ its positives differ on at most $k$ cells from the earlier members of its neighborhood in $Y$. This allows both missing and extra positives. No same-color pair carries an error.

## A table on a tree

Use [Siebertz, Theorem 2.2 and Section 2](https://arxiv.org/abs/2611.36387) on this bipartite graph to obtain a rooted expression tree with the original vertices as leaves, using the leaf correspondence. Joins may have arbitrarily many children. They add prescribed pairs of labels between distinct children. The labels used at a join can be read on paths by a finite state run in MSO. Thus whether a given pair is an edge is determined at its least common ancestor. Empty cases can be omitted.

Give every nonroot node one of two marks, red or blue, indicating its role as a child. Fix an ordered label pair $(a,b)$. At every join $t$ prescribing that pair, take the rectangle
$$
 X_t=\{x\in X\mid x\text{ has label }a\text{ at }t\text{ and lies in a red child}\},
 \qquad
 Y_t=\{y\in Y\mid y\text{ has label }b\text{ at }t\text{ and lies in a blue child}\}.
$$
Use empty sets at all other nodes. These are complete rectangles, and their cell sets are disjoint by the least common ancestor rule. A leaf can occur at many joins. The restricted table retains the ones of $A$ in the rectangles, taking zero elsewhere.

**Lemma.** These restricted tables have bounded clique-width, uniformly over all child marks. In fact it suffices that at each $t$ there is some order of $Y_t$ in which every row on this rectangle is within $k$ changes of an initial segment. The orders may differ arbitrarily between joins and no bound on total changes along a path is needed.

**Proof.** Write $A_{t,x}$ for the positives of $x$ on $Y_t$. For any two such rows $P,Q$, at least one of $|P\setminus Q|, |Q\setminus P|$ is at most $2k$, by nesting of the approximating prefixes. Consequently their cardinalities can be compared exactly in MSO. Compare the two differences, recording sizes up to $2k$ and a single overflow value. Both cannot overflow. Moreover equal cardinality implies symmetric difference at most $4k$.

At each join partition $X_t$ according to the entire vector of row sizes at $t$ and at the strict ancestors $u$ for which the row belongs to $X_u$. Use a blank entry for absence, ordered before any size. Equality and lexicographic comparison from the root are MSO tests on two leaves and a join, by looking at the first disagreement. These vectors are used only for comparison. No unbounded integers are named.

The distinct nonempty classes, over all joins, are laminar. For two comparable joins, two leaves in the same lower class agree in membership and sizes at the upper join and all its ancestors. Thus a lower class meeting an upper class is contained in it. Incomparable subtrees are disjoint. Use the [MSO laminar tree theorem](https://arxiv.org/abs/2512.02617) on this definable family, adding singletons and the whole ground set, ignoring duplicates. Membership is read by descent to singleton leaves. Choose one child of each internal node by a unary mark and follow these choices to give one representative $r(C)$ of every class $C$. The same set can use the same representative at all occurrences.

Store two directed relations in addition to the expression tree and laminar tree with the leaf identifications.

* From $y\in Y_t$ point to those class names $C$ at $t$ for which $A(r(C),y)=1$.
* From $x\in X_t$ point to each $y\in Y_t$ where $A(x,y)$ differs from the bit of the representative of its class at $t$.

For the first relation, $y$ and $C$ uniquely determine the join since the least common ancestor of $y$ and any leaf of $C$ is $t$. Its outgoing names at $y$ are ordered by their joins on the path and then by the lexicographic comparison above. For the second relation, there are at most $4k$ targets per join by equal size. Their join is again determined by the endpoints. For one fixed $x$ number the targets separately inside each join using at most $4k$ unary marks, possible since the target sets at different joins are disjoint. These marks are local existential choices for one row, with no simultaneous numbering required. Order by path and then number.

All the relations are MSO-transduced. The tree parent and copy links use bounded outgoing degree. For every relation the parity on the intersection of an outgoing neighborhood with an input set can be tested in ordinary MSO by verifying a local linear order and alternating bits on the intersection. The answer is independent of the verified order. The [one-direction operator theorem](../SeeseOneSided/Operators.md) therefore gives bounded clique-width for interpretations of the joint encoding. The decoder uses the two trees to test activity of the rectangle at the least common ancestor of $x,y$. In an active cell it takes the bit indicated by a pointer from $y$ to a class containing $x$, toggling the second relation. A pointer to a class containing $x$ necessarily belongs to this very join, by the same least common ancestor argument. Hence there are no unintended cells even if a class recurs. This proves the lemma.

## Selecting errors on a split

The original order on $Y$ witnesses the lemma for each ordered label pair. By [joint interpretation](../SeeseOneSided/Covers.md) the union of the finitely many restricted tables, together with its domain of active cells, has bounded clique-width in a tagged encoding. The domain itself is interpreted on the marked expression tree. Use separate pairs of copies for different binary relations and include matching links to the originals. We can therefore consult both positives and negatives on active cells.

For each $x$, choose the last $\min(k,p_x)$ positive columns in its active row, where $p_x$ counts positives, and the first $\min(k,n_x)$ negative columns, where $n_x$ counts negatives. These are simultaneous MSO choices with unary advice by the [one-point optimization theorem](../SeeseSelection/Selection.md). Require exactly the indicated cardinality by bounded tests. For the positives maximize the sum of external positions on the chosen columns, and for the negatives minimize it. Distinct positions make the selected sets unique. The optimization is on a bounded-width encoding just obtained, with $x$ as sole query point.

Every erroneous positive lies after $x$ and every erroneous negative before $x$. Since $x$ pays for at most $k$ errors, the two lists include every active error. Their union has at most $2k$ entries per row. By the [sparse graph lemma](../SeeseOverlap/Foundations.md), any subset of these candidates can be marked. In particular the exact active errors, or any desired subset of them, are available for every split. Uniformity in the split follows because the marks were just unary predicates throughout.

## From splits to simultaneous selection

Consider the abstract graph $J$ on the nonroot nodes, joining siblings whenever some error runs between their subtrees at their parent join. For any fixed split the subgraph of $J$ keeping edges with a witness from a red $X$ child to a blue $Y$ child has all its subgraphs transducible. Indeed, choose one active error for each requested edge and mark exactly those errors as just proved. Project their endpoints to the two children at the least common ancestor, then restrict to the requested vertex set. The [grid argument](../SeeseOverlap/Foundations.md) bounds the treewidth of all these captured graphs uniformly. In particular on any node set $S$ they have at most $c|S|$ edges for a fixed $c$.

For each edge of $J[S]$ fix one witnessing error. Independent fair marks on children expose each such witness with probability $1/4$. Hence
$$
 |E(J[S])|/4\le c|S|.
$$
Thus $J$ has bounded degeneracy. Give its vertices a proper coloring from a fixed palette by unary advice on the tree. Use all maps of the palette to red and blue. Every error is active for some map since its two children have different colors. For each map mark just the active part of the requested subset and take the union. The number of maps is fixed. Combining the initial color pairs proves simultaneous selection on the entire graph.

Reverse exactly the errors. The result follows the witnessing order. The [acyclic orientation theorem](../SeeseElimination/Orientation.md) applies to this transduced orientation of the original bounded-width graph. The marked error graph with endpoint roles also has bounded clique-width by the sparse graph lemma, since a graph orientable with outdegree $k$ excludes $K_{2k+1,2k+1}$ by counting edges. Use joint interpretation to restore the supplied arcs. This proves Theorem 1.
