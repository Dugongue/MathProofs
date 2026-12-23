# A cubic order bound for strong decompositions of tournaments

Call a tournament $k$-arc-strong if every proper nonempty vertex set sends at least $k$ arcs to its complement. Bang-Jensen and Yeo conjectured that such a tournament contains $k$ arc-disjoint strongly connected spanning subdigraphs. The order $2k+1$ includes Kelly's conjecture. [Zhou, Bang-Jensen and Gao](https://arxiv.org/pdf/2612.07611v2) prove the result for each fixed $k$ and all sufficiently large orders, using a Ramsey argument.

**Theorem.** For $k\ge2$ the conclusion holds whenever
$$
n\ge 30000 k(100k^2+10k\log_2 n).
$$
In particular $n\ge 10^8 k^3$ suffices, since the displayed condition holds at that threshold by $\log_2(10^8 k^3)\le27+3k$ and $n/\log_2 n$ is increasing there. The unrestricted conjecture remains open here.

We keep a small set of vertices on which the packing problem reduces to bibranchings. The remaining vertices either contain their own strongly connected packing or admit an ordering with few backward arcs. In the latter case a single well-placed interval provides a different central vertex for each colour. Several paths of one colour can share an arc into that vertex.

## Inputs

We use three results with numbering from [Zhou, Bang-Jensen and Gao, version 2](https://arxiv.org/pdf/2612.07611v2).

* By their Lemma 3.3 for tournaments, in a $k$-arc-strong counterexample we can delete a vertex $v$ preserving $k$-arc-strength if both degrees of $v$ are at least $2k-1$, the remaining minimum semidegree is at least $k$, no vertex of outdegree at most $3k$ sends an arc to $v$, and no vertex of indegree at most $3k$ receives an arc from $v$.
* By the bibranching packing theorem in their Lemma 2.2, for a partition into nonempty sets $A,B$ of a $k$-arc-strong tournament there are $k$ arc-disjoint subdigraphs in each of which every vertex of $B$ reaches some vertex of $A$ and every vertex of $A$ is reached from some vertex of $B$. Indeed the required outgoing cuts of subsets of $B$ and incoming cuts of subsets of $A$ all have size at least $k$.
* By the Bang-Jensen–Yeo theorem quoted as Theorem 1.1 there, a $k$-arc-strong tournament with minimum semidegree at least $37k$ has the desired packing.

## A small reserve

Suppose $T$ is a counterexample. Set $d=3k+1$. We construct $R$ of size $r\le 100k^2+10k\log_2 n$ such that each vertex outside $R$ has at least $d$ neighbours of each direction in $R$. Each vertex inside $R$ has at least $d$ neighbours there in each direction unless **all** its neighbours in that direction already lie in $R$.

First take $d$ disjoint sets successively, each consisting of an out-dominating and an in-dominating set of the remaining tournament, taking their union before removing it. Each of the two sets needs at most $1+\log_2 n$ vertices by repeatedly choosing a vertex covering at least half of what remains, counting itself. Let $R_0$ be their union. Every vertex outside $R_0$ already has the required neighbours. Within $R_0$ at most $2d-1$ vertices have outdegree below $d$, by counting the arcs among them, and likewise for indegree. For each deficient direction of each such vertex add enough neighbours to reach $d$ or exhaust that direction. This gives the asserted properties with
$$
r\le 2d(1+\log_2 n)+4d^2\le 100k^2+10k\log_2 n.
$$

Write $W=V(T)\setminus R$. Delete its vertices successively. Whenever the current tournament is $k$-arc-strong it is still a counterexample, since a packing would extend to each deleted vertex by assigning it a distinct incoming and outgoing arc to the reserve in each colour. At each deletion the reserve properties ensure every hypothesis of the deletion lemma. In particular any vertex of current outdegree at most $3k$ has all its outgoing arcs inside the reserve, and similarly for indegree. Thus $T[R]$ is $k$-arc-strong.

For a partition $R=A\cup B$ into two nonempty parts take the bibranchings above, one per colour. It suffices in each colour to provide paths from every $a\in A$ to every $b\in B$, using arcs outside $T[R]$, disjoint across colours. This makes the reserve mutually reachable. Every vertex used internally on these paths then belongs to that same strong component. For each $w\in W$ and each colour not using it, attach it with one arc each way to $R$. 
## A strong part


Suppose a subtournament on $U\subseteq W$ is $37k$-arc-strong. Take its packing by the third input. A reserve vertex qualifies for $A$ if it has at least $k$ outneighbours in $U$, and for $B$ if it has at least $k$ inneighbours there. Every vertex qualifies for at least one part since $|U|\ge74k+1$. Assign each to a qualifying part. If both parts occur, for each colour send an arc from each member of $A$ to $U$ and from $U$ to each member of $B$, choosing distinct arcs across colours. The strong packing inside $U$ gives the required paths. Vertices outside $R\cup U$ attach freely in every colour.

If only $A$ occurs, choose $p\in U$ and use the enlarged reserve $R\cup\{p\}$ with $B=\{p\}$. This reserve is still $k$-arc-strong since $p$ has at least $k$ neighbours each way in $R$. The two packed tournaments share just one vertex, so their internal arcs are disjoint. To avoid using the arc from a vertex of $A$ to $p$ as an attachment, we need $k$ outneighbours other than $p$. We may assume each reserve vertex has fewer than $k$ inneighbours in $U$, since otherwise one can reassign it to $B$ and use the preceding case ($r\ge 2$). Hence these outneighbours exist. The paths now run through $U$ to $p$. If only $B$ occurs reverse the argument.

## An interval with few backward arcs

In the remaining case order $W$ with at most $37k|W|$ backward arcs. Indeed recursively split each nonsingleton subtournament at a cut with fewer than $37k$ arcs in one direction, placing that direction backward. There are $|W|-1$ splits and every pair is separated once.

In each of the bipartite graphs of arcs from $R$ to $W$ and from $W$ to $R$, split edges into two sets as evenly as possible at every vertex. To see this, add a dummy vertex on each side, join every odd-degree vertex to the opposite dummy and join the dummies if their degrees are odd. Alternate colours around Euler tours in the resulting even bipartite graph and discard added edges. Keep one set for routes and the other for final attachments. Every vertex in $W$ has at least $k$ attachment arcs each way.

Leave $2000r$ vertices at either end of the order and partition the middle into $m$ full consecutive blocks of size $M=2000k$, leaving any remainder at the end. Since $n\ge30000kr$, we have $m\ge 10r$ and $|W|\le 2mM$. The sum over blocks of the counts of incident backward arcs is at most $74k|W|\le148kmM$. Thus at least half the blocks have at most $300kM$ incident backward arcs.

For each block let $P,Q$ be all vertices of $W$ preceding and following it, respectively. A vertex $x\in R$ qualifies for $A$ if it has at least $400k$ outgoing route arcs to $P$, and for $B$ if it has at least $400k$ incoming route arcs from $Q$. For any fixed $x$ there are at most two blocks where it qualifies for neither. Indeed if three such blocks occur, the middle one lies in the prefix of the last and suffix of the first. Fewer than $400k$ route arcs each way go between $x$ and that middle block. Here we take the balanced divisions separately for each block and for each end piece (including the remainder), always using the same reserve. This preserves the attachment bound at each vertex of $W$, since it lies in just one piece. In the middle block there are then at least $M/2-1>800k$ route arcs in total at $x$, a contradiction.

Consequently some block with at most $300kM$ incident backward arcs has every reserve vertex qualified for at least one part. Each part has at least two qualifying vertices. Indeed each $w\in P$ receives at least $k$ route arcs from the reserve. With at most one qualifying reserve vertex we would have $k|P|\le |P|+400kr$, impossible since $|P|\ge2000r$ and $k\ge2$. The same count applies to $Q$. Assign vertices to qualifying parts, ensuring both parts occur.

Choose distinct vertices $h_1,\ldots,h_k$ in the block each incident with at most $350k$ backward arcs to or from outside the block. These exist since at most $300M/350$ vertices exceed the threshold. In colour $i$, for each $a\in A$ choose a path
$$
a\to u\to h_i,\qquad u\in P,
$$
using a route arc at $a$. At least $400k-350k$ choices are available before excluding earlier colours, which have used fewer than $k$ arcs from $a$. Likewise for each $b\in B$ choose a path
$$
h_i\to v\to b,\qquad v\in Q,
$$
using a fresh route arc at $b$. Reuse of an internal arc within one colour causes no problem. Across colours the internal arcs are distinct by the distinct central vertices and the disjointness of the three regions. This supplies all required paths. For every colour in which a vertex of $W$ was unused, attach it with one fresh attachment arc each way. The resulting packing contradicts the assumed counterexample, proving the theorem.
