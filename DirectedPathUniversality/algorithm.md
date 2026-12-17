# A degree-sensitive algorithm for finding a path of length twice the minimum outdegree

**Theorem.** Given a nonempty oriented graph with $n$ vertices and $m$ arcs in adjacency-list form and minimum outdegree $d$, one can construct a simple directed path of length $2d$ in deterministic time $O(n+m+d^4)$ and working space $O(n+nd+d^2)$. Vertex indices and operations on them have unit cost. The cost includes reading the input under the promise of an oriented graph.

The combinatorial argument follows Jake Brukhman's [version 2, Lemmas 2–6](https://arxiv.org/pdf/2612.09406v2). The algorithm stores only one representative per discovered endpoint. Its main scheduling trick is to look for a failure of the cyclic order rule **before** attempting the two-start rotation search. One failure suffices for a strict improvement. A December 14 preprint by [Cheng and Folz, Theorem 1.2](https://arxiv.org/pdf/2612.21328) gives an additional arc outside a classified exceptional family. The algorithm here guarantees the original $2d$ bound. We use their stronger existence theorem separately below.

## Endpoint certificates

Write $d_S(h)$ for the number of outneighbors of $h$ in $S$. A configuration partitions $S$ into a directed path and directed cycles of orders greater than $a$, with $a\ge2$. In an oriented graph one can store at most $|S|$ configurations, preserving the start in the ordinary search, to find an end $h$ with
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

## Improving a configuration

Keep just the first $d$ outgoing arcs per vertex. Restrict to a sink strongly connected component. A singleton settles $d=0$. Call a configuration large if its order exceeds $2d$. Start with one vertex. While the support $X$ is too small, use the refined search with $a=2$. Its low end has an external neighbor. In the closure case cycles cover $X$. Some vertex has an external neighbor since the average internal outdegree is at most $(|X|-1)/2<d$. Open its cycle to end there. Either way append one new vertex.

A large configuration without cycles finishes by truncation. Otherwise let $a$ be its smallest cycle order, reserve all cycles of that order, name one $F$, and write $W$ for the remaining support. Call cycles of order greater than $a$ long. Set $b=2d-a$. Restart on any of the following improvements.

* A large configuration with only long cycles raises $a$ or finishes.
* More than $b$ vertices covered by long cycles in $W$ give the preceding improvement by adding $F$ opened as a path.
* For a configuration on $W$ with only long cycles, an end hitting outside $W$ enlarges the working support. Append a fresh vertex or absorb the reserved cycle containing the target, keeping the other reserved cycles.

Thus $(a,|W|)$ increases lexicographically at each restart unless finished. Perform these checks only on the witnesses below.

Trim the front of the path on $W$ until at most $b+1$ vertices remain together with its cycles. The second check leaves room for a vertex. Apply the endpoint estimate with one start to this remainder to get internal outdegree at most $(b+1+a-2)/2<d$. Reattach the prefix. The new end $h$ of the resulting path $P$ must hit the trimmed prefix by the third check. Return to its earliest hit on $P$, making a cycle $J$. Write $U=W\setminus V(P)$. Then $|U|\le b$, $|J|+|U|>b$ and $|J|\le a$ by the second check. If $U$ is empty, a shortest connector from $F$ to $J$ joins their openings into a path of order at least $a+|J|>2d$. Otherwise $a<|U|\le b$.

Open $F$ and greedily extend outside $W$ until stuck, obtaining $D$ with end $t$. A hit from $t$ into $P$ permits at least $|J|$ further vertices by following the suffix or rotating $J$. Together with the cycles on $U$ this improves. A return on $D$ closing a long cycle also improves by keeping that cycle, the cycles on $U$ and an opening of $J$. Thus both $t,h$ hit at most $a-2$ vertices of their own paths, missing the last two. Their targets $A,Y$ respectively in $U$ each number at least $k+2$, where $k=d-a>0$.

For $y\in Y$ open its cycle after $P$ at $y$. Its former predecessor $p_y$ now ends the path and cannot hit outside $W$. If it hits $P$, closing the resulting cycle covers, together with the other cycles, at most $b$ vertices. Hence only the final $b-|U|$ positions of $P$ are possible targets. So $p_y$ misses at most $b-d=k$ vertices in $U$.

An end shared by two configurations on $U$ with only long cycles starting respectively in $A,Y$ must have at least $d$ hits in $U$. Prepending $P$ to the second excludes hits outside $W$. Prepending $D$ to the first excludes hits into $P$ by the continuation through $J$ above. Thus a low shared end explicitly produces an improvement. For a shared start open its cycle there and use the endpoint estimate, since $|U|+a-2<2d$. We can therefore assume $A,Y$ disjoint.

Choose $x\in A$. For a candidate $y\in Y$ with $p_y\to x$, cut before $x,y$ on their cycles. Put the piece ending at $v=p_y$ first and join to the other piece, possible since $v$ hits both starts. Use the two-start search above. Its end has fewer than $d$ hits in $U$ since $|U|+a-1<2d$. If the first block is long, either close it or keep the full path, giving a low shared end. Otherwise the first block never changed, so the cuts were on one cycle and the block runs from $x$ through $p_y$. For any intervening $z\in Y$, a hit $p_z\to y$ would let us cut this block before $z$ and interchange its pieces using $v\to x$ and $p_z\to y$. Again the low end would be shared.

