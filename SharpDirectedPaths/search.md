# Finding a sharp path without exhaustive search

Results 16 and 17 extract an algorithm from Jake Brukhman's [version 2, Lemmas 2–6](https://arxiv.org/pdf/2612.09406v2). The switches, estimates and entrance argument are his. We explain why one witness per endpoint suffices and replace the extremal choices by improving moves. Length counts arcs, order counts vertices.

## 16. Linear certificates for the endpoint search

A configuration partitions $S$ into a directed path and directed cycles of orders greater than $a$, with $a\ge2$. In an oriented graph one can store at most $|S|$ configurations, preserving the start, to find an end $h$ with
$$
2d_S(h)\le |S|+a-2.
$$
Alternatively one can either close a path into a cycle or save one on the right. In the two-start variant below the right side increases by one.

**Proof.** A switch from the end to a noninitial target replaces its predecessor, making the displaced predecessor the new end. A cycle opens and appends to the path. A path suffix detaches as a cycle only if its order exceeds $a$.

For the variant write the path as $KH$ with two protected starts and $v$ last in $K$ hitting both starts. Never target either start. If a detachable suffix includes $v$, write $K=LM$ with the target first in $M$. Replace the blocks by $(HM)L$, using the switching arc followed later by the arc from $v$ to the first vertex of $L$. The new first block has order greater than $a$. Other switches leave the first block untouched. Outside the starts only the target changes predecessor.

Queue the initial end with its witness. Let $R$ be the stored ends and $Q$ the targets already used. Scan each queued witness once, switching independently to each legal target outside $Q$ and storing the result. **Every such target gives a fresh end.** Until first targeted its predecessor is identical in all stored witnesses, so cannot be a stored end. The predecessors of $Q$ in each witness belong to $R$ by construction. Since $|Q|=|R|-1$ they exhaust the other ends. Skipped targets remain in $Q$, so no rescan is needed.

Take $B$ to be $Q$ plus the protected starts. For the one-start refinement return a closure if possible among the witnesses, otherwise omit the start. Minimize $d_B(h)$ over stored ends. With $i=|B\cap R|$, averaging inside the oriented intersection gives $2d_B(h)\le2|B|-i$, strictly if $i>0$. For $i=0$ equality requires hitting all of $B$.

The hits $Z$ in $S\setminus B$ lie in the last $a$ positions by the scan. Mark them and the successor of each hit in $R$. These successors belong to $Q$ by the predecessor identity. The $M=|Z|+|Z\cap R|$ distinct marks exclude the end, so $M\le a-1$. At equality the penultimate vertex is marked, necessarily as a successor since reverse arcs are forbidden. It belongs to $B$ and is missed, making the previous inequality strict. Hence
$$
2d_S(h)=2d_B(h)+M+|Z\setminus R|
\le 2|B|-i+a-2+|S\setminus(R\cup B)|
=|S|+a-2+|B|-|R|.
$$
This gives all three estimates.

## 17. Polynomial search at the sharp threshold

On a nonempty oriented graph of order $n$ and minimum outdegree at least $d$, a path of length $2d$ can be found deterministically in $O(n^6)$ operations on vertex indices and adjacency entries with $O(n^2)$ space.

**Proof.** Restrict to a sink strongly connected component. A singleton settles $d=0$. Call a configuration large if its order exceeds $2d$. Start with one vertex. While the support $X$ is too small, use the refined search with $a=2$. Its low end has an external neighbor. In the closure case cycles cover $X$. Some vertex has an external neighbor since the average internal outdegree is at most $(|X|-1)/2<d$. Open its cycle to end there. Either way append one new vertex.

A large configuration without cycles finishes by truncation. Otherwise let $a$ be its smallest cycle order, reserve all cycles of that order, name one $F$, and write $W$ for the remaining support. Call cycles of order greater than $a$ long. Set $b=2d-a$. Restart on any of the following improvements.

