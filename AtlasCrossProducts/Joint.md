# Four conclusions for one family of trees

Start with **any** rooted tree $K$ on $k\ge2$ vertices. We construct trees that retain $K$ as their entire subtree of nonleaves. The same output tree has a graceful labeling, can be reconstructed from its chromatic symmetric function or from its edge deck, and under an order condition gives an evasive property on graphs of its own order.

The last statement concerns detecting a **spanning copy** of the output tree. The pattern grows along with the host. These are sufficient theorems. They do not prove any of the four conjectures for all inputs.

## Prescribing the leaves

Let $o$ be the root. At each $v\ne o$ prescribe $\ell_v$ new leaves. Write $c_v$ for the number of children of $v$ in $K$. Require

$$
\ell_v\ge c_v,\qquad N=k-1+\sum_{v\ne o}\ell_v,\qquad
H=2\max(N+1,2k^2+1).
$$

Choose any integer $n$ with $n-1\ge H+2k(k-1)$. Add $n-1-N$ new leaves at $o$ to obtain $T$ of order $n$.

1. **Gracefulness.** There is a bijection from $V(T)$ to $0,\ldots,n-1$ giving all differences $1,\ldots,n-1$ once, with $o$ at zero.
2. **Two reconstruction results.** If the $\ell_v$ are positive and pairwise distinct then the ordinary chromatic symmetric function determines $T$ among trees and the ordinary edge deck determines it among simple graphs.
3. **Evasiveness.** If some prime power $b\mid n$ satisfies $b>N+1$, testing whether a labeled graph on $n$ vertices contains a spanning copy of $T$ requires every edge query in the deterministic worst case.

All hypotheses can hold simultaneously. Order the nonroot vertices by nondecreasing $c_v$. At position $i$ starting at one take $\ell_v=c_v+i$. These counts are positive and strictly increasing. Then $N\le 2k-3+k(k-1)/2$. Choose a power of two $b>N+1$ and take any sufficiently large multiple for $n$. In particular one can take the least such power and round the lower bound for $n$ up to a multiple of $b$, giving order $O(k^2)$. Every larger multiple works too.

## Pairing labels with differences

The proof uses the elementary exchange that two children labeled $y,p-y$ below a parent labeled $p$ contribute exactly those two differences. A child at $p/2$ contributes its own label. The main issue is preventing exchanges at different vertices from using the same label.

Order the nonroot vertices of $K$ with parents before children, independently of the order used to choose leaf counts. Give vertex $i$ one of the $k$ labels

$$
H+2((k-1-i)k+j),\qquad 1\le j\le k.
$$

The bands are disjoint, strictly decreasing, and fit under $n$. More precisely the greatest label is $H+2k(k-1)\le n-1$. If the parent is a nonroot vertex, avoid all differences previously used on edges between nonroot vertices of $K$. Each forbidden difference excludes at most one candidate since the parent label is larger. There are fewer than $k$ such differences. The root itself has label zero.

Every edge between nonroot core vertices now has a distinct positive difference smaller than $2k(k-1)$. At its parent use one of the prescribed leaves for the label equal to that difference. This pairs the core child with its companion. These low labels are all below $H/2$. At each nonroot vertex with an odd number of leaves still unassigned give one leaf half its parent's label. These halves are integers, all distinct, greater than $H/2$ and less than $H$, so they meet neither previous range.

Fill the remaining leaves in pairs. For a parent labeled $p$ there are $p-1$ candidate integers $y$ strictly between zero and $p$. Each used positive label excludes at most two candidates, and equality of the two proposed labels excludes at most one. At most $N-2$ positive labels have been used whenever a pair remains. Since $p>H\ge 2N+2$, a valid pair always exists. All new labels are below $p$.

Assign all unused labels to the leaves at zero. Every root edge contributes its child label. At other vertices the exchanges and single halves give exactly the child labels as a multiset. Every positive label is a child label exactly once, proving the first conclusion.

