# Sparse errors in orientations of stable graphs

Use ordinary vertex-set MSO with bounded copying and unary parameters. A nonuniversal host is a class from which these transductions cannot produce all finite simple graphs. We work on selected outputs of fixed transductions. Correct parameter choices need only exist.

**Theorem.** Suppose an orientation of a simple graph is supplied by a nonuniversal host. Suppose its underlying adjacency is edge-stable, meaning that it excludes some fixed semi-induced half-graph. Assume that for some external linear order each vertex has at most $k$ incoming arcs from later vertices. Then every subset of the arcs going backwards in that order can be marked by fixed MSO formulas with unary parameters. Consequently the bipartite encoding of the orientation has bounded clique-width.

The same proof applies if the underlying adjacency between row and column copies is supplied as the parity of intersections of two definable bounded-size label sets per vertex. This is the formulation used in the forward choice theorem. The order and the classification of errors need not be supplied by the transduction.

## Reduction to labels

Write the edge bit on an ordered pair as
$$
 H(x,y)=|L(x)\cap R(y)|\pmod 2,
$$
where both label sets have size at most $b$ and their incidences are available on named sorts. For edge-stable adjacency this follows from the [anonymous dictionary theorem](../SeeseOrders/Extension.md) applied to the family of neighborhoods. The supports selected for the row are $L(x)$ and the names incident to the column point are $R(y)$. The dimension hypothesis follows from the [tree bound and copy argument](../SeeseOverlap/Stable.md).

Use one copy of the domain on each side of the matrix. Put both occurrences of a vertex consecutively in the external order. There are no edges between the copies of one vertex. The oriented table between the two roles therefore satisfies the same bound on later incoming arcs. Write $F$ for the set of cells having a backwards arc. We will enable arbitrary selections within $F$.

## Isolating complete rectangles

Assign each label one of three colors called shared, left and right. Use a row only when all its labels are shared or left. Use a column only when all its labels are shared or right. Group each shore by its exact set of shared labels. Match corresponding groups with an odd number of shared labels. Each matched pair is a complete bipartite graph because the intersection for every cell of that rectangle equals precisely the common shared set. Rectangles are disjoint on both shores. These tests are MSO-definable. Equality of shared sets is tested pointwise, and odd size here is a bounded test. A representative per nonempty matched row group may be marked by a unary predicate.

By the [prefix selection lemma](Adaptive.md) every desired subset of the backwards arcs inside these rectangles can be marked simultaneously. Apply the lemma to incoming neighborhoods, once in each direction, with both error bounds $k$. Superimpose the parameters on disjoint rectangles by relativizing the tests. We can in particular supply exactly the errors lying in the rectangles for a given coloring.

If each label is independently colored uniformly, each fixed error cell is included with probability at least $3^{-2b}$. Require all common labels to be shared and all remaining labels on each side to receive that side's color. This alone gives no constant bound on the number of colorings needed to cover all errors.

## A bounded coloring for all errors

Form an abstract graph $J$ on the labels by making $L(x)\cup R(y)$ a clique for each $(x,y)\in F$. We do not yet have names for these cells. We prove that $J$ has bounded degeneracy.

For any one three-coloring, the analogous graph using just the captured errors has bounded degeneracy uniformly. Indeed the captured errors form a transduced bipartite graph with an orientation of outdegree at most $k$, obtained by directing each error from the earlier endpoint. It excludes a biclique of side $2k+1$ by counting edges. The [sparse graph lemma](../SeeseOverlap/Foundations.md) gives a definable bounded-outdegree orientation with colors distinguishing the outgoing neighbors. Hence individual error cells can be named by a tail and a color on boundedly many copies. This uses the existence of an orientation of small outdegree and requires no access to the external order. The relation from these cell names to the labels of their two endpoints has row size at most $2b$. The small trace argument in the same lemma bounds the degeneracy of its co-occurrence graph, exactly the captured version of $J$. All formulas and palettes are fixed independently of the coloring.

For any subset $Z$ of labels, choose one witnessing error per edge of $J[Z]$. The expected number of edges captured inside $Z$ is at least $3^{-2b}|E(J[Z])|$ by the cell bound. The previous paragraph bounds that expectation above by $C|Z|$ for a uniform $C$. This proves the claimed degeneracy of $J$.

Store a proper coloring of $J$ from a bounded palette by unary predicates on the labels. Use all maps of this palette to the three colors. At any error cell all distinct labels in the union have different palette colors. Thus one of these maps meets all the requirements for capturing the cell. Choose the desired error subset separately in every captured table, and take the union of the resulting predicates. This proves simultaneous selection, including when every error is requested.

## Width

Reverse exactly the marked errors, now choosing all of them. The result is acyclic since it follows the external order. The underlying graph has bounded clique-width in either formulation. In the label formulation the two incidence relations form a tagged graph orientable with bounded outdegree from the vertex sort to labels, using separate copies and a matching if needed. The sparse graph lemma applies, and the bounded parity test interprets the underlying graph. For the edge-stable case the same argument applies after the dictionary reduction.

Use the [acyclic orientation theorem](../SeeseElimination/Orientation.md) on the corrected orientation. The graph of errors with its endpoint roles is also weakly sparse by the same outdegree count. By [joint interpretation](../SeeseOneSided/Covers.md), their bipartite encodings together with copy links have bounded clique-width. Reversing the flagged arcs recovers the original relation. This proves the theorem.
