# Testing minimal cycle partitions without knowing the group

Let $T=\{g\in K\mid g(x)=y\}$ for the color-preserving automorphism group $K$ of a graph. A partition is feasible if some member of $T$ preserves every part individually. Use refinement as the order, so smaller means finer. The minimal feasible partitions are precisely the minimal cycle partitions of transporters, because a permutation preserves every part exactly when its cycles refine the partition.

**Theorem.** There is a polynomial-time positive verifier with the following exact count on every input. Each accepting word represents one distinct collection of the cyclic actions on successive partitions specified below. A collection contributes precisely when its product group admits a transporter and all its transporters act by one cycle on each part.

Suppose that for every transporter $g$, the subgroup of $K$ preserving each cycle support of $g$ individually induces a nilpotent group on each such support. Then the number of accepting words equals the number of minimal feasible partitions. Consequently **a least feasible partition suffices for unique positive verification** under this local hypothesis. In particular the count formula applies to all nilpotent $K$, with no size, class, rank or prime bound. The existence of a least partition is an additional hypothesis for uniqueness.

Take $x\ne y$, using the empty certificate alone for equality. Guess a single $g\in T$. Its cycles, including fixed points, give the parts. No ordering or generators other than the permutation enter the word.

## Cyclic actions on successive partitions

On a part $B$ of size $b$, identify the points with residues modulo $b$ in order around $g$, starting at the least point. Fix a chain
$$
1=m_0\mid m_1\mid\cdots\mid m_t=b
$$
by multiplying the prime factors with repetition in increasing order. At a step $m\longrightarrow mq$ take the $m$ residue classes as parents. The $q$ children of parent $i$ are labeled $k$ by their residues $i+km\bmod mq$, where $0\le i<m$.

Let $U_B(g)$ consist of the permutations preserving all the partitions and inducing, from each parent to its image, a translation on its child labels. These choices form a group, with independent local translations. It contains $g$, since addition by one changes a child digit only by a carry. Put $U(g)=\prod_B U_B(g)$ fixing all parts setwise.

For each level let $c_i(s)$ be the translation from parent $i$ under $s$ and define
$$
\chi_m(s)=\sum_{i=0}^{m-1}c_i(s)\pmod q .
$$
These are homomorphisms because a permutation of the parents preserves the sum. An element acts by a single cycle on $B$ exactly when every one of these level sums is nonzero. Indeed, if it already cycles through the parents, the return after $m$ steps is translation by this sum on each child set. This cycles through all children precisely for a nonzero sum, since $q$ is prime. Induct from the root. For a singleton there are no tests.

If $h\in U_B(g)$ is a full cycle then $U_B(h)=U_B(g)$. First, there is only one partition into $m$ parts invariant as a partition under a given full cycle. The parts are cosets of the subgroup of index $m$ in the cyclic action. Thus the two chains coincide. At each level $h^m$ translates the children of each parent by the same nonzero value $\chi_m(h)$. In the coordinates from $h$ this is translation by one. Converting from the $h$ labels to the $g$ labels therefore has the form $k\mapsto a_i+\chi_m(h)k$ at parent $i$. The slope is identical at all parents of the level, so the class of translation maps between parents is unchanged. The collection in the theorem is the partition together with these local systems of allowed translations between parents, independent of the chosen starting points.

## The verifier

Compute $A=K\cap U(g)$ and $H=A_x$. The allowed transporters are exactly $gH$. On every part and every level check $\chi_m(H)=0$ using generators restricted to that part. Since a nonzero subgroup of the additive group of prime order is the whole group, this is equivalent to every member of $gH$ being a full cycle on that part. Finally require $g$ to be lexicographically least in $gH$ by successive point stabilizers and orbit traversal.

All these operations are polynomial. For clarity, start with generators of the independent digit translations at every node, leaving descendant digits unchanged. Impose the graph colors on the leaf domains and adjacency on each ordered pair of parts, one domain at a time. For a pair, graft the tree of the second part below each leaf of the first part. This represents ordered pairs even for equal parts. The current subgroup acts on the tree, and at each node the child permutation group of a node stabilizer has size at most its branching number.

