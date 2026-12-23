# A canonical residual set

The forward choice theorem gives an order-independent reduction on vertices. On a nonuniversal host this reduction preserves unboundedness of clique-width in both directions. It permits a fixed definable reference graph of bounded clique-width, so that the input may already contain a substantial ordered part.

Let a fixed ordinary MSO transduction supply finite simple graphs $G$ and $P$ on a common vertex set $V$. Suppose the reference graphs $P$ have bounded clique-width. Write $A$ for the adjacency of the symmetric difference $G\triangle P$. Take an MSO predicate on sets giving a pool $\mathcal F$ of bounded Littlestone dimension and fix $k\ge0$. All parameters are fixed on an instance. For a current set $S$ call $x\in S$ removable if
$$
 \left|(N_A(x)\mathbin{\triangle} F)\cap(S\setminus\{x\})\right|\le k
$$
for some $F\in\mathcal F$. For a fixed pool this condition persists on smaller sets containing $x$.

**Theorem.** All exhaustive removal sequences terminate at the same set $C$. It is definable by a single ordinary MSO formula. Under nonuniversality the graphs $G$ have bounded clique-width if and only if the induced graphs $G[C]$ do. In particular if $G$ has unbounded clique-width and every core excludes a fixed semi-induced half-graph in $G$, the host transduces all finite graphs.

**Proof.** Call a subset closed here if it contains no removable vertex relative to itself. Any union of closed sets is closed by persistence of removability under restriction. Membership in the greatest closed set is expressed by existentially quantifying one closed set containing the vertex. Testing closedness uses only vertex and set variables and counting to the fixed bound. No deletion can ever touch a closed subset of the current set. An exhaustive sequence ends at a closed set, proving uniqueness.

One width implication is induced-subgraph monotonicity. For the reverse, assume the host nonuniversal and $G[C]$ of bounded clique-width. By [joint interpretation](../SeeseOneSided/Covers.md), $G[C]\triangle P[C]$ also has bounded clique-width. Apply [triangular elimination](Elimination.md) to $A$ using the singleton checks at every deletion. This gives bounded clique-width of $G\triangle P$. Another joint interpretation with $P$ gives the desired bound. Under the half-graph assumption use the [stable theorem](../SeeseOverlap/Stable.md) directly on $G[C]$. This proves all assertions.

## A test without a proposed sequence

A sufficient hypothesis at unbounded width is the following finite-parameter rule. Every set $S$ containing a semi-induced half-graph of some fixed length in $G$ contains a point $x$ for which the row of $G$ agrees on $S\setminus\{x\}$ with the row of $P$ toggled by a member of the pool, up to $k$ errors. Apply the theorem to the greatest closed set. In particular this permits a different pool member at every step. No algorithm for finding a good sequence is required.

One can apply any fixed finite list of these reductions in succession, with fresh definable pools and reference graphs at each round. Each new domain is available by substitution. The uniformity assertion concerns a fixed number of changes of pool, while the number of removals within a round is arbitrary.

## Relation to recurrent witnesses

Start with the sequence of bipartite witnesses in the [minimal hereditary reduction](../SeeseMinimal/Minimal.md) in a hypothetical nonuniversal class of unbounded clique-width. For every fixed scheme above, the cores still have widths tending to infinity. Otherwise a bounded subsequence would contradict the theorem applied on that subsequence. The cores remain in the corresponding hereditary stages, so every retained finite pattern occurs in all sufficiently late cores by the avoidance bounds in that reduction. The same holds simultaneously for a fixed finite number of rounds using the successive cores.

The test does not establish that such a sequence of schemes always ends at bounded width. For instance, with empty reference and only the empty response, every clique of size greater than $k+1$ is already closed. Large residual sets themselves give no contradiction.
