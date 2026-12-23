# Removing edges with two incomparable slices

Use the [Boolean edge model and disjoint clause lemma](Four.md). The following operation does not require comparable slices, even regular cores or exceptional control tests.

At a designated coordinate of a delta-matroid $R$, let $A_i$ be the slice with that bit fixed to $i$. Write $F=A_0\cup A_1$ and $I=A_0\cap A_1$. Replace the designated bit by two markers $m_0,m_1$. A core word $x$ must belong to $F$, and $m_i=1$ requires $x\in A_i$. In particular $11$ requires membership in $I$.

**Lemma.** The new table is a delta-matroid exactly when $I$ is empty or a delta-matroid and no two words in opposite exclusive parts $A_0\setminus A_1,A_1\setminus A_0$ differ in one coordinate.

Necessity follows by pinning both markers and by exchanging between two adjacent exclusive words with their respective single markers on. At the new marker a single flip, a swap of markers and a flip with the differing core bit all fail.

For sufficiency call a word in $I$ common. A marker can always be dropped. When adding marker $i$ toward a target, only $x\notin A_i$ needs attention. Exchange in $R$ at the designated bit toward the target in slice $i$ gives a one-flip neighbor in $A_i$ along the difference. By nonadjacency of opposite exclusive parts this neighbor is common, so it supports the addition.

Now request a core flip $j$ from $x$ toward $y$ and put $z=x+j$. With neither marker on use exchange in $F$, a projection. With only marker $k$ on, use exchange in $R$ from slice $k$ toward any slice containing $y$, taking $k$ if the target retains that marker. The only outcome not already a permitted core exchange is a simultaneous slice change, in which case we may drop marker $k$.

Suppose both markers are on. A common $z$ works. For $z$ exclusive to one slice, drop the missing slice's marker if it differs from the target. If retained, use exchange in the missing slice at $j$. It gives a second flip producing a common neighbor of $z$ by nonadjacency of opposite exclusive parts.

Finally let $z\notin F$. Exchange in $R$ starting separately from each slice of $x$ toward a slice containing $y$ yields $z+a\in A_0$ and $z+b\in A_1$ for remaining differing coordinates $a,b$. A common word among these finishes the proof. Otherwise they are opposite exclusive words, so $a\ne b$. Exchange between them at the original slice bit forces a common neighbor along their difference by nonadjacency. It must be $z+a+b$ since $z$ is absent. Exchange in $I$ from $x$ toward $z+a+b$ at $j$ then forces $z+a$ or $z+b$ common.

**Theorem.** Fix a matching of edges whose two ends pass this test at their shared edge. If the residual networks replacing each such endpoint by $F,A_0,A_1$ or $I$ can all be solved in polynomial time, so can the original network. An empty replacement rejects just that query.

Write the two marker pairs as $m_i,n_i$ in the same bit convention. Impose
$$
                  (m_0\lor n_1)\ \land\ (m_1\lor n_0).
$$
If the two local words allow a common edge bit, mark all allowed bits. Conversely the two nonempty sets of allowed bits cannot be opposite singletons by the clauses. Choose a common bit. The clauses are disjoint and each independence query to the boundary matroid uses just the indicated smaller tables. This proves the theorem including construction of witnesses.

In particular, in graphs of maximum arity five it suffices to cover all vertices of arity five by a matching between such vertices passing the two tests at both ends. All smaller tables then have arity at most four, so [the arity-four theorem](Four.md) applies. A suitable matching can be found by ordinary perfect matching in the graph of eligible edges on the arity-five vertices. More generally the matching reduction may be repeated a bounded number of times whenever each branch satisfies the hypotheses for the next round.
