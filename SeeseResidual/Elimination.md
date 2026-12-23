# Deletion, triangular checks and a canonical remainder

Use the transductions, pool and ordered partition of [Theorem 2](Responses.md). Write $A$ for the adjacency matrix of a supplied graph on $V$. Arithmetic in the linear checks is over the binary field.

**Theorem 4.** Suppose there is a deletion sequence ending in a set $R$ inducing a graph of uniformly bounded clique-width. At each deleted vertex $i$ take a set $U_i$ of at most $r$ current vertices including $i$. Require the chosen incidences $u\in U_i$ to be simultaneously supplied by fixed MSO formulas with unary parameters. Suppose that on the vertices $j$ remaining after this step the bits
$$
 \sum_{u\in U_i}A(u,j)
$$
agree with predictions of the form in Theorem 2, up to $k$ exceptions per step. If the supplied graphs have unbounded clique-width then the host transduces all finite graphs.

In the special case $U_i=\{i\}$ the exceptions may instead have a sparse error bound in the sense of Theorem 2. The general statement bounds exceptions per step because conjugating the matrix can repeat a single exception at many different positions. The hypothesis on $U_i$ holds automatically under nonuniversality if the incidences are selected from a supplied relation on copies excluding some fixed biclique, by the [sparse graph lemma](../SeeseOverlap/Foundations.md).

## Proof

Assume nonuniversality. Mark $R$, set $U_i=\{i\}$ on $R$ and order $V$ by deletion, putting $R$ last in any order. Then $U$, the matrix with these row supports, is unit upper triangular. The matrix $B=UAU^\top$ is symmetric and alternating and has definable entries by bounded enumeration. Put $C$ equal to $B$ with the $R$ by $R$ block set to zero.

Use the bounded-label formulation proved in [Theorem 2](Responses.md). Before conjugation absorb the $k$ exceptions of each deleted row by adjoining a new label for each vertex, carried just by that vertex. A row can add the labels of its exceptions to its bounded query list and toggle the answer accordingly. This gives exact predictions on later vertices. All incidences remain definable and the chosen query lists need not be supplied.

Number positions in each $U_j$ from $1$ through $r$, leaving unused slots blank. This numbering is available simultaneously by the sparse graph lemma on the bounded-row incidence. Give $j$ the ordered key consisting of the tuple of classes of its numbered elements, with a separate blank symbol. Compare these tuples lexicographically, giving an ordered partition on $V$ with no increase in the number of copies needed to name a vertex. For each slot attach to $j$ the labels of its occupant tagged by the slot, using none at a blank. This increases the point bound by at most a factor $r$.

For $i<j$ with $i$ deleted, every member of $U_j$ comes after $i$. To predict $C(i,j)$ use the old query labels of $i$ in all slot tags, evaluate the old rule on each occupied slot, and add the answers modulo two. This is a function of the new ordered key and the intersection with a bounded set of labels, exactly as required. For $i\in R$ use constant zero. Thus Theorem 2 gives bounded clique-width for $C$. With singleton checks and a sparse error bound we can apply Theorem 2 directly to $C$ using the original errors on deleted rows.

Restore $B$ by [joint interpretation](../SeeseOneSided/Covers.md) with the padded graph on $R$. The [linear description theorem](../SeeseOrders/Equivalence.md) provides a span description for $B$. For $U^\top$ take the span of $(e_i,1_{U_i})$, a definable family of bounded supports, and use transposition for $U$. Inversion exchanges coordinates of the graph of an invertible linear map. The [span theorem](../SeeseOrders/Span.md) thus applies to
$$
 A=U^{-1}B(U^{-1})^\top.
$$
This contradicts unbounded clique-width, proving the theorem.

## An order-independent remainder for singleton checks

Fix the partition, pool and a transduced reference graph $P$ of bounded clique-width on $V$, possibly empty. Apply the following rule to the adjacency of $G\triangle P$. Remove $i$ from the current set $S$ if a prediction of Theorem 2 agrees with its row on $S\setminus\{i\}$ up to $k$ exceptions.

This is an ordinary MSO test. Guess the bounded tuple of pool members and an exception set of size at most $k$. Among surviving test points outside the exceptions, require equal adjacency bits whenever the class and all chosen membership bits agree. This condition is precisely the existence of the functions, including when some patterns are unused.

The rule persists under restriction to smaller sets containing $i$. A set with no removable point is called closed. A union of closed sets is closed, since a removable point there would be removable in a constituent containing it. The largest closed set $R$ is therefore defined by existence of a closed set containing the point. No deletion sequence can remove its first point of $R$, and an exhaustive sequence ends at a closed set. Hence all exhaustive sequences give $R$.

Under nonuniversality, $G$ has bounded clique-width on the class if and only if $G[R]$ does. For the reverse implication combine $G[R]$ with $P[R]$ by joint interpretation, apply Theorem 4 with singleton checks to the symmetric difference, and restore $P$. The forward implication is hereditary closure of bounded width. By the [stable theorem](../SeeseOverlap/Stable.md), exclusion of one fixed semi-induced half-graph on each $G[R]$ suffices for the reverse implication.

For example these conclusions apply to the quotient by traces on any supplied ordered subset. The removal test then looks for pairs still indistinguishable by that subset and the chosen pool tests but separated by the current row. The theorem permits the subset to vary across inputs. It does not give a uniform order formula and a choice of subset making every remainder small or of bounded width.
