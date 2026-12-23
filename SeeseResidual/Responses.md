# Forward neighborhoods with ordered classes and stable sets

All transductions and width statements use the conventions of [Theorem 1](Orientations.md). A sparse error bound $d$ means that the graph of erroneous unordered pairs can be oriented with outdegree at most $d$. It need not be supplied. Restrictions preserve this bound, and unions add bounds.

**Theorem 2.** Suppose a host supplies graphs $G$ of unbounded clique-width together with the following by fixed MSO formulas.

* A partition of their vertices with a linear order on the classes. Write $c(v)$ for the class. There is no order requirement within a class.
* A predicate on sets of vertices describing a pool $\mathcal F$ of uniformly bounded Littlestone dimension, in the sense of the [stable theorem](../SeeseOverlap/Stable.md).

Suppose that for some external order $<$ on each graph, the following predictions are possible with a fixed sparse error bound. At vertex $i$ choose up to $q$ sets $F_{i,h}$ from the pool. For each class $c$ choose an arbitrary Boolean function $f_{i,c}$ of their membership bits. On vertices $j>i$ predict adjacency by
$$
 f_{i,c(j)}\big(([j\in F_{i,h}])_h\big).
$$
Then the host transduces all finite simple graphs.

There is no bound on the number of ordered classes. The functions, chosen sets, order $<$ and errors can all be external. The order on classes need have no relation to $<$. With $q=0$ the prediction is an arbitrary union of classes, which permits a pool containing every subset of an arbitrarily large transversal. With one class the statement permits sparse errors charged to either endpoint.

## A prediction already supplied

Work under nonuniversality. Let $M$ be a transduced adjacency matrix. Suppose a simultaneously transduced relation $W$ has bounded clique-width in its bipartite encoding, and $W(i,j)$ agrees with $M(i,j)$ for $i<j$ up to sparse errors. Then $M$ has bounded clique-width.

Indeed form the disagreement graph $H$ where $W(i,j)\ne W(j,i)$, using copy links and [joint interpretation](../SeeseOneSided/Covers.md). This has bounded clique-width. Orient from $i$ to $j$ when $W(i,j)=M(i,j)$. The backwards arcs are exactly the errors on these pairs. Apply [Theorem 1](Orientations.md). On distinct agreeing pairs where the common prediction is wrong, the transduced error graph is sparse and has bounded clique-width by the [sparse graph lemma](../SeeseOverlap/Foundations.md). For the sparsity lemma, outdegree bound $d$ excludes the biclique of side $2d+1$ by counting edges. Use joint interpretation once more to recover $M$ by taking the prediction from the source of each arc and toggling the marked agreeing pairs.

## Bounded sets of labels

By the [stable dictionary theorem, Theorem 3](../SeeseOrders/Extension.md), on a nonuniversal host there is a transduced incidence assigning each $v$ a set $K(v)$ of at most $b$ named labels. Each member $F$ has a description by a bounded set $L_F$ of labels, with membership at $v$ the parity of $|L_F\cap K(v)|$. Thus the prediction has the following more general form. For each row choose a set $J_i$ of at most $p$ labels and use an arbitrary function
$$
 g_i\big(c(j), K(j)\cap J_i\big).
$$
Indeed take the union of the bounded lists for its chosen sets. We prove bounded clique-width for this general form, uniformly for fixed bounds and formulas.

We use two observations.

