# Packing directed cycles by switching paths in a vertex order

[Alon, McDiarmid and Molloy](https://www.openproblemgarden.org/op/arc_disjoint_directed_cycles_in_regular_directed_graphs) conjectured that a simple $k$-regular digraph contains at least $\binom{k+1}{2}$ arc-disjoint cycles. We allow opposite arcs but no loops or parallel arcs. We prove the sharp bound under an order condition, with an exact packing formula in a longer range. The general conjecture remains open here.

## A local condition on a cyclic order

Let $D$ be a finite digraph with equal indegree and outdegree at each vertex and minimum outdegree at least $k\ge 2$. Suppose the vertices are cyclically ordered and each arc goes forward by at most $K$ places. Let $L$ successive vertices in the order form a directed path in that order. No consecutive arcs are required elsewhere. Write

$$
T=\binom{k+1}{2},\qquad
w=\frac{1}{|V(D)|}\sum_{e\in E(D)} \text{forward distance of }e .
$$

**Theorem 1.** The maximum number $\nu$ of arc-disjoint directed cycles satisfies

$$
\max\left\{k,\min\left\{w,\ 1+\left\lfloor\frac{2}{3}\left\lfloor\frac{L-1}{K}\right\rfloor\right\rfloor\right\}\right\}
\le \nu \le w,\qquad w\ge T.
$$

In particular $L\ge 1+K\lceil 3(T-1)/2\rceil$ suffices for the conjectured bound, independently of $w$. Replacing $T$ by $w$ in this length condition gives $\nu=w$, and a decomposition into cycles each going exactly once around the order.

For example, for any fixed set of $k$ distinct positive jumps containing 1, the circulant on $n$ vertices using these jumps has packing number exactly the sum of the jumps for all sufficiently large $n$. Taking jumps $1,\ldots,k$ gives equality in the conjectured bound for arbitrarily large orders.

## Switching along a directed path

Cut a linear vertex order at each backward arc by replacing that arc by an input at its head and an output at its tail, carrying the same label. Write $w$ for the number of labels. The remaining arcs go strictly forward. At each vertex pair incoming ends, including inputs, bijectively with outgoing ends, including outputs. This is possible by balance. The pairing partitions the resulting network into $w$ paths from inputs to outputs, allowing a path to use just one vertex. Each local pair belongs to a distinct path because the order strictly increases between vertices. Following each output back to its identically labelled input gives closed trails, one per cycle of the permutation from input labels to output labels. Each trail contains at least one directed cycle, and different trails are arc-disjoint.

**Theorem 2.** Suppose that in the forward network there is a directed path $P$ starting at a vertex of outdegree $d\ge1$ in the original graph. Suppose also that after its first vertex, $P$ contains $b$ disjoint successive segments, each meeting every possible input-to-output path in at least one vertex. Then

$$
\max\{d,\min\{w,1+\lfloor 2b/3\rfloor\}\}\le\nu\le w.
$$

The segments need only occur in order and may have gaps between them.

**Proof.** Every cycle uses a backward arc, giving the upper bound. To prove the lower bound, initially prescribe local pairs so that one of the paths follows $P$ throughout. Pair other ends arbitrarily. At the first vertex of $P$, adjust the pairing to ensure that the $d$ paths through it belong to $d$ different closed trails. Indeed, temporarily remove all pairs there. Each trail passing through this vertex breaks into pieces running from a departing end to a returning end. Close each such piece separately. Every pair elsewhere stays unchanged, so a path still follows $P$. This gives an input-to-output permutation $\pi$ with at least $d$ cycles.

Keep these paths as fixed routes, indexing them by their input labels. Let $a$ be the route containing $P$. In each designated segment, route $a$ meets every other route. At such a meeting we may interchange the two outgoing ends in the pairing. This transposes the labels currently on the two routes. We may therefore apply any prescribed sequence of at most $b$ transpositions of route positions of the form $(a\,j)$, in order, one in each successive segment. The routes themselves serve as fixed coordinates even when the moving labels change. If $\sigma$ is the resulting permutation of positions, the new input-to-output permutation is $\pi\sigma$.

Write $c$ for the initial number of permutation cycles and $t=\min\{w,1+\lfloor 2b/3\rfloor\}$. If $c\ge t$ we are done. Otherwise we want $r=t-c$ additional cycles.

While the cycle containing $a$ is nontrivial, right multiplication by $(a\,j)$ with $j$ the successor of $a$ splits off $j$ as a fixed point. Stop if the target is reached. If $a$ becomes fixed and further increases are needed, take any remaining nontrivial cycle of length $h$. Merge it with $a$ by one transposition and split off successors as before. For any $1\le q\le h-1$ we can thus gain $q$ cycles at a cost of $q+2$ transpositions, by splitting off $q+1$ successors. When $q=h-1$, this restores $a$ as a fixed point. Process whole cycles until the last one needed, where a partial gain is allowed. There is enough capacity because processing all cycles gives the identity.

The number of cycles processed by merging is at most both $r$ and $c-1$. The total cost is therefore at most

$$
r+2\min\{r,c-1\}\le \tfrac32(r+c-1)=\tfrac32(t-1)\le b.
$$

This proves the lower bound. $\square$

## Returning to the cyclic order

Choose the linear order starting at the first vertex of the specified path. The sum over arcs of the ordinary signed position differences vanishes by balance. Each backward arc contributes one extra full turn when using forward cyclic distances, so the number of backward arcs is exactly $w$. At the vertex in position $i$ for $1\le i\le k$, at most $i-1$ incoming arcs are forward. Summing the remaining indegrees gives at least $T$ backward arcs.

Every input occurs within the first $K$ positions and every output within the last $K$. A forward path from an input to an output must meet every consecutive block of $K$ vertices. Indeed, it can neither start after the block nor end before it, and jumping across the block would require a forward distance exceeding $K$. Use the $\lfloor(L-1)/K\rfloor$ complete blocks after the first vertex of the specified path in Theorem 2. The independent lower bound $k$ follows from the $k$ or more trails through the first vertex. Finally, if $w$ cycles are packed, each uses exactly one backward arc. The unused arcs are balanced and acyclic and therefore absent. This proves Theorem 1.

