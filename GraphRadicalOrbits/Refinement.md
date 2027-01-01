# Excluding proper refinements of the radical orbits

For a partition $P$ let $S_P$ be the group of all graph automorphisms preserving $P$ as a system, allowing permutations of its cells. Write $H=\operatorname{Rad} S_P$. Even if $H$ has orbits $P$, this alone says nothing about automorphisms outside $S_P$. We prove that, under primitive local actions, one inclusion of partitions suffices.

## 1. A group lemma

**Theorem 3.** Let $\Delta$ be the orbits of $R=\operatorname{Rad}G$. Suppose $R$ acts primitively on each of them. Suppose $P$ refines $\Delta$, all cells of $P$ have size at least two, and $H$ has orbits $P$ with primitive induced actions. Then $P=\Delta$.

**Affine fact.** In a faithful primitive solvable action of degree greater than one a minimal nontrivial normal subgroup is elementary abelian, by the derived series and characteristic subgroups. It is transitive by primitivity and regular because it is abelian and faithful. Its centralizer in the symmetric group is itself, by regularity. A different minimal normal subgroup would centralize it, which proves uniqueness. Thus the subgroup is characteristic. Choosing an origin identifies it with translations of a vector space. Its normalizer acts affinely, as one sees by subtracting the image of zero. Every nonidentity affine permutation moves at least half the points, since its fixed set is empty or a proper affine subspace.

**Faithful actions in one component.** We have $H=\operatorname{Rad}K_P$, since $K_P\trianglelefteq S_P$ and $H\le K_P$. Factor $K_P$ and $H$ over the components of the link graph, and likewise $K_\Delta$ and $R$ on the true side. Here a component also denotes the union of its cells. At a link the rows of its adjacency rectangle are pairwise distinct, and so are the columns. Equality of rows is an invariant equivalence for the primitive action on the first cell. Identical rows would give a constant rectangle by transitivity on the second cell. This also proves the column assertion.

Consequently, fixing one cell pointwise forces pointwise fixation throughout its component, by propagation along links. The component factor of either kernel acts faithfully on each of its cells, and so does its radical. By the affine fact the latter has one characteristic elementary abelian subgroup acting regularly on *every* cell in that component. In particular the cell sizes there agree.

**Matching the components.** As $P$ refines $\Delta$, every proposed component $T$ lies inside a true component $C$, and $K_P\le K_\Delta$. A nonidentity element of the factor $H_T$, extended by the identity off $T$, acts nontrivially on every true cell $B$ in $C$ by faithfulness there. It normalizes $R$ and stabilizes $B$, so acts affinely on $B$. Thus $|B\cap T|\ge |B|/2$.

There are at most two proposed components inside $C$. If there are two, each occupies exactly half of every $B$. In either case, for every $T$ in $C$ and every $B$ in $C$, the common proposed cell size in $T$ divides $|B|$. Indeed $B\cap T$ is a union of those cells and has size either $|B|$ or $|B|/2$.

**Forcing the translations.** Write $V_C$ and $W_T$ for the characteristic regular translation subgroups of $R_C$ and $H_T$. Their orders are the respective cell sizes. Within $C$ these are powers of the same prime $p$ by divisibility. Let $V=\prod_C V_C$ and $W=\prod_T W_T$. The group $S_P$ normalizes both, since it preserves both partitions, permutes their factors and transports the unique minimal normal subgroups.

Since $W\le K_\Delta$ it normalizes each $V_C$. Thus $VW$ is a direct product over $C$ of the $p$-groups $V_C\prod_{T\subseteq C} W_T$, where the prime may vary with $C$. If $W$ is proper in this product its normalizer is strictly larger. Indeed in a finite $p$-group a proper subgroup acting by left multiplication on its cosets has a positive multiple of $p$ fixed cosets, and these correspond exactly to the normalizer modulo the subgroup. Apply this in a factor where the inclusion is strict.