* A large configuration with only long cycles raises $a$ or finishes.
* More than $b$ vertices covered by long cycles in $W$ give the preceding improvement by adding $F$ opened as a path.
* For a configuration on $W$ with only long cycles, an end hitting outside $W$ enlarges the working support. Append a fresh vertex or absorb the reserved cycle containing the target, keeping the other reserved cycles.

Thus $(a,|W|)$ increases lexicographically at each restart unless finished. Perform these checks only on the witnesses below.

Trim the front of the path on $W$ until at most $b+1$ vertices remain together with its cycles. The second check leaves room for a vertex. Apply 16 with one start to this remainder to get internal outdegree at most $(b+1+a-2)/2<d$. Reattach the prefix. The new end $h$ of the resulting path $P$ must hit the trimmed prefix by the third check. Return to its earliest hit on $P$, making a cycle $J$. Write $U=W\setminus V(P)$. Then $|U|\le b$, $|J|+|U|>b$ and $|J|\le a$ by the second check. If $U$ is empty, a shortest connector from $F$ to $J$ joins their openings into a path of order at least $a+|J|>2d$. Otherwise $a<|U|\le b$.

Open $F$ and greedily extend outside $W$ until stuck, obtaining $D$ with end $t$. A hit from $t$ into $P$ permits at least $|J|$ further vertices by following the suffix or rotating $J$. Together with the cycles on $U$ this improves. A return on $D$ closing a long cycle also improves by keeping that cycle, the cycles on $U$ and an opening of $J$. Thus both $t,h$ hit at most $a-2$ vertices of their own paths, missing the last two. Their targets $A,Y$ respectively in $U$ each number at least $k+2$, where $k=d-a>0$.

For $y\in Y$ open its cycle after $P$ at $y$. Its former predecessor $p_y$ now ends the path and cannot hit outside $W$. If it hits $P$, closing the resulting cycle covers, together with the other cycles, at most $b$ vertices. Hence only the final $b-|U|$ positions of $P$ are possible targets. So $p_y$ misses at most $b-d=k$ vertices in $U$.

An end shared by two configurations on $U$ with only long cycles starting respectively in $A,Y$ must have at least $d$ hits in $U$. Prepending $P$ to the second excludes hits outside $W$. Prepending $D$ to the first excludes hits into $P$ by the continuation through $J$ above. Thus a low shared end explicitly produces an improvement. For a shared start open its cycle there and use 16, since $|U|+a-2<2d$. We can therefore assume $A,Y$ disjoint.

Choose $x\in A$. For each $y\in Y$ with $p_y\to x$, cut before $x,y$ on their cycles. Put the piece ending at $v=p_y$ first and join to the other piece, possible since $v$ hits both starts. Use the two-start search of 16. Its end has fewer than $d$ hits in $U$ since $|U|+a-1<2d$. If the first block is long, either close it or keep the full path, giving a low shared end. Otherwise the first block never changed, so the cuts were on one cycle and the block runs from $x$ through $p_y$. For any intervening $z\in Y$, a hit $p_z\to y$ would let us cut this block before $z$ and interchange its pieces using $v\to x$ and $p_z\to y$. Again the low end would be shared.

Discard $x$ and the last eligible $y$ in cyclic order from $x$, or any $y$ if none qualifies. For each surviving $z\in Y$, $p_z$ misses $x$ or misses the discarded $y$ by the preceding paragraph. Repeat $k+1$ times with remaining sets. A survivor exists and misses at least $k+1$ distinct vertices, impossible. Some improvement must therefore have occurred.

There are $O(n^2)$ restarts and at most $O(n^2)$ endpoint calls per round. In 16 store each witness as ordered arrays with positions and component indices. Scan targets in linear time per witness, copying only for fresh ends, giving quadratic time per call. Other checks fit the same budget by scans and breadth-first search. Reuse storage after each call. Fixed tie breaking makes the procedure deterministic.

## 18. Optimal orientation certificates with visit capacities