Discard $x$ and the last eligible $y$ in cyclic order from $x$, or any $y$ if none qualifies. For each surviving $z\in Y$, $p_z$ misses $x$ or misses the discarded $y$ by the preceding paragraph. Repeat $k+1$ times with remaining sets. A survivor exists and misses at least $k+1$ distinct vertices, impossible. Some improvement must therefore have occurred.

## One expensive search per obstruction

The preceding proof explains how to exploit an offending pair. Running the two-start procedure on every candidate would waste a quadratic factor. Here is the exact order of evaluation when $A,Y$ are disjoint. Keep only the remaining members in the two sets. For each of $k+1$ rounds choose an unused $x$ and list its eligible $y$, meaning $p_y\to x$.

1. If none exists, discard $x$ and any remaining $y$.
2. If any eligible $y$ lies off the cycle of $x$, select it as the obstruction. Otherwise take the last eligible $y$ in the order from $x$.
3. In the latter case inspect the segment from $x$ through $p_y$. If its order exceeds $a$ or some intervening remaining $z\in Y$ satisfies $p_z\to y$, select this pair as the obstruction. Otherwise discard $x,y$.

Every discard charges a distinct miss to every surviving predecessor. Consequently the process must select an obstruction before completing all the discards. Only now run the two-start procedure, once. For different cycles or a long segment the first block starts long and stays long. For an offending $z$ either that block becomes long or the original cut at $z$ remains available. In each case the low shared end forces a restart as proved above.

## Accounting and representation

If any path or cycle has order greater than $2d$, finish immediately, including during the greedy growth of $D$. After an increase in the shortest cycle order, keep the path and a shortest cycle, then add other cycles only until the order first exceeds $2d$. The result has order at most $4d$. No old minimum must be retained when the minimum rises. During a fixed minimum phase the reserved set only shrinks and the working set has order at most $2d$ before further search, since larger working sets give the first improvement immediately. Thus even transient supports are of order $O(d)$, except for a final connector which ends the whole algorithm.

Use linear-time strongly connected components on the retained graph. A shortest connector, when needed, takes one multi-source breadth-first search with parent pointers. Both global operations cost $O(n+nd)$. After initialization, the shortest cycle order and the working set size give $O(d^2)$ iterations. The initial growth takes at most $2d$ steps.

In each iteration index the local vertices by consecutive numbers using a reusable array of length $n$ with touched entries reset. Rebuild a local adjacency table by scanning retained outlists when the support is first fixed and once more after greedy growth of $D$. That growth itself needs only outlist scans and membership marks. An off-support target need not enter the table until used.

For each endpoint representative use position and component arrays. Testing a candidate takes constant time, copying a configuration costs $O(d)$ only when adding a fresh representative, and there are $O(d)$ representatives. The endpoint search takes $O(d^2)$ time and space. The predecessor checks take $O(d)$ per entrance. Each discard round scans the remaining candidates and at most one cycle in $O(d)$ time. The initial, return, shared-start and two-start searches together require only constantly many calls per iteration. All local work thus fits $O(d^2)$ time per iteration and storage is reused. This proves the theorem.

## A capacity consequence of the stronger existence theorem

Let a nonempty finite loopless digraph have positive integer visit budgets $b_v$. Write $s_v$ for the sum of the budgets of one-way outneighbors and $E$ for unordered reciprocal pairs. For an integer $k\ge1$ assume every subset $X$ satisfies
$$
\sum_{v\in X} b_v\max(0,k-s_v)
\le \sum_{\{u,v\}\in E,\ \{u,v\}\cap X\ne\varnothing} b_u b_v.
$$
Then a walk of length $2k$ respecting all budgets exists. Moreover a walk of length $2k+1$ exists **if and only if** the original weak components are not all complete in their underlying undirected graphs with exactly $2k+1$ vertices and unit budgets throughout.

**Proof.** Replace each vertex by independent clones in the number of its budget and expand every arc completely between clone sets. Match $\max(0,k-s_v)$ demand tokens per clone to distinct incident reciprocal edges. To verify Hall, take all tokens of the selected clones. With $x_v$ selected clones of type $v$, each reciprocal pair contributes $b_u x_v+b_v x_u-x_u x_v$ available edges. Slack is affine separately in each $x_v$, so it suffices to test corners of the box, precisely the displayed inequalities. Orient matched edges away from the demanding clone and orient all unused reciprocal pairs arbitrarily. This preserves every underlying adjacency and gives minimum outdegree at least $k$. Brukhman's theorem gives the first assertion by projecting a simple path.

No original vertex is isolated by the singleton inequalities. Thus each weak component expands into one connected underlying graph. Two clones of a vertex are nonadjacent. The only possible exceptional components in Cheng and Folz are therefore complete components with unit budgets and order $2k+1$. Conversely those components cannot fit more visits, proving the equivalence. This last step is existential. The time bound at the start concerns the original oriented input only.
