# From stable covers to partitions

Use ordinary vertex-set MSO with bounded copying and unary parameters. All bounds and formulas are uniform over the selected instances.

**Theorem 5.** Suppose a nonuniversal host supplies a family $\mathcal F$ of subsets of a finite set $V$ by an MSO predicate on sets. Assume bounded Littlestone dimension of the family of membership words. There is a transduced partition of $\bigcup\mathcal F$ such that

* every part is contained in a member of $\mathcal F$,
* every member of $\mathcal F$ meets at most a fixed number of parts.

There is no requirement to name the members or to bound the number through a point. In particular the assertion is about containment, so it applies to arbitrary subsets of the members. A partition meeting each member a bounded number of times must also cover it by that number of parts.

## Proof

Use the dictionary constructed in [the stable dictionary theorem](../SeeseOrders/Extension.md). We recall why its sets can themselves be covered by boundedly many members of $\mathcal F$. Mere representation by symmetric differences would not by itself justify ignoring cancellations.

The [dimension descent](../SeeseOverlap/Stable.md) starts at $F_0=\mathcal F$. Every word in the next family is a coordinatewise majority of a fixed number $a$ of words in the preceding family. Thus a level $s$ support is contained in the union of at most $a^s$ original members. The number of levels is bounded. During [elimination with bounded corrections](../SeeseOverlap/Controls.md) the dictionary sets at level $s$ are the nonempty transformed supports of words in $F_s$. The transformation starts with the identity and updates a word by symmetric difference with a list of already constructed higher dictionary sets. At each higher step the list is uniformly bounded on **every lower level**. Indeed pruning is performed successively on all lower levels, and later suppressions can only remove names from previous lists. Consequently a level $s$ dictionary set is contained in the union of its untransformed support and boundedly many higher dictionary sets. Downward induction proves the asserted cover bound, including the last residual level. In particular no dictionary set uses a point outside the union. Conversely the symmetric difference representation of each original member covers it by boundedly many dictionary sets.

The dictionary sets have bounded point multiplicity and are named simultaneously. Join names meeting at a point. The [small trace lemma](../SeeseOverlap/Foundations.md) gives bounded degeneracy $D$ of this graph on names. Its degeneracy orientation is available by the sparse graph lemma. Assign each point to its last incident name in this orientation, identifiable as the sink on the clique of its names. Every dictionary set meets only the part of its own name and those of its at most $D$ outneighbors. Thus each original member meets boundedly many parts.

Each current part lies in one dictionary set, hence is covered by at most some constant $m$ original members. For each part choose such a list externally and color its points according to a covering list position. Refine each part by these $m$ unary colors. Disjointness lets the colors be used simultaneously without naming any of the covering members. Each resulting part lies in a single original member. The bound on parts per original member increases by at most a factor $m$. This proves Theorem 5.

## Forward containment

**Corollary.** Suppose the host supplies graphs of unbounded clique-width and a family as above of uniformly bounded dimension. Suppose each family member admits a linear order by a fixed MSO formula using that member and local unary parameters. Assume there is an external order such that the later neighbors of every vertex are **contained** in a union of at most $q$ members, where $q$ is fixed. Then the host transduces all finite simple graphs. One can instead require an arbitrary orientation with the same containment for outgoing neighbors.

Assume nonuniversality and apply Theorem 5. Add singleton parts outside the union. For a nonsingleton part guess locally a covering family member and its order parameters, verify containment, membership in the family and the order axioms, and restrict the order. Each outgoing neighborhood touches a bounded number of parts. [Theorem 3](Parts.md) gives the contradiction. The proof also handles bounded additional exceptions per outgoing row by counting one additional part per exception.

For instance this allows all subsets of chosen ordered blocks even when the family of actual responses on one block shatters that entire block. It is the family used to **cover** the responses that is required to have bounded dimension. In the [ordered quotient theorem](Responses.md) the blocks themselves need no orders and the independent choices are made across blocks instead.

## A local width criterion

