# Vanishing Vandermonde slices on highly extendible bipartite graphs

## Question and scope

[ProofAtlas problem 221](https://www.proofatlas.ai/open-problems/) asks for a deterministic polynomial-time decision algorithm for exact bipartite matching. A tempting strategy is to compress the independent edge variables in a determinant to a single parameter, retaining precisely which red counts occur. We exhibit a failure of this compression even on graphs with strong matching extension properties.

For a simple bipartite graph with both shores labelled from $0$ through $n-1$, write $\rho(i,j)=1$ on red edges and $0$ on blue edges. Set

$$
M_{ij}(z,\lambda)=
\begin{cases}
z^{\rho(i,j)}(\lambda+i)^j & ij\in E,\\
0 & ij\notin E,
\end{cases}
\qquad
P_k(\lambda)=[z^k]\det M(z,\lambda).
$$

This is the specialization in Yuefeng Du, [*Bipartite Exact Matching in P*, v3](https://arxiv.org/pdf/2604.01571v3), Definitions 2.1–2.2. Theorem 1.2 there states affine-slice nonvanishing for bipartite braces, meaning that any nonempty exact-$k$ matching family gives $P_k\ne 0$. The [v4 withdrawal notice](https://arxiv.org/abs/2604.01571v4) of December 7, 2026 reports a proof flaw. We give an explicit counterexample to the statement in v3 and make no priority claim about detecting the flaw.

**Theorem.** For every $n\ge13$ and every $3\le k\le n-3$, there is such a labelled simple bipartite graph with at least one perfect matching with exactly $k$ red edges and

$$
P_k(\lambda)=0\qquad\text{in }\mathbb Z[\lambda].
$$

On each shore every nonempty vertex set $S$ satisfies

$$
|N(S)|\ge \min\{n,|S|+h\},\qquad
h\ge 2\max\{1,\lfloor n/16\rfloor\}.
$$

In particular the graphs are braces. Even prescribing any matching of at most $h$ edges leaves a perfect matching extension. For $n=13$ each example has exactly 48 perfect matchings of the indicated red count.

The result rules out deciding feasibility by this fixed nonvanishing test, even with arbitrary precision or all values of the parameter. The computational question itself remains unresolved here.

## Five switches

First suppose $k\le n/2$. Build five disjoint complete two-by-two blocks, numbered $0$ through $4$. The columns of block $b$ are $2b,2b+1$ in that order. Use the following ordered rows.

| Block | First row | Second row | Red edges within the block |
|---|---:|---:|---|
| 0 | 7 | 9 | First row to second column |
| 1 | 4 | 12 | First row to second column |
| 2 | 3 | 5 | First row to second column |
| 3 | 0 | 8 | First row to second column |
| 4 | 1 | 11 | Both off-diagonal edges |

All other internal edges are blue. The diagonal assignment has zero red edges. Swapping the columns increases the red count by one in each of the first four blocks and by two in the last. Each swap changes the permutation sign. Its unsigned weight ratio, after removing the red variable, is $(\lambda+i)/(\lambda+j)$ for ordered rows $i,j$, because the exponents differ by one.

Set $x=\lambda+6$. The first four ratios, in table order, are

$$
r_1=\frac{x+1}{x+3},\quad
r_2=\frac{x-2}{x+6},\quad
r_3=\frac{x-3}{x-1},\quad
r_4=\frac{x-6}{x+2}.
$$

The last ratio is $q=(x-5)/(x+5)$. If $e_j$ denotes the elementary symmetric polynomial of degree $j$ in the four $r_i$, the signed coefficient at red count three relative to the diagonal term is

$$
[z^3] (1-qz^2)\prod_{i=1}^4(1-r_i z)=q e_1-e_3.
$$

This expression vanishes. Indeed, multiplying by $D=(x+3)(x+6)(x-1)(x+2)$ and expanding gives

$$
D e_1=4x(x+5)(x^2-8),\qquad
D e_3=4x(x-5)(x^2-8).
$$

These are polynomial identities. Computing ratios in $\mathbb Q(x)$ is legitimate because the diagonal term is a nonzero polynomial. Restoring that term gives zero in the polynomial ring, including at the exceptional parameter values where a ratio has a pole. The unsigned number of assignments at red count three is $\binom43+\binom41=8$.

## Enforcing the brace condition

There remain $n-10$ unused rows and the same number of unused columns. Make one complete square block of size $s=\max(2,k-3)$, increasing $s$ by one if otherwise exactly one unused row would remain. This is possible since $n\ge13$ and $k\le n/2$. Call this block special. Color all its internal edges from $k-3$ of its rows red and all its other internal edges blue. Every internal perfect matching contributes exactly $k-3$ red edges. Pair the remaining rows and columns into complete all-blue two-by-two blocks, using one triple in place of a final pair and singleton if necessary. Choose the unused row labels in increasing order and similarly for columns.

Order all $m$ blocks cyclically, beginning with the five switches followed by the special block. Put

$$
L=\left\lfloor\frac{m-1}{4}\right\rfloor.
$$

From every block add all edges from its rows to the columns of each of the next $L$ blocks. Color these edges red. There are no other edges. Here $m\ge6$, so $L\ge1$.

**No added edge occurs in an exact-$k$ perfect matching.** Given any perfect matching, draw a directed arc for each edge between distinct blocks, from its row block to its column block. At each block indegree equals outdegree because the block is square. A nonempty collection therefore contains a simple directed cycle. Every arc advances by between $1$ and $L$ positions, and the total advance around a cycle is a positive multiple of $m$. Since $4L<m$, any such cycle has at least five arcs. At most one arc of a simple cycle leaves the special block. The $k-3$ designated rows of that block always use red edges, including when they leave the block. The cycle supplies at least four additional red edges from other blocks, giving at least $k+1$ overall.

The exact family thus consists of the eight assignments above times all internal perfect matchings of the remaining blocks. For each fixed assignment outside the switches its contribution vanishes by the five-switch identity. Permuting rows into block order only changes the overall sign. The total number of exact matchings is $8\prod_{b\ge5} s_b!$, where $s_b$ is the size of block $b$. At $n=13$ there is just one remaining block of size three.

**Expansion.** For nonempty $S$ of rows, take the set $B$ of blocks it meets. Its neighborhood consists of all columns in the blocks in $B+\{0,\ldots,L\}$ modulo $m$. Each step of adjoining cyclic successors adds at least one block until all blocks have been reached. Unless the neighborhood is already full after $L$ steps, it contains at least $L$ extra blocks, each of size at least two. This gives the asserted inequality with $h=2L$. The same argument with predecessors works for columns. Indeed, with $s_0'=\max(2,k-3)\le n/2-3$,

$$
m=6+\left\lfloor\frac{n-10-s_0'}{2}\right\rfloor
\ge \lfloor n/4\rfloor+2,
$$

so $L\ge\lfloor n/16\rfloor$. The graph is connected by construction. After prescribing any matching of size $a\le h$, remove its endpoints. Every nonempty remaining row set $S$ has lost at most $a$ neighbors, so it has at least $|S|$ remaining neighbors since $|S|\le n-a$. Hall's theorem gives the extension. In particular the connected bipartite graph is 2-extendible, the usual brace condition in this size range.

Finally, for $k>n/2$ construct the example at $n-k$ and interchange the two colors. A matching with $t$ red edges now has $n-t$, with exactly the same signed weight apart from the red variable. This proves the theorem.

## What the specialization loses

With independent edge variables the monomials of distinct perfect matchings are distinct. Here eight distinct local choices collapse to an exact rational identity. Adding the cyclic edges allows strong extension in the whole graph while preserving that cancellation at the selected red count. The same obstruction survives every common affine change of row nodes to $a+bi$ with $b\ne0$, since the common factor is $b^{\binom n2}$ and the old parameter is $a/b$.

A different labelling can recover information. For instance exchanging the two row labels of the fifth switch replaces $q$ by $1/q$ while leaving the first four ratios fixed. The new normalized coefficient is $(1/q-q)e_1\ne0$. The remaining complete blocks have nonzero weighted determinants after removal of their fixed red powers, by the Vandermonde formula for consecutive column exponents. Thus a polynomial-size family of suitable relabellings or a different deterministic specialization remains a possible approach.

## Reproducible check

Run `python Check.py` with Python 3.10 or later. For $n=13$ and all eight target values the script constructs the entire graph, checks every nonempty row subset, enumerates all exact perfect matchings without discarding edges by block membership, and evaluates their signed sum at the 79 integers from 0 through 78. The degree is at most $\sum_{j=0}^{12}j=78$, so these exact integer checks certify the small instances independently of the rational identity.
