# Tower heights for suspensions of triple systems

Write $r(F;q)$ for the smallest order forcing a monochromatic copy of the fixed uniform hypergraph $F$ under every colouring with $q$ colours. We address [Bradač, Fox and Sudakov, Problem 1.1](https://arxiv.org/pdf/2312.13965) for a class in each uniformity. Use their tower convention, so heights one, two and three mean polynomial, exponential and double exponential, allowing positive fixed powers of $q$ at the top.

Let $G$ be any triple system with at least two edges. Its **suspension** $S_k(G)$ adjoins $k-3$ new vertices to every triple, using the same new vertices throughout. A blow-up replaces vertices by nonempty independent classes and edges by all transversals of their classes. All sizes are fixed as $q$ increases.

**Theorem.** For every $k\ge3$, every blow-up of $S_k(G)$ has exactly the same multicolour Ramsey tower height as $G$. In particular the height is

* one if $G$ is tripartite,
* two if $G$ belongs to $\mathcal U$ but is not tripartite,
* three otherwise.

Here $\mathcal U$ is the family of Bradač, Fox and Sudakov, Definition 1.3. Equivalently, start with the triple systems admitting a set meeting each edge exactly once. Allow a triple system $H$ whenever there is a proper vertex set $B$ of size at least two with no edge meeting $B$ exactly twice, and both $H[B]$ and the quotient collapsing $B$ belong to the family. The quotient discards internal edges and replaces a member of $B$ in each crossing edge by one new vertex. This closure description follows by taking the union of their nested levels. It includes disjoint unions, by collapsing a component and allowing isolated vertices. Adding isolated vertices preserves membership directly by the same construction.

The main issue is the third case. In a monochromatic suspension, the common vertices can change their positions in the sorted edge from triple to triple. Recording all subedge colours does not immediately give a constant colour on the triples. We distinguish the top split separately from every lower split, so that even a change of side has a controlled effect.

## Colouring all links simultaneously

For $p\ge1$ take all binary strings of length $2^p$ in numeric order. For distinct strings $x,y$ write $\delta(x,y)$ for the largest differing bit index, numbering from zero. On a sorted $k$-tuple record the following data.

1. Record the weak order, including ties, of all $\binom{k}{2}$ pair differences $\delta(x,y)$.
2. For each two distinct attained values $a,b$ record $\delta(a,b)$, comparing the indices as $p$-bit strings. Index this table by the ranks of the attained values.

This uses at most $C_k p^{D_k}$ colours for constants depending only on $k$. The data on a subtuple are determined once its positions are specified. For $k=3$ they determine the colouring of Bradač, Fox and Sudakov, Lemma 2.6, since consecutive differences in a sorted triple are unequal. By that lemma every monochromatic triple system belongs to $\mathcal U$.

In any fixed colour let $M$ denote the largest attained difference in an edge. Its numerical value may vary. The top split separates the vertices according to bit $M$ into a left and right block of constant sizes determined by the colour. A pair crosses this split exactly when its difference is $M$.

There is a set $P$ of numerical indices depending only on the colour such that **within each edge** an attained value belongs to $P$ precisely when it is the maximum. Indeed, for each lower rank $i$ take the recorded bit index comparing that rank to the highest. Require a member of $P$ to have a one in all these positions. The maximum passes every test, whereas a lower value has a zero at its own test.

We claim that whenever a fixed set $A$ of $k-3$ anchors and a triple system $H$ disjoint from $A$ give edges $A\cup e$ of one colour for all $e\in H$, then $H\in\mathcal U$. Induct on $k$, and for fixed $k$ on the number of vertices of $H$. We have proved the base $k=3$. Ignore isolated vertices and assume $H$ is nonempty.

Fix $x\in A$. Put $Y=\{y\in V(H)\mid \delta(x,y)\in P\}$. In each edge the triple vertices on the side opposite $x$ are exactly those in $Y$. Similarly each other anchor is consistently on the same or the opposite side as $x$.

Suppose first some other anchor $z$ is opposite $x$. Then the split index is the fixed number $\delta(x,z)$, so the side of $x$ is fixed. The number of members of $Y$ in each triple is constant. If it is one or two, $Y$ or its complement meets every triple once. If it is zero or three, discard the whole side with no triple vertices. This removes a nonempty block of anchors in fixed positions and leaves a monochromatic suspension of smaller uniformity, so the claim follows by induction.

Now all anchors are together in each edge. If the top split has a singleton block, each triple meets $Y$ once or three times, since the opposite block contains only triple vertices. Triples entirely in $Y$ have all anchors in the other block, which in that case must be the singleton block. On those edges deleting that fixed position gives a monochromatic triple system, so $H[Y]\in\mathcal U$. If $Y$ contains the entire system we are done. Otherwise $Y$ can be collapsed when it has at least two vertices, giving a quotient whose edges all contain the collapsed vertex. If $Y$ has size one the conclusion already holds.

If both blocks have size at least two, one must have size two or three since it is free of anchors. If neither has size two, every triple is wholly opposite the anchors. The split could put the triple on either side when both blocks have size three. Partition the triples by that side. Their vertex sets are disjoint since the bit of a vertex $y$ at $\delta(x,y)$ determines whether it is to the left or right of $x$. Within each part delete the fixed block of anchors and use the triple case. Disjoint union proves the claim.

If both blocks have size two then each triple meets the complement of $Y$ once, which suffices. Finally choose one block of size two, say the left block after exchanging the names of the sides if needed. Let $B$ consist of the vertices in $Y$ lying on this named side, again determined by the bit at $\delta(x,y)$. Each triple meets $B$ in two or zero vertices. If $B$ is empty, every edge has its anchors on the named side and its three triple vertices on the other side. Deleting the fixed anchor block suffices. Otherwise collapse $V(H)\setminus B$, which meets every triple once or three times. Its induced system belongs to $\mathcal U$ by induction on order, and the quotient has all edges through one vertex. A singleton complement itself meets every triple once. This proves the claim.

## Consequences for Ramsey numbers

If $G\notin\mathcal U$, the colouring excludes $S_k(G)$ on $2^{2^p}$ vertices. Taking $p=\lfloor(q/C_k)^{1/D_k}\rfloor$ gives the height-three lower bound. For every $G$ the upper bound
$$
r(S_k(G);q)\le k-3+r(G;q)
$$
follows by fixing the anchors and colouring their link. The triple-system classification in [Bradač, Fox and Sudakov, Theorem 1.4](https://arxiv.org/pdf/2312.13965) therefore gives all required upper bounds before blowing up.

For the height-two lower bound, a suspension of a nontripartite $G$ is not $k$-partite, since the anchors would occupy $k-3$ distinct parts. Colour each sorted $k$-tuple of binary strings of length $m$ by the actual indices of its $k-1$ consecutive differences. Each colour is $k$-partite. Indeed vertices in any two different positions are distinguished by a fixed bit, the maximum intervening difference. The earlier vertex has zero there and the later vertex one, so no vertex occurs in both positions. This uses at most $m^{k-1}$ colours on $2^m$ vertices. For the polynomial lower bound any two distinct edges suffice, by colouring all edges differently on $\lfloor q^{1/k}\rfloor$ vertices.

Finally suppose $r(F;q)=R$ and $F$ has $h$ vertices. On $N$ vertices every $R$-set contributes a monochromatic copy, giving at least $\binom Nh/\binom Rh\ge(N/R)^h$ labelled embeddings. When $N>qR^h$, two with the same colour agree off any one designated vertex by pigeonholing. This duplicates that vertex. Iteration gives a polynomial cost in $q$ and $R$ for any fixed blow-up. The lower bounds persist by containment, proving the theorem.

The general classification for uniform hypergraphs outside this family remains open here.