In the forward containment corollary one can replace local orders by uniform bounded clique-width of the bipartite matrices $A[F,V]$ for $F\in\mathcal F$, with the row and column copies distinguished. Here $A$ is the supplied adjacency. More precisely, under nonuniversality and the stated containment, the whole graph has bounded clique-width **if and only if** these matrices do.

One direction follows by colored interpretation on copies. For the other, use the same partition, including the extra singleton parts. The count of [Theorem 3](Parts.md) holds by the orientation, so its reduction to induced stars applies. Mark any one star of parts and its center $P$ by unary predicates. All edges of the induced graph incident with $P$ have bounded clique-width. Indeed $A[P,V]$ is a row restriction of one of the assumed matrices, or has one row. Interpreting with the copy correspondence is valid under nonuniversality by [joint interpretation](../SeeseOneSided/Covers.md), with the correspondence supplied as a separate matching. The graph on the remaining parts of the star is a disjoint union of graphs induced by single parts, each of bounded width by the same argument. These two transduced pieces recover the graph on the star by joint interpretation. The constants are uniform, which proves the criterion.

Consequently if a nonuniversal class has unbounded width and admits the forward containment, unbounded width already occurs with just one covering member on the row side. These rows can be selected by a unary predicate. The other members and their orders need not be retained.

## An intrinsic test using short sums of rows

Fix positive integers $r,h,q$. For an adjacency matrix $A$, permit as a covering set any support $F$ of a binary sum of at most $r$ rows for which $A[V,F]$ contains no ladder of length $h$. A ladder has entries $[i\le j]$ on two lists of length $h$ in the bipartite matrix. Suppose that in every nonempty $S\subseteq V$ there is a vertex whose neighbors in $S$ are contained in a union of at most $q$ permitted sets. The summands may be chosen anywhere in $V$. Then unbounded clique-width implies ordinary MSO universality.

Indeed the [independent extension lemma](../SeeseElimination/Survive.md) on the bipartite double copy bounds the dimension of this definable pool. To recall the argument, a long ladder of permitted sets against test columns places all test columns in the first support. Thin to a common number of summands, list them and apply pair Ramsey to the vectors of summand bits in the two strict directions. The two constant vectors differ in parity, so one position gives a ladder or its reverse on the test columns after interleaving indices to avoid the diagonal. This contradicts the defining exclusion. The ladder bound gives a dimension bound by the [tree bound](https://arxiv.org/abs/2612.17912). Under nonuniversality the [stable theorem](../SeeseOverlap/Stable.md) now gives uniform bounded width for $A[V,F]$, and transposition gives the required row matrices. Repeatedly applying the condition on $S$ produces the forward containment order. The local width criterion proves the assertion.

The test permits arbitrary deletions of predicted positive entries. In particular it does not require representing those deletions by a further bounded number of sums, and the predicting supports need not be contained in the current vertex set.

## A test on bicliques alone

The local width criterion admits a different hypothesis that need not mention any orientation. Suppose there are arbitrarily large $s$ for which in every biclique with $s$ vertices on each side, **one** of the two shores is covered by at most $f(s)$ members of the stable family, with $f(s)/s$ tending to zero along those sizes. No consistency of the choice of shore is required. If the matrices $A[F,V]$ have bounded clique-width for individual members, unbounded clique-width of the graphs implies universality.

Under nonuniversality use the partition in Theorem 5, completed by singletons, and let $m$ bound the number of parts meeting a member. Choose one of the specified sizes with $m f(s)<s$. No biclique of this size occurs on a partial transversal, since either shore would need at least $s$ parts. The reduction to induced stars and then the local width argument apply verbatim.

Conversely under nonuniversality the transversal exclusion on that partition forces a **constant** cover bound on one shore of all sufficiently large balanced bicliques, provided the family covers $V$. Indeed if both shores met at least $2t$ parts, one could choose $t$ points on each shore all in distinct parts, where $t$ is the excluded transversal size. Thus one shore meets fewer than $2t$ parts, each contained in a family member. Singleton sets can always be added to the pool to cover $V$. This preserves bounded dimension since a long ladder could use at most two singleton rows, and singleton row matrices have bounded width.
