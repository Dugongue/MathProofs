# A finite formula at every fixed support size

Let $R_k$ be the least competitive coefficient for at most $k$ distinct requested keys with an additive allowance $C_k n$. The constant $C_k$ may depend on $k$ but is independent of tree size, initial shapes and word length. We prove the minimum exists and describe an exact finite computation. The estimate for $C_k$ here is intentionally loose.

## Projecting offline without paying extra

Fix any subset $A$ containing all requests of the interval being compared. With a free choice of initial shape on $A$, one can serve the same interval on $A$ alone at no greater offline cost, row by row. We give the details since simply deleting nodes from each successive tree need not preserve legal transitions.

We use the geometric view of [Demaine, Harmon, Iacono, Kane and Pătraşcu](https://erikdemaine.org/papers/BST_SODA2009/). Mark the touched columns in each time row. Every closed rectangle with opposite marked corners in distinct rows and columns contains a third mark. Indeed, suppose the endpoint columns are $x,y$ and there is no third mark. Just after the first row, $x$ is above $y$ because $x$ was touched and the rest of their interval was untouched. More explicitly, their lowest common ancestor lies in the interval and belongs to the touched hull, hence equals $x$. Until the second row the entire subtree rooted at $x$ remains intact. The second service cannot touch $y$ without $x$.

Retract the ordered keys monotonically onto $A$, fixing $A$, and coalesce duplicate marks. The rectangle property persists. For any two opposite projected corners choose preimages on their respective rows at minimum horizontal separation. An original witness maps into the projected rectangle. If it collapses to a chosen corner, it gives a closer preimage on that row, a contradiction.

For completeness, before row $t$ form a Cartesian search tree with higher priority for later previous touch, then earlier next touch including the current row, then smaller key. Use negative and positive infinity for missing times. The current marks are ancestor closed. Otherwise an unmarked ancestor of a marked key has highest priority on their interval. Let $s$ be the maximum previous touch there. No maximizer can be marked now, by the tie rule, and $s$ must be finite. Choose the closest pair within the interval consisting of a maximizer and a current mark. Their rectangle between rows $s$ and $t$ is empty of other marks by maximality and minimum distance. This is impossible.

After the row, its keys take first priority, and all untouched keys retain their relative priorities. The ordered fringe subtrees therefore agree before and after. This realizes exactly the projected rows by legal services. In the other direction, any execution on $A$ lifts to a larger ordered set by attaching the extra keys as untouched trees in the gaps.

## A packing bound for time intervals

Fix the global request set $A$ of size $k$. For any disjoint time intervals let $d_i$ be the number of distinct vertices on Splay paths in interval $i$. Then
$$
 \sum_i (d_i-14k)_+\le4n.
$$
In particular the bound charges large intervals only once or twice per vertex, even when the intervals do not cover the whole word.

At every time prune to the ancestor closure of $A$. Deleted subtrees can never be touched again. Call a retained vertex special if it belongs to $A$ or has two retained children. All leaves are in $A$, so there are at most $2k-1$ special vertices. The remaining vertices form maximal chains of unary vertices outside $A$, at most one chain ending just above each special vertex.

Consider the chains at the start of one interval. If a chain is touched, its first hit traverses all of it. This follows because the subtree rooted there is undisturbed until the hit, and the search cannot terminate or take a side exit inside it. Pair the search ancestors from the bottom. For a chain of length $l$ there are $z$ internal same-direction pairs, $w$ internal opposite pairs and at most two unpaired boundary vertices, so $l\le2(z+w)+2$.

Mark each same-direction outer vertex, which dies at that hit. Indeed its two new subtrees come from empty side positions. In the new path tree each same-direction pair contributes one head to a side of the request, and each opposite pair one head to each side. On either side the heads of the internal pairs form a consecutive straight unary run after pruning, possibly empty. To see this, process the pairs bottom-up. A left-left pair prepends the parent on the right, with the previous right side on its left and the discarded grandparent on its right. A right-right pair is reflected. An opposite pair prepends one vertex on each side, with the old sides inward and the empty hanging positions outward. Earlier or later pairs outside the chain only supply the inner continuations or reattach the two runs. A side with empty continuation can disappear completely. Mark all heads that disappear immediately.

For a surviving run of length $r$, consider its next hit anywhere in the remaining word. If none occurs, mark all its vertices. Otherwise the search crosses all of it. Mark the outer vertices of its at least $r/2-1$ internal straight pairs, all of which then die. In every case the marks from this initial chain number at least
$$
 z+(z+2w)/2-2\ge l/2-3.
$$
All marks are on vertices of the original chain. Thus with $M_i$ marks we have $d_i\le14k+2M_i$.

A marked vertex was first hit in that interval either at its last touch in the entire word or at its penultimate touch. In the latter case it dies at the immediately following touch. Disjoint intervals can therefore mark it at most twice. This proves the packing bound.

## Computing the coefficient

Enumerate all sizes $1\le j\le40k$ and nonempty sets $A$ of at most $k$ keys on $j$ positions. Use states consisting of a Splay tree on all $j$ keys and an offline tree on $A$. Each edge chooses a request in $A$ and a legal offline service. Its two weights are the Splay path size and the touched hull size. Let $q$ be the largest ratio of total weights over simple directed cycles of all these finite graphs.

Repeating a cycle and lifting the offline tree proves $R_k\ge q$. One extra full service at the first request suffices to reconcile different initial shapes. Conversely each graph has a finite upper bound $L_k$ on walk excess $\sum(s-qb)$ since every cycle has nonpositive excess and can be deleted. Take a common nonnegative bound over the finite family.

Partition an arbitrary word greedily into longest blocks with at most $40k$ distinct Splay touches. Isolate any individual step exceeding this budget as its own block. The union of two adjacent blocks involves more than $40k$ distinct vertices. Pair consecutive blocks disjointly. The packing bound shows that the number of blocks is at most $1+8n/(26k)$. Applied separately to the oversized singletons it bounds their total cost by $(40/26)4n$.

In every ordinary block the union of all Splay paths is ancestor closed at the start. As paths are added, only ancestor-closed prefixes of previously untouched hanging trees can join. Restrict to this union by removing the remaining fringe. All Splay costs and transitions are unchanged. Project offline onto the block's requested keys. Thus the block has excess at most $L_k$. Summation proves the upper bound $qn_{\rm off}+O_k(n)$ where $n_{\rm off}$ denotes total offline cost. This identifies $R_k=q$ with a rational maximum and proves attainment of the coefficient.

## A smaller search for cycles

One can replace $40k$ by $14k$ in the finite maximum. Take any cycle and repeat it. Applying the packing bound to arbitrarily many periods shows that a period touches at most $14k$ distinct vertices. Restrict Splay to their union and project offline to the actual request set over the entire repeated word. The resulting walk has at least the original ratio. If the smaller maximum were strictly lower, the finite excess bound for those smaller graphs would fail as the repetition count grows.

The remaining issue is the dependence on $k$. A uniform bound on the cycle ratios would suffice even with a linear initialization term independent of $k$, by the linear-cost closing argument in the [earlier note](../SplayCycles/Reductions.md). In the original model a return walk can first align offline with Splay, then have offline mimic the linear-cost shape transformation, then install the desired final offline shape. The two alignment services request the current Splay root. This uses arbitrary support, as allowed in the unrestricted problem.
## A support-sensitive estimate for arbitrary words

The interval argument transfers bounds with linear initialization without the potentially large constant $L_k$. Let $f$ be nondecreasing and at least one. Suppose a bound
$$
 S\le C f(j)(B+j)
$$
holds on every tree of size $j$, where $B$ is the offline cost. Then for words requesting $k$ distinct keys on an $n$-key tree we have
$$
 S\le C' f(40k)(B+n)
$$
with $C'$ independent of $k$ and $n$.

Indeed, use the same greedy blocks. In each ordinary block restrict Splay to the touched union and project offline onto that union. The sum of their sizes is at most $40k(1+8n/(26k))\le53n$. The oversized singletons together cost less than $7n$. Sum the assumed bound, taking $C'=53C+7$.

As an application, taking [Chmel et al., Theorem 1](https://arxiv.org/pdf/2607.18498#page=13) as given yields
$$
 S+\sum c\ =\ O\!\left((B+n)\,\log\log(40k)\,(\log\log\log(40k))^2\right)
$$
for nonempty words, with base-two logarithms. Here $c$ is the occupied-subtree count in the [turn estimate](Potential.md). It is at most the step cost plus one. To compare models, a hull of size $b$ can be visited and reshaped with $O(b)$ pointer moves and rotations by the [root sweep](../SplayCycles/Reductions.md), visiting the requested key when it reaches the root. If the initial shapes must agree, charge one additional full reshape. Splay path size is bounded by a constant times its usual search-and-rotation cost. This consequence uses the stated preprint result, which we have not independently verified. The factor still grows with the request support.
