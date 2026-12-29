# Random singleton colors and small disparity components

This note gives a tail estimate for the refinement argument of Anastos, Kwan and Moore, [*Smoothed analysis for graph isomorphism*](https://arxiv.org/abs/2410.06095), Section 6. We use their disparity graph, their small witness sets for distance distinctions, and their adaptive exploration. Allowing polylogarithmic component size simplifies the distance argument and permits a failure bound strong enough for expected running time estimates.

Let $H$ be a fixed simple graph on at most $n$ vertices. To individualize a set means to give each of its vertices a distinct new color, retaining all previous distinctions. By stabilization we mean ordinary two-dimensional Weisfeiler–Leman refinement (2-WL) followed by taking the colors of the diagonal pairs as vertex colors.

**Theorem.** Fix $a>1$ and put

$$
M=\lceil(\log n)^a\rceil,\qquad B=16(2M+1)M.
$$

Take three random subsets of $V(H)$. All membership indicators, over vertices and rounds together, are independent with probabilities at least $0.9$. Start with uniform vertex colors. In each round individualize the next subset and stabilize. Write $P,Q,R$ for the successive vertex partitions. With probability at least $1-\exp(-\Omega(M))$, **every equitable refinement** of $R$, including $R$ itself, has all disparity components of order at most $10(B+M)$. The bound is uniform in $H$ and the membership probabilities.

## Disparity graphs and refinement

A partition $L$ is equitable if vertices in the same cell have equal numbers of neighbors in each cell. For each ordered pair of cells $Y,Z$ use the density of the adjacency matrix on $Y\times Z$, including the diagonal when $Y=Z$. The disparity graph $D_L$ is obtained by complementing exactly the blocks with density strictly greater than $1/2$. This convention retains ties and allows loops after complementation. Loops count once in a row sum and have no effect on components or distances. The original adjacency matrix is recovered from $D_L$ and the block choices.

If $L$ is equitable, every row in $D_L$ has at most $|Z|/2$ entries equal to one in each cell $Z$. Singleton cells are therefore isolated. Two rows from the same cell have the same Hamming distance in $H$ as in $D_L$, since exactly the same columns are complemented.

**Refinement lemma.** Suppose $L'$ is an equitable refinement of an equitable partition $L$. Every component of $D_{L'}$ meets at most two components of $D_L$. Every component of $D_L$ containing a singleton cell of $L'$ is a union of cells of $L'$.

Indeed, $L'$ is equitable on $D_L$. Join two distinct cells of $L'$ in a quotient graph when there is an edge between them in $D_L$. For any component $X$ of $D_L$, the proportion $|Y\cap X|/|Y|$ is constant over the cells $Y$ in each connected part of this quotient. For adjacent cells $Y,Z$, count edges between them both in $X$ and in the whole graph. Equitability gives

$$
|Y\cap X|d_{YZ}=|Z\cap X|d_{ZY},\qquad
|Y|d_{YZ}=|Z|d_{ZY},
$$

where $d_{YZ},d_{ZY}$ are the positive row sums to the other cell. The proportions agree, proving the assertion and the singleton conclusion.

