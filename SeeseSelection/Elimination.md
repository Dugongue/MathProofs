# Arbitrary forward responses in a triangular elimination

All graphs are finite and simple. The logic is ordinary vertex-set MSO with unary parameters and bounded copying. Work on graphs supplied by a fixed transduction. Let $\mathcal F$ be a family of sets of vertices specified by a fixed MSO predicate on sets, of uniformly bounded Littlestone dimension as a family of binary words. In particular no numbering of $\mathcal F$ by vertices is required. See [the stable theorem](../SeeseOverlap/Stable.md) for the dimension convention.

**Theorem.** Suppose the supplied graphs have unbounded clique-width. On each graph suppose some sequence of vertex deletions ends in an induced graph of uniformly bounded clique-width. For each deleted vertex $i$, when the current set is $S$, take a set $U_i\subseteq S$ containing $i$ of uniformly bounded size. Suppose that for some $F_i\in\mathcal F$,
$$
 \left|\left\{j\in S\setminus\{i\}\ \middle|\ \sum_{u\in U_i}A(u,j)\ne [j\in F_i]\right\}\right|\le k
$$
with $A$ the original adjacency matrix, binary addition and $k$ fixed. Require that the relation $u\in U_i$ on deleted vertices can be supplied simultaneously by a fixed MSO formula with unary parameters. Then the host MSO-transduces all finite graphs.

Neither the order of deletion nor the $F_i$ nor the exceptions need to be supplied. The possible responses may differ at every stage and depend on the entire remaining set. Only containment of the chosen responses in the specified pool matters. The residual width assumption can be replaced by exclusion of a fixed semi-induced half-graph on the survivors.

## Proof

Assume nonuniversality. Mark the survivors $R$ and list them in any order after all deletions. If they satisfy the half-graph condition, the [stable theorem](../SeeseOverlap/Stable.md) applied to these transduced induced graphs gives the required width bound. For $i\in R$ put $U_i=\{i\}$. Use $U$ for the matrix with the indicated supports. It is unit upper triangular in the external order and therefore invertible.

Put $B=UAU^\top$. This is a simple adjacency matrix because $A$ is symmetric and alternating. Its entries are MSO-definable by bounded enumeration. Let $C$ be $B$ with the entire $R$ by $R$ block set to zero. For any set $F$ and any set $E$ of size at most $k$ define a word on vertices by
$$
 T_{F,E}(j)=|U_j\cap(F\mathbin{\triangle} E)|\pmod 2 .
$$
For a deleted vertex $i$ take $E_i$ to be its actual exceptions among the later vertices. If $j$ is later than $i$ then every element of $U_j$ is later than $i$, so
$$
 C(i,j)=B(i,j)=T_{F_i,E_i}(j).
$$
The zero word works for every surviving vertex. Absorbing errors before the right multiplication matters. A single erroneous coordinate could affect unboundedly many transformed positions.

The pool of all $T_{F,E}$ and zero is MSO-definable using the formula for $U$. It has bounded Littlestone dimension. Here is an explicit ladder argument. The family of $E$ has dimension at most $k$, since a realized all-positive branch cannot query a point twice in a complete decision tree. If the transformed pool had arbitrarily long ladders, discard the zero word, choose witnesses for each row, and list the elements of each queried $U_j$ in arbitrary order after thinning to one common size. For every pair of indices record, in both strict triangular directions, all membership bits of those lists in the corresponding $F$ and $E$. Ramsey gives an arbitrarily large homogeneous sublist. The two directions give different parities, so one list position and one of the two membership tests distinguishes the two directions throughout. Taking alternating indices, reversing the order if necessary, gives an arbitrarily long ladder in one of the original families. Median splits contradict bounded dimension. The [tree bound](https://arxiv.org/abs/2612.17912) gives the asserted dimension bound for the transformed pool.

The [forward choice theorem](Choice.md) now gives bounded clique-width for $C$. The padded adjacency of $R$ also has bounded clique-width and is available by the unary mark. By [joint interpretation](../SeeseOneSided/Covers.md) their union $B$ has bounded clique-width. Apply [the equation construction](../SeeseOrders/Equivalence.md) to $B$. In the cross-child join convention use the adjacency table including the join at the least common ancestor. The matrix $U$ has a [span description](../SeeseOrders/Span.md) by the generators $(e_i,1_{U_i})$ for its transpose, since these supports have bounded size. Transposition, inversion by exchanging coordinates, and composition give a fixed description of
$$
 A=U^{-1}B(U^{-1})^\top.
$$
The span theorem contradicts the original unbounded width.

## When no choices need be supplied

The requirement on $U$ follows under nonuniversality if the union of allowed source incidences $(i,u)$ is contained in a transduced graph on two copies excluding a fixed biclique. The [sparse graph lemma](../SeeseOverlap/Foundations.md) permits marking any subset of those incidences. This covers a bounded menu of bounded-size checks at each vertex, and also menus with unboundedly many source options. No sparsity hypothesis is imposed on the response menu.

In particular one may use a fixed predicate on $(i,S,U,F)$ for legal moves, with bounded check size and all legal responses in one stable pool. Suppose every $S$ containing a prescribed semi-induced half-graph has some legal move satisfying the displayed inequality. Suppose the union of possible source incidences over all intermediate sets is biclique-free with a uniform bound, or just take $U=\{i\}$. Then unbounded clique-width implies universality. Indeed repeatedly use any legal move meeting the bound until the residual excludes the half-graph. This application requires no logical access to a removal order.

## Another source of response pools

For a fixed $r,h$, take all binary sums of at most $r$ original adjacency rows whose support $T$ has no ladder of length $h$ on the column restriction $A[V,T]$. This is an MSO predicate and the pool has bounded dimension by the [independent extension lemma](../SeeseElimination/Survive.md) on the bipartite double copy. Thus at a deletion the response can be chosen from all such sums. Its generating rows may include any earlier vertices. They need not be simultaneously identified. Only the response's restriction to later positions enters the theorem.
