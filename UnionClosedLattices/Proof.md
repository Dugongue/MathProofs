# Average rarity with one rooted set per element

We prove [Conjecture 6.1 of Hachimori and Kashiwabara](https://arxiv.org/abs/2511.19833) and characterize equality. The proof gives a stronger inequality for every upward subfamily, with a correction for avoiding an arbitrary set of vertices. It establishes Frankl's conjecture for the stated class. The unrestricted union-closed sets conjecture is left open.

## 1. Statements

A finite ground set $V$ has $n$ elements. A rooted set with root $v$ and stem $B\subseteq V\setminus\{v\}$ imposes the rule $B\subseteq X\Rightarrow v\in X$. A rooted-set representation describes a family as all solutions of its rules. We assume the empty set is a solution, so every stem is nonempty.

**Theorem 1.** Suppose an intersection-closed family on $V$ has such a representation with every vertex the root of at most one rule. Its mean set size is at most $n/2$. The same holds in every nonempty downward subfamily, using the same ground set. In particular, if $n>0$, some element occurs in at most half of its sets.

The relevant class has a useful directed graph description. Complement the sets in $V$. Give $v$ a directed edge to every vertex of its stem or a loop if it has no rule. The resulting graph $G$ has no sink. Call $X$ viable when every vertex in $X$ has an outgoing edge to a vertex in $X$. The family $\mathcal F(G)$ of viable sets, including $\varnothing$, is union-closed and is precisely the complemented family. The result of Hachimori and Kashiwabara for functional preorders corresponds to giving each vertex a single outgoing edge.

For a family $\mathcal A\subseteq2^V$ write
$$
S_n(\mathcal A)=\sum_{X\in\mathcal A}(2|X|-n),\qquad
\mathcal A(I)=\{X\in\mathcal A:X\cap I\ne\varnothing\}.
$$
An upward subfamily of $\mathcal F(G)$ is closed under taking viable supersets.

**Theorem 2.** For every finite directed graph without sinks and every upward subfamily $\mathcal A$ of $\mathcal F(G)$,
$$
S_n(\mathcal A)\ge0.
\tag{1}
$$
For any nonempty $I\subseteq V$,
$$
S_n(\mathcal A(I))\ \ge\ |\mathcal A\setminus\mathcal A(I)|.
\tag{2}
$$
Thus every such nonempty $\mathcal A$ on a nonempty ground set has an element in at least half its members. Complementation in (1) gives Theorem 1.

For the entire family $\mathcal F(G)$, equality in (1) holds precisely for products on disjoint blocks of the following two types.

* All initial segments of a linear order on the block, including the empty segment.
* Just the empty and the entire block.

A product takes one allowed choice per block independently and forms their union. The corresponding equality description for Theorem 1 is the same, reversing the linear orders under complementation.

## 2. Induction with an extra hitting condition

Write $\mathcal A=\mathcal F(G)\cap\mathcal U$ with $\mathcal U$ upward in the full Boolean lattice, using the upward closure of $\mathcal A$. We prove (1) and (2) simultaneously by induction on $n$, allowing empty subfamilies. At $n=0$ the first assertion is immediate and the second vacuous.

For (1) choose any vertex $v$. For (2) choose $v\in I$. We use two smaller graphs.

* After deleting $v$, let $W$ be the vertices from which a directed cycle is reachable without visiting $v$. They form an induced graph without sinks. Every viable set avoiding $v$ lies in $W$, since following edges forever inside that set must reach a cycle. Put $d=n-|W|\ge1$. Write $\mathcal P$ for the viable sets of this induced graph satisfying $\mathcal U$.
* On $V\setminus\{v\}$ delete edges to $v$ and give each former predecessor of $v$ a loop. Keep the other edges between remaining vertices. This graph too has no sinks. Write $\mathcal Q$ for its viable sets $Y$ satisfying $Y\cup\{v\}\in\mathcal U$. Thus every vertex of $Y$ already has a successor in $Y\cup\{v\}$. No requirement has yet been made on $v$ itself.

Both subfamilies are upward in their respective viable families. The main counting fact is
$$
|\mathcal Q|\ge d|\mathcal P|.
\tag{3}
$$
Indeed each vertex outside $W\cup\{v\}$ has a path to $v$, as following edges forever in the original graph cannot avoid $v$. A shortest such path stays outside $W$, or the vertex could reach a cycle avoiding $v$. Order the $d-1$ vertices by increasing distance to $v$. Each has an edge to $v$ or to an earlier vertex. For every $X\in\mathcal P$, adjoining any initial segment of this list produces a member of $\mathcal Q$ by upwardness. All these $d$ choices are distinct and intersection with $W$ recovers $X$.

For either assertion the sets being counted that contain $v$ are the same. On removing $v$ they form $\mathcal R=\mathcal Q$ if $v$ has a loop, and otherwise $\mathcal R=\mathcal Q(N^+(v))$ where the original out-neighborhood $N^+(v)$ is nonempty. Their contribution is
$$
S_{n-1}(\mathcal R)+|\mathcal R|\ \ge\ |\mathcal Q|.
\tag{4}
$$
Use (1) inductively in the loop case and (2) otherwise. In particular even when many of the extensions in (3) fail to give $v$ a successor, their full count is available in (4).

For (1) the sets avoiding $v$ form $\mathcal P$. For (2) they form $\mathcal P(I\cap W)$, possibly empty. Call the applicable subfamily $\mathcal B$. It is upward among viable sets on $W$, so (1) in the smaller graph gives
$$
S_n(\mathcal B)= S_{n-d}(\mathcal B)-d|\mathcal B|\ge -d|\mathcal B|.
$$
Adding (3)–(4) gives at least $d(|\mathcal P|-|\mathcal B|)$. This proves both claims since in (2) the difference counts exactly the members of $\mathcal A$ avoiding $I$. $\square$

The coefficient one on the right of (2) is sharp. Take a family of all initial segments of a linear order, and let $I$ consist of its last element.

## 3. Equality

Assume $S_n(\mathcal F(G))=0$. With no upward restriction (3) must be equality for every choice of $v$. Thus every member of $\mathcal Q$ is one of the initial-segment extensions used in its proof.

Take any edge $w\to v$ with $w$ having no loop. Then $\{w\}\in\mathcal Q$ by the added loop. If $w$ were in $W$, its intersection with $W$ would have to be in $\mathcal P$, which is impossible since $w$ has no loop in the original graph. Therefore every viable set containing $w$ also contains $v$.

Keep just one outgoing edge per vertex, choosing the loop whenever one is present. Every originally viable set remains viable by the preceding paragraph, and deleting edges creates no new viable sets. So equality in (3) holds also for this functional graph at every vertex.


No vertex of this functional graph can have two distinct predecessors other than itself. Both would lack loops and their two singleton sets would occur in $\mathcal Q$, each outside $W$ by the argument just given. Only one singleton on that list is an initial segment.

Each weak component of a finite functional graph consists of a directed cycle with trees feeding into the cycle, since iterating the successor reaches a unique cycle which is unchanged across an edge. A cycle of length at least two has no incoming branches by the predecessor bound. At a loop only a single directed path can feed in. These components give exactly the two block types asserted. Conversely each block has mean size half its cardinality, and means add under products. This proves the equality classification. $\square$

## 4. Local rules and weights

The result can apply even if many vertices have more than one rule. Let $\mathcal F$ be the complements of the solutions of any finite rooted-set system on $V$. Let $T\subseteq V$ be nonempty. For every $v\in T$ with rules, suppose the traces $B\cap T$ of its stems are **nonempty and nested** under inclusion. The rules outside $T$ are arbitrary.

Then for any nonnegative weight $a(X)$ on $\mathcal F$ that is nondecreasing under inclusion within each fiber of $X\mapsto X\setminus T$,
$$
\sum_{X\in\mathcal F} a(X)(2|X\cap T|-|T|)\ge0.
$$
In particular a coordinate in $T$ occurs in at least half the sets for uniform weights.

To prove this, fix $X\setminus T$. On the complemented side, a selected vertex must hit each of its stems with the selected set. A stem hit outside $T$ imposes no condition. For every selected vertex in $T$ only its smallest remaining trace needs to be hit, giving a directed graph without sinks by using loops when no rule remains. Every constraint imposed by a selected vertex outside $T$ is upward in the selected subset of $T$. Thus each positive superlevel set of the weight in the fiber is an upward family of viable sets. Apply (1) and sum over fibers and weight levels, writing each weight as the sum of the successive differences up to its level. $\square$
