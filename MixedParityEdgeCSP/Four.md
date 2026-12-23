# Boolean edge CSP through arity four

**Theorem.** For every fixed finite family of Boolean delta-matroids of arity at most four, edge feasibility and construction of a satisfying assignment are in deterministic polynomial time. The graph is an arbitrary loopless multigraph with ordered incidences. No planarity, uniform parity, supplied pins or symmetry of the tables is assumed. The same conclusion holds if we also allow any fixed family of coverable delta-matroids of any arity.

A variable lives on an edge and takes the same bit at both ends. At each vertex the tuple on its ordered incident edges must be in the prescribed relation. Identify tuples with supports. Write $x+i$ for flipping bit $i$, and $x+i+j$ for flipping two distinct bits. Delta exchange says that for $x,y$ in the relation and $i$ in their difference we can stay in the relation by flipping $i$ alone or with another bit of the difference. An even delta-matroid has only one parity of tuples, which can be odd.

We use [Kazda, Kolmogorov and Rolínek](https://arxiv.org/pdf/1602.03124#page=5), abbreviated KKR. Two feasible rows are even-neighbors if they differ by two flips with at least one infeasible intermediate. A cover of a component in this graph is an even delta-matroid containing the component. An added infeasible row at distance two from a component row must have both intermediate rows feasible in the original relation. There is no condition on an added row already feasible in that relation. KKR Theorem 11 solves the efficiently coverable case. For a fixed finite library it suffices to give covers for every component. In particular one may include the [earlier component covers](../LocalExchangeCoverProof/README.md) when both Boolean fibers satisfy exchange.

## 1. The only obstruction in four coordinates

Up to coordinate permutation and bit complements, the sole noncoverable delta-matroid through arity four is
$$
 P=\{(a,b,c,d): b\oplus c\oplus d=0\}\ \cup\ \{1111\}.
$$
Here $\oplus$ denotes addition modulo two. In subset notation the extra row is $abcd$.

First, $P$ is a delta-matroid. The regular rows allow a free first bit and two-bit changes of the last three. From the extra row any core flip returns to regular parity, and a requested first-bit flip may accompany such a flip. From a regular row toward the extra row, change the first bit alone if requested. For a requested core coordinate, change another differing core bit with it if possible, otherwise go to the extra row, changing the first bit as necessary.

The empty row reaches $bc$ and then $abcd$ by even-neighbor steps through the absent rows $b$ and $bcd$. Exchange at $a$ from the empty row toward $abcd$ in a cover requires $ab,ac$ or $ad$. Each is unavailable by the missing singleton among its two intermediates. Thus $P$ is not coverable.

Conversely, in at most three coordinates any two distinct rows of one parity have distance two, so that each component itself works. In four coordinates consider one parity class at a time. If its entire feasible part obeys even exchange, use that part as the cover. Otherwise exchange fails at an antipodal pair. Translate one endpoint to the empty row and permute coordinates so that the other endpoint is $abcd$ and the failed exchange is at $a$ from the empty row. In these coordinates
$$
             ab,ac,ad\ \text{are absent}.
$$
Ordinary exchange forces $a$. Exchange from $abcd$ toward $a$ at each of $b,c,d$ then forces all three of $abc,abd,acd$, since the two-flip alternatives containing $a$ are absent.

Write $B=\{b,c,d\}$ and let $L$ be the family of feasible pairs inside $B$. The only possible antipodal pair in this parity class is now the original pair of endpoints. A component missing one of them works as its own cover. If they belong to the same component then $L$ is nonempty, and $bcd$ must be absent, since otherwise $abcd$ has no even-neighbor.

If none of the singletons in $B$ is feasible, exchange from the empty row toward $axy$ at $x$ forces $xy$ for every distinct $x,y\in B$. This gives exactly $P$.

Otherwise take the whole feasible even class together with
$$
                 \{ax:x\in B,\ \{x\}\text{ feasible}\}.
$$
The new rows are safe. At the empty row the intermediates are $a,x$. At the full row they are two feasible triples containing $a$. At $xy\in L$ they are $x,axy$. A pair in $L$ disjoint from $ax$ is at distance four.

To check exchange from the empty row to the full row, $a$ has a partner by the nonempty singleton list. Each $x$ in $B$ has partner $a$ if its singleton is present, and otherwise $xy$ is forced as above. In reverse, deleting $a$ with some other bit is possible by $L\ne\varnothing$. To delete $x$ with another bit, write $B=\{x,y,z\}$. Keep $yz$ if possible. If $yz$ is absent, exchange from the empty row toward $ayz$ at $y$ forces singleton $y$, so we can keep $ay$. For any new antipodal pair $ax,yz$ use the empty or the full row according as the requested coordinate is present or absent at the starting row. This proves even exchange and completes the classification. Translations and permutations preserve all cover conditions.

## 2. Freeing one end of an edge

Here is a more general reduction. Suppose some vertices have a distinguished bit $t$ with nested slices $A_0\subseteq A_1$, where $A_i$ is the relation on the other bits when $t=i$. Orient the bit separately at each such vertex. Suppose networks of the two slices and the remaining vertex types, with pinned or free ends, can be solved in polynomial time. All original vertex relations must be delta-matroids.

Cut each edge designated by at least one of its ends, choosing one designating end on a tie. At that end keep a port $m=1-t$. Let $u$ be the bit at the other end in the same orientation as $t$. Replace equality by the clause $m\lor u$. For a fixed $u$, the possible remaining rows are exactly $A_u$. Indeed $u=0$ forces $m=1$ and $u=1$ allows the union of the slices. To restore equality one just sets the designated bit to $u$. These restorations affect distinct vertices since each vertex designates at most one edge.

Remove the clauses temporarily. The feasible boundary tuples on their ports form a delta-matroid $Q$ if nonempty, by the composition property of delta-matroids (KKR Proposition 6), with bit complements as necessary. One can subdivide wires by binary equality vertices. Test nonemptiness first.

The subsets of supports of $Q$ constitute an ordinary matroid. Indeed if $B$ has maximum cardinality in $Q$ and $X\in Q$, exchange from $B$ toward $X$ at a prescribed $i\in X\setminus B$ forces a swap removing an element of $B\setminus X$. Repetition embeds $X$ in a maximum set. Applied to maximum sets this same rule is the dual basis exchange axiom. Hence the maximum sets are matroid bases.

A set of ports is independent precisely if all can be pinned to one simultaneously. At each designated end its marker is either pinned to one or free, leaving the small table $A_0$ or $A_1$. On an edge designated by both ends, the other designated coordinate is also pinned or projected away, again giving a slice or the union. Extra boundary pins and projections on other coordinates are retained. Thus the assumed algorithm supplies an independence oracle without constructing $Q$.

Intersect this matroid with the partition matroid allowing one port per clause. By the polynomial matroid intersection theorem we can find a common independent set of size the number of clauses, or determine there is none. This is exact since any satisfying tuple supplies one true literal per clause and the clauses are disjoint. Realize the independent selection by the same pinned network algorithm and restore equality. Pins and free ends are internal operations of the algorithm. The argument works unchanged for disjoint positive clauses of any lengths on a delta-matroid boundary. See [Schrijver, Combinatorial Optimization](https://homepages.cwi.nl/~lex/co/) for matroid intersection.

## 3. Assembly

Designate $a$ at every copy of $P$. The two slices have arity three, hence are coverable. All other relations are already coverable. Use the pinned and free unary predicates internally with KKR. The classification and the preceding reduction now give the theorem. The number of designated vertices is unrestricted.

More generally the reduction can be iterated for any fixed number of levels in which each new type has comparable slices from earlier levels. Pinned or projected designated bits are processed directly. Pins and projections at other positions can be passed through to the smaller tables. Each level incurs polynomial overhead, so constant depth suffices.

The [two-marker rule](Pairs.md) treats pairs of incomparable slices. The [test with exterior words](Boundary.md) handles some mixed instances by local interpolation. The [extension with several control bits](Controls.md) allows the preferred direction of a control to depend on the core tuple. The [weighted result](Prices.md) gives a separate sufficient condition for arbitrary tables. None of these conclusions assumes that all higher arities have the four-coordinate classification.
