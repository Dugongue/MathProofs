# Joining transporters through a shared set

## Theorem 1

Give two graphs matched vertex colors. Take a binary tree of pieces. Each piece uses whole color classes and imposes a specified list of color-pair adjacency blocks, including nonedges in the blocks. Use the same recipe on both sides. Every vertex and every block must be covered, except blocks checked separately to be identically empty or identically full on both sides. Children may overlap arbitrarily. At a node take the union of its children's requirements. An isomorphism here must preserve colors.

Suppose each leaf returns its full isomorphism coset or reports emptiness. At a join let $S$ be the shared source vertex set. Let $P,Q$ be the restrictions to $S$ of the two source child automorphism groups, each preserving just its own requirements. Put
$$
                 d=\min([P:P\cap Q],[Q:P\cap Q]).
$$
The entire isomorphism coset can be computed with additional time polynomial in the input length, tree size and maximum $d$. This includes the case of factorial-size common actions with $d=1$. Only nodes with two nonempty child cosets need be processed.

### Proof

Let the child cosets be $fG$ and $gH$, composing right to left. On $S$ their restrictions are $aP,bQ$ for $a=f|_S,b=g|_S$. Write $t=a^{-1}b$. We need $p=tq$ for $p\in P,q\in Q$.

Explore the orbit of the coset $Q$ under left multiplication by generators of $P$ and their inverses. Store one representative in $P$ per visited coset. Equality of $uQ$ and $vQ$ reduces to membership of $v^{-1}u$ in $Q$. This orbit has size $[P:P\cap Q]$, and $tQ$ occurs precisely when a common map exists. Run the reversed search simultaneously, using $t^{-1}$ with the roles interchanged. Finish the first orbit that closes, even if a transporter was found earlier. The Schreier generators of the stabilizer of the starting point give $P\cap Q$. This only uses membership and polynomial permutation-group operations, as in [Furst, Hopcroft and Luks](https://hdl.handle.net/1813/6282).

Lift $p$ to $G$ and $q=t^{-1}p$ to $H$ by prescribing the images on $S$ one point at a time. The two corrected maps agree and combine to a bijection because the overlap consists of whole colors. For the new source group, take the pointwise kernels on $S$ from the two children, each extended by identity on the other side. For every generator of $P\cap Q$ combine one lift on each side. These generate all compatible pairs, since removing a word with the same common restriction leaves a pair of kernel elements. A compatible pair preserves all requirements by their definition as a union. Conversely every valid map restricts to two compatible maps. Compress generators after each join. This proves the claim.

### Two consequences

* For a self-comparison the procedure computes the full automorphism group. The product of the point-stabilizer indices gives its order. In the prime-shift problem, use colors $c$ and $c-1$ on the two copies instead. No shift exists precisely when the root coset is empty.
* For polynomially many leaves that are ordinary vertex-colored graphs of rank-width $O(\sqrt{\log n})$, the time bound claimed by [Siebertz, Theorem on rank-width canonization](https://hexagonmath.org/2612.11549v1) gives polynomial leaf cost. Use induced leaves or encode the specified blocks as a graph with other blocks empty. A canonical copy and the maps to it give the comparison coset by inversion and composition. This application depends on that preprint's algorithmic theorem. The join proof does not. If only one side satisfies the rank bound, a polynomial cutoff calibrated to the bound can reject on overrun of the opposite side when the parameter guarantee applies to isomorphic copies.

## Theorem 2. Two star forests already retain the question

Consider two ordered partitions of the same set, meaning that the first and second partitions are distinguished while the blocks inside each are unordered. All intersections of a first block with a second block have size at most one. Every second block has size two. Ask whether a bijection simultaneously transports both partitions of one input to the corresponding partitions of another. Supply generators of the exact common stabilizer on each input. One can restrict to equal first block-size multisets and equal common stabilizer orders.

Unambiguous certification of **nonexistence** on this promise is equivalent to GI in UP and coUP.

**Proof.** Start with two simple graphs with full automorphism groups supplied. Compare counts of isolated vertices, degrees and group orders, disposing of unequal cases directly. Remove isolates. On the tokens $(v,e)$ for incidences $v\in e$ take the partitions by vertex and by edge. Simplicity gives the intersection bound, and each edge has two endpoints. Every simultaneous transporter recovers the maps of vertices and edges, hence a graph isomorphism. Every graph isomorphism induces exactly one such token map. Thus generators for the common stabilizers are obtained by applying the supplied generators to incidences. Deleting equally many isolated vertices divides both group orders by the same factorial. Empty inputs are immediate.

Each partition alone is represented by a star forest, with block centers distinguished from tokens. The forests share only the tokens. They are individually isomorphic across the two inputs, and each has a polynomial-time explicit transporter description by freely matching equal-size stars and permuting their leaves. On the overlap the two restriction groups are the full partition stabilizers. Their intersection is exactly the supplied group. The join index in Theorem 1 can therefore even be **known numerically** without having found a transporter.

For the complexity conclusion use the [two-pin argument](../GraphIsomorphismAndOrderBits/Certificates.md). To recover the group fixing the first $i-1$ vertices from the group fixing the first $i$, test the image $y>i$ of $i$ and preimage $z>i$ by ordered pins $(i,z)$ and $(y,i)$ with the earlier vertices fixed. Both pinned groups are obtained by one more stabilizer in the known group. Ordered colors can be removed by attaching three paths of lengths $1,2,3+j$ to each vertex of positive color $j$. This preserves the full group and all transporters. Extra matched pins find a map after a positive answer. One map per possible image and the known stabilizer generate the next group. Thus all calls are on the promise after a correct prefix. Positive answers have unique witnesses by taking the least transporter modulo the supplied source group, using successive stabilizer orbits. Negative witnesses as hypothesized yield one correct transcript for either sign of GI.

Conversely use the graph formed by the two forests with the two kinds of centers and the tokens separately colored. Nonisomorphism of these graphs is precisely failure of simultaneous transport, so GI in coUP suffices.

For example, on an $n$-cycle both partitions consist of $n$ pairs. Both groups have order $2^n n!$, and the common group has order $2n$. Thus the smaller join index is already superpolynomial on an easy family. A universal bound on this particular search cannot follow solely from knowing the common group or from low rank-width of every leaf.
