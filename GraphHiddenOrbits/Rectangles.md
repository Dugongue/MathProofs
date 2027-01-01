# Exact comparison from local upper groups

This argument uses full vertex orbits or a coarser named partition. It is independent of the simple group transport argument. In particular, the local groups need not be simple. It extends the distinct-neighborhood propagation used in [GraphLocalActions](../GraphLocalActions/Verification.md#2-many-named-orbits) to general repeated rows and columns.

## 1. The comparison theorem

Let $B_1,\ldots,B_l$ be a partition of a source graph $X$ and $K$ its graph automorphisms fixing every cell setwise. Write $K_i$ for its image on $B_i$. Suppose $D_i\le\operatorname{Sym}(B_i)$ are given by generators, $K_i\le D_i$, and

$$
                       [D_i:K_i]\le n^c
$$

for fixed $c$. For a given cell matching to another graph, suppose $f_iD_i$ are allowed local cosets containing every restriction of a true comparison with this matching. Here $f_i$ maps to the matched target cell. No bound is put on the product of the indices.

**Theorem 3.** The whole coset of comparisons with this matching can be computed deterministically in polynomial time. The index hypothesis is needed only on the source.

**Proof.** Start with $fH$ given by the product of the local cosets, using maps on the left. At every stage $K\le H$. Pull target data back by $f$. Impose the internal graph and vertex colors in each cell by orbit traversal of the source data under $H$, finding a map to the pulled-back target data or detecting failure. The orbit has size at most $[D_i:K_i]$ because the action factors through the current projection $H_i$ and $K_i$ stabilizes the data. Update the representative by the map found and replace $H$ by the source stabilizer, retaining the kernel. These are [standard stabilizer-chain and Schreier operations](https://hdl.handle.net/1813/6282).

Consider a remaining rectangle from $B_i$ to $B_j$. Write $a:B_j\to 2^{B_i}$ for its column neighborhoods. First impose transport of the family of distinct columns $M=\operatorname{im}a$ under the row action alone. Then impose transport of the partition into equal-column classes under the column action alone. Use the same orbit traversal with the corresponding individual bounds. These two objects contain at most $n$ subsets each. After updating the representative the pulled-back target column function $d$ has the same image and fiber partition as $a$. Thus $d=\delta a$ for a unique permutation $\delta$ of $M$.

The current $H$ acts on $M$ by the row action $\alpha$, and by the action $\beta$ on the fiber classes identified with $M$ by $a$. Explicitly $\beta(h)a(v)=a(h_jv)$. The remaining condition on $h$ is

$$
                    \alpha(h)=\delta\beta(h).
$$

Put $D=(\alpha,\beta)(H)$, $Q=\beta(H)$ and let $\Delta Q$ denote its diagonal copy in $\operatorname{Sym}(M)^2$. Traverse the orbit of the right coset $D$ under right multiplication by $\Delta Q$. Its size is

$$
 [\Delta Q:D\cap\Delta Q]\le [Q : \beta(K)]
             \le [H_j:K_j]\le n^c,
$$

since each element of $K$ has matching actions. Compare cosets by membership in $D$. The needed test is whether $D(\delta,1)$ is reached. Indeed $D(q,q)=D(\delta,1)$ gives $(\delta q^{-1},q^{-1})\in D$, which lifts to a solution. Conversely a solution yields such a $q$ by inverting its second image. The traversal gives generators for $D\cap\Delta Q$ as a stabilizer. Its inverse image in $H$ is precisely the new source group. Use the solution to update $f$ and this inverse image to update $H$.

All traversals start on the source side. None needs to enumerate a large orbit of a failed target. Kernels and lifts are obtained by adjoining the two actions to the original permutation domain. Compress generators throughout. Each step imposes exactly one more condition inside the current coset and retains $K$ on success. Processing all rectangles in any order proves the theorem, including simultaneous constraints around cycles. $\square$

## 2. One bounded index per component

Suppose the cells are true vertex orbits. Join distinct cells when their rectangle is nonconstant. For each connected component suppose a root cell has an available local coset as in Theorem 3 and there is a spanning tree directed away from it on which every child has distinct columns toward its parent. Other cells may start with all bijections. There is no local index hypothesis on those cells.

Process the tree edges first, from the root out. On a parent-to-child edge the family traversal needs only the parent bound, and the column partition is discrete. Check discreteness on the target as well. For the diagonal test use $Q=\alpha(H)$ instead and seek $D(1,\delta^{-1})$ in the orbit of $D$ under $\Delta Q$. Indeed reaching it via $(q,q)$ gives $(q^{-1},\delta^{-1}q^{-1})\in D$. The converse follows by taking $q=\alpha(h)^{-1}$. The bound now uses the parent projection. After the edge is imposed the child permutation is determined by the parent permutation, by distinctness. The child image is a quotient of the new parent image carrying the true parent image onto the true child image. Thus its index is no larger. This propagates the same bound without multiplying it down a path. Finish with internal data and all remaining rectangles by Theorem 3.

If the child image is primitive, equal columns form an invariant equivalence, and universal equality forces constancy by row transitivity. Thus a component of primitive images needs only one suitable root. Choices of trees follow by directed reachability. One may try roots separately in each component, subject to a polynomial traversal cap, checking all successes. Between components constant rectangles need only match their constant values, so no product of root trials is needed. This last variant assumes the local cosets tried contain every true restriction whenever the corresponding local test succeeds.

## 3. Explicit domains

For deterministically named cells take $D_i$ to be the automorphism group of the induced colored graph, on a class where internal comparisons and automorphisms are computable in polynomial time. A concrete choice is all cliques and independent sets with constant vertex color. Use their full internal comparison cosets. On self-comparison cap every traversal at $n^c$, rejecting on overflow, then check the actual projection indices of the final group. This recognizes the index hypothesis exactly. Every graph satisfying the hypothesis finishes, and a finished self-comparison is exact regardless of the cap. Thus for an invariant named partition and a recognizable internal class this gives an ordinary polynomial-time domain and comparison algorithm. Its radical-free, multiple-orbit part is also recognizable, by computing the orbits and using [Kantor and Luks, P16(i)](https://pages.uoregon.edu/kantor/PAPERS/quotient.pdf) for the solvable radical of the group now in hand.

For an alternative with hidden cells, promise the hypotheses of Theorem 3 with the true orbits and these internal automorphism groups. Assume every true orbit has nonsolvable image and every nonsolvable subgroup of that image is transitive on the orbit. This condition holds for an action with a transitive nonabelian simple normal subgroup all of whose proper subgroups are solvable, and solvable quotient. Indeed a nonsolvable subgroup must contain the simple subgroup by intersection and projection.

Guess only the equivalence matrix of a partition. Use capped self-comparison and require the final group to act transitively with nonsolvable image on every cell. Every passing cell lies in a true orbit. On a true orbit containing such a cell, the image of the final group has the nonsolvable cell image as a quotient and is therefore transitive by hypothesis. Since it fixes each proposed cell, no true orbit can be split. The truth passes. This recovers the full group with a unique word and gives positive promise UP by the least comparison rule. It needs no size bands. On two promised inputs, if the orbit table of sizes, internal and cross-edge counts and vertex color histograms becomes discrete by ordinary color refinement after a bounded number of pins, try the polynomial list of table matches and apply Theorem 3. Each is determined by the pin images since the refined colors are discrete. This gives promise UP intersect coUP. The restrictions on hidden images are genuine promises.

## 4. Repeated columns with large global index

For $m,t\ge5$, give each edge $e$ of a cycle of length $t$ its own named cell $[m]^2$, with coordinates indexed by the endpoints of $e$. Inside use the rook graph, joining distinct vertices agreeing in a coordinate. Between incident edges join when the shared coordinates agree. Other rectangles are empty.

The maximal cliques in one cell are precisely the rows and columns. Their disjointness classes give the two coordinate directions, so the internal group is $S_m^2\rtimes C_2$ and internal matches are obtained from these cliques. This class is recognizable by listing for each adjacent pair the pair and its common neighbors, recovering the grid and checking the full table. The incident rectangles force the directions individually and equate the permutations of the shared coordinate. Thus the full group is $S_m^t$ and the cells are its orbits. The solvable radical is trivial since it projects to solvable normal subgroups of the $S_m$. Each local index is two. The index in the product of the internal groups is $2^t(m!)^t$, and every nonconstant rectangle repeats each column and row $m$ times.
