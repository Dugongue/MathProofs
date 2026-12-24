# What iterated joint cohomology detects

Giovanni Carù asked whether every finite empirical model admits a joint level at which the cohomological test detects exactly its logically contextual sections. See [Conjecture 9.1, p. 44](https://arxiv.org/pdf/1807.04203#page=44) and [Conjecture IV.41, p. 98 of his Oxford thesis](https://www.cs.ox.ac.uk/people/aleks.kissinger/theses/caru-thesis.pdf#page=110), which calls the iterates line models.

**The answer is negative.** There is a strongly contextual two-party model in which every original section escapes detection at every level. Each section even belongs to a strongly contextual four-cycle. We give an exact criterion for all levels in terms of the original model. The [cover classification](Covers.md) determines when completeness holds for every model on a fixed cover.

## Conventions

Let $`\mathcal M`$ be a finite antichain of nonempty sets covering a finite measurement set. Its intersection graph $`G`$ is connected. Measurements have finite outcome sets. A possibilistic model $`S`$ specifies nonempty sets $`S(C)`$ of allowed assignments on contexts $`C\in\mathcal M`$, with the same images on every overlap under restriction. On subsets of contexts use those images. On larger sets one may take assignments satisfying every induced local restriction. In particular global sections are precisely compatible choices of one section per context.

Write $`\mathrm{LC}(S,s)`$ when the section $`s\in S(C)`$ has no global extension. Strong contextuality means there is no global section. All counterexamples below can be equipped with compatible probability distributions on their contexts. No realization by quantum observables is asserted.

Use the joint model of [Carù, Definitions 4.1 and 4.5](https://arxiv.org/pdf/1807.04203#page=10). At the next level the old contexts become measurements, and the new contexts are unordered pairs of distinct intersecting old contexts. The allowed sections on a pair are all pairs of old sections agreeing on the overlap. Iteration starts at $`S^{(0)}=S`$. Flattening a section at a positive level takes the union of the flattenings of its two entries, starting with the singleton containing an original section. A section includes the identity of its context. The new intersection graph is the line graph $`L(G)`$, whose vertices are the edges of $`G`$, adjacent when sharing an endpoint.

For the iterated statement use the standing nondegeneracy assumption of [Remark 4.4](https://arxiv.org/pdf/1807.04203#page=12), at least two contexts at every level. For a connected graph this just excludes paths, including the one-vertex graph. A path shrinks by one vertex per step. Any other connected graph contains a cycle or a vertex of degree at least three, and its line graph therefore contains a cycle. Subsequent line graphs stay connected and contain cycles. For path covers every section already extends by propagation along the path.

A formal family $`f`$ assigns each context a vector in the free module on $`S(C)`$, with compatible restrictions on overlaps. Restriction sends the basis vector $`[s]`$ to $`[s|_U]`$ and extends linearly. We use $`\mathbb F_2`$ as in [equation (3) and Definition 7.1](https://arxiv.org/pdf/1807.04203#page=23). By [Proposition 2.1](https://arxiv.org/pdf/1807.04203#page=7), vanishing of the relative obstruction at $`s`$ is equivalent to a formal family with $`f_C=[s]`$. Indeed the connecting homomorphism vanishes precisely when the restricted degree-zero class lifts to a compatible family. The coordinate at $`C`$ of a lift is prescribed, and conversely that coordinate fixes the restrictions to all intersections with $`C`$.

Thus $`\neg\mathrm{CLC}^{(k)}(S,s)`$ means that **some** section at level $`k`$ containing $`s`$ in its flattening occurs as a basis vector at its context in a compatible formal family there. This quantifier matters. A genuine global extension gives such a family at every level.

## A criterion at level zero for the entire hierarchy

Call a context pure in a formal family if its vector is a single basis vector. For $`f_C=[s]`$ let $`D(f,C)`$ be the connected component of $`C`$ in the induced subgraph of $`G`$ on the pure contexts.

**Theorem.** For all $`k\ge0`$,
```math
 \neg\mathrm{CLC}^{(k)}(S,s)
 \quad\Longleftrightarrow\quad
 \exists f\quad f_C=[s],\qquad L^k(D(f,C))\ne\varnothing ,
```
where $`f`$ ranges over compatible formal families of the original model. The right-hand side holds for every $`k`$ precisely when some such component is not a path. With $`m`$ contexts the test stabilizes by level $`m-1`$.

**Projection.** A compatible formal family on the joint model gives old vectors by marginalizing any incident pair at each old context. These vectors are independent of the chosen pair by compatibility on singletons. For each intersecting pair their marginals to the old overlap coincide since every allowed pair agrees there. Total coefficients agree everywhere by connectedness, which also takes care of disjoint contexts. A pure pair has two pure endpoints with the indicated sections. Consequently the pure subgraph upstairs is contained in the line graph of the pure subgraph downstairs. Iterating projection, a pure section with $`s`$ in its flattening descends to a family with $`f_C=[s]`$. Its ancestry belongs to the component through $`C`$, because taking line graphs never joins different components.

**Lifting.** Conversely, on a pair of contexts group the two lists of coefficients by their common overlap value. For each value the two totals are equal, say $`a`$. The corresponding sets of sections $`I,J`$ are both nonempty by the common-image assumption, and every pair in $`I\times J`$ is allowed. If the lists are $`(r_i)`$ and $`(c_j)`$ choose $`i_0\in I,j_0\in J`$ and use
```math
 \sum_i r_i[(i,j_0)]+\sum_j c_j[(i_0,j)]-a[(i_0,j_0)] .
```
This has the required marginals. When both old vectors are pure, use the single compatible pair instead. Make these choices independently for all new contexts. The prescribed marginals guarantee compatibility, since different new contexts meet in at most one old context. Purity upstairs now holds exactly at edges between pure endpoints. This construction works even over the integers.

Iterated lifting therefore realizes precisely the iterated line graph of the original pure subgraph. If $`L^k(D(f,C))`$ is nonempty, at each of the preceding levels the relevant connected graph has an edge and hence no isolated vertex. Starting at $`C`$, choose an incident edge at each successive step. Its resulting section contains $`s`$ in its flattening. This proves the equivalence.

A path on $`r`$ vertices disappears at step $`r`$. Every other connected graph survives indefinitely. A path component here has at most $`m-1`$ vertices since the full graph is not a path. This proves stabilization. The proof also works with any fixed nonzero commutative coefficient ring with identity, using the corresponding basis-vector test.

## A counterexample even with contextual cycles

For edge contexts it will be useful that a connected bipartite support graph on the outputs of the two endpoints admits a signed vector with any two prescribed point marginals. Join the desired left and right outputs by a path and put alternating coefficients $`+1,-1,+1,\ldots,+1`$ on its edges. Internal vertices cancel. These integral vectors also work after reduction modulo two.

Take three measurements $`A_i`$ and three $`B_i`$, with every cross pair a context. Orient $`A_i`$ to $`B_i`$ and $`B_j`$ to $`A_i`$ for $`i\ne j`$. Outcomes belong to $`\mathbb Z/9`$. On each directed edge require the head value minus the tail value to lie in $`\{1,2\}`$. Uniform probabilities on allowed pairs have uniform one-site marginals.

Every edge belongs to a directed square
```math
 A_i\longrightarrow B_i\longrightarrow A_j\longrightarrow B_j\longrightarrow A_i
 \qquad(i\ne j).
```
Its increments sum to an integer from four to eight, which cannot vanish modulo nine. Thus each square is strongly contextual, the whole model is strongly contextual, and every section has a contextual cycle even with the chordless interpretation of [Definition 8.1](https://arxiv.org/pdf/1807.04203#page=36).

Fix any allowed section on $`A_i B_j`$. Choose labels on the entire star of $`A_i`$ extending it and satisfying all three incident edges, then choose arbitrary labels elsewhere. Make the three star contexts pure. Every other edge admits a signed vector with the specified point marginals, since its bipartite support is connected. Indeed two steps through the opposite side can change an output by one. This gives a compatible family whose pure component through the prescribed section contains a triangle. By the theorem every original section escapes detection at every level. At each level there is in particular a section with vanishing obstruction, so the strong cohomological test fails as well.

This contradicts the general conjecture and also the extensions to the cyclic contextuality property in [Proposition 8.2 and Theorem 8.4](https://arxiv.org/pdf/1807.04203#page=36). The implication from detection on a restricted cycle to detection in the ambient model overlooks additional joint contexts. A descendant can stay on the star and include the prescribed original section without being a descendant in the restricted square. The isolated cyclic case remains valid by the criterion above, since every proper connected induced subgraph of a cycle is a path.

## A model without the cyclic contextuality property

The existence issue is raised in [Carù's thesis, p. 192](https://www.cs.ox.ac.uk/people/aleks.kissinger/theses/caru-thesis.pdf#page=204). Take three internally disjoint paths of measurements $`U,P_i,Q_i,V`$ indexed by $`i\in\mathbb Z/3`$, with their individual edges as contexts. Outcomes are in $`\mathbb Z/3`$. Require
```math
 P_i=U,\qquad Q_i-P_i\ne i,\qquad Q_i=V .
```
Uniform allowed pairs have uniform marginals. The three paths together forbid every difference $`V-U`$. Yet the section $`U=P_0=0`$ extends after deletion of any other edge. For a deletion on path $`i`$ set $`U=0,V=i`$. Both intact paths are satisfied by copying the endpoint labels, and the broken path can be filled from its two ends.

The intersection graph consists of the two endpoint triangles joined by three paths of length two through the middle contexts. A Hamiltonian cycle would have to cross between the triangles three times, since all three middle vertices have degree two. This is impossible. Every cycle thus omits some context, so no cycle through the indicated section witnesses its logical contextuality, even if chords are allowed.

## Graph colouring

On the edge contexts of any connected simple graph with at least one edge, allow unequal pairs of $`q\ge3`$ colours. **Every section escapes detection at every defined level.** For maximum degree at most two, any prescribed allowed edge extends to a proper colouring. Otherwise take a star of three edges and include the prescribed edge. Their union is a forest or a triangle with attached leaves, so it has a proper colouring extending the section, using a permutation of colours if necessary. Add connecting edges and vertices to obtain a connected spanning subgraph without introducing further cycles. The colouring can be chosen on this subgraph since the new edges connect components, whose colours may be permuted independently before joining.

Use pure vectors on the chosen subgraph. For each remaining edge use signed transport between the prescribed colours. The bipartite graph of unequal pairs is connected because any two outputs on the same side have a common neighbour. The chosen pure contexts are connected and include a triangle of contexts at the star. The theorem applies. In particular complete graphs with more than $`q`$ vertices give strongly contextual examples with arbitrarily large chromatic number.