Passing from $D_L$ to $D_{L'}$ retains or complements each finer block. A changed block has density at least $1/2$ in $D_L$, even when a previous complement is undone at a tie. Thus no new edge joins different connected parts of the quotient. In a part with a changed block $Y\times Z$, every old component meeting that part contains at least half of $Z$, since it meets $Y$ and each such row has at least $|Z|/2$ neighbors in $Z$. This also works for $Y=Z$. There are at most two such components. In a part without a changed block there is no merging. This proves the lemma.

## What stable pair colors retain

In 2-WL the initial pair color records equality, adjacency and the two vertex colors. The update retains the old color of $(u,v)$ and records the multiset of paired colors of $(u,w),(w,v)$ over all $w$. At stability, matrices constant on pair colors form an algebra containing the identity, the all-ones matrix and the adjacency matrix. Closure under ordinary matrix multiplication follows by counting the intermediate vertices for each pair of colors. The algebra is also closed under entrywise operations, including testing for a positive entry.

The diagonal colors give an equitable vertex partition. In detail, the diagonal projector of any union of diagonal cells lies in the algebra. Multiplying the adjacency matrix by such a projector and then by the all-ones matrix yields the row sums into that union on the diagonal. The same holds for every relation whose indicator lies in the algebra. Rectangles between unions of diagonal cells are available by multiplying the all-ones matrix on the left and right by the corresponding projectors.

In particular, after stabilizing from colors refining $L$, the algebra contains the adjacency matrix $D$ of $D_L$. The indicator of distance at most $r$ in $D_L$ is the entrywise positivity test on $(I+D)^r$. Consequently all these distance relations are biregular between any two final diagonal cells, and vertices in one cell have the same distance to each singleton. Distances between components are infinite.

**Restriction lemma.** Suppose $H$ is induced on a subset of a larger graph. Stabilize on the larger graph and suppose each vertex outside $H$ and each vertex of the three chosen subsets inside $H$ is a singleton in its final diagonal partition. Then that partition restricted to $H$ refines $R$.

To see this, the indicator of $V(H)$ on the diagonal is a sum of diagonal projectors. Restricting pair colors to $H$ retains stability, because counts of intermediate vertices inside $H$ are obtained by inserting this projector between the two relation matrices. A stable pair partition refining the initial pair colors refines every ensuing 2-WL update, by summing its intermediate counts. The restricted pair colors record the restricted diagonal colors of both endpoints, by the rectangle observation above. They therefore refine the initialization of round one, and hence its output. Inductively they refine the initialization and output of each subsequent round. This proves the restriction lemma. In the larger disparity graph the outside singletons are isolated, and all blocks on $H$ have the same densities as under the restricted partition.

## Round one bounds the disparity degree

For any two vertices with Hamming distance at least $M$ between their adjacency rows, the probability that no differing column is individualized in round one is at most $0.1^M$. An individualized differing column separates the two vertices by equitability. Except with probability $n^2 0.1^M$, two vertices of the same $P$-cell therefore have row distance less than $M$ in $D_P$.

Fix a row and compare it with a uniform row from its cell. At each one-entry of the fixed row, the other row has a zero with probability at least $1/2$ by symmetry and the half-density bound. Its expected distance is at least half the fixed row sum. Thus the maximum row sum of $D_P$ is at most $2M$.

## Round two bounds the intersection of a cell and a component

Condition on round one with this degree bound. Except with probability at most $n\,0.1^M$, each $D_P$ component of size at least $M$ receives a round-two singleton and hence is a union of $Q$-cells.

Suppose some $Q$-cell $C$ meets a $D_Q$ component in more than $B$ vertices. The refinement lemma implies that at least half of this intersection lies in one $D_P$ component. On the singleton event that old component contains all of $C$. Write $m=|C|>B$.

Choose the least radius $r$ for which some ball in $D_P$ contains at least $M$ vertices of $C$. Such a radius exists by connectivity and is positive for large $n$. A radius-$r$ ball is covered by the radius-$(r-1)$ balls about its center and its neighbors. The chosen ball therefore contains a number $q$ of vertices of $C$ satisfying

$$
M\le q\le (2M+1)M<m/16.
$$

Let $Y$ be the $Q$-cell of the center. The distance-at-most-$r$ relation from $Y$ to $C$ is biregular, so a uniform center in $Y$ covers each vertex of $C$ with probability $q/m$. This holds even if $Y=C$. Taking $\lceil m/q\rceil$ independent centers with replacement covers at least $(1-1/e)m$ vertices in expectation. Choose a realization covering at least that many and let $S$ be its set of centers. Then $|S|\le 2m/M$. After discarding the vertices covered by the first center, more than $m/2$ vertices see at least two different distances to $S$.

For any fixed $S$ the set of vertices seeing different distances to $S$ depends only on $D_P$ and $S$. If $S$ lies in one $Q$-cell, none of those vertices can have been individualized in round two. Thus a witness with at least $m/2$ such vertices has probability at most $0.1^{m/2}$ for each fixed $S$. A union bound over $m$ and the possible sets $S$ gives at most

$$
\sum_{B<m\le n}2n^{2m/M}\,0.1^{m/2}=\exp(-\Omega(B))
$$

as an upper bound when the sum is nonempty, since $M/\log n$ tends to infinity. This proves that every $Q$-cell meets each $D_Q$ component in at most $B$ vertices, apart from the stated failures.

## Round three bounds the components

Condition on the first two rounds with the preceding intersection bound. Fix a nonempty intersection $C\cap X$ of a $Q$-cell with a $D_Q$ component satisfying $|X|\ge M$. Put $s=B+M$. Expose membership in the third subset for the vertices of

$$
E=(C\cap X)\cup Z,
$$

where $Z$ is any fixed $M$-element subset of $X$. Except with probability at most $0.1^M$, at least one vertex in $X$ is selected.

Maintain the stable ordinary vertex color refinement of $Q$ after individualizing all selected vertices exposed so far. Ordinary refinement repeatedly splits cells according to neighbor counts in the current cells. Its stable partition is the coarsest equitable partition refining its input, since an equitable refinement respects each update. In particular the maintained partition only gets finer with additional exposures, and $R$ refines it throughout.

While some unexposed vertex would, if individualized and followed by ordinary refinement, increase the number of current cells meeting $E$, choose one such vertex using only the revealed information. Expose it, add it to $E$, and update the partition. The nonnegative deficit

$$
|E|-\#\{\text{current cells meeting }E\}
$$

starts at most $s$. Each selected vertex decreases the deficit by at least one, since old cells meeting $E$ split and the new vertex contributes its own singleton. Each unselected vertex increases it by at most one. If the process takes more than $4s$ steps, at most $5s/2$ of the first $4s$ queries were selected. At each query the conditional selection probability is at least $0.9$. Coupling with independent Bernoulli variables of parameter $0.9$, padding after stopping if necessary, and applying the binomial lower-tail bound gives probability $\exp(-\Omega(s))$. Thus the terminal $E$ has at most $5s$ vertices except on this event.

Write $L$ for the terminal partition and $W$ for the union of all $L$-cells wholly inside the terminal $E$. The selected vertex in $X$ ensures that $X$ is a union of $L$-cells by the refinement lemma. Because $L$ refines $Q$, the intersection $C\cap X$ is also a union of $L$-cells, so $C\cap X\subseteq W$.

There is no disparity edge in $D_L$ from $W$ to its complement. Otherwise some cell contained in $E$ would be joined to a cell having an unexposed vertex. By equitability every such unexposed vertex of the latter cell would have a positive number of neighbors in the former, at most half its size. Individualizing this vertex would split the former cell in ordinary refinement of $H$, because complementation preserves nonconstant adjacency on the block. This contradicts termination.

The zero cut in $D_L$ persists in every equitable refinement of $L$. Each original block across the cut is constant, so its finer blocks also have zero disparity. In particular every component of $D_R$ meeting $C\cap X$ lies in $W$ and has at most $5s$ vertices.

There are at most $n$ nonempty intersections to consider. The exposures above analyze each separately on the same random third subset, so a union bound suffices. Any component of $D_R$ avoiding every $D_Q$ component of size at least $M$ has size at most $2M$ by the refinement lemma. Consequently all components of $D_R$ have size at most $5s$, and a final application of the lemma bounds the components under every equitable refinement of $R$ by $10s$. The sum of the failure probabilities over the three rounds is $\exp(-\Omega(M))$, as claimed.