1. Any marked set with at most $m$ vertices per ordered class, for fixed $m$, can be ordered. Number its points inside each class by $m$ unary marks and order by class then number. All graph edges incident with this set give a bounded-width piece. Read the rows of the whole graph restricted to these target columns by the [one-direction operator theorem](../SeeseOneSided/Operators.md), using the order to test parity. Symmetrizing recovers exactly the required piece.
2. For any partition by identical pairs $(c,K)$ mark the last $2d+1$ points of each part in the external order, or all if fewer. Call this set $T$ and the remainder $R$. Suppose the graph pieces incident with $T$ have bounded clique-width. On $R$ define $W(i,j)$ by majority of $M(i,t)$ over marked points of the part of $j$. This has bounded clique-width on copies by joint interpretation with the equivalence relation, whose graph is a disjoint union of cliques. For $i<j$ in $R$ all these marked points come after $i$, with the same predicted value as at $j$. If the majority differs from this value, at least $d+1$ errors run between $i$ and the marked points. At most $d$ are charged to $i$, so at least one is charged to a marked point. For a fixed part this can happen for at most $d(2d+1)$ different $i$, counting the charges of its marked points. Charge these majority failures to $j$. The errors of $W$ against actual forward adjacency therefore have bound $d+d(2d+1)$. The supplied prediction argument gives bounded width on $R$.

The second observation applies between disjoint shores as well. Form parts separately on each shore and take majority only across shores, putting zero within each. It is essential that the actual sparse errors are counted once on unordered pairs using their earlier endpoint for the prediction. The direction used for charging is independent of that convention.

## Reducing the number of labels on the marked points

Assume $b>0$. We show how to split $T$ into an orderable set as in observation 1 and a set on which the bound on $|K|$ drops by one, with only a bounded increase in sparse errors. All the new incidences and parts will still be available simultaneously, without the choices $J_i$.

Name each ordered class by a marked representative, using a separate tag from all other labels. Make $K(v)\cup\{c(v)\}$ a clique for each $v$. By the [small trace lemma](../SeeseOverlap/Foundations.md) the resulting graph on names has bounded degeneracy $D$, since the generating sets are definable and have size at most $b+1$. Take a degeneracy order. Its orientation is available by the orientation encoding in the same lemma, since the graph now excludes a fixed biclique. The earliest name in each generating clique is identified by its outgoing edges to the other names, also for a singleton.

For any name $z$ there are at most $2^D$ distinct generating cliques in which it is earliest, since all other members must be its outneighbors. Each clique fixes the pair $(c,K)$ by the tags. Thus at most $m=(2d+1)2^D$ marked points have $z$ earliest. Put the marked points where the class name is earliest into the orderable set. There are at most $m$ per class. At each remaining marked point remove its earliest label from $K$. For each row the response may change only where a removed label belongs to $J_i$, at most $pm$ points. Charge any such new forward errors to the row. The new functions can simply evaluate the original rule on the reduced intersection. This proves the reduction. Including the ordered class name in the clique is needed for the bound per removed label.

## Closing the induction

First prove the result for bipartite graphs with an interleaved order and predictions required only across shores. Each shore has its own ordered partition and label system as targets. Induct on the sum of their two point bounds, for all fixed error and list bounds. Split each shore into $T,R$ as above. If a marked shore has point bound zero then $T$ on that shore has at most $2d+1$ points per ordered class, so observation 1 handles every incident edge. Otherwise its orderable part is handled the same way and the rest of its incident edges by the induction hypothesis between the reduced part and the opposite shore. Only the one target bound needs to drop. This proves bounded width of all pieces incident with marked vertices, including the base with both bounds zero. Observation 2 and joint interpretation finish the bipartite assertion.

For a single sort induct on $b$, again uniformly for all fixed auxiliary bounds. Use observation 1 for the orderable part of $T$, or for all of $T$ when $b=0$. Inside the remaining marked part use the single-sort induction with reduced bound. The cross graph between $T$ and $R$ is covered by the completed bipartite assertion with separate copies of the labels. Observation 2 handles the remaining induced graph. Combining the pieces by joint interpretation proves Theorem 2.

## Example

Let a transduced ordered set $B$ distinguish vertices by their neighborhoods on $B$. These traces give an ordered quotient by comparing two different traces at their first differing position. The theorem allows a vertex to prescribe an independent bit for every trace on $B$ and then change the rule separately within each trace according to finitely many chosen pool members. For example each such member could be a class of a second, unordered equivalence relation. The number of different rules may grow with the input. Only the same chosen tests must work across all traces for that row.