To restrict a coset to the required leaf colors, at a node split it by the image on children, then within each branch impose the children successively. Each branch fixes the target child of each source child. Keep the entire surviving coset, using kernels in the original permutation action. At leaves compare colors. The union of successful branches is empty or a coset by the group action on the coloring. Generate its subgroup by all successful branch subgroups and differences of their representatives from one chosen representative. For any particular node the number of visits is bounded by the product of branching numbers on the ancestor path, at most $n^2$ on these domains. Together with [polynomial-time stabilizer and generator operations](https://arxiv.org/pdf/2002.06997#page=7) this gives the claimed bound.

If all transporters in the product are full on every part, each yields exactly the same product and collection by the coordinate argument. Only the least passes. If some transporter there splits a part, the homomorphism test fails. This proves the unrestricted count.

## When the product captures every refinement

A transitive nilpotent permutation group on $B$ containing a full cycle $g|_B$ lies in $U_B(g)$. Here are details.

For $b=q^r$, the group is a $q$-group. Indeed other Sylow factors commute with the transitive Sylow containing the full cycle and are trivial, since the centralizer of a full cycle is cyclic of its order. Embed it in a Sylow $q$-subgroup of the symmetric group. The iterated tree of independent translations on $q$ children at each node is such a Sylow group by the order formula $q^{1+q+\cdots+q^{r-1}}$. Its conjugates give all choices. Because this containing group has a full cycle, the preceding coordinate argument identifies its tree group with $U_B(g)$.

In general the nilpotent action is the product of its Sylow actions on prime-power sets. Indeed the point stabilizer in a direct product of groups of pairwise coprime orders is the product of its intersections with the factors by taking primary powers. The coset space therefore factors. Each projection of $g$ must be a full cycle. In its successor coordinates the factor labels are the respective residues of the global successor index by the Chinese remainder theorem. At $m\to mq$ write $m=q^e u$ with $q\nmid u$. In the $q$-coordinate a child digit increases by $u$ per unit increase of the global child label. Within each parent the change of labels has constant slope $u\bmod q$, the same for every parent. Other prime coordinates do not affect the already fixed residues. Thus the local translations from the prime-power case give translations in the displayed chain too.

For any cycle partition of $g$, apply this lemma to the actual part-preserving subgroup under the stated hypothesis. The computed $A$ is then that entire subgroup. Some proper refinement is feasible precisely when one of the transporters in $gH$ splits a part. Thus the test accepts exactly one word for each minimal feasible partition. A finite nonempty family has a unique minimal member exactly when it has a least member.

## A direct sufficient condition for the least member

Let $F$ consist of the vertices moved by every transporter, on a positive input. Suppose for each $v\in F$ all transporters have the same cycle support through $v$, with no agreement of their cyclic order required. This support lies in $F$ and the supports partition $F$. Restrict one transporter to $F$ and use the identity off $F$. For a crossing pair $u\in F$, $v\notin F$, choose another transporter fixing $v$. Some power of it takes $u$ to the chosen image of $u$, proving preservation of that edge or nonedge. Inside each part of the cut preservation is immediate. Since $x\in F$, the restricted permutation still takes $x$ to $y$. Its cycle partition refines all others.

The sufficient condition can fail even when the theorem applies. Take adjacent vertices $x,y$ of a square. The two transporters are a quarter turn and the reflection interchanging $x,y$ and also the other two vertices. Both move every point. The two-pair partition of the reflection refines the single-part partition of the rotation. The group is a $2$-group and the theorem gives one word even though the forced cycle supports differ.

## Exact behavior on the general comparison reduction

Connect each of two graphs by adjoining a universal vertex of a common fresh color. Take the disjoint union, with those two new vertices marked $x,y$. On **every** such input the verifier above has exactly as many accepting words as there are isomorphisms between the original graphs.

Indeed every transporter exchanges the two connected components. Given one such $g$, use its map from the first component to the second and the inverse of that same map in the reverse direction, obtaining a transporter $h$. On each even cycle of $g$, this pairs successive points, moving by $+1$ on one parity and $-1$ on the other. It belongs to $U(g)$. The first split uses the prime two and the action exchanges the parity classes. At every subsequent level each parent has constant parity and the action there is addition by a constant, giving a translation on children. If any cycle has length greater than two, $h$ splits it, so the test rejects $g$.

The remaining transporters are exactly the involutions from individual isomorphisms. On their two-point parts every transporter in the product must swap both points, since it exchanges components. Thus each involution passes. This identifies the ambiguity that remains even when every minimal partition has only two-point parts.
