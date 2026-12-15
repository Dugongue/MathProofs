# Sparse graphs, distance and matrix sensitivity

We use the [continuation bounds](Frontier.md) for deterministic cell-probe structures. Space is linear in $N$, and a word has $\Theta(\log N)$ bits. Replacing a word by a constant number of dictionary words costs only a constant factor by simulating its reads and writes. Initial objects and preprocessing may depend on $N$ but are fixed before the input. All claims concern online operations. A sensitivity query asks about a hypothetical edit without committing it. Its implementation may reorganize its storage.

## 1. A common graph for paths and matrices

**Theorem 9.** On a fixed ordered vertex set of size $\Theta(N)$ there are insertion-only directed acyclic graphs of total degree at most three, longest path $O(\log N)$ and at most one directed path between any ordered pair, for which reachability requires $\Omega(N\log\log\log N)$ probes on some $O(N)$ operations. Only designated source-to-sink pairs need be queried.

**Proof.** Write $p=2^{\lceil\log N\rceil}$. Split the $2\log p$ bits of a dictionary key into $(i,j)\in[p]^2$. Use one outward tree per source and one inward tree per sink. Each starts with its root as the sole available leaf. At each endpoint of a new pair, pop the oldest available leaf $u$. Give it children $v,w$, then give $w$ two children and enqueue those two. The leaf $v$ is reserved for this occurrence. Orient tree edges away from sources and toward sinks. Join the two reserved leaves by a directed path of length two through a fresh vertex, from the source side to the sink side.

An insertion adds nine vertices and ten arcs. Linked queues, a counter and root indices take $O(N)$ words and $O(1)$ extra probes per insertion. The available leaves are processed in breadth-first order on a binary tree with steps of length two. The $t$th popped leaf at a root has depth $2\lfloor\log t\rfloor$, since generation $j$ consists of positions $2^j$ through $2^{j+1}-1$. All degrees are at most three. Reserve the left vertices in chronological order, crossing vertices in a middle group and right vertices in reverse chronological order, respecting parent order within each event. This is a fixed topological order, including unused isolated slots.

Every source-to-sink path crosses once. Its two tree segments have odd lengths, hence the path has even length. It exists precisely for an inserted pair. Within a tree paths are unique. Between a left and a right tree there is at most one crossing because insertions are distinct. These facts also give uniqueness for arbitrary vertices, including crossing vertices. They hold during each insertion by taking subgraphs. Every path has length at most $4\lfloor\log N\rfloor+4$.

A lookup requires just one reachability test on fixed root indices. Thus a faster structure would contradict Theorem 3 after adding $O(N)$ probes for bookkeeping. $\square$

**Corollary 10.** Let $P$ be the adjacency matrix in that order and $B=I+P$. All entries are binary, with at most three nonzeros per row and per column. Over any field,

$$
B^{-1}=\sum_{j\ge0}(-P)^j,\qquad (B^{-1})_{s_i,t_j}=x_{ij},
$$

where $x_{ij}$ is the membership bit. The sum stops after $O(\log N)$ powers by the path bound. Unique paths and even parity give the stated entry. Thus inverse entries are hard even for unit upper triangular matrices of this sparsity.

Write $m$ for the order of $B$, $s=s_i$, $t=t_j$. For any fixed nonzero $\lambda$, the following queries each suffice, since any one recovers $x=x_{ij}$.

| Query | Answer |
|---|---|
| Determinant after adding $\lambda e_t e_s^{\mathsf T}$ | $1+\lambda x$ |
| Rank after adding $-e_t e_s^{\mathsf T}$ | $m-x$ |
| Rank after deleting row $t$ and column $s$ | $m-2+x$ |
| Number of perfect matchings in the support after adding edge $(t,s)$ | $1+x$ |
| Number of perfect matchings after deleting left $t$ and right $s$ | $x$ |

The first identity follows by factoring out $B$ and expanding a rank-one determinant. The second uses rank loss at most one. The deleted minor has determinant $\pm x$ by the cofactor formula and loses at most two ranks. For the support, matchings are permutations whose nontrivial cycles must use the unique backward edge. A cycle exists exactly for a path from $s$ to $t$ and then is unique. Matchings using the added edge correspond bijectively to matchings of the deleted graph. The base bipartite graph always has a unique perfect matching and maximum degree three, even the feedback insertion respects the degree bound since the sink row and source column previously held only their diagonal.

The amortized bound also holds for a global test with actual feedback insertion, test and removal, whenever the problem allows those edits. Only one feedback edge is needed at a time. In characteristic two the sign of the rank test is immaterial.