Removing a $W$-factor from a normalizing element outside $W$ now gives $v\in V\setminus W$ normalizing $W$. It permutes the orbits of $W$, precisely $P$, so belongs to $S_P$. But $V\cap S_P$ is abelian normal in $S_P$, hence contained in $H$. Any abelian normal subgroup of $H$ lies in $W$. Its projection to each $H_T$, if nontrivial, contains the unique minimal normal subgroup $W_T$ and centralizes it, hence equals it. This contradicts the choice of $v$. Thus $V\le W$ and the true cells cannot split. $\square$

## 2. Sufficient tests for refinement

**Theorem 4.** Assume the true cells have size at least two and the local actions of $R$ are primitive. Require the quotient and local conditions of [the full comparison theorem](Lifting.md#3-comparing-the-induced-actions) on the true partition. Any one fixed choice of the following three additional conditions on the truth suffices for unique recovery and promise $\mathsf{UP}\cap\mathsf{coUP}$ on pairs. All parameters and invariant rules are fixed in advance.

1. For some positive polynomial-time invariant integer $b(v)$, every vertex $v$ belongs to a cell of size at least $b(v)$ in a link component with strictly fewer than $b(v)$ cells. The count may grow with the graph.
2. There is a polynomial-time invariant symmetric relation $E$ with every cell a clique. No $E$-clique meets more than $m$ cells, and every cell has more than $m$ vertices, for fixed $m\ge1$. Here and below cliques concern distinct vertices.
3. In each link component the number of cells is smaller than the common cell size. For any distinct cells $A,A'$ in the component with the same internal degree $k$, the number of neighbors in $A'$ of a vertex of $A$ is neither $k$ nor $k+1$. Test all such pairs, including nonlinks.

**Verification.** Guess just $P$ with at least two cells. Check the chosen condition and the size lower bound of two. Run the deterministic full comparison procedure on the graph with this partition against itself, rejecting failed structural tests. This gives precisely $S_P$ even for a wrong proposal. Require that its radical have orbits $P$ and be primitive on every cell. The truth passes, since $S_\Delta=G$.

A proposed cell $A$ meeting multiple true cells meets each in just one vertex. Indeed the restriction of true equivalence to $A$ is invariant under $H$ and is not universal. Call such an $A$ a transversal. Condition 2 immediately rules it out by the clique bound on the truth. Testing that bound only requires looking for $m+1$ mutually related vertices in different cells.

For the other conditions, let $T$ be the proposed link component of a transversal $A$. The factor $H_T$ acts transitively on the set $\mathcal O$ of true cells meeting $A$, via the bijection with $A$. Every such true cell $B$ lies entirely in $T$, since a point outside $T$ would fix $B$ under that factor. Every proposed cell meeting $B$ is itself a transversal, since a whole proposed cell inside $B$ would force $H_T$ to stabilize $B$. Thus $|B|$ is at most the number of cells in $T$. In case 1 this contradicts the two bounds at any vertex of $A\cap B$.

In case 3 write $w=|A|$. We have $|B|<w$. The relation of belonging to the same true link component on $\mathcal O$ is invariant under the primitive action of $H_T$. It cannot be universal, since the true component through $B$ has fewer than $|B|$ cells. Hence distinct members of $\mathcal O$ have constant rectangles between them. Take another proposed cell $A'$ meeting $B$, possible since $|B|\ge2$. By transitivity of $H_T$ on $A'$ its set of true cells is exactly the same orbit $\mathcal O$. Identify $A,A'$ by their common true cells. Their internal graphs coincide, and the rectangle between them agrees with that graph off the diagonal. Thus its row degree is $k$ or $k+1$, contrary to the test.

In all cases $P$ refines $\Delta$ and Theorem 3 gives equality. Both input partitions now have unique words and [full comparison](Lifting.md) decides either answer deterministically. $\square$

Case 2 permits a single linked component containing all cells. For example, an invariant relation whose connected components are cliques, each covering at most $m$ true cells, suffices when the width and comparison hypotheses hold. The relation may also have overlapping cliques.