This complements [work on arbitrary distributions of new leaves](https://arxiv.org/abs/2612.24069). The construction here uses the local lower bounds and a surplus at a designated vertex. In particular it specifies the zero vertex and gives a direct choice at every step.

## Recovering the core twice

Assume the positive distinct counts. The number of root leaves is greater than $N$, hence differs from all other counts. Each core vertex has degree at least two in $T$. Removing all leaves recovers precisely $K$.

Use the [forest polynomial](Branches.md) $U_T$, whose monomials record the component orders for every subset of the edges. It is determined by the chromatic symmetric function by power-sum inclusion-exclusion. The two-component terms give the number $k-1$ of edges separating two nonsingleton sides. In any tree on at least three vertices those are exactly the edges between nonleaves. In particular every rival has the same number of core vertices.

A forest component of order at least two contains a core vertex. For $k$ such components and no singletons all core edges must be cut and every leaf edge kept. This gives exactly one partition, the multiset of the $k$ distinct numbers one plus each leaf count. These numbers identify the sites in both trees. For $k-1$ nonsingleton components and no singletons exactly one core edge is kept and all leaf edges are kept. Each partition replaces two site orders by their sum. Subtracting multiplicities from the original partition identifies the two removed orders even if the sum equals a third order. This recovers adjacency and proves chromatic reconstruction.

Every edge-deleted card of $T$ is a forest. A rival graph with this deck must be a forest as well, unless all edges constitute one cycle. In that exceptional case every card has maximum degree at most two, whereas deleting a leaf at the root of $T$ leaves degree greater than two. Since the deck gives $n$ and $n-1$ edges, the rival is a tree. For each $j<n-1$, sum the forest monomials for $j$-edge subsets over all cards and divide by $n-1-j$. Each subset survives exactly this many deletions. Add the full-tree term $x_n$. Thus the deck supplies $U_T$ and the same reconstruction works.

## When a large degree forces all queries

We prove a more general statement. Let $n=rb$ where $b$ is a prime power at least two. Let an increasing graph property accept the graph consisting of a clique of size $b$ joined to an independent set of size $n-b$. Suppose it rejects every graph of maximum degree at most $n-b$. Then the property is evasive.

Partition the vertices into $r$ blocks identified with the finite field of size $b$, of characteristic $p$. Translate each block independently. The [translation argument](Queries.md) proves that a decision tree avoiding full depth would make the augmented homology of the rejected family of translation-orbit subsets zero over $\mathbb F_p$.

Act next by a permutation multiplying every field coordinate by a generator of the multiplicative group. This normalizes the translations. Within each block it permutes the nonzero differences up to sign transitively. Each cross-block biclique is already one translation orbit. Thus invariant faces are graphs described by one bit for the clique inside each block and one for each pair of blocks indicating all cross edges.

On the augmented chains graded by cardinality, the alternating trace of this permutation is the sum over invariant rejected graphs of $(-1)^q$ where $q$ counts selected bits. Indeed a fixed face with $a$ orbit symbols and $q$ permutation cycles on those symbols has orientation sign $(-1)^{a-q}$. Nonfixed faces contribute zero. In an acyclic complex the alternating trace must vanish by cancellation of the traces on successive boundary spaces.

A graph in this table is accepted exactly when some block has its clique bit and all its incident cross bits set. Such a block gives the required spanning subgraph. Otherwise every vertex either lacks its own clique edges or lacks an entire other block, so its degree is at most $n-b$. The signed sum on all bit assignments is zero. For the union of the $r$ acceptance events apply inclusion-exclusion. Every proper nonempty selection of blocks leaves an unselected clique bit free, giving zero. Selecting all blocks forces all bits, giving a single summand of sign $\pm1$. Hence the rejected sum is also $\pm1$, nonzero even modulo $p$. This proves the general claim.

For the prescribed tree all core vertices form a vertex cover of size $k\le b$. Placing them in the clique embeds the tree, since every other vertex is a leaf adjacent to the core. The root has degree at least $n-1-N>n-b$. The general claim therefore applies. This argument uses one common block size. It does not require $n$ itself to be a prime power.