**Quantitative transfer.** With the same word size as the dictionary, if each sensitivity test uses at most $d$ probes, Lemma 4 forces $\Omega_d(N^{1+1/(2A_d)})$ summed changes on $O(N)$ elementary insertions, for fixed $d$. Indeed a dictionary lookup needs no auxiliary probes, the bookkeeping changes only $O(N)$ cells, and changes across a simulated insertion are at most the sum across its component updates. A constant word conversion replaces $d$ by the simulated deadline. This stronger statement uses a single sensitivity query, since a real edit and undo might be expensive.

## 2. Growing stretch

Call the distance estimate one-sided with stretch $\sigma$ if $d_G(u,v)\le\widehat d(u,v)\le\sigma d_G(u,v)$.

**Theorem 11.** Let $g=g(N)\ge4$ be integral with $g=o(\log N/\log\log N)$, and put $J=\log N/((g-1)\log\log N)$. On some $O(N)$ operations an incremental distance oracle uses

$$
\Omega(N\log\log J)
$$

probes in each of the following settings.

* Connected unweighted graphs with stretch strictly below $g-1$.
* Connected graphs of maximum degree three with positive integer weights $O(g\log N)$ and stretch at most $g-2$.

In both cases the graph has $\Theta(N)$ vertices and $O(N)$ edges at all times. For fixed stretch this gives $\Omega(N\log\log\log N)$. For every stretch $o(\log N/\log\log N)$ it excludes constant amortized time.

**Proof.** First build a fixed host on $N$ vertices. Put $z=N^{1/(g-1)}$ and select each edge independently with probability $z/N$. The expected number of edges is at least $Nz/3$ for large $N$. The expected number of simple cycles shorter than $g$ is at most

$$
\sum_{\ell=3}^{g-1}\frac{z^\ell}{2\ell}
\le \frac{z^{g-1}}{6(1-1/z)}\le N/3
$$

eventually. Some instance therefore has at least $Nz/6$ edges after removing one edge from each short cycle, since $z\to\infty$. Reserve a spanning forest and connect the components with bridges. The resulting fixed tree leaves at least $Nz/6-N$ candidate edges in a host of girth at least $g$.

Choose $w=\lfloor\log(Nz)\rfloor-4$ and assign distinct candidate edges to all $2^w$ keys. This fixed assignment is available by free computation. The associated headroom is $\Phi=\Theta(J)$ because $w-\log N=\log z+O(1)$ and $\log w=\Theta(\log\log N)$. Start with the reserved tree and insert only requested edges. Present pairs have distance one. An absent candidate pair has distance at least $g-1$, for otherwise adding its host edge closes a short cycle. Thus a query decodes membership. Theorem 3 proves the first claim. This is the girth argument used in [Thorup and Zwick, Approximate Distance Oracles](https://www.cs.jhu.edu/~baruch/teaching/600.427/Papers/oracle-STOC-try.pdf), here applied to the sparse evolving subgraph.

For the degree bound repeat the host construction with girth $2g$ in place of $g$, including the corresponding choice of $z,w$. The headroom remains $\Theta(J)$. Omit the reserved host tree and use an undirected queue tree per host vertex as in Theorem 9. Each activated edge joins two reserved leaves by a single edge of weight $K$ to be specified. Each tree edge has weight one.

Reserve all prospective vertices in advance. Split each into two halves joined by a unit edge. Give the first half its parent incidence and a permanent edge of weight $2gK$ to a dedicated vertex on a fixed unit-weight backbone path. Give the second half both child incidences, using one child slot at a reserved leaf for its crossing. Every degree is at most three and every slot stays connected, even during partial insertions. Query the first halves of roots.

A descent of $l$ tree edges takes at most $2l$ units, plus one at the reserved leaf to reach its crossing slot. Put $E=8\lfloor\log N\rfloor+6$ and $K=E+1$. A present pair has distance at most $K+E$. A path using the backbone costs at least $2gK$. Every other path projects to a walk in the activated host, so an absent pair needs at least $2g-1$ crossings. Since $(g-2)(K+E)<(2g-1)K$, the separation holds with maximum weight $2gK=O(g\log N)$. There are only constantly many added edges per operation. The same dictionary reduction finishes the proof. $\square$

For the two-sided convention $d_G/\sigma\le\widehat d\le\sigma d_G$, the same tests work if $\sigma^2$ obeys the respective one-sided constraint. No unweighted bounded-degree conclusion is needed for the weighted construction.