Let a nonempty finite loopless digraph have positive integral vertex budgets $b_v$. Write $s_v$ for the sum of budgets of its one-way outneighbors. Write $E$ for the unordered reciprocal pairs. For an integer $k\ge0$ suppose every vertex subset $X$ satisfies
$$
\sum_{v\in X} b_v\max(0,k-s_v)
\le \sum_{\{u,v\}\in E,\ \{u,v\}\cap X\ne\varnothing} b_u b_v.
$$
Then a walk of length $2k$ uses each vertex at most its budget, counting both endpoints. The test is exact for achieving minimum outdegree $k$ by resolving reciprocal pairs after cloning.

**Proof.** Replace each vertex by $b_v$ independent copies and expand every arc completely. Each clone needs $\max(0,k-s_v)$ additional outgoing edges. Match that many demand tokens per clone to distinct incident reciprocal edges, orienting the edge away from its matched owner. Hall's condition is necessary and sufficient, since unmatched edges may be oriented arbitrarily. For any chosen clones one need only test all their tokens. If $x_v$ clones of each type are chosen, each reciprocal pair contributes $b_u x_v+b_v x_u-x_u x_v$ incident edges. The slack is affine in each coordinate separately, so its minimum on the box occurs at a corner by moving one coordinate at a time. Those corners are exactly the stated inequalities. Apply 17 and project the path. This is constructive in the expanded size. The test need not be necessary for a walk itself.

## 19. Exact packing from a shattered set

In a tournament suppose every subset of a fixed $k$-set $S$, $k\ge2$, occurs as the outneighbors in $S$ of some outside vertex. Fix **any** cyclic ordering of $S$. There are at least $\lfloor(2^k-2)/k\rfloor$ directed cycles alternating between $S$ in that order and outside vertices, with no outside vertex reused. This is best possible. Cutting each cycle yields paths of length $2k-1$ through the prescribed order.

**Proof.** Keep one witness per binary string of length $k$. A witness bridges position $i$ to its cyclic successor precisely at a transition from zero to one. The two constant strings cannot help. Each other string divides a unit equally among its eligible positions. By cyclic symmetry every position receives $(2^k-2)/k$. For any set of positions the total received is at most the number of neighboring strings. Hall's theorem therefore matches the stated number of copies of each position to distinct witnesses. Group the copies by round to obtain the cycles. For sharpness use exactly one vertex per string outside $S$, orient its edges to $S$ as specified and complete the remaining pairs arbitrarily. Each cycle spends $k$ nonconstant strings.

## 20. A sharp entropy threshold for disjoint paths in matrix supports

Let $P$ be row stochastic with oriented support, for example a doubly stochastic scaling on an oriented mask. Suppose every row has Shannon entropy at least $h$ in natural units. Put $d=\lceil\exp(h)\rceil$. Even after removing any arcs with at most $r<d$ removals per row, the support contains pairwise arc-disjoint paths of lengths
$$
2(d-r),\ 2(d-r-1),\ \ldots,\ 2.
$$
The first guarantee is sharp even for doubly stochastic matrices with $r=0$. Moreover if positive row and column scalings of a nonnegative matrix have entries $P_{ij}=a_i M_{ij} b_j$, the first path can be chosen with a quantitative lower bound on its original edge product.

**Proof.** A row with $s$ positive entries has entropy at most $\log s$ by concavity of the logarithm applied to reciprocal probabilities. Hence each row has at least $d$ choices. Use 17 repeatedly, deleting the arcs of each path. This costs each row at most one further choice. The uniform walk on a regular tournament of order $2d+1$ attains the first bound at $h=\log d$.

For the product assertion let $\tau$ be the minimum across rows of the $d$-th largest probability before deletions. Keep only entries at least $\tau>0$ before applying the argument. On the first path $v_0,\ldots,v_L$, $L=2(d-r)$, telescoping yields
$$
\prod_{i=0}^{L-1} M_{v_i v_{i+1}}
\ge \tau^L\frac{b_{v_0}}{b_{v_L}}
\prod_{i=0}^{L-1}(a_{v_i}b_{v_i})^{-1}.
$$
Thus the estimate retains the endpoint dependence of the scaling. No convergence assumption about a scaling iteration is required.
