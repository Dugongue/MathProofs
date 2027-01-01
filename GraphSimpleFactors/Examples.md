# Examples with unboundedly many factors

These are illustrations of the hypotheses. They make no assertion of hardness for the families shown. Write $A_a$ and $S_a$ for the alternating and symmetric groups on $a$ letters. In each example a normal product of nonabelian simple groups with trivial centralizer identifies the socle by the argument in the [overview](README.md).

## 1. A moving collection of factors

Take a full rooted binary tree of height at least two. Replace each tree vertex $i$ by a clique $C_i$ of size five. For every tree edge $ij$ create one degree-two vertex for each pair in $C_i\times C_j$, adjacent to its two entries. There are no other edges. No colors are needed.

The original cliques are the components induced by the vertices of degree greater than two. The pair vertices recover the tree and their images are forced. All permutations within cliques and all tree symmetries lift. Thus the group is $S_5^k\rtimes\operatorname{Aut}(\text{tree})$ with $k$ the number of tree vertices. The product $A_5^k$ has trivial centralizer, by its distinct factor supports and trivial centralizer on each clique. The joint action on its factors and orbits contains the independent swaps at the bottom parents, so has exponential order in $k$.

Every socle orbit has at most 25 points. The graph has maximum degree at most 19. For **any** deletion the retained group has orbits of size at most 25. Its quotient on orbits, joining those with positive cross count, is connected with degree at most $25\cdot19$. A single pin therefore suffices for the refinement condition with this fixed bound. Indeed after a point is individualized its neighbors form a union of classes of at most that size, and splitting propagates by distance. This works also on the connected incidence graph joining factors to active orbits, where the degrees are at most four. Thus Theorems 4 and 6 apply without a small quotient order.

## 2. A common product action of growing dimension

Fix $a\ge7$ or allow it to vary. Take $M\ge k\ge2$ separately colored layers, each a copy of $[a]^k$. Join consecutive layers by matching equal tuples. In layer $i\le k$ join two tuples just when they differ in coordinate $i$ alone. The remaining layers have no internal edges.

The matchings force a common map. Changing one coordinate changes only that output coordinate by the corresponding layer relation. Thus each output depends only on its corresponding input and the group is $S_a^k$, with socle $A_a^k$ and solvable quotient. An entire layer is one socle orbit with all $k$ factors active. The ordered internal edge counts within individual factor orbits distinguish all coordinates in the incidence structure.

For a fixed $a$, use the single-factor deletion version of Theorem 3 with allowed type $A_a$. The same argument uses a common specified $a$ checked on proposals if $a$ varies. With no deletion the layers are discrete on the quotient. Deleting one factor leaves $a$ orbits in each layer indexed by that coordinate value. The known deleted $A_a$ permits successive individualizations of the remaining values while at least three remain. More precisely, before any pins its action is transitive within each layer. After pins the matching counts propagate each pinned value to every layer. The point stabilizer of the pinned values in $A_a$ remains transitive on the remaining values until at most two remain. Hence the preparation in [Centralizers](Centralizers.md) leaves classes of size at most two. This proves the promised tests for arbitrary $k,M$, even when $a$ grows.

## 3. Diagonal stabilizers and overlapping pairs

Fix $T=A_5$. Take separately colored copies $V_i$ of $T$, one per factor. For each generator $g$ in a fixed generating set use two further copies with separate role colors and insert the paths
$$
             V_i(x)\;-\;L_{i,g}(x)\;-\;R_{i,g}(x)\;-\;V_i(xg).
$$
Use distinct colors for distinct roles and indices. The induced permutation on $V_i$ commutes with right multiplication by the generators and is therefore left translation by some $a_i$. All intermediate maps are forced.

For every $i<j$ add separately colored sets $Y_{ij}=T^2$ and $Z_{ij}=T$. Join $Y_{ij}(x,y)$ to $V_i(x),V_j(y)$ and $Z_{ij}(xy^{-1})$. Each pair vertex is determined by its first two neighbors. Thus the map on $Z_{ij}$ must be
$$
                          z\longmapsto a_i z a_j^{-1}.
$$
All choices work and the full group is $T^k$. On $Z_{ij}$ the stabilizer of the identity in the active product is diagonal, while the action on $Y_{ij}$ is the product of two regular actions. A single factor participates in arbitrarily many of both kinds of orbits.

Each color is a socle orbit of size at most $60^2$, so the refinement test for retained groups works even after arbitrary deletions. The activity at $V_i$ distinguishes each factor. In Theorem 5 the two local actions on every pair must agree with the same two global factor identifications, independently of how the diagonal is represented.

## 4. A small actual quotient without a refinement promise

Replace every vertex of a graph $B$ with distinct open neighborhoods by an independent set of five vertices. Use complete joins exactly on the edges of $B$. Equality of open neighborhoods recovers the cells. The group is $S_5^k\rtimes\operatorname{Aut}B$ and the socle is $A_5^k$, by triviality of its centralizer. Theorem 8 applies with width five and single-cell supports. If $|\operatorname{Aut}B|$ is polynomially bounded in the graph size, Theorem 7 gives promise FewP with exactly that many positive words. No incidence refinement hypothesis was used for this conclusion.

For a total-language example take $E$ to be equality of open neighborhoods and $B$ a path on at least four vertices. Use $m=s=1$ in Theorem 9. The cells pass all support and clique tests. The incidence structure has a path on the orbit nodes detected by positive cross counts and a single factor attached to each, so passes the refinement test after one pin. This family has no bound on the number of recovered factors.
