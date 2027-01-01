# Rainbow matchings with arbitrary exceptional colours

In the bipartite Aharoni–Berger conjecture, each of $n$ colours gives a matching of size at least $n+1$. The goal is to select one edge of each colour with all selected edges pairwise disjoint. See [Correia, Pokrovskiy and Sudakov, Conjecture 1.2](https://arxiv.org/abs/2108.07734). We prove a restricted case at this size threshold.

**Theorem.** Let $0\le m\le n$ and $\lfloor (m+1)^2/4\rfloor\le n$. Suppose $n-m$ of the colours share a matching of $n+1$ endpoint pairs. The other $m$ colours may be arbitrary matchings of size at least $n+1$ in the same bipartite multigraph. Then there is a full rainbow matching.

The shared pairs may use different parallel edges in different colours. The exceptional matchings may involve entirely different vertex sets. Even the shared matching hypothesis can be weakened as below.

## A selection lemma

Let $P$ be any set of $N$ disjoint pairs across the bipartition. For a set of edges $R$, let $T(R)$ consist of the pairs in $P$ meeting at least one endpoint of an edge of $R$.

**Lemma.** Given $m$ matchings $F_i$, put $d_i=\max(0,N-|F_i|)$. Suppose that for every nonempty subset $I$ of the $m$ indices,

$$
(m-|I|)(|I|+1)+\sum_{i\in I} d_i < N.
$$

There is a rainbow matching $R$ representing all $m$ indices with $|T(R)|\le m+1$.

**Proof.** Among partial rainbow matchings $A$ with $|T(A)|\le |A|$, choose one of greatest size $q$. The empty matching is eligible. Write $I$ for the remaining indices and $r=m-q$. If $r=0$ we are done.

Write $U=P\setminus T(A)$ and $h=|U|$. Any edge of a remaining colour disjoint from $A$ has endpoints in two distinct pairs of $U$. Indeed, meeting at most one such pair would allow the edge to be added to $A$ while retaining its defining inequality.

Orient these available edges from left to right and identify each pair of $U$ with one vertex. Each remaining colour $i$ is now a partial injection $f_i$ on $U$. Its domain has size at least $N-d_i-2q$, since the $2q$ endpoints of $A$ each exclude at most one edge of $F_i$.

We have $h=N-q$. Indeed, the hypothesis gives $N>d_i+q(r+1)\ge d_i+2q$ for each $i\in I$, so an available edge exists. If $|T(A)|<q$, adding it would preserve the defining inequality even at a cost of two new pairs.

Order the $r$ remaining colours arbitrarily. Follow their partial injections in order from every starting vertex in $U$, dropping a start whenever the next map is undefined. After each step the surviving positions are distinct by injectivity. Hence at most $h-(N-d_i-2q)=q+d_i$ starts drop at step $i$. The final number of survivors is at least

$$
h-rq-\sum_{i\in I} d_i
= N-q(r+1)-\sum_{i\in I} d_i > 0.
$$

Take a surviving walk. Any repetition would yield a simple directed cycle by stopping at the first repetition and using the segment since the earlier visit. Its edges lift to disjoint edges of distinct remaining colours, because at each pair the incoming edge uses the right endpoint and the outgoing edge uses the left. A cycle of length $s$ therefore adds $s$ edges to $A$ at a cost of only $s$ new pairs, contradicting maximality.

Thus the walk is a simple path. Its edges lift in the same way to a matching disjoint from $A$. Together they represent all colours and meet at most $q+r+1=m+1$ pairs. $\square$

## Completion on the reference pairs

Take $N=n+1$. The exceptional colours have $d_i=0$, and $q(m-q+1)\le\lfloor (m+1)^2/4\rfloor$ for all integers $0\le q\le m$. The lemma supplies their representatives and leaves at least $n-m$ untouched pairs, which proves the theorem.

More generally, let $B$ denote the other $n-m$ colours. For every nonempty $S\subseteq B$ it suffices that the colours in $S$ collectively contain at least $|S|+m+1$ distinct pairs of $P$. After deleting all touched pairs there remain at least $|S|$ neighbours of $S$, so Hall's marriage theorem assigns distinct untouched pairs to all colours in $B$.

For instance, let $0\le a\le n-m$. Suppose each colour in $B$ misses at most $a$ pairs of $P$, and each pair occurs in at least $a$ colours of $B$. For $1\le |S|\le n-m-a$, even one member of $S$ contains at least $n+1-a\ge |S|+m+1$ pairs. For larger $S$, its complement has fewer than $a$ colours, so every pair occurs in $S$. This allows all the matchings to differ.

A sparse example requires just $m+2$ specified pairs per colour in $B$. Number the reference pairs from $1$ through $n+1$. Require colour $i$ to contain pairs $i,i+1,\ldots,i+m+1$ for $1\le i\le n-m$. For any $s$ of these colours in increasing order, the first contributes $m+2$ pairs and each later colour adds at least its rightmost pair. Thus they collectively contain at least $s+m+1$ pairs.

## Prescribed multiplicities

Consider a decomposition of $K_{N,N}$ into perfect matchings $M_1,\ldots,M_N$ and nonnegative integer quotas $a_i$ summing to $N-1$. Set $m=N-1-\max_i a_i$. If

$$
\left\lfloor (m+1)^2/4\right\rfloor < N,
$$

there is a matching containing exactly $a_i$ edges of $M_i$ for every $i$. Indeed, use $a_i$ separately labelled copies of each $M_i$ as colours. Copies of a matching with largest quota supply the shared pairs in the theorem with $n=N-1$. Projecting the selected edges back gives the prescribed counts, as the original perfect matchings are edge-disjoint.

This proves a case of the [multiplicity Ryser–Brualdi–Stein conjecture of Anastos, Fabian, Müyesser and Szabó](https://arxiv.org/abs/2212.03100) allowing an unbounded number of positive quotas. [Boyadzhiyska, Christoph and Szabó, Theorem 1.2](https://arxiv.org/abs/2504.15167) treat up to three positive quotas without the restriction on $m$.

## Sharpness of the one extra pair

Take a cycle of length $2N$ with alternating perfect matchings $P$ and $Q$, where $N\ge 2$. For $1\le m<N$, let the $m$ exceptional colours all equal $Q$. Any selection of $m$ distinct edges of $Q$ touches at least $m+1$ pairs of $P$, since after contracting $P$ the selected edges form a nonempty proper subset of the cycle, hence a forest. Consecutive edges attain equality. With $n=N$ colours split between positive numbers of copies of $P$ and $Q$, the same example precludes a full rainbow matching at class size $n$.

The general conjecture without any restriction on the colour family remains open in this argument.
